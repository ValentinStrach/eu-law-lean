import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Smaller Aegean islands, Regulation (EU) No 229/2013

Regulation (EU) No 229/2013 of the European Parliament and of the Council of 13 March 2013 laying
down specific measures for agriculture in favour of the smaller Aegean islands and repealing
Council Regulation (EC) No 1405/2006 (OJ L 78, 20.3.2013, p. 41), ELI
<http://data.europa.eu/eli/reg/2013/229/oj>, version used: the original text 32013R0229,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32013R0229>, retrieved from CELLAR in
December 2026. Amendments checked: CELLAR records no amending act and no corrigendum, and no
consolidated version exists, so the original text is the text in force.
Pending proposals were not checked against their text; none is modelled.

Amounts are in euro cents. The design follows the usual "specific supply arrangements plus
local production measures" pattern of the island and outermost-region schemes: a forecast
supply balance with a unit aid per product, aid paid on a non-transferable certificate to a
registered operator, pass-on of the advantage, reimbursement on re-export, and an annual
ceiling with a sub-ceiling for supply.

## Checked figures and rules
* Art. 1(2): "the smaller islands" are any islands in the Aegean Sea except Crete and Evia
  (Euboea).
* Art. 2(1): two objectives, (a) guaranteed supply of products essential for human consumption,
  processing or as agricultural inputs, (b) preservation and development of local agriculture;
  Art. 2(2): implemented through Chapters III, IV and V.
* Art. 3(1): the support programme comprises (a) the specific supply arrangements and (b) the
  specific measures for local production; Art. 3(2): prepared by local and regional authorities
  designated by Greece, after consultation, and submitted for approval.
* Art. 4(2), second subparagraph: no financing of (a) additional support for CMO premium or aid
  schemes, save exceptional cases justified by objective criteria, (b) research or measures
  eligible under Decision 2009/470/EC, (c) measures within the scope of Regulation 1698/2005.
* Art. 5: content of the programme, points (a) to (d).
* Art. 6(1): the programme comprises a forecast supply balance (products, quantities, amount of
  aid) and a draft programme for local production; Art. 6(2) to (4): amendments by implementing
  acts (examination procedure, Art. 22(2)).
* Art. 7: administrative and on-the-spot checks by Greece.
* Art. 8(1): specific supply arrangements for the Union's agricultural products listed in
  Annex I to the Treaty which are essential for human consumption, manufacture of other
  products or as agricultural inputs; Art. 8(2): annual forecast supply balance, and possibly a
  separate balance for packaging and processing undertakings.
* Art. 9(1): aid to supply the smaller islands, determined per product taking account of the
  additional costs from the usual ports of shipment in mainland Greece and from the ports of
  transit or loading islands; Art. 9(2): only products of sound, fair and marketable quality.
* Art. 10: points (a) to (d) to be taken into account.
* Art. 11(1): aid on presentation of a certificate, issued only to registered operators, not
  transferable; Art. 11(2): no security, but the authority may require one equal to the
  advantage (Art. 12).
* Art. 12(1): the advantage, equal to the amount of the aid, is passed on to the end-user: the
  consumer, the end processor or packager, or farmers (animal feed and agricultural inputs).
* Art. 13(1): requirements for export or dispatch to the rest of the Union include
  reimbursement of the aid; no certificate for exports to third countries. Art. 13(2): not for
  products processed in the smaller islands that are (a) exported or dispatched within
  traditional limits, (b) exported as regional trade, (c) dispatched between the smaller islands;
  no certificate for (a) and (b) exports; no export refund for (a) and (b). Art. 13(3):
  processing conditions under customs control, except usual forms of handling.
* Art. 14(1): administrative checks on entry and on export or dispatch. Art. 14(2): save force
  majeure or exceptional climatic conditions, recovery of the advantage and temporary suspension
  or revocation of the registration depending on seriousness. Art. 14(3): planned entry not
  carried out: entitlement to apply for certificates suspended for 60 days following expiry of
  the certificate, then a security equal to the advantage.
* Art. 15(2): minimum content (a) to (e) of the local production part; Art. 15(4): for each
  action at least the beneficiaries, eligibility conditions and unit amount of aid.
* Art. 16(2): wrongful payments are reimbursed.
* Art. 17(2): additional national financing notified as part of the programme is deemed notified
  under the first sentence of Art. 108(3) TFEU; Art. 17(3): Arts. 107 to 109 TFEU do not apply
  to payments under Chapters III and IV made in conformity with the Regulation.
* Art. 18(2): Union financing of Chapters III and IV up to EUR 23,93 million a year;
  Art. 18(3): at most EUR 7,11 million a year for the specific supply arrangements.
