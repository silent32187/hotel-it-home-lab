# Creates hotel staff accounts from a CSV file and adds each one to its department group.
# Run on DC01 as a domain administrator.
# The department OUs and the "<Department> Staff" groups must exist first.
# The names in staff.csv are made up.

param(
    [string]$CsvPath = "C:\Lab\staff.csv"
)

$domain   = "DC=hotel,DC=internal"
$password = Read-Host "Temporary password for the new accounts" -AsSecureString
$created  = 0
$skipped  = 0
$failed   = 0

foreach ($person in Import-Csv $CsvPath) {
    $username = $person.Username

    if (Get-ADUser -Filter "SamAccountName -eq '$username'") {
        Write-Host "Skipped $username, the account already exists" -ForegroundColor Yellow
        $skipped++
        continue
    }

    $user = @{
        Name                  = "$($person.FirstName) $($person.LastName)"
        DisplayName           = "$($person.FirstName) $($person.LastName)"
        GivenName             = $person.FirstName
        Surname               = $person.LastName
        SamAccountName        = $username
        UserPrincipalName     = "$username@hotel.internal"
        Department            = $person.Department
        Path                  = "OU=$($person.Department),$domain"
        AccountPassword       = $password
        ChangePasswordAtLogon = $true
        Enabled               = $true
    }

    try {
        New-ADUser @user -ErrorAction Stop
        Add-ADGroupMember -Identity "$($person.Department) Staff" -Members $username -ErrorAction Stop
        Write-Host "Created $username in $($person.Department)" -ForegroundColor Green
        $created++
    }
    catch {
        Write-Host "Problem with ${username}: $($_.Exception.Message)" -ForegroundColor Red
        $failed++
    }
}

Write-Host ""
Write-Host "Created: $created   Skipped: $skipped   Problems: $failed"
