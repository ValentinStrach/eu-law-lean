import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.CriminalProcedure.PresumptionOfInnocence
import EuLawLean.CriminalProcedure.Terrorism
import EuLawLean.GDPR.Breach

/-!
# Directive 2013/40/EU on attacks against information systems

Source: Directive 2013/40/EU of the European Parliament and of the Council of 12 August 2013 on
attacks against information systems and replacing Council Framework Decision 2005/222/JHA,
OJ L 218, 14.8.2013, p. 8, ELI <http://data.europa.eu/eli/dir/2013/40/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32013L0040>).

## Version used and amendments checked

Version used: the original text `32013L0040`. CELLAR records no amending act, no corrigendum and
no judgment of the Court of Justice linked to the Directive, so the original text is the text in
force on 11 December 2026. Pending proposals were not checked against their text; none is
modelled.

Denmark is not bound (recital 32, Protocol No 22). The United Kingdom and Ireland opted in
(recital 31, Protocol No 21), so Ireland is bound, which differs from Directive 2016/343; the
United Kingdom is no longer a Member State and is not modelled. The `State` type of
`PresumptionOfInnocence` is reused. From `Terrorism` (Directive 2017/541) the types `Entity`
(same definition of legal person, Art. 2(c) here), `LeadingBasis` (Art. 10(1)(a) to (c) here) and
`Sanction` (the five optional sanctions of Art. 11(1)(a) to (e) here, identical to Art. 18 there)
are reused. The eight-hour period of Art. 13(1) reuses `GDPR.Breach.hourPeriodEnd`, which applies
Art. 3(1) and (2)(a) of Regulation 1182/71.

## Checked figures and rules

* Art. 1: minimum rules on offences and sanctions; Member States may go further.
* Art. 2: (a) information system: a device or group of inter-connected or related devices, one or
  more of which automatically processes computer data pursuant to a programme, with the data used
  for their operation, use, protection and maintenance; (b) computer data, programmes included;
  (c) legal person, States, public bodies exercising State authority and public international
  organisations excluded; (d) without right: not authorised by the owner or another right holder,
  or not permitted under national law.
* Art. 3: intentional access without right to the whole or any part of an information system, by
  infringing a security measure, at least for cases which are not minor.
* Art. 4: seriously hindering or interrupting the functioning of an information system by eight
  means (inputting, transmitting, damaging, deleting, deteriorating, altering, suppressing data,
  rendering data inaccessible), intentionally and without right, at least for non-minor cases.
* Art. 5: deleting, damaging, deteriorating, altering, suppressing data on an information system
  or rendering it inaccessible (six acts, not inputting nor transmitting), intentionally and
  without right, at least for non-minor cases.
* Art. 6: interception by technical means of non-public transmissions of computer data,
  electromagnetic emissions carrying such data included, intentionally and without right.
* Art. 7: intentional production, sale, procurement for use, import, distribution or otherwise
  making available of (a) a programme designed or adapted primarily for Arts. 3 to 6 offences or
  (b) a password, access code or similar data, without right and with the intention that it be
  used for an Arts. 3 to 6 offence. Mere possession is not listed.
* Art. 8: incitement and aiding and abetting for Arts. 3 to 7 (8(1)); attempt only for Arts. 4
  and 5 (8(2)).
* Art. 9: effective, proportionate and dissuasive penalties for Arts. 3 to 8 (9(1)); maximum term
  of imprisonment of at least two years for Arts. 3 to 7, at least for non-minor cases (9(2)); at
  least three years for Arts. 4 and 5 committed intentionally where a significant number of
  information systems were affected through a tool of Art. 7 designed or adapted primarily for
  that purpose (9(3)); at least five years for Arts. 4 and 5 committed within a criminal
  organisation (Framework Decision 2008/841/JHA), causing serious damage, or against a critical
  infrastructure information system (9(4)); identity misuse may be an aggravating circumstance
  for Arts. 4 and 5, in accordance with national law, unless covered by another offence (9(5)).
* Art. 10: liability of legal persons for Arts. 3 to 8 offences committed for their benefit by a
  person with a leading position (representation, decisions, control) (10(1)), or made possible
  by lack of supervision or control (10(2)); natural persons remain prosecutable (10(3)).
* Art. 11: fines (criminal or non-criminal) mandatory under 10(1), five optional sanctions
  (11(1)(a) to (e)); sanctions or other measures under 10(2) (11(2)).
* Art. 12: territorial jurisdiction, covering the offender present on the territory and the
  target system on the territory (12(1)(a), 12(2)); nationality, at least with double
  criminality (12(1)(b)); information of the Commission for other extraterritorial jurisdiction,
  including habitual residence and benefit of a legal person established there (12(3)).
* Art. 13: national point of contact and use of the 24/7 network; for urgent requests, an
  indication within eight hours of receipt at least of whether the request will be answered, and
  the form and estimated time of the answer (13(1)); notification of the contact point (13(2));
  reporting channels for Arts. 3 to 6 offences (13(3)).
* Art. 14: statistics on Arts. 3 to 7 offences: number registered, persons prosecuted and
  convicted, transmitted to the Commission.
* Art. 15: Framework Decision 2005/222/JHA replaced for the participating Member States.
* Art. 16: transposition by 4 September 2015. Art. 17: Commission report by 4 September 2017.
* Art. 18: entry into force on the twentieth day after publication (14 August 2013), that is
  3 September 2013. Art. 19: addressed to the Member States in accordance with the Treaties.

## Assumptions

* "Minor case" (recital 11), "significant number of information systems" (Art. 9(3), recital 5),
  "serious damage" (Art. 9(4)(b), recital 5) and "critical infrastructure information system"
  (Art. 9(4)(c), recital 4) are left to national law and practice; they are Boolean inputs. The
  Directive neither defines critical infrastructure nor refers to Directive 2022/2555 (NIS2) or
  to the critical entities rules, so those modules are not used to decide it; `recital4Critical`
  only records the reading of recital 4.
