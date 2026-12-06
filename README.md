# HCAHPS | Hospital Patient Experience Trends & Quality Improvement Opportunities

## Project Background

TerraHealth is a mock healthcare organization focused on evaluating healthcare initiatives and public health data. This project examines ten years of Hospital Consumer Assessment of Healthcare Providers and Systems (HCAHPS) data (2016–2025), translating national patient experience trends into actionable recommendations for healthcare stakeholders.

The intended audience includes healthcare associations, hospital administrators, and patient experience managers. Recommendations focus on opportunities to improve patient experience at the regional, state, and individual hospital levels through evidence-based quality improvement strategies.

## Executive Summary

HCAHPS measures patients' perspectives on their hospital care and provides a standardized way to compare patient experiences across U.S. hospitals. This analysis examined 4.1 million HCAHPS scores from more than 3,000 hospitals between 2016 and 2025, identifying trends across nine patient experience measures. Discharge information consistently received the highest average top-box score (87%), while quietness of the hospital environment (59.4%), communication about medicines (62.0%), and staff responsiveness (64.7%) presented the greatest opportunities for improvement. Scores declined across all nine measures over the study period, with particularly widespread declines during the COVID-19 pandemic (2020–2022), followed by signs of recovery beginning in 2023. Patient experience also varied geographically, with West North Central ranking highest and the Mid-Atlantic lowest among U.S. regions. These findings highlight opportunities for targeted quality improvement. Research supports strategies such as nursing rounds, staff education, and improved discharge care coordination as potential ways to strengthen patient experience and HCAHPS scores (Brosey & March, 2015; Blakley et al., 2011; Wang et al., 2013; Banka et al., 2015; Boissy et al., 2016; Ciarmella et al., 2014; Figueroa et al., 2018; Jun et al., 2020).

