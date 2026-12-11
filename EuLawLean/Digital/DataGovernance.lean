import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Digital.OpenData
import EuLawLean.GDPR.LawfulBasis

/-!
# Regulation (EU) 2022/868 on European data governance (Data Governance Act, DGA)

Source: OJ L 152, 3.6.2022, p. 1, ELI <http://data.europa.eu/eli/reg/2022/868/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32022R0868>. Version used: the
original text `32022R0868`, retrieved from CELLAR on 11 December 2026. Every consolidated
version CELLAR records for the Regulation is dated 3 June 2022 (02022R0868-20220603 and its
revisions), i.e. the original text with corrigenda.

## Legal status at 11 December 2026

* A CELLAR query of 11 December 2026 for acts amending, repealing or correcting the Regulation
  returns no amending or repealing act, only six corrigenda (`32022R0868R(01)` to `R(06)`). A
  second query shows they exist only in Hungarian (R(01), R(06)), Polish (R(02), R(04)),
  Spanish (R(05)), German (R(04)) and Finnish (R(03)); none corrects the English text used
  here, and their content was not read. CELLAR gives the Regulation as in force, with end of
  validity 31 December 9999.
* The only act CELLAR records as based on it is Commission Implementing Regulation (EU)
  2023/1622 of 9 August 2023 (OJ L 200, 10.8.2023, p. 1), read in this run: its sole Article
  lays down the designs of the common logos of Arts. 11(9) and 17(2). No implementing act under
  Art. 5(11), 5(12) or 25 (European data altruism consent form) and no delegated act under
  Art. 5(13) or 22 (rulebook) is recorded, so `rulebookInForce` and `consentFormAdopted` are
  `none`.
* Pending: the Digital Omnibus proposal COM(2025) 837 final of 19 November 2025 (procedure
  2025/0360(COD), CELEX 52025PC0837, recorded by CELLAR as proposing to amend the Regulation),
  read on CELLAR in this run. Its Art. 10(3)(a) would repeal Regulation 2022/868 "with effect from
  [Date, aligned with the entry into application of the amendments]"; the explanatory memorandum
  and recitals 7, 8, 21 and 22 move Chapter II into the Data Act together with Directive
  2019/1024, turn the compulsory notification regime for data intermediation services into a
  voluntary one, replace the legal separation of Art. 12(a) by a functional separation, and drop
  the data altruism rulebook and consent form. It is not adopted (no repealing act on CELLAR);
  none of it is modelled.

## Relation to other modules

* `EuLaw.Digital.OpenData` (Directive 2019/1024): the test for bodies governed by public law
  (Art. 2(18)) and the presumption of dominant influence (Art. 2(19)) are the same and are
  reused; the DGA definition of a public undertaking has no sector condition, so it is wider
  (`dga_publicUndertaking_wider`). Chapter II covers personal data only insofar as they fall
  outside Directive 2019/1024 (Art. 3(1)(d)).
* `EuLaw.GDPR.LawfulBasis`: Art. 5(6) turns on the absence of a GDPR legal basis for
  transmission (`LawfulBasis.lawful`); consent in Arts. 2(5), 2(16), 21(3) and 25(3) is GDPR
  consent (`LawfulBasis.Consent.inEffect`); Member States are `LawfulBasis.MemberState`.
* `EuLaw.Digital.DataAct` (Regulation 2023/2854) contains nothing on the DGA; nothing is shared.
* Entry into force uses `Institutions.OfficialJournal.entryIntoForce`; periods use
  `Reg1182_71.periodEnd`, `Date.addMonths` and `Reg1182_71.nextWorkingDay`.

## Corrections to the brief

* Art. 4(4) sets one limit only: an exclusive right may not exceed 12 months. There is no
  three-year limit in the DGA; the three-year review of exclusive arrangements is in Art. 12(2)
  and 12(4) of Directive 2019/1024 (modelled in `OpenData`). Recital 46 speaks only of "regular
  review". Art. 4(6): non-compliant arrangements concluded before 23 June 2022 end at the end of
  the contract and in any event by 24 December 2024 (recital 48 says "within 30 months" of entry
  into force, which gives 23 December 2024: `recital48_thirty_months`).
* Art. 9(1): two months from receipt "unless shorter time limits have been established in
  accordance with national law", extendable by up to 30 days for exceptionally extensive and
  complex requests, with notice and reasons to the applicant. Confirmed.
* Art. 11(8): the one-week standardised declaration is issued only at the provider's request and
  confirms only that the notification was made and is complete. The label 'data intermediation
  services provider recognised in the Union' needs a separate confirmation of compliance with
  Arts. 11 and 12 (Art. 11(9)), for which no time limit is set (`declaration_not_label`).
* Art. 12(a): the "structural separation" is the duty to provide the services "through a
  separate legal person". Data altruism organisations only need a functionally separate structure
  (Art. 18(d)) (`altruism_needs_only_functional_separation`).
* Art. 19(5): registration within 12 weeks after receipt of the application, once all
  information is submitted and the requirements are found met. Confirmed.
* Art. 37: entities providing data intermediation services on 23 June 2022 comply with Chapter III
  by 24 September 2025; Art. 38: the Regulation applies from 24 September 2023. Confirmed.

## Checked figures and rules

* Art. 1: subject matter; Art. 1(3): data protection law prevails in case of conflict and the
  Regulation is no legal basis for processing personal data.
* Art. 2(11): data intermediation service, with the four exclusions (a) to (d); exclusion (d) is
  implied by the main condition (`exclusion_d_redundant`). Art. 2(15): data cooperatives.
  Art. 2(17) to (19): public sector body, body governed by public law, public undertaking
  (dominant influence presumed on a majority of capital or votes or the power to appoint more
  than half of the board).
* Art. 3(1): four protection grounds (commercial confidentiality, statistical confidentiality,
  third-party IP, personal data outside Directive 2019/1024); Art. 3(2): exclusions (public
  undertakings, public service broadcasters, cultural and educational establishments, security
  data, data outside the public task).
* Art. 4: exclusive arrangements prohibited (4(1)); derogation if necessary for a service or
  product in the general interest (4(2)), granted transparently (4(3)), for at most 12 months
  with a contract of the same duration (4(4)), published online (4(5)); legacy arrangements
  (4(6)).
* Art. 5(3) to (6): modalities preserving the protected nature (anonymisation or disclosure
  control, remote secure processing environment, on-premises only if remote access cannot be
  allowed), confidentiality undertaking unless national safeguards (5(5)), assistance in seeking
  consent where re-use cannot be allowed and there is no GDPR legal basis (5(6)).
  Art. 5(9) to (14): transfer of non-personal protected data to third countries.
* Art. 6(5): fees derived from costs and limited to six categories (a) to (f).
* Arts. 7(5), 13(1), 23(2), 34(1): Member State notifications by 24 September 2023.
* Art. 9(1): two months, extension up to 30 days.
* Art. 10: three categories of services. Art. 11(2), (3): jurisdiction of the main establishment
  or of the legal representative; 11(4): activity may start after notification; 11(6): contents;
  11(8): one week; 11(9): label; 11(12): changes within 14 days; 11(13): cessation within 15 days.
* Art. 12(a) to (o): conditions, with (d) on format conversions and opt-out.
* Art. 14(3): 30 days to state views; 14(4): measures, cessation only for serious or repeated
  infringements not remedied; removal from the register; 14(5): no legal representative;
  14(6): compliance period not longer than 30 days.
* Art. 15: exception for data altruism.
* Art. 17(2), 24(5): the label 'data altruism organisation recognised in the Union' and its loss.
* Art. 18(a) to (e): requirements for registration, rulebook compliance 18 months after entry
  into force of the delegated act. Art. 19(1) to (3): where to apply; 19(4): contents (10
  items); 19(5): 12 weeks; 19(7): changes within 14 days.
* Arts. 20 and 21: transparency and safeguard duties, as inputs.
* Art. 25(2) to (4): the European data altruism consent form.
* Art. 31(1) to (5): international access and transfer of non-personal data.
* Art. 35: evaluation by 24 September 2025. Arts. 37 and 38: dates.

