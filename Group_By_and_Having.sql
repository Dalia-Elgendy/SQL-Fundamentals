-- Problem 1
-- Show unique first names from the patients table which only occurs once in the list.

SELECT  first_name
FROM patients
GROUP BY first_name
HAVING COUNT(first_name) = 1

-- Problem 2
-- Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis.

SELECT  patient_id,
		diagnosis
FROM admissions
GROUP BY patient_id, diagnosis
HAVING count(*) > 1