* Art. 20(1): appropriations communicated by 15 February for the following year; Art. 20(2):
  implementation report by 30 September on the previous year; Art. 20(3): Commission report by
  31 December 2016 and every five years thereafter.
* Art. 21(2): delegation for five years from 21 March 2013, tacitly extended for identical
  periods; report not later than nine months, and opposition not later than three months, before
  the end of each period. Art. 21(3): revocation effective the day after publication or a later
  date. Art. 21(5): objection period of two months from notification, extended by two months.
* Art. 22: Management Committee for Direct Payments, examination procedure (Art. 5 of
  Regulation 182/2011).
* Art. 23: Regulation 1405/2006 is repealed; references read with the correlation table.
* Art. 24: entry into force on the day following publication (20 March 2013), so 21 March 2013,
  which is also the start of the delegation in Art. 21(2).

## Assumptions
* Art. 8(1): "the Union's agricultural products" is read as products of Union origin (unlike the
  outermost-region scheme, there is no duty exemption for third-country products).
* Art. 9(1): "taking account of the additional costs" is read as the unit aid not exceeding the
  additional cost per unit, computed as the sum of the costs of the legs from the mainland port
  of shipment and from transit or loading islands.
* Art. 6(1) and 8(2): aid is paid only for quantities within what remains of the forecast supply
  balance for the product.
* Art. 12(1): the advantage is passed on when the price reduction to the end-user is at least
  the aid amount.
* Art. 13(1): the requirements of the implementing acts are modelled only through reimbursement
  of the aid, which the text says they include.
* Art. 14(2): the choice between suspension and revocation is modelled by a Boolean "serious"
  input (revocation when serious).
* Art. 14(3) and 21(5): the periods are computed with Regulation 1182/71 (`periodEnd`), so a
  period ending on a holiday or weekend is extended to the next working day.
* Art. 21(2): the five-year period starting 21 March 2013 is read as ending on 20 March 2018;
  "nine months" and "three months" before its end are 20 June and 20 December 2017; later periods
  follow every five years.
* Art. 20(3): "thereafter every five years" gives 31 December 2021, 2026 and so on.

Not modelled: the content of the delegated and implementing acts (Arts. 6(2) to (4), 7, 11(2)
and (3), 12(2), 13(1), 14(1), 15(3) and (4), 18(3) and (4)), Art. 18(4), the national measures of
Art. 19 and the correlation table of the Annex.
-/

namespace EuLaw.Agriculture.AegeanIslands

open EuLaw.Time

/-! ## Art. 1: the smaller islands -/

/-- Art. 1(2): the islands named in the definition; all other islands are `other`. -/
inductive IslandId where
  /-- Crete, excluded by Art. 1(2). -/
  | crete
  /-- Evia (Euboea), excluded by Art. 1(2). -/
  | evia
  /-- Any other island. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2): an island and whether it lies in the Aegean Sea. -/
structure Island where
  /-- Which island. -/
  id : IslandId
  /-- Whether it lies in the Aegean Sea. -/
  inAegeanSea : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2): "the smaller islands" means any islands in the Aegean Sea except Crete and
    Evia. -/
def isSmallerIsland (i : Island) : Bool :=
  i.inAegeanSea && i.id != .crete && i.id != .evia

/-- Art. 1(2): Crete is never one of the smaller islands. -/
theorem crete_excluded (b : Bool) : isSmallerIsland ⟨.crete, b⟩ = false := by
  cases b <;> rfl

/-- Art. 1(2): Evia is never one of the smaller islands. -/
theorem evia_excluded (b : Bool) : isSmallerIsland ⟨.evia, b⟩ = false := by
  cases b <;> rfl

/-- Art. 1(2): an island outside the Aegean Sea is not covered. -/
theorem outside_aegean_excluded (id : IslandId) : isSmallerIsland ⟨id, false⟩ = false := by
  cases id <;> rfl

/-- Art. 1(2): any other Aegean island is covered (non-vacuity). -/
theorem other_aegean_included : isSmallerIsland ⟨.other, true⟩ = true := rfl

/-! ## Art. 2: objectives -/

/-- Art. 2(1): the two objectives of the specific measures. -/
inductive Objective where
  /-- Art. 2(1)(a): guaranteed supply of essential products. -/
  | guaranteedSupply
  /-- Art. 2(1)(b): preservation and development of local agricultural activities. -/
  | localAgriculture
  deriving DecidableEq, Repr

/-- Art. 2(2) and 3(1): the chapter implementing each objective (III for supply, IV for local
    production; Chapter V accompanies both). -/
