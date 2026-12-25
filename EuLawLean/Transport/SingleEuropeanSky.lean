import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.SesCovidMeasures

/-!
# Single European Sky (recast): Regulation (EU) 2024/2803

Regulation (EU) 2024/2803 of the European Parliament and of the Council of 23 October 2024 on
the implementation of the Single European Sky (recast), OJ L, 2024/2803, 11.11.2024,
ELI <http://data.europa.eu/eli/reg/2024/2803/oj>, CELEX 32024R2803. It recasts and repeals
Regulations (EC) No 549/2004, 550/2004 and 551/2004 (Art. 56). Regulation (EC) No 552/2004 had
already been repealed by Regulation (EU) 2018/1139, whose certification rules (Art. 41) and
the EASA scope (module `Transport/EASA`) this Regulation relies on.

## Version used

EUR-Lex lists one consolidated version, 02024R2803-20241111, which only integrates the
corrigendum C1 (OJ L, 2025/90881, 5.11.2025) to the definition of air navigation services in
Art. 2, point (5). The English consolidated text was not served, so the English text of the OJ
publication was read, with the corrigendum noted; the act is in force (EUR-Lex, read on
24 December 2026). The articles used here are not touched by the corrigendum.

## Checked figures and rules

* Art. 1(4): the ICAO EUR region, other ICAO regions only after informing the Commission and the
  other Member States.
* Art. 3: functional airspace blocks may be maintained, provided that their costs are reported
  separately under the charging scheme.
* Art. 4(3) to (5): independence of the national supervisory authority (NSA) from air
  navigation service providers (ANSPs), legal or functional distinctness, no ANSP power over the
  NSA budget, same ministry allowed, information of the Commission where not legally distinct.
* Art. 5(1) and (2): the NSA tasks (a) to (f); attribution of point (a) to the national
  competent authority (NCA); the NSA only recommends amending, limiting, suspending or revoking
  a certificate, the decision lying with the NCA under Art. 41 of Regulation 2018/1139.
* Art. 7(1) and (4): entitlement to provide ANS for certified entities; military provision
  without certification.
* Art. 8(1) to (3): exclusive designation of air traffic service (ATS) providers, the four
  cumulative conditions with ownership of "more than 50 %", the derogation for a limited part of
  the airspace bordering a third country, and the prohibited designation conditions.
* Art. 9: cooperation of designated ATS and MET providers subject to authorisation, written
  agreements notified to the NSA and NCA.
* Art. 10 and Art. 11(1): optional exclusive MET designation; procurement of MET by an ATS
  provider only where no MET provider is designated.
* Art. 11(2), (3), (6) and (7): procurement of aerodrome and approach control by airport
  operators, the four selection conditions, the derogation for global satellite service
  providers certified before entry into force, and the exemption of airport-procured ATS
  providers from Arts. 23, 24, 25 and 27.
* Art. 14(1): the PRB has seven members, non-renewable 5-year term.
* Art. 21(2) and Art. 29(2): terminal ANS at airports with less than 80 000 IFR air transport
  movements per year are outside the performance and charging schemes unless the Member State
  decides otherwise.
* Art. 21(3): reference periods of 3 to 5 years; the key performance areas (climate and
  environment, capacity, cost-efficiency) for en route and terminal ANS.
* Art. 21(4), last subparagraph: the cost allocation principles at the latest 12 months before
  the start of each reference period.
* Art. 23(7): joint performance plans (one reference period, one joint target, cross-border).
* Art. 24: the assessment procedure of draft performance plans and the committee procedures.
* Art. 25(3): corrective measures where targets are missed and the ANSP has reasonable means.
* Art. 26(4): adoption of the Network Performance Plan or request for revision.
* Art. 27(4): revision of targets by a Member State during a reference period.
* Art. 29(3), (5), Art. 30: cost bases, the cost categories of Art. 30(6), oversight and
  Eurocontrol costs at the Member State's option, penalties excluded (Art. 30(4)), no
  cross-subsidy between en route and terminal ANS (Art. 30(5)).
* Art. 31(1), (3): unit rates per calendar year and charging zone, Commission verification.
* Art. 32(2) to (4), (7): en route and terminal charges, approach and departure counting as one
  flight, exemptions, revenue-neutral modulation.
* Art. 34(2): Commission investigation concluded within four months.
* Art. 36(3): separate accounts.
* Art. 56: repeal of Regulations 549/2004, 550/2004 and 551/2004.
* Art. 58: transitional rules (2 December 2026, 2 June 2025, the third and fourth reference
  periods, Implementing Decision 2019/709).
* Art. 59: entry into force on the twentieth day after publication (1 December 2024);
  Arts. 4(3), 4(5), 36(3) and 53 from 2 December 2026; Arts. 13 to 16 six months after entry
  into force (1 June 2025); Arts. 21 to 34 for the fifth and later reference periods.

## Assumptions

- Legal qualifications (certification, security requirements, effective control, necessity and
  proportionality, reasonable means of mitigation) are Boolean inputs.
