
/*testing overlapping facility_ids between earlier and 
later years*/


SELECT DISTINCT
  a.facility_id,
  CASE 
    WHEN b.facility_id IS NOT NULL THEN 'Yes' 
    ELSE 'No' 
  END AS in_2016_dataset
FROM hcahps_2024 a
LEFT JOIN (
  SELECT DISTINCT facility_id 
  FROM hcahps_2017
) b
  ON a.facility_id= b.facility_id;

  
WITH id_flags AS (
SELECT DISTINCT
  a.facility_id,
  CASE 
    WHEN b.facility_id IS NOT NULL THEN 'Yes' 
    ELSE 'No' 
  END AS in_2016_dataset
FROM hcahps_2024 a
LEFT JOIN (
  SELECT DISTINCT facility_id 
  FROM hcahps_2017
) b
  ON a.facility_id= b.facility_id
)

SELECT 
  in_2016_dataset,
  COUNT(*) AS id_count
FROM id_flags
GROUP BY in_2016_dataset;


-- COLUMNS NEEDED IN DATA FILE FOR TABLEAU 
/* 

facility id
facility name
city
state
zip_code
hcahps_measure_id
hcahps_question
hcahps_answer_description
hcaphs_answer_percent
star_rating
num_completed_surveys
survey_response_rate_percent
year - calculated in sql with "start_date"
++ hospital type from hospital general information_2024 data
**hospital size = calculate from "num_completed_surveys" and "survey_response_rate_percent" in tableau/python
**region = categorize the "state" column in tableau/python

*/



CREATE TABLE "hospital_database"."public".hcahps_tableau_file AS

-- UNION HCAHPS for all 10 years + Hospital_Type

WITH h10 AS (
    SELECT *  -- Get hcahps data from 2016
    FROM hcahps_2016
    UNION ALL
    SELECT *  -- Get hcahps data from 2017
    FROM hcahps_2017
    UNION ALL
    SELECT *  -- Get hcahps data from 2018
    FROM hcahps_2018
    UNION ALL
    SELECT *  -- Get hcahps data from 2019
    FROM hcahps_2019
    UNION ALL  
    SELECT *  -- Get hcahps data from 2020
    FROM hcahps_2020
    UNION ALL  
    SELECT *  -- Get hcahps data from 2021
    FROM hcahps_2021
    UNION ALL
    SELECT *  -- Get hcahps data from 2022
    FROM hcahps_2022
    UNION ALL  
    SELECT *  -- Get hcahps data from 2023
    FROM hcahps_2023
    UNION ALL  
    SELECT *  -- Get hcahps data from 2024
    FROM hcahps_2024
    UNION ALL  
    SELECT *  -- Get hcahps data from 2025
    FROM hcahps_2025
)

SELECT 
    h10.facility_id,
    h10.facility_name,
    h10.city,
    h10.state,
    h10.zip_code,
    hcahps_measure_id, 
    hcahps_question,
    hcahps_answer_description,
    CASE WHEN hcahps_answer_percent IN ('Not Available','Not Applicable') THEN NULL 
        ELSE hcahps_answer_percent::NUMERIC::INT END AS hcahps_answer_percent,
    NULLIF(survey_response_rate_percent, 'Not Available')::NUMERIC::INT AS survey_response_rate_percent,
    NULLIF(num_completed_surveys, 'Not Available')::NUMERIC::INT AS num_completed_surveys,
    CASE WHEN star_rating IN ('Not Available','Not Applicable') THEN NULL 
        ELSE star_rating::NUMERIC::INT END AS star_rating,
    EXTRACT(
    YEAR FROM
    CASE WHEN start_date LIKE '____-__-__'
            THEN start_date::DATE
        ELSE to_date(start_date, 'MM/DD/YYYY')
    END
) AS year,
    end_date,
    hospital_type
FROM h10
LEFT JOIN hospital_general_information AS hgi
    ON h10.facility_id = hgi.facility_id;



SELECT DISTINCT
  a.facility_id,
  CASE 
    WHEN b.facility_id IS NOT NULL THEN 'Yes' 
    ELSE 'No' 
  END AS in_2016_dataset
FROM hcahps_2024 a
LEFT JOIN (
  SELECT DISTINCT facility_id 
  FROM hcahps_2017
) b
  ON a.facility_id= b.facility_id;