def implementingChapter : Objective → Nat
  | .guaranteedSupply => 3
  | .localAgriculture => 4

/-! ## Arts. 3 to 6: the support programme -/

/-- Arts. 3, 5, 6(1) and 15(2): elements the support programme must contain. -/
structure Programme where
  /-- Art. 3(1)(a) and 6(1): specific supply arrangements with a forecast supply balance. -/
  supplyArrangements : Bool
  /-- Art. 3(1)(b) and 6(1): measures for local agricultural production. -/
  localMeasures : Bool
  /-- Art. 3(2): prepared by the designated local and regional authorities after consultation. -/
  preparedAfterConsultation : Bool
  /-- Art. 5(a): schedule and annual indicative financing table. -/
  scheduleAndFinancingTable : Bool
  /-- Art. 5(b): proof of compatibility and consistency, monitoring criteria and indicators. -/
  consistencyProof : Bool
  /-- Art. 5(c): implementation, publicity, monitoring and evaluation arrangements. -/
  implementationArrangements : Bool
  /-- Art. 5(d): competent authorities, partners and results of consultations. -/
  designations : Bool
  /-- Art. 15(2)(a) to (e): minimum content of the local production part. -/
  localPartContent : Bool
  deriving DecidableEq, Repr

/-- Arts. 3, 5 and 15(2): the programme contains every required element. Qualitative inputs. -/
def Programme.complete (p : Programme) : Bool :=
  p.supplyArrangements && p.localMeasures && p.preparedAfterConsultation &&
  p.scheduleAndFinancingTable && p.consistencyProof && p.implementationArrangements &&
  p.designations && p.localPartContent

/-- Art. 4(2), second subparagraph, and Chapters III and IV: kinds of expenditure. -/
inductive Expenditure where
  /-- Chapter III: aid under the specific supply arrangements. -/
  | supplyAid
  /-- Chapter IV: a measure to assist local agricultural production. -/
  | localMeasure
  /-- Art. 4(2)(a): additional support for a premium or aid scheme of a CMO. -/
  | cmoTopUp
  /-- Art. 4(2)(b): research projects or measures supporting them. -/
  | research
  /-- Art. 4(2)(b): measures eligible under Decision 2009/470/EC (veterinary field). -/
  | veterinaryEligible
  /-- Art. 4(2)(c): measures within the scope of Regulation 1698/2005 (rural development). -/
  | ruralDevelopment
  deriving DecidableEq, Repr

/-- Art. 4(2), second subparagraph: whether the expenditure may be financed under the
    Regulation; a CMO top-up only in exceptional cases justified by objective criteria. -/
def financeable (e : Expenditure) (exceptionalJustified : Bool) : Bool :=
  match e with
  | .supplyAid | .localMeasure => true
  | .cmoTopUp => exceptionalJustified
  | .research | .veterinaryEligible | .ruralDevelopment => false

/-- Art. 4(2)(b) and (c): research, veterinary and rural development measures are never
    financed. -/
theorem excluded_never_financed (x : Bool) :
    financeable .research x = false ∧ financeable .veterinaryEligible x = false ∧
    financeable .ruralDevelopment x = false := ⟨rfl, rfl, rfl⟩

/-! ## Chapter III: specific supply arrangements (Arts. 8 to 14) -/

/-- Art. 8(1) and 12(1): the use for which a product is supplied. -/
inductive Use where
  /-- Human consumption (direct consumption). -/
  | humanConsumption
  /-- Manufacture of other products (processing or packaging industries). -/
  | processing
  /-- Animal feed. -/
  | animalFeed
  /-- Other agricultural inputs. -/
  | agriculturalInput
  deriving DecidableEq, Repr

/-- Art. 8(1) and 9(2): a product proposed for the specific supply arrangements. -/
structure Product where
  /-- Listed in Annex I to the Treaty. -/
  annexI : Bool
  /-- A product of the Union (see Assumptions). -/
  unionProduct : Bool
  /-- Essential in the smaller islands for the use concerned. -/
  essential : Bool
  /-- Art. 9(2): of sound, fair and marketable quality. -/
  soundFairMarketable : Bool
  /-- The intended use. -/
  use : Use
  deriving DecidableEq, Repr

/-- Art. 8(1) and 9(2): the product falls within the specific supply arrangements. -/
def eligibleProduct (p : Product) : Bool :=
  p.annexI && p.unionProduct && p.essential && p.soundFairMarketable

/-- Art. 6(1) and 8(2): a line of the forecast supply balance: product code, annual quantity
    (in units, e.g. tonnes) and unit aid in cents. -/