* The floors of Art. 9(2) to (4) bind the offences of Arts. 3 to 7 as perpetrated; incitement,
  aiding and abetting and attempt (Art. 8) are governed by Art. 9(1) only, since Art. 9(2) to (4)
  refer to Arts. 3 to 7, 4 and 5, not to Art. 8.
* The floors of Art. 9(3) and (4) are read as applying to the cases that must be criminalised,
  that is non-minor cases; the aggravating facts (a significant number of systems, serious damage,
  a critical infrastructure) would in practice exclude a minor case (recital 11).
* Art. 9(5) is optional ("may"): it sets no floor of the maximum term.
* Art. 12(3): the duty to inform the Commission is read as concerning jurisdiction beyond the
  mandatory heads of Art. 12(1), since nationality jurisdiction with double criminality is not a
  decision of the Member State.
* Art. 13(1): the form and estimated time of the answer are owed only where the request will be
  answered.
* Imprisonment terms are in months.
-/

namespace EuLaw.CriminalProcedure.InformationSystemsAttacks

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.Terrorism (Entity LeadingBasis Sanction)

/-! ## Dates, addressees and replacement (Arts. 15 to 19) -/

/-- Art. 18: publication in OJ L 218 of 14 August 2013. -/
def publication : Date := ⟨2013, 8, 14⟩

/-- Art. 18: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 16(1): transposition deadline, 4 September 2015. -/
def transpositionDeadline : Date := ⟨2015, 9, 4⟩

/-- Art. 17: Commission report to the Parliament and the Council by 4 September 2017. -/
def commissionReportDue : Date := ⟨2017, 9, 4⟩

/-- Art. 18: the Directive entered into force on 3 September 2013. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2013, 9, 3⟩ := by decide

/-- Arts. 16 to 18: the dates are in chronological order. -/
theorem dates_in_order :
    publication < entryIntoForce ∧ entryIntoForce < transpositionDeadline ∧
      transpositionDeadline < commissionReportDue := by
  decide

/-- Art. 19 with recitals 31 and 32: Denmark is not bound (Protocol No 22); Ireland opted in
    (Protocol No 21) and is bound. -/
def bound : State → Bool
  | .denmark => false
  | .ireland => true
  | .otherMemberState => true

/-- Art. 15: Framework Decision 2005/222/JHA is replaced for the participating Member States. -/
def frameworkDecisionReplaced (s : State) : Bool := bound s

/-- Art. 15: the Framework Decision keeps binding a Member State that did not participate
    (Denmark). -/
def frameworkDecisionStillApplies (s : State) : Bool := !bound s

/-- Art. 19 and recital 31: unlike Directive 2016/343, this Directive binds Ireland. -/
theorem ireland_bound_here :
    bound .ireland = true ∧ PresumptionOfInnocence.State.bound .ireland = false := by
  decide

/-- Art. 15: the Framework Decision applies exactly where the Directive does not. -/
theorem replaced_xor_applies (s : State) :
    frameworkDecisionReplaced s = !frameworkDecisionStillApplies s := by
  cases s <;> rfl

/-! ## Definitions (Art. 2) -/

/-- Art. 2(a): a device considered as (part of) an information system. -/
structure Device where
  /-- Art. 2(a): the device, pursuant to a programme, automatically processes computer data. -/
  processesDataAutomatically : Bool
  deriving DecidableEq, Repr

/-- Art. 2(a): a device or a group of inter-connected or related devices, one or more of which,
    pursuant to a programme, automatically processes computer data. -/
def isInformationSystem (devices : List Device) (interconnectedOrRelated : Bool) : Bool :=
  (devices.length == 1 || (decide (2 ≤ devices.length) && interconnectedOrRelated)) &&
    devices.any (·.processesDataAutomatically)

/-- Art. 2(a), second limb: computer data stored, processed, retrieved or transmitted by the
    devices for the purposes of their operation, use, protection and maintenance are part of the
    information system. -/
def dataPartOfSystem (handledByTheDevices forOperationUseProtectionMaintenance : Bool) : Bool :=
  handledByTheDevices && forOperationUseProtectionMaintenance

/-- Art. 2(a): one processing device in a group of related devices is enough. -/
theorem one_processor_enough (d : Device) (ds : List Device) (h : d.processesDataAutomatically) :
    isInformationSystem (d :: ds) true = true := by
  cases ds with
  | nil => simp [isInformationSystem, h]
  | cons e es => simp [isInformationSystem, h]

/-- Art. 2(b): what is represented. -/
inductive DataKind where
  /-- Facts. -/
  | facts
  /-- Information. -/
  | information
  /-- Concepts. -/
  | concepts
  /-- A programme suitable for causing an information system to perform a function. -/
  | programme
  deriving DecidableEq, Repr

/-- Art. 2(b): computer data is any of those kinds in a form suitable for processing in an
    information system. -/
def isComputerData (_k : DataKind) (suitableForProcessing : Bool) : Bool := suitableForProcessing

/-- Art. 2(d): conduct is without right where it is not authorised by the owner or another right
    holder of the system or of part of it, or not permitted under national law. -/
def withoutRight (authorisedByRightHolder permittedByNationalLaw : Bool) : Bool :=
  !authorisedByRightHolder || !permittedByNationalLaw

/-- Art. 2(d): authorised and permitted conduct is never without right. -/
theorem authorised_permitted_not_without_right : withoutRight true true = false := rfl

/-- Art. 2(d): the owner's consent does not cure conduct not permitted under national law. -/
theorem consent_not_enough : withoutRight true false = true := rfl

/-- Art. 2(c): States, public bodies exercising State authority and public international
    organisations are not legal persons (reusing `Terrorism.Entity`, same definition). -/
