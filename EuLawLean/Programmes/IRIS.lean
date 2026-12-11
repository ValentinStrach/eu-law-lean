import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology
import EuLawLean.Programmes.SpaceProgramme

/-!
# Union Secure Connectivity Programme (IRIS²): Regulation (EU) 2023/588

Regulation (EU) 2023/588 of the European Parliament and of the Council of 15 March 2023
establishing the Union Secure Connectivity Programme for the period 2023-2027, OJ L 79,
17.3.2023, p. 1, ELI <http://data.europa.eu/eli/reg/2023/588/oj>. Legal basis: Art. 189(2) TFEU.

Version used: the text `32023R0588` as retrieved from CELLAR (the OJ version). CELLAR records no
amending act and no corrigendum for this Regulation, and links no judgment of the Court of
Justice to it, so the OJ text is the text in force. Pending proposals were not checked against
their text; none is modelled.

## Checked figures and rules

* Art. 1: the Programme runs for the remaining duration of the MFF 2021-2027; Art. 13(1): the
  budget period runs from 1 January 2023 to 31 December 2027.
* Art. 4(1)(a) to (e): five phased activities; first governmental services by 2024, full
  operational capability aimed at by 2027. Art. 4(2): commercial services by the contractors.
* Art. 5(1), (2) and (4): governmental infrastructure (satellites and payloads, EuroQCI, security
  monitoring, ground infrastructure including the GOVSATCOM Hubs, hosted subsystems) and
  commercial infrastructure, entirely financed by the contractors (also Art. 17).
* Art. 5(3): ground centres in the Member States where possible (administrative hosting
  agreement), otherwise in EEA-EFTA or other third countries under an Art. 218 TFEU agreement;
  GOVSATCOM Hubs follow Art. 67(2) of Regulation 2021/696.
* Art. 5(5): launches by providers meeting the Art. 22 conditions; from a third country only in
  justified exceptional circumstances.
* Art. 6(1): the Union owns the governmental infrastructure, except the EuroQCI terrestrial
  infrastructure, owned by the Member States; Art. 19(10): the contracts decide which common
  subsystems belong to the governmental infrastructure. Art. 6(2)(b): priority of governmental
  over commercial services.
* Art. 9(1), (3) to (6): governmental services for Programme participants, free of charge
  (Art. 10(1) services) unless a pricing policy is adopted under the conditions of Art. 9(5);
  Art. 10(2) services are purchased by the Commission at market conditions (Art. 9(4)).
* Art. 10(1) and (2): the three categories of governmental service.
* Art. 11(1) to (4): Programme participants and the competent secure connectivity authority,
  with the deemed compliance of GOVSATCOM participants.
* Art. 12: who may be authorised as a user.
* Art. 13(1): EUR 1 650 million from the MFF, indicatively EUR 1 000 million (Heading 1),
  EUR 500 million (Heading 5) and EUR 150 million (Heading 6). Art. 13(2): complemented by
  EUR 750 million, at most indicatively EUR 380 million (Horizon Europe), EUR 220 million
  (GOVSATCOM) and EUR 150 million (NDICI). Together EUR 2 400 million (`totalResources_eq`).
  Art. 13(3): what the envelope covers.
* Art. 14: cumulative funding never covers the same costs and never exceeds the eligible costs.
* Art. 15(1): sources of additional contributions.
* Art. 19(9), last sentence: the Art. 22 conditions are met throughout the contracts.
* Art. 21(1) to (4): subcontracting of at least 30 % of contracts above EUR 10 million, reasons
  for deviating, reporting for contracts signed after 20 March 2023.
* Art. 22: eligibility and participation conditions as set out in Art. 24 of Regulation
  2021/696 (reused from `SpaceProgramme.securityEligible`).
* Art. 23: rights of the authorising officer, OLAF and the Court of Auditors.
* Arts. 26(3) and (4), 27 and 28: tasks of the Commission, the Agency (EUSPA) and ESA, the
  readiness condition of Art. 27(2) and the Union-interest condition of Art. 28(1).
* Art. 32: the Security Accreditation Board is the accreditation authority; Art. 35: its voting
  rules are those of Art. 40 of Regulation 2021/696 (reused).
* Arts. 39 and 40: participation of third countries and international organisations (the four
  conditions of the specific agreement, reused from CERV) and access to governmental services
  (the rule reused from `SpaceProgramme.govsatcomAccess`).
* Art. 42(2), (3) and (7): yearly information from 21 March 2024, evaluation by 30 June 2026,
  market report two years after full operational capability and every two years thereafter.
* Art. 45(2) and (6): delegation until 31 December 2028; objection period of two months,
  extendable by two months (both periods under Regulation 1182/71).
* Art. 47: the advisory and examination procedures, the committee configuration, and Art. 47(4):
  no opinion on the general security requirements bars adoption (via `Comitology`).
* Art. 49: appropriations beyond 2027.
* Art. 50: entry into force on the third day following publication (17 March 2023), that is on
  20 March 2023 (consistent with the date in Art. 21(4)).

## Corrections to the figures given from memory

* The budget is in Art. 13, not Art. 11 (Art. 11 concerns Programme participants).
* The "financial envelope" in the Regulation's own terms is EUR 1 650 million (Art. 13(1));
  EUR 2 400 million is that envelope plus the EUR 750 million complement implemented under
  other programmes (Art. 13(2)).
* The EUR 1 650 million come from three MFF headings (1, 5 and 6), not only from the space
  heading; the EUR 750 million complement comes from Horizon Europe, the GOVSATCOM component
  and NDICI (three sources, not two).
* Arts. 22 to 24 are eligibility conditions (Art. 22), protection of the financial interests
  (Art. 23) and principles of governance (Art. 24); participation of third countries is in
  Art. 39 and access to services in Art. 40.
* Full operational capability is "aimed" at by 2027 (Art. 4(1)(b)); first services by 2024
  (Art. 4(1)(a)).

## Assumptions

1. Art. 9(3) and (5): "governmental services referred to in Article 10(1)" are the categories of
   Art. 10(1)(a) and (b); Art. 10(2) services are distinguished throughout (Arts. 9(4), 19(1)).
   The Regulation does not say whether users pay for Art. 10(2) services; `charge` records only
   that the Commission purchases them.
