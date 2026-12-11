import EuLawLean.CriminalProcedure.Terrorism

/-!
# Directive (EU) 2017/541: tests

Worked cases for `Terrorism.lean`. The cases are invented and typical of the situations the
Directive addresses (a bombing of a metro station, a foreign fighter travelling to a conflict
zone, a donor to a terrorist group, propaganda hosted online, a victim resident in another
Member State). Sentences are in months.
-/

namespace EuLaw.CriminalProcedure.TerrorismTests

open EuLaw.Time EuLaw.CriminalProcedure.Terrorism
open EuLaw.CriminalProcedure.PresumptionOfInnocence (State)
open EuLaw.CriminalProcedure.VictimsRights (Claimant)

/-! ## Dates and addressees (Arts. 27 to 31) -/

-- Art. 30: published 31 March 2017, in force on the twentieth day, 20 April 2017.
#guard entryIntoForce == ⟨2017, 4, 20⟩
#guard transpositionDeadline == ⟨2018, 9, 8⟩
#guard complianceReportDue == ⟨2020, 3, 8⟩
#guard evaluationReportDue == ⟨2021, 9, 8⟩
-- Recitals 41 and 42: Denmark and Ireland are not bound; Art. 27 replaces the Framework
-- Decision only for the others.
#guard !bound .denmark && !bound .ireland && bound .otherMemberState
#guard !frameworkDecisionReplaced .ireland

/-! ## Art. 2(3): terrorist group -/

/-- Art. 2(3): a four-person cell, lasting, acting in concert. -/
def cell : Group :=
  ⟨4, true, true, false, false, false, false⟩
/-- Art. 2(3): two persons with formal roles. -/
def pair : Group :=
  ⟨2, true, true, false, true, true, true⟩
/-- Art. 2(3): a crowd randomly formed for an immediate offence. -/
def mob : Group :=
  ⟨30, false, true, true, false, false, false⟩

#guard cell.isTerroristGroup
-- Two persons, even with formal roles, are not a group.
#guard !pair.isTerroristGroup
-- A crowd randomly formed for an immediate offence is not a structured group.
#guard !mob.isTerroristGroup

/-! ## Art. 3: terrorist offences -/

/-- Art. 3(1)(f) and 3(2)(a): explosives used in a metro station to terrorise the population. -/
def metroBomb : Art3Facts :=
  ⟨.commit (.weapons .explosives .usage), true, true, true, [.intimidatePopulation]⟩
/-- Art. 3: the same use of explosives for private gain, without an Art. 3(2) aim. -/
def robberyWithExplosives : Art3Facts :=
  ⟨.commit (.weapons .explosives .usage), true, true, true, []⟩
/-- Art. 3(1)(j): a threat to destroy infrastructure to compel a government. -/
def hoaxThreat : Art3Facts :=
  ⟨.threaten (.extensiveDestruction true), true, true, true, [.compelGovernment]⟩
/-- Art. 3(1)(d): destruction neither endangering life nor causing major economic loss. -/
def minorVandalism : Art3Facts :=
  ⟨.commit (.extensiveDestruction false), true, true, true, [.destabiliseStructures]⟩
/-- Art. 3(1)(i): system interference aggravated under Directive 2013/40/EU. -/
def ransomware : Art3Facts :=
  ⟨.commit (.systemInterference true), true, true, true, [.destabiliseStructures]⟩
/-- Art. 3(1)(i): system interference without the aggravations of Directive 2013/40/EU. -/
def unaggravatedHack : Art3Facts :=
  ⟨.commit (.systemInterference false), true, true, true, [.destabiliseStructures]⟩
/-- Art. 3(1): an aimed act that cannot seriously damage the country. -/
def harmlessAimed : Art3Facts :=
  ⟨.commit .attackOnPhysicalIntegrity, true, true, false, [.intimidatePopulation]⟩

#guard isTerroristOffence metroBomb
-- The same bombing for private gain (no Art. 3(2) aim) is an ordinary offence.
#guard !isTerroristOffence robberyWithExplosives
-- Art. 3(1)(j): a threat to destroy infrastructure to compel a government.
#guard isTerroristOffence hoaxThreat
-- Art. 3(1)(d): destruction neither endangering life nor causing major economic loss.
#guard !isTerroristOffence minorVandalism
-- Art. 3(1)(i): only where Directive 2013/40/EU's aggravations apply.
#guard isTerroristOffence ransomware
#guard !isTerroristOffence unaggravatedHack
-- An aim alone is not enough: the act must be capable of seriously damaging the country.
#guard !isTerroristOffence harmlessAimed

/-! ## Arts. 4 to 12 -/

-- Art. 4: the leader of the cell; a participant who did not know of the contribution.
#guard art4Offence ⟨true, cell, true, false⟩
#guard !art4Offence ⟨false, cell, true, false⟩
#guard art4Offence ⟨false, cell, true, true⟩
#guard !art4Offence ⟨true, pair, true, false⟩

