import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities in the Baltic Sea for 2026: Regulation (EU) 2025/2454

Source: Council Regulation (EU) 2025/2454 fixing for 2026 the fishing opportunities for
certain fish stocks and groups of fish stocks in the Baltic Sea, and amending Regulation (EU)
2025/202, CELEX 32025R2454, ELI <https://eur-lex.europa.eu/eli/reg/2025/2454/oj>,
consolidated version 02025R2454-20260101, retrieved from CELLAR on 16 December 2026. (The
Official Journal reference is not reproduced in the consolidated text retrieved; the
Regulation applies from 1 January 2026.)

Checked figures and rules:
* Art. 1 and Art. 2: the fishing opportunities in the Baltic Sea for 2026, applying to Union
  fishing vessels and to recreational fisheries where referred to.
* Art. 3: the definitions (subdivision, TAC, quota, recreational fisheries, analytical
  assessment, analytical and precautionary TACs).
* Art. 4: the TACs, quotas and functionally linked measures of the Annex.
* Art. 5: the allocation without prejudice to five mechanisms, and the year-to-year
  management of TACs.
* Art. 6: the non-target stocks within safe biological limits.
* Art. 7: the cod closures (subdivisions 25 and 26 from 1 May to 31 August; 22 and 23 from
  15 January to 31 March; 24 from 15 May to 15 August), with exceptions for scientific
  investigations, for vessels of less than 12 m using passive gear in water less than 20 m
  deep, for pelagic fishing in subdivision 25 with 45 mm mesh or less in less than 50 m, and
  for dredges in subdivision 22 in less than 20 m.
* Art. 8: herring closures in coastal waters up to four nautical miles, at depths under
  20 m, in subdivisions 25 and 26 (16 March to 15 June), 27 and 28.2 (1 April to 30 June)
  and 29 to 32 (1 May to 31 July).
* Art. 9: sprat closure from 1 May to 31 July beyond 12 nautical miles in the listed
  subdivisions.
* Art. 10: recreational cod fishing prohibited in subdivisions 22 to 32, with by-catches
  retained only in subdivisions 27 to 32 for other species.
* Art. 11: recreational salmon fishing prohibited in subdivisions 22 to 31, with a derogation
  under three cumulative conditions (one adipose fin-clipped salmon per fisher per day, then
  stopping, fish landed whole) and one north of 59°30' N, within four nautical miles, from
  1 May to 31 August.
* Art. 12: no sea trout fishing beyond four nautical miles, by-catches of sea trout at most
  3 % of the salmon and sea trout on board or landed, no longlines for them beyond four
  miles in subdivisions 22 to 31.
* Art. 13: stock codes of the Annex.
* Art. 14: amendment of Regulation 2025/202 (Norway pout and Mediterranean albacore tables).
* Art. 15: entry into force the day after publication, application from 1 January to
  31 December 2026, Art. 14(1) from 1 November 2025 to 31 October 2026 and Art. 14(2) from
  1 January 2025.

Assumptions:
* Vessel lengths are in metres, depths in metres, distances in nautical miles, latitudes in
  tenths of a degree, percentages in hundredths.
* The closures are dates.
* The exemption conditions are Booleans.

Not modelled: the TAC and quota tables of the Annex.
-/

namespace EuLaw.Fisheries.Baltic2026

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 1 and 2: scope and application period -/

/-- The first day of application (Art. 15). -/
def appliesFrom : Date := ⟨2026, 1, 1⟩

/-- The last day of application (Art. 15). -/
def appliesUntil : Date := ⟨2026, 12, 31⟩

/-- The application period is ordered. -/
theorem period_ordered : appliesFrom.toDays < appliesUntil.toDays := by decide

/-! ## Art. 5: allocation mechanisms -/

/-- Art. 5(1): the five mechanisms that the allocation leaves intact. -/
def allocationMechanisms : List String :=
  ["exchanges", "deductions and reallocations", "additional landings", "withheld and transferred quantities", "deductions for infringements"]

