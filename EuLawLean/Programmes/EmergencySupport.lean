import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Programmes.AntiFraud
import EuLawLean.Regional.SolidarityFund

/-!
# Emergency Support Instrument: Council Regulation (EU) 2016/369

Council Regulation (EU) 2016/369 of 15 March 2016 on the provision of emergency support within
the Union, OJ L 70, 16.3.2016, p. 1, ELI <http://data.europa.eu/eli/reg/2016/369/oj>.

Version used: the consolidated text `02016R0369-20200201` retrieved from CELLAR, which includes
the only amending act recorded by CELLAR, Council Regulation (EU) 2020/521 of 14 April 2020
activating the emergency support under Regulation (EU) 2016/369, and amending its provisions
taking into account the COVID-19 outbreak (OJ L 117, 15.4.2020, p. 1). The OJ text of 2020/521
(`32020R0521`) was also read in this run for its own operative articles: the activation of
Art. 1, the budgetary and eligibility rules of Art. 2, the procurement derogations of Art. 4 and
the application date of Art. 5. CELLAR records no later amending act; no other activation by a
separate Council act was searched for, and none is modelled. Pending proposals were not checked
against their text; none is modelled. No judgment of the Court of Justice is linked to the
Regulation by CELLAR; none is cited.

The Regulation fixes no amount: Art. 4(2) finances the support from the general budget of the
Union and from external assigned revenue, so the money comes from the annual budgets.

## Checked figures and rules

* Art. 1(1): the four conditions for emergency support: an ongoing or potential natural or
  man-made disaster; exceptional scale and impact; severe wide-ranging humanitarian consequences
  in one or more Member States; no other instrument available to the Member States and the Union
  is sufficient. Art. 1(2): support complements the action of the affected Member State.
* Art. 2(1) and (2): activation by the Council on a proposal of the Commission, "specifying where
  appropriate the duration of the activation".
* Art. 3(1): needs-based response, including the aftermath of a disaster and the prevention of
  its resurgence. Art. 3(2): humanitarian aid actions eligible under Arts. 2 to 4 of Regulation
  (EC) No 1257/96, other expenditure directly related to the implementation, and the Annex.
  Art. 3(3): the principles of humanity, neutrality, impartiality and independence.
  Art. 3(4): the Commission or partner organisations it selects; the list of partners, with
  other expert entities only where appropriate and necessary.
* Art. 4(1): direct or indirect management (Art. 62(1)(a) and (c) of the Financial Regulation
  2018/1046), never shared management. Art. 4(2): general budget and external assigned revenue
  from Member States and other public or private donors. Art. 4(3): direct award without a call
  for proposals in direct management. Art. 4(4): a framework partnership agreement in force under
  1257/96 deems an NGO's financial and operational capacity satisfied. Art. 4(5): joint
  procurement, procurement on behalf of Member States, the Commission as wholesaler. Art. 4(6):
  who concludes the contracts in case (b). Art. 4(7): the Commission's own procurement rules for
  cases (b) and (c).
* Art. 5(1) to (3): eligible direct, investment, partner indirect and management costs.
  Art. 5(4): up to 100 % of the eligible costs. Art. 5(5): expenditure before the application
  may be eligible.
* Art. 6: the eight instruments listed for synergies.
* Art. 7(2) to (4): audit by the Commission and the Court of Auditors, OLAF investigations, the
  empowering clause in every contract and agreement.
* Art. 8(1): report to the Council at the latest 12 months after an activation. Art. 8(2):
  evaluation by 17 March 2019.
* Art. 9(1): entry into force on the day of publication, 16 March 2016. Art. 9(2): activation
  for the influx of refugees and migrants for three years from that day.
* Annex (inserted by 2020/521): the eleven actions (a) to (k) for pandemics; the list is not
  exhaustive.
* Regulation 2020/521, Art. 1: COVID-19 activation from 1 February 2020 to 31 January 2022.
  Art. 2: expenditure eligible from the activation date; grants for actions completed before
  15 April 2020 if they started after the activation date. Art. 4(2) and (6): draft contracts
  within 24 hours of the award; derogations until 31 January 2022. Art. 5: in force on
  publication (15 April 2020), applicable from 1 February 2020.

## Assumptions

