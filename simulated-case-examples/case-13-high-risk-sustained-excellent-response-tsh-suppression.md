# Case 13: Long-Term TSH Suppression Cessation Gap in Initially High-Risk DTC With Sustained Excellent Response (Rec 46A)

**Guideline Sections:** Recommendations 45 & 46A (*Initial and Long-Term TSH Suppression Targets*)  
**Problem Category:** Long-Term Surveillance Omission  
**Lean 4 Proof:** [`gap_rec46A_high_risk_excellent_response`](../ATA2025/SurveillanceAndDeescalation.lean#L93)

> *Simulated educational case constructed to illustrate an omitted clinical cohort in Recommendation 46A of the 2025 ATA Adult DTC Guidelines.*

---

## Clinical Presentation
A **67-year-old postmenopausal woman** returns to endocrinology clinic **7 years after initial treatment** for initially high-risk papillary thyroid carcinoma. Over the past 18 months she has developed **paroxysmal atrial fibrillation** (requiring apixaban and metoprolol) and **osteoporosis** on DXA scan (femoral neck `T-score -2.8`, lumbar spine `T-score -2.6`). She takes levothyroxine 137 µg daily and asks whether her TSH suppression can finally be relaxed into the normal reference range.

### Initial Pathology & Treatment (Year 0)
- **Preoperative Neck Ultrasound & FNA:** 3.4 cm right thyroid mass invading the sternothyroid strap muscle with two suspicious right lateral (level IV) lymph nodes; FNA **Bethesda VI (PTC)** and biopsy-proven right level IV metastasis.
- **Synoptic Pathology Report (Total Thyroidectomy + Central & Right Lateral Neck Dissection):**
  - **Histologic type:** Classic papillary thyroid carcinoma.
  - **Primary tumor:** 3.5 cm with **gross extrathyroidal extension into strap muscle (`pT3b`)**, negative surgical margins (`R0`), no angioinvasion.
  - **Lymph nodes:** 5 of 24 positive (2/8 central, 3/16 right lateral), largest 1.6 cm, no ENE (`pN1b`).
  - **2025 ATA Initial Recurrence Risk:** **ATA High Risk** (`>30%`, based on `pT3b` gross ETE).
- **Initial Adjuvant/Therapeutic RAI:** **150 mCi (5.55 GBq) ¹³¹I** after rhTSH stimulation; post-therapy SPECT/CT showed only thyroid-bed uptake and no distant metastases.

### 7-Year Surveillance History (6 Consecutive Years of Sustained Excellent Response)
- **Biochemical Labs (Years 1 through 7):**
  - Current **TSH:** `0.14 mIU/L` (mildly suppressed on levothyroxine 137 µg/day).
  - **Non-stimulated serum Tg:** Undetectable (`<0.1 ng/mL`) at every annual visit since Year 1.
  - **rhTSH-stimulated serum Tg (Year 2):** `<0.1 ng/mL`.
  - **Serum TgAb:** Undetectable (`<1.0 IU/mL`) throughout.
- **Imaging:** Annual neck ultrasounds (Years 1–7) completely negative; chest CT at Year 2 and Year 5 completely negative.
- **Current Dynamic Response Status (DATA Framework):** **Sustained Excellent Response** for 6+ consecutive years.

---

## Step-by-Step 2025 ATA Guideline Application

Compare the 2015 vs. 2025 ATA TSH-suppression guidance for this exact patient:
- **2015 ATA Recommendation 70C:** Explicitly addressed initially **high-risk** patients who achieved a clinically and biochemically disease-free (excellent) response, stating that serum TSH of `0.1–0.5 mU/L` may be considered for **up to 5 years** and then transitioned toward the reference range while weighing cardiovascular and skeletal risks.
- **2025 ATA Recommendation 46A (*Conditional recommendation, Low-certainty evidence*):**
  > Long-term TSH suppression is **not suggested** for patients with **low- or intermediate-risk disease** who have no evidence of biochemical or structural recurrence.
- **2025 ATA Recommendation 46B (*Good Practice Statement*):** Advises periodically reassessing risks and benefits of TSH suppression and target levels over time—without specifying a duration or target range for initially high-risk patients in sustained remission.
- **Result:** Because **Recommendation 46A restricts its cessation rule strictly to `low- or intermediate-risk disease`**, an initially **High-Risk** patient who has achieved 6–10 years of sustained excellent response has **no explicit TSH-suppression cessation rule or time horizon** in Rec 46A!

---

## Lean 4 Formal Proof Reference

In [`ATA2025/SurveillanceAndDeescalation.lean`](../ATA2025/SurveillanceAndDeescalation.lean):
- [`gap_rec46A_high_risk_excellent_response`](../ATA2025/SurveillanceAndDeescalation.lean#L93) proves that `evalRec46A_longTermTSH .high true = .noExplicitDurationRule` (whereas `.low`, `.lowIntermediate`, and `.intermediateHigh` with `noRecurrence = true` all map cleanly to `.rec46A_noLongTermSuppression`).

---

## Clinical Impact & Potential Harm

In older adults—particularly postmenopausal women and patients with atrial fibrillation or osteoporosis—prolonged subclinical hyperthyroidism (`TSH <0.5 mIU/L`) carries substantial **fracture, arrhythmia, heart failure, and cardiovascular mortality risk** (documented across multiple meta-analyses cited in the 2025 guidelines themselves). When an initially high-risk patient has maintained undetectable Tg, negative TgAb, and negative imaging for 5–7+ years, her residual recurrence risk drops from `>30%` to **~1–4%**. Omitting high-risk sustained-excellent-response patients from Rec 46A leads conservative clinicians and EHR TSH-target alerts to keep older survivors indefinitely suppressed at `TSH 0.1–0.5 mIU/L` long after the harms clearly outweigh the oncologic benefit.

---

## Suggested Clarification

Expand **Recommendation 46A** (or add **46C**) to state explicitly: *"In patients with initially **high-risk** DTC who maintain a **sustained excellent response** (e.g., for ≥5 years) without evidence of recurrence, TSH targets should generally be relaxed into the normal reference range, especially in older patients or those with cardiovascular or skeletal comorbidities."*
