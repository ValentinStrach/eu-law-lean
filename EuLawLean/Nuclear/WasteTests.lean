import EuLawLean.Nuclear.Waste

/-!
# Spent fuel and radioactive waste: tests

Worked cases for `Waste.lean` (Directives 2011/70/Euratom and 2006/117/Euratom). Dates checked
against the calendar; figures against the OJ texts retrieved from CELLAR on 11 December 2026.
-/

namespace EuLaw.Nuclear.WasteTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions EuLaw.Nuclear.Waste

/-! ## Directive 2011/70 -/

section Framework
open Framework

-- Art. 16: published 2 August 2011, in force 22 August 2011 (as recorded in CELLAR).
#guard entryIntoForce == ⟨2011, 8, 22⟩

-- Art. 14(1): reports in 2015, 2018, 2021, 2024; the next one after 11 December 2026 is due on
-- 23 August 2027.
#guard (List.range 5).map reportDue ==
  [⟨2015, 8, 23⟩, ⟨2018, 8, 23⟩, ⟨2021, 8, 23⟩, ⟨2024, 8, 23⟩, ⟨2027, 8, 23⟩]
#guard nextReport ⟨2026, 12, 11⟩ == some ⟨2027, 8, 23⟩

-- Art. 2: civilian spent fuel is covered, authorised releases and military waste are not.
#guard inScope .civilian false false
#guard !inScope .civilian false true
#guard !inScope .military false false

-- Art. 2(3)(c): Krško shipments between Croatia and Slovenia escape Art. 4(4).
#guard (Exception.krsko .croatia .slovenia).valid

/-- An agreement in force with a third country meeting every Art. 4(4) condition. -/
def fullAgreement : DisposalAbroad := ⟨true, true, true, true, true, true, true⟩

-- Disposal at home is always allowed; abroad, only under an agreement in force.
#guard disposalLawful .germany (.ms .germany) none ⟨false, false, false, false, false, false, false⟩
#guard disposalLawful .netherlands (.third 1) none fullAgreement
#guard !disposalLawful .netherlands (.third 1) none { fullAgreement with commissionInformed := false }
-- Between Member States, the agreement suffices (conditions (a) to (c) concern third countries).
#guard disposalLawful .netherlands (.ms .denmark) none
  { fullAgreement with equivalentProgrammes := false }
-- Art. 2(3)(a): repatriation of a disused sealed source needs no agreement.
#guard disposalLawful .belgium (.third 840) (some .disusedSourceRepatriation)
  ⟨false, false, false, false, false, false, false⟩

-- Art. 12(1): a programme with items (a) to (j) is complete when there are no agreements.
#guard programmeComplete false (requiredProgrammeItems false)
#guard !programmeComplete false ((requiredProgrammeItems false).erase .costAssessment)
#guard frameworkComplete frameworkItems
#guard !frameworkComplete (frameworkItems.erase .financingScheme)

-- Art. 6(2): a regulator that also promotes nuclear energy is not independent.
#guard !(Regulator.mk true false false).independent
#guard (Regulator.mk false false false).independent

-- Art. 9 (reading): contributions of 100 then 50 against costs of 80 then 60 are adequate;
-- front-loaded costs of 120 are not.
#guard adequate [(100, 80), (50, 60)]
#guard !adequate [(100, 120), (50, 0)]

-- Art. 13: notification on 1 March 2027; Commission reaction by Wednesday 1 September 2027.
#guard Date.ofDays (commissionReactionDeadline [] ⟨2027, 3, 1⟩) == ⟨2027, 9, 1⟩

-- Art. 14(3): peer reviews in May 2018 and June 2023 keep a Member State compliant on
-- 11 December 2026; with no review since 2013 the ten years ran out on 23 August 2023.
#guard reviewsOk reviewStart [⟨2018, 5, 14⟩, ⟨2023, 6, 5⟩] ⟨2026, 12, 11⟩
#guard !reviewsOk reviewStart [] ⟨2026, 12, 11⟩
#guard reviewsOk reviewStart [] ⟨2023, 8, 23⟩
#guard !reviewsOk reviewStart [] ⟨2023, 8, 24⟩