structure BalanceLine where
  /-- Product code (e.g. a CN code). -/
  code : Nat
  /-- Annual quantity quantified in the balance. -/
  quantity : Nat
  /-- Amount of aid per unit, in cents. -/
  unitAid : Nat
  deriving DecidableEq, Repr

/-- Art. 9(1): one leg of the route to the island of final destination, from the usual port of
    shipment in mainland Greece or from a port of an island of transit or loading. -/
structure Leg where
  /-- Whether the leg starts in mainland Greece (otherwise at a transit or loading island). -/
  fromMainland : Bool
  /-- Additional marketing cost per unit on this leg, in cents. -/
  costPerUnit : Nat
  deriving DecidableEq, Repr

/-- Art. 9(1): the additional cost per unit over all legs of the route. -/
def additionalCost (route : List Leg) : Nat :=
  (route.map Leg.costPerUnit).foldr (· + ·) 0

/-- Art. 9(1), as read in the Assumptions: the unit aid takes account of the additional costs
    when it does not exceed them. -/
def aidReflectsCosts (l : BalanceLine) (route : List Leg) : Bool :=
  l.unitAid ≤ additionalCost route

/-- Art. 11(1): a supply certificate. -/
structure Certificate where
  /-- Identifier of the operator to whom it was issued. -/
  holder : Nat
  /-- Whether that operator is entered in the register of the competent authorities. -/
  holderRegistered : Bool
  /-- Product code. -/
  code : Nat
  /-- Quantity covered. -/
  quantity : Nat
  deriving DecidableEq, Repr

/-- Art. 11(1): the certificate may be used by the claimant: issued to a registered operator
    and not transferable, so the claimant must be the holder. -/
def certificateUsable (c : Certificate) (claimant : Nat) : Bool :=
  c.holderRegistered && c.holder == claimant

/-- Arts. 1(2), 6(1), 8, 9 and 11: aid for a delivery of `delivered` units to an island under
    certificate `c`, with `remaining` units left in the forecast supply balance line `l`. The
    aided quantity is capped by the delivery, the certificate and the balance. -/
def supplyAid (i : Island) (p : Product) (l : BalanceLine) (c : Certificate) (claimant : Nat)
    (delivered remaining : Nat) : Nat :=
  if isSmallerIsland i && eligibleProduct p && certificateUsable c claimant && c.code == l.code
  then l.unitAid * min delivered (min c.quantity remaining)
  else 0

/-- Arts. 6(1) and 11: the aid never exceeds the unit aid times the quantity delivered. -/
theorem supplyAid_le (i : Island) (p : Product) (l : BalanceLine) (c : Certificate) (n d r : Nat) :
    supplyAid i p l c n d r ≤ l.unitAid * d := by
  unfold supplyAid
  split
  · exact Nat.mul_le_mul_left _ (Nat.min_le_left _ _)
  · exact Nat.zero_le _

/-- Art. 6(1): the aid never exceeds the unit aid times what remains in the balance. -/
theorem supplyAid_le_balance (i : Island) (p : Product) (l : BalanceLine) (c : Certificate)
    (n d r : Nat) : supplyAid i p l c n d r ≤ l.unitAid * r := by
  unfold supplyAid
  split
  · exact Nat.mul_le_mul_left _ (by omega)
  · exact Nat.zero_le _

/-- Art. 9(1): the aid is monotone in the quantity delivered. -/
theorem supplyAid_mono (i : Island) (p : Product) (l : BalanceLine) (c : Certificate) (n r : Nat)
    {d₁ d₂ : Nat} (h : d₁ ≤ d₂) : supplyAid i p l c n d₁ r ≤ supplyAid i p l c n d₂ r := by
  unfold supplyAid
  split
  · exact Nat.mul_le_mul_left _ (by omega)
  · exact Nat.le_refl _

/-- Art. 11(1): a certificate is not transferable: another operator gets no aid. -/
theorem supplyAid_not_transferable (i : Island) (p : Product) (l : BalanceLine)
    (c : Certificate) (n d r : Nat) (h : c.holder ≠ n) : supplyAid i p l c n d r = 0 := by
  have : certificateUsable c n = false := by
    simp [certificateUsable, h]
  simp [supplyAid, this]

/-- Art. 9(2): a product not of sound, fair and marketable quality gets no aid. -/
theorem supplyAid_quality (i : Island) (p : Product) (l : BalanceLine) (c : Certificate)
    (n d r : Nat) (h : p.soundFairMarketable = false) : supplyAid i p l c n d r = 0 := by
  have : eligibleProduct p = false := by simp [eligibleProduct, h]
  simp [supplyAid, this]

