import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Programmes.CERV

/-!
# Union Space Programme and EUSPA: Regulation (EU) 2021/696

Regulation (EU) 2021/696 of the European Parliament and of the Council of 28 April 2021
establishing the Union Space Programme and the European Union Agency for the Space Programme and
repealing Regulations (EU) No 912/2010, (EU) No 1285/2013 and (EU) No 377/2014 and Decision
No 541/2014/EU, OJ L 170, 12.5.2021, p. 69, ELI <http://data.europa.eu/eli/reg/2021/696/oj>.

Version used: the text `32021R0696` as retrieved from CELLAR (the OJ version). CELLAR records no
amending act and no corrigendum for this Regulation, so the OJ text is the text in force. In
particular, no act amending Art. 11 was found: the budget history below has a single entry.
Whether later acts (for example the IRIS² Regulation or the STEP Regulation) reallocate money to
or from this Programme without amending its text was not checked against their text in this run.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: the Programme runs for the MFF 2021-2027; the Agency succeeds the European GNSS Agency.
* Art. 3(1): five components, Galileo, EGNOS, Copernicus, SSA and GOVSATCOM; SSA has the SST,
  SWE and NEO sub-components (Art. 3(1)(d)(i) to (iii)). Art. 3(1)(c): Copernicus is based on a
  free, full and open data policy.
* Art. 7(1) to (3): participation of EEA-EFTA states, candidate and neighbourhood countries,
  other third countries and international organisations, part by part; the SST sub-component is
  never open; the four conditions of the specific agreement of Art. 7(2) (reused from CERV
  Art. 8(d)); the security gate of Art. 7(3).
* Art. 8(1) to (3): access to GOVSATCOM services and to SST services by third countries and
  international organisations; publicly available SST services need no agreement.
* Art. 11(1): EUR 14,880 billion in current prices, split as EUR 9,017 billion (Galileo and
  EGNOS), EUR 5,421 billion (Copernicus) and EUR 0,442 billion (SSA and GOVSATCOM); the split adds
  up exactly (`split_sum`).
* Art. 11(2): reallocation between categories by the Commission up to 7,5 %, beyond that by
  implementing act (examination procedure of Art. 107(3)).
* Arts. 11(3), 11(4)(d), 46(4) and 110(2): which expenses the envelope covers; the extension of
  EGNOS coverage beyond the Member States in Europe is not covered.
* Art. 12(1) and (2): revenue finances the component that generated it; conditions for an
  additional Member State contribution.
* Art. 24(2) to (5): security eligibility conditions and their waivers.
* Art. 36: the Security Accreditation Board is the accreditation authority for every component.
* Art. 37(b) and (k), Art. 38(2)(b): consensus first; EASA's aviation accreditation of EGNOS is
  unaffected; the kinds of accreditation decision.
* Art. 39(1): one representative per Member State, one of the Commission and one of the High
  Representative; four-year renewable term.
* Art. 40: failing consensus, qualified majority under Art. 16 TEU (reused from
  `Institutions.Voting`); the Commission and High Representative representatives do not vote.
* Art. 41(1) and (3): decisions addressed to the Commission; immediate information of the
  European Parliament and Council on significant effects.
* Arts. 45(1) and 46(1): the Galileo and EGNOS services and their charging; Art. 46(2): EGNOS
  coverage of the Member States in Europe by the end of 2026.
* Art. 53(1): the free, full and open Copernicus data policy, its six user rights and its
  limitations.
* Art. 55(1) and (2): the four SST services, free of charge.
* Art. 57(3): a new joint SST proposal by at least five Member States.
* Art. 109(1): repeals with effect from 1 January 2021.
* Art. 110(1): the SST Consortium serves until three months after the SST partnership agreement
  is signed.
* Art. 111: entry into force on the day of publication (12 May 2021), application from
  1 January 2021.

## Assumptions

1. Art. 11(2), "7,5 % of the category of expenditure that receives the funds or the category
   that provides the funds": the Commission may act alone only if the cumulative amount stays
   within 7,5 % of both categories (the second sentence requires an implementing act once
   either threshold is exceeded). The lenient reading (either base suffices) is given as
   `lenientProcedure`; the readings differ (`readings_differ`).
2. Art. 11(2): the bases are the amounts allocated by Art. 11(1), and the cumulative amount is
   counted per ordered pair of categories; the caller supplies it.
3. Art. 11(1)(c): the SWE (space weather) and NEO sub-components are financed from the "SSA and
   GOVSATCOM" category, since they are part of SSA (Art. 3(1)(d)); there is no separate space
   weather line.
