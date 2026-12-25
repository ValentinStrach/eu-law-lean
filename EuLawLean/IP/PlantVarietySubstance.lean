import EuLawLean.IP.PlantVariety
import EuLawLean.Institutions.OfficialJournal

/-!
# Community plant variety rights: general rules, property, licences, civil claims and derogations

Council Regulation (EC) No 2100/94 of 27 July 1994 on Community plant variety rights (OJ L 227,
1.9.1994, p. 1, ELI <http://data.europa.eu/eli/reg/1994/2100/oj>), consolidated version of
31 January 2008 (CELLAR 01994R2100-20080131), read on CELLAR on 25 December 2026. This module
completes `EuLawLean/IP/PlantVariety.lean`, which has the conditions of protection, the scope of
the right, its term, nullity and cancellation. The Office is in `PlantVarietyOffice.lean` and
the proceedings before it in `PlantVarietyProcedure.lean`.

## Modelled

* Arts. 1 to 5: the sole Community form of protection, its uniform effect, the national rights it
  leaves intact, the Office, the notion of variety and of variety constituents.
* Arts. 7 to 11: matters of common knowledge on the date of application, the characteristics
  examined for uniformity and stability, the disposals which do not count for novelty and the
  empowerment between persons jointly entitled.
* Arts. 13(1), (2), (7), (8) and 14(3): conditions attached to an authorisation, the limits on
  the exercise of the right, the criteria for the implementing rules on farm saving.
* Arts. 17 and 18: duty to use the variety denomination, during and after protection, and the
  limits on conflicting designations.
* Arts. 22 to 28: the right as an object of property. Art. 29: compulsory licences.
* Arts. 92 and 93: cumulative protection and national law.
* Arts. 94 and 97 to 107: infringement claims, entitlement claims, change of holder,
  jurisdiction, stay of proceedings and penalties.
* Art. 116: the derogations for varieties existing when the Regulation entered into force.

## Assumptions

* Findings of fact and assessments (public interest, good faith, confusion, reasonable terms) are
  Boolean inputs.
* Art. 22(4): where none of several joint holders has a domicile, seat or establishment in a
  Member State, the text sends directly to paragraph 2 (seat of the Office); the procedural
  representative of paragraph 1(b) then plays no part. The text is followed as it stands.
* Art. 101: references to the Lugano Convention of 1988 are kept as in the text; the States are
  numbers, with a list of the Member States and of the other Contracting Parties as inputs.
* Art. 94(2): amounts are in cents; the reduction for slight negligence is an input, floored at
  the advantage derived by the infringer.
* Art. 98(3): the five years run from the publication of the grant under Regulation 1182/71.
* Art. 116: "entry into force" is 1 September 1994, the day of publication (Art. 118(1)).
-/

namespace EuLaw.IP.PlantVariety

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## General provisions (Arts. 1 to 5) -/

/-- Arts. 1 and 3: the property rights which a system may offer for a plant variety. -/
inductive ProtectionSystem where
  /-- Art. 1: the Community plant variety right. -/
  | communityPlantVarietyRight
  /-- Art. 3: a national property right for plant varieties. -/
  | nationalRight
  /-- Any other Community industrial property right for a plant variety. -/
  | otherCommunityRight
  deriving DecidableEq, Repr

/-- Arts. 1 and 3: the Community plant variety right is the sole and exclusive form of
    Community industrial property right for varieties; national rights remain possible, subject
    to Art. 92(1). -/
def ProtectionSystem.available : ProtectionSystem → Bool
  | .communityPlantVarietyRight | .nationalRight => true
  | .otherCommunityRight => false

/-- Art. 2: operations on a Community plant variety right. -/
inductive UniformOperation where
  | grant
  | transfer
  | termination
  deriving DecidableEq, Repr

/-- Art. 2: a grant, transfer or termination is possible only for the whole territory of the
    Community: every Member State of `community` is covered by `territory`. -/
def uniformlyMade (community territory : List Nat) (_o : UniformOperation) : Bool :=
  community.all territory.contains

/-- Art. 2: leaving out one Member State makes the operation impossible. -/
theorem partial_territory_excluded (community territory : List Nat) (o : UniformOperation)
    (s : Nat) (hs : s ∈ community) (hn : territory.contains s = false) :
    uniformlyMade community territory o = false := by
  cases h : uniformlyMade community territory o
  · rfl
  · unfold uniformlyMade at h
    rw [List.all_eq_true] at h
    rw [h s hs] at hn
    exact absurd hn (by decide)

/-- Art. 4: the body established to implement the Regulation. -/
def officeName : String := "Community Plant Variety Office"

/-- Art. 5(2), (4): the facts about a plant grouping. -/
structure Grouping where
  /-- Within a single botanical taxon of the lowest known rank. -/
  singleLowestTaxon : Bool
  /-- First indent: defined by the expression of the characteristics resulting from a genotype or
      combination of genotypes. -/
  definedByGenotype : Bool
  /-- Second indent: distinguished from any other grouping by at least one characteristic. -/
  distinguished : Bool
  /-- Third indent: a unit as regards its suitability for being propagated unchanged. -/
  propagatedUnchanged : Bool
  /-- Art. 5(4): the expression varies between variety constituents of the same kind. -/
  variableExpression : Bool := false
  /-- Art. 5(4): the level of variation also results from the genotype or genotypes. -/
  variationFromGenotype : Bool := true
  deriving DecidableEq, Repr

/-- Art. 5(2), (4): the grouping is a variety, whether or not the conditions of protection are
    met; variable expression is allowed if the level of variation is genetic. -/
def Grouping.isVariety (g : Grouping) : Bool :=
  g.singleLowestTaxon && g.definedByGenotype && g.distinguished && g.propagatedUnchanged &&
  (!g.variableExpression || g.variationFromGenotype)

/-- Art. 5(1): varieties of all botanical genera and species, hybrids between genera or species
    included, may be the object of the right: the taxon is no obstacle. -/
def mayBeObject (g : Grouping) (_hybridBetweenGeneraOrSpecies : Bool) : Bool := g.isVariety

/-- Art. 5(1): hybrids are treated like any other variety. -/
theorem hybrid_no_obstacle (g : Grouping) : mayBeObject g true = mayBeObject g false := rfl

/-- Art. 5(3): variety constituents: entire plants, and parts of plants as far as they are
    capable of producing entire plants. -/
def isVarietyConstituent (entirePlant canProduceEntirePlant : Bool) : Bool :=
  entirePlant || canProduceEntirePlant

/-- Art. 5(4): a variation which does not come from the genotype excludes the variety. -/
theorem nongenetic_variation (g : Grouping) (h1 : g.variableExpression = true)
    (h2 : g.variationFromGenotype = false) : g.isVariety = false := by
  simp [Grouping.isVariety, h1, h2]

/-! ## Distinctness, uniformity and stability (Arts. 7 to 9) -/

/-- Art. 7(2): what is known of another variety. -/
structure OtherVariety where
  /-- (a) Date from which it was the object of a plant variety right or entered in an official
      register, in the Community, any State or a competent intergovernmental organisation. -/
  protectedOrRegistered : Option Date := none
  /-- (b) Date of an application for a plant variety right or for entry in such a register. -/
  applicationFiled : Option Date := none
  /-- (b) The application has led to the grant or the entry in the meantime. -/
  applicationSucceeded : Bool := false
  /-- Art. 7(1), and 7(2) last sentence: common knowledge for another reason, including the
      examples of the implementing rules. -/
  otherwiseKnown : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(2): the existence of the other variety is a matter of common knowledge on the date of
    application `app` (Art. 51). -/
def OtherVariety.commonKnowledge (v : OtherVariety) (app : Date) : Bool :=
  v.otherwiseKnown ||
  (match v.protectedOrRegistered with | some d => decide (d ≤ app) | none => false) ||
  (match v.applicationFiled with
    | some d => decide (d ≤ app) && v.applicationSucceeded | none => false)

/-- Art. 7(1): the variety is distinct if it is clearly distinguishable from every variety of
    common knowledge; each pair gives the other variety and whether it is clearly
    distinguishable from it. -/
def isDistinct (app : Date) (others : List (OtherVariety × Bool)) : Bool :=
  others.all fun p => !p.1.commonKnowledge app || p.2

/-- Art. 7(2)(b): a pending or refused application does not make a variety known. -/
theorem unsuccessful_application_not_known (d app : Date) :
    OtherVariety.commonKnowledge { applicationFiled := some d } app = false := by
  simp [OtherVariety.commonKnowledge]

/-- Arts. 8 and 9: one characteristic observed in the examination. -/
structure Characteristic where
  /-- Included in the examination for distinctness, or used for the variety description. -/
  examinedOrDescribed : Bool
  /-- Art. 8: sufficiently uniform, subject to the variation to be expected from the features of
      its propagation. -/
  sufficientlyUniform : Bool
  /-- Art. 9: unchanged after repeated propagation, or at the end of each cycle where there is a
      particular cycle of propagation. -/
  unchanged : Bool
  deriving DecidableEq, Repr

/-- Art. 8: uniform in the characteristics examined or described. -/
def isUniform (cs : List Characteristic) : Bool :=
  cs.all fun c => !c.examinedOrDescribed || c.sufficientlyUniform

/-- Art. 9: stable in the characteristics examined or described. -/
def isStable (cs : List Characteristic) : Bool :=
  cs.all fun c => !c.examinedOrDescribed || c.unchanged

/-- Arts. 8 and 9: a characteristic neither examined nor described is irrelevant. -/
theorem undescribed_irrelevant (c : Characteristic) (cs : List Characteristic)
    (h : c.examinedOrDescribed = false) :
    isUniform (c :: cs) = isUniform cs ∧ isStable (c :: cs) = isStable cs := by
  simp [isUniform, isStable, h]

/-! ## Disposals which do not count for novelty (Art. 10(2), (3)) -/

/-- Art. 10(2), (3): the circumstances of a disposal. -/
inductive DisposalKind where
  /-- An ordinary sale or disposal to others. -/
  | ordinary
  /-- Art. 10(2), first subparagraph: of variety constituents, to an official body for statutory
      purposes, or to others solely for production, reproduction, multiplication, conditioning
      or storage. -/
  | officialOrService (breederKeepsDisposal furtherDisposal usedForHybrid
      hybridDisposed : Bool)
  /-- Art. 10(2), second subparagraph: between companies, one belonging entirely to the other or
      both entirely to a third. -/
  | groupCompanies (whollyOwned furtherDisposal cooperative : Bool)
  /-- Art. 10(3), first subparagraph: material from plants grown for the purposes of
      Art. 15(b) or (c). -/
  | experimentalMaterial (furtherMultiplied varietyMentioned : Bool)
  /-- Art. 10(3), second subparagraph: due to, or in consequence of, a display at an official or
      officially recognised exhibition. -/
  | exhibition
  deriving DecidableEq, Repr

/-- Art. 10(2), (3): the disposal is left out of the novelty test. Under Art. 10(2) the breeder
    must keep the exclusive right of disposal, no further disposal may be made, and the
    constituents may not be used repeatedly for a hybrid variety which is itself disposed of.
    The rule on groups does not apply to cooperative societies. -/
def DisposalKind.excluded : DisposalKind → Bool
  | .ordinary => false
  | .officialOrService keeps further hybrid disposed => keeps && !further && !(hybrid && disposed)
  | .groupCompanies owned further coop => owned && !further && !coop
  | .experimentalMaterial multiplied mentioned => !multiplied && !mentioned
  | .exhibition => true

/-- Art. 10(1) to (3): the disposal as used by the novelty test `isNew`. -/
def DisposalKind.toDisposal (k : DisposalKind) (d : Date) (p : Place) : Disposal :=
  { date := d, place := p, excluded := k.excluded }

/-- Art. 10(2): a disposal of hybrid material reveals the parent lines used to produce it. -/
theorem hybrid_disposal_counts (d : Date) (p : Place) :
    ((DisposalKind.officialOrService true false true true).toDisposal d p).counts = true := by
  rfl

/-- Art. 10(3): an exhibition never destroys novelty. -/
theorem exhibition_never_destroys (tv : Bool) (app d : Date) (p : Place) :
    (DisposalKind.exhibition.toDisposal d p).destroysNovelty tv app = false := by
  simp [Disposal.destroysNovelty, Disposal.counts, DisposalKind.toDisposal, DisposalKind.excluded]

/-- Art. 11(5): the persons who may claim a jointly held entitlement alone: those empowered by a
    written declaration of all the others. -/
def mayClaimAlone (joint : List Nat) (declarations : List (Nat × Nat)) (p : Nat) : Bool :=
  joint.contains p && joint.all fun q => q == p || declarations.contains (q, p)

/-- Art. 11(5): a sole person entitled needs no declaration. -/
theorem sole_claims_alone (p : Nat) : mayClaimAlone [p] [] p = true := by
  simp [mayClaimAlone]

/-! ## Exercise of the right (Art. 13) and criteria for farm saving (Art. 14(3)) -/

/-- Art. 13(1), (2): an authorisation, possibly subject to conditions and limitations. -/
structure Authorisation where
  /-- Given by the holder or holders (Art. 13(1)). -/
  byHolder : Bool
  /-- The acts of Art. 13(2) covered. -/
  acts : List Act
  /-- The conditions and limitations attached are respected. -/
  conditionsRespected : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1), (2): the act is authorised. -/
