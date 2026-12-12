import EuLawLean.CivilJustice.RomeI

/-!
# Rome I: tests

Contracts modelled on typical cross-border situations and, where stated, on the facts of the
judgments cited in `RomeI.lean` (simplified). Other parties are fictitious.
-/

namespace EuLaw.CivilJustice.RomeI.Tests

open EuLaw.CivilJustice.RomeI
open EuLaw.CivilJustice.BrusselsIa.Country

/-- Shorthand: the governing law of the outcome, if any. -/
def lawOf : Outcome → Option Country
  | .governed r => some r.law
  | _ => none

/-- Shorthand: the basis of the outcome, if any. -/
def basisOf : Outcome → Option Basis
  | .governed r => some r.basis
  | _ => none

/-! ## Gates: forum, scope, time (Arts. 1, 28) -/

/-- A sale of machinery by an Italian seller to a German buyer, concluded in 2024. -/
def machinerySale : Contract :=
  { forum := DE, concluded := ⟨2024, 5, 10⟩,
    contractType := .general { points := [.saleOfGoods IT], closest := IT } }

#guard lawOf (applicableLaw machinerySale) == some IT
#guard basisOf (applicableLaw machinerySale) == some (.art4_1 (.saleOfGoods IT))
-- Art. 1(4), recital 46: a Danish court applies the Rome Convention, not the Regulation.
#guard applicableLaw { machinerySale with forum := DK } == .forumNotBound
-- A court of a third State is not bound either.
#guard applicableLaw { machinerySale with forum := UK } == .forumNotBound
-- Recital 44: Irish courts are bound.
#guard lawOf (applicableLaw { machinerySale with forum := IE }) == some IT
-- Art. 1(2)(e), (i) and (1)(1): exclusions and the conflict-of-laws condition.
#guard applicableLaw { machinerySale with matter := .arbitrationOrChoiceOfCourt } == .outsideScope
#guard applicableLaw { machinerySale with matter := .preContractual } == .outsideScope
#guard applicableLaw { machinerySale with matter := .companyLaw } == .outsideScope
#guard applicableLaw { machinerySale with conflictOfLaws := false } == .outsideScope
-- Art. 28 (as corrected): "as from" 17 December 2009, that day included.
#guard applicableLaw { machinerySale with concluded := ⟨2009, 12, 16⟩ } == .notInTime
#guard lawOf (applicableLaw { machinerySale with concluded := ⟨2009, 12, 17⟩ }) == some IT
-- Art. 29: entry into force on 24 July 2008.
#guard entryIntoForce == ⟨2008, 7, 24⟩
#guard art26Start == ⟨2009, 6, 17⟩

/-! ## C-135/15 Nikiforidis: Art. 28 and Art. 9(3) -/

/-- A teacher employed in Germany by Greece since 1996: the relationship came into being before
    17 December 2009 and was not varied into a new contract. -/
def teacher : Contract :=
  { forum := DE, concluded := ⟨1996, 9, 1⟩,
    contractType := .employment { habitualWork := some DE, engagingPlace := DE } }

#guard applicableLaw teacher == .notInTime
-- Had the parties agreed in 2011 a variation amounting to a new contract, the date of that new
-- contract would count.
#guard lawOf (applicableLaw { teacher with concluded := ⟨2011, 1, 1⟩ }) == some DE
-- Art. 9(3): Greek pay-cut laws are neither the forum's nor the place of performance's: not
-- applied as legal rules.
#guard !overridingMayApply DE [DE] true EL
#guard overridingMayApply DE [DE] false DE
-- A place of performance: only if performance is rendered unlawful.
#guard overridingMayApply DE [DE, FR] true FR
#guard !overridingMayApply DE [DE, FR] false FR

/-! ## Art. 4 -/

/-- Shorthand: Art. 4 with facts `f`. -/
def a4 (f : Art4Facts) : Country := (art4 f).1

