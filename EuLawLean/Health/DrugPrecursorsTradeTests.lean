import EuLawLean.Health.DrugPrecursorsTrade

/-!
# Tests: drug precursors, Regulation (EC) No 111/2005 (trade with third countries)

Illustrative products, operators, exports and imports; dates as day numbers where the module
returns them.
-/

namespace EuLaw.Health.DrugPrecursorsTrade.Tests

open EuLaw.Time EuLaw.Health.DrugPrecursorsTrade

-- Art. 35: dates
#guard inForceDate == ⟨2005, 2, 15⟩
#guard provisionAppliesOn "12(1)" ⟨2005, 3, 1⟩
#guard !provisionAppliesOn "20" ⟨2005, 3, 1⟩
#guard provisionAppliesOn "20" ⟨2005, 8, 18⟩
#guard !provisionAppliesOn "12(1)" ⟨2005, 2, 14⟩
#guard measureEntryIntoForce ⟨2005, 6, 1⟩ == ⟨2005, 8, 18⟩
#guard measureEntryIntoForce ⟨2005, 9, 1⟩ == ⟨2005, 9, 1⟩

-- Annex: categories
#guard ofCategory .cat2A == .cat2
#guard ofCategory .cat2B == .cat2
#guard ofCategory DrugPrecursors.acetone.category == .cat3
#guard annexCategory4.length == 2

-- Art. 2(a): products
-- An industrial drum of acetone
def acetoneDrum : DrugPrecursors.Product :=
  ⟨[(DrugPrecursors.acetone, .base)], false, false, false⟩
-- Ephedrine hydrochloride as a bulk chemical
def ephedrineBulk : DrugPrecursors.Product :=
  ⟨[(DrugPrecursors.ephedrine, .salt false)], false, false, false⟩
-- A veterinary medicinal product containing ephedrine sulphate
def vetEphedrine : DrugPrecursors.Product :=
  ⟨[(DrugPrecursors.ephedrine, .salt false)], true, false, true⟩
-- A medicinal product containing ergotamine (Category 1 substance, not in Category 4)
def ergotamine : DrugPrecursors.Entry :=
  DrugPrecursors.c1 "Ergotamine" none "2939 62 00" (some "113-15-5")
def ergotamineTablets : DrugPrecursors.Product := ⟨[(ergotamine, .base)], true, true, true⟩
-- Potassium permanganate in a mixture that cannot easily be extracted
def compoundedMixture : DrugPrecursors.Product :=
  ⟨[(DrugPrecursors.potassiumPermanganate, .base)], true, false, false⟩
-- Phenyl-2-nitropropene, listed from 18 September 2026
def p2np : DrugPrecursors.Product :=
  ⟨[(DrugPrecursors.phenyl2Nitropropene, .base)], false, false, false⟩

#guard tradeCategoryOn acetoneDrum ⟨2026, 12, 11⟩ == some .cat3
#guard tradeCategoryOn ephedrineBulk ⟨2026, 12, 11⟩ == some .cat1
#guard tradeCategoryOn vetEphedrine ⟨2026, 12, 11⟩ == some .cat4
#guard tradeCategoryOn coldTablets ⟨2026, 12, 11⟩ == some .cat4
#guard tradeCategoryOn ergotamineTablets ⟨2026, 12, 11⟩ == none
#guard tradeCategoryOn compoundedMixture ⟨2026, 12, 11⟩ == none
#guard tradeCategoryOn p2np ⟨2026, 9, 17⟩ == none
#guard tradeCategoryOn p2np ⟨2026, 9, 18⟩ == some .cat1

-- Arts. 3 and 5: documentation and labelling
def fullDoc : TradeDocument := ⟨true, true, true, true⟩
def noTermDoc : TradeDocument := ⟨true, false, true, true⟩
#guard documentationCompliant .cat3 fullDoc
#guard !documentationCompliant .cat1 noTermDoc
#guard documentationCompliant .cat4 noTermDoc
#guard !labellingCompliant .cat2 true false
#guard labellingCompliant .cat4 false false

-- Art. 4: retention of the documentation of an export on 3 March 2026
#guard keepUntil ⟨2026, 3, 3⟩ == ⟨2029, 12, 31⟩
#guard mediumAcceptable true true true true
#guard !mediumAcceptable true true true false

-- Arts. 6 and 7: operators
def chemTrader : Operator := ⟨true, false, false⟩
def forwarder : Operator := ⟨true, true, false⟩
def thirdCountryBroker : Operator := ⟨false, false, false⟩
#guard requirement .cat1 .intermediary chemTrader == .licence
#guard requirement .cat2 .importing chemTrader == .registration
#guard requirement .cat3 .exporting chemTrader == .registration
#guard requirement .cat3 .importing chemTrader == .none
#guard requirement .cat4 .exporting chemTrader == .none
#guard requirement .cat1 .exporting forwarder == .none
#guard requirement .cat1 .importing thirdCountryBroker == .none

