/-
  Module 5: RAIR-DTC Definition, Systemic & Targeted Therapy Sequencing, CNS/Bone Mets, & Pregnancy
  2025 ATA Recommendations 59–84 (Ringel et al., Thyroid 2025;35(8):841–985)
-/
import ATA2025.Types

namespace ATA2025.AdvancedRAIRAndSurvivorship

/-! ### 1. Multi-Section State-Machine Deadlock: Rec 33 vs. Rec 59A vs. Rec 61–62 (Metastatic OTC) -/

structure MetastaticDTCPatient where
  histology               : Histology
  hadTotalThyroidectomy   : Bool
  receivedAblativeOrTxRAI : Bool  -- Ablative or therapeutic RAI dose (NOT merely diagnostic WBS)
  diagnosticWBSNegative   : Bool  -- Evaluated by diagnostic WBS per Rec 33 and found non-avid
  progressiveMetastatic   : Bool
  deriving DecidableEq, Repr

/-- Rec 33 (C-VL, p. 14): In OTC, empirical RAI is uncertain; clinician may omit empirical
    therapeutic RAI and evaluate iodine avidity with a diagnostic whole-body scan instead. -/
def followedRec33_diagnosticWBSPathway (p : MetastaticDTCPatient) : Bool :=
  p.histology == .OTC && p.hadTotalThyroidectomy &&
  !p.receivedAblativeOrTxRAI && p.diagnosticWBSNegative

/-- Rec 59A (GPS, p. 22): "Radioactive iodine resistant (RAIR) DTC (including OTC) cannot be
    diagnosed in patients who have not received an ablative or treatment dose of RAI.
    Patients who meet criteria for RAI should receive ablative or treatment administrations
    of RAI to determine status." -/
def canDiagnoseRAIR_Rec59A (p : MetastaticDTCPatient) : Bool :=
  p.receivedAblativeOrTxRAI

/-- Rec 61–62 (S-M / S-H, p. 22): Systemic therapy (biomarker testing + MKI/targeted agent)
    applies to patients diagnosed with progressive RAIR DTC. -/
def eligibleForSystemicRAIRPathway (p : MetastaticDTCPatient) : Bool :=
  canDiagnoseRAIR_Rec59A p && p.progressiveMetastatic

/-- AUDIT FINDING 5.1 (Multi-Section State-Machine Deadlock — Rec 33 vs. Rec 59A vs. Rec 61–62):
    A patient with progressive metastatic OTC who follows Rec 33 (omits empirical RAI and
    undergoes a diagnostic WBS showing no iodine avidity) is BLOCKED by Rec 59A (GPS) from
    being diagnosed as RAIR, and therefore cannot formally enter the Rec 61–62 systemic
    therapy pathway without first receiving an empirical ablative/treatment RAI dose that
    Rec 33 explicitly characterizes as uncertain! -/
def witness_metastatic_OTC_negWBS : MetastaticDTCPatient := {
  histology := .OTC, hadTotalThyroidectomy := true,
  receivedAblativeOrTxRAI := false, diagnosticWBSNegative := true,
  progressiveMetastatic := true
}

theorem deadlock_rec33_vs_rec59A_metastatic_OTC :
    followedRec33_diagnosticWBSPathway witness_metastatic_OTC_negWBS = true ∧
    canDiagnoseRAIR_Rec59A witness_metastatic_OTC_negWBS = false ∧
    eligibleForSystemicRAIRPathway witness_metastatic_OTC_negWBS = false := by decide

/-- Safety Invariant (Rec 59B, GPS): Once diagnosed as RAIR, further empiric RAI is prohibited. -/
def rec59B_empiricRAIPermitted (isRAIR : Bool) : Bool := !isRAIR

theorem safety_rec59B_no_empiric_RAI_in_RAIR :
    rec59B_empiricRAIPermitted true = false := by decide

/-! ### 2. Systemic & Targeted Therapy Sequencing Audit (Rec 62, 66–71) -/