theorem public_bodies_not_legal_persons :
    Entity.stateOrPublicAuthority.isLegalPerson = false ∧
      Entity.publicInternationalOrganisation.isLegalPerson = false := by
  decide

/-! ## Offences (Arts. 3 to 7) -/

/-- Arts. 3 to 7: the five offences. -/
inductive Offence where
  /-- Art. 3: illegal access to information systems. -/
  | illegalAccess
  /-- Art. 4: illegal system interference. -/
  | systemInterference
  /-- Art. 5: illegal data interference. -/
  | dataInterference
  /-- Art. 6: illegal interception. -/
  | interception
  /-- Art. 7: tools used for committing offences. -/
  | tools
  deriving DecidableEq, Repr

/-- Arts. 3 to 7: the article defining each offence. -/
def Offence.article : Offence → Nat
  | .illegalAccess => 3
  | .systemInterference => 4
  | .dataInterference => 5
  | .interception => 6
  | .tools => 7

/-- Arts. 4 and 5: the interference offences, to which Arts. 8(2) and 9(3) to (5) refer. -/
def Offence.isInterference (o : Offence) : Bool :=
  o == .systemInterference || o == .dataInterference

/-- Arts. 3 to 7: the article numbers range from 3 to 7. -/
theorem article_range (o : Offence) : 3 ≤ o.article ∧ o.article ≤ 7 := by
  cases o <;> decide

/-- Art. 1: minimum rules. A national law complies if it punishes every case the Directive
    requires to be punishable; it may punish more. -/
def nationalLawCompliant (required nationalPunishes : Bool) : Bool :=
  !required || nationalPunishes

/-- Art. 1: punishing more than required (for example minor cases) is always compliant. -/
theorem stricter_ok (r : Bool) : nationalLawCompliant r true = true := by
  cases r <;> rfl

/-- Arts. 3 to 7: an offence must be punishable "at least for cases which are not minor". -/
def mustBePunishable (elements minor : Bool) : Bool := elements && !minor

/-- Arts. 3 to 7 and recital 11: a minor case need not be criminalised. -/
theorem minor_not_required (e : Bool) : mustBePunishable e true = false := by
  cases e <;> rfl

/-- Art. 3: facts of an access. -/
structure AccessFacts where
  /-- Art. 3: committed intentionally. -/
  intentional : Bool
  /-- Art. 2(d): without right. -/
  withoutRight : Bool
  /-- Art. 3: access to the whole or to any part of an information system. -/
  accessToSystem : Bool
  /-- Art. 3: committed by infringing a security measure. -/
  infringesSecurityMeasure : Bool
  /-- Art. 3 and recital 11: a minor case under national law and practice. -/
  minor : Bool
  deriving DecidableEq, Repr

/-- Art. 3: the elements of illegal access. -/
def AccessFacts.elements (f : AccessFacts) : Bool :=
  f.intentional && f.withoutRight && f.accessToSystem && f.infringesSecurityMeasure

/-- Art. 3: illegal access must be punishable as a criminal offence. -/
def AccessFacts.required (f : AccessFacts) : Bool := mustBePunishable f.elements f.minor

/-- Art. 3: access without infringing a security measure need not be criminalised. -/
theorem access_needs_security_measure (f : AccessFacts) (h : f.infringesSecurityMeasure = false) :
    f.required = false := by
  simp [AccessFacts.required, AccessFacts.elements, mustBePunishable, h]

/-- Arts. 4 and 5: acts on computer data. -/
inductive DataAct where
  /-- Art. 4: inputting computer data. -/
  | inputting
  /-- Art. 4: transmitting computer data. -/
  | transmitting
  /-- Arts. 4 and 5: damaging. -/
  | damaging
  /-- Arts. 4 and 5: deleting. -/
  | deleting
  /-- Arts. 4 and 5: deteriorating. -/
  | deteriorating
  /-- Arts. 4 and 5: altering. -/
  | altering
  /-- Arts. 4 and 5: suppressing. -/
  | suppressing
  /-- Arts. 4 and 5: rendering data inaccessible. -/
  | renderingInaccessible
  deriving DecidableEq, Repr

/-- Art. 4: the means of system interference (all eight acts). -/
def DataAct.art4Means : DataAct → Bool
  | _ => true

/-- Art. 5: the acts of data interference (inputting and transmitting excluded). -/
def DataAct.art5Act : DataAct → Bool
  | .inputting => false
  | .transmitting => false
  | _ => true

/-- Arts. 4 and 5: every act of data interference is also a means of system interference. -/
theorem art5_sub_art4 (a : DataAct) (_h : a.art5Act = true) : a.art4Means = true := by
  cases a <;> rfl

/-- Art. 5, counterexample to the converse: inputting data is a means under Art. 4 only. -/
theorem inputting_only_art4 : DataAct.inputting.art4Means = true ∧
    DataAct.inputting.art5Act = false := by
  decide

/-- Art. 4: facts of a system interference. -/
structure SystemInterferenceFacts where
  /-- Art. 4: the acts by which the functioning was hindered or interrupted. -/
  means : List DataAct
  /-- Art. 4: the functioning of an information system was seriously hindered or interrupted. -/
  seriousHindranceOrInterruption : Bool
  /-- Art. 4: intentionally. -/
  intentional : Bool
  /-- Art. 2(d): without right. -/
  withoutRight : Bool
  /-- Art. 4 and recital 11: a minor case. -/
  minor : Bool
  deriving DecidableEq, Repr

/-- Art. 4: the elements of illegal system interference. -/
def SystemInterferenceFacts.elements (f : SystemInterferenceFacts) : Bool :=
  f.means.any DataAct.art4Means && f.seriousHindranceOrInterruption && f.intentional &&
    f.withoutRight

/-- Art. 4: illegal system interference must be punishable. -/
def SystemInterferenceFacts.required (f : SystemInterferenceFacts) : Bool :=
  mustBePunishable f.elements f.minor

