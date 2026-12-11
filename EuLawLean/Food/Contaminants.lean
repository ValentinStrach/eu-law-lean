import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Time.Calendar

/-!
# Contaminants in food, Council Regulation (EEC) No 315/93

Council Regulation (EEC) No 315/93 of 8 February 1993 laying down Community procedures for
contaminants in food (OJ L 37, 13.2.1993, p. 1), ELI <http://data.europa.eu/eli/reg/1993/315/oj>.

Version used: consolidated version 01993R0315-20090807, retrieved from CELLAR. CELLAR records
two amending acts, both consolidated in that version: Regulation (EC) No 1882/2003 (committee
procedure under Decision 1999/468/EC, Art. 8(1) and (2)) and Regulation (EC) No 596/2009
(regulatory procedure with scrutiny for the maximum tolerances, Art. 2(3), Art. 8(3) and (4)).
CELLAR records no later amending act. All nine articles are in force. Pending proposals were not
checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(1): a contaminant is a substance not intentionally added to food, present as a result
  of production (including crop husbandry, animal husbandry and veterinary medicine),
  manufacture, processing, preparation, treatment, packing, packaging, transport or holding, or
  of environmental contamination; extraneous matter (insect fragments, animal hair) is excluded.
* Art. 1(2): the Regulation does not apply to contaminants subject to more specific Community
  rules; the Commission publishes and updates a list of those rules in the C series.
* Art. 1(3): provisions on contaminants are adopted under this Regulation, except those of the
  specific rules.
* Art. 2(1): food with a contaminant in an amount unacceptable from the public health viewpoint,
  in particular at a toxicological level, shall not be placed on the market.
* Art. 2(2): contaminant levels are kept as low as can reasonably be achieved by following good
  practices at all the stages of Art. 1 (ALARA).
* Art. 2(3): the Commission may establish maximum tolerances for specific contaminants by the
  regulatory procedure with scrutiny (Art. 8(3)), or by the urgency procedure (Art. 8(4)) on
  imperative grounds of urgency, as a non-exhaustive Community list that may include limits
  for the same contaminant in different foods, analytical detection limits and a reference to
  the sampling and analysis methods.
* Art. 3: provisions which may affect public health are adopted after consulting the Scientific
  Committee for Food.
* Art. 4(1): a Member State that, on new information or a reassessment, has reason to suspect
  that a contaminant in food, although compliant, is a health risk may temporarily suspend or
  restrict the provisions in its territory; it informs the other Member States and the
  Commission immediately, with reasons. Art. 4(2): the Commission examines the reasons in the
  committee, gives its opinion immediately and takes measures confirming, amending or repealing
  the national measure by the procedure of Art. 8(2).
* Art. 5(1): no national prohibition, restriction or impediment, for reasons relating to
  contaminant levels, of food complying with the Regulation or its implementing provisions.
  Art. 5(2): where no Community maximum tolerance exists, national provisions apply subject to
  the Treaty. Art. 5(3)(a): Member States maintaining domestic provisions inform the Commission
  and the other Member States within six months after adoption (8 August 1993). Art. 5(3)(b):
  new national legislation is communicated with reasons; committee consultation if the
  Commission considers it useful or a Member State requests it; the measures may be taken only
  three months after communication and if the Commission's opinion is not negative; if it is
  negative, the Commission initiates the Art. 8(2) procedure before the three months expire.
* Art. 6: annual report of the Commission to the committee.
* Art. 7: report to the Council four years after entry into force (1 March 1997).
* Art. 8(1): the Standing Committee on the Food Chain and Animal Health (Art. 58 of Regulation
  178/2002). Art. 8(2): Arts. 5 and 7 of Decision 1999/468/EC, with the period of its Art. 5(6)
  set at three months. Art. 8(3): Art. 5a(1) to (4) and Art. 7 (regulatory procedure with
  scrutiny). Art. 8(4): Art. 5a(1), (2), (4) and (6) and Art. 7 (urgency).
* Art. 9: entry into force on 1 March 1993.

Not modelled: the maximum levels themselves. They are set by Commission measures adopted under
Art. 2(3), which were not read in this run; the levels used in the tests are hypothetical. The
internal mechanics of Decision 1999/468/EC (not read in this run) are not modelled beyond the
three-month period that Art. 8(2) fixes.

