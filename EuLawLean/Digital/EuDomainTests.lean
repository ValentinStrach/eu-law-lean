import EuLawLean.Digital.EuDomain

/-!
# Tests for Regulation (EU) 2019/517

All cases are hypothetical. Each queue is for one name in Registry receipt order.
The historical tests distinguish the legal EEA extension from EURid's published
operational date. No personal or registration data are used.
-/

namespace EuLaw.Digital.EuDomain.Tests

open EuLaw.Time EuLaw.Institutions EuLaw.Institutions.Languages

/-! ## Arts. 3 and 19 to 22. Three changes of regime -/

#guard entry == ⟨2019, 4, 18⟩
#guard phase ⟨2019, 4, 17⟩ == .beforeEntry
#guard phase entry == .inForceOnly
#guard phase ⟨2019, 10, 18⟩ == .inForceOnly
#guard phase amendment == .amended733
#guard phase ⟨2022, 10, 12⟩ == .amended733
#guard phase application == .current
#guard !predecessorsRepealed ⟨2022, 10, 12⟩
#guard predecessorsRepealed application
#guard transitionOnTime ⟨2021, 10, 11⟩ ⟨2021, 10, 12⟩
#guard !transitionOnTime ⟨2021, 10, 13⟩ ⟨2021, 10, 12⟩
#guard governingContract ⟨2022, 10, 12⟩ == .former
#guard governingContract application == .replacement

/-- Art. 3(a). A dual citizen living in Canada. -/
private def abroad : Party := .person [.outside, .member .ireland] .outside

/-- Art. 3(b). A stateless person resident in Belgium. -/
private def resident : Party := .person [] (.member .belgium)

/-- Art. 3(b). A third-country national with no qualifying residence. -/
private def outsider : Party := .person [.outside] .outside

/-- Art. 3(c). An undertaking with a Spanish establishment and three
connecting offices elsewhere. Establishment is independently verified. -/
private def branch : Party := .undertaking [.member .spain] .outside .outside .outside

#guard !eligible .eu ⟨2019, 10, 18⟩ abroad
#guard eligible .eu ⟨2019, 10, 18⟩ resident
#guard interimRequest .eu amendment abroad true
#guard !interimRequest .eu amendment abroad false
#guard interimRequest .eu ⟨2022, 10, 12⟩ abroad true
#guard !interimRequest .eu application abroad true
#guard basis .eu application abroad == some .citizen
#guard basis .eu application (.person [.member .italy] (.member .france)) == some .citizen
#guard basis .eu application resident == some .resident
#guard !eligible .eea application outsider
#guard !eligible .eu ⟨2019, 10, 18⟩ branch
#guard eligible .eu amendment branch
#guard eligible .eu application branch
#guard eligible .eu entry (.undertaking [.member .spain] .outside (.member .spain) .outside)
#guard !eligible .eu application (.organisation [(.member .italy, false), (.outside, true)])
#guard eligible .eu application (.organisation [(.member .italy, false), (.member .malta, true)])

/-! ## Art. 3 and Art. 20. EEA extension and end of UK transition -/

/-- Art. 20(i). An Icelandic national resident outside the EEA. -/
private def icelander : Party := .person [.iceland] .outside

#guard !eligible .eu application icelander
#guard !eligible .eea ⟨2021, 7, 31⟩ icelander
#guard eligible .eea ⟨2021, 8, 1⟩ icelander
#guard !eligible .eurid ⟨2021, 8, 1⟩ icelander
#guard eligible .eurid ⟨2021, 8, 2⟩ icelander
#guard eligible .eea entry (.person [.outside] .norway)
#guard eligible .eea application (.organisation [(.liechtenstein, true)])
#guard !eligible .eu application (.organisation [(.liechtenstein, true)])
#guard eligible .eea application (.undertaking [.norway] .norway .outside .outside)
#guard !eligible .eea application (.undertaking [.outside] .outside .outside .outside)
#guard basis .eu ⟨2020, 1, 31⟩ (.person [.uk] .uk) == some .citizen
#guard basis .eu ⟨2020, 2, 1⟩ (.person [.uk] .uk) == some .resident
#guard eligible .eea ⟨2020, 12, 31⟩ (.person [.uk] .uk)
#guard !eligible .eea ⟨2021, 1, 1⟩ (.person [.uk] .uk)
#guard eligible .eea ⟨2021, 1, 1⟩ (.person [.uk, .member .ireland] .uk)
#guard eligible .eea application (.person [.uk] (.member .portugal))

