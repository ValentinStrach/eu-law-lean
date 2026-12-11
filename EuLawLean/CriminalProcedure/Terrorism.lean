import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.CriminalProcedure.PresumptionOfInnocence
import EuLawLean.CriminalProcedure.VictimsRights

/-!
# Directive (EU) 2017/541 on combating terrorism

Source: Directive (EU) 2017/541 of the European Parliament and of the Council of 15 March 2017
on combating terrorism and replacing Council Framework Decision 2002/475/JHA and amending Council
Decision 2005/671/JHA, OJ L 88, 31.3.2017, p. 6, ELI <http://data.europa.eu/eli/dir/2017/541/oj>,
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32017L0541>).

## Version used and amendments checked

Version used: the original text `32017L0541`. On 11 December 2026 CELLAR records no act amending
or repealing the Directive (query on `resource_legal_amends_resource_legal` and the repeal
properties). It records four corrigenda: R(01) (Bulgarian, Danish, Hungarian, Italian, Spanish),
R(02) (Croatian), R(03) (Czech, Greek, Croatian, Romanian) and R(04) (Greek); none concerns the
English text, so the English text used is unaffected. Pending proposals were not checked against
their text; none is modelled.

Denmark (recital 42, Protocol No 22) and Ireland (recital 41, Protocol No 21) are not bound.
None of the Decisions CELLAR links to the Directive concerns an Irish participation (checked by
title: Council Decisions 2018/889, 2018/890, 2021/430 and 2026/1132 on Council of Europe and United
Nations instruments, and ECB Decisions 2020/637 and 2022/2063). The `State` type of
`PresumptionOfInnocence` is reused. The victim definition (recital 27: a victim of terrorism is
a victim within Art. 2 of Directive 2012/29/EU of a terrorist offence) reuses
`VictimsRights.Claimant` and `VictimsRights.isVictim`, and Art. 24(6) reuses
`VictimsRights.legalAidAccess` (Art. 13 of Directive 2012/29/EU).

## Checked figures and rules

* Art. 2(3): a terrorist group is a structured group of more than two persons, established for a
  period of time, acting in concert to commit terrorist offences; formal roles, continuity of
  membership and a developed structure are not required. Art. 2(2): States, public bodies
  exercising State authority and public international organisations are not legal persons.
* Art. 3(1): ten points; (a) "may cause death", (d) "likely to endanger human life or result in
  major economic loss", (g) and (h) "endanger human life", (i) by reference to Directive
  2013/40/EU, (j) threatening any of (a) to (i). The act must be intentional, an offence under
  national law, and one that may seriously damage a country or an international organisation.
  Art. 3(2): three aims (seriously intimidating a population; unduly compelling a government or
  an international organisation; seriously destabilising or destroying fundamental structures).
* Art. 4: directing a terrorist group; participating with knowledge that the participation will
  contribute to its criminal activities.
* Arts. 5, 7, 8 refer to points (a) to (i) of Art. 3(1); Art. 6 adds Art. 4. Art. 9(1): travel to
  another country for Art. 3, Art. 4 participation or Arts. 7 and 8; Art. 9(2): inbound travel
  (a) or preparatory acts on entry for Art. 3 (b), at the Member State's choice. Art. 10: only
  travel under Art. 9(1) and 9(2)(a). Art. 11(1): financing of Arts. 3 to 10; Art. 11(2): for
  Arts. 3, 4 and 9, neither actual use nor knowledge of the specific offence is required.
  Art. 12: (a) and (b) refer to Art. 3; (c) to Art. 3(1)(a) to (i), Art. 4(b) and Art. 9.
* Art. 13: no terrorist offence need be committed (Art. 4 and Title III); no link to another
  specific offence for Arts. 5 to 10 and 12 (Art. 11 is not listed).
* Art. 14: aiding and abetting Arts. 3 to 8, 11, 12; inciting Arts. 3 to 12; attempting Arts. 3, 6,
  7, 9(1), 9(2)(a), 11 and 12, except possession under Art. 3(1)(f) and threats under 3(1)(j).
* Art. 15(2): custodial sentences for Art. 3 offences (and Art. 14 offences relating to them)
  heavier than without the terrorist intent, except where the ordinary sentence is already the
  national maximum. Art. 15(3): a MAXIMUM sentence of not less than 15 years for directing and not
  less than 8 years for participating; not less than 8 years for a threat (Art. 3(1)(j)) by a
  person directing a terrorist group. Art. 15(4): Arts. 6 and 7 directed towards a child.
* Art. 16 (optional): renunciation AND information otherwise unobtainable helping one of four
  purposes.
* Arts. 17 and 18: liability through a leading position (representation, decision, control) or
  lack of supervision; fines are mandatory, the five other sanctions optional.
* Art. 19: five mandatory heads in 19(1), refusal to surrender (19(4)), Art. 4 and 14 offences in
  the territory regardless of the group's base (19(5)); optional extensions in 19(1) second
  subparagraph and 19(2); four coordination factors in 19(3), without an order of priority.
* Art. 21: prompt removal of Art. 5 content hosted in the territory; endeavour for content hosted
  outside; optional blocking where removal at source is not feasible; safeguards including
  judicial redress. No time limit is set.
* Art. 22: Art. 2(6) and (7) of Decision 2005/671/JHA as inserted by Art. 22 (2017 wording:
  information sharing and its three exceptions). CELLAR records later amendments of that Decision
  by Directive (EU) 2023/2123 and Regulation (EU) 2023/2131; they were not read and are not
  modelled.
* Art. 24: investigation not dependent on a victim's report at least for acts on the territory;
  support services (three minimum services, confidential, free, easily accessible, immediately and
  for as long as necessary); medical treatment; legal aid. Art. 25: protection with attention to
  intimidation, retaliation, dignity and physical integrity. Art. 26: information in the State of
  the offence; services 24(3)(a) and (b) in the State of residence.
* Arts. 27 to 30: replacement of Framework Decision 2002/475/JHA; transposition by
  8 September 2018; Commission reports by 8 March 2020 and 8 September 2021; entry into force on
  the twentieth day after publication (31 March 2017), 20 April 2017.

Case law: the judgment C-817/19 Ligue des droits humains (21 June 2022), linked by CELLAR, notes
in para 143 that Arts. 3 to 14 define the offences in a clear and precise manner; its operative
part interprets Directive 2016/681 and the GDPR, not this Directive, so no rule is built on it.

Not modelled: Art. 1 (subject matter), Art. 20 (investigative tools and confiscation under
Directive 2014/42/EU), Art. 23 (fundamental rights, press freedom), Art. 2(1) (funds) beyond its
use in Art. 11, and the national laws.

## Assumptions

* Art. 3(1)(d): the qualifier "likely to endanger human life or result in major economic loss"
  is read as applying to every listed target, not only to private property.
* Art. 3(1)(i): whether Art. 9(3) or 9(4)(b) or (c) of Directive 2013/40/EU applies is an input
  (that Directive is not modelled here).
* "Intentional", "may seriously damage", "with the intent to incite", "causing a danger",
  "knowing" and similar elements are Boolean inputs found by the national court.
