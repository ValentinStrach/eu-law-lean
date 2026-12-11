import EuLawLean.Social.SupplementaryPensions

/-!
# Tests: Directive 98/49/EC, supplementary pension rights of persons moving within the Community

Concrete cases checked at build time. Amounts are in cents. The schemes, people and national
rules are invented illustrations, not the law of any Member State.
-/

namespace EuLaw.Social.SupplementaryPensionsTests

open EuLaw.Time
open EuLaw.Social.SupplementaryPensions
open EuLaw.Social.SocialSecurity (MemberState)

-- Dates (Arts. 8, 10 and 11)
#guard entryIntoForce == ⟨1998, 7, 25⟩
#guard transpositionDeadline == ⟨2001, 7, 25⟩
#guard reportDeadline == ⟨2004, 7, 25⟩
#guard decide (transpositionDeadline < communicationDeadline)

/-! ## Scope (Arts. 1 to 3) -/

/-- A Dutch sectoral pay-as-you-go scheme with survivors' benefits. -/
def sectoral : Scheme := { state := .NL, form := .sectoralPayAsYouGo, providesSurvivors := true }

/-- A scheme declared under the coordination Regulation. -/
def declared : Scheme := { state := .DE, form := .funded, coveredByCoordination := true }

/-- A compulsory book-reserve promise for self-employed persons. -/
def bookReserve : Scheme :=
  { state := .DE, form := .bookReserves, compulsory := true, forSelfEmployed := true }

#guard sectoral.inScope
#guard !declared.inScope
#guard bookReserve.inScope
#guard sectoral.supplementaryPension .survivors
#guard !sectoral.supplementaryPension .invalidity
#guard (Person.mk .otherEntitlement true).inScope sectoral
#guard !(Person.mk .member false).inScope sectoral
-- Art. 3(d): rights not yet vested.
#guard (Rights.mk 500000 false).vested == 0
#guard (Rights.mk 500000 true).vested == 500000

/-! ## Equal treatment (Art. 4) -/

/-- An engineer leaving a Belgian scheme for France with vested rights of 42 000 euros. -/
def engineer : Leaver :=
  { rights := ⟨4200000, true⟩, membershipMonths := 96, move := .toOtherMemberState }

/-- A widow holding survivors' entitlement who moves abroad. -/
def widow : Leaver :=
  { holder := .otherEntitlement, rights := ⟨900000, true⟩, membershipMonths := 0,
    move := .toOtherMemberState }

/-- A mover whose rights are not vested. -/
def junior : Leaver :=
  { rights := ⟨300000, false⟩, membershipMonths := 10, move := .toOtherMemberState }

/-- A regime that preserves vested rights only after five years of membership, for all leavers. -/
def fiveYears : Regime :=
  ⟨fun l => if 60 ≤ l.membershipMonths then l.rights.vested else 0⟩

/-- A regime that preserves movers' rights only if they stay within the State. -/
def domesticOnly : Regime :=
  ⟨fun l => match l.move with
    | .withinState => l.rights.vested
    | .toOtherMemberState => 0⟩

#guard keepVested.equalForAll [engineer, widow, junior]
#guard fiveYears.equalForAll [engineer, widow, junior]
#guard forfeitAll.equalForAll [engineer, widow, junior]
#guard !domesticOnly.equalFor engineer
#guard !domesticOnly.equalFor widow
-- Art. 4 concerns vested rights only: no breach where nothing is vested.
#guard domesticOnly.equalFor junior
#guard !(exportCut 500).equalFor engineer
#guard (exportCut 0).equalFor engineer
-- Contributions still being made: Art. 4 not engaged.
#guard domesticOnly.equalFor { engineer with contributionsCeased := false }
-- Directive 2014/50: the mover is an outgoing worker, the stayer is not.
#guard (engineer.toDeparture .other).outgoing
#guard !(engineer.twin.toDeparture .other).outgoing
#guard !(widow.toDeparture .other).outgoing

/-! ## Cross-border payments (Art. 5) -/

/-- A monthly pension of 1 200 euros paid to Portugal, with 180 euros of tax and a 2 euro
    transfer charge. -/
def toPortugal : Payment :=
  { due := 120000, taxes := 18000, charges := 200, toOtherMemberState := true,
    paidThere := true, paid := 101800 }

#guard toPortugal.net == 101800
#guard toPortugal.art5Compliant
#guard !{ toPortugal with paid := 96800 }.art5Compliant
#guard !{ toPortugal with paidThere := false }.art5Compliant
#guard { toPortugal with toOtherMemberState := false, paidThere := false }.art5Compliant

/-! ## Posted workers (Arts. 3(e), 6 and 8) -/

/-- An employee of a Dutch employer posted to Belgium for 18 months in 2027. -/
def posting18 : SocialSecurity.Situation :=
  { date := ⟨2027, 3, 1⟩, residence := .NL,
    posting := some { sending := .NL, host := .BE, anticipatedMonths := 18 } }

/-- The same, for 30 months. -/
def posting30 : SocialSecurity.Situation :=
  { posting18 with posting := some { sending := .NL, host := .BE, anticipatedMonths := 30 } }

#guard isPostedWorker posting18
#guard !isPostedWorker posting30
#guard !isPostedWorker { date := ⟨2027, 3, 1⟩, residence := .NL }

/-- The posted worker, still contributing to the Dutch sectoral scheme. -/
def caseNL : PostingCase :=
  { situation := posting18, postingStart := ⟨2027, 3, 1⟩, schemeState := .NL, member := true,
    contributionsContinue := true }

/-- National law: every State would require contributions to its own sectoral scheme. -/
def everywhere : MemberState → Bool := fun _ => true

#guard art6Applies true caseNL
#guard art6_1Compliant false caseNL true
#guard !art6_1Compliant false caseNL false
#guard !obligation false caseNL everywhere .BE
#guard !obligation false caseNL everywhere .FR
#guard obligation false caseNL everywhere .NL
#guard obligation false { caseNL with contributionsContinue := false } everywhere .BE
/-- A 2001 posting from the Netherlands to Belgium, starting on `d`. -/
def case2001 (d : Date) : PostingCase :=
  { caseNL with situation := { posting18 with date := d }, postingStart := d }

-- Art. 8: a posting begun in March 2001, with and without the option.
#guard !art6Applies true (case2001 ⟨2001, 3, 1⟩)
#guard art6Applies false (case2001 ⟨2001, 3, 1⟩)
#guard art6Applies true (case2001 ⟨2001, 7, 25⟩)
-- Not a posted worker: no exemption.
#guard obligation false { caseNL with situation := posting30 } everywhere .BE

/-! ## Information and remedies (Arts. 7 and 9) -/

#guard art7Compliant [.pensionRights, .choices, .other "transfer value"] [.pensionRights, .choices]
#guard !art7Compliant [.pensionRights, .choices] [.pensionRights, .other "transfer value"]
#guard !art7Compliant [.pensionRights] []
#guard (Remedies.mk true true).art9Compliant
#guard !(Remedies.mk true false).art9Compliant

end EuLaw.Social.SupplementaryPensionsTests
