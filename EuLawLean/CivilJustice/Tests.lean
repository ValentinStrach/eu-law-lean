import EuLawLean.CivilJustice.Theorems

/-!
# Brussels Ia: tests

Cross-border disputes modelled on the leading cases of the Court of Justice (facts simplified)
and on typical commercial situations. Party names in the case-based tests describe the parties
of the cited judgments; other parties are fictitious.
-/

namespace EuLaw.CivilJustice.BrusselsIa.Tests

open EuLaw.CivilJustice.BrusselsIa
open Country

/-- Shorthand: the courts of each State in `yes` are competent and those of each State in `no`
    are not. -/
def exactly (d : Dispute) (yes : List Country) (no : List Country) : Bool :=
  yes.all d.competent && no.all (fun c => !d.competent c)

/-! ## Scope (Art. 1) -/

/-- An action to set aside an arbitral award, or ancillary to arbitration: Art. 1(2)(d). -/
def arbitrationClaim : Dispute :=
  { matter := .arbitration, claimant := .natural FR, defendant := .natural DE }

#guard jurisdiction arbitrationClaim == .outsideScope
#guard jurisdiction { arbitrationClaim with matter := .insolvency } == .outsideScope
#guard jurisdiction { arbitrationClaim with matter := .actaIureImperii } == .outsideScope

/-! ## Domicile of companies (Art. 63) -/

/-- A company with statutory seat in the Netherlands, central administration in London and
    principal place of business in Germany may be sued in NL or DE (London is not a Member
    State). -/
def threeSeats : Dispute :=
  { claimant := .natural FR, defendant := .legal NL UK DE }

#guard exactly threeSeats [NL, DE] [UK, FR, BE]

/-! ## Contracts (Art. 7(1)) -/

/-- Car Trim (C-381/08): an Italian supplier delivers airbag components to a German buyer, final
    delivery in Germany. The buyer sues the supplier: Italy (Art. 4) or Germany
    (Art. 7(1)(b)). -/
def carTrim : Dispute :=
  { claimant := .legal DE DE DE, defendant := .legal IT IT IT,
    claim := .saleOfGoods DE IT }

#guard exactly carTrim [IT, DE] [FR, AT]

/-- Delivery in Switzerland: Art. 7(1)(b) does not apply ("a place in a Member State"),
    Art. 7(1)(c) sends to (a): the place of performance of the obligation in question (here
    payment in Austria under the applicable law). -/
def deliveryCH : Dispute := { carTrim with claim := .saleOfGoods CH AT }

#guard exactly deliveryCH [IT, AT] [DE, CH]

/-- Rehder (C-204/08): a passenger sues airBaltic (Latvia) for compensation under
    Reg. 261/2004 on a flight Munich to Vilnius: Latvia, Germany (departure) and Lithuania
    (arrival). A transport contract is outside Section 4 (Art. 17(3)): no forum at the
    passenger's domicile in Austria. -/
def rehder : Dispute :=
  { claimant := .natural AT, defendant := .legal LV LV LV,
    claim := .services [DE, LT] LV,
    regime := .consumer true { transport := true, activityLink := .withinActivity, indicia := { expresslyOffersInConsumerState := true } } }

#guard exactly rehder [LV, DE, LT] [AT]

/- A package (flight and hotel for an inclusive price) is covered by Section 4: then the
    consumer may sue at home. -/
def packageK : ConsumerContract :=
  { transport := true, packageTravel := true, activityLink := .withinActivity, indicia := { expresslyOffersInConsumerState := true } }

#guard ({ rehder with regime := .consumer true packageK } : Dispute).competent AT

/-! ## Torts (Art. 7(2)) -/

/-- Bier (C-21/76): discharges into the Rhine by Mines de potasse d'Alsace (France) damage
    horticulture in the Netherlands: France (event, also domicile) and the Netherlands (damage),
    both with full jurisdiction. -/
def bier : Dispute :=
  { claimant := .legal NL NL NL, defendant := .legal FR FR FR, claim := .tort FR [NL] }

#guard exactly bier [FR, NL] [DE, BE]
#guard bier.competentFull NL

/-- Shevill (C-68/93): a French newspaper distributed in England, France, Belgium and the
    Netherlands (pre-Brexit facts transposed). The courts of each place of distribution may
    rule only on the harm in their State. -/