def Authorisation.allows (a : Authorisation) (x : Act) : Bool :=
  a.byHolder && a.acts.contains x && a.conditionsRespected

/-- Art. 13(4), (7): the matters which the implementing rules of Art. 114 may settle: direct
    products in specific cases, and acts of derivation which come at least under Art. 13(6). -/
inductive ImplementingMatter where
  | directProducts
  | actsOfDerivation
  deriving DecidableEq, Repr

/-- Art. 13(8): the public interests whose rules limit the exercise of the right. -/
inductive ProtectedInterest where
  | publicMoralityPolicySecurity
  | healthAndLife
  | environment
  | industrialOrCommercialProperty
  | competitionTradeAgriculture
  deriving DecidableEq, Repr

/-- Art. 13(8): the exercise of the right is lawful if it violates no provision adopted on any of
    these grounds (`violated`), without prejudice to Arts. 14 and 29. -/
def exerciseLawful (violated : List ProtectedInterest) : Bool := violated.isEmpty

/-- Art. 13(8): a single violation is enough. -/
theorem one_violation (i : ProtectedInterest) (l : List ProtectedInterest) :
    exerciseLawful (i :: l) = false := rfl

/-- Art. 14(3): the features of implementing rules on farm saving. -/
structure FarmSavingRules where
  /-- First indent: a quantitative restriction below the requirements of the holding. -/
  restrictsBelowHoldingNeeds : Bool
  /-- Second indent: processing allowed by the farmer himself. -/
  processingByFarmer : Bool
  /-- Second indent: processing allowed through services supplied to him. -/
  processingByServices : Bool
  /-- Third indent: remuneration asked from small farmers. -/
  chargesSmallFarmers : Bool
  /-- Fourth indent: remuneration of other farmers, and the amount charged for licensed
      production in the same area, in cents per unit. -/
  remuneration : Nat
  licenceFee : Nat
  /-- Fifth indent: official bodies assist the monitoring organised by holders. -/
  officialBodiesMonitor : Bool
  /-- Sixth indent: farmers and processors inform the holders on request. -/
  informationOnRequest : Bool
  deriving DecidableEq, Repr

