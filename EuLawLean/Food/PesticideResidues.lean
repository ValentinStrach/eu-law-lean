import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Chemicals.PlantProtectionProducts
import EuLawLean.Health.Regime

/-!
# Pesticide residues, Regulation (EC) No 396/2005

Regulation (EC) No 396/2005 of the European Parliament and of the Council of 23 February 2005
on maximum residue levels of pesticides in or on food and feed of plant and animal origin and
amending Council Directive 91/414/EEC (OJ L 70, 16.3.2005, p. 1),
ELI <http://data.europa.eu/eli/reg/2005/396/oj>.

Version used: CELLAR records consolidated versions up to 02005R0396-20260819 (the latest dated
on or before today), but no English text of the recent consolidations could be retrieved (HTTP
404). The articles were therefore read in the original text (32005R0396) together with every
amending act that touches the articles, all read on CELLAR in this run:
* Regulation (EC) No 299/2008 (regulatory procedure with scrutiny) replaced Arts. 4(1), 5(1),
  8(2), 14(1), 15(2), 18, 20(2), 21(1), 22(1), 27(2), 45, 46 and 49. The substance is unchanged
  (only the comitology procedure); this module follows the replaced wording.
* Regulation (EU) No 652/2014, Art. 50: Chapter VII (Arts. 36 and 37, support measures and
  their financing) is deleted (application from 30 June 2014).
* Regulation (EU) 2017/625, Art. 155(1): Arts. 26 and 27, Art. 28(1) and (2) and Art. 30 are
  deleted; under Art. 155(2) Art. 26, Art. 27(1) and Art. 30 continued to apply until
  14 December 2022 at the latest (an earlier date could be set by delegated act; not checked).
  Official controls of residues now follow Regulation 2017/625. Not modelled here.
* Commission Regulations (EU) 2021/1795, 2026/751 and 2026/1339 correct MRLs in the Annexes
  (read); Commission Implementing Regulation (EU) No 667/2013 (diclazuril feed additive),
  recorded by CELLAR as related, does not mention Regulation 396/2005 in its text (read). The
  other acts recorded by CELLAR (178/2006 to 2026/2289) establish or amend Annexes I to VII
  according to their titles. The Annexes are not transcribed: their structure is modelled (`Listing`).
* References to Directive 91/414/EEC are read as references to Regulation (EC) No 1107/2009
  (Art. 83 of that Regulation); "inclusion in Annex I to Directive 91/414/EEC" is read as
  approval of the active substance.

Checked figures and rules:
* Art. 1: subject matter (harmonised MRLs, in line with Regulation 178/2002).
* Art. 2(1): products covered by Annex I, used as fresh, processed and/or composite food or
  feed. Art. 2(2): the Regulation does not apply where it is established by appropriate
  evidence that the products are intended for (a) the manufacture of products other than food
  or feed, (b) sowing or planting, or (c) activities authorised by national law for the
  testing of active substances. Art. 2(3): the MRLs (not the whole Regulation) do not apply to
  products intended for export to third countries and treated before export, where it is
  established by appropriate evidence that the third country of destination requires or agrees
  with that treatment in order to prevent the introduction of harmful organisms.
* Art. 3(2)(d): MRL, the upper legal level of a concentration; Art. 3(2)(f): limit of
  determination (LOD); Art. 3(2)(g): import tolerance (use not authorised in the Union, or a
  different level appropriate, in both cases for reasons other than public health).
* Arts. 4 and 5: Annex I (products) and Annex IV (active substances needing no MRL).
* Art. 6(1) to (3): who may apply (the authorisation applicant, parties with a legitimate
  interest in health shown by adequate evidence, commercially interested parties, a Member
  State); Art. 6(4): import tolerance applications go to the rapporteur Member State or, if
  none, to a Member State designated by the Commission.
* Art. 7(2): the period for supplementary information may in no event exceed two years.
* Art. 10(1): contents of the EFSA reasoned opinion.
* Art. 11(1): EFSA opinion at the latest within three months of receipt of the application,
  extendable in exceptional cases to six months from receipt of the valid application;
  Art. 11(2): suspension while supplementary information is awaited.
* Art. 12(1): EFSA review of existing MRLs within 12 months of the decision on the active
  substance.
* Art. 13: administrative review: request within two months after the party became aware;
  Commission decision within two months.
* Art. 14(1) (as replaced by 299/2008): Commission draft regulation or rejection decision
  without delay and at the latest within three months of receipt of the EFSA opinion.
* Art. 15(1): Annex II for approved substances, Annex III (temporary MRLs) for non-approved
  substances not in Annex II and for the Art. 16 cases; Art. 15(2): a temporary MRL under
  Art. 15(1)(b) is deleted one year after the decision on the substance, maintained one more
  year at the request of a Member State and a further two years if the studies are confirmed
  and no unacceptable safety concern is identified (at most four years).
* Art. 16(1): the six grounds for temporary MRLs; Art. 16(2): reassessment at least every
  10 years for grounds (a) to (d), at the expiry of the essential use for (e), and no later
  than four years after inclusion in Annex III for (f).
* Art. 17: deleting an MRL after revocation of an authorisation needs no EFSA opinion.
* Art. 18(1) (as replaced): no residue exceeding (a) the Annex II or III MRL, or (b) 0,01 mg/kg
  where no specific MRL is set, for substances not in Annex IV, unless a different default
  value is listed in Annex V. Art. 18(2): Member States may not prohibit or impede products
  complying with Art. 18(1) and Art. 20, or whose active substance is in Annex IV.
  Art. 18(3): post-harvest fumigant derogation for combinations listed in Annex VII (not for
  immediate consumption, controls, other Member States and Commission informed). Art. 18(4):
  in exceptional circumstances a Member State may authorise, within its territory, treated
  food or feed not complying with Art. 18(1) that is not an unacceptable risk; immediate
  notification with a view to a temporary MRL.
* Art. 19: processing and/or mixing for dilution purposes of non-compliant products with a view
  to placing them on the market or feeding them to animals is prohibited.