1. Art. 9(2), "for a period of three years" from the day of entry into force: computed with
   Art. 3(1) and 3(2)(c) of Regulation 1182/71, so the last day is 16 March 2019 (a Saturday).
   Two other readings are given: a plain calendar reading ending on 15 March 2019
   (`calendarLastDay`) and an Art. 3(4) reading moving the end to Monday 18 March 2019
   (`art3_4LastDay`). Art. 3(4) is written for time limits to perform an act, not for the
   duration of a regime, so the main reading does not apply it.
2. Art. 8(1), "12 months after the activation": the activation is the start of the activation
   period (1 February 2020 for COVID-19, not the entry into force of 2020/521); the report is a
   time limit for an act, so Art. 3(4) of 1182/71 applies (`reportDeadline`).
3. Art. 3(2): the Annex actions are eligible as such only "in case of pandemics"; outside a
   pandemic an action is eligible through 1257/96 or as directly related expenditure.
4. Art. 3(1): support for the aftermath or resurgence prevention still relates to a disaster
   for which the support was activated; the timing of such support is not modelled.
5. Regulation 2020/521, Art. 2, third subparagraph, "started after the date of the activation":
   read inclusively (on or after 1 February 2020), consistent with the second subparagraph
   (expenditure eligible "as from" that date). The literal strict reading is
   `completedGrantStrict`; they differ only for actions started on 1 February 2020.
6. Art. 4(4): the deeming rule applies only to NGOs; other partners prove their capacity.
7. The qualitative conditions of Arts. 1, 2(2), 3(3), 6 and 7(1) are Boolean inputs.
-/

namespace EuLaw.Programmes.EmergencySupport

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (Period periodEnd periodEndDate lastDay_le_periodEnd)

/-! ## Dates (Arts. 8 and 9) -/

/-- Art. 9(1): publication in OJ L 70 of 16 March 2016. -/
def published : Date := ⟨2016, 3, 16⟩

/-- Art. 9(1): entry into force "on the day of its publication". -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 9(2): last day of the three-year refugee activation, by Art. 3(1) and 3(2)(c) of
    Regulation 1182/71 (Assumption 1). -/
def refugeeLastDay : Date := Date.ofDays (Period.lastDay entryIntoForce (.years 3))

/-- Art. 9(2), alternative plain calendar reading: three years including the first day. -/
def calendarLastDay : Date := ⟨2019, 3, 15⟩

/-- Art. 9(2), alternative reading applying Art. 3(4) of Regulation 1182/71 (no holidays). -/
def art3_4LastDay : Date := periodEndDate [] entryIntoForce (.years 3)

/-- Art. 8(2): the evaluation is due by 17 March 2019. -/
def evaluationDeadline : Date := ⟨2019, 3, 17⟩

/-- Regulation 2020/521, Art. 1: first day of the COVID-19 activation. -/
def covidStart : Date := ⟨2020, 2, 1⟩

/-- Regulation 2020/521, Art. 1: last day of the COVID-19 activation. -/
def covidLastDay : Date := ⟨2022, 1, 31⟩

/-- Regulation 2020/521, Art. 5: published in OJ L 117 of 15 April 2020 and in force that day. -/
def covidRegInForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨2020, 4, 15⟩ (some .dayOfPublication)

/-- Regulation 2020/521, Art. 2, third subparagraph: cut-off for grants for completed actions. -/
def completedCutoff : Date := ⟨2020, 4, 15⟩

/-- Regulation 2020/521, Art. 4(6): the procurement derogations apply until 31 January 2022. -/
def derogationsUntil : Date := ⟨2022, 1, 31⟩

/-! ## Conditions for emergency support (Art. 1) -/

/-- Art. 1(1): a natural or man-made disaster. -/
inductive Origin where
  | natural
  | manMade
  deriving DecidableEq, Repr

/-- Art. 1(1) and 2(1): an ongoing or potential disaster. -/
inductive Stage where
  | ongoing
  | potential
  deriving DecidableEq, Repr

/-- Art. 1(1): the situation for which support is considered; `pandemic` is used by the Annex. -/
structure Situation where
  /-- Art. 1(1): natural or man-made. -/
  origin : Origin
  /-- Art. 1(1): ongoing or potential. -/
  stage : Stage
  /-- Art. 1(1): "the exceptional scale and impact of the disaster". -/
  exceptionalScaleAndImpact : Bool
  /-- Art. 1(1): "severe wide-ranging humanitarian consequences". -/
  severeHumanitarianConsequences : Bool
  /-- Art. 1(1): number of Member States in which those consequences arise. -/
  affectedMemberStates : Nat
  /-- Art. 1(1): some other instrument available to the Member States and the Union suffices. -/
  otherInstrumentSufficient : Bool
  /-- Annex: the disaster is a pandemic with large-scale effect. -/
  pandemic : Bool
  deriving Repr

