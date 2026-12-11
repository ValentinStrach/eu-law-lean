import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Rights
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2016/794: the European Union Agency for Law Enforcement Cooperation (Europol)

Source: OJ L 135, 24.5.2016, p. 53, ELI <https://eur-lex.europa.eu/eli/reg/2016/794/oj>, text
retrieved from CELLAR on 11 December 2026. Version used: the consolidated text
02016R0794-20260111, which incorporates Regulation (EU) 2021/1133 (VIS, M1), Regulation (EU)
2022/991 (the 2022 reform, M2) and Regulation (EU) 2025/2611 of 16 December 2025 (OJ L,
2025/2611, 22.12.2025, M3: migrant smuggling, the European Centre Against Migrant Smuggling,
Art. 9a, and two entries of Annex I). CELLAR also lists Regulation (EU) 2018/1241 (ETIAS) as
amending the Regulation; it is not incorporated in the consolidated version used (Art. 4(1) has
no points (n) to (p)) and its text was not checked; it is not modelled. No amending act dated
after 11 January 2026 is recorded by CELLAR.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 3(1) and Annex I: Europol's objectives cover serious crime affecting two or more Member
  States, terrorism and forms of crime affecting a common interest covered by a Union policy, as
  listed in Annex I (31 forms in the consolidated text, the last being "violation of Union
  restrictive measures", marked M3). Art. 3(2): three kinds of related criminal offences.
* Art. 4(1): the tasks, points (a) to (m), (q) to (z), (ha), (ya), (za); last subparagraph: a
  periodic reporting mechanism so that a Member State informs within 12 months of a proposed
  information alert. Art. 4(5): no coercive measures; staff may support at the request of the
  Member State but never execute investigative measures themselves.
* Art. 6: request by Europol (para. 1), proposal by the Executive Director for a crime concerning
  only one Member State but affecting a common interest (para. 1a); reasons for not acceding
  "preferably within one month", which may be withheld on the two grounds of para. 3; Eurojust
  and, where relevant, the EPPO informed (para. 4).
* Art. 10(1) and (4): one representative per Member State and one of the Commission, each with a
  vote; four-year term. Art. 13(1)-(2): Chairperson for the 18-month Council programme, elected
  by two-thirds of the members. Art. 14(3): at least two ordinary meetings, extraordinary ones at
  the request of the Chairperson, the Commission or one-third of the members.
* Art. 15(1): decisions by a majority of the members, except Art. 11(1)(a) (single programming
  document) and (b) (budget), Art. 13(2), Art. 50(2), Art. 54(8) and Art. 64, which require
  two-thirds of the members (Art. 54(8): "of its members with voting rights"). Art. 15(3): the
  Executive Director does not vote.
* Art. 18(2): the six purposes, points (a) to (f). Art. 18(5): Annex II limits the categories of
  data subjects and data, without prejudice to Art. 8(4), Art. 18(2)(e), Art. 18a, Art. 26(6c)
  and bilateral exchanges where Europol has no access. Art. 18(6): temporary processing to
  determine relevance, at most six months from receipt. Art. 18(6a): pre-analysis to check
  compliance with Art. 18(5), up to 18 months from the moment Europol ascertains that the data
  fall within its objectives, longer in justified cases with the EDPS informed, three years at
  most; non-compliant data are deleted.
* Art. 18a(1)-(6): investigative data outside Annex II: an ongoing specific criminal
  investigation, a request for operational analysis or, exceptionally, cross-checking, and
  Europol's assessment that the analysis is impossible without such data; processing while the
  investigation is supported, storage beyond it on request while judicial proceedings are
  ongoing; third-country data only on an Art. 25(1)(a)-(c) or 25(4a) basis, obtained in a
  criminal investigation and not manifestly disproportionate, shared only within the Union.
* Art. 25(1), (4a), (5), (6): the transfer bases (adequacy decision under Directive 2016/680,
  Art. 218 TFEU agreement, cooperation agreement concluded before 1 May 2017, appropriate
  safeguards authorised by the Management Board, the five derogations of para. 5 not applicable
  to systematic, massive or structural transfers, the rights override for points (d) and (e),
  sets of transfers authorised with the EDPS for at most one year). There is no Art. 25a in the
  consolidated text.
* Art. 30(1), (2), (5): data on victims, witnesses, informants and minors only if strictly
  necessary and proportionate; special categories only if strictly necessary and proportionate,
  for research and innovation or operational purposes, supplementing other data (biometric data
  for unique identification excepted); no selection of a group solely on such data; transfers of
  such data only if required by Union law or strictly necessary in individual cases.
* Art. 31(2): review no later than three years after the start of initial processing, continued
  storage until the following review after another three years, automatic erasure after three
  years without a decision. Art. 31(3): EDPS informed when Art. 30(1) or (2) data are stored for
  more than five years. Art. 31(5)-(6): erasure following the provider, and the four cases where
  data are not erased.
* Art. 36(3)-(4): a request lodged with the national authority is referred to Europol within one
  month of receipt; Europol answers without undue delay and in any case within three months of
  receipt by Europol. Art. 37(1): the same one-month referral for rectification, erasure and
  restriction; Art. 37(3): restriction instead of erasure; Art. 37(4)-(5): who rectifies. The
  consolidated Art. 37 sets no time limit for Europol's reply (the paragraphs after 7 are deleted).
* Art. 47(1)-(2): complaint to the EDPS; national supervisory authority consulted when the
  complaint relates to an Art. 36 or 37 decision.
* Arts. 49(3) and 50: non-contractual liability; Art. 50(2): ultimate responsibility decided by
  the Management Board by two-thirds of its members.
* Art. 77: entry into force on the twentieth day following publication (13 June 2016), application
  from 1 May 2017, Arts. 71 to 73 from 13 June 2016.

## Case law (read on CELLAR in this run)

* Judgment of 5 March 2024, Kočner v Europol, C-755/21 P: Art. 50(1), read in the
  light of recital 57, establishes joint and several liability of Europol and the Member State
  concerned; an individual who shows that unlawful data processing causing damage occurred in the
  course of cooperation between them need not establish to which of them it is attributable
  (paras. 80-81); the ultimate responsibility is then settled under Art. 50(2).

## Assumptions

* Art. 3(1) is read as three alternatives, each limited to the forms of crime in Annex I:
  serious crime affecting at least two Member States, terrorism (in any number of Member States),
  and crime affecting a common interest covered by a Union policy (in any number of Member
  States; Art. 6(1a) confirms the single-State case). Seriousness and common interest are inputs.
* Art. 18(2)(f) (wanted persons) is not covered by an Annex II section; it is read as limited to
  suspects and convicted persons, as its wording says. Research and innovation (point (e)) is
  outside Annex II under Art. 18(5).
* Annex II A (cross-checking) is mapped onto the data categories of Annex II B: personal details,
  identity documents, profession, offences and their means (including legal persons) always;
  physical and forensic characteristics only "where necessary" (A.2(g)). Annex II B: the full list
  of B.2 for suspects and potential offenders; for victims, witnesses and informants the points
  (a) to (c)(iii) and their role-specific data, the rest only if necessary; for contacts and
  associates the B.2 data only if necessary, and for contacts and associates of contacts only the
  type and nature of the contact. A contact who becomes a suspect is in two categories (B.7).
* Periods (Arts. 4(1), 6(3), 18(6), 18(6a), 31(2), 36(3)-(4)) are counted under Regulation
  1182/71 with the holidays as a parameter, through `periodEnd`. The three-year maximum of
  Art. 18(6a) runs from the same moment as the 18 months. The "following review" of Art. 31(2)
  runs three years from the date of the previous decision on continued storage; a decision taken
  after the period has expired cannot revive erased data. The five years of Art. 31(3) and the one
  year of Art. 25(6) are compared on calendar days, without extension to a working day.
* Art. 36(4): for a request made directly to Europol, the three months run from its receipt by
  Europol.
* Art. 50: the judgment C-755/21 P interprets Art. 50(1) in its wording before Regulation
  2022/991, which now refers to Art. 65 of Regulation 2018/1725 and Art. 56 of Directive 2016/680;
  the model assumes that the joint and several liability it found continues to apply, Art. 50(2)
  being unchanged.
* Majorities are counted on the members of the Management Board (absent members count against);
  the number of Member States represented is a parameter (the territorial application of the
  Regulation is not modelled).
-/

namespace EuLaw.Security.Europol

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Objectives (Art. 3, Annex I) -/

/-- Annex I: the forms of crime referred to in Art. 3(1). -/
inductive CrimeForm where
  | terrorism | organisedCrime | drugTrafficking | moneyLaundering | nuclearRadioactive
  | migrantSmuggling | traffickingInHumanBeings | motorVehicleCrime | murderGrievousBodilyInjury
  | humanOrgansTissue | kidnappingHostageTaking | racismXenophobia | robberyAggravatedTheft
  | culturalGoods | swindlingFraud | unionFinancialInterests | insiderDealingMarketManipulation
  | racketeeringExtortion | counterfeitingProductPiracy | forgeryAdministrativeDocuments
  | forgeryMoneyMeansOfPayment | computerCrime | corruption | armsAmmunitionExplosives
  | endangeredAnimalSpecies | endangeredPlantSpecies | environmentalCrime | hormonalSubstances
  | sexualAbuseExploitation | genocideCrimesAgainstHumanityWarCrimes
  | violationOfRestrictiveMeasures
  deriving DecidableEq, Repr

/-- Annex I: the full list, in the order of the consolidated text. -/
def annexI : List CrimeForm :=
  [.terrorism, .organisedCrime, .drugTrafficking, .moneyLaundering, .nuclearRadioactive,
   .migrantSmuggling, .traffickingInHumanBeings, .motorVehicleCrime, .murderGrievousBodilyInjury,
   .humanOrgansTissue, .kidnappingHostageTaking, .racismXenophobia, .robberyAggravatedTheft,
   .culturalGoods, .swindlingFraud, .unionFinancialInterests, .insiderDealingMarketManipulation,
   .racketeeringExtortion, .counterfeitingProductPiracy, .forgeryAdministrativeDocuments,
   .forgeryMoneyMeansOfPayment, .computerCrime, .corruption, .armsAmmunitionExplosives,
   .endangeredAnimalSpecies, .endangeredPlantSpecies, .environmentalCrime, .hormonalSubstances,
   .sexualAbuseExploitation, .genocideCrimesAgainstHumanityWarCrimes,
   .violationOfRestrictiveMeasures]

/-- Annex I: the entries marked as inserted or replaced by Regulation 2025/2611 (M3). -/
def CrimeForm.markedM3 : CrimeForm → Bool
  | .migrantSmuggling | .violationOfRestrictiveMeasures => true
  | _ => false

/-- Annex I lists 31 forms of crime, every form of the model exactly once. -/
theorem annexI_length : annexI.length = 31 := by decide

/-- Annex I: every form of the model is listed. -/
theorem annexI_complete (f : CrimeForm) : f ∈ annexI := by
  cases f <;> decide

/-- Art. 3(1): a criminal offence, described by the facts relevant to Europol's competence. -/
structure Offence where
  /-- Annex I: the form of crime. -/
  form : CrimeForm
  /-- Art. 3(1): the crime is serious (an input). -/
  serious : Bool
  /-- Art. 3(1): number of Member States affected. -/
  statesAffected : Nat
  /-- Art. 3(1): the crime affects a common interest covered by a Union policy (an input). -/
  commonInterest : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the offence falls within Europol's objectives. -/
def Offence.withinObjectives (o : Offence) : Bool :=
  o.form == .terrorism || (o.serious && decide (2 ≤ o.statesAffected)) || o.commonInterest

/-- Art. 3(2)(a) to (c): the links that make an offence a related criminal offence. -/
inductive RelatedLink where
  /-- (a) committed to procure the means of perpetrating acts within Europol's competence. -/
  | procureMeans
  /-- (b) committed to facilitate or perpetrate such acts. -/
  | facilitateOrPerpetrate
  /-- (c) committed to ensure the impunity of those committing such acts. -/
  | ensureImpunity
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): Europol is competent for the offence itself or, through one of the links of
    Art. 3(2), for an offence related to a principal offence within its objectives. -/
