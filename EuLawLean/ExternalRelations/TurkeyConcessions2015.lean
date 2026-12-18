import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2015/756: suspension of concessions for imports from Turkey

Source: Regulation (EU) 2015/756 of the European Parliament and of the Council of 29 April 2015
suspending certain concessions relating to the import into the Union of agricultural products
originating in Turkey (codification), OJ L 123, 19.5.2015, p. 50,
<https://eur-lex.europa.eu/eli/reg/2015/756/oj>, text of CELEX 32015R0756 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32015R0756>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the two tariff quotas of Annex I are suspended: watermelons (serial No 09.0217) of
  14 000 tonnes, free from 16 June to 31 March, and preserved tomatoes (serial Nos 09.0207 and
  09.0209) of 30 000 tonnes.
* Art. 2: the Commission terminates the suspension by implementing acts once the barriers to
  preferential exports from the Union to Turkey are lifted, under the examination procedure.
* Art. 3: the committee is that of Art. 229 of Regulation 1308/2013; a written procedure ends
  without result if the chair so decides or at least a quarter of the members so request.
* Art. 4: Regulation (EC) No 1506/98 is repealed, references read per Annex III.
* Art. 5: entry into force on the twentieth day following publication.

Assumptions and readings:
* The two quotas are the watermelon one and the tomato one; the tomato quota has two serial
  numbers for its CN-code groups.
* The annual window "from 16 June to 31 March" is modelled on a month-day key (month times 100
  plus day), as the disjunction of a date at or after 16 June and a date at or before 31 March,
  since it crosses the year end.
* The quarter threshold is modelled as four times the members requesting being at least the
  total number of members.
-/

namespace EuLaw.ExternalRelations.TurkeyConcessions2015

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1 and Annex I: the two suspended quotas -/

/-- Annex I: the serial number of the watermelon quota. -/
def watermelonSerial : String := "09.0217"

/-- Annex I: the serial number of the tomato quota. -/
def tomatoSerial : String := "09.0207"

/-- Annex I: the second serial number of the tomato quota.
-/
def tomatoSerialVariant : String := "09.0209"

/-- Annex I: the annual volume of the watermelon quota, in tonnes.
-/
def watermelonQuotaTonnes : Nat := 14000

/-- Annex I: the annual volume of the tomato quota, in tonnes.
-/
def tomatoQuotaTonnes : Nat := 30000

/-- Annex I: the tomato quota is the larger.
-/
theorem tomato_quota_larger : watermelonQuotaTonnes < tomatoQuotaTonnes := by decide

/-- A month-day key, month times 100 plus day, to compare dates within a year.
-/
def monthDayKey (m d : Nat) : Nat :=
  m * 100 + d

/-- Annex I: the watermelon quota applies from 16 June to 31 March, a window crossing the
year end.
-/
def inWatermelonWindow (m d : Nat) : Bool :=
  decide (616 ≤ monthDayKey m d ∨ monthDayKey m d ≤ 331)

theorem first_day_inside : inWatermelonWindow 6 16 = true := by decide

theorem day_before_outside : inWatermelonWindow 6 15 = false := by decide

theorem last_day_inside : inWatermelonWindow 3 31 = true := by decide

theorem first_day_after_outside : inWatermelonWindow 4 1 = false := by decide

theorem january_inside : inWatermelonWindow 1 1 = true := by decide

theorem december_inside : inWatermelonWindow 12 31 = true := by decide

/-- Art. 1: while suspended, no quota is available.
-/
def quotaAvailable (suspended : Bool) : Bool :=
  !suspended

theorem no_quota_while_suspended : quotaAvailable true = false := rfl

theorem quota_when_not_suspended : quotaAvailable false = true := rfl

/-! ## Art. 2: termination of the suspension -/

/-- Art. 2: the suspension is terminated once the barriers are lifted.
-/
def mayTerminateSuspension (barriersLifted : Bool) : Bool :=
  barriersLifted

theorem no_termination_while_barriers_remain : mayTerminateSuspension false = false := rfl

theorem termination_when_lifted : mayTerminateSuspension true = true := rfl

/-! ## Art. 3: the committee -/

/-- Art. 3(3): the written procedure ends without result on the chair's decision or on a
request of at least a quarter of the members, in which `total` is the number of members.
-/
def quarterRequests (members total : Nat) : Bool :=
  decide (total ≤ 4 * members)

theorem exactly_a_quarter_requests : quarterRequests 25 100 = true := by decide

theorem less_than_a_quarter : quarterRequests 24 100 = false := by decide

theorem more_than_a_quarter : quarterRequests 26 100 = true := by decide

/-- Art. 3(3): the written procedure ends without result under either condition.
-/
def writtenProcedureEnds (chairDecides quarterRequests : Bool) : Bool :=
  chairDecides || quarterRequests

theorem written_ends_iff (a b : Bool) :
    writtenProcedureEnds a b = true ↔ a = true ∨ b = true := by
  cases a <;> cases b <;> simp [writtenProcedureEnds]

/-! ## Art. 4: repeal -/

/-- Art. 4: the repealed Regulation.
-/
def repealedRegulation : String := "1506/98"

/-- Art. 4: the repealed Regulation and its amendment (Annex II). -/
def repealedWithAmendment : List String := ["1506/98", "255/2014 Art. 3"]

theorem repealed_count : repealedWithAmendment.length = 2 := rfl

theorem repealed_contains_1506 : "1506/98" ∈ repealedWithAmendment := by decide

/-! ## Art. 5: entry into force -/

/-- Publication date, from the OJ header ("19.5.2015"). -/
def publicationDate : Date := ⟨2015, 5, 19⟩

/-- Art. 5: entry into force on the twentieth day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 5: entry into force on 8 June 2015.
-/
theorem entry_is_june : entryDate.toDays = (⟨2015, 6, 8⟩ : Date).toDays := by
  decide

/-- Adoption date, from the title ("29 April 2015").
-/
def adoptionDate : Date := ⟨2015, 4, 29⟩

theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by decide

end EuLaw.ExternalRelations.TurkeyConcessions2015