/-- Art. 14(3): the rules respect the criteria. "Sensibly lower" is read as strictly lower, the
    degree being left to the implementing rules (Regulation 1768/95). -/
def FarmSavingRules.respectCriteria (r : FarmSavingRules) : Bool :=
  !r.restrictsBelowHoldingNeeds && r.processingByFarmer && r.processingByServices &&
  !r.chargesSmallFarmers && decide (r.remuneration < r.licenceFee) &&
  !r.officialBodiesMonitor && r.informationOnRequest

/-- Art. 14(3), second indent: a Member State may still restrict how processing is organised, in
    particular to ensure the identity of the product before and after processing. -/
def processingRestrictionAllowed (byMemberState forOrganisationOfProcessing : Bool) : Bool :=
  byMemberState && forOrganisationOfProcessing

/-- Art. 14(3), sixth indent: official bodies may give information only if obtained in the
    ordinary performance of their tasks, without additional burden or costs. -/
def officialBodyMayInform (ordinaryTasks additionalBurdenOrCost : Bool) : Bool :=
  ordinaryTasks && !additionalBurdenOrCost

/-- Art. 14(3), fourth indent: charging the full licence fee breaks the criteria. -/
theorem full_fee_refused (r : FarmSavingRules) (h : r.remuneration = r.licenceFee) :
    r.respectCriteria = false := by
  simp [FarmSavingRules.respectCriteria, h]

/-! ## Variety denominations (Arts. 17 and 18) -/

/-- Art. 17(1), (2): the use made of the denomination when material is offered or disposed of to
    others for commercial purposes. -/
