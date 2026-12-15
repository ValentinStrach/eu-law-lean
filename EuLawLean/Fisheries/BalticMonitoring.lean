import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Monitoring of fishing in the Baltic Sea: Regulation (EC) No 414/96

Source: Council Regulation (EC) No 414/96 of 4 March 1996 laying down certain monitoring measures
applicable to fishing activities carried out in the waters of the Baltic Sea, the Belts and the
Sound, OJ L 59, 8.3.1996, p. 1, ELI <http://data.europa.eu/eli/reg/1996/414/oj>, original text
31996R0414 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: scope, the waters of the Baltic Sea, the Belts and the Sound bounded to the west by a
  defined line, not applying within the baselines.
* Art. 2: the annual list of vessels fishing for cod, forwarded at the latest one month before
  the beginning of fishing operations, with immediate notification of changes, and the
  Commission communicating it to the Baltic Commission within 15 days of receipt.
* Art. 3: only listed vessels are authorised to fish for cod.
* Art. 4: monthly landing declarations per vessel, broken down by Fishery Zone, Management Area
  and species.
* Art. 5: the Commission communicates the aggregate data to the Baltic Commission before the end
  of each month.
* Art. 6: transshipment of cod prohibited, unless authorised in ports or internal waters, with a
  request at least 24 hours in advance.
* Art. 7: landings prohibited once a quota of another Contracting Party is used up.
* Art. 8: entry into force on the seventh day following publication.

Assumptions: the geographical line is data, not modelled; dates are inputs.
-/

namespace EuLaw.Fisheries.BalticMonitoring

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## The list of cod vessels (Arts. 2 and 3) -/

/-- Art. 2(1): the list is sent at least one month before the fishing operations, modelled as 30
    days. -/
def oneMonthDays : Nat := 30

/-- Art. 2(1): whether a submission is at least 30 days before the operations start. -/
def inTime (operationsStart submission : Date) : Bool :=
  decide (submission.toDays + oneMonthDays ≤ operationsStart.toDays)

/-- Art. 2(1): a submission 30 days before is in time. -/
theorem thirty_days_in_time : inTime ⟨2026, 2, 1⟩ ⟨2026, 1, 2⟩ = true := by decide

/-- Art. 2(1): a submission 29 days before is not. -/
theorem twenty_nine_days_late : inTime ⟨2026, 2, 1⟩ ⟨2026, 1, 3⟩ = false := by decide

/-- Art. 2(4): the Commission relays the list within 15 days of receipt. -/
def fifteenDays : Nat := 15

/-- Art. 2(4): whether a relay is within 15 days of receipt. -/
def relayInTime (receipt relay : Date) : Bool :=
  decide (relay.toDays ≤ receipt.toDays + fifteenDays)

/-- Art. 2(4): a relay on the fifteenth day is in time. -/
theorem relay_15 : relayInTime ⟨2026, 1, 1⟩ ⟨2026, 1, 16⟩ = true := by decide

/-- Art. 2(4): a relay on the sixteenth day is late. -/
theorem relay_16 : relayInTime ⟨2026, 1, 1⟩ ⟨2026, 1, 17⟩ = false := by decide

/-- Art. 2(2): each vessel is identified by its internal number in the Community register. -/
def vesselNumber (_vessel : String) : Bool := true

/-- Art. 3: only listed vessels are authorised. -/
def authorised (listed : Bool) : Bool := listed

/-- Art. 3: a listed vessel is authorised. -/
theorem listed_authorised : authorised true = true := rfl

/-- Art. 3: an unlisted vessel is not. -/
theorem unlisted_not_authorised : authorised false = false := rfl

/-! ## Landings (Arts. 4, 5 and 7) -/

/-- Art. 4: the landing data are broken down by Fishery Zone, Management Area and species. -/
def landingBreakdown : List String := ["Fishery Zone", "Management Area", "species"]

/-- Art. 4: three dimensions are reported. -/
theorem breakdown_count : landingBreakdown.length = 3 := rfl

/-- Art. 4: the declarations are made at least once a month. -/
def monthly (_month : Nat) : Bool := true

/-- Art. 5: the Commission sends the aggregate data before the end of each month. -/
def beforeMonthEnd (d monthEnd : Date) : Bool := decide (d.toDays ≤ monthEnd.toDays)

/-- Art. 5: 30 April is before the end of April. -/
theorem day_30_ok : beforeMonthEnd ⟨2026, 4, 30⟩ ⟨2026, 4, 30⟩ = true := by decide

/-- Art. 5: 1 May is after it. -/
theorem day_1_may_late : beforeMonthEnd ⟨2026, 5, 1⟩ ⟨2026, 4, 30⟩ = false := by decide
/-- Art. 7: landings are banned once a quota is used up. -/
def landingsAllowed (quotaExhausted : Bool) : Bool := !quotaExhausted

/-- Art. 7: with the quota used up, no landings. -/
theorem no_landings_exhausted : landingsAllowed true = false := rfl

/-- Art. 7: before that, landings are allowed. -/
theorem landings_allowed : landingsAllowed false = true := rfl

/-! ## Transshipment (Art. 6) -/

/-- Art. 6(2): the competent authorities may authorise transshipment in ports or internal
    waters. -/
def transshipAllowed (inPort authorised : Bool) : Bool :=
  inPort && authorised

/-- Art. 6(2): both are needed. -/
theorem transship_needs_both (a : Bool) : transshipAllowed false a = false := by
  cases a <;> rfl

/-- Art. 6(3): the request is made at least 24 hours in advance, modelled as one full day. -/
def requestInTime (request transship : Date) : Bool :=
  decide (request.toDays + 1 ≤ transship.toDays)

/-- Art. 6(3): exactly one day before is in time. -/
theorem one_day_before : requestInTime ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ = true := by decide

/-- Art. 6(3): the same day is not. -/
theorem same_day_late : requestInTime ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = false := by decide

/-- Art. 6(1): without authorisation, transshipment is prohibited. -/
theorem transship_prohibited : transshipAllowed false false = false := rfl

/-! ## Entry into force (Art. 8) -/

/-- Art. 8: entry into force on the seventh day following publication, under Regulation 1182/71. -/
def entryDate (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.days 7)

/-- Art. 8: entry into force is at least seven days after publication. -/
theorem entryDate_ge (hol : List Date) (d : Date) : d.toDays + 7 ≤ entryDate hol d := by
  unfold entryDate
  exact days_le_periodEnd hol d 7

end EuLaw.Fisheries.BalticMonitoring
