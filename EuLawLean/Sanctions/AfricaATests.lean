import EuLawLean.Sanctions.AfricaA

/-!
# Tests: sanctions regimes for Somalia, Zimbabwe, the DR Congo, Guinea, the CAR and Sudan

Realistic but fictional cases (no listed person is named). Dates are in late 2026, when the
texts described in `AfricaA.lean` apply. Working days are counted without public holidays
(`hol := []`) unless stated; weekends are never working days.
-/

namespace EuLaw.Sanctions.AfricaA.Tests

open EuLaw.Time EuLaw.Sanctions.AfricaA
open EuLaw.Sanctions.Reg269 (Listing deemedGranted circumvents Connection applies)

/-! ## Calendar anchors -/

-- Monday 2 November 2026; Friday 4 December 2026.
#guard Date.weekday ⟨2026, 11, 2⟩ = .monday
#guard Date.weekday ⟨2026, 12, 4⟩ = .friday

/-! ## Somalia, Reg 356/2010: committee no-objection within three working days -/

/-- A bank asks to pay the rent of a listed person; the Member State notifies the Sanctions
    Committee on Monday 2 November 2026. -/
def rentRequest (authOn : Date) : Request :=
  { ground := .basicNeeds, listedOn := ⟨2018, 3, 1⟩, authorised := true,
    authorisedOn := some authOn, committeeNotifiedOn := some ⟨2026, 11, 2⟩ }

-- The three working days end on Thursday 5 November: an authorisation that day is too early.
#guard workingDaysEnd [] ⟨2026, 11, 2⟩ 3 = Date.toDays ⟨2026, 11, 5⟩
#guard permitted [] Somalia356.rules (rentRequest ⟨2026, 11, 5⟩) = false
#guard permitted [] Somalia356.rules (rentRequest ⟨2026, 11, 6⟩) = true
-- An objection bars it whenever granted.
#guard permitted [] Somalia356.rules
  { rentRequest ⟨2026, 11, 20⟩ with committeeObjected := true } = false
-- The same request under the Sudan (Darfur) regime: two working days, so Thursday is fine.
#guard permitted [] Sudan747.rules (rentRequest ⟨2026, 11, 5⟩) = true
-- Under Guinea's autonomous regime, no committee step at all.
#guard permitted [] Guinea1284.rules
  { rentRequest ⟨2026, 11, 2⟩ with committeeNotifiedOn := none } = true

-- Art. 8 Reg 356/2010: financing related to military activities for a listed person.
#guard Somalia356.art8Prohibited true .financing = true
#guard Somalia356.art8Prohibited false .financing = false
#guard Somalia356.art8Prohibited true .investmentServices = true

/-! ## Central African Republic, Reg 224/2014: prior-contract payment, ten working days -/

/-- A listed trading company must pay an EU supplier under a contract of 2019; the Member
    State notifies the committee on Tuesday 1 December 2026. -/
def supplierPayment (authOn : Date) : Request :=
  { ground := .priorContract, listedOn := ⟨2021, 6, 10⟩, authorised := true,
    authorisedOn := some authOn, committeeNotifiedOn := some ⟨2026, 12, 1⟩,
    contractOn := some ⟨2019, 9, 1⟩ }

#guard workingDaysEnd [] ⟨2026, 12, 1⟩ 10 = Date.toDays ⟨2026, 12, 15⟩
#guard permitted [] CAR224.rules (supplierPayment ⟨2026, 12, 14⟩) = false
#guard permitted [] CAR224.rules (supplierPayment ⟨2026, 12, 15⟩) = true
-- With a public holiday on 8 December, the period ends one working day later.
#guard permitted [⟨2026, 12, 8⟩] CAR224.rules (supplierPayment ⟨2026, 12, 15⟩) = false
#guard permitted [⟨2026, 12, 8⟩] CAR224.rules (supplierPayment ⟨2026, 12, 16⟩) = true
-- A contract concluded after the listing never qualifies.
#guard permitted [] CAR224.rules
  { supplierPayment ⟨2026, 12, 15⟩ with contractOn := some ⟨2022, 1, 1⟩ } = false
-- Sudan 2023/2147 Art. 6: same payment, no committee notice needed.
#guard permitted [] Sudan2147.rules
  { supplierPayment ⟨2026, 12, 2⟩ with committeeNotifiedOn := none } = true
