import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Programmes.HorizonEurope

/-!
# European Institute of Innovation and Technology: Regulation (EU) 2021/819 (recast)

Regulation (EU) 2021/819 of the European Parliament and of the Council of 20 May 2021 on the
European Institute of Innovation and Technology (recast), OJ L 189, 28.5.2021, p. 61,
ELI <http://data.europa.eu/eli/reg/2021/819/oj>.

Version used: the OJ text `32021R0819` as retrieved from CELLAR. CELLAR records no amending act
and no corrigendum, so the OJ text is the text in force; all 28 articles are in force. The
Strategic Innovation Agenda (SIA) for 2021-2027 is a separate act (Art. 4(5)); it was not read
in this run, so the funding rates it sets under Art. 18(4) are a parameter here.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(12): a KIC business plan covers a period of up to three years.
* Art. 4(1) and (5): the SIA covers a seven-year period and is adopted by the European Parliament
  and the Council under Art. 173(3) TFEU on a proposal from the Commission.
* Art. 5(1) to (3) and Annex I: the bodies (Governing Board, Executive Committee, Director,
  Internal Auditing Function) and the Member State Representatives Group (MSRG), one
  representative from each Member State and each associated country.
* Art. 6(o) and (p): a stakeholder forum at least every two years; MSRG meetings at least twice a
  year.
* Art. 7(4): the EIT and a KIC are linked by a partnership agreement, a grant agreement or a
  memorandum of cooperation.
* Art. 8(a): the minimum conditions to form a KIC are those of Art. 9(3) and (4), by way of
  derogation from the Horizon Europe rules for participation.
* Art. 9(3): at least three independent partner organisations, comprising at least one higher
  education institution (HEI), one research organisation and one private company, established in
  at least three different Member States.
* Art. 9(4): at least two thirds of the partner organisations forming a KIC are established in
  the Member States.
* Art. 9(5): selection, financing, monitoring and evaluation criteria published before the
  selection procedure is launched.
* Art. 11(1): initial partnership agreement of seven years (derogation from Art. 130(4)(c) of the
  Financial Regulation).
* Art. 11(2): interim reviews covering the first three years of the agreement and the first three
  years following an extension.
* Art. 11(3) and (4): comprehensive assessment before the end of the seven years; extension for a
  further period of up to seven years after consulting the MSRG and informing the European
  Parliament and the Council; at most 14 years in all.
* Art. 11(6): corrective measures (reduction, modification or withdrawal of the contribution,
  termination) when progress is inadequate or Union added value is lacking.
* Art. 11(7) and Art. 12(3): a memorandum of cooperation only after a positive final review
  before expiry; without a memorandum the KIC may not use the EIT brand.
* Art. 13(1): EIT-labelled degrees are awarded by participating HEIs and vocational education and
  training providers under national rules.
* Art. 18(4) and (6): EIT contribution up to 100 % of eligible costs of KIC added-value
  activities in the initial stages, decreasing over time with the funding rates set in the SIA;
  partner contributions cover the remainder.
* Art. 19(2): consolidated annual activity report to the competent committees of the European
  Parliament by 29 May 2022 and annually thereafter.
* Art. 21(1): Union contribution from Horizon Europe of EUR 2 726 000 000 in current prices plus
  EUR 210 000 000 in constant 2018 prices for 2021-2027; both figures equal the EIT component of
  Art. 12(2) and (4) of Regulation 2021/695 (`HorizonEurope`).
* Art. 22(1): the EIT budget is balanced.
* Art. 26: Commission review by 31 December 2026.
* Art. 27: Regulation 294/2008 repealed from 28 May 2021, its Arts. 3, 5, 6(1), 7, 14, 17 and 19
  from 1 January 2021.
* Art. 28: entry into force on the day of publication (28 May 2021); Arts. 3, 4, 6, 7(1) and (3),
  8, 9, 18 and 21 apply from 1 January 2021.
* Annex I, Section 1: 15 Governing Board members appointed by the Commission for four years,
  extendable once by two years on the Board's proposal; substitutes who served less than two years
  may be reappointed for four years; three additional members by 29 November 2022; members
  appointed before 28 May 2021 complete a non-renewable term.
* Annex I, Section 3: Chairperson for two years, renewable once; simple majority of members with
  the right to vote, two thirds for the decisions listed in point 4; Commission agreement for the
  decisions listed in point 5; non-binding MSRG opinion within two months (point 6); at least
  four ordinary sessions a year, extraordinary sessions on request of the Chairperson, one third
  of the members or the Commission representative (point 7).
* Annex I, Section 4: Executive Committee of five members including the Chairperson, two-year
  terms renewable once, majority of the members present.
* Annex I, Section 5: Director appointed for four years, extendable once by up to four years on a
  Commission proposal; an extended Director may not take part in another selection procedure for
  the post; removal only by the Governing Board on a Commission proposal.

## Assumptions

1. Art. 9(3): the "at least three independent partner organisations" are read as a group of
   pairwise independent partners within the KIC, all established in Member States, that together
   includes an HEI, a research organisation and a private company and spans at least three
   Member States (`art9_3`); partners in associated or third countries do not count towards it. The
   stricter reading, three partners of the three kinds each in a different Member State, is
   `art9_3Strict`; the readings differ (`readings_differ`).
2. Art. 9(3): independence is given as a control group number (partners with the same number are
   not independent), following the notion of independence of Regulation 2021/695.
