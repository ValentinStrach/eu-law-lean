import EuLawLean.CivilJustice.Succession

/-!
# Succession Regulation 650/2012: tests

Cross-border successions modelled on three judgments of the Court of Justice (facts simplified)
and on typical situations. Persons are fictitious.
-/

namespace EuLaw.CivilJustice.Succession.Tests

open EuLaw.CivilJustice.Succession
open EuLaw.Time
open EuLaw.CivilJustice.BrusselsIa.Country

-- Scope and application in time (Arts. 1, 83, 84)

#guard entryIntoForce == ⟨2012, 8, 16⟩
#guard Question.succession.inScope
#guard Question.maintenanceByDeath.inScope
#guard !Question.matrimonialProperty.inScope
#guard !Question.trusts.inScope
#guard !Question.revenueCustomsAdministrative.inScope
#guard appliesToDeath ⟨2015, 8, 17⟩
#guard !appliesToDeath ⟨2015, 8, 16⟩

-- Denmark and Ireland are not bound (recitals 82 and 83)
#guard bound DE && bound PL && bound LT
#guard !bound DK && !bound IE && !bound CH && !bound UK

-- C-218/16 Kubicka: a Polish national resident in Germany chooses Polish law in her will; the
-- legacy by vindication falls under the chosen law (no renvoi, Art. 34(2)).
def kubicka : Deceased :=
  { death := ⟨2018, 3, 1⟩, residence := DE, nationalities := [PL],
    choice := some { law := PL, madeOn := ⟨2015, 11, 18⟩, nationalitiesAtChoice := [PL] } }

#guard applicableLaw .succession kubicka == .law PL .choice

-- C-558/16 Mahnkopf: a German resident in Germany; the surviving spouse's fixed increase of the
-- share is a succession question (Art. 1(1)).
def mahnkopf : Deceased := { death := ⟨2015, 8, 29⟩, residence := DE, nationalities := [DE] }

#guard applicableLaw .succession mahnkopf == .law DE .habitualResidence
#guard applicableLaw .matrimonialProperty mahnkopf == .outOfScope

-- C-80/19 E.E.: a Lithuanian national resident in Germany, with an apartment in Lithuania.
def ee : Deceased :=
  { death := ⟨2017, 6, 1⟩, residence := DE, nationalities := [LT], assets := [LT] }
def eeProc : Proceedings := { seisedOn := ⟨2017, 12, 1⟩ }

#guard applicableLaw .succession ee == .law DE .habitualResidence
#guard ground ee eeProc DE == some .general
#guard ground ee eeProc LT == none

-- A death before 17 August 2015 (Art. 83(1))
#guard applicableLaw .succession { ee with death := ⟨2015, 8, 16⟩ } == .beforeApplication

-- Art. 22: a choice of a law of which the person is not a national is invalid
def badChoice : Deceased :=
  { death := ⟨2020, 1, 1⟩, residence := FR, nationalities := [FR],
    choice := some { law := IT, madeOn := ⟨2018, 1, 1⟩, nationalitiesAtChoice := [FR] } }

#guard applicableLaw .succession badChoice == .law FR .habitualResidence

-- Art. 22(1): nationality at death suffices, and any of several nationalities
#guard applicableLaw .succession { badChoice with nationalities := [FR, IT] } == .law IT .choice

-- Counterexample: before 17 August 2015 a choice of the law of the residence (not a nationality)
-- can stay valid under the earlier private international law (Art. 83(2)).
def oldChoice : Deceased :=
  { death := ⟨2019, 5, 5⟩, residence := BE, nationalities := [NL],
    choice := some { law := BE, madeOn := ⟨2010, 1, 1⟩, nationalitiesAtChoice := [NL],
                     validUnderEarlierRules := true } }

#guard applicableLaw .succession oldChoice == .law BE .choice
def lateChoice : Choice :=
  { law := BE, madeOn := ⟨2016, 1, 1⟩, nationalitiesAtChoice := [NL],
    validUnderEarlierRules := true }
def oldChoiceLate : Deceased := { oldChoice with choice := some lateChoice }
#guard applicableLaw .succession oldChoiceLate == .law BE .habitualResidence

-- Art. 83(4): a pre-2015 disposition made under the law of a nationality is a deemed choice
#guard applicableLaw .succession { oldChoice with choice := none, deemedChoice := some NL } ==
  .law NL .choice

-- Art. 21(2): manifestly closer connection displaces the residence
def mover : Deceased :=
  { death := ⟨2024, 2, 2⟩, residence := ES, nationalities := [SE], closerConnection := some SE }

#guard applicableLaw .succession mover == .law SE .closerConnection

-- Art. 34: renvoi from the law of a third State of residence
def swissResident : Deceased :=
  { death := ⟨2025, 4, 4⟩, residence := CH, nationalities := [FR], assets := [FR, IT] }

