# Case 07: Initial Surgical Extent Coverage Gaps — Bilateral `cT1–T2N0M0` and Non-Low-Risk `cT2N0M0` PTC (Rec 15A–C)

**Guideline Sections:** Recommendations 15A, 15B, and 15C (*Extent of Initial Thyroid Surgery*)  
**Problem Category:** Specification Coverage Gaps (Zero Matching Rules)  
**Lean 4 Proofs:** [`coverage_gap_rec15_bilateral_cT1`](../ATA2025/Surgery.lean#L190), [`coverage_gap_rec15_bilateral_cT2`](../ATA2025/Surgery.lean#L203), [`coverage_gap_rec15_nonLowRisk_cT2`](../ATA2025/Surgery.lean#L217)

> *Simulated educational cases constructed to illustrate clinical profiles uncovered by the literal eligibility clauses of Recommendations 15A–C in the 2025 ATA Adult DTC Guidelines.*

---

## Case 7A — Bilateral Biopsy-Proven `cT1bN0M0` Papillary Thyroid Carcinoma

### Clinical Presentation
A **44-year-old woman** is referred to endocrine surgery after bilateral thyroid nodules were evaluated on ultrasonography and fine-needle aspiration.

### Preoperative Workup
- **Preoperative Neck Ultrasound:**
  - Right lobe: **1.4 × 1.1 cm** taller-than-wide, markedly hypoechoic nodule with punctate echogenic foci (`ACR TI-RADS 5`), intrathyroidal, no capsular abutment.
  - Left lobe: **1.1 × 0.9 cm** irregular hypoechoic nodule with microcalcifications (`ACR TI-RADS 5`), intrathyroidal.
  - Cervical lymph nodes (levels II–VII): Completely normal morphology bilaterally (`cN0`).
- **Preoperative FNA Cytology:**
  - Right 1.4 cm nodule: **Bethesda VI (Papillary Thyroid Carcinoma)**.
  - Left 1.1 cm nodule: **Bethesda VI (Papillary Thyroid Carcinoma)**.
- **Clinical Stage:** **Bilateral `cT1b cN0 cM0` PTC** (and the exact same gap occurs for bilateral `cT2 cN0 cM0`, e.g., 2.4 cm right + 1.5 cm left).

---

## Case 7B — Unilateral `cT2N0M0` PTC With Aggressive Cytology and High-Risk Molecular Profile (`BRAF V600E + TERT`)

### Clinical Presentation
A **59-year-old man** presents with a solitary 3.2 cm right thyroid nodule and requests guidance on lobectomy versus total thyroidectomy.

### Preoperative Workup
- **Preoperative Neck Ultrasound:** Solitary **3.2 × 2.3 cm** irregular, markedly hypoechoic right thyroid nodule (`ACR TI-RADS 5`), abutting the anterior capsule without overt strap muscle invasion (`cT2`); normal left lobe without nodules; central and lateral cervical lymph nodes unremarkable (`cN0`).
- **Preoperative FNA Cytology:** **Bethesda VI (Papillary Thyroid Carcinoma)** with prominent elongated eosinophilic cells raising suspicion for **tall-cell subtype**.
- **Preoperative Molecular Testing (performed earlier on an indeterminate outside biopsy or reflex panel):** Co-occurring **`BRAF V600E` + `TERT` promoter (C228T)** mutations (a recognized high-risk molecular signature associated with elevated recurrence and mortality).
- **Clinical Stage:** **Unilateral, non-low-risk `cT2 cN0 cM0` PTC**.

---

## Step-by-Step 2025 ATA Guideline Application

Test **both Case 7A and Case 7B** against all three sub-recommendations of **Recommendation 15**:

| Sub-Recommendation | Literal Eligibility Precondition | Case 7A (Bilateral `cT1bN0M0`) | Case 7B (Unilateral High-Risk `cT2N0M0`) |
| :--- | :--- | :--- | :--- |
| **Rec 15A** (Lobectomy) | `cT1N0M0` (≤2 cm), **unless bilateral cancers** or other contralateral indication | **Fails** (bilateral cancer excluded) | **Fails** (`cT2`, >2 cm) |
| **Rec 15B** (Lobectomy may be option) | **Low-risk, unilateral** `cT2N0M0` (>2 to ≤4 cm) | **Fails** (`cT1b`, bilateral) | **Fails** (high-risk tall-cell + `BRAF+TERT`, not low-risk) |
| **Rec 15C** (Total thyroidectomy) | `>4 cm (cT3a)`, gross ETE (`cT3b/cT4`), `cN1`, or `cM1` | **Fails** (`≤2 cm`, no gross ETE, `cN0M0`) | **Fails** (`≤4 cm`, no gross ETE, `cN0M0`) |

**Result:** Neither patient matches **any** of Recommendations 15A, 15B, or 15C! While any experienced endocrine surgeon recognizes immediately that bilateral biopsy-proven cancer (Case 7A) and high-risk `BRAF+TERT` `cT2` PTC (Case 7B) warrant **total thyroidectomy** (as discussed in the surrounding narrative prose), the formal graded recommendation statements themselves fail to include *"bilateral biopsy-proven cancers"* or *"non-low-risk cT1–T2 tumors"* inside Recommendation 15C.

---

## Lean 4 Formal Proof Reference

In [`ATA2025/Surgery.lean`](../ATA2025/Surgery.lean):
- [`coverage_gap_rec15_bilateral_cT1`](../ATA2025/Surgery.lean#L190), [`coverage_gap_rec15_bilateral_cT2`](../ATA2025/Surgery.lean#L203), and [`coverage_gap_rec15_nonLowRisk_cT2`](../ATA2025/Surgery.lean#L217) formally prove that `evalRec15 = []` (zero matching surgical directives) for all three patient profiles.
- [`patched_rec15_complete_and_no_forced_cN0_dissection`](../ATA2025/Surgery.lean#L255) proves that adding explicit bilateral and non-low-risk `cT1–T2` clauses to Rec 15C achieves **100% exhaustive coverage** (`∀ p : SurgicalPatient, ...`).

---

## Clinical Impact & Potential Harm

1. **Automated Decision-Support & Prior-Authorization Gaps:** Surgical prior-authorization checklists or EHR clinical pathways encoded directly from the graded recommendations in Rec 15A–C can flag total thyroidectomy for a 3.2 cm `BRAF+TERT` tall-cell PTC or a bilateral 1.4 cm / 1.1 cm PTC as *"not meeting Recommendation 15C criteria (`>4 cm`, gross ETE, `cN1`, or `cM1`)"*.
2. **Inconsistent Guideline Summaries:** Secondary summaries and pocket guides that quote only the boxed recommendations drop the narrative exceptions, creating avoidable friction during surgical consent and peer-to-peer insurance reviews.

---

## Suggested Clarification

Add *"bilateral biopsy-proven DTC, or cT1–T2 tumors with high-risk clinical, cytologic, or molecular features or other indications to remove the contralateral lobe"* explicitly to **Recommendation 15C** (for total thyroidectomy alone, decoupled from node dissection).