2. Art. 9(5): a pricing policy replaces free provision only if all the conditions of Art. 9(5)
   are met (strict necessity, no distortion of competition, no shortage, no overcompensation,
   consistency with Art. 63(1) of Regulation 2021/696); otherwise the services stay free.
3. Art. 21(2) and (3): a tenderer who gives reasons for deviating from the 30 % complies with
   Art. 21; whether those reasons are accepted is left to the contracting authority and not
   modelled. "Above EUR 10 million" excludes exactly EUR 10 million.
4. Art. 39(1): the chapeau requires a specific agreement under Art. 218 TFEU for every third
   country, EEA-EFTA states included, and Art. 39(3) gives its content; this differs from
   Art. 7(1) of Regulation 2021/696, where EEA-EFTA states participate under the EEA Agreement.
   Additional requirements under Art. 39(4) are an input (true when none were adopted).
5. Arts. 26 to 28: a task the Commission "may" or "shall" entrust stays with the Commission while
   the condition for entrusting it is not met (Art. 27(2): operational readiness of the Agency;
   Art. 28(1): protection of the Union's interest), by Art. 26(1) (overall responsibility).
6. Art. 45(2): the delegation runs from entry into force until 31 December 2028 inclusive.
7. Art. 4(1)(a) and (b): the target years are recorded as years; they are aims, not legal
   conditions, and nothing turns on them.
8. Amounts are in euro cents.
9. Arts. 42(7) and 45(6): the periods are computed under Regulation 1182/71 (Art. 3(2)(c) for
   months and years, Art. 3(4) extension to the next working day, Art. 3(5)), with the public
   holidays of the institution concerned as an input.
10. Arts. 5(2), second subparagraph, and 6(1): the additional satellite subsystems and payloads
    hosted by the governmental infrastructure are read as part of it ("satellite subsystems,
    including payloads", Art. 5(2)(a)), hence owned by the Union. The text says they are
    "hosted"; it does not say expressly that they form part of the infrastructure.
-/

namespace EuLaw.Programmes.IRIS

open EuLaw.Time
open EuLaw.Programmes.CERV (CountryKind Agreement)
open EuLaw.Institutions (Ballot)

/-! ## Dates (Arts. 1, 13(1), 21(4) and 50) -/

/-- Art. 50: the Regulation was published in OJ L 79 of 17 March 2023. -/
def published : Date := ⟨2023, 3, 17⟩

/-- Art. 50: entry into force on the third day following that of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 50: entry into force on 20 March 2023. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2023, 3, 20⟩ := by decide

/-- Art. 13(1): first day of the budget period. -/
def periodStart : Date := ⟨2023, 1, 1⟩

/-- Arts. 1 and 13(1): last day of the budget period (end of the MFF 2021-2027). -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Arts. 1 and 13(1): whether a date falls in the budget period 2023-2027. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 1: the Programme ends with the MFF 2021-2027, as the Union Space Programme does. -/
theorem periodEnd_eq_space : periodEnd = SpaceProgramme.periodEnd := rfl

/-- Arts. 13(1) and 50: the budget period starts before entry into force. -/
theorem periodStart_before_entryIntoForce : periodStart < entryIntoForce := by decide

/-- Art. 21(4): the reporting covers contracts signed after 20 March 2023. -/
def subcontractingReportingAfter : Date := ⟨2023, 3, 20⟩

/-- Art. 21(4): the reporting date is the day of entry into force (Art. 50). -/
theorem subcontractingReportingAfter_eq : subcontractingReportingAfter = entryIntoForce := by
  decide

/-- Art. 21(4): whether a contract signed on `signed` is covered by the Commission's report to
    the Programme committee. -/
def reportedUnderArt21_4 (signed : Date) : Bool := decide (subcontractingReportingAfter < signed)

/-! ## Phased activities (Arts. 4 and 19(1)) -/

/-- Art. 4(1)(a) to (e): the phased activities for the provision of governmental services. -/
inductive Activity where
  /-- (a) definition, design, development, validation and related deployment, for the first
      governmental services. -/
  | initialDeployment
  /-- (b) gradual deployment completing the infrastructure for advanced services. -/
  | fullDeployment
  /-- (c) development and deployment of EuroQCI. -/
  | euroQci
  /-- (d) exploitation: operation, maintenance, improvement and protection. -/
  | exploitation
  /-- (e) future generations of infrastructure and evolution of services. -/
  | futureGenerations
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) and (b): the target year of an activity, if the Regulation states one (first
    governmental services by 2024; full operational capability aimed at by 2027). -/
def Activity.targetYear : Activity → Option Nat
  | .initialDeployment => some 2024
  | .fullDeployment => some 2027
  | _ => none

/-- Art. 4(1)(a) and (b): the first services come before full operational capability, and full
    operational capability is aimed at within the budget period (Art. 13(1)). -/
theorem targets_in_order :
    Activity.initialDeployment.targetYear = some 2024 ∧
    Activity.fullDeployment.targetYear = some 2027 ∧ 2024 < 2027 ∧ 2027 ≤ periodEnd.year := by
  decide

/-- Art. 28(1)(a): the activities whose development ESA supervises (Art. 4(1)(a) and (e)). -/
def esaSupervises : Activity → Bool
  | .initialDeployment | .futureGenerations => true
  | _ => false

/-- Art. 28(1)(a): ESA does not supervise exploitation, which is the Agency's operational
    management (Art. 27(2)(a)). -/
theorem esa_not_exploitation : esaSupervises .exploitation = false := rfl

/-! ## Infrastructure and ownership (Arts. 5, 6, 17 and 19(10)) -/

/-- Art. 5(2) and (4), Art. 19(10): the assets of the secure connectivity system. -/
inductive Asset where
  /-- Art. 5(2)(a): satellites or satellite subsystems, including payloads. -/
  | satellite
  /-- Art. 5(2)(b): EuroQCI, its space and related ground segment. -/
  | euroQciSpaceGround
  /-- Art. 5(2)(b) and 6(1): EuroQCI terrestrial infrastructure. -/
  | euroQciTerrestrial
  /-- Art. 5(2)(c): infrastructure for monitoring security. -/
  | securityMonitoring
  /-- Art. 5(2)(d): ground infrastructure for the provision of services, including the
      GOVSATCOM ground segment and Hubs. -/
  | groundUserInfrastructure
  /-- Art. 5(2), second subparagraph: hosted satellite subsystems, in particular payloads
      (governmental by Assumption 10). -/
  | hostedSubsystem
  /-- Art. 19(10): a subsystem or interface common to governmental and commercial services;
      `governmental` is the contracts' designation. -/
  | commonSubsystem (governmental : Bool)
  /-- Art. 5(4): any other space or ground asset (commercial infrastructure). -/
  | commercial
  deriving DecidableEq, Repr

/-- Art. 5(2), (4) and Art. 19(10): whether an asset belongs to the governmental
    infrastructure. -/
def Asset.governmental : Asset → Bool
  | .commonSubsystem g => g
  | .commercial => false
  | _ => true

/-- Art. 6(1): the owners of assets. -/
inductive Owner where
  | union
  | memberStates
  | contractors
  deriving DecidableEq, Repr

/-- Art. 6(1): the Union owns the governmental infrastructure, except the EuroQCI terrestrial
    infrastructure, owned by the Member States; the rest is the contractors' (Arts. 5(4) and
    8(5)(b)). -/
