# ATM Simulator System

A Java-based Automated Teller Machine (ATM) simulator with a graphical user interface (Swing) and MySQL database backend. This project demonstrates account management, transactions, and secure authentication.

## Features

- **User Authentication**: Card number and PIN-based login system
- **Account Management**: Multi-step signup process with personal and account details
- **Transactions**:
  - Deposit cash
  - Withdraw cash (with balance validation)
  - Fast cash withdrawal (preset amounts)
  - Balance inquiry
  - Mini statement
- **Security**: PIN change functionality with password field protection
- **Database Integration**: Real-time transaction logging with MySQL
- **GUI**: User-friendly Swing interface with ATM-themed design

## Technologies Used

- **Language**: Java (JDK 8+)
- **Database**: MySQL 5.7+
- **Libraries**:
  - JDBC (MySQL Connector/J 8.4.0)
  - JCalendar 1.4 (for date picker in signup)
  - Swing (built-in Java GUI framework)
- **Build Tool**: Apache Ant
- **IDE**: NetBeans (compatible), VS Code (with Java Extensions)

## Project Structure

```
ATM-Simulator-System/
├── src/ASimulatorSystem/          # Java source files
│   ├── Conn.java                  # MySQL connection handler
│   ├── Login.java                 # Login screen
│   ├── Signup.java                # Account signup (page 1)
│   ├── Signup2.java               # Account signup (page 2)
│   ├── Signup3.java               # Account signup (page 3)
│   ├── Transactions.java          # Transaction menu
│   ├── Deposit.java               # Deposit transaction
│   ├── Withdrawl.java             # Withdrawal transaction
│   ├── FastCash.java              # Fast cash withdrawal
│   ├── BalanceEquiry.java         # Balance inquiry
│   ├── MiniStatement.java         # Transaction history
│   ├── Pin.java                   # PIN change
│   └── icons/                     # GUI images
├── lib/                           # External JAR libraries
│   ├── mysql-connector-j-8.4.0.jar
│   └── jcalendar-1.4.jar
├── database.sql                   # MySQL schema
├── run.ps1                        # Launch script (PowerShell)
├── init-db.ps1                    # Database initialization script
├── RUNNING.md                     # Detailed run instructions
└── README.md                      # This file
```

## Setup Instructions

### Prerequisites

- **Java**: JDK 8 or higher installed
- **MySQL**: MySQL Server 5.7+ running locally
- **Git**: For version control

### 1. Database Setup

First, initialize the MySQL database:

```powershell
$env:DB_PASSWORD = "@Ayush08"
.\init-db.ps1 -User root
```

This creates:
- Database: `bankmanagementsystem`
- Tables: `signup`, `signup2`, `signup3`, `login`, `bank`

**Note**: Ensure MySQL is running and adjust the password if needed.

### 2. Application Setup

Clone or navigate to the project directory:

```powershell
cd ATM-Simulator-System
```

### 3. Compile and Run

Use the provided PowerShell script with your database credentials:

```powershell
$env:DB_USER = "root"
$env:DB_PASSWORD = "@Ayush08"
.\run.ps1
```

**Optional**: Override the default database URL:

```powershell
$env:DB_URL = "jdbc:mysql://localhost:3306/bankmanagementsystem?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"
$env:DB_USER = "root"
$env:DB_PASSWORD = "@Ayush08"
.\run.ps1
```

The application will compile and launch the Login window.

## Usage

### Creating a New Account

1. Click **SIGN UP** on the login screen
2. Fill in personal details (Page 1) → Click **Next**
3. Fill in additional details (Page 2) → Click **Next**
4. Select account type and services (Page 3) → Click **Submit**
5. Your account details will be generated and stored

### Logging In

1. Enter card number and PIN
2. Click **SIGN IN**

### Performing Transactions

After login, select from the transaction menu:
- **DEPOSIT**: Add funds to your account
- **CASH WITHDRAWL**: Withdraw cash (validates balance)
- **FAST CASH**: Select preset withdrawal amounts
- **MINI STATEMENT**: View recent transactions
- **PIN CHANGE**: Update your PIN
- **BALANCE ENQUIRY**: Check current balance
- **EXIT**: Logout

## Database Configuration

The application reads database credentials from environment variables in this order:

1. **DB_URL**: JDBC connection string (default: `jdbc:mysql://localhost:3306/bankmanagementsystem?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC`)
2. **DB_USER**: MySQL username (default: `root`)
3. **DB_PASSWORD**: MySQL password (required - no default)

These are passed to Java via JVM properties (`-Ddb.url`, `-Ddb.user`, `-Ddb.password`).

## Troubleshooting

### "Access denied for user 'root'@'localhost'"

- Verify your MySQL root password is correct
- Check that MySQL server is running: `mysqld` should be in Task Manager or Services
- Ensure the root user has local login permissions in MySQL

### "MySQL CLI (mysql) was not found in PATH"

- Install MySQL client tools or add MySQL bin folder to PATH
- Example: `C:\Program Files\MySQL\MySQL Server 8.0\bin`

### "Class not found: com.mysql.cj.jdbc.Driver"

- Verify `lib/mysql-connector-j-8.4.0.jar` exists
- Ensure the JAR is included in the classpath during compilation and execution

### Swing App Opens But No Login Screen

- Check the console for connection errors
- Ensure database is initialized with correct credentials
- Verify JVM properties are being passed correctly

## Database Schema

### Tables

**signup**: Personal information
```sql
form_no, name, father_name, dob, gender, email, marital_status, address, city, pincode, state
```

**signup2**: Additional details
```sql
form_no, religion, category, income, education, occupation, pan, aadhar, senior_citizen, existing_account
```

**signup3**: Account details
```sql
form_no, account_type, card_number, pin, services
```

**login**: Credentials
```sql
cardno, pin, form_no
```

**bank**: Transactions
```sql
pin, date, type (Deposit/Withdrawl), amount
```

## Development Notes

- All SQL queries should use `PreparedStatement` for security
- Password fields use `JPasswordField` for secure input
- Connection is managed centrally in `Conn.java`
- Use environment variables for configuration to avoid hardcoding credentials

## Future Enhancements

- Multi-currency support
- Transaction history export (PDF/CSV)
- Admin dashboard for account management
- Two-factor authentication
- Mobile app integration
- Real-time balance notifications

## License

This project is provided as-is for educational purposes.

## Author

Developed and maintained by contributors to the ATM Simulator System project.

---

**Last Updated**: April 2026

For issues or questions, refer to the inline code documentation or contact the project maintainer.
