import EuLawLean.InternalMarket.MeasuringContainerBottles

/-!
# Directive 75/107/EEC. Measuring container bottle cases

Numbers are µL and µm unless the printed decimal digits are supplied explicitly.
The two samples at each statistical cut-off differ by one µL in the parameter tested.
-/

namespace EuLaw.InternalMarket.MeasuringContainerBottles.Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-- Art. 1 and Annex I, points 1 and 2. A 50 cl bottle, brim 52 cl. -/
private def bottle : Design where
  nominal := 500000
  brim := 520000
  distance := 12000
  filling := .constantVacuum
  material := .glass
  commonlyCalledBottle := true
  stoppered := false
  designedForStopper := true
  forLiquidStorageTransportOrDelivery := true
  accurateAtSpecifiedLevel := false
  accurateAtSpecifiedBrimPercentage := true

-- Art. 1(1)-(3). Nominal volume governs even when the brim exceeds five litres.
#guard !inRange 49999
#guard inRange 50000
#guard inRange 5000000
#guard !inRange 5000001
#guard inScope { bottle with nominal := 5000000, brim := 5050000 }
#guard !inScope { bottle with nominal := 49999 }
#guard inScope { bottle with material := .equivalent }
#guard !inScope { bottle with material := .other }
#guard !inScope { bottle with designedForStopper := false }
#guard inScope { bottle with designedForStopper := false, stoppered := true }
#guard !inScope { bottle with forLiquidStorageTransportOrDelivery := false }
#guard !inScope { bottle with accurateAtSpecifiedBrimPercentage := false }
#guard inScope { bottle with
  accurateAtSpecifiedBrimPercentage := false, accurateAtSpecifiedLevel := true }

-- Annex I, point 3. Every join, including the first µL of each subsequent row.
#guard [50000, 100000, 100001, 150000, 200000, 200001, 300000, 300001, 400000,
    500000, 500001, 1000000, 1000001, 2000000, 5000000].map tolerance100 ==
  [300000, 300000, 300003, 450000, 600000, 600000, 600000, 600002, 800000,
    1000000, 1000000, 1000000, 1000001, 2000000, 5000000]
#guard !withinTolerance 49999 49999 49999
#guard !withinTolerance 5000001 5000001 5000001
#guard withinTolerance 50000 50000 47000
#guard !withinTolerance 50000 50000 46999
#guard withinTolerance 5000000 5000000 5050000
#guard !withinTolerance 5000000 5000000 5050001
#guard withinTolerance 333333 333333 339999
#guard !withinTolerance 333333 333333 340000
#guard withinTolerance 333333 333333 326667
#guard !withinTolerance 333333 333333 326666

/-- Annex I, points 2 and 3. Measurements at the two upper limits of a 50 cl design. -/
private def observations : Observations := ⟨510000, 530000, true, true, false⟩

#guard productionOK bottle observations
#guard !productionOK { bottle with brim := 505000 } { observations with actualBrim := 505000 }
#guard !productionOK bottle { observations with actualBrim := 530001 }
#guard !productionOK bottle { observations with actual := 489999 }
#guard !productionOK bottle { observations with vacuityPerceptiblyConstant := false }
#guard !productionOK bottle { observations with distancePerceptiblyConstant := false }
-- Annex I, point 3. The indicated 105 cl brim does not get its own 1 % allowance.
#guard withinTolerance 1000000 1050000 1060000
#guard !withinTolerance 1000000 1050000 1060001
#guard withinTolerance 1050000 1050000 1060001

-- Annex I, points 4, 5 and 8. Heights are minima, independent of the unit chosen.
#guard determinationOK (.water 20 true)
#guard !determinationOK (.water 19 true)
#guard !determinationOK (.water 20 false)
#guard determinationOK (.indirect true)
#guard !determinationOK (.indirect false)
#guard [199999, 200000, 200001, 999999, 1000000, 1000001].map minimumHeight ==
  [3000, 3000, 4000, 4000, 4000, 6000]