3. Art. 9(4): the base is all partner organisations; partners in associated or other third
   countries count only in the denominator.
4. Art. 9(5): "prior to the launching" is read at day granularity as an earlier day.
5. Art. 11(4): a single extension; the Governing Board decision (Annex I, Section 2, point 1(h))
   requires positive outcomes of the interim review and of the comprehensive assessment and is
   taken before the initial period expires.
6. Art. 11(1): an agreement of `n` years starting on day `d` ends on the day before
   `d.addMonths (12 * n)`; `expiry` is that next day (exclusive end).
7. Art. 12(3): during an active partnership agreement the brand is used under that agreement; the
   memorandum condition governs use after expiry.
8. Art. 18(4): the SIA rates are a list of yearly rates in basis points; "gradually decrease" is
   read as non-increasing from year to year (a constant stretch is accepted), each rate at most
   100 %; after the last listed year the rate is zero.
9. Annex I, Section 3, point 4: "simple majority of members having a right to vote" is computed
   over all voting members, not those present (contrast Section 4, point 6, "members present");
   the Commission representative and the Director do not vote.
10. Annex I, Section 3, point 6: if the MSRG gives no opinion within two months, the Board may
    decide from the day after the deadline; for point 1(k) the opinion is needed only when the
    measure is termination of the partnership agreement.
11. Annex I, Section 1, point 1: a member appointed on 28 May 2021 or later may have the term
    extended; earlier appointees may not.
12. Art. 19(2): "on an annual basis thereafter" is read as by 29 May of each following year.
13. Art. 2(12): "a period of up to three years" is read as one to three whole years.
14. Art. 11(4): the extension decision is taken on or after the date of the comprehensive
    assessment on which it is based.

## Notes

* Recital 61 refers to financial sustainability "before the expiry of the 15 years of EIT
  financial support", whereas Art. 11(1) and (4) allow at most 7 + 7 = 14 years of partnership
  agreement; only the operative 14 is modelled (`totalYears_le`).
* The seat of the EIT (Budapest) is not laid down in this Regulation and is not modelled.
* Annex I, Section 5, point 6(g) refers to "point (1)(a) of Section 2" for the conclusion of
  memoranda of cooperation; point (1)(g) seems intended. Not modelled as a rule.
-/

namespace EuLaw.Programmes.EIT

open EuLaw.Time
open EuLaw.Institutions (MemberState allStates)

/-! ## Dates (Arts. 19, 26, 27, 28) -/

/-- Art. 28: publication in the Official Journal (OJ L 189, 28.5.2021). -/
def published : Date := ⟨2021, 5, 28⟩

/-- Art. 28, first paragraph: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 28: the Regulation entered into force on 28 May 2021. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2021, 5, 28⟩ := rfl

/-- Arts. 27 and 28: 1 January 2021, start of the 2021-2027 period. -/
def periodStart : Date := ⟨2021, 1, 1⟩

/-- Art. 28, second paragraph: the provisions applying from 1 January 2021 (Arts. 3, 4, 6,
    7(1) and (3), 8, 9, 18 and 21); `para = none` means the whole article. -/
def appliesFromPeriodStart (art : Nat) (para : Option Nat) : Bool :=
  [3, 4, 6, 8, 9, 18, 21].contains art || (art == 7 && (para == some 1 || para == some 3))

/-- Art. 28: date from which a provision applies. -/
def applicationDate (art : Nat) (para : Option Nat) : Date :=
  if appliesFromPeriodStart art para then periodStart else entryIntoForce

/-- Art. 28: no provision applies later than the entry into force. -/
theorem applicationDate_le (art : Nat) (para : Option Nat) :
    applicationDate art para ≤ entryIntoForce := by
  unfold applicationDate
  split <;> decide

/-- Art. 27: the provisions of Regulation 294/2008 repealed from 1 January 2021 (Arts. 3, 5,
    6(1), 7, 14, 17 and 19). -/
def repealedEarly294 (art : Nat) (para : Option Nat) : Bool :=
  [3, 5, 7, 14, 17, 19].contains art || (art == 6 && para == some 1)

/-- Art. 27: date of repeal of a provision of Regulation 294/2008. -/
def repealDate294 (art : Nat) (para : Option Nat) : Date :=
  if repealedEarly294 art para then periodStart else entryIntoForce

/-- Art. 27: the general repeal date is the date of entry into force of Art. 28. -/
theorem repealDate294_general : repealDate294 1 none = entryIntoForce := rfl

/-- Arts. 27 and 28: the old Art. 6(1) is repealed and the new Art. 6 applies on the same day. -/
theorem art6_seamless : repealDate294 6 (some 1) = applicationDate 6 none := rfl

/-- Art. 19(2): the `k`th consolidated annual activity report is due to the competent committees
    of the European Parliament by 29 May of 2022 + k. -/
def reportDue (k : Nat) : Date := ⟨2022 + k, 5, 29⟩

/-- Art. 26: date by which the Commission submits, where appropriate, proposals for amendment. -/
def reviewDeadline : Date := ⟨2026, 12, 31⟩

/-! ## Strategic Innovation Agenda and business plans (Arts. 2, 4) -/

/-- Art. 4(1): the SIA covers a seven-year period. -/
def siaPeriodYears : Nat := 7

