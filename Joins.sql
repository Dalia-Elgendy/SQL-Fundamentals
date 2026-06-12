-- Problem 1
-- Show first name, last name, and the full province name of each patient. Example: 'Ontario' instead of 'ON'

SELECT  pa.first_name,
		pa.last_name,
        pn.province_name
FROM patients AS pa
LEFT join province_names AS pn
ON pa.province_id=pn.province_id

-- Problem 2
-- Show patient_id, first_name, last_name from patients whos diagnosis is 'Dementia'.
-- Primary diagnosis is stored in the admissions table.

SELECT  p.patient_id,
		p.first_name,
        p.last_name
FROM patients AS p
RIGHT JOIN admissions AS a
ON p.patient_id=a.patient_id
WHERE a.diagnosis = 'Dementia'