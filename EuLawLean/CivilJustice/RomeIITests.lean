import EuLawLean.CivilJustice.RomeII

/-!
# Rome II: tests

Cross-border claims modelled on two judgments of the Court of Justice (facts simplified) and on
typical situations. Party names in the case-based tests describe the parties of the cited
judgments; other parties are fictitious.
-/

namespace EuLaw.CivilJustice.RomeII.Tests

open EuLaw.CivilJustice.RomeII
open EuLaw.Time
open Country

/-- A date after 11 January 2009 used in most tests (Art. 32). -/
def d2025 : Date := ⟨2025, 6, 15⟩

/-! ## Application in time (Arts. 31 and 32, C-412/10 Homawoo) -/

/-- C-412/10 Homawoo: a road accident in France on 29 August 2007, between the Regulation's
    entry into force and its date of application, sued in January 2009. The forum is Ireland
    here (the United Kingdom has since left the Union). -/
def homawoo : Claim :=
  { forum := IE, kind := .tort, eventDate := ⟨2007, 8, 29⟩, proceedingsDate := ⟨2009, 1, 8⟩,
    liable := FR, victim := IE, damageCountry := FR }

#guard applicableLaw homawoo == .beforeApplication
#guard applicableLaw { homawoo with proceedingsDate := ⟨2012, 1, 1⟩ } == .beforeApplication
#guard applicableLaw { homawoo with eventDate := ⟨2009, 1, 10⟩ } == .beforeApplication
#guard applicableLaw { homawoo with eventDate := ⟨2009, 1, 11⟩ } == .law FR
#guard appliesInTimeStrict ⟨2009, 1, 11⟩ == false
#guard appliesInTimeStrict ⟨2009, 1, 12⟩ == true
#guard decide (entryIntoForce < applicationDate)
#guard decide (art29ApplicationDate < applicationDate)

/-! ## Scope (Arts. 1 and 2) -/

/-- An action for defamation in an online newspaper: Art. 1(2)(g). -/
def defamation : Claim :=
  { forum := FR, kind := .tort, eventDate := d2025, liable := DE, victim := FR,
    damageCountry := FR, exclusion := some .privacyDefamation }

#guard applicableLaw defamation == .outsideScope
#guard applicableLaw { defamation with exclusion := some .nuclearDamage } == .outsideScope
#guard applicableLaw { defamation with exclusion := some .companyLaw } == .outsideScope
#guard applicableLaw { defamation with exclusion := none } == .law FR
#guard applicableLaw { defamation with exclusion := none, matter := .actaIureImperii } ==
  .outsideScope
#guard applicableLaw { defamation with exclusion := none, matter := .revenue } == .outsideScope
#guard applicableLaw { defamation with exclusion := none, conflictOfLaws := false } ==
  .outsideScope
#guard applicableLaw { defamation with exclusion := none, forum := DK } == .outsideScope
#guard applicableLaw { defamation with exclusion := none, onlyLikely := true } == .law FR

/-! ## General rule (Art. 4) -/

/-- C-350/14 Lazar: a road accident in Italy kills a Romanian national; close relatives resident
    in Romania claim compensation for their own damage from the Italian insurer. Their damage is
    an indirect consequence; Italian law applies (Art. 4(1)). -/
def lazar : Claim :=
  { forum := IT, kind := .tort, eventDate := ⟨2011, 3, 3⟩, liable := IT, victim := RO,
    damageCountry := IT, indirectConsequences := [RO] }

#guard applicableLaw lazar == .law IT

/-- Two German residents collide on a ski slope in Austria: their common habitual residence
    prevails (Art. 4(2)). -/
def skiing : Claim :=
  { forum := DE, kind := .tort, eventDate := d2025, liable := DE, victim := DE,
    damageCountry := AT }

#guard applicableLaw skiing == .law DE
#guard applicableLaw { skiing with victim := NL } == .law AT

/- The skiers were on a package tour sold by an Austrian organiser under an Austrian-law
    contract that is closely connected with the accident: Art. 4(3). -/
#guard applicableLaw { skiing with closer := some AT } == .law AT

/- Universal application (Art. 3): a collision in the United States between a French and a
    Belgian resident is governed by US law. -/
#guard applicableLaw { skiing with liable := FR, victim := BE, damageCountry := US } == .law US

/-! ## Product liability (Art. 5) -/

/-- A French resident buys in Belgium a heater made by a US manufacturer, marketed in France
    and Belgium, and is injured in Spain. -/
def heater : Claim :=
  { forum := FR, kind := .product BE [FR, BE] false, eventDate := d2025, liable := US,
    victim := FR, damageCountry := ES }