/-- Art. 4(5): the actors and legal basis for adopting the SIA. -/
structure SiaAdoption where
  /-- Commission proposal. -/
  commissionProposal : Bool
  /-- Adopted by the European Parliament. -/
  parliamentAdopts : Bool
  /-- Adopted by the Council. -/
  councilAdopts : Bool
  /-- Art. 4(4): the EIT contribution to the proposal was prepared after consulting the KICs and
      made public. -/
  eitContributionPublic : Bool
  deriving Repr

/-- Art. 4(4) and (5): the SIA is validly adopted under Art. 173(3) TFEU. -/
def SiaAdoption.valid (s : SiaAdoption) : Bool :=
  s.commissionProposal && s.parliamentAdopts && s.councilAdopts && s.eitContributionPublic

/-- Art. 2(12): a KIC business plan covers a period of up to three years. -/
def businessPlanOk (years : Nat) : Bool := 1 ≤ years && years ≤ 3

/-! ## Partner organisations and the minimum conditions (Arts. 8, 9) -/

/-- Art. 9(3): the kinds of partner organisation that matter for the minimum condition
    (Art. 2(5) to (7)). -/
inductive Kind where
  /-- Higher education institution, Art. 2(7). -/
  | hei
  /-- Research organisation, Art. 2(6). -/
  | researchOrganisation
  /-- Private company. -/
  | privateCompany
  /-- Any other partner (public company, authority, foundation, VET provider, ...). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9(3) and (4): where a partner organisation is established. -/
inductive Place where
  /-- A Member State. -/
  | memberState (m : MemberState)
  /-- An associated country (Regulation 2021/695), identified by a number. -/
  | associatedCountry (id : Nat)
  /-- Another third country, identified by a number. -/
  | thirdCountry (id : Nat)
  deriving DecidableEq, Repr

/-- Art. 9(3): the Member State of establishment, if any. -/
def Place.memberState? : Place → Option MemberState
  | .memberState m => some m
  | _ => none

/-- Art. 9(4): whether the place is a Member State. -/
def Place.isMemberState (p : Place) : Bool := p.memberState?.isSome

/-- Art. 2(5): a partner organisation of a KIC. -/
structure Partner where
  /-- Name, for tests. -/
  name : String
  /-- Kind of organisation. -/
  kind : Kind
  /-- Place of establishment. -/
  place : Place
  /-- Control group: partners with the same group are not independent of each other. -/
  group : Nat
  deriving Repr

/-- Helper for Art. 9(3): remove duplicates. -/
def dedup {α : Type} [BEq α] : List α → List α
  | [] => []
  | x :: xs => if xs.contains x then dedup xs else x :: dedup xs

/-- Art. 9(3): the distinct Member States in which a group of partners is established. -/
def memberStates (ps : List Partner) : List MemberState :=
  dedup (ps.filterMap (·.place.memberState?))

/-- Art. 9(3): partners are pairwise independent. -/
def pairwiseIndependent : List Partner → Bool
  | [] => true
  | p :: ps => ps.all (fun q => p.group != q.group) && pairwiseIndependent ps

/-- Art. 9(3): the group contains a partner of the given kind. -/
def hasKind (ps : List Partner) (k : Kind) : Bool := ps.any (·.kind == k)

/-- Art. 9(3): a group of pairwise independent partners, established in Member States,
    satisfying the minimum condition. -/
def coreOk (s : List Partner) : Bool :=
  3 ≤ s.length && pairwiseIndependent s && s.all (·.place.isMemberState) && hasKind s .hei &&
    hasKind s .researchOrganisation && hasKind s .privateCompany && 3 ≤ (memberStates s).length

/-- Helper for Art. 9(3): all sub-groups of a list of partners. -/
def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => subsets xs ++ (subsets xs).map (x :: ·)

/-- Art. 9(3), main reading (Assumption 1): the KIC contains a qualifying group of independent
    partners. -/
def art9_3 (ps : List Partner) : Bool := (subsets ps).any coreOk

/-- Art. 9(3), strict reading (Assumption 1): an HEI, a research organisation and a private
    company, pairwise independent, each established in a different Member State. -/
def art9_3Strict (ps : List Partner) : Bool :=
  ps.any fun h => ps.any fun r => ps.any fun c =>
    h.kind == .hei && r.kind == .researchOrganisation && c.kind == .privateCompany &&
      pairwiseIndependent [h, r, c] && (memberStates [h, r, c]).length == 3

/-- Art. 9(4): number of partners established in the Member States. -/
def inMemberStates (ps : List Partner) : Nat := ps.countP (·.place.isMemberState)

/-- Art. 9(4): at least two thirds of the partners are established in the Member States. -/
def art9_4 (ps : List Partner) : Bool := 2 * ps.length ≤ 3 * inMemberStates ps

/-- Arts. 8(a) and 9(3) and (4): the minimum conditions to form a KIC. -/
def canFormKIC (ps : List Partner) : Bool := art9_3 ps && art9_4 ps

/-- Art. 9(3): adding a partner never breaks the minimum condition of Art. 9(3). -/
theorem art9_3_cons (p : Partner) (ps : List Partner) (h : art9_3 ps = true) :
    art9_3 (p :: ps) = true := by
  unfold art9_3 at h ⊢
  simp [subsets, List.any_append, h]

/-- Art. 9(4): adding a partner established in a Member State never breaks Art. 9(4). -/
theorem art9_4_cons_ms (p : Partner) (ps : List Partner) (hp : p.place.isMemberState = true)
    (h : art9_4 ps = true) : art9_4 (p :: ps) = true := by
  unfold art9_4 inMemberStates at *
  have h' := of_decide_eq_true h
  apply decide_eq_true
  simp only [List.countP_cons, hp, ite_true, List.length_cons]
  omega