* Art. 11: for financing of Arts. 5 to 8 and 10, the Directive does not dispense with actual use
  or with knowledge of the specific offence; the minimum duty is therefore modelled as owed in all
  cases only for Arts. 3, 4 and 9, and otherwise when use and knowledge are proven.
* Art. 15(2): sentences are statutory maximum custodial sentences in months; life imprisonment is
  represented by the national cap `nationalMax`. "Already the maximum possible" is read as
  `nationalMax ≤ ordinaryMax`.
* Art. 24(1): for acts committed outside its territory a Member State may, but need not, make the
  investigation depend on a report.
* Arts. 24(3) and 26(2): the State where the offence was committed owes all three services of
  Art. 24(3); a State of residence, for an offence committed elsewhere, owes under Art. 26(2) only
  points (a) and (b) (a contrario reading; other acts may require more).
* Art. 26(1): the Member State of the offence owes the information to every victim resident in
  another Member State; the cooperation duty is not modelled.
-/

namespace EuLaw.CriminalProcedure.Terrorism

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.VictimsRights (Claimant isVictim legalAidAccess)

/-! ## Dates, addressees and replacement (Arts. 27 to 31) -/

/-- Art. 30: publication in OJ L 88 of 31 March 2017. -/
def publication : Date := ⟨2017, 3, 31⟩

/-- Art. 30: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication
    (some .twentiethDay)

/-- Art. 28(1): transposition deadline, 8 September 2018. -/
def transpositionDeadline : Date := ⟨2018, 9, 8⟩

/-- Art. 29(1): Commission report on transposition by 8 March 2020. -/
def complianceReportDue : Date := ⟨2020, 3, 8⟩

/-- Art. 29(2): Commission evaluation report by 8 September 2021. -/
def evaluationReportDue : Date := ⟨2021, 9, 8⟩

/-- Art. 30: the Directive entered into force on 20 April 2017. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2017, 4, 20⟩ := by decide

/-- Arts. 28 to 30: the dates are in chronological order. -/
theorem dates_in_order :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < complianceReportDue ∧
      complianceReportDue < evaluationReportDue := by
  decide

/-- Art. 31 with recitals 41 and 42: Denmark (Protocol No 22) and Ireland (Protocol No 21) are
    not bound. -/
def bound : State → Bool
  | .denmark => false
  | .ireland => false
  | .otherMemberState => true

/-- Art. 27: Framework Decision 2002/475/JHA is replaced only for the Member States bound. -/
def frameworkDecisionReplaced (s : State) : Bool := bound s

/-- Art. 31, recitals 41 and 42: the bound Member States are those of Directive 2016/343. -/
theorem bound_eq_presumption (s : State) : bound s = s.bound := by
  cases s <;> rfl

/-! ## Definitions (Art. 2) -/

/-- Art. 2(3): facts about a group. -/
structure Group where
  /-- Art. 2(3): number of persons. -/
  members : Nat
  /-- Art. 2(3): established for a period of time. -/
  establishedForPeriod : Bool
  /-- Art. 2(3): acting in concert to commit terrorist offences. -/
  actingInConcert : Bool
  /-- Art. 2(3): randomly formed for the immediate commission of an offence. -/
  randomlyFormed : Bool
  /-- Art. 2(3): formally defined roles (not required). -/
  formalRoles : Bool
  /-- Art. 2(3): continuity of membership (not required). -/
  continuity : Bool
  /-- Art. 2(3): developed structure (not required). -/
  developedStructure : Bool
  deriving DecidableEq, Repr

/-- Art. 2(3): a terrorist group is a structured group of more than two persons, established for
    a period of time and acting in concert to commit terrorist offences. -/
def Group.isTerroristGroup (g : Group) : Bool :=
  decide (2 < g.members) && g.establishedForPeriod && g.actingInConcert && !g.randomlyFormed

/-- Art. 2(3): two persons are never a terrorist group. -/
theorem two_persons_not_group (g : Group) (h : g.members ≤ 2) : g.isTerroristGroup = false := by
  have : decide (2 < g.members) = false := by simp; omega
  simp [Group.isTerroristGroup, this]

/-- Art. 2(3): formal roles, continuity of membership and a developed structure are not needed. -/
theorem structure_not_needed (g : Group) (a b c : Bool) :
    ({ g with formalRoles := a, continuity := b, developedStructure := c } :
      Group).isTerroristGroup = g.isTerroristGroup := rfl

/-- Art. 2(2): kinds of entity. -/
inductive Entity where
  /-- An entity with legal personality under the applicable law. -/
  | withLegalPersonality
  /-- A State or a public body in the exercise of State authority. -/
  | stateOrPublicAuthority
  /-- A public international organisation. -/
  | publicInternationalOrganisation
  /-- An entity without legal personality. -/
  | noLegalPersonality
  deriving DecidableEq, Repr

/-- Art. 2(2): legal person. -/
def Entity.isLegalPerson : Entity → Bool
  | .withLegalPersonality => true
  | _ => false

/-! ## Terrorist offences (Art. 3) -/

/-- Art. 3(1)(f): explosives or weapons. -/
inductive Weapon where
  /-- Explosives. -/
  | explosives
  /-- Weapons other than chemical, biological, radiological or nuclear. -/
  | conventional
  /-- Chemical, biological, radiological or nuclear weapons. -/
  | cbrn
  deriving DecidableEq, Repr

/-- Art. 3(1)(f): the conducts listed. -/
inductive WeaponsConduct where
  /-- Manufacture. -/
  | manufacture
  /-- Possession. -/
  | possession
  /-- Acquisition. -/
  | acquisition
  /-- Transport. -/
  | transport
  /-- Supply. -/
  | supply
  /-- Use. -/
  | usage
  /-- Research (CBRN weapons only). -/
  | research
  /-- Development (CBRN weapons only). -/
  | development
  deriving DecidableEq, Repr

/-- Art. 3(1)(a) to (i): the listed intentional acts, with their own qualifiers. -/
inductive Act where
  /-- Art. 3(1)(a): attack upon a person's life; the flag records "which may cause death". -/
  | attackOnLife (mayCauseDeath : Bool)
  /-- Art. 3(1)(b): attack upon the physical integrity of a person. -/
  | attackOnPhysicalIntegrity
  /-- Art. 3(1)(c): kidnapping or hostage-taking. -/
  | kidnappingOrHostageTaking
  /-- Art. 3(1)(d): extensive destruction; the flag records "likely to endanger human life or
      result in major economic loss". -/
  | extensiveDestruction (likelyToEndangerLifeOrMajorLoss : Bool)
  /-- Art. 3(1)(e): seizure of aircraft, ships or other means of public or goods transport. -/
  | seizureOfTransport
  /-- Art. 3(1)(f): conducts concerning explosives or weapons. -/
  | weapons (w : Weapon) (c : WeaponsConduct)
  /-- Art. 3(1)(g): release of dangerous substances, fires, floods or explosions; the flag
      records an effect endangering human life. -/
  | releaseFireFloodExplosion (endangersLife : Bool)
  /-- Art. 3(1)(h): disrupting water, power or another fundamental natural resource; the flag
      records an effect endangering human life. -/
  | disruptingFundamentalResource (endangersLife : Bool)
  /-- Art. 3(1)(i): illegal system interference (Art. 4 of Directive 2013/40/EU); the flag
      records that Art. 9(3) or 9(4)(b) or (c) of that Directive applies. -/
  | systemInterference (aggravatedUnderDir2013_40 : Bool)
  /-- Art. 3(1)(i): illegal data interference (Art. 5 of Directive 2013/40/EU); the flag records
      that Art. 9(4)(c) of that Directive applies. -/
  | dataInterference (art9_4cApplies : Bool)
  deriving DecidableEq, Repr

