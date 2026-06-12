-- Problem 1
-- Show first name and last name concatinated into one column to show their full name

SELECT CONCAT(first_name,' ',last_name) AS full_name
FROM patients

-- Problem 2
-- Display every patient's first_name. Order the list by the length of each name and then by alphabetically.

SELECT first_name
FROM patients
ORDER BY LEN(first_name), first_name

-- Problem 3
-- We want to display each patient's full name in a single column. Their last_name in all upper letters must appear first, then first_name in all lower case letters. Separate the last_name and first_name with a comma. Order the list by the first_name in decending order
-- EX: SMITH,jane

SELECT CONCAT(UPPER(last_name),',',LOWER(first_name)) AS full_name
FROM patients
ORDER BY first_name DESC