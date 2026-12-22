import EuLawLean.Customs.DutyRelief
import EuLawLean.Tax.Exemptions

/-!
# VAT exemptions on final importation: Directive 2009/132/EC in full

Council Directive 2009/132/EC of 19 October 2009 determining the scope of Article 143(b) and (c) of
Directive 2006/112/EC as regards exemption from VAT on the final importation of certain goods,
OJ L 292, 10.11.2009, p. 5, consolidated version 02009L0132-20210701 (Title IV, Arts. 23 and 24,
deleted from 1 July 2021). Text retrieved from CELLAR on 22 December 2026.

`Tax/Exemptions` models the core rules on removals, marriage, inheritance and transfers of activity
(Arts. 3, 5 to 8, 15, 19, 27, 29, 84). This module adds the other articles. The Directive runs
parallel to the customs duty reliefs of Regulation 1186/2009, so it reuses the types and shared
rules of `Customs/DutyRelief` and states where the two regimes differ (`duty_relief_wider` and the
theorems marked "differs from").

Outside the model: Annex I (visual and auditory materials of the United Nations), whose list is an
input, and the correlation table of Annex III.
-/

namespace EuLaw.Tax.ImportVAT

open EuLaw.Time EuLaw.Customs.DutyRelief

/-! ## Title I: scope and definitions (Arts. 1 and 2) -/

/-- Art. 1: the exemptions of the VAT Directive whose scope is set here. -/
inductive Basis where
  /-- Art. 143(b) of Directive 2006/112/EC. -/
  | art143b
  /-- Art. 143(c). -/
  | art143c
  | otherExemption
  deriving DecidableEq, Repr

/-- Art. 1: whether this Directive defines the scope. -/
def Basis.inScope : Basis → Bool
  | .otherExemption => false
  | _ => true

/-- Art. 2(1)(a): what counts as an import. -/
inductive Entry where
  /-- Import within Art. 30 of the VAT Directive. -/
  | import30
  /-- Entry for home use after an Art. 157(1)(a) arrangement, temporary admission or transit. -/
  | homeUseAfterArrangement
  /-- Goods still under the arrangement. -/
  | underArrangement
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): release for home use after an arrangement is an import, staying under it is
    not. -/
def Entry.isImport : Entry → Bool
  | .underArrangement => false
  | _ => true

/-- Art. 2(1)(b) to (d) and (2): personal property: the same kinds as in the customs rules, not
    reflecting a commercial interest nor intended for an economic activity; portable instruments of
    the applied or liberal arts are included although they serve a profession. -/
def personalProperty (g : Goods) (commercialInterest economicActivity : Bool) : Bool :=
  g.isPersonalKind && !commercialInterest && (!economicActivity || g == .portableInstrument)

/-- Art. 2(2): the musician's violin qualifies, the taxi driver's car does not. -/
theorem instrument_exception : personalProperty .portableInstrument false true = true ∧
    personalProperty .privateVehicle false true = false := by decide

/-! ## Title II: personal property (Arts. 4, 9 to 14, 16 to 18, 20) -/

/-- Art. 4: six months of possession and use before leaving, same purpose, and, if the Member State
    so provides, charges borne. -/
def propertyOk (monthsUsed : Nat) (specialCase samePurpose chargesRequired chargesBorne : Bool) :
    Bool := (monthsUsed ≥ 6 || specialCase) && samePurpose && (!chargesRequired || chargesBorne)

/-- Art. 9: importation before establishment: undertaking within six months, with a security; the
    period of Art. 4(a) then runs back from the date of importation. -/
def earlyImport (e : EarlyEntry) (established : Date) : Bool := e.kept established

/-- Art. 9(2) and 10(2): the anchors are those of the customs rules. -/
def periodAnchors (k : MoveKind) : Anchor × Anchor × Anchor :=
  (useAnchor k, entryAnchor k, disposalAnchor k)

/-- Art. 10: departure for occupational commitments: conditions of Arts. 3 to 8, plus an undertaking
    to establish within the period set by the authorities, kept in time. -/
def occupationalMove (conditions3to8 undertaking : Bool) (deadline established : Date) : Bool :=
  conditions3to8 && undertaking && decide (established ≤ deadline)

/-- Art. 11: the conditions that exceptional political circumstances let the authorities waive:
    Art. 4(a) and (b), Art. 6(c) and (d) and Art. 8, identified by article and point. -/
def waivable : List (Nat × Char) := [(4, 'a'), (4, 'b'), (6, 'c'), (6, 'd'), (8, ' ')]

