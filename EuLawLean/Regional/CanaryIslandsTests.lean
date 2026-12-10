import EuLawLean.Regional.CanaryIslands

/-!
# Tests: Regulation (EEC) No 1911/91 (Canary Islands) and the AIEM Decisions
-/

namespace EuLaw.Regional.CanaryIslands.Tests

open EuLaw.Time EuLaw.Regional.CanaryIslands

/-! ## Status -/

-- Art. 1 (application of Union law) is still operative; the APIM (Art. 5) is not.
#guard Provision.art1.operativeOn today
#guard !Provision.art5.operativeOn today
-- Nothing applied before 1 July 1991 (Art. 10(1)).
#guard !Provision.art1.operativeOn ⟨1991, 6, 30⟩
-- Art. 5 still applied on 31 December 2001 thanks to Regulation 1105/2001, not the day after.
#guard Provision.art5.operativeOn ⟨2001, 12, 31⟩
#guard !Provision.art5.operativeOn ⟨2002, 1, 1⟩
-- The safeguard clause (Art. 11) ended with 1999.
#guard safeguardAvailable ⟨1999, 12, 31⟩
#guard !safeguardAvailable ⟨2000, 1, 1⟩
-- 11 of the 20 provisions are still operative.
#guard operativeToday.length == 11

/-! ## Territory today -/

-- Goods from Tenerife to Madrid: import VAT, no customs duty.
#guard vatImport .canaryIslands .mainlandSpain
#guard !customsImport .canaryIslands .mainlandSpain
-- Goods from China to Las Palmas: customs import, but no EU VAT import (IGIC and AIEM apply).
#guard customsImport .thirdCountry .canaryIslands
#guard !vatImport .thirdCountry .canaryIslands
-- Excise: outside unless Spain declares under Art. 4(4) of Directive 2020/262.
#guard !Place.canaryIslands.inExciseTerritory
#guard Place.canaryIslands.inExciseTerritory true

/-! ## Art. 6: CCT phasing -/

#guard cctShareInYear 1991 == 30
#guard cctShareInYear 1993 == 35
#guard cctShareInYear 1994 == 40
#guard cctShareInYear 1995 == 50
#guard cctShareInYear 1996 == 60
#guard cctShareInYear 1999 == 90
#guard cctShareInYear 2000 == 100
-- An industrial good with a full CCT duty of EUR 1 000 in 1994: EUR 400.
#guard canaryDuty false ⟨1994, 5, 10⟩ 100000 == 40000
-- Art. 6(5): EUR 600 levied if it is deflected to the mainland.
#guard deflectionLevy false ⟨1994, 5, 10⟩ 100000 == 60000
-- A CAP product before 1 July 1992: no CCT (Art. 6(2)); afterwards the phased share.
#guard canaryDuty true ⟨1992, 3, 1⟩ 100000 == 0
#guard canaryDuty true ⟨1992, 7, 1⟩ 100000 == 30000
-- Full CCT after the transitional period.
#guard canaryDuty false ⟨2026, 12, 10⟩ 100000 == 100000
-- Floor rounding: 35 % of 1 cent is 0.
#guard canaryDuty false ⟨1993, 1, 1⟩ 1 == 0

/-! ## Art. 5: APIM -/

-- Band: 0.1 % to 5 %, tobacco up to 15 %.
#guard apimRateAllowed false 10
#guard !apimRateAllowed false 9
#guard !apimRateAllowed false 501
#guard apimRateAllowed true 1500
#guard isApimTobacco "24021000"
#guard isApimTobacco "2402200010"
#guard !isApimTobacco "24029000"
-- Increase limit: from 2 % to 2.3 % allowed, 2.31 % not.
#guard apimIncreaseAllowed 200 230
#guard !apimIncreaseAllowed 200 231
-- Reduction path of a 5 % rate: 4 %, 3 %, 2 %, 1 %, 0.
#guard apimRateOn false false 500 ⟨1995, 6, 1⟩ == 500
#guard apimRateOn false false 500 ⟨1996, 6, 1⟩ == 400
#guard apimRateOn false false 500 ⟨1999, 6, 1⟩ == 100
#guard apimRateOn false false 500 ⟨2000, 3, 1⟩ == 0
-- Annex product (Regulation 2674/1999): keeps 1 % until 30 June 2000.
#guard apimRateOn false true 500 ⟨2000, 3, 1⟩ == 100
#guard apimRateOn false true 500 ⟨2000, 6, 30⟩ == 100
#guard apimRateOn false true 500 ⟨2000, 7, 1⟩ == 0
-- Nothing after 2001.
#guard apimRateOn false true 500 ⟨2002, 1, 1⟩ == 0
-- Annex membership with prefixes and exceptions.
#guard inApimAnnex "19052030"
#guard inApimAnnex "18069011"
#guard !inApimAnnex "18062095"
#guard !inApimAnnex "34021300"
#guard inApimAnnex "34022090"
#guard inApimAnnex "73090010"
#guard !inApimAnnex "73090090"
#guard !inApimAnnex "22030001"

