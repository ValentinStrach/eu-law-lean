import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Migration.Qualification

/-!
# Directive (EU) 2024/1346: the Reception Conditions Directive (recast)

Directive (EU) 2024/1346 of the European Parliament and of the Council of 14 May 2024 laying
down standards for the reception of applicants for international protection (recast),
OJ L, 2024/1346, 22.5.2024, ELI <http://data.europa.eu/eli/dir/2024/1346/oj>, CELEX 32024L1346.
It recasts and repeals Directive 2013/33/EU (Art. 36).

## Version used

Consolidated version 02024L1346-20240522 (CELLAR), which includes the corrigendum C1
(OJ L, 2024/90931, 25.11.2025): the transposition list of Art. 35(1) ("Articles 1 to 13, 16 to
29 and 31 to 34 by 12 June 2026") and the heading of Annex I. CELLAR records no amending act.
The consolidated text carries no recitals, so the position of Denmark and Ireland was not read
in this run and is not modelled ("Member States bound by this Directive", Art. 36).
No judgment of the Court of Justice is linked to this Directive by CELLAR; none is cited.
Pending proposals were not checked against their text; none is modelled.

No module for Regulation (EU) 2024/1348 (Asylum Procedure Regulation) exists in this repository:
the moments it defines (making, registration and lodging of an application, the accelerated
procedure of its Art. 42(1), the border procedure of its Art. 43) are inputs here.

## Checked figures and rules

* Art. 2: applicant (point 2), minor below 18 (point 4), unaccompanied minor (point 5).
* Art. 3(1): scope on the territory, at the external border, in the territorial sea or in
  transit zones, if allowed to remain as applicants; family members covered by the application.
  Art. 3(2): not requests for diplomatic or territorial asylum at representations.
* Art. 5(1): standard information no later than three days from the MAKING of the application
  or within the timeframe for its registration under Regulation (EU) 2024/1348. Art. 5(2): in
  writing; oral translation or visual form only for a rare language, if writing in time is
  impossible and the applicant confirms understanding; unaccompanied minors in the presence of
  the representative or provisional representative.
* Art. 6(3): travel document only for serious humanitarian or other imperative reasons
  requiring presence in another State.
* Art. 7(1) and (4): free movement within the State; material reception conditions may depend
  on actual residence in the allocated accommodation.
* Art. 8(2), (3), (5) to (7): geographical area only for swift processing or geographic
  distribution, after national rules (Art. 8(7)), with effective access (Art. 8(3)), lapsing
  otherwise (Art. 8(6)); permission to leave must be granted for urgent and serious family
  reasons or necessary medical treatment unavailable in the area; no permission for necessary
  appointments with authorities and courts.
* Art. 9(1), (3) to (5): residence in a specific place where necessary, for public order or
  risk of absconding; proportionate, reasoned; permission to leave is discretionary (Art. 9(3));
  ex officio judicial review where applied for more than two months, or appeal on request.
* Art. 10(1), (2), (4): detention only on the seven grounds (a) to (g), laid down in national
  law, on an individual assessment, where necessary and less coercive alternatives cannot be
  applied effectively; ground (c) requires prior non-compliance with an Art. 9(1) decision and
  a continuing risk of absconding; ground (e) requires substantiation on objective criteria.
* Art. 11(2): written order with reasons. Art. 11(3): speedy judicial review where ordered by
  an administrative authority, concluded no later than 15 days, in exceptional situations
  21 days, from the beginning of detention (ex officio) or from the launch of proceedings (on
  request); immediate release if not concluded within 21 days.
* Art. 12(1): specialised facilities; in prison only separately from ordinary prisoners.
  Art. 12(5) and Art. 13(6): border derogations not in the cases of Art. 43 of Regulation
  (EU) 2024/1348.
* Art. 13(1): no detention where it would put the health of an applicant with special
  reception needs at serious risk. Art. 13(2): minors only exceptionally, as a last resort,
  after alternatives fail and in their best interests: accompanied minors where the parent or
  primary care-giver is detained, unaccompanied minors where detention safeguards them; never in
  prison or another law-enforcement facility.
* Art. 16(2): access to education no later than two months from LODGING; education outside the
  general system for at most one month.
* Art. 17(1): access to the labour market no later than six months from REGISTRATION, if no
  administrative decision has been taken and the delay is not attributable to the applicant;
  never where the examination was accelerated under Art. 42(1)(a) to (f) of Regulation (EU)
  2024/1348. Art. 17(4)(c): equal treatment on qualifications may be withheld for at least
  three months from registration. Art. 17(9): no withdrawal during an appeal with a right to
  remain until a negative decision on the appeal is notified.
* Art. 19(1): material reception conditions from the making of the application.
  Art. 19(3) and (4): means test and contribution.
* Art. 20(10): different material reception conditions where an Art. 25 assessment is required
  or housing capacities are temporarily exhausted or unavailable.
* Art. 21: after notification of a transfer decision, no entitlement to Arts. 17 to 20 outside
  the Member State where the applicant must be present; health care (Art. 22(1)) is kept.
* Art. 23: in the Member State where the applicant must be present (Art. 17(4) of Regulation
  (EU) 2024/1351), the daily expenses allowance may be reduced or withdrawn on grounds (a) to
  (f) of Art. 23(2); other conditions may be reduced if duly justified and proportionate, and
  withdrawn only on ground (e); reconsideration for grounds (a), (b) and (f) (Art. 23(3));
  nothing before a decision (Art. 23(5)); health care always (Art. 23(4)).
* Art. 24: the eleven categories (a) to (k) more likely to have special reception needs.
* Art. 25(1): assessment completed within 30 days from the making of the application, or within
  the timeframe of Art. 20 of Regulation (EU) 2024/1348 where integrated into that assessment.
* Art. 27(1): provisional representative, and a representative no later than 15 working days
  from the making of the application; delay of ten working days in exceptional situations; not
  needed if the applicant is without any doubt above 18. Art. 27(7): at most 30 unaccompanied
  minors per representative under normal circumstances; up to 50 under Art. 27(1), fifth
  subparagraph. Art. 27(9): unaccompanied minors of 16 or over in adult centres if in their
  best interests.
* Art. 29(3): free legal assistance may be refused for sufficient resources or no tangible
  prospect of success; a remedy before a court lies against a refusal for lack of prospect by
  a non-judicial authority.
* Art. 32(2): contingency plan notified by 12 April 2025, reviewed at least every three years.
* Art. 34: Commission report by 12 June 2028 and at least every five years; Member States'
  information by 12 June 2027 and every three years.
* Art. 35(1) (as corrected): Arts. 1 to 13, 16 to 29 and 31 to 34 transposed by 12 June 2026.
  Art. 36: Directive 2013/33/EU repealed with effect from 12 June 2026 (its own transposition
  deadline, 20 July 2015, Annex I). Art. 37: entry into force on the twentieth day after
  publication (11 June 2024).

## Assumptions

* Time limits run under Regulation (EEC, Euratom) No 1182/71 (`Reg1182_71.periodEnd`), with
  the holidays as input, including Art. 3(4) and (5) of that Regulation. For the 15 and 21 days
  of Art. 11(3), this may postpone the release date past a weekend; whether Art. 3(4) applies
  to a limit on deprivation of liberty is a doubt left to the maintainer.
* Art. 5(1): "no later than three days ... or within the timeframe for its registration" is
  read as two alternative limits; the information is in time if it meets either.
* Art. 9(5): "applied for more than two months" is a duration, computed with Art. 3(2)(c) of
  Regulation 1182/71 (`Period.lastDay`) without the working-day extension.
* Art. 17(1): `firstDecision` is the (negative) administrative decision at first instance; a
  decision taken on the last day of the six months is "taken" within the period. Access due
  before the decision continues during an appeal with a right to remain (Art. 17(9)).
* Art. 17(4)(c): "for at least three months" is read as allowing the restriction during the
  first three months from registration; whether it may last longer is not modelled.
* Art. 27(1), fifth subparagraph: "delayed for ten working days" is read as 15 + 10 = 25
  working days from the making of the application.
* Qualitative duties (proportionality, necessity, best interests, reasons) are Boolean inputs.

Not modelled: Arts. 1, 4, 14, 15, 18, 28, 30, 31, 33 and 38 beyond their mention, the content of
the information and of health care (Arts. 5(1) and 22), the housing standards of Art. 20(1) to
(9), the best-interests factors of Art. 26(2), and the correlation table of Annex II.
-/

namespace EuLaw.Migration.ReceptionConditions

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 32, 34 to 37) -/

