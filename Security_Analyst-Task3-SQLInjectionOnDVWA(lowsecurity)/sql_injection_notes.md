### Cleanly Formatted `sql_injection_notes.md`

# SQL Injection Payload Log and Analysis

- **Target Application:** Damn Vulnerable Web Application (DVWA) — SQL Injection
- **Environment:** Local Kali Linux
- **Security Level:** Low

## Summary of Findings

- **Boolean/tautology payload (`' OR '1'='1`):** Returned multiple user records from the `users` table because the payload closed the `user_id` string early and added an always-true condition.
- **Additional tested payloads:** `' OR 1=1 --` and `' OR '1'='1' #` also returned records from the `users` table.

## Payload Log

### Attempt 1: Baseline Normal Input

- **Payload / Input:** `1`
- **Screenshot:** `screenshots/normal.png`
- **Observed Output:** Single user ID `1` record.
- **Why It Behaved This Way:** `1` matches the expected input format for `user_id`, so the query only returns matching row(s) for ID `1`.

### Attempt 2: Classic Boolean Payload

- **Payload / Input:** `' OR '1'='1`
- **Screenshot:** `screenshots/payload1.png`
- **Observed Output:** List of users' first names and last names.
- **Why It Behaved This Way:** The leading `'` closes the `user_id` string early, and `OR '1'='1` makes the `WHERE` condition evaluate to true across multiple rows instead of restricting results to ID `1`.

### Attempt 3: Second / Additional Payload

- **Payload / Input:** `' OR 1=1 --`
- **Screenshot:** `screenshots/payload2.png`
- **Observed Output:** List of users with first names and last names.
- **Why It Behaved This Way:** The payload breaks out of a single-quoted SQL string literal, adds an always-true condition (`1=1`), and uses `--` (followed by whitespace in SQL comment syntax) to comment out the rest of the original query.

### Attempt 4: Hash Comment Payload

- **Payload / Input:** `' OR '1'='1' #`
- **Screenshot:** `screenshots/payload3.png`
- **Observed Output:** List of users with first names and last names.
- **Why It Behaved This Way:** The payload breaks out of a single-quoted SQL string literal, adds an always-true condition, and uses `#` to comment out the rest of the original query to avoid a syntax error.

## Key Takeaways

1. **String concatenation creates the flaw:** Directly inserting user input into a SQL query lets special characters (`'`, keywords, or comments) change query logic.
2. **Output depends on both query and display code:** Even when a query runs, the page only shows what the backend selects and chooses to render.
3. **Fix:** Replace string-built SQL queries with **parameterised queries (prepared sta