def owner (a : Asset) : Owner :=
  match a with
  | .euroQciTerrestrial => .memberStates
  | _ => if a.governmental then .union else .contractors

/-- Art. 6(1): every governmental asset other than the EuroQCI terrestrial infrastructure is
    owned by the Union. -/
theorem union_owns_governmental (a : Asset) (hg : a.governmental = true)
    (hx : a ≠ .euroQciTerrestrial) : owner a = .union := by
  cases a <;> simp_all [owner, Asset.governmental]

/-- Art. 6(1): the exception is a governmental asset not owned by the Union. -/
theorem euroQciTerrestrial_exception :
    Asset.euroQciTerrestrial.governmental = true ∧ owner .euroQciTerrestrial = .memberStates :=
  ⟨rfl, rfl⟩

/-- Arts. 5(4) and 17: the commercial infrastructure is entirely financed by the contractors. -/
def financedByContractors (a : Asset) : Bool := !a.governmental

/-- Arts. 6(1), 17 and 19(10): the Union never owns an asset that the contractors finance. -/
theorem union_owns_only_governmental (a : Asset) (h : owner a = .union) :
    financedByContractors a = false := by
  cases a <;> simp_all [owner, Asset.governmental, financedByContractors] <;>
    (rename_i g; cases g <;> simp_all)

/-- Art. 19(10): the designation of a common subsystem decides its owner. -/
theorem commonSubsystem_owner (g : Bool) :
    owner (.commonSubsystem g) = if g then .union else .contractors := by
  cases g <;> rfl

/-- Art. 5(3): where a ground centre of the governmental infrastructure is located. -/
inductive Site where
  | memberState
  | eeaEfta
  | otherThirdCountry
  deriving DecidableEq, Repr

/-- Art. 5(3): the facts relevant to the location of a ground centre. -/
structure Hosting where
  /-- Second subparagraph: a location in a Member State is possible. -/
  possibleInMS : Bool
  /-- Second subparagraph: an administrative hosting agreement with the Member State. -/
  administrativeAgreement : Bool
  /-- Third subparagraph: a hosting agreement concluded under Art. 218 TFEU. -/
  art218Agreement : Bool
  /-- Fourth subparagraph: the centre is a GOVSATCOM Hub. -/
  govsatcomHub : Bool
  deriving Repr

/-- Art. 5(3): whether a location complies (`none` for GOVSATCOM Hubs, located under
    Art. 67(2) of Regulation 2021/696). -/
def locationOk (s : Site) (h : Hosting) : Option Bool :=
  if h.govsatcomHub then none
  else some (match s with
    | .memberState => h.administrativeAgreement
    | .eeaEfta | .otherThirdCountry => !h.possibleInMS && h.art218Agreement)

/-- Art. 5(3): a third-country location is excluded when a Member State location is possible. -/
theorem thirdCountry_only_if_impossible (s : Site) (h : Hosting) (hs : s ≠ .memberState)
    (hhub : h.govsatcomHub = false) (hp : h.possibleInMS = true) : locationOk s h = some false := by
  cases s <;> simp_all [locationOk]

/-- Art. 5(5): whether a launch of governmental space assets complies. -/
def launchAllowed (providerMeetsArt22 fromThirdCountry justifiedExceptional : Bool) : Bool :=
  providerMeetsArt22 && (!fromThirdCountry || justifiedExceptional)

/-- Art. 5(5): a launch from a third country needs justified exceptional circumstances. -/
theorem thirdCountry_launch_exceptional (e : Bool) (h : launchAllowed e true false = true) :
    False := by
  cases e <;> simp [launchAllowed] at h

/-! ## Budget (Arts. 13 and 14) -/

/-- Art. 13: EUR `m` million in euro cents. -/
def eurMillion (m : Nat) : Nat := SpaceProgramme.eurMillion m

/-- Art. 13(1), first subparagraph: EUR 1,65 billion in current prices. -/
def envelope : Nat := eurMillion 1650

/-- Art. 13(1), second subparagraph: the MFF headings. -/
inductive Heading where
  /-- (a) Heading 1, Single Market, Innovation and Digital. -/
  | singleMarket
  /-- (b) Heading 5, Security and Defence. -/
  | securityDefence
  /-- (c) Heading 6, Neighbourhood and the World. -/
  | neighbourhoodWorld
  deriving DecidableEq, Repr

/-- Art. 13(1)(a) to (c): the indicative amount from each heading, in cents. -/
def headingAmount : Heading → Nat
  | .singleMarket => eurMillion 1000
  | .securityDefence => eurMillion 500
  | .neighbourhoodWorld => eurMillion 150

/-- Art. 13(1): the three headings add up to the envelope. -/
theorem headings_sum :
    headingAmount .singleMarket + headingAmount .securityDefence +
      headingAmount .neighbourhoodWorld = envelope := by decide

/-- Art. 13(2): the programmes complementing the Programme. -/
inductive Complement where
  /-- Horizon Europe, Regulation 2021/695 and Decision 2021/764. -/
  | horizonEurope
  /-- The GOVSATCOM component, Regulation 2021/696. -/
  | govsatcom
  /-- NDICI, Regulation 2021/947. -/
  | ndici
  deriving DecidableEq, Repr

