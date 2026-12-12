import EuLawLean.Economy.SURE

/-!
# SURE (Council Regulation (EU) 2020/672): tests

Worked cases for `SURE.lean`, checked against the OJ text (CELEX 32020R0672). Amounts in euro
cents. The loan amounts, GNI weights, contributions and dates of availability below are
hypothetical figures, not those of the Council implementing decisions or of the 2020 budget.
-/

namespace EuLaw.Economy.SURETests

open EuLaw.Time EuLaw.Economy.SURE
open EuLaw.Institutions (MemberState)
open EuLaw.Institutions.MemberState

/-! ## Arts. 5, 9, 12 and 16: figures -/

#guard maxAmount == 100 * billion
#guard topThreeCap == 60 * billion
#guard annualDueCap == 10 * billion
#guard guaranteeThreshold == 25 * billion
#guard inForce == ⟨2020, 5, 20⟩

/-! ## Art. 3: request -/

def reqMarch : Request := ⟨⟨2020, 3, 16⟩, true, true, true⟩
def reqJanuary : Request := ⟨⟨2020, 1, 15⟩, true, true, true⟩
def reqNotSevere : Request := ⟨⟨2020, 3, 16⟩, false, true, true⟩

#guard mayRequest reqMarch
#guard mayRequest ⟨⟨2020, 2, 1⟩, true, true, true⟩
#guard !mayRequest reqJanuary
#guard !mayRequest reqNotSevere

-- Arts. 1(2) and 3(2): EUR 8 billion for short-time work, EUR 1 billion for health: primarily.
def usesA : List (Measure × Nat) := [(.shortTimeWork, 8 * billion), (.healthRelated, 1 * billion)]
def usesB : List (Measure × Nat) := [(.similarMeasure, 1 * billion), (.healthRelated, 2 * billion)]
#guard usedPrimarily usesA
#guard !usedPrimarily usesB
#guard usesCovered [.shortTimeWork, .healthRelated] usesA
#guard !usesCovered [.shortTimeWork] usesA

/-! ## Art. 6: decision and procedure -/

def decItaly : Decision :=
  ⟨italy, 27 * billion, 15, true, 10, 18, true, true, [.shortTimeWork, .similarMeasure]⟩
def decNoAssessment : Decision := { decItaly with art3Assessment := false }
def procOk : Procedure := ⟨true, true, true, true, true⟩
def procNoProposal : Procedure := { procOk with commissionProposal := false }

#guard decItaly.contentComplete
#guard !decNoAssessment.contentComplete
#guard procOk.ok
#guard !procNoProposal.ok

-- Art. 7: three instalments within the maximum of ten and within the amount.
#guard instalmentsOk decItaly [10 * billion, 10 * billion, 7 * billion]
#guard !instalmentsOk decItaly []
#guard !instalmentsOk decItaly [20 * billion, 10 * billion]

/-! ## Arts. 5 and 9(1): the portfolio -/

def portfolio : Portfolio :=
  [(italy, 27 * billion), (spain, 21 * billion), (poland, 11 * billion), (portugal, 5 * billion)]

#guard totalGranted portfolio == 64 * billion
#guard grantedTo portfolio spain == 21 * billion
#guard top3Sum (perState portfolio) == 59 * billion
#guard topThreeOk portfolio

-- Portugal rises to EUR 12 billion and replaces Poland among the three largest: exactly 60.
#guard top3Sum (perState (portfolio ++ [(portugal, 7 * billion)])) == 60 * billion
#guard topThreeOk (portfolio ++ [(portugal, 7 * billion)])

-- A further EUR 2 billion to Spain takes the three largest to EUR 61 billion: refused.
#guard !topThreeOk (portfolio ++ [(spain, 2 * billion)])

-- But the same EUR 2 billion to a fourth Member State is allowed by Art. 9(1).
#guard topThreeOk (portfolio ++ [(greece, 2 * billion)])

-- Art. 5: within EUR 100 billion, or not.
#guard withinMaximum (64 * billion) (36 * billion)
#guard !withinMaximum (64 * billion) (37 * billion)

/-! ## Arts. 6 and 12: adoption -/

def decSpain : Decision :=
  ⟨spain, 2 * billion, 15, true, 5, 18, true, true, [.shortTimeWork]⟩
def decGreece : Decision :=
  ⟨greece, 2 * billion, 15, true, 5, 18, true, true, [.shortTimeWork]⟩