def shevill : Dispute :=
  { claimant := .natural BE, defendant := .legal FR FR FR, claim := .tort FR [BE, NL] }

#guard exactly shevill [FR, BE, NL] [DE]
#guard shevill.competentFull FR
#guard !shevill.competentFull BE
#guard !shevill.competentFull NL

/-- Bolagsupplysningen (C-194/16): an Estonian company blacklisted on the website of a Swedish
    association. For damages: Sweden (publisher) and Estonia (centre of interests) fully, and
    every State where the site is accessible for the local harm (Gtflix, C-251/20). -/
def bolag : Dispute :=
  { claimant := .legal EE EE EE, defendant := .legal SE SE SE,
    claim := .onlinePersonality SE EE [FI, LV, EE] false }

#guard exactly bolag [SE, EE, FI, LV] [DE]
#guard bolag.competentFull EE
#guard !bolag.competentFull FI

/-- The same company asking for rectification and removal: only the courts with full
    jurisdiction (Bolagsupplysningen, para. 48). -/
def bolagRemoval : Dispute :=
  { bolag with claim := .onlinePersonality SE EE [FI, LV, EE] true }

#guard exactly bolagRemoval [SE, EE] [FI, LV]

/-! ## Consumers (Arts. 17 to 19) -/

/-- Hotel Alpenhof (C-144/09): an Austrian hotel with a website showing itineraries from abroad
    and an international clientele; a German guest. -/
def alpenhofIndicia : Indicia :=
  { internationalNature := true, itineraryFromAbroad := true, internationalClientele := true,
    accessible := true, courtFinding := some true }

/-- The guest sues the hotel: Austria or Germany (Art. 18(1)). -/
def guestSues : Dispute :=
  { claimant := .natural DE, defendant := .legal AT AT AT,
    claim := .services [AT] AT,
    regime := .consumer true { activityLink := .withinActivity, indicia := alpenhofIndicia } }

#guard exactly guestSues [AT, DE] [IT]

/-- Art. 17(1)(c): an Austrian business offers ski instruction in Germany. The German
    consumer separately books its unrelated equipment-repair service, performed in Austria.
    No earlier contract connects this service to the German activity. -/
private def unrelatedRepair : Dispute :=
  { claimant := .natural DE, defendant := .legal AT AT AT, claim := .services [AT] AT,
    regime := .consumer true { pursuesInConsumerState := true, activityLink := .unrelated } }

#guard exactly unrelatedRepair [AT] [DE]
#guard exactly { unrelatedRepair with regime := .consumer true {
    activityLink := .unrelated, indicia := { searchEngineTargeting := true } } } [AT] [DE]

-- Art. 17(1)(a)-(b): neither an instalment sale nor a loan financing a sale of goods needs
-- point (c). A German consumer can sue the Austrian seller or lender in Germany.
#guard exactly
  { unrelatedRepair with
    claim := .saleOfGoods AT AT
    regime := .consumer true { instalmentSale := true } } [DE, AT] [FR]
#guard exactly
  { unrelatedRepair with claim := .other, regime := .consumer true { creditForGoods := true } }
  [DE, AT] [FR]

-- Art. 17(1), C-630/17 Milivojević: a loan finances repairs to a house that will also
-- be used for paid tourist accommodation. Suppose the lender targets the borrower's State.
-- Even if most of the house is private, a judicial finding of non-negligible business use
-- defeats the consumer ground; a negligible professional purpose can qualify.
private def renovationLoan (businessUse legitimateImpression : Bool) : Dispute :=
  { claimant := .natural HR, defendant := .legal AT AT AT, claim := .services [AT] AT
    regime := .consumer true {
      activityLink := .withinActivity, indicia := { expresslyOffersInConsumerState := true }
      nonnegligibleProfessionalUse := businessUse
      createdLegitimateBusinessImpression := legitimateImpression } }
#guard exactly (renovationLoan true false) [AT] [HR]
#guard exactly (renovationLoan false false) [HR, AT] [DE]
-- Gruber: the applicant's conduct can give a good-faith lender a legitimate impression
-- of professional dealing despite the negligible actual use.
#guard exactly (renovationLoan false true) [AT] [HR]
-- A company invoking the consumer section as claimant cannot gain a home forum. A
-- company sued as defendant cannot exclude the ordinary forum for performance in Austria.
#guard exactly { renovationLoan false false with claimant := .legal HR HR HR } [AT] [HR]
#guard exactly { renovationLoan false false with
    claimant := .legal AT AT AT, defendant := .legal HR HR HR,
    regime := .consumer false { activityLink := .withinActivity, pursuesInConsumerState := true } }
  [AT, HR] [DE]