/-- Art. 13(2): the maximum indicative amount from each complementing programme, in cents. -/
def complementCap : Complement → Nat
  | .horizonEurope => eurMillion 380
  | .govsatcom => eurMillion 220
  | .ndici => eurMillion 150

/-- Art. 13(2): the complementary amount of EUR 0,75 billion. -/
def complement : Nat := eurMillion 750

/-- Art. 13(2): the three maximum indicative amounts add up to the complement. -/
theorem complement_caps_sum :
    complementCap .horizonEurope + complementCap .govsatcom + complementCap .ndici =
      complement := by decide

/-- Art. 13(2): the total of an actual split of the complement. -/
def complementTotal (f : Complement → Nat) : Nat := f .horizonEurope + f .govsatcom + f .ndici

/-- Art. 13(2): every source stays within its maximum indicative amount. -/
def withinCaps (f : Complement → Nat) : Bool :=
  decide (f .horizonEurope ≤ complementCap .horizonEurope) &&
    decide (f .govsatcom ≤ complementCap .govsatcom) && decide (f .ndici ≤ complementCap .ndici)

/-- Art. 13(2): a split within the caps never exceeds the complement. -/
theorem withinCaps_le (f : Complement → Nat) (h : withinCaps f = true) :
    complementTotal f ≤ complement := by
  simp only [withinCaps, Bool.and_eq_true, decide_eq_true_eq] at h
  have e := complement_caps_sum
  simp only [complementTotal]
  omega

/-- Art. 13(1) and (2): the resources of the Programme, envelope plus complement. -/
def totalResources : Nat := envelope + complement

/-- Art. 13(1) and (2): EUR 2,4 billion in total. -/
theorem totalResources_eq : totalResources = eurMillion 2400 := by decide

/-- Art. 13(1) and (2): the envelope is 68,75 % (6 875 basis points) of the total resources. -/
theorem envelope_share : 10000 * envelope = 6875 * totalResources := by decide

/-- Art. 13(3): kinds of expenditure. -/
inductive Expense where
  /-- Activities to fulfil the objective of Art. 3(1)(a) (governmental services). -/
  | governmentalObjective
  /-- The purchase of Art. 10(2) services under Art. 9(4). -/
  | purchaseOfServices
  /-- Art. 13(3)(a): studies and meetings of experts. -/
  | studies
  /-- Art. 13(3)(b): information and communication. -/
  | communication
  /-- Art. 13(3)(c): IT networks and administrative management measures. -/
  | itNetworks
  /-- Art. 13(3)(d): technical and administrative assistance. -/
  | assistance
  /-- Arts. 5(4) and 17: the commercial infrastructure. -/
  | commercialInfrastructure
  deriving DecidableEq, Repr

/-- Art. 13(3): whether the envelope may cover an expense. -/
def coveredByEnvelope : Expense → Bool
  | .commercialInfrastructure => false
  | _ => true

/-- Arts. 13(3) and 17: the envelope never finances the commercial infrastructure. -/
theorem commercial_not_covered : coveredByEnvelope .commercialInfrastructure = false := rfl

/-- Art. 14: cumulative funding is allowed if the contributions do not cover the same costs and
    together do not exceed the total eligible costs. -/
def cumulativeOk (sameCosts : Bool) (contributions : List Nat) (eligibleCosts : Nat) : Bool :=
  !sameCosts && decide (contributions.sum ≤ eligibleCosts)

/-- Art. 14: contributions covering the same costs are never cumulated. -/
theorem sameCosts_excluded (cs : List Nat) (e : Nat) : cumulativeOk true cs e = false := rfl

/-- Art. 15(1): sources of additional contributions. -/
inductive ContributionSource where
  /-- (a) Union agencies and bodies. -/
  | unionBody
  /-- (b) Member States. -/
  | memberState
  /-- (c) participating third countries. -/
  | thirdCountry
  /-- (d) international organisations. -/
  | internationalOrganisation
  deriving DecidableEq, Repr

/-- Art. 15(1)(b) to (d): contributions "in accordance with relevant agreements". -/
def ContributionSource.needsAgreement : ContributionSource → Bool
  | .unionBody => false
  | _ => true

/-! ## Services (Arts. 4(2), 6(2)(b), 9 and 10) -/

/-- Arts. 10(1), 10(2) and 4(2): the services of the secure connectivity system. -/
inductive Service where
  /-- Art. 10(1)(a): services restricted to government-authorised users on the governmental
      infrastructure. -/
  | restricted
  /-- Art. 10(1)(b): quantum communication services, such as QKD. -/
  | quantum
  /-- Art. 10(2): services to government-authorised users on the commercial infrastructure. -/
  | governmentalOnCommercial
  /-- Arts. 3(1)(b) and 4(2): commercial services. -/
  | commercial
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2): the governmental services. -/
def Service.governmental : Service → Bool
  | .commercial => false
  | _ => true

/-- Art. 10(1): the services referred to in Art. 10(1) (Assumption 1). -/
def Service.art10_1 : Service → Bool
  | .restricted | .quantum => true
  | _ => false

/-- Arts. 5(2) and 10: whether a service runs on the governmental infrastructure. -/
def Service.onGovernmentalInfrastructure : Service → Bool := Service.art10_1

/-- Art. 9(5): the conditions of a pricing policy. -/
structure PricingPolicy where
  /-- Duly justified and strictly necessary to match supply and demand. -/
  strictlyNecessary : Bool
  /-- Consistent with Art. 63(1) of Regulation 2021/696. -/
  consistentWithArt63 : Bool
  /-- No distortion of competition. -/
  noDistortion : Bool
  /-- No shortage of governmental services. -/
  noShortage : Bool
  /-- No overcompensation of the contractors. -/
  noOvercompensation : Bool
  deriving Repr

/-- Art. 9(5): a pricing policy meeting every condition. -/
def PricingPolicy.lawful (p : PricingPolicy) : Bool :=
  p.strictlyNecessary && p.consistentWithArt63 && p.noDistortion && p.noShortage &&
    p.noOvercompensation

/-- Arts. 9(3) to (5) and 10(6): the financial terms of a service. -/
inductive Charge where
  /-- Art. 9(3): free of charge to government-authorised users. -/
  | free
  /-- Art. 9(5): under the pricing policy. -/
  | pricingPolicy
  /-- Art. 9(4): purchased by the Commission at market conditions. -/
  | purchasedByCommission
  /-- Art. 10(6): terms set in the contracts. -/
  | contractTerms
  deriving DecidableEq, Repr

