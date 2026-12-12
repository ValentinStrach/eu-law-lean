import EuLawLean.Transport.DriverDeclarations

/-! # A Polish operator, a posted driver and two French host authorities -/
namespace EuLaw.Transport.DriverDeclarations.Tests

open EuLaw.Time

private def file : PostingFile := ⟨7, 42, .poland, .france⟩
private def company : OperatorSession := ⟨7⟩
private def rival : OperatorSession := ⟨8⟩
private def inspector : Authority := ⟨.france, 1⟩
private def secondInspector : Authority := ⟨.france, 2⟩
private def home : Authority := ⟨.poland, 1⟩
private def data : DeclarationData := ⟨false, false, true, true, true, true, true⟩

-- Art. 5 and Art. 2(1)(4): advance filing can cover the first posting day, including
-- a single day. The alternative home contact is sufficient. The licence is conditional.
#guard entryIntoForce == ⟨2021, 12, 30⟩
#guard canSubmit company file data ⟨2022, 1, 21⟩ ⟨2022, 2, 2⟩ ⟨2022, 2, 2⟩
#guard !canSubmit company file data ⟨2022, 1, 20⟩ ⟨2022, 2, 2⟩ ⟨2022, 2, 2⟩
#guard !canSubmit company file data ⟨2022, 1, 21⟩ ⟨2022, 2, 1⟩ ⟨2022, 2, 1⟩
#guard !canSubmit rival file data ⟨2022, 1, 21⟩ ⟨2022, 2, 2⟩ ⟨2022, 2, 2⟩
#guard !canSubmit company file { data with communityLicenceAvailable := true }
  ⟨2024, 1, 31⟩ ⟨2024, 2, 1⟩ ⟨2024, 7, 31⟩
#guard canSubmit company file { data with communityLicenceAvailable := true, communityLicenceRecorded := true }
  ⟨2024, 1, 31⟩ ⟨2024, 2, 1⟩ ⟨2024, 7, 31⟩
#guard !declarationPeriod ⟨2024, 2, 1⟩ ⟨2024, 8, 1⟩
#guard !declarationPeriod ⟨2024, 2, 30⟩ ⟨2024, 3, 1⟩
#guard receivesDeclaration secondInspector file && !receivesDeclaration home file

private def slip : Document := ⟨.remuneration, 1⟩
private def contract : Document := ⟨.employmentContract, 1⟩
private def secondSlip : Document := ⟨.remuneration, 2⟩
private def payment : Document := ⟨.proofOfPayment, 1⟩
private def additionalInfo : Document := ⟨.transportEvidence, 7⟩
private def ask (a : Authority) (first last day : Date) (ended : Bool := true) :=
  openRequest file a first last day ended [slip, contract]

-- Art. 3(1): the lookback is measured from the date of the control, including leap day.
#guard (ask inspector ⟨2023, 2, 28⟩ ⟨2024, 1, 15⟩ ⟨2024, 2, 29⟩).isSome
#guard (ask inspector ⟨2023, 2, 27⟩ ⟨2024, 1, 15⟩ ⟨2024, 2, 29⟩).isNone
#guard (ask home ⟨2023, 8, 1⟩ ⟨2023, 8, 3⟩ ⟨2024, 2, 29⟩).isNone
#guard (ask inspector ⟨2024, 2, 29⟩ ⟨2024, 2, 29⟩ ⟨2024, 2, 29⟩ false).isNone
#guard (ask inspector ⟨2024, 2, 29⟩ ⟨2024, 2, 29⟩ ⟨2024, 2, 29⟩ true).isSome

private def initial := ask inspector ⟨2024, 2, 1⟩ ⟨2024, 2, 2⟩ ⟨2024, 3, 1⟩
private def oneStage := initial.bind (·.respond company ⟨2024, 3, 4⟩ [slip])
private def added := oneStage.bind (·.addDocuments inspector ⟨2024, 3, 8⟩ [contract, secondSlip])
private def escalate (d : Date) := added.bind (·.seekAssistance inspector d [])
private def assisted := escalate ⟨2024, 5, 6⟩
private def supplied := assisted.bind (·.uploadFromHome home ⟨2024, 5, 10⟩ [secondSlip, additionalInfo])
private def closed := supplied.bind (·.closeAssessed inspector ⟨2024, 5, 20⟩ true 17)

