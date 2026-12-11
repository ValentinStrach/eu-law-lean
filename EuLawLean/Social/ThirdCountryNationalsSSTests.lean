import EuLawLean.Social.ThirdCountryNationalsSS

/-!
# Tests: Regulation (EC) No 859/2003 (third-country nationals)

Invented cases, two of them shaped on the facts of C-465/14 (a United States national resident
in Austria with a Netherlands career) and C-247/09 (a third-country national resident in Germany
and working in Switzerland). Whether the United Kingdom counts as a Member State is set
explicitly in each context.
-/

namespace EuLaw.Social.ThirdCountryNationalsSSTests

open EuLaw.Time
open EuLaw.Social.ThirdCountryNationalsSS

/-! ## Dates (Art. 3) -/

#guard application859 == ⟨2003, 6, 1⟩
#guard application1231 == ⟨2011, 1, 1⟩

/-! ## Contexts -/

def ctx2002 : Context := ⟨⟨2002, 12, 1⟩, true⟩
def ctx2008 : Context := ⟨⟨2008, 3, 1⟩, true⟩
def ctx2015 : Context := ⟨⟨2015, 9, 1⟩, true⟩
def ctx2015noUK : Context := ⟨⟨2015, 9, 1⟩, false⟩
-- The last day before 1231/2010 and its first day.
def ctxEve : Context := ⟨⟨2010, 12, 31⟩, true⟩
def ctxDay : Context := ⟨⟨2011, 1, 1⟩, true⟩

/-! ## Territorial regime (recitals, Art. 2 of 1231/2010) -/

#guard regime ctx2008 (.code .AT) (.code .NL) == .reg859
#guard regime ctx2015 (.code .AT) (.code .NL) == .reg1231
#guard regime ctxEve (.code .FR) (.code .IE) == .reg859
#guard regime ctxDay (.code .FR) (.code .IE) == .reg1231
-- The United Kingdom keeps 859/2003 after 2011, while it counts as a Member State.
#guard regime ctx2015 (.code .IE) .uk == .reg859
#guard regime ctx2015noUK (.code .IE) .uk == .none
-- Denmark is bound by neither Regulation.
#guard regime ctx2008 (.code .DK) (.code .SE) == .none
#guard regime ctx2015 (.code .SE) (.code .DK) == .none
-- Switzerland and Norway are not Member States.
#guard regime ctx2008 (.code .DE) (.code .CH) == .none
#guard regime ctx2015 (.code .FI) (.code .NO) == .none
-- Before 1 June 2003.
#guard regime ctx2002 (.code .AT) (.code .NL) == .none

/-! ## Personal scope (Art. 1) -/

-- A United States national resident in Austria, formerly employed under Netherlands law.
def usInAustria : Person :=
  { nationality := .thirdCountry, otherwiseCovered := false, capacity := .own,
    legalResidence := some (.code .AT), links := [.code .AT, .code .NL] }

#guard covered859 ctx2008 usInAustria
#guard !covered1231 ctx2008 usInAustria
#guard !covered859 ctx2015 usInAustria
#guard covered1231 ctx2015 usInAustria
#guard !covered859 ctx2002 usInAustria

-- Resident in Germany and working in Switzerland (the facts of C-247/09).
def workerInSwitzerland : Person :=
  { nationality := .thirdCountry, otherwiseCovered := false, capacity := .own,
    legalResidence := some (.code .DE), links := [.code .DE, .code .CH] }

#guard !covered859 ctx2008 workerInSwitzerland

-- Recital 12: links only with a third country and one Member State.
def onlyThirdCountry : Person :=
  { nationality := .thirdCountry, otherwiseCovered := false, capacity := .own,
    legalResidence := some (.code .IT), links := [.code .IT, .other] }

#guard !covered859 ctx2008 onlyThirdCountry

-- Resident in Denmark with a link to Sweden.
def residentInDenmark : Person :=
  { nationality := .thirdCountry, otherwiseCovered := false, capacity := .own,
    legalResidence := some (.code .DK), links := [.code .SE] }

#guard !covered859 ctx2008 residentInDenmark

-- A survivor resident in Ireland, with links to the United Kingdom and France.
def survivorInIreland : Person :=
  { nationality := .thirdCountry, otherwiseCovered := false, capacity := .survivor,
    legalResidence := some (.code .IE), links := [.uk, .code .FR] }