/-- Art. 5: facts of a data interference. -/
structure DataInterferenceFacts where
  /-- Art. 5: the acts on the data. -/
  acts : List DataAct
  /-- Art. 5: the data are on an information system. -/
  onInformationSystem : Bool
  /-- Art. 5: intentionally. -/
  intentional : Bool
  /-- Art. 2(d): without right. -/
  withoutRight : Bool
  /-- Art. 5 and recital 11: a minor case. -/
  minor : Bool
  deriving DecidableEq, Repr

/-- Art. 5: the elements of illegal data interference. -/
def DataInterferenceFacts.elements (f : DataInterferenceFacts) : Bool :=
  f.acts.any DataAct.art5Act && f.onInformationSystem && f.intentional && f.withoutRight

/-- Art. 5: illegal data interference must be punishable. -/
def DataInterferenceFacts.required (f : DataInterferenceFacts) : Bool :=
  mustBePunishable f.elements f.minor

/-- Art. 5: merely inputting data (without any of the six acts) is not data interference. -/
theorem inputting_not_data_interference (f : DataInterferenceFacts)
    (h : f.acts = [.inputting]) : f.elements = false := by
  simp [DataInterferenceFacts.elements, h, DataAct.art5Act]

/-- Art. 6: the transmission intercepted. -/
inductive Transmission where
  /-- Art. 6: a non-public transmission of computer data to, from or within a system. -/
  | nonPublic
  /-- Art. 6: electromagnetic emissions from a system carrying such computer data. -/
  | electromagneticEmissions
  /-- A public transmission (outside Art. 6). -/
  | publicTransmission
  deriving DecidableEq, Repr

/-- Art. 6: the transmissions protected. -/
def Transmission.isProtected : Transmission → Bool
  | .publicTransmission => false
  | _ => true

/-- Art. 6: facts of an interception. -/
structure InterceptionFacts where
  /-- Art. 6: by technical means. -/
  byTechnicalMeans : Bool
  /-- Art. 6: the transmission. -/
  transmission : Transmission
  /-- Art. 6: intentionally. -/
  intentional : Bool
  /-- Art. 2(d): without right. -/
  withoutRight : Bool
  /-- Art. 6 and recital 11: a minor case. -/
  minor : Bool
  deriving DecidableEq, Repr

/-- Art. 6: the elements of illegal interception. -/
def InterceptionFacts.elements (f : InterceptionFacts) : Bool :=
  f.byTechnicalMeans && f.transmission.isProtected && f.intentional && f.withoutRight

/-- Art. 6: illegal interception must be punishable. -/
def InterceptionFacts.required (f : InterceptionFacts) : Bool :=
  mustBePunishable f.elements f.minor

/-- Art. 7: conduct concerning a tool. -/
inductive ToolConduct where
  /-- Art. 7: production. -/
  | production
  /-- Art. 7: sale. -/
  | sale
  /-- Art. 7: procurement for use. -/
  | procurementForUse
  /-- Art. 7: import. -/
  | importation
  /-- Art. 7: distribution. -/
  | distribution
  /-- Art. 7: otherwise making available. -/
  | otherwiseMakingAvailable
  /-- Mere possession (not listed in Art. 7). -/
  | possession
  deriving DecidableEq, Repr

/-- Art. 7: the listed conduct. -/
def ToolConduct.listed : ToolConduct → Bool
  | .possession => false
  | _ => true

/-- Art. 7(a) and (b): the tools. -/
inductive Tool where
  /-- Art. 7(a): a computer programme; the flag records whether it was designed or adapted
      primarily for the purpose of committing an Arts. 3 to 6 offence. -/
  | programme (designedPrimarilyForOffences : Bool)
  /-- Art. 7(b): a password, access code or similar data giving access to a system. -/
  | accessCredential
  deriving DecidableEq, Repr

/-- Art. 7(a) and (b): the tool qualifies. -/
def Tool.qualifies : Tool → Bool
  | .programme b => b
  | .accessCredential => true

/-- Art. 7: facts concerning a tool. -/
structure ToolFacts where
  /-- Art. 7: the conduct. -/
  conduct : ToolConduct
  /-- Art. 7(a) or (b): the tool. -/
  tool : Tool
  /-- Art. 7: intentional. -/
  intentional : Bool
  /-- Art. 2(d): without right. -/
  withoutRight : Bool
  /-- Art. 7: the offences the tool is intended to be used for. -/
  intendedFor : List Offence
  /-- Art. 7 and recital 11: a minor case. -/
  minor : Bool
  deriving DecidableEq, Repr

/-- Art. 7: the elements of the tools offence; the intended use must be an Arts. 3 to 6 offence. -/
def ToolFacts.elements (f : ToolFacts) : Bool :=
  f.conduct.listed && f.tool.qualifies && f.intentional && f.withoutRight &&
    f.intendedFor.any (fun o => decide (o.article ≤ 6))

/-- Art. 7: the tools offence must be punishable. -/
def ToolFacts.required (f : ToolFacts) : Bool := mustBePunishable f.elements f.minor

/-- Art. 7 and recital 16: a security-testing programme produced without the intention that it be
    used for an offence is outside Art. 7. -/
theorem no_intent_no_tools_offence (f : ToolFacts) (h : f.intendedFor = []) :
    f.elements = false := by
  simp [ToolFacts.elements, h]

/-- Art. 7: mere possession is not covered. -/
theorem possession_not_covered (f : ToolFacts) (h : f.conduct = .possession) :
    f.elements = false := by
  simp [ToolFacts.elements, h, ToolConduct.listed]

/-! ## Incitement, aiding and abetting and attempt (Art. 8) -/