/-- Art. 11: the 12-month residence rule of Art. 5 and the exclusion of alcohol cannot be waived. -/
theorem not_waivable : waivable.contains (5, ' ') = false ∧ waivable.contains (6, 'a') = false := by
  decide

/-- Art. 12(1): value limit of a wedding present, in cents: EUR 200, or the amount chosen by the
    Member State up to EUR 1 000. -/
def presentLimitVAT (nationalOption : Option Nat) : Nat :=
  match nationalOption with
  | some n => max 20000 (min n 100000)
  | none => 20000

/-- Arts. 12 to 14: wedding goods; time limits are those of Art. 15 (`inTime`). -/
structure Wedding where
  present : Bool
  value : Nat
  goods : Goods := .householdEffects
  giverOutside : Bool := true
  monthsOutside : Nat
  intendedTwelveMonths : Bool := false
  evidence : Bool
  chargesRequired : Bool := false
  chargesBorne : Bool := false
  inTime : Bool
  deriving Repr

/-- Arts. 12 to 14: exemption of trousseaux and presents. The charges condition of Art. 12(2)
    concerns the trousseau and household effects only. -/
def Wedding.exempt (w : Wedding) (nationalOption : Option Nat) : Bool :=
  (if w.present then w.giverOutside && decide (w.value ≤ presentLimitVAT nationalOption)
   else !w.chargesRequired || w.chargesBorne)
    && w.goods != .alcoholic && w.goods != .tobacco
    && (w.monthsOutside ≥ 12 || w.intendedTwelveMonths) && w.evidence && w.inTime

/-- Art. 12(1): the limit is between EUR 200 and EUR 1 000, never above the customs limit. -/
theorem presentLimit_bounds (o : Option Nat) :
    20000 ≤ presentLimitVAT o ∧ presentLimitVAT o ≤ presentLimit := by
  cases o <;> simp [presentLimitVAT, presentLimit] <;> omega

/-- Art. 14: no alcohol among wedding goods. -/
theorem wedding_no_alcohol (w : Wedding) (o : Option Nat) (h : w.goods = .alcoholic) :
    w.exempt o = false := by simp [Wedding.exempt, h]

/-- Art. 16: disposal of the wedding goods within 12 months of the declaration: notification, and
    the VAT of the day. -/
def weddingDisposalVAT (d : Disposal) (rate value : Date → Nat) : Nat := d.duty 12 rate value

/-- Arts. 17, 18 and 20: inheritance: eligible heir and goods not excluded; the time limit of
    Art. 19 is modelled in `Tax/Exemptions`. -/
def inheritanceExempt (h : Heir) (g : Goods) (inTime : Bool) : Bool :=
  h.eligible && !excludedInheritance g && inTime

/-- Art. 20: a non-profit body inherits on the same terms as an individual. -/
theorem nonprofit_heir (g : Goods) (t : Bool) :
    inheritanceExempt .nonProfitBody g t = inheritanceExempt .residentIndividual g t := rfl

/-! ## Title III: students (Arts. 21 and 22) -/

/-- Art. 21: outfit, educational materials and room furnishings of a full-time student. -/
def studentExempt (g : StudentGoods) (enrolledFullTime comingToStudy personalUse : Bool) : Bool :=
  studentRelief g enrolledFullTime comingToStudy personalUse

/-- Art. 22: at least once per school year. -/
def studentFrequency (perSchoolYear : Nat) : Bool := studentFrequencyOk perSchoolYear

/-! ## Title V: transfer of activities (Arts. 25, 26 and 28) -/

/-- Arts. 25, 26 and 28: capital goods of an undertaking moving to the Community. -/
structure Transfer where
  /-- Art. 25(1): the Member State uses the option to exempt. -/
  optionUsed : Bool
  goods : Goods := .productionEquipment
  definitivelyCeased : Bool
  similarActivity : Bool
  /-- Art. 25(1): notice of commencement under Art. 213(1) of the VAT Directive. -/
  noticeGiven : Bool
  monthsUsed : Nat
  specialCase : Bool := false
  samePurpose : Bool
  /-- Art. 26(1)(c): the activity is exempt under Arts. 132, 133, 135 or 136. -/
  exemptActivity : Bool
  appropriate : Bool
  /-- Art. 26(2): goods for which the Member State keeps exclusions of deduction (Art. 176). -/
  deductionExcluded : Bool := false
  deriving Repr

