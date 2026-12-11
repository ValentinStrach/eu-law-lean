import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Agriculture.Organic
import EuLawLean.Transport.RoadCharging

/-!
# Directive (EU) 2019/520: interoperability of electronic road toll systems (EETS recast)

Source: Directive (EU) 2019/520 of the European Parliament and of the Council of 19 March 2019 on
the interoperability of electronic road toll systems and facilitating cross-border exchange of
information on the failure to pay road fees in the Union (recast), OJ L 91, 29.3.2019, p. 45,
ELI <http://data.europa.eu/eli/dir/2019/520/oj>, CELEX 32019L0520.

Version used: the consolidated text 02019L0520-20220324, retrieved from CELLAR. It includes the
only amending act recorded by CELLAR, Directive (EU) 2022/362 (OJ L 69, 4.3.2022, p. 1), whose
marker in the consolidated text covers Annex I, Part I (data relating to vehicles, now with the
Euro emissions class, the CO2 emission class, the date of reclassification and CO2 in g/tkm).
CELLAR records no later amending act. The Directive recasts and repeals Directive 2004/52/EC.

## Checked figures and rules

* Art. 1(2): Arts. 3 to 22 do not apply to toll systems that are not electronic within Art. 2(10)
  or to small, strictly local systems where compliance costs are disproportionate. Art. 1(3): no
  application to parking fees. Art. 1(5): the data exchange may serve to identify the owner or
  holder for a notification only if (a) there are no other means and (b) the notification is a
  compulsory stage under national law.
* Art. 2(10): electronic road toll system: the obligation to pay is exclusively triggered by
  automatic detection through OBE or automatic number plate recognition. Art. 2(28) and (29):
  heavy-duty above 3,5 tonnes maximum permissible mass, light-duty not above 3,5 tonnes.
* Art. 3(1): new electronic systems requiring OBE use one or more of satellite positioning,
  mobile communications and 5,8 GHz microwave technology; existing systems using other
  technologies must comply when substantial technological improvements are carried out.
  Art. 3(3): satellite OBE placed on the market after 19 October 2021 is Galileo and EGNOS
  compatible. Art. 3(6): until 31 December 2027, microwave-only OBE for light-duty vehicles, for
  domains not requiring satellite positioning or mobile communications.
* Art. 4: registration in the Member State of establishment on request, if (a) EN ISO 9001,
  (b) technical equipment and EC declaration or certificate, (c) competence, (d) financial
  standing, (e) global risk management plan audited at least every two years, (f) good repute.
* Art. 5(1): within 36 months of registration, contracts covering all EETS domains in at least
  four Member States; within 24 months of the first contract in a Member State, all EETS domains
  in that Member State, except those whose toll chargers do not comply with Art. 6(3).
  Art. 5(3): extension plans within one month of registration. Art. 5(9): tax data no later than
  two days after the request.
* Art. 6(2) and Art. 15(1): accreditation possible at the latest one month before the operational
  launch of a new or substantially modified system. Art. 6(3): non-discriminatory acceptance of
  any EETS provider complying with the EETS domain statement; disagreement may go to the
  Conciliation Body. The text sets no time limit for the acceptance decision. Art. 6(5): the toll
  charged to EETS users does not exceed the national or local toll. Art. 6(6): certified,
  operational OBE not on an invalidation list is accepted. Art. 6(7): degraded mode, no suspicion
  of non-payment for a dysfunction attributable to the toll charger.
* Art. 7(3): remuneration of EETS providers may differ from that of the main service provider
  only on the two listed grounds.
* Art. 8(1): the toll charger's vehicle classification prevails unless an error is demonstrated.
  Art. 8(3): no liability of the EETS provider for further tolls after sending the list of
  invalidated OBE.
* Art. 11(1) and Art. 12: Conciliation Body in every Member State with at least one EETS domain;
  completeness statement within one month, opinion within six months of the request.
* Art. 18: single contact office in every Member State with at least two EETS domains.
* Art. 19(4): opinion of the Electronic Toll Committee within three months.
* Art. 21: registers available as of 19 October 2021; yearly check of Art. 4 points (a), (d),
  (e) and (f).
* Art. 22(3): Commission decision on a pilot toll system within six months; initial
  authorisation of at most three years.
* Art. 23: access only for other Member States' national contact points, automated search with a
  full registration number, Eucaris, Annex I data elements. Annex I: no owner or holder data for
  scrapped or stolen vehicles, stolen number plates or outdated registrations.
* Art. 24: decision to follow up, information letter contents, language of the registration
  document if available, otherwise an official language of the Member State of registration.
  Annex II: reply form within 60 days from the date of the letter.
* Art. 25: four conditions for passing data to the levying entity; deletion immediately on
  payment, otherwise within a reasonable period set by the Member State.
* Art. 26: Member State reports by 19 April 2023 and every three years thereafter. Art. 27(2):
  three permitted purposes. Art. 28: Commission report by 19 April 2023.
* Art. 30(2): delegation for five years from 18 April 2019; Art. 30(6): two months for
  objections, extendable by two months.
* Art. 32(1): transposition and application from 19 October 2021. Art. 33: Directive 2004/52/EC
  repealed with effect from 20 October 2021. Art. 34: entry into force on the twentieth day
  following publication (29 March 2019), that is 18 April 2019.