/-- Art. 8: the mode of participation. -/
inductive Mode where
  /-- Arts. 3 to 7: commission of the offence itself. -/
  | perpetration
  /-- Art. 8(1): incitement. -/
  | incitement
  /-- Art. 8(1): aiding and abetting. -/
  | aidingAndAbetting
  /-- Art. 8(2): attempt. -/
  | attempt
  deriving DecidableEq, Repr

/-- Art. 8: the Member States must make the mode punishable for the offence. -/
def modeRequired : Offence → Mode → Bool
  | _, .perpetration => true
  | _, .incitement => true
  | _, .aidingAndAbetting => true
  | o, .attempt => o.isInterference

/-- Art. 8(2): attempt is required only for Arts. 4 and 5. -/
theorem attempt_only_interference (o : Offence) :
    modeRequired o .attempt = true ↔ (o = .systemInterference ∨ o = .dataInterference) := by
  cases o <;> decide

/-- Art. 8(2), counterexample: an attempted illegal access need not be punishable. -/
theorem attempted_access_not_required : modeRequired .illegalAccess .attempt = false := rfl

/-! ## Penalties (Art. 9) -/

/-- Art. 9(2) to (5): the aggravating facts. -/
inductive Aggravation where
  /-- Art. 9(3): a significant number of systems affected through an Art. 7 tool designed or
      adapted primarily for that purpose (botnet, recital 5). -/
  | botnet
  /-- Art. 9(4)(a): within the framework of a criminal organisation (Framework Decision
      2008/841/JHA). -/
  | criminalOrganisation
  /-- Art. 9(4)(b): serious damage. -/
  | seriousDamage
  /-- Art. 9(4)(c): against a critical infrastructure information system. -/
  | criticalInfrastructure
  /-- Art. 9(5): misuse of the personal data of another person. -/
  | identityMisuse
  deriving DecidableEq, Repr

/-- Art. 9(2): floor of the maximum term of imprisonment, two years, in months. -/
def baseFloorMonths : Nat := 2 * 12

/-- Art. 9(3): floor of the maximum term, three years, in months. -/
def botnetFloorMonths : Nat := 3 * 12

/-- Art. 9(4): floor of the maximum term, five years, in months. -/
def art9_4FloorMonths : Nat := 5 * 12

/-- Art. 9(2) to (4): the floors are strictly increasing. -/
theorem floors_ordered :
    baseFloorMonths < botnetFloorMonths ∧ botnetFloorMonths < art9_4FloorMonths := by
  decide

/-- Art. 9(3) to (5): every aggravation concerns only the offences of Arts. 4 and 5. -/
def Aggravation.appliesTo (_a : Aggravation) (o : Offence) : Bool := o.isInterference

/-- Art. 9(3) to (5): the floor of the maximum term set by an aggravation (Art. 9(5) sets
    none). -/
def Aggravation.floorMonths : Aggravation → Option Nat
  | .botnet => some botnetFloorMonths
  | .criminalOrganisation => some art9_4FloorMonths
  | .seriousDamage => some art9_4FloorMonths
  | .criticalInfrastructure => some art9_4FloorMonths
  | .identityMisuse => none

/-- Art. 9(3): the botnet aggravation requires both a significant number of systems affected and
    the use of an Art. 7 tool designed or adapted primarily for that purpose. -/
def botnetAggravation (significantNumberAffected toolDesignedForThatPurpose : Bool) : Bool :=
  significantNumberAffected && toolDesignedForThatPurpose

/-- Art. 9(4)(c) with recital 4: critical infrastructure "could be understood" as an asset or
    system essential for vital societal functions whose disruption would have a significant
    impact; a reading aid, the qualification is national. -/
def recital4Critical (essentialForVitalFunctions significantImpactIfDisrupted : Bool) : Bool :=
  essentialForVitalFunctions && significantImpactIfDisrupted

/-- Art. 9(5): identity misuse may be regarded as aggravating where the personal data of another
    person are misused, with the aim of gaining the trust of a third party, causing prejudice to
    the rightful identity owner, if national law so provides and the circumstances are not
    already covered by another offence. -/
def identityMisuseMayAggravate (o : Offence) (misusesPersonalData aimToGainTrust
    prejudiceToOwner nationalLawProvides coveredByOtherOffence : Bool) : Bool :=
  o.isInterference && misusesPersonalData && aimToGainTrust && prejudiceToOwner &&
    nationalLawProvides && !coveredByOtherOffence

/-- Art. 9(5): already covered by another offence, the circumstance is not aggravating. -/
theorem identity_covered_elsewhere (o : Offence) (a b c d : Bool) :
    identityMisuseMayAggravate o a b c d true = false := by
  simp [identityMisuseMayAggravate]

/-- Helper for Art. 9: the floor (months) contributed by one aggravation to an offence. -/
def aggFloor (o : Offence) (a : Aggravation) : Nat :=
  if a.appliesTo o then a.floorMonths.getD 0 else 0

/-- Art. 9(2) to (4): the floor of the maximum term for an offence with its aggravations. -/
def floorOf (o : Offence) : List Aggravation → Nat
  | [] => baseFloorMonths
  | a :: as => max (aggFloor o a) (floorOf o as)

/-- Helper for Art. 9: no aggravation sets a floor above five years. -/
theorem aggFloor_le (o : Offence) (a : Aggravation) : aggFloor o a ≤ art9_4FloorMonths := by
  cases o <;> cases a <;> decide

/-- Art. 9(2): the floor is never below two years. -/
theorem base_le_floorOf (o : Offence) (as : List Aggravation) :
    baseFloorMonths ≤ floorOf o as := by
  induction as with
  | nil => exact Nat.le_refl _
  | cons a as ih => simp only [floorOf]; omega

/-- Art. 9(4): the floor is never above five years. -/
theorem floorOf_le (o : Offence) (as : List Aggravation) : floorOf o as ≤ art9_4FloorMonths := by
  induction as with
  | nil => show baseFloorMonths ≤ art9_4FloorMonths; decide
  | cons a as ih =>
    have := aggFloor_le o a
    simp only [floorOf]; omega