def competent (o : Offence) (related : Option (RelatedLink × Offence)) : Bool :=
  o.withinObjectives ||
    match related with
    | some (_, p) => p.withinObjectives
    | none => false

/-- Art. 3(1): serious crime affecting two or more Member States is within the objectives. -/
theorem serious_crossBorder_within (o : Offence) (hs : o.serious = true)
    (h2 : 2 ≤ o.statesAffected) : o.withinObjectives = true := by
  simp [Offence.withinObjectives, hs, h2]

/-- Art. 3(1): the objectives are monotone in the number of Member States affected. -/
theorem within_mono_states (f : CrimeForm) (s c : Bool) {a b : Nat} (hab : a ≤ b)
    (h : (Offence.mk f s a c).withinObjectives = true) :
    (Offence.mk f s b c).withinObjectives = true := by
  simp only [Offence.withinObjectives] at h ⊢
  have hm : decide (2 ≤ a) = true → decide (2 ≤ b) = true := by
    simp only [decide_eq_true_eq]; omega
  revert h hm
  generalize (f == CrimeForm.terrorism) = x
  generalize decide (2 ≤ a) = y
  generalize decide (2 ≤ b) = z
  cases x <;> cases s <;> cases c <;> cases y <;> cases z <;> decide

/-- Art. 3(1), counterexample: a serious crime affecting a single Member State that affects no
    common interest is outside the objectives. -/
