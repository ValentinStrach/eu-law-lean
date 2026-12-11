import EuLawLean.InternalMarket.Accreditation

/-!
# Regulation (EC) No 765/2008 (accreditation and CE marking): tests

Realistic cases run through `EuLaw.InternalMarket.Accreditation`: national accreditation
bodies, cross-border accreditation under Art. 7, the facts of Analisi G. Caracciolo (C-142/20),
CE marking under Art. 30 and Annex II, and the transitional certificates of Art. 39.
-/

namespace EuLaw.InternalMarket.AccreditationTests

open EuLaw.Time EuLaw.InternalMarket.Accreditation

/-! ## Dates (Art. 44) -/

-- Art. 44: published 13 August 2008, in force 2 September 2008, applicable 1 January 2010.
#guard inForce == ⟨2008, 9, 2⟩
#guard decide (inForce < applicationDate)

/-! ## Definitions (Art. 2) -/

-- Art. 2(3): a retailer that has goods made under its own brand is a manufacturer.
#guard isManufacturer true true
-- Art. 2(3): a contract manufacturer producing for another brand is not.
#guard !isManufacturer true false
-- Art. 2(7): importers and distributors are economic operators.
#guard Role.isEconomicOperator .importer && Role.isEconomicOperator .distributor
#guard !Role.isEconomicOperator .other

/-! ## Single national accreditation body (Art. 4) -/

-- A typical body: public authority activity, not for profit, member of EA.
def nab : NationalBody := { id := 1 }
#guard nab.meetsArt4
-- Art. 4(8): a body that also runs a testing laboratory breaches Art. 4.
#guard !({ nab with offersConformityAssessment := true } : NationalBody).meetsArt4
-- Art. 4(8): consultancy services are forbidden.
#guard !({ nab with consultancy := true } : NationalBody).meetsArt4
-- Art. 4(10): membership of EA is required.
#guard !({ nab with memberOfRecognisedBody := false } : NationalBody).meetsArt4

-- Art. 4(1): one body is fine; Art. 4(2): none with recourse is fine; two bodies are not.
#guard ({ appointed := [nab] } : MemberStateSetup).compliesArt4_1
#guard ({ appointed := [], recourse := true } : MemberStateSetup).compliesArt4_1
#guard !({ appointed := [nab, { id := 2 }] } : MemberStateSetup).compliesArt4_1

/-! ## Accreditation process (Art. 5) -/

-- Art. 5(1): a competent laboratory receives a certificate.
#guard evaluate true == .issued
#guard evaluate false == .none
-- Art. 5(4): after a serious breach, suspension is lawful and keeping the certificate is not.
#guard measureLawful false true .suspended
#guard !measureLawful false true .issued
-- Art. 5(4): without any ground, the certificate may simply be kept.
#guard measureLawful false false .issued
-- Art. 5(5): the absence of a decision can be appealed.
#guard appealable .noDecision

/-! ## Cross-border accreditation (Art. 7) -/

-- Normal case: a body established in a Member State with a full national body asks that body.
def homeFull : HomeSituation := {}
#guard mayRequest homeFull .homeBody
#guard !mayRequest homeFull .otherNationalBody

-- Art. 7(1)(a): the Member State has no national body and no recourse.
def noBody : HomeSituation := { hasNationalBody := false }
#guard grounds noBody == [.noNationalBody]
#guard mayRequest noBody .otherNationalBody
-- Art. 4(2): the Member State has recourse to a neighbour's body; the request goes there.
def withRecourse : HomeSituation := { hasNationalBody := false, recourse := true }
#guard mayRequest withRecourse .recourseBody
#guard !mayRequest withRecourse .otherNationalBody

-- Art. 7(1)(b): the home body does not accredit the activity (e.g. a niche calibration field).
def notCovered : HomeSituation := { coversActivity := false }
#guard grounds notCovered == [.activityNotCovered]
#guard mayRequest notCovered .otherNationalBody
-- Art. 7(2): in that case the home body must be informed.
#guard mustInformHomeBody .activityNotCovered

-- Art. 7(1)(c): the home body has not passed peer evaluation for the activity.
def notPeer : HomeSituation := { peerEvaluated := false }
#guard grounds notPeer == [.noPeerEvaluation]
#guard mayRequest notPeer .otherNationalBody

-- Art. 7(2): in case (a) there is no home body to inform.
#guard !mustInformHomeBody .noNationalBody

