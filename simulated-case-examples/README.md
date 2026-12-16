# Simulated Clinical Case Examples: 2025 ATA Adult DTC Guideline Logic Audit

> **Simulation & Clinical Disclaimer:** Every patient vignette in this folder is **entirely fictional and simulated** for educational and guideline-methodology purposes. None represent real patients, and none constitute medical advice or clinical decision support.
>
> **AI Disclosure:** These simulated clinical scenarios and the underlying Lean 4 formalization were generated using agentic AI (**Google's Antigravity** and **Gemini Neon High**) under human clinical direction and review. Every logical conflict, deadlock, coverage gap, and calculator mismatch illustrated below is backed by a deterministic, machine-checked theorem verified by the Lean 4.36.0 kernel (see [`AuditCheck.lean`](../AuditCheck.lean)).

---

## Purpose

Formal theorems in a proof assistant (`∃ p : Patient, ...`) establish mathematically that a logical defect exists, but clinicians evaluate guidelines at the bedside—through ultrasound reports, Bethesda cytology, molecular panels, synoptic surgical pathology, serum thyroglobulin/TgAb trends, and nuclear medicine scans.

The **16 simulated clinical cases (26 patient sub-vignettes)** below translate **every single defect, contradiction, deadlock, coverage gap, and companion-tool bug** formally proved in [`ATA2025/`](../ATA2025/) into realistic, tumor-board–style clinical scenarios. Each case walks step-by-step through the exact 2025 ATA guideline recommendations, identifies the failure mode, explains the potential clinical or operational harm, and proposes a concrete clarification.

---

## Master Clinical Case Index

### I. Clinical Safety & Toxicity Contradictions

| Case | Simulated Clinical Scenario | Guideline Location | Lean 4 Proof(s) |
| :--- | :--- | :--- | :--- |
| [**Case 01**](case-01-metastatic-rai-dosing-renal-failure-and-bone.md) | **1A:** 56M with Stage 4 CKD (`eGFR 24`) & iodine-avid miliary lung mets proposed for 200 mCi empiric ¹³¹I<br>**1B:** 76F with iodine-avid L2/iliac FTC bone mets proposed for 200 mCi empiric ¹³¹I without dosimetry | Rec 55A vs. Rec 56B/C & Rec 57B | [`contradiction_rec55A_vs_rec56B_renal_failure`](../ATA2025/SurveillanceAndDeescalation.lean#L140), [`contradiction_rec55A_vs_rec57B_elderly_bone_mets`](../ATA2025/SurveillanceAndDeescalation.lean#L153) |
| [**Case 03**](case-03-table9-tgab-interference-and-discrepant-tg.md) | **3A:** 42F post-TT + 75 mCi RAI with immunoassay Tg `<0.1 ng/mL` and **rising TgAb (`48 → 310 IU/mL`)**<br>**3B:** 49M post-TT + 100 mCi RAI with non-stim Tg `0.15` but **rhTSH-stimulated Tg `12.4 ng/mL`** | Table 9 vs. Table 11 (Post-TT + RAI) | [`conflict_table9_withRAI_rising_TgAb`](../ATA2025/RAIAndResponse.lean#L155), [`conflict_table9_withRAI_discrepant_Tg`](../ATA2025/RAIAndResponse.lean#L168) |
| [**Case 04**](case-04-table9-no-rai-missing-imaging-and-lobectomy-indeterminate.md) | **4A:** 51F post-TT without RAI with **Tg `1.4 ng/mL` (`<2.5`)** and **biopsy-proven 1.3 cm level IV nodal recurrence**<br>**4B:** 37F post-lobectomy with equivocal 7 mm central node & 1.1 cm contralateral nodule (`Indeterminate = N/A`) | Table 9 (Post-TT without RAI & Post-Lobectomy) | [`conflict_table9_noRAI_excellent_and_structural`](../ATA2025/RAIAndResponse.lean#L199), [`gap_table9_hemithyroidectomy_indeterminate`](../ATA2025/RAIAndResponse.lean#L224) |
| [**Case 11**](case-11-rai-preparation-comorbidity-and-locoregional-gap.md) | **11A:** 72M with LVEF 28% heart failure + `M1` FTC lung mets (withdrawal vs. rhTSH precedence)<br>**11B:** 45F healthy `M0` patient receiving therapeutic 150 mCi ¹³¹I for unresectable level VII nodal recurrence | Rec 34B vs. Rec 34E & Rec 34A–E | [`conflict_rec34B_vs_rec34E_metastatic_comorbidity`](../ATA2025/RAIAndResponse.lean#L92), [`gap_rec34_locoregional_therapeutic_RAI`](../ATA2025/RAIAndResponse.lean#L84) |

---

### II. Multi-Section State-Machine Deadlock

| Case | Simulated Clinical Scenario | Guideline Location | Lean 4 Proof(s) |
| :--- | :--- | :--- | :--- |
| [**Case 02**](case-02-metastatic-oncocytic-carcinoma-rair-deadlock.md) | 64M with widely invasive metastatic **oncocytic thyroid carcinoma (OTC)**, negative diagnostic ¹²³I SPECT/CT (per Rec 33), strongly FDG-avid (`SUVmax 11.4`), RECIST +28% progressive lung mets — formally blocked from RAIR & lenvatinib by Rec 59A | Rec 32C/D vs. Rec 33 vs. Rec 59A vs. Rec 61–62 | [`conflict_rec32C_vs_rec33_high_risk_OTC`](../ATA2025/RAIAndResponse.lean#L38), [`conflict_rec32D_vs_rec33_metastatic_OTC`](../ATA2025/RAIAndResponse.lean#L47), [`deadlock_rec33_vs_rec59A_metastatic_OTC`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L49) |

---

### III. Cross-Recommendation Contradictions & Numerical Threshold Mismatches

| Case | Simulated Clinical Scenario | Guideline Location | Lean 4 Proof(s) |
| :--- | :--- | :--- | :--- |
| [**Case 05**](case-05-rhtsh-stimulated-tg-cutoff-table9-vs-rec58a.md) | 58M post-TT + 100 mCi RAI with negative neck US, CT, & ¹²³I WBS, undetectable TgAb, and **rhTSH-stimulated Tg `7.2 ng/mL`** (`1–10` Indeterminate in Table 9 vs. `≥5` above Indeterminate in Rec 58A) | Table 9 vs. Rec 58A | [`conflict_table9_vs_rec58A_rhTSH_5_to_10`](../ATA2025/SurveillanceAndDeescalation.lean#L180) |
| [**Case 06**](case-06-surgery-ct3a-cn0-ftc-and-ptc-rec15c-vs-rec19.md) | **6A:** 54F with `4.6 cm` `cT3aN0M0` `NRAS+TERT` FTC (Strong contradiction: Rec 15C vs. Rec 19A)<br>**6B:** 47M `cT3aN0M0` PTC (Rec 15C vs. Rec 19B) & 38F `cT2N0M0` PTC (Rec 19A vs. 19B)<br>**6C:** 61M `4.3 cm` `cT3aN0M0` OTC (omitted from Rec 19) | Rec 15C vs. Rec 19A/19B | [`contradiction_rec15C_vs_rec19A_FTC`](../ATA2025/Surgery.lean#L139), [`conflict_rec15C_vs_rec19B_PTC`](../ATA2025/Surgery.lean#L156), [`conflict_rec19A_vs_rec19B_cT2N0_PTC`](../ATA2025/Surgery.lean#L173), [`scope_gap_rec19_OTC_universally_uncovered`](../ATA2025/Surgery.lean#L224) |
| [**Case 14**](case-14-suspicious-lymph-node-8-to-10mm-boundary.md) | 43F 18 months post-TT with a solitary stable, non-threatening suspicious right level III lymph node measuring **`9 mm` in shortest dimension** (inside the `"8–10 mm"` interval boundary) | Rec 7B & Rec 31D/31E | [`ambiguity_rec7B_rec31DE_8_to_10mm_node`](../ATA2025/PreopAndSurveillance.lean#L57) |

---

### IV. Risk Stratification (Figure 2), Official ATA Web Calculator, & Pocket-Guide Defects

| Case | Simulated Clinical Scenario | Guideline Location | Lean 4 Proof(s) |
| :--- | :--- | :--- | :--- |
| [**Case 08**](case-08-ata-web-calculator-central-ln-and-or-bug.md) | **8A:** 36F with `pT1b pN1a` PTC, **2/8 positive central LNs, largest 8 mm** (`≤5` LNs AND `>2 mm`)<br>**8B:** 31M with `pT1b pN1a` PTC, **7/14 positive central LNs, all ≤1.5 mm** (`>5` LNs AND `≤2 mm`) — neither selectable in the official ATA web calculator | Figure 2 vs. Official ATA 2025 Web Calculator | [`gap_calculator_central_LN_few_large`](../ATA2025/RiskStratification.lean#L127), [`gap_calculator_central_LN_many_micro`](../ATA2025/RiskStratification.lean#L130), [`gap_calculator_central_LN_general`](../ATA2025/RiskStratification.lean#L133) |
| [**Case 09**](case-09-figure2-unclassified-bilateral-micro-ptc-and-occult-pn1b.md) | **9A:** 48F with incidental **bilateral micro-PTC (`0.7 cm` & `0.6 cm`)** (unclassified in Fig 2 & calculator)<br>**9B:** 41M with `cN0` **occult `pN1b`** (unclassified) & 53F with **unsuspected `3.5 cm` `pN1a`** (downgraded to Low–Int) | Figure 2 (PTC) & Web Calculator | [`gap_bilateral_multifocal_ptc_le_1cm`](../ATA2025/RiskStratification.lean#L95), [`gap_figure2_occult_pN1b`](../ATA2025/RiskStratification.lean#L174), [`anomaly_figure2_unsuspected_pN1a_35mm_is_lowInt`](../ATA2025/RiskStratification.lean#L182) |
| [**Case 10**](case-10-figure2-margins-scope-bug-and-risk-aggregation-anomalies.md) | **10A:** 34F with `0.9 cm pT1a N0 R0` PTC triggering Low–Int literally via `"Negative margins"` bullet<br>**10B:** 52M with 4 concurrent Int–High features (tall-cell + bilateral >1 cm + 6 foci angioinvasion + `cN1b`) ranked below `T3a+microETE` and 4-vessel FTC<br>**10C:** 66F with `R2`-resected FTC omitted from Pocket Guide High box | Figure 2 & Official Quick-Reference Pocket Guide (pp. 36–37) | [`scope_bug_figure2_negative_margins_triggers_lowInt`](../ATA2025/RiskStratification.lean#L226), [`asymmetry_ptc_extensive_angioinvasion_lower_than_ftc`](../ATA2025/RiskStratification.lean#L247), [`anomaly_four_intHigh_factors_below_T3a_microETE`](../ATA2025/RiskStratification.lean#L268), [`gap_recurrence_percentage_15_to_16`](../ATA2025/RiskStratification.lean#L289), [`omission_ftc_high_missing_R2`](../ATA2025/RiskStratification.lean#L328) |

---

### V. Surgical Extent, Long-Term Surveillance De-escalation, & RAIR Systemic Therapy Gaps

| Case | Simulated Clinical Scenario | Guideline Location | Lean 4 Proof(s) |
| :--- | :--- | :--- | :--- |
| [**Case 07**](case-07-surgery-coverage-gaps-bilateral-and-non-low-risk-ct2.md) | **7A:** 44F with bilateral `1.4 cm` & `1.1 cm` `cT1bN0M0` PTC<br>**7B:** 59M with unilateral `3.2 cm` tall-cell `BRAF V600E + TERT` `cT2N0M0` PTC — both match zero rules in Rec 15A–C | Rec 15A–C | [`coverage_gap_rec15_bilateral_cT1`](../ATA2025/Surgery.lean#L190), [`coverage_gap_rec15_bilateral_cT2`](../ATA2025/Surgery.lean#L203), [`coverage_gap_rec15_nonLowRisk_cT2`](../ATA2025/Surgery.lean#L217) |
| [**Case 12**](case-12-lobectomy-surveillance-deescalation-and-undefined-tg.md) | **12A:** 46F **8.5 years disease-free after lobectomy** for `1.3 cm` low-risk PTC (no post-8-year discontinuation or complete-remission rule)<br>**12B:** 39M 10 weeks post-lobectomy with **Tg `42 ng/mL`** (`Rec 48F` relies on `Rec 30B`'s undefined cutoff) | Rec 48E–F, Table 11, & Rec 30B | [`gap_rec48E_lobectomy_no_remission_rule_after_8yr`](../ATA2025/SurveillanceAndDeescalation.lean#L44), [`gap_rec48F_circular_undefined_cutoff`](../ATA2025/SurveillanceAndDeescalation.lean#L66) |
| [**Case 13**](case-13-high-risk-sustained-excellent-response-tsh-suppression.md) | 67F with osteoporosis (`T-score -2.8`) & paroxysmal AFib, **7 years post-TT + RAI for initially High-Risk `pT3b pN1b` PTC** with 6 consecutive years of Excellent Response (omitted from Rec 46A cessation guidance) | Rec 45 & Rec 46A | [`gap_rec46A_high_risk_excellent_response`](../ATA2025/SurveillanceAndDeescalation.lean#L93) |
| [**Case 15**](case-15-rair-braf-v600e-first-line-sequencing-ambiguity.md) | 62M (`ECOG 0`, ideal lenvatinib candidate) with RECIST-progressive **`BRAF V600E`** RAIR-DTC — ambiguous first-line exclusion between Rec 62 (lenvatinib) and Rec 70A (poor lenvatinib candidates only) | Rec 62 vs. Rec 70A | [`ambiguity_rec62_vs_rec70A_BRAFV600E_firstLine`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L141) |
| [**Case 16**](case-16-rair-second-line-cabozantinib-other-targetable-driver-gap.md) | 57F with RAIR-DTC harboring a **`TPR–MET` fusion** (other potentially targetable driver, no trial available) progressing after 16 months of first-line lenvatinib (Rec 71) — literally excluded from second-line cabozantinib under Rec 66 | Rec 66 vs. Rec 71 | [`gap_rec66_secondLine_otherTargetableDriver`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L154) |

---

### Note on Remaining Verified Theorems (Positive Safety Invariants & Intentional Scope)

The remaining 7 of the 43 theorems in [`AuditCheck.lean`](../AuditCheck.lean) verify **positive clinical safety invariants** and intentional scope boundaries rather than defects:
- **NIFTP / FT-UMP / HTT non-overtreatment:** [`safety_rec1_no_overtreatment_low_risk_neoplasms`](../ATA2025/PreopAndSurveillance.lean#L25)
- **Active surveillance restricted to PTC (intentional, as FTC/OTC cannot be confirmed preoperatively without capsular histology):** [`scope_rec11_non_PTC_excluded`](../ATA2025/PreopAndSurveillance.lean#L91)
- **Active surveillance surgical conversion (`≥3 mm` growth or biopsy-proven LN):** [`safety_rec14_growth_or_LN_triggers_surgery`](../ATA2025/PreopAndSurveillance.lean#L117)
- **Patched Rec 15 surgical completeness & no forced `cN0` dissection:** [`patched_rec15_complete_and_no_forced_cN0_dissection`](../ATA2025/Surgery.lean#L255)
- **No empiric RAI in established RAIR-DTC:** [`safety_rec59B_no_empiric_RAI_in_RAIR`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L57)
- **CNS metastasis RAI requires prior SBRT and concomitant steroids:** [`safety_rec79B_cnsRAI_requires_SBRT_and_steroids`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L170)
- **Pregnancy/lactation RAI and MKI prohibitions:** [`safety_rec81_pregnancy_guards`](../ATA2025/AdvancedRAIRAndSurvivorship.lean#L194)