/-- Art. 1(1): the support "can only be provided" where all the conditions hold. -/
def Situation.meetsArt1 (s : Situation) : Bool :=
  s.exceptionalScaleAndImpact && s.severeHumanitarianConsequences &&
    decide (1 ≤ s.affectedMemberStates) && !s.otherInstrumentSufficient

/-! ## Activation (Arts. 2 and 9(2), Regulation 2020/521 Art. 1) -/

/-- Art. 2(1): an activation of the emergency support. -/
structure Activation where
  /-- Art. 2(1): the Commission made a proposal. -/
  commissionProposal : Bool
  /-- Art. 2(1) and (2): the Council decided on it. -/
  councilDecision : Bool
  /-- First day covered. -/
  start : Date
  /-- Art. 2(1): the duration, specified "where appropriate"; `none` if open-ended. -/
  lastDay : Option Date
  deriving Repr

/-- Art. 2(1) with Art. 1(1): a lawful activation is a Council decision on a Commission proposal
    for a situation meeting Art. 1(1). -/
def Activation.lawful (a : Activation) (s : Situation) : Bool :=
  a.commissionProposal && a.councilDecision && s.meetsArt1

/-- Art. 2(1): the day `d` falls within the activation period. -/
def Activation.covers (a : Activation) (d : Date) : Bool :=
  decide (a.start ≤ d) && a.lastDay.all (fun e => decide (d ≤ e))

/-- Art. 9(2): the Council's activation in the Regulation itself, for the influx of refugees and
    migrants, for three years from the entry into force. -/
def refugees2016 : Activation := ⟨true, true, entryIntoForce, some refugeeLastDay⟩

/-- Regulation 2020/521, Art. 1: activation for the COVID-19 pandemic (Council Regulation on a
    Commission proposal). -/
def covid2020 : Activation := ⟨true, true, covidStart, some covidLastDay⟩

/-! ## Eligible actions (Art. 3 and Annex) -/

/-- Annex, points (a) to (k): actions that may be financed in case of pandemics. -/
inductive AnnexAction where
  /-- (a) medical workforce, exchange of professionals, hosting foreign patients. -/
  | medicalWorkforce
  /-- (b) temporary healthcare facilities and extensions. -/
  | temporaryFacilities
  /-- (c) large-scale medical testing, strategies and protocols. -/
  | testing
  /-- (d) temporary quarantine facilities and measures at the Union borders. -/
  | quarantine
  /-- (e) development, production or purchase and distribution of medical products. -/
  | medicalProducts
  /-- (f) increases and conversions of production capacities. -/
  | productionCapacity
  /-- (g) maintenance of stocks and their disposal. -/
  | stocks
  /-- (h) steps to obtain approval of medical products. -/
  | approval
  /-- (i) methods to track the pandemic and the results of measures. -/
  | tracking
  /-- (j) ad hoc clinical trials. -/
  | clinicalTrials
  /-- (k) scientific validation of medical products. -/
  | validation
  deriving DecidableEq, Repr

/-- Annex: the list of points (a) to (k). -/
def annexActions : List AnnexAction :=
  [.medicalWorkforce, .temporaryFacilities, .testing, .quarantine, .medicalProducts,
   .productionCapacity, .stocks, .approval, .tracking, .clinicalTrials, .validation]

/-- Art. 3(1): the need the action addresses. -/
inductive Need where
  /-- The emergency response itself. -/
  | response
  /-- "addressing needs in the aftermath of a disaster". -/
  | aftermath
  /-- "preventing its resurgence". -/
  | resurgencePrevention
  /-- A need not arising from the disaster. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 3(4): who carries out the actions. -/
inductive Implementer where
  | commission
  | ngo
  /-- "specialised services of Member States". -/
  | memberStateService
  | nationalAuthority
  | otherPublicBody
  /-- International organisations and their agencies. -/
  | internationalOrganisation
  /-- Other expert entities: private service providers, equipment manufacturers, scientists,
      research institutions. -/
  | expertEntity
  deriving DecidableEq, Repr

