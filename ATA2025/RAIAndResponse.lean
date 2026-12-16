/-
  Module 3: Postoperative RAI Therapy, RAI Preparation, & Response-to-Therapy Criteria
  2025 ATA Recommendations 32, 33, 34, and Table 9 (Pocket Guide pp. 14, 20, 33)
-/
import ATA2025.Types

namespace ATA2025.RAIAndResponse

/-! ### 1. Adjuvant / Therapeutic RAI After Total Thyroidectomy (Rec 32A–D & Rec 33) -/

structure PostTTPatient where
  histology   : Histology
  riskTier    : RiskTier
  distantMets : Bool
  deriving DecidableEq, Repr

inductive RAIDirective where
  | rec32A_notRecommendedRoutine    -- S-H: Low-risk DTC
  | rec32B_mayConsiderAdjuvant      -- C-L: Low-Int or Int-High DTC
  | rec32C_recommendedRoutine       -- S-M: High-risk DTC
  | rec32D_recommendedRoutineM1     -- S-M: Distant metastases DTC
  | rec33_OTC_uncertainUseWBS       -- C-VL: OTC — "specific recommendations ... not certain"
  deriving DecidableEq, Repr

/-- Exact verbatim encoding of Rec 32A–D (applying to "DTC", where DTC = {PTC, FTC, OTC})
    and Rec 33 (applying to "OTC"). -/
def evalRec32_33 (p : PostTTPatient) : List RAIDirective :=
  (if p.riskTier == .low then [.rec32A_notRecommendedRoutine] else []) ++
  (if p.riskTier == .lowIntermediate || p.riskTier == .intermediateHigh then [.rec32B_mayConsiderAdjuvant] else []) ++
  (if p.riskTier == .high then [.rec32C_recommendedRoutine] else []) ++
  (if p.distantMets then [.rec32D_recommendedRoutineM1] else []) ++
  (if p.histology == .OTC then [.rec33_OTC_uncertainUseWBS] else [])

/-- AUDIT FINDING 3.1a (Direct Rule Conflict — High-Risk OTC):
    Because DTC includes OTC, a High-risk OTC patient (e.g., widely invasive OTC)
    simultaneously triggers Rec 32C (Strong recommendation FOR routine RAI) and
    Rec 33 ("specific recommendations regarding use of RAI are not certain"). -/
theorem conflict_rec32C_vs_rec33_high_risk_OTC :
    ∃ p : PostTTPatient,
      .rec32C_recommendedRoutine ∈ evalRec32_33 p ∧
      .rec33_OTC_uncertainUseWBS ∈ evalRec32_33 p :=
  ⟨{ histology := .OTC, riskTier := .high, distantMets := false }, by decide⟩

/-- AUDIT FINDING 3.1b (Direct Rule Conflict — Metastatic OTC):
    An OTC patient with distant metastases simultaneously triggers Rec 32D (Strong
    recommendation FOR routine RAI) and Rec 33 (RAI recommendations uncertain). -/
theorem conflict_rec32D_vs_rec33_metastatic_OTC :
    ∃ p : PostTTPatient,
      .rec32D_recommendedRoutineM1 ∈ evalRec32_33 p ∧
      .rec33_OTC_uncertainUseWBS ∈ evalRec32_33 p :=
  ⟨{ histology := .OTC, riskTier := .high, distantMets := true }, by decide⟩

/-! ### 2. Preparation for RAI Therapy (Rec 34A–E) -/

inductive RAIIndication where
  | remnantAblation
  | adjuvantTherapy
  | treatmentOfLocoregionalDisease  -- Known persistent/recurrent neck disease, M0
  | treatmentOfDistantMetastases    -- Known M1
  deriving DecidableEq, Repr

structure RAIPrepPatient where
  indication              : RAIIndication
  withdrawalContraind     : Bool  -- Serious comorbidities making LT4 withdrawal contraindicated
  deriving DecidableEq, Repr

inductive RAIPrepDirective where
  | rec34A_rhTSHPreferred           -- S-H: remnant ablation or adjuvant therapy
  | rec34B_rhTSHForComorbidity      -- GPS: any risk level with withdrawal-contraindicating comorbidity
  | rec34E_eitherRhTSHOrWithdrawal  -- C-L: known distant metastases
  deriving DecidableEq, Repr

/-- Exact verbatim encoding of Rec 34A, 34B, 34E (PMC12821094 & Pocket Guide p. 20). -/
def evalRec34 (p : RAIPrepPatient) : List RAIPrepDirective :=
  (if p.indication == .remnantAblation || p.indication == .adjuvantTherapy then
     [.rec34A_rhTSHPreferred] else []) ++
  (if p.withdrawalContraind then [.rec34B_rhTSHForComorbidity] else []) ++
  (if p.indication == .treatmentOfDistantMetastases then [.rec34E_eitherRhTSHOrWithdrawal] else [])