- Ownership is in basis points (10 000 = 100 %); "more than 50 %" is strictly above 5 000.
- "Until" a date in Art. 58 means up to the day before that date, so that the repealed rule and
  the new rule applying "from" the same date (Art. 59) never overlap. Under this reading the
  former Performance Review Body (until 2 June 2025) and the new PRB (from 1 June 2025) overlap
  on 1 June 2025; the text gives no other end date.
- "Several Member States" in Art. 23(7) means at least two.
- Amounts are in euro cents; charges are unit rate times service units (Art. 32(2), (3)), the
  service unit formulas and the adjustments being in the implementing acts (Art. 33).
- Reference periods are numbered as in practice (third 2020 to 2024, fourth 2025 to 2029).
- The end of the fourth reference period in Art. 58(4) is a parameter.

Not modelled: definitions beyond the service kinds (Art. 2), the common information services
(Art. 12), the PRB beyond its composition (Arts. 13, 15 to 20), the Union-wide target criteria
(Art. 22(2)), network management and the Network Manager (Arts. 37 to 39), airspace, data and
SESAR rules (Arts. 40 to 47), committee, third countries, confidentiality, evaluation and
safeguards (Arts. 48 to 52, 54, 55) and the amendments to Regulation 2018/1139 (Art. 57).
-/

namespace EuLaw.Transport.SingleEuropeanSky

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Dates (Art. 59) -/

/-- Publication in the Official Journal: OJ L, 2024/2803, 11 November 2024. -/
def publication : Date := ⟨2024, 11, 11⟩

/-- Art. 59, first paragraph: entry into force on the twentieth day following publication,
    1 December 2024 (`entry_into_force_1_december_2024`). -/
def entryIntoForceDate : Date := ⟨2024, 12, 1⟩

/-- Art. 59, second and fourth paragraphs: Arts. 4(3), 4(5), 36(3) and 53 apply from
    2 December 2026 (also the end date of Art. 58(1) and (5)). -/
def deferredApplication : Date := ⟨2026, 12, 2⟩

/-- Art. 59, third paragraph: Arts. 13 to 16 (the PRB) apply 6 months after entry into force,
    1 June 2025 (`prb_application_1_june_2025`). -/
def prbApplication : Date := ⟨2025, 6, 1⟩

/-- Art. 58(2): the former Performance Review Body continues until 2 June 2025. -/
def formerPrbEnd : Date := ⟨2025, 6, 2⟩

/-- Art. 59 and Art. 297(1) TFEU: the twentieth day following 11 November 2024 is
    1 December 2024. -/
theorem entry_into_force_1_december_2024 :
    entryIntoForce publication (some .twentiethDay) = entryIntoForceDate := by decide

/-- Art. 59: six months after 1 December 2024 is 1 June 2025. -/
theorem prb_application_1_june_2025 : entryIntoForceDate.addMonths 6 = prbApplication := by
  decide

/-- Art. 58(2) and Art. 59: the new PRB applies before the former body stops (one-day overlap
    under the reading of the module docstring). -/
theorem prb_handover_overlap :
    prbApplication < formerPrbEnd ∧ formerPrbEnd.toDays - prbApplication.toDays = 1 := by
  decide

/-- Provisions with their own application date under Art. 59. -/
inductive Provision where
  /-- Art. 4(3): NSA independence from ANSPs. -/
  | art4_3
  /-- Art. 4(5): NSA joined with another regulatory authority. -/
  | art4_5
  /-- Art. 36(3): separate accounts. -/
  | art36_3
  /-- Art. 53: penalties. -/
  | art53
  /-- Arts. 13 to 16: the Performance Review Board. -/
  | prb
  /-- Any other provision: applies from entry into force. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 59: the date from which a provision applies. -/
def applicationDate : Provision → Date
  | .art4_3 | .art4_5 | .art36_3 | .art53 => deferredApplication
  | .prb => prbApplication
  | .other => entryIntoForceDate

/-- Art. 59: whether a provision applies on a given day. -/
def applies (p : Provision) (d : Date) : Bool := decide (applicationDate p ≤ d)

/-- Art. 59: no provision applies before entry into force. -/
theorem nothing_before_entry_into_force (p : Provision) (d : Date)
    (h : d < entryIntoForceDate) : applies p d = false := by
  have hd : d.toDays < entryIntoForceDate.toDays := h
  have h3 : entryIntoForceDate.toDays ≤ (applicationDate p).toDays := by cases p <;> decide
  have hn : ¬ applicationDate p ≤ d := by
    intro h'
    have h'' : (applicationDate p).toDays ≤ d.toDays := h'
    omega
  simp [applies, hn]

/-! ## Art. 58: transitional rules -/

/-- Art. 58(1) and (5): Art. 4(2) of Regulation 549/2004 (NSA independence), Art. 12(3) of
    Regulation 550/2004 and Art. 9 of Regulation 549/2004 (penalties) continue to apply until
    2 December 2026 (exclusive, see the assumptions). -/
def oldRuleContinues (d : Date) : Bool := decide (d < deferredApplication)

/-- Art. 58(1), (5) and Art. 59: from entry into force, exactly one regime of NSA independence
    and of penalties applies on every day, the old one or the new one. -/