/-- Art. 9(3): the minimum condition requires at least three partners. -/
theorem coreOk_length (s : List Partner) (h : coreOk s = true) : 3 ≤ s.length := by
  simp only [coreOk, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1.1.1.1

/-- Helper for Art. 9: an HEI in Germany. -/
def exHei : Partner := ⟨"University", .hei, .memberState .germany, 1⟩
/-- Helper for Art. 9: a research organisation in France. -/
def exRo : Partner := ⟨"Institute", .researchOrganisation, .memberState .france, 2⟩
/-- Helper for Art. 9: a private company in Italy. -/
def exCo : Partner := ⟨"Company", .privateCompany, .memberState .italy, 3⟩
/-- Helper for Art. 9: a private company in Germany. -/
def exCoDe : Partner := ⟨"Company DE", .privateCompany, .memberState .germany, 4⟩
/-- Helper for Art. 9: a foundation in Spain. -/
def exFoundation : Partner := ⟨"Foundation", .other, .memberState .spain, 5⟩
/-- Helper for Art. 9(4): a company in a non-associated third country. -/
def exThird (g : Nat) : Partner := ⟨"Third-country firm", .privateCompany, .thirdCountry 1, g⟩

/-- Arts. 9(3) and (4): non-vacuity, three independent partners of the three kinds in three
    Member States can form a KIC. -/
theorem minimal_kic : canFormKIC [exHei, exRo, exCo] = true := by decide

/-- Art. 9(3): the two readings differ: an HEI and a company in Germany, a research organisation
    in France and a foundation in Spain satisfy the main reading but not the strict one. -/
theorem readings_differ :
    art9_3 [exHei, exRo, exCoDe, exFoundation] = true ∧
      art9_3Strict [exHei, exRo, exCoDe, exFoundation] = false := by decide

/-- Art. 9(3): independence matters; three partners of one control group do not qualify. -/
theorem same_group_fails :
    art9_3 [exHei, { exRo with group := 1 }, { exCo with group := 1 }] = false := by decide

/-- Art. 9(4): not monotone; adding two third-country partners to a valid minimal KIC breaks the
    two-thirds rule (3 of 5), while adding one does not (3 of 4). -/
theorem art9_4_counterexample :
    art9_4 [exThird 9, exHei, exRo, exCo] = true ∧
      art9_4 [exThird 8, exThird 9, exHei, exRo, exCo] = false := by decide

/-- Art. 9(5): the criteria must be published before the selection procedure is launched
    (Assumption 4). -/
def criteriaTimely (criteriaPublished launch : Date) : Bool := decide (criteriaPublished < launch)

/-! ## Partnership agreements (Arts. 7, 11, 12) -/

/-- Art. 7(4): the legal bases of the relationship between the EIT and a KIC. -/
inductive Relationship where
  /-- Partnership agreement (Art. 11). -/
  | partnershipAgreement
  /-- Grant agreement. -/
  | grantAgreement
  /-- Memorandum of cooperation (Art. 12). -/
  | memorandumOfCooperation
  deriving DecidableEq, Repr

/-- Art. 11(1): initial period of a partnership agreement, in years. -/
def initialYears : Nat := 7

/-- Art. 11(4): maximum length of the extension, in years. -/
def maxExtensionYears : Nat := 7

/-- Art. 11: a partnership agreement between the EIT and a KIC. -/
structure Agreement where
  /-- Start date. -/
  start : Date
  /-- Years of extension granted under Art. 11(4) (0 if not extended). -/
  extensionYears : Nat
  deriving Repr

/-- Art. 11(4): the extension does not exceed seven years. -/
def Agreement.valid (a : Agreement) : Bool := a.extensionYears ≤ maxExtensionYears

/-- Art. 11(1) and (4): total duration in years. -/
def Agreement.totalYears (a : Agreement) : Nat := initialYears + a.extensionYears

/-- Art. 11(1) and (4): at most 14 years in all. -/
theorem totalYears_le (a : Agreement) (h : a.valid = true) : a.totalYears ≤ 14 := by
  unfold Agreement.valid at h
  have h' := of_decide_eq_true h
  unfold maxExtensionYears at h'
  unfold Agreement.totalYears initialYears
  omega

/-- Art. 11(1) and recital 61: the operative maximum (14 years) is below the 15 years mentioned in
    recital 61. -/
theorem totalYears_lt_recital61 (a : Agreement) (h : a.valid = true) : a.totalYears < 15 :=
  Nat.lt_of_le_of_lt (totalYears_le a h) (by decide)

/-- Art. 11(1): first day after the initial seven-year period (Assumption 6). -/
def Agreement.initialExpiry (a : Agreement) : Date := a.start.addMonths (12 * initialYears)

/-- Arts. 11(1) and (4): first day after the agreement, extension included (Assumption 6). -/
def Agreement.expiry (a : Agreement) : Date :=
  a.start.addMonths (12 * (initialYears + a.extensionYears))

/-- Art. 11(1): last day of the agreement. -/
def Agreement.lastDay (a : Agreement) : Date := Date.ofDays (a.expiry.toDays - 1)

/-- Art. 11(2), first subparagraph: end (exclusive) of the first three years covered by the
    interim review. -/
def Agreement.interimWindowEnd (a : Agreement) : Date := a.start.addMonths 36

/-- Art. 11(2), second subparagraph: end (exclusive) of the first three years following the
    extension. -/
def Agreement.extensionInterimWindowEnd (a : Agreement) : Date :=
  a.initialExpiry.addMonths 36

/-- Art. 11(3): the comprehensive assessment takes place before the seven-year period expires. -/
def Agreement.assessmentTimely (a : Agreement) (d : Date) : Bool := decide (d < a.initialExpiry)

/-- Art. 11(3) and (4) and Annex I, Section 2, point 1(h): the facts of an extension decision
    (the matters of Art. 11(5) are not modelled). -/
structure ExtensionCase where
  /-- Art. 11(4)(a): positive outcome of the interim review. -/
  interimPositive : Bool
  /-- Art. 11(4)(b): positive outcome of the comprehensive assessment. -/
  assessmentPositive : Bool
  /-- Art. 11(3): date of the comprehensive assessment. -/
  assessmentDate : Date
  /-- Art. 11(3): independent external experts supported the assessment. -/
  externalExperts : Bool
  /-- Art. 11(4) and Annex I, Section 3, point 6: the MSRG was consulted. -/
  msrgConsulted : Bool
  /-- Art. 11(4), second subparagraph: Parliament and Council informed beforehand. -/
  parliamentCouncilInformed : Bool
  /-- Annex I, Section 3, point 5: agreement of the Commission. -/
  commissionAgrees : Bool
  /-- Date of the Governing Board decision. -/
  decisionDate : Date
  /-- Length of the extension in years. -/
  years : Nat
  deriving Repr

/-- Art. 11(4) and Annex I, Section 2, point 1(h): the Governing Board may extend the agreement
    (Assumption 5). -/
def extensionAllowed (a : Agreement) (c : ExtensionCase) : Bool :=
  a.extensionYears == 0 && c.interimPositive && c.assessmentPositive &&
    a.assessmentTimely c.assessmentDate && c.externalExperts && c.msrgConsulted &&
    c.parliamentCouncilInformed && c.commissionAgrees && decide (c.assessmentDate ≤ c.decisionDate) &&
    decide (c.decisionDate < a.initialExpiry) &&
    1 ≤ c.years && c.years ≤ maxExtensionYears

/-- Art. 11(4): the agreement after an extension. -/
def Agreement.extend (a : Agreement) (c : ExtensionCase) : Agreement :=
  { a with extensionYears := c.years }

/-- Art. 11(4): an allowed extension yields a valid agreement of at most 14 years. -/
theorem extend_valid (a : Agreement) (c : ExtensionCase) (h : extensionAllowed a c = true) :
    (a.extend c).valid = true ∧ (a.extend c).totalYears ≤ 14 := by
  simp only [extensionAllowed, Bool.and_eq_true, decide_eq_true_eq] at h
  have hv : (a.extend c).valid = true := by
    unfold Agreement.valid Agreement.extend
    exact decide_eq_true h.2
  exact ⟨hv, totalYears_le _ hv⟩

/-- Art. 11(4): an agreement already extended cannot be extended again (Assumption 5). -/
theorem no_second_extension (a : Agreement) (c : ExtensionCase) (h : a.extensionYears ≠ 0) :
    extensionAllowed a c = false := by
  simp [extensionAllowed, h]

/-- Art. 11(4)(a) and (b): a negative interim review excludes an extension. -/
theorem negative_interim_blocks (a : Agreement) (c : ExtensionCase)
    (h : c.interimPositive = false) : extensionAllowed a c = false := by
  simp [extensionAllowed, h]

/-- Art. 11(6): corrective measures open to the Governing Board. -/
inductive Corrective where
  /-- Reduction of the EIT financial contribution. -/
  | reduce
  /-- Modification of the EIT financial contribution. -/
  | modify
  /-- Withdrawal of the EIT financial contribution. -/
  | withdraw
  /-- Termination of the partnership agreement. -/
  | terminate
  deriving DecidableEq, Repr

/-- Art. 11(6): corrective measures are required when monitoring, an interim review or the
    comprehensive assessment shows inadequate progress in the areas of Art. 10 or a lack of
    Union added value. -/
def correctiveRequired (inadequateProgress lackOfAddedValue : Bool) : Bool :=
  inadequateProgress || lackOfAddedValue

/-- Art. 11(7) and Annex I, Section 3, points 5 and 6: conditions for concluding a memorandum of
    cooperation (positive final review before expiry, MSRG consulted, Commission agreement). -/
def memorandumAllowed (a : Agreement) (finalReviewPositive : Bool) (finalReviewDate : Date)
    (msrgConsulted commissionAgrees : Bool) : Bool :=
  finalReviewPositive && decide (finalReviewDate < a.expiry) && msrgConsulted && commissionAgrees

/-- Art. 12(3) (Assumption 7): the KIC may use the EIT brand while its agreement runs, and after
    expiry only under a memorandum of cooperation. -/
def mayUseBrand (a : Agreement) (today : Date) (memorandum : Bool) : Bool :=
  (decide (a.start ≤ today) && decide (today < a.expiry)) || memorandum

/-- Art. 12(3): after expiry and without a memorandum, no use of the EIT brand. -/
theorem no_brand_without_memorandum (a : Agreement) (today : Date) (h : a.expiry ≤ today) :
    mayUseBrand a today false = false := by
  simp only [mayUseBrand, Bool.or_false]
  have : ¬ today < a.expiry := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h' h)
  simp [this]

/-! ## EIT label (Art. 13) -/

/-- Art. 13(1): a degree or diploma may be labelled an EIT degree or diploma when it relates to
    the KIC education activities of Art. 7(1)(c) and is awarded by a participating HEI or
    vocational education and training provider under national rules and accreditation. -/
def eitLabelled (kicEducationActivity awardedByParticipatingInstitution nationalRulesFollowed :
    Bool) : Bool :=
  kicEducationActivity && awardedByParticipatingInstitution && nationalRulesFollowed

/-! ## Financing of the KICs (Art. 18) -/

/-- Art. 18(4): 100 % in basis points. -/
def fullRate : Nat := 10000

/-- Art. 18(4) (Assumption 8): a schedule of yearly EIT funding rates (basis points) set by the
    SIA is admissible if no rate exceeds 100 % and the rates do not increase. -/
def scheduleOk : List Nat → Bool
  | [] => true
  | [r] => decide (r ≤ fullRate)
  | r :: s :: rs => decide (r ≤ fullRate) && decide (s ≤ r) && scheduleOk (s :: rs)

/-- Art. 18(4): the rate for year `y` of the KIC's life cycle (zero after the schedule). -/
def rateInYear (s : List Nat) (y : Nat) : Nat := s.getD y 0

/-- Helper for Art. 18(4): an admissible schedule decreases from one year to the next. -/
theorem scheduleOk_step : ∀ (s : List Nat) (i : Nat), scheduleOk s = true →
    rateInYear s (i + 1) ≤ rateInYear s i
  | [], _, _ => by simp [rateInYear]
  | [r], i, _ => by cases i <;> simp [rateInYear]
  | r :: s :: rs, 0, h => by
      simp only [scheduleOk, Bool.and_eq_true, decide_eq_true_eq] at h
      simp [rateInYear, h.1.2]
  | r :: s :: rs, i + 1, h => by
      simp only [scheduleOk, Bool.and_eq_true] at h
      have := scheduleOk_step (s :: rs) i h.2
      simpa [rateInYear] using this

/-- Art. 18(4): under an admissible schedule the rate never increases over time. -/
theorem scheduleOk_antitone (s : List Nat) (h : scheduleOk s = true) :
    ∀ (i k : Nat), rateInYear s (i + k) ≤ rateInYear s i
  | _, 0 => Nat.le_refl _
  | i, k + 1 => Nat.le_trans (scheduleOk_step s (i + k) h) (scheduleOk_antitone s h i k)

/-- Helper for Art. 18(4): the first rate of an admissible schedule is at most 100 %. -/
theorem scheduleOk_head (s : List Nat) (h : scheduleOk s = true) : rateInYear s 0 ≤ fullRate := by
  match s, h with
  | [], _ => simp [rateInYear]
  | [r], h =>
      simp only [scheduleOk, decide_eq_true_eq] at h
      simpa [rateInYear] using h
  | r :: s :: rs, h =>
      simp only [scheduleOk, Bool.and_eq_true, decide_eq_true_eq] at h
      simpa [rateInYear] using h.1.1

/-- Art. 18(4): every rate of an admissible schedule is at most 100 %. -/
theorem scheduleOk_le (s : List Nat) (h : scheduleOk s = true) (y : Nat) :
    rateInYear s y ≤ fullRate := by
  have := scheduleOk_antitone s h 0 y
  rw [Nat.zero_add] at this
  exact Nat.le_trans this (scheduleOk_head s h)

/-- Art. 18(4): EIT contribution (cents, rounded down) to eligible costs of KIC added-value
    activities at a rate in basis points, capped at 100 %. -/
def eitContribution (eligibleCosts rateBp : Nat) : Nat :=
  eligibleCosts * min rateBp fullRate / fullRate

/-- Art. 18(6): the remainder financed by partner organisations and other sources. -/
def partnerShare (eligibleCosts rateBp : Nat) : Nat :=
  eligibleCosts - eitContribution eligibleCosts rateBp

/-- Art. 18(4): the EIT never pays more than the eligible costs. -/
theorem eitContribution_le (c r : Nat) : eitContribution c r ≤ c := by
  unfold eitContribution
  apply Nat.div_le_of_le_mul
  have := Nat.mul_le_mul_left c (Nat.min_le_right r fullRate)
  rw [Nat.mul_comm fullRate c]
  exact this

/-- Art. 18(4): a higher rate never lowers the EIT contribution. -/
theorem eitContribution_mono (c : Nat) {r₁ r₂ : Nat} (h : r₁ ≤ r₂) :
    eitContribution c r₁ ≤ eitContribution c r₂ := by
  unfold eitContribution
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  omega

/-- Art. 18(4): at 100 % the EIT covers all eligible costs. -/
theorem eitContribution_full (c : Nat) : eitContribution c fullRate = c := by
  unfold eitContribution
  rw [Nat.min_self]
  exact Nat.mul_div_cancel c (by decide)

/-- Arts. 18(4) and (6): EIT contribution and partner share add up to the eligible costs. -/
theorem shares_sum (c r : Nat) : eitContribution c r + partnerShare c r = c := by
  have := eitContribution_le c r
  unfold partnerShare
  omega

/-! ## Budget (Arts. 21, 22) -/

/-- Art. 21(1): Union contribution from Horizon Europe for 2021-2027, current prices, in cents. -/
def unionContribution : Nat := HorizonEurope.mEur 2726

/-- Art. 21(1): additional amount in constant 2018 prices, in cents (not added to the current-price
    figure). -/
def additional2018 : Nat := HorizonEurope.mEur 210

/-- Art. 21(1): EUR 2 726 000 000. -/
theorem unionContribution_eq : unionContribution = 272600000000 := rfl

/-- Art. 21(1) and Art. 12(2) of Regulation 2021/695: the figure matches the EIT component of
    Horizon Europe. -/
theorem unionContribution_matches_horizon :
    unionContribution = HorizonEurope.Component.amount .eit := rfl

/-- Art. 21(1) and Art. 12(4) of Regulation 2021/695: the constant-price figure matches the EIT
    top-up of Horizon Europe. -/
theorem additional2018_matches_horizon :
    additional2018 = HorizonEurope.Component.topUp .eit := rfl

/-- Art. 22(1): the EIT budget is balanced in terms of revenue and expenditure. -/
def budgetBalanced (revenue expenditure : Nat) : Bool := revenue == expenditure

/-! ## Member State Representatives Group and EIT tasks (Arts. 5(3), 6) -/

/-- Art. 5(3): one representative from each Member State and each associated country. -/
def msrgSize (associatedCountries : Nat) : Nat := allStates.length + associatedCountries

/-- Art. 5(3): with no associated country the MSRG has 27 members. -/
theorem msrgSize_zero : msrgSize 0 = 27 := by decide

/-- Art. 6(p): the EIT organises MSRG meetings at least twice a year. -/
def msrgMeetingsOk (meetingsInYear : Nat) : Bool := 2 ≤ meetingsInYear

/-- Art. 6(o): the stakeholder forum meets at least every two years. -/
def stakeholderForumTimely (lastMeeting nextMeeting : Date) : Bool :=
  decide (nextMeeting ≤ lastMeeting.addMonths 24)

/-! ## Governing Board (Art. 5(1) and (2), Annex I, Sections 1 to 3) -/

/-- Annex I, Section 1, point 1: number of Governing Board members. -/
def boardSize : Nat := 15

/-- Annex I, Section 1, point 1: deadline for appointing the three additional members. -/
def boardTopUpDeadline : Date := ⟨2022, 11, 29⟩

/-- Annex I, Section 1, point 1: the Board had 12 members before the top-up. -/
theorem boardSize_before_topUp : boardSize - 3 = 12 := rfl

/-- Annex I, Section 1, point 1: term of a Board member in months (four years, plus two years if
    extended). -/
def boardTermMonths (extended : Bool) : Nat := if extended then 72 else 48

/-- Annex I, Section 1, point 1: a Board member serves at most six years under one appointment. -/
theorem boardTermMonths_le (e : Bool) : boardTermMonths e ≤ 72 := by
  cases e <;> decide

/-- Annex I, Section 1, point 1: end (exclusive) of a Board member's term. -/
def boardTermEnd (appointed : Date) (extended : Bool) : Date :=
  appointed.addMonths (boardTermMonths extended)

/-- Annex I, Section 1, point 1 (Assumption 11): the Commission may extend a term once, on the
    proposal of the Governing Board, unless the member was appointed before 28 May 2021. -/
def boardExtensionAllowed (appointed : Date) (alreadyExtended boardProposes : Bool) : Bool :=
  decide (entryIntoForce ≤ appointed) && !alreadyExtended && boardProposes

/-- Annex I, Section 1, point 1: a substitute member who served less than two years may be
    reappointed for an additional four-year term at the request of the Governing Board. -/
def substituteReappointable (substituteFrom endOfService : Date) (boardRequests : Bool) : Bool :=
  decide (endOfService < substituteFrom.addMonths 24) && boardRequests

/-- Annex I, Sections 2 and 3: decisions of the Governing Board, by point and letter of
    Section 2, plus the election of the Chairperson (Section 3, point 1). -/
inductive Decision where
  /-- Section 2, point `point`, letter `letter` (for example point 1, letter 'h'). -/
  | sec2 (point : Nat) (letter : Char)
  /-- Section 3, point 1: election of the Chairperson. -/
  | chairElection
  deriving DecidableEq, Repr

/-- Annex I, Section 3, point 4: decisions requiring two thirds of the voting members. -/
def requiresTwoThirds : Decision → Bool
  | .sec2 1 c => ['a', 'b', 'c', 'd', 'n'].contains c
  | .sec2 2 c => ['e', 'j'].contains c
  | .chairElection => true
  | _ => false

/-- Annex I, Section 3, point 5: decisions requiring the agreement of the Commission. -/
def requiresCommissionAgreement : Decision → Bool
  | .sec2 1 c => ['c', 'e', 'g', 'h', 'j', 'm'].contains c
  | .sec2 2 c => c == 'c'
  | .sec2 3 c => c == 'a'
  | _ => false

/-- Annex I, Section 3, point 6, and Art. 5(3)(a) and (b) (Assumption 10): decisions on which the
    MSRG opinion must be sought; for point 1(k) only when the measure terminates the agreement. -/
def requiresMsrgOpinion (d : Decision) (terminates : Bool) : Bool :=
  match d with
  | .sec2 1 'g' => true
  | .sec2 1 'h' => true
  | .sec2 1 'k' => terminates
  | _ => false

/-- Annex I, Section 3, points 4 and 5 (Assumption 9): a decision is adopted with the required
    majority of the voting members and, where needed, the Commission's agreement. -/
def adopted (d : Decision) (votingMembers yes : Nat) (commissionAgrees : Bool) : Bool :=
  (if requiresTwoThirds d then decide (2 * votingMembers ≤ 3 * yes)
    else decide (votingMembers < 2 * yes)) &&
    (!requiresCommissionAgreement d || commissionAgrees)

/-- Annex I, Section 3, point 4: a two-thirds majority is also a simple majority. -/
theorem twoThirds_majority (n y : Nat) (hn : 0 < n) (h : 2 * n ≤ 3 * y) : n < 2 * y := by
  omega

/-- Annex I, Section 3, point 4: more votes in favour never undo an adoption. -/
theorem adopted_mono (d : Decision) (n : Nat) {y₁ y₂ : Nat} (hy : y₁ ≤ y₂) (ca : Bool)
    (h : adopted d n y₁ ca = true) : adopted d n y₂ ca = true := by
  unfold adopted at h ⊢
  rw [Bool.and_eq_true] at h ⊢
  refine ⟨?_, h.2⟩
  have h1 := h.1
  by_cases ht : requiresTwoThirds d = true
  · simp only [ht, ↓reduceIte] at h1 ⊢
    have := of_decide_eq_true h1
    exact decide_eq_true (by omega)
  · simp only [ht] at h1 ⊢
    have := of_decide_eq_true h1
    exact decide_eq_true (by omega)

/-- Annex I, Section 3, point 4: with 15 voting members, 8 votes for a simple majority and 10
    for two thirds. -/
theorem thresholds_15 :
    adopted (.sec2 2 'a') 15 8 false = true ∧ adopted (.sec2 2 'a') 15 7 false = false ∧
      adopted (.sec2 1 'b') 15 10 false = true ∧ adopted (.sec2 1 'b') 15 9 false = false := by
  decide

/-- Annex I, Section 3, point 5: an extension of a partnership agreement (point 1(h)) fails
    without the Commission's agreement, whatever the vote. -/
theorem extension_needs_commission (y : Nat) : adopted (.sec2 1 'h') 15 y false = false := by
  simp [adopted, requiresTwoThirds, requiresCommissionAgreement]

/-- Annex I, Section 3, point 6: the MSRG opinion is due within two months of the request. -/
def msrgOpinionDeadline (requested : Date) : Date := requested.addMonths 2

/-- Annex I, Section 3, point 6 (Assumption 10): the non-binding MSRG opinion step is complete
    on the decision date if the opinion was given by then, or the two-month deadline has passed. -/
def msrgStepDone (requested decisionDate : Date) (opinionGiven : Option Date) : Bool :=
  match opinionGiven with
  | some o => decide (requested ≤ o) && decide (o ≤ decisionDate)
  | none => decide (msrgOpinionDeadline requested < decisionDate)

/-- Annex I, Section 3, point 7: at least four ordinary sessions a year. -/
def ordinarySessionsOk (sessionsInYear : Nat) : Bool := 4 ≤ sessionsInYear

/-- Annex I, Section 3, point 7: an extraordinary session is convened by the Chairperson, at the
    request of at least one third of all members, or at the request of the Commission
    representative. -/
def extraordinaryConvened (byChair byCommission : Bool) (requesting members : Nat) : Bool :=
  byChair || byCommission || decide (members ≤ 3 * requesting)

/-- Annex I, Section 3, point 1, and Section 4, point 2: Chairperson and Executive Committee
    terms are two years, renewable once. -/
def twoYearTermMonths : Nat := 24

/-- Annex I, Section 3, point 1, and Section 4, point 2: a further two-year term is possible after
    one term only. -/
def mayRenewTwoYearTerm (termsServed : Nat) : Bool := termsServed < 2

/-! ## Executive Committee (Annex I, Section 4) -/

/-- Annex I, Section 4, point 2: five members including the Chairperson of the Governing Board. -/
def execSize : Nat := 5

/-- Annex I, Section 4, point 6: decisions by a majority of the members present. -/
def execAdopted (present yes : Nat) : Bool := decide (present < 2 * yes)

/-- Annex I, Sections 3 and 4: the bases differ: 3 votes of 5 Executive Committee members present
    suffice, while 3 of 15 Board members do not. -/
theorem bases_differ :
    execAdopted 5 3 = true ∧ adopted (.sec2 2 'a') boardSize 3 false = false := by decide

/-! ## Director (Annex I, Section 5) -/

/-- Annex I, Section 5, point 3: initial term of the Director, in months. -/
def directorTermMonths : Nat := 48

/-- Annex I, Section 5, point 3: the term may be extended once, by up to four years, on a
    Commission proposal. -/
def directorExtensionAllowed (months : Nat) (alreadyExtended commissionProposal : Bool) : Bool :=
  !alreadyExtended && decide (1 ≤ months) && decide (months ≤ 48) && commissionProposal

/-- Annex I, Section 5, point 3: a Director whose term was extended may not take part in another
    selection procedure for the post. -/
def directorMayReapply (extended : Bool) : Bool := !extended

/-- Annex I, Section 5, point 4: removal only by the Governing Board on a Commission proposal. -/
def directorRemovalValid (boardDecision commissionProposal : Bool) : Bool :=
  boardDecision && commissionProposal

/-- Annex I, Section 5, point 3: a Director serves at most eight years. -/
theorem director_max (m : Nat) (h : directorExtensionAllowed m false true = true) :
    directorTermMonths + m ≤ 96 := by
  simp only [directorExtensionAllowed, Bool.not_false, Bool.true_and, Bool.and_true,
    Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [directorTermMonths]
  omega

end EuLaw.Programmes.EIT
