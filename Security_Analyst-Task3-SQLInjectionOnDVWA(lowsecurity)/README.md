# DVWA SQL Injection Lab

- **Target Application:** Damn Vulnerable Web Application (DVWA) — SQL Injection
- **Environment:** Local Kali Linux
- **Security Level:** Low

## What Is SQL Injection (SQLi)

**SQL Injection** is a web security flaw where user input gets pasted directly into a database query without separating data from SQL commands.

Normally, a website uses SQL to talk to its database—for example, checking a user ID:

```sql
SELECT first_name, last_name FROM users WHERE user_id = '$id';

```

## How It Works

When user input is placed straight inside single quotes in a query (`'$id'`), special characters like single quotes (`'`), operators (`OR`), or comment markers (`--`, `#`) can change what the database executes:

* **Normal input (`1`):** The database looks for a record where `user_id` is `1`:
```sql
SELECT first_name, last_name FROM users WHERE user_id = '1';

```


* **Injection input (`' OR '1'='1`):** The database evaluates the altered `WHERE` condition and returns matching rows beyond a single user ID.



## Why the Injection Payload Works

When `' OR '1'='1` is inserted into the query:

```sql
SELECT first_name, last_name FROM users WHERE user_id = '' OR '1'='1';

```

* The first single quote (`'`) closes the `user_id` text early.
* `OR '1'='1'` adds a condition that is always true (`'1'` always equals `'1'`).
* Because of `OR`, rows do not have to match a specific `user_id` to satisfy the filter, causing the query to return multiple user records.



## What It Can Cause or Expose

* **Confidentiality impact:** Attackers may read sensitive records such as usernames, emails, and other data across accessible database tables depending on query and permission scope.


* **Integrity and impact:** Attackers may bypass authentication checks or modify/delete data, exposing personal information and damaging user trust and business reputation.


* **Tested payloads in this lab:** Along with `' OR '1'='1`, additional payloads (`' OR 1=1 --` and `' OR '1'='1' #`) were tested at Security Level Low and documented in `sql_injection_notes.md`.



## How to Overcome SQLi

Developers prevent SQL Injection by using **prepared statements** (parameterised queries) so user input is treated strictly as data values—never as SQL commands, operators (`OR`), or comments (`--`, `#`):

```
// Vulnerable (string concatenation)
$sql = "SELECT first_name, last_name FROM users WHERE user_id = '$id'";

// Safer (prepared statement with named parameter)
$stmt =$pdo->prepare('SELECT first_name, last_name FROM users WHERE user_id = :id');
$stmt->execute(['id' =>$id]);
$rows =$stmt->fetchAll();

```