/-! ### Exemptions and deemed approval -/

#guard exemptionPermitted false ⟨1995, 12, 31⟩
#guard !exemptionPermitted false ⟨1996, 1, 1⟩
#guard exemptionPermitted true ⟨2001, 12, 31⟩
#guard !exemptionPermitted true ⟨2002, 1, 1⟩
-- Notified on Monday 3 June 1996: the two months end on Saturday 3 August, extended to Monday
-- 5 August; approval deemed from Tuesday 6 August 1996.
#guard Date.ofDays (deemedApprovalDay [] ⟨1996, 6, 3⟩) == ⟨1996, 8, 6⟩

/-! ## Art. 6(4): tarifa especial -/

#guard tarifaEspecialPermitted .community false ⟨1992, 12, 31⟩
#guard !tarifaEspecialPermitted .community false ⟨1993, 1, 1⟩
#guard tarifaEspecialPermitted .community true ⟨2000, 12, 31⟩
#guard tarifaEspecialPermitted .thirdCountry false ⟨1998, 1, 1⟩

/-! ## AIEM -/

#guard aiemRegimeOn ⟨2001, 12, 31⟩ == none
#guard aiemRegimeOn ⟨2010, 5, 1⟩ == some .d2002_546
#guard aiemRegimeOn ⟨2014, 6, 30⟩ == some .d2002_546
#guard aiemRegimeOn ⟨2014, 7, 1⟩ == some .d2014_377
#guard aiemRegimeOn ⟨2020, 12, 31⟩ == some .d2014_377
#guard aiemRegimeOn today == some .d2020_1792
#guard aiemRegimeOn ⟨2027, 12, 31⟩ == some .d2020_1792
#guard aiemRegimeOn ⟨2028, 1, 1⟩ == none
-- Cigarette minimum tax ceilings: EUR 6, then EUR 18 per 1 000.
#guard cigaretteMinTaxCeiling .d2002_546 == some 600
#guard cigaretteMinTaxCeiling .d2014_377 == some 1800

-- Annex I of 2020/1792.
#guard inAnnexI 2203
#guard annexICategory 2203 == some "Food and beverage industry"
#guard annexICategory 6802 == some "Mining and quarrying"
#guard annexICategory 2402 == some "Tobacco"
#guard !inAnnexI 8703
#guard (annexI2020.map (·.2.length)).foldl (· + ·) 0 == 99

-- Local beer (heading 2203): 30 % local share, 40 % imports, additional costs: eligible.
def beer : AiemProduct :=
  { hs4 := 2203, localShare := 3000, importShare := 4000, additionalCosts := true }
#guard beer.eligible
-- Local share of 3 %: not eligible, unless e.g. labour-intensive production.
#guard !({ beer with localShare := 300 } : AiemProduct).eligible
#guard ({ beer with localShare := 300, derogation := some .labourIntensive } : AiemProduct).eligible
-- Cars are outside Annex I.
#guard !({ beer with hs4 := 8703 } : AiemProduct).eligible
-- Differentials: 15 % external, 0 % internal, proven costs 18 %: lawful; 16 %: not.
#guard differentialLawful 1500 0 1800
#guard !differentialLawful 1600 0 1800
-- Capped by proven costs of 8 %.
#guard !differentialLawful 1500 500 800
#guard differentialLawful 1500 700 800
-- Annual cap of EUR 150 million.
#guard withinAnnualCap 15_000_000_000 false
#guard !withinAnnualCap 15_000_000_001 false
#guard withinAnnualCap 20_000_000_000 true
#guard monitoringYears.length == 6

end EuLaw.Regional.CanaryIslands.Tests
