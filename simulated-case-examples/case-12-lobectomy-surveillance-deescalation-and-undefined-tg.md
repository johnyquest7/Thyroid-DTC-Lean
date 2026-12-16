# Case 12: Post-Lobectomy Long-Term Surveillance — No Post-8-Year Remission Pathway (Rec 48E) & Undefined Tg Cutoff (Rec 48F / Rec 30B)

**Guideline Sections:** Recommendations 48A–F, Table 11 (*Surveillance De-escalation & Complete Remission*), & Recommendation 30B (*Post-Lobectomy Tg*)  
**Problem Category:** Longitudinal De-escalation Gap & Circular Undefined Threshold  
**Lean 4 Proofs:** [`gap_rec48E_lobectomy_no_remission_rule_after_8yr`](../ATA2025/SurveillanceAndDeescalation.lean#L44), [`gap_rec48F_circular_undefined_cutoff`](../ATA2025/SurveillanceAndDeescalation.lean#L66)

> *Simulated educational cases constructed to illustrate two gaps in post-lobectomy follow-up recommendations in the 2025 ATA Adult DTC Guidelines.*

---

## Case 12A — 8.5 Years Disease-Free After Lobectomy for Low-Risk PTC (Rec 48E Gap)

### Clinical Presentation
A **46-year-old woman** returns for her annual thyroid cancer follow-up **8.5 years after an uncomplicated right thyroid lobectomy** for a low-risk papillary thyroid carcinoma. She asks: *"Since my scans have been completely clear for nearly 9 years, can I stop getting thyroid cancer ultrasounds—or be told I'm in complete remission?"*

### Initial Pathology & 8.5-Year Follow-Up History
- **Initial Surgery & Pathology (Year 0):** Right thyroid lobectomy for a **1.3 cm** unifocal classic PTC (`pT1b pN0`, R0, intrathyroidal, no aggressive features, no angioinvasion; **ATA Low Risk**).
- **Endocrine Status:** Euthyroid off levothyroxine throughout follow-up (`TSH 1.4 mIU/L`).
- **Serial Neck Ultrasounds (Years 1, 3, 5.5, and 8.5):** Completely normal surgical bed, completely normal cervical lymph node compartments bilaterally, and a completely homogeneous contralateral left lobe with **zero nodules**.

---

## Case 12B — Interpreting a Single Postoperative Tg of `42 ng/mL` After Lobectomy (Rec 48F → Rec 30B Circular Cutoff)

### Clinical Presentation
A **39-year-old man** presents **10 weeks after left thyroid lobectomy** for a **1.7 cm** classic PTC (`pT1b pN0`, R0, unifocal, intrathyroidal; **ATA Low Risk**). His remaining right thyroid lobe is normal-sized (`9.5 mL`) without nodules on baseline ultrasound.

### 10-Week Postoperative Labs
- **TSH:** `1.8 mIU/L` (normal reference range; no levothyroxine required).
- **Serum TgAb:** Undetectable (`<1.0 IU/mL`).
- **Single Postoperative Serum Tg (ordered per Rec 30B):** **`42 ng/mL`** (laboratory normal reference interval for an intact two-lobe thyroid: `1.5–38.5 ng/mL`).
- **Clinical Question:** Is `42 ng/mL` *"unexpectedly high"* (warranting further Tg monitoring or cross-sectional workup per Rec 48F), or is it acceptable benign production from his intact contralateral lobe?

---

## Step-by-Step 2025 ATA Guideline Application

### 1. Evaluation of Case 12A (Year 8.5 After Lobectomy — Rec 48A–E & Table 11)
Compare the de-escalation schedule for **low-risk DTC** across surgical types in **Recommendation 48** and **Table 11**:
- **Total Thyroidectomy + RAI (Rec 48A & 48B):** Stop routine neck ultrasound after **5–8 years** of sustained excellent response; stop routine biochemical cancer monitoring and declare **"complete remission"** after **10–15 years**.
- **Total Thyroidectomy Alone (Rec 48C & 48D):** Identical pathway — stop ultrasound at **5–8 years**; declare **"complete remission"** at **10–15 years**.
- **Thyroid Lobectomy (Rec 48E — *Conditional, Low-certainty*):**
  > In low-risk DTC patients treated with lobectomy, if the initial ultrasound is negative, subsequent ultrasounds should be performed **every 1–3 years for 5–8 years** after initial therapy.
- **Result:** **Rec 48E stops at year 8!** Unlike Rec 48A–D, there is **no recommendation** stating whether routine neck ultrasound may be discontinued after year 8, whether surveillance should continue indefinitely, or when a low-risk lobectomy patient qualifies for **"complete remission"**—paradoxically granting a clearer cure/discharge pathway to patients who underwent *more* aggressive initial surgery (TT ± RAI) than to equally low-risk patients managed conservatively with lobectomy!

### 2. Evaluation of Case 12B (`Tg = 42 ng/mL` After Lobectomy — Rec 48F vs. Rec 30B)
- **Recommendation 48F (*Conditional, Low-certainty*):** States that if the initial postoperative serum Tg after lobectomy is **not unexpectedly elevated (referring to Rec 30B)**, routine additional Tg measurements are not recommended.
- **Recommendation 30B (*Conditional, Very low-certainty*):** States that a single serum Tg measurement 6–12 weeks after lobectomy with normal TSH may be useful to confirm Tg is not unexpectedly elevated—**while explicitly noting that no cutoff value has been established**.
- **Result (Circular Undefined Threshold):** Rec 48F makes a binary clinical branching decision (`skip routine Tg` vs. `continue workup/monitoring`) dependent on a threshold in Rec 30B that **does not exist**. Whether `42 ng/mL` (or `25`, `60`, or `120 ng/mL`) crosses the threshold is completely uncomputable from the guideline.

---

## Lean 4 Formal Proof Reference

In [`ATA2025/SurveillanceAndDeescalation.lean`](../ATA2025/SurveillanceAndDeescalation.lean):
- [`gap_rec48E_lobectomy_no_remission_rule_after_8yr`](../ATA2025/SurveillanceAndDeescalation.lean#L44) proves that for any low-risk lobectomy patient with sustained negative ultrasound beyond 8 years (`∀ y > 8`), `evalRec48_lowRiskDeescalation .lobectomy y = .noGuidanceAfter8Years` (while TT+RAI and TT-alone transition cleanly to `discontinueUS` and `completeRemission`).
- [`gap_rec48F_circular_undefined_cutoff`](../ATA2025/SurveillanceAndDeescalation.lean#L66) proves universally (`∀ tg : Nat`) that `evalRec48F_skipRoutineTg tg = none` because Rec 30B provides no numeric threshold.

---

## Clinical Impact & Potential Harm

- **Case 12A:** Because the 2025 ATA guidelines substantially expand lobectomy across `cT1–T2N0M0` DTC, thousands of cured low-risk lobectomy survivors will reach year 8 without clear discharge or "complete remission" guidance—perpetuating unnecessary annual neck ultrasounds, incidental benign findings, healthcare costs, and survivor anxiety ("cancer patient for life").
- **Case 12B:** Ordering a single 6–12 week post-lobectomy Tg without even an order-of-magnitude upper alert range (e.g., `>100` or `>300 ng/mL` suggestive of occult distant metastases) routinely generates borderline values (`30–60 ng/mL` from normal thyroid tissue or mild thyroiditis) that trigger unnecessary chest CTs, repeat Tg draws, or anxiety-driven completion thyroidectomies.

---

## Suggested Clarification

1. Add **Recommendation 48G** explicitly stating that low-risk lobectomy patients with sustained negative ultrasound through **5–8 years** (and no suspicious contralateral nodules) may discontinue routine cancer surveillance ultrasonography and be considered in **complete remission** (with ongoing benign thyroid function/nodule care as clinically appropriate).
2. Either remove the single post-lobectomy Tg check from routine care (aligning with the 2026 KTA guidelines, which dropped biochemical response criteria after lobectomy) or specify an explicit pragmatic alert threshold in **Rec 30B** (e.g., markedly elevated values such as `>100–300 ng/mL` warranting cross-sectional evaluation for occult distant disease).