-- Art. 4(1)(b), (e), (f), (h).
#guard a4 { points := [.services FR], closest := DE } == FR
#guard a4 { points := [.franchise PL], characteristicPerformer := some US, closest := US } == PL
#guard a4 { points := [.distribution BE], characteristicPerformer := some JP, closest := JP } == BE
#guard a4 { points := [.multilateralSystem NL], closest := DE } == NL
-- Art. 4(1)(c): a right in rem in a Portuguese villa.
#guard a4 { points := [.rightInRem PT], closest := PT } == PT
-- Art. 4(1)(d): a two-month holiday let in Spain between two Belgians: Belgian law; a business
-- tenant or a longer let goes back to the situs.
#guard a4 { points := [.tenancy ES BE BE 2 true true], closest := ES } == BE
#guard a4 { points := [.tenancy ES BE BE 2 true false], closest := ES } == ES
#guard a4 { points := [.tenancy ES BE FR 2 true true], closest := ES } == ES
#guard a4 { points := [.tenancy ES BE BE 6 true true], closest := ES } == BE
#guard a4 { points := [.tenancy ES BE BE 7 true true], closest := ES } == ES
-- Art. 4(1)(g): an auction in Vienna; with no determinable place, the seller (assumption).
#guard a4 { points := [.auction (some AT) DE], closest := DE } == AT
#guard a4 { points := [.auction none DE], closest := FR } == DE
-- Art. 4(2): a mixed sale and installation contract: characteristic performance.
#guard art4
    { points := [.saleOfGoods IT, .services FR], characteristicPerformer := some IT,
      closest := FR } == (IT, .art4_2)
-- Art. 4(2): a contract not listed (a barter), characteristic performance identifiable.
#guard art4 { characteristicPerformer := some SE, closest := FI } == (SE, .art4_2)
-- Art. 4(4): a barter where no characteristic performance can be identified.
#guard art4 { closest := FI } == (FI, .art4_4)
-- Art. 4(3): escape clause; naming the designated country changes nothing.
#guard art4 { points := [.services FR], manifestlyCloser := some LU, closest := LU }
  == (LU, .art4_3)
#guard art4 { points := [.services FR], manifestlyCloser := some FR, closest := FR }
  == (FR, .art4_1 (.services FR))

/-! ## Art. 19: habitual residence -/

-- Art. 19(1): a company at its central administration; a trader at the principal place of
-- business; Art. 19(2): a branch through which the contract was concluded.
#guard habitualResidence (.body NL) == NL
#guard habitualResidence (.trader AT) == AT
#guard habitualResidence (.body US) (some IE) == IE
#guard a4 { points := [.services (habitualResidence (.body US) (some IE))], closest := IE } == IE

/-! ## Choice of law and Art. 3(3), (4) -/

/-- A purely French supply contract that chooses English law. -/
def frenchDomestic : Contract :=
  { forum := FR, concluded := ⟨2023, 2, 1⟩, choice := some UK, otherElements := [FR, FR],
    contractType := .general { points := [.saleOfGoods FR], closest := FR } }

-- Art. 3(3) and, the elements all being in a Member State and English law a third-State law,
-- also Art. 3(4).
#guard applicableLaw frenchDomestic ==
  .governed { law := UK, basis := .choice, domesticMandatory := some FR, unionMandatory := true }
-- With Austrian law chosen, only Art. 3(3).
#guard applicableLaw { frenchDomestic with choice := some AT } ==
  .governed { law := AT, basis := .choice, domesticMandatory := some FR }
-- Art. 3(4): German and Danish elements (Denmark counts, Art. 1(4)) with New York law chosen.
#guard applicableLaw { frenchDomestic with choice := some US, otherElements := [DE, DK] } ==
  .governed { law := US, basis := .choice, unionMandatory := true }
-- A genuinely international contract (a Swiss element): no overlay.
#guard applicableLaw { frenchDomestic with choice := some US, otherElements := [DE, CH] } ==
  .governed { law := US, basis := .choice }