structure DenominationUse where
  /-- Variety constituents (Art. 17(1)) rather than other material (Art. 17(2)). -/
  constituents : Bool
  /-- The denomination designated under Art. 63 is used. -/
  denominationUsed : Bool
  /-- In writing. -/
  written : Bool := false
  /-- Readily distinguishable and clearly legible. -/
  legible : Bool := true
  /-- A trade mark, trade name or similar indication is associated with it. -/
  tradeMarkAssociated : Bool := false
  /-- The denomination is easily recognisable as such. -/
  recognisable : Bool := true
  /-- Art. 17(2): other provisions of law require it, or an authority, the purchaser or a person
      with a legitimate interest asks for it. -/
  informationDue : Bool := false
  /-- Art. 17(2): the denomination was communicated. -/
  informed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17(1), (2): correct use of the denomination. -/
def DenominationUse.correct (u : DenominationUse) : Bool :=
  if u.constituents then
    u.denominationUsed && (!u.written || u.legible) && (!u.tradeMarkAssociated || u.recognisable)
  else !u.informationDue || u.informed

/-- Art. 17(3): the duty exists while the right is in force and after its termination. -/
def denominationDutyApplies (_rightInForce : Bool) : Bool := true

/-- Art. 17(3): the end of the right changes nothing. -/
theorem duty_survives : denominationDutyApplies false = denominationDutyApplies true := rfl

/-- Art. 18(1), (2): a right in a designation identical with the denomination may be used to
    hamper its free use: never by the holder, by a third party only if granted before the
    denomination was designated. -/
def mayHamperDenomination (byHolder : Bool) (granted designated : Date) : Bool :=
  !byHolder && decide (granted < designated)

/-- Art. 18(1): the holder is always barred, even with an earlier trade mark. -/
theorem holder_never_hampers (g d : Date) : mayHamperDenomination true g d = false := rfl

/-- Art. 18(2): a right granted on the day of designation is not earlier. -/
theorem same_day_not_earlier (d : Date) : mayHamperDenomination false d d = false := by
  have h : ¬ d < d := fun h => Nat.lt_irrefl d.toDays h
  simp [mayHamperDenomination, h]

/-- Art. 18(3): use of a designation for another variety, in the Community. -/
structure OtherVarietyDesignation where
  /-- The denominated variety is protected by a Community right, or a national right in a Member
      State or a UPOV member. -/
  protectedVariety : Bool
  /-- Identical with the denomination, or liable to be confused with it. -/
  identicalOrConfusing : Bool
  /-- Same botanical species, or one published as closely related under Art. 63(5). -/
  sameOrRelatedSpecies : Bool
  deriving DecidableEq, Repr

/-- Art. 18(3): the designation may not be used for the other variety or its material. -/
def OtherVarietyDesignation.prohibited (o : OtherVarietyDesignation) : Bool :=
  o.protectedVariety && o.identicalOrConfusing && o.sameOrRelatedSpecies

/-! ## The right as an object of property (Arts. 22 to 28) -/

/-- Art. 22(1), (3): a person entered in the Register, with the Member States of the domiciles,
    seats or establishments entered, in order. -/
structure Registered where
  states : List Nat
  deriving DecidableEq, Repr

/-- Art. 22(3): the first-mentioned domicile, seat or establishment counts. -/
def Registered.state (r : Registered) : Option Nat := r.states.head?

/-- Art. 22: the Member State whose law on corresponding national rights applies to the right as
    an object of property. `holders` are in order of entry, `representative` is the
    first-mentioned procedural representative, `officeSeat` the Member State of the Office. -/
def propertyLaw (holders : List Registered) (representative : Option Registered)
    (officeSeat : Nat) : Nat :=
  match holders with
  | [h] => (h.state.or (representative.bind Registered.state)).getD officeSeat
  | hs => (hs.findSome? Registered.state).getD officeSeat

/-- Art. 22(1)(b): for a sole holder outside the Community, the representative's State. -/
theorem sole_holder_representative (r : Nat) (rest : List Nat) (seat : Nat) :
    propertyLaw [⟨[]⟩] (some ⟨r :: rest⟩) seat = r := rfl

/-- Art. 22(4): for joint holders outside the Community, the seat of the Office, whoever the
    representative is. -/
theorem joint_holders_office (rep : Option Registered) (seat : Nat) :
    propertyLaw [⟨[]⟩, ⟨[]⟩] rep seat = seat := rfl

/-- Art. 22(4): the first joint holder in order of entry who has a State prevails. -/
theorem first_joint_holder (a : Nat) (rest : List Nat) (hs : List Registered)
    (rep : Option Registered) (seat : Nat) :
    propertyLaw (⟨[]⟩ :: ⟨a :: rest⟩ :: hs) rep seat = a := rfl

/-- Art. 23(2): a transfer by assignment. -/
structure Assignment where
  /-- The successor complies with Arts. 12 and 82. -/
  successorEligible : Bool
  /-- In writing. -/
  written : Bool
  /-- Signed by the parties to the contract. -/
  signed : Bool
  /-- Result of a judgment or another act terminating court proceedings. -/
  byJudgment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 23(2): the assignment is valid; otherwise it is void. -/
def Assignment.valid (a : Assignment) : Bool :=
  a.successorEligible && (a.byJudgment || (a.written && a.signed))

/-- Art. 23(4): the transfer may be cited against a third party: documentary evidence was given
    and the transfer entered in the Register, or the third party acquired its rights after the
    transfer while knowing of it. -/
def transferCitable (evidence registered thirdPartyAfterTransfer thirdPartyKnew : Bool) : Bool :=
  (evidence && registered) || (thirdPartyAfterTransfer && thirdPartyKnew)

/-- Art. 23(3): rights acquired by third parties before the transfer are unaffected, except
    under Art. 100. -/
def earlierRightsKept (art100Applies : Bool) : Bool := !art100Applies

/-- Art. 23(4): an unregistered transfer is not citable against a third party in good faith. -/
theorem unregistered_good_faith (e after : Bool) : transferCitable e false after false = false := by
  cases e <;> cases after <;> rfl

