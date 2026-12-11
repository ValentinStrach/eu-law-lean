import EuLawLean.CivilJustice.AntiSLAPP

/-!
# Anti-SLAPP Directive 2024/1069: tests

Typical strategic lawsuits against journalists, NGOs and researchers. Parties are fictitious.
-/

namespace EuLaw.CivilJustice.AntiSLAPP.Tests

open EuLaw.CivilJustice.AntiSLAPP
open EuLaw.CivilJustice.BrusselsIa (Country Person)
open EuLaw.Time

-- Fixtures

def journalistDE : Person := .natural .DE
def journalistMT : Person := .natural .MT
def companyMT : Person := .legal .MT .MT .MT
def companyMixed : Person := .legal .MT .MT .IT
def usCompany : Person := .legal .US .US .US
def ngoPL : Person := .legal .PL .PL .PL

-- A Maltese company sues a German journalist in Malta
def caseA : Proceedings :=
  { matter := .civilCommercial, forum := .MT, claimant := companyMT, defendant := journalistDE,
    otherElementsOnlyInForum := true, onAccountOfPublicParticipation := true }

-- Purely domestic Maltese defamation action
def caseB : Proceedings := { caseA with defendant := journalistMT }

-- Domestic parties, but the article was published and read abroad (element abroad)
def caseC : Proceedings := { caseB with otherElementsOnlyInForum := false }

-- Company with its principal place of business in Italy sues a Maltese journalist in Malta
def caseD : Proceedings := { caseB with claimant := companyMixed }

-- Same as caseA, but brought in Denmark and in criminal proceedings
def caseDK : Proceedings := { caseA with forum := .DK, defendant := journalistMT }
def caseCrim : Proceedings := { caseA with matter := .criminal }

-- Ireland takes part (recital 54)
def caseIE : Proceedings := { caseA with forum := .IE }

-- Member States bound (Art. 24, recitals 53 and 54)
#guard bound .DE && bound .IE && bound .MT
#guard !bound .DK && !bound .US && !bound .UK

-- Scope and cross-border implications (Arts. 2 and 5)
#guard caseA.crossBorder && caseA.safeguardsAvailable
#guard !caseB.crossBorder && !caseB.safeguardsAvailable
#guard caseC.crossBorder && caseC.safeguardsAvailable
#guard caseD.crossBorder
#guard !caseDK.applies
#guard !caseCrim.applies
#guard caseIE.applies
#guard Matter.otherCivil.inScope && !Matter.arbitration.inScope
#guard !Matter.revenueCustomsAdministrative.inScope && !Matter.actaIureImperii.inScope

-- Public participation (Art. 4(1) and (2))
def article : Conduct :=
  { kind := .statement, freedom := some .expressionInformation,
    publicMayLegitimatelyTakeInterest := true, areas := [.corruptionFraud] }
def research : Conduct := { article with kind := .linkedAction, areas := [] }
def gossip : Conduct := { article with publicMayLegitimatelyTakeInterest := false }
#guard article.isPublicParticipation
#guard research.isPublicParticipation
#guard !gossip.isPublicParticipation
#guard !({ article with freedom := none } : Conduct).isPublicParticipation

-- Abuse (Art. 4(3))
def abuse : AbuseFacts :=
  { genuine := false, mainPurposeSuppression := true, unfoundedClaims := true,
    imbalanceOfPower := true, indications := [.disproportionateClaim, .multipleProceedings] }
def honest : AbuseFacts := { abuse with genuine := true }
#guard abuse.abusive
#guard !honest.abusive
#guard ({ abuse with imbalanceOfPower := false, indications := [] } : AbuseFacts).abusive

-- Safeguards and their treatment (Arts. 6 and 7)
#guard canApply caseA .security && canApply caseA .earlyDismissal && canApply caseA .remedies
#guard !canApply caseB .security
#guard Safeguard.security.treatment == .accelerated
#guard Safeguard.earlyDismissal.treatment == .accelerated
#guard Safeguard.remedies.treatment == .acceleratedWherePossible
#guard !Safeguard.security.exOfficioPermitted && Safeguard.remedies.exOfficioPermitted

-- Withdrawal does not affect remedies (Art. 8)
#guard remediesAfter caseA ⟨true, true⟩

-- Support by NGOs (Art. 9)
#guard supportAdmissible true .supportDefendant true
#guard !supportAdmissible true .supportDefendant false
#guard supportAdmissible true .provideInformation false
#guard !supportAdmissible false .provideInformation true

