import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Migration.LongTermResidents

/-!
# Regulation (EU) 2024/1347: the Qualification Regulation

Regulation (EU) 2024/1347 of the European Parliament and of the Council of 14 May 2024 on
standards for the qualification of third-country nationals or stateless persons as
beneficiaries of international protection, for a uniform status for refugees or for persons
eligible for subsidiary protection and for the content of the protection granted, amending
Council Directive 2003/109/EC and repealing Directive 2011/95/EU, OJ L, 2024/1347, 22.5.2024,
ELI <http://data.europa.eu/eli/reg/2024/1347/oj>, CELEX 32024R1347.

## Version used

Consolidated version 02024R1347-20240522 (CELLAR), which incorporates the corrigendum C1
(OJ L, 2025/90926, 25.11.2025); its markers in the consolidated text are on Art. 26 and on the
second paragraph of Art. 42 ("This Regulation shall apply from 12 June 2026"). CELLAR records
no amending act. The recitals are not in the consolidated text and were not read.
Pending proposals were not checked against their text; none is modelled.

The Court of Justice judgment linked to the act by CELLAR, C-198/25 (4 June 2026), was read:
it interprets Art. 46(3) of Directive 2013/32/EU, notes that Regulation 2024/1347 applies from
12 June 2026 under Art. 42 (paragraph 19) and holds that there is no need to interpret it
(paragraph 23). No judgment is modelled.

## Checked figures and rules

* Art. 3(5) and (6): refugee (well-founded fear of persecution for a reason, unable or
  unwilling to avail of protection, Art. 12 not applicable); person eligible for subsidiary
  protection (does not qualify as a refugee, real risk of serious harm under Art. 15,
  Art. 17(1) and (2) not applicable). Art. 3(3): international protection is either status.
* Art. 5(2): the determining authority may refuse protection where the risk rests on
  circumstances created after leaving the country of origin for the sole or main purpose of
  applying (an input, `surPlaceRefusal`).
* Art. 6: actors of persecution or serious harm: the State, parties or organisations
  controlling the State or a substantial part of it, non-State actors only if the Art. 7(1)
  actors are unable or unwilling to protect.
* Art. 7(1) and (2): protection only by the State or stable, established non-State authorities
  controlling the State or a substantial part of it; effective, non-temporary, reasonable steps
  and access.
* Art. 8 (internal protection alternative): where the State or its agents are not the actors,
  the determining authority "shall examine" it (Art. 8(1)); where they are, effective
  protection is presumed unavailable and the examination is allowed only if the actor's power
  is clearly limited to a specific area or the State controls only parts of the country
  (Art. 8(2)); burden on the determining authority (Art. 8(3)); safe and legal travel,
  admittance, reasonable expectation to settle, no well-founded fear or risk there or access
  to protection there (Art. 8(1)(a), (b)), basic needs (Art. 8(5)(c)), care arrangements for
  unaccompanied minors (Art. 8(6)).
* Art. 9(1): an act of persecution is (a) a severe violation of basic human rights or (b) a
  sufficiently severe accumulation of measures; Art. 9(2)(a) to (f): forms (illustrative,
  "inter alia"); Art. 9(3): connection between the reasons of Art. 10 and the acts or the
  absence of protection against them.
* Art. 10(1): the five reasons; point (d): a particular social group needs both (i) a shared
  innate or fundamental characteristic and (ii) a distinct identity in the country.
  Art. 10(2): an attributed characteristic suffices. Art. 10(3): no expectation of concealment
  of behaviour, convictions or practices inherent to identity.
* Art. 11(1)(a) to (f): refugee cessation; the compelling reasons proviso (second
  subparagraph) covers points (e) and (f) only; Art. 11(2)(b): significant and non-temporary
  change.
* Art. 12(1)(a): Art. 1(D) Geneva Convention, with the ipso facto entitlement when the
  assistance has ceased; Art. 12(1)(b): Art. 1(E); Art. 12(2)(a) to (c) and (3): crimes and
  acts, including incitement and participation; Art. 12(4): no proportionality assessment.
* Arts. 13 and 18: the determining authority "shall grant" the status.
* Art. 14(1)(a) to (e): mandatory withdrawal of refugee status; Art. 14(2): optional refusal
  to grant on the grounds of points (d) and (e); Art. 14(3): Geneva Convention rights kept.
* Art. 15(a) to (c): serious harm: death penalty or execution; torture or inhuman or degrading
  treatment or punishment; serious and individual threat to a civilian's life or person by
  reason of indiscriminate violence in international or internal armed conflict.
* Art. 16(1) to (3): subsidiary protection cessation, durable change, compelling reasons.
* Art. 17(1)(a) to (d) and (2): mandatory exclusion from subsidiary protection; Art. 17(3):
  optional exclusion for other crimes punishable by imprisonment where the person left solely
  to avoid sanctions; Art. 17(4): no proportionality assessment.
* Art. 19(1)(a) to (c): mandatory withdrawal of subsidiary protection status.
* Art. 20(3): provisional measures where no residence permit is issued within 15 days of the
  grant.
* Art. 23(1) to (5): residence permits for family members; Art. 23(2): same expiry date.
* Art. 24(2): permit at the latest 90 days from the notification of the decision; Art. 24(3):
  free or no more than the identity card fee for nationals; Art. 24(4): initial validity of
  at least three years (refugees) and one year (subsidiary protection), renewal for at least
  three and two years; Art. 24(5): revocation or refusal to renew only after withdrawal of the
  status under Art. 14 or 19.
* Art. 25(1) and (2): travel documents valid for more than one year; for subsidiary
  protection only where the beneficiary cannot obtain or renew a national passport.
* Art. 39: Commission report by 13 June 2028 and every five years; Member States' information
  nine months before.
* Art. 40: amendment of Directive 2003/109/EC, reused from `EuLaw.Migration.LongTermResidents`
  (`ipAmendmentDate`, `ipRuleOn`).
* Art. 41: Directive 2011/95/EU repealed with effect from 12 June 2026.
* Art. 42: entry into force on the twentieth day after publication (11 June 2024); application
  from 12 June 2026.

## Assumptions

* Qualitative assessments (severity of a violation, well-founded fear, real risk, the
  conditions of Art. 15(c), effectiveness of protection, reasonableness of settling) are
  Boolean inputs meaning "established by the determining authority"; for Art. 8 the inputs
  mean "demonstrated by the determining authority", which carries the burden (Art. 8(3)).