-- Guinea: no such derogation.
#guard permitted [] Guinea1284.rules (supplierPayment ⟨2026, 12, 15⟩) = false

-- Art. 2: arms to an armed group are banned, to the national army they are not.
#guard CAR224.armsProhibited true .sale = true
#guard CAR224.armsProhibited false .sale = false

/-! ## DR Congo, Reg 1183/2005: two annexes, two sets of rules -/

/-- Extraordinary expenses (emergency surgery abroad) of a listed person. -/
def surgery (d : Designator) : Request :=
  { ground := .extraordinary, designator := d, listedOn := ⟨2023, 12, 11⟩, authorised := true,
    authorisedOn := some ⟨2026, 11, 30⟩, msNotifiedOn := some ⟨2026, 11, 16⟩ }

-- Annex Ia (Council listing): two weeks' notice to the other Member States suffices.
#guard permitted [] DRC1183.rules (surgery .council) = true
-- Thirteen days are not enough.
#guard permitted [] DRC1183.rules
  { surgery .council with msNotifiedOn := some ⟨2026, 11, 17⟩ } = false
-- Annex I (UN listing): the Sanctions Committee must approve.
#guard permitted [] DRC1183.rules (surgery .un) = false
#guard permitted [] DRC1183.rules
  { surgery .un with committeeNotifiedOn := some ⟨2026, 11, 10⟩, committeeApproved := true }
  = true

-- Art. 4: an arbitral award of 2004 for a UN-listed person (before 18 April 2005).
#guard permitted [] DRC1183.rules
  { ground := .priorDecision, listedOn := ⟨2007, 3, 29⟩, authorised := true,
    decision := some ⟨.arbitral, ⟨2004, 6, 1⟩⟩, committeeNotifiedOn := some ⟨2026, 11, 2⟩ }
  = true
-- A 2006 judgment does not qualify, although it precedes the 2007 listing.
#guard permitted [] DRC1183.rules
  { ground := .priorDecision, listedOn := ⟨2007, 3, 29⟩, authorised := true,
    decision := some ⟨.judicialUnion, ⟨2006, 1, 10⟩⟩, committeeNotifiedOn := some ⟨2026, 11, 2⟩ }
  = false

-- Art. 2(3): an OCHA-cluster NGO delivering food is exempt, without authorisation.
#guard permitted [] DRC1183.rules
  { ground := .humanitarianActor, listedOn := ⟨2023, 12, 11⟩, actor := some .appealNgo } = true

-- Art. 1a and 1b (as replaced by Reg 2026/2374): rifles for a militia, authorised for MONUSCO
-- before the delivery, or sold with prior committee approval.
#guard DRC1183.armsLawful true .sale none none ⟨2026, 11, 20⟩ false = false
#guard DRC1183.armsLawful true .sale (some .monusco) (some ⟨2026, 11, 2⟩) ⟨2026, 11, 20⟩ false
  = true
#guard DRC1183.armsLawful true .sale (some .committeeApproved) (some ⟨2026, 11, 2⟩)
  ⟨2026, 11, 20⟩ false = false
-- Art. 1b(2): no authorisation after the event.
#guard DRC1183.armsLawful true .sale (some .monusco) (some ⟨2026, 11, 21⟩) ⟨2026, 11, 20⟩ false
  = false

-- Decision 2010/788/CFSP Art. 9(2): an Annex Ia listing lapses after 12 December 2026 unless
-- renewed.
def annexIaEntry : Listing := { listedOn := ⟨2016, 12, 12⟩ }
#guard annexIaEntry.activeOn ⟨2026, 12, 11⟩ DRC1183.autonomousEnd = true
#guard annexIaEntry.activeOn ⟨2026, 12, 13⟩ DRC1183.autonomousEnd = false

/-! ## Guinea, Reg 1284/2009 -/

-- Art. 8a(3): a humanitarian request received on Friday 4 December 2026; the five working
-- days end on Friday 11 December.
#guard deemedGranted [] ⟨2026, 12, 4⟩ (some ⟨2026, 12, 11⟩) = false
#guard deemedGranted [] ⟨2026, 12, 4⟩ (some ⟨2026, 12, 14⟩) = true
#guard deemedGranted [] ⟨2026, 12, 4⟩ none = true

