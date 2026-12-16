import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Origin rules for trade with Ceuta and Melilla: Council Regulation (EC) No 82/2001

Source: Council Regulation (EC) No 82/2001 of 5 December 2000 concerning the definition of
the concept of `originating products` and methods of administrative cooperation in trade
between the customs territory of the Community and Ceuta and Melilla, OJ L 20, 20.1.2001,
p. 1, ELI <http://data.europa.eu/eli/reg/2001/82/oj>, original text, retrieved from
CELLAR.

Checked figures and rules:
* Art. 1: the definitions, among them `manufacture`, any working or processing.
* Art. 2: the general requirements.
* Art. 3: cumulation in the Community, materials from Ceuta and Melilla counting as
  Community ones. Art. 4: cumulation in Ceuta and Melilla, the symmetric rule.
* Art. 5: the wholly-obtained products.
* Art. 6: the sufficiently worked or processed products (change of heading, list rules).
* Art. 7: the eight insufficient operations (a) to (h), slaughter of animals last,
  which never confer origin.
* Art. 8 to Art. 11: the unit of qualification, accessories, sets and neutral elements.
* Art. 12: the territoriality principle.
* Art. 13: direct transport, or transport under customs supervision.
* Art. 14: exhibitions.
* Art. 15: the prohibition of duty drawback.
* Art. 16 to Art. 22: the proofs of origin, EUR.1 (Art. 17), duplicates (Art. 19),
  invoice declarations (Art. 21), approved exporters (Art. 22).
* Art. 23: the proof of origin is valid four months.
* Art. 26: no proof required for small packages up to EUR 500 and travellers' personal
  luggage up to EUR 1 200.
* Art. 28 to Art. 30: the preservation of documents, the discrepancies and the amounts in
  euro.
* Art. 31 to Art. 34: mutual assistance, verification, dispute settlement, penalties.
* Art. 35: the free zones. Art. 36: the repeal of Regulation 1135/88.
* Art. 37: entry into force on the third day following publication (OJ of 20 January
  2001, so 23 January 2001).

Assumptions: none. Not modelled: the Article 6 product list rules and the Annexes.
-/

namespace EuLaw.Trade.CeutaMelillaOrigin

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Cumulation (Arts. 3 and 4) -/

/-- The two territories of the cumulation, the Community and Ceuta and Melilla. -/
def territories : List String := ["Community", "Ceuta and Melilla"]

/-- Two territories. -/
theorem territory_count : territories.length = 2 := rfl

/-- The cumulation is symmetric: Community materials count in Ceuta and Melilla (Art. 3
    read with Art. 4) and the reverse (Art. 4). -/
def cumulates (materialOrigin productOrigin : String) : Bool :=
  materialOrigin != productOrigin && territories.contains materialOrigin

/-- A Community material in a Ceuta product counts. -/
theorem community_to_ceuta : cumulates "Community" "Ceuta and Melilla" = true := by decide

/-- A Ceuta material in a Community product counts. -/
theorem ceuta_to_community : cumulates "Ceuta and Melilla" "Community" = true := by decide

/-- A material from the product's own territory does not need cumulation. -/
theorem same_territory : cumulates "Community" "Community" = false := by decide

/-! ## Insufficient operations (Art. 7) -/

/-- The eight insufficient operations, as the text lists them. -/
def insufficientOperations : List String :=
  ["preservation", "simple removal and sorting", "packaging", "marks and labels",
   "simple mixing", "simple assembly", "combination of the above", "slaughter of animals"]

/-- Eight operations. -/
theorem insufficient_count : insufficientOperations.length = 8 := rfl

/-- Slaughter is the last one. -/
theorem slaughter_last : insufficientOperations.getLast? = some "slaughter of animals" := by
  decide

/-- An operation confers origin only if sufficient and not insufficient. -/
def confersOrigin (sufficient insufficientOp : Bool) : Bool := sufficient && !insufficientOp

