\# Identity Detection Lab



Home lab documenting identity-focused detection engineering across Microsoft Entra ID, Microsoft Sentinel, Splunk, and Active Directory.



\## Structure



\- `bash/` - Bash scripting for log analysis (fail2ban log parser)

\- `splunk/` - Splunk detection rules (failed login / brute force detection)

\- `kql/` - KQL detection rules for Microsoft Sentinel (privilege escalation detection)



\## Lab Environment



\- Microsoft Entra ID (Free tier) - tenant, users, groups, role assignments

\- Microsoft Sentinel - connected to Entra ID audit logs via diagnostic settings

\- Splunk - Windows Security event log ingestion

\- Active Directory - on-premises home lab



\## Detection Rules



| Rule | Platform | MITRE Technique |

|------|----------|-----------------|

| Failed Login Detection | Splunk | T1110 - Brute Force |

| Privilege Escalation - Role Assignment Detected | Microsoft Sentinel | T1098.003 - Additional Cloud Roles |