-- No overlay without a choice.
#guard applicableLaw { frenchDomestic with choice := none } ==
  .governed { law := FR, basis := .art4_1 (.saleOfGoods FR) }

/-! ## Art. 5: carriage -/

/-- A Dutch carrier carrying goods from Rotterdam to Lyon for a Belgian consignor. -/
def truck : GoodsCarriage := { carrier := NL, receipt := NL, delivery := FR, consignor := BE }

#guard goodsCarriageNoChoice truck == (NL, .art5_1Carrier)
-- Carrier unconnected with receipt, delivery or consignor: the agreed place of delivery.
#guard goodsCarriageNoChoice { truck with receipt := DE } == (FR, .art5_1Delivery)
#guard goodsCarriageNoChoice { truck with receipt := DE, manifestlyCloser := some DE }
  == (DE, .art5_3)
-- Art. 5(1) with Art. 3: any chosen law.
#guard (goodsCarriageRule (some CH) truck).law == CH

/-- A German resident flying Frankfurt to Madrid with an Irish airline. -/
def flight : PassengerCarriage :=
  { passenger := DE, carrier := IE, carrierCentralAdministration := IE, departure := DE,
    destination := ES }

#guard passengerCarriageNoChoice flight == (DE, .art5_2Passenger)
-- Paris to Madrid: the passenger's country is neither departure nor destination.
#guard passengerCarriageNoChoice { flight with departure := FR } == (IE, .art5_2Carrier)
-- Art. 5(2) second subparagraph: Irish law may be chosen, US law may not.
#guard (passengerCarriageRule (some IE) { flight with departure := FR }).law == IE
#guard (passengerCarriageRule (some US) flight).law == DE
-- Through the whole procedure, a consumer flight goes to Art. 5, not Art. 6 (Art. 6(4)(b)).
#guard lawOf (applicableLaw
    { forum := DE, concluded := ⟨2025, 7, 1⟩,
      contractType := .passengerCarriage { flight with departure := FR },
      consumer := some { consumer := DE, directsThere := true, exclusion := some .carriage } })
  == some IE

/-! ## Art. 6: consumer contracts -/

/-- An online shop in Ireland selling to a consumer in Austria, with Irish law chosen. -/
def webShop : Contract :=
  { forum := AT, concluded := ⟨2026, 1, 15⟩, choice := some IE,
    contractType := .general { points := [.saleOfGoods IE], closest := IE },
    consumer := some { consumer := AT, directsThere := true } }

#guard applicableLaw webShop == .governed { law := IE, basis := .choice, floor := some AT }
#guard applicableLaw { webShop with choice := none } ==
  .governed { law := AT, basis := .art6_1 }
-- Art. 6(3): a passive consumer (the shop neither pursues nor directs activities in Austria).
#guard applicableLaw { webShop with consumer := some { consumer := AT } } ==
  .governed { law := IE, basis := .choice }
#guard applicableLaw { webShop with choice := none, consumer := some { consumer := AT } } ==
  .governed { law := IE, basis := .art4_1 (.saleOfGoods IE) }
-- Art. 6(4)(a): hotel services supplied exclusively in Spain to the Austrian consumer.
#guard lawOf (applicableLaw
    { webShop with
      choice := none,
      contractType := .general { points := [.services ES], closest := ES },
      consumer := some
        { consumer := AT, directsThere := true, exclusion := some .servicesExclusivelyAbroad } })
  == some ES
-- Outside the activities directed to Austria: no protection.
#guard lawOf (applicableLaw
    { webShop with
      choice := none,
      consumer := some { consumer := AT, directsThere := true, withinActivities := false } })
  == some IE
-- Art. 6(2): the protection floor with an abstract level (Austria 3, Ireland 2).
#guard match applicableLaw webShop with
  | .governed r => r.protection (fun c => if c == AT then 3 else 2) == 3
  | _ => false

/-! ## Art. 7: insurance -/