/-- Arts. 9(3) to (5) and 10(6): the financial terms of a service, given the pricing policy
    adopted, if any (Assumptions 1 and 2). -/
def charge (s : Service) (p : Option PricingPolicy) : Charge :=
  match s with
  | .restricted | .quantum =>
    match p with
    | some q => if q.lawful then .pricingPolicy else .free
    | none => .free
  | .governmentalOnCommercial => .purchasedByCommission
  | .commercial => .contractTerms

/-- Art. 9(3): without a pricing policy, the Art. 10(1) services are free of charge. -/
theorem free_without_policy (s : Service) (h : s.art10_1 = true) : charge s none = .free := by
  cases s <;> simp_all [Service.art10_1, charge]

/-- Art. 9(5): the derogation only operates for a pricing policy meeting all its conditions. -/
theorem unlawful_policy_free (s : Service) (h : s.art10_1 = true) (p : PricingPolicy)
    (hp : p.lawful = false) : charge s (some p) = .free := by
  cases s <;> simp_all [Service.art10_1, charge]

/-- Art. 6(2)(b): the Union's right to prioritise governmental over commercial services. -/
def prioritised (first second : Service) : Bool := first.governmental && !second.governmental

/-- Art. 6(2)(b): a commercial service is never prioritised over a governmental one. -/
theorem commercial_never_first (s : Service) : prioritised .commercial s = false := rfl

/-! ## Participants and users (Arts. 11 and 12) -/

/-- Art. 11(1) to (3): prospective Programme participants. -/
inductive Participant where
  | memberState
  | council
  | commission
  | eeas
  /-- Art. 11(2): Union agencies and bodies. -/
  | unionBody
  /-- Art. 11(3): a third country. -/
  | thirdCountry (k : CountryKind)
  /-- Art. 11(3): an international organisation. -/
  | internationalOrganisation
  deriving Repr

/-- Art. 11(1) to (3): the facts deciding participation. -/
structure ParticipantFacts where
  /-- Art. 11(1): authorises users or provides capacities, sites or facilities. -/
  authorisesOrProvides : Bool
  /-- Art. 11(2): participation is necessary to fulfil the body's tasks. -/
  necessaryForTasks : Bool
  /-- Art. 11(2): administrative arrangement with the supervising institution. -/
  administrativeArrangement : Bool
  /-- Art. 11(3): participation under Art. 39. -/
  art39 : Bool
  deriving Repr

/-- Art. 11(1) to (3): whether an entity is a Programme participant. -/
def isParticipant : Participant → ParticipantFacts → Bool
  | .memberState, f | .council, f | .commission, f | .eeas, f => f.authorisesOrProvides
  | .unionBody, f => f.necessaryForTasks && f.administrativeArrangement
  | .thirdCountry _, f | .internationalOrganisation, f => f.art39

/-- Art. 11(4): the facts on the competent secure connectivity authority. -/
structure AuthorityFacts where
  /-- First subparagraph: a competent secure connectivity authority is designated. -/
  designated : Bool
  /-- Second subparagraph, (a): GOVSATCOM participant under Art. 68 of Regulation 2021/696. -/
  govsatcomParticipant : Bool
  /-- Second subparagraph, (b): competent authority under Art. 68(4) of that Regulation. -/
  designatedUnderArt68 : Bool
  deriving Repr

/-- Art. 11(4): the designation requirement is met, actually or by deemed compliance. -/
def authorityRequirementMet (a : AuthorityFacts) : Bool :=
  a.designated || (a.govsatcomParticipant && a.designatedUnderArt68)

/-- Art. 11(4), second subparagraph: both criteria are needed for deemed compliance. -/
theorem deemed_needs_both (a : AuthorityFacts) (hd : a.designated = false)
    (h68 : a.designatedUnderArt68 = false) : authorityRequirementMet a = false := by
  simp [authorityRequirementMet, hd, h68]

/-- Art. 12(1): kinds of prospective users. -/
inductive UserKind where
  /-- (a) a Union or Member State public authority. -/
  | publicAuthority
  /-- (a) a body entrusted with the exercise of public authority. -/
  | entrustedBody
  /-- (b) a natural or legal person; `onBehalfAndUnderControl` of an entity under (a). -/
  | person (onBehalfAndUnderControl : Bool)
  deriving DecidableEq, Repr

/-- Art. 12(1): whether an entity may be authorised as a user. -/
def UserKind.eligible : UserKind → Bool
  | .publicAuthority | .entrustedBody => true
  | .person c => c

/-- Art. 12(1) and (2): an authorised user of governmental services. -/
def authorisedUser (k : UserKind) (authorisedByParticipant compliesSecurity : Bool) : Bool :=
  k.eligible && authorisedByParticipant && compliesSecurity

/-- Art. 12(1)(b): a person acting on its own account is never a user. -/
theorem private_person_excluded (a c : Bool) : authorisedUser (.person false) a c = false := rfl

/-! ## Third countries and international organisations (Arts. 23, 39 and 40) -/

/-- Art. 39: the arrangements of a third country or international organisation. -/
structure Arrangements where
  /-- Art. 39(1) and (2): the specific agreement under Art. 218 TFEU, if any; its content is
      checked against Art. 39(3)(a) to (d) (the four CERV conditions). -/
  specificAgreement : Option Agreement
  /-- Art. 39(1)(a) and (b): the framework agreements, Association Council decisions or similar
      agreements and their specific conditions. -/
  frameworkTerms : Bool
  /-- Art. 39(4): the additional security requirements, if any, are met. -/
  additionalRequirements : Bool
  deriving Repr

/-- Art. 39(3): a specific agreement exists and has the required content. -/
def Arrangements.agreementOk (r : Arrangements) : Bool :=
  match r.specificAgreement with
  | some a => a.valid
  | none => false

/-- Art. 39(1), (3) and (4): whether a third country participates (Assumption 4). -/
def participates (k : CountryKind) (r : Arrangements) : Bool :=
  match k with
  | .memberState => false
  | .eeaEfta | .other => r.agreementOk && r.additionalRequirements
  | .candidate | .neighbourhood => r.agreementOk && r.frameworkTerms && r.additionalRequirements

