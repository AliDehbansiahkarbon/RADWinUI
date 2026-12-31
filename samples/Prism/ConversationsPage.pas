unit ConversationsPage;

interface

uses
  System.SysUtils,
  RADWinUI.Forms,
  RADWinUI.Framework,
  RADWinUI.Xaml,
  RADWinUI.Binding,
  RADWinUI.Pages,
  PrismData,
  ConversationsPage.Xaml;

type
  TConversationsPage = class(TConversationsPageBase)   // generated from ConversationsPage.xaml
  private
    FThreads: TWinUIBindableList<TConversation>;
    FMessages: TWinUIBindableList<TMessage>;
    FCurrent: TConversation;
    FShow: Integer;
    FNote: Boolean;
    FReplyTimer, FDotTimer: TWinUITimer;
    FDotStep: Integer;
    procedure FillThreads;
    procedure Open(AThread: TConversation);
    procedure ShowFilterState;
    procedure ScrollToEnd;
    procedure ReplyTick(Sender: TObject);
    procedure DotTick(Sender: TObject);
  protected
    procedure NavigatedTo(const AArgs: TWinUINavigationArgs); override;
  public
    constructor Create; override;
    destructor Destroy; override;
  published
    procedure FilterChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
    procedure ShowClick(Sender: TObject);
    procedure ThreadChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
    procedure ResolveClick(Sender: TObject);
    procedure ModeClick(Sender: TObject);
    procedure SendClick(Sender: TObject);
    procedure ComposeKeyDown(Sender: TObject; E: TWinUIKeyRoutedEventArgs);
  end;

implementation

uses
  System.Math,
  RADWinUI.Abi,
  RADWinUI.Motion,
  PrismTheme,
  MainWindow;

const
  Replies: array[0..3] of string = (
    'Thank you! That works for us.',
    'Great, I will share it with the team and come back to you tomorrow.',
    'Perfect. Can we keep the same start date?',
    'Sounds good. Please send the contract when it is ready.');

procedure SetChecked(AButton: TWinUIToggleButton; AValue: Boolean);
begin
  AButton.IsChecked := PropertyValue.CreateBoolean(AValue) as IReference_Boolean;
end;

constructor TConversationsPage.Create;
begin
  inherited;
  ApplyLook(Resources);
  FThreads := TWinUIBindableList<TConversation>.Create(False);
  FMessages := TWinUIBindableList<TMessage>.Create(False);
  ThreadList.ItemsSource := FThreads;
  MessageList.ItemsSource := FMessages;
  FReplyTimer := TWinUITimer.Create;
  FReplyTimer.Interval := 1800;
  FReplyTimer.OnTimer := ReplyTick;
  FDotTimer := TWinUITimer.Create;
  FDotTimer.Interval := 260;
  FDotTimer.OnTimer := DotTick;
end;

destructor TConversationsPage.Destroy;
begin
  FReplyTimer.Free;
  FDotTimer.Free;
  inherited;
  FThreads.Free;
  FMessages.Free;
end;

procedure TConversationsPage.NavigatedTo(const AArgs: TWinUINavigationArgs);
begin
  FillThreads;
  if FThreads.Count > 0 then
    ThreadList.SelectedIndex := 0;
  if Motion then
  begin
    TWinUIMotion.Enter(ListCard, 30, 480, 20);
    TWinUIMotion.Enter(ThreadCard, 110, 520, 24);
  end;
end;

procedure TConversationsPage.FillThreads;
var
  Text: string;
  Thread: TConversation;
begin
  Text := LowerCase(Trim(FilterBox.Text));
  FThreads.Clear;
  for Thread in Sales.Conversations do
  begin
    if (Text <> '') and (Pos(Text, LowerCase(Thread.Name + ' ' + Thread.Company + ' ' + Thread.Preview)) = 0) then
      Continue;
    if (FShow = 1) and (Thread.Unread = 0) then
      Continue;
    if (FShow = 2) and (Thread.Tag = 'Closed') then
      Continue;
    FThreads.Add(Thread);
  end;
  UnreadText.Text := Format('%d unread', [Sales.UnreadCount]);
end;

procedure TConversationsPage.ShowFilterState;
begin
  SetChecked(ShowAll, FShow = 0);
  SetChecked(ShowUnread, FShow = 1);
  SetChecked(ShowOpen, FShow = 2);
end;

procedure TConversationsPage.FilterChanged(Sender: TObject; E: TWinUITextChangedEventArgs);
begin
  FillThreads;
end;

procedure TConversationsPage.ShowClick(Sender: TObject);
begin
  FShow := StrToIntDef((Sender as TWinUIFrameworkElement).Tag.AsString, 0);
  ShowFilterState;
  FillThreads;