/-! ## Art. 4(2)-(3),(6) and Art. 19(1). Continuity, departure and cure -/

/-- Art. 4(3)(b). A holder moved from Belgium to a third country. -/
private def departed : Holding := ⟨.renewed, .person [] .outside, false, false⟩

/-- Art. 4(3)(b). Date of the new review. -/
private def review : Date := ⟨2026, 11, 30⟩

#guard protectedAtHandover true .renewed
#guard !protectedAtHandover true .expired
#guard !protectedAtHandover false .registered
#guard !mayRevoke .eu ⟨2022, 10, 12⟩ departed
#guard lostEligibility .eu application review resident departed.holder
#guard !lostEligibility .eu application review (.person [.member .ireland] .uk) abroad
#guard lostEligibility .eea application review branch (.undertaking [] .outside .outside .outside)
#guard mayRevoke .eu review departed
#guard afterReview .eu review departed false == .renewed
#guard afterReview .eu review departed true == .revoked
#guard !mayRevoke .eu review { departed with holder := resident }
#guard mayRevoke .eu review { departed with holder := resident, registryDebt := true }
#guard mayRevoke .eu review { departed with holder := resident, requestBreach := true }
#guard !mayRevoke .eu review { departed with status := .expired }
#guard !transferGate .eea review outsider
#guard transferGate .eea review icelander

/-! ## Art. 4(4)-(6). Independent routes to relief -/

/-- Art. 4(4). The registrant initially had a legitimate interest but later
used a confusingly similar name in bad faith. ADR has concluded. -/
private def abuse : Dispute := {
  completed := some .adr, protectedRight := true, identicalOrConfusing := true
  holderRight := false, legitimateInterest := true
  badFaithRegistration := false, badFaithUse := true }

#guard disputeGround abuse
#guard !disputeGround { abuse with completed := none }
#guard !disputeGround { abuse with protectedRight := false }
#guard !disputeGround { abuse with identicalOrConfusing := false }
#guard !disputeGround { abuse with badFaithUse := false }
#guard disputeGround { abuse with badFaithUse := false, legitimateInterest := false }
#guard !disputeGround { abuse with
  badFaithUse := false, legitimateInterest := false, holderRight := true }
#guard disputeGround { abuse with
  completed := some .judicial, holderRight := true
  badFaithRegistration := true, badFaithUse := false }
#guard disputeTransfer .eea review abuse true true resident
#guard !disputeTransfer .eea review abuse true true outsider
#guard !disputeTransfer .eea review abuse false true resident
#guard !disputeTransfer .eea review abuse true false resident

/-- Art. 4(5). A qualifying defamation order, initially without notification. -/
private def order : Order := {
  competentCourt := true, qualifyingLaw := true, defamatory := true, stillValid := true }

#guard duties order == ⟨false, false, true⟩
#guard duties { order with notification := .decision } == ⟨true, false, true⟩
#guard duties { order with notification := .final } == ⟨true, true, true⟩
#guard duties { order with competentCourt := false, notification := .final } ==
  ⟨false, false, false⟩
#guard duties { order with qualifyingLaw := false, notification := .final } ==
  ⟨false, false, false⟩
#guard !(duties { order with stillValid := false }).barNewRegistration

/-! ## Art. 1, Art. 4(1)-(2),(5), Art. 6 and Art. 10(e),(i). Receipt order -/

/-- Art. 4(1). The first correct request by an eligible party. -/
private def valid : Request := { applicant := abroad, technicallyCorrect := true }

/-- Art. 4(1). A technically defective request, an ineligible applicant,
a correct one and a later correction of the first request. -/
private def queue : List Request :=
  [{ applicant := resident, technicallyCorrect := false }, { valid with applicant := outsider },
   valid, { valid with applicant := resident }]