/-- Art. 3(4): the Commission may select the listed partners; other expert entities only
    "where appropriate and necessary for the implementation of an action". -/
def Implementer.selectable (necessary : Bool) : Implementer → Bool
  | .expertEntity => necessary
  | _ => true

/-- Art. 3: an action proposed for financing. -/
structure Action where
  /-- Art. 3(2): eligible humanitarian aid under Arts. 2 to 4 of Regulation 1257/96. -/
  within1257 : Bool
  /-- Art. 3(2): other expenditure directly related to the implementation. -/
  directlyRelated : Bool
  /-- Art. 3(2) and Annex: the Annex point it falls under, if any. -/
  annexPoint : Option AnnexAction
  /-- Art. 3(1). -/
  need : Need
  /-- Art. 3(3): humanity, neutrality, impartiality, independence. -/
  principlesRespected : Bool
  /-- Art. 3(4). -/
  implementer : Implementer
  /-- Art. 3(4): an expert entity is appropriate and necessary. -/
  expertNecessary : Bool
  deriving Repr

/-- Art. 3(2): the action falls within the scope of the support in situation `s`
    (Assumption 3). -/
def Action.inScope (s : Situation) (a : Action) : Bool :=
  a.within1257 || a.directlyRelated || (a.annexPoint.isSome && s.pandemic)

/-- Art. 3(1) to (4): the action is eligible. -/
def Action.eligible (s : Situation) (a : Action) : Bool :=
  a.inScope s && a.need != .unrelated && a.principlesRespected &&
    a.implementer.selectable a.expertNecessary

/-! ## Financial intervention (Art. 4) -/

/-- Art. 4(1): the management modes, reused from the anti-fraud programme (same Art. 62(1)(a)
    and (c) of the Financial Regulation). -/
abbrev Management := EuLaw.Programmes.AntiFraud.Management

/-- Art. 4(1): direct or indirect management only. -/
def managementAllowed (m : Management) : Bool := EuLaw.Programmes.AntiFraud.managementAllowed m

/-- Art. 4(2): sources of financing. -/
inductive Source where
  | unionBudget
  | memberState
  | otherPublicDonor
  | privateDonor
  deriving DecidableEq, Repr

/-- Art. 4(2): contributions other than the general budget are external assigned revenue
    (Art. 21(5) of the Financial Regulation). -/
def Source.externalAssignedRevenue : Source → Bool
  | .unionBudget => false
  | _ => true

/-- Art. 4(3): in direct management the Commission may award financing directly, without a
    call for proposals (Art. 195 of the Financial Regulation). -/
def directAwardWithoutCall (m : Management) : Bool := decide (m = .direct)

/-- Art. 4(4): an NGO with a framework partnership agreement in force under 1257/96 is deemed
    to meet the financial and operational capacity criteria (Assumption 6). -/
def capacityDeemed (i : Implementer) (fpaInForce : Bool) : Bool :=
  decide (i = .ngo) && fpaInForce

/-- Art. 4(4): capacity is met if deemed, or else if shown by assessment. -/
def capacityMet (i : Implementer) (fpaInForce assessed : Bool) : Bool :=
  capacityDeemed i fpaInForce || assessed

/-- Art. 4(3) and 4(5): forms of the support. -/
inductive Form where
  /-- Art. 4(3): grants, possibly under framework partnership agreements. -/
  | grant
  /-- Art. 4(5)(a): joint procurement with Member States (Art. 165(2) of the Financial
      Regulation); Member States may acquire, rent or lease fully the capacities. -/
  | jointProcurement
  /-- Art. 4(5)(b): procurement by the Commission on behalf of Member States. -/
  | onBehalf
  /-- Art. 4(5)(c): the Commission as wholesaler, buying, stocking and reselling or donating. -/
  | wholesaler
  deriving DecidableEq, Repr

/-- Art. 4(6): who concludes the contracts. -/
inductive Contractor where
  /-- Art. 4(6)(a): the Commission, delivering to Member States or partner organisations. -/
  | commission
  /-- Art. 4(6)(b): the participant Member States, acquiring, renting or leasing directly. -/
  | participantMemberStates
  deriving DecidableEq, Repr