theorem single_state_outside :
    ({ form := .robberyAggravatedTheft, serious := true, statesAffected := 1,
       commonInterest := false } : Offence).withinObjectives = false := by decide

/-- Art. 3(2): an offence committed to ensure impunity for a cross-border drug trafficking
    offence is within Europol's competence even if it is itself purely national. -/
theorem related_offence_example :
    competent { form := .corruption, serious := false, statesAffected := 1,
                commonInterest := false }
      (some (.ensureImpunity, { form := .drugTrafficking, serious := true, statesAffected := 3,
                                commonInterest := false })) = true := by decide

/-! ## Tasks (Art. 4) -/

/-- Art. 4(1), first subparagraph: the tasks, by point (points (n) to (p) do not appear in the
    consolidated text). -/
inductive Task where
  | a | b | c | d | e | f | g | h | ha | i | j | k | l | m
  | q | r | s | t | u | v | w | x | y | ya | z | za
  deriving DecidableEq, Repr

/-- Art. 4(1): the list of tasks in the order of the text. -/
def tasks : List Task :=
  [.a, .b, .c, .d, .e, .f, .g, .h, .ha, .i, .j, .k, .l, .m,
   .q, .r, .s, .t, .u, .v, .w, .x, .y, .ya, .z, .za]

/-- Art. 4(1): 26 points of tasks in the consolidated text. -/
theorem tasks_length : tasks.length = 26 := by decide

/-- Art. 4(1), last subparagraphs: the 12 months within which a Member State informs the other
    Member States and Europol of the outcome of a proposed information alert (point (t)). -/
def alertOutcomeDeadline (hol : List Date) (proposed : Date) : Nat :=
  periodEnd hol proposed (.months 12)

/-- Art. 4(5): what Europol staff may do during investigative measures of a Member State. -/
inductive StaffAction where
  | facilitateExchange | analyticalOperationalSupport | presentDuringMeasure
  | executeInvestigativeMeasure | coerciveMeasure
  deriving DecidableEq, Repr

/-- Art. 4(5): staff support only at the request of the competent authorities and in accordance
    with national law; never coercive measures, never execution of investigative measures. -/
def staffMay (requestedUnderNationalLaw : Bool) : StaffAction → Bool
  | .executeInvestigativeMeasure | .coerciveMeasure => false
  | _ => requestedUnderNationalLaw

/-- Art. 4(5): no request makes coercive measures or the execution of investigative measures
    available to Europol staff. -/
theorem no_coercion (r : Bool) :
    staffMay r .coerciveMeasure = false ∧ staffMay r .executeInvestigativeMeasure = false :=
  ⟨rfl, rfl⟩

/-! ## Initiation of criminal investigations (Art. 6) -/

/-- Art. 6(1): Europol may request the Member States concerned to initiate, conduct or
    coordinate an investigation into a crime within its objectives. -/
def mayRequestInitiation (o : Offence) : Bool := o.withinObjectives

/-- Art. 6(1a): the Executive Director may propose an investigation into a crime concerning only
    one Member State but affecting a common interest covered by a Union policy. -/
def mayProposeInitiation (o : Offence) : Bool := o.statesAffected == 1 && o.commonInterest

/-- Art. 6(1a) and Art. 3(1): a crime eligible for a proposal is within the objectives, so a
    request under Art. 6(1) is also available. -/
theorem proposal_within (o : Offence) (h : mayProposeInitiation o = true) :
    mayRequestInitiation o = true := by
  simp only [mayProposeInitiation, Bool.and_eq_true] at h
  simp [mayRequestInitiation, Offence.withinObjectives, h.2]

/-- Art. 6(3)(a) and (b): grounds on which the reasons for not acceding may be withheld. -/
inductive WithholdGround where
  /-- (a) contrary to the essential interests of the security of the Member State. -/
  | essentialSecurity
  /-- (b) jeopardises an ongoing investigation or the safety of an individual. -/
  | investigationOrSafety
  deriving DecidableEq, Repr

/-- Art. 6: the two kinds of initiative. -/
inductive Initiative where
  /-- Art. 6(1): request by Europol. -/
  | request
  /-- Art. 6(1a): proposal by the Executive Director. -/
  | proposal
  deriving DecidableEq, Repr

/-- Art. 6(3): reasons are owed when a Member State does not accede to a request under
    Art. 6(1) and no withholding ground applies (no such duty for a proposal under Art. 6(1a)). -/
def reasonsDue (i : Initiative) (refused : Bool) (grounds : List WithholdGround) : Bool :=
  i == .request && refused && grounds.isEmpty

/-- Art. 6(3): the reasons are given "preferably within one month of receipt of the request", a
    target date, not a validity condition. -/
