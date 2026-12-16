/-
  Module 1: Initial Surgical Extent & Nodal Dissection
  2025 ATA Recommendations 11, 15, 19, and 20
-/
import ATA2025.Types

namespace ATA2025.Surgery

/-- Preoperative patient presentation for a patient proceeding to initial management. -/
structure PreopPatient where
  histology                  : Histology
  cT                         : ClinicalT
  cN                         : ClinicalN
  cM                         : MetastasisM
  bilateralCancer            : Bool
  otherContralateralIndic    : Bool  -- e.g., suspicious contralateral nodularity, radiation history
  lowRiskPreopFeatures       : Bool  -- non-aggressive cytology/imaging/genomics (relevant to Rec 15B)
  surgicalContraindication   : Bool
  nodalInfoGuidesTherapy     : Bool  -- "for whom the information will be used to plan further steps" (Rec 19B)
  deriving DecidableEq, Repr

/-- Surgical thyroid resection recommendations (Rec 15A-C). -/
inductive ThyroidSurgeryRule where
  | rec15A_lobectomyPreferred       -- Rec 15A (S-M)
  | rec15B_lobectomyOrTotal         -- Rec 15B (C-L/M)
  | rec15C_totalWithNodeDissection  -- Rec 15C (C-M / S-M)
  deriving DecidableEq, Repr

/-- Prophylactic & therapeutic central-neck dissection directives (Rec 15C, 19A, 19B, 20A, 20B). -/
inductive NodeDissectionDirective where
  | rec15C_nodeDissectionRequired       -- Rec 15C: "total thyroidectomy with ... and node dissection"
  | rec19A_prophylacticCND_doNotPerform -- Rec 19A (S-M): "should not be performed"
  | rec19B_prophylacticCND_mayConsider  -- Rec 19B (C-L): "may be considered ... weighed against risks"
  | rec20A_therapeuticCND_required      -- Rec 20A (S-M): cN1a therapeutic CND (Level VI + upper VII)
  | rec20B_ipsilateralCND_recommended   -- Rec 20B (C-L): cN1b ipsilateral CND alongside lateral ND
  | rec20C_therapeuticLND_required      -- Rec 20C (S-M): cN1b lateral ND (Levels IIa, III, IV, Vb)
  deriving DecidableEq, Repr

def _root_.ATA2025.ClinicalT.isT1 : ClinicalT → Bool
  | .cT1a | .cT1b => true
  | _ => false

def _root_.ATA2025.ClinicalT.isT1orT2 : ClinicalT → Bool
  | .cT1a | .cT1b | .cT2 => true
  | _ => false

def _root_.ATA2025.ClinicalT.isAdvanced : ClinicalT → Bool
  | .cT3a | .cT3b | .cT4 => true
  | _ => false

def _root_.ATA2025.ClinicalT.hasGrossETE : ClinicalT → Bool
  | .cT3b | .cT4 => true
  | _ => false

/-! ### Exact Verbatim Rule Encodings (2025 ATA Pocket Guide, pp. 8–11) -/

/-- Rec 15A: "When resection is performed for patients with thyroid cancer ≤2 cm without gross
    extra-thyroidal extension (cT1) and without metastases (cN0M0), the initial surgical
    procedure should be a thyroid lobectomy unless there are bilateral cancers or other
    indications to remove the contralateral lobe." -/
def matchesRec15A (p : PreopPatient) : Bool :=
  !p.surgicalContraindication &&
  p.cT.isT1 && p.cN == .cN0 && p.cM == .M0 &&
  !p.bilateralCancer && !p.otherContralateralIndic

/-- Rec 15B: "For patients with low risk, unilateral thyroid cancer >2 and ≤4 cm (cT2N0M0),
    thyroid lobectomy may be the preferred initial surgical treatment... However, the patient
    and treatment team may adopt total thyroidectomy..." -/