/-- Art. 9: adding an aggravation never lowers the floor. -/
theorem floorOf_cons_ge (o : Offence) (a : Aggravation) (as : List Aggravation) :
    floorOf o as ≤ floorOf o (a :: as) := by
  simp only [floorOf]; omega

/-- Art. 9: every aggravation present is reflected in the floor. -/
theorem aggFloor_le_floorOf (o : Offence) {a : Aggravation} {as : List Aggravation}
    (h : a ∈ as) : aggFloor o a ≤ floorOf o as := by
  induction as with
  | nil => cases h
  | cons b bs ih =>
    simp only [floorOf]
    rcases List.mem_cons.mp h with h | h
    · subst h; omega
    · have := ih h; omega

/-- Art. 9(3) to (5): for Arts. 3, 6 and 7 the aggravations are irrelevant; the floor stays at
    two years. -/
theorem floorOf_not_interference (o : Offence) (ho : o.isInterference = false)
    (as : List Aggravation) : floorOf o as = baseFloorMonths := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    have h0 : aggFloor o a = 0 := by simp [aggFloor, Aggravation.appliesTo, ho]
    simp only [floorOf, h0, ih]; decide

/-- Art. 9(4): an offence of Art. 4 or 5 with an Art. 9(4) aggravation has a five-year floor. -/
theorem floorOf_art9_4 (o : Offence) (ho : o.isInterference = true) {a : Aggravation}
    (ha : a = .criminalOrganisation ∨ a = .seriousDamage ∨ a = .criticalInfrastructure)
    {as : List Aggravation} (h : a ∈ as) : floorOf o as = art9_4FloorMonths := by
  have h1 := aggFloor_le_floorOf o h
  have h2 := floorOf_le o as
  have h3 : aggFloor o a = art9_4FloorMonths := by
    rcases ha with rfl | rfl | rfl <;>
      simp [aggFloor, Aggravation.appliesTo, ho, Aggravation.floorMonths]
  omega

/-- Art. 9(3): an offence of Art. 4 or 5 through a botnet has at least a three-year floor. -/
theorem botnet_floor (o : Offence) (ho : o.isInterference = true) {as : List Aggravation}
    (h : Aggravation.botnet ∈ as) : botnetFloorMonths ≤ floorOf o as := by
  have h1 := aggFloor_le_floorOf o h
  have h3 : aggFloor o .botnet = botnetFloorMonths := by
    simp [aggFloor, Aggravation.appliesTo, ho, Aggravation.floorMonths]
  omega

/-- Art. 9(5): identity misuse sets no floor; it leaves the floor unchanged. -/
theorem identityMisuse_no_floor (o : Offence) (as : List Aggravation) :
    floorOf o (.identityMisuse :: as) = floorOf o as := by
  have h0 : aggFloor o .identityMisuse = 0 := by
    simp [aggFloor, Aggravation.floorMonths]
  simp only [floorOf, h0]; omega

/-- Art. 9: a case for the penalty rules. -/
structure PenaltyCase where
  /-- Arts. 3 to 7: the offence. -/
  offence : Offence
  /-- Art. 8: the mode. -/
  mode : Mode
  /-- Art. 9(2) and recital 11: a minor case. -/
  minor : Bool
  /-- Art. 9(3) to (5): the aggravating facts established. -/
  aggravations : List Aggravation
  deriving DecidableEq, Repr

/-- Art. 9(2) to (4): the required floor of the statutory maximum term, if the Directive fixes
    one (see Assumptions: perpetrated, non-minor cases). -/
def requiredFloor (c : PenaltyCase) : Option Nat :=
  match c.mode, c.minor with
  | .perpetration, false => some (floorOf c.offence c.aggravations)
  | _, _ => none

/-- Art. 9(2) to (4): a national statutory maximum (months) meets the floor. -/
def maximumCompliant (c : PenaltyCase) (statutoryMaxMonths : Nat) : Bool :=
  match requiredFloor c with
  | none => true
  | some f => decide (f ≤ statutoryMaxMonths)

/-- Art. 9(2) and recital 11: no floor for a minor case. -/
theorem minor_no_floor (c : PenaltyCase) (h : c.minor = true) : requiredFloor c = none := by
  unfold requiredFloor; rw [h]; cases c.mode <;> rfl

/-- Art. 9: compliance is monotone in the statutory maximum. -/
theorem maximumCompliant_mono (c : PenaltyCase) {m m' : Nat} (hm : m ≤ m')
    (h : maximumCompliant c m = true) : maximumCompliant c m' = true := by
  unfold maximumCompliant at *
  cases hr : requiredFloor c with
  | none => rfl
  | some f =>
    rw [hr] at h
    simp only [decide_eq_true_eq] at h ⊢
    omega

/-- Art. 9(4): a five-year statutory maximum always meets the Directive. -/
theorem five_years_always_enough (c : PenaltyCase) :
    maximumCompliant c art9_4FloorMonths = true := by
  unfold maximumCompliant
  cases hr : requiredFloor c with
  | none => rfl
  | some f =>
    unfold requiredFloor at hr
    split at hr
    · cases hr; simp only [decide_eq_true_eq]; exact floorOf_le _ _
    · cases hr

/-- Art. 9(3), counterexample: a two-year maximum does not suffice for a botnet attack. -/
theorem two_years_not_enough_for_botnet :
    maximumCompliant ⟨.systemInterference, .perpetration, false, [.botnet]⟩ baseFloorMonths =
      false := by
  decide

/-- Art. 9(2), non-vacuity: a two-year maximum suffices for a plain illegal access. -/
theorem two_years_enough_for_access :
    maximumCompliant ⟨.illegalAccess, .perpetration, false, [.criticalInfrastructure]⟩
      baseFloorMonths = true := by
  decide

