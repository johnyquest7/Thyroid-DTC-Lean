# Case 05: rhTSH-Stimulated Thyroglobulin Cutoff Discrepancy (Table 9 vs. Recommendation 58A)

**Guideline Sections:** Table 9 (*Response Criteria After Initial Therapy*) vs. Recommendation 58A (*Tg-Positive, Scan-Negative Disease*)  
**Problem Category:** Cross-Section Numerical Threshold Contradiction  
**Lean 4 Proof:** [`conflict_table9_vs_rec58A_rhTSH_5_to_10`](../ATA2025/SurveillanceAndDeescalation.lean#L180)

> *Simulated educational case constructed to illustrate a numerical cutoff conflict between Table 9 and Recommendation 58A in the 2025 ATA Adult DTC Guidelines.*

---

## Clinical Presentation
A **58-year-old man** returns 18 months after total thyroidectomy, therapeutic central and right lateral neck dissection, and adjuvant radioactive iodine for papillary thyroid carcinoma. He feels completely well on levothyroxine 150 µg daily and has no palpable neck masses.

### Initial Diagnosis, Pathology, & Treatment
- **Preoperative Neck Ultrasound:** 4.1 cm hypoechoic right thyroid nodule with microcalcifications and two suspicious right level III/IV lymph nodes (1.4 cm and 1.2 cm).
- **Preoperative FNA:** Right thyroid mass — **Bethesda VI (PTC)**; right level IV lymph node — metastatic PTC.
- **Synoptic Pathology Report:**
  - **Histologic type:** Classic papillary thyroid carcinoma.
  - **Primary tumor:** 4.2 cm, intrathyroidal (**`pT3a`**), no extrathyroidal extension, negative margins (`R0`), no angioinvasion.
  - **Lymph nodes:** 6 of 22 positive (2/7 central, 4/15 right lateral), largest metastatic focus 1.4 cm, no extranodal extension (**`pN1b`**).
  - **2025 ATA Initial Risk:** **Intermediate–High Risk** (16–30%).
- **Initial Adjuvant RAI:** **100 mCi (3.7 GBq) ¹³¹I** after rhTSH stimulation; post-therapy SPECT/CT showed only thyroid-bed remnant uptake and no extracervical disease.

### 18-Month Response Assessment
- **Neck Ultrasound:** Empty thyroid bed; no suspicious lymph nodes in compartments II–VI (**negative neck imaging**).
- **Contrast-Enhanced CT Neck & Chest (ordered for mild Tg elevation):** No identifiable locoregional or pulmonary metastases (**negative cross-sectional imaging**).
- **Diagnostic ¹²³I Whole-Body Scan (rhTSH-stimulated):** Negative for iodine-avid disease.
- **Biochemical Labs:**
  - **Non-stimulated serum Tg (TSH `0.28 mIU/L`):** `0.8 ng/mL` (indeterminate range: `0.2–1.0 ng/mL`).
  - **Serum TgAb:** Undetectable (`<1.0 IU/mL`).
  - **rhTSH-stimulated serum Tg (72 hours after second 0.9 mg rhTSH injection; TSH `108 mIU/L`):** **`7.2 ng/mL`**.

---

## Step-by-Step 2025 ATA Guideline Application

This patient's rhTSH-stimulated Tg of **`7.2 ng/mL`** triggers two directly conflicting classifications within the same guideline:

1. **Table 9 (*Response Criteria After Initial Therapy — Post-TT with RAI*):**
   - Defines **Indeterminate Response** as: `Non-stimulated Tg 0.2–1 ng/mL` **OR** **`stimulated Tg 1–10 ng/mL`** (with negative or nonspecific imaging), **without distinguishing between thyroid hormone withdrawal (THW) and rhTSH stimulation**.
   - Defines **Biochemically Incomplete Response** as: `Non-stimulated Tg ≥1 ng/mL` **OR** **`stimulated Tg ≥10 ng/mL`**.
   - Under Table 9, **`7.2 ng/mL`** falls squarely in the **`1–10 ng/mL` Indeterminate Response** band → conservative observation and serial monitoring.

2. **Recommendation 58A (*Tg-Positive, RAI Scan-Negative Patients — Conditional recommendation, Low-certainty evidence*):**
   - Explicitly stratifies stimulated Tg cutoffs by preparation method, stating that patients with negative imaging and stimulated Tg **`<10 ng/mL` after thyroid hormone withdrawal** *or* **`<5 ng/mL` with rhTSH** are considered to have an **indeterminate response** and can be followed conservatively without empiric RAI.
   - Under Rec 58A, because this patient received **rhTSH** (which typically yields stimulated Tg values roughly half those achieved by prolonged THW), his **`7.2 ng/mL`** exceeds the **`<5 ng/mL` indeterminate threshold** — placing him outside Rec 58A's conservative indeterminate pathway and into the biochemical-incomplete / empiric-RAI / FDG-PET evaluation pathway!

---

## Lean 4 Formal Proof Reference

In [`ATA2025/SurveillanceAndDeescalation.lean`](../ATA2025/SurveillanceAndDeescalation.lean):
- [`conflict_table9_vs_rec58A_rhTSH_5_to_10`](../ATA2025/SurveillanceAndDeescalation.lean#L180) proves universally (`∀ tgTen`) that for **every** rhTSH-stimulated Tg strictly between `5.0` and `10.0 ng/mL` (i.e., `[5.0, 10.0)` ng/mL, scaled in Lean as `50 ≤ tgTen < 100`), `table9_stimTg_indeterminate = true ∧ rec58A_stimTg_indeterminate .rhTSH = false`.

---

## Clinical Impact & Potential Harm

Because **rhTSH is now the preferred stimulation method** in the 2025 ATA guidelines (Rec 34), a stimulated Tg between `5.0` and `9.9 ng/mL` after rhTSH is a routine clinical scenario:
- A clinician or EHR dynamic-risk calculator referencing **Table 9** will label the patient **Indeterminate**, relax TSH targets, and defer further imaging or empiric therapy.
- A nuclear medicine physician or endocrinologist referencing **Recommendation 58A** will classify the exact same **`7.2 ng/mL`** value as **above the rhTSH indeterminate ceiling (`5 ng/mL`)**, prompting **¹⁸F-FDG PET/CT**, stronger TSH suppression, or consideration of empiric ¹³¹I therapy.

---

## Suggested Clarification

Harmonize **Table 9** with **Recommendation 58A** by explicitly stratifying stimulated Tg cutoffs in Table 9 by stimulation method (e.g., `1–10 ng/mL after LT4 withdrawal` vs. `1–5 ng/mL after rhTSH` for Indeterminate, and `≥10 ng/mL after withdrawal` vs. `≥5 ng/mL after rhTSH` for Biochemically Incomplete)—or confirm explicitly if a unified `10 ng/mL` threshold is intended across both sections.
