import EuLawLean.Time.Calendar
import EuLawLean.Institutions.RegulatoryProcedure1999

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
* Art. 3: distribution of the quantities, past beneficiaries, the 50 % production cap, further
  allocations at 50 % used or 80 % exported, six or nine months to use an authorisation.
* Arts. 4 to 10: prior authorisation, reimportation, facilities, statistics.
* Arts. 11 to 14: national arrangements and Europe Agreements, committee, earlier
  authorisations, entry into force on 1 January 1995.

Assumptions: shares in basis points (14 % = 1400). Outside the model: the tables of
Annexes I and II.
-/

namespace EuLaw.Customs.OutwardProcessingTextiles

open EuLaw.Time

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

/-! ## Distribution of the annual quantities (Art. 3) -/

/-- Art. 3(4), first subparagraph: a past beneficiary receives the quantity it processed in the
    reference year (1993 or 1994, at its choice; the better one is taken here), per category and
    third country. -/
def pastBeneficiaryShare (quantity1993 quantity1994 : Nat) : Nat := max quantity1993 quantity1994

/-- Art. 3(4), third subparagraph: the renounced part opens an equivalent request elsewhere. -/
def equivalentRequest (reserved used : Nat) : Nat := reserved - used

/-- Art. 3(4): used and renounced quantities make up the reserved one. -/
theorem renunciation_conserves (r u : Nat) (h : u ≤ r) : u + equivalentRequest r u = r := by
  unfold equivalentRequest
  omega

/-- Art. 3(5), second subparagraph: the value of the processing applied for is at most 50 % of
    the value of the applicant's Community production in the preceding year. -/
def withinProductionCap (processingValue communityProduction : Nat) : Bool :=
  decide (2 * processingValue ≤ communityProduction)

/-- Art. 3(5): half is allowed, one unit more is not. -/
theorem production_cap_boundary :
    withinProductionCap 50 100 = true ∧ withinProductionCap 51 100 = false := by decide

/-- Art. 3(5): without Community production, nothing can be applied for. -/
theorem no_production_no_allocation (v : Nat) (h : withinProductionCap v 0 = true) : v = 0 := by
  have := of_decide_eq_true h
  omega

/-- Art. 3(5), fourth subparagraph: a further allocation for the same category and country needs
    50 % of the previous amount used, or 80 % of the goods exported. -/
def furtherAllocation (previous used exported : Nat) : Bool :=
  decide (previous ≤ 2 * used) || decide (80 * previous ≤ 100 * exported)

/-- Art. 3(5): each threshold suffices alone, and just below both there is no further
    allocation. -/
theorem further_allocation_boundary :
    furtherAllocation 100 50 0 = true ∧ furtherAllocation 100 0 80 = true ∧
      furtherAllocation 100 49 79 = false := by decide

/-- Art. 3(5), fifth subparagraph: past quantities are reduced in proportion to a decline of
    Community production caused by outward processing. -/
def reducedPastQuantity (quantity productionBefore productionAfter : Nat) : Nat :=
  if productionAfter < productionBefore then quantity * productionAfter / productionBefore
  else quantity

/-- Art. 3(5): a production down by a quarter takes a quarter of the quantity. -/
theorem reduction_example :
    reducedPastQuantity 1000 100 75 = 750 ∧ reducedPastQuantity 1000 100 120 = 1000 := by decide

/-- Art. 3(6): a prior authorisation is used within six months, or nine with an extension;
    unused quantities are re-credited to the Community quota. -/
def useLimitMonths (extended : Bool) : Nat := if extended then 9 else 6

/-- Art. 3(6): the last day of use, and the return of the authorisation within 15 days of it. -/
def authorisationExpiry (issued : Date) (extended : Bool) : Date :=
  issued.addMonths (useLimitMonths extended)

def returnLimit (issued : Date) (extended : Bool) : Date :=
  (authorisationExpiry issued extended).addDays 15

/-- Art. 3(6): issued on 1 February 1996, used by 1 August, returned by 16 August. -/
theorem return_example :
    authorisationExpiry ⟨1996, 2, 1⟩ false = ⟨1996, 8, 1⟩ ∧
      returnLimit ⟨1996, 2, 1⟩ false = ⟨1996, 8, 16⟩ := by decide

/-- Art. 3(2): an allocation needs the Commission's confirmation that the Community quota still
    has quantities for the category and country. -/
def confirmed (requested remaining : Nat) : Bool := decide (requested ≤ remaining)

/-- Art. 3(5) and 4(4): first come, first served: requests are confirmed in their chronological
    order while the remaining quantity allows it. -/
def firstComeFirstServed : Nat → List Nat → List Bool
  | _, [] => []
  | remaining, r :: rs =>
    if confirmed r remaining then true :: firstComeFirstServed (remaining - r) rs
    else false :: firstComeFirstServed remaining rs

/-- Art. 3(5): the order of the notifications matters. -/
theorem order_matters :
    firstComeFirstServed 100 [60, 50] = [true, false] ∧
      firstComeFirstServed 100 [50, 60] = [true, false] := by decide

/-! ## Prior authorisation and reimportation (Arts. 4 to 9) -/

/-- Arts. 4(1), 4(2) and 5(1): the authorisation needs the conditions of the Regulation, the
    contract with the processor (or equivalent evidence) and identifiable goods. -/
