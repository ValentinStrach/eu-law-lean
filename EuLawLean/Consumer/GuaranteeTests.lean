import EuLawLean.Consumer.Dir2019_771
import EuLawLean.Consumer.Dir2019_770

/-!
# Legal guarantee: national choices and tests

National choices under Directive (EU) 2019/771, as in force on 10 December 2026, for contracts
for new goods. Sources:
* Germany: BGB §§ 438(1) no. 3 (two years), 477(1) (one-year presumption), 476(2) (second-hand
  goods: not less than one year by agreement).
* France: Code de la consommation, L. 217-3 (two years), L. 217-7 (24-month presumption, 12 months
  for second-hand goods), L. 217-13 (six-month extension on repair). The bill transposing
  Directive 2024/1799 (raising L. 217-13 to twelve months, applying to sales after its entry into
  force) had not been adopted by the deadline of 31 July 2026; the text in force still says six
  months. `lawful france true = false` records that gap.
* Spain: TRLGDCU as amended by Real Decreto-ley 7/2021, from 1 January 2022: three years,
  two-year presumption, second-hand goods not less than one year by agreement.
* Portugal: Decreto-Lei 84/2021, Arts. 12 and 13, from 1 January 2022: three years, two-year
  presumption, second-hand goods reducible to 18 months by agreement.
* Sweden: Konsumentköplag (2022:260), from 1 May 2022: three years, two-year presumption; a
  complaint within two months of discovery is always in time.
* Ireland: Consumer Rights Act 2022, ss. 21 and 22: six years, one-year presumption.
* Netherlands: Burgerlijk Wetboek, Art. 7:17 (conformity judged against the expected lifespan,
  no fixed period), one-year presumption; notification within two months of discovery is timely
  (Art. 7:23(1)).
* Finland: Kuluttajansuojalaki ch. 5: no fixed period (expected service life), presumption
  extended from six months to one year in 2022.

Assumption: where the national rule implementing Art. 10(2a) was not verified (all except France),
the table uses the Directive minimum of 12 months. Second-hand options are only recorded where
verified. The French 12-month presumption for second-hand goods is not represented (one value per
Member State).
-/

namespace EuLaw.Consumer.GuaranteeTests

open EuLaw.Time EuLaw.Consumer.Dir2019_771

def germany : NationalRules := { liability := some 24, presumption := 12, secondHandMin := some 12 }
def france : NationalRules := { liability := some 24, presumption := 24, repairExtension := 6 }
def spain : NationalRules := { liability := some 36, presumption := 24, secondHandMin := some 12 }
def portugal : NationalRules :=
  { liability := some 36, presumption := 24, secondHandMin := some 18 }
def sweden : NationalRules := { liability := some 36, presumption := 24, notification := some 2 }
def ireland : NationalRules := { liability := some 72, presumption := 12 }
def netherlands : NationalRules := { liability := none, presumption := 12, notification := some 2 }
def finland : NationalRules := { liability := none, presumption := 12 }

/-- The table: (ISO code, rules). -/
def table : List (String × NationalRules) :=
  [("DE", germany), ("FR", france), ("ES", spain), ("PT", portugal), ("SE", sweden),
   ("IE", ireland), ("NL", netherlands), ("FI", finland)]

-- All Member States in the table are within the Directive for contracts before 31 July 2026.
#guard table.all (fun e => e.2.lawful false)
#guard directiveMinimum.lawful true
-- After 31 July 2026, France's six-month repair extension falls short of Art. 10(2a).
#guard !france.lawful true
#guard (table.filter (fun e => !e.2.lawful true)).map (·.1) == ["FR"]
-- Hypothetical unlawful choices.
#guard !({ liability := some 12, presumption := 12 } : NationalRules).lawful false
#guard !({ liability := some 24, presumption := 6 } : NationalRules).lawful false
#guard !({ liability := some 24, presumption := 36 } : NationalRules).lawful false
#guard !({ liability := some 24, presumption := 12, notification := some 1 } : NationalRules).lawful
  false
#guard !({ liability := some 24, presumption := 12, secondHandMin := some 6 } : NationalRules).lawful
  false

/-! ## Liability periods -/

/-- A phone bought online on Tuesday 1 September 2026, delivered Thursday 3 September 2026. -/
def phone : Contract := { concludedOn := ⟨2026, 9, 1⟩, deliveredOn := ⟨2026, 9, 3⟩ }

