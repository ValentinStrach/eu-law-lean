import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Application of Union tariff rate quotas and other import quotas: Regulation (EU) 2020/2170

Source: Regulation (EU) 2020/2170 of the European Parliament and of the Council of 16 December
2020 on the application of Union tariff rate quotas and other import quotas, OJ L 432,
21.12.2020, p. 1, ELI <http://data.europa.eu/eli/reg/2020/2170/oj>, consolidated version
02020R2170-20260701 (Regulations 2023/1321 and 2026/1384 and Commission Delegated Regulation
2023/2777), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: goods imported from outside the Union are eligible for treatment pursuant to Union
  import tariff rate quotas, other import quotas and export tariff rate quotas applied by
  third countries only if released for free circulation in one of the 28 listed territories
  (the 27 Member State territories, five of them with excluded parts, plus the United Kingdom
  Sovereign Base Areas of Akrotiri and Dhekelia; the French entry includes Monaco).
* Art. 1, second subparagraph (inserted by Regulation 2026/1384): goods listed in the Annex,
  originating in the United Kingdom, falling within the scope of Regulation (EU) 2026/1384 and
  brought into Northern Ireland by direct transport from other parts of the United Kingdom are
  also eligible if released for free circulation in Northern Ireland.
* Art. 1a (inserted by Regulation 2023/1321): the Commission may adopt delegated acts adding
  categories of such goods to the Annex provided the United Kingdom has demonstrated a need.
* Art. 1b: the delegation is conferred for five years from 1 July 2023; report nine months
  before the end of the period; tacit extension for identical periods unless Parliament or the
  Council opposes not later than three months before the end; revocation by Parliament or the
  Council taking effect the day following publication of the decision; expert consultation
  under the Interinstitutional Agreement of 13 April 2016 and simultaneous notification;
  a delegated act enters into force only absent an objection within two months of
  notification, the period being extended by two months at the initiative of Parliament or
  the Council.
* Art. 2: entry into force on the day following publication (OJ of 21 December 2020, so
  22 December 2020); application from 1 January 2021.
* Annex (inserted by Delegated Regulation 2023/2777): seven steel categories with their
  Combined Nomenclature codes, 71 codes in total, modelled as data.

Assumptions: CN codes are written without the spaces of the text ("72085120" for
"7208 51 20"). The excluded parts of the five Member States appear through the
`inExcludedPart` flag rather than a named list of places.

Not modelled: the named excluded parts themselves (Faroe Islands, Greenland, Heligoland,
Buesingen, Ceuta and Melilla, the French overseas countries and territories, Livigno) and the
procedural paragraphs of Art. 1b(4) and (5) (expert consultation and simultaneous
notification).
-/

namespace EuLaw.Customs.ImportQuotas

open EuLaw.Time EuLaw.Institutions EuLaw.Institutions.OfficialJournal

/-! ## Territorial scope (Art. 1) -/

/-- Art. 1: the Member States whose territory is listed with excluded parts: Denmark (except
    the Faroe Islands and Greenland), Germany (except Heligoland and Buesingen), France
    (except the overseas countries and territories of Part Four TFEU), Spain (except Ceuta
    and Melilla) and Italy (except Livigno). -/
def statesWithExclusions : List MemberState :=
  [.denmark, .germany, .france, .spain, .italy]

/-- Art. 1: five Member States are listed with exclusions. -/
theorem excluded_state_count : statesWithExclusions.length = 5 := rfl

/-- Art. 1: goods released for free circulation in a Member State territory are eligible
    unless the release took place in an excluded part of one of the five states listed with
    exclusions. -/
def territoryEligible (s : MemberState) (inExcludedPart : Bool) : Bool :=
  !inExcludedPart || !(statesWithExclusions.elem s)

/-- Art. 1: release anywhere in a Member State's territory outside excluded parts is
    eligible. -/
theorem eligible_outside_excluded_part (s : MemberState) :
    territoryEligible s false = true := rfl

/-- Art. 1: the Faroe Islands and Greenland (excluded parts of Denmark) are not eligible. -/
theorem faroe_not_eligible : territoryEligible .denmark true = false := rfl

/-- Art. 1: Livigno (excluded part of Italy) is not eligible. -/
theorem livigno_not_eligible : territoryEligible .italy true = false := rfl

/-- Art. 1: Austria is listed without exclusions, so its whole territory is eligible. -/
theorem austria_fully_eligible : territoryEligible .austria true = true := rfl