/-- Art. 37 (title of the act): adopted on 14 May 2024. -/
def adoptionDate : Date := ⟨2024, 5, 14⟩

/-- Art. 37: published in the Official Journal on 22 May 2024. -/
def publicationDate : Date := ⟨2024, 5, 22⟩

/-- Art. 37: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publicationDate none

/-- Art. 37: the Directive entered into force on 11 June 2024. -/
theorem entryIntoForceDate_eq : entryIntoForceDate = ⟨2024, 6, 11⟩ := by decide

/-- Art. 35(1), first subparagraph (as corrected by C1): transposition by 12 June 2026. -/
def transpositionDate : Date := ⟨2026, 6, 12⟩

/-- Art. 36, first paragraph: Directive 2013/33/EU is repealed with effect from 12 June 2026. -/
def repealDate : Date := ⟨2026, 6, 12⟩

/-- Art. 36 and Annex I: the transposition deadline of the repealed Directive 2013/33/EU. -/
def oldTranspositionDate : Date := ⟨2015, 7, 20⟩

/-- Art. 35(1), first subparagraph (as corrected by C1): the articles to be transposed by
    12 June 2026, namely Arts. 1 to 13, 16 to 29 and 31 to 34. -/
def transposedArticle (n : Nat) : Bool :=
  (1 ≤ n && n ≤ 13) || (16 ≤ n && n ≤ 29) || (31 ≤ n && n ≤ 34)

/-- Art. 35(1): Arts. 14, 15 and 30 (unchanged in substance from Directive 2013/33/EU) and the
    final provisions are outside the transposition list. -/
theorem not_transposed :
    transposedArticle 14 = false ∧ transposedArticle 15 = false ∧
    transposedArticle 30 = false ∧ transposedArticle 35 = false := by decide

/-- Arts. 35 and 36: the instrument governing reception on a given day. -/
inductive Regime where
  /-- Directive 2013/33/EU, before its repeal (Art. 36). -/
  | directive2013_33
  /-- Directive (EU) 2024/1346, from the transposition date (Art. 35(1)). -/
  | directive2024_1346
  deriving DecidableEq, Repr

/-- Arts. 35(1) and 36: the regime on day `d` (for the Member States bound). -/
def regimeOn (d : Date) : Regime :=
  if transpositionDate ≤ d then .directive2024_1346 else .directive2013_33

/-- Arts. 35(1) and 36: the repeal and the transposition deadline fall on the same day. -/
theorem repeal_eq_transposition : repealDate = transpositionDate := rfl

/-- Art. 35(1): the transposition date is the application date of the Qualification Regulation
    (EU) 2024/1347 of the same Pact (`Qualification.applicationDate`). -/
theorem transposition_eq_qualification :
    transpositionDate = Qualification.applicationDate := rfl

/-- Arts. 35 and 37: entry into force precedes the transposition date. -/
theorem entryIntoForce_lt_transposition : entryIntoForceDate < transpositionDate := by decide

/-- Art. 32(2): first contingency plans are notified to the Asylum Agency by 12 April 2025. -/
def contingencyPlanDue : Date := ⟨2025, 4, 12⟩

/-- Art. 32(2): the contingency plan is due before the transposition date. -/
theorem contingency_before_transposition : contingencyPlanDue < transpositionDate := by decide