/-- Art. 1(2): deliveries to Crete get no aid under this Regulation. -/
theorem supplyAid_crete (b : Bool) (p : Product) (l : BalanceLine) (c : Certificate)
    (n d r : Nat) : supplyAid ⟨.crete, b⟩ p l c n d r = 0 := by
  simp [supplyAid, crete_excluded]

/-! ### Arts. 11(2) and 12: security and pass-on of the advantage -/

/-- Art. 12(1), second subparagraph: the advantage equals the amount of the aid. -/
def advantage (aid : Nat) : Nat := aid

/-- Art. 11(2): no security, unless the competent authority requires one equal to the
    advantage. -/
def security (authorityRequires : Bool) (aid : Nat) : Nat :=
  if authorityRequires then advantage aid else 0

/-- Art. 12(1): the end-user to whom the advantage must be passed on, by use. -/
inductive EndUser where
  /-- The consumer, for products meant for direct consumption. -/
  | consumer
  /-- The end processor or packager. -/
  | endProcessorOrPackager
  /-- Farmers, for animal feed or agricultural inputs. -/
  | farmers
  deriving DecidableEq, Repr

/-- Art. 12(1): end-user by use. -/
def endUser : Use → EndUser
  | .humanConsumption => .consumer
  | .processing => .endProcessorOrPackager
  | .animalFeed | .agriculturalInput => .farmers

/-- Art. 12(1), as read in the Assumptions: the advantage is passed on when the price reduction
    to the end-user is at least the aid. -/
def passedOn (aid priceReduction : Nat) : Bool := advantage aid ≤ priceReduction

/-- Art. 12(1): feed and agricultural inputs benefit farmers. -/
theorem inputs_to_farmers : endUser .animalFeed = .farmers ∧ endUser .agriculturalInput = .farmers :=
  ⟨rfl, rfl⟩

/-! ### Art. 13: export to third countries and dispatch to the rest of the Union -/

/-- Art. 13: destination of products leaving an island. -/
inductive Destination where
  /-- Export to a third country. -/
  | thirdCountry
  /-- Dispatch to the rest of the Union. -/
  | restOfUnion
  /-- Dispatch to another of the smaller islands. -/
  | smallerIsland
  deriving DecidableEq, Repr

/-- Art. 13: a shipment of products that benefited from the specific supply arrangements. -/
structure Shipment where
  /-- Where it goes. -/
  destination : Destination
  /-- Art. 13(2): processed in the smaller islands (meeting the conditions of Art. 13(3)). -/
  processedInIslands : Bool
  /-- Art. 13(2)(a): within the limits of traditional exports or dispatches. -/
  withinTraditionalLimits : Bool
  /-- Art. 13(2)(b): export as part of regional trade under the Commission's provisions. -/
  regionalTrade : Bool
  deriving DecidableEq, Repr

/-- Art. 13(2)(a) and (b): the processed product falls in point (a) or (b). -/
def pointAorB (s : Shipment) : Bool :=
  s.processedInIslands &&
    ((s.destination != .smallerIsland && s.withinTraditionalLimits) ||
     (s.destination == .thirdCountry && s.regionalTrade))

/-- Art. 13(2)(a) to (c): the shipment is outside the first subparagraph of Art. 13(1). -/
def exempted (s : Shipment) : Bool :=
  pointAorB s || (s.processedInIslands && s.destination == .smallerIsland)

/-- Art. 13(1): the aid received must be reimbursed (the requirements of the implementing acts
    include reimbursement). Dispatch between the smaller islands is neither export nor dispatch
    to the rest of the Union. -/
def reimbursementRequired (s : Shipment) : Bool :=
  s.destination != .smallerIsland && !exempted s

/-- Art. 13(1), third subparagraph, and 13(2), second subparagraph: exports to third countries
    of products under the arrangements are not subject to a certificate (the text says
    nothing on dispatches, which are left open here). -/
def exportWithoutCertificate (s : Shipment) : Bool :=
  s.destination == .thirdCountry

/-- Art. 13(2), third subparagraph: no export refund on products in point (a) or (b). -/
def exportRefundAllowed (s : Shipment) : Bool := !pointAorB s

/-- Art. 13(1): unprocessed products exported to a third country trigger reimbursement. -/
theorem unprocessed_export_reimbursed (t r : Bool) :
    reimbursementRequired ⟨.thirdCountry, false, t, r⟩ = true := by
  cases t <;> cases r <;> rfl

/-- Art. 13(2)(a): processed products within traditional limits are not reimbursed. -/
theorem traditional_not_reimbursed (d : Destination) (r : Bool) :
    reimbursementRequired ⟨d, true, true, r⟩ = false := by
  cases d <;> cases r <;> rfl

