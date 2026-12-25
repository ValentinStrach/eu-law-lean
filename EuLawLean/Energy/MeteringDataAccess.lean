import EuLawLean.Energy.Electricity
import EuLawLean.GDPR.LawfulBasis
import EuLawLean.Institutions.OfficialJournal

/-!
# Access to electricity metering and consumption data: Implementing Regulation (EU) 2023/1162

Commission Implementing Regulation (EU) 2023/1162 of 6 June 2023 on interoperability
requirements and non-discriminatory and transparent procedures for access to metering and
consumption data, C/2023/3477, OJ L 154, 15.6.2023, p. 10.
ELI: <http://data.europa.eu/eli/reg_impl/2023/1162/oj>. CELEX 32023R1162.
Adopted under Art. 24(2) of Directive (EU) 2019/944 (`EuLaw.Energy.Electricity`).

## Version used

EUR-Lex, read on 25 December 2026: status "In force"; the only consolidated version listed is
02023R1162-20230615, which is the original text (never amended). The text is saved in
`texts2/32023R1162.txt` of the formalisation workspace.

## Checked figures and rules

* Art. 2: the roles (final customer, eligible party, metered data administrator, metering point
  administrator, data access provider, permission administrator, identity service provider,
  meter operator) and the notions of permission and active permission ("not been revoked or
  expired"). Table II of the Annex: role types (business, system, business and/or system).
* Art. 1(2): one market participant may carry out more than one role.
* Arts. 5 to 8: responsibilities, linked to the steps of the Annex that carry them out; the
  designated entity of Arts. 5(4), 7(3) and 8(3) shares the obligations, it does not take them
  over, and there is no such clause for the metering point administrator (Art. 6).
* Art. 5(1)(d): data go to an eligible party only under an active permission or another legal
  basis, where relevant under Regulation (EU) 2016/679 (`EuLaw.GDPR.LawfulBasis`).
* Annex, Tables III and III.1 to III.6: the six procedures, their primary actors and
  preconditions and all 56 steps with information producer, receiver and information object;
  the two triggers of Procedure 4 (explicit, step 4.6; implicit, steps 4.7 and 4.8).
* Annex, Table IV, objects G to L: permission attributes (purpose, mandatory only for personal
  data; transmission schedule; permission maximum lifetime; unique identifier and creation
  timestamp; reasons for the end of a permission); the permission register kept by the
  permission administrator with grant (step 2.13), revocation (Procedure 4), termination
  (Procedure 3) and invalidation (Art. 6, steps 4.7 and 4.8), and the permission provision log
  (Art. 2(14), Art. 8(1)(e)).
* Annex, Procedure 2: "already available data" (step 2.17, up to the requested reading end point
  or the current timestamp) and "future data" (step 2.18).
* Art. 10(1)(a) and Annex introduction: national mappings may combine steps and change their
  order.
* Dates: publication 15 June 2023; entry into force on the twentieth day following, 5 July 2023
  (Art. 14, first paragraph); Commission guidance by 5 July 2024 (Art. 13); Art. 3 applies from
  5 January 2025 (Art. 14, second paragraph); national reporting by 5 July 2025 (Art. 10(4));
  the limited reporting of Art. 10(5) for a new national data management system put in place
  before 5 January 2025 and covering over 90 % of final customers by 5 July 2026.
* Annex, Table I, row I7: smart meters deployed after 4 July 2019, the date of entry into force
  of Directive 2019/944 (published in the same OJ L 158 of 14.6.2019).

## Assumptions

* Timestamps of permissions and logs are natural numbers in any unit (for example
  `Date.toDays`); regulatory dates use `EuLaw.Time.Date`.
* A permission is active from its creation timestamp up to and including its permission
  maximum lifetime (object H: "the timestamp after which the eligible party has to consider the
  permission as expired"), and until an end event takes effect. A revocation, a termination or
  an invalidation recorded with timestamp `w` ends the permission from `w` on (object L:
  "Timestamp for when the revocation should be considered active").
* Termination by the eligible party (Procedure 3) and invalidation after a change of metering
  point entitlement (steps 4.7 and 4.8, "revoke all permissions for the metering point") are
  treated as revocations for Art. 2(9): step 3.4 says "the permission has been revoked".
* Steps 2.3 ("Optional ... means"), 2.10 and 2.11 ("If applicable"), 2.16 ("Optional step") and
  6.1 ("If applicable") are optional; a national mapping may leave them out. All other steps
  must appear in it (the Annex allows combining and reordering, not omitting).
* A permission request (object H) is valid when the final customer is entitled to the metering
  point (step 2.10, "entitlement"), the reading interval is well ordered, a purpose is given
  when the data are personal data, and the maximum lifetime is not already past.
* Art. 10(5) "will cover over 90 %": the projected share is an input in basis points, strictly
  above 9 000.
* Table I, I7 "deployed after July 4 2019": strictly after that date.
* Art. 4(3): the national information must name at least one party for each of the four roles,
  and (Table I, I5) a data access provider for every metering point.

Not modelled: the content of the online interfaces and their being free of charge (Arts. 5(1)(a)
to (c), 7, 8(1)(e) and (f)); the retention of historical data under Annex I.4 of Directive
2019/944 (Art. 5(2)); testing facilities and cooperation on testing (Arts. 5(3), 8(2)); the
cooperation between ENTSO for Electricity and the EU DSO entity (Art. 11, Art. 12(2)); the
fields of Table I other than I5 and I7 and the attributes of Table IV objects A to F and M to P
beyond what the procedures use; the standards listed for near real-time interfaces.
-/

namespace EuLaw.Energy.MeteringDataAccess

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Roles (Art. 2, Annex Table II) -/

/-- The roles of the reference model (Art. 1(2), Art. 2, Annex Table II). -/
inductive Role where
  /-- Final customer, Art. 2(3) of Directive 2019/944 (Table II), including active customers
      and members of energy communities. -/
  | finalCustomer
  /-- Competent authority, public or private (Table II, Table I row I1). -/
  | competentAuthority
  /-- Eligible party, Art. 2(6). -/
  | eligibleParty
  /-- Metered data administrator, Art. 2(7). -/
  | meteredDataAdministrator
  /-- Metering point administrator, Art. 2(12). -/
  | meteringPointAdministrator
  /-- Data access provider, Art. 2(13). -/
  | dataAccessProvider
  /-- Permission administrator, Art. 2(10). -/
  | permissionAdministrator
  /-- Identity service provider, Art. 2(15). -/
  | identityServiceProvider
  /-- Meter operator, Art. 2(17). -/
  | meterOperator
  /-- Smart meter or smart metering system, Art. 2(4). -/
  | smartMeter
  /-- Near real-time data consumption system, Art. 2(18). -/
  | nearRealTimeSystem
  deriving DecidableEq, Repr

/-- Role types of Annex Table II. -/
inductive RoleType where
  /-- A business role. -/
  | business
  /-- A system role. -/
  | system
  /-- A role that may be business and/or system. -/
  | businessOrSystem
  deriving DecidableEq, Repr

/-- Annex Table II: the type of each role. -/
def Role.type : Role → RoleType
  | .identityServiceProvider | .meterOperator => .businessOrSystem
  | .smartMeter | .nearRealTimeSystem => .system
  | _ => .business

/-- All roles of Annex Table II. -/
def Role.all : List Role :=
  [.finalCustomer, .competentAuthority, .eligibleParty, .meteredDataAdministrator,
    .meteringPointAdministrator, .dataAccessProvider, .permissionAdministrator,
    .identityServiceProvider, .meterOperator, .smartMeter, .nearRealTimeSystem]

/-- Annex Table II lists eleven roles, of which seven are business roles. -/
theorem roles_count :
    Role.all.length = 11 ∧ (Role.all.filter (·.type == .business)).length = 7 := by decide

/-- Art. 2(6): kinds of entity named as examples of eligible parties. -/
inductive EligiblePartyKind where
  /-- Supplier. -/
  | supplier
  /-- Transmission system operator. -/
  | tso
  /-- Distribution system operator. -/
  | dso
  /-- Delegated operator. -/
  | delegatedOperator
  /-- Aggregator. -/
  | aggregator
  /-- Energy service company. -/
  | energyServiceCompany
  /-- Renewable energy community. -/
  | renewableEnergyCommunity
  /-- Citizen energy community. -/
  | citizenEnergyCommunity
  /-- Balancing service provider. -/
  | balancingServiceProvider
  /-- Another third party. -/
  | otherThirdParty
  deriving DecidableEq, Repr

/-- Art. 2(6): an entity is an eligible party "as far as they offer energy related services to
    final customers"; the kind of entity is only an example and does not decide. -/
def isEligibleParty (_kind : EligiblePartyKind) (offersEnergyServicesToFinalCustomers : Bool) :
    Bool :=
  offersEnergyServicesToFinalCustomers

/-- Art. 2(6): even a supplier or a DSO is not an eligible party for data it seeks outside an
    energy-related service to final customers, and any other third party is one inside it. -/
theorem eligible_iff_service (k : EligiblePartyKind) (s : Bool) : isEligibleParty k s = s := rfl

/-- Art. 1(2): a market participant and the roles it carries out (several roles are allowed). -/
structure Participant where
  /-- Identifier of the participant. -/
  id : Nat
  /-- Roles carried out, individually or jointly (Art. 1(2)). -/
  roles : List Role
  deriving DecidableEq, Repr

/-- Art. 1(2): the participant carries out the role. -/
def Participant.acts (p : Participant) (r : Role) : Bool := p.roles.contains r

/-- The final customer, with its category under Directive 2019/944 (Art. 2(3) of that Directive,
    referred to in Annex Table II). -/
structure FinalCustomer where
  /-- Identifier of the final customer. -/
  id : Nat
  /-- Category, as in `EuLaw.Energy.Electricity.CustomerKind`. -/
  kind : EuLaw.Energy.Electricity.CustomerKind
  /-- Whether a smart meter or smart metering system is installed at its metering point
      (precondition of Procedure 5, Annex Table III). -/
  smartMeterInstalled : Bool
  deriving DecidableEq, Repr

/-! ## Responsibilities and designated entities (Arts. 5 to 8) -/

/-- Who bears an obligation of Arts. 5 to 8. -/
inductive Bearer where
  /-- The party in the role itself. -/
  | role (r : Role)
  /-- A designated entity provided for by the Member State. -/
  | designatedEntity
  deriving DecidableEq, Repr

/-- Arts. 5(4), 7(3) and 8(3): a designated entity may share the obligations of the metered data
    administrator, the data access provider and the permission administrator. Art. 6 has no such
    clause for the metering point administrator. -/
def designatedSharingPossible : Role → Bool
  | .meteredDataAdministrator | .dataAccessProvider | .permissionAdministrator => true
  | _ => false

/-- Arts. 5(4), 7(3), 8(3): bearers of the obligations of a role, "where Member States have so
    provided" (`msProvided`). -/
def obligationBearers (r : Role) (msProvided : Bool) : List Bearer :=
  .role r :: (if msProvided && designatedSharingPossible r then [.designatedEntity] else [])

/-- Arts. 5(4), 7(3), 8(3): the designated entity "may share" the obligations, so the role
    itself always remains bound. -/
theorem role_always_bound (r : Role) (b : Bool) : Bearer.role r ∈ obligationBearers r b := by
  simp [obligationBearers]

/-- Art. 6: the metering point administrator's duty is never shared with a designated entity. -/
theorem mpa_not_shared (b : Bool) :
    obligationBearers .meteringPointAdministrator b = [.role .meteringPointAdministrator] := by
  cases b <;> rfl

/-- Art. 6: recipients of the metering point administrator's information on changes in the
    assignment of final customers to metering points; the metered data administrator only
    "where relevant at national level". -/
def art6Recipients (mdaRelevant : Bool) : List Role :=
  .permissionAdministrator :: (if mdaRelevant then [.meteredDataAdministrator] else [])

/-! ## Procedures and steps (Annex, Tables III to III.6) -/

/-- Information objects exchanged, Annex Table IV. -/
inductive InfoObject where
  /-- A: metering point identification. -/
  | A
  /-- B: metered data specification. -/
  | B
  /-- C: metered data request. -/
  | C
  /-- D: request validation information. -/
  | D
  /-- E: validated historical data. -/
  | E
  /-- F: validated historical data with final customer information. -/
  | F
  /-- G: preset permission information. -/
  | G
  /-- H: basic permission information. -/
  | H
  /-- I: established permission information. -/
  | I
  /-- J: notification of termination of service. -/
  | J
  /-- K: details of information on listed permission. -/
  | K
  /-- L: revocation notification by permission administrator. -/
  | L
  /-- M: data flow activation request. -/
  | M
  /-- N: confirmation of data flow activation. -/
  | N
  /-- O: raw meter data. -/
  | O
  /-- P: process-able meter data. -/
  | P
  deriving DecidableEq, Repr

/-- The six procedures of Annex Table III. -/
inductive Procedure where
  /-- 1: access to validated historical metering and consumption data by the final customer. -/
  | p1
  /-- 2: access to validated historical metering and consumption data by an eligible party. -/
  | p2
  /-- 3: termination of service by an eligible party. -/
  | p3
  /-- 4: revocation of an active permission by the final customer. -/
  | p4
  /-- 5: activate near real-time data flow from smart meter or smart metering system. -/
  | p5
  /-- 6: read near real-time data from smart meter or smart metering system. -/
  | p6
  deriving DecidableEq, Repr

/-- Annex Table III: procedure numbers. -/
def Procedure.number : Procedure → Nat
  | .p1 => 1 | .p2 => 2 | .p3 => 3 | .p4 => 4 | .p5 => 5 | .p6 => 6

/-- All procedures. -/
def Procedure.all : List Procedure := [.p1, .p2, .p3, .p4, .p5, .p6]

/-- Annex Table III: primary actor of each procedure. -/
def Procedure.primaryActor : Procedure → Role
  | .p3 => .eligibleParty
  | .p6 => .nearRealTimeSystem
  | _ => .finalCustomer

/-- Annex Table III: preconditions. -/
inductive Precondition where
  /-- Final customer is on-boarded. -/
  | finalCustomerOnboarded
  /-- Eligible party is on-boarded. -/
  | eligiblePartyOnboarded
  /-- Active permission is available or other legal or contractual basis. -/
  | activePermissionOrOtherBasis
  /-- Active permission is available. -/
  | activePermission
  /-- Smart meter or smart metering system is installed in the final customer's metering
      point. -/
  | smartMeterInstalled
  /-- Steps in Procedure 5 have been accomplished. -/
  | procedure5Done
  deriving DecidableEq, Repr

/-- Annex Table III: preconditions of each procedure. -/
def Procedure.preconditions : Procedure → List Precondition
  | .p1 => [.finalCustomerOnboarded]
  | .p2 => [.finalCustomerOnboarded, .eligiblePartyOnboarded]
  | .p3 => [.activePermissionOrOtherBasis]
  | .p4 => [.activePermission]
  | .p5 => [.smartMeterInstalled]
  | .p6 => [.procedure5Done]

/-- The facts on which the preconditions of Annex Table III depend. -/
structure Facts where
  /-- The final customer is on-boarded. -/
  finalCustomerOnboarded : Bool := false
  /-- The eligible party is on-boarded. -/
  eligiblePartyOnboarded : Bool := false
  /-- An active permission is available. -/
  activePermission : Bool := false
  /-- Another legal or contractual basis exists (Procedure 3). -/
  otherBasis : Bool := false
  /-- A smart meter or smart metering system is installed. -/
  smartMeterInstalled : Bool := false
  /-- The steps of Procedure 5 have been accomplished. -/
  procedure5Done : Bool := false
  deriving DecidableEq, Repr

/-- Annex Table III: whether a precondition holds. -/
def Precondition.holds (f : Facts) : Precondition → Bool
  | .finalCustomerOnboarded => f.finalCustomerOnboarded
  | .eligiblePartyOnboarded => f.eligiblePartyOnboarded
  | .activePermissionOrOtherBasis => f.activePermission || f.otherBasis
  | .activePermission => f.activePermission
  | .smartMeterInstalled => f.smartMeterInstalled
  | .procedure5Done => f.procedure5Done

/-- Annex Table III: the procedure may start. -/
def Procedure.mayStart (p : Procedure) (f : Facts) : Bool := p.preconditions.all (·.holds f)

/-- Annex Table III: whenever revocation by the final customer (Procedure 4) may start,
    termination by the eligible party (Procedure 3) may start as well. -/
theorem p4_implies_p3 (f : Facts) (h : Procedure.p4.mayStart f = true) :
    Procedure.p3.mayStart f = true := by
  simp_all [Procedure.mayStart, Procedure.preconditions, Precondition.holds]

/-- Annex Table III: Procedure 3 may start on another legal or contractual basis alone, without
    a permission, while Procedure 4 may not. -/
theorem p3_without_permission :
    Procedure.p3.mayStart { otherBasis := true } = true ∧
      Procedure.p4.mayStart { otherBasis := true } = false := by decide

/-- Annex Table III: access by an eligible party (Procedure 2) requires everything access by the
    final customer (Procedure 1) requires. -/
theorem p2_implies_p1 (f : Facts) (h : Procedure.p2.mayStart f = true) :
    Procedure.p1.mayStart f = true := by
  simp_all [Procedure.mayStart, Procedure.preconditions, Precondition.holds]

/-- Procedure 5 precondition and Art. 11(1) of Directive 2019/944: a final customer who may
    activate the near real-time data flow has a smart meter, so the smart meter condition for a
    dynamic electricity price contract is met; only consent remains. -/
theorem p5_meets_dynamic_contract_condition (c : FinalCustomer) (consent : Bool)
    (h : Procedure.p5.mayStart { smartMeterInstalled := c.smartMeterInstalled } = true) :
    EuLaw.Energy.Electricity.dynamicContractLawful c.smartMeterInstalled consent = consent := by
  simp [Procedure.mayStart, Procedure.preconditions, Precondition.holds] at h
  simp [EuLaw.Energy.Electricity.dynamicContractLawful, h]

/-- A procedural step of Annex Tables III.1 to III.6. -/
structure Step where
  /-- Procedure number. -/
  proc : Nat
  /-- Step number within the procedure (step 2.13 has `proc = 2`, `num = 13`). -/
  num : Nat
  /-- Step name. -/
  name : String
  /-- Information producer (`none` where the Annex says "not relevant"). -/
  producer : Option Role
  /-- Information receiver (`none` where the Annex says "not relevant" or "-"). -/
  receiver : Option Role
  /-- Information object exchanged, Table IV (`none` for "not relevant"). -/
  info : Option InfoObject
  /-- The Annex marks the step optional or "if applicable". -/
  optional : Bool := false
  deriving DecidableEq, Repr

section
open Role InfoObject

/-- Builds a step (Annex Tables III.1 to III.6). -/
def mkStep (p n : Nat) (name : String) (pr rc : Option Role) (i : Option InfoObject)
    (o : Bool := false) : Step :=
  ⟨p, n, name, pr, rc, i, o⟩

/-- Annex Table III.1: Procedure 1, access by the final customer. -/
def procedure1 : List Step :=
  [ mkStep 1 1 "Identify data access provider" competentAuthority finalCustomer none,
    mkStep 1 2 "Authenticate final customer" finalCustomer dataAccessProvider none,
    mkStep 1 3 "Check credentials" dataAccessProvider identityServiceProvider none,
    mkStep 1 4 "Inform final customer of credential check results" dataAccessProvider
      finalCustomer none,
    mkStep 1 5 "Link final customer and metering point" dataAccessProvider finalCustomer A,
    mkStep 1 6 "Request data" finalCustomer dataAccessProvider C,
    mkStep 1 7 "Validate request at data access provider" dataAccessProvider finalCustomer D,
    mkStep 1 8 "Forward request to metered data administrator for validation"
      dataAccessProvider meteredDataAdministrator C,
    mkStep 1 9 "Validate specified request at metered data administrator"
      meteredDataAdministrator dataAccessProvider D,
    mkStep 1 10 "Inform final customer about validation results" dataAccessProvider
      finalCustomer D,
    mkStep 1 11 "Notify metered data administrator" dataAccessProvider
      meteredDataAdministrator C,
    mkStep 1 12 "Transfer data" meteredDataAdministrator finalCustomer E ]

/-- Annex Table III.2: Procedure 2, access by an eligible party. -/
def procedure2 : List Step :=
  [ mkStep 2 1 "Identify permission administrator" competentAuthority finalCustomer none,
    mkStep 2 2 "Identify eligible party" none finalCustomer none,
    mkStep 2 3 "Preset permission details" eligibleParty permissionAdministrator G true,
    mkStep 2 4 "Authenticate final customer" finalCustomer permissionAdministrator none,
    mkStep 2 5 "Check credentials" permissionAdministrator identityServiceProvider none,
    mkStep 2 6 "Inform final customer of credential check results" permissionAdministrator
      finalCustomer none,
    mkStep 2 7 "Link final customer and metering point" permissionAdministrator
      finalCustomer A,
    mkStep 2 8 "Specify attributes of permission" finalCustomer permissionAdministrator H,
    mkStep 2 9 "Validate specified permission request at permission administrator"
      permissionAdministrator finalCustomer D,
    mkStep 2 10 "Forward permission request to metered data administrator for validation"
      permissionAdministrator meteredDataAdministrator H true,
    mkStep 2 11 "Validate specified permission request at metered data administrator"
      meteredDataAdministrator permissionAdministrator D true,
    mkStep 2 12 "Inform final customer about validation result" permissionAdministrator
      finalCustomer D,
    mkStep 2 13 "Store permission" permissionAdministrator permissionAdministrator I,
    mkStep 2 14 "Notify final customer" permissionAdministrator finalCustomer I,
    mkStep 2 15 "Notify eligible party" permissionAdministrator eligibleParty I,
    mkStep 2 16 "Notify metered data administrator" permissionAdministrator
      meteredDataAdministrator I true,
    mkStep 2 17 "Transfer already available data" none none none,
    mkStep 2 18 "Transfer of data that gets available in the future" none none none,
    mkStep 2 19 "Transfer data" meteredDataAdministrator eligibleParty F ]

/-- Annex Table III.3: Procedure 3, termination of service by an eligible party. -/
def procedure3 : List Step :=
  [ mkStep 3 1 "Trigger termination of permission" eligibleParty none none,
    mkStep 3 2 "Execute permission end tasks" eligibleParty none none,
    mkStep 3 3 "Notify permission administrator" eligibleParty permissionAdministrator J,
    mkStep 3 4 "Notify final customer" permissionAdministrator finalCustomer J,
    mkStep 3 5 "Notify metered data administrator" permissionAdministrator
      meteredDataAdministrator J,
    mkStep 3 6 "End of data sharing" meteredDataAdministrator eligibleParty J ]

/-- Annex Table III.4: Procedure 4, revocation of an active permission. -/
def procedure4 : List Step :=
  [ mkStep 4 1 "Identify permission administrator" competentAuthority finalCustomer none,
    mkStep 4 2 "Authenticate final customer" finalCustomer permissionAdministrator none,
    mkStep 4 3 "Check credentials" permissionAdministrator identityServiceProvider none,
    mkStep 4 4 "Inform final customer of credential check results" permissionAdministrator
      finalCustomer none,
    mkStep 4 5 "List of permissions" permissionAdministrator finalCustomer I,
    mkStep 4 6 "Trigger permission revocation (explicit)" finalCustomer
      permissionAdministrator I,
    mkStep 4 7 "Receive change of metering point entitlement (implicit)"
      meteringPointAdministrator meteredDataAdministrator none,
    mkStep 4 8 "Notify permission administrator" meteredDataAdministrator
      permissionAdministrator I,
    mkStep 4 9 "Notify metered data administrator" permissionAdministrator
      meteredDataAdministrator I,
    mkStep 4 10 "End data sharing" meteredDataAdministrator none none,
    mkStep 4 11 "Notify eligible party" permissionAdministrator eligibleParty I,
    mkStep 4 12 "Execute permission end tasks" eligibleParty none none,
    mkStep 4 13 "Notify final customer" permissionAdministrator finalCustomer I ]

/-- Annex Table III.5 and Art. 9: Procedure 5, activation of the near real-time data flow,
    the method Member States apply for access to non-validated near real-time data. -/
def procedure5 : List Step :=
  [ mkStep 5 1 "Identify meter operator" competentAuthority finalCustomer none,
    mkStep 5 2 "Final customer requests near real-time data flow to be turned on"
      finalCustomer meterOperator M,
    mkStep 5 3 "Provide meter credentials" meterOperator finalCustomer N ]

/-- Annex Table III.6 and Art. 9: Procedure 6, reading near real-time data. -/
def procedure6 : List Step :=
  [ mkStep 6 1 "Connect near real-time data consumption system to meter" finalCustomer none
      none true,
    mkStep 6 2 "Transfer data through near real-time interface" smartMeter nearRealTimeSystem O,
    mkStep 6 3 "Interpret data" nearRealTimeSystem nearRealTimeSystem P ]

end

/-- Annex Tables III.1 to III.6: the steps of each procedure, in the reference order. -/
def Procedure.steps : Procedure → List Step
  | .p1 => procedure1 | .p2 => procedure2 | .p3 => procedure3
  | .p4 => procedure4 | .p5 => procedure5 | .p6 => procedure6

/-- All 56 steps of the reference model. -/
def allSteps : List Step := Procedure.all.flatMap Procedure.steps

/-- Looks up step `p.n`. -/
def step (p n : Nat) : Option Step := allSteps.find? (fun s => s.proc == p && s.num == n)

/-- Step `p.n` goes from `prod` to `recv`. -/
def stepIs (p n : Nat) (prod recv : Role) : Bool :=
  match step p n with
  | some s => s.producer == some prod && s.receiver == some recv
  | none => false

/-- Annex: the procedures have 12, 19, 6, 13, 3 and 3 steps, 56 in all, numbered 1 to n in each
    procedure and tagged with the procedure's number. -/
theorem step_counts :
    Procedure.all.map (fun p => (p.steps.length)) = [12, 19, 6, 13, 3, 3] ∧
      allSteps.length = 56 ∧
      Procedure.all.all (fun p =>
        p.steps.map (·.num) == List.range' 1 p.steps.length &&
          p.steps.all (·.proc == p.number)) = true := by decide

/-- Annex: only steps 2.3, 2.10, 2.11, 2.16 and 6.1 are optional. -/
theorem optional_steps :
    (allSteps.filter (·.optional)).map (fun s => (s.proc, s.num)) =
      [(2, 3), (2, 10), (2, 11), (2, 16), (6, 1)] := by decide

/-- Art. 8(1)(d): the permission administrator informs the metered data administrator (steps
    3.5 and 4.9), the eligible party (step 4.11) and the final customer (steps 3.4 and 4.13);
    the steps the Article cites carry exactly these flows. -/
theorem art8_1_d_steps :
    stepIs 3 5 .permissionAdministrator .meteredDataAdministrator = true ∧
      stepIs 4 9 .permissionAdministrator .meteredDataAdministrator = true ∧
      stepIs 4 11 .permissionAdministrator .eligibleParty = true ∧
      stepIs 3 4 .permissionAdministrator .finalCustomer = true ∧
      stepIs 4 13 .permissionAdministrator .finalCustomer = true := by decide

/-- Art. 8(1)(a): the permission administrator grants the permission by storing it (step 2.13,
    object I) and informs the final customer and the eligible party (steps 2.14, 2.15). -/
theorem art8_1_a_steps :
    stepIs 2 13 .permissionAdministrator .permissionAdministrator = true ∧
      (step 2 13).map (·.info) = some (some .I) ∧
      stepIs 2 14 .permissionAdministrator .finalCustomer = true ∧
      stepIs 2 15 .permissionAdministrator .eligibleParty = true := by decide

/-- Art. 5(1)(a) and (b): the metered data administrator is the one that transfers validated
    data, to the final customer (step 1.12, object E) and to the eligible party (step 2.19,
    object F); no other role ever sends objects E or F. -/
theorem art5_transfer_steps :
    stepIs 1 12 .meteredDataAdministrator .finalCustomer = true ∧
      stepIs 2 19 .meteredDataAdministrator .eligibleParty = true ∧
      (allSteps.filter (fun s => s.info == some .E || s.info == some .F)).all
        (·.producer == some .meteredDataAdministrator) = true := by decide

/-- Art. 6 and step 4.7: the metering point administrator reports the change of entitlement to
    the metered data administrator, who passes it on to the permission administrator (step 4.8);
    Art. 6 names the permission administrator as the first recipient. -/
theorem art6_and_step_4_7 :
    stepIs 4 7 .meteringPointAdministrator .meteredDataAdministrator = true ∧
      stepIs 4 8 .meteredDataAdministrator .permissionAdministrator = true ∧
      Role.permissionAdministrator ∈ art6Recipients false ∧
      Role.meteredDataAdministrator ∈ art6Recipients true ∧
      (allSteps.filter (·.producer == some .meteringPointAdministrator)).length = 1 := by
  decide

/-- Annex: only the data access provider, the permission administrator and the metered data
    administrator validate requests (object D). -/
theorem validators :
    (allSteps.filter (·.info == some .D)).all (fun s =>
      s.producer == some .dataAccessProvider || s.producer == some .permissionAdministrator ||
        s.producer == some .meteredDataAdministrator) = true := by decide

/-- Annex: the identity service provider only receives authentication information, in steps
    1.3, 2.5 and 4.3, and never produces information. -/
theorem identity_service_provider_steps :
    (allSteps.filter (·.receiver == some .identityServiceProvider)).map
        (fun s => (s.proc, s.num)) = [(1, 3), (2, 5), (4, 3)] ∧
      (allSteps.filter (·.producer == some .identityServiceProvider)).length = 0 := by decide

/-- Annex: the competent authority's only part is to let the final customer identify the
    responsible party (steps 1.1, 2.1, 4.1, 5.1); this is the information Art. 4(2) and (3)
    require Member States to make available. -/
theorem competent_authority_steps :
    (allSteps.filter (·.producer == some .competentAuthority)).map
        (fun s => (s.proc, s.num, s.receiver)) =
      [(1, 1, some .finalCustomer), (2, 1, some .finalCustomer), (4, 1, some .finalCustomer),
        (5, 1, some .finalCustomer)] := by decide

/-- Annex Table III.6, step 6.3: the cipher used to decrypt near real-time data is the one the
    meter operator provides in step 5.3 (object N). -/
theorem cipher_from_step_5_3 : stepIs 5 3 .meterOperator .finalCustomer = true ∧
    (step 5 3).map (·.info) = some (some .N) := by decide

/-! ### Procedure 4: explicit and implicit triggers -/

/-- Annex Table III.4: what starts a revocation. -/
inductive RevocationTrigger where
  /-- The final customer indicates the permission to revoke (step 4.6). -/
  | explicit
  /-- A change of metering point entitlement, for example a move-out (step 4.7). -/
  | implicit
  deriving DecidableEq, Repr

/-- Annex Table III.4: the steps run for each trigger. Steps 4.1 to 4.6 belong to the final
    customer's explicit request, steps 4.7 and 4.8 to the implicit path; 4.9 to 4.13 are
    common. -/
def revocationSteps : RevocationTrigger → List Nat
  | .explicit => [1, 2, 3, 4, 5, 6, 9, 10, 11, 12, 13]
  | .implicit => [7, 8, 9, 10, 11, 12, 13]

/-- Art. 8(1)(d) and Table III.4: whatever the trigger, steps 4.9, 4.11 and 4.13 (informing the
    metered data administrator, the eligible party and the final customer) and 4.10 (end of
    data sharing) are run. -/
theorem revocation_common_tail (tr : RevocationTrigger) :
    [9, 10, 11, 13].all (revocationSteps tr).contains = true := by cases tr <;> decide

/-- Table III.4: on the implicit path the final customer produces no information; the
    permission is revoked without any act of the customer. -/
theorem implicit_without_customer :
    (procedure4.filter (fun s => (revocationSteps .implicit).contains s.num)).all
      (·.producer != some .finalCustomer) = true := by decide

/-! ### National mappings (Art. 10(1)(a), Annex introduction) -/

/-- Art. 10(1)(a): a national mapping of a procedure, as groups of combined steps in the order
    in which they are carried out. -/
structure NationalMapping where
  /-- The procedure mapped. -/
  procedure : Procedure
  /-- Groups of step numbers; the steps of a group are combined; groups are in order. -/
  groups : List (List Nat)
  deriving DecidableEq, Repr

/-- Art. 10(1)(a) and Annex introduction: the mapping uses only steps of the procedure, each at
    most once, has no empty group, and keeps every step that is not optional. Steps may be
    combined and reordered. -/
def NationalMapping.valid (m : NationalMapping) : Bool :=
  let flat := m.groups.flatten
  let nums := m.procedure.steps.map (·.num)
  decide flat.Nodup && flat.all nums.contains && m.groups.all (!·.isEmpty) &&
    (m.procedure.steps.filter (!·.optional)).all (fun s => flat.contains s.num)

/-- The reference order of the Annex, each step on its own. -/
def referenceMapping (p : Procedure) : NationalMapping :=
  ⟨p, p.steps.map (fun s => [s.num])⟩

/-- Annex: the reference order itself is a valid national mapping for each procedure. -/
theorem reference_valid (p : Procedure) : (referenceMapping p).valid = true := by
  cases p <;> decide

/-- Annex: carrying out all steps of a procedure as one combined step is allowed. -/
theorem all_combined_valid (p : Procedure) :
    (NationalMapping.mk p [p.steps.map (·.num)]).valid = true := by
  cases p <;> decide

/-! ## Permissions (Art. 2(8), (9), (14), Art. 8, Annex Table IV objects G to L) -/

/-- Annex Table IV, object B: flow direction. -/
inductive Direction where
  /-- Production only. -/
  | production
  /-- Consumption only. -/
  | consumption
  /-- Combined. -/
  | combined
  deriving DecidableEq, Repr

/-- Annex Table IV, object B: metered data specification. -/
structure MeteredDataSpec where
  /-- Reading start timestamp. -/
  readingStart : Nat
  /-- Reading end timestamp. -/
  readingEnd : Nat
  /-- Flow direction. -/
  direction : Direction := .consumption
  deriving DecidableEq, Repr

/-- Annex Table IV, object H: basic permission information, as specified by the final customer
    (step 2.8). -/
structure PermissionRequest where
  /-- Final customer that gives the permission. -/
  finalCustomer : Nat
  /-- Eligible party for which the permission is given. -/
  eligibleParty : Nat
  /-- Metering point (object C, metering point identifier). -/
  meteringPoint : Nat
  /-- Metered data specification (objects B and C). -/
  spec : MeteredDataSpec
  /-- Purpose; "For non-personal data this is optional". -/
  purpose : Option String := none
  /-- The data are personal data (Regulation 2016/679). -/
  personalData : Bool := true
  /-- Transmission schedule for future data: periodicity, where applicable. -/
  transmissionSchedule : Option Nat := none
  /-- Permission maximum lifetime: after it the permission is expired. -/
  maxLifetime : Nat
  deriving DecidableEq, Repr

/-- Events that end a permission before its maximum lifetime. -/
inductive EndEvent where
  /-- Revocation by the final customer (Procedure 4, step 4.6). -/
  | revokedByCustomer
  /-- Termination of service by the eligible party (Procedure 3). -/
  | terminatedByEligibleParty
  /-- Invalidation after a change of metering point entitlement (Art. 6, steps 4.7, 4.8). -/
  | entitlementInvalidated
  deriving DecidableEq, Repr

/-- Annex Table IV, object I: an established permission. -/
structure Permission where
  /-- Unique permission identifier (step 2.13). -/
  id : Nat
  /-- Creation timestamp attached by the permission administrator (step 2.13). -/
  created : Nat
  /-- Basic permission information (object H). -/
  req : PermissionRequest
  /-- End event and the timestamp from which it takes effect (objects J, K, L). -/
  ended : Option (EndEvent × Nat) := none
  deriving DecidableEq, Repr

namespace Permission

/-- An end event has taken effect at `t`. -/
def endedBy (p : Permission) (t : Nat) : Bool :=
  match p.ended with
  | none => false
  | some (_, w) => decide (w ≤ t)

/-- Art. 2(9): the permission is active at `t`: created, not expired (object H, permission
    maximum lifetime) and not revoked. -/
def active (p : Permission) (t : Nat) : Bool :=
  decide (p.created ≤ t) && decide (t ≤ p.req.maxLifetime) && !p.endedBy t

/-- Annex Table IV, object K: reasons for the end of a permission. -/
inductive EndReason where
  /-- Fulfilment of purpose or termination by the eligible party (Procedure 3). -/
  | terminationByEligibleParty
  /-- Revocation by the final customer. -/
  | revocationByCustomer
  /-- Reach of the permission end timestamp (maximum lifetime). -/
  | endTimestampReached
  /-- Change of metering point entitlement (Art. 6, steps 4.7 and 4.8). -/
  | entitlementChange
  deriving DecidableEq, Repr

/-- Object K: reason recorded for an end event. -/
def EndReason.ofEvent : EndEvent → EndReason
  | .revokedByCustomer => .revocationByCustomer
  | .terminatedByEligibleParty => .terminationByEligibleParty
  | .entitlementInvalidated => .entitlementChange

/-- Object K: "If permission is not active anymore, the reason for why the permission
    administrator considers the permission has ended". An end event that took effect before
    expiry is the reason; otherwise expiry. -/
def endReason (p : Permission) (t : Nat) : Option EndReason :=
  match p.ended with
  | some (e, w) =>
      if w ≤ t ∧ w ≤ p.req.maxLifetime then some (EndReason.ofEvent e)
      else if p.req.maxLifetime < t then some .endTimestampReached else none
  | none => if p.req.maxLifetime < t then some .endTimestampReached else none

/-- Object K: once created, a permission has an end reason exactly when it is not active. -/
theorem active_iff_no_reason (p : Permission) (t : Nat) (h : p.created ≤ t) :
    p.active t = true ↔ p.endReason t = none := by
  unfold active endReason endedBy
  cases he : p.ended with
  | none => by_cases h2 : p.req.maxLifetime < t <;> simp [h, h2] <;> omega
  | some e =>
    obtain ⟨ev, w⟩ := e
    by_cases h1 : w ≤ t <;> by_cases h2 : p.req.maxLifetime < t <;>
      by_cases h3 : w ≤ p.req.maxLifetime <;> simp [h, h1, h2, h3] <;> omega

/-- Art. 2(9): activity is an interval: active at `t'` and created by `t ≤ t'` means active at
    `t`. -/
theorem active_of_later (p : Permission) {t t' : Nat} (hc : p.created ≤ t) (ht : t ≤ t')
    (h : p.active t' = true) : p.active t = true := by
  unfold active endedBy at *
  cases he : p.ended with
  | none => simp [he] at h ⊢; omega
  | some e =>
    obtain ⟨_, w⟩ := e
    simp [he] at h ⊢; omega

/-- A permission ends at `t` with event `e` if `cond` holds and it is active at `t`; otherwise
    it is unchanged. -/
def endIf (p : Permission) (cond : Bool) (e : EndEvent) (t : Nat) : Permission :=
  if cond && p.active t then { p with ended := some (e, t) } else p

/-- `endIf` keeps the identifier, the creation timestamp and the basic information. -/
theorem endIf_fields (p : Permission) (c : Bool) (e : EndEvent) (t : Nat) :
    (p.endIf c e t).id = p.id ∧ (p.endIf c e t).created = p.created ∧
      (p.endIf c e t).req = p.req := by
  unfold endIf; split <;> simp

/-- Once the end event applies, the permission is inactive from `t` on (step 4.10: "must not
    transfer data under the scope of the revoked permission anymore"). -/
theorem endIf_inactive (p : Permission) (e : EndEvent) {t t' : Nat} (hc : p.created ≤ t)
    (ht : t ≤ t') : (p.endIf true e t).active t' = false := by
  unfold endIf
  cases ha : p.active t with
  | true => simp [active, endedBy, ht]
  | false =>
    simp only [Bool.and_false, Bool.false_eq_true, ite_false]
    cases h' : p.active t' with
    | false => rfl
    | true => rw [active_of_later p hc ht h'] at ha; cases ha

/-- Art. 7(3) of Regulation 2016/679 applied to revocation: an end event does not change the
    activity of the permission before it takes effect. -/
theorem endIf_not_retroactive (p : Permission) (c : Bool) (e : EndEvent) {t t' : Nat}
    (ht : t' < t) : (p.endIf c e t).active t' = p.active t' := by
  unfold endIf
  split
  · rename_i h
    have ha : p.active t = true := by simp at h; exact h.2
    have : ¬ t ≤ t' := by omega
    unfold active endedBy at ha ⊢
    cases he : p.ended with
    | none => simp [this]
    | some e =>
      obtain ⟨_, w⟩ := e
      simp [he] at ha
      by_cases h1 : p.created ≤ t' <;> by_cases h2 : t' ≤ p.req.maxLifetime <;>
        simp [this, h1, h2] <;> omega
  · rfl

/-- Without the condition, `endIf` changes nothing. -/
theorem endIf_false (p : Permission) (e : EndEvent) (t : Nat) : p.endIf false e t = p := by
  simp [endIf]

/-- Link with Regulation 2016/679: the permission read as a consent given at creation and
    withdrawn when an end event takes effect. -/
def toConsent (p : Permission) : EuLaw.GDPR.LawfulBasis.Consent :=
  { givenAt := p.created, withdrawnAt := p.ended.map (·.2) }

/-- Art. 2(9) and Art. 7(3) of Regulation 2016/679: up to the permission maximum lifetime, a
    permission is active exactly when the corresponding consent is in effect. -/
theorem active_iff_consent (p : Permission) (t : Nat) (ht : t ≤ p.req.maxLifetime) :
    p.active t = p.toConsent.inEffect t := by
  unfold active endedBy toConsent EuLaw.GDPR.LawfulBasis.Consent.inEffect
  cases he : p.ended with
  | none => simp [ht]
  | some e =>
    obtain ⟨_, w⟩ := e
    by_cases h : w ≤ t <;> simp [ht, h] <;> omega

/-- Where they differ: a permission expires at its maximum lifetime, while a consent under
    Regulation 2016/679 stays in effect until withdrawn. -/
theorem expiry_unlike_consent :
    ∃ p : Permission, ∃ t, p.toConsent.inEffect t = true ∧ p.active t = false :=
  ⟨⟨1, 0, ⟨1, 2, 3, ⟨0, 10, .consumption⟩, none, true, none, 5⟩, none⟩, 6, by decide,
    by decide⟩

/-- Data of metering point `mp` for the interval from `a` to `b` fall within the permission. -/
def covers (p : Permission) (mp a b : Nat) : Bool :=
  p.req.meteringPoint == mp && decide (p.req.spec.readingStart ≤ a) &&
    decide (b ≤ p.req.spec.readingEnd)

end Permission

/-- Valid permission request (steps 2.9 to 2.11; see the assumptions). -/
def PermissionRequest.valid (r : PermissionRequest) (entitled : Bool) (t : Nat) : Bool :=
  entitled && decide (r.spec.readingStart ≤ r.spec.readingEnd) &&
    (!r.personalData || r.purpose.isSome) && decide (t ≤ r.maxLifetime)

/-- Art. 2(14): what a permission provision log entry records. -/
inductive LogKind where
  /-- The permission was granted. -/
  | granted
  /-- The permission was revoked. -/
  | revoked
  /-- The permission was terminated. -/
  | terminated
  deriving DecidableEq, Repr

/-- Art. 2(14): a permission provision log entry, timestamped, with a permission identifier and
    a party identifier. -/
structure LogEntry where
  /-- Timestamp. -/
  time : Nat
  /-- Permission identifier. -/
  permission : Nat
  /-- Party identifier. -/
  party : Nat
  /-- Granted, revoked or terminated. -/
  kind : LogKind
  deriving DecidableEq, Repr

/-- Art. 2(10), Art. 8(1): the register of the permission administrator, with the permission
    provision log of Art. 8(1)(e). -/
structure Register where
  /-- Permissions recorded, active and historical. -/
  perms : List Permission := []
  /-- Permission provision log. -/
  log : List LogEntry := []
  deriving DecidableEq, Repr

/-- Largest identifier in use. -/
def maxId : List Permission → Nat
  | [] => 0
  | p :: ps => max p.id (maxId ps)

/-- Every identifier in use is at most `maxId`. -/
theorem le_maxId : ∀ (ps : List Permission) (p : Permission), p ∈ ps → p.id ≤ maxId ps
  | [], _, h => by cases h
  | q :: qs, p, h => by
    simp only [maxId]
    cases List.mem_cons.mp h with
    | inl e => subst e; omega
    | inr hm => have := le_maxId qs p hm; omega

namespace Register

/-- Art. 8(1)(a), steps 2.9 to 2.13: grant a permission at `t` if the request is valid; the
    permission administrator stores it with a fresh identifier and the creation timestamp and
    logs the grant (Art. 2(14)). Returns the new register and the identifier. -/
def grant (r : Register) (q : PermissionRequest) (entitled : Bool) (t : Nat) :
    Option (Register × Nat) :=
  if q.valid entitled t then
    let id := maxId r.perms + 1
    some ({ perms := r.perms ++ [{ id := id, created := t, req := q }],
            log := r.log ++ [⟨t, id, q.finalCustomer, .granted⟩] }, id)
  else none

/-- Art. 8(1)(a), Procedure 4: the final customer `fc` revokes permission `pid` at `t`. Only
    an active permission given by that customer is affected (Table III precondition "Active
    permission is available"; step 4.5 lists the permissions "he has previously given"). -/
def revoke (r : Register) (fc pid t : Nat) : Register :=
  let c := fun (p : Permission) => p.id == pid && p.req.finalCustomer == fc
  { perms := r.perms.map (fun p => p.endIf (c p) .revokedByCustomer t),
    log := r.log ++
      (if r.perms.any (fun p => c p && p.active t) then [⟨t, pid, fc, .revoked⟩] else []) }

/-- Procedure 3: the eligible party `ep` terminates the service under permission `pid` at `t`
    (steps 3.1 to 3.3). -/
def terminate (r : Register) (ep pid t : Nat) : Register :=
  let c := fun (p : Permission) => p.id == pid && p.req.eligibleParty == ep
  { perms := r.perms.map (fun p => p.endIf (c p) .terminatedByEligibleParty t),
    log := r.log ++
      (if r.perms.any (fun p => c p && p.active t) then [⟨t, pid, ep, .terminated⟩] else []) }

/-- Art. 6, Art. 8(1)(c), steps 4.7 and 4.8: after a change of entitlement to metering point
    `mp`, "all permissions for the metering point" are revoked at `t`, each logged. -/
def invalidate (r : Register) (mp t : Nat) : Register :=
  let c := fun (p : Permission) => p.req.meteringPoint == mp
  { perms := r.perms.map (fun p => p.endIf (c p) .entitlementInvalidated t),
    log := r.log ++ (r.perms.filter (fun p => c p && p.active t)).map
      (fun p => ⟨t, p.id, p.req.finalCustomer, .revoked⟩) }

/-- Art. 8(1)(b), step 4.5: overview of the customer's active and historical permissions. -/
def overview (r : Register) (fc t : Nat) : List Permission × List Permission :=
  let mine := r.perms.filter (·.req.finalCustomer == fc)
  (mine.filter (·.active t), mine.filter (!·.active t))

end Register

/-- Splitting a list by a test keeps all its elements. -/
theorem length_filter_split {α : Type} (f : α → Bool) :
    ∀ l : List α, (l.filter f).length + (l.filter (fun x => !f x)).length = l.length
  | [] => rfl
  | x :: xs => by
    have := length_filter_split f xs
    cases h : f x <;> simp [h] <;> omega

/-- Art. 8(1)(b): the overview lists every permission of the customer once, as active or as
    historical. -/
theorem overview_partition (r : Register) (fc t : Nat) :
    (r.overview fc t).1.length + (r.overview fc t).2.length =
      (r.perms.filter (·.req.finalCustomer == fc)).length :=
  length_filter_split _ _

/-- Step 2.13: a granted permission gets an identifier used by no permission in the register. -/
theorem grant_fresh (r r' : Register) (q : PermissionRequest) (e : Bool) (t id : Nat)
    (h : r.grant q e t = some (r', id)) : ∀ p ∈ r.perms, p.id ≠ id := by
  unfold Register.grant at h
  split at h
  · cases h; intro p hp; have := le_maxId _ p hp; omega
  · cases h

/-- Steps 2.13 to 2.15: a granted permission is active at its creation and its grant is logged
    (Art. 2(14)). -/
theorem grant_active_logged (r r' : Register) (q : PermissionRequest) (e : Bool) (t id : Nat)
    (h : r.grant q e t = some (r', id)) :
    (∃ p ∈ r'.perms, p.id = id ∧ p.active t = true) ∧
      r'.log = r.log ++ [⟨t, id, q.finalCustomer, .granted⟩] := by
  unfold Register.grant at h
  split at h
  · rename_i hv
    cases h
    refine ⟨⟨_, List.mem_append_right _ (List.mem_singleton_self _), rfl, ?_⟩, rfl⟩
    simp [PermissionRequest.valid] at hv
    simp [Permission.active, Permission.endedBy, hv]
  · cases h

/-- Object H: a request for personal data without a purpose is refused. -/
theorem grant_needs_purpose (r : Register) (q : PermissionRequest) (e : Bool) (t : Nat)
    (hp : q.personalData = true) (hn : q.purpose = none) : r.grant q e t = none := by
  simp [Register.grant, PermissionRequest.valid, hp, hn]

/-- Procedure 4, step 4.10: after revocation at `t`, the revoked permission is inactive at every
    later time (for permissions created by `t`). -/
theorem revoke_ends (r : Register) (fc pid t t' : Nat) (ht : t ≤ t') :
    ∀ q ∈ (r.revoke fc pid t).perms, q.id = pid → q.req.finalCustomer = fc →
      q.created ≤ t → q.active t' = false := by
  intro q hq hid hfc hc
  simp only [Register.revoke, List.mem_map] at hq
  obtain ⟨p, _, rfl⟩ := hq
  obtain ⟨h1, h2, h3⟩ := Permission.endIf_fields p
    (p.id == pid && p.req.finalCustomer == fc) .revokedByCustomer t
  rw [h1] at hid; rw [h3] at hfc; rw [h2] at hc
  simp only [hid, hfc, beq_self_eq_true, Bool.and_self]
  exact Permission.endIf_inactive p _ hc ht

/-- Procedure 4: a final customer cannot revoke a permission given by another customer. -/
theorem revoke_other_customer (p : Permission) (fc pid t : Nat) (h : p.req.finalCustomer ≠ fc) :
    p.endIf (p.id == pid && p.req.finalCustomer == fc) .revokedByCustomer t = p := by
  have : (p.req.finalCustomer == fc) = false := by simp [h]
  rw [this, Bool.and_false, Permission.endIf_false]

/-- Revocation is not retroactive: every permission keeps its activity before `t`. -/
theorem revoke_not_retroactive (r : Register) (fc pid t t' : Nat) (ht : t' < t) :
    (r.revoke fc pid t).perms.map (·.active t') = r.perms.map (·.active t') := by
  simp only [Register.revoke, List.map_map]
  apply List.map_congr_left
  intro p _
  exact Permission.endIf_not_retroactive p _ _ ht

/-- Procedure 3, step 3.6: after termination by the eligible party at `t`, the permission is
    inactive at every later time. -/
theorem terminate_ends (r : Register) (ep pid t t' : Nat) (ht : t ≤ t') :
    ∀ q ∈ (r.terminate ep pid t).perms, q.id = pid → q.req.eligibleParty = ep →
      q.created ≤ t → q.active t' = false := by
  intro q hq hid hep hc
  simp only [Register.terminate, List.mem_map] at hq
  obtain ⟨p, _, rfl⟩ := hq
  obtain ⟨h1, h2, h3⟩ := Permission.endIf_fields p
    (p.id == pid && p.req.eligibleParty == ep) .terminatedByEligibleParty t
  rw [h1] at hid; rw [h3] at hep; rw [h2] at hc
  simp only [hid, hep, beq_self_eq_true, Bool.and_self]
  exact Permission.endIf_inactive p _ hc ht

/-- Art. 6, steps 4.7 and 4.8: after a change of entitlement, no permission for the metering
    point is active any more. -/
theorem invalidate_ends (r : Register) (mp t t' : Nat) (ht : t ≤ t') :
    ∀ q ∈ (r.invalidate mp t).perms, q.req.meteringPoint = mp → q.created ≤ t →
      q.active t' = false := by
  intro q hq hmp hc
  simp only [Register.invalidate, List.mem_map] at hq
  obtain ⟨p, _, rfl⟩ := hq
  obtain ⟨_, h2, h3⟩ := Permission.endIf_fields p (p.req.meteringPoint == mp)
    .entitlementInvalidated t
  rw [h3] at hmp; rw [h2] at hc
  simp only [hmp, beq_self_eq_true]
  exact Permission.endIf_inactive p _ hc ht

/-- Art. 6: permissions for other metering points are untouched by an invalidation. -/
theorem invalidate_other (p : Permission) (mp t : Nat) (h : p.req.meteringPoint ≠ mp) :
    p.endIf (p.req.meteringPoint == mp) .entitlementInvalidated t = p := by
  have : (p.req.meteringPoint == mp) = false := by simp [h]
  rw [this, Permission.endIf_false]

/-- Art. 8(1)(e): the permission provision log only grows. -/
theorem log_grows (r : Register) (a b t : Nat) :
    r.log <+: (r.revoke a b t).log ∧ r.log <+: (r.terminate a b t).log ∧
      r.log <+: (r.invalidate a t).log :=
  ⟨List.prefix_append _ _, List.prefix_append _ _, List.prefix_append _ _⟩

/-! ## Transfers to eligible parties (Art. 5(1)(d), Annex Procedure 2) -/

/-- Art. 5(1)(d): the metered data administrator may transfer data of metering point `mp` for the
    interval from `a` to `b` to eligible party `ep` at `t` if an active permission of `ep`
    covers them, or if there is another legal basis (`otherBasis`). -/
def mayTransfer (perms : List Permission) (ep mp a b t : Nat) (otherBasis : Bool) : Bool :=
  perms.any (fun p => p.req.eligibleParty == ep && p.covers mp a b && p.active t) || otherBasis

/-- Art. 5(1)(d) with Regulation 2016/679: for personal data, the other legal basis is a lawful
    processing under Arts. 6 and 9 of that Regulation. -/
def mayTransferPersonal (perms : List Permission) (ep mp a b t : Nat)
    (proc : EuLaw.GDPR.LawfulBasis.Processing) : Bool :=
  mayTransfer perms ep mp a b t (EuLaw.GDPR.LawfulBasis.lawful proc)

/-- Art. 5(1)(d): without an active covering permission and without another basis, no transfer. -/
theorem no_basis_no_transfer (perms : List Permission) (ep mp a b t : Nat)
    (h : ∀ p ∈ perms, p.req.eligibleParty = ep → p.covers mp a b = true →
      p.active t = false) :
    mayTransfer perms ep mp a b t false = false := by
  simp only [mayTransfer, Bool.or_false]
  cases hany : perms.any _ with
  | false => rfl
  | true =>
    obtain ⟨p, hp, hc⟩ := List.any_eq_true.mp hany
    simp only [Bool.and_eq_true, beq_iff_eq] at hc
    rw [h p hp hc.1.1 hc.1.2] at hc
    cases hc.2

/-- Art. 5(1)(d): a revocation does not stop a transfer that rests on a legal obligation of the
    eligible party (Art. 6(1)(c) of Regulation 2016/679), for example a DSO's own tasks. -/
theorem legal_obligation_survives (perms : List Permission) (ep mp a b t : Nat)
    (proc : EuLaw.GDPR.LawfulBasis.Processing)
    (hc : proc.grounds.contains .c_legalObligation = true) (hs : proc.specialCategory = false) :
    mayTransferPersonal perms ep mp a b t proc = true := by
  have hm : EuLaw.GDPR.LawfulBasis.Basis.c_legalObligation ∈ proc.grounds := by
    simpa using hc
  have : EuLaw.GDPR.LawfulBasis.lawful proc = true := by
    simp [EuLaw.GDPR.LawfulBasis.lawful, EuLaw.GDPR.LawfulBasis.Basis.all, List.any,
      EuLaw.GDPR.LawfulBasis.basisHolds, hm, hs]
  simp [mayTransferPersonal, mayTransfer, this]

/-- Annex step 2.17: already available data are transferred up to the requested reading end
    point, or the current timestamp where that end point lies in the future. -/
def alreadyAvailableEnd (s : MeteredDataSpec) (now : Nat) : Nat := min s.readingEnd now

/-- Annex step 2.18: some data covered by the permission become available only in the future,
    to be sent following the transmission schedule. -/
def hasFutureData (s : MeteredDataSpec) (now : Nat) : Bool := decide (now < s.readingEnd)

/-- Steps 2.17 and 2.18: the already available part ends no later than the reading end and the
    current timestamp, and it reaches the reading end exactly when there are no future data. -/
theorem split_available_future (s : MeteredDataSpec) (now : Nat) :
    alreadyAvailableEnd s now ≤ s.readingEnd ∧ alreadyAvailableEnd s now ≤ now ∧
      (alreadyAvailableEnd s now = s.readingEnd ↔ hasFutureData s now = false) := by
  simp only [alreadyAvailableEnd, hasFutureData, decide_eq_false_iff_not]
  refine ⟨Nat.min_le_left _ _, Nat.min_le_right _ _, ?_⟩
  constructor <;> intro h <;> omega

/-! ## Near real-time data (Art. 9, Annex Procedures 5 and 6, Table I row I7) -/

/-- Annex Table I, I7: voltage level for which a meter model is used. -/
inductive VoltageLevel where
  /-- Low voltage. -/
  | low
  /-- Medium voltage. -/
  | medium
  /-- High voltage. -/
  | high
  deriving DecidableEq, Repr

/-- Annex Table I, I7: basic class of interface (CEN/CENELEC/ETSI TR 50572:2011). -/
inductive InterfaceClass where
  /-- H1 interface. -/
  | h1
  /-- H2 interface. -/
  | h2
  /-- H3 interface. -/
  | h3
  /-- Remote access. -/
  | remote
  /-- Another standardised interface, specified in detail. -/
  | otherSpecified
  deriving DecidableEq, Repr

/-- Annex Table I, I7: for low voltage the answer follows the H1, H2, H3, remote access
    classification; for medium and high voltage the interface is specified in detail. -/
def interfaceClassAllowed : VoltageLevel → InterfaceClass → Bool
  | .low, .otherSpecified => false
  | _, _ => true

/-- Annex Table I, I7: cut-off date for smart meters whose interface must be mapped. -/
def i7CutOff : Date := ⟨2019, 7, 4⟩

/-- Annex Table I, I7: a mapping is required for meters deployed after 4 July 2019. -/
def i7MappingRequired (deployed : Date) : Bool := decide (i7CutOff < deployed)

/-- Table I, I7: the cut-off is the entry into force of Directive 2019/944 (OJ L 158,
    14.6.2019, twentieth day following publication), the same date as the entry into force
    recorded in `EuLaw.Energy.Electricity` for the acts of that Official Journal and the
    2019 cut-off of Art. 22(4) of Regulation 2019/943. -/
theorem i7_cutoff_is_directive_entry_into_force :
    i7CutOff = entryIntoForce ⟨2019, 6, 14⟩ none ∧
      i7CutOff = EuLaw.Energy.Electricity.art24EntryIntoForce ∧
      i7CutOff = EuLaw.Energy.Electricity.cutOff := by decide

/-- Annex Table IV, object N: confirmation of data flow activation (step 5.3). -/
structure Confirmation where
  /-- Physical connectivity information. -/
  physicalConnectivity : Bool
  /-- Cipher provided. -/
  cipher : Bool
  /-- Credentials provided. -/
  credentials : Bool
  deriving DecidableEq, Repr

/-- Object N: the cipher is "Mandatory, if a cipher is needed", the credentials "Mandatory, if
    credentials are needed". -/
def Confirmation.complete (n : Confirmation) (cipherNeeded credentialsNeeded : Bool) : Bool :=
  n.physicalConnectivity && (!cipherNeeded || n.cipher) && (!credentialsNeeded || n.credentials)

/-- Steps 5.3 and 6.3: with a complete confirmation, the near real-time system can decrypt the
    data whenever a cipher is needed. -/
theorem complete_gives_cipher (n : Confirmation) (cr : Bool)
    (h : n.complete true cr = true) : n.cipher = true := by
  simp [Confirmation.complete] at h
  exact h.1.2

/-! ## National market information (Art. 4, Annex Table I) -/

/-- Art. 4(2) and (3), Annex Table I rows I3 to I6: the parties acting in the national market. -/
structure MarketInfo where
  /-- Metered data administrators (I3). -/
  meteredDataAdministrators : List Nat
  /-- Metering point administrators (I4). -/
  meteringPointAdministrators : List Nat
  /-- Data access providers with the metering points they serve (I5). -/
  dataAccessProviders : List (Nat × List Nat)
  /-- Permission administrators with the metered data administrators they act for (I6). -/
  permissionAdministrators : List (Nat × List Nat)
  deriving DecidableEq, Repr

/-- Art. 4(3) and Table I: the four roles are identified, and (I5) "at least one actor must be
    mapped per each metering point". -/
def MarketInfo.complete (m : MarketInfo) (meteringPoints : List Nat) : Bool :=
  !m.meteredDataAdministrators.isEmpty && !m.meteringPointAdministrators.isEmpty &&
    !m.dataAccessProviders.isEmpty && !m.permissionAdministrators.isEmpty &&
    meteringPoints.all (fun mp => m.dataAccessProviders.any (·.2.contains mp))

/-! ## Dates (Arts. 3, 10, 13, 14) -/

/-- Art. 14: publication in the Official Journal, OJ L 154, 15.6.2023. -/
def publication : Date := ⟨2023, 6, 15⟩

/-- Art. 14, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := entryIntoForce publication none

/-- Art. 13: Commission guidance on the reporting of national practices, no later than
    5 July 2024. -/
def guidanceDeadline : Date := ⟨2024, 7, 5⟩

/-- Art. 14, second paragraph: Art. 3 applies from 5 January 2025. -/
def art3Application : Date := ⟨2025, 1, 5⟩

/-- Art. 10(4): national reporting to the Commission no later than 5 July 2025. -/
def reportingDeadline : Date := ⟨2025, 7, 5⟩

/-- Art. 10(5): transition to a new national data management system before 5 January 2025. -/
def transitionCutOff : Date := ⟨2025, 1, 5⟩

/-- Art. 10(5): the new system covers over 90 % of final customers by 5 July 2026. -/
def coverageDate : Date := ⟨2026, 7, 5⟩

/-- Art. 10(5): the coverage threshold, 90 % in basis points (strictly exceeded). -/
def coverageThresholdBp : Nat := 9000

/-- Art. 3 and Art. 14, second paragraph: electricity undertakings in the retail market apply
    the reference model from 5 January 2025. -/
def art3Binding (retailUndertaking : Bool) (d : Date) : Bool :=
  retailUndertaking && decide (art3Application ≤ d)

/-- Art. 10(4): the report is in time. -/
def reportingInTime (d : Date) : Bool := decide (d ≤ reportingDeadline)

/-- Art. 10(5): the reporting may be limited to the new arrangements. -/
def reportingMayBeLimited (transition : Option Date) (projectedCoverageBp : Nat) : Bool :=
  match transition with
  | none => false
  | some d => decide (d < transitionCutOff) && decide (coverageThresholdBp < projectedCoverageBp)

/-- Art. 14: entry into force on 5 July 2023. -/
theorem entryIntoForce_eq : entryIntoForceDate = ⟨2023, 7, 5⟩ := by decide

/-- Arts. 13, 14 and 10(4), (5): the dates are 12, 18, 24 and 36 months after entry into
    force. -/
theorem dates_from_entry_into_force :
    guidanceDeadline = entryIntoForceDate.addMonths 12 ∧
      art3Application = entryIntoForceDate.addMonths 18 ∧
      reportingDeadline = entryIntoForceDate.addMonths 24 ∧
      coverageDate = entryIntoForceDate.addMonths 36 := by
  rw [entryIntoForce_eq]
  exact ⟨by decide, by decide, by decide, by decide⟩

/-- Arts. 10, 13 and 14: guidance comes before application, application before reporting and
    reporting before the coverage date; the Art. 10(5) transition cut-off is the date from which
    Art. 3 applies, and reporting is due six months after it. -/
theorem dates_in_order :
    entryIntoForceDate < guidanceDeadline ∧ guidanceDeadline < art3Application ∧
      art3Application < reportingDeadline ∧ reportingDeadline < coverageDate ∧
      transitionCutOff = art3Application ∧
      reportingDeadline = art3Application.addMonths 6 := by decide

/-- Art. 10(5): a system put in place on the day Art. 3 starts to apply is too late for the
    limited reporting, whatever its coverage. -/
theorem transition_on_application_day_too_late (bp : Nat) :
    reportingMayBeLimited (some art3Application) bp = false := by
  have : ¬ art3Application < transitionCutOff := by decide
  simp [reportingMayBeLimited, this]

/-- Art. 10(5): the limited reporting is monotone in the projected coverage. -/
theorem limited_mono (d : Option Date) {a b : Nat} (hab : a ≤ b)
    (h : reportingMayBeLimited d a = true) : reportingMayBeLimited d b = true := by
  cases d with
  | none => cases h
  | some d =>
    simp [reportingMayBeLimited] at h ⊢
    exact ⟨h.1, by omega⟩

/-- Art. 3: before 5 January 2025 no undertaking is bound to apply the reference model. -/
theorem art3_not_before (u : Bool) (d : Date) (h : d < art3Application) :
    art3Binding u d = false := by
  simp only [art3Binding, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  intro h'
  exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)

/-! ## Data transparency tasks (Art. 12(1)) -/

/-- Art. 12(1): main tasks of the ENTSO for Electricity and EU DSO entity cooperation. -/
inductive TransparencyTask where
  /-- (a) developing guidance for the reporting of national practices (Art. 13). -/
  | guidance
  /-- (b) collecting the reports of national practices (Art. 10). -/
  | collection
  /-- (c) publishing the reports in a publicly available repository, kept up to date. -/
  | publication
  deriving DecidableEq, Repr

/-- Art. 12(1), with Arts. 13 and 10(4): the date by which each task can first be done. -/
def TransparencyTask.due : TransparencyTask → Date
  | .guidance => guidanceDeadline
  | .collection | .publication => reportingDeadline

/-- Art. 12(1): the guidance task (a) falls due a year before the collection task (b). -/
theorem guidance_before_collection :
    TransparencyTask.collection.due = TransparencyTask.guidance.due.addMonths 12 := by decide

end EuLaw.Energy.MeteringDataAccess