* Art. 20(1): processed and composite products without their own MRL: the Art. 18(1) MRL of the
  raw product, taking into account changes caused by processing and/or mixing; Art. 20(2):
  concentration or dilution factors in Annex VI.
* Art. 28(3): laboratories doing official residue analyses participate in the EU proficiency
  tests (Art. 28(1) and (2) deleted).
* Art. 29(2): draft EU control programme at least six months before the end of each year.
* Art. 31(1): Member States report on the previous year by 31 August.
* Art. 32(5): EFSA annual report by the last day of February.
* Art. 35: emergency measures under Arts. 53 and 54 of Regulation 178/2002; the time limit for
  the Commission decision is seven days for fresh produce.
* Art. 42(2): fees established transparently and corresponding to the actual cost.
* Art. 49(1): Chapter III does not apply to products lawfully produced or imported before the
  date of Art. 50, second paragraph.
* Art. 50: entry into force on the twentieth day following publication (16.3.2005, so
  5 April 2005); Chapters II, III and V apply six months from publication of the last of the
  Regulations establishing Annexes I to IV: Commission Regulation (EC) No 149/2008 (Annexes II,
  III and IV, OJ L 58, 1.3.2008, read on CELLAR; Annex I was established by Regulation
  178/2006 in 2006), so from 1 September 2008.

Assumptions:
* Units: concentrations in µg/kg as natural numbers (0,01 mg/kg = 10 µg/kg). MRLs below
  1 µg/kg would need a finer unit.
* Art. 18(1)(b) is read as a cascade for one pesticide/product combination: a specific Annex II
  or III MRL first; otherwise no limit if the substance is in Annex IV; otherwise the Annex V
  default for the substance if any; otherwise 0,01 mg/kg. A substance in Annex IV is assumed
  not to have Annex II or III entries; if it had, Art. 18(1)(a) is applied, while Art. 18(2)(b)
  still protects the product against national bans.
* "Exceeding" is strict: a residue equal to the MRL complies.
* Art. 19: the prohibition is modelled as applying to any mixture or processed product placed
  on the market as food or feed one of whose inputs does not comply with Art. 18(1) or 20,
  whatever the residue level of the result.
* Art. 20(1): a processing factor is a ratio `num/den` of the residue in the processed product
  to the residue in the raw product (Annex VI, or established case by case); the processed
  product complies when its residue is at most the raw MRL times the factor.
* Art. 11(2): the suspension moves the start of the three or six months forward by the
  number of days suspended.
* Art. 13: the two months for the Commission decision run from the request.
* Art. 29(2): "at least six months before the end of each calendar year" is read as on or
  before 30 June.
* Art. 35: the seven days replace the 10 working days of Art. 53(2), second subparagraph, and
  Art. 54(2) of Regulation 178/2002 (read on CELLAR, 02002R0178-20260101); seven days are
  calendar days under Art. 3 of Regulation 1182/71.
* Art. 18(3) and (4) authorisations take effect only on the authorising Member State's
  territory; notification under Art. 18(4) is a duty, not a condition of validity.
* Art. 18(3) covers only residues exceeding a specific Annex II or III MRL: a fumigant
  derogation does not cover a residue exceeding the 0,01 mg/kg or Annex V default. Its Boolean
  conditions (listing in Annex VII, not for immediate consumption, controls, information)
  describe the exceeding combination(s) of the lot. Art. 18(4) covers the whole treated lot.
* Art. 6(2): "through adequate evidence" is read as qualifying both the parties with a
  legitimate interest in health and the commercially interested parties.
* Art. 42(2): "corresponds to the actual cost" is read as not above the actual cost, or set
  by a scale of fixed charges based on average costs (second subparagraph).
* Boolean inputs stand for qualitative assessments (appropriate evidence, unacceptable risk,
  controls in place).

Not modelled: the content of the Annexes; Arts. 8, 9 (evaluation and forwarding), 21 to 25
(first establishment of the Annexes, spent), 33, 34, 38 to 41, 43 to 48; the deleted Arts. 26,
27, 28(1)-(2), 30, 36 and 37.

No CJEU case law was read for this module.
-/

namespace EuLaw.Food.PesticideResidues

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Units and the default MRL -/

/-- Art. 3(2)(d): concentrations of a pesticide residue, in µg per kg of product. -/
abbrev MicrogramsPerKg := Nat

/-- Art. 18(1)(b): the general default MRL of 0,01 mg/kg, i.e. 10 µg/kg. -/
def generalDefault : MicrogramsPerKg := 10

/-! ## Annex structure and the applicable MRL (Art. 18(1)) -/

/-- Arts. 15(1) and 18(1)(a): the annex listing a specific MRL: Annex II (MRLs) or Annex III
    (temporary MRLs). -/
inductive MrlAnnex where
  | annexII
  | annexIII
  deriving DecidableEq, Repr

/-- Art. 3(2)(d) and (f): a specific MRL; `atLod` marks an MRL set at the limit of
    determination. -/
structure Mrl where
  /-- The level in µg/kg. -/
  value : MicrogramsPerKg
  /-- Set at the limit of determination (Art. 3(2)(f)). -/
  atLod : Bool := false
  deriving DecidableEq, Repr

/-- Art. 18(1): how one pesticide/product combination is listed in the Annexes: a specific MRL
    in Annex II or III for the product, the substance in Annex IV, and an Annex V default for
    the substance. -/
structure Listing where
  /-- Art. 18(1)(a): a specific MRL for this product, with its annex. -/
  specific : Option (MrlAnnex × Mrl) := none
  /-- Art. 5: the active substance is listed in Annex IV (no MRL required). -/
  annexIV : Bool := false
  /-- Art. 18(1)(b): a different default value for the substance in Annex V. -/
  annexV : Option MicrogramsPerKg := none
  deriving DecidableEq, Repr