-- Art. 9: a 2024 Union judgment against a person listed in 2010 cannot be relied on.
#guard permitted [] Guinea1284.rules
  { ground := .priorDecision, listedOn := ⟨2010, 1, 5⟩, authorised := true,
    decision := some ⟨.judicialUnion, ⟨2024, 5, 1⟩⟩ } = false
-- Under Sudan 2023/2147 Art. 5, it could.
#guard permitted [] Sudan2147.rules
  { ground := .priorDecision, listedOn := ⟨2024, 6, 24⟩, authorised := true,
    decision := some ⟨.judicialUnion, ⟨2025, 5, 1⟩⟩ } = true

-- Art. 8a(1)(e): a holder of the Humanitarian Partnership Certificate is exempt in Guinea, not
-- under the UN-type list of the DRC regime.
#guard permitted [] Guinea1284.rules
  { ground := .humanitarianActor, listedOn := ⟨2010, 1, 5⟩, actor := some .certifiedPartner }
  = true
#guard permitted [] DRC1183.rules
  { ground := .humanitarianActor, listedOn := ⟨2010, 1, 5⟩, actor := some .certifiedPartner }
  = false

#guard Guinea1284.entries = 3
#guard decide (Guinea1284.previousApplicationEnd < Guinea1284.applicationEnd)

/-! ## Sudan, Reg 2023/2147 -/

-- Art. 1a: gold bars exported from Port Sudan on 16 July 2026 are caught, those exported on
-- 15 July are not, nor gold for an embassy's official purposes.
#guard Sudan2147.goldProhibited true ⟨2026, 7, 16⟩ false = true
#guard Sudan2147.goldProhibited true ⟨2026, 7, 15⟩ false = false
#guard Sudan2147.goldProhibited true ⟨2026, 9, 1⟩ true = false

-- Art. 1b: sodium cyanide under a May 2026 contract, shipped in December 2026, is allowed; a
-- contract of 20 July 2026 is not covered by the wind-down; humanitarian use is.
#guard Sudan2147.miningExportProhibited .sodiumCyanide false (some ⟨2026, 5, 1⟩) ⟨2026, 12, 1⟩
  = false
#guard Sudan2147.miningExportProhibited .sodiumCyanide false (some ⟨2026, 7, 20⟩) ⟨2026, 12, 1⟩
  = true
#guard Sudan2147.miningExportProhibited .mercury true none ⟨2026, 12, 1⟩ = false

-- Art. 9(2): a person listed on Tuesday 21 April 2026 reports by Tuesday 2 June 2026.
#guard Sudan2147.listedReportDeadline [] ⟨2026, 4, 21⟩ = Date.toDays ⟨2026, 6, 2⟩
#guard Sudan2147.failureToReport [] ⟨2026, 4, 21⟩ (some ⟨2026, 6, 2⟩) ⟨2026, 12, 11⟩ = false
#guard Sudan2147.failureToReport [] ⟨2026, 4, 21⟩ none ⟨2026, 12, 11⟩ = true

-- Art. 3(1)(e): payment of an embassy's utility bills from a frozen account of a listed bank.
#guard permitted [] Sudan2147.rules
  { ground := .diplomatic, listedOn := ⟨2025, 7, 18⟩, authorised := true } = true
#guard permitted [] Sudan747.rules
  { ground := .diplomatic, listedOn := ⟨2025, 7, 18⟩, authorised := true } = false

-- Art. 9(1): the circumvention clause covers Art. 2 only.
#guard Sudan2147.circumventionCovers 2 = true
#guard Sudan2147.circumventionCovers 1 = false

/-! ## Sudan (Darfur), Reg 747/2014 -/

#guard Sudan747.armsLawful .financing none false = false
#guard Sudan747.armsLawful .financing (some .demining) true = true
#guard Sudan747.armsLawful .technicalAssistance (some .protectiveClothing) false = true
#guard Sudan747.armsLawful .sale none false = true

/-! ## Somalia, Reg 147/2003 -/

/-- Financing of a delivery of military helicopters (Annex V) to a Federal Member State;
    the GFRS notified the committee on Monday 2 November 2026. -/
