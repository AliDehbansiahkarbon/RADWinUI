# Stride

A physiotherapy clinic's app made with Delphi and WinUI 3, on frosted glass. The window has an Acrylic backdrop that lets the desktop show through, and the cards are glass over light that drifts slowly behind them. It covers a clinic's day: who comes next, the week's schedule, patient records, insurer authorizations, home exercises and billing.

Open `samples\Stride\Stride.dproj` in RAD Studio 13 and run Win64. Or, from the repository root:

```powershell
.\scripts\Build.ps1 -Project samples\Stride\Stride.dpr -Config Release
.\samples\Stride\Win64\Release\Stride.exe
```

## What to try

- **The glass.** An Acrylic window backdrop with the desktop showing through, `AcrylicBrush` glass cards over slowly drifting light, and a glass sidebar whose selection pill slides to the page you pick. The sidebar has sub-items and badges, and collapses to an icon rail with tooltips.
- **Patient search.** Type in the sidebar's search box to find a patient.
- **Check-ins.** While the front desk is live, a toast shows when a patient checks in.
- **Overview.** The day's KPIs, a sessions chart, a ring for the plan goals reached, the next visits and the team.
- **Schedule.** A week strip, four therapist columns with a line at the current time, and a booking panel that offers the free times.
- **Patients.** Filters, and a record with a pain chart, the treatment phases, the home exercises and a discharge.
- **Authorizations.** A chart by week, a ring for the renewed ones, and renew one or all.
- **Exercises.** Area chips, a search, and assign an exercise to a patient.
- **Billing.** The invoices, six months of revenue, the payers, record a payment, send reminders, and export the invoices as CSV.
- **Settings.** The theme, five scenes (Windows accent, Coral, Lagoon, Iris and Amber), the strength of the glass, how much of the desktop shows through, motion, and the live front desk. Stride saves them under `HKCU\Software\RADWinUI\Stride`.

`-page:N` on the command line opens a page (0 Overview to 6 Settings), `-collapsed` starts with the sidebar folded to icons, and `-nolive` turns the live front desk off.

## Theme and accent

- **Settings > Theme** offers System default, Dark and Light. System default follows the Windows app mode.
- **Windows accent**, the default scene, takes its colours from the Windows accent colour. When you change the accent in Windows, Stride follows within a couple of seconds.
- **Coral, Lagoon, Iris and Amber** are fixed colours that stay the same whatever the Windows accent.
- `-dark` and `-light` on the command line force a theme for that run. The saved choice does not change.

## How it is made

- `MainWindow.xaml` has the sidebar and a frame for the pages. `OverviewPage`, `SchedulePage`, `PatientsPage`, `AuthorizationsPage`, `ExercisesPage`, `BillingPage` and `SettingsPage` are pages: a `.xaml` file with its `.pas` unit each.
- Each page carries the shared resources (the glass brushes and the scene colours) in its own `Page.Resources`, so the designer renders it as it looks at run time.
- `ClinicTheme.pas` holds the scenes and the saved settings. `ApplyLook` recolours the brushes in place for the theme and the scene, so whatever uses them changes at once.
- `ClinicData.pas` generates all the data in memory, with no database: patients, visits, authorizations, exercises and invoices. A `TWinUITimer` plays the live front desk.

## Automated check

`scripts\Test-Samples.ps1` starts Stride and checks that the sidebar shows the clinic and its pages.
