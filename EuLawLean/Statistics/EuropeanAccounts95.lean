import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# European system of national and regional accounts (ESA 95):
Council Regulation (EC) No 2223/96

Source: Council Regulation (EC) No 2223/96 of 25 June 1996 on the European system of
national and regional accounts in the Community, OJ L 310, 30.11.1996, p. 1, ELI
<http://data.europa.eu/eli/reg/1996/2223/oj>, version `31996R2223` as listed by CELLAR,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the ESA 95 provides a methodology (Annex A) and a transmission programme
  (Annex B); it applies to the Community acts referring to the ESA, without obliging a
  Member State to use it for its own accounts.
* Art. 2: methodology in Annex A; the Commission may amend it only to clarify and improve
  it, without changing its underlying concepts, requiring additional resources or
  increasing own resources; the Council decides on the Fisim breakdown by 31 December 1997.
* Art. 3: transmission within the Annex B time limits; the extra periods expire not later
  than 1 January 2005; the Commission reports by 1 July 2003.
* Art. 4: the Statistical Programme Committee; the Commission defers by three months when
  the measures do not accord with its opinion, and the Council may decide otherwise.
* Art. 5: the Committee examines any matter raised on the implementation.
* Art. 6: cooperation with the CMFB and the GNP Committee.
* Art. 7: first application to the data transmitted in April 1999, the ESA second edition
  until then.
* Art. 8: transitional rules, the ESA second edition for own resources while Decision
  94/728 remains in force, and for the excessive deficit reports until the 1 September
  1999 reports.
* Art. 9: entry into force on the 20th day after publication: published on 30 November
  1996, in force on 20 December 1996.

Assumptions: none. Not modelled: Annexes A and B (the methodology and the tables with
their time limits), which are very extensive and keep the act partial.
-/

namespace EuLaw.Statistics.EuropeanAccounts95

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Purpose and methodology (Arts. 1 and 2) -/

/-- Art. 1(1): the two components of the ESA 95, methodology and transmission programme. -/
def components : List String := ["methodology", "transmission programme"]

/-- Two components. -/
theorem components_count : components.length = 2 := rfl

/-- Art. 2(2): an amendment is admissible only if it clarifies without changing the
    concepts, without additional resources and without an increase in own resources. -/
def amendmentAdmissible (changesConcepts needsResources increasesOwnResources : Bool) : Bool :=
  !changesConcepts && !needsResources && !increasesOwnResources

/-- A conceptual change blocks the amendment. -/
theorem concepts_block (a b : Bool) : amendmentAdmissible true a b = false := rfl

/-- Additional resources block it too. -/
theorem resources_block (a b : Bool) : amendmentAdmissible a true b = false := by
  cases a <;> cases b <;> rfl

/-- An increase in own resources blocks it. -/
theorem own_resources_block (a b : Bool) : amendmentAdmissible a b true = false := by
  cases a <;> cases b <;> rfl

/-- A clarifying amendment is admissible. -/
theorem clarification_admitted : amendmentAdmissible false false false = true := rfl

/-- Art. 2(3): the Council decision on the Fisim breakdown is due by 31 December 1997. -/
def fisimDecisionDeadline : Date := ⟨1997, 12, 31⟩

/-- The Regulation was adopted on 25 June 1996, well before that deadline. -/
def adoptedOn : Date := ⟨1996, 6, 25⟩

/-- The deadline follows the adoption. -/
theorem fisim_after_adoption : adoptedOn.toDays < fisimDecisionDeadline.toDays := by decide

/-! ## Transmission (Art. 3) -/

/-- Art. 3(1): the extra periods granted to certain Member States expire not later than
    1 January 2005. -/
def extraPeriodsExpiry : Date := ⟨2005, 1, 1⟩

/-- Art. 3(1): the Commission report on the extra periods is due by 1 July 2003. -/
def reportDeadline : Date := ⟨2003, 7, 1⟩

/-- The report precedes the expiry it assesses. -/
theorem report_before_expiry : reportDeadline.toDays < extraPeriodsExpiry.toDays := by decide

/-! ## The committee (Arts. 4 to 6) -/

/-- Art. 4(3): three months of deferral when the measures do not accord with the committee
    opinion. -/
def deferMonths (inAccordanceWithOpinion : Bool) : Nat :=
  if inAccordanceWithOpinion then 0 else 3

/-- Three months. -/
theorem defer_three : deferMonths false = 3 := rfl

/-- None when the opinion agrees. -/
theorem no_defer : deferMonths true = 0 := rfl

/-- Art. 6: the two committees whose opinion or information is provided for, the CMFB and
    the GNP Committee. -/
def cooperatingCommittees : List String :=
  ["Committee on Monetary, Financial and Balance of Payments Statistics",
   "Committee on Gross National Product"]

/-- Two committees. -/
theorem committees_count : cooperatingCommittees.length = 2 := rfl

/-! ## Application and transitional rules (Arts. 7 and 8) -/

/-- Art. 7(1): the first transmission under the ESA 95 is that of April 1999. -/
def firstTransmission : Date := ⟨1999, 4, 1⟩

/-- Until then the ESA second edition applies (Art. 7(3)). -/
def usesSecondEdition (d : Date) : Bool :=
  decide (d.toDays < firstTransmission.toDays)

/-- The day before, the second edition applies. -/
theorem second_edition_before : usesSecondEdition ⟨1999, 3, 31⟩ = true := by decide

/-- From the transmission date, the ESA 95 applies. -/
theorem esa95_from_transmission : usesSecondEdition ⟨1999, 4, 1⟩ = false := by decide

/-- Art. 8(2): the excessive deficit reports still use the second edition up to
    1 September 1999. -/
def edpUsesSecondEdition (d : Date) : Bool :=
  decide (d.toDays ≤ (⟨1999, 9, 1⟩ : Date).toDays)

/-- On 1 September 1999 the second edition is still used. -/
theorem edp_on_deadline : edpUsesSecondEdition ⟨1999, 9, 1⟩ = true := by decide

/-- The next day it is not. -/
theorem edp_after_deadline : edpUsesSecondEdition ⟨1999, 9, 2⟩ = false := by decide

/-- Art. 8(1): the second edition stays for own resources while Decision 94/728 remains in
    force. -/
def ownResourcesSystem (decision94728InForce : Bool) : String :=
  if decision94728InForce then "ESA second edition" else "ESA 95"

/-- While the Decision is in force, the second edition. -/
theorem own_resources_second : ownResourcesSystem true = "ESA second edition" := rfl

/-- Afterwards, the ESA 95. -/
theorem own_resources_esa95 : ownResourcesSystem false = "ESA 95" := rfl

/-! ## Entry into force (Art. 9) -/

/-- Published on 30 November 1996 (OJ L 310). -/
def publishedOn : Date := ⟨1996, 11, 30⟩

/-- Art. 9: entry on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d none

/-- Twenty days after the publication day. -/
theorem entry_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 := twentieth_toDays d

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 20 December 1996. -/
theorem inForceOn_eq : inForceOn = ⟨1996, 12, 20⟩ := by decide

/-- Before the first transmission date. -/
theorem entry_before_transmission : inForceOn.toDays < firstTransmission.toDays := by decide

/-- Art. 9: directly applicable, no transposition needed. -/
def needsTransposition (_memberState : String) : Bool := false

/-- None. -/
theorem no_transposition (s : String) : needsTransposition s = false := rfl

end EuLaw.Statistics.EuropeanAccounts95
