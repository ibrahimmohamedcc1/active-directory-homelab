#Requires -Modules ActiveDirectory

<#
.SYNOPSIS
    Creates one baseline test user per departmental OU and adds each to its matching security group.
.DESCRIPTION
    Targets homelab.test OUs (IT, HR, Finance, Employees) and security groups
    (IT-Staff, HR-Staff, Finance-Staff, All-Employees).
#>

$DomainDnsName = (Get-ADDomain).DNSRoot
# Prompt for the initial password at run time so no password is stored in this file.
$SecurePassword = Read-Host -Prompt "Enter the initial password for the new users" -AsSecureString

$Users = @(
    @{
        GivenName      = "Alex"
        Surname        = "Mercer"
        SamAccountName = "amercer"
        OUPath         = "OU=IT,DC=homelab,DC=test"
        GroupName      = "IT-Staff"
    },
    @{
        GivenName      = "Jordan"
        Surname        = "Taylor"
        SamAccountName = "jtaylor"
        OUPath         = "OU=HR,DC=homelab,DC=test"
        GroupName      = "HR-Staff"
    },
    @{
        GivenName      = "Morgan"
        Surname        = "Lee"
        SamAccountName = "mlee"
        OUPath         = "OU=Finance,DC=homelab,DC=test"
        GroupName      = "Finance-Staff"
    },
    @{
        GivenName      = "Casey"
        Surname        = "Brooks"
        SamAccountName = "cbrooks"
        OUPath         = "OU=Employees,DC=homelab,DC=test"
        GroupName      = "All-Employees"
    }
)

foreach ($User in $Users) {
    $ExistingUser = Get-ADUser -Filter "SamAccountName -eq '$($User.SamAccountName)'" -ErrorAction SilentlyContinue

    if (-not $ExistingUser) {
        $DisplayName = "$($User.GivenName) $($User.Surname)"
        $UPN = "$($User.SamAccountName)@$DomainDnsName"

        New-ADUser `
            -Name $DisplayName `
            -GivenName $User.GivenName `
            -Surname $User.Surname `
            -SamAccountName $User.SamAccountName `
            -UserPrincipalName $UPN `
            -Path $User.OUPath `
            -AccountPassword $SecurePassword `
            -Enabled $true `
            -ChangePasswordAtLogon $true

        Write-Host "Created user: $DisplayName ($($User.SamAccountName)) in $($User.OUPath)"
    }
    else {
        Write-Host "User already exists: $($User.SamAccountName)"
    }

    Add-ADGroupMember -Identity $User.GroupName -Members $User.SamAccountName -ErrorAction SilentlyContinue
    Write-Host "Ensured membership in group: $($User.GroupName)"
}

# Verify created accounts and group memberships
Get-ADUser -Filter "SamAccountName -in 'amercer','jtaylor','mlee','cbrooks'" |
    Select-Object Name, SamAccountName, Enabled, DistinguishedName