/-- Arts. 25, 26 and 28: exemption of capital goods. -/
def Transfer.exempt (t : Transfer) : Bool :=
  t.optionUsed && t.definitivelyCeased && t.similarActivity && t.noticeGiven
    && (t.monthsUsed ≥ 12 || t.specialCase) && t.samePurpose && !t.exemptActivity && t.appropriate
    && !t.deductionExcluded && !excludedCapital t.goods

/-- Art. 26(1)(c): a clinic or a bank moving here is not exempt, unlike under the customs rules,
    which have no such condition. -/
theorem exempt_activity_excluded (t : Transfer) (h : t.exemptActivity = true) :
    t.exempt = false := by simp [Transfer.exempt, h]

/-- Art. 25(1): an option for the Member State, where the customs relief is a right. -/
theorem transfer_optional (t : Transfer) (h : t.optionUsed = false) : t.exempt = false := by
  simp [Transfer.exempt, h]

/-! ## Title VI: agricultural products (Arts. 30 to 35) -/

/-- Arts. 30(1), first subparagraph, 31, 32 and 33: products of properties across the border, or of
    fishing and hunting on boundary waters. -/
def frontierProductsExempt (p : FrontierProducts) : Bool := p.relief

/-- Art. 30(1), second subparagraph: pure-bred horses at most six months old, born abroad of an
    animal covered in the Community and exported temporarily to give birth. -/
def foalExempt (pureBred : Bool) (ageMonths : Nat) (coveredInCommunity temporaryExport : Bool) :
    Bool := pureBred && ageMonths ≤ 6 && coveredInCommunity && temporaryExport

/-- Arts. 34 and 35: seeds, fertilisers and soil products, up to the needs of the property. -/
def frontierInputsExempt (i : FrontierInputs) : Nat := i.relieved

/-! ## Title VII: laboratory, blood products, medicines (Arts. 36 to 41) -/

/-- Art. 36: animals must here be sent free of charge; substances follow the customs list. -/
def labExempt (i : LabItem) (c : Consignee) (nonCommercial sentFree : Bool) : Bool :=
  i.relief c nonCommercial && (i != .preparedAnimal || sentFree)

/-- Art. 36(1)(a) differs from Art. 53 of the Regulation: laboratory mice that are bought are free
    of duty but not of VAT. -/
theorem bought_animals : LabItem.preparedAnimal.relief .publicResearch true = true ∧
    labExempt .preparedAnimal .publicResearch true false = false := by decide

/-- Arts. 37 and 38: human substances and reagents: approved non-commercial use, certificate of
    conformity, special label. -/
def bloodExempt (p : BloodProduct) (human approvedNonCommercial certificate label : Bool) : Bool :=
  p.relief human approvedNonCommercial certificate label

/-- Art. 39: packaging, solvents and accessories included in the consignment. -/
def bloodPackagingExempt (product essential : Bool) : Bool := bloodPackagingRelief product essential

/-- Art. 40: WHO reference substances for authorised consignees. -/
def referenceExempt (whoApproved authorisedConsignee : Bool) : Bool :=
  referenceSubstanceRelief whoApproved authorisedConsignee

/-- Art. 41: medicines for participants in international sports events, wherever they come from,
    within their needs. -/
def sportsMedicineExempt (participant : Bool) (quantity needed : Nat) : Nat :=
  if participant then min quantity needed else 0

/-! ## Title VIII: charities (Arts. 42 to 57) -/

/-- Art. 42: a Member State may cap the quantity or value exempted under Chapters 2 to 4. -/
def charityCap (cap : Option Nat) (amount : Nat) : Nat := applyCap cap amount

/-- Arts. 43 to 45: general purposes; basic necessities must also have been obtained free. -/
def charityExempt (i : CharityImport) (obtainedFree : Bool) : Bool :=
  i.relief && (i.use != .basicNecessities || obtainedFree)

/-- Art. 43(1)(a) differs from Art. 61(1)(a) of the Regulation: blankets bought by the charity are
    free of duty, not of VAT. -/
theorem bought_blankets (i : CharityImport) (h : i.use = .basicNecessities) :
    charityExempt i false = false := by simp [charityExempt, h]

/-- Art. 44: the exclusions are those of the customs rules. -/
theorem charity_exclusions (i : CharityImport) (f : Bool) (h : excludedCharity i.goods = true) :
    charityExempt i f = false := by simp [charityExempt, CharityImport.relief, h]

