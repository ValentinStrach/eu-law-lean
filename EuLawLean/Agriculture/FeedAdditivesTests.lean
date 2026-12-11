import EuLawLean.Agriculture.FeedAdditives

/-!
# Tests for feed additives, Regulation (EC) No 1831/2003

Realistic cases for scope and definitions (Arts. 1 and 2), conditions for authorisation and the
antibiotic ban (Arts. 3, 5, 6, 11), the procedure and time limits (Arts. 7 to 10, 14, 19, 21a),
data protection (Art. 20) and labelling (Art. 16, Annexes III and IV). Fixture names are generic;
they describe no real product.
-/

namespace EuLaw.Agriculture.FeedAdditives.Tests

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Agriculture.FeedAdditives

/-! ## Dates (Arts. 11, 24 and 26) -/

-- Art. 26: published 18 October 2003, in force 7 November 2003, applicable 18 October 2004.
#guard entryIntoForce == ⟨2003, 11, 7⟩
#guard application == ⟨2004, 10, 18⟩
#guard decide (entryIntoForce < application)
-- Art. 24: 18 October 2004 is a Monday.
#guard penaltiesNotificationDeadline [] == (⟨2004, 10, 18⟩ : Date).toDays
-- Art. 11: the antibiotic phase-out precedes the coccidiostat report and target.
#guard decide (antibioticDeletion < coccidiostatReportBefore)
#guard decide (coccidiostatReportBefore < coccidiostatPhaseOutTarget)

/-! ## Scope and definitions (Arts. 1 and 2) -/

-- An antimicrobial derived from a micro-organism (an antibiotic, Art. 2(2)(j)).
def antibioticSubstance : Substance := ⟨true, false, false, false, false, true, true⟩
-- A synthetic antimicrobial: antimicrobial but not an antibiotic.
def syntheticAntimicrobial : Substance := ⟨true, false, false, false, false, true, false⟩
-- An enzyme preparation added to feed.
def enzymeSubstance : Substance := ⟨true, false, false, false, false, false, false⟩
-- The same antibiotic, also a veterinary medicinal product.
def vmpAntibiotic : Substance := ⟨true, false, false, false, true, true, true⟩
-- A processing aid.
def aid : Substance := ⟨true, false, false, true, false, false, false⟩
-- A premixture is not itself a feed additive (Art. 2(2)(a)).
def premix : Substance := ⟨true, false, true, false, false, false, false⟩

#guard antibioticSubstance.isAntibiotic
#guard !syntheticAntimicrobial.isAntibiotic
#guard !premix.isFeedAdditive

def coccOnly : Allocation := ⟨[.coccidiostats], []⟩
def zooOnly : Allocation := ⟨[.zootechnical], [.otherZootechnical]⟩
def coccAndZoo : Allocation := ⟨[.coccidiostats, .zootechnical], [.otherZootechnical]⟩
def digestEnzyme : Allocation := ⟨[.zootechnical], [.digestibilityEnhancers]⟩
def silageAlloc : Allocation := ⟨[.technological], [.silageAdditives]⟩
def techAndZoo : Allocation := ⟨[.technological, .zootechnical],
  [.silageAdditives, .digestibilityEnhancers]⟩

-- Art. 1(2)(b): a veterinary medicinal product is in scope only as a coccidiostat.
#guard inScope vmpAntibiotic coccOnly
#guard !inScope vmpAntibiotic zooOnly
-- Art. 1(2)(a): processing aids are outside the Regulation.
#guard !inScope aid silageAlloc

/-! ## Annex I and Art. 6 -/

#guard FunctionalGroup.all.length == 26
#guard (groupsOf .technological).length == 15
#guard (groupsOf .zootechnical).length == 5
#guard groupsOf .coccidiostats == []
#guard FunctionalGroup.physiologicalConditionStabilisers.category == .zootechnical
#guard FunctionalGroup.mycotoxinReduction.category == .technological
-- Art. 6(2): category (e) needs no group; other categories do; groups must match categories.
#guard coccOnly.valid
#guard digestEnzyme.valid
#guard !(Allocation.mk [.zootechnical] []).valid
#guard !(Allocation.mk [.sensory] [.vitamins]).valid
#guard !(Allocation.mk [] []).valid

/-! ## Conditions for authorisation and the antibiotic ban (Arts. 3, 5 and 11) -/

def coccApp : Application :=
  ⟨antibioticSubstance, coccOnly, true, false, false, false, [.coccidiostatic], false⟩
-- The same antibiotic proposed as a zootechnical growth promoter.
def growthPromoterApp : Application :=
  ⟨antibioticSubstance, zooOnly, true, false, false, false, [.performance], false⟩