def matchesRec15B (p : PreopPatient) : Bool :=
  !p.surgicalContraindication &&
  p.cT == .cT2 && p.cN == .cN0 && p.cM == .M0 &&
  p.lowRiskPreopFeatures && !p.bilateralCancer

/-- Rec 15C: "For patients with thyroid cancer >4 cm (cT3a), cancer of any size with gross
    extra-thyroidal extension (cT3b or cT4), or clinically apparent metastatic disease to
    lymph nodes (cN1) or distant sites (cM1), the initial surgical procedure should include
    a total thyroidectomy with gross removal of all primary tumor and node dissection unless
    there are contraindications to this procedure." -/
def matchesRec15C (p : PreopPatient) : Bool :=
  !p.surgicalContraindication &&
  (p.cT.isAdvanced || p.cN != .cN0 || p.cM == .M1)

/-- All Rec 15 surgical rules that fire for a preoperative patient. -/
def evalRec15 (p : PreopPatient) : List ThyroidSurgeryRule :=
  (if matchesRec15A p then [.rec15A_lobectomyPreferred] else []) ++
  (if matchesRec15B p then [.rec15B_lobectomyOrTotal] else []) ++
  (if matchesRec15C p then [.rec15C_totalWithNodeDissection] else [])

/-- Rec 19A (S-M): "Prophylactic central-compartment lymph node dissection should not be
    performed for most small, non-invasive, clinically node-negative PTC (cT1-T2, cN0)
    and for most follicular thyroid carcinomas (FTCs)." -/
def matchesRec19A (p : PreopPatient) : Bool :=
  !p.surgicalContraindication &&
  p.cN == .cN0 &&
  ((p.histology == .PTC && p.cT.isT1orT2) || p.histology == .FTC)

/-- Rec 19B (C-L): "Prophylactic central-compartment neck dissection may be considered in
    patients with PTC and clinically uninvolved lymph nodes (cN0) who have advanced primary
    tumors (T3 or T4) or for whom the information will be used to plan further steps in therapy,
    but this approach should be weighed against the risks as they evolve during thyroidectomy." -/
def matchesRec19B (p : PreopPatient) : Bool :=
  !p.surgicalContraindication &&
  p.histology == .PTC && p.cN == .cN0 &&
  (p.cT.isAdvanced || p.nodalInfoGuidesTherapy)

/-- Rec 20A-C (Therapeutic neck dissection). -/
def matchesRec20A (p : PreopPatient) : Bool :=
  !p.surgicalContraindication && p.cN == .cN1a

def matchesRec20B (p : PreopPatient) : Bool :=
  !p.surgicalContraindication && p.cN == .cN1b

def matchesRec20C (p : PreopPatient) : Bool :=
  !p.surgicalContraindication && p.cN == .cN1b

/-- All nodal dissection directives that fire across Rec 15C, 19, and 20. -/
def evalNodeDirectives (p : PreopPatient) : List NodeDissectionDirective :=
  (if matchesRec15C p then [.rec15C_nodeDissectionRequired] else []) ++
  (if matchesRec19A p then [.rec19A_prophylacticCND_doNotPerform] else []) ++
  (if matchesRec19B p then [.rec19B_prophylacticCND_mayConsider] else []) ++
  (if matchesRec20A p then [.rec20A_therapeuticCND_required] else []) ++
  (if matchesRec20B p then [.rec20B_ipsilateralCND_recommended] else []) ++
  (if matchesRec20C p then [.rec20C_therapeuticLND_required] else [])

/-! ### Formal Audit Theorems & Machine-Checked Counterexamples -/

