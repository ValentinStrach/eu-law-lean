import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community-fleet capacity policy for inland waterway transport: Regulation (EC)
No 718/1999

Source: Council Regulation (EC) No 718/1999 of 29 March 1999 on a Community-fleet
capacity policy to promote inland waterway transport, OJ L 90, 2.4.1999, p. 1, ELI
<http://data.europa.eu/eli/reg/1999/718/oj>, consolidated version
01999R0718-20140618, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the capacity policy applies for not more than four years from 29 April 1999.
* Art. 2(2): nine exemptions from the scope: (a) vessels on unlinked national waterways,
  (b) captive vessels, (c) vessels on the Danube up to Kelheim, (d) pusher craft not
  exceeding 300 kW, (e) sea-going inland vessels and ship-borne barges, (f) vessels for
  storage, (g) dredging equipment, (h) ferries, (i) non-profit public service.
* Art. 2(3): a Member State may exclude its vessels of less than 450 tonnes deadweight,
  notifying the Commission within six months.
* Art. 3(1): Member States with linked waterways and a fleet above 100 000 tonnes set up
  a Fund; Art. 3(3): the reserve fund has three separate accounts (dry cargo, tankers,
  pusher craft).
* Art. 4: the old-for-new rule: the owner scraps compensatory tonnage at the ratio set
  by the Commission or pays a special contribution; the ratio is reduced to zero no later
  than 29 April 2003 and then becomes a standby mechanism, reactivated only on serious
  market disturbance (Art. 6).
* Art. 4(4): for pusher craft, motive power replaces tonnage.
* Art. 5: the Fund receiving the special contribution: the Fund of the State of
  registration, or of establishment for non-registered vessels, and otherwise one of the
  Funds at the owner's choice.
* Art. 6: the scrapping premium conditions: active-fleet vessels (good order,
  certificates, at least ten voyages in the 24 months), a voyage being a commercial
  operation over more than 50 km carrying at least 70 % of the vessel's capacity.
* Art. 7: the Commission sets the ratio, the contribution rate and the premium period
  separately for the three sectors.
* Art. 8: Member States may take accompanying measures (e.g. to ease the carriers'
  adaptation).
* Art. 9: the Member States' implementation measures, notified to the Commission.
* Art. 10: entry into force on 29 April 1999.

Assumptions: tonnage in tonnes, power in kilowatts. Not modelled: the amounts of the
special contributions, set by the Commission under Art. 7.
-/

namespace EuLaw.Transport.InlandFleet

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Art. 2) -/

/-- Art. 2(2): the nine exemptions. -/
def exemptions : List String :=
  ["unlinked national waterways", "captive vessels", "Danube up to Kelheim",
   "pusher craft of 300 kW or less", "sea-going vessels and ship-borne barges",
   "storage vessels", "dredging equipment", "ferries", "non-profit public service"]

/-- Art. 2(2): nine exemptions. -/
theorem exemption_count : exemptions.length = 9 := rfl

/-- Art. 2(2)(d): the pusher craft power limit, 300 kW. -/
def pusherExempt (kilowatts : Nat) : Bool := decide (kilowatts ≤ 300)

/-- Art. 2(2)(d): a 300 kW pusher is exempt. -/
theorem pusher_at_300 : pusherExempt 300 = true := by decide

/-- Art. 2(2)(d): a 301 kW pusher is not. -/
theorem pusher_301 : pusherExempt 301 = false := by decide

/-- Art. 2(3): the Member State exclusion option for vessels under 450 tonnes. -/
def stateMayExclude (tonnes : Nat) : Bool := decide (tonnes < 450)

/-- Art. 2(3): 449 tonnes may be excluded. -/
theorem exclude_449 : stateMayExclude 449 = true := by decide

/-- Art. 2(3): 450 tonnes may not. -/
theorem not_exclude_450 : stateMayExclude 450 = false := by decide

/-- Art. 2(3): the notification within six months. -/
def notificationDeadline (start : Date) : Date := start.addMonths 6

/-- Art. 2(3): a notification six months after 1 January 2000 is on 1 July 2000. -/
theorem notification_example :
    notificationDeadline ⟨2000, 1, 1⟩ = ⟨2000, 7, 1⟩ := by decide

/-! ## The Funds (Art. 3) -/

/-- Art. 3(1): the fleet tonnage above which a Member State must set up a Fund. -/
def fundThresholdTonnes : Nat := 100000

/-- Art. 3(1): whether a Member State with linked waterways must set up the Fund. -/
def fundRequired (tonnes : Nat) : Bool := decide (fundThresholdTonnes < tonnes)

/-- Art. 3(1): exactly 100 000 tonnes is not above the threshold. -/
theorem fund_at_threshold : fundRequired 100000 = false := by decide

/-- Art. 3(1): 100 001 tonnes is. -/
theorem fund_above : fundRequired 100001 = true := by decide

/-- Art. 3(3): the three separate accounts. -/
def reserveAccounts : List String := ["dry cargo carriers", "tanker vessels", "pusher craft"]

/-- Art. 3(3): three accounts. -/
theorem account_count : reserveAccounts.length = 3 := rfl

/-- Art. 3(3): three sources of financing. -/
def reserveFinancing : List String :=
  ["surplus of the earlier schemes", "special contributions", "serious-disturbance resources"]

