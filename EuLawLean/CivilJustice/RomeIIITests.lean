import EuLawLean.CivilJustice.RomeIII

/-!
# Rome III, Regulation 1259/2010: tests

Divorce cases between spouses of various nationalities, modelled on typical situations; persons
are fictitious. `Country.other` stands for a hypothetical third State whose law has no divorce
(or no equal access), not for a real State. The Italian case follows the facts of C-249/19
(Italian law requiring a prior legal separation, Romanian forum).
-/

namespace EuLaw.CivilJustice.RomeIII.Tests

open EuLaw.CivilJustice.RomeIII
open EuLaw.CivilJustice.BrusselsIa (Country)
open EuLaw.CivilJustice.BrusselsIa.Country
open EuLaw.Time

-- Content of national laws: the hypothetical State `other` has no divorce
def laws : LawInfo := { providesDivorce := fun c => c != .other, requiresPriorSeparation := fun c => c == IT }

-- A hypothetical State with divorce but no equal access on grounds of sex
def lawsUnequal : LawInfo := { providesDivorce := fun _ => true, equalAccess := fun c => c != .other }

-- Participating Member States and dates (Arts. 3, 18 and 21)
#guard participatingStates.length == 17
#guard participating DE && participating .LT && participating EL && participating EE
#guard !participating NL && !participating IE && !participating PL && !participating US
#guard inForce == ⟨2010, 12, 30⟩
#guard reviewDate 0 == ⟨2015, 12, 31⟩
#guard reviewDate 2 == ⟨2025, 12, 31⟩
#guard appliesTo FR ⟨2012, 6, 21⟩ && !appliesTo FR ⟨2012, 6, 20⟩
#guard appliesTo .LT ⟨2014, 5, 22⟩ && !appliesTo .LT ⟨2014, 5, 21⟩
#guard appliesTo EL ⟨2015, 7, 29⟩ && !appliesTo EL ⟨2015, 7, 28⟩
#guard appliesTo EE ⟨2018, 2, 11⟩ && !appliesTo EE ⟨2017, 12, 1⟩
#guard !appliesTo NL ⟨2026, 1, 1⟩

-- Art. 8(a): French-German couple living in Germany, German court seised
def frDe : Snapshot :=
  { residenceA := DE, residenceB := DE, commonResidence := some DE,
    nationalitiesA := [FR], nationalitiesB := [DE] }
def caseFrDe : Case := { forum := DE, seised := ⟨2026, 3, 2⟩, atSeisure := frDe }
#guard caseFrDe.applicableLaw laws == some DE
#guard (art8 frDe DE ⟨2026, 3, 2⟩).2 == .commonResidence

-- Art. 8(b): last common residence in France ended 1 March 2025; the wife still lives there,
-- the husband moved to Italy; the Italian court is seised
def split (nat : Option Country) : Snapshot :=
  { residenceA := FR, residenceB := IT, lastCommonResidence := some FR, oneStillResides := true,
    lastCommonEnded := some ⟨2025, 3, 1⟩, nationalitiesA := [IT], nationalitiesB := [IT, FR],
    commonNationality := nat }
def caseSplit (d : Date) (nat : Option Country) : Case :=
  { forum := IT, seised := d, atSeisure := split nat }
-- seised exactly one year after: still within Art. 8(b)
#guard (caseSplit ⟨2026, 3, 1⟩ (some IT)).applicableLaw laws == some FR
-- one day later: Art. 8(c), common Italian nationality
#guard (caseSplit ⟨2026, 3, 2⟩ (some IT)).applicableLaw laws == some IT
#guard (art8 (split (some IT)) IT ⟨2026, 3, 2⟩).2 == .commonNationality
-- no common nationality retained: Art. 8(d), the forum
#guard (art8 (split none) BE ⟨2026, 3, 2⟩) == (BE, .forum)

-- Art. 10 and C-249/19: Italian law requires a prior legal separation but provides for divorce,
-- so the Romanian court applies Italian law under Art. 8(a)
def jeSnap : Snapshot :=
  { residenceA := IT, residenceB := IT, commonResidence := some IT,
    nationalitiesA := [RO], nationalitiesB := [RO] }