theorem seamless_handover (d : Date) :
    oldRuleContinues d = !applies .art4_3 d ∧ oldRuleContinues d = !applies .art53 d := by
  have iff : (d < deferredApplication) ↔ ¬ (deferredApplication ≤ d) := by
    constructor
    · intro h1 h2
      have a : d.toDays < deferredApplication.toDays := h1
      have b : deferredApplication.toDays ≤ d.toDays := h2
      omega
    · intro h1
      have a : ¬ deferredApplication.toDays ≤ d.toDays := h1
      show d.toDays < deferredApplication.toDays
      omega
  have key : decide (d < deferredApplication) = !decide (deferredApplication ≤ d) := by
    simp only [iff, decide_not]
  exact ⟨key, key⟩

/-- Regimes governing the performance and charging schemes for a reference period. -/
inductive Regime where
  /-- Art. 58(3): Art. 11 of Regulation 549/2004 and Art. 15 of Regulation 550/2004 and their
      implementing acts. -/
  | repealedRegulations
  /-- Art. 59, third paragraph: Arts. 21 to 34 of this Regulation. -/
  | thisRegulation
  deriving DecidableEq, Repr

/-- Art. 58(3) and Art. 59: the third and fourth reference periods stay under the repealed
    rules; the fifth and later fall under Arts. 21 to 34. -/
def regimeFor (referencePeriod : Nat) : Regime :=
  if referencePeriod ≤ 4 then .repealedRegulations else .thisRegulation

/-- Art. 58(3): the third reference period (2020 to 2024, five years as in
    `SesCovidMeasures.rp3Years`) stays under the repealed rules. -/
theorem rp3_repealed_rules :
    regimeFor 3 = .repealedRegulations ∧ SesCovidMeasures.rp3Years = 5 := ⟨rfl, rfl⟩

/-- Art. 59: the fifth reference period is the first under this Regulation. -/
theorem rp5_first_new : regimeFor 4 = .repealedRegulations ∧ regimeFor 5 = .thisRegulation :=
  ⟨rfl, rfl⟩

/-- Art. 58(4): Implementing Decision 2019/709 (Network Manager) applies until the end of the
    fourth reference period or until an implementing act under Art. 38(3), whichever is the
    earliest; `newAct` is the application date of that act, if any. -/
def decision2019_709Applies (endRp4 : Date) (newAct : Option Date) (d : Date) : Bool :=
  decide (d ≤ endRp4) && match newAct with
    | none => true
    | some a => decide (d < a)

/-- Art. 58(4): an earlier implementing act ends the Decision before the end of the period. -/
theorem decision_ends_with_new_act (endRp4 a : Date) :
    decision2019_709Applies endRp4 (some a) a = false := by
  simp only [decision2019_709Applies]
  have : decide (a < a) = false := by
    simp only [decide_eq_false_iff_not]; exact Nat.lt_irrefl _
  rw [this]; simp

/-! ## Art. 56: repeal -/

/-- Art. 56: the Regulations repealed (numbers of 2004). -/
def repealed : List Nat := [549, 550, 551]

/-- Art. 56: Regulation 552/2004 is not repealed by this Regulation (already repealed by
    Regulation 2018/1139). -/
theorem interoperability_not_repealed_here : 552 ∉ repealed := by decide

/-! ## Art. 1(4): geographical scope -/

/-- Art. 1(4): the Regulation applies in the ICAO EUR region where Member States are
    responsible for ATS, and elsewhere only where the Member State informs the Commission and
    the other Member States. -/
def inScope (icaoEur msResponsible informed : Bool) : Bool :=
  msResponsible && (icaoEur || informed)

/-- Art. 1(4): outside the EUR region, no application without information. -/
theorem outside_eur_needs_information : inScope false true false = false := rfl

/-! ## Art. 2(5): air navigation services -/

/-- Art. 2, point (5): the kinds of air navigation services, with ATS split by phase as in
    Art. 11. -/
inductive Service where
  /-- En route air traffic services. -/
  | enRouteAts
  /-- Approach control (Art. 11(2)). -/
  | approachControl
  /-- Aerodrome control (Art. 2, point (1); Art. 11(2)). -/
  | aerodromeControl
  /-- Communication, navigation and surveillance (CNS). -/
  | cns
  /-- Meteorological services for air navigation (MET). -/
  | met
  /-- Aeronautical information services (AIS, Art. 2, point (2)). -/
  | ais
  /-- Air traffic data services (ADS, Art. 2, point (7)). -/
  | ads
  deriving DecidableEq, Repr

/-- Whether a service is an air traffic service. -/
def Service.isAts : Service → Bool
  | .enRouteAts | .approachControl | .aerodromeControl => true
  | _ => false

/-! ## Art. 3: functional airspace blocks -/

/-- Art. 3: cooperation within a former functional airspace block may be maintained provided
    that it does not affect the efficient implementation of the Regulation and its costs are
    reported separately under the charging scheme. -/
def fabMaintainable (noEffectOnImplementation costsReportedSeparately : Bool) : Bool :=
  noEffectOnImplementation && costsReportedSeparately