## Assumptions

* Periods in days, weeks and months follow Regulation 1182/71 (`Reg1182_71.periodEnd`, holidays
  as a parameter): the day of the event does not count and a period ending on a Saturday, Sunday
  or holiday ends on the next working day. Art. 9(1): the extended period ends on the working
  day following the last day of two months plus the extension (the two-working-day rule of
  Art. 3(5) of 1182/71 is irrelevant for periods of two months).
* Art. 9(1): a national time limit (in days) applies only if it ends earlier than the Union
  period, including any extension; the extension is effective only for an exceptionally
  extensive and complex request notified to the applicant, and is capped at 30 days.
* Art. 11(8): the week runs from the later of the complete notification and the request.
* Art. 4(4): "shall not exceed 12 months": the last day of exclusivity is before the same date
  12 months after its first day (1 January 2024 to 31 December 2024 at most).
* Art. 4: the prohibition binds from 24 September 2023 (Art. 38). Arts. 4(4) and 4(5) govern
  exclusive rights granted from that date; a qualifying right granted earlier keeps its term.
  A non-qualifying arrangement concluded before 23 June 2022 may run to the end of its contract
  and at the latest to 24 December 2024; one concluded from 23 June 2022 is not covered by 4(6)
  and is unlawful from 24 September 2023.
* Art. 5(3): the body "may provide for" the three modalities; `reuseAllowable` treats them as
  the closed list of ways to preserve the protected nature of the data (a body could in theory
  use another method meeting the first sentence of Art. 5(3)). Art. 5(3)(c): on-premises access
  is a valid modality only if remote access cannot be allowed without jeopardising third
  parties' rights (an input).
* Art. 15: its proviso ("unless ... aim to establish commercial relationships between an
  undetermined number of data subjects and data holders ... and data users") has the same
  meaning as the core of Art. 2(11), so the exception never removes a service that is a data
  intermediation service (`art15_declaratory`).
* Art. 31(1) to (3): without an international agreement and without a risk of conflict with
  Union or national law, compliance is not barred (31(3) applies only where there is such a
  risk); "minimum amount of data" (31(4)) is an input in units of the caller's choice.
* Public undertaking (Art. 2(19)): the holdings of all public sector bodies are added together
  (the text speaks of "those bodies, directly or indirectly").
* Qualitative duties (Arts. 12, 20, 21, 25) and the facts behind each qualification (general
  interest, necessity, confidentiality, feasibility) are Boolean inputs.

Not modelled: Art. 8 (single information points), Art. 16 (national policies), Art. 22
(rulebook contents), Arts. 26 to 30 (competent authorities, complaints, remedies, European Data
Innovation Board), Arts. 32 and 33 (delegation, committee), Art. 34(2) (penalty criteria),
Art. 36 (amendment of Regulation 2018/1724). Pending proposals other than COM(2025) 837 were not
checked against their text; none is modelled.
-/

namespace EuLaw.Digital.DataGovernance

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Timeline (Arts. 4(6), 7(5), 13(1), 23(2), 34(1), 35, 37, 38) -/

/-- Art. 38: date of publication in the Official Journal (OJ L 152, 3.6.2022). -/
def publication : Date := ⟨2022, 6, 3⟩

/-- Art. 38, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 38, first paragraph: the Regulation entered into force on 23 June 2022. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2022, 6, 23⟩ := by decide

/-- Art. 38, second paragraph: application from 24 September 2023. -/
def applicationDate : Date := ⟨2023, 9, 24⟩

/-- Arts. 7(5), 13(1), 23(2) and 34(1): Member States notify the Commission of their competent
    bodies and authorities and of their penalty rules by 24 September 2023. -/
def memberStateNotificationDeadline : Date := ⟨2023, 9, 24⟩

/-- Arts. 4(6) and 37: the reference date 23 June 2022 ("concluded before", "on"). -/
def referenceDate : Date := ⟨2022, 6, 23⟩

/-- Arts. 4(6) and 37: the reference date is the date of entry into force. -/
theorem referenceDate_eq_entryIntoForce : referenceDate = entryIntoForce := by decide

/-- Art. 4(6): legacy non-qualifying exclusive arrangements end at the latest on 24 December
    2024. -/
def legacyExclusiveEnd : Date := ⟨2024, 12, 24⟩

set_option maxRecDepth 100000 in
/-- Art. 4(6) and recital 48: 30 months after entry into force is 23 December 2024, the day
    before the date in Art. 4(6). -/
theorem recital48_thirty_months : entryIntoForce.addMonths 30 = ⟨2024, 12, 23⟩ := by decide

/-- Art. 37: providers active on 23 June 2022 comply with Chapter III by 24 September 2025. -/
def legacyIntermediationDeadline : Date := ⟨2025, 9, 24⟩

/-- Art. 35: the Commission's evaluation is due by 24 September 2025. -/
def evaluationDeadline : Date := ⟨2025, 9, 24⟩

/-- Arts. 4(6), 37, 38: the dates are in order. -/
theorem timeline_order :
    entryIntoForce < applicationDate ∧ applicationDate < legacyExclusiveEnd ∧
      legacyExclusiveEnd < legacyIntermediationDeadline := by decide

/-- Arts. 37 and 38: date from which Chapter III binds a provider; `providingOn2022_06_23` says
    whether it provided data intermediation services on 23 June 2022. -/
def chapterIIIFrom (providingOn2022_06_23 : Bool) : Date :=
  if providingOn2022_06_23 then legacyIntermediationDeadline else applicationDate

/-- Arts. 37 and 38: Chapter III binds the provider on date `d`. -/
def chapterIIIBinds (providingOn2022_06_23 : Bool) (d : Date) : Bool :=
  decide ((chapterIIIFrom providingOn2022_06_23).toDays ≤ d.toDays)

/-- Art. 37: the transition only postpones, it never advances, the application of Chapter III. -/
theorem chapterIII_not_before_application (b : Bool) (d : Date) (h : chapterIIIBinds b d = true) :
    applicationDate.toDays ≤ d.toDays := by
  have hl : applicationDate.toDays ≤ legacyIntermediationDeadline.toDays := by decide
  unfold chapterIIIBinds chapterIIIFrom at h
  cases b <;> simp only [decide_eq_true_eq, Bool.false_eq_true, ↓reduceIte] at h <;> omega

/-! ## Art. 2: definitions -/

/-- Art. 2(18): a body governed by public law; the three characteristics are those of Art. 2(2)
    of Directive 2019/1024 (`OpenData.PublicLawBodyTest`). -/
def isBodyGovernedByPublicLaw (t : EuLaw.Digital.OpenData.PublicLawBodyTest) : Bool :=
  t.qualifies

/-- Art. 2(19): a public undertaking is any undertaking under the dominant influence of public
    sector bodies, presumed in cases (a) to (c); unlike Art. 2(3) of Directive 2019/1024, no
    sector of activity is required, so the `sector` field is ignored. -/
def isPublicUndertaking (u : EuLaw.Digital.OpenData.UndertakingFacts) : Bool :=
  EuLaw.Digital.OpenData.presumedDominantInfluence u || u.otherDominantInfluence

/-- Art. 2(19): every public undertaking under Directive 2019/1024 is one under the DGA. -/
theorem openData_publicUndertaking (u : EuLaw.Digital.OpenData.UndertakingFacts)
    (h : EuLaw.Digital.OpenData.isPublicUndertaking u = true) : isPublicUndertaking u = true := by
  unfold EuLaw.Digital.OpenData.isPublicUndertaking at h
  unfold isPublicUndertaking
  simp only [Bool.and_eq_true] at h
  exact h.2

/-- Art. 2(19): the converse fails: a company wholly owned by a municipality outside the sectors
    of Directive 2019/1024 is a public undertaking only under the DGA. -/
theorem dga_publicUndertaking_wider :
    isPublicUndertaking ⟨none, [10000], [10000], false, false⟩ = true ∧
      EuLaw.Digital.OpenData.isPublicUndertaking ⟨none, [10000], [10000], false, false⟩ = false := by
  decide

/-- Art. 2(11): facts about a service offered for data sharing. -/
structure ServiceFacts where
  /-- Art. 2(11): it aims to establish commercial relationships for the purposes of data
      sharing. -/
  aimsCommercialRelationships : Bool
  /-- Art. 2(11): between an undetermined number of data subjects and data holders on the one
      hand and data users on the other. -/
  undeterminedNumber : Bool
  /-- Art. 2(11)(a): it adds substantial value to the data and licenses the resulting data,
      without a commercial relationship between data holders and data users. -/
  valueAddingLicensing : Bool := false
  /-- Art. 2(11)(b): it focuses on the intermediation of copyright-protected content. -/
  copyrightContent : Bool := false
  /-- Art. 2(11)(c): used exclusively by one data holder, or by legal persons in a closed group. -/
  singleHolderOrClosedGroup : Bool := false
  /-- Art. 2(11)(d): offered by a public sector body. -/
  publicSectorBody : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(11): the service is a data intermediation service. -/
def isIntermediationService (s : ServiceFacts) : Bool :=
  s.aimsCommercialRelationships && s.undeterminedNumber && !s.valueAddingLicensing &&
    !s.copyrightContent && !s.singleHolderOrClosedGroup &&
    !(s.publicSectorBody && !s.aimsCommercialRelationships)

/-- Art. 2(11)(d): the exclusion of public sector data sharing services "that do not aim to
    establish commercial relationships" adds nothing to the main condition. -/
theorem exclusion_d_redundant (s : ServiceFacts) :
    isIntermediationService s = isIntermediationService { s with publicSectorBody := false } := by
  obtain ⟨a, u, v, c, g, p⟩ := s
  cases a <;> cases p <;> rfl

/-- Art. 2(11): without a commercial aim there is no data intermediation service. -/
theorem no_commercial_aim (s : ServiceFacts) (h : s.aimsCommercialRelationships = false) :
    isIntermediationService s = false := by
  simp [isIntermediationService, h]

/-- Art. 2(11)(c): a closed-group platform (e.g. an IoT supplier network) is excluded. -/
theorem closedGroup_excluded (s : ServiceFacts) (h : s.singleHolderOrClosedGroup = true) :
    isIntermediationService s = false := by
  simp [isIntermediationService, h]

/-- Art. 10: the three categories of data intermediation services. -/
inductive Category where
  /-- Art. 10(a): between data holders and potential data users. -/
  | holdersToUsers
  /-- Art. 10(b): between data subjects (or natural persons with non-personal data) and
      potential data users. -/
  | subjectsToUsers
  /-- Art. 10(c), 2(15): services of data cooperatives. -/
  | dataCooperative
  deriving DecidableEq, Repr

/-- Art. 15: Chapter III applies to the service; `altruismCollector` says whether the provider
    is a recognised data altruism organisation or another not-for-profit entity whose activities
    consist of collecting data for objectives of general interest on the basis of data altruism. -/
def chapterIIIApplies (s : ServiceFacts) (altruismCollector : Bool) : Bool :=
  isIntermediationService s &&
    !(altruismCollector && !(s.aimsCommercialRelationships && s.undeterminedNumber))

/-- Art. 15: under the reading in the Assumptions, the exception is declaratory. -/
theorem art15_declaratory (s : ServiceFacts) (b : Bool) :
    chapterIIIApplies s b = isIntermediationService s := by
  obtain ⟨a, u, v, c, g, p⟩ := s
  cases a <;> cases u <;> cases b <;> simp [chapterIIIApplies, isIntermediationService]

/-! ## Chapter II: re-use of protected public sector data (Arts. 3 to 9) -/

/-- Art. 3(1): grounds of protection. -/
inductive Ground where
  /-- Art. 3(1)(a): commercial confidentiality (business, professional, company secrets). -/
  | commercialConfidentiality
  /-- Art. 3(1)(b): statistical confidentiality. -/
  | statisticalConfidentiality
  /-- Art. 3(1)(c): intellectual property rights of third parties. -/
  | thirdPartyIP
  /-- Art. 3(1)(d): protection of personal data. -/
  | personalData
  deriving DecidableEq, Repr

/-- Art. 3: kinds of holder. -/
inductive Holder where
  /-- Art. 2(17): a public sector body not in another category below. -/
  | publicSectorBody
  /-- Art. 3(2)(a): a public undertaking (Art. 2(19)). -/
  | publicUndertaking
  /-- Art. 3(2)(b): public service broadcasters, subsidiaries, bodies with a public service
      broadcasting remit. -/
  | publicServiceBroadcaster
  /-- Art. 3(2)(c): cultural establishments. -/
  | culturalEstablishment
  /-- Art. 3(2)(c): educational establishments. -/
  | educationalEstablishment
  /-- Not a public sector body. -/
  | privateEntity
  deriving DecidableEq, Repr

/-- Art. 3: a set of data held by a body. -/
structure DataHolding where
  /-- Art. 3(1), 3(2)(a) to (c): who holds the data. -/
  holder : Holder
  /-- Art. 3(1): the grounds on which the data are protected. -/
  grounds : List Ground
  /-- Art. 3(1)(d): personal data fall outside the scope of Directive 2019/1024. -/
  outsideOpenDataScope : Bool := true
  /-- Art. 3(2)(d): protected for reasons of public security, defence or national security. -/
  securityProtected : Bool := false
  /-- Art. 3(2)(e): supply outside the public task. -/
  outsidePublicTask : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): whether a ground brings the data within Chapter II. -/
