import EuLawLean.Security.Firearms
import EuLawLean.Security.FirearmsDirective

/-!
# Regulation (EU) 2025/41: import, export and transit of firearms (recast)

Regulation (EU) 2025/41 of the European Parliament and of the Council of 19 December 2024 on
import, export and transit measures for firearms, essential components and ammunition,
implementing Article 10 of the United Nations Protocol against the illicit manufacturing of and
trafficking in firearms, their parts and components and ammunition, supplementing the United
Nations Convention against Transnational Organised Crime (UN Firearms Protocol) (recast).
OJ L, 2025/41, 22.1.2025, ELI <http://data.europa.eu/eli/reg/2025/41/oj>, CELEX 32025R0041.

## Version used

The original text 32025R0041, read on EUR-Lex on 24 December 2026 (status "In force", no
consolidated version listed). The model states the law **as it applies on 24 December 2026**
(`modelDate`).

## Staged application (Art. 46)

* Entry into force on the twentieth day after publication (22 January 2025): 11 February 2025.
* General application from **12 February 2029**. Until then Regulation (EU) No 258/2012
  (`EuLaw.Security.Firearms`) still governs export authorisations, since the repeal in Art. 45
  only applies from that date.
* Already applicable from 11 February 2025: Art. 2(2), 8(2), 9(1), 11(6), 14 to 18, 30(8), 34,
  35, 38 to 44 and 46 (implementing and delegated acts, the requirement of Art. 9(1), national
  import restrictions and their authorisation, the electronic licensing system, reporting,
  enforcement, the coordination group, implementation tasks, transition).
* **Not yet applicable on 24 December 2026**: Arts. 1, 2(1), 3 to 7, 8(1), 9(2) to (5), 10,
  11(1) to (5), 12, 13, 19 to 29, 30(1) to (7), 31 to 33, 36, 37 and 45, and the Annexes. The
  rules of these provisions are modelled as they will apply, but every assessment of an
  application first asks which regime governs it (Art. 44(3)) and answers `priorRules` for an
  application made before 12 February 2029. `notYetApplicable_eq` proves the list.

## Checked figures and rules

* Art. 2(1)(1) and Annex I: listed goods (Parts I to IV), with the categories A, B and C of
  Directive (EU) 2021/555 reused from `EuLaw.Security.FirearmsDirective`.
* Art. 3: exclusions (State transactions, Common Military List goods of category A exported,
  of category B exported for public forces, goods for the forces of the Member States, antiques
  manufactured up to 1899). Deactivated firearms are now within scope (point C6).
* Art. 4: forbidden simplified customs formalities and the transitional exception of para. 2.
* Arts. 6 to 8: marking at import, deactivated firearms, alarm and signal weapons.
* Art. 9: kinds of import authorisation (single at most 1 year, multiple at most 3 years, Union
  general for categories B and C), who may apply; Art. 10: 90 working days, 110 for duly
  justified reasons or for category A, mandatory refusals, monitoring after 2 years.
* Art. 11: temporary entry by importers established outside the Union (evaluation, exhibition,
  repair; hunters at most 800 rounds, sport shooters at most 1 200; transit), the competent
  Member State, national general import authorisations for category C.
* Art. 12: re-import without authorisation (notice at least 10 working days before re-entry,
  within 90 days of the export, same person). Art. 13: objections within 10 (or 5) working
  days, silence is approval, an objection binds.
* Arts. 14 to 18: national import restrictions, notification at least 6 months before adoption,
  Commission decision within 120 working days, grounds for refusing to authorise;
  Art. 44(4): existing restrictions notified by 12 August 2028.
* Art. 19: export authorisation and its four forms, objections within 10 working days;
  Art. 20: 90 or 110 working days, import and transit documents, tacit non-objection after 20
  working days, user statement, validity (single within the import authorisation, multiple at
  most 3 years, at most 1 year if the import authorisation states none); Art. 21(3) marking.
* Art. 22: exemptions (hunters, re-enactors and sport shooters with the European firearms pass
  and 10 working days of notice, re-export within 90 days, transit), suspension 10 working days
  extendable to 30. Art. 23: simplified export authorisation (re-export within 180 days,
  20 or 40 working days, validity at most 1 year by default).
* Arts. 24 and 25: considerations, embargoes, mandatory refusals, refusals of other Member
  States; Art. 26: proof of receipt within 45 days of exit.
* Arts. 29(5) and 30: customs holds (24 hours, 10 or 30 working days, release on silence under
  Art. 29(5)); Art. 31: 20 years of records; Arts. 32, 35, 44(1): reporting dates; Art. 34(6),
  (7): the electronic licensing system by 12 February 2027, its interconnection by
  12 February 2031; Art. 40(2), (4); Art. 42(6); Art. 44(2), (3): old authorisations valid at
  most 12 months from 12 February 2029.

## Assumptions

* Whether a good is listed and in which category follows `FirearmsDirective.Item.category` for
  the goods of Annex I, Part I. A firearm that fits no point of categories A to C (the
  single-shot smooth-bore long firearm placed on the market before 14 September 2018) is not
  listed unless it is a collector's piece (Part II(1)). Essential components and semi-finished
  goods carry the category of the firearm they belong to, as an input.
* Art. 9(1) applies from 11 February 2025 although Annex I and the procedure of Arts. 9(2) to 13
  do not: until 12 February 2029 the import authorisation it requires is granted under the rules
  applicable before that date (national law), which the model does not describe.
* Art. 10(1): the extension to 110 working days is available "for duly justified reasons, and in
  the case of any application concerning Category A listed goods"; it is read as available in
  either case.
* Convictions reuse `Firearms.Conviction` (EAW-list offence, or maximum penalty of at least four
  years, compared as at least 48 months), which has the same wording in Arts. 10(2)(a), 11(3)(a)
  and 25(1)(b). For a legal person the record of the legal person and of the persons in charge
  of it counts (Arts. 10(2)(b), 25(1)(d)).
* Working days are counted with `AccessToDocuments.addWorkingDays`, the public holidays being a
  parameter. "At the latest 10 working days before" a date is read as: the notice day plus 10
  working days is not after that date. Days (Arts. 12(1)(a)(iii), 22(1)(b)(ii), 23(1)(a), 26(1))
  are calendar days counted from the day of export, entry or exit.
* Art. 20(7): the one-year default applies to any export authorisation whose third-country import
  authorisation states no validity; validity is counted in whole months.
* Missing documents or conditions (Arts. 19(4), 20(2), (5), (6), 21(3)) give `notGrantable`;
  the grounds of Arts. 24(3) and 25(1) give `mustRefuse`. An application passing every
  mandatory test is `grantable`: the discretion of Arts. 10(3) and 24(1) remains.

Not modelled: the definitions of customs notions (Art. 2(1)(10) to (34)), tasks of importers
(Art. 5), the contents of applications and forms (Arts. 11(3), 23(2), Annexes II to IV beyond
the user statement requirement), traceability information (Art. 21(1), (2)), post-shipment
checks and information exchange (Arts. 27, 28), customs references and verification
(Art. 29(1) to (4)), seizure data (Art. 30(5), (6)), destruction costs (Art. 30(7)), fees
(Art. 33), the functions of the electronic licensing system (Art. 34(1) to (5)), secure
procedures and powers (Arts. 36, 37), penalties and whistle-blowers (Art. 38), the coordination
group (Art. 39), committee procedure (Art. 43) and the correlation table (Annex V).
-/

namespace EuLaw.Security.FirearmsTrade

