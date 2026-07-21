# Windows Patch Compliance Lab

## Overview

This project is a PowerShell automation lab designed to model a Windows patch-management and vulnerability-remediation workflow.

The lab uses Active Directory and PowerShell remoting to discover approved Windows endpoints, collect system information, evaluate patch and endpoint-protection status, and generate compliance reports.

## Current Environment

- Windows Server domain controller
- Active Directory Domain Services
- DNS
- Patch-Test organizational unit
- Windows 11 domain-joined endpoint
- PowerShell 5.1
- Windows Remote Management (WinRM)

## Current Features

- Retrieves approved patch targets from the Patch-Test OU
- Collects computer names, DNS hostnames, operating systems, and account status
- Uses Active Directory instead of manually entered computer lists
- Includes error handling and verbose output
- Does not make changes to endpoints

## Planned Features

- Network and WinRM connectivity testing
- Operating-system and disk-space inventory
- Installed Windows update auditing
- Pending-reboot detection
- Microsoft Defender health checks
- Patch-compliance status
- CSV and HTML reporting
- Audit and controlled remediation modes
- Scheduled execution and logging

## Lab Safety

This project is built and tested only in a personal homelab environment. It contains no company credentials, production information, customer data, or internal system details.