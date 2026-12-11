import EuLawLean.Sanctions.Terrorism

/-!
# Counter-terrorism sanctions regimes: tests

Fictional persons and organisations; no test uses a name from the Annexes.
-/

namespace EuLaw.Sanctions.TerrorismTests

open EuLaw.Time EuLaw.Sanctions EuLaw.Sanctions.Terrorism

/-- Fictional: person 1 in Annex II of 2580/2001; person 2 in Annex I of 881/2002; person 3
    in Annex Ia of 881/2002. -/
def inAnnex : Annex → Nat → Bool
  | .annexII, 1 => true
  | .annexI, 2 => true
  | .annexIa, 3 => true
  | _, _ => false

/-! ## Freeze and making available -/

/-- A shell company (10) 60 % owned by person 1 is frozen under 2580/2001. -/
example : frozen .eu2580 inAnnex [⟨1, 10, 6000⟩] [] 10 = true := by decide
/-- At 40 % it is not. -/
example : frozen .eu2580 inAnnex [⟨1, 10, 4000⟩] [] 10 = false := by decide
/-- The Annex II person is not frozen under 881/2002 (different list). -/
example : frozen .un881 inAnnex [] [] 1 = false := by decide
/-- Annex Ia: frozen, but making funds available is not prohibited. -/
example : frozen .un881 inAnnex [] [] 3 = true := by decide
example : makingAvailableProhibited .un881 inAnnex 3 = false := by decide
example : makingAvailableProhibited .un881 inAnnex 2 = true := by decide
/-- A ransom paid to the Annex I person. -/
example : paymentProhibited .un881 inAnnex 2 .ransom = true := by decide

/-! ## Derogations -/

def hol : List Date := []

/-- Basic expenses under 881/2002: Committee notified Monday 2 November 2026, no objection;
    the three working days end Thursday 5 November; authorisation Friday 6 November. -/
def basic881 : Request :=
  { regime := .un881, ground := .basicNeeds, listedOn := ⟨2020, 1, 10⟩, on := ⟨2026, 11, 6⟩,
    authorised := true, authorisedOn := some ⟨2026, 11, 6⟩,
    committeeNotifiedOn := some ⟨2026, 11, 2⟩ }

example : permitted hol basic881 = true := by decide
/-- Authorised on the third working day itself: too early. -/
example : permitted hol { basic881 with authorisedOn := some ⟨2026, 11, 5⟩ } = false := by
  decide
/-- An objection on 4 November blocks it. -/
example :
    permitted hol { basic881 with committeeObjectedOn := some ⟨2026, 11, 4⟩ } = false := by
  decide

/-- Extraordinary expenses under 753/2011 need the Committee's approval. -/
def extra753 : Request :=
  { regime := .taliban753, ground := .extraordinaryExpenses, listedOn := ⟨2015, 3, 1⟩,
    on := ⟨2026, 12, 1⟩, authorised := true, authorisedOn := some ⟨2026, 12, 1⟩,
    committeeNotifiedOn := some ⟨2026, 11, 1⟩ }

example : permitted hol extra753 = false := by decide
example : permitted hol { extra753 with committeeApproved := true } = true := by decide

/-- Annex Ia release: assurances and 30 days without objection (notified 1 October 2026). -/
def annexIa : Request :=
  { regime := .un881, ground := .annexIaRelease, listedOn := ⟨2005, 1, 1⟩,
    on := ⟨2026, 11, 2⟩, authorised := true, authorisedOn := some ⟨2026, 11, 2⟩,
    committeeNotifiedOn := some ⟨2026, 10, 1⟩, assurancesGiven := true }

example : permitted hol annexIa = true := by decide
example : permitted hol { annexIa with authorisedOn := some ⟨2026, 10, 31⟩ } = false := by
  decide
example : permitted hol { annexIa with assurancesGiven := false } = false := by decide
/-- Not available under 2016/1686. -/
example : permitted hol { annexIa with regime := .isil1686 } = false := by decide

/-- Extraordinary expenses under 2580/2001: notified 16 November, authorised 30 November
    (exactly two weeks). -/
def extra2580 : Request :=
  { regime := .eu2580, ground := .extraordinaryExpenses, listedOn := ⟨2024, 1, 16⟩,
    on := ⟨2026, 11, 30⟩, authorised := true, authorisedOn := some ⟨2026, 11, 30⟩,
    notifiedOn := some ⟨2026, 11, 16⟩ }

example : permitted hol extra2580 = true := by decide
example : permitted hol { extra2580 with authorisedOn := some ⟨2026, 11, 29⟩ } = false := by
  decide
/-- The same timing passes under 2016/1686, which has no notification requirement. -/
example : permitted hol { extra2580 with regime := .isil1686, notifiedOn := none } = true := by
  decide

/-- Humanitarian exemption: an NGO in a UN response plan, under 2580/2001, before and after
    22 February 2027. -/
def hum2580 : Request :=
  { regime := .eu2580, ground := .humanitarianActor, listedOn := ⟨2026, 2, 27⟩,
    on := ⟨2027, 2, 22⟩, actor := .ngoInUnPlan }