#guard applicableLaw heater == .law FR
#guard applicableLaw { heater with kind := .product BE [BE] false } == .law BE
#guard applicableLaw { heater with kind := .product BE [ES] false } == .law ES
#guard applicableLaw { heater with kind := .product BE [FR, BE] true } == .law US
#guard applicableLaw { heater with kind := .product BE [] false } == .law ES
#guard applicableLaw { heater with liable := FR } == .law FR
#guard applicableLaw { heater with closer := some BE } == .law BE

/-! ## Competition (Art. 6) -/

/-- Misleading comparative advertising aimed at German consumers: Art. 6(1). -/
def advertising : Claim :=
  { forum := DE, kind := .unfairCompetition DE false, eventDate := d2025, liable := NL,
    victim := DE, damageCountry := DE }

#guard applicableLaw advertising == .law DE
#guard applicableLaw { advertising with choice := some { law := NL, timing := .afterEvent } } ==
  .law DE

/- Poaching of one competitor's employees: the act affects exclusively a specific competitor,
    so Art. 4 applies (Art. 6(2)); both companies have their central administration in the
    Netherlands. -/
#guard applicableLaw { advertising with kind := .unfairCompetition DE true, victim := NL } ==
  .law NL

/-- A cartel affecting Germany, France and Italy. The claimant sues the cartelist in Germany,
    where it is domiciled, and opts for German law: Art. 6(3)(b). -/
def cartelClaim : RestrictionClaim :=
  { market := FR, affectedMarkets := [DE, FR, IT], substantiallyAffected := [DE, FR, IT],
    suedAtDefendantDomicile := true, optsForLexFori := true }

/-- The cartel damages claim. -/
def cartel : Claim :=
  { forum := DE, kind := .restriction cartelClaim, eventDate := d2025, liable := DE,
    victim := FR, damageCountry := FR }

#guard applicableLaw cartel == .law DE
#guard applicableLaw { cartel with kind := .restriction { cartelClaim with optsForLexFori := false } } ==
  .law FR
#guard applicableLaw { cartel with
    kind := .restriction { cartelClaim with affectedMarkets := [FR, FR] } } == .law FR
#guard applicableLaw { cartel with
    kind := .restriction { cartelClaim with substantiallyAffected := [FR] } } == .law FR
#guard applicableLaw { cartel with
    kind := .restriction { cartelClaim with suedAtDefendantDomicile := false } } == .law FR
#guard applicableLaw { cartel with
    kind := .restriction { cartelClaim with eachDefendantAffectsForum := false } } == .law FR
#guard applicableLaw { cartel with
    choice := some { law := CH, timing := .afterEvent } } == .law DE

/-! ## Environmental damage (Art. 7) -/

/-- Emissions from a plant in the Czech Republic damage forests in Germany; both parties are
    habitually resident in Austria. -/
def emissions : Claim :=
  { forum := DE, kind := .environmental false, eventDate := d2025, liable := AT, victim := AT,
    damageCountry := DE, eventCountry := CZ }

#guard applicableLaw emissions == .law DE
#guard applicableLaw { emissions with kind := .environmental true } == .law CZ
#guard applicableLaw { emissions with closer := some AT } == .law DE

/-! ## Intellectual property (Arts. 8 and 13) -/

/-- Infringement of a German patent by sales in Germany: Art. 8(1). A choice of Swiss law is
    ineffective (Art. 8(3)). -/
def patent : Claim :=
  { forum := DE, kind := .ip DE none, eventDate := d2025, liable := PL, victim := DE,
    damageCountry := DE, choice := some { law := CH, timing := .afterEvent } }

#guard applicableLaw patent == .law DE

/- Infringement of an EU trade mark by goods offered from Spain: for questions not governed by
    the EU trade mark Regulation, Spanish law (Art. 8(2)). -/
#guard applicableLaw { patent with kind := .ip FR (some ES) } == .law ES

/-! ## Industrial action (Art. 9) -/

/-- A Finnish union's strike in Finland against a ferry operator established in Estonia. -/
def strike : Claim :=
  { forum := FI, kind := .industrialAction FI, eventDate := d2025, liable := FI, victim := EE,
    damageCountry := EE }

#guard applicableLaw strike == .law FI
#guard applicableLaw { strike with victim := FI, kind := .industrialAction EE } == .law FI
#guard applicableLaw { strike with closer := some EE } == .law FI

/-! ## Unjust enrichment, negotiorum gestio, culpa in contrahendo (Arts. 10 to 12) -/

/-- A payment made twice under a supply contract governed by Dutch law: Art. 10(1). -/
def doublePayment : Claim :=
  { forum := NL, kind := .unjustEnrichment (some NL) BE, eventDate := d2025, liable := BE,
    victim := FR, damageCountry := BE }

#guard applicableLaw doublePayment == .law NL
#guard applicableLaw { doublePayment with kind := .unjustEnrichment none BE } == .law BE
#guard applicableLaw { doublePayment with kind := .unjustEnrichment none BE, victim := BE } ==
  .law BE
