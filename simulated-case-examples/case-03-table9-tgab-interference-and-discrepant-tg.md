# Case 03: Table 9 Post-TT + RAI Response Criteria — TgAb Assay Interference and Discrepant Tg

**Guideline Sections:** Table 9 (Response Criteria After Initial Therapy) vs. Table 11 (De-escalation Criteria) & Recommendation 45/46 (TSH Targets)  
**Problem Category:** Clinical Safety Hazard (Missing Assay Guard & Boolean `OR` Logic Defect)  
**Lean 4 Proofs:** [`conflict_table9_withRAI_rising_TgAb`](../ATA2025/RAIAndResponse.lean#L155), [`conflict_table9_withRAI_discrepant_Tg`](../ATA2025/RAIAndResponse.lean#L168)

> *Simulated educational cases constructed to illustrate literal logic defects in Table 9 of the 2025 ATA Adult DTC Guidelines.*

---

## Case 3A — Undetectable Immunoassay Tg Masked by Rising TgAb (Missing TgAb Guard)

### Clinical Presentation
A **42-year-old woman** with a history of Hashimoto thyroiditis returns for her 12-month postoperative response assessment after total thyroidectomy, prophylactic/therapeutic central neck dissection, and adjuvant radioactive iodine.

### Initial Diagnosis, Pathology, & Treatment
- **Preoperative Neck Ultrasound:** 2.4 cm hypoechoic right thyroid nodule with microcalcifications; background diffuse heterogeneous thyroiditis; 1.1 cm suspicious right paratracheal lymph node.
- **Preoperative FNA:** **Bethesda VI (Papillary Thyroid Carcinoma)**.
- **Synoptic Pathology Report:**
  - **Histologic type:** Classic PTC on a background of chronic lymphocytic (Hashimoto) thyroiditis.
  - **Primary tumor:** 2.5 cm, intrathyroidal (**`pT2`**), negative margins (`R0`), no angioinvasion.
  - **Lymph nodes:** 3 of 9 positive central compartment nodes, largest metastatic focus **6 mm**, no extranodal extension (**`pN1a`**).
  - **2025 ATA Initial Risk:** **Low–Intermediate Risk** (10–15%).
- **Initial Adjuvant RAI:** **75 mCi (2.78 GBq) ¹³¹I** after rhTSH stimulation; post-therapy SPECT/CT showed only thyroid-bed uptake.

### 12-Month Response Assessment
- **Neck Ultrasound:** No residual thyroid tissue and no suspicious cervical lymphadenopathy (**negative imaging**).
- **Biochemical Labs (on levothyroxine 125 µg/day; TSH `0.42 mIU/L`):**
  - **Non-stimulated serum Tg (immunometric assay):** **`<0.1 ng/mL`** (falsely suppressed by interfering antibodies).
  - **Serum TgAb Trend:**
    - Pre-RAI (Month 2): `48 IU/mL`
    - Month 6: `165 IU/mL`
    - Month 12: **`310 IU/mL`** (progressively **rising**; reference `<4.0 IU/mL`; reflex LC-MS/MS Tg ordered).

---

## Case 3B — Discrepant Non-Stimulated vs. Stimulated Tg (Boolean `OR` Defect)

### Clinical Presentation
A **49-year-old man** presents 14 months after total thyroidectomy and adjuvant **100 mCi (3.7 GBq) ¹³¹I** for a 4.2 cm classic PTC with 4 positive central lymph nodes (largest 7 mm, no ENE; `pT3a pN1a`, **Intermediate–High Risk**).

### 14-Month Response Assessment
- **Neck Ultrasound:** Completely negative for structural disease (**negative imaging**).
- **Biochemical Labs (TgAb undetectable `<1.0 IU/mL`):**
  - **Non-stimulated serum Tg (TSH `0.31 mIU/L`):** **`0.15 ng/mL`** (`<0.2 ng/mL`).
  - **rhTSH-stimulated serum Tg (ordered because of initial Intermediate–High risk; TSH `104 mIU/L`):** **`12.4 ng/mL`** (`≥10 ng/mL`).

---

## Step-by-Step 2025 ATA Guideline Application

In **Table 9** (*Response Criteria After Initial Therapy*, column **Post-Total Thyroidectomy with RAI**):

| Response Category | Literal Table 9 Criteria (Post-TT + RAI) |
| :--- | :--- |
| **Excellent** | Negative imaging **AND** (`non-stimulated Tg <0.2 ng/mL` **OR** `stimulated Tg <1 ng/mL`) — *`undetectable TgAb` is omitted!* |
| **Biochemically Incomplete** | Negative imaging **AND** (`non-stimulated Tg ≥1 ng/mL` **OR** `stimulated Tg ≥10 ng/mL` **OR** `increasing TgAb levels`) |

### Evaluation of Case 3A (Rising TgAb + Assay-Interfered Tg `<0.1 ng/mL`)
1. **Matches `Excellent` literally:** She has negative imaging AND non-stimulated Tg `<0.2 ng/mL` (`0.1 ng/mL`). Unlike **Table 11** (which explicitly requires `"TgAb undetectable"` for excellent response), Table 9 omits the TgAb guard from the Excellent cell.
2. **Simultaneously matches `Biochemically Incomplete`:** She has negative imaging AND **increasing TgAb levels** (`48 → 165 → 310 IU/mL`).
3. **Downstream Treatment Conflict (Rec 45–46):** `Excellent` calls for **normal-range TSH** (0.5–4.0 mIU/L) and surveillance de-escalation, whereas `Biochemically Incomplete` calls for **subnormal TSH suppression** and cross-sectional/functional imaging workup (Rec 31F).

### Evaluation of Case 3B (`non-stim Tg 0.15` + `stim Tg 12.4 ng/mL`)
1. **Matches `Excellent` literally:** Because Table 9 joins non-stimulated Tg `<0.2` and stimulated Tg `<1` with **`OR`**, `non-stim Tg = 0.15 < 0.2` makes the `Excellent` disjunction evaluate to `true` regardless of the stimulated Tg!
2. **Simultaneously matches `Biochemically Incomplete`:** His stimulated Tg of `12.4 ng/mL` (`≥10 ng/mL`) satisfies `Biochemically Incomplete`.
3. **Result:** A single patient with clear biochemical persistence (`stimulated Tg 12.4 ng/mL`) is simultaneously labeled `Excellent` and `Biochemically Incomplete`.

---

## Lean 4 Formal Proof Reference

In [`ATA2025/RAIAndResponse.lean`](../ATA2025/RAIAndResponse.lean):
- [`conflict_table9_withRAI_rising_TgAb`](../ATA2025/RAIAndResponse.lean#L155) proves that `nonStimTg = 0.1`, `tgAb = increasing`, `negativeImaging = true` satisfies **both** `Excellent` and `Biochemically Incomplete`.
- [`conflict_table9_withRAI_discrepant_Tg`](../ATA2025/RAIAndResponse.lean#L168) proves that `nonStimTg = 0.1`, `stimTg = 12.0`, `tgAb = undetectable`, `negativeImaging = true` satisfies **both** `Excellent` and `Biochemically Incomplete`.

---

## Clinical Impact & Potential Harm

Anti-thyroglobulin antibodies occur in **~20–25% of DTC patients** and cause false-negative/falsely low immunometric Tg measurements. If an EHR response-classification rule, clinical dashboard, or trainee applies Table 9 literally without noticing that Table 11 adds `"undetectable TgAb"`, a patient with actively rising TgAb (a well-established surrogate for persistent/recurrent disease, as in Case 3A) or a sharply elevated stimulated Tg (Case 3B) can be misclassified as an **Excellent Response**, inappropriately relaxed off TSH suppression, and denied timely cross-sectional or PET imaging.

---

## Suggested Clarification

1. Add **"and undetectable TgAb"** explicitly to Table 9's `Excellent` cell (matching Table 11).
2. Clarify the relationship between non-stimulated and stimulated Tg: if *both* are measured, **neither** may exceed its excellent-response cutoff (i.e., if stimulated Tg is obtained, it must be `<1 ng/mL`, rather than allowing a low non-stimulated Tg to override a high stimulated Tg via `OR`).
