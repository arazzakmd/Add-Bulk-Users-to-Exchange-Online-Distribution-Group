# Bulk Add Users to Exchange Online Distribution Group

Connect-ExchangeOnline

$Users = Import-Csv "C:\Temp\users.csv"

$Users | ForEach-Object {
    Add-DistributionGroupMember `
        -Identity "group@contoso.com" `
        -Member $_.EmailAddress
}

Disconnect-ExchangeOnline -Confirm:$false