/-- Art. 3: a FAB whose costs are mixed with other costs cannot be maintained. -/
theorem fab_costs_separate (b : Bool) : fabMaintainable b false = false := by
  cases b <;> rfl

/-! ## Art. 4: national supervisory authorities -/

/-- Art. 4(3) to (5): the facts on how an NSA is organised. -/
structure NsaSetup where
  /-- Art. 4(3): independent from ANSPs in organisational terms. -/
  orgIndependent : Bool
  /-- Art. 4(3): independent in hierarchical terms. -/
  hierIndependent : Bool
  /-- Art. 4(3): independent in decision-making terms. -/
  decisionIndependent : Bool
  /-- Art. 4(3): legally distinct from ANSPs. -/
  legallyDistinct : Bool
  /-- Art. 4(3): functionally distinct from ANSPs. -/
  functionallyDistinct : Bool
  /-- Art. 4(3): an ANSP has decision-making power over the NSA budget. -/
  anspBudgetPower : Bool
  /-- Art. 4(4): the Member State informed the Commission and documented independence. -/
  commissionInformed : Bool
  /-- Art. 4(4): the NSA takes instructions from a level with authority over the ANSP. -/
  instructedByAnspHierarchy : Bool
  /-- Art. 4(5): the NSA is joined with another regulatory authority. -/
  joined : Bool
  /-- Art. 4(5): NSA decisions are taken independently from the other tasks. -/
  joinedDecisionsIndependent : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3): independence, distinctness and no ANSP budget power. Being in the same ministry
    as an ANSP is not a criterion (Art. 4(3), last sentence). -/
def art4_3 (n : NsaSetup) : Bool :=
  n.orgIndependent && n.hierIndependent && n.decisionIndependent &&
    (n.legallyDistinct || n.functionallyDistinct) && !n.anspBudgetPower

/-- Art. 4(4): duties where the NSA is not legally distinct. -/
def art4_4 (n : NsaSetup) : Bool :=
  n.legallyDistinct || (n.commissionInformed && !n.instructedByAnspHierarchy)

/-- Art. 4(5): conditions for a joint authority. -/
def art4_5 (n : NsaSetup) : Bool := !n.joined || n.joinedDecisionsIndependent

/-- Art. 4(3) to (5) together. -/
def nsaCompliant (n : NsaSetup) : Bool := art4_3 n && art4_4 n && art4_5 n

/-- Art. 4(3): ANSP power over the NSA budget always breaches the Regulation. -/
theorem budget_power_breach (n : NsaSetup) (h : n.anspBudgetPower = true) :
    nsaCompliant n = false := by
  simp [nsaCompliant, art4_3, h]

/-- Art. 4(4): an NSA only functionally distinct needs the Commission to be informed. -/
theorem functional_needs_information (n : NsaSetup) (h1 : n.legallyDistinct = false)
    (h2 : n.commissionInformed = false) : nsaCompliant n = false := by
  simp [nsaCompliant, art4_4, h1, h2]

/-! ## Art. 5: tasks of the NSA -/

/-- Art. 5(1): the tasks of the NSA. -/
inductive NsaTask where
  /-- Point (a): financial robustness, liability, insurance, ownership, organisation. -/
  | annexVIIIPoint7
  /-- Point (b): national security and defence requirements. -/
  | securityDefence
  /-- Point (c): procurement requirements (Art. 11). -/
  | procurement
  /-- Point (d): price setting of common information services (Art. 12). -/
  | cisPricing
  /-- Point (e): the performance and charging schemes. -/
  | performanceCharging
  /-- Point (f): transparency of accounts (Art. 36). -/
  | accounts
  deriving DecidableEq, Repr

/-- Authorities that may carry out an NSA task. -/
inductive Authority where
  /-- The national supervisory authority. -/
  | nsa
  /-- The national competent authority under Regulation 2018/1139. -/
  | nca
  /-- Another authority designated by the Member State. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1): the authority in charge of a task; point (a) may be attributed to the NCA
    (second subparagraph) and point (b) to another authority. -/
def taskHolder (attributedToNca securityElsewhere : Bool) : NsaTask → Authority
  | .annexVIIIPoint7 => if attributedToNca then .nca else .nsa
  | .securityDefence => if securityElsewhere then .other else .nsa
  | _ => .nsa

/-- Art. 5(1): the performance and charging schemes always stay with the NSA. -/
theorem performance_stays_with_nsa (a b : Bool) :
    taskHolder a b .performanceCharging = .nsa := rfl

/-- Art. 5(2): actions on a certificate under Art. 41 of Regulation 2018/1139. -/
inductive CertificateAction where
  /-- Amending. -/
  | amend
  /-- Limiting. -/
  | limit
  /-- Suspending. -/
  | suspend
  /-- Revoking. -/
  | revoke
  deriving DecidableEq, Repr

/-- Art. 5(2), second subparagraph: the NSA recommends, the NCA decides on the certificate. -/
def certificateDecider (_ : CertificateAction) : Authority := .nca