def authorisationIssued (conditionsMet contractOrEquivalent goodsIdentifiable : Bool) : Bool :=
  conditionsMet && contractOrEquivalent && goodsIdentifiable

/-- Art. 5(1): goods that cannot be identified in the compensating products bar it. -/
theorem unidentifiable_goods (c k : Bool) : authorisationIssued c k false = false := by
  cases c <;> cases k <;> rfl

/-- Art. 4(3) and (4): the Art. 3(4) quantities are notified before 15 January; requests may be
    notified from that day. -/
def requestNotifiable (d : Date) : Bool := decide (⟨d.year, 1, 15⟩ ≤ d)

theorem request_boundary :
    requestNotifiable ⟨1996, 1, 14⟩ = false ∧ requestNotifiable ⟨1996, 1, 15⟩ = true := by decide

/-- Art. 5(3): the quantity to be reimported, from the rate of yield (in per cent). -/
def reimportQuantity (exported yieldPercent : Nat) : Nat := exported * yieldPercent / 100

/-- Art. 5(4): with a significant loss of jobs due to outward processing, the quantities of the
    next year are reduced in the same proportion. -/
def reducedRequest (quantity jobsBefore jobsAfter : Nat) : Nat :=
  reducedPastQuantity quantity jobsBefore jobsAfter

/-- Art. 6: the authorisation is presented at temporary exportation. -/
def exportFormalitiesPossible (authorisationSubmitted : Bool) : Bool := authorisationSubmitted

/-- Art. 7: refusals are notified, with reasons, if the Commission asks. -/
def refusalNotified (commissionRequests refused : Bool) : Bool := commissionRequests && refused

/-- Art. 8: reimportation may not be refused when the authorisation is complied with, customs
    formalities are observed and proof of the processing in the stated country is given. -/
def reimportationDue (authorisationCompliedWith formalities proofOfProcessing : Bool) : Bool :=
  authorisationCompliedWith && formalities && proofOfProcessing

/-- Art. 8(2): processing in another country than the one stated gives no right. -/
theorem other_country_no_right (a f : Bool) : reimportationDue a f false = false := by
  cases a <;> cases f <;> rfl

/-- Art. 9: the facilities the authorities may grant. -/
inductive Facility where
  | extendedTimeLimit
  | severalConsignments
  | partOfProcessingOnly
  deriving DecidableEq, Repr

/-- Art. 9: the first two need justifying circumstances; the third is at the authorities'
    discretion. -/
def Facility.grantable (justified : Bool) : Facility → Bool
  | .partOfProcessingOnly => true
  | _ => justified

/-! ## Relations with other rules, committee and entry into force (Arts. 10 to 14) -/

/-- Art. 10: reimportation figures go from the Member States to the Commission and back to all
    Member States. -/
def figuresCirculated (sentToCommission sentToMemberStates : Bool) : Bool :=
  sentToCommission && sentToMemberStates

/-- Art. 11(3): the six Europe Agreement countries named. -/
def europeAgreementCountries : List String :=
  ["Czech Republic", "Slovak Republic", "Hungary", "Poland", "Romania", "Bulgaria"]

/-- Art. 11(3): Annex II products originating in these countries escape the annual limits, but
    still need a prior authorisation. -/
def annualLimitApplies (annexII : Bool) (origin : String) : Bool :=
  !(annexII && europeAgreementCountries.contains origin)

theorem polish_annexII_product :
    annualLimitApplies true "Poland" = false ∧ annualLimitApplies false "Poland" = true := by
  decide

/-- Art. 12(2), as replaced by Regulation (EC) No 806/2003: regulatory procedure with a period of
    one month. -/
theorem committee_period :
    EuLaw.Institutions.RegulatoryProcedure1999.periodAllowed 1 = true := by decide

/-- Art. 13: reimportations under an authorisation issued before the entry into force stay under
    the earlier rules (Regulation (EEC) No 636/82, repealed from 31 December 1994). -/
def earlierRulesApply (authorisationIssuedOn : Date) : Bool :=
  decide (authorisationIssuedOn < ⟨1995, 1, 1⟩)

/-- Art. 14: in force on 1 January 1995, except Art. 11(3), applicable from 1 January 1994. -/
def appliesFrom (article11_3 : Bool) : Date := if article11_3 then ⟨1994, 1, 1⟩ else ⟨1995, 1, 1⟩

/-- Art. 14: Art. 11(3) applies one year earlier. -/
theorem retroactive_europe_agreements : (appliesFrom true).addMonths 12 = appliesFrom false := by
  decide

/-! ## The Community quantities and the objective of the distribution (Art. 3(1) and (3)) -/

/-- Art. 3(1): the annual quantities are set at Community level; no Member State has a share of
    its own, so an allocation depends only on the remaining Community quantity. -/
def communityRemaining (annualQuantity : Nat) (allocated : List Nat) : Nat :=
  annualQuantity - allocated.foldr (· + ·) 0

/-- Art. 3(1): with nothing allocated, the whole quantity remains. -/
theorem nothing_allocated (q : Nat) : communityRemaining q [] = q := rfl

/-- Art. 3(3): the distribution maintains the industrial activity of the beneficiary in the
    Community, as regards both the nature and the quantities of the products. -/
def activityMaintained (nature quantities : Bool) : Bool := nature && quantities

end EuLaw.Customs.OutwardProcessingTextiles