/-- AUDIT FINDING 3.2a (Coverage Gap in Rec 34):
    A patient receiving therapeutic RAI for known persistent/recurrent LOCOREGIONAL (neck)
    disease (not remnant ablation, not adjuvant, not distant metastases) with no
    comorbidities matches NONE of Rec 34A, 34B, or 34E! -/
theorem gap_rec34_locoregional_therapeutic_RAI :
    ∃ p : RAIPrepPatient, evalRec34 p = [] :=
  ⟨{ indication := .treatmentOfLocoregionalDisease, withdrawalContraind := false }, by decide⟩

/-- AUDIT FINDING 3.2b (Precedence Conflict in Rec 34):
    A patient with distant metastases AND a serious comorbidity contraindicating LT4
    withdrawal simultaneously triggers Rec 34E ("either LT4 withdrawal or rhTSH") AND
    Rec 34B ("withdrawal contraindicated → rhTSH"). Requires an explicit override rule. -/
theorem conflict_rec34B_vs_rec34E_metastatic_comorbidity :
    ∃ p : RAIPrepPatient,
      .rec34B_rhTSHForComorbidity ∈ evalRec34 p ∧
      .rec34E_eitherRhTSHOrWithdrawal ∈ evalRec34 p :=
  ⟨{ indication := .treatmentOfDistantMetastases, withdrawalContraind := true }, by decide⟩

/-! ### 3. Response-to-Therapy Criteria (Table 9, Pocket Guide p. 33) -/

inductive ImagingStatus where
  | negative
  | nonspecific
  | structuralDisease
  deriving DecidableEq, Repr

inductive TgAbStatus where
  | undetectable
  | stableOrDeclining
  | increasing
  deriving DecidableEq, Repr

inductive ResponseCategory where
  | excellent
  | indeterminate
  | biochemicallyIncomplete
  | structurallyIncomplete
  deriving DecidableEq, Repr

/-- Post-TT + RAI measurements (Tg values scaled by 10: 0.2 ng/mL = 2, 1.0 = 10, 10.0 = 100). -/
structure PostTTWithRAILabs where
  nonStimTgTenths : Nat
  stimTgTenths    : Option Nat
  tgAb            : TgAbStatus
  imaging         : ImagingStatus
  deriving DecidableEq, Repr

/-- Exact verbatim Table 9 (p. 33) for Post Total Thyroidectomy WITH RAI:
    - Excellent: `Non-stimulated Tg <0.2 or stimulated Tg <1 and negative imaging`
      (Notice: uses `OR`, and OMITS `undetectable TgAb` — unlike Table 11 on p. 34!)
    - Indeterminate: `Nonspecific findings on imaging studies or non-stimulated Tg 0.2-1
      or stimulated Tg 1-10, or stable/declining TgAb levels`
    - Biochemically Incomplete: `Non-stimulated Tg >1 or stimulated Tg >10 or
      increasing TgAb levels and negative imaging`
    - Structurally Incomplete: `Structural evidence of disease` -/
def evalTable9_WithRAI (x : PostTTWithRAILabs) : List ResponseCategory :=
  let stimLt1 := match x.stimTgTenths with | some s => s < 10 | none => false
  let stim1to10 := match x.stimTgTenths with | some s => 10 ≤ s && s ≤ 100 | none => false
  let stimGt10 := match x.stimTgTenths with | some s => s > 100 | none => false
  (if (x.nonStimTgTenths < 2 || stimLt1) && x.imaging == .negative then [.excellent] else []) ++
  (if x.imaging == .nonspecific || (2 ≤ x.nonStimTgTenths && x.nonStimTgTenths ≤ 10) ||
      stim1to10 || x.tgAb == .stableOrDeclining then [.indeterminate] else []) ++
  (if (x.nonStimTgTenths > 10 || stimGt10 || x.tgAb == .increasing) &&
      x.imaging == .negative then [.biochemicallyIncomplete] else []) ++
  (if x.imaging == .structuralDisease then [.structurallyIncomplete] else [])

/-- AUDIT FINDING 3.3a (Table 9 Conflict — TgAb Assay Interference Hazard!):
    Because Table 9's `Excellent` cell omits `undetectable TgAb`, a patient with falsely low
    Tg = 0.1 ng/mL, INCREASING TgAb, and negative imaging simultaneously satisfies BOTH
    `Excellent` (normal TSH) AND `Biochemically Incomplete` (subnormal TSH)! -/
def witness_rising_TgAb_low_Tg : PostTTWithRAILabs := {
  nonStimTgTenths := 1, stimTgTenths := none,
  tgAb := .increasing, imaging := .negative
}

theorem conflict_table9_withRAI_rising_TgAb :
    .excellent ∈ evalTable9_WithRAI witness_rising_TgAb_low_Tg ∧
    .biochemicallyIncomplete ∈ evalTable9_WithRAI witness_rising_TgAb_low_Tg := by decide

