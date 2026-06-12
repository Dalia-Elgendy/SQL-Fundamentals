-- Problem 1
-- Show how many patients have a birth_date with 2010 as the birth year

SELECT  DISTINCT COUNT(patient_id)
FROM patients
WHERE year(birth_date) = 2010

-- Problem 2
-- Show the total number of admissions

SELECT  COUNT(patient_id)
FROM admissions

-- Problem 3
-- Show the patient id and the total number of admissions for patient_id 579


SELECT  patient_id,
		COUNT(diagnosis) AS total_admissions
FROM admissions
WHERE patient_id = 579

-- Problem 4
-- Show the total amount of male patients and the total amount of female patients in the patients table.
-- Display the two results in the same row.

SELECT
		SUM(CASE WHEN gender= 'M' THEN 1 ELSE 0 END) AS male_count,
		SUM(CASE WHEN gender= 'F' THEN 1 ELSE 0 END) AS female_count
FROM patients

-- Problem 5
-- Show the city and the total number of patients in the city. Order from most to least patients and then by city name ascending.

SELECT  city,
		COUNT(patient_id) AS num_patients
FROM patients
GROUP BY city
ORDER BY COUNT(patient_id) DESC, city

-- Problem 6
-- Show all allergies ordered by popularity. Remove NULL values from query.

SELECT  allergies,
		COUNT(*) AS total_diagnosis
FROM patients
WHERE allergies IS NOT NULL
GROUP BY allergies
ORDER BY total_diagnosis DESC

-- Problem 7
-- Show the province_id(s), sum of height; where the total sum of its patient's height is greater than or equal to 7,000.

SELECT  province_id,
		SUM(height) AS total_height
FROM patients
GROUP BY province_id
HAVING SUM(height) >= 7000

-- Problem 8
-- Show the difference between the largest weight and smallest weight for patients with the last name 'Maroni'

SELECT MAX(weight) - MIN(weight) AS weight_difference
FROM patients
WHERE last_name = 'Maroni'