def groundRelevant (d : DataHolding) : Ground → Bool
  | .personalData => d.outsideOpenDataScope
  | _ => true

/-- Art. 3: Chapter II applies to the data. -/
def chapterIIApplies (d : DataHolding) : Bool :=
  decide (d.holder = .publicSectorBody) && d.grounds.any (groundRelevant d) &&
    !d.securityProtected && !d.outsidePublicTask

/-- Art. 3(2)(a) to (c): data of the excluded holders are outside Chapter II. -/
theorem excludedHolder (d : DataHolding) (h : d.holder ≠ .publicSectorBody) :
    chapterIIApplies d = false := by
  simp [chapterIIApplies, h]

/-- Art. 3(1): unprotected data (open data) are outside Chapter II. -/
theorem unprotected_outside (d : DataHolding) (h : d.grounds = []) : chapterIIApplies d = false := by
  simp [chapterIIApplies, h]

/-! ### Art. 4: exclusive arrangements -/

/-- Art. 4: an arrangement granting an exclusive right to re-use protected data. -/
structure ExclusiveArrangement where
  /-- Art. 4(4): first day of exclusivity. -/
  start : Date
  /-- Art. 4(4), 4(6): last day of exclusivity (end of the contract). -/
  lastDay : Date
  /-- Art. 4(6): date the agreement was concluded. -/
  concluded : Date
  /-- Art. 4(2): necessary for a service or product in the general interest that would not
      otherwise be possible. -/
  necessaryForGeneralInterest : Bool
  /-- Art. 4(3): granted by administrative act or contract, under applicable law, transparently
      and without discrimination. -/
  grantedTransparently : Bool
  /-- Art. 4(4), second sentence: the contract lasts as long as the exclusive right. -/
  contractMatches : Bool := true
  /-- Art. 4(5): grant and reasons published online. -/
  published : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(2) and (3): the arrangement meets the conditions of the derogation. -/
def qualifies (a : ExclusiveArrangement) : Bool :=
  a.necessaryForGeneralInterest && a.grantedTransparently

/-- Art. 4(4): at most 12 months, and the contract lasts as long as the right. -/
def durationOk (a : ExclusiveArrangement) : Bool :=
  decide (a.lastDay.toDays < (a.start.addMonths 12).toDays) && a.contractMatches

/-- Art. 4(6): concluded before 23 June 2022. -/
def legacy (a : ExclusiveArrangement) : Bool :=
  decide (a.concluded.toDays < referenceDate.toDays)