-- Art. 17(1)(c), C-297/14 Hobohm: a Spanish broker directed its property business to Germany.
-- If the court finds the later contract to complete the same apartment is closely linked to
-- the brokerage contract, the German consumers can also sue at home on that later contract.
private def followUpContract (evidence : Indicia) : Dispute :=
  { claimant := .natural DE, defendant := .legal ES ES ES, claim := .services [ES] ES,
    regime := .consumer true { activityLink := .closelyLinkedToEarlierContract, indicia := evidence } }

#guard exactly (followUpContract { searchEngineTargeting := true }) [DE, ES] [AT]
#guard exactly (followUpContract { accessible := true }) [ES] [DE]

-- A Spanish broker uses a .com address without offering services expressly in Germany.
-- A German court can weigh this evidence. The address alone proves no German forum.
private def neutralDomain : Indicia := { otherTopLevelDomain := true, accessible := true }
#guard neutralDomain.directedActivity? == none
#guard exactly (followUpContract neutralDomain) [ES] [DE]
#guard exactly (followUpContract { neutralDomain with courtFinding := some true }) [DE, ES] [AT]
#guard exactly (followUpContract { neutralDomain with courtFinding := some false }) [ES] [DE]
-- Expressly offering the service in Germany is clear evidence under Pammer para. 81.
#guard exactly (followUpContract { expresslyOffersInConsumerState := true }) [DE, ES] [AT]
#guard (Indicia.directedActivity? { accessible := true }) == some false

/-- The hotel sues the guest for an unpaid bill: only Germany (Art. 18(2)), despite a pre-dispute
    clause designating the Austrian courts (Art. 19), and although Austria is the place of the
    services under Art. 7(1)(b). -/
def hotelSues : Dispute :=
  { claimant := .legal AT AT AT, defendant := .natural DE,
    claim := .services [AT] AT,
    regime := .consumer false { activityLink := .withinActivity, indicia := alpenhofIndicia },
    agreement := some { chosen := AT } }

#guard exactly hotelSues [DE] [AT]

/-- Without any indicium (a website merely accessible, Pammer para. 94), Section 4 does not
    apply and the hotel may sue in Austria under Art. 7(1)(b) as well; the Austrian clause is
    then valid under Art. 25 and exclusive. -/
def hotelSuesNoDirecting : Dispute :=
  { hotelSues with regime := .consumer false { activityLink := .withinActivity, indicia := { accessible := true } } }

#guard exactly hotelSuesNoDirecting [AT] [DE]
#guard exactly { hotelSuesNoDirecting with agreement := none } [AT, DE] [IT]

/- An agreement made after the dispute arose may designate Austria (Art. 19(1)). -/
#guard exactly { hotelSues with agreement := some { chosen := AT, afterDispute := true } } [AT] [DE]

/-- Art. 19(3): consumer and trader both domiciled in Germany when contracting; the clause for
    the German courts holds even if the consumer later moves to France. -/
def movedConsumer : Dispute :=
  { claimant := .legal DE DE DE, defendant := .natural FR,
    regime := .consumer false { pursuesInConsumerState := true, activityLink := .withinActivity },
    agreement := some { chosen := DE, sameStateAtConclusion := some DE } }

#guard exactly movedConsumer [DE] [FR]

/-- A US online shop directing its activities to France (euro prices, French pages): the French
    consumer may sue in France, "regardless of the domicile of the other party" (Arts. 6(1) and
    18(1)); otherwise French national law applies (outcome `residual`). -/
def usShop : Dispute :=
  { claimant := .natural FR, defendant := .legal US US US,
    regime := .consumer true { activityLink := .withinActivity, indicia := { expresslyOffersInConsumerState := true, foreignLanguageOrCurrency := true } } }

#guard jurisdiction usShop == .residual [{ state := FR }]

/- The same shop with a branch in Ireland out of whose operations the contract arose: deemed
    domiciled in Ireland (Art. 17(2)). -/
#guard exactly { usShop with branch := some IE } [FR, IE] [DE]
#guard match jurisdiction { usShop with branch := some IE } with
  | .courts _ => true
  | _ => false

