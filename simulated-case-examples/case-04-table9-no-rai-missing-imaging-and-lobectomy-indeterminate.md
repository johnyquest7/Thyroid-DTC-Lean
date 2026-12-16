# Case 04: Table 9 Post-TT Without RAI (Missing Imaging Guard) & Hemithyroidectomy Indeterminate Gap

**Guideline Sections:** Table 9 (*Response Criteria After Initial Therapy*: Post-TT Without RAI & Post-Hemithyroidectomy Columns)  
**Problem Category:** Missing Safety Guard & Unclassified Response Gap  
**Lean 4 Proofs:** [`conflict_table9_noRAI_excellent_and_structural`](../ATA2025/RAIAndResponse.lean#L199), [`gap_table9_hemithyroidectomy_indeterminate`](../ATA2025/RAIAndResponse.lean#L224)

> *Simulated educational cases constructed to illustrate two specification defects in the non-RAI columns of Table 9 in the 2025 ATA Adult DTC Guidelines.*

---

## Case 4A — Biopsy-Proven Nodal Recurrence with Tg `<2.5 ng/mL` After TT Without RAI

### Clinical Presentation
A **51-year-old woman** returns for her 18-month surveillance visit after undergoing total thyroidectomy **without radioactive iodine** for a 2.6 cm classic papillary thyroid carcinoma.

### Initial Pathology & Postoperative Course
- **Preoperative Neck Ultrasound:** 2.6 cm right thyroid nodule (`TI-RADS 5`), plus a 1.8 cm benign-appearing left spongiform nodule (patient chose total thyroidectomy over lobectomy to address bilateral nodularity and avoid potential completion surgery).
- **Synoptic Pathology Report:**
  - **Histologic type:** Classic PTC, unifocal, 2.6 cm (**`pT2`**), microscopic positive anterior margin (`R1` anterior), no extrathyroidal extension, no angioinvasion.
  - **Lymph nodes:** `pNx` (`cN0`).
  - **2025 ATA Initial Risk:** **Low Risk** (`<10%`); RAI omitted per Rec 32A.

### 18-Month Surveillance Results
- **Biochemical Labs (on levothyroxine 112 µg/day; TSH `1.1 mIU/L`):**
  - **Non-stimulated serum Tg:** **`1.4 ng/mL`** (`<2.5 ng/mL`).
  - **Serum TgAb:** Undetectable (`<1.0 IU/mL`).
- **Surveillance Neck Ultrasound:** Identifies a new **1.3 cm rounded right level IV lymph node** with loss of fatty hilum, microcalcifications, and a small cystic component.
- **Lymph Node FNA & Washout:** Cytology positive for **metastatic papillary thyroid carcinoma**; FNA needle-washout Tg **`4,800 ng/mL`**.

---

## Case 4B — Equivocal Lymph Node & Indeterminate Contralateral Nodule After Lobectomy

### Clinical Presentation
A **37-year-old woman** returns 12 months after an uncomplicated right thyroid lobectomy for a 1.6 cm low-risk classic PTC (`pT1b pN0`, R0, unifocal, intrathyroidal; **ATA Low Risk**).

### 12-Month Surveillance Results
- **Labs:** TSH `1.6 mIU/L` (euthyroid off levothyroxine); routine serum Tg not ordered per Rec 47D.
- **Surveillance Neck Ultrasound:**
  - Right surgical bed: No mass.
  - Right level VI: A single **7 mm rounded lymph node** with indistinct hilum, no microcalcifications, no cystic change, and no hypervascularity (**nonspecific/equivocal**, below the 8–10 mm FNA threshold per Rec 31D).
  - Contralateral left thyroid lobe: A newly appreciated **1.1 cm solid isoechoic nodule** with smooth margins (ATA intermediate/low suspicion; unbiopsied, planned for serial ultrasound monitoring).

---

## Step-by-Step 2025 ATA Guideline Application

### Evaluation of Case 4A (Post-TT Without RAI Column of Table 9)
In **Table 9**, the **Post-Total Thyroidectomy without RAI** column states:
- **Excellent Response:** `Non-stimulated Tg <2.5 ng/mL` — **omitting both `"negative imaging"` and `"undetectable TgAb"`**!
- **Structurally Incomplete Response:** `Structural or functional evidence of disease with any Tg level, with or without TgAb`.
- **Result:** Literally evaluating Table 9 on Case 4A (`non-stim Tg = 1.4 < 2.5 ng/mL`, biopsy-proven lateral nodal recurrence) triggers **both `Excellent Response` AND `Structurally Incomplete Response` simultaneously**! (Notably, a 2026 *JCEM* validation cohort [PMID: 42865144] independently confirmed that structural recurrences do occur below the new `2.5 ng/mL` Tg cutoff, underscoring why imaging cannot be omitted from the `Excellent` definition.)

### Evaluation of Case 4B (Post-Hemithyroidectomy Column of Table 9)
In **Table 9**, the **Post-Hemithyroidectomy (Lobectomy)** column lists:
- **Excellent Response:** Negative imaging (no suspicious structural findings).
- **Indeterminate Response:** **`N/A`** (not applicable).
- **Biochemically Incomplete Response:** `N/A`.
- **Structurally Incomplete Response:** Structural or functional evidence of disease.
- **Result:** Case 4B has neither clean negative imaging (excluding `Excellent`) nor proven/high-suspicion structural disease (excluding `Structurally Incomplete`). Because Table 9 marks `Indeterminate` as **`N/A`**, this very common post-lobectomy scenario—a sub-centimeter nonspecific node or an indeterminate contralateral nodule—falls into **no response category at all**.

---

## Lean 4 Formal Proof Reference

In [`ATA2025/RAIAndResponse.lean`](../ATA2025/RAIAndResponse.lean):
- [`conflict_table9_noRAI_excellent_and_structural`](../ATA2025/RAIAndResponse.lean#L199) proves that a post-TT-without-RAI patient with `nonStimTg = 1.0 ng/mL` and `structuralDisease = true` satisfies both `Excellent` and `Structurally Incomplete`.
- [`gap_table9_hemithyroidectomy_indeterminate`](../ATA2025/RAIAndResponse.lean#L224) proves that a post-lobectomy patient with `nonspecificImagingFindings = true` and `structuralDisease = false` returns an **empty list `[]`** of valid Table 9 response categories.

---

## Clinical Impact & Potential Harm

- **In Case 4A:** Automated EHR risk trackers or clinical scripts parsing Table 9's biochemical cutoff (`Tg <2.5 ng/mL`) without an explicit negative-imaging precondition can display *"Excellent Response"* directly on a chart alongside biopsy-proven nodal metastasis—risking false reassurance, delayed surgical referral, or erroneous de-escalation of TSH targets.
- **In Case 4B:** Clinicians documenting dynamic risk stratification (DATA framework) after lobectomy—now the preferred initial operation for most `cT1–T2N0M0` DTCs—have no valid Table 9 label for nonspecific ultrasound findings, forcing arbitrary misclassification as either `"Excellent"` (understating follow-up need) or `"Structurally Incomplete"` (triggering unnecessary anxiety, biopsy, or completion thyroidectomy).

---

## Suggested Clarification

1. Add **"Negative imaging and undetectable TgAb"** explicitly to the `Excellent Response` cell for **Post-Total Thyroidectomy without RAI** in Table 9.
2. Restore an **imaging-based `Indeterminate Response`** cell for **Post-Hemithyroidectomy** (e.g., *"Nonspecific ultrasound findings or indeterminate contralateral thyroid nodules requiring continued sonographic surveillance"*).