Assumptions:
* Art. 2(1) and (3): exceeding an applicable Community maximum tolerance is treated as an amount
  unacceptable from the public health viewpoint (the tolerances are established "pursuant to
  paragraph 1"). Below the tolerance, unacceptability remains a separate toxicological input,
  since the list is non-exhaustive and Art. 4(1) contemplates a risk from compliant food.
* Art. 2(1) and Art. 14 of Regulation 178/2002: an amount unacceptable at a toxicological level
  makes the food injurious to health (`toSafetyAssessment`).
* Art. 2(2): the ALARA duty is a separate qualitative input (good practices followed); it is a
  duty of the operator and does not by itself bar placing on the market.
* Art. 1(2): whether more specific Community rules cover the contaminant is an input; the
  Commission's list in the C series was not read.
* Art. 5(3)(b): an absence of Commission opinion is read as "not negative". After a negative
  opinion the measure may be taken only if the Art. 8(2) procedure determines that it may be
  implemented, with or without amendments.
* Art. 5(3)(b), Art. 7 and Art. 5(3)(a): periods in months are computed with `Date.addMonths`.
* Art. 4(1): "immediately" is modelled as information given no later than the day the
  measure is taken.
-/

namespace EuLaw.Food.Contaminants

open EuLaw.Time

/-! ## Art. 1: definition and scope -/

/-- Art. 1(1), second subparagraph: the stage or cause through which a substance comes to be
    present in food. -/
inductive Origin where
  /-- Production: crop husbandry. -/
  | cropHusbandry
  /-- Production: animal husbandry. -/
  | animalHusbandry
  /-- Production: veterinary medicine. -/
  | veterinaryMedicine
  /-- Production: other operations. -/
  | otherProduction
  /-- Manufacture. -/
  | manufacture
  /-- Processing. -/
  | processing
  /-- Preparation. -/
  | preparation
  /-- Treatment. -/
  | treatment
  /-- Packing. -/
  | packing
  /-- Packaging. -/
  | packaging
  /-- Transport. -/
  | transport
  /-- Holding. -/
  | holding
  /-- Environmental contamination. -/
  | environmental
  deriving DecidableEq, Repr

/-- Art. 1(1): a substance found in food. -/
structure Presence where
  /-- The substance was intentionally added to the food (for example an additive). -/
  intentionallyAdded : Bool
  /-- The stage or cause of its presence, if it is one of those listed in Art. 1(1). -/
  origin : Option Origin
  /-- Extraneous matter such as insect fragments or animal hair. -/
  extraneousMatter : Bool := false
  /-- Art. 1(2): the contaminant is the subject of more specific Community rules. -/
  specificRules : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(1): the substance is a contaminant. -/
def isContaminant (p : Presence) : Bool :=
  !p.intentionallyAdded && p.origin.isSome && !p.extraneousMatter

/-- Art. 1(2): the Regulation applies to the contaminant only if no more specific Community
    rules cover it. -/
def applies (p : Presence) : Bool := isContaminant p && !p.specificRules

/-- Art. 1(3): provisions relating to the contaminant are adopted in accordance with this
    Regulation (and not with the specific rules). -/
def adoptedUnderThisRegulation (p : Presence) : Bool := applies p

/-- Art. 1(1): an intentionally added substance is never a contaminant. -/
theorem intentional_not_contaminant (p : Presence) (h : p.intentionallyAdded = true) :
    isContaminant p = false := by
  simp [isContaminant, h]

/-- Art. 1(1), last sentence: extraneous matter is never a contaminant. -/
theorem extraneous_not_contaminant (p : Presence) (h : p.extraneousMatter = true) :
    isContaminant p = false := by
  simp [isContaminant, h]

/-- Art. 1(2): contaminants covered by more specific rules are outside the Regulation. -/
theorem specificRules_excluded (p : Presence) (h : p.specificRules = true) :
    applies p = false := by
  simp [applies, h]

/-- Art. 1(1): any listed origin, without intention and not extraneous, gives a contaminant
    (non-vacuity of the definition for every origin). -/
theorem contaminant_of_origin (o : Origin) :
    isContaminant ⟨false, some o, false, false⟩ = true := rfl

/-- Art. 2(h) of Regulation 178/2002 (reused): a contaminant as such is not food; the
    Regulation governs the food in which it is present. -/
theorem contaminant_itself_not_food (ingested : Bool) :
    GeneralFoodLaw.isFood ⟨ingested, ingested, some .residueOrContaminant, false⟩ = false :=
  GeneralFoodLaw.excluded_not_food _ _ rfl

/-! ## Art. 2(3): Community maximum tolerances -/

/-- Art. 2(3): one entry of the non-exhaustive Community list. Levels are in micrograms per
    kilogram. -/
structure Tolerance where
  /-- The contaminant (identified by name). -/
  contaminant : String
  /-- The food or food category; first indent: limits for the same contaminant in different
      foods. -/
  food : String
  /-- The maximum level, in micrograms per kilogram. -/
  maxLevel : Nat
  /-- Second indent: an analytical detection limit, if set. -/
  detectionLimit : Option Nat := none
  /-- Third indent: a reference to the sampling and analysis methods, if set. -/
  methodReference : Option String := none
  deriving DecidableEq, Repr

/-- Art. 2(3): the tolerance listed for a contaminant in a food, if any (the list is
    non-exhaustive, so `none` is possible). -/
def toleranceFor (list : List Tolerance) (contaminant food : String) : Option Nat :=
  (list.find? (fun t => t.contaminant == contaminant && t.food == food)).map (·.maxLevel)

/-- Art. 2(3) and Art. 8(3), (4): the procedure for adopting maximum tolerances. -/
inductive Procedure where
  /-- Art. 8(2): regulatory procedure (Arts. 5 and 7 of Decision 1999/468/EC). -/
  | regulatory
  /-- Art. 8(3): regulatory procedure with scrutiny. -/
  | withScrutiny
  /-- Art. 8(4): urgency procedure. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 2(3), first subparagraph: maximum tolerances by the regulatory procedure with scrutiny,
    or by the urgency procedure on imperative grounds of urgency. -/
def toleranceProcedure (imperativeUrgency : Bool) : Procedure :=
  if imperativeUrgency then .urgency else .withScrutiny

/-- Art. 2(3): tolerances are never adopted by the plain regulatory procedure. -/
theorem tolerance_not_regulatory (u : Bool) : toleranceProcedure u ≠ .regulatory := by
  cases u <;> decide

/-! ## Art. 2(1) and (2): market prohibition and ALARA -/

/-- Art. 2(1), (2): the facts on one contaminant in one food. -/
structure Assessment where
  /-- Measured level, in micrograms per kilogram. -/
  level : Nat
  /-- Art. 2(3): the applicable Community maximum tolerance, if any. -/
  tolerance : Option Nat
  /-- Art. 2(1): the amount is otherwise unacceptable from the public health viewpoint, in
      particular at a toxicological level. -/
  toxicologicallyUnacceptable : Bool := false
  /-- Art. 2(2): good practices were followed at all the stages of Art. 1 to keep the level as
      low as can reasonably be achieved. -/
  goodPractices : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(3): the level exceeds the applicable Community maximum tolerance. -/
def exceedsTolerance (a : Assessment) : Bool :=
  match a.tolerance with
  | some t => decide (t < a.level)
  | none => false

/-- Art. 2(1): the amount is unacceptable (assumption: exceeding a tolerance counts). -/
def unacceptable (a : Assessment) : Bool := exceedsTolerance a || a.toxicologicallyUnacceptable

/-- Art. 2(1): the food may be placed on the market as regards the contaminant. -/
def mayBePlaced (a : Assessment) : Bool := !unacceptable a

/-- Art. 2(1) and (2): full compliance with Art. 2, including ALARA. -/
def compliesArt2 (a : Assessment) : Bool := mayBePlaced a && a.goodPractices

/-- Art. 2(1) and (3): food above the Community tolerance shall not be placed on the market. -/
theorem above_tolerance_banned (a : Assessment) (t : Nat) (ht : a.tolerance = some t)
    (h : t < a.level) : mayBePlaced a = false := by
  simp [mayBePlaced, unacceptable, exceedsTolerance, ht, h]

/-- Art. 2(1): a toxicologically unacceptable amount is banned even below any tolerance (the
    list is non-exhaustive). -/
theorem toxicological_banned (a : Assessment) (h : a.toxicologicallyUnacceptable = true) :
    mayBePlaced a = false := by
  simp [mayBePlaced, unacceptable, h]

/-- Art. 2(1), (3): a higher level never turns banned food into food that may be placed
    (anti-monotonicity in the level). -/
theorem mayBePlaced_antitone_level (a : Assessment) (n : Nat) (hn : a.level ≤ n)
    (h : mayBePlaced { a with level := n } = true) : mayBePlaced a = true := by
  simp only [mayBePlaced, unacceptable, exceedsTolerance, Bool.not_eq_true',
    Bool.or_eq_false_iff] at h ⊢
  obtain ⟨h1, h2⟩ := h
  refine ⟨?_, h2⟩
  cases ht : a.tolerance with
  | none => rfl
  | some t =>
    rw [ht] at h1
    simp only [decide_eq_false_iff_not, Nat.not_lt] at h1 ⊢
    omega

/-- Art. 2(3): a stricter tolerance never turns banned food into food that may be placed. -/
theorem mayBePlaced_stricter (a : Assessment) (t t' : Nat) (ht : a.tolerance = some t)
    (hle : t' ≤ t) (h : mayBePlaced { a with tolerance := some t' } = true) :
    mayBePlaced a = true := by
  simp only [mayBePlaced, unacceptable, exceedsTolerance, ht, Bool.not_eq_true',
    Bool.or_eq_false_iff, decide_eq_false_iff_not, Nat.not_lt] at h ⊢
  exact ⟨by omega, h.2⟩

/-- Art. 2(2): meeting the tolerance does not discharge the ALARA duty (counterexample). -/
theorem tolerance_not_alara :
    ∃ a : Assessment, mayBePlaced a = true ∧ compliesArt2 a = false :=
  ⟨⟨1, some 2, false, false⟩, rfl, rfl⟩

/-- Art. 2(1): the prohibition is not vacuous: some food may be placed and some may not. -/
theorem art2_nonvacuous :
    mayBePlaced ⟨1, some 2, false, true⟩ = true ∧ mayBePlaced ⟨3, some 2, false, true⟩ = false :=
  ⟨rfl, rfl⟩

/-- Assumption linking Art. 2(1) with Art. 14 of Regulation 178/2002: an unacceptable amount
    makes the food injurious to health. -/
def toSafetyAssessment (a : Assessment) : GeneralFoodLaw.SafetyAssessment :=
  { injurious := unacceptable a, unfit := false }

/-- Art. 2(1) with Art. 14(1) of Regulation 178/2002: both bans coincide under the assumption
    of `toSafetyAssessment`. -/
theorem art2_matches_gfl (a : Assessment) :
    GeneralFoodLaw.mayBePlacedOnMarket (toSafetyAssessment a) = mayBePlaced a := by
  simp [GeneralFoodLaw.mayBePlacedOnMarket, GeneralFoodLaw.SafetyAssessment.unsafe,
    toSafetyAssessment, mayBePlaced]

/-! ## Art. 3: scientific consultation -/

/-- Art. 3: consultation of the Scientific Committee for Food is required for provisions which
    may have an effect upon public health. -/
def consultationRequired (mayAffectPublicHealth : Bool) : Bool := mayAffectPublicHealth

/-! ## Art. 4: Member State safeguard -/

/-- Art. 4(1): a national safeguard measure on a contaminant in food. -/
structure Safeguard where
  /-- New information or a reassessment of existing information. -/
  newInformation : Bool
  /-- The Member State has reason to suspect a health risk. -/
  suspectedRisk : Bool
  /-- The food complies with this Regulation and its implementing provisions. -/
  foodComplies : Bool
  /-- The measure temporarily suspends or restricts the provisions (not a permanent ban). -/
  temporary : Bool
  /-- It applies only in the territory of the Member State. -/
  territorialOnly : Bool := true
  /-- The day the measure is taken. -/
  taken : Date
  /-- The day the other Member States and the Commission were informed, if they were. -/
  informed : Option Date
  /-- Reasons for the decision were given. -/
  reasonsGiven : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): the conditions for taking the measure. -/