open EuLaw.Time
open EuLaw.Institutions.AccessToDocuments (addWorkingDays)

/-- Annex I, Part II of Directive (EU) 2021/555: the categories A, B and C, reused. -/
abbrev Category := EuLaw.Security.FirearmsDirective.Category

/-! ## Dates and staged application (Arts. 34, 40, 44, 46) -/

/-- Publication in the Official Journal: OJ L, 2025/41, 22.1.2025. -/
def published : Date := ⟨2025, 1, 22⟩

/-- Art. 46, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 46: entry into force on 11 February 2025. -/
theorem inForce_eq : inForce = ⟨2025, 2, 11⟩ := by decide

/-- Art. 46, third paragraph: the provisions listed there apply from 11 February 2025. -/
def earlyApplication : Date := ⟨2025, 2, 11⟩

/-- Art. 46, second paragraph: the Regulation applies from 12 February 2029. -/
def generalApplication : Date := ⟨2029, 2, 12⟩

/-- Art. 46: the early provisions apply from the day of entry into force. -/
theorem earlyApplication_eq_inForce : earlyApplication = inForce := by decide

/-- The date at which this module states the law: 24 December 2026. -/
def modelDate : Date := ⟨2026, 12, 24⟩

/-- Art. 46: the general application date is the one used in the 258/2012 module for the
    switch of regime (`Firearms.recastApplies`). -/
theorem generalApplication_eq_recast : generalApplication = Firearms.recastApplies := rfl

/-- A provision of the Regulation: an article and, optionally, a paragraph. -/
structure Provision where
  /-- The article number. -/
  art : Nat
  /-- The paragraph, or `none` for the whole article. -/
  para : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 46, third paragraph: whole articles applicable from 11 February 2025. -/
def earlyArticles : List Nat := [14, 15, 16, 17, 18, 34, 35, 38, 39, 40, 41, 42, 43, 44, 46]

/-- Art. 46, third paragraph: single paragraphs applicable from 11 February 2025 (Art. 2(2),
    8(2), 9(1), 11(6), 30(8)). -/
def earlyParagraphs : List (Nat × Nat) := [(2, 2), (8, 2), (9, 1), (11, 6), (30, 8)]

/-- Art. 46, third paragraph: the provision is among those applicable from 11 February 2025. -/
def Provision.early (p : Provision) : Bool :=
  earlyArticles.contains p.art ||
    match p.para with
    | some q => earlyParagraphs.contains (p.art, q)
    | none => false

/-- Art. 46: the date from which a provision applies. -/
def Provision.appliesFrom (p : Provision) : Date :=
  if p.early then earlyApplication else generalApplication

/-- Art. 46: the provision applies on day `d`. -/
def Provision.applicable (p : Provision) (d : Date) : Bool := decide (p.appliesFrom ≤ d)

/-- Art. 46: on 24 December 2026, Art. 9(1) applies but Art. 9(2) does not. -/
theorem art9_split :
    (Provision.mk 9 (some 1)).applicable modelDate = true ∧
      (Provision.mk 9 (some 2)).applicable modelDate = false := by decide

/-- Art. 46: on 24 December 2026, the import and export procedures (Arts. 10, 19, 20, 25) and
    the repeal of Regulation 258/2012 (Art. 45) do not yet apply. -/
theorem core_not_yet_applicable :
    [10, 19, 20, 25, 45].all (fun a => !(Provision.mk a none).applicable modelDate) = true := by
  decide

/-- Art. 46: on 24 December 2026, the national import restrictions (Arts. 14 to 18), the
    electronic licensing system (Art. 34) and the transitional rules (Art. 44) apply. -/
theorem early_applicable :
    [14, 15, 16, 17, 18, 34, 35, 44].all (fun a => (Provision.mk a none).applicable modelDate)
      = true := by decide

/-- Art. 46: whole articles (1 to 46) none of whose content applies on day `d`, counting an
    article as applicable if one of its paragraphs is. -/
def notYetApplicable (d : Date) : List Nat :=
  (List.range 47).filter fun a =>
    decide (1 ≤ a) && !(Provision.mk a none).applicable d &&
      !(earlyParagraphs.any fun x => x.1 == a && (Provision.mk a (some x.2)).applicable d)

/-- Art. 46: the articles of which nothing applies on 24 December 2026. -/
theorem notYetApplicable_eq :
    notYetApplicable modelDate =
      [1, 3, 4, 5, 6, 7, 10, 12, 13, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 31, 32, 33,
        36, 37, 45] := by decide

/-- Art. 46: from 12 February 2029 every provision applies. -/
theorem all_applicable_2029 (p : Provision) : p.applicable generalApplication = true := by
  unfold Provision.applicable Provision.appliesFrom
  split <;> decide

/-- Arts. 44(3) and 46: on 24 December 2026 an export application is still decided under
    Regulation 258/2012. -/
theorem regime_on_modelDate : Firearms.governingRegime modelDate = .reg258_2012 := by decide

/-- Art. 34(6): the electronic licensing system shall be in place by 12 February 2027. -/
def licensingSystemDue : Date := ⟨2027, 2, 12⟩

/-- Art. 34(7): its interconnection with the EU Single Window Environment for Customs shall be
    established by 12 February 2031. -/
def interconnectionDue : Date := ⟨2031, 2, 12⟩

/-- Art. 34(6), (7): on 24 December 2026 neither deadline has passed, and the system is due
    before the general application date. -/
theorem system_dates :
    modelDate < licensingSystemDue ∧ licensingSystemDue < generalApplication ∧
      generalApplication < interconnectionDue := by decide

/-- Art. 40(2): designation of the competent authorities by 12 August 2025. -/
def designationDue : Date := ⟨2025, 8, 12⟩

/-- Art. 40(4): first interim application report by 12 February 2030. -/
def interimReportDue : Date := ⟨2030, 2, 12⟩

/-- Art. 40(4): review in any event every 10 years. -/
def reviewIntervalYears : Nat := 10

/-- Art. 44(4): national import restrictions in force on 11 February 2025 are notified by
    12 August 2028. -/
def existingRestrictionsNotificationDue : Date := ⟨2028, 8, 12⟩

/-- Art. 44(1): until 12 February 2029 each Member State reports by 31 July each year. -/
def transitionalReportDue (year : Nat) : Date := ⟨year, 7, 31⟩

/-- Art. 44(1): the years in which a transitional report is due (between the early application
    date and 12 February 2029). -/
def transitionalReportYears : List Nat :=
  ((List.range 10).map (2025 + ·)).filter fun y =>
    decide (earlyApplication ≤ transitionalReportDue y) &&
      decide (transitionalReportDue y < generalApplication)

/-- Art. 44(1): transitional reports are due on 31 July 2025, 2026, 2027 and 2028. -/
theorem transitionalReportYears_eq : transitionalReportYears = [2025, 2026, 2027, 2028] := by
  decide

/-- Art. 44(2) and (3): authorisations granted before, or pending on, 12 February 2029 remain
    valid at most until 12 February 2030 (the date in the 258/2012 module). -/
def transitionalValidityEnd : Date := Firearms.transitionalValidityEnd

/-- Art. 44(2): last day of validity of an authorisation granted before 12 February 2029 whose
    own expiry date is `ownExpiry`. -/
def oldAuthorisationExpiry (ownExpiry : Date) : Date :=
  if ownExpiry ≤ transitionalValidityEnd then ownExpiry else transitionalValidityEnd