/-- Art. 18(1): the applicable MRL of a combination, `none` when no MRL applies (Annex IV). -/
def applicableMrl (l : Listing) : Option MicrogramsPerKg :=
  match l.specific with
  | some (_, m) => some m.value
  | none => if l.annexIV then none else some (l.annexV.getD generalDefault)

/-- Art. 18(1): a residue complies if it does not exceed the applicable MRL. -/
def compliant (l : Listing) (residue : MicrogramsPerKg) : Bool :=
  match applicableMrl l with
  | none => true
  | some m => decide (residue ≤ m)

/-- Art. 18(1): a lot complies if no pesticide residue in it exceeds its MRL. -/
def lotCompliant (residues : List (Listing × MicrogramsPerKg)) : Bool :=
  residues.all fun p => compliant p.1 p.2

/-- Art. 15(1) and Art. 18(1)(a): the specific MRL is temporary (Annex III). -/
def isTemporary (l : Listing) : Bool :=
  match l.specific with
  | some (.annexIII, _) => true
  | _ => false

/-! ## Scope (Art. 2) -/

/-- Art. 2(1) and (2): the intended use of a product covered by Annex I. -/
inductive IntendedUse where
  /-- Art. 2(1): fresh, processed or composite food or feed. -/
  | foodOrFeed
  /-- Art. 2(2)(a): manufacture of products other than food or feed. -/
  | nonFoodManufacture
  /-- Art. 2(2)(b): sowing or planting. -/
  | sowingOrPlanting
  /-- Art. 2(2)(c): activities authorised by national law for testing active substances. -/
  | authorisedTesting
  deriving DecidableEq, Repr

/-- Art. 2: the facts that decide whether the Regulation and its MRLs apply. -/
structure Product where
  /-- Art. 2(1) and Art. 4: the product is covered by Annex I. -/
  inAnnexI : Bool := true
  /-- Art. 2(2): the intended use. -/
  use : IntendedUse := .foodOrFeed
  /-- Art. 2(2): the intended use is established by appropriate evidence. -/
  useEvidenced : Bool := false
  /-- Art. 2(3): intended for export to a third country and treated before export. -/
  exportTreated : Bool := false
  /-- Art. 2(3): the destination country requires or agrees with the treatment to prevent the
      introduction of harmful organisms, established by appropriate evidence. -/
  destinationRequiresTreatment : Bool := false
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the Regulation applies to the product. -/
def regulationApplies (p : Product) : Bool :=
  p.inAnnexI && !(p.use != .foodOrFeed && p.useEvidenced)

/-- Art. 2(3): the MRLs apply to the product. -/
def mrlsApply (p : Product) : Bool :=
  regulationApplies p && !(p.exportTreated && p.destinationRequiresTreatment)

/-! ## Dates (Arts. 49 and 50) -/

/-- Art. 50: publication in the Official Journal, OJ L 70, 16.3.2005. -/
def published : Date := ⟨2005, 3, 16⟩

/-- Art. 50, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 50, second paragraph: publication of the last Regulation establishing Annexes I to IV
    (Commission Regulation (EC) No 149/2008, OJ L 58, 1.3.2008). -/
def lastAnnexPublished : Date := ⟨2008, 3, 1⟩

/-- Art. 50, second paragraph: Chapters II, III and V apply six months from that publication. -/
def applicationDate : Date := lastAnnexPublished.addMonths 6

/-- Art. 49(1): Chapter III applies to products produced or imported on or after the date of
    Art. 50, second paragraph. -/
def chapterIIIApplies (producedOrImported : Date) : Bool :=
  decide (applicationDate ≤ producedOrImported)

/-! ## National derogations (Art. 18(3) and (4)) and placing on the market -/

/-- Art. 18(3) and (4): national authorisations to place on the market products whose residues
    exceed the MRLs. -/
inductive Derogation where
  /-- Art. 18(3): post-harvest fumigant treatment on the Member State's own territory. -/
  | fumigant (listedAnnexVII notImmediateConsumption controlsInPlace informed : Bool)
  /-- Art. 18(4): exceptional circumstances, food or feed that is not an unacceptable risk. -/
  | exceptional (unacceptableRisk : Bool)
  deriving DecidableEq, Repr

/-- Art. 18(3)(a) to (c) and Art. 18(4): the conditions of a valid derogation. -/
def Derogation.valid : Derogation → Bool
  | .fumigant listed notImm controls informed => listed && notImm && controls && informed
  | .exceptional unacceptable => !unacceptable

/-- Art. 18(4): the duty to notify immediately the other Member States, the Commission and EFSA,
    with a view to a temporary MRL (Art. 16(1)(a)). -/
def Derogation.mustNotify : Derogation → Bool
  | .fumigant .. => false
  | .exceptional _ => true

/-- Arts. 2, 18 and 49(1): a placing on the market (or feeding to animals) of a lot. -/
structure Placement where
  /-- Art. 2: the product. -/
  product : Product := {}
  /-- Art. 18(1): the residues found, with the listing of each combination. -/
  residues : List (Listing × MicrogramsPerKg)
  /-- Art. 49(1): date of lawful production or import. -/
  producedOrImported : Date := ⟨2026, 1, 1⟩
  /-- Art. 18(3) or (4): a national derogation, if any. -/
  derogation : Option Derogation := none
  /-- Art. 18(3) and (4): the lot is placed in the territory of the authorising Member State. -/
  inAuthorisingState : Bool := true
  deriving Repr

/-- Art. 18(3) and (4): the residues a derogation can cover: under Art. 18(3) only residues
    exceeding a specific Annex II or III MRL; under Art. 18(4) any residue. -/
def Derogation.reaches (d : Derogation) (l : Listing) (r : MicrogramsPerKg) : Bool :=
  match d with
  | .fumigant .. => compliant l r || l.specific.isSome
  | .exceptional _ => true

/-- Art. 18(3) and (4): a valid derogation covers the placement. -/
def derogationCovers (p : Placement) : Bool :=
  match p.derogation with
  | some d => d.valid && p.inAuthorisingState && p.residues.all fun x => d.reaches x.1 x.2
  | none => false