example : permitted hol hum2580 = true := by decide
example : permitted hol { hum2580 with on := ⟨2027, 2, 23⟩ } = false := by decide
/-- A Member State agency is covered by 2580/2001 and 2024/386 but not by 881/2002. -/
example : permitted hol { hum2580 with actor := .memberStateAgency } = true := by decide
example :
    permitted hol { hum2580 with regime := .un881, actor := .memberStateAgency } = false := by
  decide
/-- 753/2011: any actor, in Afghanistan. -/
def humAfghanistan : Request :=
  { hum2580 with regime := .taliban753, actor := .other, inAfghanistan := true }

example : permitted hol humAfghanistan = true := by decide

/-- Prior contract under 2024/386: concluded before listing. -/
def contract386 : Request :=
  { regime := .hamas386, ground := .priorContract, listedOn := ⟨2024, 1, 19⟩,
    on := ⟨2026, 6, 1⟩, authorised := true, contractOn := some ⟨2023, 5, 2⟩ }

example : permitted hol contract386 = true := by decide
example : permitted hol { contract386 with contractOn := some ⟨2024, 1, 19⟩ } = false := by
  decide
/-- No prior-contract ground under 753/2011. -/
example : permitted hol { contract386 with regime := .taliban753 } = false := by decide

/-- Deemed humanitarian authorisation: request received Friday 4 December 2026; five working
    days end Friday 11 December; a reaction on 14 December comes too late. -/
example : deemedGranted hol ⟨2026, 12, 4⟩ (some ⟨2026, 12, 14⟩) = true := by decide
example : deemedGranted hol ⟨2026, 12, 4⟩ (some ⟨2026, 12, 11⟩) = false := by decide

example : informDeadlineWeeks .hamas386 .humanitarianAuthorisation = some 4 := rfl
example : informDeadlineWeeks .eu2580 .priorDecision = some 2 := rfl
example : informDeadlineWeeks .un881 .basicNeeds = none := rfl

/-! ## Listing -/

/-- Conviction by a national court. -/
def conviction : AuthorityDecision :=
  { kind := .judicial, type := .condemnation, seriousCredibleEvidence := false }

example : annexIIEligible true conviction = true := by decide
/-- A prosecutor's investigation without serious and credible evidence. -/
example : annexIIEligible true { conviction with type := .investigation } = false := by decide
/-- A third-State ministerial designation where courts are not competent, rights verified. -/
def thirdStateDesignation : AuthorityDecision :=
  { kind := .equivalent, type := .prosecution, seriousCredibleEvidence := true,
    judicialCompetent := false, thirdState := true, rightsVerified := true }

example : annexIIEligible true thirdStateDesignation = true := by decide

example : annexIIIEligible .leadingMember false true = true := by decide
example : annexIIIEligible .ownedControlled false true = false := by decide

example : hamasListable .politburoMember true false = true := by decide
example : talibanListable false true = true := by decide

/-- Review: next review of the EU list after one on 30 July 2026. -/
example : nextReviewDue .eu2580 ⟨2026, 7, 30⟩ = some ⟨2027, 1, 30⟩ := by decide
example : nextReviewDue .un881 ⟨2026, 7, 30⟩ = none := by decide
example : inForceOn .isil1686 ⟨2027, 10, 31⟩ = true := by decide
example : inForceOn .isil1686 ⟨2027, 11, 1⟩ = false := by decide

/-- Art. 7c of 881/2002: listed in 2001, still listed. -/
example : mayRequestStatement ⟨2001, 10, 19⟩ true = true := by decide
example : mayRequestStatement ⟨2010, 1, 1⟩ true = false := by decide

/-- Kadi II: two reasons, one vague, one precise and substantiated. -/
example : listingUpheld true [⟨false, true⟩, ⟨true, true⟩] = true := by decide
example : listingUpheld true [⟨false, true⟩, ⟨true, false⟩] = false := by decide

example : procedureRespected { communicated := true, observationsSubmitted := true } = false := by
  decide
example : mayList .un881 { communicated := false, statementOfReasons := false } = false := by
  decide

/-- UN Ombudsperson recommends delisting, no consensus to retain: the EU follows. -/
example : euDelistingFollows .un881 (unDelisted .ombudsperson true false false false) = true := by
  decide

/-! ## Other rules -/

example : serviceBanned .isil1686 .militaryFinancing = true := rfl
example : serviceBanned .un881 .militaryFinancing = false := rfl
example : claimSatisfiable .hamas386 true true = false := rfl
example : claimSatisfiable .hamas386 false true = true := rfl
example : applies .hamas386 { memberStateNational := true } true = true := rfl
example : reportInTime ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ = true := by decide
example : reportInTime ⟨2026, 12, 1⟩ ⟨2026, 12, 2⟩ = false := by decide
example : circumvents { objectOrEffect := true, acceptsPossibility := true } = true := rfl
example : impl2026_2616.activeOn ⟨2026, 12, 11⟩ = true := by decide
example : impl2023_2765.activeOn ⟨2024, 1, 1⟩ = true := by decide

end EuLaw.Sanctions.TerrorismTests