/-- A fire policy on a factory in France, insurer in Germany, policy holder in France. -/
def firePolicy : InsuranceFacts :=
  { insurer := DE, riskSituated := FR, policyHolder := FR,
    otherwise := { points := [.services DE], closest := FR } }

/-- Shorthand: a contract of insurance before a French court. -/
def insured (i : InsuranceFacts) (ch : Option Country) : Contract :=
  { forum := FR, concluded := ⟨2022, 1, 1⟩, choice := ch, contractType := .insurance i }

-- Art. 7(3): mass risk, no choice: the Member State of the risk.
#guard lawOf (applicableLaw (insured firePolicy none)) == some FR
-- Art. 7(3)(a), (b): German law is neither; Swiss law is not; the policy holder's law is.
#guard lawOf (applicableLaw (insured firePolicy (some DE))) == some FR
#guard lawOf (applicableLaw (insured firePolicy (some CH))) == some FR
#guard lawOf (applicableLaw (insured { firePolicy with policyHolder := CH } (some CH))) == some CH
-- Art. 7(3)(e): business risks in France and Belgium: Belgian law may be chosen.
#guard lawOf (applicableLaw (insured { firePolicy with businessRisksIn := [FR, BE] } (some BE)))
  == some BE
-- Art. 7(3)(c): life assurance, policy holder of Italian nationality.
#guard lawOf (applicableLaw (insured
    { firePolicy with life := true, policyHolderNationality := some IT } (some IT))) == some IT
-- Art. 7(3)(d): events limited to Spain, risk situated in France.
#guard lawOf (applicableLaw (insured { firePolicy with eventsLimitedTo := some ES } (some ES)))
  == some ES
-- Art. 7(2): large risk: any law, even Swiss; without choice the insurer's; escape clause.
#guard lawOf (applicableLaw (insured { firePolicy with largeRisk := true } (some CH))) == some CH
#guard lawOf (applicableLaw (insured { firePolicy with largeRisk := true } none)) == some DE
#guard lawOf (applicableLaw (insured
    { firePolicy with largeRisk := true, manifestlyCloser := some FR } none)) == some FR
-- Art. 1(4): a mass risk in Denmark is within Art. 7.
#guard lawOf (applicableLaw (insured { firePolicy with riskSituated := DK } none)) == some DK
-- Art. 7(1): a mass risk situated in Norway and reinsurance fall to Arts. 3 and 4.
#guard lawOf (applicableLaw (insured { firePolicy with riskSituated := NO } none)) == some DE
#guard lawOf (applicableLaw (insured { firePolicy with reinsurance := true } none)) == some DE

/-! ## Art. 8: employment -/

/-- A lorry driver habitually working from Luxembourg, engaged in Belgium. -/
def driver : EmploymentFacts := { habitualWork := some LU, engagingPlace := BE }

#guard employmentObjective driver == (LU, .art8_2)
-- Art. 8(3): no habitual workplace can be determined.
#guard employmentObjective { driver with habitualWork := none } == (BE, .art8_3)
-- Art. 8(4), cf. C-64/12 Schlecker: closer connection with Germany.
#guard employmentObjective { driver with closer := some DE } == (DE, .art8_4)
-- Art. 8(1): chosen Belgian law, Luxembourg floor.
#guard applicableLaw
    { forum := LU, concluded := ⟨2021, 4, 1⟩, choice := some BE,
      contractType := .employment driver } ==
  .governed { law := BE, basis := .choice, floor := some LU }

/-! ## Art. 3(2): later agreement on the governing law -/

