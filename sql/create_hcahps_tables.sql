-- Create hospital general information table 
CREATE TABLE IF NOT EXISTS public.hospital_general_information
(
      facility_id character varying(10),
    facility_name character varying(255),
    address character varying(255),
    city character varying(50),
    state character varying(2),
    zip_code character varying(10),
    county_or_parish character varying(50),
    telephone_number character varying(20),
    hospital_type character varying(255),
    hospital_ownership character varying(255),
    emergency_services character varying(3),
    birthing_criteria TEXT,
    hospital_overall_rating TEXT,
    hospital_overall_rating_footnote character varying(20),
    mort_group_measure_count character varying(50),
    count_facility_mort_measures character varying(50),
    count_mort_better character varying(50),
    count_mort_nodifferent character varying(50),
    count_mort_worse character varying(50),
    mort_group_footnote character varying(50),
    safety_group_measure_count character varying(20),
    count_facility_safety character varying(20),
    count_safety_better character varying(20),
    count_safety_nodifferent character varying(20),
    count_safety_worse character varying(20),
    safety_group_footnote character varying(20),
    readm_group character varying(20),
    count_readm_measures character varying(20),
    readm_better character varying(20),
    readm_nodifferent character varying(20),
    readm_worse character varying(20),
    readm_group_footnote character varying(20),
    pt_exp_group_measure character varying(20),
    facility_pt_exp_measures character varying(20),
    pt_exp_grp_footnote character varying(20),
    te_group_measure_count character varying(20),
    count_te_measures character varying(20),
    te_group_footnote character varying(20)    
);


-- Create (hcahps) 2016 table 
CREATE TABLE IF NOT EXISTS public.hcahps_2016
(
    facility_id character varying(10),
    facility_name character varying(255),
    address character varying(255),
    city character varying(50),
    state character varying(2),
    zip_code character varying(10),
    county_or_parish character varying(50),
    telephone_number character varying(20),
    hcahps_measure_id character varying(255),
    hcahps_question character varying(255),
    hcahps_answer_description character varying(255),
    star_rating TEXT,
    star_rating_footnote character varying(500),
    hcahps_answer_percent TEXT,
    hcahps_answer_percent_footnote character varying(500),
    hcahps_linear_meanvalue TEXT,
    num_completed_surveys TEXT,
    num_completed_surveys_footnote character varying(500),
    survey_response_rate_percent TEXT,
    sur_resp_rate_percent_footnote character varying(500),
    start_date character varying(10),
    end_date character varying(10)
);

-- Create (hcahps) 2017 table 
CREATE TABLE IF NOT EXISTS public.hcahps_2017
(
    facility_id character varying(10),
    facility_name character varying(255),
    address character varying(255),
    city character varying(50),
    state character varying(2),
    zip_code character varying(10),
    county_or_parish character varying(50),
    telephone_number character varying(20),
    hcahps_measure_id character varying(255),
    hcahps_question character varying(255),
    hcahps_answer_description character varying(255),
    star_rating TEXT,
    star_rating_footnote character varying(500),
    hcahps_answer_percent TEXT,
    hcahps_answer_percent_footnote character varying(500),
    hcahps_linear_meanvalue TEXT,
    num_completed_surveys TEXT,
    num_completed_surveys_footnote character varying(500),
    survey_response_rate_percent TEXT,
    sur_resp_rate_percent_footnote character varying(500),
    start_date character varying(10),
    end_date character varying(10)
);


-- Create (hcahps) 2018 table 
CREATE TABLE IF NOT EXISTS public.hcahps_2018
(
    facility_id character varying(10),
    facility_name character varying(255),
    address character varying(255),
    city character varying(50),
    state character varying(2),
    zip_code character varying(10),
    county_or_parish character varying(50),
    telephone_number character varying(20),
    hcahps_measure_id character varying(255),
    hcahps_question character varying(255),
    hcahps_answer_description character varying(255),
    star_rating TEXT,
    star_rating_footnote character varying(20),
    hcahps_answer_percent TEXT,
    hcahps_answer_percent_footnote character varying(20),
    hcahps_linear_meanvalue TEXT,
    num_completed_surveys TEXT,
    num_completed_surveys_footnote character varying(20),
    survey_response_rate_percent TEXT,
    sur_resp_rate_percent_footnote character varying(20),
    start_date character varying(10),
    end_date character varying(10)
);

-- Create (hcahps) 2019 table 
CREATE TABLE IF NOT EXISTS public.hcahps_2019
(
    facility_id character varying(10),
    facility_name character varying(255),
    address character varying(255),
    city character varying(50),
    state character varying(2),
    zip_code character varying(10),
    county_or_parish character varying(50),
    telephone_number character varying(20),
    hcahps_measure_id character varying(255),
    hcahps_question character varying(255),
    hcahps_answer_description character varying(255),
    star_rating TEXT,
    star_rating_footnote character varying(20),
    hcahps_answer_percent TEXT,
    hcahps_answer_percent_footnote character varying(20),
    hcahps_linear_meanvalue TEXT,
    num_completed_surveys TEXT,
    num_completed_surveys_footnote character varying(20),
    survey_response_rate_percent TEXT,
    sur_resp_rate_percent_footnote character varying(20),
    start_date character varying(10),
    end_date character varying(10)
);