/-- Arts. 2, 18 and 49(1): the residues do not bar placing the lot on the market. -/
def mayPlace (p : Placement) : Bool :=
  !mrlsApply p.product || !chapterIIIApplies p.producedOrImported || lotCompliant p.residues
    || derogationCovers p

/-- Art. 18(2): a Member State may not prohibit or impede, on residue grounds, a lot complying
    with Art. 18(1) (and Art. 20), or whose active substances are in Annex IV. -/
def nationalBanBarred (residues : List (Listing × MicrogramsPerKg)) : Bool :=
  residues.all fun p => compliant p.1 p.2 || p.1.annexIV

/-! ## Processed and composite products (Arts. 19 and 20) -/

/-- Art. 20: a processing (concentration or dilution) factor: residue in the processed product
    divided by the residue in the raw product, as `num / den`. -/
structure Factor where
  /-- Numerator. -/
  num : Nat
  /-- Denominator. -/
  den : Nat
  deriving DecidableEq, Repr

/-- Art. 20: the neutral factor (no change in residue level). -/
def Factor.one : Factor := ⟨1, 1⟩

/-- Art. 20(1): a processed product complies with its own Annex II or III MRL if one is set,
    otherwise with the raw product's Art. 18(1) MRL adjusted by the processing factor. -/
def processedCompliant (own : Option MicrogramsPerKg) (raw : Listing) (f : Factor)
    (residue : MicrogramsPerKg) : Bool :=
  match own with
  | some m => decide (residue ≤ m)
  | none =>
    match applicableMrl raw with
    | none => true
    | some m => decide (residue * f.den ≤ m * f.num)

/-- Art. 19 and Art. 20(1): an input of a mixture or composite product. -/
structure Input where
  /-- Mass of the input, in kg. -/
  mass : Nat
  /-- The listing of the combination for this input (Art. 18(1)). -/
  listing : Listing := {}
  /-- Its residue, in µg/kg. -/
  residue : MicrogramsPerKg
  deriving DecidableEq, Repr

/-- Art. 20(1): total mass of the inputs. -/
def totalMass (xs : List Input) : Nat := (xs.map (·.mass)).sum

/-- Art. 20(1): total quantity of residue, in µg. -/
def totalResidue (xs : List Input) : Nat := (xs.map fun x => x.mass * x.residue).sum

/-- Art. 20(1): the residue concentration of the mixture does not exceed `m`, cross-multiplied
    (total residue at most `m` times total mass). -/
def mixtureWithin (xs : List Input) (m : MicrogramsPerKg) : Bool :=
  decide (totalResidue xs ≤ m * totalMass xs)

/-- Art. 19: mixing (or processing) a non-compliant input with a view to placing the result on
    the market as food or feed, or feeding it to animals, is prohibited. -/
def mixingProhibited (xs : List Input) (forMarket : Bool) : Bool :=
  forMarket && xs.any fun x => !compliant x.listing x.residue

/-- Arts. 19 and 20(1): the mixture may be placed on the market against the limit `m`. -/
def mixtureMayBePlaced (xs : List Input) (m : MicrogramsPerKg) : Bool :=
  !mixingProhibited xs true && mixtureWithin xs m

/-! ## Applications and import tolerances (Arts. 3, 6, 7, 10) -/

/-- Art. 3(2)(g): the facts that make an MRL an import tolerance. -/
structure ImportToleranceFacts where
  /-- Set for imported products to meet the needs of international trade. -/
  forImports : Bool
  /-- First indent: the use is not authorised in the Union for reasons other than public
      health. -/
  useNotAuthorisedNonHealth : Bool := false
  /-- Second indent: a different level is appropriate because the Union MRL was set for
      reasons other than public health. -/
  levelSetNonHealth : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(2)(g): an import tolerance. -/
def isImportTolerance (f : ImportToleranceFacts) : Bool :=
  f.forImports && (f.useNotAuthorisedNonHealth || f.levelSetNonHealth)

/-- Art. 6: kinds of applicant for an MRL. -/
inductive Applicant where
  /-- Art. 6(1): the party requesting a plant protection product authorisation, when the
      Member State requires it. -/
  | authorisationApplicant (required : Bool)
  /-- Art. 6(2): a party with a legitimate interest in health (e.g. civil society), with
      adequate evidence. -/
  | healthInterest (adequateEvidence : Bool)
  /-- Art. 6(2): a commercially interested party (manufacturer, grower, importer, producer). -/
  | commercial (adequateEvidence : Bool)
  /-- Art. 6(3): a Member State compiling its own application. -/
  | memberState
  deriving DecidableEq, Repr

/-- Art. 6(1) to (3): the applicant may submit an application. Assumption: "through adequate
    evidence" in Art. 6(2) qualifies both kinds of party listed there. -/
def mayApply : Applicant → Bool
  | .authorisationApplicant required => required
  | .healthInterest e => e
  | .commercial e => e
  | .memberState => true

/-- Art. 6(4): where an import tolerance application is submitted. -/
inductive ReceivingState where
  /-- The rapporteur Member State for the active substance. -/
  | rapporteur
  /-- A Member State designated by the Commission at the request of the applicant. -/
  | designatedByCommission
  deriving DecidableEq, Repr

/-- Art. 6(4): rapporteur first, otherwise a designated Member State. -/
def importToleranceRecipient (rapporteurExists : Bool) : ReceivingState :=
  if rapporteurExists then .rapporteur else .designatedByCommission

/-- Art. 10(1)(a) to (d): the elements of the EFSA reasoned opinion. -/
structure Opinion where
  /-- (a) Assessment of the proposed analytical method. -/
  analyticalMethod : Bool
  /-- (b) The anticipated LOD. -/
  anticipatedLod : Bool
  /-- (c) The risk of the ADI or ARfD being exceeded and the contribution to intake. -/
  intakeRisk : Bool
  /-- (d) Any other relevant element. -/
  otherElements : Bool := true
  deriving DecidableEq, Repr