/-- Art. 4: date `d` falls within the term of the arrangement. -/
def withinTerm (a : ExclusiveArrangement) (d : Date) : Bool :=
  decide (a.start.toDays ≤ d.toDays) && decide (d.toDays ≤ a.lastDay.toDays)

/-- Art. 38: before 24 September 2023 the prohibition did not apply. -/
def beforeApplication (d : Date) : Bool := decide (d.toDays < applicationDate.toDays)

/-- Art. 4(2) to (5): a qualifying arrangement; Art. 4(4) and (5) bind rights granted from
    24 September 2023. -/
def qualifyingRegime (a : ExclusiveArrangement) : Bool :=
  qualifies a &&
    (decide (a.concluded.toDays < applicationDate.toDays) || (durationOk a && a.published))

/-- Art. 4(6): a non-qualifying arrangement concluded before 23 June 2022, until 24 December
    2024 at the latest. -/
def legacyRegime (a : ExclusiveArrangement) (d : Date) : Bool :=
  !qualifies a && legacy a && decide (d.toDays ≤ legacyExclusiveEnd.toDays)

/-- Art. 4(1) to (6): the exclusive right may be relied on at date `d`. -/
def exclusiveLawfulOn (a : ExclusiveArrangement) (d : Date) : Bool :=
  withinTerm a d && (beforeApplication d || qualifyingRegime a || legacyRegime a d)

/-- Art. 4(4): a right meeting the duration rule ends before the same date 12 months later. -/
theorem durationOk_bound (a : ExclusiveArrangement) (h : durationOk a = true) (d : Date)
    (hd : withinTerm a d = true) : d.toDays < (a.start.addMonths 12).toDays := by
  simp only [durationOk, withinTerm, Bool.and_eq_true, decide_eq_true_eq] at h hd
  omega

/-- Art. 4(1), 4(6): after 24 December 2024 a non-qualifying arrangement is never lawful. -/
theorem nonqualifying_after_legacy (a : ExclusiveArrangement) (hq : qualifies a = false) (d : Date)
    (hd : legacyExclusiveEnd.toDays < d.toDays) : exclusiveLawfulOn a d = false := by
  have hap : applicationDate.toDays < legacyExclusiveEnd.toDays := by decide
  have h1 : beforeApplication d = false := by
    simp only [beforeApplication, decide_eq_false_iff_not]; omega
  have h2 : qualifyingRegime a = false := by simp [qualifyingRegime, hq]
  have h3 : legacyRegime a d = false := by
    have : decide (d.toDays ≤ legacyExclusiveEnd.toDays) = false := by
      simp only [decide_eq_false_iff_not]; omega
    simp [legacyRegime, this]
  simp [exclusiveLawfulOn, h1, h2, h3]

/-- Art. 4(4): a right granted from 24 September 2023 is lawful only within 12 months of its
    start. -/
theorem new_grant_twelve_months (a : ExclusiveArrangement) (d : Date)
    (hc : applicationDate.toDays ≤ a.concluded.toDays) (h : exclusiveLawfulOn a d = true)
    (hd : applicationDate.toDays ≤ d.toDays) : d.toDays < (a.start.addMonths 12).toDays := by
  have href : referenceDate.toDays < applicationDate.toDays := by decide
  have hw : withinTerm a d = true := by
    simp only [exclusiveLawfulOn, Bool.and_eq_true] at h; exact h.1
  have h1 : beforeApplication d = false := by
    simp only [beforeApplication, decide_eq_false_iff_not]; omega
  have h3 : legacyRegime a d = false := by
    have : legacy a = false := by simp only [legacy, decide_eq_false_iff_not]; omega
    simp [legacyRegime, this]
  have h2 : qualifyingRegime a = true := by
    simp only [exclusiveLawfulOn, h1, h3, Bool.false_or, Bool.or_false, Bool.and_eq_true] at h
    exact h.2
  have hdur : durationOk a = true := by
    have : decide (a.concluded.toDays < applicationDate.toDays) = false := by
      simp only [decide_eq_false_iff_not]; omega
    simp only [qualifyingRegime, this, Bool.false_or, Bool.and_eq_true] at h2
    exact h2.2.1
  exact durationOk_bound a hdur d hw

/-! ### Art. 5: conditions for re-use -/

/-- Art. 5(3): ways of granting access that preserve the protected nature of the data. -/
inductive Modality where
  /-- Art. 5(3)(a): data anonymised or modified, aggregated or otherwise disclosure-controlled. -/
  | prepared
  /-- Art. 5(3)(b): remote access within a secure processing environment. -/
  | remoteSecureEnvironment
  /-- Art. 5(3)(c): access within the physical premises of the secure processing environment. -/
  | onPremises
  deriving DecidableEq, Repr

/-- Art. 5: a request for re-use, with the facts relevant to the conditions. -/
structure ReuseRequest where
  /-- Art. 5(3)(a)(i): the data include personal data. -/
  personalData : Bool
  /-- Art. 5(3)(a)(ii): commercially confidential information, trade secrets or IP content. -/
  commerciallyConfidential : Bool
  /-- Art. 5(3)(a)(i): the personal data were anonymised. -/
  anonymised : Bool := false
  /-- Art. 5(3)(a)(ii): the confidential data were modified, aggregated or treated. -/
  disclosureControlled : Bool := false
  /-- Art. 5(3): the modality used. -/
  modality : Modality
  /-- Art. 5(3)(c): remote access can be allowed without jeopardising third parties. -/
  remotePossible : Bool := true
  /-- Art. 5(5): national law provides specific confidentiality safeguards. -/
  nationalSafeguards : Bool := false
  /-- Art. 5(5): the re-user accepted the confidentiality obligation. -/
  confidentialityUndertaking : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(3): the modality preserves the protected nature of the data. -/
def modalityOk (r : ReuseRequest) : Bool :=
  match r.modality with
  | .prepared => (!r.personalData || r.anonymised) && (!r.commerciallyConfidential || r.disclosureControlled)
  | .remoteSecureEnvironment => true
  | .onPremises => !r.remotePossible

/-- Art. 5(3) and (5): re-use can be allowed in accordance with Art. 5(3). -/
def reuseAllowable (r : ReuseRequest) : Bool :=
  modalityOk r && (r.nationalSafeguards || r.confidentialityUndertaking)

/-- Art. 5(6): the public sector body must make best efforts to help the re-user seek consent or
    permission: re-use cannot be allowed under Art. 5(3), there is no GDPR legal basis for
    transmitting the data (`LawfulBasis.lawful`), and help is feasible without disproportionate
    burden. -/
def assistanceDue (r : ReuseRequest) (transmission : EuLaw.GDPR.LawfulBasis.Processing)
    (feasible : Bool) : Bool :=
  !reuseAllowable r && !EuLaw.GDPR.LawfulBasis.lawful transmission && feasible

/-- Art. 5(6): no duty of assistance where re-use can be allowed under Art. 5(3). -/
theorem no_assistance_if_allowable (r : ReuseRequest) (p : EuLaw.GDPR.LawfulBasis.Processing)
    (f : Bool) (h : reuseAllowable r = true) : assistanceDue r p f = false := by
  simp [assistanceDue, h]

/-- Art. 5(3)(c): on-premises access is never an option when remote access is possible. -/
theorem onPremises_needs_remote_impossible (r : ReuseRequest) (h : r.modality = .onPremises)
    (hr : r.remotePossible = true) : reuseAllowable r = false := by
  simp [reuseAllowable, modalityOk, h, hr]

