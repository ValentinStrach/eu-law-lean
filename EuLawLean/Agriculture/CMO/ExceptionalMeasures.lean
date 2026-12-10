/-!
# Common Market Organisation: exceptional measures (Arts. 219 to 222)

Regulation (EU) No 1308/2013, Part V, Chapter I, consolidated version 02013R1308-20260818,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02013R1308-20260818>, retrieved from
CELLAR on 10 December 2026.

* Art. 219(1) (as amended by Regulation (EU) 2021/2117): the Commission may adopt delegated acts
  against threats of market disturbance (significant price rises or falls, or other events),
  where the situation or its effects are likely to continue or deteriorate, and provided that
  any other measures available under the Regulation appear insufficient or not suitable.
  Art. 219(2): not for the products of Section 2 of Part XXIV of Annex I, unless decided by a
  delegated act under the urgency procedure of Art. 228.
* Art. 220: measures concerning animal diseases, plant pests and loss of consumer confidence
  (taken here as an input condition).
* Art. 221(3): emergency measures to resolve specific problems only if it is not possible to
  adopt the required measures under Art. 219 or 220. Art. 221(4): in force for at most twelve
  months. Art. 221(5): the European Parliament and the Council are informed within two working
  days of adoption.
* Art. 222(1) (as replaced by Regulation (EU) 2026/1739, applicable from 18 August 2026): during
  periods of severe imbalance, the Commission may disapply Art. 101(1) TFEU to agreements and
  decisions of farmers, their associations, recognised producer organisations, their
  associations and recognised interbranch organisations that do not undermine the internal
  market, strictly aim to stabilise the sector and fall under one or more of seven categories;
  new: it may make support from the agricultural reserve (Art. 16 of Regulation (EU) 2021/2116)
  available to the Member States concerned. Art. 222(3): such agreements are valid for up to six
  months, and the Commission may authorise them for a further period of up to six months.

The former crisis reserve of Art. 226 was deleted by Regulation (EU) 2021/2117; the agricultural
reserve is now in Art. 16 of Regulation (EU) 2021/2116 (not modelled).

Assumptions: durations are whole months; Art. 222(3) is read as allowing a single further
period (the text speaks of "a further period"); the legal assessments (threat of disturbance,
severe imbalance, insufficiency of other measures) are inputs.
-/

namespace EuLaw.Agriculture.CMO.ExceptionalMeasures

/-! ## Art. 219 -/

/-- The conditions of Art. 219(1) and (2). -/
structure DisturbanceCase where
  threatOfDisturbance : Bool
  likelyToContinueOrDeteriorate : Bool
  otherMeasuresInsufficient : Bool
  /-- The product is listed in Section 2 of Part XXIV of Annex I. -/
  partXXIVSection2 : Bool
  /-- A delegated act under the urgency procedure extends the measures to such products. -/
  urgencyExtension : Bool
  deriving DecidableEq, Repr

def art219Available (c : DisturbanceCase) : Bool :=
  c.threatOfDisturbance && c.likelyToContinueOrDeteriorate && c.otherMeasuresInsufficient &&
    (!c.partXXIVSection2 || c.urgencyExtension)

/-! ## Art. 221 -/

/-- Art. 221(3): emergency measures only where Arts. 219 and 220 cannot be used. -/
def art221Available (specificProblem art219Possible art220Possible : Bool) : Bool :=
  specificProblem && !art219Possible && !art220Possible

/-- Art. 221(4): duration of an emergency measure. -/
def art221DurationLawful (months : Nat) : Bool := months ≤ 12

/-! ## Art. 222 -/

/-- Art. 222(1), points (a) to (g). -/
inductive Category where
  | withdrawalOrFreeDistribution | transformationProcessing | privateStorage | jointPromotion
  | qualityRequirements | jointPurchasingInputs | temporaryProductionPlanning
  deriving DecidableEq, Repr

/-- Parties to which Art. 222(1) may apply. -/
inductive Party where
  | farmer | farmersAssociation | associationOfAssociations | recognisedPO
  | associationOfRecognisedPOs | recognisedIBO
  /-- Any other undertaking, for example a processor or a retailer. -/
  | other
  deriving DecidableEq, Repr

/-- An agreement or decision for which the derogation is sought. -/
structure Agreement where
  parties : List Party
  categories : List Category
  severeImbalance : Bool
  undermineInternalMarket : Bool
  strictlyStabilising : Bool
  /-- Initial validity and the further authorised period, in months. -/
  initialMonths : Nat
  extensionMonths : Nat := 0
  deriving DecidableEq, Repr

def Agreement.eligible (a : Agreement) : Bool :=
  a.severeImbalance && !a.undermineInternalMarket && a.strictlyStabilising &&
    !a.categories.isEmpty && a.parties.all (· != .other)

/-- Art. 222(3): up to six months, plus a further period of up to six months. -/
def Agreement.validityLawful (a : Agreement) : Bool :=
  a.initialMonths ≤ 6 && a.extensionMonths ≤ 6

/-! ## Theorems -/

/-- Art. 221 is subsidiary: it is unavailable whenever Art. 219 can be used. -/
theorem art221_subsidiary (p a220 : Bool) : art221Available p true a220 = false := by
  simp [art221Available]

/-- An Art. 222 derogation never lasts more than twelve months. -/
theorem art222_max_twelve (a : Agreement) (h : a.validityLawful = true) :
    a.initialMonths + a.extensionMonths ≤ 12 := by
  simp [Agreement.validityLawful] at h
  omega

/-- A processor or retailer cannot be party to an agreement covered by Art. 222. -/
theorem art222_other_excluded (a : Agreement) (h : Party.other ∈ a.parties) :
    a.eligible = false := by
  simp only [Agreement.eligible]
  have : a.parties.all (· != .other) = false := by
    rw [List.all_eq_false]
    exact ⟨_, h, by decide⟩
  simp [this]

end EuLaw.Agriculture.CMO.ExceptionalMeasures
