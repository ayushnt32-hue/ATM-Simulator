# ATM Simulator: SQL + Run Guide

## 1) Start MySQL and create tables
Run this from project root:

```powershell
.\init-db.ps1 -User root -Password @Ayush08
```

If your MySQL password is different, pass it in the command.

## 2) Run the Java app with DB config

```powershell
$env:DB_USER = "root"
$env:DB_PASSWORD = "@Ayush08"
\.\run.ps1
```

The script is non-interactive. If `DB_PASSWORD` is missing, it exits with an error.

Default DB URL used by app:

`jdbc:mysql://localhost:3306/bankmanagementsystem?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC`

You can override it:

```powershell
$env:DB_URL = "jdbc:mysql://localhost:3306/bankmanagementsystem?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"
$env:DB_USER = "root"
$env:DB_PASSWORD = "@Ayush08"
\.\run.ps1
```

## 3) Common issues
- `Access denied for user`: wrong MySQL username/password.
- `Communications link failure`: MySQL server is not running or wrong host/port.
- `mysql was not found in PATH`: install MySQL client tools or add MySQL bin folder to PATH.
- `ClassNotFoundException: com.mysql.cj.jdbc.Driver`: ensure `lib/mysql-connector-j-8.4.0.jar` exists.

## 4) Notes
- Libraries are already included in `lib/`.
- SQL schema is in `database.sql`.
- App entry point is `ASimulatorSystem.Login`.