-- Security: EUR 20 000 costs, EUR 30 000 lawyers, EUR 50 000 damages (Art. 10)
def estimate : CostEstimate := ⟨2000000, 3000000, 5000000⟩
#guard maxSecurity estimate false == 5000000
#guard maxSecurity estimate true == 10000000
#guard maySecurity caseA && !maySecurity caseB

-- Early dismissal and burden of proof (Arts. 11 to 13)
def applied : DismissalFacts := ⟨true, false, false, false⟩
def substantiated : DismissalFacts := ⟨true, true, false, false⟩
def exOfficio : DismissalFacts := ⟨false, false, true, true⟩
#guard mayDismissEarly caseA applied
#guard !mayDismissEarly caseA substantiated
#guard mayDismissEarly caseA exOfficio
#guard !mayDismissEarly caseA { exOfficio with exOfficioAllowed := false }
#guard !mayDismissEarly caseB applied
#guard burdenOfProof == .claimant
#guard substantiationBy true == some .claimant && substantiationBy false == none
#guard DismissalDecision.granted.appealRequired && !DismissalDecision.refused.appealRequired

-- Award of costs (Art. 14): EUR 5 000 court fees, EUR 40 000 lawyers
def plain : LegalCosts := ⟨500000, 4000000, none, none⟩
def table : LegalCosts := { plain with feeTableCap := some 1500000 }
def excessive : LegalCosts := { table with nonExcessiveCap := some 3000000 }
#guard costsAward caseA abuse plain == 4500000
#guard table.withinFeeTable == 1500000 && table.otherMeans == 2500000
#guard costsAward caseA abuse table == 4500000
#guard excessive.recoverableLegalRep == 3000000 && excessive.otherMeans == 1500000
#guard costsAward caseA abuse excessive == 3500000
#guard costsAward caseA honest plain == 0
#guard costsAward caseB abuse plain == 0

-- Penalties (Art. 15)
#guard mayImpose caseA abuse false .penalty
#guard !mayImpose caseA abuse false .publication
#guard mayImpose caseA abuse true .publication
#guard !mayImpose caseA honest true .penalty
#guard measureAddressee == .claimant

-- Third-country judgment against a Polish NGO (Art. 16)
def usJudgment : ThirdCountryJudgment :=
  { court := .US, matter := .civilCommercial, defendant := ngoPL,
    againstPublicParticipation := true, unfoundedOrAbusiveThere := true }
#guard mustRefuseRecognition .PL usJudgment
#guard mustRefuseRecognition .DE usJudgment
#guard !mustRefuseRecognition .DK usJudgment
#guard !mustRefuseRecognition .PL { usJudgment with court := .FR }
#guard !mustRefuseRecognition .PL { usJudgment with unfoundedOrAbusiveThere := false }
#guard !mustRefuseRecognition .PL { usJudgment with defendant := .natural .CH }

-- Compensation claim at the domicile (Art. 17)
def usCase : ThirdCountryProceedings :=
  { court := .US, matter := .civilCommercial, claimant := usCompany, defendant := ngoPL,
    abusive := true, pending := true }
#guard (art17Fora usCase).contains .PL && (art17Fora usCase).all (· == .PL)
#guard art17Exercisable usCase false .PL
#guard !art17Exercisable usCase true .PL
#guard art17Exercisable { usCase with pending := false } true .PL
#guard !art17Exercisable usCase false .DE
#guard art17Fora { usCase with claimant := companyMT } == []
#guard art17Fora { usCase with defendant := .legal .PL .DK .DE } == [.PL, .DE]
#guard art17Fora { usCase with abusive := false } == []

-- Dates (Arts. 18, 21, 22 and 23)
#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == inForce
#guard conventionUnaffected ⟨2010, 1, 1⟩
#guard !conventionUnaffected ⟨2025, 1, 1⟩
#guard transposedInTime ⟨2026, 5, 7⟩ && !transposedInTime ⟨2026, 5, 8⟩
#guard reportDue 0 == ⟨2031, 5, 7⟩ && reportDue 1 == ⟨2036, 5, 7⟩
#guard mustPublishJudgment .highest true true && !mustPublishJudgment .firstInstance true true
#guard !mustPublishJudgment .appeal false true
#guard dataItems.length == 3

-- Minimum harmonisation (Art. 3)
#guard nationalLevelOk 2 3 3 true
#guard !nationalLevelOk 2 3 2 true
#guard nationalLevelOk 2 3 2 false
#guard !nationalLevelOk 2 1 1 false

end EuLaw.CivilJustice.AntiSLAPP.Tests
