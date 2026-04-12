$ErrorActionPreference = "Stop"

$DbUrl = $env:DB_URL
if (-not $DbUrl) {
    $DbUrl = "jdbc:mysql://localhost:3306/bankmanagementsystem?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"
}

$DbUser = $env:DB_USER
if (-not $DbUser) {
    $DbUser = "root"
}

$MySqlPassword = $env:DB_PASSWORD
if (-not $MySqlPassword) {
    throw "DB_PASSWORD is not set. Set DB_PASSWORD (and optionally DB_USER, DB_URL) before running run.ps1."
}

New-Item -ItemType Directory -Force out | Out-Null

javac -cp "lib/*" -d out src\ASimulatorSystem\*.java
java "-Ddb.url=$DbUrl" "-Ddb.user=$DbUser" "-Ddb.password=$MySqlPassword" -cp "out;src;lib/*" ASimulatorSystem.Login
