import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Rates for the carriage of goods by road between Member States: Council Regulation
(EEC) No 4058/89

Source: Council Regulation (EEC) No 4058/89 of 21 December 1989 on the fixing of rates for
the carriage of goods by road between Member States, OJ L 390, 30.12.1989, p. 1, ELI
<http://data.europa.eu/eli/reg/1989/4058/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Regulation applies to carriage between Member States for hire and reward,
  even where part of the journey is in transit through a third country or performed by a
  road vehicle carried by another means of transport without intermediate reloading.
* Art. 2: with effect from 1 January 1990, the rates are set by free agreement between
  the parties to the haulage contract.
* Art. 3(1): haulage undertakings, forwarding agents, freight brokers and other
  transport agents communicate the rates charged on request of their Member State's
  authorities, for the observation of the haulage markets.
* Art. 3(2): the information is covered by professional secrecy.
* Art. 3(3): the Member States send the Commission the information at its request.
* Art. 4: the Member States adopt the implementation provisions and assist one another
  and the Commission.

Assumptions: none. Not modelled: the market observation system to follow.
-/

namespace EuLaw.Transport.RoadRates

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and rate setting (Arts. 1 and 2) -/

/-- Art. 1: the two partial-journey cases covered. -/
inductive PartialJourney where
  /-- Transit through a third country. -/
  | thirdCountryTransit
  /-- Vehicle carried by another means of transport, without reloading. -/
  | carriedWithoutReloading
  deriving DecidableEq, Repr

/-- Art. 1: two cases. -/
def partialJourneys : List PartialJourney :=
  [.thirdCountryTransit, .carriedWithoutReloading]

/-- Art. 1: two. -/
theorem partial_count : partialJourneys.length = 2 := rfl

/-- Art. 2: free agreement has applied since 1 January 1990. -/
def freeRatesFrom : Date := ⟨1990, 1, 1⟩

/-- Art. 2: whether a date is under the free-agreement regime. -/
def freeRates (d : Date) : Bool := decide (freeRatesFrom.toDays ≤ d.toDays)

/-- Art. 2: on 1 January 1990, the regime applies. -/
theorem free_on_1990 : freeRates ⟨1990, 1, 1⟩ = true := by decide

/-- Art. 2: on 31 December 1989, it did not yet. -/
theorem not_free_1989 : freeRates ⟨1989, 12, 31⟩ = false := by decide

/-- Art. 2: the parties to the haulage contract are the rate setters. -/
def rateSetter : String := "parties to the haulage contract"

/-! ## Observation of the market (Art. 3) -/

/-- Art. 3(1): the actors required to communicate the rates. -/
def rateReporters : List String :=
  ["haulage undertakings", "forwarding agents", "freight brokers", "other transport agents"]

/-- Art. 3(1): four actors. -/
theorem reporter_count : rateReporters.length = 4 := rfl

/-- Art. 3(1): the communication is on request of the authorities only. -/
def reportRequired (authoritiesRequested : Bool) : Bool := authoritiesRequested

/-- Art. 3(1): with the request, the duty exists. -/
theorem report_on_request : reportRequired true = true := rfl

/-- Art. 3(1): without it, no duty. -/
theorem no_report_without_request : reportRequired false = false := rfl

/-- Art. 3(2): the information is covered by professional secrecy. -/
def confidentiality : Bool := true

/-- Art. 3(3): the information goes from the Member State to the Commission. -/
def informationChain : List String := ["Member State", "Commission"]

/-- Art. 3(3): two stages. -/
theorem chain_count : informationChain.length = 2 := rfl

/-! ## Assistance (Art. 4) -/

/-- Art. 4(2): the Member States assist one another and the Commission. -/
def mutualAssistance (a b : Bool) : Bool := a && b

/-- Art. 4: assistance requires both sides to cooperate. -/
theorem assistance_both : mutualAssistance true false = false := by
  cases true <;> rfl

/-- Art. 4: with both, it works. -/
theorem assistance_ok : mutualAssistance true true = true := rfl

end EuLaw.Transport.RoadRates