/-- Art. 10(1): the opinion includes all required elements. -/
def Opinion.complete (o : Opinion) : Bool :=
  o.analyticalMethod && o.anticipatedLod && o.intakeRisk && o.otherElements

/-! ## Deadlines (Arts. 7, 11 to 16) -/

/-- Art. 7(2): the latest end of the period for supplementary information (two years). -/
def supplementaryLimit (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.years 2)

/-- Art. 7(2): a period set by the Member State is lawful if it does not exceed two years. -/
def supplementaryPeriodLawful (hol : List Date) (request deadline : Date) : Bool :=
  decide (deadline.toDays ≤ supplementaryLimit hol request)

/-- Art. 11(1): the number of months available to EFSA (three, or six in exceptional cases). -/
def efsaMonths (exceptional : Bool) : Nat := if exceptional then 6 else 3

/-- Art. 11(1) and (2): last day for the EFSA reasoned opinion, from receipt of the
    application, with the suspension (in days) while supplementary information is awaited. -/
def efsaDeadline (hol : List Date) (receipt : Date) (exceptional : Bool) (suspended : Nat) :
    Nat :=
  periodEnd hol (receipt.addDays suspended) (.months (efsaMonths exceptional))

/-- Art. 12(1): EFSA review of existing MRLs, 12 months after the decision on the substance. -/
def reviewDeadline (hol : List Date) (substanceDecision : Date) : Nat :=
  periodEnd hol substanceDecision (.months 12)

/-- Art. 13, second paragraph: the request for review within two months after awareness. -/
def reviewRequestDeadline (hol : List Date) (aware : Date) : Nat :=
  periodEnd hol aware (.months 2)

/-- Art. 13, third paragraph: the Commission decides within two months of the request. -/
def reviewDecisionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 2)

/-- Art. 14(1): Commission draft regulation or rejection decision at the latest three months
    after receipt of the EFSA opinion. -/
def commissionDraftDeadline (hol : List Date) (opinion : Date) : Nat :=
  periodEnd hol opinion (.months 3)

/-- Art. 14(1)(a) and (b): the outcome of an application. -/
inductive Outcome where
  /-- Art. 14(1)(a): a regulation setting, modifying or deleting the MRL. -/
  | regulation
  /-- Art. 14(1)(b): a decision rejecting the application. -/
  | rejection
  deriving DecidableEq, Repr

/-- Art. 16(1): grounds for a temporary MRL in Annex III. -/
inductive TempGround where
  /-- (a) Exceptional cases, e.g. environmental contamination or emergency uses. -/
  | exceptional
  /-- (b) Minor component of the diet. -/
  | minorComponent
  /-- (c) Honey. -/
  | honey
  /-- (d) Herbal infusions. -/
  | herbalInfusions
  /-- (e) Essential uses identified on non-approval or withdrawal of the substance. -/
  | essentialUse
  /-- (f) New products in Annex I, studies requested by a Member State. -/
  | newProduct
  deriving DecidableEq, Repr

/-- Art. 15(1): the annex where a new or modified MRL is listed: Annex II for approved
    substances (a); Annex III for substances neither approved nor in Annex II (b), and for the
    Art. 16 cases (c). `none`: no listing under Art. 15(1). -/
def targetAnnex (approved inAnnexII : Bool) (art16 : Option TempGround) : Option MrlAnnex :=
  match art16 with
  | some _ => some .annexIII
  | none => if approved then some .annexII else if !inAnnexII then some .annexIII else none

/-- Art. 15(2): years a temporary MRL under Art. 15(1)(b) is kept: one year, one more at a
    Member State's request, two more if the studies are confirmed and no unacceptable safety
    concern is identified. -/
def tempMrlYears (msRequest confirmed noSafetyConcern : Bool) : Nat :=
  if !msRequest then 1 else if confirmed && noSafetyConcern then 4 else 2

/-- Art. 15(2): the date of deletion of a temporary MRL from Annex III. -/
def tempMrlDeletion (substanceDecision : Date) (msRequest confirmed noSafetyConcern : Bool) :
    Date :=
  substanceDecision.addMonths (12 * tempMrlYears msRequest confirmed noSafetyConcern)

/-- Art. 16(2): latest date for the reassessment of a temporary MRL: 10 years for grounds (a)
    to (d), the end of the essential use for (e), four years after inclusion for (f). -/
def reassessBy (g : TempGround) (included : Date) (essentialUseEnd : Date) : Date :=
  match g with
  | .exceptional | .minorComponent | .honey | .herbalInfusions => included.addMonths 120
  | .essentialUse => essentialUseEnd
  | .newProduct => included.addMonths 48

/-- Art. 17: the EFSA opinion is not needed to delete an MRL after revocation of an
    authorisation. -/
def efsaOpinionNeeded (deletionAfterRevocation : Bool) : Bool := !deletionAfterRevocation

/-! ## Controls and reporting (Arts. 28, 29, 31, 32, 42) -/

/-- Art. 28(3): a laboratory may analyse official samples only if it participates in the EU
    proficiency tests. -/
def labQualified (participatesEuProficiencyTests : Bool) : Bool := participatesEuProficiencyTests

/-- Art. 29(2): the draft EU control programme is due on 30 June (six months before year end). -/
def communityProgrammeDraftDue (y : Nat) : Date := ⟨y, 6, 30⟩

/-- Art. 31(1): Member States report on year `y - 1` by 31 August of year `y`. -/
def memberStateReportDue (y : Nat) : Date := ⟨y, 8, 31⟩

/-- Art. 31(1)(a) to (e): the contents of the Member State report. -/
structure Report where
  /-- (a) Results of official controls. -/
  results : Bool
  /-- (b) LODs applied. -/
  lods : Bool
  /-- (c) Proficiency test participation. -/
  proficiency : Bool
  /-- (d) Accreditation status of laboratories. -/
  accreditation : Bool
  /-- (e) Enforcement measures, where national law permits. -/
  enforcement : Bool := true
  deriving DecidableEq, Repr

