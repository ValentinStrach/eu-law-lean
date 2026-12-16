import EuLawLean.Chemicals.SameBiocidalProducts

/-!
# Tests: Regulation (EU) No 414/2013 on same biocidal products

Concrete cases for the same-product relation (Art. 1), the content of applications and their
validation (Arts. 2, 3 and 4), the receiving authority per route (Arts. 3, 4 and 4a), the
deadlines (Arts. 5, 6 and 6a), the opinion (Art. 6(2)), the authorisation (Art. 7) and entry
into force (Art. 8).
-/

namespace EuLaw.Chemicals.SameBiocidalProducts

open EuLaw.Time

/-- A complete application for a same product whose only difference is the label. -/
def sampleApplication : Application :=
  { referenceNumber := true, differencesIndicated := true, identicalElsewhere := true, lettersRequired := false, lettersOfAccess := false, draftSummary := true, differences := [{ aspect := "label", administrative := true }] }

/-! ## Arts. 2 to 4: application, validation, acceptance -/

#guard complete sampleApplication == true
#guard validates sampleApplication == true
#guard accepted sampleApplication == true
#guard validates { sampleApplication with differences := [{ aspect := "use", administrative := false }] } == false
#guard validates { sampleApplication with draftSummary := false } == false
#guard complete { sampleApplication with lettersRequired := true } == false
#guard complete { sampleApplication with lettersRequired := true, lettersOfAccess := true } == true

/-! ## Art. 1: the same product -/

#guard sameProductOk { referenceAuthorisedOrApplied := true, differences := [], identicalElsewhere := true } == true
#guard sameProductOk { referenceAuthorisedOrApplied := false, differences := [], identicalElsewhere := true } == false
#guard sameProductOk { referenceAuthorisedOrApplied := true, differences := [{ aspect := "x", administrative := false }], identicalElsewhere := true } == false

/-! ## Arts. 3, 4 and 4a: receiving authority -/

#guard receivingAuthority .national .national == some .grantingCA
#guard receivingAuthority .unionAuthorisation .national == some .soughtMemberStateCA
#guard receivingAuthority .unionAuthorisation .unionAuthorisation == some .agency
#guard receivingAuthority .simplified .simplified == some .grantingCA
#guard receivingAuthority .national .unionAuthorisation == none

/-! ## Arts. 5, 6 and 6a: deadlines -/

#guard decisionDeadline 10 5 == 70
#guard decisionDeadline 5 10 == 70
#guard opinionDeadline 10 5 == 40
#guard opinionDeadline 5 10 == 40

/-! ## Art. 6(2): the opinion -/

#guard opinionComplete { recommendsAuthorisation := true, art19Statement := true, draftSummary := true, conditions := [] } == true
#guard opinionComplete { recommendsAuthorisation := true, art19Statement := true, draftSummary := false, conditions := [] } == false
#guard opinionComplete { recommendsAuthorisation := false, art19Statement := false, draftSummary := false, conditions := [] } == true

/-! ## Art. 7: authorisation numbers -/

#guard numberDiffers 1000 1000 == false
#guard numberDiffers 1001 1000 == true
#guard sameAuthorisationOk { sameNumber := 1001, referenceNumber := 1000, identicalExceptDifferences := true, registerLink := true } == true
#guard sameAuthorisationOk { sameNumber := 1000, referenceNumber := 1000, identicalExceptDifferences := true, registerLink := true } == false

/-! ## Art. 8: entry into force -/

#guard inForce.toDays == published.toDays + 20
#guard inForce.toDays < appliesFrom.toDays

end EuLaw.Chemicals.SameBiocidalProducts