/-- AUDIT FINDING 3.3b (Table 9 Conflict — Discrepant Non-Stimulated vs. Stimulated Tg):
    Because `Excellent` joins `non-stim Tg < 0.2` and `stim Tg < 1` with `OR`, a patient
    with non-stimulated Tg = 0.1 ng/mL and stimulated Tg = 12.0 ng/mL (negative imaging)
    simultaneously satisfies BOTH `Excellent` AND `Biochemically Incomplete`! -/
def witness_discrepant_Tg : PostTTWithRAILabs := {
  nonStimTgTenths := 1, stimTgTenths := some 120,
  tgAb := .undetectable, imaging := .negative
}

theorem conflict_table9_withRAI_discrepant_Tg :
    .excellent ∈ evalTable9_WithRAI witness_discrepant_Tg ∧
    .biochemicallyIncomplete ∈ evalTable9_WithRAI witness_discrepant_Tg := by decide

/-- Post-TT WITHOUT RAI measurements (Tg values scaled by 10: 2.5 ng/mL = 25, 5.0 = 50). -/
structure PostTTNoRAILabs where
  nonStimTgTenths : Nat
  tgAb            : TgAbStatus
  imaging         : ImagingStatus
  deriving DecidableEq, Repr

/-- Exact verbatim Table 9 (p. 33) for Post Total Thyroidectomy WITHOUT RAI:
    - Excellent: `Non-stimulated Tg <2.5` (omits BOTH negative imaging AND undetectable TgAb!)
    - Indeterminate: `Nonspecific findings on imaging or non-stimulated Tg 2.5-5 or stable/declining TgAb`
    - Biochemically Incomplete: `Non-stimulated Tg >5 or increasing TgAb and negative imaging`
    - Structurally Incomplete: `Structural evidence of disease` -/
def evalTable9_NoRAI (x : PostTTNoRAILabs) : List ResponseCategory :=
  (if x.nonStimTgTenths < 25 then [.excellent] else []) ++
  (if x.imaging == .nonspecific || (25 ≤ x.nonStimTgTenths && x.nonStimTgTenths ≤ 50) ||
      x.tgAb == .stableOrDeclining then [.indeterminate] else []) ++
  (if (x.nonStimTgTenths > 50 || x.tgAb == .increasing) && x.imaging == .negative then
     [.biochemicallyIncomplete] else []) ++
  (if x.imaging == .structuralDisease then [.structurallyIncomplete] else [])

/-- AUDIT FINDING 3.3c (Table 9 Post-TT Without RAI — Missing Negative-Imaging Guard):
    Literally reading the `Post-TT without RAI` column classifies a patient with Tg = 0.5 ng/mL
    AND biopsy-proven structural metastasis as BOTH `Excellent` AND `Structurally Incomplete`! -/
def witness_noRAI_lowTg_structural : PostTTNoRAILabs := {
  nonStimTgTenths := 5, tgAb := .undetectable, imaging := .structuralDisease
}

theorem conflict_table9_noRAI_excellent_and_structural :
    .excellent ∈ evalTable9_NoRAI witness_noRAI_lowTg_structural ∧
    .structurallyIncomplete ∈ evalTable9_NoRAI witness_noRAI_lowTg_structural := by decide

/-- Post-hemithyroidectomy imaging state (Table 9, Column 4). -/
inductive HemiImaging where
  | normalOrBenignContralateralAndNoAbnormalLN
  | nonspecificContralateralOrIndeterminateLN  -- e.g., unbiopsied ATA intermediate-suspicion nodule / nonspecific LN
  | structuralDisease
  deriving DecidableEq, Repr

/-- Exact verbatim Table 9 (p. 33) for Post Hemithyroidectomy:
    - Excellent: normal/low-risk or benign-biopsied contralateral lobe AND no abnormal LNs
    - Indeterminate: N/A
    - Biochemically Incomplete: N/A
    - Structurally Incomplete: structural evidence of disease -/
def evalTable9_Hemi : HemiImaging → List ResponseCategory
  | .normalOrBenignContralateralAndNoAbnormalLN => [.excellent]
  | .nonspecificContralateralOrIndeterminateLN  => []
  | .structuralDisease                          => [.structurallyIncomplete]

/-- AUDIT FINDING 3.3d (Coverage Gap — Post-Hemithyroidectomy Indeterminate Findings):
    Because both `Indeterminate` and `Biochemically Incomplete` are `N/A` after hemithyroidectomy,
    a patient with nonspecific lymph nodes or an unbiopsied intermediate-suspicion contralateral
    nodule has NO assigned response category (and therefore NO TSH target in Table 9). -/
theorem gap_table9_hemithyroidectomy_indeterminate :
    evalTable9_Hemi .nonspecificContralateralOrIndeterminateLN = [] := by decide

end ATA2025.RAIAndResponse