/-- Art. 5(2): the NSA never decides on a certificate itself. -/
theorem nsa_only_recommends (a : CertificateAction) : certificateDecider a ≠ .nsa := by
  cases a <;> decide

/-! ## Art. 7: provision of services -/

/-- Art. 7(1): a certified entity is entitled to provide ANS, without prejudice to the
    designation rules of Arts. 8, 10 and 11(6) (`designationRequired`). -/
def entitledToProvide (certified designationRequired designated : Bool) : Bool :=
  certified && (!designationRequired || designated)

/-- Art. 7(4): the military may provide ANS without certification where the Member State so
    allows, the services are offered primarily to movements other than general air traffic,
    and the Commission and the other Member States are informed. -/
def militaryWithoutCertificate (msAllows primarilyNonGat informed : Bool) : Bool :=
  msAllows && primarilyNonGat && informed

/-- Art. 7(1): an uncertified entity is never entitled under Art. 7(1). -/
theorem uncertified_not_entitled (r d : Bool) : entitledToProvide false r d = false := rfl

/-! ## Art. 8 and Art. 11(6): conditions on providers -/

/-- The facts on a provider relevant to Art. 8(2) and Art. 11(6). -/
structure Provider where
  /-- Point (a): certificate under Art. 41 of Regulation 2018/1139 or valid declaration. -/
  certified : Bool
  /-- Art. 8(2)(b), Art. 11(6)(d): national security and defence requirements. -/
  security : Bool
  /-- Art. 8(2)(c), Art. 11(6)(b): principal place of business in a Member State. -/
  pbInMemberState : Bool
  /-- Ownership by Member States or their nationals, in basis points. -/
  euOwnershipBp : Nat
  /-- Effective control by Member States or their nationals. -/
  effectiveControl : Bool
  /-- An agreement with a third country to which the Union is a party provides otherwise. -/
  thirdCountryAgreement : Bool
  deriving DecidableEq, Repr

/-- Art. 8(2)(d), Art. 11(6)(c): owned more than 50 % and effectively controlled, unless a
    third-country agreement provides otherwise. -/
def ownershipOk (p : Provider) : Bool :=
  p.thirdCountryAgreement || (decide (5000 < p.euOwnershipBp) && p.effectiveControl)

/-- Art. 8(2), first subparagraph: the four cumulative conditions. -/
def atsConditions (p : Provider) : Bool :=
  p.certified && p.security && p.pbInMemberState && ownershipOk p

/-- Art. 8(2), second subparagraph: the derogation from points (c) and (d) for a limited part
    of the airspace bordering the airspace of a third country. Points (a) and (b) remain. -/
def atsDesignable (p : Provider) (limitedBorderPart : Bool) : Bool :=
  atsConditions p || (limitedBorderPart && p.certified && p.security)

/-- Art. 8(2)(d): exactly 50 % ownership is not enough. -/
theorem half_ownership_insufficient (p : Provider) (h1 : p.euOwnershipBp = 5000)
    (h2 : p.thirdCountryAgreement = false) : ownershipOk p = false := by
  simp [ownershipOk, h1, h2]

/-- Art. 8(2): the border derogation never dispenses with the certificate. -/
theorem derogation_keeps_certificate (p : Provider) (b : Bool) (h : p.certified = false) :
    atsDesignable p b = false := by
  simp [atsDesignable, atsConditions, h]

/-- Art. 8(3): conditions a Member State may attach to a designation. -/
inductive DesignationCondition where
  /-- Point (a): ownership by the designating Member State or its nationals. -/
  | nationalOwnership
  /-- Point (b): principal place of operation or seat in the designating Member State. -/
  | nationalSeat
  /-- Point (c): use only of facilities in the designating Member State. -/
  | nationalFacilities
  /-- Any other condition (Art. 8(4) rights and obligations). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(3): the three listed conditions are allowed only where they do not restrict the
    freedoms, or the restriction is justified by a legitimate objective of general interest and
    proportionate. -/
def conditionAllowed (c : DesignationCondition) (restricts justified proportionate : Bool) :
    Bool :=
  match c with
  | .other => true
  | _ => !restricts || (justified && proportionate)

/-- Art. 8(3)(a): an unjustified restrictive nationality condition is not allowed. -/
theorem no_unjustified_nationality :
    conditionAllowed .nationalOwnership true false true = false := rfl

/-! ## Art. 9: relations between providers -/

/-- Art. 9: cooperation with another certified provider; designated ATS and MET providers need
    the authorisation of the Member States concerned, and the agreement must be written and
    notified to the NSA and the NCA. -/
def cooperationLawful (otherCertified designated authorised writtenNotified : Bool) : Bool :=
  otherCertified && (!designated || authorised) && writtenNotified

/-- Art. 9(1): a designated provider cannot cooperate without authorisation. -/
theorem designated_needs_authorisation (c w : Bool) :
    cooperationLawful c true false w = false := by
  cases c <;> rfl

/-! ## Art. 10 and Art. 11: MET and procurement -/

/-- Art. 11(1): a designated ATS provider may procure CNS, AIS or ADS under market conditions,
    and MET only where no MET provider is designated under Art. 10. -/
