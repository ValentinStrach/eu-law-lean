import EuLawLean.Time.Calendar

/-!
# Surveillance of the external sea borders: Regulation (EU) No 656/2014

Source: Regulation (EU) No 656/2014 of the European Parliament and of the Council of 15 May 2014
establishing rules for the surveillance of the external sea borders in the context of
operational cooperation coordinated by the European Agency for the Management of Operational
Cooperation at the External Borders of the Member States of the European Union, OJ L 189,
27.6.2014, p. 93, ELI <http://data.europa.eu/eli/reg/2014/656/oj>, original text 32014R0656
(never consolidated), retrieved from CELLAR.

The Regulation coordinates sea operations of the Agency (Frontex) and fixes the rules on
detection, interception, search and rescue, and disembarkation, with the principle of
non-refoulement as a condition of any handover to a third country.

Checked figures and rules:
* Art. 1: scope, border surveillance at the external sea borders in operations coordinated by
  the Agency.
* Art. 2(12): place of safety: a location where rescue operations terminate, the survivors'
  safety of life is not threatened, basic human needs can be met, transportation can be
  arranged, and fundamental rights are protected in compliance with non-refoulement.
* Art. 4(1) and (2): no disembarkation, entry, conduct or handover to a country where there is a
  serious risk of the death penalty, torture, persecution, inhuman or degrading treatment, or
  of an expulsion contrary to non-refoulement; no handover where the Member States are aware or
  ought to be aware of such practices.
* Art. 4(3): before disembarkation in a third country, identify the persons, assess their
  circumstances, inform them, and let them express reasons against disembarkation.
* Art. 4(4): special needs of children, unaccompanied minors, trafficking victims, urgent
  medical cases, disabled persons, persons in need of international protection and other
  vulnerable persons.
* Art. 4(5): exchange of personal data with third countries prohibited where there is a serious
  risk of contravention of non-refoulement.
* Art. 10(1): disembarkation in the coastal Member State after interception in the territorial
  sea or contiguous zone; on the high seas, in the third country of assumed departure if
  possible, otherwise in the host Member State; in search and rescue, at the place of safety
  designated by the Rescue Coordination Centre, or in the host Member State where the unit
  cannot be released.
* Art. 13: Agency report by 18 July 2015 and every year.
* Art. 15: entry into force on the twentieth day following publication (OJ, 27 June 2014, so
  17 July 2014).

Assumptions:
* The facts relevant to the risks and procedural steps are Boolean inputs.
* The interception location is one of the four situations of Art. 10.

* Arts. 3, 5 to 9, 11, 12: safety at sea, detection reports, two-tier interception measures by
  zone with authorisation, evidence, proportionality and the contiguous-zone necessity test,
  stateless vessels, the uncertainty, alert and distress phases and the RCC to contact, the
  amendment of Regulation 2007/2004 and the solidarity requests.

Assumptions (interception): the authorising State and the evidence are Boolean inputs.
-/

namespace EuLaw.Migration.SeaBorders

open EuLaw.Time

/-! ## Scope and place of safety (Arts. 1 and 2) -/

/-- Art. 1: a sea operation at the external sea border coordinated by the Agency. -/
def inScope (externalSeaBorder agencyCoordinated : Bool) : Bool :=
  externalSeaBorder && agencyCoordinated

/-- Art. 1: an operation not coordinated by the Agency is outside the Regulation. -/
theorem not_agency_out (b : Bool) : inScope b false = false := by
  cases b <;> rfl

/-- Art. 2(12): the elements of a place of safety. -/
structure PlaceOfSafety where
  /-- The survivors' safety of life is not threatened. -/
  safetyOfLife : Bool
  /-- Basic human needs can be met. -/
  basicNeeds : Bool
  /-- Transportation to the next destination can be arranged. -/
  transportArrangements : Bool
  /-- Fundamental rights are protected, in compliance with non-refoulement. -/
  nonRefoulement : Bool
  deriving DecidableEq, Repr

/-- Art. 2(12): a place of safety needs all four elements. -/
def isPlaceOfSafety (p : PlaceOfSafety) : Bool :=
  p.safetyOfLife && p.basicNeeds && p.transportArrangements && p.nonRefoulement