/-- A sufficient operation confers it. -/
theorem sufficient_ok : confersOrigin true false = true := rfl

/-- Even a sufficient one does not if it is insufficient. -/
theorem insufficient_defeats : confersOrigin true true = false := by
  cases true <;> rfl

/-- An insufficient one alone confers nothing. -/
theorem insufficient_alone : confersOrigin false true = false := rfl

/-! ## Validity of the proof of origin (Art. 23) -/

/-- Art. 23: the proof is valid four months.
    -/
def validityMonths : Nat := 4

/-- Art. 23: the validity end for an issue date. -/
def validityEnd (issue : Date) : Date := issue.addMonths validityMonths

/-- Art. 23: issued on 1 March 2021, it ends on 1 July 2021. -/
theorem validity_example : validityEnd ⟨2021, 3, 1⟩ = ⟨2021, 7, 1⟩ := by decide

/-- Art. 23: whether a proof is still valid. -/
def stillValid (issue submitted : Date) : Bool :=
  decide (submitted.toDays ≤ (validityEnd issue).toDays)

/-- Art. 23: on the last day, valid. -/
theorem valid_last : stillValid ⟨2021, 3, 1⟩ ⟨2021, 7, 1⟩ = true := by decide

/-- Art. 23: one day after, not. -/
theorem invalid_after : stillValid ⟨2021, 3, 1⟩ ⟨2021, 7, 2⟩ = false := by decide

/-! ## Exemptions (Art. 26) -/

/-- Art. 26: the exempt amounts, EUR 500 for small packages, EUR 1 200 for travellers'
    luggage. -/
def exemptionParcel : Nat := 500

/-- The travellers' exemption. -/
def exemptionTraveller : Nat := 1200

/-- The travellers' exemption is more than twice the parcels' one. -/
theorem traveller_more : 2 * exemptionParcel < exemptionTraveller := by decide

/-- Whether an import is exempt from the proof, by kind and total value. -/
def exempt (traveller : Bool) (value : Nat) : Bool :=
  if traveller then decide (value ≤ exemptionTraveller) else decide (value ≤ exemptionParcel)

/-- A 400-euro parcel is exempt. -/
theorem parcel_400 : exempt false 400 = true := by decide

/-- A 600-euro parcel is not. -/
theorem parcel_600 : exempt false 600 = false := by decide

/-- A 1 000-euro luggage is exempt. -/
theorem traveller_1000 : exempt true 1000 = true := by decide

/-- A 1 300-euro luggage is not. -/
theorem traveller_1300 : exempt true 1300 = false := by decide

/-- A parcel of a value exempt for a traveller is also exempt as a parcel's: monotone. -/
theorem parcel_stricter (v : Nat) (h : exempt false v = true) : exempt true v = true := by
  unfold exempt at *
  by_cases hv : v ≤ 1200
  · exact decide_eq_true hv
  · have h500 : v ≤ 500 := of_decide_eq_true h
    omega

/-! ## Direct transport (Art. 13) -/

/-- Art. 13: the acceptable cases, direct transport or transport under customs
    supervision (two). -/
def transportAccepted (transportedDirectly underCustomsSupervision : Bool) : Bool :=
  transportedDirectly || underCustomsSupervision

/-- Direct transport is accepted. -/
theorem direct_ok : transportAccepted true false = true := rfl

/-- Supervised transport is accepted. -/
theorem supervised_ok : transportAccepted false true = true := rfl

/-- Neither is not. -/
theorem neither_refused : transportAccepted false false = false := rfl

/-! ## Entry into force (Art. 37) -/

/-- Art. 37: publication in the Official Journal on 20 January 2001. -/
def published : Date := ⟨2001, 1, 20⟩

/-- Art. 37: entry on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 37: the Regulation entered into force on 23 January 2001. -/
theorem entry_eq : entryDate = ⟨2001, 1, 23⟩ := by decide

end EuLaw.Trade.CeutaMelillaOrigin