#guard phone.amended
#guard liabilityMonths germany phone == some 24
#guard sellerLiable germany phone ⟨2028, 9, 3⟩
#guard !sellerLiable germany phone ⟨2028, 9, 4⟩
#guard sellerLiable spain phone ⟨2029, 9, 3⟩
#guard !sellerLiable spain phone ⟨2029, 9, 4⟩
#guard sellerLiable ireland phone ⟨2032, 9, 3⟩
#guard sellerLiable netherlands phone ⟨2035, 1, 1⟩

-- Art. 10(2a): repaired under the consumer's choice: 12 more months in Germany.
#guard liabilityMonths germany { phone with repaired := true } == some 36
#guard sellerLiable germany { phone with repaired := true } ⟨2029, 9, 3⟩
-- France, under the text in force: only six months.
#guard liabilityMonths france { phone with repaired := true } == some 30

/-- The same phone bought on 30 July 2026: Art. 21 of Directive 2024/1799, no extension. -/
def oldPhone : Contract := { phone with concludedOn := ⟨2026, 7, 30⟩, repaired := true }
#guard !oldPhone.amended
#guard liabilityMonths germany oldPhone == some 24
-- Concluded on 31 July 2026 itself: amended.
#guard ({ oldPhone with concludedOn := ⟨2026, 7, 31⟩ } : Contract).amended

/-- Art. 10(6): a second-hand bike with an agreed one-year period. -/
def bike : Contract := { phone with secondHand := true, agreedSecondHand := some 12 }
#guard liabilityMonths germany bike == some 12
#guard liabilityMonths spain bike == some 12
-- Portugal: not below 18 months.
#guard liabilityMonths portugal bike == some 18
-- Sweden (option not recorded): the full three years.
#guard liabilityMonths sweden bike == some 36
-- An "agreed" period longer than the national one changes nothing.
#guard liabilityMonths germany { bike with agreedSecondHand := some 30 } == some 24

/-- A smart TV with a four-year streaming service (Art. 10(2)). -/
def tv : Contract := { phone with digital := .continuous 48 }
#guard digitalLiabilityMonths germany tv == some 48
#guard digitalLiabilityMonths ireland tv == some 72
#guard digitalLiabilityMonths germany { tv with digital := .continuous 12 } == some 24

-- Art. 10(1), (2) and Art. 11(3): a meter sold with three years of continuous recording.
-- A newly introduced recording error in month 30 is covered. Its plastic casing has the
-- ordinary two-year period, even if a defect in the casing existed at delivery.
private def meter : Contract :=
  { concludedOn := ⟨2023, 1, 1⟩, deliveredOn := ⟨2023, 1, 1⟩, digital := .continuous 36 }
private def recordingFault : DefectFacts := { digitalDefect := true, existedAtDelivery := false }
#guard sellerLiable directiveMinimum meter ⟨2025, 7, 1⟩ recordingFault
#guard !sellerLiable directiveMinimum meter ⟨2025, 7, 1⟩
#guard !sellerLiable directiveMinimum meter ⟨2023, 3, 1⟩ { existedAtDelivery := false }
#guard sellerLiable directiveMinimum meter ⟨2026, 1, 1⟩ recordingFault
#guard !sellerLiable directiveMinimum meter ⟨2026, 1, 2⟩ recordingFault
-- The consumer discovers the corruption after the contract period. The log establishes its
-- occurrence during the supply period. The late discovery does not shift the burden of proof.
#guard sellerLiable directiveMinimum meter ⟨2026, 1, 2⟩
  { recordingFault with occurredOn := some ⟨2025, 12, 31⟩ }
#guard !presumedAtDelivery directiveMinimum meter ⟨2026, 1, 2⟩ true
#guard !sellerLiable directiveMinimum meter ⟨2026, 1, 2⟩
  { recordingFault with occurredOn := some ⟨2022, 12, 31⟩ }
#guard !sellerLiable directiveMinimum meter ⟨2022, 12, 31⟩
  { recordingFault with occurredOn := some ⟨2023, 1, 5⟩ }
#guard !presumedAtDelivery directiveMinimum meter ⟨2022, 12, 31⟩ true
#guard !sellerLiable directiveMinimum { meter with digital := .singleSupply } ⟨2023, 3, 1⟩
  recordingFault
-- Art. 24(2): unlike Directive 2019/770 on digital services, the sale has to be concluded
-- on or after the cutoff, even if delivery and continuous digital supply take place later.
#guard !sellerLiable directiveMinimum { meter with concludedOn := ⟨2021, 12, 31⟩ }
  ⟨2025, 7, 1⟩ recordingFault
#guard !presumedAtDelivery directiveMinimum { meter with concludedOn := ⟨2021, 12, 31⟩ }
  ⟨2025, 7, 1⟩ true
#guard sellerLiable directiveMinimum { meter with concludedOn := ⟨2022, 1, 1⟩ }
  ⟨2025, 7, 1⟩ recordingFault