/-! ## Employment (Arts. 20 to 23) -/

/-- Nogueira (C-168/16): cabin crew of an Irish airline with home base in Charleroi, Belgium,
    domiciled in Portugal. The employee sues: Ireland (Art. 21(1)(a)) or Belgium (habitual place
    of work, Art. 21(1)(b)(i)); no forum at the employee's own domicile. -/
def nogueira : Dispute :=
  { claimant := .natural PT, defendant := .legal IE IE IE,
    regime := .employment true (some BE) IE,
    agreement := some { chosen := IE } }

#guard exactly nogueira [IE, BE] [PT]

/-- The employer sues the employee: only Portugal (Art. 22(1)). -/
def employerSues : Dispute :=
  { claimant := .legal IE IE IE, defendant := .natural PT,
    regime := .employment false (some BE) IE,
    agreement := some { chosen := IE } }

#guard exactly employerSues [PT] [IE, BE]

/- Mahamdia (C-154/11): a clause designating the employer's courts may be used by the employee
    as an extra forum: an employee clause choosing Luxembourg adds Luxembourg. -/
#guard exactly { nogueira with agreement := some { chosen := LU } } [IE, BE, LU] [PT]

/- A Chinese employer with no branch in the Union: the employee may sue at the habitual place
    of work in Belgium (Art. 21(2)), other fora under national law. -/
#guard (jurisdiction { nogueira with defendant := .legal CN CN CN, agreement := none } ==
  .residual [{ state := BE }])

/- Employee without any habitual place of work (e.g. a travelling sales representative):
    the place of the engaging business, here Austria (Art. 21(1)(b)(ii)). -/
#guard (exactly { nogueira with regime := .employment true none AT, agreement := none }
  [IE, AT] [BE, PT])

/-! ## Insurance (Arts. 10 to 16) -/

/-- FBTO v Odenbreit (C-463/06): a German road accident victim sues the Dutch liability insurer
    directly: Germany (Arts. 11(1)(b) and 13(2)) or the Netherlands; the accident in the
    Netherlands also gives Dutch jurisdiction (Art. 12). -/
def odenbreit : Dispute :=
  { claimant := .natural DE, defendant := .legal NL NL NL,
    regime := .insurance true (some NL) false }

#guard exactly odenbreit [DE, NL] [BE]

/- The insurer sues the policyholder: only the policyholder's domicile (Art. 14(1)). -/
def insurerSues : Dispute :=
  { claimant := .legal NL NL NL, defendant := .natural DE,
    regime := .insurance false none false, agreement := some { chosen := NL } }

#guard exactly insurerSues [DE] [NL]

/- A large risk (Art. 16(5), Solvency II): a policyholder company and its insurer may freely
    agree on the courts of Luxembourg (Art. 15(5)). -/
def largeRisk : Dispute :=
  { claimant := .legal FR FR FR, defendant := .legal DE DE DE,
    regime := .insurance true none true, agreement := some { chosen := LU } }

#guard exactly largeRisk [LU] [FR, DE]

/-! ## Exclusive jurisdiction (Art. 24) -/

/-- A dispute over ownership of a villa in Spain between a German and a French resident, with a
    clause for the German courts: only Spain. -/
def villa : Dispute :=
  { claimant := .natural FR, defendant := .natural DE, exclusive := some (.immovable ES),
    agreement := some { chosen := DE }, appearance := some FR }

#guard jurisdiction villa == .exclusive [ES]

/-- Holiday letting of a house in Italy for two weeks between a German landlord and a German
    tenant (natural persons): Italy and Germany (Art. 24(1), second subparagraph). -/
def holidayLet : Dispute :=
  { claimant := .natural DE, defendant := .natural DE,
    exclusive := some (.shortTenancy IT true true) }

#guard jurisdiction holidayLet == .exclusive [IT, DE]

/- Validity of a shareholders' resolution of a Luxembourg company: Luxembourg (Art. 24(2)). -/
def resolutionLU : Dispute :=
  { claimant := .natural BE, defendant := .legal LU LU LU, exclusive := some (.company LU) }

#guard jurisdiction resolutionLU == .exclusive [LU]

/-- BSH Hausgerate v Electrolux (C-339/22): a Swedish company sued in Sweden for infringing a
    Turkish patent, invalidity raised by way of defence. Art. 24(4) covers only Member State
    registrations, so the Swedish court of the defendant's domicile keeps jurisdiction. -/