-- Art. 15(2): Denmark is bound by the spent-fuel rules only if it develops a fuel activity.
#guard !spentFuelRulesApply .denmark false
#guard spentFuelRulesApply .denmark true
#guard spentFuelOptOut.length == 7

end Framework

/-! ## Directive 2006/117 -/

section Transboundary
open Transboundary

-- Art. 25: published 5 December 2006, in force 25 December 2006.
#guard entryIntoForce == ⟨2006, 12, 25⟩

-- Art. 20(1): reports 2011, 2014, 2017, 2020, 2023; the sixth is due on 25 December 2026.
#guard nextReport ⟨2026, 12, 11⟩ == some ⟨2026, 12, 25⟩
#guard nextReport ⟨2026, 12, 26⟩ == some ⟨2029, 12, 25⟩

-- Art. 24(1): an application submitted on 24 December 2008 stays under Directive 92/3.
#guard oldDirectiveApplies ⟨2008, 12, 24⟩
#guard !oldDirectiveApplies ⟨2008, 12, 25⟩

/-- A third country used in the examples: Switzerland (ISO numeric 756). -/
def switzerland : Country := .third 756
/-- The United Kingdom (826), a third country since 2020. -/
def uk : Country := .third 826
/-- The United States (840). -/
def usa : Country := .third 840

/-- Vitrified residues returned from France to Germany after reprocessing, transiting
    Belgium: 10^15 Bq, 10^12 Bq/kg, against Cs-137 type exemption values of 10^4 Bq and
    10^4 Bq/kg (inputs). -/
def residues : Shipment :=
  { material := .radioactiveWaste, origin := .ms .france, destination := .ms .germany,
    transit := [.ms .belgium], activity := 1000000000000000, concentration := 1000000000000,
    exemptActivity := 10000, exemptConcentration := 10000,
    disusedSourceReturn := false, recoveredForReuse := false, normNotFromPractices := false }

/-- Swiss waste returned from the United Kingdom to Switzerland through France: TT. -/
def swissReturn : Shipment :=
  { residues with origin := uk, destination := switzerland, transit := [.ms .france] }

/-- Spent research reactor fuel exported from Germany to the United States, via the
    Netherlands. -/
def researchFuel : Shipment :=
  { residues with material := .spentFuel, origin := .ms .germany, destination := usa,
                  transit := [.ms .netherlands] }

/-- Waste imported into Sweden from Switzerland, through Germany and Denmark. -/
def importSE : Shipment :=
  { residues with origin := switzerland, destination := .ms .sweden,
                  transit := [.ms .germany, .ms .denmark] }

#guard kind residues == some .MM && inScope residues
#guard kind swissReturn == some .TT && inScope swissReturn
#guard kind researchFuel == some .ME
#guard kind importSE == some .IM
-- A consignment below the activity exemption value is outside the Directive.
#guard !inScope { residues with activity := 10000 }
-- A disused source returned to its manufacturer is excluded (Art. 1(3)).
#guard !inScope { residues with disusedSourceReturn := true }
-- Third country to third country with no Member State on the way: outside.
#guard kind { swissReturn with transit := [] } == none

-- Arts. 13, 14: the authorising country.
#guard authorisingCountry swissReturn == some (.ms .france)
#guard authorisingCountry importSE == some (.ms .sweden)
#guard authorisingCountry researchFuel == some (.ms .germany)

-- Consentees: for the import, both transit Member States; for the TT case, nobody beyond
-- France (which authorises); for the export, the United States without tacit consent.
#guard (consentees importSE .IM).map (·.country) == [.ms .germany, .ms .denmark]
#guard consentees swissReturn .TT == []
#guard consentees researchFuel .ME == [⟨usa, false⟩, ⟨.ms .netherlands, false⟩]