-- The same antibiotic proposed both as a coccidiostat and as a zootechnical additive.
def mixedApp : Application :=
  ⟨antibioticSubstance, coccAndZoo, true, false, false, false, [.coccidiostatic, .performance], false⟩
def enzymeApp : Application :=
  ⟨enzymeSubstance, digestEnzyme, true, false, false, false, [.performance], false⟩
-- A synthetic antimicrobial is not caught by Art. 5(4).
def syntheticApp : Application :=
  ⟨syntheticAntimicrobial, zooOnly, true, false, false, false, [.performance], false⟩

-- Art. 5(4): the exemption depends on the allocation, not on the molecule.
#guard coccApp.authorisable
#guard !growthPromoterApp.authorisable
#guard !mixedApp.authorisable
#guard syntheticApp.authorisable
#guard enzymeApp.authorisable
-- No route helps a prohibited antibiotic (Arts. 9, 13(5), 14(3), 15).
#guard !grantable .renewal growthPromoterApp
#guard !grantable (.urgent true 12) growthPromoterApp
#guard !modificationGranted growthPromoterApp
-- Art. 6(1)(e) read with Art. 5(3)(g): a coccidiostat must show that effect.
#guard !({ coccApp with effects := [.performance] } : Application).authorisable
-- Art. 5(1): no effect, no authorisation; Art. 4(3): applicant established in the Union.
#guard !({ enzymeApp with effects := [] } : Application).authorisable
#guard !({ enzymeApp with applicantInEU := false } : Application).authorisable
-- Art. 15: at most five years, and only for animal welfare.
#guard grantable (.urgent true 60) enzymeApp
#guard !grantable (.urgent true 61) enzymeApp
#guard !grantable (.urgent false 12) enzymeApp
-- Art. 3(2): experiments, never with antibiotics (even anti-protozoal ones).
#guard experimentAllowed enzymeSubstance true true
#guard !experimentAllowed antibioticSubstance true true

-- Arts. 10 and 11(2): an antibiotic growth promoter registered as an existing product.
def oldPromoter : ExistingProduct := ⟨antibioticSubstance, zooOnly, true, true, true⟩
def oldCoccidiostat : ExistingProduct := ⟨antibioticSubstance, coccOnly, true, true, true⟩
#guard oldPromoter.mayBeMarketed ⟨2005, 12, 31⟩
#guard !oldPromoter.mayBeMarketed ⟨2006, 1, 1⟩
#guard oldCoccidiostat.mayBeMarketed ⟨2006, 1, 1⟩
-- Art. 10(5): not notified in time, withdrawal.
#guard !({ oldCoccidiostat with notifiedInTime := false } : ExistingProduct).mayBeMarketed ⟨2005, 1, 1⟩

-- Art. 3(3) and Art. 9(6): holder-specific authorisations.
#guard holderSpecific zooOnly false
#guard holderSpecific coccOnly false
#guard !holderSpecific silageAlloc false
#guard holderSpecific silageAlloc true
#guard !mayFirstPlace true .other
#guard mayFirstPlace true .writtenAuthority
#guard mayFirstPlace false .other

/-! ## Application, opinion and decision (Arts. 7 to 9) -/

-- Art. 7(3)(g): monitoring proposal for additives in neither category (a) nor (b), or GMOs.
#guard !monitoringRequired silageAlloc false
#guard monitoringRequired digestEnzyme false
#guard monitoringRequired silageAlloc true
-- Literal reading (see Assumptions): an additive in (a) and (d) needs no proposal under (g).
#guard !monitoringRequired techAndZoo false
#guard samplesRequired == 3
def fullDossier : List DossierItem :=
  [.nameAndAddress, .identification, .methods, .studies, .proposedConditions, .samplesStatement,
   .monitoringProposal, .summary]
#guard dossierComplete digestEnzyme false fullDossier
#guard !dossierComplete digestEnzyme true fullDossier
#guard dossierComplete silageAlloc false (fullDossier.erase .monitoringProposal)