/-- Art. 1: the territories in the list that are not Member State territories. -/
inductive NonMemberTerritory where
  /-- The territory of Monaco, included through the French entry (Customs Convention of
      18 May 1963). -/
  | monaco
  /-- The United Kingdom Sovereign Base Areas of Akrotiri and Dhekelia (Treaty of
      16 August 1960), themselves a separate entry of the list. -/
  | sovereignBaseAreas
  deriving DecidableEq, Repr

/-- Art. 1: the two non-Member-State territories. -/
def nonMemberTerritories : List NonMemberTerritory := [.monaco, .sovereignBaseAreas]

/-- Art. 1: two such territories. -/
theorem non_member_count : nonMemberTerritories.length = 2 := rfl

/-- Art. 1: the list of Art. 1 has 28 entries, one per Member State plus the Sovereign Base
    Areas. -/
theorem art1_entries : allStates.length + 1 = 28 := rfl

/-- Art. 1, second subparagraph: a consignment routed through Northern Ireland, eligible for
    the Union import tariff rate quotas only when every condition holds. -/
structure NIConsignment where
  /-- The goods are listed in the Annex. -/
  annexListed : Bool
  /-- The goods originate in the United Kingdom. -/
  ukOrigin : Bool
  /-- The goods fall within the scope of Regulation (EU) 2026/1384. -/
  inSteelScope : Bool
  /-- Brought into Northern Ireland by direct transport from other parts of the United
      Kingdom. -/
  directTransport : Bool
  /-- Released for free circulation in Northern Ireland. -/
  releasedNI : Bool
  deriving DecidableEq, Repr

/-- Art. 1, second subparagraph: the Northern Ireland route requires all five conditions. -/
def niEligible (c : NIConsignment) : Bool :=
  c.annexListed && c.ukOrigin && c.inSteelScope && c.directTransport && c.releasedNI

/-- Art. 1, second subparagraph: a fully qualifying consignment is eligible. -/
theorem ni_eligible_full : niEligible ⟨true, true, true, true, true⟩ = true := rfl

/-- Art. 1, second subparagraph: without release for free circulation in Northern Ireland the
    route fails. -/
theorem ni_release_needed (a u s t : Bool) :
    niEligible ⟨a, u, s, t, false⟩ = false := by
  cases a <;> cases u <;> cases s <;> cases t <;> rfl

/-- Art. 1, second subparagraph: goods outside the scope of Regulation 2026/1384 cannot use
    the route. -/
theorem ni_scope_needed (a u t r : Bool) :
    niEligible ⟨a, u, false, t, r⟩ = false := by
  cases a <;> cases u <;> cases t <;> cases r <;> rfl

/-- Art. 1: eligibility requires release for free circulation in a listed territory, the
    Northern Ireland route of the second subparagraph being the only alternative. -/
def unionQuotaEligible (inListedTerritory niRoute : Bool) : Bool :=
  inListedTerritory || niRoute

/-- Art. 1: goods released in neither a listed territory nor Northern Ireland are not
    eligible. -/
theorem not_eligible_outside : unionQuotaEligible false false = false := rfl

/-! ## The Annex: steel categories (Delegated Regulation 2023/2777) -/

/-- Annex: the seven listed steel categories of goods. -/
inductive SteelCategory where
  | cat7 | cat8 | cat9 | cat13 | cat17 | cat25A | cat28
  deriving DecidableEq, Repr

/-- Annex: the categories in the order of the table. -/
def steelCategories : List SteelCategory :=
  [.cat7, .cat8, .cat9, .cat13, .cat17, .cat25A, .cat28]

/-- Annex: seven categories. -/
theorem category_count : steelCategories.length = 7 := rfl

/-- Annex: no category appears twice. -/
theorem categories_distinct : steelCategories.Nodup := by decide

/-- Annex: the description of a category, exactly as in the table. -/
def categoryName : SteelCategory → String
  | .cat7 => "Steel category 7"
  | .cat8 => "Steel category 8"
  | .cat9 => "Steel category 9"
  | .cat13 => "Steel category 13"
  | .cat17 => "Steel category 17"
  | .cat25A => "Steel category 25A"
  | .cat28 => "Steel category 28"

/-- Annex: the exact name of category 25A, with its letter. -/
theorem name_25A : categoryName .cat25A = "Steel category 25A" := rfl

