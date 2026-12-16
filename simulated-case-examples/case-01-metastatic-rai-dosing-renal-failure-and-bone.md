# Case 01: Metastatic Radioactive Iodine (RAI) Dosing Safety Cap Contradictions

**Guideline Sections:** Recommendation 55A vs. Recommendations 56B/56C (Pulmonary Metastases) and Recommendation 57B (Bone Metastases)  
**Problem Category:** Clinical Safety & Toxicity Contradiction  
**Lean 4 Proofs:** [`contradiction_rec55A_vs_rec56B_renal_failure`](../ATA2025/SurveillanceAndDeescalation.lean#L140), [`contradiction_rec55A_vs_rec57B_elderly_bone_mets`](../ATA2025/SurveillanceAndDeescalation.lean#L153)

> *Simulated educational case constructed to illustrate an internal logical discrepancy in the 2025 ATA Adult DTC Guidelines.*

---

## Case 1A — Pulmonary Micrometastases in Chronic Kidney Disease (Rec 55A vs. Rec 56B)

### Clinical Presentation
A **56-year-old man** with long-standing diabetic nephropathy (**Stage 4 chronic kidney disease**, baseline serum creatinine **2.9 mg/dL**, eGFR **24 mL/min/1.73 m²**, non-dialysis dependent) and hypertension presents for postoperative nuclear medicine evaluation 10 weeks after total thyroidectomy with bilateral central and right lateral neck dissection (levels IIa–IV, Vb, VI–VII).

### Preoperative Workup & Pathology
- **Preoperative Neck Ultrasound:** 3.8 cm hypoechoic, irregular right thyroid mass invading the sternothyroid strap muscle; multiple abnormal right level III/IV lymph nodes (largest 2.1 cm with microcalcifications and peripheral vascularity).
- **Preoperative FNA:** Right thyroid mass — **Bethesda VI (Papillary Thyroid Carcinoma)**; right level IV lymph node — metastatic PTC (washout Tg `>5,000 ng/mL`).
- **Molecular Testing (preoperative, not required for surgical decision):** Positive for **`BRAF V600E`** and **`TERT` promoter (C228T)**; negative for *RET*/*NTRK*/*ALK* fusions.
- **Synoptic Pathology Report:**
  - **Histologic type:** Papillary thyroid carcinoma, tall-cell subtype (55% tall-cell morphology).
  - **Primary tumor:** 3.9 cm, gross extrathyroidal extension into strap muscle (**`pT3b`**), negative posterior margin (`R0`), 2 foci of angioinvasion.
  - **Lymph nodes:** 11 of 28 positive (4/9 central, 7/19 right lateral), largest metastatic focus 2.2 cm with focal extranodal extension (**`pN1b`**).
  - **AJCC 8th Edition / 2025 ATA Risk:** Stage II (`pT3b pN1b M1`), **ATA High Risk** (>30% recurrence risk).

### Postoperative Imaging, Labs, & Proposed RAI Plan
- **Chest CT (non-contrast due to CKD):** Innumerable bilateral 3–6 mm miliary pulmonary nodules consistent with pulmonary micrometastases.
- **Labs (rhTSH-stimulated):** TSH `112 mIU/L`, stimulated serum Tg **`184 ng/mL`**, TgAb undetectable (`<1.0 IU/mL`), creatinine **`2.9 mg/dL`** (eGFR `24 mL/min/1.73 m²`), hemoglobin `11.1 g/dL`, WBC `5.8 × 10³/µL`, platelets `198 × 10³/µL`.
- **Diagnostic ¹²³I Whole-Body Scan with SPECT/CT:** Diffuse bilateral pulmonary uptake confirming radioiodine-avid pulmonary micrometastases, plus minimal thyroid-bed remnant uptake.
- **Proposed Nuclear Medicine Order:** Empiric therapeutic **¹³¹I 200 mCi (7.4 GBq)** prepared with rhTSH, without blood/whole-body dosimetry.

---

## Case 1B — Iodine-Avid Bone Metastases in an Older Adult (Rec 55A vs. Rec 57B)

### Clinical Presentation
A **76-year-old woman** (eGFR `52 mL/min/1.73 m²`, well-controlled atrial fibrillation) undergoes total thyroidectomy for a 5.2 cm left thyroid mass and presents with persistent low-back and right hip pain.

### Preoperative Workup & Pathology
- **Preoperative Neck Ultrasound:** 5.2 cm solid, well-circumscribed, hypervascular left thyroid nodule; no suspicious cervical lymphadenopathy.
- **Preoperative FNA:** **Bethesda IV (Follicular Neoplasm)**. Molecular testing (**ThyroSeq v3**): **`NRAS Q61R`** + **`TERT` promoter (C250T)** co-mutation.
- **Synoptic Pathology Report:**
  - **Histologic type:** Widely invasive follicular thyroid carcinoma (FTC).
  - **Primary tumor:** 5.2 cm, intrathyroidal (**`pT3a`**), 6 foci of angioinvasion, negative surgical margins (`R0`).
  - **Lymph nodes:** `pNx` (`cN0`).
  - **2025 ATA Risk:** **ATA High Risk** (widely invasive FTC, ≥4 foci angioinvasion, distant metastases).

### Postoperative Imaging, Labs, & Proposed RAI Plan
- **MRI Spine / Pelvis & Bone Biopsy:** Osteolytic lesions in the L2 vertebral body (2.8 cm, no cord compression) and right iliac wing (3.4 cm); CT-guided biopsy confirms metastatic follicular thyroid carcinoma.
- **Labs (rhTSH-stimulated):** TSH `96 mIU/L`, stimulated Tg **`640 ng/mL`**, TgAb undetectable, creatinine `1.0 mg/dL` (eGFR `52 mL/min/1.73 m²`), CBC normal.
- **Diagnostic ¹²³I SPECT/CT:** Intense radioiodine uptake in both L2 and right iliac metastases.
- **Proposed Nuclear Medicine Order:** Empiric therapeutic **¹³¹I 200 mCi (7.4 GBq)** without dosimetry (alongside focal external-beam planning and zoledronic acid evaluation).

---

## Step-by-Step 2025 ATA Guideline Application

1. **Recommendation 55A (General Metastatic RAI Safety Cap — *Strong recommendation, Moderate-certainty evidence*):**
   > Empirically administered amounts of ¹³¹I exceeding **5.5 GBq (150 mCi)** that have high potential to exceed toxicity parameters should be avoided in patients **>70 years of age *or* with renal failure**. Such patients should be evaluated with dosimetry to confirm safety prior to RAI administration if activities >150 mCi are being considered.
   - Under Rec 55A, **both Case 1A** (age 56, renal failure) **and Case 1B** (age 76, bone metastases) are **explicitly forbidden** from receiving 200 mCi empirically without dosimetry.

2. **Recommendation 56B / 56C (Pulmonary Metastases — *Conditional recommendation, Very low-certainty evidence*):**
   - Lists empiric activities of **100–200 mCi** (3.7–7.4 GBq), adding the qualifier **(100–150 mCi for patients >70 years)** — **but omits renal failure entirely**.
   - Applied locally to **Case 1A** (age 56, ≤70), Rec 56B permits empiric **200 mCi** without dosimetry, directly contradicting Rec 55A.

3. **Recommendation 57B (Bone Metastases — *Conditional recommendation, Very low-certainty evidence*):**
   - States that administered activity may be determined empirically (**3.7–7.4 GBq [100–200 mCi]**) or using dosimetry — **omitting both age >70 years and renal failure**.
   - Applied locally to **Case 1B** (age 76), Rec 57B permits empiric **200 mCi** without dosimetry, directly contradicting Rec 55A.

---

## Lean 4 Formal Proof Reference

In [`ATA2025/SurveillanceAndDeescalation.lean`](../ATA2025/SurveillanceAndDeescalation.lean):
- [`contradiction_rec55A_vs_rec56B_renal_failure`](../ATA2025/SurveillanceAndDeescalation.lean#L140) constructs a 55-year-old patient with renal failure and pulmonary micrometastases proposed for 200 mCi empirically and proves `rec55A_forbidsEmpiricDose = true ∧ rec56_57_permitsEmpiricDose = true`.
- [`contradiction_rec55A_vs_rec57B_elderly_bone_mets`](../ATA2025/SurveillanceAndDeescalation.lean#L153) constructs a 76-year-old patient with bone metastases proposed for 200 mCi empirically and proves the identical simultaneous contradiction.

---

## Clinical Impact & Potential Harm

Radioactive iodine is cleared almost exclusively by the kidneys; impaired renal clearance (Case 1A) and age-related declines in GFR and marrow reserve (Case 1B) dramatically prolong whole-body ¹³¹I retention. Administering an unadjusted 200 mCi empiric activity without whole-body/blood dosimetry can exceed the **200 cGy bone marrow toxicity threshold** and the **80 mCi 48-hour lung retention limit**, risking severe **myelosuppression/pancytopenia** and **radiation pneumonitis or pulmonary fibrosis** (especially in diffuse miliary lung disease).

In day-to-day practice—and especially in electronic order sets, nuclear medicine SOPs, or LLM-assisted decision tools that retrieve only the organ-specific recommendation ("pulmonary metastases" → Rec 56B; "bone metastases" → Rec 57B)—the missing cross-reference silently drops Rec 55A's safety cap.

---

## Suggested Clarification

Explicitly cross-reference **Recommendation 55A** inside both **Recommendations 56B/56C** and **Recommendation 57B**: *"Empiric activities >150 mCi (5.5 GBq) without dosimetry should be avoided in patients >70 years of age or with renal impairment (see Recommendation 55A)."*