* Art. 8(5)(c) (basic needs) and Art. 8(6) (care arrangements for unaccompanied minors) are
  read as conditions of the reasonable expectation to settle: without them no internal
  protection alternative is available.
* Art. 12(1)(a), second clause: when the assistance of the UN organ or agency has ceased
  without the position being settled, the person is "ipso facto" entitled to the benefits of
  the Regulation; the model grants refugee status without a separate persecution test, still
  subject to the other exclusion grounds and to Art. 14(2).
* Art. 3(6) "does not qualify as a refugee" includes a person excluded under Art. 12: such a
  person is then examined for subsidiary protection. Art. 12(1)(a), (b) and 12(2)(b) have no
  exact counterpart in Art. 17(1), so exclusion from refugee status does not always exclude
  from subsidiary protection (see `art1E_counterexample`).
* Art. 17(3) is an option of the Member State: `optionalSPExclusion` is true when its
  conditions are met and the Member State applies it. Art. 14(2) likewise (`securityRefusal`).
* Art. 15: only one harm is needed; the model keeps the first one established.
* Time limits in days (Art. 20(3), Art. 24(2)) are computed with Regulation 1182/71 from the
  day of the grant or notification (that day not counted). Validity periods of permits are in
  months (`Date.addMonths`): a year is twelve months.
* Art. 41 and Art. 42: the Regulation has no transitional rule in the provisions read; the
  model applies Directive 2011/95/EU before 12 June 2026 and the Regulation from that day, as
  a function of the decision date.

Not modelled: Arts. 1, 2, 4 (submission and assessment of facts, which refers to
Regulation 2024/1348), Art. 5(1), Arts. 21, 22, 26 to 38 (content of protection: information,
movement, employment, education, recognition of qualifications, social security, healthcare,
unaccompanied minors, accommodation, integration, repatriation, cooperation, staff),
Annexes I and II.
-/

namespace EuLaw.Migration.Qualification

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 39, 41 and 42) -/

/-- Art. 42 (title of the act): adopted on 14 May 2024. -/
def adoptionDate : Date := ⟨2024, 5, 14⟩

/-- Art. 42, first paragraph: publication in the Official Journal on 22 May 2024. -/
def publicationDate : Date := ⟨2024, 5, 22⟩

/-- Art. 42, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publicationDate none

/-- Art. 42, first paragraph: the Regulation entered into force on 11 June 2024. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2024, 6, 11⟩ := by decide

/-- Art. 42, second paragraph (as corrected by C1): application from 12 June 2026. -/
def applicationDate : Date := ⟨2026, 6, 12⟩

/-- Art. 41, first paragraph: Directive 2011/95/EU is repealed with effect from 12 June 2026. -/
def repealDate : Date := ⟨2026, 6, 12⟩

/-- Arts. 41 and 42: the instrument governing qualification on a given day. -/
inductive Regime where
  /-- Directive 2011/95/EU, before its repeal (Art. 41). -/
  | directive2011_95
  /-- Regulation (EU) 2024/1347, from its application date (Art. 42). -/
  | regulation2024_1347
  deriving DecidableEq, Repr

