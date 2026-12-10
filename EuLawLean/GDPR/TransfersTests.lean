import EuLawLean.GDPR.Transfers
import EuLawLean.GDPR.DPIA
import EuLawLean.GDPR.OneStopShop

/-!
# Concrete cases for Chapter V transfers, DPIAs and the one-stop-shop

Checked at build time with `#guard`. Facts that the model takes as inputs (a positive transfer
impact assessment, "large scale", "substantially affects") are stated in each case.
-/

namespace EuLaw.GDPR.TransfersTests

open EuLaw.Time

/-! ## Transfers (Chapter V) -/

section Transfers
open EuLaw.GDPR.Transfers

/-- A French retailer sends customer data to its Japanese logistics partner, a business operator
    subject to the APPI, on 10 December 2026. -/
def toJapan : Transfer := { destination := .japan, date := ⟨2026, 12, 10⟩ }
#guard transferLawful toJapan
#guard ground toJapan == some (.adequacy "Commission Implementing Decision (EU) 2019/419")
-- Outside the scope of the APPI decision (for example a recipient not covered by the
-- Supplementary Rules), adequacy does not help.
#guard !transferLawful { toJapan with importer := { withinScope := false } }

/-- To a US cloud provider certified under the Data Privacy Framework. -/
def toUSCertified : Transfer :=
  { destination := .unitedStates, importer := { dpfCertified := true }, date := ⟨2026, 12, 10⟩ }
#guard ground toUSCertified == some (.adequacy "Commission Implementing Decision (EU) 2023/1795")
-- Before the DPF decision (10 July 2023), the same transfer had no adequacy ground.
#guard !transferLawful { toUSCertified with date := ⟨2023, 7, 9⟩ }

/-- To a US company not certified under the DPF: SCCs are needed, with a positive assessment. -/
def toUSNotCertified : Transfer := { destination := .unitedStates, date := ⟨2026, 12, 10⟩ }
#guard !transferLawful toUSNotCertified
#guard !transferLawful { toUSNotCertified with safeguards := [.commissionSCCs] }
#guard ground
  { toUSNotCertified with
    safeguards := [.commissionSCCs], tia := .equivalentWithSupplementaryMeasures }
  == some .safeguards
-- An assessment that the destination is not essentially equivalent stops the transfer.
#guard !transferLawful
  { toUSNotCertified with safeguards := [.commissionSCCs], tia := .notEquivalent }

/-- An Indian IT service provider under the 2021 SCCs, with a positive transfer impact
    assessment. -/
def toIndiaSCCs : Transfer :=
  { destination := .other "India", date := ⟨2026, 12, 10⟩, safeguards := [.commissionSCCs],
    tia := .essentiallyEquivalent }
#guard ground toIndiaSCCs == some .safeguards
-- Binding corporate rules not yet approved (Art. 47(1)) are not a safeguard.
#guard !transferLawful { toIndiaSCCs with safeguards := [.bindingCorporateRules false] }
#guard transferLawful { toIndiaSCCs with safeguards := [.bindingCorporateRules true] }
-- Ad hoc clauses need the authorisation of the supervisory authority (Art. 46(3)(a)).
#guard !transferLawful { toIndiaSCCs with safeguards := [.adHocClauses false] }

/-- A one-off transfer to a hotel in a country without adequacy, with the traveller's explicit
    consent after being informed of the risks. -/
def oneOffConsent : Transfer :=
  { destination := .other "Kenya", date := ⟨2026, 12, 10⟩,
    derogations := [.explicitConsent true] }
#guard ground oneOffConsent == some (.derogation (.explicitConsent true))
#guard art49Available oneOffConsent
-- Consent without information on the risks is not enough (Art. 49(1)(a)).
#guard !transferLawful { oneOffConsent with derogations := [.explicitConsent false] }
-- A public authority exercising public powers cannot rely on consent (Art. 49(3)).
#guard !transferLawful { oneOffConsent with publicAuthorityPowers := true }
-- But it can on important public interest recognised in law (Art. 49(1)(d), (4)).
#guard transferLawful
  { oneOffConsent with publicAuthorityPowers := true, derogations := [.publicInterest true] }
-- With adequacy, the ground is Art. 45, not the derogation (order of precedence).
#guard ground { oneOffConsent with destination := .brazil } ==
  some (.adequacy "Commission Implementing Decision (EU) 2026/179")

/-- The compelling legitimate interests derogation, all conditions met. -/
def compelling : CompellingInterests :=
  { notRepetitive := true, limitedNumberOfDataSubjects := true,
    compellingAndNotOverridden := true, assessedWithSuitableSafeguards := true,
    authorityInformed := true, dataSubjectInformed := true }
#guard ground { destination := .other "X", date := ⟨2026, 12, 10⟩, compelling := some compelling }
  == some .compellingInterests
-- Not if the authority was not informed.
#guard !transferLawful
  { destination := .other "X", date := ⟨2026, 12, 10⟩,
    compelling := some { compelling with authorityInformed := false } }

-- Art. 48: a foreign court order alone, even based on an MLAT, is not a ground of transfer.
#guard !transferLawful { toUSNotCertified with foreignOrder := some { internationalAgreement := true } }

end Transfers

/-! ## DPIA (Arts. 35 and 36) -/

section DPIA
open EuLaw.GDPR.DPIA

/-- A hospital network processing health records of a whole region: Art. 35(3)(b). -/
def healthRecords : Processing :=
  { art35_3 := [.b_largeScaleSpecial], criteria := [.sensitiveData, .largeScale] }
