import EuLawLean.Competition.Damages

/-!
# Directive 2014/104/EU: tests

The three temporal cases use the facts stated in the judgments: Cogeco (C-637/17), Volvo and
DAF Trucks (C-267/20) and Heureka (C-605/21). Where a judgment does not give a date, the date
used is marked as an assumption; it does not change the outcome. The other scenarios are
invented. Amounts in euros.
-/

namespace EuLaw.Competition.DamagesTests

open EuLaw.Time EuLaw.Competition.Damages

/-! ## Scope and full compensation -/

#guard Rule.art101.isCompetitionLaw
#guard (Rule.national .competition true false).isCompetitionLaw
-- national unfair trading law (different objective) or criminal law against individuals: out
#guard !(Rule.national .differentObjective true false).isCompetitionLaw
#guard !(Rule.national .competition true true).isCompetitionLaw

/-- A hard-core price cartel. -/
def priceCartel : Conduct := ⟨true, true, true⟩
/-- A vertical agreement: not between competitors, so not a cartel. -/
def resalePriceMaintenance : Conduct := ⟨true, false, true⟩
#guard priceCartel.isCartel
#guard !resalePriceMaintenance.isCartel

/-- One year of 4 % interest on EUR 1 000 000. -/
example : interest 1000000 400 ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ = 40000 := by decide

def harm : Harm := ⟨1000000, 250000, 40000⟩
#guard harm.full = 1290000
#guard awardComplies harm 1290000
#guard !awardComplies harm (3 * 1290000)   -- treble damages: Art. 3(3)
#guard !awardComplies harm 1000000         -- actual loss only: Art. 3(2)

/-! ## Disclosure -/

def goodRequest : Request :=
  { plausible := true, specified := true, relevant := true, proportionate := true,
    privileged := false, heard := true }
def fishing : Request := { goodRequest with specified := false, proportionate := false }

-- black list, even after a final decision
#guard !mayOrder goodRequest .leniencyStatement .closedByDecision .party false
#guard !mayOrder goodRequest .settlementSubmission .closedByDecision .thirdParty false
-- pre-existing documents attached to a leniency application are not leniency statements
#guard classifyLeniencyMaterial true = .other
#guard mayOrder goodRequest (classifyLeniencyMaterial true) .ongoing .party false
-- grey list: only after closure; a stay pending Commission proceedings is no closure (RegioJet)
#guard !mayOrder goodRequest .preparedForProceedings .stayed .party false
#guard mayOrder goodRequest .preparedForProceedings .closedOtherwise .party false
#guard mayOrder goodRequest .withdrawnSettlementSubmission .closedByDecision .party false
-- fishing expeditions fail Art. 5
#guard !mayOrder fishing .other .closedByDecision .party false
-- Art. 6(10): from the authority only if no party can reasonably provide it
#guard !mayOrder goodRequest .other .closedByDecision .competitionAuthority true
#guard mayOrder goodRequest .other .closedByDecision .competitionAuthority false
-- Art. 6(8): a reply to a statement of objections quoting a leniency statement
#guard disclosableParts goodRequest .closedByDecision .party false
    [.leniencyStatement, .preparedForProceedings, .other] = [.preparedForProceedings, .other]
#guard disclosableParts goodRequest .ongoing .party false
    [.leniencyStatement, .preparedForProceedings, .other] = [.other]
-- Art. 7: use of evidence from the file
#guard !usable .leniencyStatement .closedByDecision true
#guard !usable .authorityDocument .ongoing true
#guard usable .authorityDocument .closedByDecision true
#guard !usable .other .ongoing false        -- someone who did not obtain it and is no successor

/-! ## Effect of decisions -/

#guard minimumEffect .sameMemberState true = .irrefutable
#guard minimumEffect .otherMemberState true = .primaFacie
#guard minimumEffect .sameMemberState false = .freeAssessment
#guard minimumEffect .commission false = .irrefutable
#guard effectComplies .otherMemberState true .irrefutable   -- Art. 9(2) "at least"
#guard !effectComplies .sameMemberState true .primaFacie

/-! ## Joint and several liability and contribution -/

def bigFirm : Infringer :=
  { sme := false, maxShareBp := 3500, viabilityJeopardised := false, ledOrCoerced := false,
    previousInfringement := false, immunityRecipient := false }
