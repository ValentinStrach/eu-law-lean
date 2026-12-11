import EuLawLean.Transport.MaritimeServices

/-!
# Regulation (EEC) No 4055/86: concrete cases

Providers, shippers and agreements are hypothetical. States are coded by their ISO 3166 numeric
codes: 276 Germany, 528 Netherlands, 250 France, 300 Greece, 196 Cyprus, 840 United States,
156 China, 32 Argentina, 578 Norway, 410 Republic of Korea.
-/

namespace EuLaw.Transport.MaritimeServices.Tests

open EuLaw.Time
open EuLaw.Transport.MaritimeServices

/-- Port of Rotterdam (Netherlands). -/
def rotterdam : Place := ⟨.member 528, false⟩
/-- Port of Hamburg (Germany). -/
def hamburg : Place := ⟨.member 276, false⟩
/-- Port of Le Havre (France). -/
def leHavre : Place := ⟨.member 250, false⟩
/-- Port of Marseille (France). -/
def marseille : Place := ⟨.member 250, false⟩
/-- Port of Piraeus (Greece). -/
def piraeus : Place := ⟨.member 300, false⟩
/-- Port of New York (United States). -/
def newYork : Place := ⟨.third 840, false⟩
/-- Port of Shanghai (China). -/
def shanghai : Place := ⟨.third 156, false⟩
/-- An off-shore installation on the Norwegian shelf. -/
def trollPlatform : Place := ⟨.third 578, true⟩
/-- An off-shore installation on the Dutch shelf. -/
def dutchPlatform : Place := ⟨.member 528, true⟩
/-- An off-shore installation on the German shelf. -/
def germanPlatform : Place := ⟨.member 276, true⟩

/-! ## Art. 1(4): the trades -/

#guard classify ⟨rotterdam, hamburg, true, true⟩ == some .intraCommunity
#guard classify ⟨hamburg, rotterdam, true, true⟩ == some .intraCommunity
#guard classify ⟨piraeus, newYork, true, true⟩ == some .thirdCountry
#guard classify ⟨shanghai, rotterdam, true, true⟩ == some .thirdCountry
-- Supply run from a German port to a Dutch off-shore installation, either direction.
#guard classify ⟨hamburg, dutchPlatform, true, true⟩ == some .intraCommunity
#guard classify ⟨dutchPlatform, hamburg, true, true⟩ == some .intraCommunity
-- To a Norwegian installation: third-country traffic.
#guard classify ⟨rotterdam, trollPlatform, true, true⟩ == some .thirdCountry
-- Le Havre to Marseille is French cabotage, outside this Regulation.
#guard classify ⟨leHavre, marseille, true, true⟩ == none
-- Installation to installation, and third country to third country.
#guard classify ⟨germanPlatform, dutchPlatform, true, true⟩ == none
#guard classify ⟨shanghai, newYork, true, true⟩ == none
-- Not normally provided for remuneration.
#guard classify ⟨rotterdam, hamburg, true, false⟩ == none
#guard newYork.country.location == .thirdCountry

/-! ## Arts. 1(1), 1(2) and 7: beneficiaries -/

/-- Art. 1(1): a German shipowner established in Germany. -/
def germanOwner : Provider := { nationality := some 276, establishment := .member 276 }
/-- Art. 1(2): a Greek national established in the United States. -/
def greekInUS : Provider := { nationality := some 300, establishment := .third 840 }
/-- Art. 1(2): a shipping company established in Argentina, controlled by Greek nationals. -/
def greekControlled : Provider :=
  { nationality := none, establishment := .third 32, shippingCompany := true,
    controlledBy := some 300 }
/-- Art. 7: a Korean national established in the Netherlands. -/
def koreanInNL : Provider := { nationality := none, establishment := .member 528 }