def reasonsPreferredBy (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 6(4): bodies Europol informs immediately of requests, proposals and decisions. -/
inductive Body where
  | eurojust | eppo
  deriving DecidableEq, Repr

/-- Art. 6(4): Eurojust always, the EPPO where relevant. -/
def toInform (eppoRelevant : Bool) : List Body :=
  if eppoRelevant then [.eurojust, .eppo] else [.eurojust]

/-- Art. 6(4): Eurojust is always informed. -/
theorem eurojust_always (b : Bool) : Body.eurojust ∈ toInform b := by
  cases b <;> decide

/-! ## Purposes, data subjects and data (Art. 18, Annex II) -/

/-- Art. 18(2)(a) to (f): the purposes for which personal data may be processed. -/
inductive Purpose where
  | crossChecking | strategicThematic | operationalAnalysis | exchange
  | researchInnovation | publicWanted
  deriving DecidableEq, Repr

/-- Annex II B.1(a) to (f) (and A.1(a), (b)): categories of data subjects. -/
inductive Subject where
  | suspectOrConvicted | potentialOffender | witness | victim | contactOrAssociate | informant
  deriving DecidableEq, Repr

/-- Art. 18(5) and Annex II A.1, B.1, with Art. 18(2)(e) and (f): the categories of data subjects
    allowed for each purpose. -/
def annexIISubjectAllowed : Purpose → Subject → Bool
  | .crossChecking, s => s == .suspectOrConvicted || s == .potentialOffender
  | .strategicThematic, _ | .operationalAnalysis, _ | .exchange, _ => true
  | .researchInnovation, _ => true
  | .publicWanted, s => s == .suspectOrConvicted

/-- Art. 18(5): the cases in which Annex II does not limit the processing. -/
inductive AnnexIIDerogation where
  /-- Art. 8(4): bilateral exchanges of liaison officers. -/
  | liaisonExchange
  /-- Art. 18a: investigative data. -/
  | investigativeData
  /-- Art. 26(6c): exchanges between competent authorities and private parties. -/
  | privatePartyExchange
  /-- Art. 18(5): bilateral exchanges where Europol has no access to the content. -/
  | bilateralNoAccess
  deriving DecidableEq, Repr

/-- Art. 18(5): the data subject may be processed for the purpose. -/
def subjectAllowed (p : Purpose) (s : Subject) (d : Option AnnexIIDerogation) : Bool :=
  d.isSome || annexIISubjectAllowed p s

/-- Art. 18(2)(a) and Annex II A.1: witnesses are never cross-checked without a derogation. -/
theorem no_crossCheck_of_witness : subjectAllowed .crossChecking .witness none = false := by
  decide

/-- Annex II B.2 (and A.2, A.3): categories of personal data. -/
inductive DataCat where
  /-- B.2(a) personal details. -/
  | personalDetails
  /-- B.2(b) physical description. -/
  | physicalDescription
  /-- B.2(c)(i) to (iii) identity documents and identification numbers. -/
  | identityDocuments
  /-- B.2(c)(iv) and (v) images, fingerprints, DNA profile and other forensic data. -/
  | appearanceForensic
  /-- B.2(d) occupation and skills. -/
  | occupation
  /-- B.2(e) economic and financial information. -/
  | financial
  /-- B.2(f) behavioural data. -/
  | behavioural
  /-- B.2(g) contacts and associates, including the type and nature of the contact. -/
  | contacts
  /-- B.2(h) means of communication. -/
  | communication
  /-- B.2(i) means of transport. -/
  | transport
  /-- B.2(j) information relating to criminal conduct. -/
  | criminalConduct
  /-- B.2(k) references to other information systems. -/
  | otherSystems
  /-- B.2(l) information on associated legal persons. -/
  | legalPersons
  /-- B.4 to B.6: data specific to the role of victim, witness or informant. -/
  | roleSpecific
  deriving DecidableEq, Repr

/-- Annex II A.2 and A.3 (cross-checking): data allowed; physical and forensic characteristics
    only where necessary (A.2(g)). -/
def crossCheckDataAllowed (c : DataCat) (necessary : Bool) : Bool :=
  match c with
  | .personalDetails | .identityDocuments | .occupation | .criminalConduct | .legalPersons => true
  | .physicalDescription | .appearanceForensic => necessary
  | _ => false

/-- Annex II B.2 to B.6: data allowed on a data subject for analyses and exchanges; `necessary`
    stands for "reason to assume that they are required for the analysis". -/
def analysisDataAllowed (s : Subject) (c : DataCat) (necessary : Bool) : Bool :=
  match s with
  | .suspectOrConvicted | .potentialOffender => c != .roleSpecific
  | .victim | .witness | .informant =>
      c == .personalDetails || c == .physicalDescription || c == .identityDocuments ||
        c == .roleSpecific || necessary
  | .contactOrAssociate => necessary && c != .roleSpecific

/-- Annex II B.3(d): on contacts and associates of contacts or associates, only the type and
    nature of their contact or association. -/
def secondDegreeAllowed (c : DataCat) : Bool := c == .contacts

/-- Annex II B.7: a person in several categories; all data allowed under any of them. -/
def multiCategoryAllowed (ss : List Subject) (c : DataCat) (necessary : Bool) : Bool :=
  ss.any (fun s => analysisDataAllowed s c necessary)

/-- Annex II B.7: adding a category never removes data that may be processed. -/
theorem multiCategory_mono (s : Subject) (ss : List Subject) (c : DataCat) (n : Bool)
    (h : multiCategoryAllowed ss c n = true) : multiCategoryAllowed (s :: ss) c n = true := by
  simp only [multiCategoryAllowed, List.any_cons, Bool.or_eq_true] at h ⊢
  exact Or.inr h

/-- Annex II B.4: financial data on a victim require a reason to assume they are needed. -/
theorem victim_financial_needs_reason :
    analysisDataAllowed .victim .financial false = false := by decide

/-- Annex II A.5: data on a case are deleted when proceedings are definitively dropped or the
    person definitively acquitted. -/
def crossCheckDeletionDue (definitivelyDropped definitivelyAcquitted : Bool) : Bool :=
  definitivelyDropped || definitivelyAcquitted

/-! ## Temporary processing and pre-analysis (Art. 18(6), (6a)) -/

/-- Helper for Arts. 18(6a) and 31: a period of `m` months never ends after a period of `n ≥ m`
    months from the same valid event. -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {m n : Nat}
    (hm : 1 ≤ m) (h : m ≤ n) :
    periodEnd hol d (.months m) ≤ periodEnd hol d (.months n) := by
  have h1 : (d.addMonths m).toDays ≤ ((d.addMonths m).addMonths (n - m)).toDays :=
    Date.toDays_le_addMonths (Date.addMonths_valid hd m) (n - m)
  have hk := EuLaw.GDPR.Rights.addMonths_addMonths_key_le d m (n - m)
  rw [Nat.add_sub_cancel' h] at hk
  have h2 : ((d.addMonths m).addMonths (n - m)).toDays ≤ (d.addMonths n).toDays :=
    Date.toDays_le_of_key_le (Date.addMonths_valid (Date.addMonths_valid hd m) (n - m))
      (Date.addMonths_valid hd n) hk
  have h3 := nextWorkingDay_mono hol (Nat.le_trans h1 h2)
  have em : (Period.months m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have en : (Period.months n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  simp only [periodEnd, em, en, ite_true, Period.lastDay]
  omega

/-- Helper for Art. 31(2): a period of `y` years is a period of `12 * y` months. -/
theorem periodEnd_years_eq (hol : List Date) (d : Date) (y : Nat) :
    periodEnd hol d (.years y) = periodEnd hol d (.months (12 * y)) := by
  simp only [periodEnd, Period.twoDaysOrMore, Period.lastDay]
  by_cases hy : y ≥ 1
  · have : 12 * y ≥ 1 := by omega
    simp [hy, this]
  · have : ¬ (12 * y ≥ 1) := by omega
    simp [hy, this]

/-- Art. 18(6): temporary processing to determine relevance ends at most six months after
    receipt. -/
def relevanceCheckEnd (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 6)

/-- Art. 18(6a), second subparagraph: the pre-analysis runs up to 18 months from the moment
    Europol ascertains that the data fall within its objectives, plus `extension` months in
    justified cases, three years at most. -/
def preAnalysisEnd (hol : List Date) (ascertained : Date) (extension : Nat) : Nat :=
  periodEnd hol ascertained (.months (min (18 + extension) 36))

/-- Art. 18(6a), second subparagraph: an extension is lawful only if justified and the EDPS is
    informed. -/
def extensionLawful (extension : Nat) (justified edpsInformed : Bool) : Bool :=
  extension == 0 || (justified && edpsInformed)

/-- Art. 18(6a): without extension, the pre-analysis ends after 18 months. -/
theorem preAnalysis_standard (hol : List Date) (d : Date) :
    preAnalysisEnd hol d 0 = periodEnd hol d (.months 18) := rfl

/-- Art. 18(6a): whatever the extension, the pre-analysis never exceeds three years. -/
theorem preAnalysis_le_three_years (hol : List Date) {d : Date} (hd : d.Valid) (e : Nat) :
    preAnalysisEnd hol d e ≤ periodEnd hol d (.years 3) := by
  rw [periodEnd_years_eq]
  exact periodEnd_months_mono hol hd (by omega) (by omega)

/-- Art. 18(6a): an extension never shortens the pre-analysis below 18 months. -/
theorem preAnalysis_ge_standard (hol : List Date) {d : Date} (hd : d.Valid) (e : Nat) :
    periodEnd hol d (.months 18) ≤ preAnalysisEnd hol d e :=
  periodEnd_months_mono hol hd (by omega) (by omega)

/-- Arts. 18(6) and 18(6a): the six-month relevance check ends no later than the standard
    pre-analysis period running from the same day. -/
theorem relevance_le_preAnalysis (hol : List Date) {d : Date} (hd : d.Valid) :
    relevanceCheckEnd hol d ≤ preAnalysisEnd hol d 0 :=
  periodEnd_months_mono hol hd (by omega) (by omega)

/-- Art. 18(6a), third subparagraph: data found not to comply with Art. 18(5) are deleted. -/
def preAnalysisOutcomeDelete (compliesWithAnnexII : Bool) : Bool := !compliesWithAnnexII

/-! ## Investigative data (Art. 18a) -/

/-- Art. 18a(1)(a) and (6): providers of investigative data. -/
inductive Provider where
  | memberState | eppo | eurojust | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 18a: a request to process investigative data outside the categories of Annex II. -/
structure InvestigativeRequest where
  /-- Art. 18a(1)(a), (6): who provides the data. -/
  provider : Provider
  /-- Art. 18a(1): an ongoing specific criminal investigation within the objectives. -/
  ongoingInvestigation : Bool
  /-- Art. 18a(1)(a)(i), (ii): operational analysis or cross-checking. -/
  purpose : Purpose
  /-- Art. 18a(1)(a)(ii): an exceptional and duly justified case (cross-checking). -/
  exceptionalJustified : Bool := false
  /-- Art. 18a(1)(b): Europol's assessment that the support is impossible without such data. -/
  impossibleOtherwise : Bool
  /-- Art. 18a(6): the third country is covered by Art. 25(1)(a), (b), (c) or 25(4a). -/
  thirdCountryBasis : Bool := false
  /-- Art. 18a(6): obtained in a criminal investigation under national procedural safeguards. -/
  obtainedInInvestigation : Bool := false
  /-- Art. 18a(6), third subparagraph: manifestly disproportionate or obtained in obvious
      violation of fundamental rights. -/
  manifestlyDisproportionate : Bool := false
  deriving DecidableEq, Repr

/-- Art. 18a(1) and (6): Europol may process the investigative data. -/
def mayProcessInvestigative (r : InvestigativeRequest) : Bool :=
  let purposeOk :=
    r.purpose == .operationalAnalysis || (r.purpose == .crossChecking && r.exceptionalJustified)
  let providerOk :=
    match r.provider with
    | .thirdCountry =>
        r.purpose == .operationalAnalysis && r.thirdCountryBasis && r.obtainedInInvestigation &&
          !r.manifestlyDisproportionate
    | _ => true
  r.ongoingInvestigation && purposeOk && r.impossibleOtherwise && providerOk

/-- Art. 18a(3) and (4): investigative data may be kept while Europol supports the investigation
    and, beyond it, on request of the provider (or, with its agreement, of a Member State with a
    related case) only while the judicial proceedings are ongoing. -/
def mayKeepInvestigative (supporting requested proceedingsOngoing : Bool) : Bool :=
  supporting || (requested && proceedingsOngoing)

/-- Art. 18a(6), last subparagraph: third-country investigative data are shared only within the
    Union. -/
def mayShareThirdCountryData (recipientInUnion : Bool) : Bool := recipientInUnion

/-- Art. 18a(3), (4): once support and judicial proceedings have ended, the data cannot be kept. -/
theorem investigative_not_kept_after_proceedings (r : Bool) :
    mayKeepInvestigative false r false = false := by
  cases r <;> rfl

/-- Art. 18a(1)(b): without Europol's assessment of necessity, no processing. -/
theorem investigative_needs_assessment (r : InvestigativeRequest)
    (h : r.impossibleOtherwise = false) : mayProcessInvestigative r = false := by
  simp [mayProcessInvestigative, h]

/-! ## Special categories (Art. 30) -/

/-- Art. 30(1) and (2): sensitivity of the data processed. -/
inductive Sensitivity where
  | ordinary
  /-- Art. 30(1): victims, witnesses, informants, persons under 18. -/
  | vulnerableSubject
  /-- Art. 30(2): racial or ethnic origin, opinions, beliefs, union membership, genetic and
      health data, sex life or sexual orientation. -/
  | special
  /-- Art. 30(2): biometric data for uniquely identifying a natural person. -/
  | biometricIdentification
  deriving DecidableEq, Repr

/-- Art. 30(1) and (2): processing is allowed. `purposeOk` means research and innovation under
    Art. 33a or operational purposes within the objectives. -/
def art30Allowed (s : Sensitivity) (strictlyNecessary purposeOk supplementsOther
    groupSelectedSolelyOnSuchData : Bool) : Bool :=
  match s with
  | .ordinary => true
  | .vulnerableSubject => strictlyNecessary
  | .special => strictlyNecessary && purposeOk && supplementsOther && !groupSelectedSolelyOnSuchData
  | .biometricIdentification => strictlyNecessary && purposeOk && !groupSelectedSolelyOnSuchData

/-- Art. 30(2): special category data that do not supplement other data are never processed. -/
theorem special_must_supplement (n p g : Bool) : art30Allowed .special n p false g = false := by
  cases n <;> cases p <;> rfl

/-! ## Transfers (Art. 25) -/

/-- Art. 25(5)(a) to (e): the derogations. -/
inductive Derogation where
  | vitalInterests | legitimateInterestsOfSubject | immediateSeriousThreat
  | criminalOffences | legalClaims
  deriving DecidableEq, Repr

/-- Art. 25(5), second subparagraph: the rights override applies to points (d) and (e). -/
def Derogation.overridable : Derogation → Bool
  | .criminalOffences | .legalClaims => true
  | _ => false

/-- Art. 25(1), (4a), (5), (6): the basis invoked for a transfer to a third country or an
    international organisation. -/
inductive TransferBasis where
  /-- Art. 25(1)(a): adequacy decision under Art. 36 of Directive 2016/680. -/
  | adequacy
  /-- Art. 25(1)(b): international agreement under Art. 218 TFEU. -/
  | internationalAgreement
  /-- Art. 25(1)(c): cooperation agreement under Art. 23 of Decision 2009/371/JHA. -/
  | cooperationAgreement (concluded : Date)
  /-- Art. 25(4a): Management Board authorisation in the absence of an adequacy decision, with
      safeguards in a binding instrument (a) or found by Europol's assessment (b). -/
  | appropriateSafeguards (adequacyDecisionExists mbAuthorised : Bool)
  /-- Art. 25(5): case-by-case authorisation of the Executive Director. -/
  | derogation (g : Derogation) (systematicMassiveStructural rightsOverride : Bool)
  /-- Art. 25(6): set of transfers authorised by the Management Board in agreement with the EDPS,
      for a period from `start` to `finish`. -/
  | setOfTransfers (g : Derogation) (edpsAgreement : Bool) (start finish : Date)
  deriving DecidableEq, Repr

/-- Art. 25(1)(c): the cut-off for cooperation agreements, 1 May 2017. -/
def cooperationCutoff : Date := ⟨2017, 5, 1⟩

/-- Art. 25(6): an authorisation lasts at most one year (compared on calendar days). -/
def setAuthorisationValid (start finish : Date) : Bool :=
  decide (start.toDays ≤ finish.toDays) && decide (finish.toDays ≤ (Period.years 1).lastDay start)

/-- Art. 25 and Art. 30(5): a transfer. -/
structure Transfer where
  /-- Art. 25(1): necessary for the performance of Europol's tasks. -/
  necessary : Bool
  /-- Art. 25(1): no restriction indicated under Art. 19(2) or (3) prevents it. -/
  restrictionsRespected : Bool
  /-- The basis invoked. -/
  basis : TransferBasis
  /-- Date of the transfer. -/
  date : Date
  /-- Art. 30(5): the data are of the kinds referred to in Art. 30(1) or (2). -/
  specialData : Bool := false
  /-- Art. 30(5): required by Union law or strictly necessary and proportionate in the
      individual case. -/
  specialJustified : Bool := false
  deriving DecidableEq, Repr

/-- Art. 25: the basis supports the transfer. -/
def TransferBasis.valid (b : TransferBasis) (date : Date) : Bool :=
  match b with
  | .adequacy | .internationalAgreement => true
  | .cooperationAgreement c => decide (c.toDays < cooperationCutoff.toDays)
  | .appropriateSafeguards hasAdequacy mb => !hasAdequacy && mb
  | .derogation g sms ro => !sms && !(g.overridable && ro)
  | .setOfTransfers _ edps s f =>
      edps && setAuthorisationValid s f && decide (s.toDays ≤ date.toDays) &&
        decide (date.toDays ≤ f.toDays)

/-- Arts. 25 and 30(5): the transfer is lawful. -/
def Transfer.lawful (t : Transfer) : Bool :=
  t.necessary && t.restrictionsRespected && t.basis.valid t.date &&
    (!t.specialData || t.specialJustified)

/-- Art. 25(1): an unnecessary transfer is never lawful, whatever its basis. -/
theorem unnecessary_unlawful (t : Transfer) (h : t.necessary = false) : t.lawful = false := by
  simp [Transfer.lawful, h]

/-- Art. 25(5), third subparagraph: derogations never cover systematic, massive or structural
    transfers. -/
theorem no_systematic_derogation (g : Derogation) (ro : Bool) (d : Date) :
    (TransferBasis.derogation g true ro).valid d = false := by
  simp [TransferBasis.valid]

/-- Art. 25(1)(c): a cooperation agreement concluded on or after 1 May 2017 is no basis. -/
theorem late_cooperation_agreement (c d : Date) (h : cooperationCutoff.toDays ≤ c.toDays) :
    (TransferBasis.cooperationAgreement c).valid d = false := by
  simp only [TransferBasis.valid, decide_eq_false_iff_not, Nat.not_lt]
  exact h

/-- Art. 25(5), second subparagraph: the rights override does not block derogations (a) to (c). -/
theorem vital_interests_not_overridden (d : Date) :
    (TransferBasis.derogation .vitalInterests false true).valid d = true := rfl

/-! ## Storage and review (Art. 31) -/

/-- Helper for Art. 31(2): the end of storage, given the current deadline and the later
    decisions on continued storage in chronological order. A decision taken in time starts a new
    three-year period; once the deadline has passed, the data are erased. -/
def storageEndFrom (hol : List Date) (deadline : Nat) : List Date → Nat
  | [] => deadline
  | d :: ds =>
      if d.toDays ≤ deadline then storageEndFrom hol (periodEnd hol d (.years 3)) ds else deadline

/-- Art. 31(2): the last day of lawful storage, from the start of initial processing and the
    dates of the decisions on continued storage. -/
def storageEnd (hol : List Date) (start : Date) (reviews : List Date) : Nat :=
  storageEndFrom hol (periodEnd hol start (.years 3)) reviews

/-- Art. 31(6)(a) to (d): cases in which data are not erased. -/
inductive RetentionGround where
  /-- (a) erasure would damage the interests of a data subject requiring protection (data then
      used only with express written consent). -/
  | protectSubject
  /-- (b) accuracy contested, for the period needed to verify it. -/
  | accuracyContested
  /-- (c) proof or legal claims. -/
  | proofOrLegalClaims
  /-- (d) the data subject requests restriction instead of erasure. -/
  | subjectRequestsRestriction
  deriving DecidableEq, Repr

/-- Art. 31(2) and (6): on day `today`, the data must be erased. -/
def mustErase (hol : List Date) (start : Date) (reviews : List Date) (today : Date)
    (grounds : List RetentionGround) : Bool :=
  decide (storageEnd hol start reviews < today.toDays) && grounds.isEmpty

/-- Art. 31(2), last sentence: without any decision, data are erased after three years. -/
theorem storage_without_review (hol : List Date) (s : Date) :
    storageEnd hol s [] = periodEnd hol s (.years 3) := rfl

/-- Art. 31(2): a decision taken after the three years cannot extend storage. -/
theorem late_review_ineffective (hol : List Date) (s d : Date)
    (h : periodEnd hol s (.years 3) < d.toDays) :
    storageEnd hol s [d] = periodEnd hol s (.years 3) := by
  simp only [storageEnd, storageEndFrom]
  split
  · rename_i hc; exact absurd hc (by omega)
  · rfl

/-- Art. 31(2): a timely decision on continued storage keeps the data until three years after
    that decision, which is no earlier than the first deadline. -/
theorem timely_review_extends (hol : List Date) {s d : Date} (hs : s.Valid) (hd : d.Valid)
    (hsd : s ≤ d) (h : d.toDays ≤ periodEnd hol s (.years 3)) :
    storageEnd hol s [d] = periodEnd hol d (.years 3) ∧
      periodEnd hol s (.years 3) ≤ storageEnd hol s [d] := by
  have e : storageEnd hol s [d] = periodEnd hol d (.years 3) := by
    simp only [storageEnd, storageEndFrom]
    split
    · rfl
    · rename_i hc; exact absurd h hc
  refine ⟨e, ?_⟩
  rw [e]
  exact periodEnd_mono hs hd hsd hol (.years 3)

/-- Art. 31(6): a retention ground always prevents erasure. -/
theorem retention_blocks_erasure (hol : List Date) (s : Date) (rs : List Date) (t : Date)
    (g : RetentionGround) (gs : List RetentionGround) :
    mustErase hol s rs t (g :: gs) = false := by
  simp [mustErase]

/-- Art. 31(3): the EDPS is informed when data referred to in Art. 30(1) or (2) are stored for
    more than five years. -/
def edpsInformedOfLongStorage (art30Data : Bool) (start today : Date) : Bool :=
  art30Data && decide ((Period.years 5).lastDay start < today.toDays)

/-- Art. 31(5): when the provider erases the data from its own files, Europol erases them unless
    continued storage is needed on the basis of more extensive information (the provider being
    informed with a justification). -/
def eraseFollowingProvider (providerErased neededOnMoreExtensiveInfo : Bool) : Bool :=
  providerErased && !neededOnMoreExtensiveInfo

/-! ## Data subject rights (Arts. 36, 37, 47) -/

/-- Arts. 36(3) and 37(1): the national authority refers the request to Europol within one month
    of receipt. -/
def referralDeadline (hol : List Date) (receivedByAuthority : Date) : Nat :=
  periodEnd hol receivedByAuthority (.months 1)

/-- Art. 36(4): Europol answers an access request within three months of its receipt by
    Europol. -/
def answerDeadline (hol : List Date) (receivedByEuropol : Date) : Nat :=
  periodEnd hol receivedByEuropol (.months 3)

/-- Art. 36(3)-(4): an access request. -/
structure AccessRequest where
  /-- Art. 36(3): date of receipt by the national authority, if lodged there. -/
  viaAuthority : Option Date
  /-- Art. 36(4): date of receipt by Europol. -/
  receivedByEuropol : Date
  /-- Date of Europol's answer, if any. -/
  answered : Option Date
  deriving DecidableEq, Repr

/-- Art. 36(3): the referral by the national authority was in time (trivially so for a request
    lodged with Europol). -/
def AccessRequest.referralInTime (hol : List Date) (r : AccessRequest) : Bool :=
  match r.viaAuthority with
  | some a => decide (r.receivedByEuropol.toDays ≤ referralDeadline hol a)
  | none => true

/-- Art. 36(4): Europol answered in time. -/
def AccessRequest.answeredInTime (hol : List Date) (r : AccessRequest) : Bool :=
  match r.answered with
  | some d => decide (d.toDays ≤ answerDeadline hol r.receivedByEuropol)
  | none => false

/-- Arts. 36(4) and 12(3) GDPR compared: the GDPR deadline, even extended, never ends after
    Europol's three-month deadline from the same receipt. -/
theorem gdpr_deadline_le_europol (hol : List Date) (r : EuLaw.GDPR.Rights.Request)
    (hr : r.receipt.Valid) : EuLaw.GDPR.Rights.deadline hol r ≤ answerDeadline hol r.receipt :=
  EuLaw.GDPR.Rights.deadline_le_three_months hol r hr

/-- Art. 36(3)-(4): the national referral period ends no later than Europol's answer period
    from the same day. -/
theorem referral_le_answer (hol : List Date) {d : Date} (hd : d.Valid) :
    referralDeadline hol d ≤ answerDeadline hol d :=
  EuLaw.GDPR.Rights.periodEnd_one_le_three hol hd

/-- Art. 36(4): the answer deadline is monotone in the date of receipt. -/
theorem answerDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : answerDeadline hol a ≤ answerDeadline hol b :=
  periodEnd_mono ha hb h hol (.months 3)

/-- Art. 37(4)-(5): sources of the personal data concerned. -/
inductive DataSource where
  | memberState | unionBody | thirdCountry | internationalOrganisation | privateParty
  | publicSource | ownAnalysis
  deriving DecidableEq, Repr

/-- Art. 37(4)-(5): who rectifies, erases or restricts. -/
inductive Rectifier where
  /-- Art. 37(4): Europol, informing the providers where appropriate. -/
  | europol
  /-- Art. 37(5): the Member State concerned, in cooperation with Europol. -/
  | memberStateWithEuropol
  deriving DecidableEq, Repr

/-- Art. 37(4)-(5): the rectifier for each source. -/
def rectifier : DataSource → Rectifier
  | .memberState => .memberStateWithEuropol
  | _ => .europol

/-- Art. 37(3): Europol restricts instead of erasing if there are reasonable grounds to believe
    that erasure could affect the legitimate interests of the data subject. -/
def restrictInsteadOfErase (erasureCouldAffectSubject : Bool) : Bool := erasureCouldAffectSubject

/-- Art. 47(2): the EDPS consults the national supervisory authority when the complaint relates
    to a decision under Art. 36 or 37 (or Arts. 81, 82 of Regulation 2018/1725). -/
def nationalAuthorityConsulted (relatesToAccessOrRectificationDecision : Bool) : Bool :=
  relatesToAccessOrRectificationDecision

/-! ## Liability (Arts. 49, 50; C-755/21 P) -/

/-- Art. 50(1): the possible defendants. -/
inductive Defendant where
  | europol | memberState
  deriving DecidableEq, Repr

/-- Arts. 49(3) and 50(1): a claim for compensation for unlawful data processing. -/
structure DamageClaim where
  /-- An unlawful data processing operation. -/
  unlawfulProcessing : Bool
  /-- Actual damage. -/
  damage : Bool
  /-- A causal link between the processing and the damage. -/
  causalLink : Bool
  /-- The processing occurred in cooperation between Europol and the Member State. -/
  inCooperation : Bool
  /-- The entity to which the processing is shown to be attributable, if any. -/
  attributedTo : Option Defendant
  deriving DecidableEq, Repr

/-- Art. 50(1) as interpreted in C-755/21 P (paras. 80-81): the claim succeeds against the
    defendant if unlawful processing, damage and causation are shown and either the processing
    occurred in cooperation (joint and several liability) or it is attributed to the defendant. -/
def claimSucceeds (c : DamageClaim) (d : Defendant) : Bool :=
  c.unlawfulProcessing && c.damage && c.causalLink && (c.inCooperation || c.attributedTo == some d)

/-- C-755/21 P, para. 81: in cooperation, the individual need not show to which entity the
    processing is attributable; either may be sued for the whole damage. -/
theorem attribution_not_required (c : DamageClaim) (h1 : c.unlawfulProcessing = true)
    (h2 : c.damage = true) (h3 : c.causalLink = true) (hc : c.inCooperation = true)
    (d : Defendant) : claimSucceeds c d = true := by
  simp [claimSucceeds, h1, h2, h3, hc]

/-- Art. 50(1): without damage there is no compensation. -/
theorem no_damage_no_claim (c : DamageClaim) (h : c.damage = false) (d : Defendant) :
    claimSucceeds c d = false := by
  simp [claimSucceeds, h]

/-! ## Management Board (Arts. 10, 11, 13, 14, 15, 50(2), 54(8), 64) -/

/-- Art. 10(1): one representative per Member State and one of the Commission, each voting; the
    Executive Director does not vote (Art. 15(3)). -/
def boardMembers (memberStates : Nat) : Nat := memberStates + 1

/-- Art. 10(4): the term of office of members, in years (extendable). -/
def memberTermYears : Nat := 4

/-- Art. 13(1): the term of the Chairperson and Deputy Chairperson, in months (the Council's
    18-month programme). -/
def chairTermMonths : Nat := 18

/-- Art. 15(1): the majorities. -/
inductive Majority where
  /-- Majority of the members. -/
  | members
  /-- Two-thirds of the members. -/
  | twoThirds
  deriving DecidableEq, Repr

/-- Art. 15(1): decisions of the Management Board by kind. -/
inductive BoardDecision where
  /-- Art. 11(1)(a): single programming document. -/
  | singleProgrammingDocument
  /-- Art. 11(1)(b): annual budget. -/
  | annualBudget
  /-- Art. 13(2): election of the Chairperson and Deputy Chairperson. -/
  | chairElection
  /-- Art. 50(2): ultimate responsibility for compensation. -/
  | compensationResponsibility
  /-- Art. 54(8): proposals to the Council on the Executive Director. -/
  | executiveDirectorProposal
  /-- Art. 64: internal language arrangements. -/
  | languageArrangements
  /-- Any other decision (Art. 15(1)). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 15(1) with Arts. 11(1)(a), (b), 13(2), 50(2), 54(8) and 64: the majority required. -/
def BoardDecision.majority : BoardDecision → Majority
  | .other => .members
  | _ => .twoThirds

/-- Art. 15(1): the smallest number of favourable votes for each majority, out of `m` members. -/
def votesNeeded (m : Nat) : Majority → Nat
  | .members => m / 2 + 1
  | .twoThirds => (2 * m + 2) / 3

/-- Art. 15(1): the decision is adopted with `votesFor` favourable votes out of `m` members. -/
def adopted (m votesFor : Nat) (d : BoardDecision) : Bool :=
  decide (votesNeeded m d.majority ≤ votesFor)

/-- Art. 15(1): `votesNeeded` for a majority of the members is exactly "more than half". -/
theorem votesNeeded_members_iff (m v : Nat) : votesNeeded m .members ≤ v ↔ m < 2 * v := by
  simp only [votesNeeded]; omega

/-- Art. 15(1): `votesNeeded` for two-thirds is exactly "at least two-thirds". -/
theorem votesNeeded_twoThirds_iff (m v : Nat) : votesNeeded m .twoThirds ≤ v ↔ 2 * m ≤ 3 * v := by
  simp only [votesNeeded]; omega

/-- Art. 15(1): a two-thirds majority is always also a majority of the members. -/
theorem twoThirds_implies_majority (m v : Nat) (hm : 1 ≤ m)
    (h : votesNeeded m .twoThirds ≤ v) : votesNeeded m .members ≤ v := by
  simp only [votesNeeded] at h ⊢; omega

/-- Art. 15(1): adoption is monotone in the number of favourable votes. -/
theorem adopted_mono (m : Nat) {v w : Nat} (h : v ≤ w) (d : BoardDecision)
    (ha : adopted m v d = true) : adopted m w d = true := by
  simp only [adopted, decide_eq_true_eq] at ha ⊢; omega

/-- Art. 14(3): an extraordinary meeting is held on the initiative of the Chairperson, at the
    request of the Commission or of at least one-third of the members. -/
def extraordinaryMeeting (m requesting : Nat) (chair commission : Bool) : Bool :=
  chair || commission || decide (m ≤ 3 * requesting)

/-! ## Entry into force and application (Art. 77) -/

/-- Art. 77(1): publication in OJ L 135 of 24 May 2016. -/
def published : Date := ⟨2016, 5, 24⟩

/-- Art. 77(2): date of application. -/
def applicationDate : Date := ⟨2017, 5, 1⟩

/-- Art. 77(2), second subparagraph: Arts. 71 to 73 apply from 13 June 2016. -/
def earlyApplicationDate : Date := ⟨2016, 6, 13⟩

/-- Art. 77(1): entry into force on the twentieth day following publication, the date from
    which Arts. 71 to 73 apply. -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = earlyApplicationDate := by
  decide

/-- Arts. 25(1)(c) and 77(2): the cut-off for cooperation agreements is the date of
    application. -/
theorem cutoff_is_application : cooperationCutoff = applicationDate := rfl

end EuLaw.Security.Europol
