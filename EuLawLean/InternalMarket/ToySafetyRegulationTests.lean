import EuLawLean.InternalMarket.ToySafetyRegulation

/-!
# Regulation (EU) 2025/2509 (toy safety): tests

Realistic cases run through `EuLaw.InternalMarket.ToySafetyRegulation`: what applies on
24 December 2026, the notification of a conformity assessment body, the ECHA and delegated act
periods, scope, economic operators, chemicals, nitrosamines and fragrances, warnings, the
digital product passport and customs release, and the transition from Directive 2009/48/EC.
-/

namespace EuLaw.InternalMarket.ToySafetyRegulationTests

open EuLaw.Time EuLaw.InternalMarket.ToySafetyRegulation

/-! ## Staged application (Art. 59) -/

-- Art. 59: on 24 December 2026 the notified body rules (Art. 36) and penalties (Art. 55)
-- apply; the importer duties (Art. 9) and the passport (Art. 19) do not.
#guard articleApplies 36 today
#guard articleApplies 55 today
#guard !articleApplies 9 today
#guard !articleApplies 19 today
#guard !articleApplies 45 today
-- Art. 59: on 31 December 2025 nothing applied yet; on 1 August 2030 Art. 19 applies.
#guard !articleApplies 36 ⟨2025, 12, 31⟩
#guard articleApplies 19 ⟨2030, 8, 1⟩
#guard !articleApplies 19 ⟨2030, 7, 31⟩
-- Art. 59: 24 of the 59 articles apply on 24 December 2026.
#guard (applicableArticles today).length == 24
-- Arts. 56, 57(1): a doll placed on 24 December 2026 follows the Directive; one placed on
-- 1 August 2030 follows the Regulation; the first may still be sold in 2032.
#guard ToySafety.acceptedRegimes today == [.dir2009_48]
#guard ToySafety.acceptedRegimes ⟨2030, 8, 1⟩ == [.reg2025_2509]
#guard ToySafety.acceptedRegimes ⟨2030, 7, 31⟩ == [.dir2009_48]

/-! ## Notification, delegated acts and ECHA (Arts. 36, 49 to 52) -/

-- Art. 36(4): a test laboratory notified on 10 November 2026, no objection: it may act from
-- 11 January 2027 (10 January 2027 is a Sunday, so the two months end on Monday 11 January).
#guard notificationObjectionEnd [] ⟨2026, 11, 10⟩ == ⟨2027, 1, 11⟩
#guard !mayActAsNotifiedBody [] ⟨2026, 11, 10⟩ none ⟨2027, 1, 11⟩
#guard mayActAsNotifiedBody [] ⟨2026, 11, 10⟩ none ⟨2027, 1, 12⟩
-- Art. 36(4): an objection by a Member State on 20 December 2026 blocks the body.
#guard !mayActAsNotifiedBody [] ⟨2026, 11, 10⟩ (some ⟨2026, 12, 20⟩) ⟨2027, 2, 1⟩
-- Art. 50(6): a delegated act on the passport notified on 15 March 2027; without extension the
-- objection period ends on 15 June 2027, with extension on 15 September 2027.
#guard delegatedObjectionEnd [] ⟨2027, 3, 15⟩ false == ⟨2027, 6, 15⟩
#guard delegatedObjectionEnd [] ⟨2027, 3, 15⟩ true == ⟨2027, 9, 15⟩
#guard !delegatedActMayEnterIntoForce [] ⟨2027, 3, 15⟩ false none false ⟨2027, 6, 15⟩
#guard delegatedActMayEnterIntoForce [] ⟨2027, 3, 15⟩ false none false ⟨2027, 6, 16⟩
#guard delegatedActMayEnterIntoForce [] ⟨2027, 3, 15⟩ false none true ⟨2027, 4, 1⟩
-- Art. 49(1): a delegated act in force on 1 July 2027 applies from 1 January 2029 at the
-- earliest, unless an earlier date is duly justified.
#guard earliestActApplication ⟨2027, 7, 1⟩ false ⟨2027, 9, 1⟩ == ⟨2029, 1, 1⟩
#guard earliestActApplication ⟨2027, 7, 1⟩ true ⟨2027, 9, 1⟩ == ⟨2027, 9, 1⟩
-- Art. 51(3): ECHA is in time on 1 February 2027, late on 2 February 2027.
#guard echaFormatInTime ⟨2027, 2, 1⟩
#guard !echaFormatInTime ⟨2027, 2, 2⟩
-- Art. 52(3), (4): request for an exemption received on 3 May 2027: opinion by 3 May 2028,
-- or 3 November 2028 with the maximum extension (an extension of 9 months counts as 6).
#guard echaOpinionDeadline [] ⟨2027, 5, 3⟩ 0 == ⟨2028, 5, 3⟩
#guard echaOpinionDeadline [] ⟨2027, 5, 3⟩ 9 == ⟨2028, 11, 3⟩
-- Art. 52(8): a 21-day consultation on a draft opinion is too short; 28 days suffice.
#guard !commentPeriodOk 21
#guard commentPeriodOk 28
-- Art. 50(2): second delegation period ends on 1 January 2036.
#guard delegationEnd 1 == ⟨2036, 1, 1⟩
-- Art. 58(1): second evaluation due by 1 November 2038.
#guard evaluationDue 1 == ⟨2038, 11, 1⟩