def caseJE : Case := { forum := RO, seised := ⟨2018, 2, 20⟩, atSeisure := jeSnap }
#guard caseJE.applicableLaw laws == some IT

-- Art. 4: German-American couple living in New York, German court: the law of a third State
def nySnap : Snapshot :=
  { residenceA := US, residenceB := US, commonResidence := some US,
    nationalitiesA := [DE], nationalitiesB := [US] }
def caseNY : Case := { forum := DE, seised := ⟨2026, 5, 4⟩, atSeisure := nySnap }
#guard caseNY.applicableLaw laws == some US

-- Art. 10: the law designated by Art. 8(a) has no divorce, or no equal access: the forum's law
def otherSnap : Snapshot :=
  { residenceA := .other, residenceB := .other, commonResidence := some .other,
    nationalitiesA := [.other], nationalitiesB := [AT] }
def caseOther : Case := { forum := AT, seised := ⟨2026, 5, 4⟩, atSeisure := otherSnap }
#guard caseOther.applicableLaw laws == some AT
#guard caseOther.applicableLaw lawsUnequal == some AT

-- Art. 5(1)(c) and Art. 7(1): Spanish-Dutch couple living in the Netherlands (not
-- participating) chose Spanish law in 2020; the Belgian court is seised in 2026
def nlSnap : Snapshot :=
  { residenceA := NL, residenceB := NL, commonResidence := some NL,
    nationalitiesA := [ES], nationalitiesB := [NL] }
def chooseES : Agreement := { designation := .state ES, concluded := ⟨2020, 9, 14⟩, atConclusion := nlSnap }
def caseNL (a : Agreement) : Case :=
  { forum := BE, seised := ⟨2026, 1, 12⟩, atSeisure := nlSnap, agreement := some a }
#guard (caseNL chooseES).applicableLaw laws == some ES
-- not signed by both spouses: invalid, so Art. 8(a) gives Dutch law
def unsigned : Agreement := { chooseES with signedByBoth := false }
#guard (caseNL unsigned).applicableLaw laws == some NL
-- concluded after the court was seised (Art. 5(2)): invalid
def late : Agreement := { chooseES with concluded := ⟨2026, 2, 1⟩ }
#guard (caseNL late).applicableLaw laws == some NL
-- the law of a State with no connection is not permitted by Art. 5(1)
def chooseUS : Agreement := { chooseES with designation := .state US }
#guard (caseNL chooseUS).applicableLaw laws == some NL
-- Art. 5(1)(d): the law of the forum, resolved to Belgian law
def chooseForum : Agreement := { chooseES with designation := .lawOfForum }
#guard (caseNL chooseForum).applicableLaw laws == some BE
-- Art. 18(1), second subparagraph: a 2011 agreement is given effect on the same conditions
def early : Agreement := { chooseES with concluded := ⟨2011, 3, 1⟩ }
#guard (caseNL early).applicableLaw laws == some ES

-- Art. 7(2): both spouses in Germany, where (hypothetically) notarial form is required
def deSnap : Snapshot :=
  { residenceA := DE, residenceB := DE, commonResidence := some DE,
    nationalitiesA := [PT], nationalitiesB := [DE] }
def notarial : Agreement :=
  { designation := .state PT, concluded := ⟨2024, 6, 3⟩, atConclusion := deSnap,
    extraRequired := fun c => c == DE }
def caseDE (a : Agreement) : Case :=
  { forum := DE, seised := ⟨2026, 4, 20⟩, atSeisure := deSnap, agreement := some a }
#guard !(notarial.formallyValid ⟨2026, 4, 20⟩)
#guard (caseDE notarial).applicableLaw laws == some DE
def notarised : Agreement := { notarial with extraMet := fun c => c == DE }
#guard (caseDE notarised).applicableLaw laws == some PT

-- Art. 7(3): one spouse in Germany, the other in France (no additional requirement there):
-- meeting the French requirements suffices
def deFrSnap : Snapshot :=
  { residenceA := DE, residenceB := FR, nationalitiesA := [PT], nationalitiesB := [DE] }