/-- Art. 2(12): a place without non-refoulement is not a place of safety. -/
theorem not_safe_without_nonRefoulement (p : PlaceOfSafety) (h : p.nonRefoulement = false) :
    isPlaceOfSafety p = false := by
  simp [isPlaceOfSafety, h]

/-! ## Protection and non-refoulement (Art. 4) -/

/-- Art. 4: the facts of a planned disembarkation in a third country. -/
structure ProtectionCase where
  /-- Serious risk of the death penalty, torture, persecution or inhuman treatment. -/
  seriousRisk : Bool
  /-- The Member States are aware or ought to be aware of such practices. -/
  awareOfPractices : Bool
  /-- The persons have been identified. -/
  identified : Bool
  /-- Their personal circumstances have been assessed. -/
  circumstancesAssessed : Bool
  /-- They have been informed of the destination in an understandable way. -/
  informed : Bool
  /-- They had an opportunity to express reasons against disembarkation. -/
  opportunityExpressed : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1) to (3): disembarkation in a third country requires no serious risk, no known
    practices, and the procedural steps. -/
def mayDisembarkThirdCountry (c : ProtectionCase) : Bool :=
  !c.seriousRisk && !c.awareOfPractices && c.identified && c.circumstancesAssessed &&
    c.informed && c.opportunityExpressed

/-- Art. 4(1): a serious risk bars disembarkation. -/
theorem serious_risk_bars (c : ProtectionCase) (h : c.seriousRisk = true) :
    mayDisembarkThirdCountry c = false := by
  simp [mayDisembarkThirdCountry, h]

/-- Art. 4(2): known practices of the third country bar disembarkation. -/
theorem known_practices_bar (c : ProtectionCase) (h : c.awareOfPractices = true) :
    mayDisembarkThirdCountry c = false := by
  simp [mayDisembarkThirdCountry, h]

/-- Art. 4(3): without an opportunity to express reasons, no disembarkation. -/
theorem no_expression_bars (c : ProtectionCase) (h : c.opportunityExpressed = false) :
    mayDisembarkThirdCountry c = false := by
  simp [mayDisembarkThirdCountry, h]

/-- Art. 4(4): the persons with special needs. -/
inductive Vulnerability where
  | children
  | unaccompaniedMinors
  | traffickingVictims
  | urgentMedical
  | disabled
  | internationalProtection
  | otherVulnerable
  deriving DecidableEq, Repr

/-- Art. 4(4): the seven groups. -/
def vulnerabilities : List Vulnerability :=
  [.children, .unaccompaniedMinors, .traffickingVictims, .urgentMedical, .disabled,
   .internationalProtection, .otherVulnerable]

/-- Art. 4(4): seven groups. -/
theorem vulnerabilities_length : vulnerabilities.length = 7 := rfl

/-- Art. 4(4): a need is addressed, or the person does not belong to the group. -/
def needAddressed (belongs addressed : Bool) : Bool :=
  !belongs || addressed

/-- Art. 4(4): a special need is never ignored. -/
theorem need_never_ignored : needAddressed true false = false := rfl

/-- Art. 4(5): exchange of personal data with a third country where there is a serious risk of
    contravening non-refoulement is prohibited. -/
def mayExchangePersonalData (seriousRisk : Bool) : Bool :=
  !seriousRisk

/-- Art. 4(5): no exchange where there is a serious risk. -/
theorem no_exchange_if_risk : mayExchangePersonalData true = false := rfl

/-! ## Disembarkation (Art. 10) -/

/-- Art. 10(1): the situations of interception or rescue. -/
inductive Situation where
  /-- Territorial sea (Art. 6). -/
  | territorialSea
  /-- Contiguous zone (Art. 8). -/
  | contiguousZone
  /-- High seas (Art. 7). -/
  | highSeas
  /-- Search and rescue (Art. 9). -/
  | searchAndRescue
  deriving DecidableEq, Repr

