/-
  ATA 2025 Differentiated Thyroid Cancer (DTC) Guideline Formal Audit
  Core Domain Types

  Source:
  Ringel MD et al. "2025 American Thyroid Association Management Guidelines for
  Adult Patients with Differentiated Thyroid Cancer." Thyroid 2025;35(8):841-985.
  Cross-checked against:
  - Official ATA 2025 Quick-Reference Guidelines (Guideline Central, Issue 1540959)
  - Official ATA 2025 DTC Risk Calculator (https://www.thyroid.org/dtc-calculator)
-/

namespace ATA2025

/-- Per 2025 ATA Introduction: DTC comprises PTC, FTC (incl. IEFVPTC), and OTC. -/
inductive Histology where
  | PTC   -- Papillary thyroid carcinoma
  | FTC   -- Follicular thyroid carcinoma / IEFVPTC
  | OTC   -- Oncocytic thyroid carcinoma (formerly Hürthle cell carcinoma)
  deriving DecidableEq, Repr

/-- GRADE strength and certainty used in 2025 ATA guidelines. -/
inductive RecGrade where
  | strongHigh
  | strongModerate
  | strongLow
  | conditionalHigh
  | conditionalModerate
  | conditionalLowToModerate
  | conditionalLow
  | conditionalVeryLow
  | gps -- Good Practice Statement (unanimous consensus, functions as strong)
  deriving DecidableEq, Repr

/-- Clinical T category (AJCC 8th ed, preoperative). -/
inductive ClinicalT where
  | cT1a  -- ≤ 10 mm, limited to thyroid
  | cT1b  -- > 10 mm and ≤ 20 mm, limited to thyroid
  | cT2   -- > 20 mm and ≤ 40 mm, limited to thyroid
  | cT3a  -- > 40 mm, limited to thyroid
  | cT3b  -- Any size with gross ETE invading strap muscles
  | cT4   -- Any size with gross ETE beyond strap muscles
  deriving DecidableEq, Repr

/-- Clinical nodal status (preoperative). -/
inductive ClinicalN where
  | cN0   -- No clinically apparent nodal metastasis
  | cN1a  -- Clinically apparent central compartment (Level VI / upper VII)
  | cN1b  -- Clinically apparent lateral or retropharyngeal nodes
  deriving DecidableEq, Repr

/-- Distant metastasis status. -/
inductive MetastasisM where
  | M0
  | M1
  deriving DecidableEq, Repr

/-- 2025 ATA 4-Tier Structural Recurrence Risk categories (Figure 2). -/
inductive RiskTier where
  | low               -- < 10%
  | lowIntermediate   -- 10-15%
  | intermediateHigh  -- ≥ 16-30%
  | high              -- > 30%
  deriving DecidableEq, Repr

def RiskTier.rank : RiskTier → Nat
  | .low              => 0
  | .lowIntermediate  => 1
  | .intermediateHigh => 2
  | .high             => 3

instance : LE RiskTier where
  le a b := a.rank ≤ b.rank

instance : LT RiskTier where
  lt a b := a.rank < b.rank

instance (a b : RiskTier) : Decidable (a ≤ b) :=
  inferInstanceAs (Decidable (a.rank ≤ b.rank))

instance (a b : RiskTier) : Decidable (a < b) :=
  inferInstanceAs (Decidable (a.rank < b.rank))

end ATA2025