def smallFirm : Infringer :=
  { bigFirm with sme := true, maxShareBp := 300, viabilityJeopardised := true }
def immune : Infringer := { bigFirm with immunityRecipient := true }

#guard smallFirm.smeDerogation
#guard !({ smallFirm with maxShareBp := 500 } : Infringer).smeDerogation  -- 5 % is not below 5 %
#guard !({ smallFirm with previousInfringement := true } : Infringer).smeDerogation
#guard liable smallFirm .ownPurchaser true
#guard !liable smallFirm .ownProvider true
#guard !liable smallFirm .other false
#guard liable bigFirm .other true
#guard liable immune .ownProvider true
#guard !liable immune .other true
#guard liable immune .other false

/- Harm of EUR 10 000 000 to purchasers and EUR 2 000 000 to umbrella claimants; the immunity
   recipient bears 30 % responsibility but caused only EUR 1 500 000 to its own customers. -/
#guard contribution bigFirm 3000 10000000 2000000 1500000 = 3600000
#guard contribution immune 3000 10000000 2000000 1500000 = 1500000 + 600000

/-! ## Passing-on -/

/- Overcharge EUR 100 paid by a wholesaler, EUR 60 passed to a retailer, EUR 45 passed to
   consumers. -/
#guard levelLosses 100 [60, 45] = [40, 15, 45]
#guard (levelLosses 100 [60, 45]).sum = 100
example : (levelLosses 100 [60, 45]).sum = 100 :=
  levelLosses_sum 100 [60, 45] ⟨by decide, by decide, trivial⟩
#guard directActualLoss 100 60 = 40
#guard estimatedPassOn 100 6000 = 60
#guard passingOnEstablished ⟨true, true, true⟩ false false
#guard !passingOnEstablished ⟨true, true, true⟩ true false
#guard !passingOnEstablished ⟨true, false, true⟩ false false

/-! ## Quantification and settlements -/

#guard harmEstablished true true false false
#guard !harmEstablished true false false false     -- presumption not applicable in time
#guard mayEstimate true true
#guard stayLawful 24 && !stayLawful 25

/-- Harm EUR 1 000 000, settling infringer's share 40 %, non-settling infringers insolvent
    except EUR 200 000. -/
def settlement : Settlement := ⟨1000000, 4000, 200000, false⟩
#guard settlement.remaining = 600000
#guard settlement.fromNonSettling = 200000
#guard settlement.fromSettling = 400000
#guard ({ settlement with derogationExcluded := true } : Settlement).fromSettling = 0

/-! ## Limitation: national regimes -/

/-- Portugal before transposition (Cogeco): three years from knowledge of the right, no
    suspension during the NCA proceedings. -/
def portugalOld : NationalRules := ⟨3, .knowledgeOfHarmOnly, false, 0⟩
/-- Czech Republic before Law 262/2017 (Heureka): three years per partial harm, no
    suspension during the Commission's investigation. -/
def czechOld : NationalRules := ⟨3, .perPartialHarm, false, 0⟩
/-- A Directive-compliant regime with the minimum standards. -/
def minimal : NationalRules := ⟨5, .directive, true, 12⟩

#guard !portugalOld.effective && !portugalOld.conformsArt10
#guard !czechOld.effective && !czechOld.conformsArt10
#guard minimal.conformsArt10
#guard !({ minimal with monthsAfterFinal := 6 } : NationalRules).conformsArt10  -- Heureka, last part

/-! ## Cogeco (C-637/17) -/

/-- Action of 27 February 2015 (para. 19); Law 23/2018 not applicable to pending actions
    (para. 30). Assumption: the date of that law (5 June 2018) as its entry into force. -/
def cogeco : Action :=
  { seised := ⟨2015, 2, 27⟩, transposition := ⟨2018, 6, 5⟩, proceduralToPending := false,
    infringementCeased := ⟨2011, 3, 30⟩, oldLimitationEnd := none }
-- point 1: the Directive does not apply
#guard !applies .art10 cogeco && !applies .art17_1 cogeco && !applies .art17_2 cogeco

/-! ## Volvo and DAF Trucks (C-267/20) -/