/-- Art. 4(6): the possible contracting parties in case (b); the paragraph says nothing on the
    other forms. -/
def Form.contractors : Form → List Contractor
  | .onBehalf => [.commission, .participantMemberStates]
  | _ => []

/-- Art. 4(7): in cases (b) and (c) the Commission follows the Financial Regulation rules for
    its own procurement. -/
def Form.ownProcurementRules : Form → Bool
  | .onBehalf | .wholesaler => true
  | _ => false

/-- Art. 4(5)(c): the wholesaler resells or donates to Member States or partner organisations. -/
inductive WholesaleRecipient where
  | memberState
  | partnerOrganisation
  deriving DecidableEq, Repr

/-! ## Eligible costs (Art. 5, Regulation 2020/521 Art. 2) -/

/-- Art. 5(1) to (3): kinds of cost. -/
inductive CostKind where
  /-- Art. 5(1): direct costs (purchase, preparation, collection, transport, storage,
      distribution of goods and services). -/
  | direct
  /-- Art. 5(1): investment costs directly related to the objectives. -/
  | investment
  /-- Art. 5(2): indirect costs of partner organisations. -/
  | partnerIndirect
  /-- Art. 5(3): preparatory, monitoring, control, audit and evaluation activities. -/
  | management
  /-- A cost outside Art. 5(1) to (3). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1) to (3): the cost kind is eligible for the implementer (indirect costs only for
    partner organisations). -/
def CostKind.eligibleFor (i : Implementer) : CostKind → Bool
  | .other => false
  | .partnerIndirect => i != .commission
  | _ => true

/-- Art. 5(4): Union financing up to 100 % (10 000 basis points) of the eligible costs. -/
def maxRateBp : Nat := 10000

/-- Art. 5(4): Union financing in cents for a rate in basis points, capped at 100 %. -/
def unionFinancing (rateBp cost : Nat) : Nat := cost * min rateBp maxRateBp / 10000

/-- Art. 5(5) with Regulation 2020/521, Art. 2, second subparagraph: under the COVID-19
    activation, expenditure is eligible from the activation date, whatever the date of the
    application. -/
def covidExpenditureEligible (incurred : Date) : Bool := decide (covidStart ≤ incurred)

/-- Regulation 2020/521, Art. 2, third subparagraph (Assumption 5): a grant for an action
    already completed at the award is allowed only if it was completed before 15 April 2020 and
    started on or after 1 February 2020. -/
def completedGrant (started completed : Date) (completedAtAward : Bool) : Bool :=
  !completedAtAward || (decide (completed < completedCutoff) && decide (covidStart ≤ started))

/-- Regulation 2020/521, Art. 2, third subparagraph, literal strict reading of "after". -/
def completedGrantStrict (started completed : Date) (completedAtAward : Bool) : Bool :=
  !completedAtAward || (decide (completed < completedCutoff) && decide (covidStart < started))

/-- Regulation 2020/521, Art. 4(2): draft contracts sent no later than 24 hours from award. -/
def draftContractsInTime (hoursAfterAward : Nat) : Bool := decide (hoursAfterAward ≤ 24)

/-! ## Other instruments (Art. 6) -/

/-- Art. 6: instruments with which synergies and complementarity are sought. -/
inductive Instrument where
  /-- Regulation (EC) No 2012/2002, the Solidarity Fund. -/
  | solidarityFund
  /-- Decision No 1313/2013/EU, the Union Civil Protection Mechanism. -/
  | civilProtection
  /-- Regulation (EC) No 1257/96, humanitarian aid. -/
  | humanitarianAid
  /-- Regulation (EU) No 223/2014, FEAD. -/
  | fead
  /-- Regulation (EU) No 513/2014, ISF police. -/
  | isfPolice
  /-- Regulation (EU) No 514/2014, AMIF and ISF general provisions. -/
  | amifIsfGeneral
  /-- Regulation (EU) No 515/2014, ISF borders and visa. -/
  | isfBorders
  /-- Regulation (EU) No 516/2014, AMIF. -/
  | amif
  deriving DecidableEq, Repr

/-- Art. 6: the list. -/
def art6Instruments : List Instrument :=
  [.solidarityFund, .civilProtection, .humanitarianAid, .fead, .isfPolice, .amifIsfGeneral,
   .isfBorders, .amif]

/-! ## Protection of the financial interests (Art. 7) -/