/-- Art. 10(1): where disembarkation takes place. -/
inductive Destination where
  /-- In the coastal Member State. -/
  | coastalMemberState
  /-- In the third country from which the vessel is assumed to have departed. -/
  | thirdCountryOfDeparture
  /-- In the host Member State. -/
  | hostMemberState
  /-- At the place of safety designated by the Rescue Coordination Centre. -/
  | placeOfSafety
  /-- Not determined by the Regulation: the unit awaits the Rescue Coordination Centre. -/
  | undetermined
  deriving DecidableEq, Repr

/-- Art. 10(1)(a) to (c): the destination, given the situation, whether disembarkation in the
    third country of departure is possible, whether the Rescue Coordination Centre has
    designated a place of safety and whether the unit can be released. -/
def disembarkation (s : Situation) (thirdCountryPossible rccDesignated releasePossible : Bool) :
    Destination :=
  match s with
  | .territorialSea | .contiguousZone => .coastalMemberState
  | .highSeas => if thirdCountryPossible then .thirdCountryOfDeparture else .hostMemberState
  | .searchAndRescue =>
    if rccDesignated then .placeOfSafety
    else if releasePossible then .undetermined
    else .hostMemberState

/-- Art. 10(1)(a): interception in the territorial sea disembarks in the coastal Member
    State. -/
theorem territorial_disembark (a b c : Bool) :
    disembarkation .territorialSea a b c = .coastalMemberState := rfl

/-- Art. 10(1)(a): interception in the contiguous zone disembarks in the coastal Member
    State. -/
theorem contiguous_disembark (a b c : Bool) :
    disembarkation .contiguousZone a b c = .coastalMemberState := rfl

/-- Art. 10(1)(b): on the high seas, the third country of departure if possible. -/
theorem high_seas_third_country (b c : Bool) :
    disembarkation .highSeas true b c = .thirdCountryOfDeparture := rfl

/-- Art. 10(1)(b): on the high seas, otherwise the host Member State. -/
theorem high_seas_host (b c : Bool) :
    disembarkation .highSeas false b c = .hostMemberState := rfl

/-- Art. 10(1)(c): in search and rescue, the place of safety designated by the Rescue
    Coordination Centre. -/
theorem sar_place_of_safety (a c : Bool) :
    disembarkation .searchAndRescue a true c = .placeOfSafety := rfl

/-- Art. 10(1)(c): in search and rescue, the host Member State only when no place of safety is
    designated and the unit cannot be released. -/
theorem sar_host (a : Bool) :
    disembarkation .searchAndRescue a false false = .hostMemberState := rfl

/-- Art. 10(1)(c): in search and rescue, a releasable unit is not disembarked in the host
    Member State. -/
theorem sar_no_host_if_releasable (a : Bool) :
    disembarkation .searchAndRescue a false true = .undetermined := rfl

/-- Art. 10(1): search and rescue never disembarks in the third country of departure. -/
theorem sar_never_third_country (a b c : Bool) :
    disembarkation .searchAndRescue a b c ≠ .thirdCountryOfDeparture := by
  cases a <;> cases b <;> cases c <;> decide

/-! ## Report and entry into force (Arts. 13 and 15) -/

/-- Art. 13(1): the Agency report by 18 July 2015. -/
def reportDate : Date := ⟨2015, 7, 18⟩

/-- OJ publication on 27 June 2014. -/
def published : Date := ⟨2014, 6, 27⟩

/-- Art. 15: the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 15: 17 July 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 7, 17⟩ := by decide

/-- Art. 13 and 15: the report comes after entry into force. -/
theorem entry_before_report : entryIntoForce < reportDate := by decide

/-- Art. 14: Decision 2010/252/EU ceases to produce effects from entry into force. -/
def oldDecisionApplies (intoForce : Bool) : Bool :=
  !intoForce

/-- Art. 14: after entry into force the old Decision does not apply. -/
theorem old_decision_ends : oldDecisionApplies true = false := rfl

/-! ## Safety at sea (Art. 3) -/

/-- Art. 3: measures ensure the safety of intercepted or rescued persons, participating units and
    third parties. -/
def art3Safe (persons units thirdParties : Bool) : Bool := persons && units && thirdParties

/-! ## Detection (Art. 5) -/