/-- Arts. 24, 25 and 27: dealings with the right as an object of property. -/
inductive PropertyMeasure where
  /-- Art. 24: levy of execution. -/
  | levyOfExecution
  /-- Art. 24: provisional, including protective, measures. -/
  | provisionalMeasure
  /-- Art. 25: bankruptcy or like proceedings brought in a Member State; `firstBrought` is the
      Member State in which they were first brought. -/
  | bankruptcy (state firstBrought : Nat)
  /-- Art. 27(1): contractual exploitation rights, in full or in part, exclusive or not. -/
  | exploitationRight (full exclusive : Bool)
  deriving DecidableEq, Repr

/-- Arts. 24, 25 and 27(1): the right may be the subject of the measure; for bankruptcy only in
    the Member State in which proceedings were first brought. -/
def PropertyMeasure.possible : PropertyMeasure → Bool
  | .bankruptcy s f => s == f
  | _ => true

/-- Art. 26: Arts. 22 to 25 also apply to applications, with the Register of Applications in
    place of the Register of rights. -/
def registerFor (isApplication : Bool) : String :=
  if isApplication then "Register of Applications for Community Plant Variety Rights"
  else "Register of Community Plant Variety Rights"

/-- Art. 27(2): the holder may invoke the right against a licensee who contravenes a condition or
    limitation of the exploitation right. -/
def invocableAgainstLicensee (contravenesCondition : Bool) : Bool := contravenesCondition

/-- Art. 28: Arts. 22 to 27 apply to joint holders in proportion to their shares, where these
    have been determined: the part of `amount` for a share `num / den`. -/
def jointShare (amount : Nat) (share : Option (Nat × Nat)) : Option Nat :=
  share.map fun p => amount * p.1 / p.2

/-! ## Compulsory licences (Art. 29) -/

/-- Art. 29(1), (2), (5), (5a): the applications for a compulsory licence. -/
inductive LicenceApplication where
  /-- Art. 29(1): by one or more persons. -/
  | persons (publicInterest councilConsulted : Bool)
  /-- Art. 29(2): by a Member State, the Commission or an organisation set up at Community level
      and registered by the Commission, for a category of persons or for anyone. -/
  | general (eligibleApplicant publicInterest councilApproved : Bool)
  /-- Art. 29(5): by the holder in respect of an essentially derived variety. -/
  | essentiallyDerived (publicInterest councilConsulted royaltyToInitialHolder : Bool)
  /-- Art. 29(5a), first subparagraph: by the holder of a patent for a biotechnological
      invention. -/
  | biotechPatent (contractualLicenceRefused significantProgress royalty : Bool)
  /-- Art. 29(5a), second subparagraph: cross-licence to the patent holder where the variety
      holder obtained a compulsory licence under Art. 12(1) of Directive 98/44/EC. -/
  | crossLicence (licenceUnderDirective9844 reasonableTerms : Bool)
  deriving DecidableEq, Repr

/-- Art. 29(1), (2), (5), (5a): the conditions of the licence are met. -/
def LicenceApplication.conditionsMet : LicenceApplication → Bool
  | .persons pi c => pi && c
  | .general a pi c => a && pi && c
  | .essentiallyDerived pi c r => pi && c && r
  | .biotechPatent refused progress royalty => refused && progress && royalty
  | .crossLicence l t => l && t

/-- Art. 29(1), (5), (5a) "shall be granted", Art. 29(2) "may be granted". -/
def LicenceApplication.mandatory : LicenceApplication → Bool
  | .general .. => false
  | _ => true

/-- Art. 29(1), (7): the authority which grants compulsory licences in respect of a Community
    plant variety right: the Office, never a Member State. -/
inductive LicensingAuthority where
  | office
  | memberState
  deriving DecidableEq, Repr

/-- Art. 29(1), (2), (5), (5a), (7): the authority may grant the licence. -/
def mayGrantLicence (a : LicensingAuthority) (l : LicenceApplication) : Bool :=
  a == .office && l.conditionsMet

/-- Art. 29(7): no Member State may grant a compulsory licence, whatever the grounds. -/
theorem no_national_compulsory_licence (l : LicenceApplication) :
    mayGrantLicence .memberState l = false := by
  simp [mayGrantLicence]

/-- Art. 29(1), (2), (5): without public interest, only the biotechnology licences remain. -/
theorem public_interest_needed (c a r : Bool) :
    (LicenceApplication.persons false c).conditionsMet = false ∧
    (LicenceApplication.general a false c).conditionsMet = false ∧
    (LicenceApplication.essentiallyDerived false c r).conditionsMet = false := by
  cases a <;> simp [LicenceApplication.conditionsMet]

/-- Art. 29(3): what the Office stipulates when granting a licence. -/
structure LicenceTerms where
  /-- The type of acts covered. -/
  acts : List Act
  /-- Reasonable conditions, taking account of the holders affected. -/
  reasonable : Bool
  /-- The specific requirements of Art. 29(2), where the licence is for a category of persons. -/
  specificRequirements : Bool
  /-- A possible time limitation, in years. -/
  years : Option Nat := none
  /-- Obligations imposed on the holder, necessary to make use of the licence. -/
  holderObligationsNecessary : Bool := true
  deriving DecidableEq, Repr

/-- Art. 29(3): the terms are complete; `category` tells whether the licence is granted to a
    category of persons (Art. 29(2)). -/
def LicenceTerms.complete (t : LicenceTerms) (category : Bool) : Bool :=
  !t.acts.isEmpty && t.reasonable && (!category || t.specificRequirements) &&
  t.holderObligationsNecessary

/-- Art. 29(4): the first day of the `k`-th request for cancellation or amendment (from k = 1):
    the expiry of each one-year period after the grant. -/
def licenceReviewDay (grant : Date) (k : Nat) : Date := grant.addMonths (12 * k)

