<#
.SYNOPSIS
    Automates bulk Active Directory user creation and security group assignment from a CSV file.
.DESCRIPTION
    Reads new hire records (FirstName, LastName, Username, Department, Password), provisions accounts
    in the corresponding Organizational Unit (OU), and assigns department-based security groups.
.AUTHOR
    Youssef Karem
#>

Import-Module ActiveDirectory

$CsvPath = "C:\Scripts\NewHires.csv"
$Domain  = "karemit.local"

if (-not (Test-Path $CsvPath)) {
    Write-Warning "CSV file not found at $CsvPath. Exiting."
    exit 1
}

$Users = Import-Csv -Path $CsvPath

foreach ($User in $Users) {
    $FullName = "$($User.FirstName) $($User.LastName)"
    $UPN      = "$($User.Username)@$Domain"
    $OUPath   = "OU=$($User.Department),DC=karemit,DC=local"
    $SecGroup = "SG-$($User.Department)-Users"
    $Password = ConvertTo-SecureString $User.Password -AsPlainText -Force

    try {
        if (Get-ADUser -Filter "SamAccountName -eq '$($User.Username)'" -ErrorAction SilentlyContinue) {
            Write-Host "[SKIPPED] User $($User.Username) already exists." -ForegroundColor Yellow
            continue
        }

        New-ADUser `
            -Name $FullName `
            -GivenName $User.FirstName `
            -Surname $User.LastName `
            -SamAccountName $User.Username `
            -UserPrincipalName $UPN `
            -Department $User.Department `
            -Path $OUPath `
            -AccountPassword $Password `
            -ChangePasswordAtLogon $true `
            -Enabled $true

        Add-ADGroupMember -Identity $SecGroup -Members $User.Username
        Write-Host "[SUCCESS] Provisioned $FullName ($($User.Username)) in $OUPath and added to $SecGroup." -ForegroundColor Green
    }
    catch {
        Write-Host "[ERROR] Failed to provision $($User.Username): $_" -ForegroundColor Red
    }
}
