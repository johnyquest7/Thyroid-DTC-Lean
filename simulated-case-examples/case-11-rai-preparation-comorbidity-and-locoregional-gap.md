# Case 11: Radioactive Iodine Preparation — Comorbidity Precedence Conflict (Rec 34B vs. 34E) & Locoregional Therapeutic RAI Gap (Rec 34A–E)

**Guideline Sections:** Recommendations 34A–E (*Preparation for RAI Therapy: rhTSH vs. Levothyroxine Withdrawal*)  
**Problem Category:** Safety Precedence Conflict & Specification Coverage Gap  
**Lean 4 Proofs:** [`conflict_rec34B_vs_rec34E_metastatic_comorbidity`](../ATA2025/RAIAndResponse.lean#L92), [`gap_rec34_locoregional_therapeutic_RAI`](../ATA2025/RAIAndResponse.lean#L84)

> *Simulated educational cases constructed to illustrate a precedence conflict and an uncovered clinical indication in Recommendation 34 of the 2025 ATA Adult DTC Guidelines.*

---

## Case 11A — Iodine-Avid Pulmonary Metastases in Severe Heart Failure (Rec 34B vs. Rec 34E)

### Clinical Presentation
A **72-year-old man** with **NYHA Class III ischemic cardiomyopathy (LVEF 28%)**, severe three-vessel coronary artery disease, recurrent major depressive disorder, and mild hyponatremia (`Na+ 132 mEq/L`) presents 10 weeks after total thyroidectomy for a 4.5 cm widely invasive follicular thyroid carcinoma (`pT3a pN0 M1`, **ATA High Risk**).

### Postoperative Imaging & Labs
- **Chest CT:** Bilateral 6–12 mm pulmonary metastases (biopsy-confirmed FTC).
- **Labs (on levothyroxine 100 µg/day):** TSH `0.45 mIU/L`, non-stimulated Tg `142 ng/mL`, TgAb negative, creatinine `1.3 mg/dL` (eGFR `55 mL/min/1.73 m²`).
- **Nuclear Medicine Question:** Should this patient be prepared for therapeutic **¹³¹I (125–150 mCi, capped per Rec 55A)** using **recombinant human TSH (rhTSH)** or **4 weeks of levothyroxine withdrawal (THW)**?

---

## Case 11B — Healthy `M0` Patient Receiving Therapeutic RAI for Unresectable Locoregional Nodal Recurrence (Rec 34A–E Coverage Gap)

### Clinical Presentation
A **45-year-old otherwise healthy woman** (no cardiovascular, psychiatric, or renal comorbidities; ECOG 0) presents 2 years after total thyroidectomy and central neck dissection (without prior RAI) for classic PTC (`pT2 pN1a`).

### Imaging, Biopsy, & Proposed Treatment
- **Surveillance Neck Ultrasound & Contrast Neck/Chest CT:** Solitary **1.3 cm hypervascular retrotracheal / upper-mediastinal (level VII) nodal recurrence** adherent to the tracheoesophageal groove in a previously dissected field near her sole functioning recurrent laryngeal nerve (contralateral vocal cord paresis from prior surgery). Chest/abdomen/pelvis CT shows **no distant metastases (`M0`)**.
- **FNA Cytology & Washout:** Confirmed metastatic PTC (washout Tg `>10,000 ng/mL`); serum Tg `14.8 ng/mL` (rising), TgAb negative.
- **Tumor Board Plan:** Given prohibitive bilateral vocal-cord paralysis risk with re-operative dissection, the multidisciplinary team elects **therapeutic ¹³¹I (150 mCi)** aimed at known **locoregional persistent structural disease (`M0`)**.
- **Nuclear Medicine Question:** Which sub-recommendation of **Recommendation 34** governs RAI preparation (rhTSH vs. THW) for therapeutic treatment of **locoregional (`M0`) structural disease** in a healthy adult?

---

## Step-by-Step 2025 ATA Guideline Application

Examine the five clauses of **Recommendation 34**:
- **Rec 34A:** Avoid routine pre-treatment preparation when RAI is not indicated.
- **Rec 34B (*Good Practice Statement*):** **rhTSH is recommended over LT4 withdrawal** in patients with **serious comorbidities** that would be exacerbated by hypothyroidism (e.g., heart failure, severe ischemic heart disease, severe psychiatric illness, hyponatremia).
- **Rec 34C (*Strong, High*):** **rhTSH preferred** for **remnant ablation** in low-risk disease (if RAI is elected).
- **Rec 34D (*Conditional, Low*):** **rhTSH preferred** for **adjuvant therapy** in intermediate-risk disease.
- **Rec 34E (*Conditional, Low*):** **Either LT4 withdrawal or rhTSH** may be used for treatment of **distant metastatic disease (`M1`)**.

### Evaluation of Case 11A (Metastatic `M1` + Severe Heart Failure)
- **Rec 34B (GPS):** Mandates **rhTSH only** (LT4 withdrawal is unsafe in LVEF 28% heart failure + depression + hyponatremia).
- **Rec 34E (Conditional):** Applies unconditionally to `M1` distant metastases and permits **either LT4 withdrawal or rhTSH** without cross-referencing Rec 34B's comorbidity override.
- **Result:** Both Rec 34B and Rec 34E fire simultaneously with conflicting permissions (`rhTSHOnly` vs. `eitherTHWOrRhTSH`).

### Evaluation of Case 11B (Healthy `M0` Locoregional Therapeutic RAI)
- Fails **Rec 34B** (healthy, no serious comorbidities).
- Fails **Rec 34C** (not low-risk remnant ablation).
- Fails **Rec 34D** (not adjuvant therapy for presumed microscopic residual disease; this is **therapeutic** RAI for biopsy-proven structural disease).
- Fails **Rec 34E** (not **distant** metastases — strictly `M0` locoregional disease).
- **Result:** **Zero sub-recommendations in Rec 34A–E match healthy `M0` therapeutic RAI for persistent/recurrent locoregional structural disease.**

---

## Lean 4 Formal Proof Reference

In [`ATA2025/RAIAndResponse.lean`](../ATA2025/RAIAndResponse.lean):
- [`conflict_rec34B_vs_rec34E_metastatic_comorbidity`](../ATA2025/RAIAndResponse.lean#L92) proves that a patient with `distantMetastatic` disease AND `seriousComorbidity = true` triggers both `Rec 34B (rhTSHOnly)` and `Rec 34E (eitherTHWOrRhTSH)`.
- [`gap_rec34_locoregional_therapeutic_RAI`](../ATA2025/RAIAndResponse.lean#L84) proves that a healthy patient undergoing `locoregionalTherapeutic` RAI returns `[]` (no matching preparation rule).

---

## Clinical Impact & Potential Harm

- **In Case 11A:** Inducing severe overt hypothyroidism (`TSH >30 mIU/L` for 3–4 weeks) in a 72-year-old with LVEF 28% heart failure and baseline hyponatremia risks acute decompensated heart failure, worsening hyponatremia, bradyarrhythmia, or psychiatric decompensation. Yet insurers frequently deny off-label rhTSH in `M1` disease citing Rec 34E ("withdrawal is acceptable in M1") unless Rec 34B's precedence is explicit.
- **In Case 11B:** Without an explicit preparation rule for `M0` therapeutic locoregional RAI, rhTSH prior authorizations are routinely challenged as neither "adjuvant" (Rec 34D) nor "distant metastatic" (Rec 34E), forcing avoidable hypothyroid morbidity in working-age adults.

---

## Suggested Clarification

1. Add an explicit precedence clause to **Recommendation 34E**: *"…except in patients with serious comorbidities where hypothyroidism is contraindicated, in whom rhTSH is required (see Recommendation 34B)."*
2. Expand **Recommendation 34D or 34E** to explicitly cover **therapeutic RAI for known locoregional (`M0`) persistent or recurrent structural disease**.