/-- Art. 7(2) and (3): the controlling bodies. -/
inductive Body where
  | commission
  | courtOfAuditors
  | olaf
  deriving DecidableEq, Repr

/-- Art. 7(2): power of audit on documents and on the spot (the Commission or its
    representatives, and the Court of Auditors). -/
def Body.mayAudit : Body → Bool
  | .commission | .courtOfAuditors => true
  | .olaf => false

/-- Art. 7(3): OLAF investigations, including on-the-spot checks and inspections. -/
def Body.mayInvestigate : Body → Bool
  | .olaf => true
  | _ => false

/-- Art. 7(4): instruments resulting from the implementation. -/
inductive Instrument7 where
  | contract
  | grantAgreement
  /-- Agreements with international organisations. -/
  | ioAgreement
  /-- Agreements with Member States' specialised services. -/
  | msServiceAgreement
  deriving DecidableEq, Repr

/-- Art. 7(4): every such instrument contains the clause empowering the Commission, the Court
    of Auditors and OLAF. -/
def Instrument7.needsAuditClause : Instrument7 → Bool := fun _ => true

/-! ## Monitoring and evaluation (Art. 8) -/

/-- Art. 8(1): the Commission reports to the Council at the latest 12 months after the
    activation (Assumption 2), with Art. 3(4) of Regulation 1182/71 for holidays `hol`. -/
def reportDeadline (hol : List Date) (activationStart : Date) : Date :=
  periodEndDate hol activationStart (.months 12)

/-! ## Theorems -/

/-- Art. 9(1): entry into force on 16 March 2016. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2016, 3, 16⟩ := by decide

/-- Art. 9(2) (Assumption 1): the refugee activation ends on 16 March 2019. -/
theorem refugeeLastDay_eq : refugeeLastDay = ⟨2019, 3, 16⟩ := by decide

/-- Art. 9(2): 16 March 2019 is a Saturday, so Art. 3(4) of 1182/71 would move the end. -/
theorem refugeeLastDay_saturday : refugeeLastDay.weekday = .saturday := by decide

/-- Art. 9(2): the three readings give three different last days. -/
theorem readings_differ :
    calendarLastDay < refugeeLastDay ∧ refugeeLastDay < art3_4LastDay ∧
      art3_4LastDay = ⟨2019, 3, 18⟩ := by decide

/-- Arts. 8(2) and 9(2): the evaluation is due after the refugee activation ends. -/
theorem evaluation_after_refugee_activation : refugeeLastDay < evaluationDeadline := by decide

/-- Arts. 2 and 9(2), Regulation 2020/521 Art. 1: the two activations are in order. -/
theorem refugee_before_covid : refugeeLastDay < covidStart := by decide

/-- Arts. 2 and 9(2), Regulation 2020/521 Art. 1: no day is covered by both activations. -/
theorem activations_disjoint (d : Date) :
    ¬ (refugees2016.covers d = true ∧ covid2020.covers d = true) := by
  intro ⟨h1, h2⟩
  simp only [Activation.covers, refugees2016, covid2020, Option.all_some, Bool.and_eq_true,
    decide_eq_true_eq] at h1 h2
  have a : d.toDays ≤ refugeeLastDay.toDays := by
    have := h1.2
    first | exact of_decide_eq_true this | exact this
  have b : covidStart.toDays ≤ d.toDays := by
    have := h2.1
    first | exact of_decide_eq_true this | exact this
  have c : refugeeLastDay.toDays < covidStart.toDays := refugee_before_covid
  omega

/-- Regulation 2020/521, Arts. 1 and 5: the activation starts before the act entered into force
    (retroactive application from 1 February 2020). -/
theorem covid_retroactive : covidStart < covidRegInForce := by decide

/-- Regulation 2020/521, Arts. 1 and 4(6): the derogations end with the activation. -/
theorem derogations_end_with_activation : derogationsUntil = covidLastDay := rfl

/-- Art. 2(1): a lawful activation needs both the Commission proposal and the Council decision,
    and a situation meeting Art. 1(1). -/
