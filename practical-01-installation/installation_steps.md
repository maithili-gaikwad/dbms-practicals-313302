# Practical 1: Install Database Software (Oracle Database XE)

## Aim
Install and verify Oracle Database Express Edition (XE) and SQL*Plus / SQL Developer.

## System Requirements
- Operating System: Windows 10/11 (64-bit) or Linux (64-bit)
- RAM: Minimum 2 GB (4 GB recommended)
- Disk Space: Minimum 10 GB free space

## Installation Steps (Windows)
1. Download **Oracle Database 21c Express Edition (XE)** for Windows x64 from the official Oracle website.
2. Extract the downloaded ZIP archive to a local folder.
3. Right-click `setup.exe` and select **Run as administrator**.
4. Click **Next** on the Welcome screen.
5. Accept the License Agreement and click **Next**.
6. Choose the destination folder (default: `C:\app\<user>\product\21c\`) and click **Next**.
7. Enter and confirm a password for the `SYS`, `SYSTEM`, and `PDBADMIN` accounts, then click **Next**.
8. Review the installation summary and click **Install**.
9. Wait for the database configuration to complete and note the connection details:
   - Multitenant container database: `localhost:1521`
   - Pluggable database: `localhost:1521/XEPDB1`
10. Click **Finish**.

## Connecting via SQL*Plus
Open Command Prompt or PowerShell and connect as `SYSTEM`:

```bash
sqlplus system/<password>@localhost:1521/XEPDB1
```

## Verification Queries

```sql
SELECT banner FROM v$version;

SELECT instance_name, status FROM v$instance;

SHOW USER;

SELECT SYSDATE FROM dual;
```