/-- Art. 5: to which national coordination centre the ICC forwards detection information. -/
inductive DetectionCase where
  /-- Art. 5(1): suspect vessel in the operation. -/
  | inOperation
  /-- Art. 5(2): vessel entering a non-participating Member State's waters. -/
  | nonParticipatingWaters
  /-- Art. 5(3): other illegal activity outside the operation's scope. -/
  | otherIllegalActivity
  deriving DecidableEq, Repr

def forwardedTo : DetectionCase → String
  | .inOperation => "National Coordination Centre of the host Member State"
  | _ => "National Coordination Centre of the Member State concerned"

/-! ## Interception (Arts. 6 to 8) -/

/-- The maritime zone of the interception. -/
inductive Zone where
  | territorialSea | highSeas | contiguousZone
  deriving DecidableEq, Repr

/-- Arts. 6(1)-(2) and 7(1)-(2): measures in two tiers. -/
inductive Measure where
  /-- Request for information and documentation (first tier). -/
  | requestInformation
  /-- Stop, board, search and question (first tier). -/
  | stopBoardSearch
  /-- Seize the vessel and apprehend persons (second tier). -/
  | seize
  /-- Order to alter course (second tier). -/
  | alterCourse
  /-- Conduct to a third country (second tier, high seas only). -/
  | conductToThirdCountry
  /-- Conduct to the coastal, host or neighbouring participating Member State (second tier). -/
  | conductToMemberState
  deriving DecidableEq, Repr

def Measure.secondTier : Measure → Bool
  | .requestInformation | .stopBoardSearch => false
  | _ => true

/-- Art. 6(2)(c), 7(2)(c): conduct to a third country is available only on the high seas. -/
def measureExists : Zone → Measure → Bool
  | .highSeas, _ => true
  | _, .conductToThirdCountry => false
  | _, _ => true

theorem no_third_country_from_territorial_sea : measureExists .territorialSea .conductToThirdCountry = false := rfl

/-- Facts of an interception. -/
structure Interception where
  zone : Zone
  /-- Reasonable grounds to suspect the vessel. -/
  reasonableGrounds : Bool
  /-- Evidence confirming the suspicion. -/
  evidenceConfirmed : Bool
  /-- Authorisation of the competent State (coastal State, or flag State on the high seas). -/
  authorised : Bool
  /-- Art. 8(1): the measure is necessary to prevent infringement in the territory or
      territorial sea (contiguous zone only). -/
  necessaryForTerritory : Bool
  /-- Arts. 6(3), 7(3): proportionate and limited to what is necessary. -/
  proportionate : Bool

/-- Arts. 6 to 8: a measure is lawful if it exists in the zone, there are reasonable grounds,
    second-tier measures have confirming evidence, the competent State authorised it, it is
    proportionate and, in the contiguous zone, necessary for the territory. -/
def Interception.lawful (i : Interception) (m : Measure) : Bool :=
  measureExists i.zone m && i.reasonableGrounds && (!m.secondTier || i.evidenceConfirmed) &&
    i.authorised && i.proportionate && (i.zone != .contiguousZone || i.necessaryForTerritory)

theorem seizure_needs_evidence (z : Zone) (g a n p : Bool) :
    (Interception.mk z g false a n p).lawful .seize = false := by
  cases z <;> cases g <;> cases a <;> cases n <;> cases p <;> rfl

theorem high_seas_needs_flag_state (g e n p : Bool) :
    (Interception.mk .highSeas g e false n p).lawful .requestInformation = false := by
  cases g <;> cases e <;> cases n <;> cases p <;> rfl

/-- Art. 7(10): pending flag-State authorisation, only surveillance at a prudent distance,
    except measures to relieve imminent danger to life or under agreements. -/
def pendingAuthorisationAllowed (surveillance imminentDanger agreement : Bool) : Bool :=
  surveillance || imminentDanger || agreement

/-- Art. 7(6): the steps with a foreign or non-participating flag State. -/
def flagStateSteps : List String :=
  ["notify the flag State", "request confirmation of registry",
   "request the flag State to suppress the smuggling", "request authorisation if unwilling or unable"]

/-- Arts. 6(5), 7(11), 8(3): stateless vessels. On the high seas, boarding to verify
    statelessness is allowed on reasonable grounds. -/
def statelessBoardingAllowed (reasonableGrounds : Bool) : Bool := reasonableGrounds