#guard nominalOK 200000 ⟨.side, 3000, 20, 0⟩ .centilitre
#guard !nominalOK 200000 ⟨.side, 2999, 20, 0⟩ .centilitre
#guard nominalOK 1000000 ⟨.bottom, 4000, 1, 0⟩ .litre
#guard !nominalOK 1000000 ⟨.bottom, 3999, 1, 0⟩ .litre
#guard nominalOK 1500000 ⟨.bottomRim, 6000, 15, 1⟩ .litre
#guard !nominalOK 1500000 ⟨.bottomRim, 5999, 1500, 0⟩ .millilitre
#guard nominalOK 500000 ⟨.side, 4000, 500, 0⟩ .millilitre
#guard !nominalOK 500000 ⟨.side, 4000, 500, 0⟩ .centilitre
#guard !nominalOK 500000 ⟨.side, 4000, 500, 0⟩ .invalid
#guard !nominalOK 500000 ⟨.elsewhere, 4000, 500, 0⟩ .millilitre

/-- Annex I, point 8.2.1. The bottom shows "52" alone. -/
private def brim : FillingMark := ⟨⟨.bottom, 4000, 52, 0⟩, .none⟩

/-- Annex I, point 8.2.2. A second possible indication, "12 mm". -/
private def distance : FillingMark := ⟨⟨.bottomRim, 4000, 12, 0⟩, .mm⟩

/-- Annex I, points 2 and 8.2. This design admits both filling methods. -/
private def dual : Design := { bottle with filling := .both, accurateAtSpecifiedLevel := true }

#guard fillingMarksOK bottle (some brim) none
#guard !fillingMarksOK bottle none (some distance)
#guard fillingMarksOK { dual with filling := .constantLevel } none (some distance)
#guard !fillingMarksOK { dual with filling := .constantLevel } (some brim) none
#guard fillingMarksOK dual (some brim) (some distance)
#guard !fillingMarksOK dual (some brim) none
#guard !fillingMarksOK dual none (some distance)
#guard !fillingMarksOK dual (some { brim with suffix := .cl }) (some distance)
#guard !fillingMarksOK dual (some brim) (some { distance with suffix := .none })
#guard !fillingMarksOK bottle (some ⟨⟨.side, 4000, 52, 0⟩, .none⟩) none
#guard !fillingMarksOK bottle (some ⟨⟨.bottom, 3999, 52, 0⟩, .none⟩) none
#guard !fillingMarksOK bottle (some ⟨⟨.bottom, 4000, 51, 0⟩, .none⟩) none
#guard fillingMarksOK { bottle with nominal := 1000000, brim := 1050000 }
  (some ⟨⟨.bottom, 4000, 105, 0⟩, .none⟩) none

/-- Annex I, points 5 and 8.1. The nominal figures exceed the minimum. -/
private def marks : Markings where
  nominal := ⟨.side, 5000, 50, 0⟩
  unit := .centilitre
  makerPosition := .bottomRim
  identifyingMarkSubmitted := true
  approvedMarkShown := true
  brim := some brim
  distance := none
  indelible := true
  easilyLegible := true
  visible := true
  fillingInformationDistinct := true
  otherIndicationsDoNotConfuse := true

/-- Annex I, point 5. The sign is 3 mm high although the figures must be at least 4 mm. -/
private def sign : Sign := ⟨.side, 3000, true, true⟩

#guard certified bottle observations marks sign
#guard !certified bottle observations marks { sign with height := 2999 }
#guard !certified bottle observations marks { sign with reversedEpsilon := false }
#guard !certified bottle observations marks { sign with position := .elsewhere }
#guard !mayAffix bottle { observations with systematicExploitation := true } marks
#guard !mayAffix bottle observations { marks with approvedMarkShown := false }
#guard !mayAffix bottle observations { marks with identifyingMarkSubmitted := false }
#guard !mayAffix bottle observations { marks with indelible := false }
#guard !mayAffix bottle observations { marks with otherIndicationsDoNotConfuse := false }
#guard !mayAffix bottle observations { marks with fillingInformationDistinct := false }

-- Annex II, point 2. At 50 ml the instrument error ceiling is 0.6 ml.
#guard !instrumentErrorOK 49999 0
#guard instrumentErrorOK 50000 600
#guard !instrumentErrorOK 50000 601
#guard instrumentErrorOK 333333 1333
#guard !instrumentErrorOK 333333 1334