/-- Art. 44(2): an old authorisation never runs beyond 12 February 2030. -/
theorem oldAuthorisationExpiry_le (e : Date) :
    oldAuthorisationExpiry e ≤ ⟨2030, 2, 12⟩ := by
  unfold oldAuthorisationExpiry
  have h : transitionalValidityEnd = ⟨2030, 2, 12⟩ := Firearms.transitionalValidityEnd_eq
  split
  · rename_i hle; rw [h] at hle; exact hle
  · rw [h]; exact Nat.le_refl _

/-! ## Listed goods (Art. 2(1)(1) and Annex I) -/

/-- Art. 2(1)(1) and Annex I: the kinds of listed goods. -/
inductive Good where
  /-- Annex I, Part I: firearms, missiles and ammunition of categories A to C, classified as in
      Directive (EU) 2021/555 (Art. 2(1)(2), (7), (8)); a deactivated firearm is point C6. -/
  | partI (i : EuLaw.Security.FirearmsDirective.Item)
  /-- Annex I, Part II(1): collections and collectors' pieces of historical interest. -/
  | collectorsPiece
  /-- Annex I, Part II(2): ammunition or its components, listed only if the components are
      themselves subject to authorisation in the Member State. -/
  | ammunitionComponent (subjectToAuthorisation : Bool)
  /-- Annex I, Part II(3) and Art. 2(1)(4), (6): essential components, possibly semi-finished,
      with the category of the firearm they belong to. -/
  | essentialComponent (semiFinished : Bool) (cat : Option Category)
  /-- Annex I, Part II(3) and Art. 2(1)(5): semi-finished firearms. -/
  | semiFinishedFirearm (cat : Option Category)
  /-- Annex I, Part III and Art. 8: alarm and signal weapons, listed only if non-convertible (a
      convertible one is a firearm under Art. 14 of Directive (EU) 2021/555, entered as Part I). -/
  | alarmSignal (nonConvertible : Bool)
  /-- Annex I, Part IV and Art. 2(1)(3): sound moderators. -/
  | soundModerator

namespace Good

/-- Art. 2(1)(1): the good is listed in Annex I. -/
def listed : Good → Bool
  | .partI i => i.category.isSome
  | .collectorsPiece => true
  | .ammunitionComponent s => s
  | .essentialComponent _ _ => true
  | .semiFinishedFirearm _ => true
  | .alarmSignal nc => nc
  | .soundModerator => true

/-- Arts. 3, 9(2)(c), 10(1), 11(5), 19(3)(d): the category of the listed good, if any. -/
def category : Good → Option Category
  | .partI i => i.category
  | .essentialComponent _ c => c
  | .semiFinishedFirearm c => c
  | _ => none

/-- Art. 9(3), (4): semi-finished firearms and semi-finished essential components. -/
def semiFinished : Good → Bool
  | .essentialComponent s _ => s
  | .semiFinishedFirearm _ => true
  | _ => false

/-- Arts. 20(6) and 21(3): a firearm of Annex I, Part I. -/
def isFirearm : Good → Bool
  | .partI (.firearm _) => true
  | _ => false

/-- Arts. 7 and 20(5): a deactivated firearm. -/
def isDeactivated : Good → Bool
  | .partI (.firearm f) => f.deactivated
  | _ => false

/-- Art. 8: an alarm and signal weapon. -/
def isAlarm : Good → Bool
  | .alarmSignal _ => true
  | _ => false

end Good

/-- Annex I, Part I, point C6: a deactivated firearm that had a category is a listed good,
    whereas Regulation 258/2012 (Art. 3(1)(e)) left deactivated firearms out. -/
theorem deactivated_listed (f : EuLaw.Security.FirearmsDirective.Firearm)
    (h : f.deactivated = true)
    (hc : (EuLaw.Security.FirearmsDirective.baseCategory f).isSome = true) :
    (Good.partI (.firearm f)).listed = true ∧ (Good.partI (.firearm f)).category = some .C := by
  have := EuLaw.Security.FirearmsDirective.deactivated_category f h hc
  simp [Good.listed, Good.category, EuLaw.Security.FirearmsDirective.Item.category, this]

/-! ## Illicit trafficking (Art. 2(1)(35)) -/

/-- Art. 2(1)(35): facts on a movement to, from or across a Member State and a third country. -/
structure Movement where
  /-- (a) the Member State authorised it under this Regulation. -/
  authorised : Bool
  /-- (b) the goods are marked under the rules of Art. 6(1). -/
  markedArt6_1 : Bool
  /-- (c) the goods are declared for release for free circulation without the marking of
      Art. 6(2), not being exempt under Art. 6(2) or (3). -/
  releasedUnmarked : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1)(35): illicit trafficking if any of points (a) to (c) applies. -/
def Movement.illicit (m : Movement) : Bool :=
  !m.authorised || !m.markedArt6_1 || m.releasedUnmarked

/-- Art. 2(1)(35)(a): an unauthorised movement is illicit trafficking however it is marked. -/
theorem unauthorised_illicit (m : Movement) (h : m.authorised = false) : m.illicit = true := by
  simp [Movement.illicit, h]

/-! ## Scope (Art. 3) -/

/-- Art. 3: facts deciding whether the Regulation applies. -/
structure ScopeFacts where
  /-- (a) State-to-State transaction or State transfer. -/
  stateTransaction : Bool := false
  /-- (b), (c) included in the Common Military List of the European Union. -/
  commonMilitaryList : Bool := false
  /-- (b), (c) exported or re-exported. -/
  exportOrReexport : Bool := false
  /-- (b) temporarily exported or re-exported under Art. 22. -/
  temporaryUnderArt22 : Bool := false
  /-- (c) destined for armed forces, police or public authorities. -/
  forPublicForces : Bool := false
  /-- (d) destined for the armed forces, police or public authorities of the Member States. -/
  forMemberStateForces : Bool := false
  /-- (e) an antique firearm as defined by national law. -/
  antiqueUnderNationalLaw : Bool := false
  /-- (e) the year of manufacture, if known. -/
  manufactureYear : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 3(e): antique firearms exclude firearms manufactured after 1899; a firearm of unknown
    year is not treated as antique. -/
def ScopeFacts.antique (s : ScopeFacts) : Bool :=
  s.antiqueUnderNationalLaw &&
    match s.manufactureYear with
    | some y => decide (y ≤ 1899)
    | none => false

/-- Art. 3(a) to (e): the Regulation does not apply. -/
def ScopeFacts.excluded (cat : Option Category) (s : ScopeFacts) : Bool :=
  s.stateTransaction ||
    (cat == some .A && s.commonMilitaryList && s.exportOrReexport && !s.temporaryUnderArt22) ||
    (cat == some .B && s.commonMilitaryList && s.exportOrReexport && s.forPublicForces) ||
    (cat.isSome && s.forMemberStateForces) ||
    s.antique

/-- Arts. 2(1)(1) and 3: the good is listed and the transaction is not excluded. -/
def inScope (g : Good) (s : ScopeFacts) : Bool := g.listed && !s.excluded g.category

/-- Art. 3(b): a category A Common Military List good temporarily exported under Art. 22 stays
    within scope. -/
theorem military_temporary_in_scope (g : Good) (hc : g.category = some .A) (hl : g.listed = true) :
    inScope g
      ({ commonMilitaryList := true, exportOrReexport := true, temporaryUnderArt22 := true } :
        ScopeFacts) = true := by
  simp [inScope, ScopeFacts.excluded, ScopeFacts.antique, hc, hl]

