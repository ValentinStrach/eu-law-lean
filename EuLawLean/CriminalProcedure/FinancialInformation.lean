import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Security.Europol
import EuLawLean.Finance.AMLD
import EuLawLean.CriminalProcedure.PresumptionOfInnocence

/-!
# Directive (EU) 2019/1153: use of financial and other information in criminal matters

Source: Directive (EU) 2019/1153 of the European Parliament and of the Council of 20 June 2019
laying down rules facilitating the use of financial and other information for the prevention,
detection, investigation or prosecution of certain criminal offences, and repealing Council
Decision 2000/642/JHA, OJ L 186, 11.7.2019, p. 122, ELI
<http://data.europa.eu/eli/dir/2019/1153/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32019L1153>, original text with its recitals, and
the consolidated version `02019L1153-20240709`).

## Version used and amendments checked

The consolidated version `02019L1153-20240709` incorporates the only amending act recorded by
CELLAR, Directive (EU) 2024/1654 of 31 May 2024 (OJ L, 2024/1654, 19.6.2024, ELI
<http://data.europa.eu/eli/dir/2024/1654/oj>), whose text was read on CELLAR in this run. Its
Art. 1 has nine points: (1) Art. 1 (subject matter, new point (c) and paragraph 2(e)), (2) Art. 2
(point 7 replaced, points 7a to 7d inserted), (3) the title of Chapter II, (4) Art. 4(1a) and (1b)
(access to other Member States' registries through the BARIS), (5) Art. 5(1) and (3), (6) the
first sentence of Art. 6(1), (7) the new Art. 6a (format of transaction records), (8) Art. 12(4)
(Europol in joint analyses) and (9) Art. 22(3). Its Art. 2(1): transposition by 10 July 2027, and
by 10 July 2029 for points (4) and (5). Its Art. 3: entry into force on the twentieth day after
publication on 19 June 2024, that is 9 July 2024, the date of the consolidated version. On
11 December 2026 both transposition periods are running: the obligations of the Member States
are those of the 2019 wording, and each amended provision becomes binding on its own date
(`version`). The 2019 wording of the amended provisions differs only by the missing references
to Art. 4(1a) (Arts. 5 and 6) and by the definition of bank account information (Art. 2(7)).

Denmark is not bound (Protocol No 22, recital of the 2019 Directive and recital 15 of Directive
2024/1654). Ireland (and the United Kingdom, then a Member State) notified its wish to take part
in the 2019 Directive, and Ireland also in Directive 2024/1654 (recital 14), so Ireland is bound.
The `State` type of `PresumptionOfInnocence` is reused with a different `bound` function.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: subject matter (points (a) to (c)) and the without-prejudice clauses of paragraph 2,
  among them Directive 2015/849, Regulation 2016/794 and national procedures for transaction
  records, including their time limits (2(e)).
* Art. 2: definitions; (7) bank account information, in the 2019 wording the four items (i) to
  (iv) contained in the centralised registries, in the 2024 wording the information of Art. 16(3)
  of Directive (EU) 2024/1640 (not modelled); (7a) transaction records: operations during a
  defined period through a payment account or an IBAN account, or transfers of crypto-assets;
  (12) serious criminal offences: the forms of crime listed in Annex I to Regulation 2016/794.
* Art. 3: designation of the authorities that may search the registry, including at least the
  Asset Recovery Offices (3(1)), of those that may request information from the FIU (3(2)),
  notification to the Commission by 2 December 2021 (3(3)).
* Art. 4: direct and immediate access and search when necessary for a serious criminal offence
  (4(1)); access through the BARIS to other Member States' registries, which a Member State may
  limit to justified reasons to believe that relevant information exists there (4(1a), from
  10 July 2029); the additional information of Art. 32a(4) of Directive 2015/849 is never
  searchable (4(2)).
* Art. 5(1): case-by-case access by specifically designated and authorised staff.
* Art. 6: logs with points (a) to (f) (6(1)), checked by the data protection officers (6(2)), used
  only for data protection monitoring and data security, erased five years after their creation
  unless required for ongoing monitoring procedures (6(3)).
* Art. 6a: financial and credit institutions, including crypto-asset service providers, follow the
  format laid down by Commission implementing acts adopted under the examination procedure
  (Art. 22(3)).
* Art. 7: the FIU replies "in a timely manner" to reasoned requests of the designated authorities
  for serious criminal offences (7(1)); refusal grounds (7(2)), explained refusals and prior
  consent of the FIU for further use (7(3)); the FIU decides on dissemination (7(4)).
* Art. 8: designated authorities reply "in a timely manner" to the FIU's requests for law
  enforcement information for money laundering, associated predicate offences and terrorist
  financing.
* Art. 9: exchanges between FIUs of different Member States "in exceptional and urgent cases"
  related to terrorism or organised crime associated with terrorism, which FIUs "endeavour to
  exchange ... promptly", subject to operational limitations.
* Art. 10: exchanges between designated authorities of different Member States of information
  obtained from their own FIU, upon request, case by case, for money laundering, associated
  predicate offences and terrorist financing; purpose limitation and prior consent of the FIU for
  onward dissemination (10(1)); dedicated secure electronic communications (10(2)).
* Arts. 11 to 13: replies to duly justified Europol requests through the Europol national unit or,
  if the Member State allows it, by direct contact (11, 12(1)); explained failures (12(3)); FIUs
  may invite Europol to a joint analysis with the agreement of all participating FIUs (12(4));
  SIENA or, where applicable, FIU.Net (13(1)); exchanges under Art. 12 "in a timely manner", with
  Europol requests treated as if they came from another FIU (13(2)).
* Art. 14(1): processing at Europol only by specifically designated and authorised staff.
* Art. 16: sensitive data only with appropriate safeguards and by specifically trained and
  authorised staff, under the guidance of the data protection officer.
* Art. 17: records of requests with points (a) to (d), kept for five years after creation.
* Art. 19: statistics, points (a) to (d) of 19(3), transmitted annually (19(4)); monitoring
  programme by 1 February 2020 (19(2)).
* Art. 20(3): the Commission may inform a Member State within two months of the notification of
  its intention to negotiate an agreement with an EEA third country on Chapter II matters;
  authorisation by implementing acts under the advisory procedure.
* Art. 21: reports by 2 August 2024 and every three years thereafter (21(1)); reports and
  assessments by 2 August 2024 (21(3), (4)); evaluation no sooner than 2 August 2027 (21(5)).
* Art. 22: committee; 22(2) Art. 4 (advisory) and 22(3) Art. 5 (examination) of Regulation
  182/2011.
* Arts. 23 to 26: transposition by 1 August 2021; Decision 2000/642/JHA repealed with effect from
  1 August 2021; entry into force on the twentieth day after publication on 11 July 2019, that is
  31 July 2019.

No provision of the Directive sets a numeric time limit for replying: the standards are "in a
timely manner" (Arts. 7(1), 8, 13(2)) and, in exceptional and urgent cases between FIUs,
"promptly" as an endeavour (Art. 9(2)); Art. 1(2)(e) leaves national time limits for
transaction records untouched. The phrase "without delay" does not occur in the operative text.
No judgment of the Court of Justice is linked to the Directive by CELLAR; none is cited.

## Assumptions

* An amended provision binds the Member States from the transposition deadline of the amending
  point (Art. 2(1) of Directive 2024/1654); earlier national implementation is possible and not
  modelled. `powerRequired` is the power the Directive requires, not a prohibition of wider
  national powers.
* Art. 2(12) refers to Annex I of Regulation 2016/794 as amended (dynamic reference); the list is
  reused from `EuLaw.Security.Europol`, with its 31 forms. Unlike Europol's own objectives
  (Art. 3(1) of that Regulation), no cross-border element is required.
* Art. 7: within the scope of Art. 7(1), the FIU may decline only on the grounds of Art. 7(2)
  and must explain the refusal (Art. 7(3)); Art. 7(4) is read as keeping the decision with the
  FIU within those limits. Art. 7(5) (compatible processing under Directive 2016/680) is read as
  not dispensing with the FIU's consent required by Art. 7(3) for uses beyond those approved.
* Art. 6a applies only once the implementing acts are adopted (an input; they were not checked).
* Art. 13(1): whether FIU.Net is "applicable" is an input.
* Art. 17: "kept for a period of five years after their creation" is read as the retention period,
  without the ongoing-procedure exception of Art. 6(3).
* Qualitative standards (necessity, high integrity, appropriate safeguards, secure
  communications) are Boolean inputs.

Arts. 1(2), 5(2), (3), 6(4), 14(2), 15, 16, 18 and the without-prejudice clauses are completed
in the last section. Not modelled: the content of Art. 16(3) of Directive 2024/1640 (only the
reference of Art. 2(7)), the comitology votes (see `EuLaw.Institutions.Comitology`).
-/

namespace EuLaw.CriminalProcedure.FinancialInformation

open EuLaw.Time
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.Security.Europol (CrimeForm annexI)

/-! ## Dates (Arts. 3(3), 19(2), 21, 23 to 25) -/

/-- Art. 25: publication in OJ L 186 of 11 July 2019. -/
def publication : Date := ⟨2019, 7, 11⟩

/-- Art. 25: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 25: the Directive entered into force on 31 July 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 7, 31⟩ := by decide

/-- Art. 23, first paragraph: transposition by 1 August 2021. -/
def transpositionDeadline : Date := ⟨2021, 8, 1⟩

/-- Art. 24: Decision 2000/642/JHA is repealed with effect from 1 August 2021. -/
def repealOfDecision2000_642 : Date := ⟨2021, 8, 1⟩

/-- Art. 3(3): notification of the designated competent authorities by 2 December 2021. -/
def designationNotificationDeadline : Date := ⟨2021, 12, 2⟩

/-- Art. 19(2): the Commission's monitoring programme by 1 February 2020. -/
def monitoringProgrammeDue : Date := ⟨2020, 2, 1⟩

/-- Art. 21(1): implementation report by 2 August 2024 and every three years thereafter
    (`n = 0` is the first report). -/
def implementationReportDue (n : Nat) : Date := ⟨2024 + 3 * n, 8, 2⟩

/-- Art. 21(3) and (4): report on extending the definition of financial information and
    assessment of extending FIU-to-FIU exchanges, both by 2 August 2024. -/
def extensionReportsDue : Date := ⟨2024, 8, 2⟩

/-- Art. 21(5): the evaluation is carried out no sooner than 2 August 2027. -/
def evaluationEarliest : Date := ⟨2027, 8, 2⟩

/-- Art. 21(5): whether the evaluation may be carried out on day `d`. -/
def evaluationAllowed (d : Date) : Bool := decide (evaluationEarliest ≤ d)

/-- Arts. 23 and 25: entry into force precedes the transposition deadline. -/
theorem entryIntoForce_before_transposition : entryIntoForce < transpositionDeadline := by
  decide

/-- Arts. 23 and 24: the repeal of Decision 2000/642/JHA coincides with the transposition
    deadline. -/
theorem repeal_eq_transposition : repealOfDecision2000_642 = transpositionDeadline := rfl

/-- Arts. 3(3) and 23: the designations are notified after the transposition deadline. -/
theorem notification_after_transposition :
    transpositionDeadline < designationNotificationDeadline := by decide

/-- Art. 21(1): the implementation reports are three years apart. -/
theorem implementationReport_step (n : Nat) :
    (implementationReportDue (n + 1)).year = (implementationReportDue n).year + 3 := by
  simp only [implementationReportDue]
  omega

/-- Art. 21(1) and (5): the earliest date of the evaluation is the date of the second
    implementation report. -/
theorem evaluation_with_second_report : implementationReportDue 1 = evaluationEarliest := rfl

/-! ## Directive (EU) 2024/1654 and the version in force -/

/-- Directive 2024/1654, Art. 3: publication in the OJ on 19 June 2024. -/
def amendmentPublication : Date := ⟨2024, 6, 19⟩

/-- Directive 2024/1654, Art. 3: entry into force on the twentieth day following publication. -/
def amendmentInForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce amendmentPublication none

/-- Directive 2024/1654, Art. 3: in force on 9 July 2024, the date of the consolidated version. -/
theorem amendmentInForce_eq : amendmentInForce = ⟨2024, 7, 9⟩ := by decide

/-- Directive 2024/1654, Art. 1: its nine amending points, by the provision of Directive 2019/1153
    they change. -/
inductive AmendingPoint where
  /-- Point (1): Art. 1, new point (c) of paragraph 1 and point (e) of paragraph 2. -/
  | subjectMatter
  /-- Point (2): Art. 2, point (7) replaced, points (7a) to (7d) inserted. -/
  | definitions
  /-- Point (3): the title of Chapter II. -/
  | chapterIITitle
  /-- Point (4): Art. 4(1a) and (1b), access through the BARIS. -/
  | barisAccess
  /-- Point (5): Art. 5(1) and (3), conditions extended to Art. 4(1a). -/
  | accessConditions
  /-- Point (6): Art. 6(1), first sentence, logs extended to Art. 4(1a). -/
  | logs
  /-- Point (7): the new Art. 6a, format of transaction records. -/
  | transactionRecords
  /-- Point (8): Art. 12(4), Europol in joint analyses. -/
  | europolJointAnalysis
  /-- Point (9): Art. 22(3), examination procedure. -/
  | committeeExamination
  deriving DecidableEq, Repr

/-- Directive 2024/1654, Art. 2(1): transposition by 10 July 2027, and by 10 July 2029 for
    points (4) and (5) of its Art. 1. -/
def AmendingPoint.transpositionDeadline : AmendingPoint → Date
  | .barisAccess | .accessConditions => ⟨2029, 7, 10⟩
  | _ => ⟨2027, 7, 10⟩

/-- Art. 2(7) and Directive 2024/1654: the wording of a provision binding the Member States. -/
inductive Version where
  /-- The 2019 wording. -/
  | original2019
  /-- The wording of Directive 2024/1654. -/
  | amended2024
  deriving DecidableEq, Repr

/-- Directive 2024/1654, Art. 2(1): the wording binding on day `d` for the provision changed by
    point `p`. -/
def version (p : AmendingPoint) (d : Date) : Version :=
  if p.transpositionDeadline ≤ d then .amended2024 else .original2019

/-- Directive 2024/1654, Art. 2(1): on 11 December 2026 every amended provision still binds in
    its 2019 wording. -/
theorem all_original_11_december_2026 (p : AmendingPoint) :
    version p ⟨2026, 12, 11⟩ = .original2019 := by
  cases p <;> decide

/-- Directive 2024/1654, Art. 2(1): the general deadline is the date of repeal of Directive
    2015/849 by Directive 2024/1640 (Art. 77), the reference of the new Art. 2(7). -/
theorem amendment_deadline_eq_amld4_repeal :
    AmendingPoint.definitions.transpositionDeadline = EuLaw.Finance.AMLD.repealDate := rfl

/-- Directive 2024/1654, Art. 2(1), and Directive 2024/1640, Art. 78(1): the new definition of
    bank account information (Art. 16(3) of Directive 2024/1640) and that article become binding
    on the same day. -/
theorem definition_aligned_with_amld6 :
    AmendingPoint.definitions.transpositionDeadline = EuLaw.Finance.AMLD.amld6Transposition 16 := by
  decide

/-- Directive 2024/1654, Art. 2(1): the logs of Art. 6(1) must cover BARIS searches two years
    before the BARIS access of Art. 4(1a) is required. -/
theorem logs_before_baris :
    AmendingPoint.logs.transpositionDeadline < AmendingPoint.barisAccess.transpositionDeadline := by
  decide

/-! ## Addressees (Art. 26) -/

/-- Art. 26 with the recitals on Protocols No 21 and No 22 (2019 Directive) and recitals 14 and 15
    of Directive 2024/1654: Denmark is not bound, Ireland opted in and is bound. -/
def bound : State → Bool
  | .denmark => false
  | .ireland => true
  | .otherMemberState => true

/-! ## Definitions (Art. 2) -/

/-- Art. 2(12): serious criminal offences are the forms of crime listed in Annex I to Regulation
    2016/794; `none` stands for an offence outside that list. -/
def seriousCriminalOffence (form : Option CrimeForm) : Bool :=
  match form with
  | some f => decide (f ∈ annexI)
  | none => false

/-- Art. 2(12): every form of the Europol Annex I list is a serious criminal offence. -/
theorem serious_iff (o : Option CrimeForm) : seriousCriminalOffence o = o.isSome := by
  cases o with
  | none => rfl
  | some f => simp [seriousCriminalOffence, EuLaw.Security.Europol.annexI_complete f]

/-- Art. 2(12), counterexample: the reference is to the list of forms only, so a robbery
    affecting a single Member State is a serious criminal offence under the Directive although
    it is outside Europol's objectives (Art. 3(1) of Regulation 2016/794). -/
theorem serious_without_crossBorder :
    seriousCriminalOffence (some .robberyAggravatedTheft) = true ∧
      ({ form := .robberyAggravatedTheft, serious := true, statesAffected := 1,
         commonInterest := false } : EuLaw.Security.Europol.Offence).withinObjectives = false := by
  decide

/-- Art. 2(7), 2019 wording: the four items of bank account information. -/
inductive BankAccountItem where
  /-- (i) the customer-account holder and any person purporting to act on its behalf: name with
      identification data or a unique identification number. -/
  | holderIdentity
  /-- (ii) the beneficial owner of the customer-account holder: name with identification data or
      a unique identification number. -/
  | beneficialOwnerIdentity
  /-- (iii) the bank or payment account: IBAN and dates of opening and closing. -/
  | ibanAndDates
  /-- (iv) the safe-deposit box: lessee identity and duration of the lease. -/
  | safeDepositLease
  deriving DecidableEq, Repr

/-- Art. 2(7), 2019 wording: the list of items. -/
def originalItems : List BankAccountItem :=
  [.holderIdentity, .beneficialOwnerIdentity, .ibanAndDates, .safeDepositLease]

/-- Art. 2(7), 2019 wording: four items, every item listed. -/
theorem originalItems_complete (i : BankAccountItem) :
    i ∈ originalItems ∧ originalItems.length = 4 := by
  cases i <;> decide

/-- Art. 2(7): the source of the definition of bank account information. -/
inductive BankAccountInfoSource where
  /-- 2019 wording: the four items of Art. 2(7)(i) to (iv). -/
  | art2_7_original
  /-- 2024 wording: the information set out in Art. 16(3) of Directive 2024/1640. -/
  | amld6Art16_3
  deriving DecidableEq, Repr

/-- Art. 2(7) and Directive 2024/1654, Art. 2(1): the definition binding on day `d`. -/
def bankAccountInfoSource (d : Date) : BankAccountInfoSource :=
  match version .definitions d with
  | .original2019 => .art2_7_original
  | .amended2024 => .amld6Art16_3

/-- Art. 2(7a): the subjects of transaction records. -/
inductive RecordSubject where
  /-- Operations through a specified payment account (Art. 2(5) of Regulation 260/2012). -/
  | paymentAccount
  /-- Operations through a bank account identified by IBAN (Art. 2(15) of Regulation
      260/2012). -/
  | ibanAccount
  /-- Transfers of crypto-assets (Art. 3(10) of Regulation 2023/1113). -/
  | cryptoAssetTransfers
  /-- Anything else, for instance a safe-deposit box. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(7a): details of operations during a defined period are transaction records when they
    concern one of the three subjects. -/
def isTransactionRecord (s : RecordSubject) (definedPeriod : Bool) : Bool :=
  definedPeriod && s != .other

/-! ## Designated competent authorities (Art. 3) -/

/-- Art. 3: a national authority, described by the facts relevant to its designation. -/
structure Authority where
  /-- Its name. -/
  name : String
  /-- Art. 3(1) and (2): competent for the prevention, detection, investigation or prosecution
      of criminal offences. -/
  criminalCompetence : Bool
  /-- Art. 2(2) and 3(1): an Asset Recovery Office under Decision 2007/845/JHA. -/
  assetRecoveryOffice : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the designation of the authorities empowered to search the registry is valid when
    all of them are competent in criminal matters and every Asset Recovery Office among the
    national authorities `all` is designated. -/
def registryDesignationValid (all designated : List Authority) : Bool :=
  designated.all (·.criminalCompetence) &&
    (all.filter (·.assetRecoveryOffice)).all (fun a => decide (a ∈ designated))

/-- Art. 3(2): the designation of the authorities that may request information from the FIU is
    valid when all of them are competent in criminal matters. -/
def fiuDesignationValid (designated : List Authority) : Bool :=
  designated.all (·.criminalCompetence)

/-- Art. 3(1): leaving out an Asset Recovery Office makes the designation invalid. -/
theorem aro_required (all designated : List Authority) (a : Authority) (ha : a ∈ all)
    (haro : a.assetRecoveryOffice = true) (hn : a ∉ designated) :
    registryDesignationValid all designated = false := by
  cases h : registryDesignationValid all designated
  · rfl
  · exfalso
    simp only [registryDesignationValid, Bool.and_eq_true, List.all_eq_true, List.mem_filter,
      decide_eq_true_eq] at h
    exact hn (h.2 a ⟨ha, haro⟩)

/-- Art. 3(3): notification by 2 December 2021. -/
def notifiedInTime (d : Date) : Bool := decide (d ≤ designationNotificationDeadline)

/-! ## Access to and searches of bank account information (Arts. 4 and 5) -/

/-- Art. 4(1) and (2): the data held in the centralised bank account registries. -/
inductive RegistryData where
  /-- Art. 2(7): bank account information. -/
  | bankAccountInformation
  /-- Art. 4(2): the additional information included under Art. 32a(4) of Directive 2015/849. -/
  | additionalEssential
  deriving DecidableEq, Repr

/-- Art. 4(2): only bank account information is searchable under the Directive. -/
def RegistryData.searchable : RegistryData → Bool
  | .bankAccountInformation => true
  | .additionalEssential => false

/-- Art. 4(1) and (1a): the registry searched. -/
inductive Route where
  /-- Art. 4(1): the national centralised bank account registry. -/
  | national
  /-- Art. 4(1a): other Member States' registries through the BARIS (Art. 16(6) of Directive
      2024/1640). -/
  | baris
  deriving DecidableEq, Repr

/-- Art. 4(1a) and Directive 2024/1654, Art. 2(1): the BARIS power is required from
    10 July 2029. -/
def barisAccessRequired (d : Date) : Bool := version .barisAccess d == .amended2024

/-- Art. 4(1a), first and second subparagraphs: the route condition; a Member State using the
    option of the second subparagraph (`limitsBaris`) requires justified reasons to believe that
    relevant information exists in another Member State. -/
def routeOk (limitsBaris : Bool) (d : Date) (r : Route) (justified : Bool) : Bool :=
  match r with
  | .national => true
  | .baris => barisAccessRequired d && (!limitsBaris || justified)

/-- Arts. 4 and 5(1): a search, described by the facts relevant to the power. -/
structure Search where
  /-- Art. 3(1): the authority is designated to search the registry. -/
  authorityDesignated : Bool
  /-- Art. 5(1): performed by staff specifically designated and authorised. -/
  staffAuthorised : Bool
  /-- Art. 5(1): on a case-by-case basis. -/
  caseByCase : Bool
  /-- Art. 4(1): necessary for the performance of the authority's tasks. -/
  necessary : Bool
  /-- Art. 4(1) and 2(12): the serious criminal offence concerned, if any. -/
  offence : Option CrimeForm
  /-- Art. 4(2): the data sought. -/
  data : RegistryData
  /-- Art. 4(1) or (1a): the registry searched. -/
  route : Route
  /-- Art. 4(1a), second subparagraph: justified reasons to believe that relevant information is
      held in another Member State. -/
  justifiedReasons : Bool
  deriving DecidableEq, Repr

/-- Arts. 3(1), 4(1), 4(2) and 5(1): the conditions common to both routes. -/
def baseConditions (s : Search) : Bool :=
  s.authorityDesignated && s.staffAuthorised && s.caseByCase && s.necessary &&
    seriousCriminalOffence s.offence && s.data.searchable

/-- Arts. 4 and 5(1): the Directive requires the authority to have the power to make the search
    directly and immediately on day `d`. -/
def powerRequired (limitsBaris : Bool) (d : Date) (s : Search) : Bool :=
  baseConditions s && routeOk limitsBaris d s.route s.justifiedReasons

/-- Art. 4(2): the additional information of Art. 32a(4) of Directive 2015/849 is never
    searchable. -/
theorem additional_never (l : Bool) (d : Date) (s : Search) (h : s.data = .additionalEssential) :
    powerRequired l d s = false := by
  simp [powerRequired, baseConditions, h, RegistryData.searchable]

/-- Arts. 2(12) and 4(1): no power is required for an offence outside Annex I to Regulation
    2016/794. -/
theorem no_power_without_serious_offence (l : Bool) (d : Date) (s : Search)
    (h : s.offence = none) : powerRequired l d s = false := by
  simp [powerRequired, baseConditions, h, seriousCriminalOffence]

/-- Helper for Art. 4(1a), second subparagraph: limiting the BARIS route never widens it. -/
theorem routeOk_narrows (d : Date) (r : Route) (j : Bool) (h : routeOk true d r j = true) :
    routeOk false d r j = true := by
  cases r <;> simp_all [routeOk]

/-- Art. 4(1a), second subparagraph: a Member State using the limitation never grants more than
    one that does not. -/
theorem limitation_narrows (d : Date) (s : Search) (h : powerRequired true d s = true) :
    powerRequired false d s = true := by
  simp only [powerRequired, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, routeOk_narrows d s.route s.justifiedReasons h.2⟩

/-- Art. 4(1) and (1a): whenever a BARIS search is required, the same search in the national
    registry is too. -/
theorem baris_implies_national (l : Bool) (d : Date) (s : Search)
    (h : powerRequired l d s = true) : powerRequired l d { s with route := .national } = true := by
  simp only [powerRequired, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, rfl⟩

/-- Art. 4(1a) and Directive 2024/1654, Art. 2(1): no BARIS power is required before
    10 July 2029. -/
theorem baris_not_before_2029 (l : Bool) (d : Date) (j : Bool) (h : d < ⟨2029, 7, 10⟩) :
    routeOk l d .baris j = false := by
  have hb : barisAccessRequired d = false := by
    unfold barisAccessRequired version
    have : ¬ (AmendingPoint.barisAccess.transpositionDeadline ≤ d) := fun h' =>
      Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
    simp [this]
  simp [routeOk, hb]

/-! ## Logs (Art. 6) -/

/-- Art. 6(1): a log entry, points (a) to (f). -/
structure LogEntry where
  /-- (a) the national file reference. -/
  nationalFileReference : String
  /-- (b) the date of the query or search. -/
  queriedOn : Date
  /-- (b) the time of the query or search, in minutes after midnight. -/
  minuteOfDay : Nat
  /-- (c) the type of data used to launch the query or search. -/
  queryDataType : String
  /-- (d) the unique identifier of the results. -/
  resultIdentifier : String
  /-- (e) the name of the designated competent authority. -/
  authorityName : String
  /-- (f) the unique user identifier of the official who made the query. -/
  officialId : String
  /-- (f) where applicable, the official who ordered the query. -/
  orderingOfficialId : Option String
  /-- (f) as far as possible, the recipient of the results. -/
  recipientId : Option String
  deriving DecidableEq, Repr

/-- Art. 6(1): the log contains points (a) to (f); the ordering official is required where the
    query was ordered by another official ("where applicable"); the recipient only "as far as
    possible", so it is not required. -/
def LogEntry.complete (orderedByAnother : Bool) (l : LogEntry) : Bool :=
  !l.nationalFileReference.isEmpty && decide l.queriedOn.Valid && decide (l.minuteOfDay < 1440) &&
    !l.queryDataType.isEmpty && !l.resultIdentifier.isEmpty && !l.authorityName.isEmpty &&
    !l.officialId.isEmpty && (!orderedByAnother || l.orderingOfficialId.isSome)

/-- Art. 6(1)(f): an ordered query without the ordering official is not properly logged. -/
theorem ordering_official_required (l : LogEntry) (h : l.orderingOfficialId = none) :
    l.complete true = false := by
  simp [LogEntry.complete, h]

/-- Arts. 6(3) and 17: five years, in months. -/
def retentionMonths : Nat := 60

/-- Art. 6(3): the logs are erased five years after their creation. -/
def logErasureDate (created : Date) : Date := created.addMonths retentionMonths

/-- Art. 6(3): the log must be erased on day `today`, unless it is required for monitoring
    procedures that are ongoing. -/
def logMustBeErased (created today : Date) (ongoingMonitoring : Bool) : Bool :=
  decide (logErasureDate created ≤ today) && !ongoingMonitoring

/-- Art. 6(3): an ongoing monitoring procedure blocks erasure. -/
theorem ongoing_blocks_erasure (c t : Date) : logMustBeErased c t true = false := by
  simp [logMustBeErased]

/-- Art. 6(3): no erasure is due before five years have elapsed. -/
theorem not_erased_early (c t : Date) (o : Bool) (h : t < logErasureDate c) :
    logMustBeErased c t o = false := by
  have : ¬ (logErasureDate c ≤ t) := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h')
  simp [logMustBeErased, this]

/-- Art. 6(3): once due, erasure stays due. -/
theorem logMustBeErased_mono {c t₁ t₂ : Date} (o : Bool) (h : t₁ ≤ t₂)
    (h1 : logMustBeErased c t₁ o = true) : logMustBeErased c t₂ o = true := by
  simp only [logMustBeErased, Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨Nat.le_trans h1.1 h, h1.2⟩

/-- Art. 6(3): the erasure date is not before the creation of the log. -/
theorem created_le_erasure {c : Date} (hc : c.Valid) : c ≤ logErasureDate c :=
  Date.toDays_le_addMonths hc retentionMonths

/-- Art. 6(3): the uses of logs. -/
inductive LogUse where
  /-- Data protection monitoring. -/
  | dataProtectionMonitoring
  /-- Checking the admissibility of a request. -/
  | admissibilityCheck
  /-- Checking the lawfulness of data processing. -/
  | lawfulnessCheck
  /-- Ensuring data security. -/
  | dataSecurity
  /-- Use as intelligence or evidence in a criminal investigation. -/
  | investigativeUse
  deriving DecidableEq, Repr

/-- Art. 6(3): logs are used only for data protection monitoring (including admissibility and
    lawfulness checks) and data security. -/
def LogUse.allowed : LogUse → Bool
  | .investigativeUse => false
  | _ => true

/-! ## Transaction records (Art. 6a) -/

/-- Art. 6a(1) and Art. 2(7b) to (7d): the institutions replying to requests. -/
inductive Institution where
  /-- Art. 2(7b): credit institution. -/
  | creditInstitution
  /-- Art. 2(7c): financial institution. -/
  | financialInstitution
  /-- Art. 2(7d): crypto-asset service provider. -/
  | cryptoAssetServiceProvider
  /-- Any other entity. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6a(1): the format duty applies on day `d` to an institution replying to a request for
    transaction records issued in a criminal investigation, once the implementing acts of
    Art. 6a(2) are adopted. -/
def formatDutyApplies (d : Date) (specsAdopted criminalInvestigation : Bool)
    (i : Institution) : Bool :=
  version .transactionRecords d == .amended2024 && specsAdopted && criminalInvestigation &&
    i != .other

/-! ## Exchanges between competent authorities and FIUs (Arts. 7 to 10) -/

/-- Art. 7(1): a request of a competent authority to its national FIU. -/
structure FIURequest where
  /-- Art. 3(2): the requesting authority is designated. -/
  requesterDesignated : Bool
  /-- Art. 7(1): the request is reasoned. -/
  reasoned : Bool
  /-- Art. 7(1): the information is necessary on a case-by-case basis. -/
  necessaryCaseByCase : Bool
  /-- Art. 7(1): the serious criminal offence motivating the request, if any. -/
  offence : Option CrimeForm
  deriving DecidableEq, Repr

/-- Art. 7(1): the FIU must be able to reply in a timely manner. -/
def fiuMustBeAbleToReply (r : FIURequest) : Bool :=
  r.requesterDesignated && r.reasoned && r.necessaryCaseByCase && seriousCriminalOffence r.offence

/-- Art. 7(2): the grounds on which the FIU is under no obligation to comply. -/
inductive RefusalGround where
  /-- Negative impact on ongoing investigations or analyses, on objective grounds. -/
  | negativeImpact
  /-- In exceptional circumstances: clearly disproportionate to legitimate interests. -/
  | clearlyDisproportionate
  /-- In exceptional circumstances: irrelevant to the purposes of the request. -/
  | irrelevant
  deriving DecidableEq, Repr

/-- Art. 7(2): a ground is available when its condition holds: objective grounds for the first,
    exceptional circumstances for the other two. -/
def RefusalGround.available (objectiveGrounds exceptional : Bool) : RefusalGround → Bool
  | .negativeImpact => objectiveGrounds
  | .clearlyDisproportionate | .irrelevant => exceptional

/-- Art. 7: the FIU's answer to a request. -/
inductive FIUAnswer where
  /-- The FIU provides the information. -/
  | provides
  /-- Art. 7(3): the FIU refuses and explains, invoking a ground. -/
  | refusesWithReasons (g : RefusalGround)
  /-- The FIU refuses without explanation. -/
  | refusesSilently
  deriving DecidableEq, Repr

/-- Arts. 7(1) to (3): the answer complies with the Directive. Outside the scope of Art. 7(1) the
    Directive imposes nothing. -/
def answerCompliant (r : FIURequest) (objectiveGrounds exceptional : Bool) : FIUAnswer → Bool
  | .provides => true
  | .refusesWithReasons g => !fiuMustBeAbleToReply r || g.available objectiveGrounds exceptional
  | .refusesSilently => !fiuMustBeAbleToReply r

/-- Art. 7(3): a silent refusal of a request within Art. 7(1) is never compliant. -/
theorem silent_refusal_unlawful (r : FIURequest) (o e : Bool) (h : fiuMustBeAbleToReply r = true) :
    answerCompliant r o e .refusesSilently = false := by
  simp [answerCompliant, h]

/-- Art. 7(2): the grounds of disproportion and irrelevance need exceptional circumstances. -/
theorem disproportion_needs_exceptional (r : FIURequest) (o : Bool)
    (h : fiuMustBeAbleToReply r = true) :
    answerCompliant r o false (.refusesWithReasons .clearlyDisproportionate) = false := by
  simp [answerCompliant, h, RefusalGround.available]

/-- Arts. 7(3) and 10(1): information may be used beyond the purposes originally approved, or
    disseminated onward, only with the prior consent of the FIU. -/
def furtherUseAllowed (withinApprovedPurpose fiuPriorConsent : Bool) : Bool :=
  withinApprovedPurpose || fiuPriorConsent

/-- Arts. 8 and 10: the purposes of money laundering, associated predicate offences and terrorist
    financing (Art. 2(8) to (10)). -/
inductive AMLPurpose where
  /-- Art. 2(8): money laundering. -/
  | moneyLaundering
  /-- Art. 2(9): associated predicate offences. -/
  | associatedPredicateOffence
  /-- Art. 2(10): terrorist financing. -/
  | terroristFinancing
  deriving DecidableEq, Repr

/-- Art. 8: a request of the national FIU for law enforcement information. -/
structure LERequest where
  /-- Art. 8: made by the national FIU. -/
  fromNationalFIU : Bool
  /-- Art. 8: made on a case-by-case basis. -/
  caseByCase : Bool
  /-- Art. 8: the purpose for which the information is necessary, if any. -/
  purpose : Option AMLPurpose
  deriving DecidableEq, Repr

/-- Art. 8: the designated competent authorities must reply in a timely manner. -/
def authorityMustReply (r : LERequest) : Bool :=
  r.fromNationalFIU && r.caseByCase && r.purpose.isSome

/-- Art. 9(1): the subject of an exchange between FIUs. -/
inductive Topic where
  /-- Terrorism. -/
  | terrorism
  /-- Organised crime associated with terrorism. -/
  | organisedCrimeWithTerrorism
  /-- Any other serious criminal offence (Art. 21(4) assessment). -/
  | otherSeriousCrime
  deriving DecidableEq, Repr

/-- Art. 9(1): FIUs of different Member States are entitled to exchange in exceptional and urgent
    cases related to terrorism or organised crime associated with terrorism. -/
def fiuExchangeEntitled (exceptional urgent : Bool) (t : Topic) : Bool :=
  exceptional && urgent && t != .otherSeriousCrime

/-- Art. 9(1), counterexample: urgency alone does not open the channel to other serious
    crime. -/
theorem fiuExchange_terrorism_only (e u : Bool) :
    fiuExchangeEntitled e u .otherSeriousCrime = false := by
  cases e <;> cases u <;> rfl

/-- Art. 10(1): a request between designated authorities of different Member States. -/
structure CrossBorderRequest where
  /-- Art. 10(1): both authorities are designated under Art. 3(2). -/
  bothDesignated : Bool
  /-- Art. 10(1): the information was obtained from the FIU of the requested authority's Member
      State. -/
  fromOwnFIU : Bool
  /-- Art. 10(1): upon request and on a case-by-case basis. -/
  caseByCase : Bool
  /-- Art. 10(1): the purpose for which the information is necessary, if any. -/
  purpose : Option AMLPurpose
  /-- Art. 10(2): dedicated secure electronic communications. -/
  secureChannel : Bool
  deriving DecidableEq, Repr

/-- Art. 10: the designated authorities must be able to exchange. -/
def crossBorderExchange (r : CrossBorderRequest) : Bool :=
  r.bothDesignated && r.fromOwnFIU && r.caseByCase && r.purpose.isSome && r.secureChannel

/-- Arts. 7(1) and 10(1), counterexample: domestic requests to the FIU cover every serious
    criminal offence, but cross-border exchanges between authorities only money laundering,
    associated predicate offences and terrorist financing. -/
theorem crossBorder_narrower :
    fiuMustBeAbleToReply ⟨true, true, true, some .drugTrafficking⟩ = true ∧
      crossBorderExchange ⟨true, true, true, none, true⟩ = false := by
  decide

/-! ## Time standards for replies (Arts. 7 to 13) -/

/-- Arts. 7 to 13: the exchange channels. -/
inductive Channel where
  /-- Art. 7(1): FIU replying to a designated authority. -/
  | fiuToAuthority
  /-- Art. 8: designated authority replying to the FIU. -/
  | authorityToFIU
  /-- Art. 9: FIU to FIU of another Member State. -/
  | fiuToFIU
  /-- Art. 10: designated authorities of different Member States. -/
  | authorityToAuthority
  /-- Art. 11: competent authorities replying to Europol on bank account information. -/
  | authorityToEuropol
  /-- Art. 12: FIU replying to Europol. -/
  | fiuToEuropol
  deriving DecidableEq, Repr

/-- Arts. 7 to 13: the time standard of the text; none is numeric. -/
inductive Timing where
  /-- "In a timely manner". -/
  | timely
  /-- "Endeavour to exchange ... promptly", subject to operational limitations. -/
  | promptlyEndeavour
  /-- No time standard in the text. -/
  | unspecified
  deriving DecidableEq, Repr

/-- Arts. 7(1), 8, 9(2), 10, 11 and 13(2): the time standard for each channel. -/
def Channel.timing : Channel → Timing
  | .fiuToAuthority | .authorityToFIU | .fiuToEuropol => .timely
  | .fiuToFIU => .promptlyEndeavour
  | .authorityToAuthority | .authorityToEuropol => .unspecified

/-- Art. 13(2): requests of Europol are treated as if they came from another FIU. -/
def Channel.treatedAs : Channel → Channel
  | .fiuToEuropol => .fiuToFIU
  | c => c

/-! ## Europol (Arts. 11 to 14) -/

/-- Arts. 11 and 12(1): the route of the reply. -/
inductive EuropolRoute where
  /-- Through the Europol national unit. -/
  | nationalUnit
  /-- By direct contact, if allowed by the Member State. -/
  | directContact
  deriving DecidableEq, Repr

/-- Arts. 11 and 12(1): a request made by Europol. -/
structure EuropolRequest where
  /-- Duly justified. -/
  dulyJustified : Bool
  /-- Made on a case-by-case basis. -/
  caseByCase : Bool
  /-- Within the limits of Europol's responsibilities and for the performance of its tasks. -/
  withinMandate : Bool
  /-- The route used. -/
  route : EuropolRoute
  deriving DecidableEq, Repr

/-- Arts. 11 and 12(1): the competent authority or FIU is entitled to reply. -/
def europolReplyEntitled (directAllowed : Bool) (r : EuropolRequest) : Bool :=
  r.dulyJustified && r.caseByCase && r.withinMandate &&
    (r.route == .nationalUnit || directAllowed)

/-- Arts. 11 and 12(1): the national unit route is always open. -/
theorem nationalUnit_always (r : EuropolRequest) (h : r.route = .nationalUnit) (d : Bool) :
    europolReplyEntitled d r = europolReplyEntitled true r := by
  simp [europolReplyEntitled, h]

/-- Art. 13(1): the systems for exchanges under Arts. 11 and 12. -/
inductive ExchangeSystem where
  /-- SIENA or its successor, in the language applicable to SIENA. -/
  | siena
  /-- FIU.Net or its successor. -/
  | fiuNet
  /-- Any other means, for instance e-mail. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 13(1): SIENA, or FIU.Net where applicable. -/
def systemAllowed (fiuNetApplicable : Bool) : ExchangeSystem → Bool
  | .siena => true
  | .fiuNet => fiuNetApplicable
  | .other => false

/-- Art. 12(4): FIUs may invite Europol to a joint analysis, from 10 July 2027, where relevant,
    with the agreement of all participating FIUs and within Europol's mandate. -/
def jointAnalysisInvite (d : Date) (relevant withinMandate : Bool) (agreements : List Bool) :
    Bool :=
  version .europolJointAnalysis d == .amended2024 && relevant && withinMandate && agreements.all id

/-- Art. 12(4): a single participating FIU withholding agreement blocks the invitation. -/
theorem one_dissent_blocks (d : Date) (r m : Bool) (as bs : List Bool) :
    jointAnalysisInvite d r m (as ++ false :: bs) = false := by
  simp [jointAnalysisInvite]

/-- Arts. 14(1) and 16(2): staff conditions for processing (Europol staff specifically designated
    and authorised; for sensitive data, staff specifically trained and authorised by the
    controller, under the guidance of the data protection officer). -/
def staffMayProcess (sensitive designatedAuthorised trained dpoGuidance safeguards : Bool) :
    Bool :=
  designatedAuthorised && (!sensitive || (trained && dpoGuidance && safeguards))

/-! ## Records, statistics and final provisions (Arts. 17 to 22) -/

/-- Art. 17: a record of a request for information, points (a) to (d). -/
structure RequestRecord where
  /-- (a) organisation and staff member requesting, with contact details. -/
  requester : String
  /-- (a) as far as possible, the recipient of the results. -/
  recipient : Option String
  /-- (b) the reference to the national case. -/
  nationalCase : String
  /-- (c) the subject matter of the request. -/
  subjectMatter : String
  /-- (d) any executing measures. -/
  executingMeasures : List String
  deriving DecidableEq, Repr

/-- Art. 17: the mandatory points are filled in ((d) may be empty if no measure was taken). -/
def RequestRecord.complete (r : RequestRecord) : Bool :=
  !r.requester.isEmpty && !r.nationalCase.isEmpty && !r.subjectMatter.isEmpty

/-- Art. 17: records are kept for five years after their creation. -/
def recordRetentionEnd (created : Date) : Date := created.addMonths retentionMonths

/-- Arts. 6(3) and 17: logs and records share the five-year period. -/
theorem record_and_log_same_period : recordRetentionEnd = logErasureDate := rfl

/-- Art. 19(3): the statistics, points (a) to (d). -/
inductive StatItem where
  /-- (a) number of searches under Art. 4. -/
  | searches
  /-- (b) volume of requests, follow-up, cases, prosecutions and convictions. -/
  | requestVolumes
  /-- (c) time to respond after receipt. -/
  | responseTime
  /-- (d) cost of human or IT resources. -/
  | resourceCost
  deriving DecidableEq, Repr

/-- Art. 19(3): point (d) is required only "if available"; the others in any event (point (b)
    for the case, prosecution and conviction figures "where such information is available"). -/
def StatItem.onlyIfAvailable : StatItem → Bool
  | .resourceCost => true
  | _ => false

/-- Art. 19(4): statistics are transmitted annually; the year of the `n`-th transmission counted
    from the transposition year. -/
def statisticsYear (n : Nat) : Nat := transpositionDeadline.year + n

/-- Art. 20(3), second subparagraph: the Commission informs the Member State within two months of
    receiving the notification. -/
def commissionObjectionDeadline (notified : Date) : Date := notified.addMonths 2

/-- Art. 22: the committee procedures. -/
inductive CommitteeProcedure where
  /-- Art. 22(2): Art. 4 of Regulation 182/2011. -/
  | advisory
  /-- Art. 22(3): Art. 5 of Regulation 182/2011. -/
  | examination
  deriving DecidableEq, Repr

/-- Arts. 6a(2) and 20(3): the implementing acts of the Directive. -/
inductive ImplementingMeasure where
  /-- Art. 6a(2): technical specifications for transaction records. -/
  | transactionRecordFormat
  /-- Art. 20(3), fourth subparagraph: authorisation of agreements with EEA third countries. -/
  | eeaAgreementAuthorisation
  deriving DecidableEq, Repr

/-- Arts. 6a(2), 20(3) and 22: the procedure for each implementing act. -/
def ImplementingMeasure.procedure : ImplementingMeasure → CommitteeProcedure
  | .transactionRecordFormat => .examination
  | .eeaAgreementAuthorisation => .advisory

/-! ## Non-vacuity -/

/-- Arts. 4 and 5: a witness that the conditions can be met: an Asset Recovery Office searching
    the national registry for a money laundering case. -/
def aroSearch : Search :=
  { authorityDesignated := true, staffAuthorised := true, caseByCase := true, necessary := true,
    offence := some .moneyLaundering, data := .bankAccountInformation, route := .national,
    justifiedReasons := false }

/-- Arts. 4 and 5: the witness search is required on 11 December 2026. -/
theorem aroSearch_required : powerRequired true ⟨2026, 12, 11⟩ aroSearch = true := by decide

/-! ## Completion: Arts. 1, 2, 5, 6, 14 to 16, 18 to 20 -/

/-- Art. 1(2): instruments left unaffected. -/
def unaffectedInstruments : List String :=
  ["Directive 2015/849 and FIU independence", "other channels and powers of competent authorities",
   "Regulation 2016/794", "mutual legal assistance and mutual recognition, Framework Decision 2006/960"]

/-- Art. 2(7): from 10 July 2027 the bank account information definition refers to Art. 16(3) of
Directive 2024/1640 (reference only). -/
def bankAccountInformationSource (d : Date) : String :=
  if decide (⟨2027, 7, 10⟩ ≤ d) then "Directive 2024/1640, Art. 16(3)" else "the list of Art. 2(7)"

/-- Art. 5(2): staff confidentiality, data protection, integrity and skills; Art. 5(3): security
measures to high technological standards. -/
structure StaffAndSecurity where
  confidentiality : Bool
  dataProtection : Bool
  integrity : Bool
  skilled : Bool
  securityMeasures : Bool
  deriving Repr

def StaffAndSecurity.compliant (x : StaffAndSecurity) : Bool :=
  x.confidentiality && x.dataProtection && x.integrity && x.skilled && x.securityMeasures

/-- Art. 6(4): registry staff are made aware of the law, including through specialised training. -/
def registryStaffTrained (awarenessMeasures specialisedTraining : Bool) : Bool :=
  awarenessMeasures && specialisedTraining

/-- Art. 14(2): Europol informs its data protection officer of each exchange under Arts. 11 to 13. -/
def dpoInformedOf (article : Nat) : Bool := decide (11 ≤ article) && decide (article ≤ 13)

theorem art12_exchange_reported : dpoInformedOf 12 = true := by decide

/-- Art. 15: Chapter V applies only to designated authorities and FIUs for Chapter III exchanges
and to Chapter IV exchanges involving Europol national units. -/
inductive ExchangeKind where
  | chapterIII
  | chapterIVWithEuropolNationalUnit
  | other
  deriving DecidableEq, Repr

def chapterVApplies : ExchangeKind → Bool
  | .other => false
  | _ => true

/-- Art. 16: sensitive data only with safeguards, by specifically trained and authorised staff
under the guidance of the data protection officer. -/
def sensitiveProcessingAllowed (safeguards trained authorised : Bool) : Bool :=
  safeguards && trained && authorised

theorem untrained_staff_barred : sensitiveProcessingAllowed true false true = false := rfl

/-- Art. 18: Member States may restrict access rights under Art. 23(1) GDPR or Art. 15(1) of
Directive 2016/680, as applicable. -/
inductive RestrictionBasis where
  | gdprArt23
  | lawEnforcementDirectiveArt15
  deriving DecidableEq, Repr

def mayRestrictAccess (_b : RestrictionBasis) : Bool := true

/-- Art. 19(2): the monitoring programme was due by 1 February 2020 (`monitoringProgrammeDue`). -/
theorem programme_date : monitoringProgrammeDue = ⟨2020, 2, 1⟩ := rfl

/-- Art. 20(1): agreements between Member States are allowed if compatible with Union law;
Art. 20(2): existing agreements with third countries are unaffected. -/
def intraEUAgreementAllowed (compatibleWithUnionLaw : Bool) : Bool := compatibleWithUnionLaw

end EuLaw.CriminalProcedure.FinancialInformation