/-- Art. 5(9) to (14): an intended transfer of non-personal protected data to a third country. -/
structure ThirdCountryTransfer where
  /-- Art. 5(9): intention and purpose stated when requesting re-use. -/
  informedAtRequest : Bool
  /-- Art. 5(9): re-use under Art. 5(6) (consent or permission route). -/
  viaPermissionRoute : Bool := false
  /-- Art. 5(9): the affected legal person gave permission for the transfer. -/
  holderPermission : Bool := false
  /-- Art. 5(10): non-personal confidential data or data protected by IP rights. -/
  confidentialOrIP : Bool := true
  /-- Art. 5(12): the third country is designated by an implementing act. -/
  designatedCountry : Bool := false
  /-- Art. 5(10)(a): commitment to comply with Art. 5(7) and (8) after transfer. -/
  committedToCompliance : Bool := false
  /-- Art. 5(10)(b): acceptance of the jurisdiction of the courts of the Member State. -/
  acceptsJurisdiction : Bool := false
  /-- Art. 5(13): the data are deemed highly sensitive by a specific Union act. -/
  highlySensitive : Bool := false
  /-- Art. 5(13): the special conditions of the delegated act are met. -/
  specialConditionsMet : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(9), (10), (13), (14): the transfer may take place. -/
def transferAllowed (t : ThirdCountryTransfer) : Bool :=
  t.informedAtRequest && (!t.viaPermissionRoute || t.holderPermission) &&
    (!t.confidentialOrIP || t.designatedCountry || (t.committedToCompliance && t.acceptsJurisdiction)) &&
    (!t.highlySensitive || t.specialConditionsMet)

/-- Art. 5(10), (12): to a designated country no contractual commitments are needed. -/
theorem designated_no_commitments (t : ThirdCountryTransfer) (hd : t.designatedCountry = true) :
    transferAllowed t =
      transferAllowed { t with committedToCompliance := false, acceptsJurisdiction := false } := by
  simp [transferAllowed, hd]

/-- Art. 5(9): without prior information at request time no transfer is allowed. -/
theorem transfer_needs_information (t : ThirdCountryTransfer) (h : t.informedAtRequest = false) :
    transferAllowed t = false := by
  simp [transferAllowed, h]

/-! ### Art. 6: fees -/

/-- Art. 6(5): categories of costs. -/
inductive CostCategory where
  /-- Art. 6(5)(a): reproduction, provision and dissemination. -/
  | reproduction
  /-- Art. 6(5)(b): clearance of rights. -/
  | rightsClearance
  /-- Art. 6(5)(c): anonymisation or other preparation (Art. 5(3)). -/
  | anonymisation
  /-- Art. 6(5)(d): maintenance of the secure processing environment. -/
  | secureEnvironment
  /-- Art. 6(5)(e): acquisition of the right to allow re-use from third parties. -/
  | rightsAcquisition
  /-- Art. 6(5)(f): assisting re-users in seeking consent or permission. -/
  | consentAssistance
  /-- Any other cost (e.g. a return on investment), not chargeable. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(5): the costs of categories (a) to (f) may be recovered. -/
def CostCategory.eligible : CostCategory → Bool
  | .other => false
  | _ => true

/-- Art. 6(5): a necessary cost, in cents. -/
structure Cost where
  /-- Art. 6(5): category of the cost. -/
  category : CostCategory
  /-- Amount in cents. -/
  cents : Nat
  deriving DecidableEq, Repr

/-- Art. 6(5): the highest fee, the sum of the eligible necessary costs (cents). -/
def feeCap : List Cost → Nat
  | [] => 0
  | c :: cs => (if c.category.eligible then c.cents else 0) + feeCap cs

/-- Art. 6(5): the fee stays within the cost cap. -/
def feeLawful (costs : List Cost) (fee : Nat) : Bool := decide (fee ≤ feeCap costs)

/-- Art. 6(5): an additional cost never lowers the cap. -/
theorem feeCap_cons (c : Cost) (cs : List Cost) : feeCap cs ≤ feeCap (c :: cs) := by
  simp only [feeCap]; omega

/-- Art. 6(5): costs outside (a) to (f) do not count. -/
theorem other_cost_ignored (n : Nat) (cs : List Cost) :
    feeCap (⟨.other, n⟩ :: cs) = feeCap cs := by
  simp [feeCap, CostCategory.eligible]

/-- Art. 6(4): re-use free of charge is always within the cap. -/
theorem free_always_lawful (cs : List Cost) : feeLawful cs 0 = true := by
  simp [feeLawful]

/-! ### Art. 9: time limit for decisions -/

/-- Art. 9(1), second subparagraph: the maximum extension, 30 days. -/
def maxExtensionDays : Nat := 30

/-- Art. 9(1): handling of a request for re-use. -/
structure RequestHandling where
  /-- Art. 9(1): date of receipt of the request. -/
  received : Date
  /-- Art. 9(1): a shorter national time limit, in days, if any. -/
  nationalDays : Option Nat := none
  /-- Art. 9(1): the request is exceptionally extensive and complex. -/
  exceptional : Bool := false
  /-- Art. 9(1): the applicant was notified of the extension and its reasons. -/
  extensionNotified : Bool := false
  /-- Art. 9(1): extension claimed, in days. -/
  extensionDays : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 9(1): the extension actually available, capped at 30 days. -/
def effectiveExtension (r : RequestHandling) : Nat :=
  if r.exceptional && r.extensionNotified then min r.extensionDays maxExtensionDays else 0

/-- Art. 9(1): the Union time limit (day number): two months from receipt plus the extension,
    moved to the next working day. -/
def unionDeadline (hol : List Date) (received : Date) (ext : Nat) : Nat :=
  nextWorkingDay hol ((Period.months 2).lastDay received + ext)

/-- Art. 9(1): the decision deadline (day number), a shorter national limit prevailing. -/
def decisionDeadline (hol : List Date) (r : RequestHandling) : Nat :=
  match r.nationalDays with
  | some n => min (periodEnd hol r.received (.days n)) (unionDeadline hol r.received (effectiveExtension r))
  | none => unionDeadline hol r.received (effectiveExtension r)

/-- Art. 9(1): national law may shorten, never lengthen, the Union time limit. -/
theorem decision_le_union (hol : List Date) (r : RequestHandling) :
    decisionDeadline hol r ≤ unionDeadline hol r.received (effectiveExtension r) := by
  unfold decisionDeadline
  cases r.nationalDays with
  | none => exact Nat.le_refl _
  | some n => exact Nat.min_le_right _ _

/-- Art. 9(1): the extension never exceeds 30 days. -/
theorem extension_le_30 (r : RequestHandling) : effectiveExtension r ≤ 30 := by
  unfold effectiveExtension maxExtensionDays
  split <;> omega

/-- Art. 9(1): a longer extension never shortens the time limit. -/
theorem unionDeadline_mono (hol : List Date) (d : Date) {e f : Nat} (h : e ≤ f) :
    unionDeadline hol d e ≤ unionDeadline hol d f :=
  nextWorkingDay_mono hol (by omega)

/-- Art. 9(1): the Union time limit is never shorter than two months. -/
theorem unionDeadline_ge_two_months (hol : List Date) (d : Date) (e : Nat) :
    (d.addMonths 2).toDays ≤ unionDeadline hol d e := by
  have := le_nextWorkingDay hol ((Period.months 2).lastDay d + e)
  simp only [unionDeadline, Period.lastDay] at *
  omega

/-- Art. 9(1): without a valid extension the Union limit is two months (next working day). -/
theorem no_extension_without_notice (r : RequestHandling) (h : r.extensionNotified = false) :
    effectiveExtension r = 0 := by
  simp [effectiveExtension, h]

/-! ## Chapter III: data intermediation services (Arts. 10 to 15, 37) -/

/-- Arts. 11(2), 11(3), 19(1) to (3): Member States (`GDPR.LawfulBasis.MemberState`). -/
abbrev MemberState := EuLaw.GDPR.LawfulBasis.MemberState

/-- Arts. 11(2), 11(3), 19(1) to (3): establishment of a provider or entity. -/
structure Establishment where
  /-- Arts. 11(2), 19(1), 19(2): Member State of the (main) establishment in the Union. -/
  mainEstablishment : Option MemberState
  /-- Arts. 11(3), 19(3): Member State of the designated legal representative. -/
  legalRepresentative : Option MemberState := none
  deriving DecidableEq, Repr

/-- Arts. 11(2), 11(3), 19(1) to (3): the Member State with jurisdiction (where a data altruism
    entity applies for registration). -/