def bsh : Dispute :=
  { claimant := .legal DE DE DE, defendant := .legal SE SE SE,
    exclusive := some (.registeredRight TR) }

#guard exactly bsh [SE] [DE, TR]
/- For the German part of the patent, Germany has exclusive jurisdiction over validity. -/
#guard jurisdiction { bsh with exclusive := some (.registeredRight DE) } == .exclusive [DE]

/-! ## Choice of court and appearance (Arts. 25 and 26) -/

/-- A French and a Dutch company agree on the Irish courts: only Ireland; a non-exclusive clause
    adds Ireland to the ordinary fora. -/
def b2bClause : Dispute :=
  { claimant := .legal FR FR FR, defendant := .legal NL NL NL,
    claim := .saleOfGoods FR NL, agreement := some { chosen := IE } }

#guard exactly b2bClause [IE] [FR, NL]
#guard (exactly { b2bClause with agreement := some { chosen := IE, exclusive := false } }
  [IE, FR, NL] [DE])
/- A clause for the courts of New York is not governed by Art. 25. -/
#guard exactly { b2bClause with agreement := some { chosen := US } } [FR, NL] [US]
/- Elefanten Schuh: the defendant appears in France without contesting: France too. -/
#guard exactly { b2bClause with appearance := some FR } [IE, FR] [NL]
/- A consumer defendant who appeared without being informed under Art. 26(2): no effect. -/
#guard exactly { hotelSues with appearance := some AT, informed := false } [DE] [AT]
#guard exactly { hotelSues with appearance := some AT, informed := true } [DE, AT] []

/-! ## Defendants outside the Union (Art. 6) -/

/- A French company sues a US company in tort: national law only. -/
def usTort : Dispute :=
  { claimant := .legal FR FR FR, defendant := .legal US US US, claim := .tort US [FR] }

#guard jurisdiction usTort == .residual []
/- With an exclusive clause for the French courts: France only (Art. 25 regardless of
    domicile). -/
#guard jurisdiction { usTort with agreement := some { chosen := FR } } == .courts [{ state := FR }]
/- A Swiss defendant: a Lugano State, outside this model (Art. 73(1)). -/
#guard jurisdiction { claimant := .legal FR FR FR, defendant := .legal CH CH CH } == .residual []

/-! ## Lis pendens (Arts. 29 to 32) -/

/-- Gasser (C-116/02): an Italian buyer seises the Italian courts first (torpedo), then the
    Austrian seller seises the Austrian courts designated by an exclusive clause. Under
    Art. 31(2) Austria proceeds. -/
def gasser : Dispute :=
  { claimant := .legal AT AT AT, defendant := .legal IT IT IT,
    claim := .saleOfGoods IT AT, agreement := some { chosen := AT } }

def gasserCourts : List Seisure := [⟨IT, 100⟩, ⟨AT, 900⟩]

#guard (gasser.proceeding gasserCourts).map (·.state) == some AT
#guard gasser.mustStay gasserCourts ⟨IT, 100⟩
/- Without the clause (the rule under Regulation 44/2001 as read in Gasser), the court first
    seised proceeds. -/
#guard (({ gasser with agreement := none } : Dispute).proceeding gasserCourts).map (·.state) == some IT
/- The order of the list does not matter. -/
#guard gasser.proceeding gasserCourts.reverse == gasser.proceeding gasserCourts

/-- A consumer's pre-dispute clause gives no priority (Art. 31(4)): the consumer's French action,
    seised first, proceeds against the trader's later action in Germany. -/
def consumerRace : Dispute :=
  { claimant := .natural FR, defendant := .legal DE DE DE,
    regime := .consumer true { pursuesInConsumerState := true, activityLink := .withinActivity },
    agreement := some { chosen := DE } }

#guard (consumerRace.proceeding [⟨DE, 50⟩, ⟨FR, 10⟩]).map (·.state) == some FR

/- Art. 24 prevails even over an earlier exclusive-clause court (Weber, C-438/12). -/
#guard (villa.proceeding [⟨DE, 1⟩, ⟨ES, 99⟩]).map (·.state) == some ES

/- Art. 31(2) reserves Art. 26. The French company sues in France at 100. Its Dutch
    counterparty pleads to the merits there at 200, then brings the same dispute before
    the contractually designated Irish court at 300. -/
