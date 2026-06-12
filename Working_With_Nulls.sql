-- Problem 1 --
-- Show first name and last name of patients who does not have allergies. (null) --

SELECT  first_name,
		last_name
FROM patients
WHERE allergies IS NULL

-- Problem 2 --
-- Update the patients table for the allergies column. If the patient's allergies is null then replace it with 'NKA' --

UPDATE patients
SET allergies='NKA' WHERE allergies IS NULL