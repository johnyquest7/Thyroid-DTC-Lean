# Case 06: Initial Surgical Node Dissection in `cT3aN0M0` FTC, PTC, and OTC (Rec 15C vs. Rec 19A/19B)

**Guideline Sections:** Recommendation 15C vs. Recommendations 19A & 19B (Prophylactic Central Neck Dissection)  
**Problem Category:** Direct Cross-Recommendation Contradiction, Internal Conflict, & Histology Omission  
**Lean 4 Proofs:** [`contradiction_rec15C_vs_rec19A_FTC`](../ATA2025/Surgery.lean#L139), [`conflict_rec15C_vs_rec19B_PTC`](../ATA2025/Surgery.lean#L156), [`conflict_rec19A_vs_rec19B_cT2N0_PTC`](../ATA2025/Surgery.lean#L173), [`scope_gap_rec19_OTC_universally_uncovered`](../ATA2025/Surgery.lean#L224)

> *Simulated educational cases constructed to illustrate surgical vs. prophylactic nodal dissection conflicts in the 2025 ATA Adult DTC Guidelines.*

---

## Case 6A — Clinically Node-Negative >4 cm Follicular Thyroid Carcinoma (`cT3aN0M0` FTC): Direct Contradiction (Rec 15C vs. Rec 19A)

### Clinical Presentation
A **54-year-old woman** presents with a painless, slowly enlarging right neck mass discovered on routine physical examination. She has no compressive dysphagia, hoarseness, or history of neck irradiation.

### Preoperative Workup
- **Preoperative Neck Ultrasound:** Solitary **4.6 × 3.4 × 3.1 cm** solid, well-circumscribed, mildly hypoechoic right thyroid nodule (`ACR TI-RADS 4`), completely intrathyroidal with intact capsule and no strap muscle invasion (`cT3a`). Comprehensive central (levels VI–VII) and bilateral lateral (levels II–V) compartment mapping shows **no suspicious lymphadenopathy (`cN0`)**.
- **Preoperative FNA Cytology:** **Bethesda IV (Follicular Neoplasm)**.
- **Molecular Testing (ThyroSeq v3):** Positive for **`NRAS Q61R`** (allele frequency 38%) + **`TERT` promoter (C228T)** (~95% probability of high-risk follicular thyroid carcinoma).
- **Preoperative Chest CT (given >4 cm size + high-risk molecular signature):** Negative for distant metastases (`cM0`).
- **Clinical Stage:** **`cT3a cN0 cM0` follicular thyroid carcinoma**.

---

## Case 6B — Clinically Node-Negative >4 cm and 3 cm Papillary Thyroid Carcinoma (`cT3aN0M0` & `cT2N0M0` PTC): Rec 15C vs. Rec 19B & Rec 19A vs. Rec 19B

### Clinical Presentation (Subcase 6B-i: `cT3aN0M0`)
A **47-year-old man** presents with a **4.5 cm** solid, irregular right thyroid mass with microcalcifications on neck ultrasound, no gross extrathyroidal extension, and **completely negative central and lateral neck ultrasound (`cN0`)**.
- **Preoperative FNA:** **Bethesda VI (Papillary Thyroid Carcinoma)**.
- **Molecular Testing (optional):** **`BRAF V600E`** positive; no *TERT* or *TP53* mutation.
- **Clinical Stage:** **`cT3a cN0 cM0` PTC**.

### Clinical Presentation (Subcase 6B-ii: `cT2N0M0` Where Nodal Staging Informs Adjuvant Therapy)
A **38-year-old woman** has a **3.1 cm** unifocal right PTC (**Bethesda VI**, `cT2 cN0 cM0`, no gross ETE). Because she has chosen total thyroidectomy to minimize lifetime surveillance anxiety, her multidisciplinary team notes that confirming occult central nodal burden (`>5` nodes or `>2 mm`) **would directly inform whether postoperative adjuvant RAI is recommended**.

---

## Case 6C — Clinically Node-Negative Oncocytic Thyroid Carcinoma (`cT3aN0M0` OTC): Rec 19 Scope Omission

### Clinical Presentation
A **61-year-old man** presents with a **4.3 cm** solid left thyroid nodule (**Bethesda IV, Oncocytic Follicular Neoplasm**; molecular testing shows widespread chromosomal copy-number loss of heterozygosity diagnostic of high-probability **oncocytic thyroid carcinoma**). High-resolution neck ultrasound shows no suspicious cervical lymph nodes (`cT3a cN0 cM0`).

---

## Step-by-Step 2025 ATA Guideline Application

### 1. Case 6A (`cT3aN0M0` FTC) — Direct Strong-vs-Strong Contradiction
- **Recommendation 15C (*Strong recommendation, Moderate-certainty evidence*):**
  > For patients with thyroid cancer **>4 cm (cT3a)**, gross extrathyroidal extension (cT3b or cT4), clinically apparent nodal disease (cN1), or distant metastases (cM1), the initial surgical procedure should include **total thyroidectomy with gross removal of all primary tumor and node dissection**.
  - Because *"and node dissection"* is syntactically attached to the entire disjunctive list (`cT3a ∨ cT3b/cT4 ∨ cN1 ∨ cM1`), Rec 15C literally recommends **node dissection** for this `cT3a cN0` FTC patient (Strong recommendation).
- **Recommendation 19A (*Strong recommendation, Moderate-certainty evidence*):**
  > Prophylactic central-compartment lymph node dissection is **not recommended** for the majority of patients with **FTC** or small, noninvasive, clinically node-negative PTC (`cT1–T2, cN0`).
- **Result:** For `cT3aN0M0` FTC, two **Strong, Moderate-certainty** recommendations issue opposite directives: Rec 15C mandates node dissection while Rec 19A strongly recommends *against* prophylactic central neck dissection (which is clinically sound, as FTC spreads hematogenously rather than lymphatically).

### 2. Case 6B-i (`cT3aN0M0` PTC) — Strong vs. Conditional Conflict (Also Noted by Uludag et al., 2025)
- **Recommendation 15C (*Strong, Moderate*):** Recommends total thyroidectomy **and node dissection** for `cT3a` (>4 cm).
- **Recommendation 19B (*Conditional, Low-certainty*):** States prophylactic central neck dissection **may be considered** for `T3–T4, cN0` PTC, balanced against surgical risks (recurrent laryngeal nerve injury, permanent hypoparathyroidism).
- **Result:** Rec 15C elevates prophylactic node dissection in `cT3aN0M0` PTC to a Strong directive, contradicting Rec 19B's Conditional stance (a misalignment independently noted by Uludag et al., *Sisli Etfal Hastan Tip Bul* 2025;59(3):263–272).

### 3. Case 6B-ii (`cT2N0M0` PTC Where Nodal Info Guides RAI) — Internal Rec 19A vs. 19B Conflict
- **Rec 19A (*Strong against*):** Applies to `cT1–T2, cN0` PTC → do **not** perform pCND.
- **Rec 19B (*Conditional consider*):** Applies to `T3–T4, cN0` **OR** *"if the information will be used to plan further steps in therapy"* → **may consider** pCND.
- **Result:** Both sub-recommendations fire simultaneously on `cT2N0M0` PTC when nodal status guides RAI.

### 4. Case 6C (`cT3aN0M0` OTC) — Universal Scope Omission in Rec 19
- **Rec 19A** names `"FTC"` and `"cT1–T2, cN0 PTC"`; **Rec 19B** names `"T3–T4, cN0 PTC"` (or general advanced PTC). **Oncocytic thyroid carcinoma (OTC) is omitted from both Rec 19A and Rec 19B** across every clinical T stage, leaving surgeons with only Rec 15C's overbroad *"and node dissection"* clause for `cT3–T4` OTC.

---

## Lean 4 Formal Proof Reference

In [`ATA2025/Surgery.lean`](../ATA2025/Surgery.lean):
- [`contradiction_rec15C_vs_rec19A_FTC`](../ATA2025/Surgery.lean#L139) proves simultaneous `Rec 15C = requireNodeDissection ∧ Rec 19A = againstProphylacticCND` for `cT3aN0M0` FTC.
- [`conflict_rec15C_vs_rec19B_PTC`](../ATA2025/Surgery.lean#L156) proves `Rec 15C (Strong) ≠ Rec 19B (Conditional)` for `cT3aN0M0` PTC.
- [`conflict_rec19A_vs_rec19B_cT2N0_PTC`](../ATA2025/Surgery.lean#L173) proves simultaneous firing of Rec 19A and Rec 19B on `cT2N0M0` PTC when nodal staging guides therapy.
- [`scope_gap_rec19_OTC_universally_uncovered`](../ATA2025/Surgery.lean#L224) proves that **every** `cN0` OTC patient (`∀ p`) returns `[]` under Rec 19A–B.
- [`patched_rec15_complete_and_no_forced_cN0_dissection`](../ATA2025/Surgery.lean#L255) formally proves a clean repair that eliminates all four defects.

---

## Clinical Impact & Potential Harm

Routine prophylactic central neck dissection carries a well-documented **2–3× increase in transient and permanent hypoparathyroidism** and higher rates of recurrent laryngeal nerve injury without proven survival benefit in `cN0` FTC (where nodal metastasis is rare) or intrathyroidal `cT3aN0` PTC. A surgeon, surgical quality audit, or clinical pathway implementing Rec 15C literally for >4 cm `cN0` FTC or OTC would perform unnecessary bilateral central compartment dissections directly contrary to Rec 19A and endocrine surgical standards.

---

## Suggested Clarification

1. Revise **Recommendation 15C** to decouple thyroidectomy from nodal dissection: *"…should include total thyroidectomy with gross removal of all primary tumor, **with therapeutic neck dissection when clinically apparent nodal disease (cN1) is present (see Recommendation 20); for clinically node-negative (cN0) disease, see Recommendation 19**."*
2. Explicitly include **OTC** alongside FTC in **Recommendation 19A** (Strong recommendation against routine pCND in `cN0` FTC and OTC) and clarify whether Rec 19B's *"plan further steps in therapy"* exception overrides Rec 19A in `cT1–T2, cN0` PTC.