/-- Art. 3(1)(a) to (i): whether the act meets the qualifiers of its point. -/
def Act.qualifies : Act → Bool
  | .attackOnLife d => d
  | .attackOnPhysicalIntegrity => true
  | .kidnappingOrHostageTaking => true
  | .extensiveDestruction q => q
  | .seizureOfTransport => true
  | .weapons w c =>
      match c with
      | .research | .development => w == .cbrn
      | _ => true
  | .releaseFireFloodExplosion e => e
  | .disruptingFundamentalResource e => e
  | .systemInterference a => a
  | .dataInterference a => a

/-- Art. 3(1): committing one of the acts of points (a) to (i), or threatening it (point (j)). -/
inductive Conduct where
  /-- Art. 3(1)(a) to (i): committing the act. -/
  | commit (a : Act)
  /-- Art. 3(1)(j): threatening to commit the act. -/
  | threaten (a : Act)
  deriving DecidableEq, Repr

/-- Art. 3(1): the act committed or threatened. -/
def Conduct.act : Conduct → Act
  | .commit a => a
  | .threaten a => a

/-- Art. 3(2): the three terrorist aims. -/
inductive Aim where
  /-- Art. 3(2)(a): seriously intimidating a population. -/
  | intimidatePopulation
  /-- Art. 3(2)(b): unduly compelling a government or an international organisation to perform
      or abstain from performing any act. -/
  | compelGovernment
  /-- Art. 3(2)(c): seriously destabilising or destroying the fundamental political,
      constitutional, economic or social structures of a country or an international
      organisation. -/
  | destabiliseStructures
  deriving DecidableEq, Repr

/-- Art. 3: the facts of a candidate terrorist offence. -/
structure Art3Facts where
  /-- Art. 3(1): the act committed or threatened. -/
  conduct : Conduct
  /-- Art. 3(1): the act is intentional. -/
  intentional : Bool
  /-- Art. 3(1): the act is defined as an offence under national law. -/
  offenceUnderNationalLaw : Bool
  /-- Art. 3(1): given its nature or context, it may seriously damage a country or an
      international organisation. -/
  maySeriouslyDamage : Bool
  /-- Art. 3(2): the aims pursued (empty if none). -/
  aims : List Aim
  deriving DecidableEq, Repr

/-- Art. 3: the act is a terrorist offence. -/
def isTerroristOffence (f : Art3Facts) : Bool :=
  f.intentional && f.offenceUnderNationalLaw && f.maySeriouslyDamage &&
    f.conduct.act.qualifies && !f.aims.isEmpty

/-- Art. 3(1) and (2): an act committed without any of the three aims is never a terrorist
    offence. -/
theorem no_aim_not_terrorist (f : Art3Facts) (h : f.aims = []) :
    isTerroristOffence f = false := by
  simp [isTerroristOffence, h]

/-- Art. 3(1): an unintentional act is never a terrorist offence, whatever its aim. -/
theorem unintentional_not_terrorist (f : Art3Facts) (h : f.intentional = false) :
    isTerroristOffence f = false := by
  simp [isTerroristOffence, h]

/-- Art. 3(1): an act that is not an offence under national law is not a terrorist offence. -/
theorem not_national_offence_not_terrorist (f : Art3Facts) (h : f.offenceUnderNationalLaw = false) :
    isTerroristOffence f = false := by
  simp [isTerroristOffence, h]

/-- Art. 3(2): pursuing a further aim never removes the terrorist character. -/
theorem more_aims_mono (f : Art3Facts) (a : Aim) (h : isTerroristOffence f = true) :
    isTerroristOffence { f with aims := a :: f.aims } = true := by
  simp_all [isTerroristOffence]

/-- Art. 3(1)(j): a threat qualifies exactly when the threatened act would. -/
theorem threat_like_act (f : Art3Facts) (a : Act) (h : f.conduct = .commit a) :
    isTerroristOffence { f with conduct := .threaten a } = isTerroristOffence f := by
  simp [isTerroristOffence, Conduct.act, h]

/-- Art. 3(1)(f): research into conventional weapons is not listed (only CBRN weapons). -/
theorem research_only_cbrn :
    (Act.weapons .conventional .research).qualifies = false ∧
      (Act.weapons .cbrn .research).qualifies = true := by
  decide

/-! ## Offences (Arts. 3 to 12) -/

/-- Arts. 3 to 12: the offences of the Directive. -/
inductive Offence where
  /-- Art. 3: a terrorist offence, committed or threatened. -/
  | terrorist (c : Conduct)
  /-- Art. 4(a): directing a terrorist group. -/
  | directing
  /-- Art. 4(b): participating in the activities of a terrorist group. -/
  | participating
  /-- Art. 5: public provocation to commit a terrorist offence. -/
  | provocation
  /-- Art. 6: recruitment for terrorism. -/
  | recruitment
  /-- Art. 7: providing training for terrorism. -/
  | providingTraining
  /-- Art. 8: receiving training for terrorism. -/
  | receivingTraining
  /-- Art. 9(1): travelling to another country for the purpose of terrorism. -/
  | travelAbroad
  /-- Art. 9(2)(a): travelling to the Member State for the purpose of terrorism. -/
  | travelInto
  /-- Art. 9(2)(b): preparatory acts by a person entering the Member State. -/
  | preparatoryActsOnEntry
  /-- Art. 10: organising or otherwise facilitating travelling. -/
  | facilitatingTravel
  /-- Art. 11: terrorist financing. -/
  | financing
  /-- Art. 12(a): aggravated theft. -/
  | aggravatedTheft
  /-- Art. 12(b): extortion. -/
  | extortion
  /-- Art. 12(c): drawing up or using false administrative documents. -/
  | falseDocuments
  deriving DecidableEq, Repr

/-- Arts. 3 to 12: the article laying down the offence. -/
def Offence.article : Offence → Nat
  | .terrorist _ => 3
  | .directing | .participating => 4
  | .provocation => 5
  | .recruitment => 6
  | .providingTraining => 7
  | .receivingTraining => 8
  | .travelAbroad | .travelInto | .preparatoryActsOnEntry => 9
  | .facilitatingTravel => 10
  | .financing => 11
  | .aggravatedTheft | .extortion | .falseDocuments => 12

/-- Helper for Arts. 3 to 12: every offence is laid down in Arts. 3 to 12. -/
theorem article_range (o : Offence) : 3 ≤ o.article ∧ o.article ≤ 12 := by
  cases o <;> simp [Offence.article]

