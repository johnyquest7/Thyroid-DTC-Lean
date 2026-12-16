/-
  Reproducible Axiom Verification Script for the 2025 ATA Adult DTC Guideline Audit.
  Run with:
      lake build && lake env lean AuditCheck.lean

  Confirms that all 43 theorems across the 6 modules compile cleanly and rely ONLY
  on Lean 4's standard core axioms (no `sorryAx` or custom axioms).
-/
import ATA2025

-- Module 0: Preoperative Evaluation, NIFTP, & Active Surveillance (R1–R14)
#print axioms ATA2025.PreopAndSurveillance.safety_rec1_no_overtreatment_low_risk_neoplasms
#print axioms ATA2025.PreopAndSurveillance.ambiguity_rec7B_rec31DE_8_to_10mm_node
#print axioms ATA2025.PreopAndSurveillance.scope_rec11_non_PTC_excluded
#print axioms ATA2025.PreopAndSurveillance.safety_rec14_growth_or_LN_triggers_surgery

-- Module 1: Initial Surgery & Nodal Dissection (R15–R26)
#print axioms ATA2025.Surgery.contradiction_rec15C_vs_rec19A_FTC
#print axioms ATA2025.Surgery.conflict_rec15C_vs_rec19B_PTC
#print axioms ATA2025.Surgery.conflict_rec19A_vs_rec19B_cT2N0_PTC
#print axioms ATA2025.Surgery.coverage_gap_rec15_bilateral_cT1
#print axioms ATA2025.Surgery.coverage_gap_rec15_bilateral_cT2
#print axioms ATA2025.Surgery.coverage_gap_rec15_nonLowRisk_cT2
#print axioms ATA2025.Surgery.scope_gap_rec19_OTC_universally_uncovered
#print axioms ATA2025.Surgery.patched_rec15_complete_and_no_forced_cN0_dissection

-- Module 2: 4-Tier Structural Recurrence Risk (R27–R28, Figure 2, ATA 2025 Calculator)
#print axioms ATA2025.RiskStratification.gap_bilateral_multifocal_ptc_le_1cm
#print axioms ATA2025.RiskStratification.gap_calculator_central_LN_few_large
#print axioms ATA2025.RiskStratification.gap_calculator_central_LN_many_micro
#print axioms ATA2025.RiskStratification.gap_calculator_central_LN_general
#print axioms ATA2025.RiskStratification.gap_figure2_occult_pN1b
#print axioms ATA2025.RiskStratification.anomaly_figure2_unsuspected_pN1a_35mm_is_lowInt
#print axioms ATA2025.RiskStratification.scope_bug_figure2_negative_margins_triggers_lowInt
#print axioms ATA2025.RiskStratification.asymmetry_ptc_extensive_angioinvasion_lower_than_ftc
#print axioms ATA2025.RiskStratification.anomaly_four_intHigh_factors_below_T3a_microETE
#print axioms ATA2025.RiskStratification.gap_recurrence_percentage_15_to_16
#print axioms ATA2025.RiskStratification.omission_ftc_high_missing_R2

-- Module 3: Postoperative RAI, RAI Prep, & Table 9 Response Criteria (R29–R43)
#print axioms ATA2025.RAIAndResponse.conflict_rec32C_vs_rec33_high_risk_OTC
#print axioms ATA2025.RAIAndResponse.conflict_rec32D_vs_rec33_metastatic_OTC
#print axioms ATA2025.RAIAndResponse.gap_rec34_locoregional_therapeutic_RAI
#print axioms ATA2025.RAIAndResponse.conflict_rec34B_vs_rec34E_metastatic_comorbidity
#print axioms ATA2025.RAIAndResponse.conflict_table9_withRAI_rising_TgAb
#print axioms ATA2025.RAIAndResponse.conflict_table9_withRAI_discrepant_Tg
#print axioms ATA2025.RAIAndResponse.conflict_table9_noRAI_excellent_and_structural
#print axioms ATA2025.RAIAndResponse.gap_table9_hemithyroidectomy_indeterminate

-- Module 4: Long-Term Surveillance, De-escalation, & Metastatic RAI Dosing (R44–R58, Table 11)
#print axioms ATA2025.SurveillanceAndDeescalation.gap_rec48E_lobectomy_no_remission_rule_after_8yr
#print axioms ATA2025.SurveillanceAndDeescalation.gap_rec48F_circular_undefined_cutoff
#print axioms ATA2025.SurveillanceAndDeescalation.gap_rec46A_high_risk_excellent_response
#print axioms ATA2025.SurveillanceAndDeescalation.contradiction_rec55A_vs_rec56B_renal_failure
#print axioms ATA2025.SurveillanceAndDeescalation.contradiction_rec55A_vs_rec57B_elderly_bone_mets
#print axioms ATA2025.SurveillanceAndDeescalation.conflict_table9_vs_rec58A_rhTSH_5_to_10

-- Module 5: RAIR-DTC, Systemic/Targeted Sequencing, CNS Mets, & Pregnancy (R59–R84)
#print axioms ATA2025.AdvancedRAIRAndSurvivorship.deadlock_rec33_vs_rec59A_metastatic_OTC
#print axioms ATA2025.AdvancedRAIRAndSurvivorship.safety_rec59B_no_empiric_RAI_in_RAIR
#print axioms ATA2025.AdvancedRAIRAndSurvivorship.ambiguity_rec62_vs_rec70A_BRAFV600E_firstLine
#print axioms ATA2025.AdvancedRAIRAndSurvivorship.gap_rec66_secondLine_otherTargetableDriver
#print axioms ATA2025.AdvancedRAIRAndSurvivorship.safety_rec79B_cnsRAI_requires_SBRT_and_steroids
#print axioms ATA2025.AdvancedRAIRAndSurvivorship.safety_rec81_pregnancy_guards
