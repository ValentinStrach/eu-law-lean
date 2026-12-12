import EuLawLean.Finance.FeeInformationDocument

namespace EuLaw.Finance.FeeInformationDocument.Tests

-- A consumer compares a current account with a separate monthly travel package.
private def atm (amount : Nat) : FeeLine := ⟨["ATM", "domestic"], .perInstance amount⟩
private def branch (amount : Nat) : FeeLine := ⟨["branch"], .perInstance amount⟩
private def online (amount : Nat) : FeeLine := ⟨["online"], .perInstance amount⟩
private def groups : List (String × List String) := [
  ("General account services", ["Maintaining the account"]),
  ("Cards and cash", ["Cash withdrawal", "Cash withdrawal", "Debit card", "Credit card"]),
  ("Payments", ["Credit transfer"]), ("Overdrafts and related services", ["Overdraft"])]

private def offer : String → ServiceOffer
  | "Maintaining the account" => .available ⟨[], .regular .month 400⟩ []
  | "Cash withdrawal" => .available (atm 150) [branch 350]
  | "Debit card" => .unavailableWithAccount
  | "Credit transfer" => .ofFeeEntry ⟨"Credit transfer", some 0⟩
  | term => .ofFeeEntry ⟨term, none⟩

private def travel : Package := {
  ref := ⟨"travel", some "Travel"⟩
  charge := .separate (.regular .month 500)
  first := ⟨"Cash withdrawal", .limited 5 [atm 150, branch 200]⟩
  others := [⟨"Exchange alert", .limited 10 [⟨[], .perInstance 20⟩]⟩,
    ⟨"Credit transfer", .unlimited⟩] }

private def basic : Package := {
  ref := ⟨"included", none⟩
  charge := .inGeneralAccountFee
  first := ⟨"Cash withdrawal", .limited 2 [atm 150, branch 250]⟩ }

private def travelOnly := feeTables groups offer [travel] true 10800
private def together := feeTables groups offer [basic, travel] false 10800

-- Art. 7(1) to (4): each listed service once per applicable sub-heading, including both
-- routes to 'service not available'. An unavailable service is distinct from a free one.
#guard travelOnly.ordinarySections.map Prod.fst == ["General account services", "Cards and cash", "Payments"]
#guard travelOnly.ordinarySections[1]?.map Prod.snd == some [
  ("Cash withdrawal", .prices [atm 150, branch 350]), ("Debit card", .notAvailable),
  ("Credit card", .notAvailable)]
#guard serviceRows ["Overdraft"] offer == []
#guard serviceRows ["Debit card"] offer == [("Debit card", .notAvailable)]
#guard serviceRows ["Credit transfer"] offer == [("Credit transfer", .prices [⟨[], .perInstance 0⟩])]

-- Art. 7(1)(d), (4),(5): monthly charge, per-use charge and two nested channel/amount
-- alternatives. A quarterly price at the same face value gives a different annual cost.
#guard (Fee.regular .month 400).totalAnnualFee? == some 4800
#guard (Fee.regular .quarter 400).totalAnnualFee? == some 1600
#guard (Fee.regular .year 0).totalAnnualFee? == some 0
#guard (Fee.perInstance 350).totalAnnualFee? == none
private def smallBranch : FeeLine := ⟨["branch", "up to EUR 500"], .perInstance 350⟩
private def largeBranch : FeeLine := ⟨["branch", "over EUR 500"], .perInstance 600⟩
#guard serviceRows ["Cash withdrawal"] (fun _ => .available smallBranch [largeBranch]) ==
  [("Cash withdrawal", .prices [smallBranch, largeBranch])]

-- Arts. 8 and 9: a bundled account fee and a separately charged package appear in
-- different sections. Services outside the national list and unlimited allowances survive.
#guard travelOnly.generalAccountPackages.isEmpty
#guard together.generalAccountPackages == [basic.contents]
#guard together.separatePackages == [(travel.contents, .regular .month 500)]
#guard travel.contents.quantities == [("Cash withdrawal", some 5), ("Exchange alert", some 10),
  ("Credit transfer", none)]
