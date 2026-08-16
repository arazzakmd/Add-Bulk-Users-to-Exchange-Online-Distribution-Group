BULK ADD USERS TO EXCHANGE ONLINE DISTRIBUTION GROUP

Purpose:
This document provides two PowerShell methods for adding multiple users to an Exchange Online Distribution Group.


METHOD 1 - POWERSHELL SCRIPT
-----------------------------


File Name:
Bulk-Add-Users-To-Distribution-Group.ps1

PowerShell Script:

Connect-ExchangeOnline

$Users = Import-Csv "C:\Temp\users.csv"

$Users | ForEach-Object {
    Add-DistributionGroupMember `
        -Identity "group@contoso.com" `
        -Member $_.EmailAddress
}

Disconnect-ExchangeOnline -Confirm:$false


CSV FILE FORMAT

Create a CSV file:

C:\Temp\users.csv

CSV content:

EmailAddress
user1@contoso.com
user2@contoso.com
user3@contoso.com

The script will read each email address from the CSV file and add the users to the specified Distribution Group.



METHOD 2 - MANUAL POWERSHELL COMMANDS


This method does not require a .ps1 script or CSV file.

STEP 1 - Connect to Exchange Online

Connect-ExchangeOnline


STEP 2 - Add the First User

Add-DistributionGroupMember -Identity "group@contoso.com" -Member "user1@contoso.com"


STEP 3 - Add the Second User

Add-DistributionGroupMember -Identity "group@contoso.com" -Member "user2@contoso.com"


STEP 4 - Add the Third User

Add-DistributionGroupMember -Identity "group@contoso.com" -Member "user3@contoso.com"


You can repeat the same command for additional users.



VERIFY DISTRIBUTION GROUP MEMBERS


To view all members:

Get-DistributionGroupMember -Identity "group@contoso.com"


To verify a specific user:

Get-DistributionGroupMember -Identity "group@contoso.com" |
Where-Object {$_.PrimarySmtpAddress -eq "user1@contoso.com"}



DISCONNECT FROM EXCHANGE ONLINE


Disconnect-ExchangeOnline -Confirm:$false



IMPORTANT

Replace the following placeholders with the actual values:

group@contoso.com
user1@contoso.com
user2@contoso.com
user3@contoso.com

Do not publish real customer domains, user email addresses, tenant information, credentials, or other confidential information in a public GitHub repository.


RECOMMENDED GITHUB STRUCTURE

Exchange-Online/
└── Distribution-Groups/
    ├── Bulk-Add-Users-To-Distribution-Group.ps1
    └── Add-User-To-Distribution-Group-Manual.txt