#guard allocate .eea review .free {} .publicName true queue == some valid
#guard allocate .eea review .free {} .publicName true queue (.variant true) == some valid
#guard allocate .eea review .free {} .publicName true queue (.variant false) == none
#guard allocate .eea review .free {} .publicName true queue .national == none
#guard allocate .eea ⟨2022, 10, 12⟩ .free {} .publicName true queue == none
#guard allocate .eea review .registered {} .publicName true queue == none
#guard allocate .eea review .renewed {} .publicName true queue == none
#guard allocate .eea review .expired {} .publicName true queue == some valid
#guard allocate .eea review .revoked order .publicName true queue == none
#guard allocate .eea review .revoked { order with stillValid := false }
  .publicName true queue == some valid
#guard allocate .eea review .free {} .closed true queue == none
#guard allocate .eea review .free {} .publicName true [] == none

/-- Art. 6(3)(b). A verified public authority acting for Spain. -/
private def authority : Request :=
  { applicant := .organisation [(.member .spain, true)], technicallyCorrect := true
    actingForState := some (.member .spain) }

/-- Art. 6(3)(b). Hypothetical geographical term reserved for Spain. -/
private def reserved : Access := .statesOnly [.member .spain]

#guard !mayNotify true .free (.prohibited true)
#guard !mayNotify false .registered (.reserved true true)
#guard !mayNotify false .free (.reserved true false)
#guard mayNotify false .free (.reserved true true)
#guard mayNotify false .free (.prohibited true)
#guard specialAuthority (.operations true)
#guard !specialAuthority (.unionBody true false)
#guard allocate .eea review .free {} reserved true (queue ++ [authority]) == some authority
#guard allocate .eea review .free {} reserved false [authority] == none
#guard allocate .eea review .free {} reserved true [{ valid with applicant := branch }] == none
#guard allocate .eea review .free {} (.statesOnly [.norway]) true [authority] == none

/-! ## Arts. 5 and 7 to 12. Registrar and Registry obligations -/

#guard characterRequired review .el true true
#guard !characterRequired review .el true false
#guard reviewChoices .eu review (some (.member .france)) none false == .complies
#guard reviewChoices .eu review none (some .outside) false == .prohibited
#guard reviewChoices .eu review (some .uk) (some (.member .france)) false == .prohibited
#guard reviewChoices .eu review none (some .outside) true == .externalReview
#guard !accreditationComplies true true true false true
#guard parity [⟨1, 2, 3⟩, ⟨1, 2, 3⟩] (some ⟨1, 2, 3⟩)
#guard !parity [⟨1, 2, 3⟩, ⟨1, 2, 3⟩] (some ⟨1, 2, 4⟩)
#guard !parity [⟨1, 2, 3⟩, ⟨2, 2, 3⟩] none

/-- Art. 8(4) and Art. 11. Contract missing only the policy on data checks. -/
private def terms : List Term :=
  [.services, .supervision, .registryObligations, .adr, .requestProcedures,
   .eligibilityChecks, .speculation, .abuse, .timelyBadFaithDetection, .revocation,
   .intellectualProperty, .safeguardedAuthorityAccess, .amendmentProcedure]

#guard missingTerms terms == [.dataChecks]
#guard !validAppointment (.immediate true true) application (some review) 0 terms
#guard validAppointment (.ordinary true true) application (some review) 1 (.dataChecks :: terms)
#guard !validAppointment (.ordinary true false) application (some review) 0 (.dataChecks :: terms)
#guard !validAppointment (.immediate false true) application (some review) 0 (.dataChecks :: terms)
#guard !validAppointment (.immediate true true) application (some review) 2 (.dataChecks :: terms)
#guard !validAppointment (.ordinary true true) application none 0 (.dataChecks :: terms)
#guard registryQualifies .eu review true (.member .belgium) (.member .italy) (.member .france)
#guard !registryQualifies .eu review true (.member .belgium) (.member .italy) .outside
#guard !registryQualifies .eu review false (.member .belgium) (.member .italy) (.member .france)
#guard chargesComply []
#guard !chargesComply [true, false, true]
#guard !ServiceDuties.met ⟨true, true, true, true, false, true, true⟩