/-- Art. 29(4): a request is admissible after a full one-year period, within the time limitation
    if there is one, and only because the circumstances have changed. -/
def licenceReviewAdmissible (grant request : Date) (years : Option Nat)
    (circumstancesChanged : Bool) : Bool :=
  circumstancesChanged && decide (licenceReviewDay grant 1 ≤ request) &&
  (match years with | some n => decide (request ≤ grant.addMonths (12 * n)) | none => true)

/-- Art. 29(4): a change of circumstances is the sole ground. -/
theorem review_needs_change (g r : Date) (y : Option Nat) :
    licenceReviewAdmissible g r y false = false := by
  simp [licenceReviewAdmissible]

/-- Art. 29(5a), third subparagraph: the territory of the licence or cross-licence: the parts of
    the Community covered by the patent. -/
def biotechLicenceTerritory (community patentStates : List Nat) : List Nat :=
  community.filter patentStates.contains

/-- Art. 29(5a): the licence never goes beyond the patent. -/
theorem biotech_territory_within (c p : List Nat) (s : Nat)
    (h : s ∈ biotechLicenceTerritory c p) : p.contains s = true := by
  simp only [biotechLicenceTerritory, List.mem_filter] at h
  exact h.2

/-! ## Impact on other laws (Arts. 92 and 93) -/

/-- Art. 92: a national plant variety right or a patent for the same variety. -/
inductive OtherRightTiming where
  /-- Art. 92(1): granted while the Community right exists. -/
  | duringCommunityRight
  /-- Art. 92(2): granted before the Community right. -/
  | beforeCommunityRight
  deriving DecidableEq, Repr

/-- Art. 92: the effects of the other right. -/
inductive OtherRightEffect where
  /-- Art. 92(1), second sentence. -/
  | ineffective
  /-- Art. 92(2): cannot be invoked for as long as the Community right is effective. -/
  | suspended
  | invocable
  deriving DecidableEq, Repr

/-- Art. 92: the effect of the other right, depending on whether the Community right is still
    effective. -/
def otherRightEffect (t : OtherRightTiming) (communityRightEffective : Bool) : OtherRightEffect :=
  match t with
  | .duringCommunityRight => .ineffective
  | .beforeCommunityRight => if communityRightEffective then .suspended else .invocable

/-- Art. 92: while the Community right is effective no other right for the variety can be
    invoked. -/
theorem no_cumulation (t : OtherRightTiming) : otherRightEffect t true ≠ .invocable := by
  cases t <;> decide

/-- Art. 93: limitations of claims by national law apply only as expressly referred to in the
    Regulation. -/
def nationalLimitationApplies (expresslyReferredTo : Bool) : Bool := expresslyReferredTo

/-! ## Infringement and entitlement (Arts. 94 and 97 to 100) -/

/-- Art. 94(1): the infringements. -/
inductive Infringement where
  /-- (a) An act of Art. 13(2) without being entitled to do so. -/
  | unauthorisedAct (u : Use)
  /-- (b) Incorrect use of the denomination, or omission of the information of Art. 17(2). -/
  | denominationOmitted (u : DenominationUse)
  /-- (c) Use of the denomination, or a confusing designation, contrary to Art. 18(3). -/
  | confusingDesignation (o : OtherVarietyDesignation)
  deriving DecidableEq, Repr

/-- Art. 94(1): the holder may sue for an injunction, reasonable compensation or both. -/
def Infringement.actionable : Infringement → Bool
  | .unauthorisedAct u => u.infringes
  | .denominationOmitted u => !u.correct
  | .confusingDesignation o => o.prohibited

/-- Art. 94(2): the state of mind of the infringer. -/
inductive Fault where
  | none
  /-- Slight negligence: the claim may be reduced by the given amount. -/
  | slightNegligence (reduction : Nat)
  | negligence
  | intention
  deriving DecidableEq, Repr

/-- Art. 94(2): the further damage due, in cents: nothing without fault; for slight negligence a
    reduced amount, never less than the advantage derived by the infringer. -/
def furtherDamages (f : Fault) (damage advantage : Nat) : Nat :=
  match f with
  | .none => 0
  | .slightNegligence r => max (damage - r) (min advantage damage)
  | .negligence | .intention => damage

/-- Art. 94(2): the reduction never goes below the advantage derived (when it does not exceed the
    damage). -/
theorem slight_negligence_floor (r damage advantage : Nat) (h : advantage ≤ damage) :
    advantage ≤ furtherDamages (.slightNegligence r) damage advantage := by
  simp only [furtherDamages]; omega

/-- Art. 94(2): a reduction is never an increase. -/
theorem slight_negligence_le (r damage advantage : Nat) :
    furtherDamages (.slightNegligence r) damage advantage ≤ damage := by
  simp only [furtherDamages]; omega

/-- Art. 97: the law which governs a claim. -/
inductive GoverningLaw where
  /-- National law of the competent court, private international law included. -/
  | nationalLawOfCourt
  /-- Art. 97(3): this Regulation alone. -/
  | regulation
  deriving DecidableEq, Repr

/-- Art. 97: the matters on which the governing law is determined. -/
inductive ClaimMatter where
  /-- Art. 97(1): restitution of the gain made by the infringement. -/
  | restitution
  /-- Art. 97(2): other claims for acts of Art. 95, between publication and decision. -/
  | actsBeforeGrant
  /-- Art. 97(3): any other effect of the right. -/
  | otherEffects
  deriving DecidableEq, Repr

/-- Art. 97: the governing law by matter. -/
def ClaimMatter.law : ClaimMatter → GoverningLaw
  | .restitution | .actsBeforeGrant => .nationalLawOfCourt
  | .otherEffects => .regulation