/-- Art. 13(1) and (2)(c): shipments between the smaller islands never trigger reimbursement. -/
theorem between_islands_not_reimbursed (p t r : Bool) :
    reimbursementRequired ⟨.smallerIsland, p, t, r⟩ = false := by
  cases p <;> cases t <;> cases r <;> rfl

/-- Art. 13(2)(b): regional trade covers only exports to third countries, not dispatches to the
    rest of the Union (counterexample). -/
theorem regional_trade_not_dispatch : reimbursementRequired ⟨.restOfUnion, true, false, true⟩ = true :=
  rfl

/-- Art. 13(2): reimbursement and refunds: a product in point (a) or (b) gets neither. -/
theorem pointAorB_no_refund_no_reimbursement (s : Shipment) (h : pointAorB s = true) :
    exportRefundAllowed s = false ∧ reimbursementRequired s = false := by
  simp [exportRefundAllowed, reimbursementRequired, exempted, h]

/-! ### Art. 14: controls and penalties -/

/-- Art. 14(2): a failure by a registered operator to comply with its commitments. -/
structure Breach where
  /-- Force majeure. -/
  forceMajeure : Bool
  /-- Exceptional climatic conditions. -/
  exceptionalClimate : Bool
  /-- Seriousness of the non-compliance (see Assumptions). -/
  serious : Bool
  /-- Aid granted, in cents. -/
  aid : Nat
  deriving DecidableEq, Repr

/-- Art. 14(2) and (3): force majeure or exceptional climatic conditions excuse the operator. -/
def Breach.excused (b : Breach) : Bool := b.forceMajeure || b.exceptionalClimate

/-- Art. 14(2)(a): the amount to be recovered (the advantage granted). -/
def recovery (b : Breach) : Nat := if b.excused then 0 else advantage b.aid

/-- Art. 14(2)(b): measures on the registration. -/
inductive RegistrationMeasure where
  /-- No measure (excused). -/
  | none
  /-- Temporary suspension of the registration. -/
  | suspend
  /-- Revocation of the registration. -/
  | revoke
  deriving DecidableEq, Repr

/-- Art. 14(2)(b): suspension or revocation depending on seriousness. -/
def registrationMeasure (b : Breach) : RegistrationMeasure :=
  if b.excused then .none else if b.serious then .revoke else .suspend

/-- Art. 14(2): force majeure excludes both recovery and registration measures. -/
theorem forceMajeure_excuses (b : Breach) (h : b.forceMajeure = true) :
    recovery b = 0 ∧ registrationMeasure b = .none := by
  simp [recovery, registrationMeasure, Breach.excused, h]

/-- Art. 14(2)(a): absent excuse, the whole advantage is recovered. -/
theorem recovery_full (b : Breach) (h : b.excused = false) : recovery b = b.aid := by
  simp [recovery, h, advantage]

/-- Art. 14(3): day number of the last day of the 60-day suspension of the entitlement to apply
    for certificates, following expiry of the certificate (Regulation 1182/71). -/
def suspensionEnd (hol : List Date) (expiry : Date) : Nat :=
  Reg1182_71.periodEnd hol expiry (.days 60)

/-- Art. 14(3): whether the operator may apply for a certificate on `day`, after a planned
    entry not carried out (none if excused). -/
def mayApply (hol : List Date) (expiry : Date) (excused : Bool) (day : Date) : Bool :=
  excused || suspensionEnd hol expiry < day.toDays

/-- Art. 14(3): the suspension lasts at least 60 days after expiry. -/
theorem suspension_at_least_60 (hol : List Date) (expiry : Date) :
    expiry.toDays + 60 ≤ suspensionEnd hol expiry :=
  Reg1182_71.lastDay_le_periodEnd hol expiry (.days 60)

/-- Art. 14(3): within 60 days of expiry an operator who is not excused may not apply. -/
theorem no_application_within_60 (hol : List Date) (expiry day : Date)
    (h : day.toDays ≤ expiry.toDays + 60) : mayApply hol expiry false day = false := by
  have := suspension_at_least_60 hol expiry
  simp [mayApply]
  omega

/-- Art. 14(3): after the suspension, subsequent certificates require a security equal to the
    advantage to be granted. -/
def securityAfterSuspension (aid : Nat) : Nat := advantage aid

/-! ## Chapter IV: local agricultural production (Arts. 15 and 16) -/