/-- Art. 3(e): a firearm made in 1900 is no antique, whatever national law says. -/
theorem made_1900_not_antique :
    ({ antiqueUnderNationalLaw := true, manufactureYear := some 1900 } : ScopeFacts).antique
      = false := by decide

/-! ## Customs formalities (Art. 4) -/

/-- Art. 4(1)(a) to (f): simplified customs formalities. -/
inductive Formality where
  /-- (a) simplified declaration (Art. 166 UCC). -/
  | simplifiedDeclaration
  /-- (b) entry in the declarant's records (Art. 182 UCC). -/
  | entryInRecords
  /-- (c) self-assessment (Art. 185 UCC). -/
  | selfAssessment
  /-- (d) specific dataset (Art. 143a of Delegated Regulation 2015/2446). -/
  | specificDataset
  /-- (e) reduced dataset (Art. 144 of Delegated Regulation 2015/2446). -/
  | reducedDataset
  /-- (f) oral declaration or other act (Arts. 135 to 141 of Delegated Regulation 2015/2446). -/
  | oralOrOtherAct
  deriving DecidableEq, Repr

/-- Art. 4: whether listed goods may use a formality; only points (a) and (b), and only under a
    single authorisation for simplified procedures still valid under Art. 345(4) of Implementing
    Regulation 2015/2447. -/
def formalityAllowed (legacySingleAuthorisation : Bool) (f : Formality) : Bool :=
  legacySingleAuthorisation && (f == .simplifiedDeclaration || f == .entryInRecords)

/-- Art. 4(1)(f): listed goods can never be declared orally. -/
theorem no_oral_declaration (b : Bool) : formalityAllowed b .oralOrOtherAct = false := by
  cases b <;> decide

/-! ## Import requirements (Arts. 6 to 8) -/

/-- Art. 6: marking facts for goods entering the customs territory. -/
structure Marking where
  /-- Art. 6(1): the good is a firearm. -/
  firearm : Bool
  /-- Art. 6(1): marked under Art. 8(1)(a) of the UN Firearms Protocol. -/
  unProtocol81a : Bool
  /-- Art. 6(2): marked under Art. 4 of Directive (EU) 2021/555 and Art. 8(1)(b) of the UN
      Firearms Protocol. -/
  importMarking : Bool
  /-- Art. 6(3): of particular historical importance (Art. 4(2) of Directive 2021/555). -/
  historical : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1), (3): the good may be imported or re-exported. -/
def Marking.mayImport (m : Marking) : Bool := m.historical || !m.firearm || m.unProtocol81a

/-- Art. 6(2), (3): the good may be declared for release for free circulation; a dealer may mark
    without delay after release. -/
def Marking.mayRelease (m : Marking) (dealer : Bool) : Bool :=
  m.historical || (m.mayImport && (m.importMarking || dealer))

/-- Art. 6(2): a dealer may release a good before applying the import marking, but not an
    unmarked firearm (Art. 6(1)). -/
theorem dealer_needs_un_marking (m : Marking) (hf : m.firearm = true)
    (hu : m.unProtocol81a = false) (hh : m.historical = false) : m.mayRelease true = false := by
  simp [Marking.mayRelease, Marking.mayImport, hf, hu, hh]

/-- Art. 7(1): a deactivated firearm may be released or admitted temporarily only with its
    deactivation certificate and the marking of Art. 15 of Directive 2021/555. -/
def deactivatedReleasable (certificate marked : Bool) : Bool := certificate && marked

/-- Art. 8(1): an import authorisation for an alarm and signal weapon requires compliance with
    the technical specifications of Art. 14(2) of Directive 2021/555 or listing as a
    non-convertible model under Art. 8(2). -/
def alarmImportable (meetsSpecifications listedNonConvertible : Bool) : Bool :=
  meetsSpecifications || listedNonConvertible

/-! ## Import authorisation (Arts. 9 and 10) -/

/-- Art. 9(2): kinds of import authorisation. -/
inductive ImportKind where
  /-- (a) one shipment, at most 1 year. -/
  | single
  /-- (b) multiple shipments, at most 3 years. -/
  | multiple
  /-- (c) Union general authorisation for authorised economic operators, categories B and C. -/
  | unionGeneral
  deriving DecidableEq, Repr

/-- Art. 9(2)(a), (b): maximum validity in months; none stated for (c). -/
def ImportKind.maxMonths : ImportKind → Option Nat
  | .single => some 12
  | .multiple => some 36
  | .unionGeneral => none

/-- Art. 9(2)(c): the Union general import authorisation covers categories B and C only, and only
    authorised economic operators for security and safety. -/
def unionGeneralAvailable (cat : Option Category) (aeoSecurity : Bool) : Bool :=
  aeoSecurity && (cat == some .B || cat == some .C)

/-- Art. 9(2)(c) and 19(3)(d): no Union general authorisation for category A. -/
theorem no_unionGeneral_A (b : Bool) : unionGeneralAvailable (some .A) b = false := by
  cases b <;> decide

/-- Art. 9(3), (4): the applicant may apply (and Art. 9(5): the application is accepted). -/
def importEntitled (g : Good) (permittedUnderDirective dealerOrBroker : Bool) : Bool :=
  if g.semiFinished then dealerOrBroker else permittedUnderDirective

/-- Art. 9(4): a private person permitted to possess firearms cannot apply for semi-finished
    goods. -/
theorem semiFinished_dealers_only (g : Good) (h : g.semiFinished = true) :
    importEntitled g true false = false := by
  simp [importEntitled, h]

/-- Arts. 10(1) and 20(1): normal processing time in working days. -/
def processingWorkingDays : Nat := 90

/-- Arts. 10(1) and 20(1): extended processing time in working days. -/
def processingWorkingDaysExtended : Nat := 110

/-- Art. 10(1): the extension is available for duly justified reasons or for category A goods. -/
def importExtensionAvailable (justified : Bool) (cat : Option Category) : Bool :=
  justified || cat == some .A

/-- Arts. 10(1) and 20(1): last day (day number) for the decision. -/
def decisionDeadline (hol : List Date) (complete : Date) (extended : Bool) : Nat :=
  addWorkingDays hol complete.toDays
    (if extended then processingWorkingDaysExtended else processingWorkingDays)

/-- Arts. 10(1) and 20(1): the extension only lengthens the period. -/
theorem decisionDeadline_mono (hol : List Date) (c : Date) :
    decisionDeadline hol c false ≤ decisionDeadline hol c true :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono hol _ (by decide)

/-- Art. 10(1): the new 90-working-day period is longer than the 60 working days of
    Art. 7(4) of Regulation 258/2012, and so is the extension (110 against 90). -/
theorem longer_than_258 :
    Firearms.processingWorkingDays < processingWorkingDays ∧
      Firearms.processingWorkingDaysExceptional < processingWorkingDaysExtended := by decide

/-- Arts. 10(2) and 25(1): the criminal records and facts on the persons concerned. -/
structure Persons where
  /-- Arts. 10(2)(b), 25(1)(d): the applicant is a legal person. -/
  legalPerson : Bool := false
  /-- Arts. 10(2)(a), (b)(i), 25(1)(b), (d)(i): convictions of the applicant. -/
  applicant : List Firearms.Conviction := []
  /-- Arts. 10(2)(b)(ii), 25(1)(d)(ii): convictions of persons in charge of the legal person or
      exercising control over its management. -/
  managers : List Firearms.Conviction := []
  /-- Arts. 10(2)(d), 25(1)(e): clear indications of a security threat or of inability to meet
      the obligations. -/
  securityThreat : Bool := false
  deriving Repr