/-! ## Scope (Art. 2, Annex I) -/

-- Annex I Part I: a toy catapult is now a toy covered by the Regulation.
#guard scope { annexIPartI := some .slingOrCatapult } == .covered
-- Annex I Part I: playground equipment for public use remains excluded.
#guard scope { annexIPartI := some .publicPlaygroundEquipment } == .excludedToy
-- Annex I Part II point 20: a paint ball marker is not a toy.
#guard scope { annexII := some .paintBall } == .notAToy
-- Annex I Part II point 4: thresholds carried over: 435 mm toy bicycle, 436 mm not.
#guard scope { annexII := some (.asInDirective (.bicycle 435)) } == .covered
#guard scope { annexII := some (.asInDirective (.bicycle 436)) } == .notAToy
-- Art. 2(1): a product for adults is outside scope.
#guard scope { forPlayUnder14 := false } == .notAToy

/-! ## Economic operators (Arts. 7 to 13) -/

-- Art. 12: a fulfilment service provider relabelling toys under its own brand becomes the
-- manufacturer; a parent repainting a toy for their child does not.
#guard effectiveRole (.operator .fulfilmentServiceProvider) true false == some .manufacturer
#guard effectiveRole .consumer false true == none
-- Art. 12(2): a firmware update planned by the manufacturer is not substantial; an
-- unplanned modification creating a new hazard is.
#guard !substantialModification true true false
#guard substantialModification false true false
#guard !substantialModification false false false
-- Arts. 7(3), 19(2)(g): a toy placed on 1 September 2030: passport kept until 1 September
-- 2040 inclusive.
#guard mustKeep .manufacturer .digitalProductPassport ⟨2030, 9, 1⟩ ⟨2040, 9, 1⟩
#guard !mustKeep .manufacturer .digitalProductPassport ⟨2030, 9, 1⟩ ⟨2040, 9, 2⟩
-- Art. 9(8): the importer keeps the unique product identifier, not the documentation.
#guard mustKeep .importer .uniqueProductIdentifier ⟨2030, 9, 1⟩ ⟨2035, 1, 1⟩
#guard !mustKeep .importer .technicalDocumentation ⟨2030, 9, 1⟩ ⟨2035, 1, 1⟩
-- Art. 13(2): a distributor supplied on 2 March 2031 must identify its supplier until
-- 2 March 2041.
#guard identificationEnd .distributor ⟨2030, 9, 1⟩ ⟨2031, 3, 2⟩ == ⟨2041, 3, 2⟩
-- Art. 7(14): complaint data entered on 5 October 2030 may be kept until 5 October 2035 if
-- still needed, never after.
#guard mayKeepPersonalData ⟨2030, 10, 5⟩ ⟨2035, 10, 5⟩ true
#guard !mayKeepPersonalData ⟨2030, 10, 5⟩ ⟨2035, 10, 6⟩ true
#guard !mayKeepPersonalData ⟨2030, 10, 5⟩ ⟨2031, 1, 1⟩ false
-- Art. 9(2)(e): an importer whose manufacturer did not upload to the registry may not place.
#guard !({ registryUpload := false } : ImporterChecks).mayPlace
#guard ({} : ImporterChecks).mayPlace
-- Art. 10(2)(d): direct import from a manufacturer without communication channels.
#guard !({ manufacturerComplied := false } : DistributorChecks).mayMakeAvailable
-- Art. 11(4): warehouse told by the authority that the toy is non-compliant.
#guard !fulfilmentMaySupport true
-- Art. 9(7): an importer of a toy presenting a risk informs the manufacturer, consumers and
-- authorities and takes corrective measures.
#guard requiredActions .importer true true ==
  [.takeCorrectiveMeasures, .informSupplier, .informConsumers, .informAuthorities]