-- C-142/20 (Analisi G. Caracciolo): a body seated in a third State cannot accredit an Italian
-- laboratory, even if equivalent under a mutual recognition arrangement.
#guard !mayRequest homeFull (.thirdStateBody true)
#guard !mayRequest noBody (.thirdStateBody true)
#guard !mayRequest homeFull .otherBody

-- Art. 7(3): the requesting body issues the certificate.
#guard certificateIssuer 1 2 == 1
-- Art. 6(3): operating abroad at the request of the other State's body.
#guard mayOperateAcrossBorder homeFull true
#guard !mayOperateAcrossBorder homeFull false

/-! ## Arts. 8 to 11 -/

#guard ({} : Art8).met
-- Art. 8 point 11: no audited accounts, so Art. 9(1) corrective action is required.
#guard correctiveActionRequired { auditedAccounts := false }
-- Art. 10(3): with an illustrative interval of 48 months (the Regulation sets none).
#guard peerEvaluationDue ⟨2022, 3, 15⟩ 48 == ⟨2026, 3, 15⟩
-- Art. 11: presumption only after successful peer evaluation.
#guard presumedArt8 true true
#guard !presumedArt8 false true
#guard mustAcceptCertificate true

/-! ## Recognised body (Art. 14) -/

#guard ea.recognisable
#guard firstRecognised true == some "European cooperation for accreditation"
#guard firstRecognised false == none
-- Art. 14(5): two recognised bodies at once are not allowed.
#guard recognitionsValid [ea]
#guard !recognitionsValid [ea, { name := "Rival body" }]
-- Annex I point 1: a body established outside the Union cannot be recognised.
#guard !({ name := "Outside", establishedInUnion := false } : CandidateBody).recognisable

/-! ## CE marking (Art. 30, Annex II) -/

-- A toy under the Toy Safety Directive, 5 mm marking affixed by the manufacturer.
def toy : CEAffixing := {}
#guard toy.lawful
-- The authorised representative may affix it too.
#guard ({ affixedBy := .authorisedRepresentative } : CEAffixing).lawful
-- Art. 30(1): a distributor may not.
#guard !({ affixedBy := .distributor } : CEAffixing).lawful
-- Art. 30(2): a CE marking on furniture, for which no harmonisation legislation provides it.
#guard !({ legislationProvidesCE := false } : CEAffixing).lawful
-- Annex II(3): a 4 mm marking with no specific dimensions is too small.
#guard !({ heightTenthMm := 40 } : CEAffixing).lawful
-- Annex II(3): specific legislation may set other dimensions.
#guard ({ heightTenthMm := 40, specificMinTenthMm := some 30 } : CEAffixing).lawful
-- Annex II(2): distorted proportions.
#guard !({ proportionsRespected := false } : CEAffixing).lawful
-- Art. 30(5): a "China Export" style logo likely to mislead about the CE marking.
#guard !({ misleadingMarking := true } : CEAffixing).lawful
-- Art. 30(4): a private "EU conformity" seal claiming the same attestation.
#guard !({ rivalConformityMarking := true } : CEAffixing).lawful
-- Art. 30(3): the manufacturer is responsible even when its representative affixes it.
#guard responsibleForConformity { affixedBy := .authorisedRepresentative } == .manufacturer

/-! ## Financing (Arts. 32, 33, 35) -/

#guard eligible true true .a
#guard !eligible true false .a
#guard !eligible false true .b
#guard eligible false false .g
#guard !callRequired true
#guard callRequired false

/-! ## Transitional certificates (Art. 39) -/

-- Issued in 2008 with expiry in 2013: valid in 2012.
#guard transitionalValid ⟨2008, 6, 1⟩ ⟨2013, 6, 1⟩ ⟨2012, 1, 1⟩
-- Issued in 2009 with expiry in 2016: no longer valid in 2015.
#guard !transitionalValid ⟨2009, 6, 1⟩ ⟨2016, 6, 1⟩ ⟨2015, 1, 1⟩
#guard transitionalValid ⟨2009, 6, 1⟩ ⟨2016, 6, 1⟩ ⟨2014, 12, 31⟩
-- A certificate issued after 1 January 2010 is not a transitional certificate.
#guard !transitionalValid ⟨2010, 6, 1⟩ ⟨2016, 6, 1⟩ ⟨2012, 1, 1⟩

end EuLaw.InternalMarket.AccreditationTests