#guard dpiaRequired {} healthRecords
-- Even if the authority's exemption list were to mention it, Art. 35(3) prevails.
#guard dpiaRequired { notRequired := fun _ => true } healthRecords
-- Art. 35(10): a legal basis in national law with a general impact assessment.
#guard !dpiaRequired {} { healthRecords with art35_10 := true }
#guard dpiaRequired {} { healthRecords with art35_10 := true, art35_10MemberStateRequires := true }

/-- A municipality's CCTV network covering a public square: Art. 35(3)(c). -/
def publicCCTV : Processing :=
  { art35_3 := [.c_publicMonitoring], criteria := [.systematicMonitoring, .largeScale] }
#guard dpiaRequired {} publicCCTV

/-- A small association's email newsletter: no Art. 35(3) case, no WP248 criterion. -/
def smallNewsletter : Processing := {}
#guard !dpiaRequired {} smallNewsletter
-- One criterion alone (for example innovative technology) does not trigger the rule of thumb.
#guard !dpiaRequired {} { criteria := [.innovativeTechnology] }
-- Two criteria do.
#guard dpiaRequired {} { criteria := [.evaluationScoring, .vulnerableSubjects] }
-- A national list (Art. 35(4)) can require one anyway; an exemption list (Art. 35(5)) can
-- displace the rule of thumb.
#guard dpiaRequired { required := fun _ => true } smallNewsletter
#guard !dpiaRequired { notRequired := fun _ => true }
  { criteria := [.evaluationScoring, .vulnerableSubjects] }

-- Prior consultation only with a residual high risk.
#guard priorConsultationRequired (some { residualHighRisk := true })
#guard !priorConsultationRequired (some { residualHighRisk := false })
#guard !priorConsultationRequired none

end DPIA

/-! ## One-stop-shop -/

section OneStopShop
open EuLaw.GDPR.OneStopShop

/-- A social network with its EU headquarters (central administration and decisions on purposes
    and means) in Ireland, a sales office in France, and users across the Union. -/
def socialNetwork : Organisation :=
  { establishments := [
      { state := .IE, centralAdministration := true, decidesPurposesAndMeans := true },
      { state := .FR } ] }

def userProfiling : Processing :=
  { inContextOf := [.IE], substantiallyAffects := [.FR, .DE, .IE] }

#guard crossBorder userProfiling
#guard leadAuthority socialNetwork userProfiling == some .IE
-- A complaint lodged in France about the cross-border processing goes to the Irish lead.
#guard handlingAuthority socialNetwork userProfiling { lodgedWith := .FR } == .IE
-- A complaint about the French sales office's own employees only (Art. 56(2)): handled in
-- France, unless the lead decides within three weeks to handle it (Art. 56(3)).
#guard handlingAuthority socialNetwork userProfiling { lodgedWith := .FR, localOnly := true } == .FR
#guard handlingAuthority socialNetwork userProfiling
  { lodgedWith := .FR, localOnly := true, leadHandles := some true } == .IE
-- Informed on Monday 1 March 2027: three weeks, Monday 22 March 2027.
#guard Date.ofDays (localCaseDecisionDeadline [] ⟨2027, 3, 1⟩) == ⟨2027, 3, 22⟩

-- If decisions on purposes and means were taken in Germany, the main establishment moves there.
#guard mainEstablishment { establishments := [{ state := .IE, centralAdministration := true },
  { state := .DE, decidesPurposesAndMeans := true }] } == some .DE
-- A purely French processing with French users only is not cross-border: no lead authority.
#guard leadAuthority socialNetwork { inContextOf := [.FR], substantiallyAffects := [.FR] } == none

-- Art. 60: Irish draft decision on Monday 3 May 2027, a French objection on 25 May (in time).
def draft : DraftRound := { submitted := ⟨2027, 5, 3⟩, objections := [⟨2027, 5, 25⟩] }
#guard Date.ofDays (objectionDeadline [] draft.submitted false) == ⟨2027, 5, 31⟩
#guard roundOutcome [] draft == .referral
#guard roundOutcome [] { draft with leadFollows := true } == .revisedDraft
-- An objection on 1 June is late: all are bound by the draft (Art. 60(6)).
#guard roundOutcome [] { draft with objections := [⟨2027, 6, 1⟩] } == .agreed
-- Regulation 2025/2518, Art. 27(1): revised draft or referral by Tuesday 31 August 2027.
#guard (revisedOrReferralDeadline [] draft).map Date.ofDays == some ⟨2027, 8, 31⟩
-- Before the Regulation applies, no such deadline.
#guard revisedOrReferralDeadline [] { draft with submitted := ⟨2027, 1, 4⟩ } == none

-- Complaint lodged in France on Monday 3 May 2027, received by the Irish authority the same day:
-- competence confirmed by Monday 14 June 2027 (Art. 4(6) of Regulation 2025/2518), draft
-- decision within 15 months of confirmation on 14 June: 14 September 2028.
#guard (competenceDeadline [] ⟨2027, 5, 3⟩ ⟨2027, 5, 3⟩).map Date.ofDays == some ⟨2027, 6, 14⟩
#guard (draftDecisionDeadline [] { opened := ⟨2027, 5, 3⟩, competenceConfirmed := ⟨2027, 6, 14⟩ }).map
  Date.ofDays == some ⟨2028, 9, 14⟩
#guard draftDecisionDeadline [] { opened := ⟨2026, 12, 10⟩, competenceConfirmed := ⟨2027, 1, 4⟩ }
  == none

end OneStopShop

end EuLaw.GDPR.TransfersTests
