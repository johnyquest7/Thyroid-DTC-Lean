# Thyroid-DTC-Lean

**Formal Verification & Logical Audit of the 2025 American Thyroid Association (ATA) Adult Differentiated Thyroid Cancer Guidelines in Lean 4**

[![Lean 4 Verification](https://github.com/johnyquest7/Thyroid-DTC-Lean/actions/workflows/lean_ci.yml/badge.svg)](https://github.com/johnyquest7/Thyroid-DTC-Lean/actions/workflows/lean_ci.yml)

> **Clinical Disclaimer:** This repository is a **formal logic audit** of published clinical practice guideline rules, intended for clinical informaticists, guideline methodologists, and thyroid specialists. It is **not** a clinical decision support tool, medical device, or substitute for clinical judgment.

---

## Overview

Modern clinical practice guidelines routinely exceed 100 pages of prose, footnotes, and summary tables that are increasingly translated directly into electronic health record (EHR) order sets, online risk calculators, and large language model (LLM)–based clinical assistants.

This project translates the deterministic rule core of the **2025 ATA Management Guidelines for Adult Patients with Differentiated Thyroid Cancer** (*Ringel MD et al., Thyroid 2025;35(8):841–985; PMID: 40844370; DOI: `10.1177/10507256251363120`*)—cross-checked against the official ATA 2025 Quick-Reference Guidelines and the official ATA 2025 DTC Risk Calculator (`https://www.thyroid.org/dtc-calculator`)—into **Lean 4** (`v4.36.0`).

Unlike statistical models, Lean is a deterministic mathematical proof assistant. Every clinical predicate is typed explicitly, and all **43 theorems** across **6 modules** are mechanically checked by the Lean 4 kernel with **zero external dependencies** and **zero `sorry`s**.

---

## Quick Verification (Reproduce in 3 Commands)

Install [`elan`](https://github.com/leanprover/elan) (the Lean version manager), which automatically installs the exact Lean version pinned in [`lean-toolchain`](lean-toolchain) (`leanprover/lean4:v4.36.0`):

```bash
git clone https://github.com/johnyquest7/Thyroid-DTC-Lean.git
cd Thyroid-DTC-Lean
lake build && lake env lean AuditCheck.lean
```

- `lake build` compiles and type-checks all six modules (`ATA2025/*`).
- `lake env lean AuditCheck.lean` prints the kernel axioms for all **43 theorems**, confirming that no theorem depends on `sorryAx` or any custom axiom.

---

## Repository Structure

| Path | Description |
| :--- | :--- |
| [`ATA2025/Types.lean`](ATA2025/Types.lean) | Core clinical ontology (`Histology`, `RecGrade`, `ClinicalT`, `ClinicalN`, `MetastasisM`, 4-tier `RiskTier`) |
| [`ATA2025/PreopAndSurveillance.lean`](ATA2025/PreopAndSurveillance.lean) | **R1–R14:** WHO 2022 low-risk neoplasms (NIFTP/FT-UMP/HTT), suspicious LN FNA thresholds, active surveillance & ablation (4 theorems) |
| [`ATA2025/Surgery.lean`](ATA2025/Surgery.lean) | **R15–R26:** Initial surgical extent, prophylactic & therapeutic neck dissection, and a formally verified `Patched` specification (8 theorems) |
| [`ATA2025/RiskStratification.lean`](ATA2025/RiskStratification.lean) | **R27–R28, Figure 2, ATA 2025 Calculator:** 4-tier structural recurrence risk, multifocality, nodes, margins, angioinvasion, and web calculator dropdowns (11 theorems) |
| [`ATA2025/RAIAndResponse.lean`](ATA2025/RAIAndResponse.lean) | **R29–R43, Tables 9–10:** Adjuvant/therapeutic RAI, OTC rules, RAI preparation, and Table 9 response criteria (8 theorems) |
| [`ATA2025/SurveillanceAndDeescalation.lean`](ATA2025/SurveillanceAndDeescalation.lean) | **R44–R58, Table 11:** Long-term TSH suppression, low-risk de-escalation, metastatic RAI toxicity caps, and Tg-positive/scan-negative cutoffs (6 theorems) |
| [`ATA2025/AdvancedRAIRAndSurvivorship.lean`](ATA2025/AdvancedRAIRAndSurvivorship.lean) | **R59–R84:** RAIR-DTC definition & OTC deadlock, MKI/targeted therapy sequencing, CNS metastases, and pregnancy safety invariants (6 theorems) |
| [`AuditCheck.lean`](AuditCheck.lean) | Axiom-checking script verifying all 43 theorems rely only on Lean's core axioms |
| [`docs/EXPOSITION.md`](docs/EXPOSITION.md) | Complete formal exposition and taxonomy of all verified findings across R1–R84 |
| [`simulated-case-examples/`](simulated-case-examples/README.md) | **16 realistic simulated clinical case vignettes** (26 patient scenarios) illustrating every Lean-verified conflict, deadlock, gap, and calculator bug at the bedside |

---

## Summary of Key Machine-Verified Findings

| Category | Guideline Location | Concrete Counterexample | Lean 4 Theorem |
| :--- | :--- | :--- | :--- |
| **Toxicity-cap contradiction** | Rec 55A vs. Rec 56B/C & 57B | 55-yr-old with renal failure + lung mets, or 76-yr-old with bone mets, proposed for 200 mCi empiric $^{131}\text{I}$ | [`contradiction_rec55A_vs_rec56B_renal_failure`](ATA2025/SurveillanceAndDeescalation.lean#L140), [`contradiction_rec55A_vs_rec57B_elderly_bone_mets`](ATA2025/SurveillanceAndDeescalation.lean#L153) |
| **Multi-section deadlock** | Rec 32C/D vs. Rec 33 vs. Rec 59A | Progressive metastatic OTC following Rec 33 (negative diagnostic WBS, no prior therapeutic RAI) is blocked by Rec 59A from RAIR diagnosis and Rec 61–62 systemic therapy | [`deadlock_rec33_vs_rec59A_metastatic_OTC`](ATA2025/AdvancedRAIRAndSurvivorship.lean#L49) |
| **Missing assay/imaging guards & cutoff conflict** | Table 9 vs. Table 11 & Rec 58A | Post-TT+RAI with Tg 0.1 ng/mL + rising TgAb satisfies both Excellent & Biochemically Incomplete; rhTSH-stimulated Tg of 7 ng/mL conflicts between Table 9 (1–10) and Rec 58A (<5) | [`conflict_table9_withRAI_rising_TgAb`](ATA2025/RAIAndResponse.lean#L155), [`conflict_table9_vs_rec58A_rhTSH_5_to_10`](ATA2025/SurveillanceAndDeescalation.lean#L180) |
| **Surgical vs. nodal conflict** | Rec 15C vs. Rec 19A/19B | `cT3aN0M0` (>4 cm, clinically node-negative) FTC triggers Rec 15C ("and node dissection") and Rec 19A (Strong recommendation against pCND); `cT3aN0M0` PTC conflicts with Rec 19B | [`contradiction_rec15C_vs_rec19A_FTC`](ATA2025/Surgery.lean#L139), [`conflict_rec15C_vs_rec19B_PTC`](ATA2025/Surgery.lean#L156) |
| **Surgical coverage gaps** | Rec 15A–C & Rec 19 | Bilateral `cT1–T2N0M0` and non-low-risk unilateral `cT2N0M0` match zero rules in Rec 15A–C; `cN0` OTC omitted from Rec 19A–B | [`coverage_gap_rec15_bilateral_cT2`](ATA2025/Surgery.lean#L203), [`scope_gap_rec19_OTC_universally_uncovered`](ATA2025/Surgery.lean#L224) |
| **Web calculator `AND`/`OR` bug** | Figure 2 vs. ATA 2025 Calculator | Two 8-mm central LNs (`≤5` LNs, `>2 mm`) or 7 central micrometastases (`>5` LNs, `≤2 mm`) have no valid dropdown in the official web calculator | [`gap_calculator_central_LN_general`](ATA2025/RiskStratification.lean#L133) |
| **Risk-table gaps & scope bug** | Figure 2 (PTC & FTC) | Bilateral PTC ≤1 cm and occult `pN1b` unclassified; literal `"Negative margins or micro + posterior R1"` bullet inside Low–Intermediate `"any of the following"` list | [`gap_bilateral_multifocal_ptc_le_1cm`](ATA2025/RiskStratification.lean#L95), [`scope_bug_figure2_negative_margins_triggers_lowInt`](ATA2025/RiskStratification.lean#L226) |
| **Surveillance & RAIR gaps** | Rec 48E–F, Rec 46A, Rec 62/66/70A | No post-8yr remission pathway for lobectomy; Rec 48F cites Rec 30B's undefined Tg cutoff; first-line `BRAF V600E` good lenvatinib candidate & post-MKI "other targetable" driver gaps | [`gap_rec48E_lobectomy_no_remission_rule_after_8yr`](ATA2025/SurveillanceAndDeescalation.lean#L44), [`gap_rec66_secondLine_otherTargetableDriver`](ATA2025/AdvancedRAIRAndSurvivorship.lean#L154) |

For the complete formal analysis and verified positive safety invariants, see [`docs/EXPOSITION.md`](docs/EXPOSITION.md). For realistic physician-oriented clinical vignettes walking through each finding, see [`simulated-case-examples/`](simulated-case-examples/README.md).

---

## AI Disclosure

In the interest of full transparency, the Lean 4 formalization, theorem statements, proofs, and accompanying technical documentation in this repository were generated using agentic AI (**Google's Antigravity** powered by **Gemini Neon High**) under human clinical direction and review. Regardless of how the source code was authored, every theorem is independently and deterministically checked by the Lean 4.36.0 proof kernel (`lake build && lake env lean AuditCheck.lean`) with zero `sorryAx` or custom axioms, so readers can verify every logical claim directly from the primary guideline text without trusting any language model output.

---

## Citation

If you reference or build upon this formal audit, please cite the primary ATA guideline alongside this repository:

- Ringel MD, Sosa JA, Baloch Z, et al. 2025 American Thyroid Association Management Guidelines for Adult Patients with Differentiated Thyroid Cancer [published correction appears in *Thyroid*. 2025;35(11):1350. doi:10.1177/10507256251387671]. *Thyroid*. 2025;35(8):841–985. doi:10.1177/10507256251363120.
- `https://github.com/johnyquest7/Thyroid-DTC-Lean`