/-- Art. 39(2) to (4): whether an international organisation participates. -/
def organisationParticipates (r : Arrangements) : Bool :=
  r.agreementOk && r.additionalRequirements

/-- Art. 39(1) and (2): no third country participates without a specific agreement. -/
theorem no_agreement_no_participation (k : CountryKind) (r : Arrangements)
    (h : r.specificAgreement = none) : participates k r = false := by
  cases k <;> simp [participates, Arrangements.agreementOk, h]

/-- Art. 39(3)(c): an agreement conferring decision-making power never admits a third country. -/
theorem decisionPower_excludes (k : CountryKind) (r : Arrangements) (a : Agreement)
    (ha : r.specificAgreement = some a) (hd : a.noDecisionPower = false) :
    participates k r = false := by
  cases k <;> simp [participates, Arrangements.agreementOk, ha, Agreement.valid, hd]

/-- Art. 23: the rights a participating third country grants. -/
structure FinancialControlRights where
  authorisingOfficer : Bool
  olaf : Bool
  courtOfAuditors : Bool
  deriving Repr

/-- Art. 23: all three bodies can exercise their competences. -/
def FinancialControlRights.complete (r : FinancialControlRights) : Bool :=
  r.authorisingOfficer && r.olaf && r.courtOfAuditors

/-- Art. 40: access to governmental services needs an Art. 218 TFEU agreement and compliance
    with Art. 43(1) of Regulation 2021/696, the rule for GOVSATCOM (Art. 8(2) of that
    Regulation). -/
def serviceAccess (agreement compliesArt43 : Bool) : Bool :=
  SpaceProgramme.govsatcomAccess agreement compliesArt43

/-- Art. 40: the access rule is the GOVSATCOM rule. -/
theorem serviceAccess_eq_govsatcom (a c : Bool) :
    serviceAccess a c = SpaceProgramme.govsatcomAccess a c := rfl

/-- Arts. 39 and 40: access to the services does not require participation in the Programme. -/
theorem access_without_participation :
    serviceAccess true true = true ∧
      participates .other ⟨none, false, true⟩ = false := by decide

/-! ## Security eligibility (Arts. 19(9), 22) -/

/-- Art. 22: the eligibility and participation conditions are those of Art. 24 of Regulation
    2021/696; `applied` records that they are necessary and appropriate for the award. -/
def securityEligible (applied : Bool) (e : SpaceProgramme.LegalEntity)
    (wab : Option SpaceProgramme.WaiverAB) (wc : Option SpaceProgramme.GuaranteesC) : Bool :=
  SpaceProgramme.securityEligible applied e wab wc

/-- Art. 19(9): the state of a contractor at a point in the life of the contract. -/
structure Snapshot where
  entity : SpaceProgramme.LegalEntity
  waiverAB : Option SpaceProgramme.WaiverAB
  guarantees : Option SpaceProgramme.GuaranteesC
  deriving Repr

/-- Art. 19(9), last sentence: the Art. 22 conditions are met throughout the contract. -/
def eligibleThroughout (applied : Bool) (l : List Snapshot) : Bool :=
  l.all (fun s => securityEligible applied s.entity s.waiverAB s.guarantees)

/-- Art. 19(9): one failing point in the contract's duration is enough to breach it. -/
theorem eligibleThroughout_fails (applied : Bool) (l : List Snapshot) (s : Snapshot)
    (hs : s ∈ l) (h : securityEligible applied s.entity s.waiverAB s.guarantees = false) :
    eligibleThroughout applied l = false := by
  rw [← Bool.not_eq_true, eligibleThroughout, List.all_eq_true]
  intro hall
  have := hall s hs
  simp_all

/-! ## Subcontracting (Art. 21) -/

/-- Art. 21(2): the contract value above which the 30 % rule applies, in cents. -/
def subcontractingThreshold : Nat := eurMillion 10

/-- Art. 21(2): the rule applies to contracts above EUR 10 million. -/
def thirtyPercentApplies (value : Nat) : Bool := decide (subcontractingThreshold < value)

/-- Art. 21(2): at least 30 % of the value is subcontracted outside the prime tenderer's group. -/
def meetsThirtyPercent (value subcontracted : Nat) : Bool :=
  decide (30 * value ≤ 100 * subcontracted)

/-- Art. 21(2) and (3): compliance, counting a reasoned deviation (Assumption 3). -/
def subcontractingCompliant (value subcontracted : Nat) (reasonsGiven : Bool) : Bool :=
  !thirtyPercentApplies value || meetsThirtyPercent value subcontracted || reasonsGiven

/-- Art. 21(2): the minimum amount to subcontract, rounded up to the cent. -/
def minimumSubcontract (value : Nat) : Nat := (30 * value + 99) / 100

/-- Art. 21(2): the 30 % rule is met exactly from the minimum amount. -/
theorem meets_iff_minimum (v s : Nat) : meetsThirtyPercent v s = true ↔ minimumSubcontract v ≤ s := by
  simp only [meetsThirtyPercent, minimumSubcontract, decide_eq_true_eq]
  omega

/-- Art. 21(2): subcontracting more never breaks compliance. -/
theorem subcontracting_mono (v s t : Nat) (r : Bool) (hst : s ≤ t)
    (h : subcontractingCompliant v s r = true) : subcontractingCompliant v t r = true := by
  simp only [subcontractingCompliant, meetsThirtyPercent, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq] at h ⊢
  rcases h with (h | h) | h
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr (by omega))
  · exact Or.inr h

/-- Art. 21(2): a contract of exactly EUR 10 million is not above the threshold. -/
theorem threshold_exclusive : thirtyPercentApplies (eurMillion 10) = false := by decide

/-- Art. 21(2) and (3): above the threshold, without reasons, less than 30 % is a breach. -/
theorem below_thirty_breach (v s : Nat) (hv : subcontractingThreshold < v) (hs : 100 * s < 30 * v) :
    subcontractingCompliant v s false = false := by
  simp only [subcontractingCompliant, thirtyPercentApplies, meetsThirtyPercent, Bool.or_false]
  simp only [decide_eq_true hv, Bool.not_true, Bool.false_or, decide_eq_false_iff_not]
  omega

/-! ## Governance (Arts. 26 to 28 and 32) -/

