# Case 02: Progressive Metastatic Oncocytic Thyroid Carcinoma (OTC) and the RAIR Deadlock

**Guideline Sections:** Recommendations 32C/32D vs. Recommendation 33 vs. Recommendation 59A vs. Recommendations 61–62  
**Problem Category:** Multi-Section State-Machine Deadlock & Cross-Recommendation Conflict  
**Lean 4 Proofs:** [`conflict_rec32C_vs_rec33_high_risk_OTC`](../ATA2025/RAIAndResponse.lean#L38), [`conflict_rec32D_vs_rec33_metastatic_OTC`](../ATA2025/RAIAndResponse.lean#L47), [`deadlock_rec33_vs_rec59A_metastatic_OTC`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L49)

> *Simulated educational case constructed to illustrate a multi-section logical deadlock in the 2025 ATA Adult DTC Guidelines.*

---

## Clinical Presentation
A **64-year-old man** (ECOG 0, former smoker, normal renal function) presents to a multidisciplinary thyroid oncology tumor board 7 months after total thyroidectomy for a large left thyroid mass. He now has radiographically progressive pulmonary metastases and mild exertional dyspnea.

### Preoperative Workup & Surgical Pathology
- **Preoperative Neck Ultrasound:** 4.8 cm solid, heterogeneous, hypervascular left thyroid nodule with peripheral calcifications; no suspicious cervical lymph nodes.
- **Preoperative FNA:** **Bethesda IV (Oncocytic Follicular Neoplasm)**.
- **Synoptic Pathology Report (Total Thyroidectomy):**
  - **Histologic type:** Widely invasive **oncocytic thyroid carcinoma (OTC)** (formerly Hürthle cell carcinoma; >90% oncocytic cells, widespread capsular transgression).
  - **Primary tumor:** 4.8 cm, intrathyroidal (**`pT3a`**), **5 foci of angioinvasion**, negative resection margins (`R0`).
  - **Lymph nodes:** `pNx` (`cN0`).
  - **2025 ATA Initial Recurrence Risk:** **ATA High Risk** (>30%).

### Postoperative Imaging, Molecular Profile, & Follow-Up Course
- **Immediate Postoperative Staging CT Chest/Abdomen/Pelvis:** Multiple bilateral pulmonary nodules measuring 0.8–1.5 cm (largest 1.5 cm in the right lower lobe); CT-guided biopsy confirms metastatic OTC.
- **Postoperative Decision on RAI (Month 2):** Because OTC frequently lacks radioiodine avidity, the endocrinology and nuclear medicine team follows **Recommendation 33** and performs a low-activity **diagnostic ¹²³I whole-body scan with SPECT/CT** (rhTSH-stimulated, TSH `98 mIU/L`, stimulated Tg `245 ng/mL`, TgAb negative) rather than administering empiric therapeutic ¹³¹I.
  - **Diagnostic ¹²³I SPECT/CT Result:** Mild thyroid-bed remnant uptake; **zero ¹²³I uptake in any pulmonary metastasis**.
- **¹⁸F-FDG PET/CT (Month 2):** Intense hypermetabolism across all bilateral pulmonary nodules (**`SUVmax 11.4`**), typical of dedifferentiated / non-RAI-avid OTC.
- **Comprehensive Somatic NGS Panel (Tumor Tissue):**
  - Positive for **`TERT` promoter (C228T)**, **`TP53` (R248W)**, and widespread near-haploid chromosomal copy-number loss of heterozygosity (classic OTC genomic signature).
  - Negative for *BRAF V600E*, *RET*, *NTRK1–3*, and *ALK* alterations.
- **Restaging CT Chest (Month 7):** Bilateral pulmonary nodules have increased to 1.4–2.1 cm (**+28% sum of target lesion diameters by RECIST 1.1** over 5 months); unstimulated serum Tg has climbed to **`418 ng/mL`**.
- **Proposed Medical Oncology Plan:** Initiate first-line **lenvatinib 24 mg daily** (Recommendation 62) for progressive radioiodine-refractory (RAIR) metastatic DTC without an actionable biomarker-linked first-line target.

---

## Step-by-Step 2025 ATA Guideline Application

Tracing this patient through the 2025 guidelines produces **two sequential logical failures**:

### 1. Immediate Postoperative Conflict (Rec 32C/32D vs. Rec 33)
- **Recommendations 32C & 32D (*Strong recommendation, Moderate-certainty evidence*):** Routinely recommend RAI therapy after total thyroidectomy for patients with **high-risk DTC** (32C) or **distant metastatic DTC** (32D). Because the guidelines define `DTC = PTC ∪ FTC ∪ OTC` and neither 32C nor 32D excludes OTC, both fire with **Strong** grade for this patient.
- **Recommendation 33 (*Conditional recommendation, Very low-certainty evidence*):** Specifically addresses OTC and states that recommendations for adjuvant/therapeutic RAI in OTC are **uncertain**, adding that *"if empirical RAI therapy is not administered, diagnostic WBS may be considered"* to evaluate iodine avidity before deciding on therapeutic RAI.
- **Result:** For high-risk and metastatic OTC, Rec 32C/D (Strong: routine RAI) and Rec 33 (Conditional: uncertain; diagnostic WBS allowed instead of empiric RAI) directly conflict.

### 2. Multi-Section State-Machine Deadlock (Rec 33 vs. Rec 59A vs. Rec 61–62)
- Having followed **Recommendation 33**, the patient received a **diagnostic WBS** (showing zero metastatic uptake alongside strongly FDG-avid, RECIST-progressive disease) and **never received an ablative or therapeutic ¹³¹I dose**.
- Now turn to **Recommendation 59A (*Good Practice Statement*):**
  > Patients who have not received RAI for ablation or therapy **cannot be diagnosed with RAIR DTC** (*explicitly including OTC*). Ablation or therapeutic RAI should be used to assess the disease state of patients who fit the criteria for RAI.
- **Recommendations 61–62** (systemic MKI therapy such as lenvatinib) require the patient to be classified as having **RAIR DTC**.
- **Result (Deadlock):** Following Rec 33 places the patient in a state where Rec 59A formally **blocks** the RAIR diagnosis and therefore blocks entry into Rec 61–62—even with biopsy-proven, RECIST-progressive, strongly FDG-avid, diagnostic-scan-negative metastatic OTC! The only way to satisfy Rec 59A literally is to administer an empiric therapeutic/ablative ¹³¹I dose that Rec 33 deems uncertain and unlikely to benefit an FDG-avid, diagnostic-scan-negative OTC.

---

## Lean 4 Formal Proof Reference

- [`conflict_rec32C_vs_rec33_high_risk_OTC`](../ATA2025/RAIAndResponse.lean#L38) and [`conflict_rec32D_vs_rec33_metastatic_OTC`](../ATA2025/RAIAndResponse.lean#L47) prove the direct contradiction between Rec 32C/D (`routineRAI`) and Rec 33 (`otcUncertainDiagnosticWBS`).
- [`deadlock_rec33_vs_rec59A_metastatic_OTC`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L49) proves that for a metastatic OTC patient who followed Rec 33 (`receivedTherapeuticRAI = false`, `diagnosticWBSNegative = true`, `fdgAvidProgressiveMets = true`), `canDiagnoseRAIR = false ∧ eligibleForRec61_62_SystemicTx = false`.

---

## Clinical Impact & Potential Harm

1. **Insurance Prior-Authorization Denials:** Payers and oncology utilization-management algorithms increasingly enforce literal guideline eligibility checklists before approving costly multikinase inhibitors like lenvatinib. A literal application of Rec 59A can trigger automatic denial of lenvatinib until the patient receives an unnecessary, futile empiric ¹³¹I treatment.
2. **Delayed Systemic Therapy & Avoidable Toxicity:** Forcing a patient with rapidly progressing, FDG-avid OTC through a low-iodine diet, TSH stimulation, and 100–200 mCi of empiric ¹³¹I delays effective systemic therapy by 2–3 months while exposing the patient to salivary/marrow radiation toxicity with minimal probability of clinical response.

---

## Suggested Clarification

1. Explicitly scope **Recommendations 32C/32D** with *"for PTC and FTC (for OTC, see Recommendation 33)"*.
2. Add an explicit exception clause to **Recommendation 59A** clarifying whether patients with OTC who have **negative high-quality diagnostic ¹²³I/¹³¹I SPECT/CT imaging plus progressive, FDG-avid structural metastases** may be classified as functionally RAIR (or eligible for systemic therapy under Rec 61–62) without first receiving an empiric therapeutic ¹³¹I dose.
