# Case 15: First-Line Systemic Therapy in `BRAF V600E`-Mutated RAIR-DTC (Rec 62 vs. Rec 70A Ambiguity)

**Guideline Sections:** Recommendation 62 (*First-Line MKI Therapy*) vs. Recommendation 70A (*First-Line `BRAF V600E` Therapy*)  
**Problem Category:** Biomarker-Exclusion Ambiguity in Systemic Therapy Sequencing  
**Lean 4 Proof:** [`ambiguity_rec62_vs_rec70A_BRAFV600E_firstLine`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L141)

> *Simulated educational case constructed to illustrate a first-line eligibility ambiguity for `BRAF V600E`-positive RAIR-DTC in the 2025 ATA Adult DTC Guidelines.*

---

## Clinical Presentation
A **62-year-old man** (`ECOG 0`, blood pressure `122/74 mmHg` on no antihypertensives, normal renal/hepatic/cardiac function, no hemoptysis, no aerodigestive invasion, no bleeding/fistula risk) presents to medical oncology with **progressive, radioiodine-refractory (RAIR) metastatic papillary thyroid carcinoma**. He desires active systemic therapy and has **no contraindications to lenvatinib** (he is an ideal candidate for multikinase inhibitor therapy).

### Prior History, Pathology, & RAIR Confirmation
- **Initial Treatment (3 years ago):** Total thyroidectomy + bilateral central and right lateral neck dissection for a 4.1 cm tall-cell PTC (`pT3b pN1b`, gross strap muscle invasion, ENE+, **ATA High Risk**), followed by **150 mCi ¹³¹I** (post-therapy SPECT/CT showed minimal neck uptake and no pulmonary uptake).
- **RAIR Confirmation (1 year ago):** After rising serum Tg (`118 ng/mL`) and new bilateral pulmonary nodules, he received a therapeutic **150 mCi ¹³¹I** dose; post-therapy SPECT/CT showed **zero radioiodine uptake** in multiple 1.0–1.4 cm bilateral pulmonary metastases → formally confirmed **RAIR-DTC** per Rec 59A.

### Current Staging Imaging & Molecular Profile
- **Contrast CT Chest/Abdomen/Pelvis (Current vs. 8 Months Ago):** Bilateral pulmonary metastases increased from 1.0–1.4 cm to **1.5–2.2 cm** plus a new 1.8 cm subcarinal mediastinal node (**+34% sum of target lesions by RECIST 1.1**); non-stimulated Tg now **`286 ng/mL`**.
- **Comprehensive Tissue NGS Panel:**
  - **Actionable alteration:** **`BRAF V600E`** (VAF 41%) + `TERT` promoter (C228T).
  - **Negative for:** *RET*, *NTRK1–3*, and *ALK* fusions; microsatellite stable (MSS); TMB `3 mut/Mb`.
- **Oncology Decision:** Should this **good lenvatinib candidate** with **`BRAF V600E`** RAIR-DTC receive first-line **lenvatinib** (Rec 62) or first-line **dabrafenib + trametinib** (FDA tissue-agnostic approval for `BRAF V600E` solid tumors)?

---

## Step-by-Step 2025 ATA Guideline Application

Compare the exact eligibility wording of **Recommendation 62** and **Recommendation 70A**:

1. **Recommendation 62 (*Strong recommendation, High-certainty evidence*):**
   > For patients with progressive RAIR DTC **without an actionable biomarker-linked FDA-approved first-line therapy** (or when such therapy is unavailable), **lenvatinib** (or sorafenib) is recommended as first-line systemic therapy.
   - *Key legal/regulatory fact:* **Dabrafenib + trametinib** received **FDA tissue-agnostic accelerated approval (June 2022)** for unresectable/metastatic `BRAF V600E` solid tumors (albeit formally after prior therapy with no satisfactory alternative options, and widely listed on oncology biomarker panels as an FDA-approved `BRAF V600E` biomarker-linked therapy).
   - If a clinical decision engine, payer, or oncologist classifies `BRAF V600E` as an *"actionable biomarker-linked FDA-approved therapy"* under Rec 62's exclusion clause, **Case 15 is excluded from Recommendation 62 (lenvatinib)**.

2. **Recommendation 70A (*Conditional recommendation, Moderate-certainty evidence*):**
   > For patients with `BRAF V600E`-mutated RAIR DTC who are **poor candidates for lenvatinib** (e.g., high bleeding/fistula risk, uncontrolled hypertension, severe cardiac comorbidity), first-line BRAF-directed therapy (dabrafenib ± trametinib) may be considered.
   - Because **Case 15 is a GOOD candidate for lenvatinib** (`goodLenvatinibCand = true`), he **fails Recommendation 70A's precondition**!

3. **Result:** Under the biomarker-exclusion reading of Rec 62, a `BRAF V600E`-positive RAIR-DTC patient who **is** a good lenvatinib candidate matches **neither Rec 62 nor Rec 70A** (zero first-line directives)—even though the guideline authors' clinical intent (evident from comparing Rec 62, 70A, and 70B) is clearly that **lenvatinib remains first-line (Rec 62)** for good MKI candidates with `BRAF V600E` and BRAF-directed therapy is preferred **post-MKI (Rec 70B)** or first-line only in **poor lenvatinib candidates (Rec 70A)**!

---

## Lean 4 Formal Proof Reference

In [`ATA2025/AdvancedRAIRAndSurvivorship.lean`](../ATA2025/AdvancedRAIRAndSurvivorship.lean):
- [`ambiguity_rec62_vs_rec70A_BRAFV600E_firstLine`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L141) proves that when `BRAF V600E` triggers Rec 62's FDA-approved biomarker exclusion (`treatBRAFV600EAsFDAFirstLine = true`), `evalSystemicTherapy witness_BRAFV600E_goodLenv_firstLine true = []` — leaving the patient with **no matching first-line therapy**.

---

## Clinical Impact & Potential Harm

`BRAF V600E` is present in **45–60% of papillary thyroid carcinomas** and is by far the most common genomic alteration encountered in RAIR-DTC clinics:
- Ambiguity over whether `"actionable biomarker-linked FDA-approved first-line therapy"` in Rec 62 includes `BRAF V600E` (or only `NTRK`/`RET`/`ALK` fusions per Rec 67–69) creates real-world discordance between community oncologists, specialty tumor boards, and commercial oncology pathway/prior-authorization engines.
- Notably, randomized Phase 2 data (Shah et al.) showed high response rates with lenvatinib vs. BRAF/MEK inhibitors, and dabrafenib + trametinib's FDA tumor-agnostic label specifically applies when no satisfactory alternative treatment exists—making explicit enumeration in Rec 62 essential.

---

## Suggested Clarification

Replace the open-ended exclusion phrase in **Recommendation 62** with an explicit enumeration:
> *"For patients with progressive RAIR DTC **without an `NTRK`, `RET`, or `ALK` fusion (Recommendations 67–69)—including patients with `BRAF V600E`-mutated DTC who are appropriate candidates for MKI therapy**—lenvatinib is recommended as first-line systemic therapy (for `BRAF V600E` patients who are poor candidates for lenvatinib, see Recommendation 70A)."*