-- Arts. 8 and 20: entries into the customs territory
#guard importAuthRequired .cat1 .releaseForFreeCirculation
#guard !importAuthRequired .cat1 .externalTransit
#guard licitPurposeOnRequest .externalTransit
#guard !importAuthRequired .cat2 .releaseForFreeCirculation
#guard !mayGrantImportAuth false

-- Art. 11: pre-export notification sent on Tuesday 1 December 2026, no holidays
#guard penRequired .cat4 false
#guard !penRequired .cat3 false
#guard penRequired .cat3 true
#guard Date.ofDays (penReplyEnd [] ⟨2026, 12, 1⟩) == ⟨2026, 12, 22⟩
#guard !mayAuthoriseAfterPen [] ⟨2026, 12, 1⟩ ⟨2026, 12, 22⟩ false
#guard mayAuthoriseAfterPen [] ⟨2026, 12, 1⟩ ⟨2026, 12, 23⟩ false
#guard !mayAuthoriseAfterPen [] ⟨2026, 12, 1⟩ ⟨2027, 1, 15⟩ true
-- Sent on 15 December 2025 with 25, 26 December and 1 January as holidays
#guard Date.ofDays (penReplyEnd EuLaw.Time.Reg1182_71.christmas2025 ⟨2025, 12, 15⟩) == ⟨2026, 1, 8⟩

-- Art. 12: export authorisation
def acetoneToListed : Export := ⟨.cat3, true, true, .none, ⟨2026, 12, 11⟩⟩
def acetoneToUnlisted : Export := ⟨.cat3, false, true, .none, ⟨2026, 12, 11⟩⟩
def aceticToUnlisted : Export := ⟨.cat2, false, true, .none, ⟨2026, 12, 11⟩⟩
def ephedrineQuickReexport : Export := ⟨.cat1, false, true, .suspensive ⟨2026, 12, 1⟩, ⟨2026, 12, 11⟩⟩
def ephedrineLateReexport : Export := ⟨.cat1, false, true, .suspensive ⟨2026, 12, 1⟩, ⟨2026, 12, 12⟩⟩
def freeZoneLong : Export := ⟨.cat1, false, false, .freeZoneTypeI ⟨2026, 11, 1⟩, ⟨2026, 11, 11⟩⟩
def freeZoneShort : Export := ⟨.cat1, false, false, .freeZoneTypeI ⟨2026, 11, 1⟩, ⟨2026, 11, 10⟩⟩
#guard exportAuthRequired acetoneToListed
#guard !exportAuthRequired acetoneToUnlisted
#guard exportAuthRequired aceticToUnlisted
#guard !exportAuthRequired ephedrineQuickReexport
#guard exportAuthRequired ephedrineLateReexport
#guard exportAuthRequired freeZoneLong
#guard !exportAuthRequired freeZoneShort

-- Art. 13: application and decision (file complete on Monday 2 March 2026)
def app : ExportApplication := ⟨true, true, true, true, false, false⟩
#guard app.complete .cat4 false
#guard !app.complete .cat1 false
#guard !({ app with licenceNumber := true } : ExportApplication).complete .cat1 true
#guard ({ app with licenceNumber := true } : ExportApplication).complete .cat1 false
#guard (exportDecisionDeadline [] ⟨2026, 3, 2⟩ false).map Date.ofDays == some ⟨2026, 3, 23⟩
#guard exportDecisionDeadline [] ⟨2026, 3, 2⟩ true == none
#guard Date.ofDays (importDecisionDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 23⟩

-- Arts. 15 and 23: refusal
#guard exportRefused false ⟨true, false, false, false⟩
#guard !exportRefused false ⟨false, false, false, false⟩
#guard importRefused ⟨false, false, false, true⟩
#guard !importRefused ⟨false, false, true, false⟩

-- Arts. 18 and 25: validity, issued 2 March 2026
#guard validityLawful ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ false
#guard !validityLawful ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ false
#guard validityLawful ⟨2026, 3, 2⟩ ⟨2026, 12, 2⟩ true
#guard validityLawful ⟨2025, 8, 31⟩ ⟨2026, 2, 28⟩ false
#guard usedInTime ⟨2026, 9, 2⟩ ⟨2026, 9, 2⟩
#guard !usedInTime ⟨2026, 9, 2⟩ ⟨2026, 9, 3⟩

-- Art. 21: import application
#guard ImportApplication.complete ⟨true, true, true, true⟩
#guard !ImportApplication.complete ⟨true, true, true, false⟩

-- Art. 26: powers and fees
#guard entryOrDepartureProhibited true true false
#guard !entryOrDepartureProhibited false true false
#guard entryOrDepartureProhibited false true true
#guard feeLawful 15000 20000
#guard !feeLawful 25000 20000

-- Art. 30b: delegation and objection period
#guard delegationPeriodEnd 0 == ⟨2018, 12, 30⟩
#guard oppositionDeadline 1 == ⟨2023, 9, 30⟩
#guard objectionPeriodEnd ⟨2026, 2, 9⟩ false == ⟨2026, 4, 9⟩
#guard objectionPeriodEnd ⟨2026, 2, 9⟩ true == ⟨2026, 6, 9⟩

end EuLaw.Health.DrugPrecursorsTrade.Tests