-- Art. 10(5): a distributor with a non-compliant but not dangerous toy ensures correction.
#guard requiredActions .distributor true false == [.ensureCorrectiveMeasures]
-- Art. 14(4): a toy meeting Annex II but posing a risk is a dangerous product.
#guard dangerousProduct true true
#guard !dangerousProduct true false

/-! ## Chemicals and particular safety requirements (Annex II) -/

-- Part III point 4: a plastic toy with a substance classified Carc. 2 is prohibited, unless it
-- is in the battery (point 9(b)).
#guard !Constituent.ok { classes := [.cmr .carc .c2] }
#guard Constituent.ok { classes := [.cmr .carc .c2], inBattery := true }
-- Point 4(e): a skin sensitiser 1B is allowed, 1A is not.
#guard Constituent.ok { classes := [.skinSens false] }
#guard !Constituent.ok { classes := [.skinSens true] }
-- Point 6: bisphenol S-type compound of Part D in a toy.
#guard !Constituent.ok { partDBisphenol := true }
-- Point 7: unavoidable impurity of a bisphenol with the toy still safe.
#guard Constituent.ok { partDBisphenol := true, nonIntendedUnavoidable := true }
-- Point 11: a PFAS restricted under REACH is governed by that restriction, not point 5.
#guard Constituent.ok { pfas := true, pfasRestrictedElsewhere := true }
-- Part C: cobalt in a neodymium magnet that cannot be swallowed; not if it can.
#guard PartCUse.permitted (.cobaltMagnet false)
#guard !PartCUse.permitted (.cobaltMagnet true)
-- Point 10: ECHA found it safe but alternatives exist: no exemption.
#guard !point10Met true false true
-- Point 13: a garden playhouse treated with an approved wood preservative; an indoor plush
-- with an antibacterial treatment.
#guard biocidesOk false true true true
#guard !biocidesOk false true false true
-- Part A point 1: a dry crayon releasing 1,5 mg/kg lead (limit 2,0) complies; 2,5 does not.
#guard migrationOk .dry false [(.lead, 1500)]
#guard !migrationOk .dry false [(.lead, 2500)]
-- Part A point 2(e): slime releasing 0,025 mg/kg nitrosamines (limit 0,02).
#guard !nitrosaminesOk (nitrosamineCategories false false false false true) 25 0
#guard nitrosaminesOk (nitrosamineCategories false false false false true) 20 0
-- Part A point 2: a balloon for babies must meet both (b) and (d).
#guard nitrosamineCategories true false false true false == [.under36Other, .balloon]
-- Part A point 3: a polymeric toy releasing 0,5 mg/l styrene (limit 0,77) complies; a
-- wooden toy emitting 0,07 mg/m3 formaldehyde (limit 0,062) does not.
#guard partA3Ok [⟨.styrene, .polymeric, .migrationMgL, 500⟩]
#guard !partA3Ok [⟨.formaldehyde, .wood, .emissionMgM3, 70⟩]
-- Part A point 3: bisphenol A at 0,01 mg/l in a toy for 8-year-olds fails (all toys).
#guard !({ partA3Measures := [⟨.bisphenolA, .any, .migrationMgL, 10⟩] } : Toy).complies
-- Part A point 4: entry 59 (butylphenyl methylpropional) as an 8 mg/kg trace is allowed;
-- 12 mg/kg is not.
#guard fragranceOk false false none ⟨.prohibited 59, 8000, true, false⟩
#guard !fragranceOk false false none ⟨.prohibited 59, 12000, true, false⟩
-- Part B point 1: linalool (entry 8) at 40 mg/kg in a toy for 6-year-olds must be named.
#guard !fragranceOk false false none ⟨.toBeLabelled 8, 40000, false, false⟩
#guard fragranceOk false false none ⟨.toBeLabelled 8, 40000, false, true⟩
-- Part B point 2: a perfume-making kit for 8-year-olds may use coumarin (entry 48).
#guard fragranceOk false false (some {}) ⟨.prohibited 48, 500000, false, false⟩
-- Part B point 2: not in a kit intended for children under 36 months.
#guard !fragranceOk true true (some {}) ⟨.prohibited 48, 500000, false, false⟩
-- Annex II Part I point 4(h): a toy embedded in a chocolate egg that must be eaten first.
#guard !({ firmlyAttachedToFood := true } : Toy).complies
-- Annex II Part IV point 10: button cell reachable without a tool in a toy for 5-year-olds.
#guard !({ smallBatteryWithoutTool := true } : Toy).complies
-- Annex II Part IV point 1: a 24 V ride-on complies, 36 V does not.
#guard ({ voltage := 24 } : Toy).complies
#guard !({ voltage := 36 } : Toy).complies