/-- Art. 46: loan, hire or transfer of the goods outside the purposes of Art. 43(1)(a) and (b). -/
def charityTransferVAT (withinPurpose notified entitled qualifyingUse : Bool) : Outcome :=
  charityTransfer withinPurpose notified entitled qualifyingUse

/-- Art. 47: VAT of the day on which the conditions cease or the goods change use. -/
def charityLapseVAT (l : Lapse) (rate value : Date → Nat) : Nat := l.duty rate value

/-- Art. 48(1): articles for handicapped persons: an authorised institution, and a gift without
    commercial intent; the person importing for own use is not covered. -/
def disabilityExempt (i : DisabilityImporter) (donatedFree commercialIntent : Bool) : Bool :=
  match i with
  | .institution authorised => authorised && donatedFree && !commercialIntent
  | _ => false

/-- Art. 48(1) differs from Arts. 66 to 68 of the Regulation: a blind person importing for own use
    pays no duty on Annex IV articles but owes VAT. -/
theorem own_use_differs : disabilityRelief .blindAnnexIV (.personForOwnUse true) false = true ∧
    disabilityExempt (.personForOwnUse true) true false = false := by decide

/-- Art. 48(2): spare parts and tools follow the article. -/
def disabilityAccessoryExempt (a : Accessory) (article : Bool) : Bool :=
  disabilityAccessoryRelief a article

/-- Art. 48(3): no other use than education, employment or social advancement. -/
def disabilityUseAllowed (education employment socialAdvancement : Bool) : Bool :=
  education || employment || socialAdvancement

/-- Art. 49: free lending on a non-profit basis to the persons concerned; other operations after
    notification. -/
def disabilityTransferVAT (toOwnBeneficiaries nonProfit notified entitled qualifyingUse : Bool) :
    Outcome := disabilityTransfer (.institution true) toOwnBeneficiaries nonProfit notified entitled
      qualifyingUse

/-- Art. 50: lapse of the institution's entitlement or other use. -/
def disabilityLapseVAT (l : Lapse) (rate value : Date → Nat) : Nat := l.duty rate value

/-- Arts. 51 to 54: disaster victims: approved organisation, open accounts, Commission decision,
    suspension meanwhile against an undertaking to pay, nothing for rebuilding. -/
def disasterVAT (u : DisasterUse) (approved accountingOk inMemberState : Bool)
    (d : CommissionDecision) (undertaking : Bool) : DisasterTreatment :=
  disasterTreatment u approved accountingOk inMemberState d undertaking

/-- Arts. 55 and 56: transfer of the goods during and after their use by the victims. -/
def disasterTransferVAT (afterUse notified entitled51 entitled43a qualifyingUse : Bool) : Outcome :=
  disasterTransfer afterUse notified entitled51 entitled43a qualifyingUse

/-- Art. 57: lapse: a transfer to an entitled organisation keeps the exemption. -/
def disasterLapseVAT (l : Lapse) (transferred : Bool) (rate value : Date → Nat) : Nat :=
  disasterLapseDuty l transferred rate value

/-! ## Title IX: international relations (Arts. 58 to 62) -/

/-- Art. 58: decorations, cups, medals and souvenirs, on evidence and without commerce. -/
def awardExempt (a : Award) (evidence commercial : Bool) : Bool := a.relief evidence commercial

/-- Arts. 59 to 61: official gifts, occasional, not commercial, without alcohol or tobacco. -/
def giftExempt (g : OfficialGift) (goods : Goods) (occasional interest use : Bool) : Bool :=
  g.relief goods occasional interest use

/-- Art. 62: gifts to monarchs and Heads of State, and goods used during their official stay; only
    the latter may depend on reciprocity. -/
def headOfStateExempt (isGift reciprocityRequired reciprocity : Bool) : Bool :=
  headOfStateRelief isGift reciprocityRequired reciprocity

/-- Art. 62(2): reciprocity never affects a gift. -/
theorem gift_no_reciprocity (a b : Bool) : headOfStateExempt true a b = true := rfl

/-! ## Title X: promotion of trade (Arts. 63 to 71) -/

/-- Art. 63: samples of negligible value. -/
def sampleExempt (s : Sample) : Bool := s.relief

/-- Arts. 64 and 65: printed advertising: one copy, or several up to one kilogram. -/
def printedExempt (p : PrintedAdvertising) : Bool := p.relief

/-- Art. 66: advertising articles without value or other use. -/
def advertisingExempt (noValue sentFree otherUse : Bool) : Bool :=
  advertisingArticleRelief noValue sentFree otherUse

