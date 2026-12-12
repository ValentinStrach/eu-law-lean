import EuLawLean.CivilJustice.LegalAid

/-!
# Legal Aid Directive 2003/8: tests

Cross-border legal aid applications, one modelled on C-670/15 (facts simplified), the others
typical. Persons are fictitious.
-/

namespace EuLaw.CivilJustice.LegalAid.Tests

open EuLaw.CivilJustice.LegalAid
open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.CivilJustice.BrusselsIa.Country

-- Dates (Arts. 14, 16, 21, 22)
#guard entryIntoForce == ⟨2003, 1, 31⟩
#guard Item.dueFrom .preLitigationAdvice == ⟨2006, 5, 30⟩
#guard Item.dueFrom .representation == ⟨2004, 11, 30⟩
#guard informationInTime ⟨2004, 11, 29⟩
#guard !informationInTime ⟨2004, 11, 30⟩
#guard modificationInTime ⟨2026, 1, 15⟩ ⟨2026, 4, 1⟩
#guard !modificationInTime ⟨2026, 2, 15⟩ ⟨2026, 4, 1⟩

-- Member States (Art. 1(3)): Denmark excluded, Ireland bound, the United Kingdom gone
#guard bound DE && bound IE && bound PL && bound CZ
#guard !bound DK && !bound UK && !bound CH && !bound US

-- Scope (Art. 1(2))
#guard Matter.employment.inScope && Matter.civil.inScope && Matter.commercial.inScope
#guard !Matter.revenue.inScope && !Matter.customs.inScope && !Matter.administrative.inScope

-- Cross-border disputes (Art. 2(1))
def polishResident : Connections := ⟨[PL], some PL⟩
def germanResident : Connections := ⟨[DE], some DE⟩
def danishResident : Connections := ⟨[DK], some DK⟩
def americanResident : Connections := ⟨[US], some US⟩
def frenchDomicileGermanResidence : Connections := ⟨[FR], some DE⟩

#guard crossBorder polishResident DE
#guard !crossBorder germanResident DE
#guard !crossBorder danishResident DE
#guard !crossBorder americanResident FR
#guard !crossBorder polishResident DK
-- domiciled in the forum State but habitually resident elsewhere: cross-border
#guard crossBorder frenchDomicileGermanResidence FR
#guard crossBorder frenchDomicileGermanResidence DE
-- enforcement venue (Art. 2(1)): a German judgment to be enforced in Spain
#guard crossBorder germanResident (Venue.enforcement ES).state

-- Relevant moment (Art. 2(3)): a move from Poland to Germany
def mover : History := [(⟨2015, 6, 1⟩, polishResident), (⟨2026, 5, 1⟩, germanResident)]
#guard crossBorderAt mover ⟨2026, 3, 2⟩ (.court DE)
#guard !crossBorderAt mover ⟨2026, 6, 1⟩ (.court DE)
#guard !crossBorderAt mover ⟨2010, 1, 1⟩ (.court DE)

-- Personal scope (Arts. 3(1), 4)
#guard Applicant.entitled ⟨true, .unionCitizen⟩
#guard Applicant.entitled ⟨true, .lawfulResidentTCN⟩
#guard !Applicant.entitled ⟨true, .otherTCN⟩
#guard !Applicant.entitled ⟨false, .unionCitizen⟩

-- Financial resources (Art. 5): amounts in cents
-- 500 euros available, costs 3 000 euros, threshold 2 000 euros
#guard financialTest (some 200000) 50000 300000 false false
-- 2 500 euros available, above the threshold: refused without proof
#guard !financialTest (some 200000) 250000 300000 false false
-- the same applicant proving cost-of-living differences (Art. 5(4))
#guard financialTest (some 200000) 250000 300000 true false
-- covered by legal expenses insurance (Art. 5(5))
#guard !financialTest none 0 300000 false true
#guard !financialTest none 400000 300000 false false
#guard Means.inability ⟨0, 300000, none, false, false⟩ == .totally
#guard Means.inability ⟨50000, 300000, none, false, false⟩ == .partly
#guard Means.inability ⟨400000, 300000, none, false, false⟩ == .able

-- Merits (Art. 6)
def unfounded : MeritsCase := ⟨true, false, false, false, false, false⟩
def adviceGiven : MeritsCase := ⟨false, true, true, true, false, false⟩
def strict : NationalOptions := ⟨true, true, true, true, true⟩
#guard mayRejectOnMerits strict unfounded true
#guard !mayRejectOnMerits noOptions unfounded true
#guard mayRejectOnMerits strict adviceGiven true
#guard !mayRejectOnMerits strict adviceGiven false
#guard MeritsCase.natureMayCount ⟨false, false, false, false, true, false⟩

