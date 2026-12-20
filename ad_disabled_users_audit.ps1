# Exports all disabled Active Directory users to a clean CSV report
$OutputPath = "C:\Reports\Disabled_AD_Users.csv"
New-Item -ItemType Directory -Force -Path "C:\Reports" | Out-Null

Get-ADUser -Filter {Enabled -eq $false} -Properties LastLogonDate |
    Select-Object Name, SamAccountName, Enabled, LastLogonDate |
    Export-Csv -Path $OutputPath -NoTypeInformation

Write-Host "Audit report saved to $OutputPath"