/-- Art. 42, second paragraph: whether the Regulation applies on `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Arts. 41 and 42: the regime governing a decision taken on `d` (see the assumptions). -/
def regimeOn (d : Date) : Regime :=
  if applies d then .regulation2024_1347 else .directive2011_95

/-- Arts. 41 and 42: the repeal of Directive 2011/95/EU and the application of the Regulation
    fall on the same day, so there is neither a gap nor an overlap. -/
theorem repeal_eq_application : repealDate = applicationDate := rfl

/-- Art. 42: once the Regulation applies, it applies on every later day. -/
theorem applies_mono {a b : Date} (ha : applies a = true) (hab : a ≤ b) : applies b = true := by
  unfold applies at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans ha hab

/-- Art. 42: entry into force precedes the application date. -/
theorem entryIntoForce_lt_application : entryIntoForceDate < applicationDate := by decide

/-- Art. 40(3): the transposition date of the amended Art. 4(2) and (3a) of Directive
    2003/109/EC, as modelled in `LongTermResidents`, is the application date of this
    Regulation. -/
theorem ltr_transposition_eq : LongTermResidents.ipAmendmentDate = applicationDate := rfl

/-- Art. 40(1): from the application date, the whole period of a granted application for
    international protection counts towards long-term resident status
    (`LongTermResidents.ipRuleOn`). -/
theorem ltr_rule_whole (d : Date) (h : applies d = true) :
    LongTermResidents.ipRuleOn d = .whole := by
  unfold applies at h
  simp only [decide_eq_true_eq] at h
  unfold LongTermResidents.ipRuleOn
  split
  · rfl
  · rename_i hn
    exact absurd h hn

/-- Art. 39, first paragraph: the `n`-th Commission report is due by 13 June 2028 plus five
    years per earlier report. -/
def reportDue (n : Nat) : Date := ⟨2028 + 5 * n, 6, 13⟩

/-- Art. 39, second paragraph: Member States forward their information at the latest nine
    months before the report deadline. -/
def informationDue (n : Nat) : Date := ⟨2027 + 5 * n, 9, 13⟩

/-- Art. 39: the Member States' deadline comes before the Commission's (compared on the
    calendar key). -/
theorem informationDue_before (n : Nat) : (informationDue n).key < (reportDue n).key := by
  simp only [informationDue, reportDue, Date.key]
  omega

/-! ## Actors (Arts. 6 and 7) -/

/-- Art. 6: actors of persecution or serious harm. -/
inductive Actor where
  /-- Art. 6(a): the State (or its agents). -/
  | state
  /-- Art. 6(b): parties or organisations controlling the State or a substantial part of it. -/
  | controllingParty
  /-- Art. 6(c): non-State actors. -/
  | nonState
  deriving DecidableEq, Repr

/-- Art. 7(2): protection offered by an actor of protection. -/
structure ProtectionOffer where
  /-- Art. 7(2): reasonable steps, inter alia an effective legal system. -/
  reasonableSteps : Bool
  /-- Art. 7(2): of a non-temporary nature. -/
  nonTemporary : Bool
  /-- Art. 7(2): the applicant has access to it. -/
  access : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): the protection is effective and non-temporary. -/
def ProtectionOffer.effective (o : ProtectionOffer) : Bool :=
  o.reasonableSteps && o.nonTemporary && o.access

/-- Art. 7(1): the only actors of protection. -/
structure ProtectionActors where
  /-- Art. 7(1)(a): protection by the State, if any. -/
  state : Option ProtectionOffer := none
  /-- Art. 7(1)(b): protection by a stable, established non-State authority, including an
      international organisation, controlling the State or a substantial part of it. -/
  authority : Option ProtectionOffer := none
  deriving DecidableEq, Repr

/-- Art. 7(1) and (2): effective protection is available in the country of origin. -/
def ProtectionActors.available (p : ProtectionActors) : Bool :=
  (p.state.map ProtectionOffer.effective).getD false ||
    (p.authority.map ProtectionOffer.effective).getD false

/-- Art. 6: whether the actor is a relevant actor of persecution or serious harm; a non-State
    actor counts only if the Art. 7(1) actors are unable or unwilling to protect. -/
def Actor.counts (p : ProtectionActors) : Actor → Bool
  | .state => true
  | .controllingParty => true
  | .nonState => !p.available

/-- Art. 6(c): a non-State actor never counts when effective protection is available. -/
theorem nonState_not_counts {p : ProtectionActors} (h : p.available = true) :
    Actor.nonState.counts p = false := by
  simp [Actor.counts, h]

/-! ## Internal protection alternative (Art. 8) -/

/-- Art. 8: the facts the determining authority has demonstrated about a part of the country
    of origin (burden on the authority, Art. 8(3)). -/
structure IPAFacts where
  /-- Art. 8(2), second subparagraph: the risk clearly stems from an actor whose power is
      clearly limited to a specific geographical area. -/
  actorClearlyLimited : Bool := false
  /-- Art. 8(2), second subparagraph: the State itself controls only certain parts. -/
  stateControlsOnlyParts : Bool := false
  /-- Art. 8(1): the applicant can safely and legally travel to and gain admittance to it. -/
  safeLegalTravel : Bool := false
  /-- Art. 8(1) and (5)(a), (b): the applicant can reasonably be expected to settle there. -/
  reasonablySettle : Bool := false
  /-- Art. 8(1)(a): no well-founded fear or real risk of serious harm there. -/
  noRiskThere : Bool := false
  /-- Art. 8(1)(b): access to effective and non-temporary protection there. -/
  protectionThere : Bool := false
  /-- Art. 8(5)(c): the applicant can cater for his or her basic needs. -/
  basicNeeds : Bool := false
  /-- Art. 8(6): the applicant is an unaccompanied minor. -/
  unaccompaniedMinor : Bool := false
  /-- Art. 8(6): sustainable and appropriate care and custodial arrangements are available. -/
  careArrangements : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1): where the State or its agents are not the actors, the examination is mandatory. -/
def mustExamineIPA (stateActor : Bool) : Bool := !stateActor

/-- Art. 8(2): where the State or its agents are the actors, the examination is allowed only if
    the actor's power is clearly limited or the State controls only parts of the country. -/
def mayExamineIPA (stateActor : Bool) (f : IPAFacts) : Bool :=
  !stateActor || f.actorClearlyLimited || f.stateControlsOnlyParts

/-- Art. 8(1), (5) and (6): an internal protection alternative is available. -/
def ipaAvailable (stateActor : Bool) (f : IPAFacts) : Bool :=
  mayExamineIPA stateActor f && f.safeLegalTravel && f.reasonablySettle && f.basicNeeds &&
    (f.noRiskThere || f.protectionThere) && (!f.unaccompaniedMinor || f.careArrangements)

/-- Art. 8(1): a mandatory examination is always an allowed one. -/
theorem mustExamine_imp_may (s : Bool) (f : IPAFacts) (h : mustExamineIPA s = true) :
    mayExamineIPA s f = true := by
  cases s <;> simp_all [mustExamineIPA, mayExamineIPA]

/-- Art. 8(2), first subparagraph: where the State is the actor and neither exception of the
    second subparagraph applies, effective protection is presumed unavailable. -/
theorem state_actor_no_ipa (f : IPAFacts) (h1 : f.actorClearlyLimited = false)
    (h2 : f.stateControlsOnlyParts = false) : ipaAvailable true f = false := by
  simp [ipaAvailable, mayExamineIPA, h1, h2]

/-- Art. 8(6): no internal protection alternative for an unaccompanied minor without care
    arrangements. -/
theorem minor_without_care_no_ipa (s : Bool) (f : IPAFacts) (h1 : f.unaccompaniedMinor = true)
    (h2 : f.careArrangements = false) : ipaAvailable s f = false := by
  simp [ipaAvailable, h1, h2]

/-! ## Refugee qualification (Arts. 9 and 10) -/

/-- Art. 9(1): the facts qualifying an act of persecution. -/
structure PersecutionFacts where
  /-- Art. 9(1)(a): sufficiently serious by nature or repetition to be a severe violation of
      basic human rights. -/
  severeViolation : Bool := false
  /-- Art. 9(1)(b): an accumulation of measures sufficiently severe to affect the individual in
      a similar manner. -/
  severeAccumulation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1): an act of persecution within the meaning of Art. 1(A) Geneva Convention. -/
def PersecutionFacts.isPersecution (p : PersecutionFacts) : Bool :=
  p.severeViolation || p.severeAccumulation

/-- Art. 9(2)(a) to (f): forms acts of persecution may take ("inter alia", not exhaustive and
    not sufficient by themselves: Art. 9(1) must be met). -/
inductive PersecutionForm where
  /-- Art. 9(2)(a): physical or mental violence, including sexual violence. -/
  | violence
  /-- Art. 9(2)(b): discriminatory legal, administrative, police or judicial measures. -/
  | discriminatoryMeasures
  /-- Art. 9(2)(c): disproportionate or discriminatory prosecution or punishment. -/
  | disproportionatePunishment
  /-- Art. 9(2)(d): denial of judicial redress. -/
  | denialOfRedress
  /-- Art. 9(2)(e): punishment for refusing military service involving Art. 12(2) crimes. -/
  | militaryServiceRefusal
  /-- Art. 9(2)(f): acts of a gender-specific or child-specific nature. -/
  | genderOrChildSpecific
  deriving DecidableEq, Repr

/-- Art. 10(1)(a) to (e): the reasons for persecution. -/
inductive Reason where
  /-- Art. 10(1)(a). -/
  | race
  /-- Art. 10(1)(b). -/
  | religion
  /-- Art. 10(1)(c). -/
  | nationality
  /-- Art. 10(1)(d). -/
  | socialGroup
  /-- Art. 10(1)(e). -/
  | politicalOpinion
  deriving DecidableEq, Repr

/-- Art. 10(1)(d): the two features of a particular social group. -/
structure SocialGroupFacts where
  /-- Art. 10(1)(d)(i): an innate characteristic, unchangeable background, or a characteristic
      or belief so fundamental that it should not be renounced (shared or perceived as
      shared). -/
  sharedCharacteristic : Bool
  /-- Art. 10(1)(d)(ii): a distinct identity in the country, being perceived as different. -/
  distinctIdentity : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1)(d): both features are required ("and"). -/
def SocialGroupFacts.isGroup (g : SocialGroupFacts) : Bool :=
  g.sharedCharacteristic && g.distinctIdentity

/-- Art. 10(2): the characteristic is established if the applicant has it or the actor of
    persecution attributes it to him or her. -/
def characteristicEstablished (actual attributed : Bool) : Bool := actual || attributed

/-- Art. 10(3): the applicant may be expected to adapt behaviour, convictions or practices to
    avoid persecution only if they are not inherent to his or her identity. -/
def mayExpectAdaptation (inherentToIdentity : Bool) : Bool := !inherentToIdentity

/-- Art. 10(3): never for conduct inherent to identity. -/
theorem no_discretion_requirement : mayExpectAdaptation true = false := rfl

/-- Art. 9(3): the connection between a reason and the acts or the absence of protection. -/
structure Nexus where
  /-- Art. 10(1): the reason, if any (established under Art. 10(2)). -/
  reason : Option Reason := none
  /-- Art. 9(3): the acts of persecution are connected with the reason. -/
  linkedToActs : Bool := false
  /-- Art. 9(3): the absence of protection against the acts is connected with the reason. -/
  linkedToAbsenceOfProtection : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(3): the nexus holds. -/
def Nexus.holds (n : Nexus) : Bool :=
  n.reason.isSome && (n.linkedToActs || n.linkedToAbsenceOfProtection)

/-! ## Subsidiary protection (Art. 15) -/

/-- Art. 15: the three kinds of serious harm. -/
inductive SeriousHarm where
  /-- Art. 15(a): the death penalty or execution. -/
  | deathPenalty
  /-- Art. 15(b): torture or inhuman or degrading treatment or punishment. -/
  | torture
  /-- Art. 15(c): a serious and individual threat by reason of indiscriminate violence. -/
  | indiscriminateViolence
  deriving DecidableEq, Repr

/-- Art. 15(c): the cumulative conditions of the third kind of serious harm. -/
structure ViolenceFacts where
  /-- Art. 15(c): the person is a civilian. -/
  civilian : Bool
  /-- Art. 15(c): a serious and individual threat to life or person. -/
  seriousIndividualThreat : Bool
  /-- Art. 15(c): by reason of indiscriminate violence. -/
  indiscriminateViolence : Bool
  /-- Art. 15(c): in a situation of international or internal armed conflict. -/
  armedConflict : Bool
  deriving DecidableEq, Repr

/-- Art. 15(c): all four conditions are met. -/
def ViolenceFacts.qualifies (v : ViolenceFacts) : Bool :=
  v.civilian && v.seriousIndividualThreat && v.indiscriminateViolence && v.armedConflict

/-- Art. 15(c): a non-civilian never qualifies under point (c). -/
theorem combatant_not_15c (v : ViolenceFacts) (h : v.civilian = false) : v.qualifies = false := by
  simp [ViolenceFacts.qualifies, h]

/-- Art. 15: the serious harm established for a real risk, from the three points (the first one
    established, in the order of the Article). -/
def seriousHarmOf (deathPenalty torture : Bool) (v : ViolenceFacts) : Option SeriousHarm :=
  if deathPenalty then some .deathPenalty
  else if torture then some .torture
  else if v.qualifies then some .indiscriminateViolence
  else none

/-! ## Exclusion (Arts. 12 and 17) -/

/-- Art. 12(1)(a): position under Art. 1(D) of the Geneva Convention. -/
inductive Art1D where
  /-- Not concerned by protection or assistance of a UN organ or agency other than UNHCR. -/
  | notConcerned
  /-- Receiving such protection or assistance: excluded. -/
  | receivingAssistance
  /-- The protection or assistance has ceased without the position being settled: ipso facto
      entitled to the benefits of the Regulation. -/
  | assistanceCeased
  deriving DecidableEq, Repr

/-- Art. 12(1)(a): Art. 1(D) excludes while the assistance continues. -/
def Art1D.excludes : Art1D → Bool
  | .receivingAssistance => true
  | _ => false

/-- Art. 12(1)(a), second clause: the ipso facto entitlement. -/
def Art1D.ipsoFacto : Art1D → Bool
  | .assistanceCeased => true
  | _ => false

/-- Art. 12(1)(b), (2) and (3): the other exclusion grounds from refugee status (each covering
    those who incite or otherwise participate, Art. 12(3)). -/
inductive RefugeeExclusion where
  /-- Art. 12(1)(b): rights and obligations of nationals of the country of residence. -/
  | art1E
  /-- Art. 12(2)(a): crime against peace, war crime or crime against humanity. -/
  | crimeAgainstPeace
  /-- Art. 12(2)(b): serious non-political crime outside the country of refuge before
      admission as a refugee. -/
  | seriousNonPoliticalCrime
  /-- Art. 12(2)(c): acts contrary to the purposes and principles of the United Nations. -/
  | unPurposes
  deriving DecidableEq, Repr

/-- Art. 17(1) and (2): the mandatory exclusion grounds from subsidiary protection. -/
inductive SPExclusion where
  /-- Art. 17(1)(a): crime against peace, war crime or crime against humanity. -/
  | crimeAgainstPeace
  /-- Art. 17(1)(b): serious crime before arrival, or conviction for a serious crime after. -/
  | seriousCrime
  /-- Art. 17(1)(c): acts contrary to the purposes and principles of the United Nations. -/
  | unPurposes
  /-- Art. 17(1)(d): danger to the community or to national security. -/
  | danger
  deriving DecidableEq, Repr

/-! ## The status decision (Arts. 3(5), 3(6), 13 and 18) -/

/-- Arts. 3 to 17: the case as established by the determining authority. -/
structure Case where
  /-- Art. 9(1): the act (feared) qualifies as persecution. -/
  persecution : PersecutionFacts := {}
  /-- Art. 9(3): the nexus with a reason of Art. 10. -/
  nexus : Nexus := {}
  /-- Art. 15: the serious harm of which there is a real risk, if any. -/
  harm : Option SeriousHarm := none
  /-- Art. 6: the actor of persecution or serious harm. -/
  actor : Actor := .state
  /-- Art. 7: the actors of protection in the country of origin. -/
  protection : ProtectionActors := {}
  /-- Art. 8: the internal protection alternative. -/
  ipa : IPAFacts := {}
  /-- Art. 12(1)(a): position under Art. 1(D). -/
  art1D : Art1D := .notConcerned
  /-- Art. 12(1)(b), (2), (3): the exclusion grounds from refugee status established. -/
  refugeeExclusions : List RefugeeExclusion := []
  /-- Art. 17(1), (2): the exclusion grounds from subsidiary protection established. -/
  spExclusions : List SPExclusion := []
  /-- Art. 17(3): the optional exclusion applies and the Member State uses it. -/
  optionalSPExclusion : Bool := false
  /-- Art. 14(2): the Member State decides not to grant refugee status on the grounds of
      Art. 14(1)(d) or (e). -/
  securityRefusal : Bool := false
  /-- Art. 5(2): the determining authority refuses because of self-created sur place
      circumstances. -/
  surPlaceRefusal : Bool := false
  deriving Repr

/-- Arts. 3(5), 3(6), 6, 7 and 8: the applicant needs international protection: the actor is
    relevant, no internal protection alternative is available, and no Art. 5(2) refusal. -/
def Case.needsProtection (c : Case) : Bool :=
  c.actor.counts c.protection && !ipaAvailable (c.actor == .state) c.ipa && !c.surPlaceRefusal

/-- Art. 12: the applicant is excluded from being a refugee. -/
def Case.refugeeExcluded (c : Case) : Bool :=
  c.art1D.excludes || !c.refugeeExclusions.isEmpty

/-- Art. 17(1) to (3): the applicant is excluded from subsidiary protection. -/
def Case.spExcluded (c : Case) : Bool :=
  !c.spExclusions.isEmpty || c.optionalSPExclusion

/-- Arts. 3(5), 9, 12 and 13: the applicant qualifies as a refugee: persecution with a nexus and
    a need of protection, or the ipso facto entitlement of Art. 12(1)(a); not excluded, and no
    Art. 14(2) refusal. -/
def Case.refugeeQualifies (c : Case) : Bool :=
  (c.art1D.ipsoFacto || (c.persecution.isPersecution && c.nexus.holds && c.needsProtection)) &&
    !c.refugeeExcluded && !c.securityRefusal

/-- Arts. 3(6), 15, 17 and 18: the applicant is eligible for subsidiary protection: does not
    qualify as a refugee, real risk of serious harm, need of protection, not excluded. -/
def Case.spQualifies (c : Case) : Bool :=
  !c.refugeeQualifies && c.harm.isSome && c.needsProtection && !c.spExcluded

/-- Art. 3(3): the outcome of the qualification assessment. -/
inductive Outcome where
  /-- Art. 13: refugee status. -/
  | refugee
  /-- Art. 18: subsidiary protection status. -/
  | subsidiary
  /-- Neither status. -/
  | rejected
  deriving DecidableEq, Repr

/-- Arts. 13 and 18: the determining authority "shall grant" the status for which the applicant
    qualifies; refugee status is examined first (Art. 3(6)). -/
def Case.outcome (c : Case) : Outcome :=
  if c.refugeeQualifies then .refugee else if c.spQualifies then .subsidiary else .rejected

/-- Art. 13: refugee status is granted exactly when the applicant qualifies as a refugee. -/
theorem outcome_refugee_iff (c : Case) : c.outcome = .refugee ↔ c.refugeeQualifies = true := by
  unfold Case.outcome
  by_cases h : c.refugeeQualifies = true
  · simp [h]
  · by_cases h2 : c.spQualifies = true <;> simp [h, h2]

/-- Art. 18: subsidiary protection status is granted exactly when the applicant is eligible. -/
theorem outcome_subsidiary_iff (c : Case) :
    c.outcome = .subsidiary ↔ c.spQualifies = true := by
  unfold Case.outcome Case.spQualifies
  by_cases h : c.refugeeQualifies = true
  · simp [h]
  · by_cases h2 : (c.harm.isSome && c.needsProtection && !c.spExcluded) = true <;> simp_all

/-- Arts. 3(5), 9(3) and 13: persecution plus nexus plus need of protection, without exclusion,
    gives refugee status. -/
theorem refugee_of_persecution_nexus (c : Case) (h1 : c.persecution.isPersecution = true)
    (h2 : c.nexus.holds = true) (h3 : c.needsProtection = true)
    (h4 : c.refugeeExcluded = false) (h5 : c.securityRefusal = false) :
    c.outcome = .refugee := by
  rw [outcome_refugee_iff]
  simp [Case.refugeeQualifies, h1, h2, h3, h4, h5]

/-- Arts. 3(6), 15 and 18: a real risk of serious harm without a nexus (and outside Art. 1(D)),
    with a need of protection and no exclusion, gives subsidiary protection status. -/
theorem subsidiary_of_harm_without_nexus (c : Case) (h1 : c.nexus.holds = false)
    (h2 : c.art1D.ipsoFacto = false) (h3 : c.harm.isSome = true)
    (h4 : c.needsProtection = true) (h5 : c.spExcluded = false) :
    c.outcome = .subsidiary := by
  have hr : c.refugeeQualifies = false := by simp [Case.refugeeQualifies, h1, h2]
  rw [outcome_subsidiary_iff]
  simp [Case.spQualifies, hr, h3, h4, h5]

/-- Arts. 12(4) and 13: exclusion overrides any persecution, without a proportionality
    assessment. -/
theorem refugee_exclusion_overrides (c : Case) (h : c.refugeeExcluded = true) :
    c.outcome ≠ .refugee := by
  rw [Ne, outcome_refugee_iff]
  simp [Case.refugeeQualifies, h]

/-- Arts. 17(4) and 18: exclusion from subsidiary protection overrides any serious harm. -/
theorem sp_exclusion_overrides (c : Case) (h : c.spExcluded = true) :
    c.outcome ≠ .subsidiary := by
  rw [Ne, outcome_subsidiary_iff]
  simp [Case.spQualifies, h]

/-- Arts. 12 and 17: an applicant excluded from both statuses gets neither. -/
theorem excluded_both_rejected (c : Case) (h1 : c.refugeeExcluded = true)
    (h2 : c.spExcluded = true) : c.outcome = .rejected := by
  have a := refugee_exclusion_overrides c h1
  have b := sp_exclusion_overrides c h2
  cases hc : c.outcome <;> simp_all

/-- Art. 8: an available internal protection alternative leads to rejection (outside the
    ipso facto entitlement of Art. 12(1)(a)). -/
theorem ipa_rejects (c : Case) (h1 : ipaAvailable (c.actor == .state) c.ipa = true)
    (h2 : c.art1D.ipsoFacto = false) : c.outcome = .rejected := by
  have hn : c.needsProtection = false := by simp [Case.needsProtection, h1]
  have hr : c.refugeeQualifies = false := by simp [Case.refugeeQualifies, h2, hn]
  have hs : c.spQualifies = false := by simp [Case.spQualifies, hn]
  simp [Case.outcome, hr, hs]

/-- Art. 3(6): no serious harm and no refugee qualification means no protection. -/
theorem no_harm_no_sp (c : Case) (h : c.harm = none) : c.spQualifies = false := by
  simp [Case.spQualifies, h]

/-- Art. 9(3): a political opponent persecuted by the State (non-vacuity witness). -/
def witnessRefugee : Case :=
  { persecution := { severeViolation := true },
    nexus := { reason := some .politicalOpinion, linkedToActs := true } }

/-- Art. 15(c): a civilian fleeing indiscriminate violence by a non-State armed group, with no
    effective protection and no internal alternative (non-vacuity witness). -/
def witnessSubsidiary : Case :=
  { harm := some .indiscriminateViolence, actor := .nonState }

/-- Arts. 13 and 18: each outcome is reachable. -/
theorem outcomes_nonvacuous :
    witnessRefugee.outcome = .refugee ∧ witnessSubsidiary.outcome = .subsidiary ∧
      ({} : Case).outcome = .rejected := by decide

/-- Arts. 12(1)(b) and 17(1): counterexample to "exclusion from refugee status excludes from
    all protection": an Art. 1(E) case with persecution and a risk of serious harm gets
    subsidiary protection, since Art. 17(1) has no Art. 1(E) ground. -/
def art1ECase : Case :=
  { witnessRefugee with harm := some .torture, refugeeExclusions := [.art1E] }

/-- Arts. 12(1)(b) and 17(1): the counterexample holds. -/
theorem art1E_counterexample : art1ECase.refugeeExcluded = true ∧
    art1ECase.outcome = .subsidiary := by decide

/-! ## Withdrawal and cessation (Arts. 11, 14, 16 and 19) -/

/-- Art. 11(1)(a) to (f): the cessation clauses for refugees. -/
inductive RefugeeCessation where
  /-- Art. 11(1)(a): voluntary re-availment of the protection of the country of nationality. -/
  | reAvailed
  /-- Art. 11(1)(b): voluntary re-acquisition of a lost nationality. -/
  | reAcquired
  /-- Art. 11(1)(c): a new nationality with the protection of that country. -/
  | newNationality
  /-- Art. 11(1)(d): voluntary re-establishment in the country left. -/
  | reEstablished
  /-- Art. 11(1)(e): the circumstances have ceased to exist (national). -/
  | circumstancesCeased
  /-- Art. 11(1)(f): the stateless person can return (circumstances ceased). -/
  | statelessCanReturn
  deriving DecidableEq, Repr

/-- Art. 11(1), second subparagraph, and 11(2): points (e) and (f) rest on a change of
    circumstances. -/
def RefugeeCessation.changeBased : RefugeeCessation → Bool
  | .circumstancesCeased => true
  | .statelessCanReturn => true
  | _ => false

/-- Art. 11: the facts relevant to refugee cessation. -/
structure RefugeeCessationFacts where
  /-- Art. 11(1): the clauses whose facts are established. -/
  grounds : List RefugeeCessation := []
  /-- Art. 11(2)(b): the change is significant and non-temporary. -/
  durableChange : Bool := false
  /-- Art. 11(1), second subparagraph: compelling reasons arising out of previous persecution. -/
  compellingReasons : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11: a single clause operates. -/
def RefugeeCessationFacts.operates (f : RefugeeCessationFacts) (g : RefugeeCessation) : Bool :=
  !g.changeBased || (f.durableChange && !f.compellingReasons)

/-- Art. 11: the person has ceased to be a refugee. -/
def RefugeeCessationFacts.ceased (f : RefugeeCessationFacts) : Bool :=
  f.grounds.any f.operates

/-- Art. 11(1), second subparagraph: compelling reasons block points (e) and (f). -/
theorem compelling_blocks_change (f : RefugeeCessationFacts) (h : f.compellingReasons = true)
    (hg : ∀ g ∈ f.grounds, g.changeBased = true) : f.ceased = false := by
  unfold RefugeeCessationFacts.ceased
  rw [List.any_eq_false]
  intro g hm
  simp [RefugeeCessationFacts.operates, hg g hm, h]

/-- Art. 11(1), second subparagraph: the proviso does not cover points (a) to (d). -/
theorem compelling_not_block_reavail (f : RefugeeCessationFacts)
    (h : RefugeeCessation.reAvailed ∈ f.grounds) : f.ceased = true := by
  unfold RefugeeCessationFacts.ceased
  rw [List.any_eq_true]
  exact ⟨_, h, rfl⟩

/-- Art. 14(1)(a) to (e): the grounds for withdrawing refugee status. -/
inductive RefugeeWithdrawal where
  /-- Art. 14(1)(a): cessation under Art. 11. -/
  | ceased
  /-- Art. 14(1)(b): should have been or is excluded under Art. 12. -/
  | excluded
  /-- Art. 14(1)(c): decisive misrepresentation or omission of facts. -/
  | misrepresentation
  /-- Art. 14(1)(d): danger to the security of the Member State. -/
  | securityDanger
  /-- Art. 14(1)(e): final conviction of a particularly serious crime and danger to the
      community. -/
  | seriousCrimeDanger
  deriving DecidableEq, Repr

/-- Art. 14(1): the facts of a review of refugee status. -/
structure RefugeeReview where
  /-- Art. 14(1)(a) and Art. 11. -/
  cessation : RefugeeCessationFacts := {}
  /-- Art. 14(1)(b): should have been or is excluded under Art. 12. -/
  excluded : Bool := false
  /-- Art. 14(1)(c): misrepresentation or omission decisive for the grant. -/
  misrepresentation : Bool := false
  /-- Art. 14(1)(d): reasonable grounds for regarding the person as a danger to security. -/
  securityDanger : Bool := false
  /-- Art. 14(1)(e): convicted by a final judgment of a particularly serious crime. -/
  convictedParticularlySerious : Bool := false
  /-- Art. 14(1)(e): constitutes a danger to the community. -/
  communityDanger : Bool := false
  deriving DecidableEq, Repr

/-- Art. 14(1): the withdrawal grounds established. -/
def RefugeeReview.grounds (r : RefugeeReview) : List RefugeeWithdrawal :=
  (if r.cessation.ceased then [.ceased] else []) ++
  (if r.excluded then [.excluded] else []) ++
  (if r.misrepresentation then [.misrepresentation] else []) ++
  (if r.securityDanger then [.securityDanger] else []) ++
  (if r.convictedParticularlySerious && r.communityDanger then [.seriousCrimeDanger] else [])

/-- Art. 14(1): withdrawal is mandatory ("shall withdraw") when a ground is established. -/
def RefugeeReview.mustWithdraw (r : RefugeeReview) : Bool := !r.grounds.isEmpty

/-- Art. 14(3): persons withdrawn or refused under points (d) and (e) keep the rights of
    Arts. 3, 4, 16, 22, 31, 32 and 33 of the Geneva Convention while present. -/
def RefugeeReview.keepsGenevaRights (r : RefugeeReview) : Bool :=
  r.securityDanger || (r.convictedParticularlySerious && r.communityDanger)

/-- Art. 14(1)(e): a conviction alone, without a danger to the community, is not a ground. -/
theorem conviction_alone_not_ground (r : RefugeeReview) (h : r.communityDanger = false) :
    RefugeeWithdrawal.seriousCrimeDanger ∉ r.grounds := by
  simp [RefugeeReview.grounds, h]

/-- Art. 14(3): whoever keeps the Geneva Convention rights has had refugee status withdrawn. -/
theorem genevaRights_imp_withdraw (r : RefugeeReview) (h : r.keepsGenevaRights = true) :
    r.mustWithdraw = true := by
  unfold RefugeeReview.keepsGenevaRights at h
  unfold RefugeeReview.mustWithdraw RefugeeReview.grounds
  by_cases hs : r.securityDanger = true
  · simp [hs]
  · have hc : (r.convictedParticularlySerious && r.communityDanger) = true := by
      simp_all
    simp [hc]

/-- Art. 16: the facts relevant to subsidiary protection cessation. -/
structure SPCessationFacts where
  /-- Art. 16(1): the circumstances have ceased or changed so protection is no longer needed. -/
  circumstancesChanged : Bool := false
  /-- Art. 16(2)(b): the change is significant and non-temporary. -/
  durableChange : Bool := false
  /-- Art. 16(3): compelling reasons arising out of previous serious harm. -/
  compellingReasons : Bool := false
  deriving DecidableEq, Repr

/-- Art. 16(1) to (3): the beneficiary has ceased to be eligible. -/
def SPCessationFacts.ceased (f : SPCessationFacts) : Bool :=
  f.circumstancesChanged && f.durableChange && !f.compellingReasons

/-- Art. 16(3): compelling reasons always block cessation. -/
theorem sp_compelling_blocks (f : SPCessationFacts) (h : f.compellingReasons = true) :
    f.ceased = false := by
  simp [SPCessationFacts.ceased, h]

/-- Art. 19(1): the facts of a review of subsidiary protection status. -/
structure SPReview where
  /-- Art. 19(1)(a) and Art. 16. -/
  cessation : SPCessationFacts := {}
  /-- Art. 19(1)(b): after the grant, should have been or is excluded under Art. 17. -/
  excluded : Bool := false
  /-- Art. 19(1)(c): misrepresentation or omission decisive for the grant. -/
  misrepresentation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 19(1): withdrawal is mandatory ("shall withdraw") when a ground is established. -/
def SPReview.mustWithdraw (r : SPReview) : Bool :=
  r.cessation.ceased || r.excluded || r.misrepresentation

/-! ## Residence permits and travel documents (Arts. 20, 23, 24 and 25) -/

/-- Art. 3(3): the two statuses of international protection. -/
inductive Protection where
  /-- Art. 3(1): refugee status. -/
  | refugee
  /-- Art. 3(2): subsidiary protection status. -/
  | subsidiary
  deriving DecidableEq, Repr

/-- Arts. 13 and 18: the status granted by an outcome. -/
def Outcome.protection : Outcome → Option Protection
  | .refugee => some .refugee
  | .subsidiary => some .subsidiary
  | .rejected => none

/-- Art. 24(4), first subparagraph: minimum initial validity in months (three years and one
    year). -/
def initialMinMonths : Protection → Nat
  | .refugee => 36
  | .subsidiary => 12

/-- Art. 24(4), second subparagraph: minimum validity on renewal in months (three years and two
    years). -/
def renewalMinMonths : Protection → Nat
  | .refugee => 36
  | .subsidiary => 24

/-- Art. 24(4): the minimum validity of a permit, initial (`renewal = false`) or renewed. -/
def minMonths (p : Protection) (renewal : Bool) : Nat :=
  if renewal then renewalMinMonths p else initialMinMonths p

/-- Art. 24(4): a permit of `months` months complies. -/
def validityOk (p : Protection) (renewal : Bool) (months : Nat) : Bool :=
  decide (minMonths p renewal ≤ months)

/-- Art. 24(4): the earliest lawful expiry of a permit issued on `issue`. -/
def minExpiry (p : Protection) (renewal : Bool) (issue : Date) : Date :=
  issue.addMonths (minMonths p renewal)

/-- Art. 24(4): the guaranteed residence after the initial permit and `n` renewals. -/
def minCumulativeMonths (p : Protection) (n : Nat) : Nat :=
  initialMinMonths p + n * renewalMinMonths p

/-- Art. 24(4): a refugee permit is never required to be shorter than a subsidiary protection
    permit, initially or on renewal. -/
theorem subsidiary_le_refugee (renewal : Bool) :
    minMonths .subsidiary renewal ≤ minMonths .refugee renewal := by
  cases renewal <;> decide

/-- Art. 24(4): the same over any number of renewals. -/
theorem cumulative_subsidiary_le_refugee (n : Nat) :
    minCumulativeMonths .subsidiary n ≤ minCumulativeMonths .refugee n := by
  simp only [minCumulativeMonths, initialMinMonths, renewalMinMonths]
  omega

/-- Art. 24(4): a validity that complies for refugees complies for subsidiary protection. -/
theorem validityOk_refugee_imp_subsidiary (renewal : Bool) (m : Nat)
    (h : validityOk .refugee renewal m = true) : validityOk .subsidiary renewal m = true := by
  unfold validityOk at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans (subsidiary_le_refugee renewal) h

/-- Art. 24(4): the inequality is strict for the initial permit. -/
theorem initial_strict : initialMinMonths .subsidiary < initialMinMonths .refugee := by decide

/-- Art. 24(4): counterexample: the renewal minimum is not the initial minimum for subsidiary
    protection (two years against one), while it is for refugees. -/
theorem renewal_ne_initial_subsidiary :
    renewalMinMonths .subsidiary ≠ initialMinMonths .subsidiary ∧
      renewalMinMonths .refugee = initialMinMonths .refugee := by decide

/-- Art. 24(2): the residence permit is issued at the latest 90 days from the notification of
    the decision to grant international protection (Regulation 1182/71). -/
def issueDeadline (hol : List Date) (notification : Date) : Date :=
  periodEndDate hol notification (.days 90)

/-- Art. 20(3): the date after which, without a residence permit, provisional measures are due
    (15 days of the grant, Regulation 1182/71). -/
def provisionalMeasuresAfter (hol : List Date) (grant : Date) : Date :=
  periodEndDate hol grant (.days 15)

/-- Art. 20(3): provisional measures are required on `today` when no residence permit has been
    issued by then and the 15-day period has expired. -/
def provisionalMeasuresRequired (hol : List Date) (grant : Date) (issued : Option Date)
    (today : Date) : Bool :=
  decide (provisionalMeasuresAfter hol grant < today) &&
    match issued with
    | none => true
    | some i => decide (today < i)

/-- Art. 24(2): the deadline is never earlier than 90 days after the notification. -/
theorem issueDeadline_ge (hol : List Date) (n : Date) :
    n.toDays + 90 ≤ periodEnd hol n (.days 90) :=
  days_le_periodEnd hol n 90

/-- Art. 24(3): the fee is nil or does not exceed the identity card fee for nationals (cents). -/
def feeOk (feeCents idCardFeeCents : Nat) : Bool := decide (feeCents ≤ idCardFeeCents)

/-- Art. 24(5): a permit may be revoked or not renewed only once the status is withdrawn under
    Art. 14 or 19. -/
def mayRevokePermit (statusWithdrawn : Bool) : Bool := statusWithdrawn

/-- Arts. 14(1) and 24(5): a refugee's permit may be revoked exactly when a withdrawal ground
    is established. -/
def mayRevokeRefugeePermit (r : RefugeeReview) : Bool := mayRevokePermit r.mustWithdraw

/-- Arts. 19(1) and 24(5): the same for subsidiary protection. -/
def mayRevokeSPPermit (r : SPReview) : Bool := mayRevokePermit r.mustWithdraw

/-- Art. 24(5): without any withdrawal ground the subsidiary protection permit is safe. -/
theorem sp_permit_safe (r : SPReview) (h1 : r.cessation.ceased = false)
    (h2 : r.excluded = false) (h3 : r.misrepresentation = false) :
    mayRevokeSPPermit r = false := by
  simp [mayRevokeSPPermit, mayRevokePermit, SPReview.mustWithdraw, h1, h2, h3]

/-- Art. 23(1) and (3) to (5): a family member applying for a residence permit. -/
structure FamilyMember where
  /-- Art. 23(1): the family member individually qualifies for international protection. -/
  qualifiesIndividually : Bool := false
  /-- Art. 23(1): compatible with the personal legal status of the family member. -/
  compatibleStatus : Bool := true
  /-- Art. 23(3): is or would be excluded under Chapters III and V. -/
  excluded : Bool := false
  /-- Art. 23(4): spouse or partner, strong indications of a marriage of convenience. -/
  convenienceUnion : Bool := false
  /-- Art. 23(5): national security or public policy reasons. -/
  securityReasons : Bool := false
  deriving DecidableEq, Repr

/-- Art. 23(1) and (3) to (5): the competent authorities shall issue the permit. -/
def FamilyMember.permitDue (f : FamilyMember) : Bool :=
  !f.qualifiesIndividually && f.compatibleStatus && !f.excluded && !f.convenienceUnion &&
    !f.securityReasons

/-- Art. 23(2): the family member's permit has the same date of expiry as the beneficiary's. -/
def familyExpiryOk (beneficiaryExpiry familyExpiry : Date) : Bool :=
  familyExpiry == beneficiaryExpiry

/-- Art. 23(3): an excluded family member never gets a permit under the Regulation. -/
theorem excluded_family_no_permit (f : FamilyMember) (h : f.excluded = true) :
    f.permitDue = false := by
  simp [FamilyMember.permitDue, h]

/-- Art. 25(1) and (2): travel documents are due, unless compelling reasons of national
    security or public policy; for subsidiary protection only where the beneficiary cannot
    obtain or renew a national passport. -/
def travelDocumentDue (p : Protection) (compellingReasons unableToGetPassport : Bool) : Bool :=
  match p with
  | .refugee => !compellingReasons
  | .subsidiary => !compellingReasons && unableToGetPassport

/-- Art. 25(1) and (2): the document is valid for more than one year. -/
def travelDocumentValidityOk (issue expiry : Date) : Bool :=
  decide (issue.addMonths 12 < expiry)

/-- Art. 25: whenever a subsidiary protection beneficiary gets a travel document, a refugee in
    the same position would too. -/
theorem travelDoc_subsidiary_imp_refugee (c u : Bool)
    (h : travelDocumentDue .subsidiary c u = true) : travelDocumentDue .refugee c u = true := by
  cases c <;> cases u <;> simp_all [travelDocumentDue]

end EuLaw.Migration.Qualification
