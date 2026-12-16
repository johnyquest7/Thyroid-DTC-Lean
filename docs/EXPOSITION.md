# Full Formal Exposition of the 2025 ATA Adult Differentiated Thyroid Cancer Guidelines in Lean 4

**Primary Reference Audited:** Ringel MD, Sosa JA, Baloch Z, et al. *2025 American Thyroid Association Management Guidelines for Adult Patients with Differentiated Thyroid Cancer.* Thyroid. 2025;35(8):841–985. PMID: 40844370 | PMCID: PMC13090833 | DOI: `10.1177/10507256251363120`.
**Companion Artifacts Cross-Checked:** Official ATA 2025 Quick-Reference Guidelines (Guideline Central, Issue 1540959) and Official ATA 2025 DTC Risk Calculator (`https://www.thyroid.org/dtc-calculator`).
**Formal Verification Environment:** Lean 4.36.0 (`lake build` — 18 jobs succeeded, 0 errors, 0 warnings, 43 kernel-checked theorems, 0 `sorry`s).

---

## 1. Architecture Across the 2025 ATA DATA Framework

The 2025 ATA guidelines organize adult differentiated thyroid cancer (DTC) management around the dynamic **DATA** lifecycle (*Diagnosis, risk/benefit Assessment, Treatment decisions, and response Assessment*) across **84 recommendations**. The Lean 4 formalization in [`ATA2025.lean`](../ATA2025.lean) partitions this lifecycle into six self-contained modules plus shared clinical types:

```mermaid
flowchart LR
    T["Types.lean\n(Histology, TNM, RiskTier, GRADE)"] --> M0["PreopAndSurveillance.lean\n(R1–R14)"]
    T --> M1["Surgery.lean\n(R15–R26)"]
    T --> M2["RiskStratification.lean\n(R27–R28, Fig 2, Calculator)"]
    T --> M3["RAIAndResponse.lean\n(R29–R43, Tables 9–10)"]
    T --> M4["SurveillanceAndDeescalation.lean\n(R44–R58, Table 11)"]
    T --> M5["AdvancedRAIRAndSurvivorship.lean\n(R59–R84)"]
```

| Lean Module | Guideline Scope | Verbatim Elements Modeled | Verified Theorems |
| :--- | :--- | :--- | :---: |
| [`ATA2025/Types.lean`](../ATA2025/Types.lean) | Core ontology | `Histology` (PTC, FTC, OTC), `RecGrade` (GRADE + GPS), AJCC `ClinicalT`/`ClinicalN`/`MetastasisM`, 4-tier `RiskTier` with total order | — |
| [`ATA2025/PreopAndSurveillance.lean`](../ATA2025/PreopAndSurveillance.lean) | R1–R14 | WHO 2022 low-risk neoplasms (NIFTP/FT-UMP/HTT), suspicious LN FNA cutoffs (R7B/R31D–E), active surveillance & ablation eligibility (R11–R14) | 4 |
| [`ATA2025/Surgery.lean`](../ATA2025/Surgery.lean) | R15–R26 | Initial thyroidectomy extent (R15A–C), prophylactic CND (R19A–B), therapeutic CND/LND (R20A–C), and formally verified `Patched` specification | 8 |
| [`ATA2025/RiskStratification.lean`](../ATA2025/RiskStratification.lean) | R27–R28, Fig 2, Calculator | 4-tier structural recurrence risk (PTC & FTC/IEFVPTC), multifocality, central/lateral nodes, margins, angioinvasion, multi-factor aggregation, ATA Web Calculator dropdowns | 11 |
| [`ATA2025/RAIAndResponse.lean`](../ATA2025/RAIAndResponse.lean) | R29–R43, Tables 9–10 | Initial adjuvant/therapeutic RAI (R32A–D, R33 OTC), RAI preparation (R34A–E), response-to-therapy criteria across TT+RAI, TT-no-RAI, and hemithyroidectomy (Table 9) | 8 |
| [`ATA2025/SurveillanceAndDeescalation.lean`](../ATA2025/SurveillanceAndDeescalation.lean) | R44–R58, Table 11 | Long-term TSH suppression (R45–R46), low-risk de-escalation & complete remission (R48A–F, Table 11), metastatic RAI toxicity caps (R55A vs R56B/C & R57B), Tg-positive/scan-negative cutoffs (R58A) | 6 |
| [`ATA2025/AdvancedRAIRAndSurvivorship.lean`](../ATA2025/AdvancedRAIRAndSurvivorship.lean) | R59–R84 | RAIR definition & prohibition on empiric RAI (R59A–B), MKI & targeted therapy sequencing (`NTRK`/`RET`/`ALK`/`BRAF`/other, R62, R66–R71), CNS metastasis RAI safety (R79B), pregnancy guards (R81) | 6 |