/-- Arts. 5 to 8 and 12(c): an offence listed in points (a) to (i) of Art. 3(1) (so not a
    threat under point (j)). -/
def Offence.isArt3aToI : Offence → Bool
  | .terrorist (.commit _) => true
  | _ => false

/-- Art. 5 (and Arts. 7, 8): the offences whose incitement or training is targeted. -/
def targetArt5 (o : Offence) : Bool := o.isArt3aToI

/-- Art. 6: points (a) to (i) of Art. 3(1), or Art. 4. -/
def targetArt6 (o : Offence) : Bool :=
  o.isArt3aToI || o == .directing || o == .participating

/-- Art. 9(1) and 9(2)(a): Art. 3, participation under Art. 4, or Arts. 7 and 8. -/
def targetArt9 : Offence → Bool
  | .terrorist _ => true
  | .participating | .providingTraining | .receivingTraining => true
  | _ => false

/-- Art. 10: travelling as referred to in Art. 9(1) and 9(2)(a). -/
def targetArt10 (o : Offence) : Bool := o == .travelAbroad || o == .travelInto

/-- Art. 11(1): the offences of Arts. 3 to 10. -/
def targetArt11 (o : Offence) : Bool := decide (o.article ≤ 10)

/-- Art. 11(2): for Arts. 3, 4 and 9 neither actual use nor knowledge of the specific offence is
    required. -/
def art11_2Applies (o : Offence) : Bool := [3, 4, 9].contains o.article

/-- Art. 12(a) and (b): any offence listed in Art. 3. -/
def targetArt12ab (o : Offence) : Bool := o.article == 3

/-- Art. 12(c): points (a) to (i) of Art. 3(1), point (b) of Art. 4, and Art. 9. -/
def targetArt12c (o : Offence) : Bool :=
  o.isArt3aToI || o == .participating || o.article == 9

/-- Art. 6 targets everything Art. 5 targets, and more (Art. 4). -/
theorem targetArt5_sub_art6 (o : Offence) (h : targetArt5 o = true) : targetArt6 o = true := by
  simp [targetArt5] at h
  simp [targetArt6, h]

/-- Arts. 5 and 9: a threat (Art. 3(1)(j)) is not a target of Art. 5 but is one of Art. 9. -/
theorem threat_targets (a : Act) :
    targetArt5 (.terrorist (.threaten a)) = false ∧
      targetArt9 (.terrorist (.threaten a)) = true := by
  exact ⟨rfl, rfl⟩

/-! ### Art. 4: offences relating to a terrorist group -/

/-- Art. 4: the facts of a group offence. -/
structure Art4Facts where
  /-- Art. 4: directing (true) or participating (false). -/
  directing : Bool
  /-- Art. 2(3): the group. -/
  group : Group
  /-- Art. 4: committed intentionally. -/
  intentional : Bool
  /-- Art. 4(b): knowledge that the participation will contribute to the group's criminal
      activities. -/
  knowsContribution : Bool
  deriving DecidableEq, Repr

/-- Art. 4: the act is punishable. -/
def art4Offence (f : Art4Facts) : Bool :=
  f.group.isTerroristGroup && f.intentional && (f.directing || f.knowsContribution)

/-- Art. 4(b): participation without knowledge of the contribution is not punishable. -/
theorem participation_needs_knowledge (f : Art4Facts) (h1 : f.directing = false)
    (h2 : f.knowsContribution = false) : art4Offence f = false := by
  simp [art4Offence, h1, h2]

/-! ### Arts. 5 to 8 -/

/-- Art. 5: facts of a public provocation. -/
structure Provocation where
  /-- Art. 5: distribution or making available, online or offline, of a message to the public. -/
  messageToPublic : Bool
  /-- Art. 5: the offence whose commission is incited. -/
  incited : Offence
  /-- Art. 5: intent to incite. -/
  intentToIncite : Bool
  /-- Art. 5: the conduct directly or indirectly (such as by glorification) advocates the
      commission of terrorist offences. -/
  advocates : Bool
  /-- Art. 5: causing a danger that one or more such offences may be committed. -/
  causesDanger : Bool
  /-- Art. 5: committed intentionally. -/
  intentional : Bool
  deriving DecidableEq, Repr

/-- Art. 5: public provocation is punishable. -/
def provocationOffence (p : Provocation) : Bool :=
  p.messageToPublic && targetArt5 p.incited && p.intentToIncite && p.advocates &&
    p.causesDanger && p.intentional

/-- Art. 5: a glorifying message that causes no danger is not public provocation. -/
theorem provocation_needs_danger (p : Provocation) (h : p.causesDanger = false) :
    provocationOffence p = false := by
  simp [provocationOffence, h]

/-- Art. 6: recruitment (soliciting another person to commit or contribute). -/
def recruitmentOffence (solicits : Bool) (solicited : Offence) (intentional : Bool) : Bool :=
  solicits && targetArt6 solicited && intentional

/-- Art. 7: providing training, knowing that the skills are intended for the purpose. -/
def providingTrainingOffence (instruction : Bool) (purpose : Offence) (knowing intentional : Bool) :
    Bool :=
  instruction && targetArt5 purpose && knowing && intentional

/-- Art. 8: receiving training (no separate knowledge element). -/
def receivingTrainingOffence (instruction : Bool) (purpose : Offence) (intentional : Bool) : Bool :=
  instruction && targetArt5 purpose && intentional

/-! ### Arts. 9 and 10: travelling -/

/-- Art. 9(2): the Member State's choice (at least one must be criminalised). -/
structure Art9_2Choice where
  /-- Art. 9(2)(a): inbound travel is criminalised. -/
  inboundTravel : Bool
  /-- Art. 9(2)(b): preparatory acts on entry are criminalised. -/
  preparatoryActs : Bool
  deriving DecidableEq, Repr

/-- Art. 9(2): at least one of the two conducts is punishable. -/
def Art9_2Choice.compliant (c : Art9_2Choice) : Bool := c.inboundTravel || c.preparatoryActs

/-- Art. 9: direction of travel relative to the Member State. -/
inductive Direction where
  /-- Art. 9(1): to a country other than the Member State. -/
  | abroad
  /-- Art. 9(2)(a): to the Member State. -/
  | inbound
  deriving DecidableEq, Repr

/-- Art. 9(1) and 9(2)(a): facts of travelling for the purpose of terrorism. -/
structure Travel where
  /-- Art. 9: direction. -/
  direction : Direction
  /-- Art. 9: the offence for whose purpose the person travels. -/
  purpose : Offence
  /-- Art. 9: knowledge that the participation will contribute to the group's activities
      (relevant for the Art. 4 purpose). -/
  knowsContribution : Bool
  /-- Art. 9: committed intentionally. -/
  intentional : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1) and 9(2)(a): travelling is punishable (inbound travel only where the Member State
    chose point (a) of Art. 9(2)). -/
def travelOffence (choice : Art9_2Choice) (t : Travel) : Bool :=
  t.intentional && targetArt9 t.purpose &&
    (t.purpose != .participating || t.knowsContribution) &&
    match t.direction with
    | .abroad => true
    | .inbound => choice.inboundTravel

