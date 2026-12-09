
Import-Module ActiveDirectory -ErrorAction Stop

$CsvPath = Join-Path $PSScriptRoot "Users-Sample.csv"
$LogPath = Join-Path $PSScriptRoot "ADUser-Creation.log"
$TargetOU = "OU=AzureLab_Users,DC=corp,DC=test"
$TargetGroup = "GG_AzureLab_Users"

if (-not (Test-Path $CsvPath)) {
    throw "CSV file not found: $CsvPath"
}

$Users = Import-Csv -Path $CsvPath
$Password = Read-Host "Enter temporary password" -AsSecureString

foreach ($User in $Users) {
    try {
        $ExistingUser = Get-ADUser -Filter "SamAccountName -eq '$($User.SamAccountName)'"

        if ($ExistingUser) {
            Add-Content $LogPath "$(Get-Date) | SKIPPED | $($User.SamAccountName) | Already exists"
            continue
        }

        New-ADUser `
            -SamAccountName $User.SamAccountName `
            -GivenName $User.GivenName `
            -Surname $User.Surname `
            -Name "$($User.GivenName) $($User.Surname)" `
            -UserPrincipalName $User.UserPrincipalName `
            -Path $TargetOU `
            -AccountPassword $Password `
            -Enabled $true `
            -ChangePasswordAtLogon $true `
            -ErrorAction Stop

        Add-ADGroupMember -Identity $TargetGroup -Members $User.SamAccountName -ErrorAction Stop

        Add-Content $LogPath "$(Get-Date) | SUCCESS | $($User.SamAccountName)"
    }
    catch {
        Add-Content $LogPath "$(Get-Date) | ERROR | $($User.SamAccountName) | $($_.Exception.Message)"
    }
}