/-- Annex II, point 3.1.4. One central reading and 17 balanced pairs give
sample standard deviation exactly s since the variance divisor is 34. -/
private def balanced (mean s : Nat) : List Nat :=
  mean :: (List.replicate 17 [mean - s, mean + s]).flatten

-- Annex II, point 3.1.3. Width 20 ml. The 0.266 cap binds at 5.320 ml.
#guard batchOK .standardDeviation 500000 500000 (balanced 500000 5320)
#guard !batchOK .standardDeviation 500000 500000 (balanced 500000 5321)
-- A 5 ml deviation allows exactly 2.150 ml of mean drift on either side.
#guard batchOK .standardDeviation 500000 500000 (balanced 502150 5000)
#guard !batchOK .standardDeviation 500000 500000 (balanced 502151 5000)
#guard batchOK .standardDeviation 500000 500000 (balanced 497850 5000)
#guard !batchOK .standardDeviation 500000 500000 (balanced 497849 5000)
-- With zero spread, check the sign before squaring to reject both out-of-bounds means.
#guard batchOK .standardDeviation 500000 500000 (List.replicate 35 490000)
#guard !batchOK .standardDeviation 500000 500000 (List.replicate 35 489999)
#guard !batchOK .standardDeviation 500000 500000 (List.replicate 35 510001)
#guard !batchOK .standardDeviation 500000 500000 (List.replicate 34 500000)
#guard !batchOK .standardDeviation 500000 500000 (List.replicate 36 500000)
#guard !batchOK .standardDeviation 49999 49999 (List.replicate 35 49999)

/-- Annex II, point 3.2.4. Eight groups centred on mean, each of range 2 * half. -/
private def grouped (mean half : Nat) : List Nat :=
  (List.replicate 8 [mean, mean + half, mean, mean - half, mean]).flatten

-- Annex II, point 3.2.3. The 0.628 cap binds at a range of 12.560 ml.
#guard batchOK .averageRange 500000 500000 (grouped 500000 6280)
#guard !batchOK .averageRange 500000 500000 (grouped 500000 6281)
-- With range 10 ml and k' = 0.668 the permitted drift is 3.320 ml.
#guard batchOK .averageRange 500000 500000 (grouped 503320 5000)
#guard !batchOK .averageRange 500000 500000 (grouped 503321 5000)
#guard batchOK .averageRange 500000 500000 (grouped 496680 5000)
#guard !batchOK .averageRange 500000 500000 (grouped 496679 5000)
#guard batchOK .averageRange 500000 500000 (grouped 496679 5000) .englishPlus
#guard !batchOK .averageRange 500000 500000 (List.replicate 39 500000)
#guard !batchOK .averageRange 500000 500000 (List.replicate 41 500000)
-- The same multiset in two different selection orders, with ranges 0 or 16 ml.
#guard batchOK .averageRange 500000 500000
  (List.replicate 20 492000 ++ List.replicate 20 508000)
#guard !batchOK .averageRange 500000 500000 (List.replicate 20 [492000, 508000]).flatten

/-- Annex II, points 1 and 2. All 35 readings have a measurement error at most 2 ml. -/
private def sample : Sample where
  sameDesignAndManufacture := true
  weighedEmptyThenFull := true
  waterTemperatureC := 20
  densityKnown := true
  appropriateLevel := true
  legalSuitableInstrument := true
  error := 2000
  readings := balanced 500000 3000

/-- Annex II, point 1. Standard deviation procedure chosen for this test. -/
private def first : ReferenceCheck := ⟨.standardDeviation, 60, false, sample, none⟩

/-- Annex II, points 1 and 3.1.3. The mean is satisfactory but the spread is too large. -/
private def failed : ReferenceCheck :=
  { first with initial := { sample with readings := balanced 500000 6000 } }