-- Art. 10(2a), (6): a qualifying repair after the reform extends a four-year service to
-- five years. A second-hand agreement covering the digital element can shorten its period.
#guard digitalLiabilityMonths directiveMinimum { tv with repaired := true } == some 60
#guard digitalLiabilityMonths germany { tv with secondHand := true, agreedSecondHand := some 12 }
  == some 12

/-! ## Burden of proof and notification -/

#guard presumedAtDelivery germany phone ⟨2027, 9, 3⟩
#guard !presumedAtDelivery germany phone ⟨2027, 9, 4⟩
#guard presumedAtDelivery france phone ⟨2028, 9, 3⟩
-- Art. 11(3): a fault of the streaming service in month 40 stays on the seller.
#guard presumedAtDelivery germany tv ⟨2030, 1, 3⟩ (digitalDefect := true)
#guard !presumedAtDelivery germany tv ⟨2030, 1, 3⟩

-- Art. 12: Sweden, defect detected 10 March 2027, notified 10 May 2027: in time; 11 May: late
-- under the two-month rule (which, in Swedish law, is a safe harbour, not a bar).
#guard notifiedInTime sweden ⟨2027, 3, 10⟩ ⟨2027, 5, 10⟩
#guard !notifiedInTime sweden ⟨2027, 3, 10⟩ ⟨2027, 5, 11⟩
#guard notifiedInTime germany ⟨2027, 3, 10⟩ ⟨2028, 1, 1⟩

/-! ## Remedies -/

-- The consumer chooses repair: repair it is.
#guard cure { choice := .repair } == some .repair
-- Repair disproportionate: replacement.
#guard cure { choice := .repair, choiceUnavailable := true } == some .replacement
-- Both disproportionate: no cure; refusal opens price reduction and termination.
#guard cure { choice := .repair, bothUnavailable := true } == none
#guard termination { choice := .repair, bothUnavailable := true, sellerRefused := true }
-- Before any attempt, no second tier.
#guard !termination { choice := .replacement }
#guard !priceReduction { choice := .replacement }
-- Repair failed, defect reappeared, but minor: price reduction only.
#guard priceReduction { choice := .repair, reappeared := true, minor := true }
#guard !termination { choice := .repair, reappeared := true, minor := true }
-- Serious lack (Art. 13(4)(c)): immediate termination.
#guard termination { choice := .repair, serious := true }
-- Art. 13(2a): the information duty applies to the phone, not to the July contract.
#guard mustInformOfChoice phone
#guard !mustInformOfChoice oldPhone

/-- Art. 7(1)(d), (5): at the sale of a display dishwasher, the consumer was specifically
    informed of a scratch and expressly and separately accepted that scratch. -/
private def scratchedPanel : ObjectiveDeviation := ⟨"scratched front panel", true, true⟩

#guard ({ deviations := [scratchedPanel] } : ConformityFacts).conforms
-- Art. 7(1)(c), (5): the installation instructions reasonably expected with this appliance
-- are also missing. Accepting the scratch leaves this separate defect outstanding.
#guard !({ deviations := [scratchedPanel], expectedAccessories := false } : ConformityFacts).conforms
-- Art. 7(1)(d), (5): a second cosmetic defect in the same category was disclosed but the
-- buyer did not expressly and separately accept it.
#guard !({ deviations := [scratchedPanel, ⟨"chipped door finish", true, false⟩] } :
  ConformityFacts).conforms
-- Art. 7(5): assent without specific information about the particular deviation is insufficient.
#guard !({ deviations := [{ scratchedPanel with specificallyInformed := false }] } :
  ConformityFacts).conforms
#guard !({ contractFeatures := false, deviations := [scratchedPanel] } : ConformityFacts).conforms
#guard !({ incorrectInstallation := true } : ConformityFacts).conforms

-- Art. 7(1)(d),(2): a laptop lasts the normal ten hours. Its producer advertised
-- fifteen hours in the relevant use conditions, a performance the buyer could reasonably
-- expect on those facts. The seller made no separate contractual promise.
private def batteryLife : ObjectiveDeviation := ⟨"ten hours instead of the advertised fifteen", false, false⟩
private def producerAd : PublicStatement := {}
private def laptopWith (statements : List PublicStatement) : ConformityFacts :=
  { statementShortfalls := [⟨batteryLife, statements⟩] }