/-- Arts. 10(2)(a), (b) and 25(1)(b), (d): a disqualifying criminal record. -/
def Persons.disqualified (p : Persons) : Bool :=
  p.applicant.any Firearms.Conviction.disqualifies ||
    (p.legalPerson && p.managers.any Firearms.Conviction.disqualifies)

/-- An application for an import authorisation (Art. 9). -/
structure ImportApplication where
  /-- Art. 44(3): the date of the application. -/
  applied : Date
  /-- The goods. -/
  good : Good
  /-- Art. 3. -/
  scope : ScopeFacts := {}
  /-- Art. 9(3): permitted under Directive 2021/555 to manufacture, acquire, possess or trade. -/
  permitted : Bool := true
  /-- Art. 9(4): a dealer or broker. -/
  dealerOrBroker : Bool := false
  /-- Art. 10(2)(a), (b), (d). -/
  persons : Persons := {}
  /-- Art. 10(2)(c), (5): the firearm is declared lost, stolen, under investigation or sought for
      seizure (SIS checked). -/
  lostOrStolen : Bool := false
  /-- Art. 13(2): another Member State on the planned movement objected in time. -/
  objection : Bool := false
  /-- Art. 8(1): for an alarm and signal weapon, the device meets Art. 8(1). -/
  alarmOk : Bool := true

/-- Outcome of the mandatory tests on an application for an authorisation. -/
inductive Outcome where
  /-- Art. 44(3): applied before 12 February 2029; decided under the rules applicable before
      (Regulation 258/2012 for exports, national law for imports). -/
  | priorRules
  /-- Arts. 2(1)(1) and 3: not a listed good, or excluded. -/
  | notCovered
  /-- Arts. 9(5) and 19(5): the applicant is not entitled; the application is not accepted. -/
  | notAccepted
  /-- Arts. 8(1), 13(2), 19(4), 20(2), (5), (6), 21(3): a condition for granting is missing. -/
  | notGrantable
  /-- Arts. 10(2), 24(3), 25(1): refusal compelled by the Regulation. -/
  | mustRefuse
  /-- Grantable, the discretion of Arts. 10(3) and 24(1) remaining; the flag says whether the
      refusals of other Member States must be notified if granted (Art. 24(4)). -/
  | grantable (notifyRefusingStates : Bool)
  deriving DecidableEq, Repr

/-- Arts. 8 to 10, 13(2) and 44(3): outcome of the mandatory tests on an import application. -/
def assessImport (a : ImportApplication) : Outcome :=
  if Firearms.governingRegime a.applied == .reg258_2012 then .priorRules
  else if !inScope a.good a.scope then .notCovered
  else if !importEntitled a.good a.permitted a.dealerOrBroker then .notAccepted
  else if a.persons.disqualified || a.lostOrStolen || a.persons.securityThreat then .mustRefuse
  else if a.objection || (a.good.isAlarm && !a.alarmOk) then .notGrantable
  else .grantable false

/-- Art. 44(3): before 12 February 2029 the new import procedure is never used. -/
theorem import_prior (a : ImportApplication) (h : a.applied < generalApplication) :
    assessImport a = .priorRules := by
  have : Firearms.governingRegime a.applied = .reg258_2012 := by
    simp [Firearms.governingRegime, ← generalApplication_eq_recast, h]
  simp [assessImport, this]

/-- Art. 10(2)(c): a firearm reported stolen is refused, whoever applies. -/
theorem stolen_refused (a : ImportApplication) (hd : ¬ a.applied < generalApplication)
    (hs : inScope a.good a.scope = true)
    (he : importEntitled a.good a.permitted a.dealerOrBroker = true)
    (hl : a.lostOrStolen = true) : assessImport a = .mustRefuse := by
  have : Firearms.governingRegime a.applied = .reg2025_41 := by
    simp [Firearms.governingRegime, ← generalApplication_eq_recast, hd]
  simp [assessImport, this, hs, he, hl]

/-- Arts. 10(8) and 24(5): monitoring threshold, in months (2 years). -/
def monitoringMonths : Nat := 24

/-- Arts. 10(8) and 24(5): date of the monitoring of an authorisation granted for longer than
    2 years. -/
def monitoringDue (granted : Date) (durationMonths : Nat) : Option Date :=
  if monitoringMonths < durationMonths then some (granted.addMonths monitoringMonths) else none

/-! ## Temporary entry (Art. 11) -/

/-- Arts. 11(2)(b) and 22(1)(a): who travels with accompanied personal effects. -/
inductive Traveller where
  /-- A hunter. -/
  | hunter
  /-- A historical re-enactor. -/
  | reenactor
  /-- A sport shooter. -/
  | sportShooter
  deriving DecidableEq, Repr

/-- Arts. 11(2)(b)(ii) and 22(1)(a)(iii): maximum rounds of ammunition; none is stated for
    historical re-enactors. The figures are those of Art. 9 of Regulation 258/2012. -/
def roundsCap : Traveller → Option Nat
  | .hunter => some (Firearms.roundsLimit .hunter)
  | .reenactor => none
  | .sportShooter => some (Firearms.roundsLimit .sportShooter)

/-- Arts. 11(2)(b)(ii) and 22(1)(a)(iii): 800 rounds for hunters, 1 200 for sport shooters. -/
theorem roundsCap_values :
    roundsCap .hunter = some 800 ∧ roundsCap .sportShooter = some 1200 := by decide

/-- Arts. 11(2)(b)(ii) and 22(1)(a)(iii): the ammunition carried respects the cap. -/
def roundsOk (t : Traveller) (rounds : Nat) : Bool :=
  match roundsCap t with
  | some c => decide (rounds ≤ c)
  | none => true

/-- Art. 11(2): purposes of a temporary entry. -/
inductive Purpose where
  /-- (a) temporary admission for evaluation, exhibition or inward processing for repair. -/
  | evaluationExhibitionRepair
  /-- (b) accompanied personal effects of a hunter, re-enactor or sport shooter. -/
  | personalEffects (t : Traveller)
  /-- (c) transit to a third country. -/
  | transit
  deriving DecidableEq, Repr

/-- Art. 11(1), (2): facts on a temporary entry. -/
structure TemporaryEntry where
  /-- Art. 11(2): the purpose. -/
  purpose : Purpose
  /-- Art. 11(1), (2): the importer is established in the customs territory of the Union. -/
  importerEstablished : Bool := false
  /-- Art. 11(2)(a): the goods remain the property of a person established outside the Union
      and are re-exported to that person. -/
  ownerOutsideReturned : Bool := true
  /-- Art. 11(2)(b)(i), (iii): proof of the activity and the planned exit point and date. -/
  proofAndExit : Bool := true
  /-- Art. 11(2)(b)(ii): rounds of ammunition. -/
  rounds : Nat := 0
  /-- Art. 11(2)(c): final destination in a third country. -/
  thirdCountryDestination : Bool := true
  deriving DecidableEq, Repr

/-- Art. 11(2): a single import authorisation may be granted for the temporary entry. -/
def TemporaryEntry.eligible (e : TemporaryEntry) : Bool :=
  !e.importerEstablished &&
    match e.purpose with
    | .evaluationExhibitionRepair => e.ownerOutsideReturned
    | .personalEffects t => e.proofAndExit && roundsOk t e.rounds
    | .transit => e.thirdCountryDestination

/-- Art. 11(2), second and third subparagraphs: the competent Member State, given the Member
    States of the activity in order and the Member State of entry. -/