/-- Art. 15(4): an action within a measure. -/
structure Action where
  /-- Art. 15(4)(a): beneficiaries defined. -/
  beneficiaries : Bool
  /-- Art. 15(4)(b): eligibility conditions defined. -/
  eligibilityConditions : Bool
  /-- Art. 15(4)(c): unit amount of aid, in cents, if defined. -/
  unitAmount : Option Nat
  deriving DecidableEq, Repr

/-- Art. 15(4): the programme defines at least the three elements for the action. -/
def Action.defined (a : Action) : Bool :=
  a.beneficiaries && a.eligibilityConditions && a.unitAmount.isSome

/-- Art. 16(2): amount to be reimbursed after a wrongful payment. -/
def wrongfulPaymentReimbursement (paid due : Nat) : Nat := paid - due

/-- Art. 16(2): nothing is reimbursed when no more than the amount due was paid. -/
theorem no_reimbursement_if_due (paid due : Nat) (h : paid ≤ due) :
    wrongfulPaymentReimbursement paid due = 0 := by
  unfold wrongfulPaymentReimbursement; omega

/-! ## Chapter V: State aid (Art. 17) -/

/-- Art. 17(3): Arts. 107 to 109 TFEU do not apply to payments by Greece under Chapters III and
    IV made in conformity with the Regulation. -/
def stateAidRulesApply (underChaptersIIIorIV inConformity : Bool) : Bool :=
  !(underChaptersIIIorIV && inConformity)

/-- Art. 17(2): additional national financing notified and approved as part of the programme is
    deemed notified under the first sentence of Art. 108(3) TFEU. -/
def deemedNotified (notifiedAsPartOfProgramme : Bool) : Bool := notifiedAsPartOfProgramme

/-- Art. 17(3): conforming payments under Chapters III and IV are outside State aid rules. -/
theorem conforming_payment_exempt : stateAidRulesApply true true = false := rfl

/-! ## Chapter VI: financing (Art. 18) -/

/-- Art. 18(2): maximum annual Union financing for Chapters III and IV, EUR 23,93 million,
    in cents. -/
def annualCeiling : Nat := 2393000000

/-- Art. 18(3): maximum annual amount for the specific supply arrangements, EUR 7,11 million,
    in cents. -/
def supplyCeiling : Nat := 711000000

/-- Art. 18(2) and (3): annual Union spending on supply and on local measures respects both
    ceilings. -/
def withinCeilings (supply localSpend : Nat) : Bool :=
  supply ≤ supplyCeiling && supply + localSpend ≤ annualCeiling

/-- Art. 18(3): the sub-ceiling for supply is below the overall ceiling. -/
theorem supplyCeiling_lt_annual : supplyCeiling < annualCeiling := by decide

