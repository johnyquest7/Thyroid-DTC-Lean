# Case 10: Figure 2 Margins Scope Bug, Multi-Factor Risk Aggregation Anomalies, and FTC Pocket-Guide `R2` Omission

**Guideline Sections:** Figure 2 (*PTC & FTC/IEFVPTC Recurrence Risk*), Official ATA 2025 DTC Risk Calculator, & Official ATA 2025 Quick-Reference Pocket Guide (pp. 36–37)  
**Problem Category:** Boolean Scope Bug, Risk-Aggregation Anomalies, & Companion Pocket-Guide Omission  
**Lean 4 Proofs:** [`scope_bug_figure2_negative_margins_triggers_lowInt`](../ATA2025/RiskStratification.lean#L226), [`asymmetry_ptc_extensive_angioinvasion_lower_than_ftc`](../ATA2025/RiskStratification.lean#L247), [`anomaly_four_intHigh_factors_below_T3a_microETE`](../ATA2025/RiskStratification.lean#L268), [`gap_recurrence_percentage_15_to_16`](../ATA2025/RiskStratification.lean#L289), [`omission_ftc_high_missing_R2`](../ATA2025/RiskStratification.lean#L328)

> *Simulated educational cases constructed to illustrate structural anomalies in Figure 2 and its official Quick-Reference Pocket Guide.*

---

## Case 10A — Textbook Unifocal `pT1a pN0 R0` PTC Triggering Low–Intermediate Literally (Margins Scope Bug)

### Clinical Presentation & Pathology
A **34-year-old woman** undergoes right thyroid lobectomy for a 0.9 cm classic papillary thyroid carcinoma (`cT1aN0M0`).
- **Synoptic Pathology Report:** Unifocal **0.9 cm** classic PTC (`pT1a`), completely intrathyroidal, **negative surgical margins (`R0`)**, no extrathyroidal extension, no angioinvasion, `pNx` (`cN0`), `cM0`.
- **Literal Figure 2 Defect:** In Figure 2's **Low–Intermediate (10–15%)** column, the header reads *"T1 or T2 with **any of the following**:"* and lists **`Negative margins or microscopic + posterior margin (R1)`** as a standalone bullet. Read literally as a Boolean disjunction, **`Negative margins (R0)`** alone triggers the Low–Intermediate bullet for **every single `pT1–T2 R0` patient**—including this textbook Low-Risk `0.9 cm` microcarcinoma! (Human readers mentally reconstruct that the authors intended *"negative margins only when paired with another Low–Intermediate feature"*, but any rule engine or LLM parsing Figure 2 literally upstages all `R0` tumors.)

---

## Case 10B — Compounding Intermediate–High Risk Factors & Angioinvasion Asymmetry

### Clinical Presentation & Pathology
A **52-year-old man** undergoes total thyroidectomy with bilateral central and right lateral neck dissection for a locally extensive papillary thyroid carcinoma.
- **Synoptic Pathology Report:**
  - **Histologic type:** **Tall-cell PTC** (aggressive histologic subtype — *Int–High factor #1*).
  - **Primary tumor:** **3.5 cm** right lobe plus **1.4 cm** left lobe (**bilateral multifocal >1 cm** — *Int–High factor #2*), intrathyroidal (`pT2`), negative margins (`R0`).
  - **Vascular invasion:** **6 foci of angioinvasion** (extensive vascular invasion — *Int–High factor #3*).
  - **Lymph nodes:** **Clinically evident lateral cervical metastases (`cN1b`)**, 5/18 positive right level III/IV nodes, largest 2.1 cm, no ENE (*Int–High factor #4*).
  - **Distant metastases:** None (`cM0`).
- **Comparison Patient 1 (Single High-Risk Pair):** A 45-year-old with a 4.1 cm unifocal classic PTC (`pT3a`) + focal microscopic ETE, `pN0`, no angioinvasion, R0 → **High Risk (>30%)**.
- **Comparison Patient 2 (FTC Angioinvasion Asymmetry):** A 52-year-old with a 3.5 cm encapsulated follicular thyroid carcinoma with **4 foci of angioinvasion**, `pN0`, R0 → **High Risk (>30%)**.

### Step-by-Step Figure 2 / Calculator Evaluation
1. **No additive escalation rule above Intermediate–High:** Figure 2 explicitly adds an escalation rule for `≥2` Low–Intermediate features (which may bump Low–Intermediate upward), **but provides no escalation rule for stacking multiple Intermediate–High features**. Under a maximum-tier aggregation (as implemented in the official ATA web calculator), **Case 10B—with 4 simultaneous Intermediate–High risk factors—remains `Intermediate–High (16–30%)`**, ranked **strictly lower** than a single-feature `4.1 cm T3a + microETE` classic PTC (`High >30%`).
2. **Histologic Angioinvasion Asymmetry:** In Figure 2 (and Field 3 of the web calculator), **FTC/OTC with ≥4 foci of angioinvasion** is classified as **High Risk (>30%)**, whereas **PTC with *any* angioinvasion**—even **6–10+ foci of extensive vascular invasion**—is capped at **Intermediate–High (16–30%)**!
3. **Recurrence Percentage Gap (`15%` to `16%`):** Figure 2 defines Low–Intermediate as **`10–15%`** and Intermediate–High as **`16–30%`**, leaving continuous probability estimates in the open interval **`(15%, 16%)`** (e.g., `15.4%`) unassigned.

---

## Case 10C — Widely Invasive FTC With Gross Residual Tumor (`R2`) in the Official Pocket Guide

### Clinical Presentation & Pathology
A **66-year-old woman** undergoes total thyroidectomy for a 4.4 cm widely invasive follicular thyroid carcinoma densely adherent to the right tracheal wall and cricoid cartilage. To preserve airway integrity without laryngotracheal resection, the surgeon leaves a **5 mm plaque of gross residual tumor on the tracheal perichondrium (`R2` gross incomplete resection)**. Preoperative and postoperative staging CT shows no distant metastases (`M0`) and no nodal disease (`cN0`).
- **Official ATA 2025 Quick-Reference Pocket Guide Defect (Guideline Central, p. 37):** Whereas the PTC High-Risk box on page 36 explicitly includes **`Gross incomplete resection (R2)`**, the **FTC/IEFVPTC High-Risk box on page 37 omits `Gross incomplete resection (R2)`** entirely (and the FTC/IEFVPTC Low-Risk header on the same page contains a sign-flip typo printing **`T1 and T2 (≥4 cm)`** instead of **`≤4 cm`**).

---

## Lean 4 Formal Proof Reference

In [`ATA2025/RiskStratification.lean`](../ATA2025/RiskStratification.lean):
- [`scope_bug_figure2_negative_margins_triggers_lowInt`](../ATA2025/RiskStratification.lean#L226) proves a textbook `pT1 N0 R0` PTC triggers Low–Intermediate literally.
- [`asymmetry_ptc_extensive_angioinvasion_lower_than_ftc`](../ATA2025/RiskStratification.lean#L247) proves PTC with 6 foci of angioinvasion (`intermediateHigh`) ranks strictly below FTC with 4 foci (`high`).
- [`anomaly_four_intHigh_factors_below_T3a_microETE`](../ATA2025/RiskStratification.lean#L268) proves 4 concurrent Int–High features still evaluate below `T3a + microETE`.
- [`gap_recurrence_percentage_15_to_16`](../ATA2025/RiskStratification.lean#L289) proves `15.5%` maps to `none`.
- [`omission_ftc_high_missing_R2`](../ATA2025/RiskStratification.lean#L328) proves an `R2`-resected FTC without distant mets or ≥4 vascular foci fails the FTC High-Risk predicate on Pocket Guide p. 37.

---

## Clinical Impact & Potential Harm

- **Case 10A:** Automated pathology-to-risk parsers or LLM assistants reading Figure 2 verbatim erroneously classify routine `R0` microcarcinomas as Low–Intermediate (note that a 2026 *Thyroid* validation study by Ke et al. already found substantial upward risk inflation under the 2025 system).
- **Case 10B:** Underestimating recurrence risk in a patient carrying four simultaneous aggressive features (tall-cell + bilateral >1 cm + 6 foci angioinvasion + `cN1b`) can lead to under-dosing adjuvant RAI (e.g., 50–75 mCi instead of 100–150 mCi) and insufficiently close early surveillance.
- **Case 10C:** Any clinician consulting the official ATA Pocket Guide at the point of care sees neither `R2` in the FTC High-Risk list nor the correct `≤4 cm` inequality in the Low-Risk header.

---

## Suggested Clarification

1. Remove `"Negative margins"` from the Low–Intermediate bullet list in Figure 2 (keep only `"Microscopic positive posterior margin (R1)"`).
2. Add an explicit multi-factor escalation clause for **≥2–3 concurrent Intermediate–High risk features** and harmonize **extensive angioinvasion (≥4 foci)** across PTC and FTC/OTC.
3. Close the percentage boundary (`10%–15%` vs. `>15%–30%`) and issue a pocket-guide erratum adding `Gross incomplete resection (R2)` to FTC/IEFVPTC High Risk and correcting `≥4 cm` → `≤4 cm`.
