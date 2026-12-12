import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Inland waterway cabotage under Council Regulation (EEC) No 3921/91

[Regulation of 16 December 1991](https://eur-lex.europa.eu/eli/reg/1991/3921/oj/eng),
OJ L 373, 31.12.1991, pp. 1 to 3, CELEX 31991R3921. The original, checked in English,
French and German on CELLAR on 12 December 2026. No consolidation or later amendment found.

## Dates and interpretation

* The [published text](https://eur-lex.europa.eu/eli/reg/1991/3921/oj/eng/pdf) gives
  1 January 1993 in Art. 1. It has no separate entry-into-force clause. For Art. 5,
  applying the default of [Art. 191 EEC](https://eur-lex.europa.eu/eli/treaty/teec/art_191/sign/eng)
  to publication gives 20 January 1992. [EUR-Lex metadata](https://eur-lex.europa.eu/legal-content/FR/ALL/?uri=CELEX:31991R3921)
  gives 5 January 1994 while referring to the same twenty-day rule. The Commission
  also uses the later date in [C/2026/1656](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:52026XC01656).
  We distinguish the Art. 1 opening from the Art. 5 baseline. Callers choose a chronology.
  Under the catalogue reading the model waits until the recorded entry date for access.
* Arts. 1 and 2. Establishment, domicile, nationality, membership at the relevant time,
  whether authorisation is required, the temporary character of a service and the validity
  of the Rhine document are inputs. State labels identify the jurisdictions concerned.
  The EU instrument is assessed on its own. EEA adaptations and rights under other
  agreements are not inferred. A service outside its scope has no result on those rights.
* Art. 2(1)(b)(ii). We read majority as more than half of the relevant holding or ownership
  units, following the French text. A national derogation concerns this requirement alone.
  Each owner must qualify. For an unregistered vessel the competent owner establishment
  is supplied, including where owners are established in different States.
* Art. 4(c). Both ports must be within the listed area, possibly in different Länder.
  Art. 5 protects the freedom actually attained at entry into force, including against
  a new restriction purporting to rely on Art. 4(a) or (b).
* Art. 7 in the English OJ omits the verb after “in due course”. French “arrêtent” and
  German “erlassen” confirm adoption of the measures, alongside communication.
-/

namespace EuLaw.Transport.InlandCabotage

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-- Arts. 1 and 5. Separate the two readings of the historical dates. -/
inductive Chronology where
  | publication | catalogue
  deriving DecidableEq, Repr

/-- Art. 5. Date at which the attained freedom is assessed under the chosen reading. -/
def baseline : Chronology → Date
  | .publication => EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨1991, 12, 31⟩ none
  | .catalogue => ⟨1994, 1, 5⟩

/-- Art. 1. Explicit opening date for national carriage by a non-resident carrier. -/
def opening : Date := ⟨1993, 1, 1⟩

/-- Arts. 1 and 5. The access test uses the later of opening and the chosen baseline. -/
def accessOpen (reading : Chronology) (day : Date) : Bool :=
  decide (day.Valid ∧ opening ≤ day ∧ baseline reading ≤ day)

/-- Art. 4. The transitional derogations cease on this date. -/
def ordinaryFrom : Date := ⟨1995, 1, 1⟩

/-- Art. 1. A Member State at the relevant time. The historical UK label permits
    an establishment in the UK during the transitional period. -/
inductive State where
  | member (s : MemberState)
  | historicalUK
  deriving DecidableEq, Repr

/-- Art. 1. Each of the two kinds of national inland waterway service. -/
inductive Service where
  | goods | passengers
  deriving DecidableEq, Repr

/-- Art. 1. A proposed domestic inland waterway service in the host State.
    Home entitlements are specific to the type of service being supplied. -/
structure ServiceFacts where
  host : State
  service : Service
  establishment : Option State
  establishedInHost : Bool := false
  lawfullyEstablished : Bool := true
  forHireOrReward : Bool := true
  temporary : Bool := true
  internationalRightRequired : Bool := true
  internationalRights : List Service := []
  deriving Repr

/-- Art. 1. Commission v Luxembourg, C-266/03, para. 48 and Commission v Germany,
    C-433/03, para. 50. Access by carriers established only in third countries is
    outside this Regulation. Establishment in the host State is not a prerequisite. -/
def ServiceFacts.nonResident (f : ServiceFacts) : Bool :=
  f.forHireOrReward && !f.establishedInHost && f.establishment.any (· != f.host)

/-- Art. 1. Home establishment, any applicable international entitlement and
    temporary operation. No new registered office in the host State is required. -/
def ServiceFacts.carrierEligible (f : ServiceFacts) : Bool :=
  f.nonResident && f.lawfullyEstablished && f.temporary &&
    (!f.internationalRightRequired || f.internationalRights.contains f.service)

/-- Art. 2(2). A Member State may exceptionally relax the majority requirement.
    The State must consult the Commission on the determining criteria. -/
structure Derogation where
  exceptionalProvision : Bool := false
  criteriaConsulted : Bool := false
  deriving Repr

/-- Art. 2(1)(a) and (b). Domicile and nationality need not be in the same State.
    The two numbers are the holding of Member State nationals and the total in
    the same units. The final field records satisfaction of the national criteria. -/
inductive Owner where
  | individual (domicile nationality : Option State)
  | entity (registeredOffice : Option State) (memberUnits totalUnits : Nat) (meetsCriteria : Bool)
  deriving Repr

/-- Art. 2(1)-(2). Reject impossible ownership figures even under a derogation. -/
def Owner.qualifies (d : Derogation) : Owner → Bool
  | .individual home citizenship => home.isSome && citizenship.isSome
  | .entity office units total meets =>
    office.isSome && decide (0 < total ∧ units ≤ total) &&
      (decide (total < 2 * units) || (d.exceptionalProvision && d.criteriaConsulted && meets))

/-- Art. 2(1). A nonempty set of qualifying owners is required. -/
def ownershipMet (d : Derogation) (owners : List Owner) : Bool :=
  !owners.isEmpty && owners.all (Owner.qualifies d)

/-- Art. 2(3). A foreign register does not make the vessel unregistered. -/
inductive Register where
  | registered (state : State)
  | foreignRegister
  | unregistered (ownerEstablishment : Option State)
  deriving DecidableEq, Repr

/-- Art. 2(3). Competent State for the ordinary national certificate. -/
def Register.issuer : Register → Option State
  | .registered s => some s
  | .unregistered owner => owner
  | .foreignRegister => none

/-- Art. 2(3). Evidence produced and kept aboard. The Rhine document must certify
    belonging under Regulation 2919/85. A technical certificate alone is insufficient. -/
inductive Document where
  | national (issuer : State)
  | rhineMembership
  | other
  deriving DecidableEq, Repr

/-- Art. 2(3). Both routes require a valid document to be available aboard and produced. -/
structure Proof where
  document : Document
  valid : Bool
  onBoard : Bool
  produced : Bool
  deriving Repr

/-- Art. 2(3). A valid Rhine membership document replaces the national certificate.
    It does not replace the underlying ownership requirements. -/
def evidenceMet (reg : Register) (p : Proof) : Bool :=
  p.valid && p.onBoard && p.produced &&
    match p.document with
    | .national s => reg.issuer == some s
    | .rhineMembership => true
    | .other => false

/-- Art. 3(1)(a)-(e). The host fields. The first includes chartering and operation. -/
inductive Field where
  | ratesAndContracts | technical | navigationAndPolice | navigationTimeAndRest | vat | other
  deriving DecidableEq, Repr

/-- Art. 3(1). EU law prevails where it displaces the host rule. -/
def hostField (field : Field) (displacedByUnionRule : Bool) : Bool :=
  field != .other && !displacedByUnionRule

/-- Art. 3(1)-(2) and the general-interest recital. Findings about a host requirement
    that the authority proposes applying under this article. -/
structure HostRule where
  field : Field
  displacedByUnionRule : Bool := false
  sameConditionsAsNationals : Bool := true
  sameStandardAsInternationalVessels : Bool := true
  restrictsServices : Bool := false
  generalInterest : Bool := false
  protectedAtHome : Bool := false
  lessRestrictiveMeans : Bool := false
  deriving Repr

/-- Art. 3(1)-(2). A technical condition must match the international standard.
    Restrictive rules also face the recital's necessity conditions. -/
def HostRule.applicable (r : HostRule) : Bool :=
  hostField r.field r.displacedByUnionRule && r.sameConditionsAsNationals &&
    (r.field != .technical || r.sameStandardAsInternationalVessels) &&
    (!r.restrictsServices || (r.generalInterest && !r.protectedAtHome && !r.lessRestrictiveMeans))

/-- Art. 3(3). Where practical experience establishes the need for adaptation,
    the Council must act on a Commission proposal by qualified majority. -/
def adaptationDutyMet (needEstablished proposal qualifiedMajority councilAmended : Bool) : Bool :=
  !needEstablished || (proposal && qualifiedMajority && councilAmended)

/-- Art. 4(c). Port locations in the transitional German exclusion. -/
inductive Port where
  | brandenburg | mecklenburgWesternPomerania | saxony | saxonyAnhalt | thuringia | berlin
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 4(c). Both endpoints must be in the specified German area. -/
def excludedRoute (day : Date) (host : State) (origin destination : Port) : Bool :=
  decide (day < ordinaryFrom) && host == .member .germany &&
    origin != .elsewhere && destination != .elsewhere

/-- Art. 4(a)-(b). National options for the direct return after an international
    goods or passenger movement. The previous trips count only this return journey. -/
structure ReturnJourney where
  restrictionExercised : Bool := false
  directReturnAfterInternational : Bool := false
  tripsAlreadyMade : Nat := 0
  deriving Repr

/-- Art. 5. A new restriction may not reduce a Community carrier's actual freedom
    as it stood at the chosen baseline. This check also applies beyond the transition. -/
def standstill (newRestriction cutsAttainedFreedom : Bool) : Bool :=
  !(newRestriction && cutsAttainedFreedom)

/-- Arts. 4(a)-(b) and 5. Only an exercised and standstill-compatible restriction
    can limit the number of trips on direct return. -/
def tripCap (day : Date) (host : State) (exercised respectsStandstill : Bool) : Option Nat :=
  if day < ordinaryFrom && exercised && respectsStandstill then
    match host with
    | .member .france => some 2
    | .member .germany => some 1
    | _ => none
  else none

/-- Arts. 4(a)-(b) and 5. Only the next trip is being assessed. -/
def tripAllowed (day : Date) (host : State) (j : ReturnJourney)
    (respectsStandstill : Bool) : Bool :=
  match tripCap day host j.restrictionExercised respectsStandstill with
  | none => true
  | some cap => j.directReturnAfterInternational && decide (j.tripsAlreadyMade < cap)

/-- Arts. 1, 2 and 4. Distinguish an inapplicable instrument, an unmet condition and
    an entitlement subject to the applicable operating rules under Art. 3. -/
inductive Decision where
  | outside | carrierCondition | ownershipCondition | evidenceMissing | returnLimit | entitled
  deriving DecidableEq, Repr

/-- Arts. 1 to 5. The facts about attained freedom must use the baseline for the
    specified chronology. The operation takes place within the host State by waterway. -/
def assess (reading : Chronology) (day : Date) (f : ServiceFacts) (owners : List Owner)
    (d : Derogation) (reg : Register) (proof : Proof) (origin destination : Port)
    (j : ReturnJourney) (respectsStandstill : Bool) : Decision :=
  if !accessOpen reading day || !f.nonResident || excludedRoute day f.host origin destination then
    .outside
  else if !f.carrierEligible then .carrierCondition
  else if !ownershipMet d owners then .ownershipCondition
  else if !evidenceMet reg proof then .evidenceMissing
  else if !tripAllowed day f.host j respectsStandstill then .returnLimit
  else .entitled

/-- Art. 6. The outcome under this Regulation cannot remove an existing Mannheim
    Convention right. The existence of such a right is a separate finding. -/
def accessPreserved (result : Decision) (mannheimRight : Bool) : Bool :=
  result == .entitled || mannheimRight

/-- Art. 7. A Member State must adopt the necessary measures in due course and
    communicate them to the Commission. Direct applicability does not await either step. -/
def implementationDutyMet (adoptedInDueCourse communicated : Bool) : Bool :=
  adoptedInDueCourse && communicated

/-- Art. 7, final formula. The whole Regulation applies directly from entry into force,
    with the distinct Art. 1 date governing the opening of cabotage. -/
def directlyApplicable (reading : Chronology) (day : Date) : Bool :=
  decide (day.Valid ∧ baseline reading ≤ day)

/-- Art. 2(1)(b)(ii). Exactly half is insufficient without an exceptional provision. -/
theorem half_insufficient (office : State) (units : Nat) (meets : Bool) :
    Owner.qualifies {} (.entity (some office) units (2 * units) meets) = false := by
  simp [Owner.qualifies]

/-- Art. 2(1)(b)(i) and (2). A derogation can never dispense with an EU office. -/
theorem no_office_no_derogation (d : Derogation) (units total : Nat) (meets : Bool) :
    Owner.qualifies d (.entity none units total meets) = false := by
  simp [Owner.qualifies]

/-- Art. 2(3). A Rhine membership document suffices in every registration case. -/
theorem rhine_replaces_national (r : Register) :
    evidenceMet r ⟨.rhineMembership, true, true, true⟩ = true := by
  rfl

/-- Art. 3(2). Unequal treatment is barred in every listed field. -/
theorem equal_treatment_required (r : HostRule) (h : r.sameConditionsAsNationals = false) :
    r.applicable = false := by
  simp [HostRule.applicable, h]

/-- Art. 4. Even an exercised option permits no restriction from 1 January 1995. -/
theorem transition_expired (day : Date) (h : ordinaryFrom ≤ day) (host : State)
    (j : ReturnJourney) (protection : Bool) : tripAllowed day host j protection = true := by
  have stop : ¬ day < ordinaryFrom := Nat.not_lt.mpr h
  simp [tripAllowed, tripCap, stop]

/-- Art. 6. The Mannheim saving holds whatever the result of the cabotage test. -/
theorem mannheim_right_preserved (r : Decision) : accessPreserved r true = true := by
  simp [accessPreserved]

end EuLaw.Transport.InlandCabotage
