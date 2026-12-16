# Case 16: Second-Line Post-MKI Cabozantinib Exclusion for "Other Potentially Targetable" Drivers (Rec 66 vs. Rec 71)

**Guideline Sections:** Recommendation 66 (*Second-Line Cabozantinib After MKI Progression*) vs. Recommendation 71 (*Other Potentially Targetable Alterations*)  
**Problem Category:** Second-Line Systemic Therapy Coverage Gap  
**Lean 4 Proof:** [`gap_rec66_secondLine_otherTargetableDriver`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L154)

> *Simulated educational case constructed to illustrate a wording-induced second-line therapy gap in Recommendation 66 of the 2025 ATA Adult DTC Guidelines.*

---

## Clinical Presentation
A **57-year-old woman** (`ECOG 1`, well-controlled hypertension on amlodipine, normal renal and hepatic function) presents to medical oncology with **radiographic disease progression after 16 months of first-line lenvatinib** for radioiodine-refractory metastatic follicular-variant / papillary thyroid carcinoma. She desires second-line systemic therapy and has no contraindications to cabozantinib.

### Prior Treatment Course & Molecular Profile
- **Initial Diagnosis & RAIR Status:** Total thyroidectomy + neck dissection for a 3.8 cm invasive follicular-variant / poorly differentiated-foci PTC (`pT3a pN1b M1`), followed by **150 mCi ¹³¹I** (no pulmonary uptake on post-therapy SPECT/CT → confirmed **RAIR-DTC** per Rec 59A).
- **Comprehensive Tissue NGS Panel (Performed Prior to First-Line Therapy):**
  - **Identified Alteration:** **`TPR–MET` fusion** *(or equivalently, an **`FGFR2` fusion**, **`ROS1` fusion**, or **`HRAS` / `PIK3CA` / `TSC1/2`** alteration — classified under Rec 71 as an **"other potentially targetable oncogenic alteration"** lacking a dedicated FDA-approved first-line thyroid-cancer therapy)*.
  - **Negative for:** `BRAF V600E`, `NTRK1–3`, `RET`, and `ALK` fusions; MSS; TMB `4 mut/Mb`.
- **First-Line Therapy (Per Recommendation 71):** Because no matched `MET`-fusion clinical trial was locally accessible at initial progression, the oncology team followed **Recommendation 71** (*"clinical trial of targeted therapy or first-line lenvatinib"*) and initiated **lenvatinib 24 mg daily**, achieving a partial response lasting 16 months.
- **Current Restaging CT Chest/Abdomen/Pelvis:** Enlargement of three bilateral pulmonary metastases and a new 1.9 cm right hilar lymph node (**+26% RECIST progression on lenvatinib**); serum Tg rose from `64` to `192 ng/mL`.
- **Proposed Second-Line Therapy:** **Cabozantinib 60 mg daily** (FDA-approved second-line therapy based on the Phase 3 **COSMIC-311** randomized trial; incidentally also a potent `MET`/`VEGFR2`/`AXL` multikinase inhibitor!).

---

## Step-by-Step 2025 ATA Guideline Application

Compare the subtle wording shift between **Recommendation 62** (first-line) and **Recommendation 66** (second-line):

1. **Recommendation 71 (*Conditional recommendation, Low-certainty evidence*):**
   - Covers first-line therapy for RAIR-DTC harboring **"other potentially targetable alterations"** (beyond `NTRK`, `RET`, `ALK`, `BRAF V600E`), recommending a clinical trial *or* standard first-line lenvatinib.
   - This patient appropriately received first-line lenvatinib under Rec 71.

2. **Recommendation 66 (*Strong recommendation, High-certainty evidence*):**
   > For patients with progressive RAIR DTC **without an actionable oncogenic driver alteration** who progress on or cannot tolerate first-line MKI therapy, **cabozantinib** is recommended as second-line therapy.
   - Notice the wording drift: whereas **Rec 62** excluded only patients with an *"actionable biomarker-linked **FDA-approved first-line therapy**,"* **Rec 66** broadens the exclusion to any patient **with an *"actionable oncogenic driver alteration"***—without limiting the exclusion to alterations that actually have an **FDA-approved, available gene-specific therapy** (i.e., `NTRK`, `RET`, `ALK`, or `BRAF V600E`)!

3. **Result (Second-Line Coverage Gap):**
   - Because this patient harbors a potentially actionable oncogenic driver (`TPR–MET` or `FGFR2` fusion) **without** an FDA-approved second-line gene-specific therapy (and without an available local trial):
     - She is **excluded from Recommendation 66 (cabozantinib)** by its literal `"without an actionable oncogenic driver alteration"` clause.
     - She does **not** match Rec 67 (`NTRK`), Rec 68 (`RET`), Rec 69 (`ALK`), or Rec 70B (`BRAF V600E` post-MKI).
     - **Rec 71** is scoped to *first-line* management.
   - Literally applied, she falls into a **dead zone with zero second-line therapy recommendations**—ironically excluding her from cabozantinib, which is both FDA-approved post-MKI (COSMIC-311) and pharmacologically active against `MET`!

---

## Lean 4 Formal Proof Reference

In [`ATA2025/AdvancedRAIRAndSurvivorship.lean`](../ATA2025/AdvancedRAIRAndSurvivorship.lean):
- [`gap_rec66_secondLine_otherTargetableDriver`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L154) proves that a patient with `driver := .otherPotentiallyTargetable` in `line := .secondLineAfterMKI` returns `evalSystemicTherapy witness_otherDriver_postMKI false = []` (no recommended second-line directive).

---

## Clinical Impact & Potential Harm

As comprehensive DNA/RNA next-generation sequencing becomes standard of care in advanced RAIR-DTC, a growing fraction of patients test positive for non-canonical potentially targetable drivers (`ROS1`, `MET`, `FGFR`, `ERBB2`, `HRAS`, `PIK3CA`) for which no FDA-approved thyroid therapy or nearby clinical trial exists. A literal exclusion in Rec 66 risks **payer denials of FDA-approved second-line cabozantinib** (a high-certainty, progression-free-survival–prolonging therapy) purely because the patient's NGS report flagged an "actionable alteration" in an unrelated or investigational pathway.

---

## Suggested Clarification

Align **Recommendation 66's** exclusion clause with **Recommendation 62**:
> *"For patients with progressive RAIR DTC **without an available, FDA-approved gene-specific therapy for an identified oncogenic driver (`NTRK`, `RET`, `ALK`, or `BRAF V600E`; see Recommendations 67–70B)** who experience progression on or intolerance to first-line MKI therapy, **cabozantinib** is recommended as second-line therapy."*