def competentState {α : Type} (p : Purpose) (activityStates : List α) (entryState : α) :
    Option α :=
  match p with
  | .transit => some entryState
  | _ => activityStates.head?

/-- Art. 11(2)(b)(ii): a sport shooter with 1 201 rounds is not eligible. -/
theorem shooter_over_cap :
    ({ purpose := .personalEffects .sportShooter, rounds := 1201 } : TemporaryEntry).eligible
      = false := by decide

/-- Art. 11(5): a national general import authorisation is possible only for category C goods
    brought by hunters, re-enactors or sport shooters invited to an activity on the organiser's
    premises. -/
def nationalGeneralImportAvailable (cat : Option Category) (p : Purpose)
    (invitedToOrganiserPremises : Bool) : Bool :=
  cat == some .C && invitedToOrganiserPremises &&
    match p with
    | .personalEffects _ => true
    | _ => false

/-! ## Re-import without authorisation (Art. 12) and consultation (Art. 13) -/

/-- Arts. 12(1)(a)(i), (iv), 12(1)(b)(i), (iv) and 22(1)(a): notice period in working days. -/
def noticeWorkingDays : Nat := 10

/-- Arts. 12(1)(a)(iii), (b)(iii) and 22(1)(b)(ii): days within which the goods come back. -/
def returnDays : Nat := 90

/-- Arts. 12(1) and 22(1)(a): notice given on `notice` is at the latest 10 working days before
    `event`. -/
def noticeInTime (hol : List Date) (notice event : Date) : Bool :=
  decide (addWorkingDays hol notice.toDays noticeWorkingDays ≤ event.toDays)

/-- Arts. 12(1) and 22(1)(a): notice in time is given at least 10 calendar days before. -/
theorem noticeInTime_calendar (hol : List Date) (n e : Date) (h : noticeInTime hol n e = true) :
    n.toDays + 10 ≤ e.toDays := by
  have h1 := EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol n.toDays noticeWorkingDays
  unfold noticeInTime noticeWorkingDays at h
  unfold noticeWorkingDays at h1
  have h2 := of_decide_eq_true h
  omega

/-- Art. 12(1)(a), (b), (2): facts on a re-import of goods previously temporarily exported. -/
structure Reimport where
  /-- Art. 12(1): EFP holder or person permitted under Directive 2021/555. -/
  permitted : Bool
  /-- Art. 12(1)(a)(ii), (b)(ii): the imported goods are the exported goods. -/
  sameGoods : Bool
  /-- Art. 12(2): the importer is the person who exported. -/
  samePerson : Bool
  /-- Day of the temporary export. -/
  exported : Date
  /-- Day of the planned re-entry. -/
  reentry : Date
  /-- Day of the notice of the reference number and of the entry time and point. -/
  notice : Date
  /-- Art. 12(3)(b): substantiated indications of a security threat. -/
  threat : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1)(a), (b), (2), (3): the re-import is allowed without an import authorisation. -/
def Reimport.allowed (hol : List Date) (r : Reimport) : Bool :=
  r.permitted && r.sameGoods && r.samePerson && !r.threat &&
    decide (r.reentry.toDays ≤ r.exported.toDays + returnDays) &&
    noticeInTime hol r.notice r.reentry

/-- Art. 12(1)(a)(iii): a return on day 91 needs an import authorisation. -/
theorem reimport_late (hol : List Date) (r : Reimport)
    (h : r.exported.toDays + 91 ≤ r.reentry.toDays) : r.allowed hol = false := by
  unfold Reimport.allowed returnDays
  have : decide (r.reentry.toDays ≤ r.exported.toDays + 90) = false :=
    decide_eq_false (by omega)
  simp [this]

/-- Arts. 13(2) and 19(4): objection period in working days. -/
def objectionWorkingDays : Nat := 10

/-- Art. 13(4): objection period of the Member State of the planned re-entry point. -/
def reentryObjectionWorkingDays : Nat := 5

/-- Arts. 13(2), (4) and 19(4): an objection binds if made within `n` working days of the day
    the information was provided; silence is approval. -/
def objectionBinds (hol : List Date) (n : Nat) (informed : Date) (objection : Option Date) :
    Bool :=
  match objection with
  | some d => decide (d.toDays ≤ addWorkingDays hol informed.toDays n)
  | none => false

/-- Art. 13(2): no objection, no refusal. -/
theorem silence_is_approval (hol : List Date) (n : Nat) (i : Date) :
    objectionBinds hol n i none = false := rfl

/-! ## National import restrictions (Arts. 14 to 18; applicable since 11 February 2025) -/

/-- Art. 14: grounds for quantitative restrictions on imports. -/
inductive RestrictionGround where
  /-- Public policy. -/
  | publicPolicy
  /-- Public security. -/
  | publicSecurity
  /-- Industrial and commercial property. -/
  | industrialCommercialProperty
  deriving DecidableEq, Repr

/-- Art. 16(3): the notification precedes the adoption by at least 6 months. -/
def notificationMonths : Nat := 6

/-- Art. 16(3): the notification on `notified` allows adoption on `adoption`. -/
def notifiedInTime (notified adoption : Date) : Bool :=
  decide (notified.addMonths notificationMonths ≤ adoption)

/-- Art. 17(2): the Commission decides within 120 working days. -/
def commissionWorkingDays : Nat := 120

/-- Art. 17(2): last day for the Commission's decision, counted from the receipt of the
    notification or, if more information was needed, of that information. -/
def commissionDeadline (hol : List Date) (notification : Date) (additional : Option Date) :
    Nat :=
  addWorkingDays hol (additional.getD notification).toDays commissionWorkingDays

/-- Art. 17(2): additional information received later postpones the deadline. -/
theorem commissionDeadline_later (hol : List Date) (n a : Date) (h : n ≤ a) :
    commissionDeadline hol n none ≤ commissionDeadline hol n (some a) :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono_start hol h _

/-- Art. 17(1): the Commission's assessment of a notified restriction. -/
structure RestrictionAssessment where
  /-- (a) the measure conflicts with Union law. -/
  conflictsWithUnionLaw : Bool := false
  /-- (a) the conflict relates only to incompatibilities from the allocation of competences. -/
  competenceOnly : Bool := false
  /-- (b) inconsistent with the common commercial policy (Part Five, Titles I and II, TFEU). -/
  inconsistentWithCCP : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 15 and 17(1): the Commission shall authorise the restriction. -/
def RestrictionAssessment.authorise (r : RestrictionAssessment) : Bool :=
  !((r.conflictsWithUnionLaw && !r.competenceOnly) || r.inconsistentWithCCP)

/-- Art. 17(1)(a): a conflict arising only from the allocation of competences is no ground to
    withhold the authorisation. -/
theorem competence_conflict_authorised :
    ({ conflictsWithUnionLaw := true, competenceOnly := true } : RestrictionAssessment).authorise
      = true := by decide

/-- Art. 44(4): a restriction in force on 11 February 2025 notified on `d` is notified in time. -/
def existingRestrictionNotifiedInTime (d : Date) : Bool :=
  decide (d ≤ existingRestrictionsNotificationDue)

/-! ## Export authorisation (Arts. 19 to 21) -/

/-- Art. 19(3): forms of export authorisation. -/
inductive ExportKind where
  /-- (a) one exporter, one shipment, one identified recipient. -/
  | single
  /-- (b) one exporter, multiple shipments, one or several recipients and third countries. -/
  | multiple
  /-- (c) national general export authorisation. -/
  | nationalGeneral
  /-- (d) Union general authorisation for authorised economic operators, categories B and C. -/
  | unionGeneral
  deriving DecidableEq, Repr