/-- Art. 18(2) and (3): reducing spending keeps it within the ceilings. -/
theorem withinCeilings_antitone {s s' l l' : Nat} (hs : s' ≤ s) (hl : l' ≤ l)
    (h : withinCeilings s l = true) : withinCeilings s' l' = true := by
  simp only [withinCeilings, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Art. 18(2) and (3): within the ceilings, local measures receive at least the overall
    ceiling minus the supply spending, and supply never more than EUR 7,11 million. -/
theorem withinCeilings_bounds {s l : Nat} (h : withinCeilings s l = true) :
    s ≤ supplyCeiling ∧ l ≤ annualCeiling - s := by
  simp only [withinCeilings, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 18(2): local measures alone may use the whole annual ceiling (non-vacuity). -/
theorem local_alone_full : withinCeilings 0 annualCeiling = true := by decide

/-- Art. 18(3): the supply sub-ceiling binds even when the total is respected
    (counterexample: EUR 8 million on supply, nothing on local measures). -/
theorem supply_cap_binds : withinCeilings 800000000 0 = false := by decide

/-! ## Arts. 20, 21 and 24: dates -/

/-- Art. 24: publication in the Official Journal (OJ L 78, 20.3.2013). -/
def publication : Date := ⟨2013, 3, 20⟩

/-- Art. 24: entry into force on the day following publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication
    (some EuLaw.Institutions.OfficialJournal.EntryIntoForceRule.dayFollowing)

/-- Art. 24: the Regulation entered into force on 21 March 2013. -/
theorem inForce_eq : inForce = ⟨2013, 3, 21⟩ := by decide

/-- Art. 21(2): the delegation runs from 21 March 2013, the date of entry into force. -/
def delegationStart : Date := ⟨2013, 3, 21⟩

/-- Art. 21(2) and 24: the delegation starts on the day of entry into force. -/
theorem delegationStart_eq_inForce : delegationStart = inForce := by decide

/-- Art. 21(2): last day of the `n`th five-year period (`n = 0` for the first), see
    Assumptions. -/
def delegationLastDay (n : Nat) : Date := ⟨2018 + 5 * n, 3, 20⟩

/-- Art. 21(2): the Commission's report is due not later than nine months before the end of the
    period. -/
def delegationReportDeadline (n : Nat) : Date := ⟨2017 + 5 * n, 6, 20⟩

/-- Art. 21(2): the Parliament or the Council may oppose the tacit extension not later than
    three months before the end of the period. -/
def oppositionDeadline (n : Nat) : Date := ⟨2017 + 5 * n, 12, 20⟩

/-- Art. 21(2): the report precedes the opposition deadline, which precedes the end of the
    period. -/
theorem delegation_deadlines_ordered (n : Nat) :
    (delegationReportDeadline n).key < (oppositionDeadline n).key ∧
    (oppositionDeadline n).key < (delegationLastDay n).key := by
  simp only [delegationReportDeadline, oppositionDeadline, delegationLastDay, Date.key]
  omega

/-- Art. 21(2): the first period ends after five years, i.e. on 20 March 2018, and the
    following period starts the next day. -/
theorem first_period_five_years : (delegationLastDay 0).addDays 1 = delegationStart.addMonths 60 := by
  decide

/-- Art. 21(3): a revocation takes effect the day following publication or on a later date
    specified in it. -/
def revocationEffective (published : Date) (specified : Option Date) : Date :=
  match specified with
  | some d => if published.addDays 1 ≤ d then d else published.addDays 1
  | none => published.addDays 1

/-- Art. 21(3): a revocation never takes effect on or before its publication. -/
theorem revocation_after_publication (p : Date) (s : Option Date) :
    p.toDays < (revocationEffective p s).toDays := by
  have h1 : (p.addDays 1).toDays = p.toDays + 1 := (Date.ofDays_spec _).2
  cases s with
  | none => simp only [revocationEffective]; omega
  | some d =>
    simp only [revocationEffective]
    by_cases hd : p.addDays 1 ≤ d
    · simp only [hd, ite_true]
      have : (p.addDays 1).toDays ≤ d.toDays := hd
      omega
    · simp only [hd, ite_false]
      omega

/-- Art. 21(5): day number of the last day of the objection period, two months from
    notification, extended by two months at the initiative of either institution. -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  Reg1182_71.periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 21(5): a delegated act may enter into force on `day` if no objection was expressed and
    either the objection period has expired or both institutions declared they would not
    object. -/
def delegatedActMayEnterIntoForce (hol : List Date) (notified day : Date) (extended objected
    bothDeclaredNoObjection : Bool) : Bool :=
  !objected && (bothDeclaredNoObjection || objectionEnd hol notified extended < day.toDays)

/-- Art. 21(5): an objection always blocks entry into force. -/
theorem objection_blocks (hol : List Date) (n d : Date) (e b : Bool) :
    delegatedActMayEnterIntoForce hol n d e true b = false := by
  simp [delegatedActMayEnterIntoForce]

/-- Art. 20(1): deadline for communicating the appropriations to be spent in `spendingYear`
    (15 February of the preceding year). -/
def appropriationsDeadline (spendingYear : Nat) : Date := ⟨spendingYear - 1, 2, 15⟩

/-- Art. 20(2): deadline for the implementation report on `reportedYear` (30 September of the
    following year). -/
def implementationReportDeadline (reportedYear : Nat) : Date := ⟨reportedYear + 1, 9, 30⟩

/-- Art. 20(3): the `k`th general report of the Commission (`k = 0`: 31 December 2016). -/
def commissionReportDue (k : Nat) : Date := ⟨2016 + 5 * k, 12, 31⟩

/-- Art. 20(1) and (2): appropriations are communicated before the year of spending, and the
    report comes after the year reported on. -/
theorem art20_order (y : Nat) (hy : 1 ≤ y) :
    (appropriationsDeadline y).year < y ∧ y < (implementationReportDeadline y).year := by
  simp only [appropriationsDeadline, implementationReportDeadline]
  omega

/-- Art. 20(3): the Commission reports are five years apart. -/
theorem commissionReport_every_five (k : Nat) :
    (commissionReportDue (k + 1)).year = (commissionReportDue k).year + 5 := by
  simp only [commissionReportDue]
  omega

/-! ## Arts. 22 and 23 -/

/-- Art. 23: the Regulation repealed and replaced. -/
def repealed : String := "Regulation (EC) No 1405/2006"

/-- Art. 22(2): the committee procedure for every implementing act of the Regulation is the
    examination procedure of Art. 5 of Regulation 182/2011. -/
def committeeProcedureArticle : Nat := 5

end EuLaw.Agriculture.AegeanIslands