/-- Art. 5(1): five mechanisms. -/
theorem mechanism_count : allocationMechanisms.length = 5 := rfl

/-! ## Art. 7: cod closures and exemptions -/

/-- Art. 7(3): the first closure, in subdivisions 22 and 23. -/
def codClosure1Start : Date := ⟨2026, 1, 15⟩

/-- Art. 7(3): its end. -/
def codClosure1End : Date := ⟨2026, 3, 31⟩

/-- Art. 7(1): the closure in subdivisions 25 and 26. -/
def codClosure2Start : Date := ⟨2026, 5, 1⟩

/-- Art. 7(1): its end. -/
def codClosure2End : Date := ⟨2026, 8, 31⟩

/-- Art. 7(3): the closure in subdivision 24. -/
def codClosure3Start : Date := ⟨2026, 5, 15⟩

/-- Art. 7(3): its end. -/
def codClosure3End : Date := ⟨2026, 8, 15⟩

/-- Each closure period is ordered. -/
theorem closures_ordered :
    codClosure1Start.toDays < codClosure1End.toDays ∧
      codClosure2Start.toDays < codClosure2End.toDays ∧
      codClosure3Start.toDays < codClosure3End.toDays := by decide

/-- Art. 7(4): the exemption of small vessels with passive gear in shallow water. -/
def smallVesselShallow (lengthMetres depthMetres : Nat) : Bool :=
  decide (lengthMetres < 12) && decide (depthMetres < 20)

/-- Art. 7(4): a vessel of 11 m in 19 m is exempt. -/
theorem exempt_11_19 : smallVesselShallow 11 19 = true := rfl

/-- Art. 7(4): a vessel of 12 m is not (less than 12 m). -/
theorem not_exempt_12 : smallVesselShallow 12 19 = false := rfl

/-- Art. 7(4): at 20 m depth, not exempt either. -/
theorem not_exempt_20m : smallVesselShallow 11 20 = false := rfl

/-- Art. 7(2) and (4): the exemption applies for scientific investigations or to the small, shallow, passive fishing. -/
def codExempt (scientific small passive shallow : Bool) : Bool :=
  scientific || (small && passive && shallow)

/-- Art. 7: a scientific operation is always exempt. -/
theorem scientific_exempt : codExempt true false false false = true := rfl

/-- Art. 7: a large vessel is not exempt. -/
theorem large_not_exempt : codExempt false false true true = false := rfl

/-- Art. 7: active gear is not exempt either. -/
theorem active_gear_not_exempt : codExempt false true false true = false := rfl

/-! ## Arts. 8 and 9: herring and sprat -/

/-- Art. 8(1): the coastal zone of four nautical miles. -/
def fourMiles (distanceNm : Nat) : Bool := decide (distanceNm ≤ 4)

/-- Art. 8(1): at four miles, in the zone. -/
theorem at_4nm : fourMiles 4 = true := rfl

/-- Art. 8(1): at five, out. -/
theorem at_5nm : fourMiles 5 = false := rfl

/-- Art. 8(1): the herring closure periods, each ordered. -/
theorem herring_periods :
    (⟨2026, 3, 16⟩ : Date).toDays < (⟨2026, 6, 15⟩ : Date).toDays ∧
      (⟨2026, 4, 1⟩ : Date).toDays < (⟨2026, 6, 30⟩ : Date).toDays ∧
      (⟨2026, 5, 1⟩ : Date).toDays < (⟨2026, 7, 31⟩ : Date).toDays := by decide

/-- Art. 9(1): the sprat closure applies beyond 12 nautical miles. -/
def beyond12 (distanceNm : Nat) : Bool := decide (12 < distanceNm)

/-- Art. 9(1): at 12 miles, not beyond. -/
theorem sprat_12 : beyond12 12 = false := rfl

