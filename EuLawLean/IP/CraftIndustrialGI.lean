import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2025/1956: applying the craft and industrial GI Regulation

Source: Commission Implementing Regulation (EU) 2025/1956 of 29 September 2025 laying down
rules for the application of Regulation (EU) 2023/2411 of the European Parliament and of the
Council on geographical indications for craft and industrial products, OJ L series 2025/1956,
28.11.2025, ELI <http://data.europa.eu/eli/reg_impl/2025/1956/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32025R1956>) on 17 December 2026.

## Legal status on 17 December 2026

* In force. The Regulation implements Regulation (EU) 2023/2411; no consolidated version yet.
* Art. 42: entry into force on the third day following publication of 28 November 2025.

## Provisions modelled

The computable core of a 42-article procedural act:

* Art. 21: a standard amendment inextricably linked to a pending Union amendment is treated
  as part of it, proved for every combination (linked standard becomes Union, unlinked
  standard stays standard, Union stays Union either way).
* Art. 25(1): the three required items of an opposition as data, counted and proved distinct.
* Art. 25(3): the Office's one-month period to inform the Commission after the opposition
  period, as a Regulation 1182/71 period.
* Art. 29(2): the five items of the Union register reference as data, counted and proved
  distinct.
* Art. 41: the IT system under Art. 67 of Regulation 2023/2411 as the default publication
  channel, another channel only where expressly provided, the two channels proved distinct.
* Art. 42: entry into force on the third day following publication, a Regulation 1182/71
  period, proved to end on Tuesday 2 December 2025 for the Friday OJ of 28 November 2025
  (Art. 3(5) second working day) and bounded below by three days.

## Assumptions and readings

* The procedural and form articles (application forms, examination steps, communications,
  controls, competent authorities) are not modelled: they prescribe documents and exchanges,
  not computable rules. Annexes are not modelled either.
* Publication is dated by the OJ of the act's CELEX (L series 2025/1956, 28.11.2025).
-/

namespace EuLaw.IP.CraftIndustrialGI

open EuLaw.Time

/-! ## Art. 21: standard amendments linked to Union amendments -/

/-- The two kinds of amendment to a product specification. -/
inductive AmendmentKind where
  | standard
  | union
  deriving DecidableEq, Repr

/-- Art. 21: a standard amendment included in an application for a Union amendment and
    inextricably linked to it is treated as part of the Union amendment. -/
def effectiveKind (k : AmendmentKind) (linkedToUnion : Bool) : AmendmentKind :=
  if linkedToUnion then .union else k

/-- A linked standard amendment is handled as a Union one. -/
theorem linked_standard_is_union : effectiveKind .standard true = .union := rfl

/-- An unlinked standard amendment stays standard. -/
theorem unlinked_standard_stays : effectiveKind .standard false = .standard := rfl

/-- A Union amendment stays Union, linked or not. -/
theorem union_stays (b : Bool) : effectiveKind .union b = .union := by cases b <;> rfl

/-! ## Art. 25: the opposition -/

/-- The items an opposition must contain, Art. 25(1)(a) to (c). -/
inductive OppositionItem where
  | reasonedStatement
  | nationality
  | authorisationToNotify
  deriving DecidableEq, Repr

/-- Art. 25(1), in the order of the text. -/
def requiredOppositionItems : List OppositionItem :=
  [.reasonedStatement, .nationality, .authorisationToNotify]

theorem requiredOppositionItems_length : requiredOppositionItems.length = 3 := rfl

theorem requiredOppositionItems_nodup : requiredOppositionItems.Nodup := by decide

/-- Art. 25(3): the Office informs the Commission within one month after the opposition
    period expires (a Regulation 1182/71 period, holidays are a parameter). -/
def commissionInformationDeadline (hol : List Date) (oppositionPeriodEnd : Date) : Nat :=
  Reg1182_71.periodEnd hol oppositionPeriodEnd (.months 1)

/-- The deadline never falls before one month after the period end. -/
theorem lastDay_le_informationDeadline (hol : List Date) (d : Date) :
    (d.addMonths 1).toDays ≤ commissionInformationDeadline hol d :=
  Reg1182_71.lastDay_le_periodEnd hol d (.months 1)

/-! ## Art. 29: the register reference -/

/-- The items the publication in the Union register refers to, Art. 29(2). -/
inductive RegisterReferenceItem where
  | decisionNumber
  | names
  | productType
  | countryOfOrigin
  | registrationDate
  deriving DecidableEq, Repr

/-- Art. 29(2), in the order of the text. -/
def registerReferenceItems : List RegisterReferenceItem :=
  [.decisionNumber, .names, .productType, .countryOfOrigin, .registrationDate]

theorem registerReferenceItems_length : registerReferenceItems.length = 5 := rfl

theorem registerReferenceItems_nodup : registerReferenceItems.Nodup := by decide

/-! ## Art. 41: making information public -/

/-- The channels of publication. -/
inductive PublicationChannel where
  | itSystem
  | other
  deriving DecidableEq, Repr

/-- Art. 41: the IT system under Art. 67 of Regulation 2023/2411 is the channel unless
    otherwise expressly provided. -/
def publicationChannel (expresslyProvidedOtherwise : Bool) : PublicationChannel :=
  if expresslyProvidedOtherwise then .other else .itSystem

/-- The default is the IT system. -/
theorem default_it_system : publicationChannel false = .itSystem := rfl

/-- Another channel needs an express provision. -/
theorem other_only_if_express : publicationChannel true = .other := rfl

theorem channels_distinct : publicationChannel true ≠ publicationChannel false := by decide

/-! ## Art. 42: entry into force -/

/-- OJ of 28 November 2025. -/
def publication : Date := ⟨2025, 11, 28⟩

/-- Art. 42: the third day following publication, as a Regulation 1182/71 period (holidays
    are a parameter). -/
def entryDeadline (hol : List Date) (d : Date) : Nat :=
  Reg1182_71.periodEnd hol d (.days 3)

/-- 28 November 2025 is a Friday, so Art. 3(5) of Regulation 1182/71 puts the deadline on
    Tuesday 2 December 2025, the second working day after publication. -/
theorem entryDeadline_eq : entryDeadline [] publication = (⟨2025, 12, 2⟩ : Date).toDays := by
  decide

/-- The deadline never falls before three days after publication. -/
theorem three_days_le_entryDeadline (hol : List Date) (d : Date) :
    d.toDays + 3 ≤ entryDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 3

end EuLaw.IP.CraftIndustrialGI