4. Art. 7: Member States participate in every part, including SST (Art. 57); Art. 7 concerns
   only third countries and international organisations. Whether an agreement or arrangement
   is in force, and whether security interests are preserved (Art. 7(3)), are inputs.
5. Art. 8(2): modelled for third countries and international organisations without their
   headquarters in the Union; the case of those headquartered in the Union is not addressed by
   Art. 8 and is not modelled.
6. Art. 53(1)(b): of the five limitations, (ii) third-party licences and (iii) security
   limitations are modelled as restrictions on an item of data; (i), (iv) and (v) concern how
   the Commission provides the data and are not conditions on users.
7. Art. 46(2), "by the end of 2026": 31 December 2026.
8. Art. 39(1): a four-year term ends on the same calendar day four years later
   (`Date.addMonths` with 48 months).

Not modelled: objectives (Art. 4), access to space and space sector actions (Arts. 5 and 6) beyond
their financing, ownership of assets (Art. 9), procurement and grants (Arts. 13 to 23), governance
(Arts. 26 to 35), the classified-information rules (Art. 43), Copernicus and SSA eligible actions
other than those above, GOVSATCOM sharing (Arts. 62 to 69), the Agency (Arts. 70 to 99),
programming, evaluation and committees (Arts. 100 to 108).
-/

namespace EuLaw.Programmes.SpaceProgramme

open EuLaw.Time
open EuLaw.Programmes.CERV (CountryKind Agreement)
open EuLaw.Institutions (Ballot Qmv MemberState allStates)

/-! ## Dates (Arts. 1, 109 and 111) -/

/-- Art. 111: the Regulation was published in OJ L 170 of 12 May 2021. -/
def published : Date := ⟨2021, 5, 12⟩

/-- Art. 111, first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 111, second paragraph: the Regulation applies from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Arts. 1 and 11(1): the last day of the period 2021-2027. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Arts. 1 and 11(1): whether a date falls within the programme period. -/
def inPeriod (d : Date) : Bool := decide (applicationDate ≤ d) && decide (d ≤ periodEnd)

/-- Art. 111: entry into force on 12 May 2021. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2021, 5, 12⟩ := by decide

/-- Art. 111: the Regulation applies retroactively, before its entry into force. -/
theorem applies_before_in_force : applicationDate < entryIntoForce := by decide

/-- Art. 109(1): the acts repealed. -/
inductive RepealedAct where
  /-- Regulation (EU) No 912/2010 (European GNSS Agency). -/
  | reg912_2010
  /-- Regulation (EU) No 1285/2013 (Galileo and EGNOS). -/
  | reg1285_2013
  /-- Regulation (EU) No 377/2014 (Copernicus). -/
  | reg377_2014
  /-- Decision No 541/2014/EU (SST support framework). -/
  | dec541_2014
  deriving DecidableEq, Repr

/-- Art. 109(1): the repeal takes effect on 1 January 2021 for every repealed act. -/
def repealDate (_ : RepealedAct) : Date := ⟨2021, 1, 1⟩

/-- Arts. 109(1) and 111: the repeal coincides with the date of application. -/
theorem repeal_at_application (a : RepealedAct) : repealDate a = applicationDate := rfl

/-! ## Components (Art. 3) -/

/-- Art. 3(1)(a) to (e): the components of the Programme. -/
inductive Component where
  /-- Art. 3(1)(a): the autonomous civil global navigation satellite system. -/
  | galileo
  /-- Art. 3(1)(b): the European Geostationary Navigation Overlay Service. -/
  | egnos
  /-- Art. 3(1)(c): the Earth observation system. -/
  | copernicus
  /-- Art. 3(1)(d): Space Situational Awareness. -/
  | ssa
  /-- Art. 3(1)(e): governmental satellite communications. -/
  | govsatcom
  deriving DecidableEq, Repr

/-- Art. 3(1): the list of components. -/
def components : List Component := [.galileo, .egnos, .copernicus, .ssa, .govsatcom]

/-- Art. 3(1): every component is listed. -/
theorem components_complete (c : Component) : c ∈ components := by cases c <;> decide

/-- Art. 3(1): five components, none listed twice. -/
theorem components_five : components.length = 5 ∧ components.Nodup := by decide

/-- Art. 3(1)(d)(i) to (iii): the SSA sub-components. -/
inductive SsaSub where
  /-- (i) space surveillance and tracking. -/
  | sst
  /-- (ii) space weather. -/
  | swe
  /-- (iii) near-Earth objects. -/
  | neo
  deriving DecidableEq, Repr

/-- Art. 7: the parts to which participation is opened, at the level of the SSA
    sub-components. -/
inductive Part where
  | galileo | egnos | copernicus | sst | swe | neo | govsatcom
  deriving DecidableEq, Repr