def helicopters (item : Somalia147.ItemClass) (authOn : Date) : Somalia147.Transaction :=
  { activity := .financing, endUser := .federalMemberState, item := item, authorised := true,
    committeeNotifiedOn := some ⟨2026, 11, 2⟩, authorisedOn := some authOn }

-- Annex V: five working days in advance (period ends Monday 9 November).
#guard Somalia147.lawful [] (helicopters .annexV ⟨2026, 11, 9⟩) = true
#guard Somalia147.lawful [] (helicopters .annexV ⟨2026, 11, 6⟩) = false
-- Annex IV (heavy weapons): no objection within five working days, so not before 10 November.
#guard Somalia147.lawful [] (helicopters .annexIV ⟨2026, 11, 9⟩) = false
#guard Somalia147.lawful [] (helicopters .annexIV ⟨2026, 11, 10⟩) = true
-- The Somali National Army needs nothing (Art. 3(1)(a)); an unlicensed militia cannot be
-- authorised.
#guard Somalia147.lawful [] { helicopters .annexIV ⟨2026, 11, 3⟩ with endUser := .federalGovernment }
  = true
#guard Somalia147.lawful [] { helicopters .annexIV ⟨2026, 11, 30⟩ with endUser := .other } = false

-- Art. 3b: charcoal exported in January 2012 may be bought, but not imported into the Union.
def oldCharcoal : Somalia147.Charcoal :=
  { originSomalia := true, exportedFromSomalia := true, exportedOn := some ⟨2012, 1, 15⟩ }
#guard Somalia147.charcoalProhibited .purchase oldCharcoal = false
#guard Somalia147.charcoalProhibited .importIntoUnion oldCharcoal = true
#guard Somalia147.charcoalProhibited .transport
  { oldCharcoal with exportedOn := some ⟨2025, 3, 1⟩ } = true

-- Art. 3c(3): a shipment of detonators on Monday 30 November 2026 is reported by
-- Monday 21 December 2026 (15 working days).
#guard Somalia147.iedReportDeadline [] ⟨2026, 11, 30⟩ = Date.toDays ⟨2026, 12, 21⟩

-- Art. 8: a Dubai company doing business in the Union is outside its scope.
#guard Somalia147.scope { businessInUnion := true } = false

/-! ## Zimbabwe, Reg 314/2004 -/

/-- Detonators for a platinum mine (Annex I, point 4), authorised on 15 December 2026 for a
    delivery on 20 December; the other Member States were informed on 1 December. -/
def detonators (informed : Date) : Zimbabwe314.Transaction :=
  { item := .explosives, activity := .sale, ground := some .civilianMining,
    authorisedOn := some ⟨2026, 12, 15⟩, activityOn := ⟨2026, 12, 20⟩,
    msInformedOn := some informed }

#guard Zimbabwe314.lawful (detonators ⟨2026, 12, 1⟩) = true
#guard Zimbabwe314.lawful (detonators ⟨2026, 12, 2⟩) = false
-- Rifles (Common Military List) for the police: no ground fits.
def rifles (g : Zimbabwe314.Ground) : Zimbabwe314.Transaction :=
  { item := .cml, activity := .sale, ground := some g, authorisedOn := some ⟨2026, 12, 1⟩,
    activityOn := ⟨2026, 12, 2⟩ }
#guard Zimbabwe314.lawful (rifles .civilianMining) = false
-- The same equipment for a UN crisis-management operation, authorised before shipment.
#guard Zimbabwe314.lawful (rifles .crisisManagement) = true
#guard Zimbabwe314.hasAssetFreeze = false

/-! ## No-claims clauses and liability -/

-- A listed company claiming under a bank guarantee (CAR): fails.
#guard claimSatisfiable CAR224.noClaims true true = false
-- An unlisted claimant who cannot prove the claim is not prohibited: fails.
#guard claimSatisfiable Sudan2147.noClaims false false = false
-- Guinea has no no-claims clause.
#guard claimSatisfiable Guinea1284.noClaims true false = true

-- Circumvention with dolus eventualis (DRC Art. 7b as replaced).
#guard DRC1183.circumvention { objectOrEffect := true, acceptsPossibility := true } = true

end EuLaw.Sanctions.AfricaA.Tests