def safeguardTrigger (s : Safeguard) : Bool := s.newInformation && s.suspectedRisk && s.foodComplies

/-- Art. 4(1): the information duty: immediate (no later than the day the measure is taken,
    by assumption) and reasoned. -/
def informedImmediately (s : Safeguard) : Bool :=
  match s.informed with
  | some d => decide (d.toDays ≤ s.taken.toDays) && s.reasonsGiven
  | none => false

/-- Art. 4(1): the measure is lawful. -/
def safeguardLawful (s : Safeguard) : Bool :=
  safeguardTrigger s && s.temporary && s.territorialOnly && informedImmediately s

/-- Art. 4(1): without information of the other Member States and the Commission, the measure
    is unlawful. -/
theorem safeguard_needs_information (s : Safeguard) (h : s.informed = none) :
    safeguardLawful s = false := by
  simp [safeguardLawful, informedImmediately, h]

/-- Art. 4(1): a safeguard concerns compliant food; non-compliant food is already banned by
    Art. 2(1) and needs no safeguard. -/
theorem safeguard_only_compliant (s : Safeguard) (h : s.foodComplies = false) :
    safeguardLawful s = false := by
  simp [safeguardLawful, safeguardTrigger, h]

/-- Art. 4(2): the Commission's decision on the national measure. -/
inductive Review where
  /-- Confirming the measure. -/
  | confirm
  /-- Amending the measure. -/
  | amend
  /-- Repealing the measure. -/
  | repeal
  deriving DecidableEq, Repr