def atsMayProcure (metDesignated : Bool) : Service → Bool
  | .cns | .ais | .ads => true
  | .met => !metDesignated
  | _ => false

/-- Art. 10 and Art. 11(1): an exclusive MET designation excludes procuring MET. -/
theorem met_designation_excludes : atsMayProcure true .met = false := rfl

/-- Art. 11(2): airport operators may, if the Member State allows, procure only aerodrome and
    approach control. -/
def airportMayProcure (msAllows : Bool) : Service → Bool
  | .aerodromeControl | .approachControl => msAllows
  | _ => false

/-- Art. 11(2): an airport operator never procures en route ATS. -/
theorem no_en_route_procurement (b : Bool) : airportMayProcure b .enRouteAts = false := rfl

/-- Art. 11(6): the conditions for selection after a procurement, with the derogation from
    points (b) and (c) for a global satellite service provider certified before entry into
    force (`certifiedOn`). -/
def selectable (p : Provider) (globalSatellite : Bool) (certifiedOn : Option Date) : Bool :=
  let satelliteDerogation := globalSatellite && match certifiedOn with
    | some c => decide (c < entryIntoForceDate)
    | none => false
  p.certified && p.security &&
    (satelliteDerogation || (p.pbInMemberState && ownershipOk p))

/-- Art. 11(6): a satellite provider certified on the day of entry into force does not benefit
    from the derogation. -/
theorem satellite_cutoff (p : Provider) (h : p.pbInMemberState = false) :
    selectable p true (some entryIntoForceDate) = false := by
  have : decide (entryIntoForceDate < entryIntoForceDate) = false := by
    simp only [decide_eq_false_iff_not]; exact Nat.lt_irrefl _
  simp [selectable, h, this]

/-- Art. 11(7): Arts. 23, 24, 25 and 27 do not apply to ATS providers designated after an
    airport procurement under Art. 11(2) and (3). -/
def performancePlanArticlesApply (airportProcured : Bool) : Bool := !airportProcured

/-! ## Art. 14: composition of the PRB -/

/-- Art. 14(1): the PRB has seven members, including its chair. -/
def prbMembers : Nat := 7

/-- Art. 14(1): non-renewable term of office in years. -/
def prbTermYears : Nat := 5

/-- Art. 14(1): a person may serve at most one term. -/
def prbMaxYears (terms : Nat) : Nat := prbTermYears * min terms 1

/-- Art. 14(1): no PRB member serves more than five years. -/
theorem prb_term_cap (t : Nat) : prbMaxYears t ≤ 5 := by
  simp [prbMaxYears, prbTermYears]; omega

/-! ## Arts. 21 and 29: scope of the performance and charging schemes -/

/-- Art. 21(2) and Art. 29(2): the IFR movement threshold. -/
def ifrThreshold : Nat := 80000

/-- Art. 21(2) and Art. 29(2): terminal ANS at an airport fall under the schemes if the airport
    has at least 80 000 IFR air transport movements per year or the Member State so decides. -/
def terminalInSchemes (ifrMovements : Nat) (msDecides : Bool) : Bool :=
  decide (ifrThreshold ≤ ifrMovements) || msDecides

/-- Art. 21(2): the threshold is inclusive at 80 000. -/
theorem threshold_edges :
    terminalInSchemes 79999 false = false ∧ terminalInSchemes 80000 false = true :=
  ⟨rfl, rfl⟩

/-- Art. 21(2): more traffic never takes an airport out of the schemes. -/
theorem terminal_mono (a b : Nat) (m : Bool) (h : a ≤ b)
    (ha : terminalInSchemes a m = true) : terminalInSchemes b m = true := by
  cases m
  · simp only [terminalInSchemes, ifrThreshold, Bool.or_false] at ha
    have ha' : 80000 ≤ a := of_decide_eq_true ha
    have hb : 80000 ≤ b := Nat.le_trans ha' h
    simp [terminalInSchemes, ifrThreshold, hb]
  · simp [terminalInSchemes]

/-- Art. 21(3): reference periods last between 3 and 5 years. -/
def validReferencePeriod (years : Nat) : Bool := decide (3 ≤ years ∧ years ≤ 5)

/-- Art. 21(3): the third reference period (five years) is a valid length. -/
theorem rp3_valid : validReferencePeriod SesCovidMeasures.rp3Years = true := rfl

/-- Art. 21(3)(a): key performance areas. -/
inductive Kpa where
  /-- Climate and environment. -/
  | climateEnvironment
  /-- Capacity. -/
  | capacity
  /-- Cost-efficiency. -/
  | costEfficiency
  deriving DecidableEq, Repr

/-- Art. 21(3)(c): binding targets are required for en route ANS in all three areas, and for
    terminal ANS in capacity and cost-efficiency, and in climate and environment only once an
    implementing act under Art. 28, point (g), set terminal indicators. -/
def bindingTarget (enRoute terminalClimateKpiAdopted : Bool) : Kpa → Bool
  | .climateEnvironment => enRoute || terminalClimateKpiAdopted
  | _ => true