def deFr : Agreement := { notarial with atConclusion := deFrSnap }
#guard deFr.formallyValid ⟨2026, 4, 20⟩

-- Art. 7(4): one spouse in Germany, the other in Poland (not participating): German form needed
def dePlSnap : Snapshot :=
  { residenceA := DE, residenceB := PL, nationalitiesA := [PT], nationalitiesB := [DE] }
def dePl : Agreement := { notarial with atConclusion := dePlSnap }
#guard !(dePl.formallyValid ⟨2026, 4, 20⟩)
#guard ({ dePl with extraMet := fun c => c == DE } : Agreement).formallyValid ⟨2026, 4, 20⟩

-- Art. 5(3): designation before the court, recorded, where the law of the forum allows it
def inCourt : Agreement :=
  { designation := .state PT, concluded := ⟨2026, 6, 1⟩, atConclusion := deSnap,
    beforeCourt := true, recorded := true, writing := false }
#guard ({ caseDE inCourt with forumAllowsInCourt := true } : Case).applicableLaw laws == some PT
#guard (caseDE inCourt).applicableLaw laws == some DE

-- Art. 5(1)(b) versus Art. 8(b): no one-year limit for a choice
def oldSplitT : Snapshot :=
  { residenceA := FR, residenceB := IT, lastCommonResidence := some FR, oneStillResides := true,
    lastCommonEnded := some ⟨2015, 1, 1⟩, nationalitiesA := [IT], nationalitiesB := [IT] }
#guard permitted oldSplitT IT (.state FR)
#guard art8b oldSplitT ⟨2026, 1, 1⟩ == none

-- Art. 9: conversion of an Italian legal separation into divorce before a French court
def convSnap : Snapshot := { residenceA := FR, residenceB := FR, commonResidence := some FR }
def caseConv : Case :=
  { forum := FR, seised := ⟨2026, 9, 1⟩, atSeisure := convSnap, conversionOf := some IT }
#guard caseConv.applicableLaw laws == some IT
def noConversion : LawInfo := { laws with providesConversion := fun c => c != IT }
#guard caseConv.applicableLaw noConversion == some FR

-- Art. 18 and Art. 21: Estonian court seised before and after 11 February 2018
def eeSnap : Snapshot := { residenceA := EE, residenceB := EE, commonResidence := some EE }
#guard ({ forum := EE, seised := ⟨2018, 2, 10⟩, atSeisure := eeSnap } : Case).applicableLaw laws == none
#guard ({ forum := EE, seised := ⟨2018, 2, 11⟩, atSeisure := eeSnap } : Case).applicableLaw laws == some EE
-- a Dutch court is not bound by the Regulation
#guard ({ forum := NL, seised := ⟨2026, 1, 5⟩, atSeisure := eeSnap } : Case).applicableLaw laws == none

-- Art. 1 and C-372/16: private divorce before a religious court; excluded matters
#guard ({ caseFrDe with publicAuthority := false } : Case).applicableLaw laws == none
#guard ({ caseFrDe with matter := .maintenance } : Case).applicableLaw laws == none
#guard ({ caseFrDe with matter := .legalSeparation } : Case).applicableLaw laws == some DE
#guard ({ caseFrDe with conflictOfLaws := false } : Case).applicableLaw laws == none

-- Arts. 12, 13, 14(c), 15, 16 and 19
#guard mayRefuse .manifest && !mayRefuse .mere
#guard mayDeclineDivorce false true && !mayDeclineDivorce true true
#guard art14c (none : Option Nat) (some 2) 3 == 2
#guard art14c (some 1) (some 2) 3 == 1
#guard art15 (none : Option Nat) 4 == 4
#guard !requiredForInternalConflict true
#guard conventionApplies true false && !conventionApplies true true

-- C-61/24: a diplomat's posting
#guard !residenceNotPrecluded true true false
#guard residenceNotPrecluded true true true
#guard residenceNotPrecluded false false false

end EuLaw.CivilJustice.RomeIII.Tests