/-- Art. 9(2)(b): preparatory acts on entry, with the intention to commit an Art. 3 offence. -/
def preparatoryActsOffence (choice : Art9_2Choice) (intended : Offence) (intentional : Bool) :
    Bool :=
  choice.preparatoryActs && intended.article == 3 && intentional

/-- Art. 9(1): outbound travel does not depend on the Art. 9(2) choice. -/
theorem outbound_independent (c c' : Art9_2Choice) (t : Travel) (h : t.direction = .abroad) :
    travelOffence c t = travelOffence c' t := by
  simp [travelOffence, h]

/-- Art. 10: organising or facilitating travel under Art. 9(1) or 9(2)(a), knowing the purpose. -/
def facilitationOffence (assists : Bool) (travel : Offence) (knowing intentional : Bool) : Bool :=
  assists && targetArt10 travel && knowing && intentional

/-- Art. 10: facilitating the preparatory acts of Art. 9(2)(b) is not covered. -/
theorem facilitation_not_preparatory (a k i : Bool) :
    facilitationOffence a .preparatoryActsOnEntry k i = false := by
  simp [facilitationOffence, targetArt10]

/-! ### Art. 11: terrorist financing -/

/-- Art. 11: facts of financing. -/
structure Financing where
  /-- Art. 11(1): providing or collecting funds, by any means, directly or indirectly. -/
  providesOrCollects : Bool
  /-- Art. 11(1): the offence financed. -/
  target : Offence
  /-- Art. 11(1): intention that the funds be used, or knowledge that they are to be used. -/
  intentOrKnowledge : Bool
  /-- Art. 11(2): the funds were in fact used. -/
  fundsUsed : Bool
  /-- Art. 11(2): the offender knows the specific offence. -/
  knowsSpecificOffence : Bool
  /-- Art. 11(1): committed intentionally. -/
  intentional : Bool
  deriving DecidableEq, Repr

/-- Art. 11: the minimum the Member State must make punishable. -/
def financingOffence (f : Financing) : Bool :=
  f.providesOrCollects && targetArt11 f.target && f.intentOrKnowledge && f.intentional &&
    (art11_2Applies f.target || (f.fundsUsed && f.knowsSpecificOffence))

/-- Art. 11(2): financing an Art. 3 offence is punishable although the funds were never used and
    the specific offence is unknown. -/
theorem financing_art3_unused (f : Financing) (c : Conduct) (h1 : f.target = .terrorist c)
    (h2 : f.providesOrCollects = true) (h3 : f.intentOrKnowledge = true)
    (h4 : f.intentional = true) : financingOffence f = true := by
  simp [financingOffence, h1, h2, h3, h4, targetArt11, art11_2Applies, Offence.article]

/-- Art. 11(1): financing Art. 12 offences is not covered. -/
theorem financing_not_art12 (f : Financing) (h : f.target.article = 12) :
    financingOffence f = false := by
  simp [financingOffence, targetArt11, h]

/-! ### Art. 12: other offences -/

/-- Art. 12: the three other offences. -/
inductive OtherKind where
  /-- Art. 12(a): aggravated theft. -/
  | aggravatedTheft
  /-- Art. 12(b): extortion. -/
  | extortion
  /-- Art. 12(c): false administrative documents. -/
  | falseDocuments
  deriving DecidableEq, Repr

/-- Art. 12: committed intentionally with a view to the listed offences. -/
def otherOffence (k : OtherKind) (withAViewTo : Offence) (intentional : Bool) : Bool :=
  intentional &&
    match k with
    | .aggravatedTheft | .extortion => targetArt12ab withAViewTo
    | .falseDocuments => targetArt12c withAViewTo

/-- Art. 12: extortion with a view to a threat (Art. 3(1)(j)) is covered; false documents for it
    are not. -/
theorem art12_threat (a : Act) :
    otherOffence .extortion (.terrorist (.threaten a)) true = true ∧
      otherOffence .falseDocuments (.terrorist (.threaten a)) true = false := by
  exact ⟨rfl, rfl⟩

/-! ## Relationship and ancillary liability (Arts. 13 and 14) -/

/-- Art. 13: whether national law may require that a terrorist offence be actually committed
    (never for Art. 4 and Title III). -/
def commissionMayBeRequired (o : Offence) : Bool := o.article == 3

/-- Art. 13: whether national law may require a link to another specific offence (not for
    Arts. 5 to 10 and 12). -/
def specificLinkMayBeRequired (o : Offence) : Bool :=
  !([5, 6, 7, 8, 9, 10, 12].contains o.article)

/-- Art. 13: Art. 11 is not in the list of offences needing no link (but see Art. 11(2)). -/
theorem art13_omits_financing : specificLinkMayBeRequired .financing = true := rfl

/-- Art. 14: mode of liability. -/
inductive Mode where
  /-- Arts. 3 to 12: the principal offence. -/
  | principal
  /-- Art. 14(1): aiding and abetting. -/
  | aiding
  /-- Art. 14(2): inciting. -/
  | inciting
  /-- Art. 14(3): attempting. -/
  | attempting
  deriving DecidableEq, Repr

/-- Art. 14(1): aiding and abetting Arts. 3 to 8, 11 and 12. -/
def aidingPunishable (o : Offence) : Bool := [3, 4, 5, 6, 7, 8, 11, 12].contains o.article

/-- Art. 14(2): inciting Arts. 3 to 12. -/
def incitingPunishable (o : Offence) : Bool := decide (3 ≤ o.article ∧ o.article ≤ 12)

/-- Art. 14(3): attempting Arts. 3, 6, 7, 9(1), 9(2)(a), 11 and 12, except possession under
    Art. 3(1)(f) and threats under Art. 3(1)(j). -/
def attemptPunishable : Offence → Bool
  | .terrorist (.threaten _) => false
  | .terrorist (.commit (.weapons _ .possession)) => false
  | .terrorist (.commit _) => true
  | .recruitment | .providingTraining | .travelAbroad | .travelInto => true
  | .financing | .aggravatedTheft | .extortion | .falseDocuments => true
  | _ => false

/-- Arts. 3 to 12 and 14: whether the offence in that mode must be punishable. -/
def punishable (o : Offence) : Mode → Bool
  | .principal => true
  | .aiding => aidingPunishable o
  | .inciting => incitingPunishable o
  | .attempting => attemptPunishable o

/-- Art. 14(2): inciting is punishable for every offence of Arts. 3 to 12. -/
theorem inciting_all (o : Offence) : punishable o .inciting = true := by
  have := article_range o
  simp [punishable, incitingPunishable]
  omega

/-- Art. 14(3): no attempt for Arts. 4, 5, 8, 9(2)(b) and 10. -/
theorem no_attempt_list :
    attemptPunishable .directing = false ∧ attemptPunishable .participating = false ∧
      attemptPunishable .provocation = false ∧ attemptPunishable .receivingTraining = false ∧
      attemptPunishable .preparatoryActsOnEntry = false ∧
      attemptPunishable .facilitatingTravel = false := by
  decide

/-- Art. 14(3): an attempt to threaten (Art. 3(1)(j)) is never required to be punishable. -/
theorem no_attempt_threat (a : Act) : attemptPunishable (.terrorist (.threaten a)) = false := rfl

/-- Art. 14(1): no aiding and abetting for Arts. 9 and 10. -/
theorem no_aiding_travel :
    aidingPunishable .travelAbroad = false ∧ aidingPunishable .facilitatingTravel = false := by
  decide

/-- Art. 14: an attempt is punishable only where aiding is also punishable, except for Art. 9. -/
theorem attempt_sub_aiding (o : Offence) (h : attemptPunishable o = true) (h9 : o.article ≠ 9) :
    aidingPunishable o = true := by
  cases o with
  | terrorist c => rfl
  | _ => simp_all [attemptPunishable, Offence.article] <;> rfl

/-! ## Penalties (Arts. 15 and 16) -/

/-- Art. 15(2): statutory maximum custodial sentences in months. -/
structure Art15_2 where
  /-- Sentence for the offence without the terrorist intent. -/
  ordinaryMax : Nat
  /-- Sentence for the terrorist offence. -/
  terroristMax : Nat
  /-- The maximum possible sentence under national law. -/
  nationalMax : Nat
  deriving DecidableEq, Repr

/-- Art. 15(2): heavier sentences, unless the ordinary sentence is already the maximum. -/
def Art15_2.compliant (s : Art15_2) : Bool :=
  decide (s.ordinaryMax < s.terroristMax) || decide (s.nationalMax ≤ s.ordinaryMax)

/-- Art. 15(2): the offences and modes to which the heavier sentence applies (Art. 3, and
    Art. 14 offences insofar as they relate to terrorist offences). -/
def art15_2Applies (o : Offence) (m : Mode) : Bool := o.article == 3 && punishable o m

/-- Art. 15(2): a compliant terrorist maximum built from the ordinary one: an uplift of at least
    one month, capped at the national maximum. -/
def aggravatedMax (ordinaryMax uplift nationalMax : Nat) : Nat :=
  if ordinaryMax < nationalMax then min nationalMax (ordinaryMax + uplift + 1) else ordinaryMax

/-- Art. 15(2): below the national cap the terrorist sentence is strictly heavier, by
    construction. -/
theorem aggravatedMax_gt {o u n : Nat} (h : o < n) : o < aggravatedMax o u n := by
  unfold aggravatedMax
  split
  · rw [Nat.min_def]; split <;> omega
  · omega

/-- Art. 15(2): the construction never exceeds the national maximum. -/
theorem aggravatedMax_le {o u n : Nat} (h : o ≤ n) : aggravatedMax o u n ≤ n := by
  unfold aggravatedMax
  split
  · rw [Nat.min_def]; split <;> omega
  · omega

/-- Art. 15(2): the construction is always compliant. -/
theorem aggravatedMax_compliant (o u n : Nat) :
    (Art15_2.mk o (aggravatedMax o u n) n).compliant = true := by
  simp only [Art15_2.compliant, Bool.or_eq_true, decide_eq_true_eq]
  by_cases h : o < n
  · exact Or.inl (aggravatedMax_gt h)
  · exact Or.inr (by omega)

/-- Art. 15(2): an equal sentence below the national cap is not compliant. -/
theorem equal_below_cap_fails (o n : Nat) (h : o < n) : (Art15_2.mk o o n).compliant = false := by
  simp [Art15_2.compliant]
  omega

/-- Art. 15(2), counterexample to "always strictly heavier": at the national maximum an equal
    sentence is compliant. -/
theorem at_cap_equal_ok (n : Nat) : (Art15_2.mk n n n).compliant = true := by
  simp [Art15_2.compliant]

/-- Art. 15(3): floor (in months) of the statutory maximum sentence for Art. 4 offences. -/
def art15_3Floor : Offence → Option Nat
  | .directing => some (15 * 12)
  | .participating => some (8 * 12)
  | _ => none

/-- Art. 15(3), second sentence: a threat under Art. 3(1)(j) by a person directing a terrorist
    group, floor of the maximum sentence in months. -/
def threatByDirectorFloor : Nat := 8 * 12

/-- Art. 15(3): the statutory maximum `statMax` (months) is high enough. -/
def art15_3Compliant (o : Offence) (byDirector : Bool) (statMax : Nat) : Bool :=
  match o with
  | .terrorist (.threaten _) => !byDirector || decide (threatByDirectorFloor ≤ statMax)
  | _ =>
    match art15_3Floor o with
    | some f => decide (f ≤ statMax)
    | none => true

/-- Art. 15(3): the floor for directing exceeds that for participating. -/
theorem directing_floor_gt :
    (art15_3Floor .participating).getD 0 < (art15_3Floor .directing).getD 0 := by
  decide

/-- Art. 15(3): compliance is monotone in the statutory maximum. -/
theorem art15_3_mono (o : Offence) (b : Bool) {m m' : Nat} (hm : m ≤ m')
    (h : art15_3Compliant o b m = true) : art15_3Compliant o b m' = true := by
  cases o with
  | terrorist c =>
    cases c with
    | commit a => simp [art15_3Compliant, art15_3Floor]
    | threaten a =>
      cases b with
      | false => rfl
      | true =>
        simp only [art15_3Compliant, Bool.not_true, Bool.false_or, decide_eq_true_eq] at h ⊢
        exact Nat.le_trans h hm
  | directing =>
    simp only [art15_3Compliant, art15_3Floor, decide_eq_true_eq] at h ⊢
    omega
  | participating =>
    simp only [art15_3Compliant, art15_3Floor, decide_eq_true_eq] at h ⊢
    omega
  | _ => simp [art15_3Compliant, art15_3Floor]

/-- Art. 15(4): a child target of Arts. 6 or 7 may be taken into account in sentencing. -/
def childMayAggravate (o : Offence) (directedTowardsChild : Bool) : Bool :=
  directedTowardsChild && (o == .recruitment || o == .providingTraining)

/-- Art. 16(b): what the information helps the authorities do. -/
inductive Help where
  /-- Art. 16(b)(i): prevent or mitigate the effects of the offence. -/
  | preventOrMitigate
  /-- Art. 16(b)(ii): identify or bring to justice the other offenders. -/
  | identifyOffenders
  /-- Art. 16(b)(iii): find evidence. -/
  | findEvidence
  /-- Art. 16(b)(iv): prevent further offences of Arts. 3 to 12 and 14. -/
  | preventFurtherOffences
  deriving DecidableEq, Repr

/-- Art. 16: the offender's cooperation. -/
structure Cooperation where
  /-- Art. 16(a): renounces terrorist activity. -/
  renounces : Bool
  /-- Art. 16(b): information the authorities would not otherwise have been able to obtain. -/
  unobtainableInformation : Bool
  /-- Art. 16(b): what that information helps to do. -/
  helps : List Help
  deriving DecidableEq, Repr

/-- Art. 16: the penalty may be reduced, if the Member State has used the option. -/
def mayReduce (optionUsed : Bool) (c : Cooperation) : Bool :=
  optionUsed && c.renounces && c.unobtainableInformation && !c.helps.isEmpty

/-- Art. 16: renunciation alone never suffices ((a) and (b) are cumulative). -/
theorem renunciation_alone (b : Bool) (c : Cooperation) (h : c.unobtainableInformation = false) :
    mayReduce b c = false := by
  simp [mayReduce, h]

/-! ## Legal persons (Arts. 17 and 18) -/

/-- Art. 17(1): basis of a leading position. -/
inductive LeadingBasis where
  /-- Art. 17(1)(a): power of representation. -/
  | representation
  /-- Art. 17(1)(b): authority to take decisions. -/
  | decisions
  /-- Art. 17(1)(c): authority to exercise control. -/
  | control
  deriving DecidableEq, Repr

/-- Art. 17: facts for the liability of a legal person. -/
structure LegalPersonFacts where
  /-- Art. 2(2): the entity. -/
  entity : Entity
  /-- Art. 17: the offence committed. -/
  offence : Offence
  /-- Art. 17: the mode (Art. 14 included). -/
  mode : Mode
  /-- Art. 17: committed for the benefit of the legal person. -/
  forBenefit : Bool
  /-- Art. 17(1): the perpetrator's leading position, if any. -/
  leadingPosition : Option LeadingBasis
  /-- Art. 17(2): committed by a person under its authority, made possible by lack of
      supervision or control by a person in a leading position. -/
  lackOfSupervision : Bool
  deriving DecidableEq, Repr

/-- Art. 17(1) and (2): the legal person can be held liable. -/
def legalPersonLiable (f : LegalPersonFacts) : Bool :=
  f.entity.isLegalPerson && punishable f.offence f.mode && f.forBenefit &&
    (f.leadingPosition.isSome || f.lackOfSupervision)

/-- Art. 2(2) and Art. 17: a State body exercising State authority is never liable. -/
theorem state_not_liable (f : LegalPersonFacts) (h : f.entity = .stateOrPublicAuthority) :
    legalPersonLiable f = false := by
  simp [legalPersonLiable, h, Entity.isLegalPerson]

/-- Art. 17(3): liability of the legal person does not exclude proceedings against the natural
    persons involved. -/
def naturalPersonsProsecutable (_legalPersonLiable : Bool) : Bool := true

/-- Art. 18: sanctions for legal persons. -/
inductive Sanction where
  /-- Art. 18: criminal or non-criminal fines (mandatory). -/
  | fine
  /-- Art. 18(a): exclusion from public benefits or aid. -/
  | exclusionFromBenefits
  /-- Art. 18(b): disqualification from commercial activities. -/
  | disqualification
  /-- Art. 18(c): judicial supervision. -/
  | judicialSupervision
  /-- Art. 18(d): judicial winding-up. -/
  | windingUp
  /-- Art. 18(e): closure of establishments used for the offence. -/
  | closure
  deriving DecidableEq, Repr

/-- Art. 18: the sanctions available include fines; the other five are optional. -/
def art18Compliant (available : List Sanction) : Bool := available.contains .fine

/-! ## Jurisdiction (Art. 19) -/

/-- Art. 19(1) and (4): connecting facts, seen from one Member State. -/
structure JurisdictionFacts where
  /-- Art. 19(1)(a): committed in whole or in part in its territory. -/
  inTerritory : Bool
  /-- Art. 19(1)(b): on board a vessel flying its flag or an aircraft registered there. -/
  flagVesselOrAircraft : Bool
  /-- Art. 19(1)(c): the offender is a national or resident. -/
  offenderNationalOrResident : Bool
  /-- Art. 19(1)(d): for the benefit of a legal person established in its territory. -/
  benefitOfLocalLegalPerson : Bool
  /-- Art. 19(1)(e): against its institutions or people, or a Union body based there. -/
  againstInstitutionsOrPeople : Bool
  /-- Art. 19(4): it refuses to surrender or extradite the person. -/
  refusesSurrender : Bool
  /-- Art. 19(5): the terrorist group is based in its territory (irrelevant). -/
  groupBasedInTerritory : Bool
  deriving DecidableEq, Repr

/-- Art. 19(1) and (4): the Member State must establish jurisdiction. -/
def jurisdictionMandatory (o : Offence) (m : Mode) (f : JurisdictionFacts) : Bool :=
  punishable o m &&
    (f.inTerritory || f.flagVesselOrAircraft || f.offenderNationalOrResident ||
      f.benefitOfLocalLegalPerson || f.againstInstitutionsOrPeople || f.refusesSurrender)

/-- Art. 19(5): Art. 4 and Art. 14 offences committed in the territory fall within jurisdiction
    wherever the group is based. -/
theorem group_base_irrelevant (o : Offence) (m : Mode) (f : JurisdictionFacts)
    (hp : punishable o m = true) (ht : f.inTerritory = true) (b : Bool) :
    jurisdictionMandatory o m { f with groupBasedInTerritory := b } = true := by
  simp [jurisdictionMandatory, hp, ht]

/-- Art. 19(2): optional extension for Art. 7 training given to its nationals or residents, where
    Art. 19(1) does not apply. -/
def mayExtendTraining (o : Offence) (trainsNationalsOrResidents : Bool) (f : JurisdictionFacts) :
    Bool :=
  o == .providingTraining && trainsNationalsOrResidents &&
    !(f.inTerritory || f.flagVesselOrAircraft || f.offenderNationalOrResident ||
      f.benefitOfLocalLegalPerson || f.againstInstitutionsOrPeople)

/-- Art. 19(1), second subparagraph: optional extension to offences in another Member State. -/
def mayExtendToOtherMemberState (committedInAnotherMemberState : Bool) : Bool :=
  committedInAnotherMemberState

/-- Art. 19(3): factors taken into account (no order of priority is laid down). -/
inductive CoordinationFactor where
  /-- Art. 19(3)(a): territory where the offence was committed. -/
  | territory
  /-- Art. 19(3)(b): nationality or residence of the offender. -/
  | offenderNationality
  /-- Art. 19(3)(c): country of origin of the victims. -/
  | victimsOrigin
  /-- Art. 19(3)(d): territory where the offender was found. -/
  | offenderFound
  deriving DecidableEq, Repr

/-- Art. 19(3): the factors pointing to a Member State. -/
def factorsFor (territory nationality victims found : Bool) : List CoordinationFactor :=
  (if territory then [.territory] else []) ++ (if nationality then [.offenderNationality] else []) ++
    (if victims then [.victimsOrigin] else []) ++ (if found then [.offenderFound] else [])

/-- Art. 19(3): at most four factors point to a Member State. -/
theorem factorsFor_length (a b c d : Bool) : (factorsFor a b c d).length ≤ 4 := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-! ## Online content (Art. 21) and information sharing (Art. 22) -/

/-- Art. 21(1): where the Art. 5 content is hosted. -/
inductive Hosting where
  /-- Hosted in the Member State's territory. -/
  | inTerritory
  /-- Hosted outside it. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 21(1): the Member State must ensure prompt removal (content hosted in its territory). -/
def removalRequired (isArt5Content : Bool) (h : Hosting) : Bool :=
  isArt5Content && h == .inTerritory

/-- Art. 21(1): the Member State must endeavour to obtain removal (content hosted outside). -/
def endeavourRequired (isArt5Content : Bool) (h : Hosting) : Bool :=
  isArt5Content && h == .outside

/-- Art. 21(2): blocking access is permitted (never required) where removal at source is not
    feasible. -/
def blockingPermitted (isArt5Content removalAtSourceFeasible : Bool) : Bool :=
  isArt5Content && !removalAtSourceFeasible

/-- Art. 21(3): safeguards for removal and blocking. -/
structure Safeguards where
  /-- Art. 21(3): transparent procedures. -/
  transparentProcedure : Bool
  /-- Art. 21(3): limited to what is necessary and proportionate. -/
  necessaryAndProportionate : Bool
  /-- Art. 21(3): users informed of the reason. -/
  usersInformed : Bool
  /-- Art. 21(3): possibility of judicial redress. -/
  judicialRedress : Bool
  deriving DecidableEq, Repr

/-- Art. 21(3): the measure has adequate safeguards. -/
def Safeguards.adequate (s : Safeguards) : Bool :=
  s.transparentProcedure && s.necessaryAndProportionate && s.usersInformed && s.judicialRedress

/-- Art. 21(3): without judicial redress the safeguards are never adequate. -/
theorem redress_required (s : Safeguards) (h : s.judicialRedress = false) : s.adequate = false := by
  simp [Safeguards.adequate, h]

/-- Art. 22(2): Art. 2(6) and (7) of Decision 2005/671/JHA as inserted by Art. 22 (2017 wording;
    the 2023 amendments of that Decision are not modelled): the information must be shared unless
    one of the three exceptions applies. -/
def sharingRequired (couldBeUsed jeopardisesInvestigation jeopardisesSafety
    contraryToEssentialSecurity : Bool) : Bool :=
  couldBeUsed && !jeopardisesInvestigation && !jeopardisesSafety && !contraryToEssentialSecurity

/-! ## Victims of terrorism (Arts. 24 to 26) -/

/-- Recital 27 with Art. 2 of Directive 2012/29/EU: a victim of terrorism is a victim of a
    terrorist offence. -/
def isVictimOfTerrorism (c : Claimant) (f : Art3Facts) : Bool :=
  isTerroristOffence f && isVictim c

/-- Recital 27 and Art. 3: there is no victim of terrorism without a terrorist aim. -/
theorem no_aim_no_victim (c : Claimant) (f : Art3Facts) (h : f.aims = []) :
    isVictimOfTerrorism c f = false := by
  simp [isVictimOfTerrorism, no_aim_not_terrorist f h]

/-- Art. 24(1): the investigation may be made dependent on a victim's report only for acts
    committed outside the territory. -/
def reportMayBeRequired (committedOnTerritory : Bool) : Bool := !committedOnTerritory

/-- Art. 24(3): the minimum support services. -/
inductive Service where
  /-- Art. 24(3)(a): emotional and psychological support. -/
  | emotionalSupport
  /-- Art. 24(3)(b): advice and information on legal, practical or financial matters. -/
  | adviceAndInformation
  /-- Art. 24(3)(c): assistance with compensation claims. -/
  | compensationAssistance
  deriving DecidableEq, Repr

/-- Art. 24(3): all three services. -/
def art24Services : List Service := [.emotionalSupport, .adviceAndInformation, .compensationAssistance]

/-- Arts. 24(2), (3) and (5): the support offered to victims of terrorism. -/
structure SupportOffer where
  /-- Art. 24(3): services offered. -/
  services : List Service
  /-- Art. 24(3): confidential. -/
  confidential : Bool
  /-- Art. 24(3): free of charge. -/
  freeOfCharge : Bool
  /-- Art. 24(3): easily accessible to all victims of terrorism. -/
  easilyAccessible : Bool
  /-- Art. 24(2): available immediately after the attack and for as long as necessary. -/
  immediateAndLasting : Bool
  /-- Art. 24(5): adequate medical treatment immediately and for as long as necessary. -/
  medicalTreatment : Bool
  deriving DecidableEq, Repr

/-- Art. 24(2), (3) and (5): the offer is compliant. -/
def SupportOffer.compliant (s : SupportOffer) : Bool :=
  art24Services.all s.services.contains && s.confidential && s.freeOfCharge &&
    s.easilyAccessible && s.immediateAndLasting && s.medicalTreatment

/-- Art. 24(3): an offer without compensation assistance is not compliant. -/
theorem compensation_needed (s : SupportOffer) (h : s.services.contains .compensationAssistance = false) :
    s.compliant = false := by
  unfold SupportOffer.compliant
  simp only [art24Services, List.all_cons, List.all_nil, h, Bool.and_false, Bool.false_and]

/-- Art. 24(6): legal aid under Art. 13 of Directive 2012/29/EU, where the victim is a party. -/
def terrorismLegalAid (partyToProceedings : Bool) : Bool := legalAidAccess partyToProceedings

/-- Art. 25: the protection assessment. -/
structure ProtectionAssessment where
  /-- Art. 25: particular attention to the risk of intimidation and retaliation. -/
  intimidationAndRetaliation : Bool
  /-- Art. 25: particular attention to dignity and physical integrity, including during
      questioning and testifying. -/
  dignityAndIntegrity : Bool
  deriving DecidableEq, Repr

/-- Art. 25: the assessment pays the required particular attention. -/
def ProtectionAssessment.compliant (p : ProtectionAssessment) : Bool :=
  p.intimidationAndRetaliation && p.dignityAndIntegrity

/-- Arts. 24(3) and 26(2): the services a Member State owes to a victim of terrorism, given
    whether the offence was committed there and whether the victim resides there. -/
def servicesOwed (offenceHere residentHere : Bool) : List Service :=
  if offenceHere then art24Services
  else if residentHere then [.emotionalSupport, .adviceAndInformation]
  else []

/-- Art. 26(2): compensation assistance is not owed under Art. 26(2) by the State of residence
    for an attack abroad. -/
theorem residence_no_compensation :
    Service.compensationAssistance ∉ servicesOwed false true := by
  decide

/-- Art. 26(2): the State of residence owes points (a) and (b) of Art. 24(3). -/
theorem residence_owes_ab :
    servicesOwed false true = [.emotionalSupport, .adviceAndInformation] := rfl

/-- Art. 26(1): the State of the offence informs victims resident in another Member State of
    their rights, support services and compensation schemes. -/
def crossBorderInformationOwed (offenceHere residentElsewhere : Bool) : Bool :=
  offenceHere && residentElsewhere

/-- Arts. 24(3) and 26(2): what the State of residence owes is part of what the State of the
    offence owes. -/
theorem residence_sub_offence (s : Service) (h : s ∈ servicesOwed false true) :
    s ∈ servicesOwed true false := by
  simp [servicesOwed, art24Services] at h ⊢
  rcases h with h | h <;> simp [h]

end EuLaw.CriminalProcedure.Terrorism