-- Create (hcahps) 2020 table 
CREATE TABLE IF NOT EXISTS public.hcahps_2020
(
    facility_id character varying(10),
    facility_name character varying(255),
    address character varying(255),
    city character varying(50),
    state character varying(2),
    zip_code character varying(10),
    county_or_parish character varying(50),
    telephone_number character varying(20),
    hcahps_measure_id character varying(255),
    hcahps_question character varying(255),
    hcahps_answer_description character varying(255),
    star_rating TEXT,
    star_rating_footnote character varying(20),
    hcahps_answer_percent TEXT,
    hcahps_answer_percent_footnote character varying(20),
    hcahps_linear_meanvalue TEXT,
    num_completed_surveys TEXT,
    num_completed_surveys_footnote character varying(20),
    survey_response_rate_percent TEXT,
    sur_resp_rate_percent_footnote character varying(20),
    start_date character varying(10),
    end_date character varying(10)
);

-- Create (hcahps) 2021 table 
CREATE TABLE IF NOT EXISTS public.hcahps_2021
(
    facility_id character varying(10),
    facility_name character varying(255),
    address character varying(255),
    city character varying(50),
    state character varying(2),
    zip_code character varying(10),
    county_or_parish character varying(50),
    telephone_number character varying(20),
    hcahps_measure_id character varying(255),
    hcahps_question character varying(255),
    hcahps_answer_description character varying(255),
    star_rating TEXT,
    star_rating_footnote character varying(20),
    hcahps_answer_percent TEXT,
    hcahps_answer_percent_footnote character varying(20),
    hcahps_linear_meanvalue TEXT,
    num_completed_surveys TEXT,
    num_completed_surveys_footnote character varying(20),
    survey_response_rate_percent TEXT,
    sur_resp_rate_percent_footnote character varying(20),
    start_date character varying(10),
    end_date character varying(10)
);

-- Create (hcahps) 2022 table 
CREATE TABLE IF NOT EXISTS public.hcahps_2022
(
    facility_id character varying(10),
    facility_name character varying(255),
    address character varying(255),
    city character varying(50),
    state character varying(2),
    zip_code character varying(10),
    county_or_parish character varying(50),
    telephone_number character varying(20),
    hcahps_measure_id character varying(255),
    hcahps_question character varying(255),
    hcahps_answer_description character varying(255),
    star_rating TEXT,
    star_rating_footnote character varying(20),
    hcahps_answer_percent TEXT,
    hcahps_answer_percent_footnote character varying(20),
    hcahps_linear_meanvalue TEXT,
    num_completed_surveys TEXT,
    num_completed_surveys_footnote character varying(20),
    survey_response_rate_percent TEXT,
    sur_resp_rate_percent_footnote character varying(20),
    start_date character varying(10),
    end_date character varying(10)
);


-- Create (hcahps) 2023 table 
CREATE TABLE IF NOT EXISTS public.hcahps_2023
(
    facility_id character varying(10),
    facility_name character varying(255),
    address character varying(255),
    city character varying(50),
    state character varying(2),
    zip_code character varying(10),
    county_or_parish character varying(50),
    telephone_number character varying(20),
    hcahps_measure_id character varying(255),
    hcahps_question character varying(255),
    hcahps_answer_description character varying(255),
    star_rating TEXT,
    star_rating_footnote character varying(20),
    hcahps_answer_percent TEXT,
    hcahps_answer_percent_footnote character varying(20),
    hcahps_linear_meanvalue TEXT,
    num_completed_surveys TEXT,
    num_completed_surveys_footnote character varying(20),
    survey_response_rate_percent TEXT,
    sur_resp_rate_percent_footnote character varying(20),
    start_date character varying(10),
    end_date character varying(10)
);


-- Create (hcahps) 2024 table 
CREATE TABLE IF NOT EXISTS public.hcahps_2024
(
    facility_id character varying(10),
    facility_name character varying(255),
    address character varying(255),
    city character varying(50),
    state character varying(2),
    zip_code character varying(10),
    county_or_parish character varying(50),
    telephone_number character varying(20),
    hcahps_measure_id character varying(255),
    hcahps_question character varying(255),
    hcahps_answer_description character varying(255),
    star_rating TEXT,
    star_rating_footnote character varying(20),
    hcahps_answer_percent TEXT,
    hcahps_answer_percent_footnote character varying(20),
    hcahps_linear_meanvalue TEXT,
    num_completed_surveys TEXT,
    num_completed_surveys_footnote character varying(20),
    survey_response_rate_percent TEXT,
    sur_resp_rate_percent_footnote character varying(20),
    start_date character varying(10),
    end_date character varying(10)
);

-- Create (hcahps) 2024 table 
CREATE TABLE IF NOT EXISTS public.hcahps_2025
(
    facility_id character varying(10),
    facility_name character varying(255),
    address character varying(255),
    city character varying(50),
    state character varying(2),
    zip_code character varying(10),
    county_or_parish character varying(50),
    telephone_number character varying(20),
    hcahps_measure_id character varying(255),
    hcahps_question character varying(255),
    hcahps_answer_description character varying(255),
    star_rating TEXT,
    star_rating_footnote character varying(20),
    hcahps_answer_percent TEXT,
    hcahps_answer_percent_footnote character varying(20),
    hcahps_linear_meanvalue TEXT,
    num_completed_surveys TEXT,
    num_completed_surveys_footnote character varying(20),
    survey_response_rate_percent TEXT,
    sur_resp_rate_percent_footnote character varying(20),
    start_date character varying(10),
    end_date character varying(10)
);


-- Set ownership of the tables to the postgres user 
-- want to make sure vscode uses postgres
ALTER TABLE public.hcahps_2018 OWNER to postgres;
ALTER TABLE public.hcahps_2019 OWNER to postgres;
ALTER TABLE public.hcahps_2020 OWNER to postgres;
ALTER TABLE public.hcahps_2021 OWNER to postgres;
ALTER TABLE public.hcahps_2022 OWNER to postgres;
ALTER TABLE public.hcahps_2023 OWNER to postgres;
ALTER TABLE public.hcahps_2024 OWNER to postgres;