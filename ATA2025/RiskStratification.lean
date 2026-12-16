/-
  Module 2: 2025 ATA 4-Tier Structural Recurrence Risk Stratification
  Figure 2 (ATA 2025 Pocket Guide, pp. 36-37) & Official ATA 2025 Calculator
  (https://www.thyroid.org/dtc-calculator)
-/
import ATA2025.Types

namespace ATA2025.RiskStratification

/-- Pathologic T stage (AJCC 8th ed). -/
inductive PathT where
  | pT1   -- ≤ 20 mm, limited to thyroid
  | pT2   -- > 20 mm and ≤ 40 mm, limited to thyroid
  | pT3a  -- > 40 mm, limited to thyroid (ignoring microETE)
  | pT3b  -- Gross ETE invading strap muscles only
  | pT4   -- Gross ETE beyond strap muscles
  deriving DecidableEq, Repr

/-- Extrathyroidal extension (pathologic). -/
inductive PathETE where
  | none
  | microscopic
  | gross
  deriving DecidableEq, Repr

/-- Surgical margin status. -/
inductive MarginStatus where
  | negative                  -- R0
  | microPositiveAnterior     -- R1 anterior
  | microPositivePosterior    -- R1 posterior
  | grossIncomplete           -- R2
  deriving DecidableEq, Repr

/-- Multifocality pattern (PTC). -/
inductive Multifocality where
  | unifocal
  | unilateralMultifocal
  | bilateralMultifocal (maxFocusMm : Nat)
  deriving DecidableEq, Repr

/-- Nodal metastasis summary (clinical + pathologic). -/
inductive NodalFinding where
  | none -- pN0a / cN0
  | central (clinicallyEvident : Bool) (count : Nat) (maxFocusMm : Nat)
  | lateral (clinicallyEvident : Bool) (maxFocusMm : Nat)
  deriving DecidableEq, Repr

/-- Vascular / angioinvasion vessel count. -/
inductive Angioinvasion where
  | none
  | vessels (count : Nat)  -- count ≥ 1
  deriving DecidableEq, Repr

/-- Histologic subtype aggressiveness. -/
inductive HistologicProfile where
  | ptcStandard
  | ptcAggressiveVariant      -- tall cell, columnar, hobnail, diffuse sclerosing, solid/trabecular
  | ftcMinimallyInvasive      -- capsular invasion only
  | ftcEncapsulatedAngioinvasive
  | ftcWidelyInvasive
  | otcMinimallyInvasive
  | otcEncapsulatedAngioinvasive
  | otcWidelyInvasive
  | poorlyDifferentiatedOrHighGrade
  deriving DecidableEq, Repr

structure PostopPathology where
  histology      : Histology
  profile        : HistologicProfile
  pT             : PathT
  ete            : PathETE
  margin         : MarginStatus
  multifocality  : Multifocality
  nodes          : NodalFinding
  ene            : Bool          -- Extranodal extension
  angioinvasion  : Angioinvasion
  distantMets    : Bool          -- M1
  deriving DecidableEq, Repr

/-! ### 1. Multifocality Domain Audit (Figure 2 PTC & ATA 2025 Calculator) -/

/-- Exact encoding of Figure 2 PTC & ATA Calculator Category 2 (Multifocality):
    - Unifocal → Low
    - Unilateral multifocal → Low–Intermediate
    - Bilateral multifocal > 1 cm (> 10 mm) → Intermediate–High
    Returns `none` if no rule matches! -/
def classifyMultifocalityPTC : Multifocality → Option RiskTier
  | .unifocal               => some .low
  | .unilateralMultifocal   => some .lowIntermediate
  | .bilateralMultifocal mm => if mm > 10 then some .intermediateHigh else none

/-- AUDIT FINDING 2.1 (Coverage Gap — Bilateral Papillary Microcarcinoma):
    Bilateral multifocal PTC with all foci ≤ 10 mm (e.g., two 7 mm bilateral PTC foci)
    is completely UNCLASSIFIED by Figure 2 and the ATA 2025 Calculator. -/
theorem gap_bilateral_multifocal_ptc_le_1cm :
    ∀ mm : Nat, mm ≤ 10 → classifyMultifocalityPTC (.bilateralMultifocal mm) = none := by
  intro mm h
  simp [classifyMultifocalityPTC]
  omega

/-! ### 2. Lymph Node Classification Audit: Figure 2 vs. Official ATA 2025 Web Calculator -/

/-- Exact encoding of the Official ATA 2025 Web Calculator (`thyroid.org/dtc-calculator`)
    Category 4 dropdowns:
    - None → Low
    - Central (N1a), few (≤5), small (≤2 mm) → Low
    - Central (N1a), >5 LNs, >2 mm → Low–Intermediate
    - Lateral (N1b), <3 cm (<30 mm) → Intermediate–High
    - Large ≥3 cm (≥30 mm) → High
    Returns `none` when no dropdown option matches the patient's actual pathology! -/
def classifyNodes_ATACalculator : NodalFinding → Option RiskTier
  | .none => some .low
  | .central _ count maxMm =>
      if maxMm ≥ 30 then some .high
      else if count ≤ 5 && maxMm ≤ 2 then some .low
      else if count > 5 && maxMm > 2 then some .lowIntermediate
      else none
  | .lateral _ maxMm =>
      if maxMm ≥ 30 then some .high
      else some .intermediateHigh

/-- AUDIT FINDING 2.2a (Cartesian-Product Gap in Official ATA 2025 Calculator):
    In the official ATA 2025 Web Calculator, BOTH mixed central-node quadrants are missing:
    (a) ≤ 5 central nodes with focus > 2 mm and < 30 mm (e.g., 2 central nodes, 8 mm each)
    (b) > 5 central nodes all ≤ 2 mm (e.g., 7 central micrometastases of 1 mm)
    Neither matches any option in the calculator! -/
theorem gap_calculator_central_LN_few_large :
    classifyNodes_ATACalculator (.central false 2 8) = none := by decide

theorem gap_calculator_central_LN_many_micro :
    classifyNodes_ATACalculator (.central false 7 1) = none := by decide

theorem gap_calculator_central_LN_general :
    ∀ clin count maxMm,
      maxMm < 30 →
      ((count ≤ 5 ∧ maxMm > 2) ∨ (count > 5 ∧ maxMm ≤ 2)) →
      classifyNodes_ATACalculator (.central clin count maxMm) = none := by
  intro clin count maxMm hlt hcases
  simp only [classifyNodes_ATACalculator]
  split
  · omega
  · split
    · rename_i _ h
      simp at h
      omega
    · split
      · rename_i _ _ h
        simp at h
        omega
      · rfl

/-- Exact encoding of Figure 2 (Pocket Guide p. 36) Nodal Rules:
    - Low: pN0a, or cN0 and pN1a (≤5 LNs, all ≤2 mm)
    - Low-Int: cN1a or pN1a >2 mm or >5 LNs
    - Int-High: Clinically evident lateral LN mets (cN1b) <3 cm
    - High: cN1 ≥3 cm
    Note: Figure 2 uses `or` for pN1a (`>2 mm or >5 LNs`), avoiding the calculator's AND-gap,
    BUT only mentions `cN1b < 3 cm` and `cN1 ≥ 3 cm` — omitting occult/pathologic `pN1b` (cN0)! -/
def classifyNodes_Figure2 : NodalFinding → Option RiskTier
  | .none => some .low
  | .central clin count maxMm =>
      if clin && maxMm ≥ 30 then some .high
      else if !clin && count ≤ 5 && maxMm ≤ 2 then some .low
      else if clin || maxMm > 2 || count > 5 then some .lowIntermediate
      else none
  | .lateral clin maxMm =>
      if clin && maxMm ≥ 30 then some .high
      else if clin && maxMm < 30 then some .intermediateHigh
      else none  -- occult pN1b (cN0, clinicallyEvident = false) is NOT matched!

/-- AUDIT FINDING 2.2b (Coverage Gap in Figure 2 — Occult Pathologic Lateral Nodes pN1b):
    A patient who is clinically cN0 preoperatively, but found to have pathologically positive
    lateral lymph nodes (pN1b) on dissection, matches NONE of Figure 2's nodal rules! -/
theorem gap_figure2_occult_pN1b :
    ∀ maxMm : Nat, classifyNodes_Figure2 (.lateral false maxMm) = none := by
  intro maxMm
  simp [classifyNodes_Figure2]

/-- AUDIT FINDING 2.2c (Coverage Gap in Figure 2 — Clinically Missed ≥ 3 cm Central Node):
    Figure 2 High specifies `cN1 ≥ 3 cm` (clinically apparent). An unsuspected `cN0` patient
    with a `pN1a ≥ 30 mm` node falls into `Low–Intermediate` instead of `High`! -/
theorem anomaly_figure2_unsuspected_pN1a_35mm_is_lowInt :
    classifyNodes_Figure2 (.central false 2 35) = some .lowIntermediate := by decide

/-! ### 3. Literal Boolean Scope Bug in Figure 2 Margin Specification -/

/-- Literal reading of Figure 2 PTC Low (p. 36):
    `T1 and T2 (≤4 cm): Unifocal, pN0a or cN0/pN1a (≤5, ≤2mm), negative or micro + anterior R1` -/
def matchesFig2_PTC_Low (p : PostopPathology) : Bool :=
  (p.pT == .pT1 || p.pT == .pT2) &&
  p.ete == .none &&
  p.multifocality == .unifocal &&
  (match p.nodes with
   | .none => true
   | .central false c m => c ≤ 5 && m ≤ 2
   | _ => false) &&
  (p.margin == .negative || p.margin == .microPositiveAnterior) &&
  !p.ene && !p.distantMets && p.angioinvasion == .none && p.profile == .ptcStandard

/-- Literal reading of Figure 2 PTC Low–Intermediate (p. 36):
    `T3a or; T1 or T2 with any of the following:`
      - `Unilateral multifocality`
      - `Microscopic ETE`
      - `cN1a or pN1a >2 mm or >5 LNs`
      - `Negative margins or microscopic + posterior margin (R1)`   <-- LITERAL BULLET! -/
def matchesFig2_PTC_LowInt_Literal (p : PostopPathology) : Bool :=
  p.pT == .pT3a ||
  ((p.pT == .pT1 || p.pT == .pT2) &&
    (p.multifocality == .unilateralMultifocal ||
     p.ete == .microscopic ||
     (match p.nodes with
      | .central clin c m => clin || m > 2 || c > 5
      | _ => false) ||
     (p.margin == .negative || p.margin == .microPositivePosterior)))

/-- AUDIT FINDING 2.3 (Literal Boolean Scope Bug in Figure 2):
    Because "Negative margins or microscopic + posterior margin (R1)" is placed inside
    the "T1 or T2 with any of the following" list, a textbook ultra-low-risk patient
    (pT1, unifocal, N0, R0 negative margins, no ETE) literally matches BOTH Low AND Low–Intermediate! -/
def textbookLowRiskPTC : PostopPathology := {
  histology := .PTC, profile := .ptcStandard, pT := .pT1, ete := .none,
  margin := .negative, multifocality := .unifocal, nodes := .none,
  ene := false, angioinvasion := .none, distantMets := false
}

theorem scope_bug_figure2_negative_margins_triggers_lowInt :
    matchesFig2_PTC_Low textbookLowRiskPTC = true ∧
    matchesFig2_PTC_LowInt_Literal textbookLowRiskPTC = true := by decide

/-! ### 4. Angioinvasion Asymmetry & Missing 2+ Intermediate–High Upgrade Rule -/

/-- Exact encoding of Figure 2 & ATA Calculator Category 3 (Angioinvasion):
    - None → Low
    - FTC/OTC < 4 vessels → Low–Intermediate
    - PTC (any angioinvasion) → Intermediate–High
    - FTC/OTC ≥ 4 vessels → High -/
def classifyAngioinvasion (h : Histology) : Angioinvasion → RiskTier
  | .none => .low
  | .vessels n =>
      match h with
      | .PTC => .intermediateHigh
      | .FTC | .OTC => if n < 4 then .lowIntermediate else .high

/-- AUDIT FINDING 2.4a (Cross-Histology Monotonicity Anomaly):
    A PTC with extensive vascular invasion (e.g., 6 vessels) is classified as
    Intermediate–High, strictly LOWER than an FTC or OTC with 4 invaded vessels (High). -/
theorem asymmetry_ptc_extensive_angioinvasion_lower_than_ftc :
    classifyAngioinvasion .PTC (.vessels 6) < classifyAngioinvasion .FTC (.vessels 4) := by decide

/-- Overall Risk aggregator following the exact Figure 2 / ATA 2025 Calculator rule:
    - Takes the max across risk factors
    - Upgrades to at least Intermediate–High if ≥ 2 Low–Intermediate factors are present
    - Upgrades `pT3a + microETE` to High
    - Note: NO upgrade rule exists for ≥ 2 Intermediate–High factors! -/
def aggregateRisk_ATA2025 (factors : List RiskTier) (isT3aWithMicroETE : Bool) : RiskTier :=
  if isT3aWithMicroETE || factors.any (· == .high) then .high
  else
    let baseMax := factors.foldl (fun acc r => if acc < r then r else acc) .low
    let lowIntCount := (factors.filter (· == .lowIntermediate)).length
    if lowIntCount ≥ 2 && baseMax < .intermediateHigh then .intermediateHigh
    else baseMax

/-- AUDIT FINDING 2.4b (Missing Multi-Factor Escalation at Intermediate–High Tier):
    A patient stacking FOUR distinct Intermediate–High (16-30%) risk factors simultaneously
    (aggressive PTC variant + angioinvasion + bilateral multifocal >1 cm + lateral cN1b <3 cm)
    remains `intermediateHigh`, whereas two Low–Intermediate factors (`T3a + microETE`)
    jump all the way to `high` (>30%)! -/
theorem anomaly_four_intHigh_factors_below_T3a_microETE :
    aggregateRisk_ATA2025
      [.intermediateHigh, .intermediateHigh, .intermediateHigh, .intermediateHigh] false <
    aggregateRisk_ATA2025
      [.lowIntermediate, .lowIntermediate] true := by decide

/-! ### 5. Numeric Percentage Band Gap (Page 2 & Figure 2) -/

/-- Exact numeric thresholds written in 2025 ATA Page 2 & Figure 2:
    Low: <10%, Low-Int: 10-15%, Int-High: ≥16-30%, High: >30%.
    Representing tenths of a percent (so 15.5% = 155) reveals the (15%, 16%) gap. -/
def classifyRecurrencePctTenths (pctTenths : Nat) : Option RiskTier :=
  if pctTenths < 100 then some .low
  else if pctTenths ≤ 150 then some .lowIntermediate
  else if pctTenths ≥ 160 && pctTenths ≤ 300 then some .intermediateHigh
  else if pctTenths > 300 then some .high
  else none

/-- AUDIT FINDING 2.5 (Numeric Interval Gap):
    Any estimated recurrence risk strictly between 15.0% and 16.0% (e.g., 15.5%)
    falls into no tier! -/
theorem gap_recurrence_percentage_15_to_16 :
    ∀ x, 150 < x → x < 160 → classifyRecurrencePctTenths x = none := by
  intro x h1 h2
  unfold classifyRecurrencePctTenths
  split
  · omega
  · split
    · omega
    · split
      · rename_i _ _ h
        simp at h
        omega
      · split
        · omega
        · rfl

/-! ### 6. Pocket Guide Figure 2 (p. 37) FTC/IEFVPTC Omissions & Typo -/

/-- Verbatim Figure 2 FTC/IEFVPTC High criteria (Pocket Guide p. 37):
    Lists poorly differentiated/high grade, widely invasive, extensive vascular invasion ≥4,
    cN1 ≥3 cm, ENE, M1 — notably OMITTING `Gross incomplete resection (R2)` which IS listed
    for PTC on p. 36! -/
def matchesFig2_FTC_High_Verbatim (p : PostopPathology) : Bool :=
  (p.pT == .pT3a && p.ete == .microscopic) || p.pT == .pT3b || p.pT == .pT4 ||
  p.profile == .poorlyDifferentiatedOrHighGrade ||
  p.profile == .ftcWidelyInvasive ||
  (match p.angioinvasion with | .vessels n => n ≥ 4 | .none => false) ||
  (match p.nodes with | .central true _ m => m ≥ 30 | .lateral true m => m ≥ 30 | _ => false) ||
  p.ene || p.distantMets

/-- AUDIT FINDING 2.6 (Cross-Table Omission):
    A pT2 minimally invasive FTC with gross incomplete resection (R2) is NOT classified
    as High Risk by the verbatim Figure 2 FTC/IEFVPTC High box (unlike PTC on p. 36). -/
def witness_FTC_R2 : PostopPathology := {
  histology := .FTC, profile := .ftcMinimallyInvasive, pT := .pT2, ete := .none,
  margin := .grossIncomplete, multifocality := .unifocal, nodes := .none,
  ene := false, angioinvasion := .none, distantMets := false
}

theorem omission_ftc_high_missing_R2 :
    matchesFig2_FTC_High_Verbatim witness_FTC_R2 = false := by decide

end ATA2025.RiskStratification