-- Art. 8: application received Tuesday 1 December 2026; verification ends Monday
-- 21 December 2026; acknowledgement by Thursday 31 December 2026.
#guard Date.ofDays (verificationEnd [] ⟨2026, 12, 1⟩) == ⟨2026, 12, 21⟩
#guard Date.ofDays (ackDeadline [] ⟨2026, 12, 1⟩) == ⟨2026, 12, 31⟩
-- With 25 December 2026 and 1 January 2027 as holidays, the deadline is unchanged
-- (31 December is a working day).
#guard Date.ofDays (ackDeadline [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩] ⟨2026, 12, 1⟩) == ⟨2026, 12, 31⟩

-- Art. 9(1): acknowledgement on 15 January 2027; consent by Monday 15 March 2027, or with the
-- extension by Thursday 15 April 2027.
#guard Date.ofDays (consentDeadline [] ⟨2027, 1, 15⟩ false) == ⟨2027, 3, 15⟩
#guard Date.ofDays (consentDeadline [] ⟨2027, 1, 15⟩ true) == ⟨2027, 4, 15⟩

/-- No replies at all. -/
def silent : Country → Option (Reply × Date) := fun _ => none
/-- No extension requested. -/
def noExt : Country → Bool := fun _ => false

-- Art. 9(2): Germany and Belgium stay silent; on 16 March 2027 consent is deemed, not before.
#guard !mayAuthorise [] residues ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ silent noExt
#guard mayAuthorise [] residues ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ silent noExt
-- Belgium (transit) asks for the extra month: no deemed consent on 16 March.
#guard !mayAuthorise [] residues ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ silent
  (fun c => c == .ms .belgium)
-- Germany refuses on 1 March 2027: no authorisation.
#guard !mayAuthorise [] residues ⟨2027, 1, 15⟩ ⟨2027, 6, 1⟩
  (fun c => if c == .ms .germany then some (.refusal, ⟨2027, 3, 1⟩) else none) noExt
-- Export: silence of the United States never becomes consent; express replies allow it.
#guard !mayAuthorise [] researchFuel ⟨2027, 1, 15⟩ ⟨2028, 1, 15⟩ silent noExt
#guard mayAuthorise [] researchFuel ⟨2027, 1, 15⟩ ⟨2027, 6, 1⟩
  (fun _ => some (.consent, ⟨2027, 5, 2⟩)) noExt

-- Art. 9(3): grounds and conditions.
#guard groundAdmissible .destination .managementLaw
#guard !groundAdmissible .transit .other
#guard !conditionAdmissible 3 2

-- Art. 9(4): a transit State that consented cannot refuse the return of residues after
-- reprocessing.
#guard !mayRefuseReshipment true (.afterTreatment true)
#guard mayRefuseReshipment false (.afterTreatment true)

-- Art. 10(4): authorised 1 March 2027, valid at most until 1 March 2030.
#guard validityOk ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ none
#guard !validityOk ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ none
-- A transit consent limited to the end of 2028 caps the validity.
#guard !validityOk ⟨2027, 3, 1⟩ ⟨2029, 6, 30⟩ (some ⟨2028, 12, 31⟩)

-- Art. 11(1): residues received Friday 4 June 2027; acknowledgement by Saturday 19 June,
-- moved to Monday 21 June 2027.
#guard Date.ofDays (receiptAckDeadline [] ⟨2027, 6, 4⟩) == ⟨2027, 6, 21⟩

-- Art. 16: exports to McMurdo (77.85 S), to an ACP partner (not a return) or to a country
-- without capacity are banned; Art. 2 returns to an ACP partner are not.
#guard exportProhibited ⟨-7785, false, false, true⟩
#guard exportProhibited ⟨1000, true, false, true⟩
#guard !exportProhibited ⟨1000, true, true, true⟩
#guard exportProhibited ⟨4500, false, false, false⟩
-- Exactly 60 S is not "south of" 60 S.
#guard !exportProhibited ⟨-6000, false, false, true⟩

-- Waste for disposal to a capable third country with every Art. 4(4) condition met.
#guard exportForDisposalLawful .netherlands 578 ⟨5990, false, false, true⟩
  fullAgreement

-- Standard document: series A for waste, B for spent fuel.
#guard series .spentFuel == 'B'

end Transboundary

end EuLaw.Nuclear.WasteTests