/-- Art. 3(3): three sources. -/
theorem financing_count : reserveFinancing.length = 3 := rfl

/-! ## The old-for-new rule (Art. 4) -/

/-- Art. 4(1): the owner's two options. -/
inductive OwnerOption where
  /-- Scrap tonnage at the ratio, without premium. -/
  | scrap
  /-- Pay the special contribution.
      The difference if scrapping less than the ratio requires.
      -/
  | contribute
  deriving DecidableEq, Repr

/-- Art. 4(3): the owner must have the choice.
    -/
def ownerChoice : List OwnerOption := [.scrap, .contribute]

/-- Art. 4(3): two options.
    -/
theorem option_count : ownerChoice.length = 2 := rfl

/-- Art. 4(2): the ratio goes to zero no later than 29 April 2003. -/
def ratioZeroDeadline : Date := ⟨2003, 4, 29⟩

/-- Art. 4(2): after that date the old-for-new rule is a standby mechanism, reactivated only on serious disturbance. -/
def ratioActive (d : Date) (disturbance : Bool) : Bool :=
  decide (d.toDays < ratioZeroDeadline.toDays) || disturbance

/-- Art. 4(2): before the deadline, the mechanism is active. -/
theorem active_before : ratioActive ⟨2003, 4, 28⟩ false = true := by decide

/-- Art. 4(2): after it, only a disturbance reactivates it. -/
theorem standby_after : ratioActive ⟨2003, 4, 30⟩ false = false := by decide

/-- Art. 4(2): with a disturbance, it is reactivated. -/
theorem reactivated : ratioActive ⟨2003, 4, 30⟩ true = true := by decide

/-- Art. 4(4): for pusher craft, motive power replaces tonnage. -/
def capacityUnit (isPusher : Bool) : String := if isPusher then "motive power" else "tonnage"

/-- Art. 4(4): a pusher is measured by power. -/
theorem pusher_unit : capacityUnit true = "motive power" := rfl

/-- Art. 4(4): a cargo vessel by tonnage. -/
theorem cargo_unit : capacityUnit false = "tonnage" := rfl

/-! ## Payment of the contribution (Art. 5) -/

/-- Art. 5: the Fund receiving the special contribution. -/
def payeeFund (registered establishedInConcernedState : Bool) : String :=
  if registered then "Fund of the Member State of registration"
  else if establishedInConcernedState then "Fund of the Member State of establishment"
  else "any Fund, at the owner's choice"

/-- Art. 5(1): a registered vessel pays into its State's Fund. -/
theorem registered_pays : payeeFund true false = "Fund of the Member State of registration" :=
  rfl

/-- Art. 5(1): a non-registered operator in a concerned State pays there. -/
theorem established_pays :
    payeeFund false true = "Fund of the Member State of establishment" := rfl

/-- Art. 5(2): otherwise the owner chooses. -/
theorem otherwise_choice : payeeFund false false = "any Fund, at the owner's choice" := rfl

/-! ## The scrapping premium (Art. 6) -/

/-- Art. 6: a qualifying voyage is over 50 km and carries at least 70 % of the
    capacity. -/
def voyageQualifies (km cargoPercent : Nat) : Bool :=
  decide (50 < km) && decide (70 ≤ cargoPercent)

/-- Art. 6: a 100 km voyage with 70 % of cargo qualifies. -/
theorem voyage_ok : voyageQualifies 100 70 = true := by decide

/-- Art. 6: 50 km exactly does not (over 50 km). -/
theorem voyage_50 : voyageQualifies 50 90 = false := by decide

/-- Art. 6: 69 % of cargo does not. -/
theorem voyage_69 : voyageQualifies 100 69 = false := by decide

/-- Art. 6: at least ten voyages in the 24 months. -/
def voyagesOk (n : Nat) : Bool := decide (10 ≤ n)

/-- Art. 6: ten voyages suffice. -/
theorem ten_ok : voyagesOk 10 = true := by decide

/-- Art. 6: nine do not. -/
theorem nine_not_ok : voyagesOk 9 = false := by decide

/-- Art. 6: the three active-fleet conditions (good order, certificates, voyages). -/
def activeFleet (goodOrder certificates voyages : Bool) : Bool :=
  goodOrder && certificates && voyages

/-- Art. 6: all three are required. -/
theorem fleet_needs_voyages (g c : Bool) : activeFleet g c false = false := by
  cases g <;> cases c <;> rfl

/-! ## Entry into force (Art. 10) -/

/-- Art. 8: a Member State may take accompanying measures, a permission. -/
def mayTakeMeasures (memberStateWishes : Bool) : Bool := memberStateWishes

/-- Art. 8: with the State's wish, measures are possible. -/
theorem measures_possible : mayTakeMeasures true = true := rfl

/-- Art. 9: implementation measures are notified to the Commission. -/
def notifiedTo : String := "Commission"

/-- Art. 10: entry into force on 29 April 1999. -/
def entryDate : Date := ⟨1999, 4, 29⟩

/-- Art. 10: the four-year capacity policy starts on the entry date. -/
def capacityPolicyEnd : Date := entryDate.addMonths 48

/-- Art. 10: the four years end on 29 April 2003, the same day as the ratio's zero
    deadline. -/
theorem same_day : capacityPolicyEnd = ratioZeroDeadline := by decide

end EuLaw.Transport.InlandFleet
