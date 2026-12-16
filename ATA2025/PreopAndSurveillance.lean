/-
  Module 0: Initial Pathology, Hereditary Risk, Preoperative Evaluation, & Active Surveillance
  2025 ATA Recommendations 1–14 (Ringel et al., Thyroid 2025;35(8):841–985)
-/
import ATA2025.Types

namespace ATA2025.PreopAndSurveillance

/-- WHO 2022 low-risk neoplasms vs. invasive DTC (Rec 1). -/
inductive InitialPathologyEntity where
  | NIFTP                      -- Non-invasive follicular thyroid neoplasm with papillary-like nuclear features
  | FT_UMP                     -- Follicular tumor of uncertain malignant potential
  | HTT                        -- Hyalinizing trabecular tumor
  | invasiveDTC (h : Histology)
  deriving DecidableEq, Repr

/-- Rec 1 (GPS): Additional completion surgery, lymphadenectomy, and RAI are NOT routinely
    recommended for NIFTP / FT-UMP / HTT. -/
def rec1_additionalTherapyIndicated : InitialPathologyEntity → Bool
  | .NIFTP | .FT_UMP | .HTT => false
  | .invasiveDTC _          => true

/-- Safety invariant for Rec 1: Low-risk WHO 2022 neoplasms never receive routine completion
    thyroidectomy, lymphadenectomy, or RAI. -/
theorem safety_rec1_no_overtreatment_low_risk_neoplasms :
    ∀ e : InitialPathologyEntity,
      (e = .NIFTP ∨ e = .FT_UMP ∨ e = .HTT) →
      rec1_additionalTherapyIndicated e = false := by
  intro e h
  rcases h with rfl | rfl | rfl <;> rfl

/-! ### Preoperative Lymph Node FNA Size Threshold Audit (Rec 7B & Rec 31D/E) -/

/-- Rec 7B (S-M): "For lymph nodes appearing suspicious on US and measuring greater than
    8–10 mm in the smallest dimension, fine-needle aspiration (FNA) is recommended..."
    Rec 31D (C-L): "<8–10 mm in shortest dimension may be followed without FNA..."
    Rec 31E (GPS): "≥8–10 mm in the shortest dimension should be assessed with FNA..."

    Because the threshold itself is stated as an interval ("8–10 mm") rather than a single
    number, nodes with short-axis diameter of 8, 9, or 10 mm sit in an ambiguous zone where
    strict <8 mm (observe) and >10 mm (FNA) rules both fail to give a deterministic answer. -/
inductive NodeFNADecision where
  | monitorWithoutFNA
  | performFNA
  | ambiguousInterval
  deriving DecidableEq, Repr

def evalSuspiciousNodeFNA (shortAxisMm : Nat) (growthOrThreatensVital : Bool) : NodeFNADecision :=
  if growthOrThreatensVital then .performFNA
  else if shortAxisMm < 8 then .monitorWithoutFNA
  else if shortAxisMm > 10 then .performFNA
  else .ambiguousInterval

/-- AUDIT FINDING 0.1 (Interval-Threshold Ambiguity in Rec 7B & Rec 31D/E):
    Any stable, non-threatening suspicious cervical lymph node measuring 8, 9, or 10 mm
    in shortest dimension falls into the indeterminate "8–10 mm" cutoff zone. -/
theorem ambiguity_rec7B_rec31DE_8_to_10mm_node :
    ∀ mm : Nat, 8 ≤ mm → mm ≤ 10 →
      evalSuspiciousNodeFNA mm false = .ambiguousInterval := by
  intro mm h1 h2
  unfold evalSuspiciousNodeFNA
  split
  · contradiction
  · split
    · omega
    · split
      · omega
      · rfl

/-! ### Active Surveillance & Percutaneous Ablation Eligibility (Rec 11–14) -/

structure ActiveSurveillanceCandidate where
  histology            : Histology
  cT                   : ClinicalT
  cN                   : ClinicalN
  cM                   : MetastasisM
  aggressiveCytology   : Bool
  posteriorOrVitalProx : Bool   -- abutting RLN, trachea, or esophagus
  deriving DecidableEq, Repr

/-- Rec 11A & 11B (C-L): Active surveillance or ultrasound-guided percutaneous ablation may be
    considered for selected patients with cT1aN0M0 PTC (≤ 10 mm, intrathyroidal, no mets,
    non-aggressive, not threatening vital structures). -/
def eligibleForActiveSurveillanceOrAblation (p : ActiveSurveillanceCandidate) : Bool :=
  p.histology == .PTC &&
  p.cT == .cT1a && p.cN == .cN0 && p.cM == .M0 &&
  !p.aggressiveCytology && !p.posteriorOrVitalProx

/-- AUDIT FINDING 0.2 (Histology Restriction in Rec 11):
    Non-PTC cT1aN0M0 DTC (e.g., minimally invasive FTC or OTC ≤ 1 cm) is never eligible
    for active surveillance or percutaneous ablation under Rec 11A/B. -/
theorem scope_rec11_non_PTC_excluded :
    ∀ p : ActiveSurveillanceCandidate,
      p.histology ≠ .PTC →
      eligibleForActiveSurveillanceOrAblation p = false := by
  intro p h
  unfold eligibleForActiveSurveillanceOrAblation
  cases hH : p.histology <;> simp [hH] at h ⊢

/-- Rec 14 (GPS): Indications for conversion from active surveillance to surgery. -/
structure SurveillanceFollowUp where
  newBiopsyProvenLN   : Bool
  tumorGrowthMm       : Nat   -- ≥ 3 mm triggers surgery
  distantMets         : Bool
  eteEvidence         : Bool
  posteriorGrowth     : Bool
  patientAnxietyOrPref : Bool
  unableToFollowUp    : Bool
  deriving DecidableEq, Repr

def rec14_convertToSurgery (f : SurveillanceFollowUp) : Bool :=
  f.newBiopsyProvenLN || f.tumorGrowthMm ≥ 3 || f.distantMets ||
  f.eteEvidence || f.posteriorGrowth || f.patientAnxietyOrPref || f.unableToFollowUp

/-- Safety invariant for Rec 14: Any tumor growth ≥ 3 mm or new biopsy-proven nodal metastasis
    unconditionally triggers surgical conversion. -/
theorem safety_rec14_growth_or_LN_triggers_surgery :
    ∀ f : SurveillanceFollowUp,
      (f.tumorGrowthMm ≥ 3 ∨ f.newBiopsyProvenLN = true) →
      rec14_convertToSurgery f = true := by
  intro f h
  unfold rec14_convertToSurgery
  rcases h with hG | hLN
  · simp [hG]
  · simp [hLN]

end ATA2025.PreopAndSurveillance