/-- Art. 32(2): a plan notified on `last` must be reviewed at least every three years
    (computed under Reg 1182/71). -/
def contingencyReviewDue (hol : List Date) (last : Date) : Date :=
  periodEndDate hol last (.years 3)

/-- Art. 34, first paragraph: the latest date of the `n`-th Commission report (12 June 2028,
    then at least every five years). -/
def reportDue (n : Nat) : Date := ⟨2028 + 5 * n, 6, 12⟩

/-- Art. 34, second paragraph: Member States' information on request, by 12 June 2027 and every
    three years thereafter. -/
def informationDue (n : Nat) : Date := ⟨2027 + 3 * n, 6, 12⟩

/-- Art. 34: the first information is due before the first report. -/
theorem first_information_before_report : informationDue 0 < reportDue 0 := by decide

/-! ## Helper on Reg 1182/71 -/

/-- Helper for Arts. 5, 11 and 25: a longer period in days (two days or more) never ends earlier
    under Art. 3 of Regulation 1182/71. -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {m n : Nat} (h2 : 2 ≤ m) (h : m ≤ n) :
    periodEnd hol e (.days m) ≤ periodEnd hol e (.days n) := by
  unfold periodEnd
  have hm : (Period.days m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have hn : (Period.days n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  simp only [hm, hn, ↓reduceIte]
  have hl := nextWorkingDay_mono hol
    (show (Period.days m).lastDay e ≤ (Period.days n).lastDay e by
      simp only [Period.lastDay]; omega)
  exact Nat.max_le.mpr ⟨Nat.le_trans hl (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-! ## Arts. 2 and 3: definitions and scope -/

/-- Art. 2(4): a minor is below the age of 18 years. -/
def isMinor (age : Nat) : Bool := age < 18

/-- Art. 2(5): an unaccompanied minor is a minor not effectively in the care of a responsible
    adult. -/
def isUnaccompaniedMinor (age : Nat) (inCareOfResponsibleAdult : Bool) : Bool :=
  isMinor age && !inCareOfResponsibleAdult

/-- Art. 3(1) and (2): where the application is made. -/
inductive Place where
  /-- Art. 3(1): on the territory. -/
  | territory
  /-- Art. 3(1): at the external border. -/
  | externalBorder
  /-- Art. 3(1): in the territorial sea. -/
  | territorialSea
  /-- Art. 3(1): in a transit zone. -/
  | transitZone
  /-- Art. 3(2): a request for diplomatic or territorial asylum at a representation. -/
  | representation
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): the places covered. -/
def Place.covered : Place → Bool
  | .representation => false
  | _ => true

/-- Art. 2(2) and Art. 3(1): a person making an application. -/
structure Person where
  /-- Art. 2(2): a third-country national or stateless person. -/
  thirdCountryOrStateless : Bool
  /-- Art. 2(1): has made an application for international protection. -/
  madeApplication : Bool
  /-- Art. 2(2): a final decision has been taken on it. -/
  finalDecision : Bool
  /-- Art. 3(1) and (2): where the application was made. -/
  place : Place
  /-- Art. 3(1): allowed to remain on the territory as an applicant. -/
  allowedToRemain : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2): an applicant has made an application not yet finally decided. -/
def Person.isApplicant (p : Person) : Bool :=
  p.thirdCountryOrStateless && p.madeApplication && !p.finalDecision

/-- Art. 3(1) and (2): the Directive applies to the person. -/
def Person.inScope (p : Person) : Bool :=
  p.isApplicant && p.place.covered && p.allowedToRemain

/-- Art. 3(1), second sentence: family members covered by the application under national law. -/
def familyMemberInScope (applicant : Person) (coveredByApplication : Bool) : Bool :=
  applicant.inScope && coveredByApplication

/-- Art. 3(2): requests at representations are never covered. -/
theorem representation_excluded (p : Person) (h : p.place = .representation) :
    p.inScope = false := by
  simp [Person.inScope, Place.covered, h]

/-! ## Art. 5: information -/

/-- Art. 5(1), second subparagraph: the end (day number) of the three days from the making of
    the application, under Reg 1182/71. -/
def informationEnd (hol : List Date) (made : Date) : Nat :=
  periodEnd hol made (.days 3)

/-- Art. 5(1), second subparagraph: information given on `sent` is in time if it meets the
    three-day limit or the registration timeframe under Regulation (EU) 2024/1348 (`regEnd`,
    an input). -/
def informationInTime (hol : List Date) (made : Date) (regEnd : Option Date)
    (sent : Date) : Bool :=
  decide (sent.toDays ≤ informationEnd hol made) ||
    (match regEnd with
     | some r => decide (sent ≤ r)
     | none => false)

/-- Art. 5(2): the form in which the information is provided. -/
inductive InfoForm where
  /-- Art. 5(2), first subparagraph: in writing. -/
  | written
  /-- Art. 5(2), third subparagraph: oral translation. -/
  | oral
  /-- Art. 5(2), third subparagraph: visual form (videos, pictograms). -/
  | visual
  deriving DecidableEq, Repr

/-- Art. 5(2): facts on how the information was given. -/
structure InfoFacts where
  /-- Art. 5(2): the form used. -/
  form : InfoForm
  /-- Art. 5(2)(a): the applicant's language is a rare language. -/
  rareLanguage : Bool
  /-- Art. 5(2)(a): writing within the time limit was impossible for that reason. -/
  writtenImpossible : Bool
  /-- Art. 5(2)(b): the applicant subsequently confirms understanding. -/
  confirmsUnderstanding : Bool
  /-- Art. 5(2), second subparagraph: the applicant is an unaccompanied minor. -/
  unaccompaniedMinor : Bool
  /-- Art. 5(2), second subparagraph: the representative or provisional representative was
      present. -/
  representativePresent : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the form is allowed (writing, or the rare-language exception) and, for an
    unaccompanied minor, the (provisional) representative was present. -/
def InfoFacts.formAllowed (f : InfoFacts) : Bool :=
  (match f.form with
   | .written => true
   | .oral | .visual => f.rareLanguage && f.writtenImpossible && f.confirmsUnderstanding) &&
  (!f.unaccompaniedMinor || f.representativePresent)

/-- Art. 5(2), third subparagraph: an oral or visual form requires a rare language. -/
theorem oral_needs_rare (f : InfoFacts) (h : f.form ≠ .written) (hr : f.rareLanguage = false) :
    f.formAllowed = false := by
  cases hf : f.form <;> simp_all [InfoFacts.formAllowed]

/-! ## Art. 6: documentation -/

/-- Art. 6(3): a travel document may be issued only for serious humanitarian or other
    imperative reasons requiring presence in another State. -/
def travelDocumentAllowed (seriousHumanitarian otherImperative presenceRequired : Bool) :
    Bool :=
  (seriousHumanitarian || otherImperative) && presenceRequired

/-! ## Arts. 7 to 9: residence and freedom of movement -/

/-- Art. 7(4) and Art. 9(1), second subparagraph: material reception conditions may be made
    subject to (Art. 7(4)) or are subject to (Art. 9(1)) actual residence. -/
def materialConditionsDue (residenceCondition actualResidence : Bool) : Bool :=
  !residenceCondition || actualResidence

/-- Art. 8(2): the purpose of an allocation to a geographical area. -/
inductive AreaPurpose where
  /-- Art. 8(2): swift, efficient and effective processing of the application. -/
  | swiftProcessing
  /-- Art. 8(2): geographic distribution of applicants. -/
  | distribution
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(2), (3), (6) and (7): an allocation to a geographical area is allowed and still
    applies. -/
def areaAllocationApplies (purpose : AreaPurpose) (nationalConditions effectiveAccess : Bool) :
    Bool :=
  nationalConditions && purpose != .other && effectiveAccess

/-- Art. 8(6): once lack of effective access is established, the allocation no longer applies. -/
theorem area_lapses (p : AreaPurpose) (c : Bool) : areaAllocationApplies p c false = false := by
  simp [areaAllocationApplies]

/-- Arts. 8(5) and 9(3): reasons to leave the area or place. -/
inductive LeaveReason where
  /-- Art. 8(5): duly justified urgent and serious family reasons. -/
  | urgentFamily
  /-- Art. 8(5): necessary medical treatment not available within the area. -/
  | medicalUnavailable
  /-- Arts. 8(5) and 9(3): a necessary appointment with authorities or courts. -/
  | appointment
  /-- Any other reason. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 8(5) and 9(3): the rule on leaving. -/
inductive LeaveRule where
  /-- The Member State shall grant permission on request. -/
  | mustGrant
  /-- The Member State may grant permission. -/
  | discretionary
  /-- No permission is required (prior notification only). -/
  | notRequired
  deriving DecidableEq, Repr

/-- Art. 8(5): leaving a geographical area. -/
def areaLeave : LeaveReason → LeaveRule
  | .urgentFamily | .medicalUnavailable => .mustGrant
  | .appointment => .notRequired
  | .other => .discretionary

/-- Art. 9(3): leaving a specific place of residence. -/
def placeLeave : LeaveReason → LeaveRule
  | .appointment => .notRequired
  | _ => .discretionary

/-- Arts. 8(5) and 9(3): urgent family reasons oblige the State to let the applicant leave a
    geographical area, but not a specific place. -/
theorem area_more_protective :
    areaLeave .urgentFamily = .mustGrant ∧ placeLeave .urgentFamily = .discretionary :=
  ⟨rfl, rfl⟩

/-- Art. 9(1), (4) and (5): facts on a decision to reside in a specific place. -/
structure PlaceFacts where
  /-- Art. 9(1): necessary. -/
  necessary : Bool
  /-- Art. 9(1): reasons of public order. -/
  publicOrder : Bool
  /-- Art. 9(1): a risk of absconding. -/
  riskOfAbsconding : Bool
  /-- Art. 9(4): proportionate, taking account of the individual situation. -/
  proportionate : Bool
  /-- Art. 9(5): reasons in fact and in law stated, information in writing. -/
  reasoned : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1), (4) and (5): residence in a specific place may be imposed. -/