/-- Art. 3(1): the component to which a part belongs. -/
def Part.component : Part → Component
  | .galileo => .galileo
  | .egnos => .egnos
  | .copernicus => .copernicus
  | .sst | .swe | .neo => .ssa
  | .govsatcom => .govsatcom

/-- Art. 3(1): all parts. -/
def parts : List Part := [.galileo, .egnos, .copernicus, .sst, .swe, .neo, .govsatcom]

/-- Art. 3(1): every component has at least one part. -/
theorem parts_cover (c : Component) : ∃ p ∈ parts, p.component = c := by
  cases c
  · exact ⟨.galileo, by decide, rfl⟩
  · exact ⟨.egnos, by decide, rfl⟩
  · exact ⟨.copernicus, by decide, rfl⟩
  · exact ⟨.sst, by decide, rfl⟩
  · exact ⟨.govsatcom, by decide, rfl⟩

/-! ## Budget (Art. 11) -/

/-- Art. 11(1), second subparagraph: the categories of expenditure. -/
inductive Category where
  /-- Art. 11(1)(a): Galileo and EGNOS. -/
  | galileoEgnos
  /-- Art. 11(1)(b): Copernicus. -/
  | copernicus
  /-- Art. 11(1)(c): SSA and GOVSATCOM. -/
  | ssaGovsatcom
  deriving DecidableEq, Repr

/-- Art. 11(1): the category financing each component (Assumption 3). -/
def Component.category : Component → Category
  | .galileo | .egnos => .galileoEgnos
  | .copernicus => .copernicus
  | .ssa | .govsatcom => .ssaGovsatcom

/-- Art. 11(1): EUR `m` million in euro cents. -/
def eurMillion (m : Nat) : Nat := m * 100000000

/-- Art. 11(1), first subparagraph: EUR 14,880 billion in current prices, in cents. -/
def envelope : Nat := eurMillion 14880

/-- Art. 11(1)(a) to (c): the amount of each category, in cents. -/
def allocation : Category → Nat
  | .galileoEgnos => eurMillion 9017
  | .copernicus => eurMillion 5421
  | .ssaGovsatcom => eurMillion 442

/-- Art. 11(1): the sum of the three categories of a distribution. -/
def total (a : Category → Nat) : Nat := a .galileoEgnos + a .copernicus + a .ssaGovsatcom

/-- Art. 11(1): the three categories add up to the envelope of EUR 14,880 billion. -/
theorem split_sum : total allocation = envelope := by decide

/-- Art. 11(1): Galileo and EGNOS receive more than half of the envelope, SSA and GOVSATCOM
    less than 3 %. -/
theorem split_shares :
    2 * allocation .galileoEgnos > envelope ∧ 100 * allocation .ssaGovsatcom < 3 * envelope := by
  decide

/-- Art. 11(1): an act that set the figures of Art. 11(1). Only the original act: CELLAR
    records no amending act. -/
inductive BudgetAct where
  /-- Regulation (EU) 2021/696 as published, OJ L 170, 12.5.2021. -/
  | original
  deriving DecidableEq, Repr

/-- Art. 11(1): a version of the budget, with the date from which it applies. -/
structure BudgetVersion where
  /-- The act that set the figures. -/
  act : BudgetAct
  /-- The date from which the figures apply. -/
  applicableFrom : Date
  /-- The envelope of Art. 11(1), first subparagraph, in cents. -/
  envelope : Nat
  /-- The categories of Art. 11(1), second subparagraph, in cents. -/
  alloc : Category → Nat

/-- Art. 11(1): the version history of the budget, oldest first. -/
def versions : List BudgetVersion := [⟨.original, applicationDate, envelope, allocation⟩]

/-- Art. 11(1): the version applicable on a date (the latest one already applicable). -/
def versionAt (d : Date) : Option BudgetVersion :=
  (versions.filter (fun v => decide (v.applicableFrom ≤ d))).getLast?

/-- Art. 11(1): in every version the categories add up to the envelope. -/
theorem versions_consistent : ∀ v ∈ versions, total v.alloc = v.envelope := by decide

/-- Art. 11(1): on 11 December 2026 the original figures apply. -/
theorem version_2026 : (versionAt ⟨2026, 12, 11⟩).map (·.act) = some .original := by decide

/-- Art. 11(2): who decides a reallocation between categories. -/
inductive Procedure where
  /-- The Commission alone. -/
  | commission
  /-- An implementing act under the examination procedure of Art. 107(3). -/
  | implementingAct
  deriving DecidableEq, Repr

/-- Art. 11(2): whether `x` is within 7,5 % of `base` (exact: `1000 * x ≤ 75 * base`). -/
def withinCeiling (x base : Nat) : Bool := decide (1000 * x ≤ 75 * base)