**Scope Note:** Preferences, psychosocial distress, financial hardship (R82–R84), surgical nerve-monitoring judgment (R23), and shared decision-making between active surveillance, ablation, and lobectomy (R11) are intentionally non-deterministic in the 2025 ATA DATA framework. This Lean audit targets only the **deterministic specification core**—where rules make explicit logical, numerical, or safety claims.

---

## 2. Taxonomy of Machine-Verified Findings

### A. Clinical Safety & Toxicity Contradictions

1. **Metastatic RAI Toxicity Cap Omitted in Lung (Renal Failure) and Bone Metastases (Age >70 & Renal Failure) — R55A vs. R56B/C & R57B**
   - **R55A (Strong, Moderate):** Avoid empiric I-131 >5.5 GBq (150 mCi) without dosimetry in patients >70 years **or** with renal failure.
   - **R56B/C (Pulmonary micrometastases & macronodular metastases):** Specifies empiric 100–200 mCi (100–150 mCi for >70 years)—**omitting renal failure**.
   - **R57B (Bone metastases):** Specifies empiric 100–200 mCi—**omitting both >70 years and renal failure**.
   - **Proofs:** [`contradiction_rec55A_vs_rec56B_renal_failure`](../ATA2025/SurveillanceAndDeescalation.lean#L140), [`contradiction_rec55A_vs_rec57B_elderly_bone_mets`](../ATA2025/SurveillanceAndDeescalation.lean#L153).

2. **TgAb Assay-Interference Hazard & Missing Imaging Guards in Table 9 Response Criteria**
   - **Post-TT + RAI:** Table 9 `Excellent` requires `non-stim Tg < 0.2 OR stim Tg < 1 and negative imaging`—**omitting undetectable TgAb** (unlike Table 11 on the next page). A patient with assay-suppressed Tg = 0.1 ng/mL and **increasing TgAb** satisfies both `Excellent` (normal TSH) and `Biochemically Incomplete` (subnormal TSH).
   - **Discrepant non-stimulated vs. stimulated Tg:** Because `Excellent` joins the two Tg criteria with `OR`, non-stim Tg = 0.1 + stim Tg = 12.0 satisfies both `Excellent` and `Biochemically Incomplete`.
   - **Post-TT without RAI:** `Excellent` checks only `non-stim Tg < 2.5` (omitting negative imaging and undetectable TgAb), firing alongside `Structurally Incomplete` when biopsy-proven structural disease coexists with low Tg.
   - **Proofs:** [`conflict_table9_withRAI_rising_TgAb`](../ATA2025/RAIAndResponse.lean#L155), [`conflict_table9_withRAI_discrepant_Tg`](../ATA2025/RAIAndResponse.lean#L168), [`conflict_table9_noRAI_excellent_and_structural`](../ATA2025/RAIAndResponse.lean#L199).

3. **RAI Preparation Precedence Conflict in Metastatic Disease with Comorbidities — R34B vs. R34E**
   - R34E permits either LT4 withdrawal or rhTSH in distant metastases, while R34B (GPS) contraindicates withdrawal in patients with serious comorbidities. An explicit override (`R34B > R34E`) is required.
   - **Proof:** [`conflict_rec34B_vs_rec34E_metastatic_comorbidity`](../ATA2025/RAIAndResponse.lean#L92).

---

### B. Multi-Section State-Machine Deadlock

4. **Metastatic Oncocytic Thyroid Carcinoma (OTC) Deadlock — R32C/D vs. R33 vs. R59A vs. R61–62**
   - **R32C/D (Strong, Moderate):** Recommends routine RAI after total thyroidectomy for high-risk or M1 DTC (where DTC = PTC ∪ FTC ∪ OTC).
   - **R33 (Conditional, Very Low):** States RAI recommendations in OTC are uncertain; if empirical RAI is not given, diagnostic WBS may be considered.
   - **R59A (GPS):** Explicitly states *"RAIR DTC (including OTC) cannot be diagnosed in patients who have not received an ablative or treatment dose of RAI."*
   - **Deadlock:** A progressive metastatic OTC patient who follows R33 and has a negative diagnostic WBS is **blocked by R59A** from being classified as RAIR—and thus formally blocked from the R61–62 systemic therapy pathway unless given an empiric treatment dose that R33 characterizes as uncertain.
   - **Proofs:** [`conflict_rec32C_vs_rec33_high_risk_OTC`](../ATA2025/RAIAndResponse.lean#L38), [`conflict_rec32D_vs_rec33_metastatic_OTC`](../ATA2025/RAIAndResponse.lean#L47), [`deadlock_rec33_vs_rec59A_metastatic_OTC`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L49).

---

### C. Cross-Recommendation Contradictions & Threshold Mismatches

5. **Surgical Node Dissection in `cT3–T4, cN0` — R15C vs. R19A/19B**
   - Verbatim R15C attaches *"and node dissection"* to the entire `cT3a ∨ cT3b/cT4 ∨ cN1 ∨ cM1` disjunct, contradicting R19A (Strong recommendation *against* prophylactic CND for most FTCs) on `cT3aN0M0` FTC and conflicting with R19B (Conditional, Low certainty) on `cT3aN0M0` PTC. Additionally, R19A and R19B conflict internally on `cT2N0M0` PTC where nodal staging guides therapy.
   - **Proofs:** [`contradiction_rec15C_vs_rec19A_FTC`](../ATA2025/Surgery.lean#L139), [`conflict_rec15C_vs_rec19B_PTC`](../ATA2025/Surgery.lean#L156), [`conflict_rec19A_vs_rec19B_cT2N0_PTC`](../ATA2025/Surgery.lean#L173).

6. **rhTSH-Stimulated Tg Indeterminate Cutoff Conflict — Table 9 vs. R58A**
   - Table 9 defines `Indeterminate` after TT+RAI as `stimulated Tg 1–10 ng/mL` without distinguishing stimulation method; R58A defines `Indeterminate` as `<10 ng/mL` after withdrawal or **`<5 ng/mL` with rhTSH**. Every rhTSH-stimulated Tg in `[5.0, 10.0] ng/mL` is classified differently.
   - **Proof:** [`conflict_table9_vs_rec58A_rhTSH_5_to_10`](../ATA2025/SurveillanceAndDeescalation.lean#L180).

7. **Boolean Scope Defect in Figure 2 Margins**
   - Placing `"Negative margins or microscopic + posterior margin (R1)"` inside `"T1 or T2 with any of the following"` in the Low–Intermediate column causes a textbook `pT1 N0 R0` unifocal PTC to match both Low and Low–Intermediate literally.
   - **Proof:** [`scope_bug_figure2_negative_margins_triggers_lowInt`](../ATA2025/RiskStratification.lean#L226).

---

### D. Specification Coverage Gaps & Ambiguities

| Finding | Location | Uncovered / Ambiguous Clinical Profile | Lean 4 Proof |
| :--- | :--- | :--- | :--- |
| **Surgical extent gaps** | R15A–C | Bilateral `cT1N0M0`, bilateral `cT2N0M0`, non-low-risk unilateral `cT2N0M0` | [`coverage_gap_rec15_bilateral_cT1`](../ATA2025/Surgery.lean#L190), [`coverage_gap_rec15_bilateral_cT2`](../ATA2025/Surgery.lean#L203), [`coverage_gap_rec15_nonLowRisk_cT2`](../ATA2025/Surgery.lean#L217) |
| **OTC omitted from pCND** | R19A–B | All `cN0` OTC patients across every T stage | [`scope_gap_rec19_OTC_universally_uncovered`](../ATA2025/Surgery.lean#L224) |
| **Bilateral micro-PTC** | Fig 2 & Calc | Bilateral multifocal PTC with all foci ≤10 mm | [`gap_bilateral_multifocal_ptc_le_1cm`](../ATA2025/RiskStratification.lean#L95) |
| **Occult pathologic nodes** | Fig 2 | `cN0` patients with pathologic `pN1b` or unsuspected `pN1a ≥3 cm` | [`gap_figure2_occult_pN1b`](../ATA2025/RiskStratification.lean#L174), [`anomaly_figure2_unsuspected_pN1a_35mm_is_lowInt`](../ATA2025/RiskStratification.lean#L182) |
| **Risk-aggregation anomalies** | Fig 2 & Calc | PTC ≥4 angioinvasive vessels < FTC ≥4 vessels; 4× Int–High factors < `T3a+microETE`; `(15%, 16%)` numeric gap | [`asymmetry_ptc_extensive_angioinvasion_lower_than_ftc`](../ATA2025/RiskStratification.lean#L247), [`anomaly_four_intHigh_factors_below_T3a_microETE`](../ATA2025/RiskStratification.lean#L268), [`gap_recurrence_percentage_15_to_16`](../ATA2025/RiskStratification.lean#L289) |
| **Locoregional RAI prep** | R34A–E | Therapeutic RAI for persistent neck disease (`M0`, no comorbidity) | [`gap_rec34_locoregional_therapeutic_RAI`](../ATA2025/RAIAndResponse.lean#L84) |
| **Hemithyroidectomy response** | Table 9 | Nonspecific LN or unbiopsied intermediate contralateral nodule (`Indeterminate = N/A`) | [`gap_table9_hemithyroidectomy_indeterminate`](../ATA2025/RAIAndResponse.lean#L224) |
| **Lobectomy post-8yr & Tg cutoff** | R48E–F, R30B | No post-8yr remission pathway for lobectomy; R48F references R30B's explicitly undefined cutoff | [`gap_rec48E_lobectomy_no_remission_rule_after_8yr`](../ATA2025/SurveillanceAndDeescalation.lean#L44), [`gap_rec48F_circular_undefined_cutoff`](../ATA2025/SurveillanceAndDeescalation.lean#L66) |
| **High-risk excellent TSH** | R46A | No long-term TSH duration rule for high-risk patients in sustained excellent response | [`gap_rec46A_high_risk_excellent_response`](../ATA2025/SurveillanceAndDeescalation.lean#L93) |
| **LN FNA interval cutoff** | R7B, R31D–E | Suspicious LNs measuring 8, 9, or 10 mm fall inside the `"8–10 mm"` interval threshold | [`ambiguity_rec7B_rec31DE_8_to_10mm_node`](../ATA2025/PreopAndSurveillance.lean#L57) |
| **RAIR systemic sequencing** | R62, R66, R70A, R71 | First-line `BRAF V600E` good lenvatinib candidate; post-MKI second-line for "other potentially targetable" drivers | [`ambiguity_rec62_vs_rec70A_BRAFV600E_firstLine`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L141), [`gap_rec66_secondLine_otherTargetableDriver`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L154) |

---

### E. Official Companion-Tool Translation Defects

8. **ATA 2025 Web Calculator Central-LN `AND` vs. `OR` Bug (`thyroid.org/dtc-calculator`)**
   - Figure 2 uses disjunction (`pN1a >2 mm or >5 LNs`), whereas the official ATA 2025 web calculator offers only `≤5, ≤2 mm` and `>5 LNs, >2 mm` (conjunction). Both mixed quadrants (`≤5` nodes `>2 mm`, e.g., 2 nodes of 8 mm; and `>5` micrometastases `≤2 mm`) have **no matching dropdown option**.
   - **Proof:** [`gap_calculator_central_LN_general`](../ATA2025/RiskStratification.lean#L133).

9. **ATA 2025 Quick-Reference Pocket Guide (Guideline Central) Discrepancies**
   - Figure 2 FTC/IEFVPTC High box (p. 37) omits `Gross incomplete resection (R2)` (present in PTC High on p. 36): [`omission_ftc_high_missing_R2`](../ATA2025/RiskStratification.lean#L328).
   - Figure 2 FTC/IEFVPTC Low header (p. 37) prints a sign-flip typo `T1 and T2 (≥4 cm)` instead of `≤4 cm`.

---

### F. Verified Positive Safety Invariants & Repaired Specification

To demonstrate that formalization also certifies *correctness* once rules are clean, the Lean project proves:
- [`safety_rec1_no_overtreatment_low_risk_neoplasms`](../ATA2025/PreopAndSurveillance.lean#L25) (NIFTP/FT-UMP/HTT never receive routine completion surgery, LND, or RAI).
- [`safety_rec14_growth_or_LN_triggers_surgery`](../ATA2025/PreopAndSurveillance.lean#L117) (active surveillance conversion on `≥3 mm` growth or biopsy-proven LN).
- [`patched_rec15_complete_and_no_forced_cN0_dissection`](../ATA2025/Surgery.lean#L255) (100% surgical coverage with zero forced node dissection in `cN0` patients).
- [`safety_rec59B_no_empiric_RAI_in_RAIR`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L57), [`safety_rec79B_cnsRAI_requires_SBRT_and_steroids`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L170), and [`safety_rec81_pregnancy_guards`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L194).

---

### G. AI Disclosure

The Lean 4 formalization, proofs, and technical exposition were developed using agentic AI (**Google's Antigravity** and **Gemini Neon High**) under human clinical oversight. All 43 theorems are deterministically type-checked by the Lean 4.36.0 kernel (confirmed in CI via `lake build && lake env lean AuditCheck.lean` with zero `sorryAx` axioms), ensuring that verification of the logical claims depends solely on the Lean kernel and faithful correspondence with the published guideline text.