end;

procedure TConversationsPage.ThreadChanged(Sender: TObject; E: TWinUISelectionChangedEventArgs);
var
  Index: Integer;
begin
  Index := ThreadList.SelectedIndex;
  if (Index >= 0) and (Index < FThreads.Count) then
    Open(FThreads[Index]);
end;

// A thread opens: its messages come in, and it counts as read
procedure TConversationsPage.Open(AThread: TConversation);
var
  Message: TMessage;
begin
  if AThread = FCurrent then
    Exit;
  FCurrent := AThread;
  FReplyTimer.Enabled := False;
  FDotTimer.Enabled := False;
  TypingBubble.Visibility := TWinUIVisibility.Collapsed;
  PersonInitials.Text := AThread.Initials;
  PersonName.Text := AThread.Name;
  PersonCompany.Text := AThread.Company;
  if AThread.Tag = 'Closed' then
    ResolveText.Text := 'Reopen'
  else
    ResolveText.Text := 'Resolve';
  FMessages.Clear;
  for Message in AThread.Messages do
    FMessages.Add(Message);
  if AThread.Unread > 0 then
  begin
    AThread.Unread := 0;
    FThreads.ItemChanged(AThread);
    UnreadText.Text := Format('%d unread', [Sales.UnreadCount]);
    if PrismWindow <> nil then
      PrismWindow.Recount;
  end;
  ScrollToEnd;
end;

procedure TConversationsPage.ScrollToEnd;
begin
  MessageScroller.UpdateLayout;
  MessageScroller.ChangeView(nil, PropertyValue.CreateDouble(MessageScroller.ScrollableHeight) as IReference_Double, nil, False);
end;

procedure TConversationsPage.ResolveClick(Sender: TObject);
begin
  if FCurrent = nil then
    Exit;
  if ResolveText.Text = 'Resolve' then
    ResolveText.Text := 'Reopen'
  else
    ResolveText.Text := 'Resolve';
end;

procedure TConversationsPage.ModeClick(Sender: TObject);
begin
  FNote := StrToIntDef((Sender as TWinUIFrameworkElement).Tag.AsString, 0) = 1;
  SetChecked(ReplyMode, not FNote);
  SetChecked(NoteMode, FNote);
  if FNote then
    ComposeBox.PlaceholderText := 'Write a note only your team sees...'
  else
    ComposeBox.PlaceholderText := 'Write a reply...';
end;

procedure TConversationsPage.ComposeKeyDown(Sender: TObject; E: TWinUIKeyRoutedEventArgs);
begin
  if E.Key = TWinUIVirtualKey.Enter then
  begin
    E.Handled := True;
    SendClick(Sender);
  end;
end;

procedure TConversationsPage.SendClick(Sender: TObject);
var
  Text: string;
begin
  Text := Trim(ComposeBox.Text);
  if (Text = '') or (FCurrent = nil) then
    Exit;
  FCurrent.Say(Text, FormatDateTime('hh:nn', Now), True, FNote);
  FMessages.Add(FCurrent.Messages.Last);
  FThreads.ItemChanged(FCurrent);
  ComposeBox.Text := '';
  ScrollToEnd;
  // A reply to the customer gets an answer: first the dots, then the words
  if not FNote then
  begin
    TypingBubble.Visibility := TWinUIVisibility.Visible;
    if Motion then
      TWinUIMotion.Enter(TypingBubble, 300, 300, 8);
    FDotStep := 0;
    FDotTimer.Enabled := True;
    FReplyTimer.Enabled := False;
    FReplyTimer.Enabled := True;
    ScrollToEnd;
  end;
end;

procedure TConversationsPage.DotTick(Sender: TObject);
var
  Dots: TArray<TWinUIEllipse>;
  I: Integer;
begin
  Dots := [Dot1, Dot2, Dot3];
  for I := 0 to 2 do
    if I = FDotStep mod 3 then
      Dots[I].Opacity := 1
    else
      Dots[I].Opacity := 0.35;
  Inc(FDotStep);
end;

procedure TConversationsPage.ReplyTick(Sender: TObject);
begin
  FReplyTimer.Enabled := False;
  FDotTimer.Enabled := False;
  TypingBubble.Visibility := TWinUIVisibility.Collapsed;
  if FCurrent = nil then
    Exit;
  FCurrent.Say(Replies[FCurrent.Messages.Count mod Length(Replies)], FormatDateTime('hh:nn', Now), False);
  FMessages.Add(FCurrent.Messages.Last);
  FThreads.ItemChanged(FCurrent);
  ScrollToEnd;
end;

end.
