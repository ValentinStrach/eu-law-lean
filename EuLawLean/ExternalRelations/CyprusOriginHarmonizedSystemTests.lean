import EuLawLean.ExternalRelations.CyprusOriginHarmonizedSystem

/-!
# Worked cases for `CyprusOriginHarmonizedSystem.lean`

Council Regulation (EEC) No 4264/88 applying EEC-Cyprus Association Council Decision No 1/88
(harmonized system adaptation of the origin Protocol). Amounts in cents.
-/

namespace EuLaw.ExternalRelations.CyprusOriginHarmonizedSystemTests

open EuLaw.Time EuLaw.ExternalRelations.CyprusOriginHarmonizedSystem

/-! ## Regulation, Art. 2 and Decision, Art. 8: dates -/

-- Published Saturday 31 December 1988, in force and applicable on 1 January 1989.
#guard entryDate == ⟨1989, 1, 1⟩
#guard decisionAppliesInCommunity ⟨1989, 1, 1⟩
#guard !decisionAppliesInCommunity ⟨1988, 12, 31⟩
-- Accession of Cyprus on 1 May 2004: the Association origin rules no longer operate.
#guard operative ⟨1995, 6, 1⟩
#guard !operative ⟨2010, 1, 1⟩

/-! ## Decision, Art. 1 and Annex II -/

-- Gas oil of heading 2710 for use as fuel: temporarily excluded.
#guard temporarilyExcluded 2710 true
-- Petroleum jelly of heading 2712 lies in the 2709 to 2715 entry.
#guard temporarilyExcluded 2712 true
-- Lubricating additives of heading 3811 matching the description: excluded.
#guard temporarilyExcluded 3811 true
-- Organic chemicals of heading 2903 are outside Annex II.
#guard !temporarilyExcluded 2903 true
#guard chapterOf 2710 == 27

/-! ## Decision, Art. 2: new Art. 3 -/

-- Cypriot furniture (heading 9403) made from imported sawn wood (4407) and screws (7318):
-- change of heading, real working.
#guard sufficientlyWorked ⟨9403, [4407, 7318], none, [.other, .simpleAssembly]⟩
-- Imported shirts (6205) merely relabelled and repacked: insufficient whatever the heading.
#guard !sufficientlyWorked ⟨6205, [6205], none, [.marking, .simplePackaging]⟩
-- Imported tea blended with another imported tea: simple mixing of non-originating
-- components, insufficient even with a change of heading.
#guard !sufficientlyWorked ⟨2101, [902], none, [.simpleMixing false]⟩
-- Slaughter of imported live animals: insufficient (point (h)).
#guard insufficientWorking [.slaughter]
-- A listed engine of heading 8407 satisfying its list rule.
#guard sufficientlyWorked ⟨8407, [8409, 7224], some (engineRule 350000 1000000), [.other]⟩
-- The same engine with 45 % of materials fails, despite the change of heading.
#guard !sufficientlyWorked ⟨8407, [8409, 7224], some (engineRule 450000 1000000), [.other]⟩

/-! ## Decision, Art. 3: new Art. 4 -/

-- Customs value of CYP-imported fabric known: EUR 1 200.00.
#guard materialValue (some 120000) 130000 == 120000
-- Not ascertainable: first price paid in Cyprus.
#guard materialValue none 130000 == 130000
-- Ex works price EUR 10 000 with EUR 500 of excise repayable on export.
#guard exWorksPrice 1000000 50000 == 950000

/-! ## Decision, Art. 4: sets -/

-- A toilet set worth EUR 200 with a non-originating brush worth EUR 25 (12.5 %): originates.
#guard setOriginates ⟨false, 2500, 20000⟩
-- With a non-originating mirror worth EUR 40 (20 %): does not.
#guard !setOriginates ⟨false, 4000, 20000⟩
#guard setOriginates ⟨true, 0, 20000⟩

/-! ## Decision, Arts. 5 and 6 -/

#guard oldAnnexBecomes 6 == some 5
#guard oldAnnexBecomes 4 == none
-- Exported on 15 December 1987 with a EUR 1: rules in force on 1 January 1988.
#guard underRulesOf1Jan1988 ⟨1987, 12, 15⟩ true
-- Certificate issued 10 December 1987, presented 31 May 1988: accepted.
#guard oldCertificateAccepted ⟨1987, 12, 10⟩ ⟨1988, 5, 31⟩
-- Certificate issued in 1988: outside Art. 6(2).
#guard !oldCertificateAccepted ⟨1988, 1, 5⟩ ⟨1988, 2, 1⟩
#guard retroOrDuplicateUnderOldRules ⟨1987, 11, 30⟩

/-! ## Joint Declaration -/

#guard requestTimely ⟨1990, 12, 31⟩
#guard !requestTimely ⟨1991, 1, 1⟩
-- Request on 15 June 1990: decision due by 15 September 1990.
#guard reviewDecisionDeadline ⟨1990, 6, 15⟩ == ⟨1990, 9, 15⟩
#guard reimbursable true ⟨1989, 3, 1⟩
#guard !reimbursable true ⟨1989, 1, 1⟩
#guard !reimbursable false ⟨1989, 3, 1⟩

/-! ## Annexes I and III -/

-- Trawler flagged in Cyprus, 100 % Cypriot owned, crew of 12 with 9 nationals (75 %).
#guard ourVessel ⟨true, true, 100, false, true, 9, 12⟩
-- Same trawler with a foreign captain.
#guard !ourVessel ⟨true, true, 100, false, false, 9, 12⟩
-- 40 % owned by nationals but by a qualifying Cypriot company.
#guard ourVessel ⟨true, true, 40, true, true, 10, 12⟩
#guard returnedStillOriginating true true
#guard !returnedStillOriginating true false
-- Cotton and synthetic yarn: 80 g of non-conforming fibre in 1 kg (8 %) within 10 %.
#guard textileToleranceMet .general 2 80 1000
#guard !textileToleranceMet .general 2 120 1000
-- Fabric with elastane-type yarn at 18 %: within the 20 % of Note 6.3.
#guard textileToleranceMet .polyurethaneYarn 2 180 1000
#guard trimmingsAllowed false 90 1000
#guard !trimmingsAllowed true 50 1000
#guard severalPercentages 1000 [(200, 40), (150, 20)]

end EuLaw.ExternalRelations.CyprusOriginHarmonizedSystemTests