/-- Annex: the Combined Nomenclature codes of each category, written without spaces. -/
def cnCodes : SteelCategory → List String
  | .cat7 => ["72085120", "72085191", "72085198", "72085291", "72089020", "72089080", "72109030", "72254012", "72254040", "72254060", "72259900"]
  | .cat8 => ["72191100", "72191210", "72191290", "72191310", "72191390", "72191410", "72191490", "72192210", "72192290", "72192300", "72192400", "72201100", "72201200"]
  | .cat9 => ["72193100", "72193210", "72193290", "72193310", "72193390", "72193410", "72193490", "72193510", "72193590", "72199020", "72199080", "72202021", "72202029", "72202041", "72202049", "72202081", "72202089", "72209020", "72209080"]
  | .cat13 => ["72142000", "72149910"]
  | .cat17 => ["72163110", "72163190", "72163211", "72163219", "72163291", "72163299", "72163310", "72163390"]
  | .cat25A => ["73051100", "73051200"]
  | .cat28 => ["72171010", "72171031", "72171039", "72171050", "72171090", "72172010", "72172030", "72172050", "72172090", "72173041", "72173049", "72173050", "72173090", "72179020", "72179050", "72179090"]

/-- Annex: category 7 has 11 codes. -/
theorem codes_cat7 : (cnCodes .cat7).length = 11 := rfl

/-- Annex: category 8 has 13 codes. -/
theorem codes_cat8 : (cnCodes .cat8).length = 13 := rfl

/-- Annex: category 9 has 19 codes. -/
theorem codes_cat9 : (cnCodes .cat9).length = 19 := rfl

/-- Annex: category 13 has 2 codes. -/
theorem codes_cat13 : (cnCodes .cat13).length = 2 := rfl

/-- Annex: category 17 has 8 codes. -/
theorem codes_cat17 : (cnCodes .cat17).length = 8 := rfl

/-- Annex: category 25A has 2 codes. -/
theorem codes_cat25A : (cnCodes .cat25A).length = 2 := rfl

/-- Annex: category 28 has 16 codes. -/
theorem codes_cat28 : (cnCodes .cat28).length = 16 := rfl

/-- Annex: every listed CN code. -/
def annexCodes : List String := steelCategories.flatMap cnCodes

/-- Annex: 71 codes in total. -/
theorem annex_code_count : annexCodes.length = 71 := by decide

/-- Annex: whether a code belongs to a category. -/
def inCategory (cat : SteelCategory) (code : String) : Bool :=
  (cnCodes cat).contains code

/-- Annex: 72085120 is in category 7. -/
theorem code_in_cat7 : inCategory .cat7 "72085120" = true := by decide

/-- Annex: 72085120 is not in category 13, which holds only two codes. -/
theorem code_not_in_cat13 : inCategory .cat13 "72085120" = false := by decide

/-- Annex: category 25A is the only one outside chapter 72 of the nomenclature. -/
def chapter72 (cat : SteelCategory) : Bool := cat != .cat25A

/-- Annex: six categories draw their codes from chapter 72. -/
theorem chapter72_categories : (steelCategories.filter chapter72).length = 6 := by decide

/-! ## Delegated acts (Arts. 1a and 1b) -/

/-- Art. 1a: the conditions for adding a category of goods to the Annex by delegated act. -/
structure AdditionConditions where
  /-- The goods originate in the United Kingdom. -/
  ukOrigin : Bool
  /-- The goods fall within the scope of Regulation (EU) 2026/1384. -/
  inSteelScope : Bool
  /-- Brought into Northern Ireland by direct transport from other parts of the United
      Kingdom. -/
  directTransport : Bool
  /-- The United Kingdom has demonstrated to the satisfaction of the Union a need for the
      goods to be released for free circulation in Northern Ireland. -/
  needDemonstrated : Bool
  deriving DecidableEq, Repr

/-- Art. 1a: a category may be added only when every condition holds. -/
def mayAddCategory (c : AdditionConditions) : Bool :=
  c.ukOrigin && c.inSteelScope && c.directTransport && c.needDemonstrated

/-- Art. 1a: the four conditions together, as an exact equivalence. -/
theorem addition_iff (u s t n : Bool) :
    mayAddCategory ⟨u, s, t, n⟩ = true ↔
      u = true ∧ s = true ∧ t = true ∧ n = true := by
  cases u <;> cases s <;> cases t <;> cases n <;> simp [mayAddCategory]

/-- Art. 1a: without a demonstrated need no category is added. -/
theorem addition_needs_need (u s t : Bool) :
    mayAddCategory ⟨u, s, t, false⟩ = false := by
  cases u <;> cases s <;> cases t <;> rfl