/-- Art. 98(1), (2): what a person entitled may claim. -/
inductive EntitlementClaim where
  /-- Art. 98(1): transfer of the right. -/
  | transfer
  /-- Art. 98(2): to be made a joint holder. -/
  | jointHolder
  /-- Not entitled under Art. 11. -/
  | nothing
  deriving DecidableEq, Repr

/-- Art. 98(1), (2), (4): the claim, for a right granted or applied for; `holderEntitled` tells
    whether the holder (or applicant) is entitled in part. -/
def entitlementClaim (claimantEntitled holderEntitled : Bool) : EntitlementClaim :=
  if !claimantEntitled then .nothing else if holderEntitled then .jointHolder else .transfer

/-- Art. 98(3): the claim is in time: within five years of the publication of the grant, or at
    any time if the holder knew, at the grant or the acquisition, that he was not (solely)
    entitled. -/
def entitlementClaimInTime (closed : List Date) (publication claim : Date)
    (holderKnew : Bool) : Bool :=
  holderKnew || decide (claim.toDays ≤ periodEnd closed publication (.years 5))

/-- Art. 98(3): bad faith removes the time limit. -/
theorem bad_faith_no_limit (c : List Date) (p d : Date) :
    entitlementClaimInTime c p d true = true := rfl

/-- Art. 99: who may obtain an acknowledgement that varieties are initial and essentially
    derived. -/
def mayObtainIdentification (holderOfInitial breederOfDerived : Bool) : Bool :=
  holderOfInitial || breederOfDerived

/-- Art. 100(1): exploitation and other rights lapse on entry of the person entitled in the
    Register, after a complete change of holder by final judgment on Art. 98(1). -/
def rightsLapse (completeChange finalJudgment entered : Bool) : Bool :=
  completeChange && finalJudgment && entered

/-- Art. 100(2), (3): the former holder or licensee may continue: acts done, or effective and
    genuine arrangements made, before the proceedings, in good faith, and a non-exclusive right
    requested in time from the new holder (or, failing agreement, granted by the Office). -/
def mayContinue (actsOrArrangementsBefore goodFaith requestedInTime : Bool) : Bool :=
  actsOrArrangementsBefore && goodFaith && requestedInTime

/-- Art. 100(3): never in bad faith. -/
theorem bad_faith_stops (a r : Bool) : mayContinue a false r = false := by
  cases a <;> rfl

/-! ## Jurisdiction and procedure (Arts. 101 to 107) -/

/-- Art. 101(2), 102(3): the connections of a party: the State of its domicile or seat and the
    State of an establishment (determined under Arts. 52 and 53 of the Lugano Convention). -/
structure Party where
  domicile : Option Nat := none
  establishment : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 101(2)(a), (b): the State of the party within the list `states`: domicile or seat, or,
    in the absence of such, an establishment. -/
def Party.stateIn (p : Party) (states : List Nat) : Option Nat :=
  (p.domicile.filter states.contains).or (p.establishment.filter states.contains)

/-- Art. 101(2): the courts with jurisdiction over infringements in any Member State: the
    defendant's State (Member State or Contracting Party), failing which the plaintiff's Member
    State or Contracting Party, failing which that of the seat of the Office. -/
def generalForum (statesAndParties : List Nat) (defendant plaintiff : Party)
    (officeSeat : Nat) : Nat :=
  ((defendant.stateIn statesAndParties).or (plaintiff.stateIn statesAndParties)).getD officeSeat

/-- Art. 101(3): the courts of the place where the harmful event occurred may also hear
    infringement claims, for the infringements in their own Member State only. -/
def forumMayHear (court general harmfulEvent infringementState : Nat) : Bool :=
  court == general || (court == harmfulEvent && infringementState == court)

/-- Art. 101(2), last subparagraph: the general forum hears infringements in every Member
    State. -/
theorem general_forum_everywhere (g h i : Nat) : forumMayHear g g h i = true := by
  simp [forumMayHear]

/-- Art. 101(3): the forum of the harmful event does not reach infringements elsewhere. -/
theorem harmful_event_local (c g i : Nat) (h1 : c ≠ g) (h2 : i ≠ c) :
    forumMayHear c g c i = false := by
  simp [forumMayHear, h1, h2]

/-- Art. 102(1), (2): the provisions of the Lugano Convention on special jurisdiction: Art. 5(3)
    and (4) do not cover entitlement claims (Art. 98); Arts. 5(1), 17 and 18 apply despite
    Art. 101. -/
inductive LuganoRule where
  | art5_1 | art5_3 | art5_4 | art17 | art18
  deriving DecidableEq, Repr

/-- Art. 102(1), (2): the rule may be used for an entitlement claim. -/
def LuganoRule.forEntitlementClaim : LuganoRule → Bool
  | .art5_3 | .art5_4 => false
  | _ => true

/-- Art. 103: national courts apply their rules of procedure for the same type of action on
    corresponding national rights, save Arts. 104 and 105. -/
def nationalProcedureApplies (coveredByArts104Or105 : Bool) : Bool := !coveredByArts104Or105

/-- Art. 104: who brings an infringement action. -/
inductive Claimant where
  | holder
  /-- A person enjoying an exploitation right; `excluded` tells whether the action was expressly
      excluded, by agreement for an exclusive right or by the Office under Arts. 29 or
      100(2). -/
  | licensee (excluded : Bool)
  | other
  deriving DecidableEq, Repr

/-- Art. 104(1): the claimant may bring the action. -/
def Claimant.maySue : Claimant → Bool
  | .holder => true
  | .licensee e => !e
  | .other => false

/-- Art. 104(2): the claimant may intervene in the holder's action to obtain compensation for
    its own damage. -/
def Claimant.mayIntervene : Claimant → Bool
  | .licensee _ => true
  | _ => false

/-- Art. 104(2): the exclusion of the action does not exclude the intervention. -/
theorem excluded_licensee_intervenes :
    (Claimant.licensee true).maySue = false ∧ (Claimant.licensee true).mayIntervene = true := by
  decide