#guard !(laptopWith [producerAd]).conforms
#guard (laptopWith []).conforms
-- An unrelated reviewer's own estimate creates no seller obligation through Art. 7(1)(d).
#guard (laptopWith [{ fromSellerOrEarlierLinkOrOnTheirBehalf := false }]).conforms
-- Art. 7(2)(a): the seller proves both actual and reasonable ignorance of the producer's ad.
#guard (laptopWith [{ sellerShowsUnaware := true, sellerShowsCouldNotReasonablyKnow := true }]).conforms
#guard !(laptopWith [{ sellerShowsUnaware := true }]).conforms
-- Art. 7(2)(b): the campaign was corrected comparably before the sale. A correction made
-- only after the sale, or in a non-comparable way, does not discharge the seller.
private def correctedAd : PublicStatement :=
  { sellerShowsCorrectionByConclusion := true, sellerShowsSameOrComparableManner := true }
#guard (laptopWith [correctedAd]).conforms
#guard !(laptopWith [{ correctedAd with sellerShowsCorrectionByConclusion := false }]).conforms
#guard !(laptopWith [{ correctedAd with sellerShowsSameOrComparableManner := false }]).conforms
-- A still-current, independent fifteen-hour advertisement continues to support the expectation.
#guard !(laptopWith [correctedAd, producerAd]).conforms
-- Art. 7(2)(c): the seller establishes the purchase decision could not have been influenced.
#guard (laptopWith [{ sellerShowsPurchaseCouldNotBeInfluenced := true }]).conforms
-- Art. 7(5): specific acceptance of the battery shortfall can excuse it. Accepting a
-- scratch does not excuse the battery, and a corrected ad cannot cure a separate update defect.
private def acceptedBatteryLife : ObjectiveDeviation :=
  { batteryLife with specificallyInformed := true, expresslyAndSeparatelyAccepted := true }
#guard ({ statementShortfalls := [⟨acceptedBatteryLife, [producerAd]⟩] } : ConformityFacts).conforms
#guard !{ (laptopWith [producerAd]) with deviations := [scratchedPanel] }.conforms
#guard !{ (laptopWith [correctedAd]) with necessaryUpdates := false }.conforms
#guard !{ (laptopWith [correctedAd]) with normalQualities := false }.conforms

/-! ## Digital Content Directive (EU) 2019/770 -/

namespace DCD

open EuLaw.Consumer.Dir2019_770

/-- An e-book bought on 1 September 2026 (single supply), updates expected for 12 months. -/
def ebook : Dir2019_770.Contract :=
  { suppliedOn := ⟨2026, 9, 1⟩, supply := .single, expectedUpdateMonths := 12 }

-- No national time limit: liable whenever the lack becomes apparent (if it existed at supply).
#guard traderLiable {} ebook ⟨2035, 1, 1⟩
-- A national two-year limit.
#guard traderLiable { liability := some 24 } ebook ⟨2028, 9, 1⟩
#guard !traderLiable { liability := some 24 } ebook ⟨2028, 9, 2⟩
#guard !({ liability := some 12 } : Dir2019_770.NationalRules).lawful
-- Burden of proof: one year.
#guard burdenOnTrader ebook ⟨2027, 9, 1⟩ false
#guard !burdenOnTrader ebook ⟨2027, 9, 2⟩ false
#guard !burdenOnTrader ebook ⟨2027, 1, 1⟩ true

/-- A three-year cloud storage subscription. -/
def cloud : Dir2019_770.Contract := { suppliedOn := ⟨2026, 9, 1⟩, supply := .continuous 36 }
#guard traderLiable { liability := some 24 } cloud ⟨2029, 9, 1⟩
#guard !traderLiable {} cloud ⟨2029, 9, 2⟩
#guard burdenOnTrader cloud ⟨2029, 8, 1⟩ false
#guard updateMonths cloud == 36

-- A consumer's cloud backup ran from 1 January through 31 December 2025. On opening
-- the export on 10 January, the consumer discovers a corrupted file. The logs show the
-- corruption occurred on 20 December. Art. 11(3) covers the defect; Art. 12(3) does
-- not place the burden on the trader for a defect first apparent after the term.
private def backup : Dir2019_770.Contract :=
  { suppliedOn := ⟨2025, 1, 1⟩, supply := .continuous 12,
    agreedContinuousTerm := some ⟨⟨2025, 1, 1⟩, ⟨2025, 12, 31⟩⟩ }
