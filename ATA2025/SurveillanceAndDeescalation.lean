/-
  Module 4: Long-Term Surveillance, De-escalation, TSH Suppression, & Metastatic RAI Dosing
  2025 ATA Recommendations 44–58 and Table 11 (Ringel et al., Thyroid 2025;35(8):841–985)
-/
import ATA2025.Types

namespace ATA2025.SurveillanceAndDeescalation

/-! ### 1. Low-Risk De-escalation & Complete Remission (Rec 48A–F & Table 11) -/

inductive InitialSurgeryType where
  | totalThyroidectomyWithRAI
  | totalThyroidectomyNoRAI
  | lobectomy
  deriving DecidableEq, Repr

inductive SurveillanceAction where
  | continueUSAndBiochemical
  | discontinueUS_biochemicalOnlyEvery1to2Yr
  | completeRemission_stopRoutineFollowUp
  | lobectomyUS_every1to3Yr_for5to8Yr
  | unspecifiedAfter8Years
  deriving DecidableEq, Repr

/-- Exact encoding of Rec 48A–E (Pocket Guide p. 18) and Table 11 (p. 34) for low-risk DTC
    with sustained excellent response.
    - TT ± RAI: 5–8 yr → discontinue US, follow biochemical every 1–2 yr; 10–15 yr → complete remission.
    - Lobectomy: negative initial US → US every 1–3 yr for 5–8 yr; NO discontinuation or
      complete remission pathway specified beyond 8 years! -/
def evalRec48_LowRiskExcellent (surg : InitialSurgeryType) (yearsSinceTherapy : Nat) : SurveillanceAction :=
  match surg with
  | .totalThyroidectomyWithRAI | .totalThyroidectomyNoRAI =>
      if yearsSinceTherapy ≥ 10 then .completeRemission_stopRoutineFollowUp
      else if yearsSinceTherapy ≥ 5 then .discontinueUS_biochemicalOnlyEvery1to2Yr
      else .continueUSAndBiochemical
  | .lobectomy =>
      if yearsSinceTherapy ≤ 8 then .lobectomyUS_every1to3Yr_for5to8Yr
      else .unspecifiedAfter8Years

/-- AUDIT FINDING 4.1 (De-escalation Gap After Lobectomy in Rec 48E & Table 11):
    Unlike total thyroidectomy (Rec 48A–D), low-risk DTC patients treated with lobectomy
    who remain disease-free past 8 years (e.g., 10 or 15 years) have NO defined ultrasound
    discontinuation rule or complete-remission criterion in Rec 48 or Table 11! -/
theorem gap_rec48E_lobectomy_no_remission_rule_after_8yr :
    ∀ yr : Nat, yr > 8 →
      evalRec48_LowRiskExcellent .lobectomy yr = .unspecifiedAfter8Years := by
  intro yr h
  simp only [evalRec48_LowRiskExcellent]
  split
  · omega
  · rfl

/-- AUDIT FINDING 4.2 (Undefined Cutoff Reference — Rec 48F vs. Rec 30B):
    Rec 48F (GPS) states: "if postoperative Tg is not markedly elevated (see Recommendation 30),
    additional Tg testing is not recommended routinely."
    Yet Rec 30B (GPS) explicitly states: "a specific cut-off value is uncertain."
    Representing the cutoff as `Option Nat := none` proves Rec 48F's stop predicate cannot be
    evaluated deterministically for any numerical Tg value. -/
def rec30B_lobectomyTgCutoff : Option Nat := none

def evalRec48F_skipRoutineTg (postopTg : Nat) : Option Bool :=
  match rec30B_lobectomyTgCutoff with
  | none        => none
  | some cutoff => some (postopTg ≤ cutoff)

theorem gap_rec48F_circular_undefined_cutoff :
    ∀ tg : Nat, evalRec48F_skipRoutineTg tg = none := by
  intro tg
  rfl

/-! ### 2. High-Risk Sustained Excellent Response — Long-Term TSH Suppression Gap (Rec 45–46) -/

inductive LongTermTSHRule where
  | rec46A_noLongTermSuppression   -- Low or intermediate risk without recurrence
  | noExplicitDurationRule         -- High risk with sustained excellent response!
  deriving DecidableEq, Repr

/-- Exact encoding of Rec 46A (Pocket Guide p. 17):
    "Long-term TSH suppression is not suggested for patients with low- or intermediate-risk
    disease who have no evidence of biochemical or structural recurrence."
    Unlike 2015 Rec 70C (which explicitly addressed high-risk patients achieving excellent
    response, suggesting 0.1–0.5 mU/L for up to 5 years), 2025 Rec 46A covers ONLY low- and
    intermediate-risk disease. -/
def evalRec46A_longTermTSH (initialRisk : RiskTier) (noRecurrence : Bool) : LongTermTSHRule :=
  if noRecurrence && (initialRisk == .low || initialRisk == .lowIntermediate || initialRisk == .intermediateHigh) then
    .rec46A_noLongTermSuppression
  else
    .noExplicitDurationRule

/-- AUDIT FINDING 4.3 (Omission in Rec 46A):
    High-risk DTC patients who achieve a sustained excellent response (no recurrence) are
    not covered by Rec 46A's long-term TSH suppression cessation guidance. -/
theorem gap_rec46A_high_risk_excellent_response :
    evalRec46A_longTermTSH .high true = .noExplicitDurationRule := by decide

/-! ### 3. Metastatic RAI Dosing Safety Contradictions (Rec 55A vs. Rec 56B/C & Rec 57B) -/

inductive MetastaticSite where
  | pulmonaryMicrometastases
  | pulmonaryMacronodular
  | boneMetastases
  deriving DecidableEq, Repr