Not modelled: the definitions not used here (Art. 2), Art. 3(2) and (5), the qualitative duties
of Art. 5(2), (4) to (8), (10), (11), Arts. 6(1), (4), (8), (9), 7(1) and (2), 8(2), (4), (5),
9, 10, 11(2) and (3), 12(4) and (5), 13, 14, 15(2) to (7), 16, 17, 19(1) to (3) and (5), 20,
21(2), (3), (5), 22(1) and (2), 23(2), (4), (5), 27(1), (3), (4), 29, 30(1), (3) to (5), 31
and 35, Annexes III and IV.

## Case law (operative part read on CELLAR in this run)

* C-479/23 Commission v Bulgaria (judgment of 30 April 2026): point 1, by not adopting and
  notifying the transposition measures by the end of the period set in the reasoned opinion of
  19 May 2022, Bulgaria failed to fulfil its obligations under Art. 32(1); point 2, lump sum of
  EUR 1 900 000 (`c479_23_lumpSumCents`).

Pending proposals were not checked against their text; none is modelled.

## Assumptions

1. Art. 3(1): "use one or more of the following technologies" means that every technology used
   for carrying out electronic toll transactions is one of the three and that at least one is
   used. Technologies used only to talk to other hardware in the vehicle (Art. 3(5)) are not
   counted. "Substantial technological improvements" is an input.
2. Art. 3(3): "after 19 October 2021" is strict. Art. 3(6): "until 31 December 2027" includes
   that day.
3. Art. 4(e): "audited at least every two years" means at most 24 months since the last audit.
4. Art. 5(1), first sentence: a Member State counts only if it has at least one EETS domain and
   all of them are covered. The exception for toll chargers not complying with Art. 6(3) is
   written in the second sentence only and is not applied to the first (literal reading).
5. Art. 5(1), second sentence: the 24 months run from the earliest contract concluded in that
   Member State; the rule applies to every Member State where the provider has a contract.
6. Periods in months (Arts. 5(1), 5(3), 12, 19(4), 22(3), 30(6)) end on the same day of the
   later month (`Date.addMonths`), without the roll-forward of Art. 3(4) of Regulation 1182/71,
   which depends on national holidays. The two days of Art. 5(9) and the 60 days of Annex II are
   computed with Regulation 1182/71 (`Reg1182_71.periodEnd`).
7. Arts. 6(2) and 15(1): accreditation "at the latest one month before the operational launch"
   means that the accreditation date plus one month is not after the launch date.
8. Art. 8(1): where an error in the toll charger's classification is demonstrated, the EETS
   provider's classification applies. Art. 8(3): a toll incurred on the day the list is sent is
   still owed by the provider; only later tolls are "further".
9. Art. 24(3): the language of the registration document is required when available; an
   official language of the Member State of registration is the fallback.
10. Art. 25(2): the "reasonable period" is a number of days chosen by the Member State.
-/

namespace EuLaw.Transport.ElectronicTolling

open EuLaw.Time
open EuLaw.Institutions (MemberState allStates)

/-! ## Dates (Arts. 3, 21, 26, 28, 30, 32 to 34) -/

/-- Art. 34: publication in the Official Journal, OJ L 91, 29.3.2019. -/
def published : Date := ⟨2019, 3, 29⟩

/-- Art. 34: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 34: the Directive entered into force on 18 April 2019. -/
theorem inForce_eq : inForce = ⟨2019, 4, 18⟩ := by decide

/-- Art. 30(2): the delegation of power runs for five years from 18 April 2019. -/
def delegationStart : Date := ⟨2019, 4, 18⟩

/-- Art. 30(2) and Art. 34: the delegation starts on the day of entry into force. -/
theorem delegationStart_eq_inForce : delegationStart = inForce := by decide

/-- Art. 32(1): transposition by, and application from, 19 October 2021. -/
def transposition : Date := ⟨2021, 10, 19⟩

/-- Art. 33: Directive 2004/52/EC is repealed with effect from 20 October 2021. -/
def repeal2004_52 : Date := ⟨2021, 10, 20⟩

/-- Art. 32(1): the national measures apply from 19 October 2021. -/
def applies (d : Date) : Bool := decide (transposition ≤ d)

/-- Art. 33: Directive 2004/52/EC is still in force before 20 October 2021. -/
def old2004_52InForce (d : Date) : Bool := decide (d < repeal2004_52)

/-- Arts. 32(1) and 33: the two regimes overlap on 19 October 2021 only. -/
theorem overlap_on_transposition_day :
    applies ⟨2021, 10, 19⟩ = true ∧ old2004_52InForce ⟨2021, 10, 19⟩ = true ∧
    old2004_52InForce ⟨2021, 10, 20⟩ = false ∧ applies ⟨2021, 10, 18⟩ = false := by decide

/-- Art. 21(4): the national registers are available as of 19 October 2021. -/
def registersAvailableFrom : Date := ⟨2021, 10, 19⟩

/-- Art. 26: Member State report number `k` (from 0): 19 April 2023 and every three years
    thereafter. -/
def memberStateReportDue (k : Nat) : Date := ⟨2023 + 3 * k, 4, 19⟩

/-- Art. 28(1): the Commission report is due by 19 April 2023. -/
def commissionReportDue : Date := ⟨2023, 4, 19⟩

/-- Arts. 26 and 28(1): the first Member State report and the Commission report share a date. -/
theorem first_reports_same_day : memberStateReportDue 0 = commissionReportDue := rfl

/-- Art. 30(6): the period for objections to a delegated act, two months from notification,
    extended by two months at the initiative of the Parliament or the Council. -/