def jurisdiction (e : Establishment) : Option MemberState :=
  match e.mainEstablishment with
  | some m => some m
  | none => e.legalRepresentative

/-- Art. 14(5): a provider not established in the Union without a legal representative may
    have its service postponed or suspended. -/
def suspendableForNoRepresentative (e : Establishment) : Bool :=
  e.mainEstablishment.isNone && e.legalRepresentative.isNone

/-- Arts. 11(3), 14(5): without establishment or legal representative there is no
    jurisdiction, and the service may be suspended. -/
theorem no_jurisdiction_suspendable (e : Establishment) (h : jurisdiction e = none) :
    suspendableForNoRepresentative e = true := by
  unfold jurisdiction at h
  unfold suspendableForNoRepresentative
  cases hm : e.mainEstablishment with
  | some m => simp [hm] at h
  | none => simp [hm] at h; simp [h]

/-- Art. 11(6): items of the notification. -/
structure Notification where
  /-- Art. 11(6)(a): name. -/
  name : Bool := true
  /-- Art. 11(6)(b): legal status, form, ownership, subsidiaries, registration number. -/
  legalStatus : Bool := true
  /-- Art. 11(6)(c): address of the main establishment, branches or legal representative. -/
  address : Bool := true
  /-- Art. 11(6)(d): public website. -/
  website : Bool := true
  /-- Art. 11(6)(e): contact persons and details. -/
  contacts : Bool := true
  /-- Art. 11(6)(f): description of the service and its Art. 10 categories. -/
  description : List Category := [.holdersToUsers]
  /-- Art. 11(6)(g): estimated start date, needed only if different from the notification date. -/
  startDate : Option Date := none
  /-- Art. 11(6)(g): the activity starts later than the notification. -/
  startsLater : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(6): the notification is duly and fully completed. -/
def Notification.complete (n : Notification) : Bool :=
  n.name && n.legalStatus && n.address && n.website && n.contacts && !n.description.isEmpty &&
    (!n.startsLater || n.startDate.isSome)

/-- Art. 11(4): the provider may start once it has notified; Chapter III binds from Arts. 37 and
    38. -/
def mayOperate (notifiedOn : Option Date) (providingOn2022_06_23 : Bool) (d : Date) : Bool :=
  !chapterIIIBinds providingOn2022_06_23 d ||
    match notifiedOn with
    | some n => decide (n.toDays ≤ d.toDays)
    | none => false

/-- Art. 11(8): last day (day number) for the standardised declaration: one week from the later
    of the complete notification and the request. -/
def declarationDeadline (hol : List Date) (completeOn requestOn : Date) : Nat :=
  periodEnd hol (if completeOn.toDays ≤ requestOn.toDays then requestOn else completeOn) (.weeks 1)

/-- Art. 11(8): the authority always has at least the full week. -/
theorem declaration_after_week (hol : List Date) (c r : Date) :
    c.toDays + 7 ≤ declarationDeadline hol c r ∧ r.toDays + 7 ≤ declarationDeadline hol c r := by
  unfold declarationDeadline
  by_cases hc : c.toDays ≤ r.toDays
  · simp only [hc, ↓reduceIte]
    have h := lastDay_le_periodEnd hol r (.weeks 1)
    simp only [Period.lastDay] at h
    omega
  · simp only [hc, ↓reduceIte]
    have h := lastDay_le_periodEnd hol c (.weeks 1)
    simp only [Period.lastDay] at h
    omega

/-- Arts. 11(12) and 19(7): changes are notified within 14 days of the change. -/
def changeNoticeDeadline (hol : List Date) (changed : Date) : Nat := periodEnd hol changed (.days 14)

/-- Art. 11(13): cessation is notified within 15 days. -/
def cessationNoticeDeadline (hol : List Date) (ceased : Date) : Nat := periodEnd hol ceased (.days 15)

/-- Art. 12(d): grounds for converting data into specific formats. -/
inductive ConversionReason where
  /-- Art. 12(d): to enhance interoperability within and across sectors. -/
  | interoperability
  /-- Art. 12(d): requested by the data user. -/
  | requestedByUser
  /-- Art. 12(d): mandated by Union law. -/
  | unionLaw
  /-- Art. 12(d): harmonisation with international or European data standards. -/
  | standards
  /-- Any other reason (not allowed). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 12: conditions for providing data intermediation services. -/
structure Conditions where
  /-- Art. 12(a): the data are used only to put them at the disposal of data users. -/
  noOtherUse : Bool := true
  /-- Art. 12(a): services provided through a separate legal person (structural separation). -/
  separateLegalPerson : Bool := true
  /-- Art. 12(b): commercial terms depend on the use of other services (prohibited). -/
  pricingTiedToOtherServices : Bool := false
  /-- Art. 12(c): activity data used only to develop the service, available to data holders. -/
  activityDataRestricted : Bool := true
  /-- Art. 12(d): format conversions performed, by reason. -/
  conversions : List ConversionReason := []
  /-- Art. 12(d): an opt-out from conversions is offered. -/
  optOutOffered : Bool := false
  /-- Art. 12(e): additional tools used only at the explicit request or approval. -/
  toolsOnRequest : Bool := true
  /-- Art. 12(f): fair, transparent, non-discriminatory access procedure. -/
  fairAccess : Bool := true
  /-- Art. 12(g): procedures against fraudulent or abusive practices. -/
  antiFraud : Bool := true
  /-- Art. 12(h): continuity in insolvency. -/
  insolvencyContinuity : Bool := true
  /-- Art. 12(i): interoperability with other data intermediation services. -/
  interoperable : Bool := true
  /-- Art. 12(j): measures against unlawful transfer of or access to non-personal data. -/
  transferSafeguards : Bool := true
  /-- Art. 12(k): data holders informed without delay of unauthorised transfer, access, use. -/
  informsHolders : Bool := true
  /-- Art. 12(l): appropriate security, highest for competitively sensitive information. -/
  security : Bool := true
  /-- Art. 12(m): services offered to data subjects. -/
  servesDataSubjects : Bool := false
  /-- Art. 12(m): acting in the data subjects' best interest. -/
  bestInterest : Bool := true
  /-- Art. 12(n): tools for obtaining consent or permissions are provided. -/
  consentTools : Bool := false
  /-- Art. 12(n): third-country jurisdiction specified and tools to give and withdraw. -/
  consentToolsCompliant : Bool := true
  /-- Art. 12(o): a log record of the intermediation activity. -/
  logRecord : Bool := true
  deriving DecidableEq, Repr

/-- Art. 12(d): conversions only for the listed reasons, with an opt-out unless all are
    mandated by Union law. -/
def conversionsOk (c : Conditions) : Bool :=
  c.conversions.all (· != .other) &&
    (c.optOutOffered || c.conversions.all (· == .unionLaw))

/-- Art. 12(a) to (o): all conditions are met. -/
def conditionsMet (c : Conditions) : Bool :=
  c.noOtherUse && c.separateLegalPerson && !c.pricingTiedToOtherServices &&
    c.activityDataRestricted && conversionsOk c && c.toolsOnRequest && c.fairAccess &&
    c.antiFraud && c.insolvencyContinuity && c.interoperable && c.transferSafeguards &&
    c.informsHolders && c.security && (!c.servesDataSubjects || c.bestInterest) &&
    (!c.consentTools || c.consentToolsCompliant) && c.logRecord

/-- Art. 12(a): without a separate legal person the conditions are never met. -/
theorem separation_required (c : Conditions) (h : c.separateLegalPerson = false) :
    conditionsMet c = false := by
  simp [conditionsMet, h]

/-- Art. 12(b): tied pricing always breaches the conditions. -/
theorem tied_pricing_breach (c : Conditions) (h : c.pricingTiedToOtherServices = true) :
    conditionsMet c = false := by
  simp [conditionsMet, h]

/-- Art. 12(d): a conversion mandated by Union law needs no opt-out. -/
theorem unionLaw_conversion_no_optout :
    conversionsOk { conversions := [.unionLaw] } = true := by decide