/-- Art. 1b(2): the delegation of power runs for five years from 1 July 2023. -/
def delegationFrom : Date := ⟨2023, 7, 1⟩

/-- Art. 1b(2): the delegation period in months. -/
def delegationMonths : Nat := 60

/-- Art. 1b(2): the end of the five-year delegation period. -/
def delegationPeriodEnd : Date := delegationFrom.addMonths delegationMonths

/-- Art. 1b(2): the first delegation period ends on 1 July 2028, so the powers conferred
    from 1 July 2023 cover the five years to that day. -/
theorem period_end : delegationPeriodEnd = ⟨2028, 7, 1⟩ := by decide

/-- Art. 1b(2): the report on the delegation comes nine months before the end of the
    period. -/
def reportBeforeEndMonths : Nat := 9

/-- Art. 1b(2): the report deadline of the first period. -/
def reportDeadline : Date :=
  delegationFrom.addMonths (delegationMonths - reportBeforeEndMonths)

/-- Art. 1b(2): the report is due by 1 October 2027. -/
theorem report_deadline : reportDeadline = ⟨2027, 10, 1⟩ := by decide

/-- Art. 1b(2): a tacit extension is stopped only by an opposition not later than three
    months before the end of the period. -/
def oppositionBeforeEndMonths : Nat := 3

/-- Art. 1b(2): the opposition deadline of the first period. -/
def oppositionDeadline : Date :=
  delegationFrom.addMonths (delegationMonths - oppositionBeforeEndMonths)

/-- Art. 1b(2): the opposition is due by 1 April 2028. -/
theorem opposition_deadline : oppositionDeadline = ⟨2028, 4, 1⟩ := by decide

/-- Art. 1b(2): the report deadline precedes the opposition deadline. -/
theorem report_before_opposition :
    reportDeadline.toDays < oppositionDeadline.toDays := by decide

/-- Art. 1b(2): the delegation is tacitly extended for an identical period unless opposed in
    time. -/
def tacitExtension (opposedInTime : Bool) : Bool := !opposedInTime

/-- Art. 1b(2): silence extends the delegation. -/
theorem extended_when_silent : tacitExtension false = true := rfl

/-- Art. 1b(2): an opposition in time stops the extension. -/
theorem not_extended_when_opposed : tacitExtension true = false := rfl

/-- Art. 1b(3): a revocation by the European Parliament or the Council takes effect the day
    following the publication of the decision in the Official Journal, or at a later date
    specified in it. -/
def revocationEffective (publication : Date) : Date :=
  entryIntoForce publication (some .dayFollowing)

/-- Art. 1b(3): the revocation takes effect one day after publication. -/
theorem revocation_offset (pub : Date) :
    (revocationEffective pub).toDays = pub.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset pub .dayFollowing 1 rfl

/-- Art. 1b(3): a revocation published on 1 March 2027 takes effect on 2 March 2027. -/
theorem revocation_2027 : revocationEffective ⟨2027, 3, 1⟩ = ⟨2027, 3, 2⟩ := by decide

/-- Art. 1b(6): the objection period is two months from notification. -/
def objectionMonths : Nat := 2

/-- Art. 1b(6): the period can be extended once by two months. -/
def objectionMaxMonths : Nat := objectionMonths * 2

/-- Art. 1b(6): at most four months of scrutiny. -/
theorem objection_max : objectionMaxMonths = 4 := rfl

/-- Art. 1b(6): a delegated act enters into force only if no objection has been expressed
    within the period, or earlier on the confirmation of both institutions. -/
def delegatedActEnters (objectedInTime : Bool) : Bool := !objectedInTime

/-- Art. 1b(6): without an objection the act enters into force. -/
theorem enters_without_objection : delegatedActEnters false = true := rfl

/-- Art. 1b(6): an objection within the period blocks entry into force. -/
theorem blocked_by_objection : delegatedActEnters true = false := rfl

/-! ## Entry into force and application (Art. 2) -/

/-- Art. 2: publication in the Official Journal on 21 December 2020. -/
def published : Date := ⟨2020, 12, 21⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: entry into force is one day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 22 December 2020. -/
theorem entry_eq : entryDate = ⟨2020, 12, 22⟩ := by decide

/-- Art. 2: the Regulation applies from 1 January 2021. -/
def appliesFrom : Date := ⟨2021, 1, 1⟩

/-- Art. 2: application follows entry into force. -/
theorem application_after_entry : entryDate.toDays < appliesFrom.toDays := by decide

end EuLaw.Customs.ImportQuotas
