import EuLawLean.Statistics.ESSPROS

/-!
# Tests for Regulation (EC) No 458/2007 (ESSPROS)

Synthetic identifiers and amounts. Dates follow the calendar in the basic act.
-/

namespace EuLaw.Statistics.ESSPROS.Tests

open EuLaw.Time EuLaw.Statistics.ESSPROS

-- Art. 9. Entry into force does not move to Monday.
#guard !inForceOn ⟨2007, 5, 19⟩
#guard inForceOn ⟨2007, 5, 20⟩

/-! ## Scope and the annual scheme return -/

/-- Art. 2(b). A private body helps households meet housing costs. -/
private def housingAid : Intervention := ⟨.privateBody, [.housing], false, false⟩

/-- Art. 2(c). One institution supports rules covering provision and financing. -/
private def housingScheme : Scheme := ⟨true, 1, true, true⟩

-- Art. 2(b) to (d). Recipient, arrangement and institutional support matter.
#guard housingAid.isBenefit (.transfer housingScheme .inKind)
#guard !({ housingAid with risks := [] } : Intervention).isSocialProtection
#guard !({ housingAid with simultaneousReciprocity := true } : Intervention).isSocialProtection
#guard !({ housingAid with individualArrangement := true } : Intervention).isSocialProtection
#guard !housingAid.isBenefit
  (.transfer { housingScheme with institutionalUnits := 0 } .periodicCash)

-- Art. 2(e). Direct tax relief and the two promotional exclusions.
#guard housingAid.isFiscalBenefit (.taxBreak housingScheme false false)
#guard !housingAid.isFiscalBenefit (.taxBreak housingScheme true false) &&
  !housingAid.isFiscalBenefit (.taxBreak housingScheme false true)

/-- Art. 3(1) and Annex I, points 1 and 2. A housing scheme updates its benefit details
    and includes correction 17. All amounts are in cents. -/
private def housingReturn : SchemeReturn where
  scheme := housingScheme
  expenditure
    | .benefit .housing true .periodicCash => 120000
    | .benefit .housing true .lumpSum => 25000
    | .benefit .housing true .inKind => 60000
    | .benefit .housing false .periodicCash => 30000
    | _ => 0
  receipts
    | .generalGovernmentContributions => 235000
    | _ => 0
  topics := [.detailedBenefits]
  revisions := [17]

-- Annex I, points 1.1.1.1, 1.2 and 2.1 to 2.2. The same topics cannot serve as a first return.
#guard housingReturn.cash .housing true == 145000
#guard housingReturn.covers [17] (some [.detailedBenefits])
#guard !housingReturn.covers [17] none
#guard !housingReturn.covers [17] (some [])
#guard !housingReturn.covers [17, 18] (some [.detailedBenefits])

/-! ## Pensions: scope first, then distinct people (Art. 4, Annex II) -/

/-- Art. 4(1), Annex II: one person's ongoing old-age pension in scheme 10. -/
private def old : Payment :=
  ⟨1, 10, some .oldAge, .periodicCash, false, ⟨2020, 3, 1⟩, none⟩

/-- Art. 4(1), Annex II points 1 and 2. Person 1 has two old-age pensions plus
    a survivor's pension. Person 2 enters the stock on 31 December. Person 3's last
    covered day is 31 December. Persons 4 to 8 fail different scope conditions. -/
private def records : List Payment :=
  [old,
   { old with scheme := 20, meansTested := true },
   { old with scheme := 20, pension := some .survivors },
   { old with person := 2, pension := some .partialPension, start := ⟨2024, 12, 31⟩ },
   { old with person := 3, scheme := 20, pension := some .disability,
              last := some ⟨2024, 12, 31⟩ },
   { old with person := 4, last := some ⟨2024, 12, 30⟩ },
   { old with person := 5, start := ⟨2025, 1, 1⟩ },
   { old with person := 6, form := .lumpSum },
   { old with person := 7, form := .inKind },
   { old with person := 8, pension := none }]

/-- Art. 4(1), Annex II point 2(b): two example gender codes, consistent by person. -/
private def report := pensionReport 2024 records (fun id => id % 2)

#guard report .total .allSchemes == 3
#guard report .total (.scheme 10) == 2
#guard report .total (.scheme 20) == 2
#guard report .total (.scheme 30) == 0
#guard report .total (.gender 0) == 1
#guard report .total (.gender 1) == 2
#guard report (.category .oldAge) .allSchemes == 1
#guard report (.category .oldAge) (.scheme 10) == 1
#guard report (.category .oldAge) (.scheme 20) == 1
#guard report (.category .oldAge) (.gender 1) == 1
#guard report (.category .oldAge) (.gender 0) == 0
#guard report (.category .survivors) .allSchemes == 1
#guard report (.category .partialPension) .allSchemes == 1
#guard report (.category .disability) .allSchemes == 1
#guard report (.category .anticipatedOldAge) .allSchemes == 0
#guard report .total (.scheme 10) + report .total (.scheme 20) > report .total .allSchemes
#guard (Pension.all.map (fun c => report (.category c) .allSchemes)).sum > report .total .allSchemes
#guard report (.meansTest .oldAge true) .allSchemes == 1
#guard report (.meansTest .oldAge false) .allSchemes == 1
#guard report (.meansTest .oldAge true) (.scheme 10) == 0
#guard report .oldAge .allSchemes == 2
#guard report .oldAgeAndSurvivors .allSchemes == 2
#guard report .oldAgeAndSurvivors (.scheme 20) == 1
#guard headcount 2024 records.reverse (fun _ => true) == report .total .allSchemes
#guard headcount 2024 (records ++ records) (fun _ => true) == report .total .allSchemes
#guard headcount 2024 [] (fun _ => true) == 0
#guard headcount 2025 records (fun _ => true) == 3
#guard Pension.reducedCapacity.risk == .disability
#guard Pension.labourMarket.risk == .unemployment