/-- Art. 21(3)(c)(iii): no terminal climate target without the implementing act. -/
theorem no_terminal_climate_target : bindingTarget false false .climateEnvironment = false :=
  rfl

/-- Art. 21(4), last subparagraph: the cost allocation principles must be established no later
    than 12 months before the start of the reference period. -/
def principlesInTime (adopted rpStart : Date) : Bool := decide (adopted.addMonths 12 ≤ rpStart)

/-! ## Art. 23: performance plans -/

/-- Art. 23(7): a joint performance plan involves several Member States, covers at least one
    reference period, includes at least one joint target and involves cross-border
    cooperation. -/
def jointPlanValid (memberStates referencePeriods jointTargets : Nat) (crossBorder : Bool) :
    Bool :=
  decide (2 ≤ memberStates) && decide (1 ≤ referencePeriods) && decide (1 ≤ jointTargets) &&
    crossBorder

/-- Art. 23(7): a joint plan without a joint target is not a joint performance plan. -/
theorem joint_plan_needs_target (m r : Nat) (c : Bool) : jointPlanValid m r 0 c = false := by
  simp [jointPlanValid]

/-! ## Art. 24: assessment of performance plans -/

/-- Art. 48(2) and (3): the committee procedures. -/
inductive Procedure where
  /-- Advisory procedure (Art. 48(2)). -/
  | advisory
  /-- Examination procedure (Art. 48(3)). -/
  | examination
  deriving DecidableEq, Repr

/-- Art. 24: the outcomes of the assessment of an adopted draft performance plan. -/
inductive Outcome where
  /-- Art. 24(3), (5): approval by implementing act. -/
  | approved (p : Procedure)
  /-- Art. 24(5), fifth and sixth subparagraphs: measures insufficient, the Commission may act
      under Art. 258 TFEU. -/
  | nonCompliance
  deriving DecidableEq, Repr

/-- Art. 24(3) to (5): `meetsInitially` (no doubts), `meetsAfterExam` (after the detailed
    examination) and `measuresSufficient` (after the decision requesting a revised plan). -/
def assess (meetsInitially meetsAfterExam measuresSufficient : Bool) : Outcome :=
  if meetsInitially then .approved .advisory
  else if meetsAfterExam then .approved .advisory
  else if measuresSufficient then .approved .advisory
  else .nonCompliance

/-- Art. 24(5), second subparagraph: the decision requesting a revised plan is adopted by the
    examination procedure. -/
def revisionDecisionProcedure : Procedure := .examination

/-- Art. 24(3), (5): every approval of a performance plan is by the advisory procedure. -/
theorem approvals_advisory (a b c : Bool) (p : Procedure) (h : assess a b c = .approved p) :
    p = .advisory := by
  cases a <;> cases b <;> cases c <;> simp [assess] at h <;> exact h.symm

/-- Art. 24(3): a plan meeting the criteria is approved without detailed examination. -/
theorem direct_approval (b c : Bool) : assess true b c = .approved .advisory := rfl

/-! ## Art. 25: performance monitoring -/

/-- Art. 25(3): the NSA requires corrective measures where targets are not reached or the plan
    is not correctly implemented, to the extent that the ANSP has reasonable means to mitigate
    the impact of external factors. -/
def correctiveMeasuresRequired (targetMissed badImplementation reasonableMeans : Bool) : Bool :=
  (targetMissed || badImplementation) && reasonableMeans

/-- Art. 25(3): no corrective measures where the ANSP had no reasonable means. -/
theorem no_measures_without_means (a b : Bool) : correctiveMeasuresRequired a b false = false :=
  by cases a <;> cases b <;> rfl

/-! ## Art. 26: Network Performance Plan -/

/-- Art. 26(4): the Commission adopts the draft Network Performance Plan if it is complete and
    shows adequate performance improvements, otherwise it requests a revised draft (`false`). -/
def nppAdopted (complete adequate : Bool) : Bool := complete && adequate

/-! ## Art. 27: revision during a reference period -/

/-- Art. 27(4): a Member State may revise targets during a reference period where alert
    thresholds are reached or the initial data are, to a significant and lasting extent, no
    longer accurate due to unforeseeable circumstances, and the Commission approves because the
    revision is necessary, proportionate and consistent with Union-wide targets. -/
def nationalRevisionAllowed (alert inaccurate necessary proportionate consistent : Bool) :
    Bool :=
  (alert || inaccurate) && necessary && proportionate && consistent

/-- Art. 27(4): without a trigger, no revision, however proportionate. -/
theorem revision_needs_trigger : nationalRevisionAllowed false false true true true = false :=
  rfl

/-! ## Art. 30: cost bases -/

/-- Art. 30(2), (3) and (6): the cost items of a charging zone, in euro cents. -/
structure Costs where
  /-- Art. 30(6): staff costs. -/
  staff : Nat
  /-- Art. 30(6): operating costs other than staff costs. -/
  operating : Nat
  /-- Art. 30(6): depreciation costs. -/
  depreciation : Nat
  /-- Art. 30(6): cost of capital (Art. 29(3): may include a reasonable return on assets). -/
  capital : Nat
  /-- Art. 30(6): exceptional costs. -/
  exceptional : Nat
  /-- Art. 30(3)(a): oversight costs of the national authorities. -/
  oversight : Nat
  /-- Art. 30(3)(c): costs from the Eurocontrol Convention. -/
  eurocontrol : Nat
  /-- Art. 30(4): penalties imposed under Art. 53. -/
  penalties : Nat
  deriving DecidableEq, Repr

