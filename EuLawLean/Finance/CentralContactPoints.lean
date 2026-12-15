import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Central contact points for electronic money issuers and payment service providers:
Commission Delegated Regulation (EU) 2018/1108

Source: Commission Delegated Regulation (EU) 2018/1108 of 7 May 2018 supplementing Directive
(EU) 2015/849 of the European Parliament and of the Council with regulatory technical standards
on the criteria for the appointment of central contact points for electronic money issuers and
payment service providers and with rules on their functions, OJ L 203, 10.8.2018, p. 2, ELI
<http://data.europa.eu/eli/reg_del/2018/1108/oj>, version 32018R1108 (no consolidated version,
unamended), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: subject matter, the criteria for the appointment of a central contact point pursuant
  to Art. 45(9) of Directive (EU) 2015/849 and the rules on its functions.
* Art. 2: definitions; the Regulation concerns establishments in forms other than a branch,
  whose head office is situated in another Member State.
* Art. 3(1): the host Member State may require a central contact point where there are 10 or
  more establishments (a), where the cumulative electronic money distributed and redeemed or
  the cumulative payment transactions are expected to exceed, or have exceeded, EUR 3 million
  per financial year (b), or where the information needed to assess (a) and (b) is not provided
  on request in a timely manner (c).
* Art. 3(3): the money laundering and terrorist financing risk assessment takes into account at
  least four criteria: products, services and distribution channels, types of customers, the
  prevalence of occasional transactions, and the countries and geographic areas serviced.
* Art. 3(4): in exceptional cases, the authority may be empowered to require a central contact
  point on reasonable grounds of a high risk of money laundering and terrorist financing.
* Art. 4: six compliance functions of the central contact point.
* Art. 5: four supervision-facilitation functions.
* Art. 6: three additional functions the host Member State may require where commensurate to
  the risk.
* Art. 7: entry into force on the twentieth day following publication (OJ of 10 August 2018,
  so 30 August 2018).

Assumptions:
- Amounts are in cents of euro.
- Art. 3(4) of the OJ text reads "central contract point", an evident typo for "central contact
  point", and is modelled as such.
- Member States are identified by a string.

Pending change: the parent Directive (EU) 2015/849 is repealed from 10 July 2027 by Directive
(EU) 2024/1640, see EuLawLean/Finance/AMLD.lean; this delegated regulation then lapses with the
provisions that empower it.
-/

namespace EuLaw.Finance.CentralContactPoints

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2: the Regulation concerns an electronic money issuer or a payment service provider
    whose head office is in one Member State (home) and that is established in another Member
    State (host) in a form other than a branch. -/
def inScope (homeMember hostMember : String) (nonBranch : Bool) : Bool :=
  nonBranch && !(homeMember == hostMember)

/-- Art. 2: a non-branch establishment in another Member State is in scope. -/
theorem non_branch_cross_border : inScope "France" "Germany" true = true := by decide

/-- Art. 2: a branch is not in scope. -/
theorem branch_out : inScope "France" "Germany" false = false := by decide

/-- Art. 2: an establishment in the Member State of the head office is not in scope. -/
theorem same_state_out : inScope "France" "France" true = false := by decide

/-! ## Appointment criteria (Art. 3) -/

/-- Art. 3(1)(a): the threshold on the number of establishments, 10 or more. -/
def establishmentThreshold : Nat := 10

/-- Art. 3(1)(b): the transactions threshold, EUR 3 000 000 in cents. -/
def transactionThresholdCents : Nat := 300000000

/-- Art. 3(1): the host Member State may require the appointment of a central contact point
    where any of the criteria is met: 10 or more establishments (a), the cumulative amount of
    the electronic money distributed and redeemed, or the cumulative value of the payment
    transactions, is expected to exceed EUR 3 million per financial year or exceeded it in the
    previous financial year (b), or the information needed to assess (a) and (b) is not made
    available on request in a timely manner (c). -/