#guard applicableLaw .succession swissResident == .law CH .habitualResidence
#guard applicableLaw .succession swissResident (.refersTo FR false) == .law FR .habitualResidence
#guard applicableLaw .succession swissResident (.refersTo US true) == .law US .habitualResidence
#guard applicableLaw .succession swissResident (.refersTo US false) == .law CH .habitualResidence
-- Denmark is a third State here: a referral is followed only if Danish law applies itself
#guard applicableLaw .succession swissResident (.refersTo DK false) == .law CH .habitualResidence
-- After a choice of a third State's law there is no renvoi (Art. 34(2))
def usChoice : Choice := { law := US, madeOn := ⟨2020, 1, 1⟩, nationalitiesAtChoice := [US] }
def dualSwiss : Deceased :=
  { swissResident with nationalities := [FR, US], choice := some usChoice }
#guard applicableLaw .succession dualSwiss (.refersTo FR false) == .law US .choice

-- Art. 10: subsidiary jurisdiction
def swissProc : Proceedings := { seisedOn := ⟨2025, 9, 1⟩ }
#guard ground swissResident swissProc FR == some .subsidiary
#guard ground swissResident swissProc IT == none
#guard ground { swissResident with nationalities := [US] } swissProc IT == some .assetsOnly
#guard ground swissResident swissProc CH == none

-- A French national left Italy for Switzerland two years before death, with assets in both
-- France and Italy. France takes the whole succession under Art. 10(1)(a), so Italy has
-- jurisdiction under neither Art. 10(1)(b) nor the local-assets rule of Art. 10(2).
private def previouslyInItaly : Deceased :=
  { swissResident with previousResidence := some (IT, ⟨2023, 5, 1⟩) }

#guard ground previouslyInItaly swissProc FR == some .subsidiary
#guard ground previouslyInItaly swissProc IT == none
-- With both nationalities each forum satisfies Art. 10(1)(a) on its own terms.
private def dualNational := { previouslyInItaly with nationalities := [FR, IT] }
#guard ground dualNational swissProc IT == some .subsidiary
#guard ground dualNational swissProc FR == some .subsidiary
-- A nationality without local assets, or one from a non-participating State even with assets,
-- leaves Italy's Art. 10(1)(b) jurisdiction intact.
#guard ground { previouslyInItaly with assets := [IT] } swissProc IT == some .subsidiary
#guard ground { previouslyInItaly with nationalities := [DK, IE], assets := [DK, IE, IT] }
  swissProc IT == some .subsidiary
-- Italy's whole-estate jurisdiction under (1)(b) also excludes a French assets-only forum.
#guard ground { previouslyInItaly with nationalities := [US] } swissProc FR == none

-- Art. 10(1)(b): previous residence in Austria, five years
def formerAustrian : Deceased :=
  { death := ⟨2024, 6, 1⟩, residence := US, nationalities := [US], assets := [AT],
    previousResidence := some (AT, ⟨2020, 1, 10⟩) }

#guard ground formerAustrian { seisedOn := ⟨2025, 1, 10⟩ } AT == some .subsidiary
#guard ground formerAustrian { seisedOn := ⟨2025, 1, 11⟩ } AT == some .assetsOnly

-- Art. 11: forum necessitatis
def noAssets : Deceased := { death := ⟨2024, 6, 1⟩, residence := TR, nationalities := [TR] }
def necProc : Proceedings :=
  { seisedOn := ⟨2025, 1, 1⟩, thirdStateImpossible := true, sufficientConnection := [EL] }
#guard ground noAssets necProc EL == some .necessitatis
#guard ground noAssets { necProc with thirdStateImpossible := false } EL == none

-- Arts. 7 and 11: a French national living abroad chooses French law in a will. All assets
-- are in the third State, where proceedings are impossible. The French court has a sufficient
-- connection (a finding). A law choice alone leaves the exceptional forum available.
private def frenchLawAbroad : Deceased :=
  { noAssets with
    nationalities := [FR]
    assets := [TR]
    choice := some { law := FR, madeOn := ⟨2020, 1, 1⟩, nationalitiesAtChoice := [FR] } }
private def emergency : Proceedings := { necProc with sufficientConnection := [FR, EL] }
#guard chosenMS frenchLawAbroad == some FR
#guard ground frenchLawAbroad emergency FR == some .necessitatis
#guard ground frenchLawAbroad { emergency with agreement := some FR, agreementForm := false }
  FR == some .necessitatis
#guard ground frenchLawAbroad { emergency with thirdStateImpossible := false } FR == none
#guard ground frenchLawAbroad emergency DE == none