-- Art. 7(2)(a): received Wednesday 4 March 2026, acknowledged by Thursday 19 March.
#guard acknowledgementDeadline [] ⟨2026, 3, 4⟩ == (⟨2026, 3, 19⟩ : Date).toDays
-- Received Saturday 31 January 2026: day 15 is Sunday 15 February, so Monday 16 February.
#guard acknowledgementDeadline [] ⟨2026, 1, 31⟩ == (⟨2026, 2, 16⟩ : Date).toDays
-- Art. 8(1): six months, to Friday 4 September 2026; 60 days of suspension push it to
-- Tuesday 3 November 2026.
#guard opinionDeadline [] ⟨2026, 3, 4⟩ 0 == (⟨2026, 9, 4⟩ : Date).toDays
#guard opinionDeadline [] ⟨2026, 3, 4⟩ 60 == (⟨2026, 11, 3⟩ : Date).toDays
-- Art. 9(1): three months from the opinion, to Friday 4 December 2026.
#guard draftDeadline [] ⟨2026, 9, 4⟩ 0 == (⟨2026, 12, 4⟩ : Date).toDays
#guard draftTimely [] ⟨2026, 9, 4⟩ false 0 ⟨2026, 12, 4⟩
#guard !draftTimely [] ⟨2026, 9, 4⟩ false 30 ⟨2027, 1, 4⟩
#guard draftTimely [] ⟨2026, 9, 4⟩ true 31 ⟨2027, 1, 4⟩
-- Art. 8(4)(e): no MRL proposal where not necessary.
#guard !(opinionElements false).contains .mrl
#guard (regulationElements false true false false).contains .mrl
#guard (regulationElements false false true true).contains .gmoIdentifier
#guard !(regulationElements false false false false).contains .applicant

/-! ## Existing products (Art. 10) -/

-- Art. 10(1)(a): one year from 7 November 2003; 7 November 2004 is a Sunday.
#guard notificationDeadline [] == (⟨2004, 11, 8⟩ : Date).toDays
-- Art. 10(2) and (7): seven years; 7 November 2010 is a Sunday.
#guard existingApplicationDeadline [] none == (⟨2010, 11, 8⟩ : Date).toDays
-- Art. 10(2): limited authorisation expiring 30 September 2010, application by 30 September 2009.
#guard existingApplicationDeadline [] (some ⟨2010, 9, 30⟩) == (⟨2009, 9, 30⟩ : Date).toDays

/-! ## Validity, renewal and data protection (Arts. 9(8), 14 and 20) -/

#guard expiry ⟨2021, 6, 10⟩ == ⟨2031, 6, 10⟩
#guard renewalDeadline (expiry ⟨2021, 6, 10⟩) == ⟨2030, 6, 10⟩
-- Authorised on 29 February 2024: expiry and deadline fall on 28 February.
#guard expiry ⟨2024, 2, 29⟩ == ⟨2034, 2, 28⟩
#guard renewalDeadline (expiry ⟨2024, 2, 29⟩) == ⟨2033, 2, 28⟩

def timely : Authorisation := ⟨⟨2021, 6, 10⟩, some ⟨2030, 5, 2⟩, false⟩
def late : Authorisation := ⟨⟨2021, 6, 10⟩, some ⟨2031, 1, 15⟩, false⟩
#guard timely.validOn false ⟨2031, 6, 10⟩
#guard !timely.validOn false ⟨2031, 6, 11⟩
-- Art. 14(4): pending renewal, delay beyond the applicant's control.
#guard timely.validOn true ⟨2032, 3, 1⟩
#guard !late.validOn true ⟨2032, 3, 1⟩
#guard !({ timely with renewalDecided := true } : Authorisation).validOn true ⟨2032, 3, 1⟩
-- Art. 14(1): who may apply.
#guard !mayApplyForRenewal true .other
#guard mayApplyForRenewal false .other

-- Art. 20: ten years from 10 June 2021; two minor species add two years.
#guard protectionEnd ⟨2021, 6, 10⟩ 0 == ⟨2031, 6, 10⟩
#guard protectionEnd ⟨2021, 6, 10⟩ 2 == ⟨2033, 6, 10⟩
#guard !dataUsable ⟨2021, 6, 10⟩ 0 .other false false ⟨2031, 6, 10⟩
#guard dataUsable ⟨2021, 6, 10⟩ 0 .other false false ⟨2031, 6, 11⟩
#guard !dataUsable ⟨2021, 6, 10⟩ 2 .other false false ⟨2032, 1, 1⟩
#guard dataUsable ⟨2021, 6, 10⟩ 2 .other true false ⟨2022, 1, 1⟩
-- Art. 20(3): Commission disclosure only for vertebrate toxicology.
#guard dataUsable ⟨2021, 6, 10⟩ 0 .vertebrateToxicology false true ⟨2022, 1, 1⟩
#guard !dataUsable ⟨2021, 6, 10⟩ 0 .other false true ⟨2022, 1, 1⟩

/-! ## Supervision, modification and review (Arts. 12, 13, 18, 19) -/

#guard holderCompliant false false true true
#guard !holderCompliant true false true true
#guard measureAvailable .conditionsNoLongerMet .revocation
#guard !measureAvailable .holderApplication .suspension
#guard !measureAvailable .none .modification
#guard modificationGranted enzymeApp
#guard mayTreatConfidential .efficacyStudyPlan true
#guard !mayTreatConfidential (.impuritySpecification true) true
#guard !mayTreatConfidential .efficacyStudyPlan false
#guard !Requester.mayRequest .other
-- Art. 19: aware Thursday 15 January 2026; 15 March 2026 is a Sunday.
#guard reviewRequestDeadline [] ⟨2026, 1, 15⟩ == (⟨2026, 3, 16⟩ : Date).toDays
#guard reviewDecisionDeadline [] ⟨2026, 3, 16⟩ == (⟨2026, 5, 18⟩ : Date).toDays