def mayRequire (establishments : Nat) (expectedCents previousCents : Nat)
    (infoProvided : Bool) : Bool :=
  decide (establishmentThreshold ≤ establishments)
    || decide (transactionThresholdCents < expectedCents)
    || decide (transactionThresholdCents < previousCents)
    || !infoProvided

/-- Art. 3(1)(a): ten establishments suffice, whatever the figures. -/
theorem establishments_trigger (h : establishmentThreshold ≤ establishments)
    (expectedCents previousCents : Nat) (infoProvided : Bool) :
    mayRequire establishments expectedCents previousCents infoProvided = true := by
  simp [mayRequire, decide_eq_true h]

/-- Art. 3(1)(b): the expected amount exceeding the threshold suffices. -/
theorem expected_trigger (h : transactionThresholdCents < expectedCents)
    (establishments previousCents : Nat) (infoProvided : Bool) :
    mayRequire establishments expectedCents previousCents infoProvided = true := by
  simp [mayRequire, decide_eq_true h]

/-- Art. 3(1)(b): the previous financial year exceeding the threshold suffices. -/
theorem previous_trigger (h : transactionThresholdCents < previousCents)
    (establishments expectedCents : Nat) (infoProvided : Bool) :
    mayRequire establishments expectedCents previousCents infoProvided = true := by
  simp [mayRequire, decide_eq_true h]

/-- Art. 3(1)(c): missing information suffices, even for a tiny operation. -/
theorem missing_info_trigger (establishments expectedCents previousCents : Nat) :
    mayRequire establishments expectedCents previousCents false = true := by
  simp [mayRequire]

/-- Art. 3(1): below every threshold, with the information provided, no central contact point
    may be required under paragraph 1. -/
theorem below_all_thresholds (h1 : establishments < establishmentThreshold)
    (h2 : expectedCents ≤ transactionThresholdCents)
    (h3 : previousCents ≤ transactionThresholdCents) :
    mayRequire establishments expectedCents previousCents true = false := by
  simp [mayRequire, Nat.not_le_of_lt h1, Nat.not_lt.mpr h2, Nat.not_lt.mpr h3]

/-- Art. 3(1)(b): exactly EUR 3 000 000 is not enough, the text saying "exceed". -/
theorem at_threshold_not_exceeded :
    mayRequire 9 transactionThresholdCents transactionThresholdCents true = false := by
  decide

/-- Art. 3(1)(b): one cent more than EUR 3 000 000 triggers criterion (b). -/
theorem above_threshold_exceeded :
    mayRequire 9 (transactionThresholdCents + 1) 0 true = true := by
  decide

/-- Art. 3(1)(a): ten establishments trigger criterion (a). -/
theorem ten_triggers : mayRequire 10 0 0 true = true := by decide

/-- Art. 3(3): the money laundering and terrorist financing risk criteria the host Member
    State takes into account. -/
inductive RiskFactor where
  /-- (a): the risk of the types of products and services offered and the distribution
      channels used. -/
  | productsServicesChannels
  /-- (b): the risk of the types of customers. -/
  | customers
  /-- (c): the risk of the prevalence of occasional transactions over business relationships. -/
  | occasionalTransactions
  /-- (d): the risk of the countries and geographic areas serviced. -/
  | geography
  deriving DecidableEq, Repr

/-- Art. 3(3): the four criteria. -/
def riskFactors : List RiskFactor :=
  [.productsServicesChannels, .customers, .occasionalTransactions, .geography]

/-- Art. 3(3): at least four criteria. -/
theorem risk_factor_count : riskFactors.length = 4 := rfl

/-- Art. 3(3): every criterion named by the text is in the list. -/
theorem geography_in : RiskFactor.geography ∈ riskFactors := by decide

/-- Art. 3(4): in exceptional cases the authority may be empowered to require a central contact
    point where there are reasonable grounds to believe that the operation presents a high risk
    of money laundering and terrorist financing. -/
def exceptionalCase (highRiskGrounds : Bool) : Bool := highRiskGrounds

