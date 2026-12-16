# Case 09: Figure 2 Unclassified Profiles — Bilateral Papillary Microcarcinoma (`≤1 cm`) and Occult Pathologic Nodes (`pN1b` & Unsuspected Large `pN1a`)

**Guideline Sections:** Figure 2 (*ATA 2025 Estimated Risk of Structural Recurrence for PTC*) & Official ATA 2025 DTC Risk Calculator  
**Problem Category:** Risk-Stratification Coverage Gaps & Staging Anomaly  
**Lean 4 Proofs:** [`gap_bilateral_multifocal_ptc_le_1cm`](../ATA2025/RiskStratification.lean#L95), [`gap_figure2_occult_pN1b`](../ATA2025/RiskStratification.lean#L174), [`anomaly_figure2_unsuspected_pN1a_35mm_is_lowInt`](../ATA2025/RiskStratification.lean#L182)

> *Simulated educational cases constructed to illustrate unclassified pathology combinations in Figure 2 of the 2025 ATA Adult DTC Guidelines.*

---

## Case 9A — Incidental Bilateral Multifocal Papillary Microcarcinoma (All Foci `≤1 cm`)

### Clinical Presentation
A **48-year-old woman** undergoes total thyroidectomy for a long-standing, symptomatic benign-appearing multinodular goiter causing mild tracheal deviation and dysphagia. Preoperative ultrasound showed multiple benign spongiform nodules up to 4.2 cm and no suspicious cervical lymphadenopathy.

### Synoptic Pathology Report
- **Histologic type:** Classic papillary thyroid carcinoma, **bilateral multifocal**.
- **Tumor foci:**
  - Right lobe: **0.7 cm** classic PTC, intrathyroidal.
  - Left lobe: **0.6 cm** classic PTC, intrathyroidal.
- **Additional features:** Negative surgical margins (`R0`), no extrathyroidal extension, no angioinvasion, no aggressive histologic subtype.
- **Lymph nodes:** `pNx` (`cN0`), `cM0`.
- **Pathologic Stage:** **`pT1a(m) cN0 cM0`**.

---

## Case 9B — Clinically Node-Negative (`cN0`) PTC With Occult Pathologic Lateral Nodes (`pN1b`) or Unsuspected Large Central Node (`pN1a ≥3 cm`)

### Clinical Presentation (Subcase 9B-i: Occult `pN1b`)
A **41-year-old man** undergoes total thyroidectomy for a 2.4 cm right-lobe classic PTC (`cT2 cN0 cM0` after preoperative neck ultrasound mapped levels II–VI as normal). Intraoperatively, the surgeon palpates a slightly firm 1.2 cm right level III lymph node near the superior pole vessels and performs a selective lateral compartment dissection.
- **Synoptic Pathology Report:** 2.4 cm unifocal classic PTC (`pT2`, R0, no ETE, no angioinvasion); **2 of 11 positive right level III lateral lymph nodes** (largest focus **1.1 cm**, no extranodal extension) → **`pN1b` (occult; clinically `cN0`)**.

### Clinical Presentation (Subcase 9B-ii: Unsuspected `3.5 cm` `pN1a` Without ENE)
A **53-year-old woman** with morbid obesity (BMI 44 kg/m², technically limited preoperative central-compartment ultrasound) undergoes total thyroidectomy for a 2.2 cm classic PTC (`cT2 cN0 cM0`). Intraoperatively, a deep retrosternal level VII lymph node is discovered and excised; pathology reveals a **3.5 cm metastatic central lymph node without extranodal extension** (clinically unsuspected on preoperative imaging: `cN0`, `pN1a`, `≥3 cm`).

---

## Step-by-Step 2025 ATA Guideline Application

### 1. Case 9A (Bilateral Micro-PTC, 0.7 cm & 0.6 cm)
Examine the **Multifocality** entries across all four tiers of **Figure 2** (and Field 2 of the official ATA 2025 web calculator):
- **Low Risk (`<10%`):** `Unifocal`.
- **Low–Intermediate Risk (`10–15%`):** `Unilateral multifocal`.
- **Intermediate–High Risk (`16–30%`):** **`Bilateral multifocal >1 cm`**.
- **High Risk (`>30%`):** *(No multifocality bullet).*
- **Result:** **Bilateral multifocal PTC with all foci `≤1 cm` matches ZERO tiers in Figure 2 and ZERO dropdown options in the official ATA web calculator.** Clinicians are left guessing whether to group bilateral micro-PTC with `Low` (matching historical 2015 micro-PTC outcomes), `Low–Intermediate` (with unilateral multifocal), or `Intermediate–High` (risking overtreatment with RAI).

### 2. Case 9B-i (Occult `pN1b`, Clinically `cN0`) & Case 9B-ii (Unsuspected `3.5 cm` `pN1a`)
Examine the **Lymph Node** entries in **Figure 2**:
- **Low Risk:** `pN1a` `≤5` micrometastases `≤2 mm`.
- **Low–Intermediate Risk:** `pN1a >2 mm or >5 LNs`.
- **Intermediate–High Risk:** **`Clinically evident` lateral LN mets (`cN1b`)**.
- **High Risk:** **`Clinically evident` N1 ≥3 cm**, or any **ENE**.
- **Result:**
  - In **Case 9B-i**, because the lateral nodal metastasis was **occult (`cN0`, `pN1b`)**, it is neither central (`pN1a`) nor *clinically evident* (`cN1b`), leaving occult `pN1b` **unclassified** in Figure 2!
  - In **Case 9B-ii**, because the `≥3 cm` High-Risk bullet requires **`clinically evident`** N1, an unsuspected `3.5 cm` `pN1a` node without ENE bypasses High Risk and falls into **Low–Intermediate Risk (10–15%)** (`pN1a >2 mm`)—the exact same tier as a single 3 mm central node!

---

## Lean 4 Formal Proof Reference

In [`ATA2025/RiskStratification.lean`](../ATA2025/RiskStratification.lean):
- [`gap_bilateral_multifocal_ptc_le_1cm`](../ATA2025/RiskStratification.lean#L95) proves universally (`∀ maxMm ≤ 10`) that bilateral multifocal PTC with largest focus `≤10 mm` maps to `none` in Figure 2's multifocality classifier.
- [`gap_figure2_occult_pN1b`](../ATA2025/RiskStratification.lean#L174) proves that `cN0` lateral pathologic nodal metastasis (`pN1b`) without ENE maps to `none`.
- [`anomaly_figure2_unsuspected_pN1a_35mm_is_lowInt`](../ATA2025/RiskStratification.lean#L182) proves that a `cN0` patient with an unsuspected `35 mm` `pN1a` node without ENE is classified as `lowIntermediate` rather than `high`.

---

## Clinical Impact & Potential Harm

- **Incidental bilateral micro-PTC (Case 9A)** is discovered routinely in total thyroidectomies performed for multinodular goiter or Graves disease. Without an explicit tier assignment, some clinicians upstage these low-risk tumors into Intermediate–High and prescribe unnecessary adjuvant RAI, while others classify them as Low Risk—producing wide practice variation.
- **Occult `pN1b` and large occult `pN1a` (Case 9B)** highlight the unintended consequence of conditioning postoperative *pathologic* risk tiers strictly on *preoperative clinical* visibility (`cN1b`, `clinically evident N1 ≥3 cm`), which varies dramatically with ultrasound operator experience and patient body habitus.

---

## Suggested Clarification

1. Explicitly assign **bilateral multifocal PTC with all foci `≤1 cm`** (no other adverse features) to a defined tier in Figure 2 and the web calculator (e.g., **Low** or **Low–Intermediate**, based on task-force evidence review).
2. Clarify whether **occult `pN1b`** belongs in **Low–Intermediate** or **Intermediate–High**, and define a pathologic size ceiling (e.g., **any `pN1 ≥3 cm`**, regardless of preoperative ultrasound detection) for **High Risk**.