-- Art. 5: an online video glorifying an attack, causing a danger.
/-- Art. 5: an online video glorifying an attack, causing a danger. -/
def video : Provocation := ⟨true, .terrorist (.commit (.attackOnLife true)), true, true, true, true⟩
/-- Art. 5: the same video, causing no danger. -/
def videoNoDanger : Provocation := ⟨true, .terrorist (.commit (.attackOnLife true)), true, true, false, true⟩
#guard provocationOffence video
#guard !provocationOffence videoNoDanger

-- Art. 6: soliciting a person to join a terrorist group (Art. 4) is recruitment.
#guard recruitmentOffence true .participating true
#guard !recruitmentOffence true .financing true

-- Arts. 7 and 8: bomb-making lessons; the trainee needs no separate knowledge element.
#guard providingTrainingOffence true (.terrorist (.commit (.weapons .explosives .manufacture))) true true
#guard !providingTrainingOffence true (.terrorist (.commit (.weapons .explosives .manufacture))) false true
#guard receivingTrainingOffence true (.terrorist (.commit (.weapons .explosives .manufacture))) true

-- Art. 9: a foreign fighter travelling to join a group abroad.
/-- Art. 9(1): a foreign fighter travelling to join a group abroad, with knowledge. -/
def fighter : Travel := ⟨.abroad, .participating, true, true⟩
/-- Art. 9(2)(a): a person travelling into the Member State to commit an attack. -/
def returnee : Travel := ⟨.inbound, .terrorist (.commit (.attackOnLife true)), false, true⟩
/-- Art. 9(2): a Member State that chose point (b) only. -/
def onlyPrep : Art9_2Choice := ⟨false, true⟩
/-- Art. 9(2): a Member State that chose both points. -/
def bothChoices : Art9_2Choice := ⟨true, true⟩
#guard travelOffence onlyPrep fighter
#guard !travelOffence onlyPrep ⟨.abroad, .participating, false, true⟩
-- Art. 9(2): inbound travel is punishable only where the Member State chose point (a).
#guard !travelOffence onlyPrep returnee
#guard travelOffence bothChoices returnee
#guard preparatoryActsOffence onlyPrep (.terrorist (.commit (.attackOnLife true))) true
#guard !(⟨false, false⟩ : Art9_2Choice).compliant

-- Art. 10: booking the fighter's tickets, knowing the purpose.
#guard facilitationOffence true .travelAbroad true true
#guard !facilitationOffence true .travelAbroad false true

-- Art. 11: a donation to a group, never used; a donation for a provocation campaign.
/-- Art. 11: a donation to a terrorist group, never used. -/
def donation : Financing := ⟨true, .participating, true, false, false, true⟩
/-- Art. 11: funds for a provocation campaign, never used, specific offence unknown. -/
def campaign : Financing := ⟨true, .provocation, true, false, false, true⟩
/-- Art. 11: the same funds, used and with knowledge of the specific offence. -/
def campaignUsed : Financing := ⟨true, .provocation, true, true, true, true⟩
#guard financingOffence donation
#guard !financingOffence campaign
#guard financingOffence campaignUsed

-- Art. 12: forged passports for travel (Art. 9); theft to fund an attack.
#guard otherOffence .falseDocuments .travelAbroad true
#guard otherOffence .aggravatedTheft (.terrorist (.commit .seizureOfTransport)) true
#guard !otherOffence .falseDocuments .provocation true

/-! ## Arts. 13 and 14 -/

#guard !commissionMayBeRequired .provocation
#guard !specificLinkMayBeRequired .recruitment
#guard specificLinkMayBeRequired .directing
-- Art. 14(3): attempted bombing yes, attempted possession or attempted threat no.
#guard punishable (.terrorist (.commit (.weapons .explosives .usage))) .attempting
#guard !punishable (.terrorist (.commit (.weapons .explosives .possession))) .attempting
#guard !punishable (.terrorist (.threaten (.attackOnLife true))) .attempting
#guard punishable .travelAbroad .attempting
#guard !punishable .facilitatingTravel .attempting
#guard punishable .directing .aiding
#guard !punishable .travelAbroad .aiding
#guard punishable .facilitatingTravel .inciting

/-! ## Arts. 15 and 16: penalties -/

-- Art. 15(2): ordinary sentence 10 years, national maximum life (represented as 600 months).
#guard aggravatedMax 120 60 600 == 181
#guard (Art15_2.mk 120 (aggravatedMax 120 60 600) 600).compliant
#guard !(Art15_2.mk 120 120 600).compliant
-- Already the maximum (e.g. murder punished by life): no uplift needed.
#guard aggravatedMax 600 60 600 == 600
#guard (Art15_2.mk 600 600 600).compliant
#guard art15_2Applies (.terrorist (.commit (.attackOnLife true))) .attempting
#guard !art15_2Applies .directing .principal