theorem lawful_requires (a : Activation) (s : Situation) (h : a.lawful s = true) :
    a.commissionProposal = true ∧ a.councilDecision = true ∧ s.meetsArt1 = true := by
  simp only [Activation.lawful, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Art. 1(1): the origin and the stage of the disaster do not matter. -/
theorem origin_stage_irrelevant (s : Situation) (o : Origin) (t : Stage) :
    ({ s with origin := o, stage := t } : Situation).meetsArt1 = s.meetsArt1 := rfl

/-- Art. 1(1): if another instrument is sufficient, the support is excluded. -/
theorem excluded_if_other_sufficient (s : Situation) (h : s.otherInstrumentSufficient = true) :
    s.meetsArt1 = false := by
  simp [Situation.meetsArt1, h]

/-- Art. 1(1): without an affected Member State the support is excluded. -/
theorem excluded_without_member_state (s : Situation) (h : s.affectedMemberStates = 0) :
    s.meetsArt1 = false := by
  simp [Situation.meetsArt1, h]

/-- Helper for Art. 1(1): a situation meeting all the conditions (non-vacuity). -/
def covidSituation : Situation :=
  ⟨.natural, .ongoing, true, true, 27, false, true⟩

/-- Art. 1(1) and 2(1): the COVID-19 activation is lawful for that situation (non-vacuity). -/
theorem covid_lawful : covid2020.lawful covidSituation = true := by decide

/-- Art. 3(2) and Annex: in a pandemic, an Annex action is in scope without 1257/96. -/
theorem annex_in_pandemic (s : Situation) (a : Action) (hp : s.pandemic = true)
    (x : AnnexAction) (hx : a.annexPoint = some x) : a.inScope s = true := by
  simp [Action.inScope, hp, hx]

/-- Art. 3(2) (Assumption 3): outside a pandemic, an Annex action that is neither 1257/96 aid
    nor directly related expenditure is out of scope (counterexample to reading the Annex as a
    general list). -/
theorem annex_outside_pandemic (s : Situation) (a : Action) (hp : s.pandemic = false)
    (h1 : a.within1257 = false) (h2 : a.directlyRelated = false) : a.inScope s = false := by
  simp [Action.inScope, hp, h1, h2]

/-- Art. 3(3): an action disregarding the humanitarian principles is never eligible. -/
theorem principles_required (s : Situation) (a : Action) (h : a.principlesRespected = false) :
    a.eligible s = false := by
  simp [Action.eligible, h]

/-- Art. 3(4): every listed partner other than an expert entity is selectable. -/
theorem listed_selectable (i : Implementer) (h : i ≠ .expertEntity) (n : Bool) :
    i.selectable n = true := by
  cases i <;> simp_all [Implementer.selectable]

/-- Art. 4(1): shared management is excluded. -/
theorem shared_excluded : managementAllowed .shared = false := rfl

/-- Art. 4(1) and 4(3): a direct award without a call is only possible in direct management,
    which is allowed. -/
theorem directAward_allowed (m : Management) (h : directAwardWithoutCall m = true) :
    managementAllowed m = true := by
  cases m <;> simp_all [directAwardWithoutCall] <;> rfl

/-- Art. 4(4): the deemed capacity is enough, whatever the assessment. -/
theorem capacity_deemed_suffices (fpa : Bool) (h : fpa = true) (assessed : Bool) :
    capacityMet .ngo fpa assessed = true := by
  simp [capacityMet, capacityDeemed, h]

/-- Art. 4(4): without a framework partnership agreement, capacity rests on the assessment. -/
theorem capacity_without_fpa (i : Implementer) (assessed : Bool) :
    capacityMet i false assessed = assessed := by
  simp [capacityMet, capacityDeemed]

/-- Art. 4(5) to (7): the Commission's own procurement rules apply exactly to (b) and (c). -/
theorem ownRules_iff (f : Form) :
    f.ownProcurementRules = true ↔ f = .onBehalf ∨ f = .wholesaler := by
  cases f <;> simp [Form.ownProcurementRules]

/-- Art. 5(4): the Union financing never exceeds the eligible costs. -/
theorem financing_le_cost (rateBp cost : Nat) : unionFinancing rateBp cost ≤ cost := by
  unfold unionFinancing maxRateBp
  have h : min rateBp 10000 ≤ 10000 := Nat.min_le_right _ _
  have h2 : cost * min rateBp 10000 ≤ cost * 10000 := Nat.mul_le_mul_left _ h
  exact (Nat.div_le_iff_le_mul_add_pred (by decide)).2 (by omega)

/-- Art. 5(4): at 100 % the whole eligible cost is financed. -/
theorem financing_full (cost : Nat) : unionFinancing 10000 cost = cost := by
  simp [unionFinancing, maxRateBp]

/-- Art. 5(4): a rate above 100 % is capped. -/
theorem financing_capped (rateBp cost : Nat) (h : 10000 ≤ rateBp) :
    unionFinancing rateBp cost = cost := by
  simp [unionFinancing, maxRateBp, Nat.min_eq_right h]

/-- Art. 5(4): financing is monotone in the rate. -/
theorem financing_mono_rate {r₁ r₂ : Nat} (h : r₁ ≤ r₂) (cost : Nat) :
    unionFinancing r₁ cost ≤ unionFinancing r₂ cost := by
  unfold unionFinancing maxRateBp
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  omega

/-- Art. 5(2): the Commission's own indirect costs are not eligible as partner indirect
    costs. -/
theorem commission_no_partner_indirect : CostKind.partnerIndirect.eligibleFor .commission = false :=
  rfl

/-- Regulation 2020/521, Art. 2 (Assumption 5): the two readings differ only for actions started
    on 1 February 2020. -/
theorem completedGrant_readings_differ :
    completedGrant covidStart ⟨2020, 3, 31⟩ true = true ∧
      completedGrantStrict covidStart ⟨2020, 3, 31⟩ true = false := by decide

/-- Regulation 2020/521, Art. 2: the strict reading implies the inclusive one. -/
theorem strict_implies_inclusive (s c : Date) (b : Bool)
    (h : completedGrantStrict s c b = true) : completedGrant s c b = true := by
  cases b <;> simp_all [completedGrant, completedGrantStrict]
  exact Nat.le_of_lt h.2

/-- Regulation 2020/521, Art. 2: an action completed on or after 15 April 2020 cannot get a
    grant after its completion. -/
theorem completed_late_refused (s c : Date) (h : completedCutoff ≤ c) :
    completedGrant s c true = false := by
  have h' : ¬ (c < completedCutoff) := fun h2 => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h2 h)
  simp [completedGrant, h']

/-- Art. 8(1): the report deadline is not before the start of the activation. -/
theorem start_le_report (hol : List Date) {d : Date} (hd : d.Valid) : d ≤ reportDeadline hol d := by
  show d.toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2]
  have h1 := Date.toDays_le_addMonths hd 12
  have h2 := lastDay_le_periodEnd hol d (.months 12)
  simp only [Period.lastDay] at h2
  omega

/-- Art. 8(1): for the COVID-19 activation the report was due by 1 February 2021 (a Monday). -/
theorem covid_report : reportDeadline [] covidStart = ⟨2021, 2, 1⟩ := by decide

/-- Arts. 8(1) and 8(2): the report on the refugee activation (16 March 2017) precedes the
    evaluation. -/
theorem refugee_report_before_evaluation :
    reportDeadline [] entryIntoForce = ⟨2017, 3, 16⟩ ∧
      reportDeadline [] entryIntoForce < evaluationDeadline := by decide

/-- Art. 6 and Regulation 2012/2002 Art. 2(2): unlike the Solidarity Fund, emergency support has
    no damage threshold: a situation meets Art. 1(1) while a zero damage never reaches a major
    natural disaster under the Solidarity Fund, whatever the threshold. -/
theorem no_damage_threshold (cap gni : Nat) :
    covidSituation.meetsArt1 = true ∧
      EuLaw.Regional.SolidarityFund.isMajorNatural cap gni 0 = false := by
  refine ⟨by decide, ?_⟩
  simp [EuLaw.Regional.SolidarityFund.isMajorNatural]

/-- Art. 4(1) and Regulation 2012/2002 Art. 5(4): the Solidarity Fund pays a Member State in
    shared management, which emergency support excludes. -/
theorem management_contrast :
    EuLaw.Regional.SolidarityFund.management .memberState = .shared ∧
      managementAllowed .shared = false := by decide

/-- Art. 6: eight instruments are listed, the Solidarity Fund among them. -/
theorem art6_length : art6Instruments.length = 8 ∧ Instrument.solidarityFund ∈ art6Instruments :=
  by decide

/-- Annex: eleven points, without duplicates. -/
theorem annex_length : annexActions.length = 11 ∧ annexActions.Nodup := by decide

end EuLaw.Programmes.EmergencySupport