/-- Art. 9(1): effective, proportionate and dissuasive penalties for every offence of Arts. 3 to
    8 (a qualitative duty, recorded as an input). -/
def art9_1Compliant (o : Offence) (m : Mode) (effectiveProportionateDissuasive : Bool) : Bool :=
  !modeRequired o m || effectiveProportionateDissuasive

/-! ## Legal persons (Arts. 10 and 11) -/

/-- Art. 10(1) and (2): the basis of the liability of a legal person. -/
inductive LiabilityBasis where
  /-- Art. 10(1): offence by a person having a leading position. -/
  | leadingPosition
  /-- Art. 10(2): lack of supervision or control made the offence possible. -/
  | lackOfSupervision
  deriving DecidableEq, Repr

/-- Art. 10: facts for the liability of a legal person. -/
structure LegalPersonFacts where
  /-- Art. 2(c): the entity. -/
  entity : Entity
  /-- Arts. 3 to 7: the offence. -/
  offence : Offence
  /-- Art. 8: the mode. -/
  mode : Mode
  /-- Art. 10(1) and (2): committed for the benefit of the legal person. -/
  forBenefit : Bool
  /-- Art. 10(1)(a) to (c): the perpetrator's leading position, if any. -/
  leadingPosition : Option LeadingBasis
  /-- Art. 10(2): committed by a person under its authority, made possible by the lack of
      supervision or control by a person in a leading position. -/
  lackOfSupervision : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1) and (2): the basis on which the legal person can be held liable, if any (the
    leading-position basis prevails where both are met). -/
def liabilityBasis (f : LegalPersonFacts) : Option LiabilityBasis :=
  if f.entity.isLegalPerson && modeRequired f.offence f.mode && f.forBenefit then
    if f.leadingPosition.isSome then some .leadingPosition
    else if f.lackOfSupervision then some .lackOfSupervision
    else none
  else none

/-- Art. 2(c) and Art. 10: a public body exercising State authority is never liable. -/
theorem state_not_liable (f : LegalPersonFacts) (h : f.entity = .stateOrPublicAuthority) :
    liabilityBasis f = none := by
  simp [liabilityBasis, h, Entity.isLegalPerson]

/-- Art. 10: no liability for an offence not committed for the legal person's benefit. -/
theorem no_benefit_not_liable (f : LegalPersonFacts) (h : f.forBenefit = false) :
    liabilityBasis f = none := by
  simp [liabilityBasis, h]

/-- Art. 10(3): liability of the legal person does not exclude proceedings against natural
    persons who are perpetrators, inciters or accessories. -/
def naturalPersonsProsecutable (_basis : Option LiabilityBasis) : Bool := true

/-- Art. 11(1) and (2): fines are mandatory only under Art. 10(1). -/
def finesMandatory : LiabilityBasis → Bool
  | .leadingPosition => true
  | .lackOfSupervision => false

/-- Art. 11: the sanctions available comply: effective, proportionate and dissuasive, including
    fines where liability rests on Art. 10(1); the sanctions of Art. 11(1)(a) to (e)
    (`Terrorism.Sanction`, same list) are optional. -/
def art11Compliant (b : LiabilityBasis) (available : List Sanction)
    (effectiveProportionateDissuasive : Bool) : Bool :=
  effectiveProportionateDissuasive && (!finesMandatory b || available.contains .fine)

/-- Art. 11(1): without fines, a sanction regime for Art. 10(1) liability fails. -/
theorem no_fine_fails (s : List Sanction) (h : s.contains .fine = false) :
    art11Compliant .leadingPosition s true = false := by
  unfold art11Compliant finesMandatory; rw [h]; rfl

/-- Art. 11(2): other measures may suffice under Art. 10(2). -/
theorem art10_2_no_fine_needed :
    art11Compliant .lackOfSupervision [.judicialSupervision] true = true := by
  decide

/-! ## Jurisdiction (Art. 12) -/

/-- Art. 12: facts relevant to the jurisdiction of a Member State. -/
structure JurisdictionFacts where
  /-- Art. 12(2)(a): the offender was physically present on the territory. -/
  offenderPresent : Bool
  /-- Art. 12(2)(b): the offence is against an information system on the territory. -/
  targetSystemInTerritory : Bool
  /-- Art. 12(1)(a): another part of the offence was committed on the territory. -/
  otherPartInTerritory : Bool
  /-- Art. 12(1)(b): the offender is a national. -/
  offenderNational : Bool
  /-- Art. 12(1)(b): the act is an offence where it was committed. -/
  offenceWhereCommitted : Bool
  /-- Art. 12(3)(a): the offender has his or her habitual residence on the territory. -/
  offenderHabitualResident : Bool
  /-- Art. 12(3)(b): committed for the benefit of a legal person established on the
      territory. -/
  benefitOfLocalLegalPerson : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1)(a) and (2): the offence is committed in whole or in part on the territory. -/
def JurisdictionFacts.territorial (f : JurisdictionFacts) : Bool :=
  f.offenderPresent || f.targetSystemInTerritory || f.otherPartInTerritory

/-- Art. 12(1): the Member State must establish jurisdiction. -/
def jurisdictionMandatory (f : JurisdictionFacts) : Bool :=
  f.territorial || (f.offenderNational && f.offenceWhereCommitted)

/-- Art. 12(3): the Member State must inform the Commission when it establishes jurisdiction
    over an offence committed outside its territory beyond the mandatory heads (see
    Assumptions). -/
def informCommission (f : JurisdictionFacts) (establishes : Bool) : Bool :=
  establishes && !jurisdictionMandatory f

/-- Art. 12(2)(a): an offender acting from the territory against a foreign system falls within
    the jurisdiction. -/
theorem present_offender_covered (f : JurisdictionFacts) (h : f.offenderPresent = true) :
    jurisdictionMandatory f = true := by
  simp [jurisdictionMandatory, JurisdictionFacts.territorial, h]