def PlaceFacts.allowed (f : PlaceFacts) : Bool :=
  f.necessary && (f.publicOrder || f.riskOfAbsconding) && f.proportionate && f.reasoned

/-- Art. 9(5): how the Member State secures judicial control. -/
inductive ReviewOption where
  /-- Ex officio review where the decision has been applied for more than two months. -/
  | exOfficio
  /-- Appeal at the request of the applicant under Art. 29. -/
  | onRequest
  deriving DecidableEq, Repr

/-- Art. 9(5): an ex officio review is required on `d` for a decision applied from `start`
    (more than two months, Reg 1182/71 Art. 3(2)(c) without extension). -/
def exOfficioReviewRequired (opt : ReviewOption) (start d : Date) : Bool :=
  opt == .exOfficio && decide ((Period.months 2).lastDay start < d.toDays)

/-! ## Arts. 10 to 13: detention -/

/-- Art. 10(4), first subparagraph: the grounds for detention. -/
inductive Ground where
  /-- Art. 10(4)(a): determine or verify identity or nationality. -/
  | identity
  /-- Art. 10(4)(b): determine the elements of the application. -/
  | elements
  /-- Art. 10(4)(c): ensure compliance with an Art. 9(1) decision. -/
  | nonCompliance
  /-- Art. 10(4)(d): decide on the right to enter in a border procedure (Art. 43 of Regulation
      (EU) 2024/1348). -/
  | borderProcedure
  /-- Art. 10(4)(e): application made merely to delay a return under Directive 2008/115/EC. -/
  | returnDelay
  /-- Art. 10(4)(f): national security or public order. -/
  | securityOrder
  /-- Art. 10(4)(g): Art. 44 of Regulation (EU) 2024/1351. -/
  | transferAMMR
  deriving DecidableEq, Repr