/-- Cartel ended 18 January 2011; summary of Decision C(2016) 4673 published in the OJ on
    6 April 2017; Royal Decree-Law 9/2017 in force 27 May 2017; action 1 April 2018. Old
    Spanish period: one year from knowledge, ending 6 April 2018 (paras. 109, 198 to 230). -/
def volvoKnowledge : Nat := knowledgeDay ⟨2017, 4, 6⟩ none
def volvo : Action :=
  { seised := ⟨2018, 4, 1⟩, transposition := ⟨2017, 5, 27⟩, proceduralToPending := false,
    infringementCeased := ⟨2011, 1, 18⟩,
    oldLimitationEnd := some (Date.toDays ⟨2018, 4, 6⟩) }
#guard applies .art10 volvo          -- point 1
#guard applies .art17_1 volvo        -- point 2
#guard !applies .art17_2 volvo       -- point 3

def volvoStart : Nat := startDay (Date.toDays ⟨2011, 1, 18⟩) volvoKnowledge
#guard Date.ofDays volvoStart = ⟨2017, 4, 6⟩
#guard Date.ofDays (baseEnd volvoStart 5) = ⟨2022, 4, 6⟩
#guard timely ⟨2018, 4, 1⟩ (directiveLastDay ⟨2011, 1, 18⟩ volvoKnowledge [])
-- even under the old one-year rule, the action was in time (para. 230)
#guard timely ⟨2018, 4, 1⟩ (Date.toDays ⟨2018, 4, 6⟩)

/-- Assumption: the Commission's inspections of January 2011 and the decision becoming final
    on 30 September 2016 (not appealed by Volvo and DAF). The suspension ends 30 September
    2017, after the period started, and extends it by the days in between. -/
def volvoSuspension : Suspension := investigationSuspension ⟨2011, 1, 18⟩ ⟨2016, 9, 30⟩
#guard Date.ofDays (directiveLastDay ⟨2011, 1, 18⟩ volvoKnowledge [volvoSuspension])
    = ⟨2022, 9, 30⟩

/-! ## Heureka (C-605/21) -/

/-- Infringement until at least 27 June 2017 (para. 260); summary published 12 January 2018;
    Law 262/2017 in force 1 September 2017; action 26 June 2020. The decision became final on
    the dismissal of Google's appeal (C-48/22 P, 10 September 2024); the Commission opened
    proceedings on 30 November 2010. -/
def heurekaKnowledge : Nat := knowledgeDay ⟨2018, 1, 12⟩ none
def heureka : Action :=
  { seised := ⟨2020, 6, 26⟩, transposition := ⟨2017, 9, 1⟩, proceduralToPending := false,
    infringementCeased := ⟨2017, 6, 27⟩, oldLimitationEnd := none }
-- the period had not even started on 27 December 2016 (para. 262), so Art. 10 applies
#guard applies .art10 heureka

def heurekaSuspension : Suspension := investigationSuspension ⟨2010, 11, 30⟩ ⟨2024, 9, 10⟩
def heurekaLast : Nat := directiveLastDay ⟨2017, 6, 27⟩ heurekaKnowledge [heurekaSuspension]
#guard Date.ofDays (startDay (Date.toDays ⟨2017, 6, 27⟩) heurekaKnowledge) = ⟨2018, 1, 12⟩
-- the suspension covers the whole period from its start to 10 September 2025
#guard Date.ofDays heurekaLast = ⟨2030, 9, 10⟩
#guard timely ⟨2020, 6, 26⟩ heurekaLast
-- the claimant has at least one year after the decision became final
#guard Date.toDays ⟨2025, 9, 10⟩ ≤ heurekaLast

/-! ## Consensual dispute resolution -/

/-- Mediation for 200 days during the period, only for the parties to it. -/
def mediation : Suspension := ⟨Date.toDays ⟨2019, 1, 1⟩, Date.toDays ⟨2019, 1, 1⟩ + 200⟩
#guard directiveLastDay ⟨2017, 6, 27⟩ heurekaKnowledge (cdrSuspensions true mediation)
    = directiveLastDay ⟨2017, 6, 27⟩ heurekaKnowledge [] + 200
#guard directiveLastDay ⟨2017, 6, 27⟩ heurekaKnowledge (cdrSuspensions false mediation)
    = directiveLastDay ⟨2017, 6, 27⟩ heurekaKnowledge []

end EuLaw.Competition.DamagesTests