/-- Art. 12(d): an interoperability conversion needs an opt-out. -/
theorem interoperability_needs_optout :
    conversionsOk { conversions := [.interoperability] } = false ∧
      conversionsOk { conversions := [.interoperability], optOutOffered := true } = true := by
  decide

/-- Arts. 11 and 12: a data intermediation services provider. -/
structure Provider where
  /-- Art. 11(2), (3): establishment. -/
  establishment : Establishment
  /-- Art. 11(1), (6): the notification, if submitted. -/
  notification : Option Notification
  /-- Art. 12: the conditions. -/
  conditions : Conditions
  deriving DecidableEq, Repr

/-- Art. 11(8): the provider is entitled, on request, to the standardised declaration. -/
def declarationDue (p : Provider) : Bool :=
  match p.notification with
  | some n => n.complete
  | none => false

/-- Art. 11(9): the authority confirms compliance with Arts. 11 and 12 (on request), which
    entitles the provider to the label 'data intermediation services provider recognised in the
    Union' and the common logo (Implementing Regulation 2023/1622). -/
def mayUseLabel (p : Provider) : Bool :=
  declarationDue p && conditionsMet p.conditions &&
    !suspendableForNoRepresentative p.establishment

/-- Art. 11(9): the label implies the Art. 12 conditions, including structural separation. -/
theorem label_implies_conditions (p : Provider) (h : mayUseLabel p = true) :
    conditionsMet p.conditions = true := by
  simp only [mayUseLabel, Bool.and_eq_true] at h
  exact h.1.2

/-- Art. 11(8) and (9): the one-week declaration does not entitle to the label. -/
theorem declaration_not_label :
    ∃ p : Provider, declarationDue p = true ∧ mayUseLabel p = false :=
  ⟨⟨⟨some .NL, none⟩, some {}, { separateLegalPerson := false }⟩, by decide, by decide⟩

/-- Art. 14(3), 24(3): days to state views on findings, from receipt of the notification. -/
def viewsPeriodDays : Nat := 30

/-- Art. 14(3), 24(3): last day (day number) to state views. -/
def viewsDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days viewsPeriodDays)

/-- Art. 14(6): the period set to comply with measures may not exceed 30 days. -/
def compliancePeriodValid (days : Nat) : Bool := decide (days ≤ 30)

/-- Art. 14(4): measures of the competent authority. -/
inductive Measure where
  /-- Art. 14(4)(a): financial penalties or proceedings for fines. -/
  | penalties
  /-- Art. 14(4)(b): postponement or suspension until changes are made. -/
  | suspension
  /-- Art. 14(4)(c): cessation of the service. -/
  | cessation
  deriving DecidableEq, Repr

/-- Art. 14(4): the infringement found. -/
structure Infringement where
  /-- Art. 14(4)(c): serious infringement. -/
  serious : Bool
  /-- Art. 14(4)(c): repeated infringement. -/
  repeated : Bool
  /-- Art. 14(4)(c): not remedied despite prior notification under Art. 14(3). -/
  unremediedAfterNotice : Bool
  deriving DecidableEq, Repr

/-- Art. 14(4): the measure is available. -/
def measureAvailable (i : Infringement) : Measure → Bool
  | .cessation => (i.serious || i.repeated) && i.unremediedAfterNotice
  | _ => true

/-- Art. 14(4), second subparagraph: removal from the register is requested once cessation is
    ordered. -/
def removalRequested : Measure → Bool
  | .cessation => true
  | _ => false

/-- Art. 14(4)(c): a single minor infringement never justifies cessation. -/
theorem no_cessation_minor (i : Infringement) (hs : i.serious = false) (hr : i.repeated = false) :
    measureAvailable i .cessation = false := by
  simp [measureAvailable, hs, hr]

/-! ## Chapter IV: data altruism (Arts. 17 to 25) -/

/-- Art. 22(1): date of entry into force of the rulebook delegated act; none is recorded on
    CELLAR on 11 December 2026. -/
def rulebookInForce : Option Date := none

/-- Art. 25(1): date of the implementing act establishing the European data altruism consent
    form; none is recorded on CELLAR on 11 December 2026. -/
def consentFormAdopted : Option Date := none

/-- Art. 18: facts about an entity applying for registration. -/
structure AltruismEntity where
  /-- Art. 18(a): carries out data altruism activities. -/
  altruismActivities : Bool := true
  /-- Art. 18(b): legal person established under national law for objectives of general
      interest. -/
  generalInterestLegalPerson : Bool := true
  /-- Art. 18(c): operates on a not-for-profit basis. -/
  notForProfit : Bool := true
  /-- Art. 18(c): legally independent from any for-profit entity. -/
  independentFromForProfit : Bool := true
  /-- Art. 18(d): data altruism through a functionally separate structure. -/
  functionallySeparate : Bool := true
  /-- Not required by Art. 18: a separate legal person for the data altruism activities. -/
  separateLegalPerson : Bool := false
  /-- Art. 18(e): complies with the rulebook. -/
  compliesWithRulebook : Bool := false
  /-- Art. 19(1) to (3): establishment. -/
  establishment : Establishment := ⟨some .BE, none⟩
  deriving DecidableEq, Repr

/-- Art. 18(e): compliance with the rulebook is due 18 months after the delegated act enters
    into force. -/
def rulebookComplianceDue (rb : Option Date) (d : Date) : Bool :=
  match rb with
  | some r => decide ((r.addMonths 18).toDays ≤ d.toDays)
  | none => false

/-- Art. 18: the entity qualifies for registration on date `d`. -/
def eligible (rb : Option Date) (e : AltruismEntity) (d : Date) : Bool :=
  e.altruismActivities && e.generalInterestLegalPerson && e.notForProfit &&
    e.independentFromForProfit && e.functionallySeparate &&
    (!rulebookComplianceDue rb d || e.compliesWithRulebook)

/-- Art. 18(e): once due, rulebook compliance stays due. -/
theorem rulebookDue_mono (rb : Option Date) {d d' : Date} (hd : d.toDays ≤ d'.toDays)
    (h : rulebookComplianceDue rb d = true) : rulebookComplianceDue rb d' = true := by
  cases rb with
  | none => simp [rulebookComplianceDue] at h
  | some r =>
    simp only [rulebookComplianceDue, decide_eq_true_eq] at h ⊢
    omega

/-- Art. 18(e): as long as no rulebook is in force, point (e) never bites. -/
theorem no_rulebook_no_duty (e : AltruismEntity) (d : Date) :
    eligible rulebookInForce e d = eligible rulebookInForce { e with compliesWithRulebook := true } d := by
  simp [eligible, rulebookInForce, rulebookComplianceDue]

/-- Arts. 12(a) and 18(d): a data altruism organisation needs only a functionally separate
    structure, whereas a data intermediation service needs a separate legal person. -/
theorem altruism_needs_only_functional_separation :
    eligible rulebookInForce {} ⟨2026, 12, 11⟩ = true ∧
      conditionsMet { separateLegalPerson := false } = false := by decide

/-- Art. 18(c): a for-profit entity can never register. -/
theorem forProfit_ineligible (rb : Option Date) (e : AltruismEntity) (d : Date)
    (h : e.notForProfit = false) : eligible rb e d = false := by
  simp [eligible, h]

/-- Art. 19(4): contents of the application (points (a) to (j)). -/
structure Application where
  /-- Art. 19(4)(a) to (j): the ten items provided, as a count of the items supplied. -/
  itemsProvided : List Nat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
  /-- Art. 19(4)(c): statutes are needed only "where appropriate". -/
  statutesAppropriate : Bool := true
  deriving DecidableEq, Repr

/-- Art. 19(4): all required items are provided (item 3, statutes, only where appropriate). -/
def Application.complete (a : Application) : Bool :=
  [1, 2, 4, 5, 6, 7, 8, 9, 10].all (a.itemsProvided.contains ·) &&
    (!a.statutesAppropriate || a.itemsProvided.contains 3)

/-- Art. 19(5): days in the registration period (12 weeks). -/
def registrationWeeks : Nat := 12

