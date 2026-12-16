/-
  Root module for the Full 2025 ATA Adult DTC Guideline Formal Exposition & Audit.
  Covers the complete clinical lifecycle (Recommendations 1–84, Figure 2, Tables 9–11,
  and the Official ATA 2025 DTC Risk Calculator):

  - Module 0 (`ATA2025.PreopAndSurveillance`): R1–R14 (NIFTP, FNA node cutoffs, Active Surveillance)
  - Module 1 (`ATA2025.Surgery`): R15–R26 (Initial surgery extent, prophylactic & therapeutic LND)
  - Module 2 (`ATA2025.RiskStratification`): R27–R28, Figure 2, Official ATA 2025 Calculator
  - Module 3 (`ATA2025.RAIAndResponse`): R29–R43, Table 9, Table 10 (Initial RAI, prep, response criteria)
  - Module 4 (`ATA2025.SurveillanceAndDeescalation`): R44–R58, Table 11 (TSH, de-escalation, metastatic RAI caps)
  - Module 5 (`ATA2025.AdvancedRAIRAndSurvivorship`): R59–R84 (RAIR deadlock, targeted/MKI sequencing, CNS, pregnancy)
-/
import ATA2025.Types
import ATA2025.PreopAndSurveillance
import ATA2025.Surgery
import ATA2025.RiskStratification
import ATA2025.RAIAndResponse
import ATA2025.SurveillanceAndDeescalation
import ATA2025.AdvancedRAIRAndSurvivorship