**An interactive Tableau dashboard summarizing findings can be viewed [here](https://public.tableau.com/app/profile/chloe.nelson7942/viz/HCAHPSPatientExperience2016-2025_17956904323580/HCAHPSRegionLevel#2).**

## Data & Methodology

The analysis includes hospital patient experience data spanning 2016 through 2025, obtained from two sources. Data for the most recent seven years were retrieved from the Centers for Medicare & Medicaid Services (CMS) Provider Data Catalog – [Archived Hospital Data](https://data.cms.gov/provider-data/archived-data/hospitals), while historical data for earlier years were obtained from the National Bureau of Economic Research (NBER) [CMS Hospital Compare Data Archive](https://www.nber.org/research/data/centers-medicare-medicaid-services-cms-hospital-compare-data). A description of HCAHPS measures analyzed as well as columns and their data type, using [tableau data type iconography](https://help.tableau.com/current/pro/desktop/en-us/datafields_typesandroles_datatypes.htm)), are shown below.

&emsp;
&emsp;

![](images/data_ss6.png)

&emsp;
&emsp;

**Further details on data cleaning and preparation for analysis are provided in the [SQL](sql) and [python](python/py_data_carpentry_v2.ipynb) code linked.**

![](images/data_ss5.png)


### Analytical Approach

The analysis focused on the percentage of patients providing a top-box response. Depending on the question, top-box responses included the highest response categories, such as a rating of 9 or 10, "Always," "Strongly Agree," or "Yes."

Average top-box scores were used to compare patient experiences across years, geographic regions, and states. Year-over-year changes were calculated to identify longer-term trends and potential disruptions, including changes during the COVID-19 pandemic.

## Key Findings

### 1. National Trends: Areas of Strength and Opportunity

Several measures maintained average top-box scores above 70% across the ten-year period.

| Patient experience measure | Average top-box score |
|---|---:|
| Discharge information | 87% |
| Doctor communication | 79% |
| Nurse communication | 79% |
| Cleanliness | 72% |
| Overall hospital rating | 70% |

Discharge information consistently received the highest scores among the measures analyzed.

In contrast, quietness of hospital environment, communication about medicines, and staff responsiveness were among the lowest-scoring measures. These areas also experienced some of the largest declines over the study period. By 2025, average top-box scores for these measures were 56.8% (quietness of hospital environment), 60.7% (Communication about medicines), and 61.8% (Staff responsiveness) 
  
![](images/measures_linegraph.png)

**Changes from 2016 to 2025**

For all measures, 2016 average top box scores were higher than 2025. That is, all nine measures experienced declines over the ten-year period. The largest decreases were staff responsiveness, quietness of hospital environment, and communication about medicines.

- Staff responsiveness: -4.94 percentage points
- Quietness of hospital environment: -3.92 percentage points
- Communication about medicines: -3.43 percentage points

![](images/decade_decrease.png)

Cleanliness experienced the smallest decline among the measures analyzed.
- Cleanliness: -1.28 percentage points

### 2. COVID-19 and Changes in Patient Experience

The analysis identified a substantial decline in patient experience scores during the COVID-19 pandemic.

From 2020 to 2022, average top-box scores decreased by approximately 2.1 percentage points across the nine measures. Every measure declined by at least one percentage point.

The largest decreases occurred in willingness to recommend the hospital( -3.3 percentage points) and overall hospital rating (-3.0 percentage points).

Scores reached their lowest levels around 2022, followed by signs of recovery beginning in 2023.

This pattern was observed across every U.S. region and most states, suggesting that the decline was not isolated to a particular geographic area.

![](images/yoy_change.png)

### 3. Regional Differences in Patient Experience

The Central United States, particularly the West North Central, West South Central, East North Central, and East South Central regions, generally had higher average HCAHPS scores.

**Highest-performing region: West North Central**

West North Central ranked first overall and placed among the top two regions in most patient experience measures:  including Discharge information (88% average top box score), nurse communication (81%), cleanliness (75%), doctor’s communication (82%), Hospital Rating (75%), Hospital Recommend (74%), staff responsiveness (69%), and Communication about Medicines (64%). West South Central and East South Central had the highest average scores for quietness of hospital environment, at 67% and 65%, respectively.

![](images/westnorthcentral.png)

**Lowest-performing region: Mid-Atlantic**

The Mid-Atlantic ranked ninth overall and was among the two lowest-performing regions in most measures including Cleanliness (70% average top box score), Communication about Medicines (61%), discharge information (86%), Doctors Communication (77%), Hospital Rating (67%), Quietness of hospital environment (52%), Recommend Hospital (66%), Staff Responsiveness (62%). Pacific and South Atlantic were lowest in Nurse communication with 76% and 78% average top box scores respectively. The Pacific and South Atlantic regions had the lowest nurse communication scores, at 76% and 78%, respectively.

**Changes Over Time**

No region experienced an overall improvement in average HCAHPS scores over the ten-year period.

New England (-3.44 percentage points) and East North Central (-3.23 percentage points) experienced the largest average declines across the nine measures. The Pacific region experienced the smallest decline (-1.72 percentage points).

Despite differences in the magnitude of decline, all regions experienced a similar pattern of decreasing scores during the pandemic, with the lowest scores occurring around 2022 and recovery beginning in 2023.

![](images/region_linegraph.png)

### 4. State-Level Differences in Patient Experience

Average patient experience scores varied considerably across states, with Nebraska (76.8%), South Dakota (76.6%), Louisiana (76.3%), Wisconsin (76.0%), and Minnesota (75.6%) recording the highest averages across all years and measures.

In contrast, the lowest averages were observed in the District of Columbia (65.5%), New York (66.3%), and New Jersey (67.1%). 

State-level performance also differed by measure, with South Dakota and Nebraska scoring highest in Overall Hospital Rating, Wisconsin and Vermont in Discharge Information, and Louisiana and Maine in Nurse Communication.

![](images/state_ranking.png)


**Changes Over Time**

Delaware (-6.22 percentage points), Arizona (-4.41 percentage points), Massachusetts (-4.22 percentage points), and Alabama (-4.03 percentage points) experienced the largest declines over the ten-year period.

West Virginia experienced the smallest decline (-0.07 percentage points), while Utah was the only state to show an overall improvement (+0.19 percentage points).

Most states followed the national pattern of declining scores between 2020 and 2022, followed by recovery beginning in 2023. A few states deviated from this trend. Utah's decline began in 2021, Montana maintained its average score between 2021 and 2022 before improving, and Indiana did not demonstrate a similar recovery.

## Recommendations: Evidence-Based Quality Improvement Opportunities

The analysis identified three priority areas for improvement: staff responsiveness, communication about medicines, and quietness of the hospital environment. However, because every measure decreased during the ten year span, all domains will be addressed. 

To identify potential interventions, published peer-reviewed research was reviewed for hospital strategies associated with improvements in HCAHPS scores and patient satisfaction. The following recommendations are based on existing research; hospital characteristics, staffing resources, and operational needs should be considered before implementation.


### 1. Hourly 4P Nursing Rounds 
Based on a review of existing literature, nursing rounds emerged as an area where nurses and nursing teams can improve patients’ experiences (Jun et al., 2020). 
- One quality improvement study found a medical-surgical unit in Pennsylvania had all HCAHPS scores increased, except the responsiveness of hospital staff, after the implementation of 4P rounds, (Hourly Nursing rounds pain, elimination, environment, and positioning (also known as 4P or PEEP rounds, (Brosey & March, 2015),
- Similarly, a medical-surgical unit at an Iowa hospital saw a slight increase in the overall rating of hospital score after the implementation of 4P rounds (Blakley et al., 2011)  

> **HCAHPS Measures Improved**: All domains except responsiveness of hospital staff including Nurse communication; Doctor communication; Communication about  Medicines; Discharge Information; Cleanliness of Hospital Environment; Quietness of Hospital Environment; Hospital Rating; Willingness to Recommend Hospital

&emsp;
&emsp;

### 2. Education Sessions
Communication about medicines was among the lowest-scoring measures and experienced one of the largest declines over the study period. Research suggests that structured education for healthcare providers and improved patient education tools can improve communication-related HCAHPS outcomes. 

- Nurses attending education sessions in the use of smart room technology with surgical patients improved Communication about Medicine (Wang et al., 2013)
- Physician education and real-time feedback of patient satisfaction via an information technology intervention improved Communication with Doctors and Recommend the Hospital domains.(Banka et al., 2015)  
- An intervention consisting of communication training for attending physicians found improvement in a single item of Communication with Doctors.(Boissy et al., 2016)

> **HCAHPS Measures Improved**: Communication with Medicine; Communication with Doctors; Willingness to Recommend Hospital

&emsp;
&emsp;

### 3. Discharge Personel 
- Ciarmella et al. (2014) employed discharge nurses whose sole responsibility was managing the discharge process for each mother and baby, without taking on additional patient assignments. This model was associated with improved patient satisfaction.
- A second study (Figueroa et al., 2018) analyzed survey data from a sample of 1,600 acute care hospitals and examined the relationship between HCAHPS scores and care coordination strategies. They found the use of a discharge planner/coordinator was positively associated with the Overall Hospital Rating.

> **HCAHPS Measures Improved**: Discharge Information; Overall Hospital Rating

&emsp;
&emsp;

### 4. Discharge Summaries
- Figueroa et al. (2018) found that creating discharge summaries before discharge was positively associated with all four HCAHPS measures examined: discharge information, communication about medicines, overall hospital rating, and willingness to recommend the hospital.
  
> **HCAHPS Measures Improved**: Overall Rating of Hospital; Discharge Information; Communication about Medicines; Willingness to Recommend the Hospital.

&emsp;
&emsp;

### 5. Follow-up Telephone Calls 
- Follow-up telephone calls by nurses within 48 hours from discharge were implemented in 2 studies with nursing leadership rounds. The overall rating of HCAHPS improved in both studies. (Setia & Meade, 2009; Kennedy et al., 2013; Jun et al., 2020).
- Calling patients 48 hr after discharge was positively associated with Overall Rating of Hospital (Figueroa et al., 2018)
  
> **HCAHPS Measures Improved**: Overall Rating of Hospital

&emsp;
&emsp;

### 6. Private Patient Rooms versus Double Occupancy
Quietness of hospital environment was the lowest-scoring patient experience measure across the study period. 
- Boylan et al. (2019) found that patients assigned to private rooms reported more positive experiences for quietness of hospital environment, overall hospital rating, and willingness to recommend the hospital compared with patients assigned to double-occupancy rooms.
> **HCAHPS Measures Improved**: Overall Rating of Hospital; Quietness of the Hospital Environment; Willingness to Recommend the Hospital

&emsp;
&emsp;

### 7. Animal-Assisted Therapy
Two of the lowest scoring metrics, responsiveness of staff (r = .59) and Communications about medicines (r = .53), are most highly correlated with communication with nurses.
- A quality improvement study in Boston, MA found Therapy dogs prior to physical therapy sessions improved communication with nurses and overall hospital rating.
> **HCAHPS Measures Improved**: Overall Rating of Hospital; Communication with Nurses 


### Considerations for Implementation

Hospital improvement strategies should account for differences in hospital size, location, staffing, and available resources. Research suggests that smaller, rural, nonteaching, and nonprofit hospitals tend to report higher HCAHPS scores than other hospital types (Beckett et al., 2024).

Rather than applying a single intervention across all hospitals, administrators may benefit from identifying high-performing hospitals with similar characteristics and evaluating which practices could be adapted to their own settings.






**References**

Banka, G., Edgington, S., Kyulo, N., Padilla, T., Mosley, V., Afsarmanesh, N., ... & Ong, M. K. (2015). Improving patient satisfaction through physician education, feedback, and incentives. Journal of hospital medicine, 10(8), 497-502.

Beckett, M. K., Quigley, D. D., Lehrman, W. G., Giordano, L. A., Cohea, C. W., Goldstein, E. H., & Elliott, M. N. (2024). Interventions and hospital characteristics associated with patient experience: an update of the evidence. Medical Care Research and Review, 81(3), 195-208.

Blakley, D., Kroth, M., & Gregson, J. (2011). The impact of nurse rounding on patient satisfaction in a medical-surgical hospital unit. Medsurg Nursing, 20(6), 327.

Boissy, A., Windover, A. K., Bokar, D., Karafa, M., Neuendorf, K., Frankel, R. M., ... & Rothberg, M. B. (2016). Communication skills training for physicians improves patient satisfaction. Journal of general internal medicine, 31(7), 755-761.

Boylan M. R., Slover J. D., Kelly J., Hutzler L. H., Bosco J. A. (2019). Are HCAHPS scores higher for private vs double-occupancy inpatient rooms in total joint arthroplasty patients? The Journal of Arthroplasty, 34(3), 408–411.

Brosey, L. A., & March, K. S. (2015). Effectiveness of structured hourly nurse rounding on patient satisfaction and clinical outcomes. Journal of Nursing Care Quality, 30(2), 153-159.

Ciaramella, J., Longworth, N., Larraz, L., & Murphy, S. (2014). Improving Efficiency, Consistency and Satisfaction on a Mother‐Baby Unit With the Discharge Nurse Position. Nursing for Women's Health, 18(4), 333-339.

Davidson, K. W., Shaffer, J., Ye, S., Falzon, L., Emeruwa, I. O., Sundquist, K., ... & Ting, H. H. (2017). Interventions to improve hospital patient satisfaction with healthcare providers and systems: a systematic review. BMJ quality & safety, 26(7), 596-606.

Figueroa, J. F., Feyman, Y., Zhou, X., & Joynt Maddox, K. (2018). Hospital-level care coordination strategies associated with better patient experience. BMJ quality & safety, 27(10), 844-851.

Harper, C. M., Dong, Y., Thornhill, T. S., Wright, J., Ready, J., Brick, G. W., & Dyer, G. (2015). Can therapy dogs improve pain and satisfaction after total joint arthroplasty? A randomized controlled trial. Clinical Orthopaedics and Related Research®, 473(1), 372-379.

Jun, J., Stern, K., & Djukic, M. (2020). Integrative review of the interventions for improving patients’ experiences revealed in quality improvement projects. Journal of Patient Experience, 7(6), 882-892.

Kennedy, B., Craig, J. B., Wetsel, M., Reimels, E., & Wright, J. (2013). Three nursing interventions' impact on HCAHPS scores. Journal of nursing care quality, 28(4), 327-334.

Setia, N., & Meade, C. (2009). Bundling the value of discharge telephone calls and leader rounding. JONA: The Journal of Nursing Administration, 39(3), 138-141.

Wang, W., Dudjak, L. A., Larue, E. M., Ren, D., Scholle, C., & Wolf, G. A. (2013). The influence of goal setting and SmartRoom patient education videos on readmission rate, length of stay, and patient satisfaction in the orthopedic spine population. CIN: Computers, Informatics, Nursing, 31(9), 450-456.