/-- Arts. 67 to 71: goods for trade fairs, with the limits of Arts. 68 to 70 and the exclusion of
    alcohol, tobacco and fuels of Art. 71. -/
def fairExempt (f : FairGoods) (e : Event) (g : Goods) (appropriate : Bool) : Bool :=
  f.relief e g appropriate

/-- Art. 71: fuel for a demonstration is taxed. -/
theorem demonstration_fuel (e : Event) (c a : Bool) :
    fairExempt (.demonstration c) e .fuel a = false := by
  simp [fairExempt, FairGoods.relief, excludedAtFair]

/-! ## Title XI: examination, analysis and tests (Arts. 72 to 78) -/

/-- Arts. 72, 74 and 75: quantity exempted. -/
def testQuantityExempt (t : TestGoods) : Nat := t.relieved

/-- Arts. 73, 76 and 77: VAT on the products remaining. -/
def testRemainderVAT (r : Remainder) (full scrap : Nat) : Nat := remainderDuty r full scrap

/-- Art. 78: period and formalities set by the authorities. -/
def testsOnTime (deadline completed : Date) (formalities : Bool) : Bool :=
  testsCompliant deadline completed formalities

/-! ## Title XII: miscellaneous imports (Arts. 79 to 90) -/

/-- Art. 79: trade marks, designs and patent files for the competent bodies. -/
def ipDocumentExempt (submitted : Bool) : Bool := ipDocumentRelief submitted

/-- Art. 80: tourist literature: 25 % of private advertising at most. Unlike Art. 103 of the
    Regulation, advertising for Community firms is not singled out. -/
def touristExempt : TouristMaterial → Bool
  | .promotional f p _ | .hotelListOrTimetable f p _ => f && p ≤ 25
  | .reference a d => a && !d

/-- Art. 80: whatever is free of duty is exempt from VAT. -/
theorem tourist_vat_wider (t : TouristMaterial) (h : t.relief = true) : touristExempt t = true := by
  cases t <;> simp_all [TouristMaterial.relief, touristExempt]

/-- Art. 81(1): points (a) to (p), common to the customs rules, and (q) to (s). -/
inductive MiscItem where
  | document (d : Document)
  /-- (q) Annex I articles produced by the United Nations or a specialised agency. -/
  | unMaterial (inAnnexI : Bool)
  /-- (r) collectors' pieces and works of art for approved museums. -/
  | museumPiece (forSale importedFree supplierTaxable approvedInstitution : Bool)
  /-- (s) official publications and election material. -/
  | officialPublication (taxedAtExport taxRemitted : Bool)
  deriving DecidableEq, Repr

/-- Art. 81: exemption; tax stamps of the customs list are not in the Directive; museum pieces are
    imported free, or bought from someone who is not a taxable person (Art. 81(2)). -/
def MiscItem.exempt (m : MiscItem) (freeOfCharge abuse : Bool) : Bool :=
  match m with
  | .document d => d != .taxStamp && d.relief freeOfCharge abuse
  | .unMaterial a => a
  | .museumPiece s f t a => !s && a && (f || !t)
  | .officialPublication t r => t && !r

/-- Art. 81(2): a painting bought from a dealer is taxed, one bought from a private owner is not. -/
theorem museum_purchase : (MiscItem.museumPiece false false true true).exempt false false = false ∧
    (MiscItem.museumPiece false false false true).exempt false false = true := by decide

/-- Art. 82: packing materials: not normally reusable, and paid for within the taxable amount on
    importation. -/
def packingExempt (forStowage reusable inTaxableAmount : Bool) : Bool :=
  packingRelief forStowage reusable && inTaxableAmount

/-- Art. 83: fodder for animals during the journey. -/
def fodderExempt (onBoard duringJourney : Bool) : Bool := fodderRelief onBoard duringJourney

/-- Arts. 85 and 86: fuel in standard tanks, in millilitres. The cap of Art. 85 is 200 litres per
    journey, for a vehicle coming from a third country and for a special container. -/
def fuelExempt (o : FuelOptions) (v : Vehicle) (residentOfZone : Bool) (depthKm fuel : Nat) : Nat :=
  tankFuelFree o v residentOfZone depthKm fuel

/-- Art. 86: private vehicles count as frontier traffic up to 15 km, commercial ones to 25 km. -/
def frontierDepthKm : Vehicle → Nat
  | .commercialVehicle => 25
  | _ => 15