/-- Arts. 26 to 28 and 32: the entities implementing the Programme. -/
inductive Entity where
  | commission
  /-- The European Union Agency for the Space Programme (EUSPA). -/
  | agency
  /-- The Security Accreditation Board within the Agency (Art. 32). -/
  | securityAccreditationBoard
  | esa
  | contractors
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 26 to 28: tasks under the Programme. -/
inductive Task where
  /-- Art. 26(1): overall responsibility, including security. -/
  | overallResponsibility
  /-- Art. 26(3): procuring, awarding and signing the Art. 19 contracts. -/
  | procureAwardSign
  /-- Arts. 27(1) and 32: security accreditation. -/
  | securityAccreditation
  /-- Art. 27(2)(a): operational management of the governmental infrastructure. -/
  | operationalManagement
  /-- Art. 27(2)(b): operational security. -/
  | operationalSecurity
  /-- Art. 27(2)(c): provision of the governmental services, through the GOVSATCOM Hub. -/
  | serviceProvision
  /-- Art. 27(2)(d): management of the Art. 19 contracts after award and signature. -/
  | contractManagement
  /-- Art. 27(2)(e): coordination of user-related aspects. -/
  | userCoordination
  /-- Art. 27(2)(f): user uptake. -/
  | userUptake
  /-- Art. 28(1)(a): supervision of development, validation and deployment. -/
  | supervision
  /-- Art. 28(1)(b): expertise to the Commission. -/
  | expertise
  /-- Art. 28(1)(c): support for the evaluation of contracts. -/
  | contractEvaluation
  /-- Art. 28(1)(d): the space and related ground segment of EuroQCI. -/
  | euroQciSpaceSegment
  /-- Art. 4(2): provision of commercial services. -/
  | commercialServices
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 26 to 28: the entity to which the Regulation allocates a task. -/
def Task.allocatedTo : Task → Entity
  | .overallResponsibility | .procureAwardSign => .commission
  | .securityAccreditation => .securityAccreditationBoard
  | .operationalManagement | .operationalSecurity | .serviceProvision | .contractManagement
  | .userCoordination | .userUptake => .agency
  | .supervision | .expertise | .contractEvaluation | .euroQciSpaceSegment => .esa
  | .commercialServices => .contractors

/-- Art. 27(1): the Agency's own task, which needs no entrustment. -/
def Task.ownTask : Task → Bool
  | .securityAccreditation => true
  | _ => false

/-- Arts. 27(2) and 28(1): the conditions for entrusting tasks. -/
structure Readiness where
  /-- Art. 27(2): operational readiness of the Agency, in particular human resources. -/
  agencyReady : Bool
  /-- Art. 28(1): the interest of the Union is protected. -/
  unionInterestProtected : Bool
  deriving Repr

/-- Arts. 26 to 28: who performs a task, given the entrustment conditions (Assumption 5). -/
def performer (t : Task) (r : Readiness) : Entity :=
  match t.allocatedTo with
  | .agency => if r.agencyReady then .agency else .commission
  | .esa => if r.unionInterestProtected then .esa else .commission
  | e => e

/-- Arts. 27(1) and 32: security accreditation stays with the Board whatever the readiness. -/
theorem accreditation_always_sab (r : Readiness) :
    performer .securityAccreditation r = .securityAccreditationBoard := rfl

/-- Art. 26(3): the Commission always signs the contracts, which the Agency then manages
    (Art. 27(2)(d)). -/
theorem sign_then_manage (r : Readiness) (h : r.agencyReady = true) :
    performer .procureAwardSign r = .commission ∧ performer .contractManagement r = .agency := by
  simp [performer, Task.allocatedTo, h]

/-- Arts. 26(1) and 27(2): while the Agency is not ready, its entrusted tasks stay with the
    Commission. -/
theorem not_ready_commission (t : Task) (r : Readiness) (ht : t.allocatedTo = .agency)
    (h : r.agencyReady = false) : performer t r = .commission := by
  simp [performer, ht, h]

/-- Art. 32: the Security Accreditation Board is the accreditation authority. -/
def accreditationAuthority : Entity := Task.allocatedTo .securityAccreditation

/-- Art. 35: the Board's voting rules are those of Art. 40 of Regulation 2021/696. -/
def sabDecisionAdopted (consensus : Bool) (b : Ballot) : Bool :=
  SpaceProgramme.sabDecisionAdopted consensus b

/-! ## Implementing acts and committee (Art. 47) -/

/-- Arts. 5(3), 9, 10, 25(8), 26(4), 30(3), 39(4) and 41(1): the implementing acts provided for
    by the Regulation. -/
inductive ImplementingAct where
  /-- Art. 5(3): location of the ground centres. -/
  | groundCentres
  /-- Art. 9(2): detailed rules on governmental services. -/
  | serviceRules
  /-- Art. 9(5): pricing policy. -/
  | pricingPolicy
  /-- Art. 10(4): service portfolio. -/
  | servicePortfolio
  /-- Art. 10(5): operational requirements. -/
  | operationalRequirements
  /-- Art. 25(8): contribution decisions for Member State organisations. -/
  | memberStateContribution
  /-- Art. 26(4): contribution decisions for the Agency and ESA. -/
  | entrustedContribution
  /-- Art. 30(3): general security requirements. -/
  | securityRequirements
  /-- Art. 39(4): additional requirements for third countries. -/
  | thirdCountryRequirements
  /-- Art. 41(1): work programmes. -/
  | workProgramme
  deriving DecidableEq, Repr

/-- Art. 47(2) and (3): the comitology procedures. -/
inductive Procedure where
  | advisory
  | examination
  deriving DecidableEq, Repr

/-- Arts. 25(8) and 26(4): advisory procedure; every other act: examination procedure. -/
def ImplementingAct.procedure : ImplementingAct → Procedure
  | .memberStateContribution | .entrustedContribution => .advisory
  | _ => .examination

/-- Art. 47(1): the configuration of the Programme committee. -/
inductive Configuration where
  /-- First subparagraph: GOVSATCOM configuration. -/
  | govsatcom
  /-- Second subparagraph: security configuration. -/
  | security
  /-- Third subparagraph: GOVSATCOM configuration with the security configuration duly
      involved. -/
  | govsatcomWithSecurity
  deriving DecidableEq, Repr

/-- Art. 47(1): the configuration for each implementing act. -/
def ImplementingAct.configuration : ImplementingAct → Configuration
  | .groundCentres | .securityRequirements => .security
  | .serviceRules | .servicePortfolio => .govsatcomWithSecurity
  | _ => .govsatcom