/-- Art. 10(4): all grounds. -/
def allGrounds : List Ground :=
  [.identity, .elements, .nonCompliance, .borderProcedure, .returnDelay, .securityOrder,
   .transferAMMR]

/-- Art. 10(4): seven grounds. -/
theorem allGrounds_length : allGrounds.length = 7 := rfl

/-- Art. 10(4): facts conditioning certain grounds. -/
structure GroundFacts where
  /-- Art. 10(4)(c): the applicant has not complied with an Art. 9(1) decision. -/
  priorNonCompliance : Bool
  /-- Art. 10(4)(c): there continues to be a risk of absconding. -/
  riskOfAbsconding : Bool
  /-- Art. 10(4)(e): the Member State substantiates on objective criteria that the application
      is made merely to delay or frustrate return. -/
  returnSubstantiated : Bool
  deriving DecidableEq, Repr

/-- Art. 10(4): whether a ground is made out. -/
def Ground.met (g : GroundFacts) : Ground → Bool
  | .nonCompliance => g.priorNonCompliance && g.riskOfAbsconding
  | .returnDelay => g.returnSubstantiated
  | _ => true

/-- Art. 13(2): the minor status of the detainee. -/
inductive MinorStatus where
  /-- An adult. -/
  | adult
  /-- An accompanied minor (Art. 13(2)(a)). -/
  | accompanied
  /-- An unaccompanied minor (Art. 13(2)(b)). -/
  | unaccompanied
  deriving DecidableEq, Repr

/-- Art. 12(1) and Art. 13(2): the facility used. -/
inductive Facility where
  /-- Art. 12(1): a specialised detention facility. -/
  | specialised
  /-- Arts. 12(1) and 13(2): a prison or other facility used for law enforcement. -/
  | prison
  deriving DecidableEq, Repr

/-- Arts. 10 to 13: the safeguards of a detention decision (other than its grounds). -/
structure DetentionFacts where
  /-- Art. 10(4), second subparagraph: the grounds are laid down in national law. -/
  groundsInNationalLaw : Bool
  /-- Art. 10(2): individual assessment and necessity. -/
  individualAssessment : Bool
  /-- Art. 10(2) and Art. 11(2): less coercive alternatives cannot be applied effectively. -/
  alternativesIneffective : Bool
  /-- Art. 11(2): ordered in writing with reasons in fact and in law. -/
  writtenReasoned : Bool
  /-- Art. 13(1): detention would put the health of an applicant with special reception needs at
      serious risk. -/
  seriousHealthRisk : Bool
  /-- Art. 13(2): adult, accompanied or unaccompanied minor. -/
  minor : MinorStatus
  /-- Art. 13(2), third subparagraph: exceptional circumstances, last resort and best interests
      (Art. 26). -/
  lastResortBestInterests : Bool
  /-- Art. 13(2)(a): the minor's parent or primary care-giver is detained. -/
  parentDetained : Bool
  /-- Art. 13(2)(b): detention safeguards the unaccompanied minor. -/
  safeguardsMinor : Bool
  /-- Art. 12(1): the facility. -/
  facility : Facility
  /-- Art. 12(1): in prison, kept separately from ordinary prisoners. -/
  separatedFromPrisoners : Bool
  deriving DecidableEq, Repr

/-- Art. 13(2): the conditions for detaining a minor. -/
def DetentionFacts.minorOk (f : DetentionFacts) : Bool :=
  match f.minor with
  | .adult => true
  | .accompanied => f.lastResortBestInterests && f.parentDetained && f.facility != .prison
  | .unaccompanied => f.lastResortBestInterests && f.safeguardsMinor && f.facility != .prison

/-- Art. 12(1): prison accommodation only separately from ordinary prisoners. -/
def DetentionFacts.facilityOk (f : DetentionFacts) : Bool :=
  match f.facility with
  | .specialised => true
  | .prison => f.separatedFromPrisoners

/-- Arts. 10(2), 11(2), 12(1) and 13: the safeguards other than the grounds. -/
def DetentionFacts.safeguards (f : DetentionFacts) : Bool :=
  f.groundsInNationalLaw && f.individualAssessment && f.alternativesIneffective &&
    f.writtenReasoned && !f.seriousHealthRisk && f.minorOk && f.facilityOk

/-- Art. 10(1) and (4): at least one listed ground is made out. -/
def hasValidGround (gs : List Ground) (g : GroundFacts) : Bool :=
  gs.any (Ground.met g)

/-- Arts. 10 to 13: detention on the grounds `gs` is lawful. -/
def detentionLawful (gs : List Ground) (g : GroundFacts) (f : DetentionFacts) : Bool :=
  hasValidGround gs g && f.safeguards

/-- Art. 10(1): no detention for the sole reason of being an applicant, that is without a
    ground. -/
theorem no_ground_no_detention (g : GroundFacts) (f : DetentionFacts) :
    detentionLawful [] g f = false := rfl

/-- Art. 10(4): adding a ground never makes a lawful detention unlawful. -/
theorem lawful_more_grounds (gs : List Ground) (x : Ground) (g : GroundFacts)
    (f : DetentionFacts) (h : detentionLawful gs g f = true) :
    detentionLawful (x :: gs) g f = true := by
  simp only [detentionLawful, hasValidGround, Bool.and_eq_true, List.any_cons,
    Bool.or_eq_true] at *
  exact ⟨Or.inr h.1, h.2⟩

/-- Art. 13(1): serious risk to health excludes detention. -/
theorem health_risk_excludes (gs : List Ground) (g : GroundFacts) (f : DetentionFacts)
    (h : f.seriousHealthRisk = true) : detentionLawful gs g f = false := by
  simp [detentionLawful, DetentionFacts.safeguards, h]