/-- AUDIT FINDING 1.1a (Direct Contradiction):
    A cT3aN0M0 FTC patient (>4 cm, clinically node-negative) simultaneously triggers
    Rec 15C ("should include total thyroidectomy ... and node dissection") AND
    Rec 19A ("prophylactic central-compartment lymph node dissection should not be performed
    ... for most FTCs" [Strong recommendation]). -/
def witness_cT3aN0_FTC : PreopPatient := {
  histology := .FTC, cT := .cT3a, cN := .cN0, cM := .M0,
  bilateralCancer := false, otherContralateralIndic := false,
  lowRiskPreopFeatures := true, surgicalContraindication := false,
  nodalInfoGuidesTherapy := false
}

theorem contradiction_rec15C_vs_rec19A_FTC :
    ∃ p : PreopPatient,
      .rec15C_nodeDissectionRequired ∈ evalNodeDirectives p ∧
      .rec19A_prophylacticCND_doNotPerform ∈ evalNodeDirectives p :=
  ⟨witness_cT3aN0_FTC, by decide⟩

/-- AUDIT FINDING 1.1b (Rule Conflict):
    A cT3aN0M0 PTC patient (>4 cm, clinically node-negative) triggers Rec 15C
    ("should include ... node dissection") alongside Rec 19B ("may be considered ...
    weighed against the risks", Conditional / Low certainty). -/
def witness_cT3aN0_PTC : PreopPatient := {
  histology := .PTC, cT := .cT3a, cN := .cN0, cM := .M0,
  bilateralCancer := false, otherContralateralIndic := false,
  lowRiskPreopFeatures := true, surgicalContraindication := false,
  nodalInfoGuidesTherapy := false
}

theorem conflict_rec15C_vs_rec19B_PTC :
    ∃ p : PreopPatient,
      .rec15C_nodeDissectionRequired ∈ evalNodeDirectives p ∧
      .rec19B_prophylacticCND_mayConsider ∈ evalNodeDirectives p :=
  ⟨witness_cT3aN0_PTC, by decide⟩

/-- AUDIT FINDING 1.1c (Internal Conflict within Rec 19 itself):
    A cT2N0M0 PTC patient where nodal status would inform subsequent therapy
    simultaneously triggers Rec 19A ("should not be performed", S-M) AND
    Rec 19B ("may be considered", C-L). -/
def witness_cT2N0_PTC_guidesTherapy : PreopPatient := {
  histology := .PTC, cT := .cT2, cN := .cN0, cM := .M0,
  bilateralCancer := false, otherContralateralIndic := false,
  lowRiskPreopFeatures := true, surgicalContraindication := false,
  nodalInfoGuidesTherapy := true
}

theorem conflict_rec19A_vs_rec19B_cT2N0_PTC :
    ∃ p : PreopPatient,
      .rec19A_prophylacticCND_doNotPerform ∈ evalNodeDirectives p ∧
      .rec19B_prophylacticCND_mayConsider ∈ evalNodeDirectives p :=
  ⟨witness_cT2N0_PTC_guidesTherapy, by decide⟩

/-- AUDIT FINDING 1.2a (Coverage Gap in Rec 15):
    Bilateral cT1bN0M0 (≤2 cm, no gross ETE, no metastases) is excluded from Rec 15A
    by its "unless there are bilateral cancers" clause, yet matches NEITHER Rec 15B nor Rec 15C.
    No positive rule in Rec 15A-C assigns an operation. -/
def witness_bilateral_cT1bN0 : PreopPatient := {
  histology := .PTC, cT := .cT1b, cN := .cN0, cM := .M0,
  bilateralCancer := true, otherContralateralIndic := false,
  lowRiskPreopFeatures := true, surgicalContraindication := false,
  nodalInfoGuidesTherapy := false
}

theorem coverage_gap_rec15_bilateral_cT1 :
    ∃ p : PreopPatient, !p.surgicalContraindication ∧ evalRec15 p = [] :=
  ⟨witness_bilateral_cT1bN0, by decide⟩

/-- AUDIT FINDING 1.2b (Coverage Gap in Rec 15):
    Bilateral cT2N0M0 (2-4 cm, no gross ETE, no metastases) matches NONE of Rec 15A-C. -/
def witness_bilateral_cT2N0 : PreopPatient := {
  histology := .PTC, cT := .cT2, cN := .cN0, cM := .M0,
  bilateralCancer := true, otherContralateralIndic := false,
  lowRiskPreopFeatures := true, surgicalContraindication := false,
  nodalInfoGuidesTherapy := false
}

theorem coverage_gap_rec15_bilateral_cT2 :
    ∃ p : PreopPatient, !p.surgicalContraindication ∧ evalRec15 p = [] :=
  ⟨witness_bilateral_cT2N0, by decide⟩

/-- AUDIT FINDING 1.2c (Coverage Gap in Rec 15):
    Unilateral cT2N0M0 (2-4 cm) with NON-low-risk preoperative features (e.g., aggressive
    cytology or high-risk genomic combination per Rec 10) matches NONE of Rec 15A-C. -/
def witness_highRisk_unilateral_cT2N0 : PreopPatient := {
  histology := .PTC, cT := .cT2, cN := .cN0, cM := .M0,
  bilateralCancer := false, otherContralateralIndic := false,
  lowRiskPreopFeatures := false, surgicalContraindication := false,
  nodalInfoGuidesTherapy := false
}

theorem coverage_gap_rec15_nonLowRisk_cT2 :
    ∃ p : PreopPatient, !p.surgicalContraindication ∧ evalRec15 p = [] :=
  ⟨witness_highRisk_unilateral_cT2N0, by decide⟩

/-- AUDIT FINDING 1.3 (Histology Omission in Rec 19):
    For ALL clinically node-negative (cN0) Oncocytic Thyroid Carcinoma (OTC) patients
    (regardless of T stage), neither Rec 19A nor Rec 19B ever fires! -/
theorem scope_gap_rec19_OTC_universally_uncovered :
    ∀ p : PreopPatient,
      p.histology = .OTC → p.cN = .cN0 →
      matchesRec19A p = false ∧ matchesRec19B p = false := by
  intro p hHist hN
  simp [matchesRec19A, matchesRec19B, hHist, hN]

/-! ### What a Repaired Specification Looks Like (Verified Completeness & Consistency) -/

inductive PatchedSurgeryPlan where
  | contraindicated
  | lobectomyPreferred
  | lobectomyOrTotal
  | totalThyroidectomyOnly
  | totalWithTherapeuticDissection
  deriving DecidableEq, Repr

/-- Repaired Rec 15: explicitly handles bilateral/contralateral indications and
    non-low-risk cT2N0M0, and decouples therapeutic node dissection (cN1) from
    prophylactic node dissection (cN0, delegated solely to Rec 19). -/
def evalRec15Patched (p : PreopPatient) : PatchedSurgeryPlan :=
  if p.surgicalContraindication then .contraindicated
  else if p.cN != .cN0 then .totalWithTherapeuticDissection
  else if p.cT.isAdvanced || p.cM == .M1 || p.bilateralCancer || p.otherContralateralIndic ||
          (p.cT == .cT2 && !p.lowRiskPreopFeatures) then
    .totalThyroidectomyOnly
  else if p.cT.isT1 then .lobectomyPreferred
  else .lobectomyOrTotal

/-- Proof that the patched surgical specification covers EVERY non-contraindicated patient
    and never forces therapeutic node dissection on a cN0 patient. -/
theorem patched_rec15_complete_and_no_forced_cN0_dissection :
    ∀ p : PreopPatient,
      (!p.surgicalContraindication → evalRec15Patched p ≠ .contraindicated) ∧
      (p.cN = .cN0 → evalRec15Patched p ≠ .totalWithTherapeuticDissection) := by
  intro p
  cases hC : p.surgicalContraindication <;> cases hN : p.cN <;> cases hT : p.cT <;>
    cases hM : p.cM <;> cases hB : p.bilateralCancer <;> cases hO : p.otherContralateralIndic <;>
    cases hL : p.lowRiskPreopFeatures <;>
    simp [evalRec15Patched, ClinicalT.isAdvanced, ClinicalT.isT1, hC, hN, hT, hM, hB, hO, hL]

end ATA2025.Surgery