/-- Art. 4(2): the national measure survives the review (possibly amended). -/
def survivesReview : Review → Bool
  | .confirm => true
  | .amend => true
  | .repeal => false

/-- Art. 4(2): the review follows the regulatory procedure of Art. 8(2). -/
def reviewProcedure : Procedure := .regulatory

/-! ## Art. 5: free movement and national provisions -/

/-- Art. 5(1): a national prohibition, restriction or impediment of food. -/
structure NationalMeasure where
  /-- The food complies with this Regulation and its implementing provisions. -/
  foodComplies : Bool
  /-- The measure is based on reasons relating to contaminant levels. -/
  contaminantReasons : Bool
  /-- The measure is a lawful Art. 4 safeguard. -/
  art4Safeguard : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(1), with Art. 4: the measure is not barred by Art. 5(1). Other grounds fall outside
    the Regulation (they remain subject to the Treaty). -/
def notBarredByArt5_1 (m : NationalMeasure) : Bool :=
  !m.foodComplies || !m.contaminantReasons || m.art4Safeguard

/-- Art. 5(1): compliant food may not be restricted for contaminant reasons except by an
    Art. 4 safeguard. -/
theorem compliant_free_movement (m : NationalMeasure) (h1 : m.foodComplies = true)
    (h2 : m.contaminantReasons = true) (h3 : m.art4Safeguard = false) :
    notBarredByArt5_1 m = false := by
  simp [notBarredByArt5_1, h1, h2, h3]