#guard examine .standardDeviation 500000 500000 sample == .passed
#guard examine .averageRange 500000 500000 sample == .invalid
#guard examine .standardDeviation 500000 500000 { sample with error := 2001 } == .invalid
#guard examine .standardDeviation 500000 500000 { sample with waterTemperatureC := 21 } == .invalid
#guard examine .standardDeviation 500000 500000 { sample with densityKnown := false } == .invalid
#guard examine .standardDeviation 500000 500000 failed.initial == .failed
#guard referencePasses 500000 500000 first
#guard !referencePasses 500000 500000 failed
#guard !referencePasses 500000 500000 { failed with retest := some (.longerBatch 60 sample) }
#guard referencePasses 500000 500000 { failed with retest := some (.longerBatch 61 sample) }
#guard !referencePasses 500000 500000 { failed with retest := some (.checkCards false true) }
#guard referencePasses 500000 500000 { failed with retest := some (.checkCards true true) }
#guard !referencePasses 500000 500000 { failed with
  productionMinutes := 90, justifiedDeparture := true, retest := some (.checkCards true true) }
#guard !referencePasses 500000 500000 { first with
  initial := { sample with sameDesignAndManufacture := false },
  retest := some (.checkCards true true) }

/-- Annex I, point 6 and Annex II, point 1. Official inspection at manufacture. -/
private def control : Control := ⟨.manufacture, true, false, .nominal, .reference first⟩

#guard controlPasses bottle marks control
#guard !controlPasses bottle marks { control with site := .importer, fallbackEstablished := true }
#guard siteOK .agent false true
#guard !siteOK .agent false false
#guard !siteOK .elsewhere false true
#guard controlPasses bottle marks { control with
  procedure := .alternative (.indirect true) true true true }
#guard !controlPasses bottle marks { control with
  procedure := .alternative (.indirect true) true false true }
#guard !controlPasses bottle marks { control with target := .brim }
#guard controlPasses bottle marks { control with
  target := .brim
  procedure := .reference { first with
    initial := { sample with readings := balanced 520000 3000 } } }
#guard !controlPasses bottle { marks with brim := none } { control with
  target := .brim
  procedure := .reference { first with
    initial := { sample with readings := balanced 520000 3000 } } }

-- Art. 3 and Annex I, point 7. A failed batch defeats the protection of Art. 3.
#guard barred bottle observations marks sign control .marketing .prohibit .volume
#guard barred bottle observations marks sign control .useAsMeasure .refuse .checkingMethod
#guard barred bottle observations marks sign control .marketing .restrict .determinationOfVolume
#guard !barred bottle observations marks sign control .marketing .tradeCheck .volume
#guard !barred bottle observations marks sign control .marketing .refuse .other
#guard !barred bottle observations marks sign control .other .refuse .volume
#guard !barred bottle observations marks sign { control with procedure := .reference failed }
  .marketing .prohibit .volume

-- Annex I, point 5. From 31 January 2026 the one-month anniversary falls on
-- Saturday 28 February. The following Monday is the last day with no holidays.
#guard approvalNoticesOK [] .france ⟨2026, 1, 31⟩ (some ⟨2026, 3, 2⟩)
  (fun s => if s = .france then none else some ⟨2026, 2, 27⟩)
#guard !approvalNoticesOK [] .france ⟨2026, 1, 31⟩ (some ⟨2026, 3, 3⟩)
  (fun _ => some ⟨2026, 2, 27⟩)
#guard !approvalNoticesOK [] .france ⟨2026, 1, 31⟩ (some ⟨2026, 2, 2⟩)
  (fun s => if s = .belgium then none else some ⟨2026, 2, 27⟩)

-- Art. 4(1)-(2). Calendar anniversary and working-day extension are separate.
#guard transpositionDate == ⟨1976, 6, 20⟩
#guard transposed [] ⟨1976, 6, 21⟩ true true
#guard !transposed [] ⟨1976, 6, 22⟩ true true
#guard transposed [⟨1976, 6, 21⟩] ⟨1976, 6, 22⟩ true true
#guard !transposed [] ⟨1976, 6, 18⟩ false true
#guard !transposed [] ⟨1976, 6, 18⟩ true false

-- Art. 5. The UK was an original addressee. Spain joined later.
#guard originalAddressee .unitedKingdom && !currentAddressee .unitedKingdom
#guard !originalAddressee (.state .spain) && currentAddressee (.state .spain)
#guard originalAddressee (.state .france) && currentAddressee (.state .france)
#guard !currentAddressee .other

end EuLaw.InternalMarket.MeasuringContainerBottles.Tests
