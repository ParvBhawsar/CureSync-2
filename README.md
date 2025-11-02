# CURE SYNC - Skin Condition Identification System

A Java-based login system for CURE SYNC, which identifies common skin conditions and provides relevant remedies.

## Prerequisites

1. Java Development Kit (JDK) 8 or higher
2. MySQL Server (version 5.7 or higher)
3. MySQL Connector/J (JDBC driver for MySQL)

## Setup Instructions

### 1. Database Setup

1. Make sure MySQL server is running on your system
2. Log in to MySQL as root:
   ```
   mysql -u root -p
   ```
   (Enter your MySQL root password when prompted)

3. Run the database setup script:
   ```
   source database_setup.sql
   ```

### 2. Adding MySQL Connector/J

1. Download the MySQL Connector/J from: https://dev.mysql.com/downloads/connector/j/
2. Extract the downloaded .zip or .tar.gz file
3. Copy the `mysql-connector-j-x.x.xx.jar` file to your project directory

### 3. Compiling and Running the Application

1. Open a command prompt in the project directory
2. Compile the Java file:
   ```
   javac -cp ".;mysql-connector-j-x.x.xx.jar" Login.java
   ```
   (Replace x.x.xx with your MySQL Connector/J version)

3. Run the application:
   ```
   java -cp ".;mysql-connector-j-x.x.xx.jar" Login
   ```

## Default Login Credentials

- Username: admin
- Password: admin123

## Features

- Modern, responsive UI with gradient background
- Secure password field
- Database connection testing on startup
- Input validation
- Error handling for database operations
- Cross-platform compatibility

## Troubleshooting

1. **Database Connection Issues**:
   - Ensure MySQL server is running
   - Verify the database credentials in `Login.java`
   - Check if the 'health' database and 'admin' table exist

2. **Class Not Found Exception**:
   - Make sure MySQL Connector/J is in the classpath
   - Verify the JAR file name in the compilation and execution commands

3. **UI Rendering Issues**:
   - Try updating your Java Runtime Environment (JRE)
   - Ensure your system's graphics drivers are up to date

## Security Notes

- Change the default credentials in production
- Consider using environment variables for database credentials
- Implement proper password hashing in production (e.g., BCrypt)