/-- Art. 5(2): national maximum levels apply only where no Community tolerance exists, and
    subject to the Treaty. -/
def nationalProvisionApplies (communityTolerance : Option Nat) (treatyCompliant : Bool) : Bool :=
  communityTolerance.isNone && treatyCompliant

/-- Art. 5(2) with Art. 2(3): a Community tolerance displaces the national provision. -/
theorem community_displaces_national (t : Nat) (b : Bool) :
    nationalProvisionApplies (some t) b = false := rfl

/-- Art. 5(3)(a): the adoption date of the Regulation (8 February 1993), start of the six-month
    period. -/
def adoption : Date := ⟨1993, 2, 8⟩

/-- Art. 9: publication in OJ L 37 of 13 February 1993, before entry into force. -/
def published : Date := ⟨1993, 2, 13⟩

/-- Art. 9: entry into force on 1 March 1993. -/
def inForce : Date := ⟨1993, 3, 1⟩

/-- Art. 5(3)(a): the deadline for informing of maintained domestic provisions, six months
    after adoption. -/
def maintainedProvisionsDeadline : Date := adoption.addMonths 6

/-- Art. 5(3)(a): the information on a maintained domestic provision was timely. -/
def maintainedInformedInTime (informed : Date) : Bool :=
  decide (informed.toDays ≤ maintainedProvisionsDeadline.toDays)

/-- Art. 5(3)(b): the Commission's opinion on envisaged national legislation. -/
inductive Opinion where
  /-- Not negative. -/
  | notNegative
  /-- Negative. -/
  | negative
  deriving DecidableEq, Repr

/-- Art. 5(3)(b), third subparagraph: the result of the Art. 8(2) procedure after a negative
    opinion. -/
inductive ProcedureResult where
  /-- The envisaged measures may be implemented. -/
  | approved
  /-- They may be implemented with the appropriate amendments. -/
  | approvedWithAmendments
  /-- They may not be implemented. -/
  | rejected
  deriving DecidableEq, Repr