/-! ## Cash, levies and fiscal benefits (Arts. 2 and 5, Annex III) -/

-- EUR 1,200 gross, EUR 120 of tax, EUR 60 of contributions and EUR 30 of relief.
#guard BenefitAmounts.net ⟨120000, 12000, 6000, 3000⟩ == some 105000
#guard BenefitAmounts.restricted ⟨120000, 12000, 6000, 3000⟩ 0 == some 105000
#guard BenefitAmounts.restricted ⟨120000, 12000, 6000, 3000⟩ 1000 == some 104000
#guard BenefitAmounts.restricted ⟨120000, 12000, 6000, 3000⟩ 3000 == some 102000
#guard BenefitAmounts.restricted ⟨120000, 12000, 6000, 3000⟩ 3001 == none
#guard BenefitAmounts.restricted ⟨0, 0, 0, 0⟩ 0 == none
#guard BenefitAmounts.net ⟨100, 50, 50, 0⟩ == some 0
#guard BenefitAmounts.net ⟨100, 51, 50, 0⟩ == none

/-- Art. 5(1), Annex III: the last permissible pilot filing date. -/
private def pilotCase : Pilot := ⟨2005, ⟨2008, 12, 31⟩, .cashType, false, true, true, true⟩

#guard pilotCase.complies
#guard !({ pilotCase with submitted := ⟨2009, 1, 1⟩ } : Pilot).complies
#guard !({ pilotCase with year := 2008 } : Pilot).complies
#guard !({ pilotCase with breakdown := .benefitGroup } : Pilot).complies
#guard ({ pilotCase with breakdown := .benefitGroup, difficultCase := true } : Pilot).complies
#guard !({ pilotCase with revenueForgonePerItem := false } : Pilot).complies
#guard !launchPermitted 2009 true true true .regulatoryWithScrutiny
#guard !launchPermitted 2010 true false true .regulatoryWithScrutiny
#guard !launchPermitted 2010 false true true .regulatoryWithScrutiny
#guard launchPermitted 2010 true true true .regulatoryWithScrutiny

/-! ## Annual deadlines (Arts. 3 to 5, Annexes I and II) -/

#guard Series.core.due 2007 == none
#guard Series.pensions.due 2007 == none
#guard Series.pensions.due 2008 == some ⟨2010, 5, 31⟩
#guard Series.core.due 2008 == some ⟨2010, 6, 30⟩
#guard Series.net.due 2005 == none
#guard Series.net.due 2009 == none
#guard Series.net.due 2010 == some ⟨2012, 12, 31⟩
#guard !Series.pensions.onTime 2007 ⟨2009, 5, 31⟩
#guard Series.pensions.onTime 2024 ⟨2026, 5, 31⟩
#guard !Series.pensions.onTime 2024 ⟨2026, 6, 1⟩
#guard Series.core.onTime 2024 ⟨2026, 6, 1⟩
#guard Series.core.onTime 2024 ⟨2026, 6, 30⟩
#guard !Series.core.onTime 2024 ⟨2026, 7, 1⟩
#guard !Series.core.onTime 2024 ⟨2026, 2, 29⟩
#guard Series.net.onTime 2024 ⟨2026, 12, 31⟩
#guard !Series.net.onTime 2024 ⟨2027, 1, 1⟩

/-- Annexes I and II: dissemination to all three classes of specific users. -/
private def together (date : Date) : Release := ⟨date, fun _ => date⟩

/-- Annex II point 3: one user receives detail on a different day, still in October. -/
private def staggered : Release :=
  ⟨⟨2026, 10, 30⟩, fun user =>
    if user == .internationalInstitution then ⟨2026, 10, 31⟩ else ⟨2026, 10, 30⟩⟩

#guard coreRelease 2024 (together ⟨2026, 10, 30⟩) ⟨2026, 10, 31⟩
#guard !coreRelease 2024 (together ⟨2026, 10, 30⟩) ⟨2026, 11, 1⟩
#guard !coreRelease 2024 staggered ⟨2026, 10, 31⟩
#guard pensionRelease 2024 (together ⟨2026, 10, 30⟩) (fun _ => together ⟨2026, 10, 31⟩)
#guard !pensionRelease 2024 staggered (fun _ => together ⟨2026, 10, 31⟩)
#guard !pensionRelease 2024 (together ⟨2026, 10, 31⟩) (fun c =>
  if c == .survivors then together ⟨2026, 11, 1⟩ else together ⟨2026, 10, 31⟩)
#guard !basicRepublication .single
#guard basicRepublication .group
#guard PensionPublication.meansTestBreakdown.permitted
#guard !(PensionPublication.aggregate false).permitted

/-! ## Sources and implementing measures (Arts. 6 to 8) -/

#guard validSources (fun _ => true) (fun _ => true) [.survey, .estimate]
#guard !validSources (fun _ => true) (fun _ => true) []
#guard !validSources (fun s => s != .survey) (fun _ => true) [.survey]
#guard !validSources (fun _ => true) (fun s => s != .administrative) [.administrative, .estimate]
#guard Measure.qualityCriteria.withinMandate .examination true false
#guard !Measure.results.withinMandate .examination false false
#guard !Measure.definitions.withinMandate .regulatoryWithScrutiny true true
#guard !Measure.classification.withinMandate .examination true false
#guard Measure.disseminationUpdate.withinMandate .regulatoryWithScrutiny true false

end EuLaw.Statistics.ESSPROS.Tests