def objectionDeadline (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Judgment C-479/23, point 2: lump sum of EUR 1 900 000 against Bulgaria for not transposing
    the Directive (Art. 32(1)), in cents. -/
def c479_23_lumpSumCents : Nat := 190000000

/-- Helper for Arts. 5, 12 and 30(6): more months never give an earlier date (reuses the lemma of
    the organic production module). -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n :=
  EuLaw.Agriculture.Organic.addMonths_le_addMonths hd h

/-- Art. 30(6): the extended objection period never ends before the normal one. -/
theorem objection_extension_later {d : Date} (hd : d.Valid) :
    objectionDeadline d false ≤ objectionDeadline d true :=
  addMonths_le_addMonths hd (by decide)

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2(10) and Art. 1(2) and (3): the facts that decide the scope for a toll system. -/
structure TollSystem where
  /-- Art. 2(10): the obligation to pay is exclusively triggered by automatic detection of the
      vehicle through OBE or automatic number plate recognition. -/
  automaticDetectionOnly : Bool
  /-- Art. 1(2)(b): small, strictly local system with disproportionate compliance costs. -/
  smallLocalDisproportionate : Bool := false
  /-- Art. 1(3): the fee is a parking fee. -/
  parkingFee : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(10): an electronic road toll system. -/
def TollSystem.electronic (s : TollSystem) : Bool := s.automaticDetectionOnly

/-- Art. 1(3): the Directive does not apply to parking fees. -/
def directiveApplies (s : TollSystem) : Bool := !s.parkingFee

/-- Art. 1(2): Arts. 3 to 22 apply only to electronic systems that are not small, strictly
    local systems with disproportionate costs (and, by Art. 1(3), not to parking fees). -/
def interoperabilityRulesApply (s : TollSystem) : Bool :=
  directiveApplies s && s.electronic && !s.smallLocalDisproportionate

/-- Art. 1(2)(a): a system that is not electronic is outside Arts. 3 to 22. -/
theorem nonElectronic_outside (s : TollSystem) (h : s.electronic = false) :
    interoperabilityRulesApply s = false := by
  simp [interoperabilityRulesApply, h]

/-- Art. 1(2) and (3): Arts. 3 to 22 apply only where the Directive applies. -/
theorem interoperability_implies_directive (s : TollSystem)
    (h : interoperabilityRulesApply s = true) : directiveApplies s = true := by
  simp only [interoperabilityRulesApply, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 1(5): the data exchange may be used to identify the owner or holder for a notification
    of the obligation to pay only where national law requires that notification, (a) there are
    no other means and (b) the notification is a compulsory stage. -/
def notificationUseAllowed (nationalLawRequiresNotification noOtherMeans compulsoryStage : Bool) :
    Bool :=
  nationalLawRequiresNotification && noOtherMeans && compulsoryStage

/-- Art. 2(28): heavy-duty vehicle, maximum permissible mass above 3,5 tonnes (mass in kg). -/
def heavyDuty (massKg : Nat) : Bool := decide (3500 < massKg)

/-- Art. 2(29): light-duty vehicle, maximum permissible mass not above 3,5 tonnes. -/
def lightDuty (massKg : Nat) : Bool := decide (massKg ≤ 3500)

/-- Art. 2(28) and (29): every vehicle is either light-duty or heavy-duty, never both. -/
theorem lightDuty_eq_not_heavyDuty (m : Nat) : lightDuty m = !heavyDuty m := by
  by_cases h : 3500 < m
  · have h' : ¬ m ≤ 3500 := by omega
    simp [lightDuty, heavyDuty, h, h']
  · have h' : m ≤ 3500 := by omega
    simp [lightDuty, heavyDuty, h, h']

/-- Art. 2(28): the threshold is the one of Art. 2(1), point 18, of Directive 1999/62/EC
    (`RoadCharging.Vehicle.heavyDuty`). -/
theorem heavyDuty_eq_eurovignette (v : EuLaw.Transport.RoadCharging.Vehicle) :
    heavyDuty v.massKg = v.heavyDuty := rfl

/-! ## Technologies (Art. 3) -/

/-- Art. 3(1): technologies for carrying out electronic toll transactions. -/
inductive Technology where
  /-- Art. 3(1)(a). -/
  | satellitePositioning
  /-- Art. 3(1)(b). -/
  | mobileCommunications
  /-- Art. 3(1)(c). -/
  | microwave58GHz
  /-- Any other technology, for example infrared. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1): the three listed technologies. -/
def Technology.listed : Technology → Bool
  | .other => false
  | _ => true

/-- Art. 3(1): the facts about a system that requires OBE. -/
structure SystemTech where
  /-- Art. 3(1), first subparagraph: a new electronic road toll system. -/
  isNew : Bool
  /-- Art. 3(1): the system requires the installation or use of OBE. -/
  requiresOBE : Bool
  /-- Art. 3(1): technologies used for carrying out electronic toll transactions. -/
  technologies : List Technology
  /-- Art. 3(1), second subparagraph: substantial technological improvements are carried out. -/
  substantialImprovement : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): the technology rule binds new OBE systems and improved existing OBE systems. -/
def SystemTech.bound (s : SystemTech) : Bool :=
  s.requiresOBE && (s.isNew || s.substantialImprovement)

/-- Art. 3(1): the system uses one or more of the listed technologies and no other. -/
def SystemTech.usesListed (s : SystemTech) : Bool :=
  !s.technologies.isEmpty && s.technologies.all Technology.listed

/-- Art. 3(1): compliance with the technology rule. -/
def art3_1Compliant (s : SystemTech) : Bool := !s.bound || s.usesListed

/-- Art. 3(1), first subparagraph: a new OBE system using another technology does not comply. -/
theorem new_other_noncompliant (s : SystemTech) (h1 : s.isNew = true) (h2 : s.requiresOBE = true)
    (h3 : Technology.other ∈ s.technologies) : art3_1Compliant s = false := by
  have hall : s.technologies.all Technology.listed = false := by
    rw [Bool.eq_false_iff]
    intro hc
    rw [List.all_eq_true] at hc
    exact absurd (hc _ h3) (by decide)
  simp [art3_1Compliant, SystemTech.bound, SystemTech.usesListed, h1, h2, hall]

/-- Art. 3(1), second subparagraph: an existing system without substantial technological
    improvements may keep another technology. -/
theorem existing_unimproved_exempt (s : SystemTech) (h1 : s.isNew = false)
    (h2 : s.substantialImprovement = false) : art3_1Compliant s = true := by
  simp [art3_1Compliant, SystemTech.bound, h1, h2]

/-- Art. 3(1): a system without OBE (number plate recognition only) is not bound. -/
theorem noOBE_exempt (s : SystemTech) (h : s.requiresOBE = false) : art3_1Compliant s = true := by
  simp [art3_1Compliant, SystemTech.bound, h]

/-- Art. 3(3): satellite OBE placed on the market after this date must be Galileo and EGNOS
    compatible. -/
def galileoCutoff : Date := ⟨2021, 10, 19⟩

/-- Art. 3(3): Galileo and EGNOS compatibility is required. -/
def galileoRequired (usesSatellite : Bool) (placedOnMarket : Date) : Bool :=
  usesSatellite && decide (galileoCutoff < placedOnMarket)

/-- Art. 3(6): last day on which microwave-only OBE may be provided for light-duty vehicles. -/
def microwaveOnlyEnd : Date := ⟨2027, 12, 31⟩

/-- Arts. 3(4) and 3(6): an EETS provider may provide microwave-only OBE to a user of a
    light-duty vehicle until 31 December 2027, for domains that do not require satellite
    positioning or mobile communications. -/
def microwaveOnlyOBEAllowed (massKg : Nat) (d : Date) (domainNeedsSatOrMobile : Bool) : Bool :=
  lightDuty massKg && decide (d ≤ microwaveOnlyEnd) && !domainNeedsSatOrMobile

/-- Art. 3(6): the derogation never covers heavy-duty vehicles. -/
theorem microwaveOnly_not_heavy (m : Nat) (d : Date) (x : Bool) (h : heavyDuty m = true) :
    microwaveOnlyOBEAllowed m d x = false := by
  have hl : lightDuty m = false := by rw [lightDuty_eq_not_heavyDuty, h]; rfl
  simp [microwaveOnlyOBEAllowed, hl]

/-- Art. 3(6): the derogation ends after 31 December 2027. -/
theorem microwaveOnly_expires (m : Nat) (d : Date) (x : Bool) (h : microwaveOnlyEnd < d) :
    microwaveOnlyOBEAllowed m d x = false := by
  have h1 : microwaveOnlyEnd.toDays < d.toDays := h
  have h2 : ¬ d ≤ microwaveOnlyEnd := fun h3 => by
    have h4 : d.toDays ≤ microwaveOnlyEnd.toDays := h3
    omega
  simp [microwaveOnlyOBEAllowed, h2]

/-! ## Registration of EETS providers (Arts. 4 and 21) -/

/-- Art. 4: an entity requesting registration as an EETS provider. -/
structure Applicant where
  /-- Art. 4: established on the territory of the registering Member State. -/
  establishedHere : Bool
  /-- Art. 4: the entity requests registration. -/
  requested : Bool
  /-- Art. 4(a): EN ISO 9001 certification or equivalent. -/
  iso9001 : Bool
  /-- Art. 4(b): technical equipment and EC declaration or certificate of conformity. -/
  conformity : Bool
  /-- Art. 4(c): competence in electronic toll services or other relevant domains. -/
  competence : Bool
  /-- Art. 4(d): appropriate financial standing. -/
  financialStanding : Bool
  /-- Art. 4(e): a global risk management plan is maintained. -/
  riskPlan : Bool
  /-- Art. 4(e): months since the last audit of the plan. -/
  monthsSinceRiskAudit : Nat
  /-- Art. 4(f): good repute. -/
  goodRepute : Bool
  deriving DecidableEq, Repr

/-- Art. 4(e): the risk management plan is maintained and audited at least every two years. -/
def Applicant.riskPlanOk (a : Applicant) : Bool :=
  a.riskPlan && decide (a.monthsSinceRiskAudit ≤ 24)

/-- Art. 4(a) to (f): the six requirements. -/
def Applicant.requirementsMet (a : Applicant) : Bool :=
  a.iso9001 && a.conformity && a.competence && a.financialStanding && a.riskPlanOk && a.goodRepute

/-- Art. 4: the Member State shall grant registration. -/
def mustRegister (a : Applicant) : Bool := a.establishedHere && a.requested && a.requirementsMet

/-- Art. 21(1), second subparagraph: the yearly check covers Art. 4 points (a), (d), (e), (f). -/
def Applicant.annualCheck (a : Applicant) : Bool :=
  a.iso9001 && a.financialStanding && a.riskPlanOk && a.goodRepute

/-- Art. 4: only an entity established in the Member State is registered there. -/
theorem mustRegister_requires_establishment (a : Applicant) (h : mustRegister a = true) :
    a.establishedHere = true := by
  simp only [mustRegister, Bool.and_eq_true] at h
  exact h.1.1

/-- Arts. 4 and 21(1): a provider meeting the requirements passes the yearly check. -/
theorem annualCheck_of_requirements (a : Applicant) (h : a.requirementsMet = true) :
    a.annualCheck = true := by
  simp only [Applicant.requirementsMet, Bool.and_eq_true] at h
  simp [Applicant.annualCheck, h]

/-- Art. 4(e): an audit older than two years blocks registration. -/
theorem stale_audit_blocks (a : Applicant) (h : 24 < a.monthsSinceRiskAudit) :
    mustRegister a = false := by
  have h' : ¬ a.monthsSinceRiskAudit ≤ 24 := by omega
  simp [mustRegister, Applicant.requirementsMet, Applicant.riskPlanOk, h']

/-! ## Coverage obligations of EETS providers (Art. 5) -/

/-- Art. 2(8): an EETS domain, located in a Member State. -/
structure Domain where
  /-- An identifier of the domain. -/
  id : Nat
  /-- The Member State on whose territory the domain lies. -/
  state : MemberState
  /-- Art. 5(1), second sentence: the toll charger complies with Art. 6(3). -/
  chargerComplies : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(1): an EETS contract with a toll charger, concluded on a date. -/
structure Contract where
  /-- The domain covered. -/
  domain : Nat
  /-- Date of conclusion. -/
  concluded : Date
  deriving DecidableEq, Repr

/-- Art. 5(1): a registered EETS provider and its contracts. -/
structure Provider where
  /-- Art. 4: date of registration. -/
  registered : Date
  /-- Contracts with toll chargers. -/
  contracts : List Contract
  deriving DecidableEq, Repr

/-- Art. 5(1): the provider has a contract covering the domain concluded by date `t`. -/
def Provider.covers (p : Provider) (dom : Domain) (t : Date) : Bool :=
  p.contracts.any (fun c => c.domain == dom.id && decide (c.concluded ≤ t))

/-- Art. 5(1): the EETS domains on the territory of a Member State. -/
def domainsIn (ds : List Domain) (s : MemberState) : List Domain := ds.filter (fun d => d.state == s)

/-- Art. 5(1), first sentence: all EETS domains of the Member State (at least one) are covered
    at date `t`. -/
def stateFullyCovered (ds : List Domain) (p : Provider) (s : MemberState) (t : Date) : Bool :=
  !(domainsIn ds s).isEmpty && (domainsIn ds s).all (fun d => p.covers d t)

/-- Art. 5(1), first sentence: the Member States fully covered at date `t`. -/
def coveredStates (ds : List Domain) (p : Provider) (t : Date) : List MemberState :=
  allStates.filter (fun s => stateFullyCovered ds p s t)

/-- Art. 5(1), first sentence: the end of the 36 months following registration. -/
def fourStateDeadline (p : Provider) : Date := p.registered.addMonths 36

/-- Art. 5(1), first sentence: at least four Member States fully covered after 36 months. -/
def meetsFourStateRule (ds : List Domain) (p : Provider) : Bool :=
  decide (4 ≤ (coveredStates ds p (fourStateDeadline p)).length)

/-- Helper for Art. 5(1), second sentence: the earliest of a list of dates. -/
def earliest : List Date → Option Date
  | [] => none
  | d :: ds =>
    match earliest ds with
    | none => some d
    | some e => if d.toDays ≤ e.toDays then some d else some e

/-- Art. 5(1), second sentence: the date of the first contract in a Member State. -/
def firstContractIn (ds : List Domain) (p : Provider) (s : MemberState) : Option Date :=
  earliest ((p.contracts.filter (fun c => (domainsIn ds s).any (fun d => d.id == c.domain))).map
    (·.concluded))

/-- Art. 5(1), second sentence: the end of the 24 months following the first contract in a
    Member State, if there is one. -/
def stateDeadline (ds : List Domain) (p : Provider) (s : MemberState) : Option Date :=
  (firstContractIn ds p s).map (·.addMonths 24)

/-- Art. 5(1), second sentence: all domains of the Member State whose toll charger complies with
    Art. 6(3) are covered within 24 months of the first contract there. -/
def meetsStateRule (ds : List Domain) (p : Provider) (s : MemberState) : Bool :=
  match stateDeadline ds p s with
  | none => true
  | some dl => (domainsIn ds s).all (fun d => !d.chargerComplies || p.covers d dl)

/-- Art. 5(1): both sentences. -/
def meetsArt5_1 (ds : List Domain) (p : Provider) : Bool :=
  meetsFourStateRule ds p && allStates.all (meetsStateRule ds p)

/-- Art. 5(3): detailed extension plans within one month of registration. -/
def plansDeadline (p : Provider) : Date := p.registered.addMonths 1

/-- Art. 5(1): the 36 months never end before registration. -/
theorem registered_le_fourStateDeadline (p : Provider) (hv : p.registered.Valid) :
    p.registered ≤ fourStateDeadline p :=
  Date.toDays_le_addMonths hv 36

/-- Arts. 5(1) and 5(3): the plans are due before the coverage of four Member States. -/
theorem plans_before_coverage (p : Provider) (hv : p.registered.Valid) :
    plansDeadline p ≤ fourStateDeadline p :=
  addMonths_le_addMonths hv (by decide)

/-- Art. 5(1): coverage, once reached, persists at later dates (contracts are not undone here;
    Art. 5(2) requires coverage to be maintained). -/
theorem covers_mono {p : Provider} {d : Domain} {t t' : Date} (htt : t ≤ t')
    (h : p.covers d t = true) : p.covers d t' = true := by
  unfold Provider.covers at h ⊢
  rw [List.any_eq_true] at h ⊢
  obtain ⟨c, hc, hcd⟩ := h
  refine ⟨c, hc, ?_⟩
  rw [Bool.and_eq_true, decide_eq_true_iff] at hcd ⊢
  refine ⟨hcd.1, ?_⟩
  have h1 : c.concluded.toDays ≤ t.toDays := hcd.2
  have h2 : t.toDays ≤ t'.toDays := htt
  show c.concluded.toDays ≤ t'.toDays
  omega

/-- Helper for Art. 5(1): every domain of a fully covered Member State is covered. -/
theorem mem_coveredStates {ds : List Domain} {p : Provider} {s : MemberState} {t : Date}
    (h : s ∈ coveredStates ds p t) : ∀ d ∈ domainsIn ds s, p.covers d t = true := by
  unfold coveredStates at h
  rw [List.mem_filter] at h
  have h2 := h.2
  unfold stateFullyCovered at h2
  rw [Bool.and_eq_true, List.all_eq_true] at h2
  exact h2.2

/-- Art. 5(1), first sentence: a provider registered at date `r` that complies covers, by
    `r` plus 36 months, every EETS domain of at least four Member States. -/
theorem covers_four_states_by_36_months (ds : List Domain) (p : Provider)
    (h : meetsArt5_1 ds p = true) :
    ∃ L : List MemberState, 4 ≤ L.length ∧
      ∀ s ∈ L, ∀ d ∈ domainsIn ds s, p.covers d (p.registered.addMonths 36) = true := by
  unfold meetsArt5_1 meetsFourStateRule at h
  rw [Bool.and_eq_true, decide_eq_true_iff] at h
  exact ⟨_, h.1, fun s hs => mem_coveredStates hs⟩

/-- Art. 5(1), second sentence: domains whose toll charger does not comply with Art. 6(3) never
    make the provider breach the 24-month rule. -/
theorem meetsStateRule_of_noncompliant (ds : List Domain) (p : Provider) (s : MemberState)
    (h : ∀ d ∈ domainsIn ds s, d.chargerComplies = false) : meetsStateRule ds p s = true := by
  unfold meetsStateRule
  split
  · rfl
  · rw [List.all_eq_true]
    intro d hd
    simp [h d hd]

/-- Art. 5(1): if the first contract in a Member State is concluded within the 36 months, all
    its domains are due at the latest 24 months after the end of those 36 months. -/
theorem stateDeadline_bound {first r : Date} (hf : first.Valid) (hr : r.Valid)
    (h : first ≤ r.addMonths 36) :
    first.addMonths 24 ≤ (r.addMonths 36).addMonths 24 :=
  Date.addMonths_mono hf (Date.addMonths_valid hr 36) h 24

/-- Art. 5(1) counterexample: the Directive does not require all existing domains to be covered
    within 36 months. Five Member States with one domain each; the provider covers four of them
    on the day of registration and complies, yet the Maltese domain is not covered. -/
theorem not_all_domains_required :
    let ds : List Domain := [⟨1, .germany, true⟩, ⟨2, .france, true⟩, ⟨3, .italy, true⟩,
      ⟨4, .austria, true⟩, ⟨5, .malta, true⟩]
    let p : Provider := ⟨⟨2022, 1, 10⟩, [⟨1, ⟨2022, 1, 10⟩⟩, ⟨2, ⟨2022, 1, 10⟩⟩,
      ⟨3, ⟨2022, 1, 10⟩⟩, ⟨4, ⟨2022, 1, 10⟩⟩]⟩
    meetsArt5_1 ds p = true ∧ p.covers ⟨5, .malta, true⟩ (fourStateDeadline p) = false := by
  decide

/-- Art. 5(9): the toll charger obtains the data needed for its tax obligations no later than
    two days after the request (Reg 1182/71, Art. 3). -/
def taxDataDeadline (hol : List Date) (request : Date) : Date :=
  Reg1182_71.periodEndDate hol request (.days 2)

/-! ## Toll chargers (Arts. 6, 7, 8 and 15) -/

/-- Arts. 6(2) and 15(1): accreditation of interested providers is possible at the latest one
    month before the operational launch of a new or substantially modified system. -/
def accreditationInTime (accreditation launch : Date) : Bool :=
  decide (accreditation.addMonths 1 ≤ launch)

/-- Art. 6(3): a request by an EETS provider to provide EETS in a domain. -/
structure AccessRequest where
  /-- Art. 2(6): Member State of registration of the provider. -/
  providerState : MemberState
  /-- Art. 4: the provider is registered as an EETS provider. -/
  registeredEETS : Bool
  /-- Art. 6(3), second subparagraph: compliance with the EETS domain statement. -/
  compliesWithStatement : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3): the toll charger accepts the provider on a non-discriminatory basis. The text
    sets no time limit for the decision; a disagreement may be referred to the Conciliation
    Body (Art. 6(3), fourth subparagraph, and Art. 12). -/
def mustAccept (r : AccessRequest) : Bool := r.registeredEETS && r.compliesWithStatement

/-- Art. 6(3): acceptance does not depend on the provider's Member State. -/
theorem mustAccept_nondiscriminatory (r : AccessRequest) (s : MemberState) :
    mustAccept { r with providerState := s } = mustAccept r := rfl

/-- Art. 6(5): the toll charged to EETS users does not exceed the national or local toll
    (amounts in cents). -/
def eetsTollLawful (charged nationalToll : Nat) : Bool := decide (charged ≤ nationalToll)

/-- Art. 6(5): OBE rebates are transparent, publicly announced and available under the same
    conditions to clients of EETS providers. -/
def rebateLawful (transparent announced sameConditions : Bool) : Bool :=
  transparent && announced && sameConditions

/-- Art. 6(6): the toll charger accepts the OBE of a contracted EETS provider if it is
    operational, certified and not on a list of invalidated OBE. -/
def mustAcceptOBE (contracted operational certified invalidated : Bool) : Bool :=
  contracted && operational && certified && !invalidated

/-- Art. 6(7): in degraded mode, a vehicle with accepted OBE is not suspected of a failure to pay
    when the dysfunction is attributable to the toll charger. -/
def suspectedOfNonPayment (dysfunctionByCharger otherwiseSuspected : Bool) : Bool :=
  !dysfunctionByCharger && otherwiseSuspected

/-- Art. 7(3): grounds on which the remuneration of EETS providers may differ from that of the
    main service provider. -/
inductive DifferenceGround where
  /-- Art. 7(3)(a): costs of obligations of the main service provider only. -/
  | mainProviderObligations
  /-- Art. 7(3)(b): deduction of fixed charges for the EETS compliant system. -/
  | fixedChargesDeduction
  /-- Any other ground. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7(3): whether a ground justifies a difference. -/
def DifferenceGround.justifies : DifferenceGround → Bool
  | .other => false
  | _ => true

/-- Art. 7(3): a difference in remuneration is lawful only if every ground relied on is listed. -/
def remunerationLawful (eets main : Nat) (grounds : List DifferenceGround) : Bool :=
  eets == main || (!grounds.isEmpty && grounds.all DifferenceGround.justifies)

/-- Art. 8(1): the vehicle class used for the tariff; the toll charger's prevails unless an error
    in it is demonstrated. -/
def applicableClass (providerClass chargerClass : Nat) (errorDemonstrated : Bool) : Nat :=
  if errorDemonstrated then providerClass else chargerClass

/-- Art. 8(1): without a demonstrated error, the toll charger's class applies. -/
theorem chargerClass_prevails (a b : Nat) : applicableClass a b false = b := rfl

/-- Art. 8(3): the EETS provider is liable for a toll incurred with invalidated OBE only if no
    list was sent or the toll was incurred by the day the list was sent. -/
def providerLiableForToll (listSentOn : Option Date) (incurred : Date) : Bool :=
  match listSentOn with
  | none => true
  | some s => decide (incurred ≤ s)

/-! ## Conciliation, contact office, committee, pilots (Arts. 11, 12, 18, 19, 22) -/

/-- Art. 11(1): a Conciliation Body is required with at least one EETS domain. -/
def conciliationBodyRequired (domains : Nat) : Bool := decide (1 ≤ domains)

/-- Art. 18: a single contact office is required with at least two EETS domains. -/
def singleContactOfficeRequired (domains : Nat) : Bool := decide (2 ≤ domains)

/-- Arts. 11(1) and 18: a Member State needing a contact office also needs a Conciliation Body,
    but not conversely. -/
theorem office_implies_conciliation (n : Nat) (h : singleContactOfficeRequired n = true) :
    conciliationBodyRequired n = true := by
  simp only [singleContactOfficeRequired, conciliationBodyRequired, decide_eq_true_eq] at *
  omega

/-- Art. 12(2): the Conciliation Body states within one month whether the file is complete. -/
def completenessDeadline (receipt : Date) : Date := receipt.addMonths 1

/-- Art. 12(3): the Conciliation Body issues its opinion within six months. -/
def opinionDeadline (receipt : Date) : Date := receipt.addMonths 6

/-- Art. 12(2) and (3): the completeness statement is due before the opinion. -/
theorem completeness_before_opinion {r : Date} (hv : r.Valid) :
    completenessDeadline r ≤ opinionDeadline r :=
  addMonths_le_addMonths hv (by decide)

/-- Art. 19(4): the Electronic Toll Committee gives its opinion within three months. -/
def committeeOpinionDeadline (referral : Date) : Date := referral.addMonths 3

/-- Art. 22(3): the Commission decides on a pilot toll system within six months. -/
def pilotDecisionDeadline (request : Date) : Date := request.addMonths 6

/-- Art. 22(3): the initial authorisation period of a pilot does not exceed three years. -/
def pilotInitialPeriodOk (months : Nat) : Bool := decide (months ≤ 36)

/-! ## Cross-border exchange of information (Arts. 23 to 27, Annexes I and II) -/

/-- Art. 23 and Annex I: an outgoing automated search request. -/
structure SearchRequest where
  /-- Art. 23(2): the request goes through a national contact point. -/
  viaNationalContactPoint : Bool
  /-- Art. 23(1) and (3): the Member State of the requesting contact point. -/
  requester : MemberState
  /-- Art. 2(23): the Member State of registration. -/
  registrationState : MemberState
  /-- Art. 23(3): the Member State in whose territory the failure to pay took place. -/
  nonPaymentState : MemberState
  /-- Art. 23(3): a full registration number is used. -/
  fullRegistrationNumber : Bool
  /-- Annex I: reference date and time of the occurrence. -/
  hasReferenceDateTime : Bool
  /-- Art. 23(4): the exchange uses Eucaris. -/
  viaEucaris : Bool
  deriving DecidableEq, Repr

/-- Art. 23(1), (3), (4) and Annex I: the search is lawful. -/
def searchLawful (r : SearchRequest) : Bool :=
  r.viaNationalContactPoint && r.requester != r.registrationState &&
    r.requester == r.nonPaymentState && r.fullRegistrationNumber && r.hasReferenceDateTime &&
    r.viaEucaris

/-- Art. 23(1): access is granted only to other Member States' contact points. -/
theorem searchLawful_other_state (r : SearchRequest) (h : searchLawful r = true) :
    r.requester ≠ r.registrationState := by
  simp only [searchLawful, Bool.and_eq_true, bne_iff_ne] at h
  exact h.1.1.1.1.2

/-- Annex I: status of the vehicle in the register of the Member State of registration. -/
inductive VehicleStatus where
  | normal
  | scrapped
  | stolenVehicleOrPlates
  | outdatedRegistration
  deriving DecidableEq, Repr

/-- Annex I, Part II: owner or holder data are returned only for a normal registration;
    otherwise "Information not disclosed". -/
def ownerDataReturned : VehicleStatus → Bool
  | .normal => true
  | _ => false

/-- Annex I, Part I (as amended by Directive 2022/362): data items on the vehicle. -/
inductive VehicleItem where
  | registrationNumber | vin | stateOfRegistration | make | commercialType | euCategory
  | euroEmissionClass | co2EmissionClass | dateOfReclassification | co2PerTonneKm
  | maxLadenMass
  deriving DecidableEq, Repr

/-- Annex I, Part I: all items. -/
def vehicleItems : List VehicleItem :=
  [.registrationNumber, .vin, .stateOfRegistration, .make, .commercialType, .euCategory,
   .euroEmissionClass, .co2EmissionClass, .dateOfReclassification, .co2PerTonneKm, .maxLadenMass]

/-- Annex I, Part I: mandatory when available in the national register (M) or optional (O); the
    three CO2 items, which concern heavy-duty vehicles, are optional. -/
def VehicleItem.mandatory : VehicleItem → Bool
  | .co2EmissionClass | .dateOfReclassification | .co2PerTonneKm => false
  | _ => true

/-- Annex I, Part I: eight mandatory items out of eleven. -/
theorem mandatory_items : (vehicleItems.filter VehicleItem.mandatory).length = 8 ∧
    vehicleItems.length = 11 := by decide

/-- Art. 24(1) and (2): the content of the information letter. -/
structure InfoLetter where
  /-- Art. 24(2): nature of the failure to pay. -/
  nature : Bool
  /-- Art. 24(2): place, date and time. -/
  placeDateTime : Bool
  /-- Art. 24(2): title of the national law infringed. -/
  lawInfringed : Bool
  /-- Art. 24(2): right to appeal and to have access to information. -/
  rightsStated : Bool
  /-- Art. 24(2): the sanction. -/
  sanction : Bool
  /-- Art. 24(2): a device was used for detection. -/
  deviceUsed : Bool
  /-- Art. 24(2) and Annex II: data on the device. -/
  deviceData : Bool
  deriving DecidableEq, Repr

/-- Art. 24(2): the letter contains the required information (device data where a device was
    used). -/
def InfoLetter.complete (l : InfoLetter) : Bool :=
  l.nature && l.placeDateTime && l.lawInfringed && l.rightsStated && l.sanction &&
    (!l.deviceUsed || l.deviceData)

/-- Art. 24(3): the language of the letter: that of the registration document if available,
    otherwise one of the official languages of the Member State of registration. -/
def letterLanguageOk (registrationDocument : Option EuLaw.Institutions.OfficialJournal.Language)
    (officialOfRegistrationState : List EuLaw.Institutions.OfficialJournal.Language)
    (used : EuLaw.Institutions.OfficialJournal.Language) : Bool :=
  match registrationDocument with
  | some l => decide (used = l)
  | none => decide (used ∈ officialOfRegistrationState)

/-- Annex II, page 4: the reply form is sent within 60 days from the date of the letter
    (Reg 1182/71, Art. 3). -/
def replyFormDeadline (hol : List Date) (letter : Date) : Date :=
  Reg1182_71.periodEndDate hol letter (.days 60)

/-- Art. 25(1)(a) to (d): data obtained under Art. 23 may be passed to the levying entity. -/
def mayTransferToLevyingEntity (limited art24Procedure responsible paymentEndsFailure : Bool) :
    Bool :=
  limited && art24Procedure && responsible && paymentEndsFailure

/-- Art. 25(2): the data must be deleted on payment, or within the reasonable period set by the
    Member State after the transfer if the failure to pay persists. -/
def deletionDue (paidOn : Option Date) (transfer : Date) (reasonableDays : Nat) : Date :=
  match paidOn with
  | some d => d
  | none => transfer.addDays reasonableDays

/-- Art. 27(2), second subparagraph: purposes of processing. -/
inductive Purpose where
  /-- Art. 27(2)(a): identifying suspected offenders under Art. 5(8). -/
  | suspectedOffenders
  /-- Art. 27(2)(b): tax compliance of the toll charger under Art. 5(9). -/
  | taxCompliance
  /-- Art. 27(2)(c): identification under Arts. 23 and 24. -/
  | crossBorderIdentification
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 27(2): personal data are used only for the three listed purposes. -/
def Purpose.allowed : Purpose → Bool
  | .other => false
  | _ => true

/-- Art. 5(9): the tax data period never ends before two days after the request. -/
theorem taxDataDeadline_ge (hol : List Date) (request : Date) :
    request.toDays + 2 ≤ Reg1182_71.periodEnd hol request (.days 2) :=
  Reg1182_71.days_le_periodEnd hol request 2

/-- Annex II: the reply period never ends before 60 days after the letter. -/
theorem replyFormDeadline_ge (hol : List Date) (letter : Date) :
    letter.toDays + 60 ≤ Reg1182_71.periodEnd hol letter (.days 60) :=
  Reg1182_71.days_le_periodEnd hol letter 60

end EuLaw.Transport.ElectronicTolling