-- Express acceptance or a valid court agreement places jurisdiction in France and excludes
-- necessity elsewhere. An estate asset in France independently supplies an Art. 10 forum.
#guard ground frenchLawAbroad { emergency with accepted := true } FR == some .chosenLaw
#guard ground frenchLawAbroad { emergency with accepted := true } EL == none
#guard ground frenchLawAbroad { emergency with agreement := some FR } FR == some .agreement
#guard ground frenchLawAbroad { emergency with agreement := some FR } EL == none
#guard ground { frenchLawAbroad with assets := [TR, FR] } emergency FR == some .subsidiary
#guard ground { frenchLawAbroad with assets := [TR, FR] } emergency EL == none

-- Ireland and Denmark courts never have jurisdiction under the Regulation
#guard ground { ee with residence := IE } eeProc IE == none

-- Arts. 5 to 7: choice-of-court agreement for the courts of the chosen law
def kubickaAgreement : Proceedings := { seisedOn := ⟨2018, 6, 1⟩, agreement := some PL }
#guard ground kubicka kubickaAgreement PL == some .agreement
#guard ground kubicka kubickaAgreement DE == none
#guard ground kubicka { kubickaAgreement with agreementForm := false } DE == some .general
#guard ground kubicka { seisedOn := ⟨2018, 6, 1⟩, declined := true } PL == some .chosenLaw
#guard ground kubicka { seisedOn := ⟨2018, 6, 1⟩, declined := true } DE == none
#guard ground kubicka { seisedOn := ⟨2018, 6, 1⟩, accepted := true } PL == some .chosenLaw
-- An agreement for courts other than those of the chosen law is not valid (Art. 5(1))
#guard ground kubicka { seisedOn := ⟨2018, 6, 1⟩, agreement := some FR } FR == none

-- Arts. 24 and 25: disposition law at the day of making
def atMaking : Deceased := { death := ⟨2016, 1, 1⟩, residence := PT, nationalities := [IT] }
#guard dispositionLaw atMaking none == PT
def choiceIT : Choice := { law := IT, madeOn := ⟨2016, 1, 1⟩, nationalitiesAtChoice := [IT] }
def choiceES : Choice := { law := ES, madeOn := ⟨2016, 1, 1⟩, nationalitiesAtChoice := [IT] }
#guard dispositionLaw atMaking (some choiceIT) == IT
#guard dispositionLaw atMaking (some choiceES) == PT
#guard !multiAgreementAdmissible [DE, IT] (fun c => c == DE)
#guard multiAgreementAdmissible [DE, AT] (fun c => c == DE || c == AT)

-- Art. 27: formal validity
def will : WrittenDisposition :=
  { madeIn := ES, nationalities := [UK], domiciles := [ES], residences := [ES],
    immovablesIn := [FR] }
#guard formallyValid will (fun c => c == UK)
#guard formallyValid will (fun c => c == FR)
#guard !formallyValid will (fun c => c == DE)
def revocation : WrittenDisposition :=
  { madeIn := DE, nationalities := [], domiciles := [], residences := [] }
#guard revocationFormallyValid revocation will (fun c => c == UK) (fun c => c == UK)
#guard !formallyValid revocation (fun c => c == UK)

-- Arts. 39 to 41: recognition
#guard recognised DE PL {}
#guard recognised DE PL { wrongOnSubstance := true }
#guard !recognised DE PL { publicPolicy := true }
#guard !recognised DE IE {}
#guard !recognised DK PL {}

-- Art. 50(5): appeal periods (Monday 2 March 2026)
#guard appealDeadline [] ⟨2026, 3, 2⟩ false == ⟨2026, 4, 1⟩
#guard appealDeadline [] ⟨2026, 3, 2⟩ true == ⟨2026, 5, 1⟩

-- Art. 70(3): certified copies of the Certificate
def copy1 : CertifiedCopy := { issued := ⟨2026, 1, 15⟩ }
#guard copy1.expiry == ⟨2026, 7, 15⟩
#guard copy1.usable ⟨2026, 7, 15⟩
#guard !copy1.usable ⟨2026, 7, 16⟩
#guard ({ copy1 with exceptionalMonths := some 12 } : CertifiedCopy).usable ⟨2026, 12, 1⟩
#guard ({ copy1 with exceptionalMonths := some 3 } : CertifiedCopy).expiry == ⟨2026, 7, 15⟩
#guard (copy1.extend ⟨2026, 7, 20⟩).usable ⟨2026, 12, 1⟩
#guard !({ copy1 with suspended := true } : CertifiedCopy).usable ⟨2026, 2, 1⟩
#guard !mayIssueCopy true

-- Non-vacuity witness: a valid agreement giving exclusive jurisdiction to the chosen-law courts
theorem witness_agreement : ∃ d p, ground d p PL = some .agreement :=
  ⟨kubicka, kubickaAgreement, by decide⟩

-- Counterexample: a choice under the transitional rule need not be of a nationality law
theorem counterexample_old_choice :
    ∃ d : Deceased,
      applicableLaw .succession d = .law BE .choice ∧ !d.nationalities.contains BE :=
  ⟨oldChoice, by decide, by decide⟩

end EuLaw.CivilJustice.Succession.Tests
