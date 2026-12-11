import EuLawLean.Budget.OnTheSpotChecks

/-!
# Regulation (Euratom, EC) No 2185/96: tests with stylised cases

Every case is invented: dates, operators and projects are not those of any real check.
-/

namespace EuLaw.Budget.OnTheSpotChecksTests

open EuLaw.Time EuLaw.Budget.OnTheSpotChecks
open EuLaw.Budget.FinancialInterests (Operator)

/-! ## Art. 10: dates -/

#guard entryIntoForce == ⟨1996, 11, 18⟩
#guard applicationDate == ⟨1997, 1, 1⟩

/-! ## Art. 2: grounds -/

/-- Art. 2: a carousel fraud with operators in three Member States. -/
def carousel : Grounds := { transnational := true, operatorsInSeveralStates := true }
#guard carousel.any
-- A serious domestic irregularity in structural funds.
#guard ({ serious := true } : Grounds).any
-- Weak national controls in a particular case.
#guard ({ strengtheningRequired := true } : Grounds).any
-- A small domestic irregularity, no request: no ground.
#guard !({} : Grounds).any

/-! ## Art. 5: targets -/

/-- Art. 5: a farmer who committed an irregularity. -/
def farmer : Operator := { legalCapacity := true, role := .committed }
/-- Art. 5: an unconnected person. -/
def bystander : Operator := { legalCapacity := true, role := .unconnected }
#guard (Target.suspected farmer true).permitted
#guard !(Target.suspected farmer false).permitted
#guard !(Target.suspected bystander true).permitted
-- The supplier of a suspected beneficiary holds the invoices.
#guard (Target.otherConcerned true true).permitted
#guard !(Target.otherConcerned false true).permitted
#guard accessOwed .meansOfTransport true
#guard !accessOwed .premises false

/-! ## Arts. 2 to 6: the check -/

/-- Art. 4: a complete notice a week ahead. -/
def notice : Notice :=
  { day := ⟨2027, 5, 3⟩, object := true, purpose := true, legalBasis := true, enoughTimeForHelp := true }

/-- Art. 6(1): complete credentials. -/
def creds : Credentials := { writtenAuthorisation := true, subjectMatterDocument := true }

/-- Arts. 2 to 6: a lawful check. -/
def check : Check :=
  { day := ⟨2027, 5, 10⟩, grounds := carousel, target := .suspected farmer true, notice := some notice, credentials := creds }

#guard check.lawful
/-- Art. 10: the same check in 1996, before the Regulation applied. -/
def check1996 : Check := { check with day := ⟨1996, 12, 2⟩, notice := some { notice with day := ⟨1996, 11, 25⟩ } }
#guard !check1996.lawful
/-- Art. 4: notice given on the day of the check. -/
def lateNotice : Check := { check with notice := some { notice with day := ⟨2027, 5, 10⟩ } }
#guard !lateNotice.lawful
/-- Art. 4: notice silent on the legal basis. -/
def noBasis : Check := { check with notice := some { notice with legalBasis := false } }
#guard !noBasis.lawful
/-- Art. 3: a sectoral check on the same facts is running. -/
def parallel : Check := { check with concurrent := { sectoralSameTime := true } }
#guard !parallel.lawful
/-- Art. 3: a national inspection was taken into account. -/
def withNational : Check := { check with concurrent := { nationalInspections := true } }
#guard withNational.lawful
/-- Art. 6(1): no subject-matter document. -/
def noDoc : Check := { check with credentials := { creds with subjectMatterDocument := false } }
#guard !noDoc.lawful
/-- Art. 2: no ground at all. -/
def noGround : Check := { check with grounds := {} }
#guard !noGround.lawful
#guard joint true
#guard !assistanceAllowed false true

/-! ## Art. 7: access -/

/-- Art. 7(1): national law shields computer data from national inspectors. -/
def national (i : Item) : Bool := i != .computerData
/-- Art. 7(1): items the check requires. -/
def needed (i : Item) : Bool := i == .computerData || i == .professionalBooks
#guard commissionAccess national needed .professionalBooks
#guard !commissionAccess national needed .computerData
#guard !commissionAccess national needed .samples
#guard Item.all.length == 8
#guard precautionaryMeasuresDue true true
#guard !precautionaryMeasuresDue true false

/-! ## Art. 8: confidentiality and reports -/

/-- Art. 8(1): communication to an auditor with need to know. -/
def toAuditor : Disclosure := { recipientInInstitutionsOrStates := true, needToKnow := true, forProtection := true }
#guard toAuditor.permitted
#guard !({ toAuditor with needToKnow := false } : Disclosure).permitted
/-- Art. 8(1): an observer's State uses information for a tax case. -/
def taxUse : Disclosure := { toAuditor with forProtection := false, observerInformation := true }
#guard !taxUse.permitted
#guard ({ taxUse with agreementOfOrigin := true } : Disclosure).permitted
#guard mustReport false == ["result"]
#guard mustReport true == ["fact or suspicion of irregularity", "result"]
/-- Art. 8(3): a report following national procedure. -/
def report : Report := { followsNationalProcedure := true, materialAnnexed := true }
#guard report.admissible
#guard ({ report with joint := true } : Report).admissible
#guard !({ report with joint := true } : Report).countersignatureInOrder
#guard ({ report with joint := true, countersignatureSought := true } : Report).countersignatureInOrder
#guard !({ report with materialAnnexed := false } : Report).admissible

/-! ## Art. 9: resistance -/

#guard nationalAssistanceDue (.suspected farmer true) true
#guard !nationalAssistanceDue (.suspected farmer true) false
#guard !nationalAssistanceDue (.suspected bystander true) true

end EuLaw.Budget.OnTheSpotChecksTests
