\# Failed Login Detection - Splunk



\## Description

Detects multiple failed login attempts against a Windows host, indicating a potential brute force attack.



\## MITRE ATT\&CK

\- Tactic: Credential Access

\- Technique: T1110 - Brute Force



\## SPL Query



index=main source="WinEventLog:Security" EventCode=4625

| stats count by Account\_Name, host, src\_ip

| where count > 5

| sort -count





\## Notes

\- EventCode 4625 = Failed logon attempt on Windows

\- Threshold set to 5 failures to reduce false positives

\- Run against Windows Security event logs in Splunk