/-- Art. 47(4): the Regulation 182/2011 context; no opinion bars the general security
    requirements. -/
def ImplementingAct.context (a : ImplementingAct) :
    EuLaw.Institutions.Comitology.Context :=
  { noOpinionBars := a == .securityRequirements }

/-- Art. 47(2) to (4): what the Commission may do after the committee vote. -/
def outcome (a : ImplementingAct) (b : Ballot) : EuLaw.Institutions.Comitology.Outcome :=
  match a.procedure with
  | .advisory => EuLaw.Institutions.Comitology.advisoryOutcome b
  | .examination => EuLaw.Institutions.Comitology.examinationOutcome a.context b

/-- Art. 47(4): without an opinion, the general security requirements are not adopted. -/
theorem securityRequirements_noOpinion (b : Ballot)
    (h : EuLaw.Institutions.Comitology.examinationOpinion true b = .noOpinion) :
    outcome .securityRequirements b = .cannotAdopt := by
  simp [outcome, ImplementingAct.procedure, EuLaw.Institutions.Comitology.examinationOutcome,
    ImplementingAct.context, h, EuLaw.Institutions.Comitology.NoOpinionBarred]

/-! ## Evaluation and delegated acts (Arts. 42, 45 and 49) -/

/-- Art. 42(2): the `n`-th yearly information (from 0), by 21 March 2024 and every year. -/
def annualInformationDue (n : Nat) : Date := ⟨2024 + n, 3, 21⟩

/-- Art. 42(3): the evaluation of the implementation, by 30 June 2026. -/
def evaluationDue : Date := ⟨2026, 6, 30⟩

/-- Art. 42(3): the evaluation falls within the budget period. -/
theorem evaluation_in_period : inPeriod evaluationDue = true := by decide

/-- Art. 42(7): day number of the end of the period for the `n`-th market report (from 0) of
    the Agency, two years after full operational capability and every two years thereafter,
    computed under Art. 3 of Regulation 1182/71 with the public holidays `hol` (Assumption 9). -/
def marketReportDue (hol : List Date) (foc : Date) (n : Nat) : Nat :=
  Reg1182_71.periodEnd hol foc (.years (2 * (n + 1)))

/-- Art. 42(7): no market report is due before full operational capability. -/
theorem foc_le_marketReport (hol : List Date) {foc : Date} (hf : foc.Valid) (n : Nat) :
    foc.toDays ≤ marketReportDue hol foc n := by
  have h1 := Date.toDays_le_addMonths hf (12 * (2 * (n + 1)))
  have h2 := Reg1182_71.lastDay_le_periodEnd hol foc (.years (2 * (n + 1)))
  simp only [Reg1182_71.Period.lastDay] at h2
  unfold marketReportDue
  omega

/-- Art. 45(2): the delegation ends on 31 December 2028. -/
def delegationEnd : Date := ⟨2028, 12, 31⟩

/-- Art. 45(2): whether the Commission holds the power on a date (Assumption 6). -/
def delegationActive (d : Date) : Bool := decide (entryIntoForce ≤ d) && decide (d ≤ delegationEnd)

/-- Art. 45(6): the length in months of the objection period, two months, extended by two
    months at the initiative of the European Parliament or of the Council. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 45(6): day number of the end of the objection period, under Art. 3 of Regulation
    1182/71 with the public holidays `hol` (Assumption 9). -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  Reg1182_71.periodEnd hol notified (.months (objectionMonths extended))

/-- Art. 45(6): the objection period never ends before notification. -/
theorem notified_le_objectionEnd (hol : List Date) {d : Date} (hd : d.Valid) (e : Bool) :
    d.toDays ≤ objectionPeriodEnd hol d e := by
  have h1 := Date.toDays_le_addMonths hd (objectionMonths e)
  have h2 := Reg1182_71.lastDay_le_periodEnd hol d (.months (objectionMonths e))
  simp only [Reg1182_71.Period.lastDay] at h2
  unfold objectionPeriodEnd
  omega

/-- Art. 49: purposes for which appropriations may be entered beyond 2027. -/
inductive PostPurpose where
  /-- Expenses necessary to fulfil the Art. 3 objectives. -/
  | objectives
  /-- Management of actions not completed by the end of the Programme. -/
  | unfinishedActions
  /-- Critical operational activities and services provision. -/
  | criticalOperations
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 49: whether appropriations beyond 2027 may cover a purpose. -/
def beyond2027Allowed : PostPurpose → Bool
  | .other => false
  | _ => true

/-- Art. 49: critical operations may be funded after 2027, beyond the budget period. -/
theorem criticalOperations_after_period :
    beyond2027Allowed .criticalOperations = true ∧ inPeriod ⟨2028, 1, 1⟩ = false := by decide

/-! ## Environmental and space sustainability (Art. 8) -/

/-- Art. 8(1)(a) to (e) and 8(2): the provisions the Art. 19 contracts must include. -/
structure SustainabilityClauses where
  /-- (a) minimisation of greenhouse gas emissions. -/
  emissions : Bool
  /-- (b) offset scheme for remaining emissions. -/
  offset : Bool
  /-- (c) reduction of radiation pollution hampering astronomical observation. -/
  radiation : Bool
  /-- (d) collision-avoidance technologies. -/
  collisionAvoidance : Bool
  /-- (e) space debris mitigation plan before deployment. -/
  debrisPlan : Bool
  /-- Art. 8(2): ephemeris data and planned manoeuvres for SST. -/
  sstData : Bool
  deriving Repr

/-- Art. 8(1) and (2): all the provisions are included. -/
def SustainabilityClauses.complete (c : SustainabilityClauses) : Bool :=
  c.emissions && c.offset && c.radiation && c.collisionAvoidance && c.debrisPlan && c.sstData

/-! ## Non-vacuity -/

/-- Arts. 11, 12 and 39: a participating EEA-EFTA state whose authority authorises a user. -/
theorem nonVacuity :
    participates .eeaEfta ⟨some ⟨true, true, true, true⟩, false, true⟩ = true ∧
      isParticipant (.thirdCountry .eeaEfta) ⟨false, false, false, true⟩ = true ∧
      authorisedUser .publicAuthority true true = true := by decide

end EuLaw.Programmes.IRIS