/-- Art. 11(2): the procedure for a cumulative reallocation of `cumulative` from `src` to `dst`
    (Assumptions 1 and 2: within 7,5 % of both categories for the Commission to act alone). -/
def reallocationProcedure (a : Category → Nat) (src dst : Category) (cumulative : Nat) :
    Procedure :=
  if withinCeiling cumulative (a src) && withinCeiling cumulative (a dst) then .commission
  else .implementingAct

/-- Art. 11(2), rejected reading (Assumption 1): 7,5 % of either category suffices. -/
def lenientProcedure (a : Category → Nat) (src dst : Category) (cumulative : Nat) : Procedure :=
  if withinCeiling cumulative (a src) || withinCeiling cumulative (a dst) then .commission
  else .implementingAct

/-- Art. 11(2): the Commission acts alone only within 7,5 % of both categories. -/
theorem commission_bound (a : Category → Nat) (src dst : Category) (x : Nat)
    (h : reallocationProcedure a src dst x = .commission) :
    1000 * x ≤ 75 * a src ∧ 1000 * x ≤ 75 * a dst := by
  unfold reallocationProcedure withinCeiling at h
  by_cases h1 : 1000 * x ≤ 75 * a src <;> by_cases h2 : 1000 * x ≤ 75 * a dst <;> simp_all

/-- Art. 11(2): once an implementing act is needed, a larger cumulative amount needs one too. -/
theorem procedure_mono (a : Category → Nat) (src dst : Category) {x y : Nat} (hxy : x ≤ y)
    (h : reallocationProcedure a src dst x = .implementingAct) :
    reallocationProcedure a src dst y = .implementingAct := by
  unfold reallocationProcedure withinCeiling at *
  by_cases h1 : 1000 * y ≤ 75 * a src
  · by_cases h2 : 1000 * y ≤ 75 * a dst
    · have g1 : 1000 * x ≤ 75 * a src := by omega
      have g2 : 1000 * x ≤ 75 * a dst := by omega
      simp [g1, g2] at h
    · simp [h2]
  · simp [h1]

/-- Art. 11(2), counterexample to the lenient reading: moving EUR 100 million from Copernicus to
    SSA and GOVSATCOM is within 7,5 % of Copernicus (EUR 406,575 million) but not of SSA and
    GOVSATCOM (EUR 33,15 million); the readings differ. -/
theorem readings_differ :
    reallocationProcedure allocation .copernicus .ssaGovsatcom (eurMillion 100) = .implementingAct ∧
    lenientProcedure allocation .copernicus .ssaGovsatcom (eurMillion 100) = .commission := by
  decide

/-- Art. 11(2): the distribution after moving `x` from `src` to `dst`. -/
def reallocate (a : Category → Nat) (src dst : Category) (x : Nat) : Category → Nat :=
  fun c => if c = src then a c - x else if c = dst then a c + x else a c

/-- Art. 11(2): a reallocation between two categories leaves the envelope unchanged. -/
theorem reallocate_total (a : Category → Nat) (src dst : Category) (x : Nat) (hne : src ≠ dst)
    (hx : x ≤ a src) : total (reallocate a src dst x) = total a := by
  cases src <;> cases dst <;> simp_all [reallocate, total] <;> omega

/-- Arts. 11(3), 11(4)(d), 46(4) and 110(2): kinds of expense. -/
inductive Expense where
  /-- Art. 11(4): activities required to fulfil the objectives of Art. 4. -/
  | componentActivity
  /-- Art. 11(3): additional measures of Art. 3(2) (Arts. 5 and 6), financed under the
      components. -/
  | additionalMeasure
  /-- Art. 11(4)(d): technical and administrative assistance. -/
  | technicalAssistance
  /-- Art. 110(2): assistance for the transition from the repealed acts. -/
  | transitionAssistance
  /-- Art. 46(3) and (4): extension of EGNOS coverage to other regions, including its specific
      operating costs. -/
  | egnosExtension
  deriving DecidableEq, Repr

/-- Arts. 11(3), 11(4), 46(4) and 110(2): whether the Art. 11 envelope may cover an expense. -/
def coveredByEnvelope : Expense → Bool
  | .egnosExtension => false
  | _ => true

/-- Art. 12(1): revenue generated by a component finances that component. -/
def revenueFinances (generatedBy : Component) : Component := generatedBy

/-- Art. 12(2): an additional Member State contribution is accepted only if it creates no
    financial or technical burden and no delay (decided by implementing act). -/
def additionalContributionAccepted (financialBurden technicalBurden delay : Bool) : Bool :=
  !financialBurden && !technicalBurden && !delay