inductive DriverAlteration where
  | none
  | NTRK_fusion
  | RET_fusion
  | ALK_fusion
  | BRAF_V600E
  | BRAF_nonV600       -- Explicitly barred from BRAF therapy by Rec 70C
  | otherPotentiallyTargetable
  deriving DecidableEq, Repr

inductive TherapyLine where
  | firstLine
  | secondLineAfterMKI
  deriving DecidableEq, Repr

structure RAIRSystemicPatient where
  driver              : DriverAlteration
  line                : TherapyLine
  goodLenvatinibCand  : Bool
  desiresTreatment    : Bool
  noContraindications : Bool
  deriving DecidableEq, Repr

inductive SystemicDirective where
  | rec62_lenvatinibOrSorafenib    -- S-H: "without an actionable biomarker-linked FDA-approved first-line therapy"
  | rec66_cabozantinibSecondLine   -- S-H: "without an actionable oncogenic driver alteration" post-MKI
  | rec67_NTRK_firstLine           -- S-M
  | rec68_RET_firstLine            -- S-M
  | rec69_ALK_firstLine            -- S-L
  | rec70A_BRAF_firstLinePoorLenv  -- C-M: BRAF V600E poor lenvatinib candidates
  | rec70B_BRAF_postMKI            -- S-M: BRAF V600E post-MKI
  | rec70C_noBRAF_nonV600          -- S-M: non-V600 BRAF: BRAF therapy NOT recommended
  | rec71_trialOrLenvatinib        -- C-L: other potentially targetable alterations
  deriving DecidableEq, Repr

/-- Exact verbatim encoding of Rec 62, 66–71 (Pocket Guide pp. 22–23).
    Note the subtle phrasing differences:
    - Rec 62 uses "without an actionable biomarker-linked FDA-approved first-line therapy"
    - Rec 66 uses "without an actionable oncogenic driver alteration"
    - Rec 70A covers ONLY "poor candidates for lenvatinib" for BRAF V600E first-line. -/
def evalSystemicTherapy (p : RAIRSystemicPatient) (treatBRAFV600EAsFDAFirstLine : Bool) :
    List SystemicDirective :=
  if !p.desiresTreatment || !p.noContraindications then []
  else
    match p.line with
    | .firstLine =>
        let hasFirstLineBiomarkerTx :=
          match p.driver with
          | .NTRK_fusion | .RET_fusion | .ALK_fusion => true
          | .BRAF_V600E => treatBRAFV600EAsFDAFirstLine
          | _ => false
        (if !hasFirstLineBiomarkerTx && p.driver != .otherPotentiallyTargetable then
           [.rec62_lenvatinibOrSorafenib] else []) ++
        (if p.driver == .NTRK_fusion then [.rec67_NTRK_firstLine] else []) ++
        (if p.driver == .RET_fusion then [.rec68_RET_firstLine] else []) ++
        (if p.driver == .ALK_fusion then [.rec69_ALK_firstLine] else []) ++
        (if p.driver == .BRAF_V600E && !p.goodLenvatinibCand then
           [.rec70A_BRAF_firstLinePoorLenv] else []) ++
        (if p.driver == .BRAF_nonV600 then [.rec70C_noBRAF_nonV600] else []) ++
        (if p.driver == .otherPotentiallyTargetable then [.rec71_trialOrLenvatinib] else [])
    | .secondLineAfterMKI =>
        let hasActionableDriver :=
          match p.driver with
          | .none | .BRAF_nonV600 => false
          | _ => true
        (if !hasActionableDriver then [.rec66_cabozantinibSecondLine] else []) ++
        (if p.driver == .BRAF_V600E then [.rec70B_BRAF_postMKI] else []) ++
        (if p.driver == .BRAF_nonV600 then [.rec70C_noBRAF_nonV600] else [])

/-- AUDIT FINDING 5.2a (First-Line BRAF V600E Ambiguity — Rec 62 vs. Rec 70A):
    Because dabrafenib+trametinib holds tissue-agnostic FDA approval for BRAF V600E solid tumors,
    if BRAF V600E is classified as an FDA-approved biomarker therapy under Rec 62's exclusion,
    then a BRAF V600E patient who IS a good candidate for lenvatinib matches NEITHER Rec 62
    nor Rec 70A (which covers only poor lenvatinib candidates)! -/