private def frenchIrishCourts : List Seisure := [⟨FR, 100⟩, ⟨IE, 300⟩]
private def submittedInFrance : Dispute :=
  { b2bClause with appearance := some FR, appearanceMoment := some 200 }

#guard submittedInFrance.proceeding frenchIrishCourts == some ⟨FR, 100⟩
#guard !submittedInFrance.mustStay frenchIrishCourts ⟨FR, 100⟩
#guard submittedInFrance.mustStay frenchIrishCourts ⟨IE, 300⟩
#guard submittedInFrance.proceeding frenchIrishCourts.reverse == some ⟨FR, 100⟩

/- Art. 31(2): France cannot gain this priority through a later submission, a timestamp
    indistinguishable from the Irish filing, or a supposed appearance before its own filing.
    A first defence which contests jurisdiction supplies no Art. 26 appearance. -/
#guard { submittedInFrance with appearanceMoment := some 301 }.proceeding frenchIrishCourts == some ⟨IE, 300⟩
#guard { submittedInFrance with appearanceMoment := some 300 }.proceeding frenchIrishCourts == some ⟨IE, 300⟩
#guard { submittedInFrance with appearanceMoment := some 99 }.proceeding frenchIrishCourts == some ⟨IE, 300⟩
#guard { submittedInFrance with appearanceMoment := none }.proceeding frenchIrishCourts == some ⟨IE, 300⟩
#guard { submittedInFrance with appearance := none }.proceeding frenchIrishCourts == some ⟨IE, 300⟩
#guard { submittedInFrance with appearance := some DE }.proceeding frenchIrishCourts == some ⟨IE, 300⟩
#guard submittedInFrance.proceeding (⟨BE, 50⟩ :: frenchIrishCourts) == some ⟨IE, 300⟩

/- Art. 26(2): a hotel sues its German guest in France. After the dispute arose, the
    parties agreed to exclusive Irish jurisdiction (Art. 19(1)). The guest's first defence
    in France matters only once the Art. 26(2) information has been given. -/
private def guestDefence : Dispute :=
  { hotelSues with
    agreement := some { chosen := IE, afterDispute := true }
    appearance := some FR
    appearanceMoment := some 200 }
#guard { guestDefence with informed := false }.proceeding frenchIrishCourts == some ⟨IE, 300⟩
#guard { guestDefence with informed := true }.proceeding frenchIrishCourts == some ⟨FR, 100⟩

/- Art. 24(1) and Art. 26(1): the claim instead concerns rights in rem in a Spanish villa.
    Submission in France before the Irish and Spanish filings leaves Spain's priority intact. -/
#guard { submittedInFrance with exclusive := some (.immovable ES) }.proceeding
  (⟨ES, 500⟩ :: frenchIrishCourts) == some ⟨ES, 500⟩

/-! ## Related actions (Art. 30) -/

def related : RelatedActions :=
  { otherFirstSeised := true, firstAtFirstInstance := true,
    firstHasJurisdictionOverBoth := true, consolidationPermitted := true,
    applicationByParty := true }

#guard related.mayStay
#guard related.mayDecline
/- Art. 30(2): not once the first action is on appeal. -/
#guard !{ related with firstAtFirstInstance := false }.mayDecline
/- Art. 30(2): not without an application by a party. -/
#guard !{ related with applicationByParty := false }.mayDecline

/-! ## Recognition (Art. 45) -/

/- An Austrian default judgment against the German guest of `hotelSues`: refused on
    application, Art. 45(1)(e)(i). -/
#guard refusalGrounds hotelSues AT {} == [.protectiveSections]
/- A German judgment in the same case: recognised. -/
#guard !refused hotelSues DE {}
/- A Belgian judgment in the Car Trim dispute, although Belgium had no jurisdiction: the
    jurisdiction of the court of origin is not reviewed (Art. 45(3)). -/
#guard !refused carTrim BE {}
/- A German judgment on the Spanish villa: refused (Art. 45(1)(e)(ii)). -/
#guard refusalGrounds villa DE {} == [.exclusiveJurisdiction]
/- Default judgment without timely service, which the defendant could not challenge. -/
#guard (refusalGrounds carTrim IT { defaultWithoutTimelyService := true } ==
  [.defaultWithoutService])
#guard !refused carTrim IT { defaultWithoutTimelyService := true, failedToChallenge := true }

end EuLaw.CivilJustice.BrusselsIa.Tests