/-- Art. 12(2)(b): an attack from abroad on a system on the territory falls within the
    jurisdiction. -/
theorem target_system_covered (f : JurisdictionFacts) (h : f.targetSystemInTerritory = true) :
    jurisdictionMandatory f = true := by
  simp [jurisdictionMandatory, JurisdictionFacts.territorial, h]

/-- Art. 12(3): no notification is owed for mandatory jurisdiction. -/
theorem mandatory_no_notification (f : JurisdictionFacts) (h : jurisdictionMandatory f = true)
    (b : Bool) : informCommission f b = false := by
  simp [informCommission, h]

/-! ## Exchange of information and statistics (Arts. 13 and 14) -/

/-- Art. 13(1) with Regulation 1182/71 Art. 3(1) and (2)(a): the first minute after the eight
    hours following receipt (minute count, as in `GDPR.Breach`) of an urgent request. -/
def urgentIndicationDue (receivedAt : Nat) : Nat := EuLaw.GDPR.Breach.hourPeriodEnd 8 receivedAt

/-- Art. 13(1): the indication given on an urgent request. -/
structure UrgentIndication where
  /-- Art. 13(1): minute at which the indication is given. -/
  sentAt : Nat
  /-- Art. 13(1): whether the request will be answered. -/
  willAnswer : Bool
  /-- Art. 13(1): the form and estimated time of the answer are indicated. -/
  formAndTimeIndicated : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1): the indication is timely and complete (form and time owed only if the request
    will be answered, see Assumptions). -/
def indicationCompliant (receivedAt : Nat) (i : UrgentIndication) : Bool :=
  decide (i.sentAt < urgentIndicationDue receivedAt) && (!i.willAnswer || i.formAndTimeIndicated)

/-- Art. 13(1): the eight hours never end before eight full hours from receipt. -/
theorem eight_hours_at_least (t : Nat) : t + 8 * 60 ≤ urgentIndicationDue t := by
  unfold urgentIndicationDue EuLaw.GDPR.Breach.hourPeriodEnd
  omega

/-- Art. 13(1) to (3): the organisational duties (qualitative, recorded as inputs). -/
structure Art13Duties where
  /-- Art. 13(1): operational national point of contact using the 24/7 network. -/
  pointOfContact : Bool
  /-- Art. 13(1): procedures for urgent requests. -/
  urgentProcedures : Bool
  /-- Art. 13(2): the point of contact notified to the Commission. -/
  commissionInformed : Bool
  /-- Art. 13(3): reporting channels for offences of Arts. 3 to 6. -/
  reportingChannels : Bool
  deriving DecidableEq, Repr

/-- Art. 13: all duties met. -/
def Art13Duties.compliant (d : Art13Duties) : Bool :=
  d.pointOfContact && d.urgentProcedures && d.commissionInformed && d.reportingChannels

/-- Art. 14(2): the minimum content of the statistics on Arts. 3 to 7 offences. -/
structure Statistics where
  /-- Art. 14(2): number of offences registered. -/
  offencesRegistered : Bool
  /-- Art. 14(2): number of persons prosecuted. -/
  personsProsecuted : Bool
  /-- Art. 14(2): number of persons convicted. -/
  personsConvicted : Bool
  /-- Art. 14(3): data transmitted to the Commission. -/
  transmitted : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1) to (3): the statistics meet the minimum. -/
def Statistics.compliant (s : Statistics) : Bool :=
  s.offencesRegistered && s.personsProsecuted && s.personsConvicted && s.transmitted

/-- Arts. 13 and 14: which offences each duty concerns, by the article of the Directive that
    defines the offence (3 to 8). -/
inductive Duty1314 where
  /-- Art. 13(1): exchange of information through the points of contact: Arts. 3 to 8. -/
  | exchange
  /-- Art. 13(3): reporting channels: Arts. 3 to 6. -/
  | reporting
  /-- Art. 14(1), (2): statistics: Arts. 3 to 7. -/
  | statistics
  deriving DecidableEq, Repr

def Duty1314.covers (d : Duty1314) (offenceArticle : Nat) : Bool :=
  decide (3 ≤ offenceArticle) &&
    match d with
    | .exchange => decide (offenceArticle ≤ 8)
    | .reporting => decide (offenceArticle ≤ 6)
    | .statistics => decide (offenceArticle ≤ 7)

/-- Arts. 13(3) and 14(1): intercepting data (Art. 6) must be reportable, tools (Art. 7) are in
    the statistics but need no reporting channel, and incitement or attempt (Art. 8) is only
    exchanged. -/
theorem duty_scopes :
    Duty1314.reporting.covers 6 = true ∧ Duty1314.reporting.covers 7 = false ∧
      Duty1314.statistics.covers 7 = true ∧ Duty1314.statistics.covers 8 = false ∧
      Duty1314.exchange.covers 8 = true := by decide

/-- Art. 13(2): the Commission forwards the notified point of contact to the other Member States
    and the competent Union agencies; Art. 14(3): it publishes a consolidated review of the
    statistics and submits it to those agencies. -/
structure CommissionDuties where
  contactForwarded : Bool
  reviewPublished : Bool
  reviewSubmittedToAgencies : Bool
  deriving DecidableEq, Repr

def CommissionDuties.ok (c : CommissionDuties) (contactNotified statisticsTransmitted : Bool) :
    Bool :=
  (!contactNotified || c.contactForwarded) &&
    (!statisticsTransmitted || (c.reviewPublished && c.reviewSubmittedToAgencies))

/-- Art. 14(1): the recording system exists before data can be produced; the statistics are
    compliant only if each Art. 14(2) figure is supplied. -/
theorem statistics_need_convictions (s : Statistics) (h : s.personsConvicted = false) :
    s.compliant = false := by
  simp [Statistics.compliant, h]

end EuLaw.CriminalProcedure.InformationSystemsAttacks