/-- Art. 105: a national court treats the Community right as valid, whatever a party argues. -/
def treatedAsValid (_validityContested : Bool) : Bool := true

/-- Art. 106: the effect of proceedings before the Office on an action. -/
inductive StayEffect where
  /-- Art. 106(1): no decision before the Office has decided on the application. -/
  | mustWait
  /-- Art. 106(2): the proceedings may be stayed. -/
  | mayStay
  | none
  deriving DecidableEq, Repr

/-- Art. 106: an action on Art. 98(4) (a claim on an application) must wait where it depends on
    protectability; an action on a granted right may be stayed where nullity or cancellation
    proceedings are pending and validity matters. -/
def stayEffect (onApplication dependsOnValidity officeProceedingsPending : Bool) : StayEffect :=
  if !dependsOnValidity || !officeProceedingsPending then .none
  else if onApplication then .mustWait else .mayStay

/-- Art. 107: the penalties for infringing Community rights are those of the corresponding
    national rights. -/
def penaltiesAligned (communityPenalty nationalPenalty : Nat) : Bool :=
  communityPenalty == nationalPenalty

/-! ## Derogations for existing varieties (Art. 116) -/

/-- Arts. 116 and 118(1): entry into force on the day of publication, 1 September 1994. -/
def regulationInForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce ⟨1994, 9, 1⟩ (some .dayOfPublication)

/-- Art. 116(1): the application must be made within one year of the entry into force. -/
def derogationApplicationEnd : Date := regulationInForce.addMonths 12

/-- Art. 116(1): the varieties not disposed of in the Community earlier than four years (six for
    trees and vines) before the entry into force are new; Art. 10(1)(b) still governs disposals
    outside the Community. -/
def isNewUnderDerogation (treeOrVine : Bool) (app : Date) (ds : List Disposal) : Bool :=
  decide (regulationInForce ≤ app) && decide (app ≤ derogationApplicationEnd) &&
  ds.all fun x => !x.counts || (match x.place with
    | .community => decide
        ((yearsBefore regulationInForce (if treeOrVine then 6 else 4)).key ≤ x.date.key)
    | .outside => !x.destroysNovelty treeOrVine app)

/-- Art. 116(1): after 1 September 1995 the derogation is spent. -/
theorem derogation_spent (tv : Bool) (app : Date) (ds : List Disposal)
    (h : ¬ app ≤ derogationApplicationEnd) : isNewUnderDerogation tv app ds = false := by
  simp [isNewUnderDerogation, h]

/-- Art. 116(1) and (2): a variety sold in the Community since 1 October 1990 was still new for an
    application of 1995, although not under Art. 10(1)(a), whether or not a national right had
    been granted. -/
theorem derogation_witness :
    isNewUnderDerogation false ⟨1995, 6, 1⟩ [{ date := ⟨1990, 10, 1⟩, place := .community }] = true ∧
    isNew false ⟨1995, 6, 1⟩ [{ date := ⟨1990, 10, 1⟩, place := .community }] = false := by
  decide

/-- Art. 116(3): the technical examination rests, to the extent possible, on the findings of
    earlier national proceedings, in agreement with the authority concerned. -/
def existingFindingsUsable (available authorityAgrees : Bool) : Bool := available && authorityAgrees

/-- Art. 116(4), first indent: the extension to essentially derived varieties does not reach a
    derived variety whose existence was common knowledge in the Community before the entry into
    force. -/
def derivedVarietyCovered (r : Relation) (knownBeforeEntryIntoForce : Bool) : Bool :=
  match r with
  | .essentiallyDerived _ => r.covered && !knownBeforeEntryIntoForce
  | _ => r.covered

/-- Art. 116(4), second indent: until 30 June of the seventh year following that of the entry
    into force, farmers who already used the established variety without paying remain free of
    remuneration. -/
def establishedVarietyFreeUntil : Date := ⟨regulationInForce.year + 7, 6, 30⟩

/-- Art. 116(4), second indent: the exemption ended on 30 June 2001. -/
theorem establishedVarietyFreeUntil_eq : establishedVarietyFreeUntil = ⟨2001, 6, 30⟩ := by decide

/-- Art. 116(4), third indent: last day on which further intended propagation by a person who had
    already done such acts is free of authorisation: two years after the entry into force, four
    for vine and tree species. -/
def earlierPropagationFreeUntil (vineOrTree : Bool) : Date :=
  regulationInForce.addMonths (if vineOrTree then 48 else 24)

/-- Art. 116(4), third indent: 1 September 1996 and 1 September 1998. -/
theorem earlierPropagationFreeUntil_eq :
    earlierPropagationFreeUntil false = ⟨1996, 9, 1⟩ ∧
    earlierPropagationFreeUntil true = ⟨1998, 9, 1⟩ := by decide

/-- Art. 116(4), fourth indent: the reduction of the term, in years: the longest period of
    commercialisation in the Community or of national protection, at most five years. -/
def derogationReduction (periods : List Nat) : Nat := min 5 (periods.foldr max 0)

/-- Art. 116(4), fourth indent, with Art. 19: the last calendar year of a right granted under the
    derogation. -/
def derogationTermEndYear (grantYear : Nat) (vineOrTree : Bool) (periods : List Nat) : Nat :=
  grantYear + baseYears vineOrTree - derogationReduction periods

/-- Art. 116(4), fourth indent: the right still lasts at least 20 years after the year of
    grant. -/
theorem derogation_term_ge (y : Nat) (vt : Bool) (ps : List Nat) :
    y + 20 ≤ derogationTermEndYear y vt ps := by
  have : derogationReduction ps ≤ 5 := Nat.min_le_left _ _
  unfold derogationTermEndYear baseYears
  cases vt <;> simp <;> omega

end EuLaw.IP.PlantVariety
