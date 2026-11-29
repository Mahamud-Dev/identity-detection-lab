\# Privilege Escalation Detection - Microsoft Sentinel



\## Description

Detects when a user is added to an Entra ID directory role, indicating potential privilege escalation.



\## MITRE ATT\&CK

\- Tactic: Privilege Escalation

\- Technique: T1098.003 - Additional Cloud Roles



\## KQL Query



AuditLogs

| where OperationName == "Add member to role"

| where Result == "success"

| extend TargetUser = tostring(TargetResources\[0].userPrincipalName)

| extend RoleName = tostring(TargetResources\[1].displayName)

| project TimeGenerated, TargetUser, RoleName, InitiatedBy





\## Deployment

\- Deployed as a scheduled analytics rule in Microsoft Sentinel

\- Runs every 1 hour against the last 1 hour of audit log data

\- Generates an incident automatically when triggered



\## Data Source

\- Microsoft Entra ID audit logs via diagnostic settings

\- Log Analytics workspace connected to Microsoft Sentinel

