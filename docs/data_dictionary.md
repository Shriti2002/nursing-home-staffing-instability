# Data Dictionary

What each column means, and the problems I found in it. Details are in notebooks 02 and 03.


## 1. PBJ Daily Nurse Staffing (raw)

One row = one nursing home on one day. April to June 2026: 1,317,134 rows, 14,474 homes, 91 days each.

| Column | Meaning | Type | Issues found |
|---|---|---|---|
| PROVNUM | Home ID (CMS Certification Number) | text | Must stay text. Some IDs start with 0 (015009) and some have letters (37E082). An "E" means a Medicaid-only home. |
| STATE | State | text | None |
| WorkDate | Date, stored as a number like 20260401 | number → date | None. Every home has all 91 days. |
| MDScensus | Residents in the home that day | number | 97 days with 0 residents (removed). 35 homes usually have under 10 residents (removed). |
| Hrs_RN | Registered nurse hours, hands-on | number | Many days at 0. Usually not an error, because an RN may be working as Director of Nursing or in an office role that day. |
| Hrs_RNDON, Hrs_RNadmin | RN hours as Director of Nursing or in office roles | number | Not counted as hands-on care. Used only to find days with no RN at all. |
| Hrs_LPN | Licensed practical nurse hours, hands-on | number | None |
| Hrs_LPNadmin | LPN hours in office roles | number | Not counted as hands-on care. |
| Hrs_CNA, Hrs_NAtrn, Hrs_MedAide | Aide hours: certified aides, aides in training, medication aides | number | 16 homes report 0 aide hours every day (removed). 2,268 other days with 0 aide hours (removed as reporting slips). |
| *_emp / *_ctr | Employee vs contract (agency) split of each hour column | number | Employee + contract always equals the total. Not used in this project. |

No blank cells anywhere. Problems show up as zeros and extreme values instead.


## 2. Provider Information (raw)

One row = one nursing home. Released December 2, 2026, about 5 months after my staffing data.

| Column | Meaning | Type | Issues found |
|---|---|---|---|
| CMS Certification Number (CCN) | Home ID, joins to PROVNUM | text | 14,347 of my 14,356 homes match. The 9 missing homes probably closed after June. |
| Ownership Type | For profit / Non profit / Government, with sub-types | text | I group the sub-types into the 3 main types. |
| Number of Certified Beds | Size of the home | number | Missing for 7 homes, so they have no size group. |
| State | State | text | None |
| Provider Resides in Hospital | Whether the home is inside a hospital | yes/no | These homes have more no-RN days, probably because their RNs are recorded under the hospital. |


## 3. Health Deficiencies (raw)

One row = one problem found by inspectors.

| Column | Meaning | Type | Issues found |
|---|---|---|---|
| CMS Certification Number (CCN) | Home ID | text | None |
| Scope Severity Code | Letter from A to L: how serious the problem was | text | I call G to L "serious": a resident was harmed or in immediate danger. That's 5% of all problems. |
| Survey Date | When the inspection happened | date | The file covers each home's last 3 inspection cycles, which can go back to 2017. Only 39% of homes had their latest inspection during or after April 2026. |
| Standard Deficiency, Complaint Deficiency | Type of inspection | yes/no | Some problems are both, so the counts can't be added together. |


## 4. Cleaning rules

Applied in this order. Together they removed 0.84% of days and 118 homes.

1. Days with 0 residents
2. Homes with 0 aide hours for all 3 months
3. Other days with 0 aide hours
4. Homes with fewer than 80 usable days (homes that opened, closed or reported badly)
5. Homes that usually have fewer than 10 residents
6. Days with more than 12 hours of care per resident
7. Homes averaging under 1.5 hours of care per resident (most staff hours were likely not reported)

I kept days with very low care (under 1.5 hours) in normal homes, because some of them may be real short-staffed days. Notebook 05 shows the main findings don't change when the cutoffs change.

After cleaning: 1,306,021 days, 14,356 homes.


## 5. Files used by the dashboard

### tableau_homes.csv
One row = one home (14,347 homes).

| Column | Meaning |
|---|---|
| PROVNUM | Home ID |
| state | State |
| ownership | For profit / Non profit / Government |
| size_group | Under 50 / 50–99 / 100–149 / 150+ beds |
| beds | Certified beds |
| avg_residents | Average residents per day |
| weekday_hprd, weekend_hprd | Hands-on care hours per resident per day, weekdays vs weekends |
| weekend_gap_pct | Weekend vs weekday care, in %. Negative = less care on weekends. |
| minutes_lost | Minutes less care per resident on a weekend day |
| drop_group | Homes split into 4 equal groups by weekend drop |
| weekday_swing_pct | How much care changes from one weekday to the next |
| no_rn_days | Days with residents but no RN of any kind |
| any_no_rn_day | At least one no-RN day (yes/no) |
| any_serious | At least one serious inspection problem in 3 cycles (yes/no) |
| problems | Number of inspection problems in 3 cycles |

### tableau_weekday_detail.csv
One row = one state + ownership + size group + day of the week. I keep sums, not averages, so Tableau can combine groups correctly.

| Column | Meaning |
|---|---|
| state, ownership, size_group | Groups |
| weekday, day_order | Day name, and 1 (Monday) to 7 (Sunday) for sorting |
| is_weekend | Saturday or Sunday (yes/no) |
| days | Number of home-days in the group |
| sum_handson_hprd | Sum of daily hands-on care per resident. Divide by days to get the average. |

"Hands-on care" = RN + LPN + aide hours (CNAs, aides in training, medication aides), divided by residents. It leaves out the Director of Nursing and nurses in office roles.