-- Extent (Arts. 3, 7, 8, 12): costs and who pays
def ordinary : Proceedings := ⟨true, true, true, false, false⟩
def smallClaim : Proceedings := ⟨false, false, false, true, false⟩
#guard ordinary.requires .representation && ordinary.requires .opposingPartyCosts
#guard !smallClaim.requires .representation
#guard Proceedings.requires { smallClaim with representationOrdered := true } .representation
#guard CrossBorderCost.covered .interpretation
#guard CrossBorderCost.covered (.travel true true)
#guard !CrossBorderCost.covered (.travel true false)
#guard !CrossBorderCost.covered (.translation true true false)
#guard payer .localAdvice == .residenceState
#guard payer (.applicationTranslation .transmitting) == .residenceState
#guard payer (.crossBorder .interpretation) == .forumState
#guard localAdviceCovered ⟨2026, 2, 10⟩ (some ⟨2026, 3, 2⟩)
#guard !localAdviceCovered ⟨2026, 3, 5⟩ (some ⟨2026, 3, 2⟩)
#guard refundMayBeOrdered true true false && !refundMayBeOrdered false true true

-- C-670/15 (facts simplified): a Czech resident applies directly to a German labour court;
-- the translation of his income documents is borne by Germany.
def salplachta : Application where
  applicant := ⟨true, .unionCitizen⟩
  matter := .employment
  history := [(⟨2000, 1, 1⟩, ⟨[CZ], some CZ⟩)]
  submitted := ⟨2013, 11, 4⟩
  venue := .court DE
  means := ⟨0, 150000, none, false, false⟩
  merits := ⟨false, false, false, false, false, false⟩
#guard salplachta.withinDirective
#guard salplachta.mustGrant noOptions
#guard salplachta.grantingState == DE
#guard payer (.applicationTranslation .receiving) == .forumState

-- Art. 2(3), Art. 13(1), Withdrawal Agreement Art. 69(1)(a): a Polish applicant files
-- with the Polish transmitting authority on 30 December, then moves to London. The UK
-- receiving authority gets the application on 31 December (Brussels date).
private def londonClaim : Application :=
  { salplachta with
    history := [(⟨2020, 9, 1⟩, polishResident), (⟨2020, 12, 31⟩, ⟨[UK], some UK⟩)]
    submitted := ⟨2020, 12, 30⟩
    venue := .court UK
    receivingAuthorityReceipt := some ⟨2020, 12, 31⟩ }
#guard londonClaim.mustGrant noOptions
#guard !Application.mustGrant noOptions { londonClaim with receivingAuthorityReceipt := none }
-- 23:30 on 31 December in London is already 1 January in Brussels.
#guard !Application.mustGrant noOptions
  { londonClaim with receivingAuthorityReceipt := some ⟨2021, 1, 1⟩ }
#guard !Application.mustGrant noOptions
  { londonClaim with receivingAuthorityReceipt := some ⟨2020, 12, 29⟩ }
-- Direct filing with the French receiving authority by a UK resident, same-day receipt.
private def frenchClaim : Application :=
  { londonClaim with
    history := [(⟨2019, 4, 1⟩, ⟨[UK], some UK⟩)]
    submitted := ⟨2020, 12, 31⟩
    venue := .enforcement FR }
#guard frenchClaim.mustGrant noOptions
#guard !Application.mustGrant noOptions { frenchClaim with receivingAuthorityReceipt := none }
#guard !Application.mustGrant noOptions { frenchClaim with venue := .court DK }
-- The applicant's UK domicile does not displace an independent Belgian residence.
#guard Application.mustGrant noOptions
  { frenchClaim with
    applicant := ⟨true, .lawfulResidentTCN⟩
    history := [(⟨2023, 5, 1⟩, ⟨[UK], some BE⟩)]
    submitted := ⟨2026, 8, 24⟩
    receivingAuthorityReceipt := none }
-- Arts. 9 and 20: a relevant application received in time can involve a UK enforcement
-- authority; a later UK application has to stand on its own.
#guard continues noOptions true (.recognitionElsewhere UK) (some ⟨2020, 12, 31⟩)
#guard !continues noOptions true (.recognitionElsewhere UK) (some ⟨2021, 1, 1⟩)
#guard applicable FR UK true .hague1980 (some ⟨2020, 12, 31⟩) == .directive
#guard applicable FR UK true .hague1980 (some ⟨2021, 1, 1⟩) == .hague1980

