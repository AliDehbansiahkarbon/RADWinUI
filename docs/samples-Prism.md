# Prism

A sales workspace made with Delphi and WinUI 3, in ten gem themes. It covers a sales team's day: the pipeline, the deals, the conversations with customers, contacts and companies, the calendar and the reports.

Open `samples\Prism\Prism.dproj` in RAD Studio 13 and run Win64 or Win32. Or, from the repository root:

```powershell
.\scripts\Build.ps1 -Project samples\Prism\Prism.dpr -Config Release
.\samples\Prism\Win64\Release\Prism.exe
```

## What to try

- **The gems.** Settings offers ten gem themes from Sapphire to Diamond, and one more that follows the Windows accent. Each comes in a dark and a light appearance, and the Appearance choice is System default, Dark or Light. Every page keeps its brushes in its own resources, so Design shows it as it runs, and a new gem recolours them in place.
- **Navigation.** The sidebar opens, folds to icons, or gives way to a floating dock at the bottom of the window (Settings, Navigation).
- **Home.** A pipeline funnel and an assistant panel.
- **Deals.** A board of deals by stage.
- **Conversations, Contacts and Companies.** The people and the companies behind the deals.
- **Calendar and Reports.** The week ahead and the numbers behind it.

## How it is made

- `PrismTheme.pas` holds the gems and recolours the brushes of every page.
- `PrismData.pas` holds the sample data.
- Each page is a RADWinUI page (`HomePage.xaml`, `DealsPage.xaml` and so on) with its own Pascal unit.