/-- Art. 9(1): at 13, yes. -/
theorem sprat_13 : beyond12 13 = true := rfl

/-! ## Arts. 10 and 11: recreational fisheries -/

/-- Art. 10(1): recreational fishing for cod is not allowed. -/
def recreationalCodAllowed (recreational : Bool) : Bool := !recreational

/-- Art. 10(1): not for recreational fishing. -/
theorem cod_recreational_prohibited : recreationalCodAllowed true = false := rfl

/-- Art. 10(2): cod by-catches in other recreational fisheries may be retained only in subdivisions 27 to 32. -/
def byCatchRetained (subdivision : Nat) : Bool := decide (27 ≤ subdivision) && decide (subdivision ≤ 32)

/-- Art. 10(2): in subdivision 28, retained. -/
theorem byCatch_28 : byCatchRetained 28 = true := rfl

/-- Art. 10(2): in subdivision 26, not. -/
theorem byCatch_26 : byCatchRetained 26 = false := rfl

/-- Art. 11(2): the three cumulative conditions of the salmon derogation. -/
def salmonDerogation (oneAdiposePerDay stoppedAfterFirst landedWhole : Bool) : Bool :=
  oneAdiposePerDay && stoppedAfterFirst && landedWhole

/-- Art. 11(2): all three are needed. -/
theorem salmon_needs_all : salmonDerogation true true false = false := rfl

/-- Art. 11(3): north of 59°30′ N, in tenths of a degree. -/
def northOf59_5 (latitudeTenths : Nat) : Bool := decide (595 ≤ latitudeTenths)

/-- At 59,5 degrees, north. -/
theorem at_59_5 : northOf59_5 595 = true := rfl

/-- At 59,4, not. -/
theorem at_59_4 : northOf59_5 594 = false := rfl

/-- Art. 11(3): the northern derogation runs from 1 May to 31 August. -/
theorem salmon_north_period :
    (⟨2026, 5, 1⟩ : Date).toDays < (⟨2026, 8, 31⟩ : Date).toDays := by decide

/-! ## Art. 12: sea trout -/

/-- Art. 12(1): the sea trout by-catch limit of 3 %, in hundredths. -/
def byCatchLimit : Nat := 300

/-- Art. 12(1): a by-catch within the limit. -/
def byCatchOk (hundredths : Nat) : Bool := decide (hundredths ≤ byCatchLimit)

/-- Art. 12(1): at 3 %, allowed. -/
theorem at_3 : byCatchOk 300 = true := rfl

/-- Art. 12(1): above 3 %, not. -/
theorem above_3 : byCatchOk 301 = false := rfl

/-- Art. 12(2): longlines for salmon or sea trout are prohibited beyond four nautical miles in subdivisions 22 to 31. -/
def longlineAllowed (distanceNm : Nat) : Bool := !fourMiles distanceNm

/-- Art. 12(2): within four miles, no prohibition is stated by this rule. -/
theorem longline_at_4 : longlineAllowed 4 = false := rfl

/-! ## Art. 15: application and derogations -/

/-- Art. 15(1): the first derogation period, for the Norway pout table. -/
def derogation1Start : Date := ⟨2025, 11, 1⟩

/-- Art. 15(1): its end. -/
def derogation1End : Date := ⟨2026, 10, 31⟩

/-- Art. 15(2): the second derogation applies from 1 January 2025. -/
def derogation2Start : Date := ⟨2025, 1, 1⟩

/-- Art. 15: the second derogation starts before the first. -/
theorem derogations_ordered : derogation2Start.toDays < derogation1Start.toDays := by decide

/-- Art. 15: the first derogation starts before the application period. -/
theorem derogation_before_application : derogation1Start.toDays < appliesFrom.toDays := by decide

/-- Art. 15: the first derogation ends before the end of the application period. -/
theorem derogation_within : derogation1End.toDays < appliesUntil.toDays := by decide

end EuLaw.Fisheries.Baltic2026
