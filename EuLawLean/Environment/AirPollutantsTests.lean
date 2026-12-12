import EuLawLean.Environment.AirPollutants

/-! Tests for Directive 2004/107/EC (arsenic, cadmium, mercury, nickel and PAHs in ambient air),
consolidated 02004L0107-20150918, and its repeal by Directive (EU) 2024/2881. -/

namespace EuLaw.Environment.AirPollutants

open EuLaw.Time

-- Annex I and Annex II Section I, in pg/m3.
#guard Pollutant.all.map targetValue == [6000, 5000, 20000, 1000]
#guard Pollutant.all.map upperThreshold == [3600, 3000, 14000, 600]
#guard Pollutant.all.map lowerThreshold == [2400, 2000, 10000, 400]
#guard (Substance.targeted .nickel).targetValue? == some 20000
#guard Substance.otherPAH.targetValue? == none

-- Art. 2(h): naphthalene (two fused rings) is a PAH, benzene (one ring) is not.
#guard isPAH 2 true
#guard !isPAH 1 true
#guard !isPAH 3 false

-- Annex II Section II: fixtures (annual means, most recent first).
-- Nickel near a refinery: 14 000 exceeded in 3 of the last 5 years.
def nickelRefinery : Evidence := ⟨[15000, 16000, 12000, 14500, 9000], 0⟩
-- Benzo(a)pyrene in a town with residential wood burning.
def woodBurningTown : Evidence := ⟨[700, 500, 650, 300, 610], 0⟩
-- Arsenic: the upper threshold exceeded once, the lower one three times.
def arsenicSuburb : Evidence := ⟨[3000, 2500, 2000, 3700, 1000], 0⟩
-- Cadmium exactly at the lower threshold every year.
def cadmiumAtLower : Evidence := ⟨[2000, 2000, 2000, 2000, 2000], 0⟩
-- A new station with one year of data and a modelled estimate.
def newStation : Evidence := ⟨[700], 650⟩
-- Older exceedances beyond the five most recent years do not count.
def oldExceedances : Evidence := ⟨[0, 0, 0, 0, 0, 5000, 5000, 5000], 0⟩
-- Three older exceedances keep a zone in the top band although the last two years are low.
def improvingZone : Evidence := ⟨[100, 100, 5000, 5000, 5000], 0⟩
-- A single extreme year does not move a zone up.
def oneBadYear : Evidence := ⟨[50000, 0, 0, 0, 0], 0⟩

#guard classify .nickel nickelRefinery == .aboveUpper
#guard classify .benzoAPyrene woodBurningTown == .aboveUpper
#guard classify .arsenic arsenicSuburb == .between
#guard classify .cadmium cadmiumAtLower == .belowLower
#guard classify .benzoAPyrene newStation == .aboveUpper
#guard classify .arsenic oldExceedances == .belowLower
#guard classify .arsenic improvingZone == .aboveUpper
#guard classify .arsenic oneBadYear == .belowLower
#guard bandOfLevel .cadmium 2001 == .between
#guard bandOfLevel .cadmium 3001 == .aboveUpper

-- Art. 4(2) to (5): permitted techniques.
#guard assessmentPermitted .nickel nickelRefinery fixedAndModelling
#guard !assessmentPermitted .nickel nickelRefinery indicativeAndModelling
#guard assessmentPermitted .arsenic arsenicSuburb indicativeAndModelling
#guard !assessmentPermitted .arsenic arsenicSuburb modellingOnly
#guard assessmentPermitted .cadmium cadmiumAtLower modellingOnly
#guard assessmentPermitted .cadmium cadmiumAtLower ⟨false, false, false, true⟩
#guard !assessmentPermitted .cadmium cadmiumAtLower ⟨false, false, false, false⟩

-- Art. 4(6): review at least every five years.
#guard reviewDue ⟨2021, 3, 1⟩ == ⟨2026, 3, 1⟩
#guard !reviewRequired ⟨2021, 3, 1⟩ ⟨2026, 2, 28⟩ false
#guard reviewRequired ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ false
#guard reviewRequired ⟨2021, 3, 1⟩ ⟨2022, 1, 1⟩ true

-- Annex III Section IV(a): minimum sampling points.
#guard minSamplingPoints .aboveUpper .nickel 1500000 == 2
#guard minSamplingPoints .aboveUpper .benzoAPyrene 3000000 == 3
#guard minSamplingPoints .aboveUpper .arsenic 3000000 == 2
#guard minSamplingPoints .between .cadmium 4000000 == 2
#guard minSamplingPoints .aboveUpper .arsenic 8000000 == 5
#guard minSamplingPoints .aboveUpper .benzoAPyrene 5000000 == 5
#guard minSamplingPoints .belowLower .arsenic 8000000 == 0
-- Band edges: 749 999 inhabitants are in the first band, 750 000 in the second.
#guard minSamplingPoints .aboveUpper .arsenic 749999 == 1
#guard minSamplingPoints .aboveUpper .arsenic 750000 == 2

