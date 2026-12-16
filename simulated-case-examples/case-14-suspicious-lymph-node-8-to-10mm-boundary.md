# Case 14: The `8–10 mm` Suspicious Cervical Lymph Node Boundary Ambiguity (Rec 7B & Rec 31D/31E)

**Guideline Sections:** Recommendation 7B (*Preoperative Suspicious Lymph Node FNA*) & Recommendations 31D–E (*Postoperative Suspicious Lymph Node FNA vs. Observation*)  
**Problem Category:** Interval-Threshold Ambiguity (`8`, `9`, and `10 mm` Overlap)  
**Lean 4 Proof:** [`ambiguity_rec7B_rec31DE_8_to_10mm_node`](../ATA2025/PreopAndSurveillance.lean#L57)

> *Simulated educational case constructed to illustrate the non-deterministic interval cutoff in Recommendations 7B and 31D–E of the 2025 ATA Adult DTC Guidelines.*

---

## Clinical Presentation
A **43-year-old woman** returns for routine surveillance **18 months after total thyroidectomy** (without RAI) for papillary thyroid carcinoma. She feels well on levothyroxine 112 µg daily and has no palpable neck masses.

### Initial Pathology & Surveillance Results
- **Initial Surgery & Pathology:** Total thyroidectomy for a 2.3 cm unifocal classic PTC (`pT2 pN0`, R0, intrathyroidal; **ATA Low Risk**; RAI omitted per Rec 32A).
- **18-Month Biochemical Labs (TSH `0.9 mIU/L`):**
  - Non-stimulated serum Tg: **`0.7 ng/mL`** (stable vs. `0.6 ng/mL` at 6 months).
  - Serum TgAb: Undetectable (`<1.0 IU/mL`).
- **18-Month Surveillance Neck Ultrasound:**
  - Thyroid bed: Empty, no recurrent mass.
  - **Right Level III (mid-jugular chain):** A solitary **rounded lymph node measuring `14 × 9 × 9 mm`** (**shortest dimension = `9 mm`**) with loss of fatty hilum and punctate echogenic foci.
  - **Anatomy & Kinetics:** Located superficially in the mid-jugular compartment, **not abutting or threatening any vital structure** (carotid, internal jugular vein, vagus nerve, trachea, or RLN). Because this node was not clearly documented on the baseline 6-month scan performed at an outside imaging center, interval growth cannot yet be established.
- **Clinical Question:** Should this **`9 mm` short-axis suspicious lymph node** undergo **ultrasound-guided FNA with Tg washout now** (potentially triggering a re-operative lateral neck dissection) or **active sonographic surveillance without biopsy**?

---

## Step-by-Step 2025 ATA Guideline Application

Both preoperative (**Rec 7B**) and postoperative (**Rec 31D & 31E**) recommendations express the biopsy decision boundary as a **range (`8–10 mm`)** rather than a single cutoff:
- **Recommendation 7B (*Strong, Moderate-certainty*):** *"For lymph nodes appearing suspicious on US and measuring **greater than 8–10 mm** in the smallest dimension, fine-needle aspiration (FNA) is recommended if it will impact management."*
- **Recommendation 31D (*Conditional, Low-certainty*):** *"Suspicious lymph nodes **`<8–10 mm`** in shortest dimension may be followed without FNA unless they show growth or threaten vital structures."*
- **Recommendation 31E (*Good Practice Statement*):** *"Suspicious lymph nodes **`≥8–10 mm`** in the shortest dimension should be assessed with FNA (and Tg washout) if it would change management."*

### Evaluation of a `9 mm` Short-Axis Node (as well as `8 mm` and `10 mm`)
- Is `9 mm < 8–10 mm`? **Yes** if the threshold is read as `10 mm` (`9 < 10` → Rec 31D: **observe without FNA**).
- Is `9 mm ≥ 8–10 mm`? **Yes** if the threshold is read as `8 mm` (`9 ≥ 8` → Rec 31E GPS: **perform FNA**).
- **Result:** Every stable, non-threatening suspicious lymph node measuring **`8 mm`, `9 mm`, or `10 mm`** in shortest dimension falls simultaneously inside the observation rule (`<10 mm`) and the FNA rule (`≥8 mm`). Neither Rec 7B nor Rec 31D/E explains what clinical factor determines whether `8 mm` or `10 mm` applies (e.g., central vs. lateral compartment, high-risk vs. low-risk histology, or Tg trend).

---

## Lean 4 Formal Proof Reference

In [`ATA2025/PreopAndSurveillance.lean`](../ATA2025/PreopAndSurveillance.lean):
- [`ambiguity_rec7B_rec31DE_8_to_10mm_node`](../ATA2025/PreopAndSurveillance.lean#L57) proves universally (`∀ mm, 8 ≤ mm → mm ≤ 10`) that any non-growing, non-threatening suspicious lymph node measuring `8`, `9`, or `10 mm` in shortest dimension lands in `.ambiguousInterval`.

---

## Clinical Impact & Potential Harm

In clinical radiology and endocrine practice, `8–10 mm` is the **exact size bracket** where sub-centimeter suspicious cervical nodes most frequently trigger management disagreement:
- Two radiologists or endocrinologists citing the **same guideline (Rec 31D vs. Rec 31E)** for the exact same `9 mm` right level III node reach opposite recommendations—one recommending 6-month ultrasound follow-up (avoiding unnecessary biopsy and premature lateral neck dissection of indolent micro-disease) and the other treating FNA as a **Good Practice Statement** mandate.
- In EHR radiology reporting templates and clinical decision support alerts, an interval cutoff (`≥8–10 mm`) cannot be coded deterministically without an arbitrary local pick (`8` vs. `9` vs. `10 mm`).

---

## Suggested Clarification

Replace the ambiguous interval `"8–10 mm"` with either:
1. A **single deterministic size threshold** (e.g., `≥10 mm` for standard FNA, with `8–9 mm` explicitly labeled *"conditional / shared decision-making based on compartment, initial risk tier, and Tg trend"*), **or**
2. An explicit **compartment-specific threshold** (matching historical ATA practice: **`≥8 mm` for central compartment [level VI]** and **`≥10 mm` for lateral compartment [levels II–V]**).