/-! ## Participation of third countries and international organisations (Art. 7) -/

/-- Art. 7: a prospective participant; countries are classified as in CERV Art. 8. -/
inductive Participant where
  /-- A Member State or a third country of the given kind. -/
  | country (k : CountryKind)
  /-- An international organisation (Art. 7(2)(c)). -/
  | internationalOrganisation

/-- Art. 7: the legal basis on which a participant may take part in a part of the Programme. -/
inductive Basis where
  /-- Not under Art. 7: a Member State (Assumption 4). -/
  | memberState
  /-- Art. 7(1), first subparagraph: the conditions of the EEA Agreement. -/
  | eeaAgreement
  /-- Art. 7(1), second subparagraph: framework agreements, Association Council decisions or
      similar agreements, and the specific conditions. -/
  | programmeAgreements
  /-- Art. 7(2): a specific agreement under Art. 218 TFEU. -/
  | specificAgreement
  /-- Not open to the participant. -/
  | closed
  deriving DecidableEq, Repr

/-- Art. 7(1) second subparagraph and Art. 7(2)(a) and (b): the basis for candidate and
    neighbourhood countries. -/
def candidateBasis : Part → Basis
  | .copernicus | .swe | .neo => .programmeAgreements
  | .galileo | .egnos | .govsatcom => .specificAgreement
  | .sst => .closed

/-- Art. 7(1) and (2): the basis of participation of a participant in a part. -/
def basis : Participant → Part → Basis
  | .country .memberState, _ => .memberState
  | _, .sst => .closed
  | .country .eeaEfta, .govsatcom => .specificAgreement
  | .country .eeaEfta, _ => .eeaAgreement
  | .country .candidate, p => candidateBasis p
  | .country .neighbourhood, p => candidateBasis p
  | .country .other, _ => .specificAgreement
  | .internationalOrganisation, _ => .specificAgreement

/-- Art. 7: the arrangements of a prospective participant. -/
structure Arrangements where
  /-- Art. 7(1), first subparagraph: the EEA Agreement conditions are met. -/
  eeaConditions : Bool
  /-- Art. 7(1), second subparagraph: the framework agreements and specific conditions are in
      force. -/
  programmeAgreements : Bool
  /-- Art. 7(2): the specific agreement, if any (its four conditions as in CERV Art. 8(d)). -/
  agreement : Option Agreement
  /-- Art. 7(3): the essential security interests of the Union and the Member States are
      preserved. -/
  securityPreserved : Bool

/-- Art. 7(1) to (3): whether a participant takes part in a part of the Programme. -/
def participates (p : Participant) (part : Part) (r : Arrangements) : Bool :=
  match basis p part with
  | .memberState => true
  | .closed => false
  | .eeaAgreement => r.eeaConditions && r.securityPreserved
  | .programmeAgreements => r.programmeAgreements && r.securityPreserved
  | .specificAgreement => r.securityPreserved && match r.agreement with
    | some a => a.valid
    | none => false

/-- Art. 7(1) to (3): the SST sub-component is never open to third countries or international
    organisations. -/
theorem sst_closed (p : Participant) (hp : p ≠ .country .memberState) : basis p .sst = .closed := by
  match p, hp with
  | .country .memberState, h => exact absurd rfl h
  | .country .eeaEfta, _ => rfl
  | .country .candidate, _ => rfl
  | .country .neighbourhood, _ => rfl
  | .country .other, _ => rfl
  | .internationalOrganisation, _ => rfl

/-- Art. 7: no arrangement opens SST to a third country or international organisation. -/
theorem sst_never (p : Participant) (hp : p ≠ .country .memberState) (r : Arrangements) :
    participates p .sst r = false := by
  simp [participates, sst_closed p hp]

/-- Art. 7(3): a third country or international organisation takes part only if security
    interests are preserved. -/
theorem participates_needs_security (p : Participant) (part : Part) (r : Arrangements)
    (h : participates p part r = true) :
    basis p part = .memberState ∨ r.securityPreserved = true := by
  unfold participates at h
  cases hb : basis p part <;> cases ha : r.agreement <;> simp_all

/-- Art. 7(2)(b): an EEA-EFTA state takes part in GOVSATCOM only under a specific agreement,
    unlike Galileo, EGNOS and Copernicus (Art. 7(1)). -/
theorem eea_govsatcom_needs_agreement (r : Arrangements)
    (h : participates (.country .eeaEfta) .govsatcom r = true) : r.agreement.isSome = true := by
  unfold participates at h
  cases ha : r.agreement <;> simp_all [basis]

