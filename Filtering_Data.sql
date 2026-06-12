-- Problem 1
-- Show first name, last name, and gender of patients whose gender is 'M'

SELECT  first_name,
        last_name,
        gender
FROM patients
WHERE gender='M'

-- Problem 2
-- Show first name of patients that start with the letter 'C'

SELECT  first_name
FROM patients
WHERE first_name LIKE 'C%'

-- Problem 3
-- Show first name and last name of patients that weight within the range of 100 to 120 (inclusive)

SELECT  first_name,
        last_name
FROM patients
WHERE weight BETWEEN 100 AND 120

-- Problem 4
-- Show all columns for patients who have one of the following patient_ids:1,45,534,879,1000

SELECT  *
FROM patients
WHERE patient_id IN (1,45,534,879,1000)

-- Problem 5
-- Write a query to find the first_name, last name and birth date of patients who has height greater than 160 and weight greater than 70

SELECT  first_name,
	    last_name,
        birth_date
FROM patients
WHERE height > 160 AND weight > 70

-- Problem 6
-- Write a query to find list of patients first_name, last_name, and allergies where allergies are not null and are from the city of 'Hamilton'

SELECT  first_name,
	    last_name,
        allergies
FROM patients
WHERE allergies IS NOT NULL AND city= 'Hamilton'

-- Problem 7
-- Show all the columns from admissions where the patient was admitted and discharged on the same day

SELECT *
FROM admissions
WHERE admission_date=discharge_date

-- Problem 8
-- Based on the cities that our patients live in, show unique cities that are in province_id 'NS'

SELECT DISTINCT city AS unique_cities
FROM patients
WHERE province_id='NS'

-- Problem 9
-- Show patient_id and first_name from patients where their first_name start and ends with 's' and is at least 6 characters long.

SELECT  patient_id,
	    first_name
FROM patients
WHERE first_name LIKE 's____%s'

-- Problem 10
-- Show first and last name, allergies from patients which have allergies to either 'Penicillin' or 'Morphine'. Show results ordered ascending by allergies then by first_name then by last_name.

SELECT  first_name,
	    last_name,
        allergies
FROM patients
WHERE allergies IN ('Penicillin' , 'Morphine')
ORDER BY allergies, first_name, last_name

-- Problem 11
-- Show all patient's first_name, last_name, and birth_date who were born in the 1970s decade. Sort the list starting from the earliest birth_date.

SELECT  first_name,
	    last_name,
        birth_date
FROM patients
WHERE YEAR(birth_date) BETWEEN 1970 AND 1979
ORDER BY birth_date

-- Problem 12
-- Show unique birth years from patients and order them by ascending.

SELECT DISTINCT YEAR(birth_date) AS birth_years
FROM patients
ORDER BY birth_years