/-! ## Warnings (Art. 6, Annex III) -/

-- Annex III point 1: on a 60 cm2 blister, 1,0 mm characters suffice; on a 200 cm2 box not.
#guard warningsPresentedOk 60 100 1000 true
#guard !warningsPresentedOk 200 100 1000 true
-- Art. 6(3): warnings hidden on an online listing until checkout.
#guard !warningsPresentedOk 200 150 1000 false
-- Annex III point 8: wording unchanged from the Directive.
#guard warningText .toyInFood == "Toy inside. Adult supervision recommended"
-- Art. 6(1): "for ages 3 to 8" states a minimum age.
#guard userLimitationsOk { minAge := some 3, maxAge := some 8 }

/-! ## Conformity, passport and customs (Arts. 18 to 27) -/

-- Art. 26(3)(d): a manufacturer wanting third-party verification uses EU-type examination.
#guard procedure { thirdPartyNeeded := true } == .moduleBC
#guard procedure {} == .moduleA
-- Art. 16(2): standardisation request accepted but standard delivered late, none published.
#guard commonSpecsAllowed false true true false
#guard !commonSpecsAllowed true true false false
-- Art. 15: presumption from a common specification alone.
#guard presumedConforming false false true
-- Art. 25(2)(a): an assessment ignoring radioactivity is incomplete.
#guard !safetyAssessmentOk [.chemical, .physical, .mechanical, .electrical, .flammability,
  .hygiene] true true
-- Art. 18(1): a marble too small for the marking: CE on the packaging, which is fine.
#guard ceMarkingOk true false true [.packaging]
#guard !ceMarkingOk false false true [.packaging]
-- Art. 19(12)(b): request for a digital copy on Friday 6 September 2030: due Friday 13.
#guard digitalCopyDeadline [] ⟨2030, 9, 6⟩ == ⟨2030, 9, 13⟩
-- Annex VI: a passport missing the communication channel is not complete.
#guard !passportOk [.uniqueProductIdentifier] (requiredData false false false false) true false
#guard passportOk (requiredData false false false false) (requiredData false false false false)
  true false
-- Art. 20(4): a passport behind a login wall.
#guard !passportOk (requiredData false false false false) (requiredData false false false false)
  true true
-- Art. 23(3): container of toys with a matching identifier and code is released; one with no
-- identifier is not.
#guard mayRelease (some 4711) (some 4711) true
#guard !mayRelease none (some 4711) true
#guard !mayRelease (some 4711) (some 4711) false
-- Art. 23(4): interconnection operational in 2029: verification from 1 August 2030; in 2031:
-- from then.
#guard verificationStart ⟨2029, 5, 1⟩ == ⟨2030, 8, 1⟩
#guard verificationStart ⟨2031, 3, 1⟩ == ⟨2031, 3, 1⟩

/-! ## Market surveillance (Arts. 45 to 48, 57) -/

-- Art. 45(7): provisional measure notified on 2 September 2030, no objection.
#guard outcome [] ⟨2030, 9, 2⟩ none false none == .deemedJustified
-- Art. 46(3): justified measure caused by a flaw in a common specification.
#guard consequences .justified .commonSpecShortcoming ==
  [.allMemberStatesRestrict, .standardsCommittee]
-- Art. 47: missing data carrier, then persisting.
#guard formalStep .dataCarrierMissing false == .requireEnd
#guard formalStep .dataCarrierMissing true == .restrictOrProhibit
-- Art. 48(1): divergent national approaches but another procedure available.
#guard !commissionMayAct true true false
-- Art. 57(2): a 2029 toy investigated in 2031 is handled under Chapter VIII.
#guard ToySafety.safeguardRules ⟨2031, 1, 1⟩ == .regulationChapterVIII

end EuLaw.InternalMarket.ToySafetyRegulationTests