/-- Art. 13(2), fourth subparagraph: minors are never detained in prison. -/
theorem minor_never_in_prison (gs : List Ground) (g : GroundFacts) (f : DetentionFacts)
    (hm : f.minor ≠ .adult) (hp : f.facility = .prison) : detentionLawful gs g f = false := by
  cases hmin : f.minor <;>
    simp_all [detentionLawful, DetentionFacts.safeguards, DetentionFacts.minorOk]

/-- Art. 10(4)(c): non-compliance alone, without a continuing risk of absconding, is not a
    ground. -/
theorem nonCompliance_needs_risk (g : GroundFacts) (h : g.riskOfAbsconding = false) :
    Ground.met g .nonCompliance = false := by
  simp [Ground.met, h]

/-- Art. 11(3): the normal end (day number) of the judicial review: 15 days from `start` (the
    beginning of detention, or the launch of proceedings on request). -/
def reviewNormalEnd (hol : List Date) (start : Date) : Nat := periodEnd hol start (.days 15)

/-- Art. 11(3): the outer end in exceptional situations: 21 days from `start`. -/
def reviewOuterEnd (hol : List Date) (start : Date) : Nat := periodEnd hol start (.days 21)

/-- Art. 11(3), first subparagraph: the review concluded on `concluded` is in time. -/
def reviewTimely (hol : List Date) (start : Date) (exceptional : Bool) (concluded : Date) :
    Bool :=
  decide (concluded.toDays ≤
    (if exceptional then reviewOuterEnd hol start else reviewNormalEnd hol start))

/-- Art. 11(3), second subparagraph: on `today` the applicant must be released because the
    review was not concluded within 21 days (`concluded` is its date, if any). -/
def mustRelease (hol : List Date) (start : Date) (concluded : Option Date) (today : Date) :
    Bool :=
  decide (reviewOuterEnd hol start < today.toDays) &&
    (match concluded with
     | none => true
     | some c => decide (reviewOuterEnd hol start < c.toDays))

/-- Art. 11(3): the 15 days end no later than the 21 days. -/
theorem reviewNormal_le_outer (hol : List Date) (s : Date) :
    reviewNormalEnd hol s ≤ reviewOuterEnd hol s :=
  periodEnd_days_le hol s (by decide) (by decide)

/-- Art. 11(3): a review timely under the normal limit is timely in exceptional situations. -/
theorem timely_exceptional (hol : List Date) (s c : Date)
    (h : reviewTimely hol s false c = true) : reviewTimely hol s true c = true := by
  have := reviewNormal_le_outer hol s
  simp only [reviewTimely, decide_eq_true_eq] at *
  simp only [Bool.false_eq_true, ite_false] at h
  simp only [ite_true]
  omega