/-- Art. 31(1): a complete and timely report. -/
def reportCompliant (r : Report) (y : Nat) (submitted : Date) : Bool :=
  r.results && r.lods && r.proficiency && r.accreditation && r.enforcement
    && decide (submitted ≤ memberStateReportDue y)

/-- Art. 32(5): EFSA submits its annual report by the last day of February. -/
def annualReportDue (y : Nat) : Date := ⟨y, 2, daysInMonth y 2⟩

/-- Art. 42(2): a fee is lawful if established transparently and not above the actual cost (it
    may follow a scale of fixed charges based on average costs). -/
def feeLawful (transparent : Bool) (fee actualCost : Nat) (averageCostScale : Bool) : Bool :=
  transparent && (decide (fee ≤ actualCost) || averageCostScale)

/-! ## Emergency measures (Art. 35) -/

/-- Art. 35: last day for the Commission decision on emergency measures: seven days for fresh
    produce, otherwise the 10 working days of Arts. 53(2) and 54(2) of Regulation 178/2002. -/
def emergencyDeadline (hol : List Date) (event : Date) (freshProduce : Bool) : Nat :=
  if freshProduce then periodEnd hol event (.days 7)
  else EuLaw.Chemicals.PlantProtection.addWorkingDays hol event.toDays 10

/-! ## Interaction with the General Food Law -/

/-- Art. 1 with Art. 14(1) of Regulation 178/2002: food is placed on the market only if it is
    safe and the residues allow it. -/
def mayPlaceAsFood (safety : EuLaw.Food.GeneralFoodLaw.SafetyAssessment) (p : Placement) : Bool :=
  EuLaw.Food.GeneralFoodLaw.mayBePlacedOnMarket safety && mayPlace p

/-! ## Theorems: the applicable MRL -/

/-- Art. 18(1)(b): with no specific MRL, no Annex IV listing and no Annex V value, the default
    is 0,01 mg/kg. -/
theorem default_when_unlisted (l : Listing) (h1 : l.specific = none) (h2 : l.annexIV = false)
    (h3 : l.annexV = none) : applicableMrl l = some 10 := by
  simp [applicableMrl, h1, h2, h3, generalDefault]

/-- Art. 18(1)(b): an unlisted combination complies only up to 10 µg/kg. -/
theorem unlisted_compliant_iff (r : Nat) : compliant {} r = true ↔ r ≤ 10 := by
  simp [compliant, applicableMrl, generalDefault]

/-- Art. 18(1)(a): a specific MRL prevails over Annex IV and Annex V. -/
theorem specific_prevails (a : MrlAnnex) (m : Mrl) (iv : Bool) (v : Option Nat) :
    applicableMrl { specific := some (a, m), annexIV := iv, annexV := v } = some m.value := rfl

/-- Arts. 5 and 18(1)(b): without a specific MRL, a substance in Annex IV has no MRL. -/
theorem annexIV_no_limit (l : Listing) (h1 : l.specific = none) (h2 : l.annexIV = true) :
    applicableMrl l = none := by
  simp [applicableMrl, h1, h2]

/-- Art. 18(1): a residue above the applicable MRL does not comply. -/
theorem above_mrl_noncompliant (l : Listing) (m r : Nat) (hm : applicableMrl l = some m)
    (hr : m < r) : compliant l r = false := by
  simp [compliant, hm]
  omega

/-- Art. 18(1): a residue at or below the applicable MRL complies. -/
theorem le_mrl_compliant (l : Listing) (m r : Nat) (hm : applicableMrl l = some m)
    (hr : r ≤ m) : compliant l r = true := by
  simp [compliant, hm, hr]

/-- Art. 18(1)(b): a residue above 0,01 mg/kg of an unlisted combination does not comply. -/
theorem above_default_noncompliant (l : Listing) (r : Nat) (h1 : l.specific = none)
    (h2 : l.annexIV = false) (h3 : l.annexV = none) (hr : 10 < r) : compliant l r = false :=
  above_mrl_noncompliant l 10 r (default_when_unlisted l h1 h2 h3) hr

/-- Art. 18(1): compliance is monotone: a lower residue still complies. -/
theorem compliant_antitone (l : Listing) {r s : Nat} (h : r ≤ s) (hs : compliant l s = true) :
    compliant l r = true := by
  unfold compliant at *
  cases hm : applicableMrl l with
  | none => rfl
  | some m =>
    rw [hm] at hs
    simp only [decide_eq_true_eq] at hs ⊢
    exact Nat.le_trans h hs

/-- Art. 18(1): one non-compliant residue makes the lot non-compliant. -/
theorem one_residue_spoils_lot (rs : List (Listing × Nat)) (l : Listing) (r : Nat)
    (hmem : (l, r) ∈ rs) (h : compliant l r = false) : lotCompliant rs = false := by
  unfold lotCompliant
  rw [List.all_eq_false]
  exact ⟨(l, r), hmem, by simp [h]⟩

/-! ## Theorems: placing on the market -/

/-- Art. 18(1) with Arts. 2 and 49(1): where the MRLs and Chapter III apply and there is no
    national derogation, a residue above its MRL bars placing the lot on the market. -/
theorem above_mrl_not_placeable (p : Placement) (l : Listing) (m r : Nat)
    (happ : mrlsApply p.product = true) (hch : chapterIIIApplies p.producedOrImported = true)
    (hder : p.derogation = none) (hmem : (l, r) ∈ p.residues) (hm : applicableMrl l = some m)
    (hr : m < r) : mayPlace p = false := by
  have h1 := one_residue_spoils_lot p.residues l r hmem (above_mrl_noncompliant l m r hm hr)
  simp [mayPlace, happ, hch, h1, derogationCovers, hder]

/-- Art. 18(1): a compliant lot may be placed on the market. -/
theorem compliant_placeable (p : Placement) (h : lotCompliant p.residues = true) :
    mayPlace p = true := by
  simp [mayPlace, h]