-- Art. 2(3): the applicant must have a qualifying connection on filing. Croatia's
-- accession between filing and UK receipt cannot retrospectively make the claim cross-border.
private def croatianClaim : Application :=
  { londonClaim with
    history := [(⟨2012, 1, 1⟩, ⟨[HR], some HR⟩)]
    submitted := ⟨2013, 6, 30⟩
    receivingAuthorityReceipt := some ⟨2013, 7, 2⟩ }
#guard !croatianClaim.withinDirective
#guard Application.withinDirective { croatianClaim with submitted := ⟨2013, 7, 1⟩ }
#guard !crossBorderAt [(⟨2006, 1, 1⟩, ⟨[RO], none⟩)] ⟨2006, 12, 31⟩ (.court FR)
#guard crossBorderAt [(⟨2006, 1, 1⟩, ⟨[RO], none⟩)] ⟨2007, 1, 1⟩ (.court FR)
#guard !crossBorderAt [(⟨2003, 2, 1⟩, polishResident)] ⟨2004, 4, 30⟩ (.court DE)
#guard crossBorderAt [(⟨2003, 2, 1⟩, polishResident)] ⟨2004, 5, 1⟩ (.court DE)

-- The same applicant in Danish courts: outside the Directive
#guard !Application.mustGrant noOptions { salplachta with venue := .court DK }
-- A legal person: outside the Directive (C-279/09: Art. 47 of the Charter instead)
#guard !Application.mustGrant noOptions { salplachta with applicant := ⟨false, .unionCitizen⟩ }
#guard exampleApplication.mustGrant noOptions

-- Continuity (Art. 9), other procedures (Arts. 10, 11)
#guard continues noOptions false .enforcementInForum
#guard !continues strict false .enforcementInForum
#guard continues noOptions false (.recognitionElsewhere FR)
#guard !continues noOptions true (.recognitionElsewhere DK)
#guard !continues noOptions false .appeal
#guard governingLaw DE (.recognitionElsewhere FR) == FR
#guard governingLaw DE .appeal == DE
#guard Procedure.covered (.extrajudicial false true)
#guard !Procedure.covered (.extrajudicial false false)
#guard Procedure.covered .authenticInstrument

-- Languages and transmission (Art. 13)
def germanAuthority : ReceivingLanguages := ⟨[.de], [.en]⟩
#guard germanAuthority.accepts .de && germanAuthority.accepts .en
#guard !germanAuthority.accepts .cs
#guard mayRefuseTransmission false true && !mayRefuseTransmission false false
#guard !legalisationRequired && transmissionFee == 0
#guard mayClaimTranslation strict true && !mayClaimTranslation noOptions true
-- complete on Monday 2 March 2026: deadline Tuesday 17 March 2026
#guard transmissionDeadlineDate [] ⟨2026, 3, 2⟩ == ⟨2026, 3, 17⟩
-- complete on Friday 6 March 2026: day 15 is Saturday 21 March, so Monday 23 March
#guard transmissionDeadlineDate [] ⟨2026, 3, 6⟩ == ⟨2026, 3, 23⟩
-- complete on Thursday 11 December 2025: day 15 is 26 December, a holiday, so 29 December
#guard transmissionDeadlineDate christmas2025 ⟨2025, 12, 11⟩ == ⟨2025, 12, 29⟩
-- translated documents arrive after the application: the period runs from the last one
#guard completeOn ⟨2026, 3, 2⟩ [⟨2026, 3, 9⟩, ⟨2026, 3, 5⟩] == ⟨2026, 3, 9⟩
#guard transmittedInTime [] (completeOn ⟨2026, 3, 2⟩ [⟨2026, 3, 9⟩]) ⟨2026, 3, 20⟩
#guard !transmittedInTime [] ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩

-- Review (Art. 15)
#guard reasonsRequired .partlyRejected && !reasonsRequired .granted
#guard reviewRequired true .court && !reviewRequired true .appealCourt
#guard reviewRequired false .courtLastInstance
#guard judicialReviewRequired true true

-- Final provisions (Arts. 17, 19, 20)
#guard committeeProcedure == .advisory
#guard complies true true && !complies true false && complies false false
#guard applicable FR DE true .strasbourg1977 == .directive
#guard applicable DK DE true .strasbourg1977 == .strasbourg1977
#guard applicable FR US true .hague1980 == .hague1980

end EuLaw.CivilJustice.LegalAid.Tests