/-- Art. 5(3)(b): envisaged new national legislation. -/
structure Envisaged where
  /-- The day the measures were communicated to the Commission and the other Member States. -/
  communicated : Date
  /-- Reasons justifying them were given. -/
  reasonsGiven : Bool
  /-- The Commission's opinion, if any (none read as not negative, by assumption). -/
  opinion : Option Opinion := none
  /-- After a negative opinion, the result of the Art. 8(2) procedure, if concluded. -/
  procedure : Option ProcedureResult := none
  deriving DecidableEq, Repr

/-- Art. 5(3)(b), second subparagraph: the earliest day the measures may be taken, three months
    after communication. -/
def earliestAdoption (e : Envisaged) : Date := e.communicated.addMonths 3

/-- Art. 5(3)(b): the opinion and the procedure allow the measures. -/
def opinionAllows (e : Envisaged) : Bool :=
  match e.opinion with
  | some .negative =>
    match e.procedure with
    | some .approved => true
    | some .approvedWithAmendments => true
    | _ => false
  | _ => true

/-- Art. 5(3)(b): the Member State may take the envisaged measures on day `d`. -/
def mayTakeMeasures (e : Envisaged) (d : Date) : Bool :=
  e.reasonsGiven && decide ((earliestAdoption e).toDays ≤ d.toDays) && opinionAllows e

/-- Art. 5(3)(b), first subparagraph: committee consultation is required if the Commission
    considers it useful or a Member State requests it. -/
def consultationOfCommittee (commissionFindsUseful memberStateRequests : Bool) : Bool :=
  commissionFindsUseful || memberStateRequests

/-- Art. 5(3)(b): the procedure after a negative opinion is the regulatory procedure of
    Art. 8(2). -/
def negativeOpinionProcedure : Procedure := .regulatory

/-- Art. 5(3)(b): permission, once given, persists on later days (monotonicity in the date). -/
theorem mayTakeMeasures_mono (e : Envisaged) {d d' : Date} (hd : d.toDays ≤ d'.toDays)
    (h : mayTakeMeasures e d = true) : mayTakeMeasures e d' = true := by
  simp only [mayTakeMeasures, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨⟨h.1.1, by omega⟩, h.2⟩

/-- Art. 5(3)(b): the standstill: nothing may be taken before the three months expire. -/
theorem standstill (e : Envisaged) (d : Date) (h : d.toDays < (earliestAdoption e).toDays) :
    mayTakeMeasures e d = false := by
  simp only [mayTakeMeasures, Bool.and_eq_false_iff]
  left; right
  simp only [decide_eq_false_iff_not]
  omega

/-- Art. 5(3)(b): a negative opinion blocks the measures until the Art. 8(2) procedure
    allows them. -/
theorem negative_blocks (e : Envisaged) (d : Date) (h1 : e.opinion = some .negative)
    (h2 : e.procedure = none) : mayTakeMeasures e d = false := by
  simp [mayTakeMeasures, opinionAllows, h1, h2]

/-- Art. 5(3)(b): the earliest day is after the communication (deadlines in order). -/
theorem communicated_le_earliest (e : Envisaged) (hv : e.communicated.Valid) :
    e.communicated.toDays ≤ (earliestAdoption e).toDays :=
  Date.toDays_le_addMonths hv 3

/-! ## Arts. 6 to 9: reports, committee, entry into force -/

/-- Art. 6: the number of reports on the development of Community legislation on contaminants
    the Commission submits to the committee each year. -/
def reportsPerYear : Nat := 1

/-- Art. 7: the report to the Council is due four years after entry into force. -/
def councilReportDue : Date := inForce.addMonths 48

/-- Art. 8(1): the committee assisting the Commission. -/
def committee : String := "Standing Committee on the Food Chain and Animal Health"

/-- Art. 8(2): the period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def art5_6PeriodMonths : Nat := 3

/-- Art. 8(2): the end of the three-month period running from a referral. -/
def art5_6PeriodEnd (referral : Date) : Date := referral.addMonths art5_6PeriodMonths

/-- Art. 9: entry into force follows publication. -/
theorem published_before_inForce : published.toDays < inForce.toDays := by decide

/-- Art. 5(3)(a) and Art. 9: the six-month information period ends after entry into force. -/
theorem inForce_before_info_deadline :
    inForce.toDays < maintainedProvisionsDeadline.toDays := by decide

end EuLaw.Food.Contaminants
