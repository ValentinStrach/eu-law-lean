import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EEC) No 3576/92: origin of mineral and chemical products

Source: Council Regulation (EEC) No 3576/92 of 7 December 1992 on the definition of the concept
of "originating products" applicable to certain mineral products and to certain products of the
chemical or allied industries, within the framework of preferential tariff arrangements granted
by the Community to third countries, OJ L 364, 12.12.1992, p. 1,
<https://eur-lex.europa.eu/eli/reg/1992/3576/oj>, text of CELEX 31992R3576 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31992R3576>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the beneficiary countries and territories (twenty States plus the ACP States), and the
  two ways of acquiring origin: wholly obtained, or sufficiently worked or processed.
* Art. 2: the three kinds of wholly obtained petroleum products.
* Art. 3: sufficient working or processing when the product meets the conditions of the Annex.
* Art. 4: simple operations (cleaning, decanting, desalting, water separation, filtering,
  colouring, marking, obtaining a given sulphur content by mixing) do not confer origin, nor do
  combinations or like operations.
* Art. 5: the Protocols' origin rules apply mutatis mutandis where not yet applicable, and
  products transported by pipeline across other territory count as directly transported.
* Art. 6: entry into force on the seventh day following publication, applying from 1 January
  1993.

Assumptions and readings:
* The beneficiary list follows the text exactly, with the ACP States as one entry.
* The entry into force is a Regulation (EEC, Euratom) No 1182/71 period; the OJ of 12 December
  1992 being a Saturday, the seventh day falls on a Saturday and the period ends on Monday
  21 December 1992.
-/

namespace EuLaw.Customs.OriginRules1992

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the beneficiaries -/

/-- Art. 1: the beneficiary countries and territories, the last entry grouping the ACP States.
-/
def beneficiaries : List String :=
  ["Algeria", "Austria", "Cyprus", "Czechoslovakia", "Egypt", "the Faeroes", "Finland",
   "Hungary", "Iceland", "Israel", "Jordan", "Lebanon", "Malta", "Morocco", "Norway", "Poland",
   "Sweden", "Switzerland", "Syria", "Tunisia", "the ACP States"]

theorem beneficiaries_count : beneficiaries.length = 21 := rfl

theorem beneficiaries_distinct : beneficiaries.eraseDups.length = 21 := by decide

theorem acp_states_included : "the ACP States" ∈ beneficiaries := by decide

theorem turkey_not_included : "Turkey" ∉ beneficiaries := by decide

/-- Art. 1: the two ways of acquiring origin.
-/
inductive OriginBasis where
  | whollyObtained
  | sufficientlyWorked
  deriving DecidableEq, Repr

/-- Art. 1: the two bases (a) and (b).
-/
def originBases : List OriginBasis := [.whollyObtained, .sufficientlyWorked]

theorem originBases_count : originBases.length = 2 := rfl

theorem originBases_distinct : originBases.eraseDups.length = 2 := by decide

/-! ## Art. 2: wholly obtained petroleum products -/

/-- Art. 2: the three kinds (a) to (c).
-/
inductive WhollyObtained where
  | extractedFromSoilOrSeabed
  | takenOutsideTerritorialWaters
  | producedExclusivelyFromThose
  deriving DecidableEq, Repr

/-- Art. 2: the three kinds.
-/
def whollyObtainedKinds : List WhollyObtained :=
  [.extractedFromSoilOrSeabed, .takenOutsideTerritorialWaters, .producedExclusivelyFromThose]

theorem whollyObtainedKinds_count : whollyObtainedKinds.length = 3 := rfl

theorem whollyObtainedKinds_distinct : whollyObtainedKinds.eraseDups.length = 3 := by decide

/-! ## Art. 4: the simple operations -/

/-- Art. 4: the simple operations that do not confer origin.
-/
inductive SimpleOperation where
  | cleaning
  | decanting
  | desalting
  | waterSeparation
  | filtering
  | colouring
  | marking
  | sulphurContentAdjustment
  deriving DecidableEq, Repr

/-- Art. 4: the eight named operations.
-/
def simpleOperations : List SimpleOperation :=
  [.cleaning, .decanting, .desalting, .waterSeparation, .filtering, .colouring, .marking,
   .sulphurContentAdjustment]

theorem simpleOperations_count : simpleOperations.length = 8 := rfl

theorem simpleOperations_distinct : simpleOperations.eraseDups.length = 8 := by decide

/-- Art. 4: a simple operation does not confer origin.
-/
def confersOrigin (simpleOperation : Bool) : Bool :=
  !simpleOperation

theorem simple_not_origin : confersOrigin true = false := rfl

/-- Art. 4: a combination of simple operations does not confer origin either.
-/
theorem combination_not_origin : confersOrigin (true || true) = false := rfl

/-! ## Art. 5: direct transport by pipeline -/

/-- Art. 5(2): transport is direct when it does not cross other territory, or when it does so
only by pipeline.
-/
def directTransport (crossesOtherTerritory byPipeline : Bool) : Bool :=
  !crossesOtherTerritory || byPipeline

theorem pipeline_still_direct : directTransport true true = true := by decide

theorem other_transport_not_direct : directTransport true false = false := by decide

theorem no_crossing_direct : directTransport false false = true := by decide

/-! ## Art. 6: entry into force -/

/-- Publication date, from the OJ header ("12.12.1992"). -/
def publicationDate : Date := ⟨1992, 12, 12⟩

/-- Art. 6: the seventh-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 7)

/-- Art. 6: the period never ends before the seventh day.
-/
theorem entry_not_before_seventh_day : publicationDate.toDays + 7 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 7

/-- Art. 6: the Regulation applies from 1 January 1993.
-/
def applicationDate : Date := ⟨1993, 1, 1⟩

theorem application_after_publication : publicationDate.toDays < applicationDate.toDays := by
  decide

end EuLaw.Customs.OriginRules1992
