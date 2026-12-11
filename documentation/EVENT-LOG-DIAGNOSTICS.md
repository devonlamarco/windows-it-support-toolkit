\# Event Log Diagnostics



\## Overview



Event Log Diagnostics is a PowerShell script designed to help identify and investigate common Windows system and application issues.



The script retrieves recent error events from the Windows Event Logs and organizes the results into readable sections. It also generates a timestamped text report for documentation and troubleshooting purposes.



\## Features



\- Retrieves the 10 most recent System error events.

\- Retrieves the 10 most recent Application error events.

\- Identifies application crashes using Event ID 1000.

\- Identifies application hangs using Event ID 1002.

\- Displays relevant event information, including timestamps, event IDs, and event providers.

\- Handles empty search results with readable messages.

\- Generates timestamped diagnostic reports in a dedicated Reports folder.



\## Requirements



\- Windows 10 or Windows 11.

\- Windows PowerShell 5.1 or later.

\- Permission to access Windows Event Logs.



\## Usage



1\. Download or clone the repository.

2\. Open PowerShell.

3\. Navigate to the project directory.

4\. Run the script using the following command:



```powershell

.\\EventLogDiagnostics.ps1



5.Review the diagnostic results displayed in PowerShell

6.Open the Reports folder to view the generated timestamped report.



\## Event Identification



The script uses the following Windows Event IDs:



| Event ID | Description |

|---|---|

| 1000 | Application Error (application crash) |

| 1002 | Application Hang (application stops responding) |



System and Application errors are also retrieved using the Windows Event Log error severity level.



\## Report Storage



Generated reports are saved in the `Reports` directory.



Each report includes a timestamp in its filename to prevent previous reports from being overwritten.



\## Disclaimer



This tool is intended for diagnostic and educational purposes. It collects event information but does not automatically repair errors or modify system configurations.