/-- Art. 11(3): no release obligation while the 21 days run. -/
theorem no_release_within (hol : List Date) (s : Date) (c : Option Date) (t : Date)
    (h : t.toDays ≤ reviewOuterEnd hol s) : mustRelease hol s c t = false := by
  simp only [mustRelease, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left; omega

/-- Art. 12(5) and Art. 13(6): the border derogations apply at a border post or in a transit
    zone, except in the border procedure of Art. 43 of Regulation (EU) 2024/1348. -/
def borderDerogationAllowed (atBorderOrTransit art43Procedure : Bool) : Bool :=
  atBorderOrTransit && !art43Procedure

/-! ## Arts. 16 and 17: education and employment -/

/-- Art. 16(2): access to education no later than two months from the lodging of the
    application (Reg 1182/71). -/
def educationEnd (hol : List Date) (lodged : Date) : Nat := periodEnd hol lodged (.months 2)

/-- Art. 16(2): education outside the general education system for at most one month. -/
def maxMonthsOutsideGeneralSystem : Nat := 1

/-- Art. 17(1): the end of the six months from registration (Reg 1182/71). -/
def labourMarketEnd (hol : List Date) (registered : Date) : Nat :=
  periodEnd hol registered (.months 6)

/-- Art. 17: facts on access to the labour market. -/
structure EmploymentFacts where
  /-- Art. 17(1): registration of the application under Regulation (EU) 2024/1348. -/
  registered : Date
  /-- Art. 17(1): date of the (negative) administrative decision at first instance, if any. -/
  firstDecision : Option Date
  /-- Art. 17(1): the delay can be attributed to the applicant. -/
  delayAttributable : Bool
  /-- Art. 17(1), second subparagraph: examination accelerated under Art. 42(1)(a) to (f) of
      Regulation (EU) 2024/1348. -/
  accelerated : Bool
  /-- Art. 17(9): an appeal is pending with a right to remain. -/
  appealRightToRemain : Bool
  /-- Art. 17(9): date on which a negative decision on the appeal was notified, if any. -/
  negativeAppealNotified : Option Date
  deriving DecidableEq, Repr

/-- Helper for Art. 17: an optional event has happened by `d`. -/
def happenedBy (e : Option Date) (d : Date) : Bool :=
  match e with
  | some x => decide (x ≤ d)
  | none => false

/-- Art. 17(1) and (9): access to the labour market is due on `d` (the minimum the Directive
    requires; earlier access is a national choice). -/
def accessDue (hol : List Date) (f : EmploymentFacts) (d : Date) : Bool :=
  let deadline := labourMarketEnd hol f.registered
  !f.accelerated && !f.delayAttributable && decide (deadline ≤ d.toDays) &&
    (!happenedBy f.firstDecision d ||
      ((match f.firstDecision with
        | some x => decide (deadline < x.toDays)
        | none => false) &&
        f.appealRightToRemain && !happenedBy f.negativeAppealNotified d))

/-- Art. 17(1), second subparagraph: no access after an accelerated examination. -/
theorem accelerated_no_access (hol : List Date) (f : EmploymentFacts) (d : Date)
    (h : f.accelerated = true) : accessDue hol f d = false := by
  simp [accessDue, h]

/-- Art. 17(1): no mandatory access before the six months have run. -/
theorem no_access_before (hol : List Date) (f : EmploymentFacts) (d : Date)
    (h : d.toDays < labourMarketEnd hol f.registered) : accessDue hol f d = false := by
  simp [accessDue, Nat.not_le.mpr h]

/-- Art. 17(1): no access is due where the delay is attributable to the applicant. -/
theorem attributable_no_access (hol : List Date) (f : EmploymentFacts) (d : Date)
    (h : f.delayAttributable = true) : accessDue hol f d = false := by
  simp [accessDue, h]

/-- Art. 17(4)(c): equal treatment on qualifications (Art. 17(3)(d) and (e)) may be withheld on
    `d` during the first three months from registration (see the assumptions). -/
def qualificationRestrictionAllowed (hol : List Date) (registered d : Date) : Bool :=
  decide (d.toDays ≤ periodEnd hol registered (.months 3))

/-! ## Arts. 19 to 23: material reception conditions -/

/-- Art. 19(1): material reception conditions are available from the making of the
    application. -/
def materialAvailable (made d : Date) : Bool := decide (made ≤ d)

/-- Art. 19(3) and (4): the State may condition the conditions on lack of means, or require a
    contribution, only where the applicant has sufficient means. -/
def contributionAllowed (sufficientMeans : Bool) : Bool := sufficientMeans

/-- Art. 20(10): different material reception conditions may be provided exceptionally. -/
def differentConditionsAllowed (assessmentRequired capacityExhausted : Bool) : Bool :=
  assessmentRequired || capacityExhausted

/-- Arts. 16 to 22 and 21: the reception conditions. -/
inductive Condition where
  /-- Art. 16: schooling and education of minors. -/
  | education
  /-- Art. 17: employment. -/
  | employment
  /-- Art. 18: language courses and vocational training. -/
  | courses
  /-- Art. 19: material reception conditions. -/
  | material
  /-- Art. 20: arrangements for material reception conditions (housing). -/
  | housing
  /-- Art. 22: health care. -/
  | healthCare
  deriving DecidableEq, Repr

/-- Art. 21: after notification of a transfer decision under Regulation (EU) 2024/1351, the
    conditions of Arts. 17 to 20 are due only in the Member State where the applicant must be
    present. -/
def entitled (transferNotified inRequiredState : Bool) : Condition → Bool
  | .employment | .courses | .material | .housing => !transferNotified || inRequiredState
  | .education | .healthCare => true

/-- Arts. 21 and 22(1): health care is due wherever the applicant is. -/
theorem healthCare_always (t r : Bool) : entitled t r .healthCare = true := rfl

/-- Art. 21: an applicant notified of a transfer who stays elsewhere loses material
    conditions. -/
theorem transfer_loses_material : entitled true false .material = false := rfl

/-- Art. 23(2): the grounds for reducing or withdrawing material reception conditions. -/
inductive SanctionGround where
  /-- Art. 23(2)(a): abandons the area (Art. 8) or place (Art. 9) without permission, or
      absconds. -/
  | absconding
  /-- Art. 23(2)(b): does not cooperate or comply with procedural requirements. -/
  | nonCooperation
  /-- Art. 23(2)(c): has lodged a subsequent application. -/
  | subsequentApplication
  /-- Art. 23(2)(d): has concealed financial resources. -/
  | concealedResources
  /-- Art. 23(2)(e): serious or repeated breach of the centre's rules, or violent or threatening
      behaviour. -/
  | seriousBreach
  /-- Art. 23(2)(f): fails to participate in compulsory integration measures. -/
  | integrationRefusal
  deriving DecidableEq, Repr

/-- Art. 23(1): the measures. -/
inductive Measure where
  /-- Art. 23(1), first subparagraph: reduce the daily expenses allowance. -/
  | reduceAllowance
  /-- Art. 23(1), first subparagraph: withdraw the daily expenses allowance. -/
  | withdrawAllowance
  /-- Art. 23(1)(a): reduce other material reception conditions. -/
  | reduceOther
  /-- Art. 23(1)(b): withdraw other material reception conditions. -/
  | withdrawOther
  deriving DecidableEq, Repr

/-- Art. 23: facts on a reduction or withdrawal. -/
structure SanctionFacts where
  /-- Art. 23(1): the applicant must be present in this Member State (Art. 17(4) of Regulation
      (EU) 2024/1351). -/
  requiredPresentHere : Bool
  /-- Art. 23(1), second subparagraph: duly justified and proportionate. -/
  justifiedProportionate : Bool
  /-- Art. 23(2)(f): circumstances beyond the applicant's control. -/
  beyondControl : Bool
  /-- Art. 23(4) and (5): an individual, reasoned decision has been taken. -/
  reasonedDecision : Bool
  deriving DecidableEq, Repr

/-- Art. 23(2): whether a ground is made out. -/
def SanctionGround.met (f : SanctionFacts) : SanctionGround → Bool
  | .integrationRefusal => !f.beyondControl
  | _ => true

/-- Art. 23(1), (2), (4) and (5): the measure is allowed on the grounds `gs`. -/
def measureAllowed (gs : List SanctionGround) (f : SanctionFacts) (m : Measure) : Bool :=
  f.requiredPresentHere && f.reasonedDecision && gs.any (SanctionGround.met f) &&
    match m with
    | .reduceAllowance | .withdrawAllowance => true
    | .reduceOther => f.justifiedProportionate
    | .withdrawOther => f.justifiedProportionate && gs.contains .seriousBreach

/-- Art. 23(1)(b): other material conditions are withdrawn only on ground (e). -/
theorem withdrawOther_needs_breach (gs : List SanctionGround) (f : SanctionFacts)
    (h : measureAllowed gs f .withdrawOther = true) : gs.contains .seriousBreach = true := by
  simp only [measureAllowed, Bool.and_eq_true] at h
  exact h.2.2

/-- Art. 23(5): nothing is reduced or withdrawn before a decision. -/
theorem no_decision_no_measure (gs : List SanctionGround) (f : SanctionFacts) (m : Measure)
    (h : f.reasonedDecision = false) : measureAllowed gs f m = false := by
  simp [measureAllowed, h]

/-- Art. 23(1): withdrawing other conditions implies that reducing them is allowed. -/
theorem withdrawOther_imp_reduceOther (gs : List SanctionGround) (f : SanctionFacts)
    (h : measureAllowed gs f .withdrawOther = true) : measureAllowed gs f .reduceOther = true := by
  simp only [measureAllowed, Bool.and_eq_true] at *
  exact ⟨h.1, h.2.1⟩

/-- Art. 23(3): grounds after which the State must consider reinstatement when the
    circumstances cease. -/
def reinstatementReview : SanctionGround → Bool
  | .absconding | .nonCooperation | .integrationRefusal => true
  | _ => false

/-! ## Arts. 24 to 27: special reception needs and minors -/

/-- Art. 24, second paragraph: categories more likely to have special reception needs. -/
inductive Vulnerability where
  /-- Art. 24(a). -/
  | minor
  /-- Art. 24(b). -/
  | unaccompaniedMinor
  /-- Art. 24(c). -/
  | disability
  /-- Art. 24(d). -/
  | elderly
  /-- Art. 24(e). -/
  | pregnant
  /-- Art. 24(f): lesbian, gay, bisexual, trans and intersex persons. -/
  | lgbti
  /-- Art. 24(g). -/
  | singleParent
  /-- Art. 24(h). -/
  | trafficking
  /-- Art. 24(i). -/
  | seriousIllness
  /-- Art. 24(j): mental disorders including post-traumatic stress disorder. -/
  | mentalDisorder
  /-- Art. 24(k): torture, rape or other serious violence. -/
  | torture
  deriving DecidableEq, Repr

/-- Art. 24: all categories. -/
def allVulnerabilities : List Vulnerability :=
  [.minor, .unaccompaniedMinor, .disability, .elderly, .pregnant, .lgbti, .singleParent,
   .trafficking, .seriousIllness, .mentalDisorder, .torture]

/-- Art. 24: eleven categories, (a) to (k). -/
theorem allVulnerabilities_length : allVulnerabilities.length = 11 := rfl

/-- Art. 25(1), fourth subparagraph: the assessment is completed within 30 days from the making
    of the application, or within the Art. 20 timeframe of Regulation (EU) 2024/1348 where
    integrated into that assessment (`integratedEnd`, an input). -/
def assessmentEnd (hol : List Date) (made : Date) (integratedEnd : Option Date) : Nat :=
  match integratedEnd with
  | some d => d.toDays
  | none => periodEnd hol made (.days 30)

/-- Arts. 5(1) and 25(1): the information deadline never falls after the stand-alone
    assessment deadline. -/
theorem information_before_assessment (hol : List Date) (made : Date) :
    informationEnd hol made ≤ assessmentEnd hol made none :=
  periodEnd_days_le hol made (by decide) (by decide)

/-- Art. 27(1), first and fifth subparagraphs: the end (day number) of the period to appoint a
    representative: 15 working days from the making of the application, delayed by ten
    working days in exceptional situations. -/
def representativeEnd (hol : List Date) (made : Date) (exceptional : Bool) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol made.toDays
    (if exceptional then 25 else 15)

/-- Art. 27(1): the exceptional period never ends earlier. -/
theorem representativeEnd_mono (hol : List Date) (made : Date) :
    representativeEnd hol made false ≤ representativeEnd hol made true :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono hol _ (by decide)

/-- Art. 27(1): fifteen working days take at least fifteen calendar days. -/
theorem representativeEnd_ge (hol : List Date) (made : Date) :
    made.toDays + 15 ≤ representativeEnd hol made false :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol _ 15

/-- Art. 27(1), first and third subparagraphs: a representative is required where the person
    claims to be a minor or there are objective grounds to believe so, unless assessed to be
    without any doubt above 18. -/
def representativeRequired (claimsMinor objectiveGrounds clearlyAdult : Bool) : Bool :=
  (claimsMinor || objectiveGrounds) && !clearlyAdult

/-- Art. 27(7) and Art. 27(1), fifth subparagraph: the maximum number of unaccompanied minors
    per representative (30 normally, 50 in exceptional situations). -/
def maxCaseload (exceptional : Bool) : Nat := if exceptional then 50 else 30

/-- Art. 27(7): the caseload is within the limit. -/
def caseloadOk (exceptional : Bool) (n : Nat) : Bool := decide (n ≤ maxCaseload exceptional)

/-- Art. 27(7): a caseload allowed normally is allowed in exceptional situations. -/
theorem caseload_mono (n : Nat) (h : caseloadOk false n = true) : caseloadOk true n = true := by
  simp only [caseloadOk, maxCaseload, decide_eq_true_eq, Bool.false_eq_true, ite_false,
    ite_true] at *
  omega

/-- Art. 27(9), second subparagraph: an unaccompanied minor may be placed in an adult
    accommodation centre only from 16 and in the minor's best interests. -/
def adultCentreAllowed (age : Nat) (bestInterests : Bool) : Bool :=
  decide (16 ≤ age) && isMinor age && bestInterests

/-! ## Art. 29: remedies -/

/-- Art. 29(3)(a) and (b): free legal assistance may be refused. -/
def legalAidRefusable (sufficientResources noTangibleProspect : Bool) : Bool :=
  sufficientResources || noTangibleProspect

/-- Art. 29(3), second subparagraph: a refusal for lack of prospect by a non-judicial authority
    opens a remedy before a court or tribunal. -/
def remedyAgainstRefusal (byCourt noTangibleProspect : Bool) : Bool :=
  !byCourt && noTangibleProspect

end EuLaw.Migration.ReceptionConditions