-- Art. 15(3): maxima of at least 15 years (directing) and 8 years (participating).
#guard art15_3Compliant .directing false 180
#guard !art15_3Compliant .directing false 179
#guard art15_3Compliant .participating false 96
#guard !art15_3Compliant .participating false 60
-- A threat by a leader of the group: at least 8 years; by anyone else no floor.
#guard !art15_3Compliant (.terrorist (.threaten (.attackOnLife true))) true 60
#guard art15_3Compliant (.terrorist (.threaten (.attackOnLife true))) false 60

-- Art. 15(4): recruiting a child.
#guard childMayAggravate .recruitment true
#guard !childMayAggravate .financing true

-- Art. 16: a defector who renounces and reveals the location of an arms cache.
/-- Art. 16: a defector who renounces and reveals an arms cache. -/
def defector : Cooperation := ⟨true, true, [.findEvidence]⟩
/-- Art. 16: a defector who renounces but gives no information. -/
def silentDefector : Cooperation := ⟨true, false, []⟩
#guard mayReduce true defector
#guard !mayReduce false defector
#guard !mayReduce true silentDefector

/-! ## Arts. 17 and 18: legal persons -/

/-- Art. 17(1)(b): a front charity whose director finances terrorism. -/
def charityFront : LegalPersonFacts :=
  ⟨.withLegalPersonality, .financing, .principal, true, some .decisions, false⟩
/-- Art. 2(2): a public body exercising State authority. -/
def ministry : LegalPersonFacts :=
  ⟨.stateOrPublicAuthority, .financing, .principal, true, some .decisions, false⟩
/-- Art. 17(2): a company whose lack of supervision let an employee forge documents. -/
def laxCompany : LegalPersonFacts :=
  ⟨.withLegalPersonality, .falseDocuments, .principal, true, none, true⟩
#guard legalPersonLiable charityFront
#guard !legalPersonLiable ministry
#guard legalPersonLiable laxCompany
#guard art18Compliant [.fine, .closure]
#guard !art18Compliant [.windingUp]

/-! ## Art. 19: jurisdiction -/

/-- Art. 19(1)(c): an offence abroad by a national. -/
def abroadByNational : JurisdictionFacts := ⟨false, false, true, false, false, false, false⟩
/-- Art. 19: no connecting factor with the Member State. -/
def noLink : JurisdictionFacts := ⟨false, false, false, false, false, false, false⟩
/-- Art. 19(4): the Member State refuses to surrender the suspect. -/
def refusal : JurisdictionFacts := ⟨false, false, false, false, false, true, false⟩
#guard jurisdictionMandatory (.terrorist (.commit (.attackOnLife true))) .principal abroadByNational
#guard !jurisdictionMandatory .travelAbroad .principal noLink
#guard jurisdictionMandatory .travelAbroad .principal refusal
-- Art. 19(2): a foreign trainer teaching the Member State's nationals abroad.
#guard mayExtendTraining .providingTraining true noLink
#guard !mayExtendTraining .providingTraining true abroadByNational
#guard factorsFor true false true false == [.territory, .victimsOrigin]

/-! ## Arts. 21 and 22 -/

#guard removalRequired true .inTerritory
#guard !removalRequired true .outside
#guard endeavourRequired true .outside
#guard blockingPermitted true false
#guard !blockingPermitted true true
#guard (Safeguards.mk true true true true).adequate
#guard !(Safeguards.mk true true true false).adequate
#guard sharingRequired true false false false
#guard !sharingRequired true true false false

/-! ## Arts. 24 to 26: victims -/

/-- Recital 27 and Art. 2 of Directive 2012/29/EU: a passenger injured by the bomb. -/
def injured : Claimant := ⟨true, true, none, false⟩
#guard isVictimOfTerrorism injured metroBomb
#guard !isVictimOfTerrorism injured robberyWithExplosives
#guard !reportMayBeRequired true
#guard reportMayBeRequired false
/-- Art. 24(2), (3) and (5): a compliant support offer. -/
def goodOffer : SupportOffer :=
  ⟨art24Services, true, true, true, true, true⟩
/-- Art. 24(3): an offer without assistance with compensation claims. -/
def noCompensationHelp : SupportOffer :=
  ⟨[.emotionalSupport, .adviceAndInformation], true, true, true, true, true⟩
#guard goodOffer.compliant
#guard !noCompensationHelp.compliant
#guard terrorismLegalAid true
#guard (ProtectionAssessment.mk true true).compliant
-- A tourist injured abroad: the State of residence owes points (a) and (b) only.
#guard servicesOwed false true == [.emotionalSupport, .adviceAndInformation]
#guard servicesOwed true false == art24Services
#guard servicesOwed false false == []
#guard crossBorderInformationOwed true true

end EuLaw.CriminalProcedure.TerrorismTests