-- The supplier and purchaser had made no choice when they signed in 2024. The court
-- assesses their signed March 2026 amendment in April. Italian law originally applied
-- objectively. English law now governs performance between them.
private def amendment : LaterChoice := {
  law := UK, agreedOn := some ⟨2026, 3, 10⟩, assessedOn := ⟨2026, 4, 1⟩
  validAgreement := true, otherElements := [DE, CH]
}
#guard applicableLaw machinerySale (some amendment) == .governed { law := UK, basis := .choice }
-- A unilateral offer, an ineffective consent, or an assessment before the agreement does
-- not change the original designation. This route also rejects an agreement predating formation.
#guard applicableLaw machinerySale (some { amendment with agreedOn := none }) == applicableLaw machinerySale
#guard applicableLaw machinerySale (some { amendment with validAgreement := false }) == applicableLaw machinerySale
#guard applicableLaw machinerySale (some { amendment with assessedOn := ⟨2026, 3, 9⟩ }) == applicableLaw machinerySale
#guard applicableLaw machinerySale (some { amendment with agreedOn := some ⟨2024, 5, 9⟩ }) == applicableLaw machinerySale
#guard applicableLaw { machinerySale with forum := DK } (some amendment) == .forumNotBound
#guard applicableLaw teacher (some amendment) == .notInTime
#guard lawOf (applicableLaw { machinerySale with concluded := ⟨2009, 12, 17⟩ } (some amendment)) == some UK

-- The initial Swiss choice had German and Swiss connections. When the parties agree on
-- US law, all the other elements are in France: both mandatory overlays now apply.
private def firstChoice : Contract := { machinerySale with choice := some CH, otherElements := [DE, CH] }
private def frenchConnections : LaterChoice := { amendment with law := US, otherElements := [FR, FR] }
#guard applicableLaw firstChoice == .governed { law := CH, basis := .choice }
#guard applicableLaw firstChoice (some frenchConnections) ==
  .governed { law := US, basis := .choice, domesticMandatory := some FR, unionMandatory := true }
-- An express choice of the same law as the initial objective designation is still a choice.
#guard applicableLaw machinerySale (some { amendment with law := IT }) == .governed { law := IT, basis := .choice }
-- The carrier had validly agreed on Irish law. Swiss law is not a permissible later
-- choice for this flight. This does not revoke the existing Irish designation or its overlays.
private def flightContract : Contract := {
  forum := DE, concluded := ⟨2024, 1, 1⟩, choice := some IE
  otherElements := [DE, DE], contractType := .passengerCarriage flight
}
#guard applicableLaw flightContract (some { amendment with law := CH }) ==
  .governed { law := IE, basis := .choice, domesticMandatory := some DE }
-- Even if the court finds a manifestly closer Swiss connection under Art. 5(3), Swiss law
-- is still outside the Art. 5(2) choice list. Matching the proposed country to an objective
-- fallback would wrongly erase the existing Irish agreement.
#guard applicableLaw { flightContract with contractType := .passengerCarriage { flight with manifestlyCloser := some CH } }
  (some { amendment with law := CH }) == applicableLaw flightContract
-- The Austrian consumer's mandatory protection and the Luxembourg employee's protection
-- are kept when a valid later agreement changes the law governing the rest of the contract.
#guard applicableLaw webShop (some amendment) == .governed { law := UK, basis := .choice, floor := some AT }
#guard applicableLaw
    { forum := LU, concluded := ⟨2021, 4, 1⟩, choice := some BE,
      contractType := .employment driver } (some amendment) == .governed { law := UK, basis := .choice, floor := some LU }

-- C-279/24: the bank did not pursue or direct the relevant activity to the customer's
-- residence when the contract was made. New connections cannot by themselves create an
-- Art. 6 floor for that same contract. The domestic and EU overlays are assessed anew.
#guard applicableLaw { webShop with consumer := some { consumer := AT } } (some frenchConnections) ==
  .governed { law := US, basis := .choice, domesticMandatory := some FR, unionMandatory := true }

-- The parties and their agents signed in France. Only the original Italian governing law
-- accepted this form. The valid English choice still governs performance between them.
#guard formallyValidAfterChoice machinerySale amendment [FR, FR] [IT, DE] (· == IT) == some true
#guard formallyValidAfterChoice machinerySale amendment [FR, FR] [IT, DE] (· == ES) == some false
-- If the proposed agreement itself was invalid, the proposed law supplies no alternative.
#guard formallyValidAfterChoice machinerySale { amendment with validAgreement := false }
  [FR, FR] [IT, DE] (· == UK) == some false