-- Art. 1(1): service for a Dutch shipper, and for a US shipper.
#guard art1_1 germanOwner (.member 528)
#guard art1_1 germanOwner (.third 840)
-- Not for a German shipper (same Member State).
#guard !art1_1 germanOwner (.member 276)
-- Art. 1(2): only with a vessel on the Greek register.
#guard art1_2 greekInUS (.member 300)
#guard !art1_2 greekInUS (.member 196)
#guard !art1_2 greekInUS (.third 840)
#guard art1_2 greekControlled (.member 300)
#guard !art1_2 greekControlled (.member 196)
-- A company that is not a shipping company does not qualify under the second limb.
#guard !art1_2 { greekControlled with shippingCompany := false } (.member 300)
-- Art. 7: only after a Council extension.
#guard !beneficiary koreanInNL (.member 276) (.member 528)
#guard beneficiary koreanInNL (.member 276) (.member 528) (extended := true)

-- Full test: German owner, Rotterdam to Hamburg, Dutch shipper, any register.
#guard freedomApplies germanOwner ⟨rotterdam, hamburg, true, true⟩ (.member 528) (.third 840)
-- Greek national in the US, Piraeus to New York, vessel on the Greek register.
#guard freedomApplies greekInUS ⟨piraeus, newYork, true, true⟩ (.member 250) (.member 300)
#guard !freedomApplies greekInUS ⟨piraeus, newYork, true, true⟩ (.member 250) (.member 196)

/-! ## Art. 2: phase-out of unilateral restrictions -/

/-- Art. 2: a 1975 reservation excluding Member State vessels between Member States. -/
def oldIntra : Restriction := ⟨⟨1975, 3, 1⟩, .intraCommunity, .memberState⟩
/-- Art. 2: a 1980 reservation excluding Member State vessels in third-country trades. -/
def oldThird : Restriction := ⟨⟨1980, 1, 1⟩, .thirdCountry, .memberState⟩
/-- Art. 2: a 1980 reservation excluding other vessels. -/
def oldOther : Restriction := ⟨⟨1980, 1, 1⟩, .thirdCountry, .other⟩
/-- Art. 2: a reservation introduced after 1 July 1986. -/
def lateOne : Restriction := ⟨⟨1986, 9, 1⟩, .thirdCountry, .other⟩

#guard art2Permitted oldIntra ⟨1989, 12, 31⟩
#guard !art2Permitted oldIntra ⟨1990, 1, 1⟩
#guard art2Permitted oldThird ⟨1991, 12, 31⟩
#guard !art2Permitted oldThird ⟨1992, 1, 1⟩
#guard art2Permitted oldOther ⟨1992, 12, 31⟩
#guard !art2Permitted oldOther ⟨1993, 1, 2⟩
#guard !art2Permitted lateOne ⟨1987, 1, 1⟩
#guard !art2Permitted oldOther today

/-! ## Arts. 3 and 4: existing agreements -/

/-- Art. 4(1)(b): a 1975 agreement in a non-Code trade reserving the shares to own nationals. -/
def nonCode : Agreement :=
  { concluded := ⟨1975, 6, 1⟩, cargoSharing := true, codeTrade := false,
    access := .ownNationalsOnly }
/-- Art. 4(1), second subparagraph: the same agreement concluded by the former GDR. -/
def gdrAgreement : Agreement := { nonCode with gdr := true }
/-- Art. 4(1)(b): the agreement adjusted to open the shares to all Community nationals. -/
def adjusted : Agreement := { nonCode with access := .allCommunityNationals }
/-- Art. 4(1)(a): an agreement in a Liner Code trade complying with the Code. -/
def codeAgreement : Agreement :=
  { nonCode with codeTrade := true, compliesWithCode := true }

#guard nonCode.existing
#guard !({ nonCode with concluded := ⟨1988, 1, 1⟩ } : Agreement).existing
#guard art4Conform nonCode ⟨1992, 12, 31⟩
#guard !art4Conform nonCode ⟨1993, 1, 1⟩
#guard art4Conform gdrAgreement ⟨1995, 1, 1⟩
#guard !art4Conform gdrAgreement ⟨1995, 1, 2⟩
#guard art4Conform adjusted today
#guard art4Conform codeAgreement today
#guard !art4Conform { codeAgreement with compliesWithCode := false } ⟨1990, 1, 1⟩
#guard art4Conform { nonCode with phasedOut := true } today
-- A 1988 agreement is not existing: Art. 5 governs it, not the Art. 4 transition.
#guard !agreementLawful { nonCode with concluded := ⟨1988, 1, 1⟩ } false ⟨1990, 1, 1⟩
#guard agreementLawful nonCode false ⟨1990, 1, 1⟩
-- Art. 4(3): reports every six months, then every year.
#guard nextReport ⟨1987, 6, 30⟩ true == ⟨1987, 12, 30⟩
#guard nextReport ⟨1989, 12, 31⟩ false == ⟨1990, 12, 31⟩
-- Art. 4(4).
#guard councilActionArt4 true true
#guard !councilActionArt4 true false

