# Case 08: Official ATA 2025 Web Calculator Central Lymph Node `AND` vs. `OR` Bug

**Guideline Sections:** Figure 2 (*ATA 2025 Estimated Risk of Structural Recurrence*) vs. Official ATA 2025 DTC Risk Calculator (`https://www.thyroid.org/dtc-calculator`)  
**Problem Category:** Official Companion-Tool Logic Translation Defect  
**Lean 4 Proofs:** [`gap_calculator_central_LN_few_large`](../ATA2025/RiskStratification.lean#L127), [`gap_calculator_central_LN_many_micro`](../ATA2025/RiskStratification.lean#L130), [`gap_calculator_central_LN_general`](../ATA2025/RiskStratification.lean#L133)

> *Simulated educational cases constructed to illustrate a live Boolean translation error in the official ATA 2025 DTC Risk Calculator.*

---

## Case 8A — Few Central Lymph Nodes (`≤5`), Macroscopic Focus (`>2 mm`)

### Clinical Presentation
A **36-year-old woman** presents to endocrinology clinic 4 weeks after total thyroidectomy and ipsilateral central neck dissection for papillary thyroid carcinoma to review final pathology and decide on adjuvant radioactive iodine.

### Preoperative Workup & Synoptic Pathology Report
- **Preoperative Neck Ultrasound:** 1.8 cm irregular hypoechoic left thyroid nodule (`ACR TI-RADS 5`); one 1.0 cm suspicious left paratracheal lymph node (`cN1a`); lateral compartments negative.
- **Preoperative FNA:** Left thyroid nodule — **Bethesda VI (PTC)**; left paratracheal node — metastatic PTC.
- **Synoptic Pathology Report:**
  - **Histologic type:** Classic papillary thyroid carcinoma.
  - **Primary tumor:** 1.8 cm, unifocal, intrathyroidal (**`pT1b`**), no extrathyroidal extension, negative resection margins (`R0`), no angioinvasion.
  - **Lymph nodes (Level VI):** **2 of 8 lymph nodes positive** (`≤5` nodes); **largest metastatic deposit measures 8 mm** (`>2 mm`), **no extranodal extension (`ENE-`)**.
  - **Distant metastases:** None (`cM0`).

---

## Case 8B — More Than 5 Central Lymph Nodes (`>5`), All Micrometastases (`≤2 mm`)

### Clinical Presentation
A **31-year-old man** presents postoperatively after total thyroidectomy and prophylactic central neck dissection for a 1.5 cm classic PTC (`pT1b`, unifocal, intrathyroidal, R0, no ETE, no angioinvasion).

### Synoptic Pathology Report
- **Lymph nodes (Level VI):** **7 of 14 lymph nodes positive** (`>5` nodes); **largest metastatic focus measures 1.5 mm** (all micrometastases `≤2 mm`), **no extranodal extension (`ENE-`)**.

---

## Step-by-Step Comparison: Figure 2 vs. Official ATA 2025 Web Calculator

### 1. Primary Guideline (Figure 2 — PTC Risk Stratification)
Figure 2 classifies central-compartment (`pN1a`) nodal disease without ENE using a clean partition (**conjunction** for Low, **disjunction** for Low–Intermediate):
- **Low Risk (`<10%`):** `≤5` micrometastases **AND** all `≤2 mm` in largest dimension.
- **Low–Intermediate Risk (`10–15%`):** `pN1a` **`>2 mm` OR `>5 LNs`** (without ENE or clinically evident `≥3 cm` nodes).
- Under Figure 2, **both Case 8A** (2 nodes, largest **8 mm** → satisfies `>2 mm`) **and Case 8B** (**7 nodes**, largest 1.5 mm → satisfies `>5 LNs`) are unambiguously **Low–Intermediate Risk (10–15%)**.

### 2. Official ATA 2025 Web Calculator (`https://www.thyroid.org/dtc-calculator`, Field 4: *"Lymph Node (+LN) Mets"*)
When the clinician opens the official ATA calculator and clicks **Field 4: Lymph Node (+LN) Mets**, the only central-compartment (`N1a`) choices offered are:
1. `N/A / None`
2. **`Central (N1a), few (≤5), small (≤2 mm micrometastases)`** → Low (`<10%`)
3. **`Central (N1a), >5 LNs, >2 mm`** → Low–Intermediate (`10–15%`)
4. *(Lateral N1b and ≥3 cm options)*

Because the web calculator replaced Figure 2's **`OR`** (`>2 mm or >5 LNs`) with an implicit **`AND`** (`>5 LNs, >2 mm`), the 2 × 2 truth table of `(LN count ≤5 vs >5) × (largest focus ≤2 mm vs >2 mm)` has **two missing quadrants**:

| Central LN Count | Largest Focus `≤2 mm` | Largest Focus `>2 mm` |
| :--- | :--- | :--- |
| **`≤5` positive LNs** | Covered → Low (`<10%`) | **MISSING in Calculator** *(Case 8A: 2 LNs, 8 mm)* |
| **`>5` positive LNs** | **MISSING in Calculator** *(Case 8B: 7 LNs, 1.5 mm)* | Covered → Low–Intermediate (`10–15%`) |

---

## Lean 4 Formal Proof Reference

In [`ATA2025/RiskStratification.lean`](../ATA2025/RiskStratification.lean):
- [`gap_calculator_central_LN_few_large`](../ATA2025/RiskStratification.lean#L127) proves that `2` central LNs of `8 mm` returns `none` in the official calculator dropdown (`ataCalculatorCentralLN 2 8 = none`) while returning `lowIntermediate` in Figure 2.
- [`gap_calculator_central_LN_many_micro`](../ATA2025/RiskStratification.lean#L130) proves the identical failure for `7` central LNs of `1 mm`.
- [`gap_calculator_central_LN_general`](../ATA2025/RiskStratification.lean#L133) proves the universal theorem for **every** mixed-quadrant combination `(count ≤ 5 ∧ size > 2) ∨ (count > 5 ∧ size ≤ 2)`.

---

## Clinical Impact & Potential Harm

**Case 8A (`1–5` central lymph nodes measuring `3–15 mm`) is one of the single most common surgical pathology reports in clinical thyroidology.** When a busy endocrinologist, fellow, or tumor-board coordinator enters this patient into the official ATA web calculator:
- Seeing that the patient has only 2 nodes (not `>5`), they may select `Central (N1a), few (≤5), small (≤2 mm)` — **erroneously downgrading the patient to Low Risk (`<10%`)**, which triggers Rec 32A (**Strong recommendation *against* RAI**).
- Conversely, forcing them to pick `>5 LNs, >2 mm` misrepresents the pathology record in EHR documentation.

This case illustrates why official companion calculators should be verified mathematically against the primary guideline tables prior to release.

---

## Suggested Clarification

Change the second central-node option on `https://www.thyroid.org/dtc-calculator` from:
> `Central (N1a), >5 LNs, >2 mm`

to the exact Figure 2 disjunction:
> **`Central (N1a), >5 LNs OR any node >2 mm (without ENE, <3 cm)`**