#guard travelOnly.separatePackages[0]?.bind (fun (_, fee) => fee.totalAnnualFee?) == some 6000
#guard travel.contents.showExcessStatement
private def unlimited : Package := {
  ref := ⟨"all", some "All transfers"⟩
  charge := .separate (.perInstance 650)
  first := ⟨"Credit transfer", .unlimited⟩
  others := [⟨"Exchange alert", .unlimited⟩] }
#guard !unlimited.contents.showExcessStatement
#guard separatePackageTables [travel, unlimited] ==
  [(travel.contents, .regular .month 500), (unlimited.contents, .perInstance 650)]
#guard (feeTables groups offer [basic] false 0).separatePackages.isEmpty
#guard !(feeTables groups offer [{ unlimited with charge := .inGeneralAccountFee }] false 0
  ).generalAccountPackages.any PackageContents.showExcessStatement

-- Art. 8(1),(2): a general-account package may also contain an unlisted service.
-- Its prospective excess price is required even if it is the only service in the package.
private def alerts : Package := { basic with first := ⟨"Exchange alert", .limited 3 [⟨[], .perInstance 20⟩]⟩ }
#guard (feeTables groups offer [alerts] false 0).generalAccountPackages ==
  [⟨basic.ref, [("Exchange alert", some 3)], true⟩]
#guard (feeTables groups offer [alerts] false 0).additionalFees ==
  .withPackages [⟨basic.ref, "Exchange alert", ⟨[], .perInstance 20⟩⟩]

-- Art. 10(1),(2): the already disclosed ATM price is unnecessary. The two branch prices
-- differ from the ordinary price and from each other. Only one package includes alerts;
-- its charge is required even though alerts are not in the representative list.
#guard together.additionalFees == .withPackages [
  ⟨basic.ref, "Cash withdrawal", branch 250⟩, ⟨travel.ref, "Cash withdrawal", branch 200⟩,
  ⟨travel.ref, "Exchange alert", ⟨[], .perInstance 20⟩⟩]
#guard travelOnly.additionalFees == .withPackages [
  ⟨travel.ref, "Cash withdrawal", branch 200⟩, ⟨travel.ref, "Exchange alert", ⟨[], .perInstance 20⟩⟩]
-- A matching amount for a different channel, condition or service does not disclose this fee.
#guard !alreadyShown [("Credit transfer", .prices [online 150])] "Cash withdrawal" (online 150)
#guard !alreadyShown [("Cash withdrawal", .prices [atm 150])] "Cash withdrawal" (online 150)
#guard !alreadyShown [("Cash withdrawal", .prices [smallBranch])] "Cash withdrawal"
  ⟨["branch", "over EUR 500"], .perInstance 350⟩
#guard !alreadyShown [("Cash withdrawal", .notAvailable)] "Cash withdrawal" ⟨[], .perInstance 0⟩
#guard alreadyShown [("Credit transfer", .prices [⟨[], .perInstance 0⟩])] "Credit transfer" ⟨[], .perInstance 0⟩
#guard !alreadyShown [("Debit card", .prices [⟨[], .regular .year 500⟩])] "Debit card" ⟨[], .regular .month 500⟩

-- Art. 10(4): no packages in this document requires deletion. With packages, every
-- excess price may already be shown, or all services may be unlimited. Neither situation
-- triggers that paragraph, although there is no entry required by para. 1.
private def samePrice := { basic with first := ⟨"Cash withdrawal", .limited 3 [atm 150]⟩ }
#guard (feeTables groups offer [] true 0).additionalFees == .delete
#guard (feeTables groups offer [samePrice] true 0).additionalFees == .withPackages []
#guard (feeTables groups offer [unlimited] true 0).additionalFees == .withPackages []
#guard (feeTables groups offer [] true 0).generalAccountPackages.isEmpty
#guard (feeTables groups offer [] true 0).separatePackages.isEmpty

-- Art. 11: the national annual cost may be zero even if a separate table is required.
#guard travelOnly.comprehensiveCost == some 10800
#guard together.comprehensiveCost == none
#guard (feeTables groups offer [] true 0).comprehensiveCost == some 0
#guard (feeTables groups offer [] false 0).comprehensiveCost == none

-- Art. 14: the twentieth day following 11 January 2018.
#guard entryIntoForce == ⟨2018, 1, 31⟩

end EuLaw.Finance.FeeInformationDocument.Tests