-- Arts. 3(1),(2): the request can be answered in stages, including before a later request.
-- Asking again for the same document changes nothing; a distinct payslip restarts the clock.
#guard (initial.map (·.operatorDeadline [])) == some ⟨2024, 4, 26⟩
#guard (oneStage.map (·.operatorUploads)) == some [(⟨2024, 3, 4⟩, slip)]
#guard (initial.bind (·.respond rival ⟨2024, 3, 4⟩ [slip])).isNone
#guard (initial.bind (·.respond company ⟨2024, 3, 4⟩ [payment])).isNone
#guard (oneStage.bind (·.addDocuments inspector ⟨2024, 3, 8⟩ [contract, slip])).isNone
#guard (added.map (·.operatorDeadline [])) == some ⟨2024, 5, 3⟩
#guard (added.map (·.operatorDeadline [⟨2024, 5, 3⟩])) == some ⟨2024, 5, 6⟩
#guard (escalate ⟨2024, 5, 3⟩).isNone
#guard (added.bind (·.respond company ⟨2024, 3, 12⟩ [contract, secondSlip]) >>=
    (·.seekAssistance inspector ⟨2024, 5, 6⟩ [])).isNone
#guard (assisted.bind (·.assistanceDeadline [])) == some ⟨2024, 6, 10⟩
#guard (assisted.bind (·.assistanceDeadline [⟨2024, 5, 7⟩])) == some ⟨2024, 6, 11⟩

-- Arts. 3(3)–(5): the operator sees the assistance notice and every file provided by the
-- establishment authority; the original host inspector alone records the checked outcome.
#guard (added.bind (·.uploadFromHome home ⟨2024, 3, 12⟩ [contract])).isNone
#guard (assisted.bind (·.uploadFromHome secondInspector ⟨2024, 5, 10⟩ [contract])).isNone
#guard (assisted.bind (·.operatorNotices company ⟨2024, 5, 6⟩)) == some (some ⟨2024, 5, 6⟩, none)
#guard (supplied.map (·.visibleHomeDocuments company)) == some [secondSlip, additionalInfo]
#guard (supplied.map (·.visibleHomeDocuments rival)) == some []
#guard (supplied.bind (·.closeAssessed secondInspector ⟨2024, 5, 20⟩ true 17)).isNone
#guard (supplied.bind (·.closeAssessed inspector ⟨2024, 5, 20⟩ false 17)).isNone
#guard (closed.bind (·.operatorNotices company ⟨2024, 5, 20⟩)) ==
  some (some ⟨2024, 5, 6⟩, some (.assessed ⟨2024, 5, 20⟩ 17))
#guard (closed.bind (·.operatorNotices rival ⟨2024, 5, 20⟩)).isNone
#guard (closed.bind (·.respond company ⟨2024, 6, 1⟩ [contract])).isNone
#guard (added.bind (·.closureOn ⟨2026, 2, 28⟩)).isNone
#guard (added.bind (·.closureOn ⟨2026, 3, 1⟩)) == some (.automatic ⟨2026, 3, 1⟩)
#guard (added.bind (·.addDocuments inspector ⟨2026, 3, 1⟩ [payment])).isNone

-- Art. 4: a declaration's clock, the open request's clock and retention of documents after
-- actual closure are distinct. A later manual closure cannot supplant an automatic one.
#guard retentionControls .driverPersonalData true == (false, true)
#guard retentionControls .operatorAccount false == (true, false)
#guard declarationAutoDeletionDue true ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩
#guard !declarationAutoDeletionDue true ⟨2024, 2, 29⟩ ⟨2026, 2, 27⟩
#guard !declarationAutoDeletionDue false ⟨2024, 2, 29⟩ ⟨2026, 2, 28⟩
#guard (closed.map (·.operatorDocumentAvailable slip ⟨2024, 3, 3⟩ true)) == some false
#guard (closed.map (·.operatorDocumentAvailable slip ⟨2024, 3, 4⟩ true)) == some true
#guard (closed.map (·.operatorDocumentAvailable slip ⟨2025, 5, 19⟩ true)) == some true
#guard (closed.map (·.operatorDocumentAvailable slip ⟨2025, 5, 19⟩ false)) == some false
#guard (closed.map (·.operatorDocumentAvailable slip ⟨2025, 5, 20⟩ true)) == some false
#guard (added.map (·.operatorDocumentAvailable slip ⟨2027, 2, 28⟩ true)) == some true
#guard (added.map (·.operatorDocumentAvailable slip ⟨2027, 3, 1⟩ true)) == some false

end EuLaw.Transport.DriverDeclarations.Tests