/-- Art. 10(h). Friday and Sunday deposits, with a duplicate on Sunday. -/
private def escrow : Escrow :=
  ⟨true, true, true, .member .france, true, [⟨2026, 12, 4⟩, ⟨2026, 12, 6⟩, ⟨2026, 12, 6⟩]⟩

#guard !escrowComplies .eu ⟨2026, 12, 4⟩ 3 escrow
#guard escrowComplies .eu ⟨2026, 12, 4⟩ 3
  { escrow with deposits := ⟨2026, 12, 5⟩ :: escrow.deposits }
#guard missingLanguages review Lang.all == []
#guard missingLanguages review (Lang.all.erase .ga) == [.ga]
#guard auditComplies ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ true true true
#guard !auditComplies ⟨2024, 2, 29⟩ ⟨2026, 3, 1⟩ true true true
#guard !auditComplies ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩ true true false

/-- Art. 12(1)-(2). Accurate and limited registration data with both roles. -/
private def whois : Whois := ⟨true, true, true, true, true, [], true⟩

#guard whois.complies
#guard !Whois.complies { whois with excessiveFields := ["unrelated purchase history"] }
#guard !Whois.complies { whois with relevantAdminContacts := false }
#guard !Whois.complies { whois with gdprCompliant := false }

/-! ## Arts. 16 to 18. Calendar boundaries and scrutiny -/

#guard (Assessment.performance 0).due == ⟨2027, 10, 13⟩
#guard (Assessment.performance 2).due == ⟨2033, 10, 13⟩
#guard assessmentComplies .cooperationAndProcedures ⟨2020, 6, 30⟩ true true
#guard !assessmentComplies .cooperationAndProcedures ⟨2020, 6, 30⟩ true false
#guard assessmentComplies .registryCriteria ⟨2024, 10, 13⟩ false false
#guard !assessmentComplies (.performance 1) ⟨2030, 10, 14⟩ true true
#guard committeeOutcome (allStates.map (fun m => (population2026 m, .inFavour))) == .mustAdopt
#guard committeeOutcome (allStates.map (fun m => (population2026 m, .against))) == .cannotAdopt
#guard submissionInTime [] ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩
#guard !submissionInTime [] ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩
#guard submissionInTime [⟨2026, 6, 15⟩] ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩
#guard !mayMaintainImmediateAct ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ .negative
#guard mayMaintainImmediateAct ⟨2026, 6, 1⟩ ⟨2026, 12, 1⟩ .noOpinion
#guard !mayMaintainImmediateAct ⟨2026, 6, 1⟩ ⟨2026, 12, 2⟩ .positive
#guard delegationEnd 1 == ⟨2029, 4, 17⟩
#guard delegationReportDue.addMonths 9 == delegationEnd 0
#guard !tacitExtension 0 none (some ⟨2024, 1, 17⟩)
#guard tacitExtension 0 (some ⟨2024, 1, 18⟩) none
#guard revocationEffective ⟨2026, 12, 31⟩ none == ⟨2027, 1, 1⟩
#guard revocationEffective ⟨2026, 12, 31⟩ (some ⟨2027, 1, 7⟩) == ⟨2027, 1, 7⟩

/-- Art. 18(6). The four-month anniversary falls on Sunday 31 May. -/
private def notice : Date := ⟨2026, 1, 31⟩

#guard objectionEnd [] notice false false == (Date.mk 2026 3 31).toDays
#guard objectionEnd [] notice true true == (Date.mk 2026 6 1).toDays
#guard !scrutinyCleared [] notice ⟨2026, 3, 31⟩ false false false false true false
#guard scrutinyCleared [] notice ⟨2026, 4, 1⟩ false false false false false false
#guard !scrutinyCleared [] notice ⟨2026, 4, 1⟩ false true false false false false
#guard scrutinyCleared [] notice ⟨2026, 2, 6⟩ true false false false true true
#guard !scrutinyCleared [] notice ⟨2026, 6, 2⟩ true true true false false true

end EuLaw.Digital.EuDomain.Tests