private def discovery : Date := ⟨2026, 1, 10⟩
#guard traderLiable {} backup discovery (some ⟨2025, 12, 20⟩)
#guard !burdenOnTrader backup discovery false
#guard !traderLiable {} backup discovery
#guard !traderLiable {} backup discovery (some ⟨2026, 1, 1⟩)
#guard !traderLiable {} backup discovery (some ⟨2024, 12, 31⟩)
-- Manifestation is independently sufficient inside the term, including its last day.
#guard traderLiable {} backup ⟨2025, 12, 31⟩
#guard burdenOnTrader backup ⟨2025, 12, 31⟩ false
#guard !traderLiable {} backup ⟨2026, 1, 1⟩
#guard !burdenOnTrader backup ⟨2024, 12, 31⟩ false
#guard !traderLiable {} backup ⟨2024, 12, 31⟩ (some ⟨2025, 1, 1⟩)
-- Art. 24(2): only the continuing supply from 1 January 2022 is covered. The same
-- date does not bring a single download already supplied in 2021 under the Directive.
private def earlierBackup : Dir2019_770.Contract :=
  { suppliedOn := ⟨2021, 12, 1⟩, supply := .continuous 2 }
#guard !traderLiable {} earlierBackup ⟨2022, 2, 10⟩ (some ⟨2021, 12, 31⟩)
#guard traderLiable {} earlierBackup ⟨2022, 2, 10⟩ (some ⟨2022, 1, 1⟩)
#guard !burdenOnTrader earlierBackup ⟨2021, 12, 31⟩ false
#guard burdenOnTrader earlierBackup ⟨2022, 1, 1⟩ false
#guard !traderLiable {} { ebook with suppliedOn := ⟨2021, 12, 31⟩ } ⟨2022, 1, 1⟩
#guard !burdenOnTrader { ebook with suppliedOn := ⟨2021, 12, 31⟩ } ⟨2022, 1, 1⟩ false
-- No liability for manifestation before an individual supply. A known earlier occurrence
-- cannot extend the two-year national manifestation period for a series of individual supplies.
#guard !traderLiable {} ebook ⟨2026, 8, 31⟩
#guard !traderLiable { liability := some 24 } { ebook with supply := .series } ⟨2028, 9, 2⟩
  (some ebook.suppliedOn)

-- Remedies: a free social network (data only) can be left even for a minor lack.
#guard termination { cloud with pricePaid := false } { notCured := true, minor := true }
#guard !termination cloud { notCured := true, minor := true }
#guard priceReduction cloud { notCured := true, minor := true }
#guard !priceReduction { cloud with pricePaid := false } { notCured := true }
#guard !termination cloud {}

-- A collaboratively made non-personal game map can also be played outside the service.
private def sharedMap : ConsumerContent := { jointlyGenerated := true, othersCanStillUse := true }

-- Art. 16(3)(d) and (4): other players may keep using the map. Its creator can request a copy.
#guard !sharedMap.traderMustRefrain && sharedMap.mustMakeAvailable true
#guard !sharedMap.mustMakeAvailable false
#guard { sharedMap with othersCanStillUse := false }.traderMustRefrain
#guard { sharedMap with jointlyGenerated := false }.traderMustRefrain

-- Art. 16(3)(a) to (c): an exception shared by the two rules also excludes retrieval of a joint work.
#guard !{ sharedMap with noOutsideUtility := true }.mustMakeAvailable true
#guard !({ solelyUsageActivity := true } : ConsumerContent).traderMustRefrain
#guard !({ aggregation := .inseparable } : ConsumerContent).mustMakeAvailable true
#guard !({ aggregation := .disproportionateEffort } : ConsumerContent).mustMakeAvailable true
#guard ({ aggregation := .separable } : ConsumerContent).mustMakeAvailable true

-- A consumer-created, non-personal level file can also be used offline. An applicable
-- court order forbids the trader to disclose this specific file to the consumer. It
-- remains eligible under Art. 16(4), and the duty to refrain from using it still applies.
private def levelFile : ConsumerContent := {}
#guard levelFile.retrievable && levelFile.traderMustRefrain
#guard !levelFile.mustMakeAvailable true (lawAllowsWithholding := true)
-- A mere copyright assertion without an applicable right to withhold the file leaves the
-- duty to make it available intact (recital 71).
#guard levelFile.mustMakeAvailable true (lawAllowsWithholding := false)

-- Art. 16(4): a timely and unhindered download in a common machine-readable format.
private def mapDownload : Retrieval := ⟨0, true, true, true, true⟩
#guard mapDownload.complies
#guard !{ mapDownload with chargeCents := 1 }.complies
#guard !{ mapDownload with withoutTraderHindrance := false }.complies
#guard !{ mapDownload with withinReasonableTime := false }.complies
#guard !{ mapDownload with commonlyUsedFormat := false }.complies
#guard !{ mapDownload with machineReadableFormat := false }.complies

end DCD

example : liabilityMonths germany { phone with repaired := true } = some 36 := by decide

end EuLaw.Consumer.GuaranteeTests