/-- Art. 30(1) to (4): the determined costs; oversight and Eurocontrol costs only where the
    Member State so decides, penalties never. -/
def determinedCosts (c : Costs) (oversightIn eurocontrolIn : Bool) : Nat :=
  c.staff + c.operating + c.depreciation + c.capital + c.exceptional +
    (if oversightIn then c.oversight else 0) + (if eurocontrolIn then c.eurocontrol else 0)

/-- Art. 30(4): penalties never enter the cost base. -/
theorem penalties_excluded (c : Costs) (n : Nat) (o e : Bool) :
    determinedCosts { c with penalties := n } o e = determinedCosts c o e := rfl

/-- Art. 30(3)(a): including oversight costs never lowers the cost base. -/
theorem oversight_option_mono (c : Costs) (e : Bool) :
    determinedCosts c false e ≤ determinedCosts c true e := by
  simp [determinedCosts]

/-- Categories of ANS for cross-subsidy purposes (Art. 30(5)). -/
inductive Category where
  /-- En route ANS. -/
  | enRoute
  /-- Terminal ANS. -/
  | terminal
  deriving DecidableEq, Repr

/-- Art. 30(5): cross-subsidy between en route and terminal ANS is never allowed; within one
    category only where objectively justified and transparently identified (Art. 36(3)). -/
def crossSubsidyAllowed (src dst : Category) (justified identified : Bool) : Bool :=
  src == dst && justified && identified

/-- Art. 30(5): no cross-subsidy from en route to terminal, whatever the justification. -/
theorem no_en_route_to_terminal (j i : Bool) :
    crossSubsidyAllowed .enRoute .terminal j i = false := rfl

/-- Art. 29(5): charge revenues may not finance services provided under market conditions
    (Art. 11) or other commercial activities. -/
def chargeRevenueUseAllowed (marketService commercial : Bool) : Bool :=
  !marketService && !commercial

/-! ## Arts. 31 and 32: unit rates and charges -/

/-- Art. 31(3): a unit rate set by a Member State stands if the Commission finds it compliant;
    otherwise it must be reviewed and amended (`none`). -/
def unitRateStands (rate : Nat) (compliant : Bool) : Option Nat :=
  if compliant then some rate else none

/-- Art. 32(2): the en route charge of a flight in a charging zone, the unit rate in cents per
    service unit times the en route service units (hundredths of a unit, rounded down). -/
def enRouteCharge (unitRateCents serviceUnitsHundredths : Nat) : Nat :=
  unitRateCents * serviceUnitsHundredths / 100

/-- Art. 32(3): the terminal charge of a flight; approach and departure count as one flight. -/
def terminalCharge (unitRateCents terminalServiceUnitsHundredths : Nat) : Nat :=
  unitRateCents * terminalServiceUnitsHundredths / 100

/-- Art. 32(3): the terminal charges for a number of movements, counting an arrival and the
    following departure as a single flight. -/
def terminalChargesForRotations (rotations unitRateCents unitsHundredths : Nat) : Nat :=
  rotations * terminalCharge unitRateCents unitsHundredths

/-- Art. 32(2): the en route charge grows with the service units. -/
theorem enRoute_mono (r a b : Nat) (h : a ≤ b) : enRouteCharge r a ≤ enRouteCharge r b :=
  Nat.div_le_div_right (Nat.mul_le_mul_left r h)

/-- Art. 32(4): an exemption is lawful only where its cost is covered by other resources and
    not passed on to other airspace users. -/
def exemptionLawful (coveredOtherwise passedOn : Bool) : Bool := coveredOtherwise && !passedOn

/-- Art. 32(7): a modulation is revenue neutral if the advantages and disadvantages (signed,
    in cents) cancel out. -/
def revenueNeutral (modulations : List Int) : Bool := modulations.foldl (· + ·) 0 == 0

/-! ## Art. 34: review of compliance -/

/-- Art. 34(2): the Commission concludes an investigation within four months. -/
def investigationDeadline (opened : Date) : Date := opened.addMonths 4

/-! ## Art. 36: separate accounts -/

/-- Art. 36(3): situations requiring separate accounts per activity, in addition to separate
    accounts for each ANS. -/
def separateActivityAccounts (procuredAndOther ansAndOther unionAndThirdCountry : Bool) :
    Bool :=
  procuredAndOther || ansAndOther || unionAndThirdCountry

/-- Art. 36(3) and Art. 59: the duty applies from 2 December 2026. -/
theorem separate_accounts_from_2026 :
    applies .art36_3 ⟨2026, 12, 1⟩ = false ∧ applies .art36_3 ⟨2026, 12, 2⟩ = true := by
  decide

end EuLaw.Transport.SingleEuropeanSky