-- Art. 4(8) and (9).
#guard otherPAHs.contains "dibenz(a,h)anthracene"
#guard backgroundPoints 357592 == 4
#guard backgroundPoints 2586 == 1
#guard backgroundPoints 100000 == 1
#guard backgroundPoints 100001 == 2
#guard backgroundPoints 0 == 1

-- Annex IV: data quality objectives.
#guard timeCoverageOk .metals true 50 false
#guard !timeCoverageOk .metals true 40 false
#guard timeCoverageOk .metals true 40 true
#guard !timeCoverageOk .metals true 10 true
#guard timeCoverageOk .bap false 6 true
#guard !timeCoverageOk .bap false 5 true
#guard timeCoverageOk .deposition false 33 false
#guard measurementUncertaintyPct .deposition == 70

-- Art. 3: lists of zones and the obligation of means.
def weakMeasures : Art3Measures := ⟨true, false, true⟩
def fullMeasures : Art3Measures := ⟨true, true, true⟩
#guard zoneList .nickel 20000 == .belowTarget
#guard zoneList .nickel 20001 == .exceedance
#guard art3Breach 2020 .benzoAPyrene 1500 weakMeasures
#guard !art3Breach 2020 .benzoAPyrene 1500 fullMeasures
#guard !art3Breach 2020 .benzoAPyrene 1000 weakMeasures
#guard !art3Breach 2011 .benzoAPyrene 1500 weakMeasures
#guard !yearSubject 2011
#guard yearSubject 2012
#guard yearSubject 2025
#guard !yearSubject 2026

-- Art. 5(1): reporting.
#guard reportDeadline 2024 == ⟨2025, 9, 30⟩
#guard reportOwed 2007 == some false
#guard reportOwed 2008 == some true
#guard reportOwed 2025 == some true
#guard reportBasis 2026 == .transitionYear && reportOwed 2026 == none
#guard reportBasis 2027 == .recastArticle23 && reportOwed 2027 == some false
#guard reportOwed 2030 == some false
#guard reportDeadline 2026 == ⟨2027, 9, 30⟩
#guard (ExceedanceReport.mk true true true true true).complete
#guard !(ExceedanceReport.mk true true true false true).complete

-- Art. 7: public information.
-- A 2025 bulletin on a zone below the nickel target must still assess the target and
-- explain health and environmental effects. No reasons or map of an exceedance are needed.
private def nickelBulletin : PublicInfo where
  concentrations := true
  depositionRates := true
  exceedanceDetails := false
  measuresToOrganisations := true
  assessmentAgainstTarget := true
  healthAndEnvironmentEffects := true
#guard nickelBulletin.compliant false
#guard !({nickelBulletin with assessmentAgainstTarget := false} : PublicInfo).compliant false
#guard !({nickelBulletin with healthAndEnvironmentEffects := false} : PublicInfo).compliant false
#guard !nickelBulletin.compliant true
#guard ({nickelBulletin with exceedanceDetails := true} : PublicInfo).compliant true
#guard !({nickelBulletin with exceedanceDetails := true, measuresToOrganisations := false} : PublicInfo).compliant true
-- An older record affirming the whole combined field carries its original conclusions.
#guard (PublicInfo.mk true true true true).compliant false
#guard !(PublicInfo.mk true true false true).compliant false

-- Arts. 8, 10 and 11; Directive 2024/2881, Arts. 30 to 32.
#guard entryIntoForce == ⟨2005, 2, 15⟩
#guard transpositionDeadline == ⟨2007, 2, 15⟩
#guard commissionReportDeadline == ⟨2010, 12, 31⟩
#guard recastEntryIntoForce == ⟨2024, 12, 10⟩
#guard regime ⟨2005, 2, 14⟩ == .notYetInForce
#guard regime ⟨2005, 2, 15⟩ == .dir2004_107
#guard regime ⟨2026, 12, 11⟩ == .dir2004_107
#guard regime ⟨2026, 12, 12⟩ == .recast2024_2881
#guard regime ⟨2030, 1, 1⟩ == .recast2024_2881
#guard applies ⟨2026, 12, 11⟩
#guard !applies ⟨2026, 12, 12⟩

-- Non-vacuity: every band is reached.
example : ∃ e, classify .arsenic e = .between := ⟨arsenicSuburb, by decide⟩
example : ∃ e, classify .nickel e = .aboveUpper := ⟨nickelRefinery, by decide⟩

end EuLaw.Environment.AirPollutants