structure MetastaticRAIPatient where
  ageYears       : Nat
  renalFailure   : Bool
  site           : MetastaticSite
  proposedEmpiricMCi : Nat   -- e.g., 175 or 200 mCi without dosimetry
  deriving DecidableEq, Repr

/-- Rec 55A (Strong recommendation, Moderate certainty):
    "Empirically administered amounts of 131I >5.5 GBq (150 mCi) that have high potential to
    exceed toxicity parameters should be avoided in patients >70 years or with renal failure.
    Such patients should be evaluated with dosimetry to confirm safety prior to RAI
    administration if doses >5.5 GBq (150 mCi) are being considered." -/
def rec55A_forbidsEmpiricDose (p : MetastaticRAIPatient) : Bool :=
  (p.ageYears > 70 || p.renalFailure) && p.proposedEmpiricMCi > 150

/-- Exact verbatim encoding of Rec 56B/C (lung mets) & Rec 57B (bone mets) empirical ranges
    (Pocket Guide p. 21):
    - Rec 56B/C: 100–200 mCi, OR 100–150 mCi for patients >70 years (OMITS renal failure!)
    - Rec 57B: 100–200 mCi empirically (OMITS both >70 years AND renal failure!) -/
def rec56_57_permitsEmpiricDose (p : MetastaticRAIPatient) : Bool :=
  match p.site with
  | .pulmonaryMicrometastases | .pulmonaryMacronodular =>
      if p.ageYears > 70 then 100 ≤ p.proposedEmpiricMCi && p.proposedEmpiricMCi ≤ 150
      else 100 ≤ p.proposedEmpiricMCi && p.proposedEmpiricMCi ≤ 200
  | .boneMetastases =>
      100 ≤ p.proposedEmpiricMCi && p.proposedEmpiricMCi ≤ 200

/-- AUDIT FINDING 4.4a (Toxicity-Safety Contradiction — Rec 55A vs. Rec 56B/C in Renal Failure):
    A 55-year-old patient with renal failure and pulmonary micrometastases proposed for
    200 mCi empiric 131I is FORBIDDEN under Rec 55A (Strong recommendation) yet PERMITTED
    by the verbatim empirical dosing clause of Rec 56B (which caps only age >70, not renal failure). -/
def witness_lungMets_renalFailure_200mCi : MetastaticRAIPatient := {
  ageYears := 55, renalFailure := true,
  site := .pulmonaryMicrometastases, proposedEmpiricMCi := 200
}

theorem contradiction_rec55A_vs_rec56B_renal_failure :
    rec55A_forbidsEmpiricDose witness_lungMets_renalFailure_200mCi = true ∧
    rec56_57_permitsEmpiricDose witness_lungMets_renalFailure_200mCi = true := by decide

/-- AUDIT FINDING 4.4b (Toxicity-Safety Contradiction — Rec 55A vs. Rec 57B in Bone Metastases):
    A 76-year-old patient with bone metastases (or any patient with renal failure and bone
    metastases) proposed for 200 mCi empiric 131I is FORBIDDEN under Rec 55A (Strong) yet
    PERMITTED by the verbatim empirical dosing range of Rec 57B (100–200 mCi with no cap). -/
def witness_boneMets_elderly_200mCi : MetastaticRAIPatient := {
  ageYears := 76, renalFailure := false,
  site := .boneMetastases, proposedEmpiricMCi := 200
}

theorem contradiction_rec55A_vs_rec57B_elderly_bone_mets :
    rec55A_forbidsEmpiricDose witness_boneMets_elderly_200mCi = true ∧
    rec56_57_permitsEmpiricDose witness_boneMets_elderly_200mCi = true := by decide

/-! ### 4. Stimulated Tg Indeterminate Cutoff Conflict: Table 9 vs. Recommendation 58A -/

inductive StimulationMethod where
  | withdrawal
  | rhTSH
  deriving DecidableEq, Repr

/-- Table 9 (Post-TT + RAI, p. 33) defines Indeterminate as `stimulated Tg 1–10 ng/mL`
    regardless of stimulation method (withdrawal vs. rhTSH). -/
def table9_isIndeterminateStimTg (stimTgTenths : Nat) : Bool :=
  10 ≤ stimTgTenths && stimTgTenths ≤ 100

/-- Rec 58A (p. 21) defines Indeterminate as `stimulated Tg <10 ng/mL` after withdrawal
    OR `<5 ng/mL` after rhTSH! -/
def rec58A_isIndeterminateStimTg (method : StimulationMethod) (stimTgTenths : Nat) : Bool :=
  match method with
  | .withdrawal => stimTgTenths < 100
  | .rhTSH      => stimTgTenths < 50

/-- AUDIT FINDING 4.5 (Cross-Section Cutoff Conflict — Table 9 vs. Rec 58A):
    For every rhTSH-stimulated Tg value between 5.0 and 10.0 ng/mL (e.g., 7.0 ng/mL),
    Table 9 classifies the response as `Indeterminate`, whereas Rec 58A excludes it from
    `Indeterminate` (<5 ng/mL with rhTSH)! -/
theorem conflict_table9_vs_rec58A_rhTSH_5_to_10 :
    ∀ tgTenths : Nat, 50 ≤ tgTenths → tgTenths ≤ 100 →
      table9_isIndeterminateStimTg tgTenths = true ∧
      rec58A_isIndeterminateStimTg .rhTSH tgTenths = false := by
  intro tgTenths h1 h2
  simp [table9_isIndeterminateStimTg, rec58A_isIndeterminateStimTg]
  omega

end ATA2025.SurveillanceAndDeescalation
