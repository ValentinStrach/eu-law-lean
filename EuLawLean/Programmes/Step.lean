import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Strategic Technologies for Europe Platform: Regulation (EU) 2024/795

Source: Regulation (EU) 2024/795 of the European Parliament and of the Council of 29 February
2024 establishing the Strategic Technologies for Europe Platform (STEP) and amending
Directive 2003/87/EC and Regulations (EU) 2021/1058, (EU) 2021/1056, (EU) 2021/1057, (EU)
No 1303/2013, (EU) No 223/2014, (EU) 2021/1060, (EU) 2021/523, (EU) 2021/695, (EU) 2021/697 and
(EU) 2021/241, OJ L 795, 29.2.2024, p. 1, CELEX 32024R0795, ELI
<https://eur-lex.europa.eu/eli/reg/2024/795/oj>, consolidated version
02024R0795-20251223, retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: the STEP supports critical and emerging strategic technologies and their value
  chains, and the Regulation sets its objectives, financial support, the Sovereignty Seal and
  Portal and the reporting.
* Art. 2: the objectives in the sectors of digital technologies, clean and resource-efficient
  technologies, biotechnologies and defence technologies, and on skills; a technology is
  critical if it brings an innovative element with economic potential or reduces strategic
  dependencies (2); the value chain includes components, machinery, critical raw materials
  and services (3); NZIA and CRMA strategic projects are deemed to contribute (4, 5); an
  IPCEI technology is deemed critical (6); guidance by 2 May 2024, updated by 24 February
  2026 for defence (7).
* Art. 3: financial support from existing programmes, with EUR 1 500 000 000 from the
  envelope of Regulation 2021/697 for defence.
* Art. 4: the Sovereignty Seal for assessed projects meeting the minimum quality
  requirements of a call, with geographical limitations possible and labour obligations;
  use as a quality label for other programmes or combined funding; priority in recovery and
  resilience plan revisions and the Modernisation Fund; EIB treatment; combined funding only
  if not the same costs.
* Art. 5: the Commission's implementation tasks.
* Art. 6: the public Sovereignty Portal website.
* Art. 7: monitoring and an annual report to the European Parliament and the Council, made
  public, with four listed items (a) to (d).
* Art. 8: the interim evaluation report by 31 December 2025, and the final one by
  31 December 2031.
* Arts. 9 to 19: amendments to eleven acts (Directive 2003/87/EC and ten Regulations).
* Art. 20: entry into force on the day following publication (OJ of 29 February 2024, so
  1 March 2024).

Assumptions:
* The sectors and amended acts are lists, the conditions Booleans, the amounts euros.
* Dates are calendar days.

Not modelled: the detailed amendments of Arts. 9 to 19 and the Annexes.
-/

namespace EuLaw.Programmes.Step

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: objectives and critical technologies -/

/-- Art. 2(1)(a): the four sectors of the STEP. -/
def sectors : List String :=
  ["digital technologies", "clean and resource-efficient technologies", "biotechnologies",
    "defence technologies"]

/-- Art. 2(1)(a): four sectors. -/
theorem sector_count : sectors.length = 4 := rfl

/-- Art. 2(2): a technology is critical under either condition. -/
def isCritical (innovative reducesDependencies : Bool) : Bool :=
  innovative || reducesDependencies

/-- Art. 2(2): an innovative technology is critical. -/
theorem critical_innovative : isCritical true false = true := rfl

/-- Art. 2(2): one reducing dependencies is critical. -/
theorem critical_dependency : isCritical false true = true := rfl

/-- Art. 2(2): neither, not critical. -/
theorem not_critical : isCritical false false = false := rfl

/-- Art. 2(4) and (5): a strategic project under the NZIA or the CRMA is deemed to contribute.
    -/
def deemedContribution (strategicProject : Bool) : Bool := strategicProject

/-- Art. 2(6): an IPCEI technology is deemed critical. -/
def ipceiCritical (ipcei : Bool) : Bool := ipcei

/-- Art. 2(7): the guidance date. -/
def guidanceDate : Date := ⟨2024, 5, 2⟩

/-- Art. 2(7): the defence guidance update. -/
def defenceGuidanceDate : Date := ⟨2026, 2, 24⟩

/-- Art. 2(7): the update comes later. -/
theorem guidance_ordered : guidanceDate.toDays < defenceGuidanceDate.toDays := by decide

/-! ## Art. 3: financial support -/

/-- Art. 3(2): the amount for the STEP, in euro. -/
def envelope : Nat := 1500000000

/-- Art. 3(2): the amount is positive. -/
theorem envelope_positive : 0 < envelope := by decide

/-- Art. 3(1): the support comes from existing Union programmes. -/
def fromExistingProgramme (existing : Bool) : Bool := existing

/-! ## Art. 4: Sovereignty Seal and combined funding -/

/-- Art. 4(1): the Seal needs the assessment and the minimum quality requirements. -/
def sealAwarded (assessed meetsQuality : Bool) : Bool := assessed && meetsQuality

/-- Art. 4(1): without the quality requirements, no Seal. -/
theorem no_seal_without_quality : sealAwarded true false = false := rfl

/-- Art. 4(7): combined funding only if the same costs are not covered twice. -/
def mayCombine (sameCosts : Bool) : Bool := !sameCosts

/-- Art. 4(7): double financing is not allowed. -/
theorem no_double_financing : mayCombine true = false := rfl

/-! ## Arts. 5 to 8: implementation, portal, monitoring, evaluation -/

/-- Art. 5: the Commission promotes the Seal. -/
def promotesSeal (promoted : Bool) : Bool := promoted

/-- Art. 6(1): the Sovereignty Portal is publicly available. -/
def portalPublic (isPublic : Bool) : Bool := isPublic

/-- Art. 7(5): the four listed items of the annual report. -/
def reportItems : List String :=
  ["expenditure by programme", "performance indicators", "contribution to competitiveness",
    "geographical and technological distribution of the Seal"]

/-- Art. 7(5): four items. -/
theorem report_item_count : reportItems.length = 4 := rfl

/-- Art. 7(3): the annual report is submitted annually. -/
def annualReport (annual : Bool) : Bool := annual

/-- Art. 8(1): the interim evaluation deadline. -/
def interimEvaluation : Date := ⟨2025, 12, 31⟩

/-- Art. 8(4): the final evaluation deadline. -/
def finalEvaluation : Date := ⟨2031, 12, 31⟩

/-- Art. 8: the interim evaluation comes before the final one. -/
theorem evaluations_ordered : interimEvaluation.toDays < finalEvaluation.toDays := by decide

/-! ## Arts. 9 to 19: the amended acts -/

/-- The eleven amended acts (Directive 2003/87/EC and ten Regulations). -/
def amendedActs : List String :=
  ["2003/87", "2021/1058", "2021/1056", "2021/1057", "1303/2013", "223/2014", "2021/1060",
    "2021/523", "2021/695", "2021/697", "2021/241"]

/-- Eleven amended acts. -/
theorem amended_count : amendedActs.length = 11 := rfl

/-! ## Art. 20: entry into force -/

/-- Publication in the Official Journal (OJ L 795, 29.2.2024, p. 1). -/
def published : Date := ⟨2024, 2, 29⟩

/-- Art. 20: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 20: entry into force is one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 20: entry into force on 1 March 2024. -/
theorem inForce_day : inForce.toDays = (⟨2024, 3, 1⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 8: the interim evaluation comes after entry into force. -/
theorem evaluation_after_entry : inForce.toDays < interimEvaluation.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Programmes.Step