/-- Art. 7(1) and (2)(a): candidate and neighbourhood countries take part in Copernicus under
    their programme agreements, but in Galileo and EGNOS only under a specific agreement. -/
theorem candidate_galileo_vs_copernicus :
    basis (.country .candidate) .copernicus = .programmeAgreements ∧
    basis (.country .candidate) .galileo = .specificAgreement ∧
    basis (.country .neighbourhood) .egnos = .specificAgreement := by decide

/-! ## Access to services by third countries and international organisations (Arts. 8, 55) -/

/-- Art. 55(1)(a) to (d): the SST services. -/
inductive SstService where
  /-- (a) collision risk assessment and collision avoidance alerts. -/
  | collisionRisk
  /-- (b) detection and characterisation of fragmentations, break-ups or collisions. -/
  | fragmentation
  /-- (c) risk assessment of uncontrolled re-entry. -/
  | reentry
  /-- (d) activities in preparation of debris mitigation and remediation. -/
  | debrisPreparation
  deriving DecidableEq, Repr

/-- Art. 8(3): the services of Art. 55(1)(a) to (c) are publicly available. -/
def SstService.publiclyAvailable : SstService → Bool
  | .debrisPreparation => false
  | _ => true

/-- Art. 55(2): SST services are free of charge (fee in cents). -/
def sstFee (_ : SstService) : Nat := 0

/-- Art. 8(2) and (3): access of a third country or international organisation without its
    headquarters in the Union to an SST service (Assumption 5). -/
def sstAccess (s : SstService) (requested agreement compliesArt43 : Bool) : Bool :=
  if s.publiclyAvailable then requested else agreement && compliesArt43

/-- Art. 8(3): publicly available SST services need no Art. 218 TFEU agreement. -/
theorem public_sst_no_agreement (s : SstService) (h : s.publiclyAvailable = true)
    (c : Bool) : sstAccess s true false c = true := by
  simp [sstAccess, h]

/-- Art. 8(1): access to GOVSATCOM services needs an Art. 218 TFEU agreement and compliance
    with Art. 43. -/
def govsatcomAccess (agreement compliesArt43 : Bool) : Bool := agreement && compliesArt43

/-! ## Galileo and EGNOS services (Arts. 45 and 46) -/

/-- Art. 45(1)(a) to (f): the Galileo services. -/
inductive GalileoService where
  /-- (a) Galileo open service. -/
  | gos
  /-- (b) high-accuracy service. -/
  | has
  /-- (c) signal authentication service. -/
  | sas
  /-- (d) public regulated service. -/
  | prs
  /-- (e) emergency service. -/
  | es
  /-- (f) timing service. -/
  | ts
  deriving DecidableEq, Repr

/-- Art. 45(1)(d): users of the public regulated service. -/
inductive PrsUser where
  | memberState | council | commission | eeas
  /-- Duly authorised Union agencies, "where appropriate". -/
  | authorisedAgency
  /-- Other PRS participants of Art. 2 of Decision No 1104/2011/EU. -/
  | otherParticipant
  deriving DecidableEq, Repr

/-- Arts. 45(1) and 46(1): how a service is charged. -/
inductive Charging where
  /-- "free of charge". -/
  | free
  /-- "free of direct user charges" (EGNOS). -/
  | freeOfDirectUserCharges
  /-- Assessed case by case in the Art. 3(5) agreements (PRS, other participants). -/
  | caseByCase
  /-- The Regulation does not say. -/
  | notStated
  deriving DecidableEq, Repr

/-- Art. 45(1): the charging of a Galileo service (the user matters only for PRS). -/
def galileoCharging (s : GalileoService) (u : PrsUser) : Charging :=
  match s with
  | .gos | .has | .es | .ts => .free
  | .sas => .notStated
  | .prs => match u with
    | .otherParticipant => .caseByCase
    | _ => .free

/-- Art. 46(1)(a) to (c): the EGNOS services. -/
inductive EgnosService where
  /-- (a) EGNOS open service. -/
  | eos
  /-- (b) EGNOS data access service. -/
  | edas
  /-- (c) safety-of-life service. -/
  | sol
  deriving DecidableEq, Repr

/-- Art. 46(1): every EGNOS service is free of direct user charges. -/
def egnosCharging (_ : EgnosService) : Charging := .freeOfDirectUserCharges

/-- Art. 46(2): EGNOS covers the Member States geographically in Europe, including Cyprus, the
    Azores, the Canary Islands and Madeira, by the end of 2026 (Assumption 7). -/
def egnosCoverageDeadline : Date := ⟨2026, 12, 31⟩

/-- Art. 46(2): the EGNOS coverage deadline falls within the programme period. -/
theorem egnos_deadline_in_period : inPeriod egnosCoverageDeadline = true := by decide