/-! ## Labelling (Art. 16, Annexes III and IV) -/

def zooEnzyme : LabelledAdditive := ⟨[.zootechnical], true, false, false, false, false⟩
def silageMicrobe : LabelledAdditive := ⟨[.technological], false, true, false, false, true⟩
def flavour : LabelledAdditive := ⟨[.sensory], false, false, true, false, false⟩

-- Annex III 1(b): units of activity instead of concentration for enzymes.
#guard (annexIII zooEnzyme false).contains .unitsOfActivity
#guard !(annexIII zooEnzyme false).contains .concentration
-- Annex III 1(c) and 1(e): a technological micro-organism.
#guard (annexIII silageMicrobe false).contains .cfuPerGram
#guard (annexIII silageMicrobe false).contains .activeSubstanceLevel
-- Annex III 1(f): incorporation rate only in premixtures; no active substance level.
#guard !(annexIII flavour false).contains .incorporationRate
#guard (annexIII flavour true).contains .incorporationRate
#guard !(annexIII flavour true).contains .activeSubstanceLevel

def enzymePack : Package := ⟨false, [zooEnzyme], true, false, false⟩
def enzymeLabel : Label :=
  ⟨[], [[.nameWithGroup, .responsiblePerson, .netQuantity, .directionsAndSafety,
     .identificationNumber, .batchAndDate, .approvalNumber, .expiryOrStorageLife,
     .directionsForUse, .enzymeName, .iubNumber, .unitsOfActivity]], true, true, true, true⟩
#guard labelCompliant enzymePack enzymeLabel
#guard !labelCompliant enzymePack { enzymeLabel with perAdditive := [[.nameWithGroup]] }
#guard !labelCompliant enzymePack { enzymeLabel with tamperEvident := false }

-- A silage premixture on a feed-material carrier.
def silagePremix : Package := ⟨true, [silageMicrobe], false, true, false⟩
#guard (packageRequired silagePremix).contains .silageWording
#guard (packageRequired silagePremix).contains .carriers
#guard !(packageRequired silagePremix).contains .moistureContent
-- Art. 16(1), last subparagraph: no batch number per incorporated additive.
#guard !(perAdditiveRequired silagePremix silageMicrobe).contains .batchAndDate
def silageLabel : Label :=
  ⟨[.responsiblePerson, .directionsAndSafety, .batchAndDate, .premixtureWord, .silageWording,
    .carriers],
   [[.nameWithGroup, .netQuantity, .identificationNumber, .expiryOrStorageLife,
     .directionsForUse, .strainNumber, .cfuPerGram, .activeSubstanceLevel]], true, true, true, true⟩
#guard labelCompliant silagePremix silageLabel
#guard !labelCompliant silagePremix { silageLabel with general := [.premixtureWord] }

-- Art. 16(2): mixture wording unless a flavouring is quantitatively limited.
#guard mayUseFlavouringMixtureWording [false, false]
#guard !mayUseFlavouringMixtureWording [false, true]
-- Annex IV point 1: 30 mg/kg added plus 15 natural within a 50 mg/kg maximum, 40 plus 15 not.
#guard withinMaximum 30 15 50
#guard !withinMaximum 40 15 50
#guard mixingAllowed [true, true] true
#guard !mixingAllowed [true, false] true
#guard !mayPlaceOnMarket false true true

/-! ## Delegated acts and transitional rules (Arts. 21a, 23, 25) -/

#guard delegationPeriodEnd 0 == ⟨2024, 7, 26⟩
#guard delegationReportDue 0 == ⟨2023, 10, 26⟩
#guard oppositionDue 0 == ⟨2024, 4, 26⟩
#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
-- Art. 21a(6): notified Monday 1 June 2026; 1 August 2026 is a Saturday.
#guard objectionPeriodEnd [] ⟨2026, 6, 1⟩ false == (⟨2026, 8, 3⟩ : Date).toDays
#guard objectionPeriodEnd [] ⟨2026, 6, 1⟩ true == (⟨2026, 10, 1⟩ : Date).toDays
#guard delegatedActInForce false true false
#guard !delegatedActInForce true true true
#guard repealDate == ⟨2004, 10, 18⟩
#guard pendingRegime false == .art7
#guard pendingRegime true == .dir70_524
#guard !chapterIIIApplies ⟨2004, 10, 17⟩
#guard chapterIIIApplies ⟨2004, 10, 18⟩

end EuLaw.Agriculture.FeedAdditives.Tests