/-- Art. 19(3)(a), (b): whether an individual authorisation covers a number of shipments and of
    recipients; the multiple authorisation now covers several recipients (the global
    authorisation of Regulation 258/2012 is merged into it). -/
def ExportKind.covers : ExportKind → (shipments recipients : Nat) → Bool
  | .single, s, r => s == 1 && r == 1
  | .multiple, s, r => decide (1 ≤ s) && decide (1 ≤ r)
  | _, _, _ => true

/-- Art. 19(3)(b): several recipients no longer need a separate kind of authorisation, whereas
    Art. 2(14) of Regulation 258/2012 required a global one. -/
theorem multiple_several_recipients :
    ExportKind.multiple.covers 3 2 = true ∧ Firearms.AuthKind.multiple.covers 3 2 = false := by
  decide

/-- Art. 20(2), second subparagraph: the transit no-objection is not needed. -/
def transitWaived (seaOrAirWithoutTranshipment temporaryLawfulPurpose : Bool) : Bool :=
  seaOrAirWithoutTranshipment || temporaryLawfulPurpose

/-- Art. 20(4): silence of a transit country is no objection after 20 working days. -/
def tacitTransitWorkingDays : Nat := 20

/-- Art. 20(2)(b), (4): a transit country consulted on `requested` is cleared on `today`. -/
def transitCleared (hol : List Date) (requested today : Date) (objected noObjection : Bool) :
    Bool :=
  !objected && (noObjection ||
    decide (addWorkingDays hol requested.toDays tacitTransitWorkingDays < today.toDays))

/-- Art. 20(4): an express objection always blocks the transit. -/
theorem objection_blocks_transit (hol : List Date) (r t : Date) (n : Bool) :
    transitCleared hol r t true n = false := rfl

/-- Art. 20(7): maximum validity of a multiple export authorisation, in months. -/
def multipleExportMaxMonths : Nat := 36

/-- Art. 20(7): maximum validity, in months, when the third-country import authorisation states
    none. -/
def defaultMaxMonths : Nat := 12

/-- Art. 20(7): whether an export authorisation of `months` months is allowed, given the validity
    of the third-country import authorisation (`none` if it states none). -/
def exportValidityAllowed (k : ExportKind) (importValidity : Option Nat) (exceptional : Bool)
    (months : Nat) : Bool :=
  (match importValidity with
    | some v => k != .single || decide (months ≤ v)
    | none => exceptional || decide (months ≤ defaultMaxMonths)) &&
  (k != .multiple || decide (months ≤ multipleExportMaxMonths))

/-- Art. 20(7): a multiple export authorisation never exceeds 3 years. -/
theorem multiple_le_36 (v : Option Nat) (e : Bool) (m : Nat)
    (h : exportValidityAllowed .multiple v e m = true) : m ≤ 36 := by
  simp [exportValidityAllowed, multipleExportMaxMonths] at h
  exact of_decide_eq_true h.2

/-- Art. 20(7) against Art. 7(5) of Regulation 258/2012: without a stated import validity, 24
    months was allowed (minimum 9 months) and is no longer allowed (maximum 1 year). -/
theorem default_validity_reversed :
    Firearms.validityAllowed none false 24 = true ∧
      exportValidityAllowed .single none false 24 = false := by decide

/-- An application for an export authorisation (Art. 19). -/
structure ExportApplication where
  /-- Art. 44(3): the date of the application. -/
  applied : Date
  /-- The goods. -/
  good : Good
  /-- Art. 3. -/
  scope : ScopeFacts := {}
  /-- Art. 19(2): the exporter is permitted under Directive 2021/555. -/
  permitted : Bool := true
  /-- Arts. 24(1), 25(1)(a): the obligations and considerations of Art. 24(1) are met. -/
  considerationsMet : Bool := true
  /-- Art. 24(3): an arms embargo or restrictive measure (Council, OSCE, UN Security Council)
      forbids the export. -/
  embargo : Bool := false
  /-- Art. 25(1)(b), (d), (e). -/
  persons : Persons := {}
  /-- Art. 25(1)(c), (3): the firearm is declared lost, stolen or sought for seizure. -/
  lostOrStolen : Bool := false
  /-- Art. 19(4): a consulted Member State where the goods are located objected in time. -/
  objection : Bool := false
  /-- Art. 20(2)(a): proof that the importing third country authorised the import. -/
  importAuthorised : Bool := true
  /-- Art. 20(2)(b), (4): every transit country is cleared or the requirement is waived. -/
  transitOk : Bool := true
  /-- Art. 20(5): the deactivation certificate is supplied (deactivated firearms). -/
  deactivationCertificate : Bool := true
  /-- Art. 20(6): a user statement under Annex IV accompanies the application (firearms). -/
  userStatement : Bool := true
  /-- Art. 21(3): the goods are marked under Art. 4 of Directive 2021/555. -/
  marked : Bool := true
  /-- Art. 24(4): another Member State refused an authorisation that is relevant. -/
  refusedElsewhere : Bool := false

/-- Arts. 19 to 25 and 44(3): outcome of the mandatory tests on an export application. -/
def assessExport (a : ExportApplication) : Outcome :=
  if Firearms.governingRegime a.applied == .reg258_2012 then .priorRules
  else if !inScope a.good a.scope then .notCovered
  else if !a.permitted then .notAccepted
  else if !a.considerationsMet || a.embargo || a.persons.disqualified || a.lostOrStolen ||
      a.persons.securityThreat then .mustRefuse
  else if a.objection || !a.importAuthorised || !a.transitOk ||
      (a.good.isDeactivated && !a.deactivationCertificate) ||
      (a.good.isFirearm && !a.userStatement) || !a.marked then .notGrantable
  else .grantable a.refusedElsewhere

/-- Art. 44(3): an export application made on 24 December 2026 is decided under Regulation
    258/2012. -/
theorem export_modelDate (a : ExportApplication) (h : a.applied = modelDate) :
    assessExport a = .priorRules := by
  simp [assessExport, h, regime_on_modelDate]

/-- Art. 24(3): an arms embargo compels refusal of a covered export by an entitled exporter. -/
theorem embargo_refuses (a : ExportApplication) (hd : ¬ a.applied < generalApplication)
    (hs : inScope a.good a.scope = true) (hp : a.permitted = true) (he : a.embargo = true) :
    assessExport a = .mustRefuse := by
  have : Firearms.governingRegime a.applied = .reg2025_41 := by
    simp [Firearms.governingRegime, ← generalApplication_eq_recast, hd]
  simp [assessExport, this, hs, hp, he]

/-- Art. 24(4): a refusal by another Member State does not bind; it adds a duty to notify. -/
theorem refusal_elsewhere_not_binding (a : ExportApplication)
    (h : assessExport a = .grantable false) :
    assessExport { a with refusedElsewhere := true } = .grantable true := by
  unfold assessExport at h ⊢
  repeat (first | (split at h <;> simp_all) | simp_all)

/-! ## Exemptions and simplified export authorisation (Arts. 22 and 23) -/

