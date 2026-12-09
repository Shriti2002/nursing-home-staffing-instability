# The Weekend Gap

Nursing homes don't close on weekends, but a lot of staff do take them off. So I wondered: does a resident's Sunday look the same as their Tuesday? I used CMS staffing data to check.

Short answer: no. Across 14,347 homes, hands-on care drops about 8% on Saturdays and Sundays. That's around 18 minutes less per resident per day, and it happens in 93% of homes.

It's also timely. In February 2026 the federal minimum staffing rule (3.48 care hours per resident per day) was repealed before it ever took effect. My data covers April to June 2026, the first full quarter after that.

Dashboard: https://public.tableau.com/app/profile/trupti.shriyan1161/viz/TheWeekendGap/Dashboard1

Tools: BigQuery (SQL), Python (pandas, statsmodels), Tableau Public


## What I found

Weekend care drops 8.3%. Hands-on care (RNs, LPNs, CNAs and aides) goes from 3.69 hours per resident per day on weekdays to 3.39 on weekends.

Where a home is matters much more than what type of home it is. The typical drop ranges from 4.4% in Florida to 13.9% in Mississippi. In my regression, state explained about 15% of the differences between homes, while ownership, size, hospital status and resident needs together explained only about 2%. Most of the difference comes down to the individual home.

I expected smaller homes to drop more on weekends. It was the other way round: homes with 150+ beds drop about 9%, homes under 50 beds about 7%.

Small homes are the most likely to have a day with no registered nurse at all (11% of homes under 50 beds, vs 3% of the largest). Once size and state are held equal, for-profit homes are about 3 points more likely than non-profit homes to have a no-RN day.

The inspection question was the hardest. Homes with bigger weekend drops did not clearly have worse inspection results. My main measure (3 inspection cycles, chosen before testing) showed no link, but the latest inspection alone showed a small one. So the evidence is weak and mixed. What did hold up: homes with more care hours overall had fewer serious problems, about 5 points less likely per extra hour per resident per day.

This shows links, not causes. Inspectors mostly visit on weekdays, so they may just not see weekend problems.


## How I did it

- Wrote my questions and what I expected before testing anything (docs/research_questions.md). Two of my expectations were wrong.
- Cleaned the daily data with 7 rules (notebook 02).
- Used regression to hold state, size and ownership equal (notebook 04).
- Re-ran the cleaning 11 different ways to see if my choices changed the result. They didn't: 8.2 to 8.3% every time (notebook 05).
- Rebuilt the cleaning in BigQuery SQL and checked it matched Python (sql/ folder, notebook 06).
- Built the dashboard in Tableau Public from two exported files (notebook 07).


## Data

All from the Centers for Medicare & Medicaid Services, April to June 2026:
- Payroll-Based Journal daily nurse staffing: https://data.cms.gov/quality-of-care/payroll-based-journal-daily-nurse-staffing
- Provider information (ownership, beds, state): https://data.cms.gov/provider-data/dataset/4pq5-n9py
- Health deficiencies (inspection results): https://data.cms.gov/provider-data/dataset/r5ix-sfxw

The raw files are too big for GitHub, so they're not included. Download them into data/raw/ and run the notebooks in order.

Where things are:
- sql/ – BigQuery queries, numbered in the order I ran them
- notebooks/ – the Python analysis, also numbered
- data/processed/ – small output tables, including the two files the dashboard uses
- docs/ – my research questions and a data dictionary


## Limitations

- Only one quarter of data, so I can't say anything about seasons or other years.
- PBJ records paid hours, not time actually spent with residents.
- Alaska and DC have fewer than 30 homes each, so their numbers jump around.
- 7 homes had no bed count, so they're left out of the size charts (but included in totals).
- The "32 hours a year" on the dashboard is just 18 minutes × 104 weekend days. It assumes the pattern holds all year.


## What I'd do next

- Add more quarters. I only have April to June 2026, so I can't tell if the weekend gap changes with the seasons, or if it's growing now that the federal rule is gone.
- Look at state staffing laws. State explains more than anything else I tested, and I'd like to know why. New York has its own minimum staffing law and still has one of the biggest weekend drops, so it's probably about how the rules are written and enforced, not just whether they exist.
- Check agency staff. The PBJ data separates employees from contract (agency) staff, and I left that out to keep things simple. I'd like to see whether homes use agency staff to cover weekends, or just leave the shifts short.


Related research: Mukamel et al. (2023) in JAMA Network Open and Mukamel et al. (2024) in JAMDA, both on staffing and nursing home quality.

Trupti Shriyan