/-- Art. 87: misuse of exempt fuel brings the VAT of the day. -/
def fuelMisuseVAT (otherVehicle removed repairs transferred : Bool) (rate value : Date → Nat)
    (day : Date) : Nat :=
  fuelMisuseDuty (fuelMisused otherVehicle removed repairs transferred) rate value day

/-- Art. 88: lubricants needed on the journey. -/
def lubricantExempt (inVehicle needed : Bool) : Bool := lubricantRelief inVehicle needed

/-- Art. 89: cemeteries and memorials of war victims of a third country. -/
def warGraveExempt (authorised purpose buriedHere : Bool) : Bool :=
  warGraveRelief authorised purpose buriedHere

/-- Art. 90: coffins, urns and funeral flowers. -/
def funeralExempt (f : Funeral) : Bool := f.relief

/-! ## Title XIII: general and final provisions (Arts. 91 to 98) -/

/-- Art. 91: the person concerned proves the conditions. -/
def onProof (met proved : Bool) : Bool := grantedOnProof met proved

/-- Art. 92(1): the euro rate of the first working day of October of year `y` applies from
    1 January of the following year: year whose rate applies on a date. -/
def rateYear (d : Date) : Nat := d.year - 1

/-- Art. 92(1): first weekday (Monday to Friday) of October; public holidays are not considered. -/
def rateDay (year : Nat) : Date :=
  match (⟨year, 10, 1⟩ : Date).weekday with
  | .saturday => ⟨year, 10, 3⟩
  | .sunday => ⟨year, 10, 2⟩
  | _ => ⟨year, 10, 1⟩

/-- Art. 92(3): the old national amount may be kept below a 5 % change or on a reduction. -/
def keepAmount (old new : Nat) : Bool := mayKeepNationalAmount old new

/-- Art. 93: exemptions that Member States may continue to grant. -/
inductive Continued where
  | cooperationAgreement
  | frontierAgreement
  /-- Chicago Convention, Recommended Practices 4.42 and 4.44 of Annex 9. -/
  | civilAviationReciprocity
  deriving DecidableEq, Repr

/-- Art. 93: the matching customs relief of Art. 128 of the Regulation. -/
def Continued.customs : Continued → NationalRelief
  | .cooperationAgreement => .cooperationAgreements
  | .frontierAgreement => .frontierTrade
  | .civilAviationReciprocity => .civilAviation

/-- Art. 94: exemptions Member States may retain: seamen, and workers returning after at least six
    months outside the Community. -/
def mayRetain (merchantSeaman : Bool) (workerMonthsAbroad : Nat) : Bool :=
  merchantSeaman || workerMonthsAbroad ≥ 6

/-- Art. 95: Member States inform the Commission of every measure, and say which ones merely refer
    to the customs rules. -/
structure Measure where
  description : String
  /-- Adopted by simple reference to Regulation 918/83 (now 1186/2009). -/
  byReference : Bool
  deriving Repr

/-- Art. 95: the measures to be flagged in the communication. -/
def flagged (ms : List Measure) : List Measure := ms.filter (·.byReference)

/-- Art. 96: Directive 83/181/EEC is repealed; references are read as references to this one. -/
def currentDirective (celex : String) : String :=
  if celex == "31983L0181" then "32009L0132" else celex

/-- Art. 97: entry into force on the 20th day following publication (10 November 2009). -/
def entryIntoForce : Date := (⟨2009, 11, 10⟩ : Date).addDays 20

/-- Art. 97: 30 November 2009. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2009, 11, 30⟩ := by decide

/-- Art. 98: addressees. -/
inductive Addressee where
  | memberState
  | individual
  deriving DecidableEq, Repr

/-- Art. 98: the Directive is addressed to the Member States only. -/
def Addressee.bound : Addressee → Bool
  | .memberState => true
  | .individual => false

/-! ## Worked examples -/

example : foalExempt true 6 true true = true := rfl
example : foalExempt true 7 true true = false := rfl
example : presentLimitVAT (some 150000) = 100000 := by decide
example : presentLimitVAT none = 20000 := rfl
example : rateDay 2026 = ⟨2026, 10, 1⟩ := by decide
example : rateDay 2028 = ⟨2028, 10, 2⟩ := by decide
example : rateYear ⟨2027, 3, 1⟩ = 2026 := rfl
example : packingExempt true false false = false := rfl
example : (MiscItem.document .taxStamp).exempt true false = false := rfl
example : touristExempt (.promotional true 20 true) = true := by decide

end EuLaw.Tax.ImportVAT