def witness_BRAFV600E_goodLenv_firstLine : RAIRSystemicPatient := {
  driver := .BRAF_V600E, line := .firstLine,
  goodLenvatinibCand := true, desiresTreatment := true, noContraindications := true
}

theorem ambiguity_rec62_vs_rec70A_BRAFV600E_firstLine :
    evalSystemicTherapy witness_BRAFV600E_goodLenv_firstLine true = [] := by decide

/-- AUDIT FINDING 5.2b (Second-Line Post-MKI Gap for "Other Potentially Targetable" Drivers):
    A patient with an "other potentially targetable alteration" (e.g., non-canonical target)
    who received first-line lenvatinib per Rec 71 and subsequently progressed is excluded
    from second-line cabozantinib under Rec 66's literal "without an actionable oncogenic
    driver alteration" clause—leaving NO second-line recommendation! -/
def witness_otherDriver_postMKI : RAIRSystemicPatient := {
  driver := .otherPotentiallyTargetable, line := .secondLineAfterMKI,
  goodLenvatinibCand := true, desiresTreatment := true, noContraindications := true
}

theorem gap_rec66_secondLine_otherTargetableDriver :
    evalSystemicTherapy witness_otherDriver_postMKI false = [] := by decide

/-! ### 3. High-Risk Safety Invariants: CNS Metastases (Rec 79B) & Pregnancy (Rec 81) -/

structure CNSMetsRAIPlan where
  cnsMetsConcentrateRAI : Bool
  priorSBRT             : Bool
  concomitantSteroids   : Bool
  deriving DecidableEq, Repr

/-- Rec 79B (GPS): RAI for iodine-avid CNS metastases requires BOTH prior SBRT AND
    concomitant glucocorticoid therapy to prevent TSH/RAI-induced tumor swelling. -/
def rec79B_cnsRAISafe (plan : CNSMetsRAIPlan) : Bool :=
  plan.cnsMetsConcentrateRAI && plan.priorSBRT && plan.concomitantSteroids

theorem safety_rec79B_cnsRAI_requires_SBRT_and_steroids :
    ∀ plan : CNSMetsRAIPlan,
      rec79B_cnsRAISafe plan = true →
      plan.priorSBRT = true ∧ plan.concomitantSteroids = true := by
  intro plan h
  unfold rec79B_cnsRAISafe at h
  cases hC : plan.cnsMetsConcentrateRAI <;> cases hS : plan.priorSBRT <;>
    cases hG : plan.concomitantSteroids <;> simp [hC, hS, hG] at h ⊢

structure PregnantDTCPatient where
  trimester               : Nat   -- 1, 2, or 3
  significantProgression  : Bool
  exceptionalCircumstance : Bool
  deriving DecidableEq, Repr

/-- Rec 81A & 81B (C-L): Surgery delayed until postpartum unless significant progression
    (then 2nd trimester); ionizing radiation imaging (and RAI, Rec 43A) avoided except in
    exceptional circumstances. -/
def rec81_allowIonizingImaging (p : PregnantDTCPatient) : Bool :=
  p.exceptionalCircumstance

def rec81_surgeryDuringPregnancy (p : PregnantDTCPatient) : Bool :=
  p.significantProgression && p.trimester == 2

theorem safety_rec81_pregnancy_guards :
    ∀ p : PregnantDTCPatient,
      (!p.exceptionalCircumstance → rec81_allowIonizingImaging p = false) ∧
      (!p.significantProgression → rec81_surgeryDuringPregnancy p = false) := by
  intro p
  cases hE : p.exceptionalCircumstance <;> cases hP : p.significantProgression <;>
    simp [rec81_allowIonizingImaging, rec81_surgeryDuringPregnancy, hE, hP]

end ATA2025.AdvancedRAIRAndSurvivorship
