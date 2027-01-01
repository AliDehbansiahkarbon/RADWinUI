<#
.SYNOPSIS
  Tests the File > New wizard templates outside the IDE.

.DESCRIPTION
  Builds and runs tests\Wizard\WizardTest.exe, which writes a new project to
  build\wizard-test\HelloWinUI with the wizard's template unit, and three more
  with the wizard's options (NavigationView, TabView, a blank window with the
  Styler and AI content), each built and opened at the end. Then builds
  the generated .dproj with MSBuild like the IDE does (pre-build XamlCodeGen,
  post-build bootstrap DLL copy), and drives the app with UI Automation:
  Increment shows 1, the window closes and the process exits with code 0.

.EXAMPLE
  .\scripts\Test-Wizard.ps1
#>
[CmdletBinding()]
param(
  [ValidateSet('Debug', 'Release')]
  [string]$Config = 'Debug',
  # The platform the new project is built and run for
  [ValidateSet('Win64', 'Win32')]
  [string]$Platform = 'Win64',
  # secondary: another monitor without the focus, offscreen: outside every monitor
  [ValidateSet('secondary', 'offscreen')]
  [string]$Monitor = 'secondary'
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName UIAutomationClient, UIAutomationTypes
# The app window opens without taking the focus (TWinUIWindow.Show)
$env:RADWINUI_TEST_MONITOR = $Monitor
$RepoRoot = Split-Path -Parent $PSScriptRoot
# A path with spaces, as projects often have
$Out = Join-Path $RepoRoot 'build\wizard-test\Folder With Spaces'
$Name = 'HelloWinUI'
$ProjectDir = Join-Path $Out $Name
$AE = [Windows.Automation.AutomationElement]

function Fail([string]$Message) {
  Write-Host "  [failed] $Message"
  Write-Host 'Wizard test FAILED'
  exit 1
}

# 1. Template unit, outside the IDE
& (Join-Path $PSScriptRoot 'Build.ps1') -Project 'tests\Wizard\WizardTest.dpr' | Out-Null
if ($LASTEXITCODE -ne 0) { Fail 'WizardTest did not build' }
if (Test-Path $ProjectDir) { Remove-Item -Recurse -Force $ProjectDir }
& (Join-Path $RepoRoot 'tests\Wizard\Win64\Debug\WizardTest.exe') $RepoRoot $ProjectDir $Name
if ($LASTEXITCODE -ne 0) { Fail 'WizardTest reported failures' }

$Dll = 'Microsoft.WindowsAppRuntime.Bootstrap.dll'
if (-not (Test-Path (Join-Path $ProjectDir "$Platform\Debug\$Dll"))) { Fail "the new project has no bootstrap DLL in $Platform\Debug before its first build" }
Write-Host "  [ok] new project: bootstrap DLL already in $Platform\Debug (first Run works without a build)"

# 2. The wizard leaves MainWindow.Xaml.pas to XamlCodeGen (it runs the tool after writing the files)
$XamlUnit = Join-Path $ProjectDir 'MainWindow.Xaml.pas'
if (Test-Path $XamlUnit) { Fail 'WriteProject wrote MainWindow.Xaml.pas, XamlCodeGen generates it' }
Write-Host '  [ok] no hand-written MainWindow.Xaml.pas'

# A user opens the window WizardTest added (RADWinUI Window) from the main window
$MainXaml = Join-Path $ProjectDir 'MainWindow.xaml'
$MainPas = Join-Path $ProjectDir 'MainWindow.pas'
# The template's root is a Grid with placed controls: one more, below Increment
(Get-Content $MainXaml -Raw).Replace('    </Grid>',
  "        <Button x:Name=`"OpenButton`" Content=`"Open second window`" HorizontalAlignment=`"Left`" VerticalAlignment=`"Top`" Margin=`"32,150,0,0`"/>`r`n    </Grid>") |
  Set-Content $MainXaml -NoNewline
$Pas = (Get-Content $MainPas -Raw).Replace("  MainWindow.Xaml;", "  MainWindow.Xaml,`r`n  SecondWindow;")
$Pas = $Pas.Replace("    procedure IncrementButtonClick(Sender: TObject);",
  "    procedure IncrementButtonClick(Sender: TObject);`r`n    procedure OpenButtonClick(Sender: TObject);")
$Pas = $Pas.Replace("end.", "procedure TMainWindow.OpenButtonClick(Sender: TObject);`r`nbegin`r`n  TSecondWindow.Create.Show;`r`nend;`r`n`r`nend.")
Set-Content $MainPas $Pas -NoNewline
# Build events must not depend on macros the IDE and MSBuild expand differently:
# $(PROJECTDIR) ends with a backslash in MSBuild but not in the IDE.
$DProjText = Get-Content (Join-Path $ProjectDir "$Name.dproj") -Raw
if ($DProjText -match '\$\((PROJECTDIR|OUTPUTDIR)\)') { Fail "the .dproj build events use $($($Matches[1])), which differs between the IDE and MSBuild" }
Write-Host '  [ok] build events use $(MSBuildProjectDirectory) and $(DCC_ExeOutput) only'
# The IDE joins event lines with "&&", which would make a copy after an "if" conditional
$Post = [regex]::Match($DProjText, '(?s)<PostBuildEvent><!\[CDATA\[(.*?)\]\]>').Groups[1].Value
if ($Post -match "[\r\n]") { Fail 'the post-build event has more than one line' }
Write-Host '  [ok] post-build event is one line'

# 3. Build the .dproj the way the IDE does
$Bds = (Get-ItemProperty 'HKCU:\Software\Embarcadero\BDS\37.0').RootDir
$Log = Join-Path $RepoRoot "build\logs\$Name-$Platform-msbuild.log"
cmd /c "`"$(Join-Path $Bds 'bin\rsvars.bat')`" && msbuild `"$ProjectDir\$Name.dproj`" /t:Build /p:Config=$Config /p:Platform=$Platform /nologo /v:minimal" > $Log 2>&1
if ($LASTEXITCODE -ne 0) { Get-Content $Log | Select-Object -Last 20; Fail "MSBuild failed (log: $Log)" }
$Exe = Join-Path $ProjectDir "$Platform\$Config\$Name.exe"
if (-not (Test-Path $Exe)) { Fail "no $Exe" }
if (-not (Test-Path (Join-Path $ProjectDir "$Platform\$Config\Microsoft.WindowsAppRuntime.Bootstrap.dll"))) { Fail 'post-build did not copy the bootstrap DLL' }
Write-Host "  [ok] MSBuild built $Name.exe, post-build copied the bootstrap DLL"
# WizardTest added Strings\en-US and de-DE (RADWinUI Resource File): the post-build step indexes them
if (-not (Test-Path (Join-Path $ProjectDir "$Platform\$Config\resources.pri"))) { Fail 'post-build did not build resources.pri from Strings' }
Write-Host "  [ok] post-build built resources.pri from Strings\<language>\Resources.resw"
if (-not (Test-Path $XamlUnit) -or -not (Select-String -Path $XamlUnit -Pattern 'DO NOT EDIT' -Quiet)) { Fail 'pre-build did not generate MainWindow.Xaml.pas' }
Write-Host '  [ok] pre-build generated MainWindow.Xaml.pas with XamlCodeGen'
# Like a VCL project: MSBuild writes <Name>.res from Icon_MainIcon, {$R *.res} links it
if (-not (Test-Path (Join-Path $ProjectDir "$Name.res"))) { Fail "MSBuild did not write $Name.res" }
Add-Type -Namespace RADWinUITest -Name Kernel32 -MemberDefinition @'
[DllImport("kernel32.dll", CharSet = CharSet.Unicode)] public static extern IntPtr LoadLibraryEx(string name, IntPtr file, uint flags);
[DllImport("kernel32.dll", CharSet = CharSet.Unicode)] public static extern IntPtr FindResource(IntPtr module, string name, IntPtr type);
[DllImport("kernel32.dll")] public static extern bool FreeLibrary(IntPtr module);
'@
$Module = [RADWinUITest.Kernel32]::LoadLibraryEx($Exe, [IntPtr]::Zero, 0x22 <# LOAD_LIBRARY_AS_DATAFILE | AS_IMAGE_RESOURCE #>)
$HasIcon = [RADWinUITest.Kernel32]::FindResource($Module, 'MAINICON', [IntPtr]14 <# RT_GROUP_ICON #>) -ne [IntPtr]::Zero
[void][RADWinUITest.Kernel32]::FreeLibrary($Module)
if (-not $HasIcon) { Fail "$Name.exe has no MAINICON" }
Write-Host "  [ok] MSBuild wrote $Name.res, $Name.exe has a MAINICON"

# 4. Run it
$Proc = Start-Process $Exe -PassThru
$null = $Proc.Handle
try {
  # The WinUI window itself: other top-level elements of the process have no WindowPattern
  $Cond = New-Object Windows.Automation.AndCondition(
    (New-Object Windows.Automation.PropertyCondition($AE::ProcessIdProperty, $Proc.Id)),
    (New-Object Windows.Automation.PropertyCondition($AE::ClassNameProperty, 'WinUIDesktopWin32WindowClass')))
  $Deadline = (Get-Date).AddSeconds(15)
  do { $Win = $AE::RootElement.FindFirst([Windows.Automation.TreeScope]::Children, $Cond); Start-Sleep -Milliseconds 200 } until ($Win -or (Get-Date) -gt $Deadline)
  if (-not $Win) { Fail 'the window did not appear' }
  # The title bar shows the program's MAINICON, not the Windows default
  Add-Type -Namespace RADWinUITest -Name User32 -MemberDefinition @'
[DllImport("user32.dll")] public static extern IntPtr SendMessage(IntPtr hWnd, uint msg, IntPtr wParam, IntPtr lParam);
'@
  $Icon = [RADWinUITest.User32]::SendMessage([IntPtr]$Win.Current.NativeWindowHandle, 0x7F <# WM_GETICON #>, [IntPtr]0 <# ICON_SMALL #>, [IntPtr]0)
  if ($Icon -eq [IntPtr]::Zero) { Fail 'the window has no icon of its own (WM_GETICON ICON_SMALL is 0)' }
  Write-Host '  [ok] the title bar shows the program icon (MAINICON)'
  $Btn = $null; $Text = $null
  $Deadline = (Get-Date).AddSeconds(15)
  do {
    $Btn = $Win.FindFirst([Windows.Automation.TreeScope]::Descendants, (New-Object Windows.Automation.AndCondition(
      (New-Object Windows.Automation.PropertyCondition($AE::NameProperty, 'Increment')),
      (New-Object Windows.Automation.PropertyCondition($AE::ControlTypeProperty, [Windows.Automation.ControlType]::Button)))))
    Start-Sleep -Milliseconds 200
  } until ($Btn -or (Get-Date) -gt $Deadline)
  if (-not $Btn) { Fail 'no Increment button' }
  $Btn.GetCurrentPattern([Windows.Automation.InvokePattern]::Pattern).Invoke()
  $Deadline = (Get-Date).AddSeconds(15)
  do {
    $Text = $Win.FindFirst([Windows.Automation.TreeScope]::Descendants,
      (New-Object Windows.Automation.PropertyCondition($AE::AutomationIdProperty, 'CounterText')))
    $Value = if ($Text) { $Text.Current.Name } else { '' }
    Start-Sleep -Milliseconds 200
  } until ($Value -eq 'Count: 1' -or (Get-Date) -gt $Deadline)
  if ($Value -ne 'Count: 1') { Fail "CounterText is '$Value', expected 'Count: 1'" }
  Write-Host "  [ok] Increment -> ViewModel.Count -> CounterText = 'Count: 1' (Binding, Format converter)"

  # Hot reload, as the IDE sends it: the edited MainWindow.xaml through XamlCodeGen, then the app's pipe
  if ($Config -eq 'Debug') {
    # [IO.File] strings: Get-Content adds properties that ConvertTo-Json would write out
    $Edited = [IO.File]::ReadAllText($MainXaml).Replace('Content="Increment"', 'Content="Add one"')
    $Request = Join-Path $env:TEMP "RADWinUI-TestWizard-$($Proc.Id).json"
    @{ path = $MainXaml; xaml = $Edited; pas = [IO.File]::ReadAllText($MainPas); hotreload = $true } | ConvertTo-Json |
      Set-Content $Request -Encoding UTF8
    & (Join-Path $RepoRoot 'bin\XamlCodeGen.exe') --ide-request $Request | Out-Null
    $Answer = Get-Content $Request -Raw -Encoding UTF8 | ConvertFrom-Json
    Remove-Item $Request
    if (-not $Answer.content) { Fail "XamlCodeGen gave no hot reload content: $($Answer.error)" }
    $Bytes = [Text.Encoding]::UTF8.GetBytes((@('RWHR1', 'MainWindow.xaml', $Answer.shape, $Answer.content, $Edited, '') -join [char]0))
    $Client = New-Object IO.Pipes.NamedPipeClientStream('.', "RADWinUI.HotReload.$($Proc.Id)", [IO.Pipes.PipeDirection]::Out)
    $Client.Connect(5000)
    $Client.Write($Bytes, 0, $Bytes.Length)
    $Client.Dispose()
    $Deadline = (Get-Date).AddSeconds(15)
    do {
      $AddOne = $Win.FindFirst([Windows.Automation.TreeScope]::Descendants, (New-Object Windows.Automation.AndCondition(
        (New-Object Windows.Automation.PropertyCondition($AE::NameProperty, 'Add one')),
        (New-Object Windows.Automation.PropertyCondition($AE::ControlTypeProperty, [Windows.Automation.ControlType]::Button)))))
      Start-Sleep -Milliseconds 200
    } until ($AddOne -or (Get-Date) -gt $Deadline)
    if (-not $AddOne) { Fail 'the hot reload did not show the edited button' }
    $Text = $Win.FindFirst([Windows.Automation.TreeScope]::Descendants,
      (New-Object Windows.Automation.PropertyCondition($AE::AutomationIdProperty, 'CounterText')))
    if ($Text.Current.Name -ne 'Count: 1') { Fail "after the hot reload CounterText is '$($Text.Current.Name)', the view model was lost" }
    $AddOne.GetCurrentPattern([Windows.Automation.InvokePattern]::Pattern).Invoke()
    $Deadline = (Get-Date).AddSeconds(15)
    do {
      $Text = $Win.FindFirst([Windows.Automation.TreeScope]::Descendants,
        (New-Object Windows.Automation.PropertyCondition($AE::AutomationIdProperty, 'CounterText')))
      $Value = if ($Text) { $Text.Current.Name } else { '' }
      Start-Sleep -Milliseconds 200
    } until ($Value -eq 'Count: 2' -or (Get-Date) -gt $Deadline)
    if ($Value -ne 'Count: 2') { Fail "after the hot reload the button gives '$Value', expected 'Count: 2'" }
    Write-Host "  [ok] hot reload: the edited button shows, the count stays, the button still counts ('Count: 2')"
  }

  # The second window: opened from the main window, closed by its own Close button
  $Open = $Win.FindFirst([Windows.Automation.TreeScope]::Descendants, (New-Object Windows.Automation.AndCondition(
    (New-Object Windows.Automation.PropertyCondition($AE::NameProperty, 'Open second window')),
    (New-Object Windows.Automation.PropertyCondition($AE::ControlTypeProperty, [Windows.Automation.ControlType]::Button)))))
  if (-not $Open) { Fail 'no Open second window button' }
  $Open.GetCurrentPattern([Windows.Automation.InvokePattern]::Pattern).Invoke()
  $SecondCond = New-Object Windows.Automation.AndCondition($Cond,
    (New-Object Windows.Automation.PropertyCondition($AE::NameProperty, 'SecondWindow')))
  $Deadline = (Get-Date).AddSeconds(15)
  do { $Second = $AE::RootElement.FindFirst([Windows.Automation.TreeScope]::Children, $SecondCond); Start-Sleep -Milliseconds 200 } until ($Second -or (Get-Date) -gt $Deadline)
  if (-not $Second) { Fail 'the second window did not open' }
  $Message = $Second.FindFirst([Windows.Automation.TreeScope]::Descendants,
    (New-Object Windows.Automation.PropertyCondition($AE::AutomationIdProperty, 'Message')))
  if (-not $Message -or $Message.Current.Name -ne 'SecondWindow') { Fail 'the second window does not show its message' }
  Write-Host "  [ok] Open -> SecondWindow shows 'SecondWindow'"
  $Close = $Second.FindFirst([Windows.Automation.TreeScope]::Descendants, (New-Object Windows.Automation.AndCondition(
    (New-Object Windows.Automation.PropertyCondition($AE::NameProperty, 'Close')),
    (New-Object Windows.Automation.PropertyCondition($AE::ControlTypeProperty, [Windows.Automation.ControlType]::Button)))))
  $Close.GetCurrentPattern([Windows.Automation.InvokePattern]::Pattern).Invoke()
  $Deadline = (Get-Date).AddSeconds(15)
  do { $Gone = -not $AE::RootElement.FindFirst([Windows.Automation.TreeScope]::Children, $SecondCond); Start-Sleep -Milliseconds 200 } until ($Gone -or (Get-Date) -gt $Deadline)
  if (-not $Gone) { Fail 'the second window did not close' }
  Write-Host '  [ok] Close (CloseButtonClick by name) -> SecondWindow closed'
  $Win.GetCurrentPattern([Windows.Automation.WindowPattern]::Pattern).Close()
  if (-not $Proc.WaitForExit(15000)) { Fail 'the app did not exit after its window closed' }
  if ($Proc.ExitCode -ne 0) { Fail "the app exited with code $($Proc.ExitCode)" }
  Write-Host '  [ok] closed, exit code 0'
} finally {
  if (-not $Proc.HasExited) { $Proc.Kill() }
}
# 5. Builds the IDE also does: Compile only, and another exe folder
function Invoke-MSBuild([string]$Arguments) {
  cmd /c "`"$(Join-Path $Bds 'bin\rsvars.bat')`" && msbuild `"$ProjectDir\$Name.dproj`" $Arguments /p:Platform=$Platform /nologo /v:minimal" >> $Log 2>&1
  if ($LASTEXITCODE -ne 0) { Fail "MSBuild $Arguments failed (log: $Log)" }
}
$DebugDll = Join-Path $ProjectDir "$Platform\Debug\$Dll"
Remove-Item $DebugDll
Invoke-MSBuild '/t:Make /p:Config=Debug'
if (-not (Test-Path $DebugDll)) { Fail 'Compile (Make) did not run the post-build copy' }
Write-Host '  [ok] Compile (Make) copies the bootstrap DLL'
Invoke-MSBuild '/t:Build /p:Config=Debug "/p:DCC_ExeOutput=.\Custom Out\Bin"'
if (-not (Test-Path (Join-Path $ProjectDir "Custom Out\Bin\$Name.exe")) -or
    -not (Test-Path (Join-Path $ProjectDir "Custom Out\Bin\$Dll"))) { Fail 'another exe folder did not get the exe and the DLL' }
# The folder name does not say the platform: the DLL must still match the exe
$Bytes = [IO.File]::ReadAllBytes((Join-Path $ProjectDir "Custom Out\Bin\$Dll"))
$Machine = [BitConverter]::ToUInt16($Bytes, [BitConverter]::ToInt32($Bytes, 0x3C) + 4)
if ($Machine -ne @{ Win64 = 0x8664; Win32 = 0x14C }[$Platform]) { Fail ("the DLL in another exe folder is for machine 0x{0:X}, not {1}" -f $Machine, $Platform) }
Write-Host '  [ok] another exe folder (with spaces) gets the exe and the bootstrap DLL'

# 6. No DLL next to the exe: the Debug build loads it from the RADWinUI checkout
Invoke-MSBuild '/t:Build /p:Config=Debug'
Remove-Item $DebugDll
$Proc = Start-Process $Exe -PassThru
$null = $Proc.Handle
try {
  $Deadline = (Get-Date).AddSeconds(15)
  $FallbackCond = New-Object Windows.Automation.AndCondition(
    (New-Object Windows.Automation.PropertyCondition($AE::ProcessIdProperty, $Proc.Id)),
    (New-Object Windows.Automation.PropertyCondition($AE::ClassNameProperty, 'WinUIDesktopWin32WindowClass')))
  do { $Win = $AE::RootElement.FindFirst([Windows.Automation.TreeScope]::Children, $FallbackCond)
    Start-Sleep -Milliseconds 200 } until ($Win -or $Proc.HasExited -or (Get-Date) -gt $Deadline)
  if (-not $Win) { Fail 'without the DLL next to the exe, the app did not start (fallback folder)' }
  $Win.GetCurrentPattern([Windows.Automation.WindowPattern]::Pattern).Close()
  if (-not $Proc.WaitForExit(15000) -or $Proc.ExitCode -ne 0) { Fail 'the app did not exit cleanly (fallback run)' }
  Write-Host '  [ok] DLL missing next to the exe: Debug build starts from the fallback folder'
} finally {
  if (-not $Proc.HasExited) { $Proc.Kill() }
}

# 7. The wizard's options: a NavigationView app (Styler, settings page, title bar, data module,
#    languages, icon, Win64 only), a TabView app (dark, Acrylic) and a blank window with the
#    Styler's fixed accent and AI-written content. Each builds, opens its window and exits cleanly.
foreach ($Variant in 'navigation', 'tabs', 'blank-options') {
  if ($Variant -eq 'navigation' -and $Platform -eq 'Win32') { continue } # Win64 only
  $VName = 'Hello' + (Get-Culture).TextInfo.ToTitleCase($Variant).Replace('-', '')
  $VDir = Join-Path $Out $VName
  if (Test-Path $VDir) { Remove-Item -Recurse -Force $VDir }
  & (Join-Path $RepoRoot 'tests\Wizard\Win64\Debug\WizardTest.exe') $RepoRoot $VDir $VName $Variant
  if ($LASTEXITCODE -ne 0) { Fail "WizardTest reported failures for $Variant" }
  $VLog = Join-Path $RepoRoot "build\logs\$VName-$Platform-msbuild.log"
  cmd /c "`"$(Join-Path $Bds 'bin\rsvars.bat')`" && msbuild `"$VDir\$VName.dproj`" /t:Build /p:Config=$Config /p:Platform=$Platform /nologo /v:minimal" > $VLog 2>&1
  if ($LASTEXITCODE -ne 0) { Get-Content $VLog | Select-Object -Last 20; Fail "MSBuild failed for $Variant (log: $VLog)" }
  $VExe = Join-Path $VDir "$Platform\$Config\$VName.exe"
  if (-not (Test-Path $VExe)) { Fail "no $VExe" }
  $Proc = Start-Process $VExe -PassThru
  $null = $Proc.Handle
  try {
    $VCond = New-Object Windows.Automation.AndCondition(
      (New-Object Windows.Automation.PropertyCondition($AE::ProcessIdProperty, $Proc.Id)),
      (New-Object Windows.Automation.PropertyCondition($AE::ClassNameProperty, 'WinUIDesktopWin32WindowClass')))
    $Deadline = (Get-Date).AddSeconds(20)
    do { $Win = $AE::RootElement.FindFirst([Windows.Automation.TreeScope]::Children, $VCond); Start-Sleep -Milliseconds 200 } until ($Win -or $Proc.HasExited -or (Get-Date) -gt $Deadline)
    if (-not $Win) { Fail "the $Variant window did not appear" }
    if ($Win.Current.Name -ne "Variant $Variant") { Fail "the $Variant window is titled '$($Win.Current.Name)'" }
    if ($Variant -ne 'blank-options') {
      # The home page in its frame: the counter works as in the blank window
      $Deadline = (Get-Date).AddSeconds(15)
      do {
        $Btn = $Win.FindFirst([Windows.Automation.TreeScope]::Descendants, (New-Object Windows.Automation.PropertyCondition($AE::AutomationIdProperty, 'IncrementButton')))
        Start-Sleep -Milliseconds 200
      } until ($Btn -or (Get-Date) -gt $Deadline)
      if (-not $Btn) { Fail "the $Variant home page has no Increment button" }
      $Btn.GetCurrentPattern([Windows.Automation.InvokePattern]::Pattern).Invoke()
      $Deadline = (Get-Date).AddSeconds(15)
      do {
        $Text = $Win.FindFirst([Windows.Automation.TreeScope]::Descendants, (New-Object Windows.Automation.PropertyCondition($AE::AutomationIdProperty, 'CounterText')))
        $Value = if ($Text) { $Text.Current.Name } else { '' }
        Start-Sleep -Milliseconds 200
      } until ($Value -eq 'Count: 1' -or (Get-Date) -gt $Deadline)
      if ($Value -ne 'Count: 1') { Fail "the $Variant home page shows '$Value', expected 'Count: 1'" }
    } else {
      $Say = $Win.FindFirst([Windows.Automation.TreeScope]::Descendants, (New-Object Windows.Automation.PropertyCondition($AE::AutomationIdProperty, 'SayButton')))
      if (-not $Say) { Fail 'the AI content is not shown' }
      $Say.GetCurrentPattern([Windows.Automation.InvokePattern]::Pattern).Invoke()
    }
    $Win.GetCurrentPattern([Windows.Automation.WindowPattern]::Pattern).Close()
    if (-not $Proc.WaitForExit(15000)) { Fail "the $Variant app did not exit after its window closed" }
    if ($Proc.ExitCode -ne 0) { Fail "the $Variant app exited with code $($Proc.ExitCode)" }
    Write-Host "  [ok] $Variant`: builds for $Platform, shows its window, closes with exit code 0"
  } finally {
    if (-not $Proc.HasExited) { $Proc.Kill() }
  }
}
Write-Host 'Wizard test PASSED'
exit 0