#guard covered859 ctx2015 survivorInIreland
#guard covered1231 ctx2015 survivorInIreland
#guard !covered859 ctx2015noUK survivorInIreland

-- A refugee is covered by 1408/71 itself, not through 859/2003.
def refugee : Person := { survivorInIreland with nationality := .refugee }

#guard !covered859 ctxEve refugee

-- A family member already covered by 1408/71 on another ground.
def derivedRights : Person :=
  { usInAustria with capacity := .familyMember, otherwiseCovered := true }

#guard !covered859 ctx2008 derivedRights

-- No legal residence.
def irregular : Person := { usInAustria with legalResidence := none }

#guard !covered859 ctx2008 irregular

/-! ## Annex -/

def germanFamily (p : GermanPermit) : Claim := ⟨.familyBenefits, .code .DE, p, false⟩
def austrianFamily (b : Bool) : Claim := ⟨.familyBenefits, .code .AT, .otherTitle, b⟩

#guard annexAllows (germanFamily .aufenthaltserlaubnis)
#guard annexAllows (germanFamily .aufenthaltsberechtigung)
#guard !annexAllows (germanFamily .otherTitle)
#guard annexAllows (austrianFamily true)
#guard !annexAllows (austrianFamily false)
-- Pensions in Germany are not subject to the Annex condition.
#guard annexAllows ⟨.otherBranch, .code .DE, .otherTitle, false⟩
-- Family benefits in France are not subject to it either.
#guard annexAllows ⟨.familyBenefits, .code .FR, .otherTitle, false⟩

def residentInGermany : Person :=
  { workerInSwitzerland with links := [.code .DE, .code .BE] }

#guard applies859 ctx2008 residentInGermany (germanFamily .aufenthaltserlaubnis)
#guard !applies859 ctx2008 residentInGermany (germanFamily .otherTitle)

/-! ## Transitional provisions (Art. 2) -/

-- Art. 2(1) and (3): a contingency of 2001 gives a right from 1 June 2003.
#guard rightsFrom ⟨2001, 3, 15⟩ == ⟨2003, 6, 1⟩
#guard rightsFrom ⟨2004, 2, 1⟩ == ⟨2004, 2, 1⟩

-- Art. 2(2): an Austrian period before 2003 counts; a Netherlands period that national law did
-- not recognise as insured (C-465/14) does not.
def careerPeriods : List InsurancePeriod :=
  [⟨.code .AT, ⟨1990, 1, 1⟩, 120, true⟩, ⟨.code .NL, ⟨1960, 1, 1⟩, 48, false⟩,
   ⟨.code .AT, ⟨2004, 1, 1⟩, 24, true⟩]

#guard countedMonths careerPeriods == 144

-- Art. 2(6): the two years end on 1 June 2005 (a Wednesday).
#guard requestDeadline [] == ⟨2005, 6, 1⟩
#guard (⟨2005, 6, 1⟩ : Date).weekday == .wednesday
-- With a public holiday on 1 June 2005, the deadline moves to the next working day.
#guard requestDeadline [⟨2005, 6, 1⟩] == ⟨2005, 6, 2⟩

def suspendedEarly : Request := ⟨.suspended, false, ⟨2004, 1, 10⟩, none⟩
def suspendedOnDeadline : Request := ⟨.suspended, false, ⟨2005, 6, 1⟩, none⟩
def suspendedLate : Request := ⟨.suspended, false, ⟨2006, 3, 1⟩, none⟩
def lumpSumPaid : Request := ⟨.notAwarded, true, ⟨2004, 1, 10⟩, none⟩
def lateReview : Request := ⟨.pensionAwarded, true, ⟨2007, 5, 2⟩, some ⟨2007, 1, 1⟩⟩
def noBasis : Request := ⟨.noneOfThese, false, ⟨2004, 1, 10⟩, none⟩

#guard effect [] suspendedEarly == some ⟨⟨2003, 6, 1⟩, false⟩
#guard effect [] suspendedOnDeadline == some ⟨⟨2003, 6, 1⟩, false⟩
#guard effect [] suspendedLate == some ⟨⟨2006, 3, 1⟩, true⟩
#guard effect [] lumpSumPaid == none
-- Art. 2(5) and (7): a late pension review, with an earlier national date.
#guard effect [] lateReview == some ⟨⟨2007, 1, 1⟩, true⟩
#guard effect [] noBasis == none

end EuLaw.Social.ThirdCountryNationalsSSTests