/-- Art. 19(5): last day (day number) to register, 12 weeks after receipt of the application. -/
def registrationDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.weeks registrationWeeks)

/-- Art. 19(5): the authority has at least 84 days. -/
theorem registration_at_least_84_days (hol : List Date) (received : Date) :
    received.toDays + 84 ≤ registrationDeadline hol received := by
  have h := lastDay_le_periodEnd hol received (.weeks registrationWeeks)
  simp only [Period.lastDay, registrationWeeks] at h
  unfold registrationDeadline registrationWeeks
  omega

/-- Art. 19(5): on date `d` the registration is late if not yet made: the application is
    complete, the requirements are met and the last day of the 12 weeks has passed. -/
def registrationDue (hol : List Date) (rb : Option Date) (e : AltruismEntity) (a : Application)
    (received d : Date) : Bool :=
  a.complete && eligible rb e d && decide (registrationDeadline hol received < d.toDays)

/-- Arts. 17(2), 24(5): status of a recognised data altruism organisation. -/
structure AltruismStatus where
  /-- Arts. 17(2), 19(5): registered in the public national register. -/
  registered : Bool
  /-- Art. 24(3): notified of findings of non-compliance. -/
  notifiedOfNonCompliance : Bool := false
  /-- Art. 24(5): still non-compliant after that notification. -/
  stillNonCompliant : Bool := false
  deriving DecidableEq, Repr

/-- Art. 24(5)(b): removal from the national and Union registers. -/
def removed (s : AltruismStatus) : Bool :=
  s.registered && s.notifiedOfNonCompliance && s.stillNonCompliant

/-- Arts. 17(2), 24(5)(a): the label 'data altruism organisation recognised in the Union' may be
    used. -/
def altruismLabel (s : AltruismStatus) : Bool := s.registered && !removed s

/-- Arts. 17(2), 24(5): the label is lost exactly when the organisation is removed. -/
theorem label_lost_iff_removed (s : AltruismStatus) (hr : s.registered = true) :
    altruismLabel s = !removed s := by
  simp [altruismLabel, hr]

/-- Art. 24(5): non-compliance not yet notified does not cost the label. -/
theorem label_kept_before_notice (s : AltruismStatus) (hr : s.registered = true)
    (hn : s.notifiedOfNonCompliance = false) : altruismLabel s = true := by
  simp [altruismLabel, removed, hr, hn]

/-- Arts. 20 and 21: duties of a recognised data altruism organisation. -/
structure AltruismDuties where
  /-- Art. 20(1): full and accurate records (a) to (d). -/
  records : Bool := true
  /-- Art. 20(2): annual activity report. -/
  annualReport : Bool := true
  /-- Art. 21(1): prior information of data subjects or holders. -/
  priorInformation : Bool := true
  /-- Art. 21(2): no use beyond the objectives of general interest; no misleading marketing. -/
  purposeLimited : Bool := true
  /-- Art. 21(3): tools to give and easily withdraw consent or permission. -/
  consentTools : Bool := true
  /-- Art. 21(4): security of non-personal data. -/
  security : Bool := true
  /-- Art. 21(5): data holders informed of unauthorised transfer, access or use. -/
  informsHolders : Bool := true
  /-- Art. 21(6): third-country jurisdiction specified where relevant. -/
  thirdCountrySpecified : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 20 and 21: all duties are met. -/
def AltruismDuties.met (u : AltruismDuties) : Bool :=
  u.records && u.annualReport && u.priorInformation && u.purposeLimited && u.consentTools &&
    u.security && u.informsHolders && u.thirdCountrySpecified

/-- Art. 25(2) to (4): properties of the European data altruism consent form. -/
structure ConsentForm where
  /-- Art. 25(2): modular, customisable for sectors and purposes. -/
  modular : Bool
  /-- Art. 25(3): consent to and withdrawal from a specific operation, as under the GDPR. -/
  gdprConsentAndWithdrawal : Bool
  /-- Art. 25(4): printable on paper and easily understandable. -/
  printable : Bool
  /-- Art. 25(4): electronic, machine-readable form. -/
  machineReadable : Bool
  deriving DecidableEq, Repr

/-- Art. 25(2) to (4): the form meets the Regulation; (3) applies where personal data are
    provided. -/
def ConsentForm.compliant (f : ConsentForm) (personalData : Bool) : Bool :=
  f.modular && (!personalData || f.gdprConsentAndWithdrawal) && f.printable && f.machineReadable

/-- Arts. 2(5), 2(16), 21(3), 25(3): personal data collected on the basis of data altruism may be
    processed at time `t` only while the GDPR consent (`LawfulBasis.Consent`) is in effect. -/
def altruisticProcessingCovered (c : EuLaw.GDPR.LawfulBasis.Consent) (t : Nat) : Bool :=
  c.inEffect t

/-- Arts. 21(3), 25(3): after withdrawal, processing is no longer covered. -/
theorem withdrawal_stops (c : EuLaw.GDPR.LawfulBasis.Consent) (w t : Nat)
    (hw : c.withdrawnAt = some w) (ht : w ≤ t) : altruisticProcessingCovered c t = false := by
  simp only [altruisticProcessingCovered, EuLaw.GDPR.LawfulBasis.Consent.inEffect, hw]
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not, Nat.not_lt]
  right; exact ht

/-! ## Art. 31: international access and transfer -/

/-- Art. 31(2) to (5): a third-country decision or request for non-personal data held in the
    Union. -/
structure ThirdCountryOrder where
  /-- Art. 31(2): based on an international agreement in force with the Union or a Member
      State. -/
  internationalAgreement : Bool
  /-- Art. 31(3): compliance would risk a conflict with Union or national law. -/
  conflictRisk : Bool
  /-- Art. 31(3)(a): the third-country system requires reasons, proportionality, specificity. -/
  reasonedAndSpecific : Bool := false
  /-- Art. 31(3)(b): the addressee's reasoned objection is reviewed by a competent court. -/
  objectionReviewable : Bool := false
  /-- Art. 31(3)(c): the court may take the relevant legal interests duly into account. -/
  interestsWeighed : Bool := false
  /-- Art. 31(5): a request of a third-country administrative authority. -/
  administrative : Bool := false
  /-- Art. 31(5): the request serves law enforcement and secrecy is necessary. -/
  lawEnforcementSecrecy : Bool := false
  deriving DecidableEq, Repr

/-- Art. 31(2) and (3): the addressee may transfer or give access. -/
def mayComply (o : ThirdCountryOrder) : Bool :=
  o.internationalAgreement || !o.conflictRisk ||
    (o.reasonedAndSpecific && o.objectionReviewable && o.interestsWeighed)

/-- Art. 31(5): the data holder must be informed before compliance. -/
def mustInformHolderFirst (o : ThirdCountryOrder) : Bool :=
  o.administrative && !o.lawEnforcementSecrecy

/-- Art. 31(4): no more than the minimum amount of data permissible. -/
def responseProportionate (provided minimum : Nat) : Bool := decide (provided ≤ minimum)

/-- Art. 31(2): an international agreement always allows compliance. -/
theorem agreement_allows (o : ThirdCountryOrder) (h : o.internationalAgreement = true) :
    mayComply o = true := by
  simp [mayComply, h]

/-- Art. 31(3): without agreement, with a conflict risk, a missing review blocks compliance. -/
theorem no_review_blocks (o : ThirdCountryOrder) (ha : o.internationalAgreement = false)
    (hc : o.conflictRisk = true) (hr : o.objectionReviewable = false) : mayComply o = false := by
  simp [mayComply, ha, hc, hr]

/-! ## Non-vacuity -/

/-- Witness: a neutral data marketplace is a data intermediation service subject to Chapter III,
    and a compliant provider established in Ireland may use the label. -/
theorem witness_marketplace :
    chapterIIIApplies ⟨true, true, false, false, false, false⟩ false = true ∧
      mayUseLabel ⟨⟨some .IE, none⟩, some {}, {}⟩ = true := by decide

end EuLaw.Digital.DataGovernance
