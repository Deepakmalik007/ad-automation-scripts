# Get-ADUser-Report.ps1
#This script retrieves all active directory users and exports them to a csv file.

Import-Module ActiveDirectory

$Users = Get-ADUser -Filter * -Property Enabled

$Users | Select-Object Name, SamAccountName, Enabled | Export-Csv -Path "C:\AD_User_Report.csv" -NoTypeInformation

Write-Host "Active Directory user report exported successfully."