/-- Art. 18(2): a lot complying with Art. 18(1) cannot be banned on residue grounds. -/
theorem compliant_ban_barred (rs : List (Listing × Nat)) (h : lotCompliant rs = true) :
    nationalBanBarred rs = true := by
  unfold lotCompliant at h
  unfold nationalBanBarred
  rw [List.all_eq_true] at *
  intro x hx
  simp [h x hx]

/-- Art. 18(1) and Art. 14(1) of Regulation 178/2002: compliance with the MRLs does not make
    food that fails the safety requirements placeable. -/
theorem not_safe_not_placeable (s : EuLaw.Food.GeneralFoodLaw.SafetyAssessment) (p : Placement)
    (h : EuLaw.Food.GeneralFoodLaw.mayBePlacedOnMarket s = false) :
    mayPlaceAsFood s p = false := by
  simp [mayPlaceAsFood, h]

/-! ## Theorems: mixing and dilution (Arts. 19 and 20) -/

/-- Art. 20(1): mixing inputs that all respect a level `m` gives a mixture that respects it
    (the weighted average never exceeds the maximum). -/
theorem mixture_of_compliant (xs : List Input) (m : Nat) (h : ∀ x ∈ xs, x.residue ≤ m) :
    totalResidue xs ≤ m * totalMass xs := by
  induction xs with
  | nil => simp [totalResidue, totalMass]
  | cons x xs ih =>
    simp only [totalResidue, totalMass, List.map_cons, List.sum_cons] at *
    rw [Nat.mul_add]
    have h1 : x.mass * x.residue ≤ m * x.mass := by
      rw [Nat.mul_comm m]
      exact Nat.mul_le_mul_left _ (h x (by simp))
    have h2 := ih (fun y hy => h y (by simp [hy]))
    exact Nat.add_le_add h1 h2

/-- Helper for Art. 20(1): if every input has a residue of at least `m`, so has the mixture. -/
theorem mixture_ge (xs : List Input) (m : Nat) (h : ∀ x ∈ xs, m ≤ x.residue) :
    m * totalMass xs ≤ totalResidue xs := by
  induction xs with
  | nil => simp [totalResidue, totalMass]
  | cons x xs ih =>
    simp only [totalResidue, totalMass, List.map_cons, List.sum_cons] at *
    rw [Nat.mul_add]
    have h1 : m * x.mass ≤ x.mass * x.residue := by
      rw [Nat.mul_comm m]
      exact Nat.mul_le_mul_left _ (h x (by simp))
    have h2 := ih (fun y hy => h y (by simp [hy]))
    exact Nat.add_le_add h1 h2

/-- Art. 20(1): mixing inputs that all exceed `m` (with some mass) gives a mixture that
    exceeds `m`. -/
theorem mixture_of_exceeding (xs : List Input) (m : Nat) (h : ∀ x ∈ xs, m < x.residue)
    (hmass : 0 < totalMass xs) : mixtureWithin xs m = false := by
  have := mixture_ge xs (m + 1) h
  rw [Nat.succ_mul] at this
  simp only [mixtureWithin, decide_eq_false_iff_not, Nat.not_le]
  omega

/-- Art. 19: dilution never cures: if one input does not comply with Art. 18(1), the mixture may
    not be placed on the market, whatever its own residue level. -/
theorem dilution_never_cures (xs : List Input) (m : Nat) (x : Input) (hx : x ∈ xs)
    (h : compliant x.listing x.residue = false) : mixtureMayBePlaced xs m = false := by
  have : xs.any (fun x => !compliant x.listing x.residue) = true :=
    List.any_eq_true.mpr ⟨x, hx, by simp [h]⟩
  simp [mixtureMayBePlaced, mixingProhibited, this]

/-- Arts. 19 and 20(1): mixing compliant inputs with a common MRL `m` gives a placeable
    mixture. -/
theorem compliant_mixture_placeable (xs : List Input) (m : Nat)
    (hl : ∀ x ∈ xs, applicableMrl x.listing = some m) (hc : ∀ x ∈ xs, x.residue ≤ m) :
    mixtureMayBePlaced xs m = true := by
  have hw := mixture_of_compliant xs m hc
  have hall : xs.any (fun x => !compliant x.listing x.residue) = false := by
    rw [List.any_eq_false]
    intro x hx
    simp [le_mrl_compliant x.listing m x.residue (hl x hx) (hc x hx)]
  simp [mixtureMayBePlaced, mixingProhibited, hall, mixtureWithin, hw]

/-- Art. 20(1): with the neutral factor, a processed product without its own MRL complies
    exactly when the raw product would. -/
theorem processed_neutral (raw : Listing) (r : Nat) :
    processedCompliant none raw Factor.one r = compliant raw r := by
  unfold processedCompliant compliant Factor.one
  cases applicableMrl raw <;> simp

/-! ## Theorems: deadlines -/

/-- Helper for Art. 11(1): a period of more months ends no earlier. -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {a b : Nat}
    (ha : 1 ≤ a) (hab : a ≤ b) : periodEnd hol d (.months a) ≤ periodEnd hol d (.months b) := by
  have hle : (d.addMonths a).toDays ≤ (d.addMonths b).toDays :=
    EuLaw.Health.addMonths_le_addMonths hd hab
  have h1 := nextWorkingDay_mono hol hle
  have hb : 1 ≤ b := Nat.le_trans ha hab
  simp only [periodEnd, Period.twoDaysOrMore, Period.lastDay, decide_eq_true ha,
    decide_eq_true hb, ite_true]
  omega

/-- Art. 11(1): the exceptional six months end no earlier than the normal three months. -/
theorem efsa_exceptional_later (hol : List Date) (d : Date) (s : Nat) :
    efsaDeadline hol d false s ≤ efsaDeadline hol d true s :=
  periodEnd_months_mono hol (Date.addDays_valid d s) (by decide) (by decide)