/-- Arts. 7(14), 8(2): unfounded suspicion or no jurisdiction, monitoring continues if a
    reasonable suspicion of circumventing border checks remains. -/
def continueMonitoring (suspicionRemains : Bool) : Bool := suspicionRemains

/-- Art. 7(12): the flag State is promptly informed of the outcome of first-tier measures. -/
def informFlagStateOfOutcome (firstTierTaken : Bool) : Bool := firstTierTaken

/-! ## Search and rescue (Art. 9) -/

/-- Art. 9(2)(c)-(e): phases of an emergency at sea. -/
inductive Phase where
  | none | uncertainty | alert | distress
  deriving DecidableEq, Repr

/-- Art. 9(2)(c)-(e): facts that trigger the phases. -/
structure SarFacts where
  missingOrOverdue : Bool
  missedReport : Bool
  contactFailedAfterUncertainty : Bool
  efficiencyImpairedNotDistress : Bool
  positiveDangerInformation : Bool
  furtherFailureAfterAlert : Bool
  efficiencyImpairedDistressLikely : Bool

/-- Art. 9(2)(c)-(e): the most serious phase the facts establish. -/
def SarFacts.phase (f : SarFacts) : Phase :=
  if f.positiveDangerInformation || f.furtherFailureAfterAlert || f.efficiencyImpairedDistressLikely then .distress
  else if f.contactFailedAfterUncertainty || f.efficiencyImpairedNotDistress then .alert
  else if f.missingOrOverdue || f.missedReport then .uncertainty
  else .none

/-- Art. 9(2)(f): the ten factors transmitted to the Rescue Coordination Centre. -/
def sarFactors : Nat := 10

/-- Art. 9(2)(f)(i): a request for assistance is never the sole factor for distress. -/
def requestAloneDecisive : Bool := false

/-- Art. 9(2)(a), (i): which RCC to contact; if a third-country RCC does not respond, the host
    Member State's RCC, unless another recognised RCC is better placed. -/
def rccToContact (thirdCountryRccResponds anotherBetterPlaced : Bool) : String :=
  if thirdCountryRccResponds then "responsible RCC"
  else if anotherBetterPlaced then "other internationally recognised RCC"
  else "RCC of the host Member State"

/-- Art. 9(1): assistance regardless of nationality, status or circumstances. -/
def mustAssist (inDistress : Bool) (_nationality _status : String) : Bool := inDistress

/-- Art. 9(3): after the SAR situation, the operation resumes in consultation with the ICC. -/
def resumeAfterSar (concluded : Bool) : Bool := concluded

/-! ## Amendment and solidarity (Arts. 11, 12) -/

/-- Art. 11: operational plans under Arts. 3a(1) and 8e(1) of Regulation 2007/2004 follow this
    Regulation. -/
def art11Amends : String := "Regulation (EC) No 2007/2004, Arts. 3a(1)(j) and 8e(1)(j)"

/-- Art. 12: the five solidarity requests and their legal basis. -/
inductive Solidarity where
  | borderGuardTeams | agencyAssistance | isfBordersEmergency | asylumSupportTeam | amifEmergency
  deriving DecidableEq, Repr

def Solidarity.basis : Solidarity → String
  | .borderGuardTeams => "Regulation 2007/2004, Art. 8a"
  | .agencyAssistance => "Regulation 2007/2004, Art. 8"
  | .isfBordersEmergency => "Regulation 515/2014, Art. 14"
  | .asylumSupportTeam => "Regulation 439/2010, Art. 13"
  | .amifEmergency => "Regulation 516/2014, Art. 21"

/-- Art. 12(1)-(2): border pressure opens (a) to (c) of paragraph 1, reception and asylum
    pressure opens paragraph 2. -/
def availableSolidarity (borderPressure asylumPressure : Bool) : List Solidarity :=
  (if borderPressure then [.borderGuardTeams, .agencyAssistance, .isfBordersEmergency] else []) ++
  (if asylumPressure then [.asylumSupportTeam, .amifEmergency] else [])

theorem asylum_only : availableSolidarity false true = [.asylumSupportTeam, .amifEmergency] := rfl

end EuLaw.Migration.SeaBorders
