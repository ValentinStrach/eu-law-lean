/-!
# Outward processing for textiles and clothing:
Council Regulation (EC) No 3036/94

Source: Council Regulation (EC) No 3036/94 of 8 December 1994 establishing economic
outward processing arrangements applicable to certain textiles and clothing products
reimported into the Community after working or processing in certain third countries, OJ
L 322, 15.12.1994, p. 1, ELI <http://data.europa.eu/eli/reg/1994/3036/oj>, consolidated
version of 5 June 2003 (`01994R3036-20030605`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the arrangements apply to textile products and clothing of Chapters 50 to 63
  of the Combined Nomenclature.
* Art. 1(2): a processing operation is the processing in a third country of goods
  temporarily exported from the Community and reimported as compensating products.
* Art. 1(3): the Regulation applies where there are import limits or surveillance and
  specific measures for the products and the third country.
* Art. 2(1): the benefit is reserved to persons established in the Community.
* Art. 2(2): the four conditions for an applicant, among them the manufacture of similar
  products with the main production processes performed in its own factory, and the
  processing operations not more extensive than stipulated in Annex II (they may be less).
* Art. 2(2)(c): derogations for goods of insufficient Community production, not above
  14 % of the total value, with a three-year continuation for past beneficiaries.
* Arts. 3 and following: prior authorisation, import duties, the committee and entry into
  force.

Assumptions: shares in basis points (14 % = 1400). Not modelled: the Annexes I and II and
the detailed management rules, which keep the act partial.
-/

namespace EuLaw.Customs.OutwardProcessingTextiles

/-! ## Scope (Art. 1) -/

/-- Art. 1(1): Chapters 50 to 63 of the Combined Nomenclature. -/
def inScope (chapter : Nat) : Bool :=
  50 ≤ chapter && chapter ≤ 63

/-- Chapter 49 is out. -/
theorem chapter_49 : inScope 49 = false := by decide

/-- Chapter 50 is in. -/
theorem chapter_50 : inScope 50 = true := by decide

/-- Chapter 63 is the last in. -/
theorem chapter_63 : inScope 63 = true := by decide

/-- Chapter 64 is out. -/
theorem chapter_64 : inScope 64 = false := by decide

/-- The 14 chapters covered. -/
theorem chapter_count : 63 - 50 + 1 = 14 := by decide

/-- Art. 1(2): a processing operation needs a temporary export and a reimportation of the compensating products. -/
def processingOperation (temporarilyExported reimported : Bool) : Bool :=
  temporarilyExported && reimported

/-- Both together. -/
theorem operation_all : processingOperation true true = true := rfl

/-- Without export, no. -/
theorem no_export (b : Bool) : processingOperation false b = false := rfl

/-- Without reimportation, no. -/
theorem no_reimport (a : Bool) : processingOperation a false = false := by
  cases a <;> rfl

/-- Art. 1(3): the arrangements apply with import limits or surveillance and specific measures. -/
def arrangementApplies (limits surveillance specificMeasures : Bool) : Bool :=
  (limits || surveillance) && specificMeasures

/-- With a limit and measures. -/
theorem applies_limit : arrangementApplies true false true = true := rfl

/-- With surveillance and measures. -/
theorem applies_surveillance : arrangementApplies false true true = true := rfl

/-- Without measures, no.
    -/
theorem no_measures (a b : Bool) : arrangementApplies a b false = false := by
  cases a <;> cases b <;> rfl

/-! ## Eligibility (Art. 2) -/

/-- Art. 2(1): only persons established in the Community. -/
def eligible (establishedInCommunity : Bool) : Bool :=
  establishedInCommunity

/-- Established, eligible. -/
theorem eligible_yes : eligible true = true := rfl

/-- Otherwise not. -/
theorem eligible_no : eligible false = false := rfl

/-- Art. 2(2): the four conditions, (a) to (d). -/
def authorised (manufacturesSimilar mainProcessesInFactory withinAllocation
    communityOrigin : Bool) : Bool :=
  manufacturesSimilar && mainProcessesInFactory && withinAllocation && communityOrigin

/-- All four. -/
theorem authorised_all : authorised true true true true = true := rfl

/-- Without the factory processes, no. -/
theorem no_factory (a b c : Bool) : authorised a false b c = false := by
  cases a <;> cases b <;> cases c <;> rfl

/-- Without Community origin, no. -/
theorem no_origin (a b c : Bool) : authorised a b c false = false := by
  cases a <;> cases b <;> cases c <;> rfl

/-- Art. 2(2)(c): the derogation is capped at 14 % of the total value. -/
def derogationWithin (shareBp : Nat) : Bool :=
  shareBp ≤ 1400

/-- At 14 %, allowed. -/
theorem at_14 : derogationWithin 1400 = true := by decide

/-- Above, not. -/
theorem above_14 : derogationWithin 1401 = false := by decide

/-- Art. 2(2)(d): the operations may be less extensive than those of Annex II but not more. -/
def operationExtentAllowed (extent standard : Nat) : Bool :=
  extent ≤ standard

/-- At the standard extent, allowed. -/
theorem at_standard : operationExtentAllowed 5 5 = true := by decide

/-- Less, allowed. -/
theorem less : operationExtentAllowed 3 5 = true := by decide

/-- More, not. -/
theorem more : operationExtentAllowed 6 5 = false := by decide

end EuLaw.Customs.OutwardProcessingTextiles