/-- Art. 11(2): a suspension never brings the EFSA deadline forward. -/
theorem efsa_suspension_later (hol : List Date) (d : Date) (e : Bool) (s : Nat) :
    efsaDeadline hol d e 0 ≤ efsaDeadline hol d e s := by
  unfold efsaDeadline
  apply periodEnd_mono (Date.addDays_valid d 0) (Date.addDays_valid d s)
  exact Date.addDays_mono d (Nat.zero_le s)

/-- Art. 11(1): the EFSA opinion is due at least three months after receipt. -/
theorem efsa_after_three_months (hol : List Date) (d : Date) (e : Bool) (s : Nat) :
    ((d.addDays s).addMonths 3).toDays ≤ efsaDeadline hol d e s := by
  have h0 := periodEnd_months_mono hol (Date.addDays_valid d s) (a := 3)
    (b := efsaMonths e) (by decide) (by cases e <;> decide)
  have h1 := lastDay_le_periodEnd hol (d.addDays s) (.months 3)
  simp only [Period.lastDay] at h1
  exact Nat.le_trans h1 h0

/-- Art. 15(2): a temporary MRL under Art. 15(1)(b) is kept at most four years. -/
theorem tempMrlYears_le_four (a b c : Bool) : tempMrlYears a b c ≤ 4 := by
  cases a <;> cases b <;> cases c <;> decide

/-- Art. 15(2): without a Member State's request, the temporary MRL is deleted after one year. -/
theorem tempMrl_one_year (b c : Bool) : tempMrlYears false b c = 1 := rfl

/-- Art. 15(2): the longer the extension, the later the deletion. -/
theorem tempMrlDeletion_mono {d : Date} (hd : d.Valid) (b c : Bool) :
    tempMrlDeletion d false b c ≤ tempMrlDeletion d true b c := by
  unfold tempMrlDeletion
  apply EuLaw.Health.addMonths_le_addMonths hd
  cases b <;> cases c <;> decide

/-- Art. 16(2): a ground (f) temporary MRL is reassessed before the 10 year review of grounds
    (a) to (d). -/
theorem newProduct_reassessed_first {d : Date} (hd : d.Valid) (e : Date) :
    reassessBy .newProduct d e ≤ reassessBy .honey d e :=
  EuLaw.Health.addMonths_le_addMonths hd (by decide)

/-- Art. 15(1)(c): every Art. 16 temporary MRL goes to Annex III. -/
theorem art16_annexIII (a b : Bool) (g : TempGround) : targetAnnex a b (some g) = some .annexIII :=
  rfl

/-- Art. 17: no EFSA opinion is needed after revocation of an authorisation. -/
theorem revocation_no_opinion : efsaOpinionNeeded true = false := rfl

/-- Art. 3(2)(g): an MRL that is not set for imports is never an import tolerance. -/
theorem not_for_imports (f : ImportToleranceFacts) (h : f.forImports = false) :
    isImportTolerance f = false := by
  simp [isImportTolerance, h]

/-- Art. 32(5): the annual report is due on 29 February in leap years. -/
theorem annualReport_leap : annualReportDue 2028 = ⟨2028, 2, 29⟩ := by decide

/-- Art. 50: the Regulation entered into force on 5 April 2005. -/
theorem inForce_eq : inForce = ⟨2005, 4, 5⟩ := by decide

/-- Art. 50: Chapters II, III and V apply from 1 September 2008. -/
theorem applicationDate_eq : applicationDate = ⟨2008, 9, 1⟩ := by decide

/-! ## Counterexamples and non-vacuity -/

/-- Art. 2(3): counterexample to "a residue above the MRL always bars marketing": the MRLs do
    not apply to products treated before export where the destination requires the
    treatment. -/
theorem export_treated_counterexample :
    let p : Placement := { product := { exportTreated := true, destinationRequiresTreatment := true },
                           residues := [({}, 500)] }
    mayPlace p = true ∧ lotCompliant p.residues = false := by decide

/-- Art. 18(3): a fumigant derogation does not cover a residue above the 0,01 mg/kg default. -/
theorem fumigant_not_default :
    mayPlace { residues := [({}, 15)], derogation := some (.fumigant true true true true) } = false
      := by decide

/-- Art. 18(4): counterexample: a valid exceptional authorisation covers a non-compliant lot,
    but only on the authorising Member State's territory. -/
theorem exceptional_counterexample :
    let p : Placement := { residues := [({}, 50)], derogation := some (.exceptional false) }
    mayPlace p = true ∧ mayPlace { p with inAuthorisingState := false } = false := by decide

/-- Art. 19: counterexample to "a mixture within the MRL may be placed": 1 kg at 30 µg/kg mixed
    with 1 kg at 0 µg/kg gives 15 µg/kg, under an MRL of 20 µg/kg, yet the input at 30 µg/kg
    does not comply and the mixture is prohibited. -/
theorem dilution_counterexample :
    let mrl : Listing := { specific := some (.annexII, { value := 20 }) }
    let xs : List Input := [{ mass := 1, listing := mrl, residue := 30 },
                            { mass := 1, listing := mrl, residue := 0 }]
    mixtureWithin xs 20 = true ∧ mixtureMayBePlaced xs 20 = false := by decide

/-- Art. 20(1): counterexample to "a processed product must meet the raw MRL": dried fruit with
    a concentration factor of 4 may carry 30 µg/kg against a raw MRL of 10 µg/kg. -/
theorem processing_counterexample :
    processedCompliant none {} ⟨4, 1⟩ 30 = true ∧ compliant {} 30 = false := by decide

/-- Art. 18(1), non-vacuity: a compliant lot within scope, after the application date, without any
    derogation, may be placed on the market, while a lot above the default may not. -/
theorem nonvacuity :
    mayPlace { residues := [({ specific := some (.annexII, { value := 500 }) }, 120), ({}, 8)] } = true ∧
    mayPlace { residues := [({}, 11)] } = false := by decide

end EuLaw.Food.PesticideResidues