/-- Art. 22(1)(a): temporary export by a traveller with accompanied personal effects. -/
structure TravelExport where
  /-- Who travels. -/
  traveller : Traveller
  /-- The firearms are in the traveller's lawful possession. -/
  lawfulPossession : Bool := true
  /-- (i) invitation or other proof of the activity in the third country. -/
  proofOfActivity : Bool := true
  /-- (ii) a European firearms pass covering the firearms (Art. 17 of Directive 2021/555). -/
  europeanFirearmsPass : Bool := true
  /-- (iii) rounds of ammunition. -/
  rounds : Nat := 0
  /-- Day of the submission through the electronic licensing system. -/
  submitted : Date
  /-- Day the goods are brought out of the Union. -/
  exit : Date
  deriving DecidableEq, Repr

/-- Art. 22(1)(a): no export authorisation is required. -/
def TravelExport.exempt (hol : List Date) (t : TravelExport) : Bool :=
  t.lawfulPossession && t.proofOfActivity && t.europeanFirearmsPass &&
    roundsOk t.traveller t.rounds && noticeInTime hol t.submitted t.exit

/-- Art. 22(1)(a): without the European firearms pass there is no exemption (unlike
    Art. 9(1)(b) of Regulation 258/2012, which accepted another document when leaving through the
    Member State of residence). -/
theorem travel_needs_pass (hol : List Date) (t : TravelExport)
    (h : t.europeanFirearmsPass = false) : t.exempt hol = false := by
  simp [TravelExport.exempt, h]

/-- Art. 22(1)(b): re-export by a traveller after temporary admission, within 90 days of entry,
    to an owner established outside the Union, with the reference numbers. -/
def reexportExempt (ownerOutsideReturned references : Bool) (entry exit : Date) : Bool :=
  ownerOutsideReturned && references && decide (exit.toDays ≤ entry.toDays + returnDays)

/-- Art. 22(3): suspension of the export in working days, extendable for duly justified
    reasons. -/
def suspensionWorkingDays (extended : Bool) : Nat := if extended then 30 else 10

/-- Art. 22(3): last day of a suspension starting on `start`. -/
def suspensionEnd (hol : List Date) (start : Date) (extended : Bool) : Nat :=
  addWorkingDays hol start.toDays (suspensionWorkingDays extended)

/-- Art. 22(3): the suspension counts in working days, so it lasts at least as long as the
    calendar days of Art. 9(1)(c) of Regulation 258/2012. -/
theorem suspension_at_least_calendar (hol : List Date) (s : Date) (e : Bool) :
    s.toDays + (if e then Firearms.suspensionDaysExceptional else Firearms.suspensionDays)
      ≤ suspensionEnd hol s e := by
  have := EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol s.toDays
    (suspensionWorkingDays e)
  cases e <;> simp_all [suspensionWorkingDays, Firearms.suspensionDays,
    Firearms.suspensionDaysExceptional, suspensionEnd]

/-- Art. 23(1): situations for a simplified export authorisation. -/
inductive Simplified where
  /-- (a) re-export within 180 days after temporary admission for evaluation, exhibition or
      repair. -/
  | reexportAfterAdmission
  /-- (b) re-export from temporary storage within the time limit of Art. 149 UCC. -/
  | temporaryStorage
  /-- (c) temporary export for evaluation, exhibition or repair, lawful possession proved. -/
  | temporaryExport
  deriving DecidableEq, Repr

/-- Art. 23(1)(a): days for the re-export. -/
def reexportDays : Nat := 180

/-- Art. 23(3): processing time in working days, extendable for duly justified reasons. -/
def simplifiedWorkingDays (extended : Bool) : Nat := if extended then 40 else 20

/-- Art. 23(5): maximum validity, in months, of a simplified export authorisation under
    para. 1(c): that of the import authorisation, or 1 year if it states none or none is
    required. -/
def simplifiedMaxMonths (importValidity : Option Nat) : Nat :=
  importValidity.getD defaultMaxMonths

/-- Art. 23(3) and 20(1): the simplified procedure is always faster than the ordinary one. -/
theorem simplified_faster (e : Bool) : simplifiedWorkingDays e < processingWorkingDays := by
  cases e <;> decide

/-! ## Proof of receipt (Art. 26) and customs holds (Arts. 29(5), 30) -/

/-- Art. 26(1): days after exit to provide proof of receipt. -/
def proofOfReceiptDays : Nat := 45

/-- Art. 26(1): last day for the proof of receipt. -/
def proofOfReceiptDue (exit : Date) : Date := exit.addDays proofOfReceiptDays

/-- Arts. 29(5) and 30(1): hours within which customs inform the competent authority. -/
def customsInformHours : Nat := 24

/-- Arts. 29(5) and 30(2): reply period in working days, extendable for duly substantiated
    reasons. -/
def replyWorkingDays (extended : Bool) : Nat := if extended then 30 else 10

/-- Art. 29(5): grounds for customs not to release listed goods. -/
def customsHoldGround (scopeDoubt infoIgnored materialChange nonCompliant : Bool) : Bool :=
  scopeDoubt || infoIgnored || materialChange || nonCompliant

/-- Outcome of a customs hold. -/
inductive HoldOutcome where
  /-- The competent authority allowed release, or (Art. 29(5)) did not reply in time. -/
  | release
  /-- The competent authority decided further action. -/
  | furtherAction
  /-- Still within the reply period, goods held. -/
  | held
  deriving DecidableEq, Repr

/-- Arts. 29(5) and 30(2), (3): state of a hold on day `today`, the competent authority having
    been informed on `informed`; `releaseOnSilence` is true under Art. 29(5) and false for a
    non-compliant shipment under Art. 30. -/
def holdState (hol : List Date) (informed today : Date) (extended releaseOnSilence : Bool)
    (decision : Option Bool) : HoldOutcome :=
  match decision with
  | some true => .release
  | some false => .furtherAction
  | none =>
    if releaseOnSilence &&
        decide (addWorkingDays hol informed.toDays (replyWorkingDays extended) < today.toDays)
    then .release else .held

/-- Art. 30: a non-compliant shipment is never released by the authority's silence. -/
theorem noncompliant_not_released_by_silence (hol : List Date) (i t : Date) (e : Bool) :
    holdState hol i t e false none = .held := by
  simp [holdState]

/-! ## Records and reports (Arts. 31, 32, 35, 42) -/

/-- Art. 31(1): information kept for not less than 20 years, as under Art. 12 of Regulation
    258/2012. -/
def recordYears : Nat := Firearms.recordYears

/-- Art. 31(1): 20 years. -/
theorem recordYears_eq : recordYears = 20 := rfl

/-- Art. 31(3): exempted operations (re-imports under Art. 12(1)(a), travellers under
    Art. 22(1)(a), (b)). -/
def recordsComply (exemptOperation : Bool) (years : Nat) : Bool :=
  exemptOperation || decide (recordYears ≤ years)

/-- Art. 32(1): the Commission's annual report is due by 31 October. -/
def annualReportDue (year : Nat) : Date := ⟨year, 10, 31⟩

/-- Art. 32(3): Member States submit post-shipment and enforcement data by 31 July. -/
def memberStateDataDue (year : Nat) : Date := ⟨year, 7, 31⟩

/-- Art. 35(1): annual report on alarm and signal weapon models by 1 July. -/
def alarmReportDue (year : Nat) : Date := ⟨year, 7, 1⟩

/-- Art. 35(2): monitoring results reported every 2 years. -/
def monitoringReportIntervalYears : Nat := 2

/-- Art. 42(6): last day for an objection to a delegated act notified on `notified`: 2 months,
    extended by 2 months on the initiative of Parliament or Council. -/
def delegatedObjectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

end EuLaw.Security.FirearmsTrade