-- For the protected consumer, neither agreement substitutes English form requirements
-- for those of the consumer's residence under Art. 11(4).
#guard formallyValidAfterChoice webShop amendment [FR, FR] [AT, IE] (· == UK) == some false
#guard formallyValidAfterChoice webShop amendment [FR, FR] [AT, IE] (· == AT) == some true

-- Before the amendment a third-party beneficiary had acquired a right to 100. Assume
-- unchanged facts and the entitlement found by the court under each designation.
private def beneficiaryAmount (later : Option Nat) (r : Result) : Option Nat :=
  if r.law == IT then some 100 else later
private def reduction (before after : Nat) : Bool := decide (after < before)
#guard thirdPartyEntitlementAfterChoice machinerySale amendment (beneficiaryAmount none) reduction == some 100
#guard thirdPartyEntitlementAfterChoice machinerySale amendment (beneficiaryAmount (some 60)) reduction == some 100
#guard thirdPartyEntitlementAfterChoice machinerySale amendment (beneficiaryAmount (some 125)) reduction == some 125

/-! ## Arts. 10, 11 and 13 -/

-- Art. 10(2): silence is acceptance under the putative law but not under the residence law.
#guard noConsent (· == US) US DE true
#guard !noConsent (· == US) US DE false

/-- A contract between parties in Germany and Italy, governed by French law. -/
def distance : FormFacts := { lexCausae := FR, presentIn := [DE, IT], residences := [DE, AT] }

-- Art. 11(2): the form of Austria (a residence) suffices between absent parties.
#guard formallyValid distance (· == AT)
#guard !formallyValid distance (· == ES)
-- Art. 11(1): both in Germany: Austrian residence form does not suffice, German form does.
#guard !formallyValid { distance with presentIn := [DE, DE] } (· == AT)
#guard formallyValid { distance with presentIn := [DE, DE] } (· == DE)
-- Art. 11(4): a protected consumer contract: only the consumer's law.
#guard !formallyValid { distance with consumerResidence := some AT } (· == FR)
#guard formallyValid { distance with consumerResidence := some AT } (· == AT)
-- Art. 11(5): mandatory Spanish situs form must also be met.
#guard !formallyValid { distance with situsMandatoryForm := some ES } (· == FR)
#guard formallyValid { distance with situsMandatoryForm := some ES } (fun c => c == FR || c == ES)
-- Art. 11(3): a notice of termination valid by the form of the place where it was sent.
#guard unilateralActFormallyValid FR BE NL (· == BE)
-- Art. 13: the other party knew of the incapacity.
#guard mayInvokeIncapacity true true true false
#guard !mayInvokeIncapacity true true false false
#guard mayInvokeIncapacity false true false false

/-! ## Arts. 12, 14 to 17 -/

#guard lawsForQuestion .extinction DE FR == [DE]
#guard lawsForQuestion .mannerOfPerformance DE FR == [DE, FR]
#guard assignmentLaw .assignorAssignee NL DE == NL
#guard assignmentLaw .assignability NL DE == DE
#guard assignmentLaw .discharge NL DE == DE
#guard subrogationLaw IT == IT
#guard recourseLaw SK == SK
#guard setOffLaw none PL == PL
#guard setOffLaw (some CZ) PL == CZ

/-! ## Arts. 20 and 21 -/

-- Art. 20: Swiss law designated; a Swiss conflict rule pointing to France is ignored.
#guard lawApplied (fun _ => FR) (designate { law := CH, basis := .choice }) == CH
#guard mayRefuse .manifest
#guard !mayRefuse .incompatible
#guard !mayRefuse .none

end EuLaw.CivilJustice.RomeI.Tests