/-! ## Copernicus data policy (Arts. 3(1)(c) and 53) -/

/-- Art. 53(1)(a): what Copernicus users may do with Copernicus data and information. -/
inductive UseRight where
  | reproduce | distribute | communicateToPublic | adapt | modify | combine
  deriving DecidableEq, Repr

/-- Art. 53(1)(a): all six rights. -/
def useRights : List UseRight :=
  [.reproduce, .distribute, .communicateToPublic, .adapt, .modify, .combine]

/-- Art. 53(1)(b)(ii) and (iii): restrictions attached to an item of Copernicus data or
    information (Assumption 6). -/
structure DataItem where
  /-- (ii) the licence of third-party data used to produce it restricts the use. -/
  thirdPartyLicenceRestricts : Bool
  /-- (iii) a security limitation under the requirements of Art. 34(2) applies. -/
  securityLimited : Bool
  deriving Repr

/-- Art. 53(1): whether a user may exercise a right on an item, worldwide and free. -/
def mayUse (d : DataItem) (_ : UseRight) : Bool := !d.thirdPartyLicenceRestricts && !d.securityLimited

/-- Art. 53(1)(a): the fee for a Copernicus user, wherever established, in cents. -/
def copernicusFee (_userInUnion : Bool) : Nat := 0

/-- Art. 53(1)(a): the rights come together: an item usable for one right is usable for all. -/
theorem rights_together (d : DataItem) (r r' : UseRight) : mayUse d r = mayUse d r' := rfl

/-- Art. 53(1)(a): an unrestricted item may be used in every way, free of charge, by users in and
    outside the Union. -/
theorem free_full_open (r : UseRight) (inUnion : Bool) :
    mayUse ⟨false, false⟩ r = true ∧ copernicusFee inUnion = 0 := ⟨rfl, rfl⟩

/-! ## Security eligibility conditions (Art. 24) -/

/-- Art. 24(2): the facts about a legal entity. -/
structure LegalEntity where
  /-- (a) established in a Member State. -/
  establishedInMS : Bool
  /-- (a) executive management structures in that Member State. -/
  executiveManagementInMS : Bool
  /-- (b) commits to carry out all relevant activities in Member States. -/
  activitiesInMS : Bool
  /-- (c) subject to control by a third country or third-country entity. -/
  thirdCountryControlled : Bool
  deriving Repr

/-- Art. 24(3): the waiver of conditions (a) and (b). -/
structure WaiverAB where
  /-- (a) no substitutes readily available in the Member States. -/
  noSubstituteInMS : Bool
  /-- (b) established, managed and active in an EEA or EFTA country with an Art. 7 agreement. -/
  eeaEftaWithAgreement : Bool
  /-- Second subparagraph: no substitutes readily available in EEA or EFTA countries. -/
  noSubstituteInEeaEfta : Bool
  /-- (c) sufficient measures protect EUCI and the components. -/
  protectionMeasures : Bool
  deriving Repr

/-- Art. 24(3): the waiver criteria are met. -/
def WaiverAB.granted (w : WaiverAB) : Bool :=
  w.noSubstituteInMS && w.protectionMeasures && (w.eeaEftaWithAgreement || w.noSubstituteInEeaEfta)

/-- Art. 24(4) and (5): the guarantees for waiving condition (c). -/
structure GuaranteesC where
  /-- (a) control does not restrain the ability to perform and deliver results. -/
  noRestraint : Bool
  /-- (b) the controlling party refrains from exercising controlling rights. -/
  refrainsFromControl : Bool
  /-- (c) compliance with Art. 34(7). -/
  compliesArt34_7 : Bool
  /-- Para. 5: assessed favourably by the competent authorities of the Member State. -/
  assessedByMemberState : Bool
  deriving Repr

/-- Art. 24(4) and (5): the guarantees are given and assessed. -/
def GuaranteesC.granted (g : GuaranteesC) : Bool :=
  g.noRestraint && g.refrainsFromControl && g.compliesArt34_7 && g.assessedByMemberState

/-- Art. 24(1) to (4): eligibility of a legal entity when the Commission applies (`applied`) the
    conditions to a procurement, grant or prize. -/
def securityEligible (applied : Bool) (e : LegalEntity) (wab : Option WaiverAB)
    (wc : Option GuaranteesC) : Bool :=
  !applied ||
    ((e.establishedInMS && e.executiveManagementInMS && e.activitiesInMS) ||
        (match wab with | some w => w.granted | none => false)) &&
      (!e.thirdCountryControlled ||
        (e.establishedInMS && match wc with | some g => g.granted | none => false))

/-- Art. 24(4): a third-country controlled entity without guarantees is not eligible when the
    conditions apply. -/
theorem controlled_needs_guarantees (e : LegalEntity) (wab : Option WaiverAB)
    (h : e.thirdCountryControlled = true) : securityEligible true e wab none = false := by
  simp [securityEligible, h]

/-- Art. 24(1): if the Commission does not apply the conditions, every entity is eligible under
    this Article. -/
theorem not_applied_eligible (e : LegalEntity) (wab : Option WaiverAB) (wc : Option GuaranteesC) :
    securityEligible false e wab wc = true := rfl

/-! ## Security accreditation (Arts. 36 to 41) -/

/-- Art. 36: the security accreditation authority. -/
inductive Authority where
  /-- The Security Accreditation Board established within the Agency. -/
  | securityAccreditationBoard
  deriving DecidableEq, Repr

/-- Art. 36: the Board is the accreditation authority for all components. -/
def accreditationAuthority (_ : Component) : Authority := .securityAccreditationBoard

/-- Art. 37(k): EASA also performs accreditation activities for aviation, for EGNOS only. -/
def easaAviationAccreditation : Component → Bool
  | .egnos => true
  | _ => false

/-- Art. 38(2)(b): kinds of security accreditation decision. -/
inductive AccreditationDecision where
  /-- Approval of satellite launches. -/
  | launchApproval
  /-- Authorisation to operate the systems, up to and including the signal in space. -/
  | operateSystems
  /-- Authorisation to operate the ground stations. -/
  | operateGroundStations
  deriving DecidableEq, Repr

/-- Art. 39(1): the members of the Security Accreditation Board. -/
inductive SabMember where
  | memberState (s : MemberState)
  | commission
  | highRepresentative
  deriving DecidableEq, Repr

/-- Art. 39(1): one representative per Member State, of the Commission and of the High
    Representative. -/
def sabMembers : List SabMember :=
  allStates.map .memberState ++ [.commission, .highRepresentative]

/-- Art. 40: the representatives of the Commission and of the High Representative do not vote. -/
def SabMember.votes : SabMember → Bool
  | .memberState _ => true
  | _ => false

/-- Arts. 39(1) and 40: 29 members, of whom the 27 Member State representatives vote. -/
theorem sab_composition :
    sabMembers.length = 29 ∧ (sabMembers.filter SabMember.votes).length = 27 := by decide

/-- Art. 39(1): the term of office in years, renewable. -/
def termYears : Nat := 4

/-- Art. 39(1): the end of a term of office starting on `start` (Assumption 8). -/
def termEnd (start : Date) : Date := start.addMonths (12 * termYears)

/-- Arts. 37(b) and 40: a decision is adopted by consensus or, failing it, by a qualified
    majority of Art. 16 TEU among the Member State representatives (`b` is their ballot). -/
def sabDecisionAdopted (consensus : Bool) (b : Ballot) : Bool := consensus || decide (Qmv b)

/-- Art. 37(b): consensus suffices whatever the votes. -/
theorem consensus_suffices (b : Ballot) : sabDecisionAdopted true b = true := rfl

/-- Art. 40: without consensus, the decision needs a qualified majority. -/
theorem no_consensus_needs_qmv (b : Ballot) (h : sabDecisionAdopted false b = true) : Qmv b := by
  simpa [sabDecisionAdopted] using h

/-- Art. 41(1) and (3): to whom the Commission must report a decision; the European Parliament
    and the Council are informed immediately where it has a significant effect. -/
def informParliamentAndCouncilImmediately (significantEffect : Bool) : Bool := significantEffect

/-! ## SST participation and transition (Arts. 57 and 110) -/

/-- Art. 57(3): a new joint SST proposal may be submitted by at least five Member States, where
    no compliant joint proposal under para. 1 was submitted. -/
def newJointProposalAdmissible (firstProposalFailed : Bool) (memberStates : Nat) : Bool :=
  firstProposalFailed && decide (5 ≤ memberStates)

/-- Art. 110(1): the SST Consortium provides SST services until three months after the
    signature of the SST partnership agreement of Art. 58. -/
def consortiumUntil (signature : Date) : Date := signature.addMonths 3

/-- Art. 110(1): a later signature never shortens the Consortium's service. -/
theorem consortiumUntil_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    consortiumUntil a ≤ consortiumUntil b :=
  Date.addMonths_mono ha hb h 3

/-- Art. 110(1): the Consortium serves at least until the signature. -/
theorem signature_le_consortiumUntil {d : Date} (hd : d.Valid) : d ≤ consortiumUntil d :=
  Date.toDays_le_addMonths hd 3

end EuLaw.Programmes.SpaceProgramme
