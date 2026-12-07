# Research Questions

**Written:** December 7, 2026, **before** testing any of these questions.
**Data so far:** CMS daily nurse staffing, April–June 2026, 14,356 nursing homes (after cleaning).
**Note:** Committed after building the one-row-per-home summary, but before looking at any ownership, size or inspection data.
## Background
In my first analysis (`notebooks/02_staffing_analysis.ipynb`), I found that residents get about **8% less hands-on nurse care on weekends** (about 18 fewer minutes per resident per day), and that homes differ a lot: about 1 in 25 homes drop more than 20%, while about 1 in 15 don't drop at all. The questions below follow from that.

---

## Main question 1: Which kinds of homes have the biggest weekend drops?

**Why it matters:** If certain types of homes have much bigger weekend drops, regulators and families know where to look, and which homes may need more attention.

**What I measure:**
- **Weekend drop** for each home: weekend care per resident compared with weekday care (%). Already calculated in notebook 02.

**What I compare:**
- **Ownership:** for-profit vs non-profit vs government
- **Size:** number of certified beds, in groups (under 50, 50–99, 100–149, 150+)
- **State**

**How:** Compare the typical weekend drop in each group, with confidence ranges. Then check whether ownership still matters after accounting for size and state, because for-profit homes may simply be larger or located in different states.

**My expectation:** I expect **for-profit homes** to have bigger weekend drops than non-profit and government homes, because staff are their biggest cost, and fewer weekend shifts save money. I also expect **smaller homes** to drop more, because when one staff member is off, there is no one else to cover.

---

## Main question 2: Do homes with bigger weekend drops have worse inspection results?

**Why it matters:** Staffing numbers alone don't show whether residents are affected. Inspection results show real problems found in each home, so this question connects staffing to the care residents actually receive.

**What I measure:**
- **Weekend drop** for each home (same as Question 1)
- **Inspection results:** number of problems ("deficiencies") found by government inspectors, and especially **serious ones**, where residents were harmed or put in danger

**How:** Compare inspection results for homes with small vs large weekend drops. Then check whether the link holds after accounting for the home's **average** staffing, size, ownership and state.

**Important limit:** This can show a **link**, not proof that weekend staffing **causes** worse care. Other things (for example, poor management) could cause both.

**My expectation:** I expect a **weak link**: homes with bigger weekend drops will have slightly more inspection problems. I expect it to be weak because inspectors usually visit on weekdays, so they may not see weekend problems directly. And earlier research found only a modest link between staffing and quality.

---

## Short question 3: How much does staffing swing from day to day, and is it the same homes?

**Why it matters:** Weekends are only one kind of instability. Staffing could also swing a lot on ordinary weekdays, and an average would hide that too.

**What I measure:** For each home, how much care per resident changes from one weekday to the next (**weekdays only**, so it doesn't just repeat the weekend finding).

**How:** Describe how much homes vary, then check whether homes with big day-to-day swings are the same homes with big weekend drops.

**My expectation:** I expect **partly the same homes**. Some homes will have both big weekend drops and big weekday swings, because they struggle to fill shifts in general. But many homes will plan fewer weekend shifts on purpose and stay steady on weekdays, so the overlap will not be strong.

---

## Short question 4: Which homes have the most days with no registered nurse?

**Why it matters:** RNs are the nurses trained to handle medical problems. A day without any RN in the building could put residents at risk if something goes wrong.

**What I measure:** For each home, the number of days with residents but **no RN of any kind** in the building.

**How:** List the homes with the most no-RN days, and compare by ownership and size.

**My expectation:** I expect **small homes** and **for-profit homes** to have the most no-RN days. Small homes may only have one or two RNs, so when one is off, there is none. For-profit homes may be less willing to pay for extra RN cover, since RNs are the most expensive nurses.

---

## What I will NOT cover (to keep the project focused)
- Use of agency (contract) staff
- Changes over time (other quarters or years)
- Proving cause and effect