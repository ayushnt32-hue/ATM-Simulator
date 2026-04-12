param(
    [string]$Server = "localhost",
    [int]$Port = 3306,
    [string]$User = "root",
    [string]$SqlFile = "database.sql",
    [System.Management.Automation.PSCredential]$DbCredential
)

$ErrorActionPreference = "Stop"
if (-not (Test-Path $SqlFile)) {
    throw "SQL file not found: $SqlFile"
}

if (-not $DbCredential) {
    $envPassword = $env:DB_PASSWORD
    if ($envPassword) {
        $securePassword = ConvertTo-SecureString $envPassword -AsPlainText -Force
        $DbCredential = New-Object System.Management.Automation.PSCredential($User, $securePassword)
    } else {
        $DbCredential = Get-Credential -UserName $User -Message "Enter MySQL credential"
    }
}

$User = $DbCredential.UserName
$plainPassword = $DbCredential.GetNetworkCredential().Password

$mysqlCmd = Get-Command mysql -ErrorAction SilentlyContinue
if (-not $mysqlCmd) {
    throw "MySQL CLI (mysql) was not found in PATH. Install MySQL client tools or add them to PATH."
}

Write-Host "Initializing database from $SqlFile ..."
& mysql --host=$Server --port=$Port --user=$User --password=$plainPassword --execute="source $SqlFile"

if ($LASTEXITCODE -ne 0) {
    throw "Database initialization failed with exit code $LASTEXITCODE"
}

Write-Host "Database initialized successfully."