#guard mayAdopt ⟨2020, 9, 25⟩ true 0 reqMarch procOk portfolio decGreece
#guard !mayAdopt ⟨2020, 9, 25⟩ true 0 reqMarch procOk portfolio decSpain
-- Art. 12(1): not before the Instrument is available.
#guard !mayAdopt ⟨2020, 9, 25⟩ false 0 reqMarch procOk portfolio decGreece
-- Art. 12(3): not after 31 December 2022 without extension.
#guard mayAdopt ⟨2022, 12, 31⟩ true 0 reqMarch procOk portfolio decGreece
#guard !mayAdopt ⟨2023, 1, 2⟩ true 0 reqMarch procOk portfolio decGreece
-- Art. 12(4): one extension runs to 30 June 2023, two to 31 December 2023.
#guard availabilityEnd 0 == ⟨2022, 12, 31⟩
#guard availabilityEnd 1 == ⟨2023, 6, 30⟩
#guard availabilityEnd 2 == ⟨2023, 12, 31⟩
#guard mayAdopt ⟨2023, 1, 2⟩ true 1 reqMarch procOk portfolio decGreece
#guard mayExtend true true
#guard !mayExtend false true

/-! ## Art. 9(2): amounts due by the Union per year -/

def scheduleOk : Schedule := [(2025, 8 * billion), (2026, 10 * billion), (2030, 9 * billion)]
def scheduleBad : Schedule := [(2025, 8 * billion), (2025, 3 * billion)]
#guard annualCapOk scheduleOk
#guard !annualCapOk scheduleBad
#guard dueIn scheduleBad 2025 == 11 * billion
#guard dueIn scheduleOk 2027 == 0

/-! ## Arts. 8 and 10: refinancing and repayment -/

#guard mayRefinance true 50 40
#guard !mayRefinance false 50 40
#guard !mayRefinance true 40 50

-- Art. 10(2): due on Thursday 30 April 2026; 20 TARGET2 business days before, skipping Good
-- Friday (3 April) and Easter Monday (6 April): Tuesday 31 March 2026.
#guard transferDay Assistance.target2Holidays2026 ⟨2026, 4, 30⟩ == ⟨2026, 3, 31⟩

/-! ## Art. 11: guarantees -/

-- Hypothetical GNI weights: Germany 4, every other Member State 1 (total 30).
def gni : MemberState → Nat
  | germany => 4
  | _ => 1

#guard totalOf gni EuLaw.Institutions.allStates == 30
#guard firstCall gni (30 * billion) germany == 4 * billion
#guard firstCall gni (30 * billion) france == 1 * billion
-- France fails to honour EUR 1 billion: the others are called pro rata without France (29).
#guard additionalCall gni france billion france == 0
#guard additionalCall gni france billion germany == 4 * billion / 29
#guard additionalCall gni france billion malta == billion / 29
-- The call is capped by what remains of the guarantee.
#guard cappedCall (5 * billion) (4 * billion) (2 * billion) == billion
#guard (Guarantee.valid ⟨5 * billion, true, true, true⟩)
#guard !(Guarantee.valid ⟨5 * billion, true, false, true⟩)
#guard mayCall ⟨5 * billion, true, true, true⟩ false

/-! ## Art. 12(1): availability -/

def equalGni : MemberState → Nat := fun _ => 1
def oneBillionEach : MemberState → Nat := fun _ => billion
def missingGermany : MemberState → Nat
  | germany => 0
  | _ => billion
def tooLittle : MemberState → Nat := fun _ => 9 * billion / 10
def germanyTooMuch : MemberState → Nat
  | germany => 2 * billion
  | _ => billion

#guard available equalGni oneBillionEach 0
#guard !available equalGni missingGermany 0
#guard !available equalGni tooLittle 0
#guard !available equalGni germanyTooMuch 0
-- Proportionality is tested with the tolerance: one cent too much is allowed with tol = 1.
def oneCentMore : MemberState → Nat
  | germany => billion + 1
  | _ => billion
#guard !available equalGni oneCentMore 0
#guard available equalGni oneCentMore 1

/-! ## Arts. 13 and 14: reporting -/

-- Hypothetical day of availability: 22 September 2020.
#guard reportDeadline ⟨2020, 9, 22⟩ 0 == ⟨2021, 3, 22⟩
#guard reportDeadline ⟨2020, 9, 22⟩ 1 == ⟨2021, 9, 22⟩
#guard plannedInfoDate ⟨2020, 10, 1⟩ 0 == ⟨2021, 4, 1⟩
#guard plannedExpenditureInfoDue true
#guard extensionProposed true true

end EuLaw.Economy.SURETests
