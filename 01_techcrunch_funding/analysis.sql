1. Row count

SELECT COUNT(*) FROM techcrunch;

2. Check duplicate in primary key candidate

SELECT fund_id, COUNT(*)
FROM techcrunch
GROUP BY fund_id
HAVING COUNT(*) > 1;

3. Company frequency

SELECT company, COUNT(*) AS total_funds
FROM techcrunch
GROUP BY company
ORDER BY total_funds DESC;

4. Total Funding Per Company

SELECT company, SUM(raisedAmt) AS total_raised
FROM techcrunch
GROUP BY company
ORDER BY total_raised DESC;

5.Answer to below questions:

# Question 1.  a)Check Primary Keys
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT fund_id) AS unique_fund_id FROM techcrunch;
# As total number of rows is equals to unique fund id, henceforth fund_id is the primary key for question 1.

# b) Bad primary key example would be company, state and date, as it can raised multiple rounds in same state on same dates and so repetition cannot be unique.
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT company) AS unique_company FROM techcrunch;
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT state) AS unique_state FROM techcrunch;
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT fundedDate) AS unique_date FROM techcrunch;

# Question 2. Does it satisfy 1NF? Why or Why not?
# Answer 2. 1NF requires:
# - No repeating groups
# - No arrays/lists inside a cell
# - Every column contains atomic values, looking at the table, every column contain single value. Hence it is 1NF.alter

# Question 3. Does it satisfy 2NF? Why or Why not?
# Answer 3. Yes, table is already in 1NF and because the primary key consists of a single attribute (fund_id), and all non-key attributes depend on the entire key.

# Question 4. Does it satisfy 3NF? Why or Why not?
# Answer 4. No, the table does not satisfy 3NF because company-related attributes (category, city, state, numEmps) depend on company rather than directly on the primary key fund_id.

# By running this final query states that fund_id is primary key.
SELECT fund_id, COUNT(*)
FROM techcrunch
GROUP BY fund_id
HAVING COUNT(*) > 1;
