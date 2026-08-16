# Bulk Add Users to Exchange Online Distribution Group

## Purpose

This document provides two PowerShell methods for adding multiple users to an Exchange Online Distribution Group.

Method 1 uses a PowerShell script with a CSV file and is recommended for adding multiple users.

Method 2 uses manual PowerShell commands and is suitable for adding a small number of users individually.


## Method 1: PowerShell Script

### Purpose

Use this method when you need to add multiple users to an Exchange Online Distribution Group using a CSV file.


### Step 1: Connect to Exchange Online

Run the following command:

```powershell
Connect-ExchangeOnline
```


### Step 2: Prepare the CSV File

Create a CSV file at:

```text
C:\Temp\users.csv
```

CSV format:

```csv
EmailAddress
user1@contoso.com
user2@contoso.com
user3@contoso.com
```

Make sure each user email address is listed in a separate row.


### Step 3: Run the Bulk Add Script

Run the following commands:

```powershell
$Users = Import-Csv "C:\Temp\users.csv"

$Users | ForEach-Object {
    Add-DistributionGroupMember `
        -Identity "group@contoso.com" `
        -Member $_.EmailAddress
}
```

The script reads each email address from the CSV file and adds the users to the specified Distribution Group.


### Step 4: Verify Distribution Group Members

To view all members:

```powershell
Get-DistributionGroupMember -Identity "group@contoso.com"
```


### Step 5: Disconnect from Exchange Online

After completing the task, run:

```powershell
Disconnect-ExchangeOnline -Confirm:$false
```


## Method 2: Manual PowerShell Commands

### Purpose

Use this method when you need to add a small number of users manually without using a CSV file or `.ps1` script.


### Step 1: Connect to Exchange Online

Run:

```powershell
Connect-ExchangeOnline
```


### Step 2: Add the First User

Run:

```powershell
Add-DistributionGroupMember -Identity "group@contoso.com" -Member "user1@contoso.com"
```


### Step 3: Add Additional Users

For example:

```powershell
Add-DistributionGroupMember -Identity "group@contoso.com" -Member "user2@contoso.com"

Add-DistributionGroupMember -Identity "group@contoso.com" -Member "user3@contoso.com"
```

Repeat the same command for additional users as required.


### Step 4: Verify Distribution Group Members

Run:

```powershell
Get-DistributionGroupMember -Identity "group@contoso.com"
```


To verify a specific user:

```powershell
Get-DistributionGroupMember -Identity "group@contoso.com" |
Where-Object {$_.PrimarySmtpAddress -eq "user1@contoso.com"}
```


### Step 5: Disconnect from Exchange Online

Run:

```powershell
Disconnect-ExchangeOnline -Confirm:$false
```


## Important Notes

Replace the following placeholders with your actual values:

- group@contoso.com
- user1@contoso.com
- user2@contoso.com
- user3@contoso.com

Do not publish real customer domains, user email addresses, tenant information, credentials, or other confidential information in a public GitHub repository.


## Requirements

- Exchange Online PowerShell module
- Appropriate Exchange Online permissions
- Access to the target Distribution Group
- CSV file containing user email addresses for Method 1


## Recommended Repository Structure

```text
Exchange-Online/
└── Distribution-Groups/
    ├── Bulk-Add-Users-To-Distribution-Group.ps1
    ├── Add-User-To-Distribution-Group-Manual.txt
    └── README.md
```


## Summary

Method 1: PowerShell Script + CSV
Best for adding multiple users.

Method 2: Manual PowerShell Commands
Best for adding a few users.

## Reference
https://learn.microsoft.com/en-us/answers/questions/5171893/how-to-add-bulk-users-in-distribution-group-in-o36