#guard applicableLaw { doublePayment with kind := .unjustEnrichment none BE, liable := FR } ==
  .law FR
#guard applicableLaw { doublePayment with closer := some LU } == .law LU

/-- A Portuguese resident repairs the burst pipes of an absent neighbour's house in Spain:
    Art. 11(3). -/
def neighbour : Claim :=
  { forum := ES, kind := .negotiorumGestio none ES, eventDate := d2025, liable := DE,
    victim := PT, damageCountry := ES }

#guard applicableLaw neighbour == .law ES
#guard applicableLaw { neighbour with liable := PT } == .law PT

/-- Negotiations broken off for a distribution contract that would have been governed by
    Italian law: Art. 12(1). -/
def brokenTalks : Claim :=
  { forum := IT, kind := .culpaInContrahendo (some IT), eventDate := d2025, liable := SE,
    victim := IT, damageCountry := IT, closer := some SE }

#guard applicableLaw brokenTalks == .law IT
#guard applicableLaw { brokenTalks with kind := .culpaInContrahendo none } == .law SE
#guard applicableLaw { brokenTalks with kind := .culpaInContrahendo none, closer := none } ==
  .law IT

/-! ## Freedom of choice (Art. 14) -/

/- A consumer and a business agree before the event that Irish law will govern torts:
    invalid (Art. 14(1)(b)); the objective law applies. -/
#guard applicableLaw { skiing with
    choice := some { law := IE, timing := .beforeEvent, freelyNegotiated := true } } == .law DE

/- Two companies freely negotiate a choice of Irish law before the event: valid. -/
#guard applicableLaw { skiing with
    choice := some { law := IE, timing := .beforeEvent, allCommercial := true,
                     freelyNegotiated := true } } == .law IE

/- The same in standard terms not freely negotiated: invalid. -/
#guard applicableLaw { skiing with
    choice := some { law := IE, timing := .beforeEvent, allCommercial := true } } == .law DE

/- An agreement after the accident: valid, also for an environmental claim (Art. 7 allows a
    choice). -/
#guard applicableLaw { emissions with choice := some { law := AT, timing := .afterEvent } } ==
  .law AT

/- Art. 14(2) and (3): all elements in France, Swiss law chosen: French mandatory provisions
    and Union mandatory provisions still apply. -/
#guard mandatoryRules CH [FR, FR] == { domesticOf := some FR, unionLaw := true,
                                       forumOverriding := true }

/- Elements in France and Germany, US law chosen: Art. 14(3) only. -/
#guard mandatoryRules US [FR, DE] == { domesticOf := none, unionLaw := true,
                                       forumOverriding := true }

/- Elements in Denmark and Germany: Denmark is not a "Member State" under Art. 1(4), so
    Art. 14(3) is not triggered. -/
#guard (mandatoryRules US [DK, DE]).unionLaw == false

/- German law chosen, all elements in Germany: no Art. 14(2) protection needed. -/
#guard (mandatoryRules DE [DE]).domesticOf == none

/-! ## Common rules (Arts. 15 to 26) -/

#guard Issue.basisOfLiability.governedBy == .lexCausae
#guard Issue.prescription.governedBy == .lexCausae
#guard Issue.burdenOfProof.governedBy == .lexCausae
#guard Issue.evidenceProcedure.governedBy == .lexFori
#guard Issue.formalValidity.governedBy == .lexCausaeOrPlaceOfAct

/- Art. 17: the safety rules of the place and time of the event (the Czech plant). -/
#guard emissions.safetyRules == (CZ, d2025)

#guard directActionAvailable false true
#guard !directActionAvailable false false
#guard formallyValid false true
#guard modeOfProofAdmissible false true true
#guard !modeOfProofAdmissible false true false
#guard subrogationLaw DE FR == DE
#guard recourseLaw IT ES == IT
#guard substantiveLawApplied US FR == US
#guard !mayRefuseOnPublicPolicy false

/- Art. 23: a US company whose Irish branch caused the damage is habitually resident in
    Ireland; a self-employed architect living in Belgium with her practice in Luxembourg is
    resident in Luxembourg when acting in business. -/
#guard habitualResidence (.body US (some IE)) true == IE
#guard habitualResidence (.body US none) true == US
#guard habitualResidence (.natural BE (some LU)) true == LU
#guard habitualResidence (.natural BE (some LU)) false == BE

/-! ## Final provisions (Arts. 29, 30, 32) -/

#guard decide (privacyStudyDeadline < applicationDate)
#guard decide (applicationDate < applicationReportDeadline)
#guard conventionNotificationDeadline == art29ApplicationDate

end EuLaw.CivilJustice.RomeII.Tests