/-! ## Arts. 5 and 6: future agreements -/

/-- Art. 6(1): information given on 15 March 1990, no Council decision. -/
def informedMarch : Art6Procedure := { informed := ⟨1990, 3, 15⟩ }
/-- Art. 6(2): the Council decides after the six months. -/
def lateCouncil : Art6Procedure :=
  { informedMarch with councilDecision := some ⟨1990, 11, 1⟩ }
/-- Art. 6(2): the Council decides on the last day of the six months and allows cargo sharing. -/
def promptCouncil : Art6Procedure :=
  { informedMarch with councilDecision := some ⟨1990, 9, 15⟩, councilAllowsCargoSharing := true }

#guard councilPeriodEnd ⟨1990, 3, 15⟩ == ⟨1990, 9, 15⟩
#guard !nationalActionAllowed informedMarch ⟨1990, 9, 15⟩
#guard nationalActionAllowed informedMarch ⟨1990, 9, 16⟩
-- Late Council decision: national action until the day before it.
#guard nationalActionAllowed lateCouncil ⟨1990, 10, 31⟩
#guard !nationalActionAllowed lateCouncil ⟨1990, 11, 1⟩
-- Council decided on the last day of the six months: no national action.
#guard !nationalActionAllowed promptCouncil ⟨1990, 10, 1⟩
#guard newCargoSharingPermitted true true promptCouncil false false ⟨1990, 10, 1⟩
#guard newCargoSharingPermitted true true informedMarch true true ⟨1990, 10, 1⟩
#guard !newCargoSharingPermitted true true informedMarch false true ⟨1990, 10, 1⟩
#guard !newCargoSharingPermitted true true informedMarch true false ⟨1990, 10, 1⟩
#guard !newCargoSharingPermitted true false promptCouncil true true ⟨1990, 10, 1⟩
#guard !newCargoSharingPermitted false true promptCouncil true true ⟨1990, 10, 1⟩

/-! ## Arts. 8 and 9: non-discrimination -/

/-- Art. 8: the conditions imposed on the host State's own nationals. -/
def nationals : Conditions := ⟨25000, [.registration, .licence]⟩

#guard art8Compliant ⟨25000, [.licence]⟩ nationals
#guard !art8Compliant ⟨30000, [.licence]⟩ nationals
#guard !art8Compliant ⟨25000, [.licence, .localRepresentative]⟩ nationals
#guard art8Applies true true
#guard !art8Applies true false

/-- Art. 9: a fee depending on the vessel flag only. -/
def flagFee (p : Profile) : Conditions :=
  if p.vesselFlag = .member 250 then ⟨0, []⟩ else ⟨10000, []⟩
/-- Art. 9: a fee depending on residence. -/
def residenceFee (p : Profile) : Conditions :=
  if p.residence = .member 250 then ⟨0, []⟩ else ⟨10000, []⟩
/-- Art. 9: three providers. -/
def profiles : List Profile :=
  [⟨some 250, .member 250, .member 300⟩, ⟨some 276, .member 276, .member 300⟩,
   ⟨some 300, .third 840, .member 250⟩]

#guard art9Check flagFee profiles
#guard !art9Check residenceFee profiles

/-! ## Arts. 10 to 12 -/

#guard art10Compliant true true
#guard !art10Compliant false true
#guard inForce == ⟨1987, 1, 1⟩
#guard reviewDue < today

end EuLaw.Transport.MaritimeServices.Tests