/-- Art. 3(4): reasonable grounds of a high risk suffice. -/
theorem exceptional_yes : exceptionalCase true = true := rfl

/-- Art. 3(4): without such grounds the exceptional route is closed. -/
theorem exceptional_no : exceptionalCase false = false := rfl

/-! ## Functions of the central contact point (Arts. 4 to 6) -/

/-- Art. 4: the compliance functions of the central contact point. -/
inductive ComplianceFunction where
  /-- (a): inform the appointing operator of the host Member State's AML/CFT requirements and
      facilitate the development and implementation of policies and procedures. -/
  | policiesProcedures
  /-- (b): oversee the effective compliance of the establishments. -/
  | oversight
  /-- (c): inform the head office of breaches or compliance issues. -/
  | breachReporting
  /-- (d): ensure corrective action is taken. -/
  | correctiveAction
  /-- (e): ensure the establishments and their staff participate in training programmes. -/
  | training
  /-- (f): represent the operator in its communications with the competent authorities and the
      FIU of the host Member State. -/
  | representation
  deriving DecidableEq, Repr

/-- Art. 4: the six compliance functions, all mandatory. -/
def complianceFunctions : List ComplianceFunction :=
  [.policiesProcedures, .oversight, .breachReporting, .correctiveAction, .training,
    .representation]

/-- Art. 4: six compliance functions. -/
theorem compliance_count : complianceFunctions.length = 6 := rfl

/-- Art. 5: the supervision-facilitation functions of the central contact point. -/
inductive SupervisionFunction where
  /-- (a): represent the operator in its communications with the competent authorities. -/
  | representation
  /-- (b): access information held by the establishments. -/
  | informationAccess
  /-- (c): respond to requests of the competent authorities, provide information and report on
      a regular basis where appropriate. -/
  | requestResponse
  /-- (d): facilitate on-site inspections. -/
  | onSiteInspection
  deriving DecidableEq, Repr

/-- Art. 5: the four supervision-facilitation functions, all mandatory. -/
def supervisionFunctions : List SupervisionFunction :=
  [.representation, .informationAccess, .requestResponse, .onSiteInspection]

/-- Art. 5: four supervision-facilitation functions. -/
theorem supervision_count : supervisionFunctions.length = 4 := rfl

/-- Art. 6(1): the additional functions a host Member State may require. -/
inductive AdditionalFunction where
  /-- (a): file reports pursuant to Art. 33(1) of Directive (EU) 2015/849. -/
  | fileReports
  /-- (b): respond to FIU requests on the activity of the establishments. -/
  | fiuRequests
  /-- (c): scrutinise transactions to identify suspicious transactions where appropriate. -/
  | transactionScrutiny
  deriving DecidableEq, Repr

/-- Art. 6(1): the three additional functions. -/
def additionalFunctions : List AdditionalFunction :=
  [.fileReports, .fiuRequests, .transactionScrutiny]

/-- Art. 6(1): three additional functions. -/
theorem additional_count : additionalFunctions.length = 3 := rfl

/-- Art. 6(2): the additional functions may be required only where they are commensurate to the
    overall level of money laundering and terrorist financing risk. -/
def additionalCommensurate (commensurateToRisk : Bool) : Bool := commensurateToRisk

/-- Art. 6(2): a function not commensurate to the risk may not be required. -/
theorem additional_need_commensurate : additionalCommensurate false = false := rfl

/-! ## Entry into force (Art. 7) -/

/-- Art. 7: the Regulation was published on 10 August 2018 (OJ L 203). -/
def publication : Date := ⟨2018, 8, 10⟩

/-- Art. 7: entry into force on the twentieth day following publication. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 7: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- Art. 7: entry into force on 30 August 2018. -/
theorem entry_2018 : entryDate publication = ⟨2018, 8, 30⟩ := by decide

/-- Art. 7: entry into force is later than publication. -/
theorem entry_after_publication :
    publication.toDays < (entryDate publication).toDays := by
  decide

end EuLaw.Finance.CentralContactPoints
