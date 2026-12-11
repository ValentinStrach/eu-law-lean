import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Common catalogue of varieties of agricultural plant species, Directive 2002/53/EC

Council Directive 2002/53/EC of 13 June 2002 on the common catalogue of varieties of agricultural
plant species (OJ L 193, 20.7.2002, p. 1), ELI <http://data.europa.eu/eli/dir/2002/53/oj>,
consolidated version 02002L0053-20040418,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0053-20040418>, retrieved from
CELLAR in December 2026. Amendments checked: the 2003 Act of Accession (recorded by CELLAR, dated
16 April 2003, before the consolidated version) and Regulation (EC) No 1829/2003, which inserted
Art. 4(5) and Art. 7(5) and is included in the consolidated version. No later amending act is
recorded by CELLAR. Corrigendum OJ L 284, 27.10.2005, p. 10 noted in the consolidated text.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules
* Art. 1: scope (beet, fodder plant, cereal, potato, oil and fibre plant); the common catalogue is
  compiled from the national catalogues; varieties intended for export to third countries are
  excluded.
* Art. 2: "official measures": State authorities; legal persons acting under the responsibility
  of the State; sworn natural persons for ancillary activities under State control; (b) and (c)
  only if they derive no private gain.
* Art. 3(3): a Member State may treat acceptance in the common catalogue or in another Member
  State's catalogue as acceptance in its own; it is then released from Art. 7, Art. 9(4) and
  Art. 10(2) to (5).
* Art. 4(1): distinct, stable, sufficiently uniform (first sentence) and satisfactory value for
  cultivation and use (second sentence).
* Art. 4(2): no examination of value for cultivation and use for (a) grasses declared not for
  fodder production, (b) varieties already accepted in another Member State having regard to that
  value, (c) components solely for hybrid varieties. Art. 4(3): a suitability examination may be
  required for case (a).
* Art. 4(4): a genetically modified variety is accepted only if all appropriate measures were
  taken to avoid adverse effects on human health and the environment; Art. 4(5) (inserted by
  Regulation 1829/2003): approval under that Regulation for GM food or feed use.
* Art. 4(6): departure from the first sentence of Art. 4(1) for the conservation of plant genetic
  resources, only under specific conditions set under Art. 23(2).
* Art. 5(1): distinctness against varieties known in the Community (listed in the common
  agricultural or vegetable catalogue, or accepted or submitted in a Member State) at the time of
  the application, unless the conditions are no longer fulfilled in all Member States concerned
  before the decision; Art. 5(2) to (4): stability, uniformity, value for cultivation and use.
* Art. 6: same requirements for varieties from other Member States.
* Art. 7(1): acceptance on official examinations, growing trials including the available
  comparable varieties known in the Community; Art. 7(4)(a): environmental risk assessment for GM
  varieties; Art. 7(4)(b): until the Council Regulation referred to there enters into force, GM
  varieties are accepted only after consent for marketing under Directive 90/220/EEC; Art. 7(5):
  food and feed authorisation.
* Art. 9(5) and Art. 17, third subparagraph: GM varieties are indicated as such; Art. 20(3)(a):
  "conservation variety" indication.
* Art. 12(1): acceptance is valid until the end of the tenth calendar year following acceptance
  (and, for acceptances by the former German Democratic Republic, at the latest until the end of
  the tenth calendar year following entry in the catalogue of the Federal Republic). Art. 12(2):
  renewal "at given intervals" if the variety is still cultivated on a sufficient scale or should
  be retained for plant genetic resources, and DUS (or the Art. 20 criteria) is still satisfied;
  application not later than two years before expiry, except for plant genetic resources within
  the meaning of Art. 20. Art. 12(3): provisional extension until the renewal decision.
* Art. 13(2): a variety accepted without being distinct is, by the replacing decision, no longer
  a variety known in the Community from the date of its initial acceptance.
* Art. 14(1): mandatory revocation (no longer distinct, stable or sufficiently uniform; request
  of the person responsible, unless there is maintenance). Art. 14(2): optional revocation
  (non-compliance; false or fraudulent particulars).
* Art. 15(1): deletion on revocation or expiry. Art. 15(2): a national period for certification
  and marketing up to 30 June of the third year at most after expiry; for varieties in the common
  catalogue the period expiring last among the Member States of acceptance applies everywhere,
  unless the seed has been subject to a marketing restriction as regards the variety.
* Art. 16(1): no marketing restrictions relating to variety after the Art. 17 publication.
  Art. 16(2): authorisation to prohibit or condition use on grounds of (a) plant health,
  (b) results of official growing trials (application before the end of the third calendar year
  following that of acceptance), (c) risk for human health or the environment; procedure of
  Art. 23(2), or Art. 23(3) for GM varieties.
* Art. 18: marketing prohibition for a common catalogue variety on authorisation; interim
  prohibition on imminent danger from the application until the decision, which is taken within
  three months.
* Art. 19: other Member States may continue to accept a variety if requirements are met and
  maintenance remains assured.
* Art. 20(2) and (3): specific conditions for landraces and varieties threatened by genetic
  erosion (conservation varieties); unofficial tests and practical experience may, if
  sufficient, exempt from official examination.
* Art. 27: entry into force on the twentieth day following publication (20 July 2002), so on
  9 August 2002.

## Case law (operative parts read on CELLAR)
* C-165/08 Commission v Poland, point 1: prohibiting the inclusion of GM varieties in the
  national catalogue breaches Arts. 4(4) and 16.
* C-36/11 Pioneer Hi Bred Italia, point 1: cultivation of GM varieties such as MON 810 whose use
  and marketing are authorised under Art. 20 of Regulation 1829/2003 and which are accepted in the
  common catalogue cannot be made subject to a national authorisation procedure. Later Union rules
  on national GMO cultivation measures are outside this Directive and were not checked.
* C-528/16 Confederation paysanne and Others, point 2: GM varieties obtained by techniques of mutagenesis
  conventionally used in a number of applications and with a long safety record are exempt from
  the obligations of Art. 4(4).

## Assumptions
* Qualitative findings (distinguishability, stability, uniformity, value for cultivation and
  use, appropriate measures, risk) are Boolean inputs.
* Art. 12(1): "the end of the tenth calendar year following acceptance" is 31 December of the
  year of acceptance plus ten, by calendar year, not ten years from the acceptance date.
* Art. 12(2): the Directive fixes no renewal length ("at given intervals"); the interval in
  years is a parameter, and a renewal runs from the end of the previous period of validity to
  31 December of the year that many years later.
* Art. 12(2): "not later than two years before expiry" is read as on or before 31 December of
  the expiry year minus two (Reg. 1182/71 does not govern periods counted backwards).
* Art. 12(3): the provisional extension applies only to an application lodged before expiry and,
  outside the Art. 20 case, within the two-year time limit. It ends on the day the decision is
  taken; a refusal ends validity that day, a grant continues it to the renewed expiry.
* Art. 15(2), second subparagraph: the national periods compared are those already capped under
  the first subparagraph (`commonGraceEnd` caps them itself).
* Art. 15(2): "30 June of the third year after expiry" is 30 June of the expiry year plus three;
  the period applies only after expiry, not after revocation (the text says "after expiry").
* Art. 16(2)(b): "before the end of the third calendar year following that of acceptance" is on
  or before 31 December of the acceptance year plus three.
* Art. 18: the three months run from the lodging of the application, computed under Reg. 1182/71.
* Art. 7(4)(b): whether the Council Regulation referred to there has entered into force is an
  input.
* Art. 4(5), Art. 9(5) and the GM indications follow the Art. 4(4) notion of GM variety after
  C-528/16 (conventional mutagenesis excluded).

Not modelled: component varieties (Art. 3(2)), file and publication duties (Arts. 9(1) to (4),
10, 11), names (Arts. 9(2), 9(3), 9(6), 13(3)), Art. 13(1), chemically treated seed (Art. 20(1)),
Arts. 21 to 26 and 28, the quantitative restrictions of Art. 20(3)(b).
-/

namespace EuLaw.Agriculture.VarietiesCatalogue

open EuLaw.Time

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1(1): the species groups whose varieties are accepted under the Directive. -/
inductive Species where
  | beet
  | fodderPlant
  | cereal
  | potato
  | oilAndFibre
  deriving DecidableEq, Repr

/-- Art. 2: who takes a measure. -/
inductive Actor where
  /-- Art. 2(a): State authorities. -/
  | stateAuthority
  /-- Art. 2(b): a legal person acting under the responsibility of the State. -/
  | legalPersonUnderState
  /-- Art. 2(c): a natural person duly sworn, for ancillary activities under State control. -/
  | swornNaturalPerson
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2: an "official measure"; persons under (b) and (c) must derive no private gain. -/
def isOfficialMeasure (a : Actor) (privateGain : Bool) : Bool :=
  match a with
  | .stateAuthority => true
  | .legalPersonUnderState => !privateGain
  | .swornNaturalPerson => !privateGain
  | .other => false

/-! ## Distinctness (Arts. 5(1) and 13(2)) -/

/-- Art. 5(1): another variety against which distinctness is assessed. -/
structure Comparison where
  /-- Art. 5(1), first indent: listed in the common catalogue of agricultural plant species. -/
  listedCommon : Bool
  /-- Art. 5(1), first indent: listed in the catalogue of vegetable species. -/
  listedVegetable : Bool
  /-- Art. 5(1), second indent: accepted or submitted for acceptance in a Member State. -/
  acceptedOrSubmitted : Bool
  /-- Art. 5(1), last subparagraph: conditions no longer fulfilled in all Member States
      concerned before the decision on the application. -/
  lapsedEverywhere : Bool
  /-- Art. 13(2): its acceptance was replaced because it was not distinct when accepted. -/
  replacedUnderArt13 : Bool
  /-- Art. 5(1): the candidate is clearly distinguishable from it on one or more important
      characteristics. -/
  clearlyDistinguishable : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1) and Art. 13(2): a variety known in the Community. -/
def Comparison.known (c : Comparison) : Bool :=
  (c.listedCommon || c.listedVegetable || c.acceptedOrSubmitted) && !c.lapsedEverywhere &&
    !c.replacedUnderArt13

/-- Art. 5(1): distinct if clearly distinguishable from every variety known in the Community,
    with characteristics capable of precise recognition and definition. -/
def distinctFrom (precise : Bool) (cs : List Comparison) : Bool :=
  precise && cs.all (fun c => !c.known || c.clearlyDistinguishable)

/-- Art. 5(1): a variety that is not known in the Community never defeats distinctness. -/
theorem distinctFrom_cons_unknown (p : Bool) (c : Comparison) (cs : List Comparison)
    (h : c.known = false) : distinctFrom p (c :: cs) = distinctFrom p cs := by
  simp [distinctFrom, h]

/-- Art. 5(1): adding comparators can only defeat distinctness (antitone). -/
theorem distinctFrom_cons_le (p : Bool) (c : Comparison) (cs : List Comparison)
    (h : distinctFrom p (c :: cs) = true) : distinctFrom p cs = true := by
  simp only [distinctFrom, List.all_cons, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, h.2.2⟩

/-- Art. 7(1): the comparators that must be included in the growing trials (at least the
    available comparable varieties known in the Community). -/
def requiredComparators (cs : List Comparison) : List Comparison :=
  cs.filter Comparison.known

/-- Art. 7(1): every required comparator is a variety known in the Community. -/
theorem requiredComparators_known (cs : List Comparison) (c : Comparison)
    (h : c ∈ requiredComparators cs) : c.known = true := by
  simp only [requiredComparators, List.mem_filter] at h
  exact h.2

/-! ## Conditions for acceptance (Arts. 1(3), 4, 5, 6, 7 and 20) -/

/-- Art. 4(4) and C-528/16: genetic modification status of a variety. -/
inductive GMStatus where
  /-- Not genetically modified. -/
  | notGM
  /-- C-528/16, point 2: obtained by mutagenesis techniques conventionally used with a long
      safety record; exempt from Art. 4(4). -/
  | conventionalMutagenesis
  /-- A genetically modified variety within Art. 4(4). -/
  | gm
  deriving DecidableEq, Repr

/-- Arts. 4, 5 and 7: the facts of an application for acceptance. -/
structure Application where
  /-- Art. 1(1): species group. -/
  species : Species
  /-- Art. 1(3): intended for export to third countries. -/
  exportOnly : Bool
  /-- Art. 6: the variety comes from the Member State of application. -/
  domestic : Bool
  /-- Art. 5(1): characteristics capable of precise recognition and definition. -/
  precise : Bool
  /-- Art. 5(1): varieties compared with. -/
  comparisons : List Comparison
  /-- Art. 5(2): stable. -/
  stable : Bool
  /-- Art. 5(3): sufficiently uniform. -/
  uniform : Bool
  /-- Art. 5(4): satisfactory value for cultivation and use. -/
  vcuSatisfactory : Bool
  /-- Art. 4(2)(a): a grass variety. -/
  grass : Bool
  /-- Art. 4(2)(a): the breeder declares the seed is not for producing fodder plants. -/
  notForFodder : Bool
  /-- Art. 4(2)(b): already accepted in another Member State having regard to its value for
      cultivation and use, where the seed is to be marketed. -/
  acceptedElsewhereWithVCU : Bool
  /-- Art. 4(2)(c): inbred line or hybrid intended solely as a component for hybrid varieties. -/
  componentOnly : Bool
  /-- Art. 4(3): a suitability examination was decided under Art. 23(2). -/
  suitabilityExamRequired : Bool
  /-- Art. 4(3): shown to be suitable for its declared purpose. -/
  suitable : Bool
  /-- Art. 4(6) and Art. 20(2): a landrace or variety threatened by genetic erosion. -/
  conservation : Bool
  /-- Art. 4(6): it meets the specific conditions established under Art. 23(2). -/
  conservationConditionsMet : Bool
  /-- Art. 20(3)(a): unofficial tests and practical experience are sufficient. -/
  unofficialResultsSufficient : Bool
  /-- Art. 4(4): genetic modification status. -/
  gm : GMStatus
  /-- Art. 4(4): all appropriate measures taken to avoid adverse effects. -/
  healthEnvMeasures : Bool
  /-- Art. 7(4)(a): environmental risk assessment carried out. -/
  envRiskAssessment : Bool
  /-- Art. 7(4)(b): accepted for marketing under Directive 90/220/EEC (now 2001/18/EC). -/
  marketingConsent : Bool
  /-- Art. 4(5): derived material intended for GM food or feed. -/
  gmFoodFeedUse : Bool
  /-- Art. 4(5): approved under Regulation 1829/2003. -/
  approved1829 : Bool
  /-- Art. 7(5): intended to be used in food or feed. -/
  foodFeedUse : Bool
  /-- Art. 7(5): authorised under the relevant legislation. -/
  foodFeedAuthorised : Bool
  deriving Repr

/-- Art. 7(4)(b): the legal setting; whether the Council Regulation referred to there is in
    force. -/
structure Setting where
  /-- Art. 7(4)(b): the Council Regulation on equivalent procedures has entered into force. -/
  councilRegulationInForce : Bool
  deriving DecidableEq, Repr

/-- Art. 1(3): the Directive applies unless the variety is intended for export. -/
def inScope (a : Application) : Bool := !a.exportOnly

/-- Art. 5(1): distinctness of the candidate. -/
def Application.distinct (a : Application) : Bool := distinctFrom a.precise a.comparisons

/-- Art. 4(1), first sentence: distinct, stable and sufficiently uniform. -/
def dus (a : Application) : Bool := a.distinct && a.stable && a.uniform

/-- Art. 4(6): DUS, or the conservation derogation under conditions set under Art. 23(2). -/
def dusOrConservation (a : Application) : Bool :=
  dus a || (a.conservation && a.conservationConditionsMet)

/-- Art. 4(2): examination of value for cultivation and use is required. -/
def vcuExamRequired (a : Application) : Bool :=
  !(a.grass && a.notForFodder) && !a.acceptedElsewhereWithVCU && !a.componentOnly

/-- Art. 4(1), second sentence, with Art. 4(2): value for cultivation and use. -/
def vcuOk (a : Application) : Bool := !vcuExamRequired a || a.vcuSatisfactory

/-- Art. 4(3): suitability for the declared purpose, where so decided for Art. 4(2)(a). -/
def suitabilityOk (a : Application) : Bool :=
  !(a.grass && a.notForFodder && a.suitabilityExamRequired) || a.suitable

/-- Art. 4(4), as interpreted in C-528/16: the GM conditions apply. -/
def gmRulesApply (a : Application) : Bool := a.gm == .gm

/-- Art. 4(4) and Art. 7(4)(a),(b): conditions for a genetically modified variety. -/
def gmOk (s : Setting) (a : Application) : Bool :=
  !gmRulesApply a ||
    (a.healthEnvMeasures && a.envRiskAssessment && (s.councilRegulationInForce || a.marketingConsent))

/-- Art. 4(5): approval under Regulation 1829/2003 for GM food or feed use. -/
def gmFoodFeedOk (a : Application) : Bool :=
  !(gmRulesApply a && a.gmFoodFeedUse) || a.approved1829

/-- Art. 7(5): authorisation for food or feed use. -/
def foodFeedOk (a : Application) : Bool := !a.foodFeedUse || a.foodFeedAuthorised

/-- Art. 4: the variety may be accepted. -/
def acceptable (s : Setting) (a : Application) : Bool :=
  inScope a && dusOrConservation a && vcuOk a && suitabilityOk a && gmOk s a && gmFoodFeedOk a &&
    foodFeedOk a

/-- Art. 7(1) and Art. 20(3)(a): an official examination is required, unless the Member State
    treats acceptance elsewhere as equivalent (Art. 3(3)) or a conservation variety is exempted
    on sufficient unofficial results. -/
def officialExaminationRequired (equivalenceArt3_3 : Bool) (a : Application) : Bool :=
  !equivalenceArt3_3 && !(a.conservation && a.unofficialResultsSufficient)

/-- Art. 3(3): provisions from which a Member State applying equivalence is released. -/
def releasedUnderArt3_3 : List String := ["Art. 7", "Art. 9(4)", "Art. 10(2) to (5)"]

/-- Art. 4(2): the waivers concern only value for cultivation and use; outside the Art. 4(6)
    derogation, an acceptable variety is always distinct, stable and sufficiently uniform. -/
theorem acceptable_dus (s : Setting) (a : Application) (h : acceptable s a = true)
    (hc : a.conservation = false) : dus a = true := by
  simp only [acceptable, dusOrConservation, hc, Bool.false_and, Bool.or_false,
    Bool.and_eq_true] at h
  exact h.1.1.1.1.1.2

/-- Art. 4(2)(c): a component variety needs no value for cultivation and use. -/
theorem component_vcuOk (a : Application) (h : a.componentOnly = true) : vcuOk a = true := by
  simp [vcuOk, vcuExamRequired, h]

/-- Art. 4(2)(b): a variety accepted elsewhere having regard to its value needs no new
    assessment of that value. -/
theorem acceptedElsewhere_vcuOk (a : Application) (h : a.acceptedElsewhereWithVCU = true) :
    vcuOk a = true := by
  simp [vcuOk, vcuExamRequired, h]

/-- Art. 6: acceptance does not depend on whether the variety comes from another Member State. -/
theorem acceptable_origin (s : Setting) (a : Application) (b : Bool) :
    acceptable s { a with domestic := b } = acceptable s a := by
  rfl

/-- Art. 1(3): a variety intended for export is outside the Directive. -/
theorem export_not_acceptable (s : Setting) (a : Application) (h : a.exportOnly = true) :
    acceptable s a = false := by
  simp [acceptable, inScope, h]

/-- C-528/16, point 2: a variety from conventional mutagenesis meets the GM conditions. -/
theorem conventionalMutagenesis_gmOk (s : Setting) (a : Application)
    (h : a.gm = .conventionalMutagenesis) : gmOk s a = true := by
  simp [gmOk, gmRulesApply, h]

/-- Arts. 4(4) and 16, C-165/08: genetic modification is not in itself a bar to acceptance;
    a GM variety that meets the GM conditions is acceptable whenever its non-GM counterpart is. -/
theorem gm_not_a_bar (s : Setting) (a : Application) (h : acceptable s a = true)
    (h1 : a.healthEnvMeasures = true) (h2 : a.envRiskAssessment = true)
    (h3 : a.marketingConsent = true) (h4 : a.approved1829 = true) :
    acceptable s { a with gm := .gm } = true := by
  simp only [acceptable, Bool.and_eq_true] at h
  simp only [acceptable, gmOk, gmFoodFeedOk, gmRulesApply, h1, h2, h3, h4, Bool.and_eq_true,
    Bool.or_true, Bool.and_true]
  exact ⟨⟨⟨⟨h.1.1.1.1.1.1, h.1.1.1.1.1.2⟩, h.1.1.1.1.2⟩, h.1.1.1.2⟩, h.2⟩

/-- Art. 7(4)(b): before the Council Regulation, a GM variety without marketing consent is not
    acceptable. -/
theorem gm_needs_consent (a : Application) (hg : a.gm = .gm) (h : a.marketingConsent = false) :
    acceptable ⟨false⟩ a = false := by
  simp [acceptable, gmOk, gmRulesApply, hg, h]

/-- Art. 4, non-vacuity witness: a distinct, stable, uniform cereal variety of satisfactory
    value is acceptable. -/
def witness : Application :=
  { species := .cereal, exportOnly := false, domestic := true, precise := true,
    comparisons := [], stable := true, uniform := true, vcuSatisfactory := true,
    grass := false, notForFodder := false, acceptedElsewhereWithVCU := false,
    componentOnly := false, suitabilityExamRequired := false, suitable := false,
    conservation := false, conservationConditionsMet := false,
    unofficialResultsSufficient := false, gm := .notGM, healthEnvMeasures := false,
    envRiskAssessment := false, marketingConsent := false, gmFoodFeedUse := false,
    approved1829 := false, foodFeedUse := false, foodFeedAuthorised := false }

/-- Art. 4, non-vacuity: some application is acceptable. -/
theorem exists_acceptable : ∃ a, acceptable ⟨false⟩ a = true := ⟨witness, by decide⟩

/-! ## Period of acceptance and renewal (Art. 12) -/

/-- Art. 12(1): 31 December of a year. -/
def dec31 (y : Nat) : Date := ⟨y, 12, 31⟩

/-- Art. 12(1): end of the period of validity: end of the tenth calendar year following
    acceptance. -/
def expiry (accepted : Date) : Date := dec31 (accepted.year + 10)

/-- Art. 12(1), second subparagraph: latest end of validity of an acceptance by the former German
    Democratic Republic, from its entry in the catalogue of the Federal Republic of Germany. -/
def gdrExpiryLimit (frgEntry : Date) : Date := expiry frgEntry

/-- Art. 12(2): end of validity after renewals at the given intervals (in years). -/
def renewedExpiry (accepted : Date) (intervals : List Nat) : Date :=
  dec31 (accepted.year + 10 + intervals.sum)

/-- Art. 12(2): last day for applying for renewal, two years before expiry. -/
def renewalDeadline (exp : Date) : Date := dec31 (exp.year - 2)

/-- Art. 12(2): a renewal application is in time (always for plant genetic resources under
    Art. 20, provided it is lodged before expiry). -/
def renewalTimely (exp : Date) (geneticResource : Bool) (lodged : Date) : Bool :=
  decide (lodged.toDays ≤ exp.toDays) &&
    (geneticResource || decide (lodged.toDays ≤ (renewalDeadline exp).toDays))

/-- Art. 12(2): substantive conditions for renewal: still cultivated on a sufficient scale or to
    be retained for genetic resources, and DUS or the Art. 20(2),(3) criteria still met. -/
def renewable (cultivatedOnScale geneticResource dusStill art20Criteria : Bool) : Bool :=
  (cultivatedOnScale || geneticResource) && (dusStill || art20Criteria)

/-- Art. 12: legal state of an acceptance on a given day. -/
inductive Validity where
  /-- Before acceptance. -/
  | notYetAccepted
  /-- Art. 12(1): within the period of validity. -/
  | valid
  /-- Art. 12(3): provisionally extended pending the renewal decision. -/
  | provisionallyExtended
  /-- Art. 12(1): expired. -/
  | expired
  deriving DecidableEq, Repr

/-- Art. 12(2): outcome of a decision on a renewal application. -/
inductive Decision where
  /-- Renewal refused, on the given day. -/
  | refused (on : Date)
  /-- Renewal granted on the given day for the given interval in years. -/
  | granted (on : Date) (years : Nat)
  deriving DecidableEq, Repr

/-- Art. 12(2): day on which the decision is taken. -/
def Decision.day : Decision → Date
  | .refused t => t
  | .granted t _ => t

/-- Art. 12(1) and (3): state on day `d` of an acceptance of `accepted` ending on `exp`, with an
    optional renewal application and the renewal decision, if taken. A grant extends validity to
    31 December of the expiry year plus the interval (Art. 12(2)). -/
def validity (accepted exp : Date) (application : Option Date) (geneticResource : Bool)
    (decision : Option Decision) (d : Date) : Validity :=
  if d.toDays < accepted.toDays then .notYetAccepted
  else if d.toDays ≤ exp.toDays then .valid
  else
    match application with
    | none => .expired
    | some a =>
      if renewalTimely exp geneticResource a then
        match decision with
        | none => .provisionallyExtended
        | some dec =>
          if d.toDays < dec.day.toDays then .provisionallyExtended
          else
            match dec with
            | .refused _ => .expired
            | .granted _ n =>
              if d.toDays ≤ (dec31 (exp.year + n)).toDays then .valid else .expired
      else .expired

/-- Helper for Art. 12: 31 December of a year from 1 is a valid date. -/
theorem dec31_valid (y : Nat) (h : 1 ≤ y) : (dec31 y).Valid := by
  refine ⟨h, by simp [dec31], by simp [dec31], by simp [dec31], ?_⟩
  simp [dec31, daysInMonth]

/-- Helper for Art. 12: 31 December is ordered by its year. -/
theorem dec31_lt {a b : Nat} (ha : 1 ≤ a) (h : a < b) : dec31 a < dec31 b :=
  Date.toDays_lt_of_key_lt (dec31_valid a ha) (dec31_valid b (by omega))
    (by simp only [dec31, Date.key]; omega)

/-- Helper for Art. 12: 31 December is weakly ordered by its year. -/
theorem dec31_le {a b : Nat} (ha : 1 ≤ a) (h : a ≤ b) : dec31 a ≤ dec31 b :=
  Date.toDays_le_of_key_le (dec31_valid a ha) (dec31_valid b (by omega))
    (by simp only [dec31, Date.key]; omega)

/-- Art. 12(1): acceptance comes strictly before the end of its validity. -/
theorem accepted_lt_expiry {acc : Date} (h : acc.Valid) : acc < expiry acc := by
  have hd := Nat.le_trans h.2.2.2.2 (daysInMonth_le acc.year acc.month)
  have hm := h.2.2.1
  exact Date.toDays_lt_of_key_lt h (dec31_valid _ (by omega))
    (by simp only [expiry, dec31, Date.key]; omega)

/-- Art. 12(1): validity lasts at least ten years: the tenth anniversary is not after expiry. -/
theorem tenYears_le_expiry {acc : Date} (h : acc.Valid) : acc.addMonths 120 ≤ expiry acc := by
  have h1 := h.1
  have hm1 := h.2.1
  have hm := h.2.2.1
  refine Date.toDays_le_of_key_le (Date.addMonths_valid h 120) (dec31_valid _ (by omega)) ?_
  have hmin := Nat.min_le_right acc.day
    (daysInMonth ((acc.year * 12 + (acc.month - 1) + 120) / 12)
      ((acc.year * 12 + (acc.month - 1) + 120) % 12 + 1))
  have hdm := daysInMonth_le ((acc.year * 12 + (acc.month - 1) + 120) / 12)
      ((acc.year * 12 + (acc.month - 1) + 120) % 12 + 1)
  simp only [Date.addMonths, expiry, dec31, Date.key]
  omega

/-- Art. 12(1): validity ends before the eleventh anniversary. -/
theorem expiry_lt_elevenYears {acc : Date} (h : acc.Valid) : expiry acc < acc.addMonths 132 := by
  have h1 := h.1
  have hm1 := h.2.1
  have hm := h.2.2.1
  refine Date.toDays_lt_of_key_lt (dec31_valid _ (by omega)) (Date.addMonths_valid h 132) ?_
  simp only [Date.addMonths, expiry, dec31, Date.key]
  omega

/-- Art. 12(2): the renewal deadline lies before expiry. -/
theorem renewalDeadline_lt_expiry (acc : Date) :
    renewalDeadline (expiry acc) < expiry acc := by
  unfold renewalDeadline expiry
  simp only [dec31]
  exact dec31_lt (by omega) (by omega)

/-- Art. 12(2): renewal never shortens validity (monotone in the renewal intervals). -/
theorem expiry_le_renewed (acc : Date) (ns : List Nat) : expiry acc ≤ renewedExpiry acc ns :=
  dec31_le (by omega) (by omega)

/-- Art. 12(1), counterexample: validity does not end ten years after acceptance (accepted on
    15 March 2026, it ends on 31 December 2036, not on 15 March 2036). -/
theorem expiry_ne_tenYears : expiry ⟨2026, 3, 15⟩ ≠ (⟨2026, 3, 15⟩ : Date).addMonths 120 := by
  decide

/-- Art. 12(1): the day of expiry is still within validity. -/
theorem validity_on_expiry (acc : Date) (h : acc.Valid) (app : Option Date) (g : Bool)
    (dec : Option Decision) : validity acc (expiry acc) app g dec (expiry acc) = .valid := by
  have := accepted_lt_expiry h
  have h2 : ¬ (expiry acc).toDays < acc.toDays := by
    show ¬ (expiry acc).toDays < acc.toDays
    exact Nat.not_lt.mpr (Nat.le_of_lt this)
  simp [validity, h2]

/-- Art. 12(1): after expiry, without a renewal application, the acceptance has expired. -/
theorem validity_expired (acc exp d : Date) (g : Bool) (dec : Option Decision)
    (h : exp.toDays < d.toDays) (ha : acc.toDays ≤ exp.toDays) :
    validity acc exp none g dec d = .expired := by
  have h1 : ¬ d.toDays < acc.toDays := by omega
  have h2 : ¬ d.toDays ≤ exp.toDays := by omega
  simp [validity, h1, h2]

/-! ## Revocation and deletion (Arts. 14, 15 and 19) -/

/-- Art. 14: the facts relevant to revocation. -/
structure RevocationFacts where
  /-- Art. 14(1)(a): proved on examination no longer distinct. -/
  notDistinct : Bool
  /-- Art. 14(1)(a): proved on examination no longer stable. -/
  notStable : Bool
  /-- Art. 14(1)(a): proved on examination no longer sufficiently uniform. -/
  notUniform : Bool
  /-- Art. 14(1)(b): the person responsible requests revocation. -/
  requested : Bool
  /-- Art. 14(1)(b): there is maintenance of the variety. -/
  maintained : Bool
  /-- Art. 14(2)(a): the national provisions adopted under the Directive are not complied with. -/
  nonCompliance : Bool
  /-- Art. 14(2)(b): false or fraudulent particulars were supplied. -/
  falseParticulars : Bool
  /-- Not a ground: value for cultivation and use no longer satisfactory. -/
  vcuLost : Bool
  deriving DecidableEq, Repr

/-- Art. 14: outcome as to revocation. -/
inductive Revocation where
  /-- Art. 14(1): acceptance must be revoked. -/
  | mandatory
  /-- Art. 14(2): acceptance may be revoked. -/
  | optional
  /-- No ground for revocation. -/
  | noGround
  deriving DecidableEq, Repr

/-- Art. 14: revocation outcome. -/
def revocation (f : RevocationFacts) : Revocation :=
  if f.notDistinct || f.notStable || f.notUniform || (f.requested && !f.maintained) then .mandatory
  else if f.nonCompliance || f.falseParticulars then .optional
  else .noGround

/-- Art. 14(1)(a): loss of value for cultivation and use alone is not a ground for revocation. -/
theorem vcuLost_no_ground :
    revocation ⟨false, false, false, false, false, false, false, true⟩ = .noGround := by
  decide

/-- Art. 14(1)(b): a request is no ground where the variety is still maintained. -/
theorem request_maintained (f : RevocationFacts) (h1 : f.notDistinct = false)
    (h2 : f.notStable = false) (h3 : f.notUniform = false) (h4 : f.maintained = true)
    (h5 : f.nonCompliance = false) (h6 : f.falseParticulars = false) :
    revocation f = .noGround := by
  simp [revocation, h1, h2, h3, h4, h5, h6]

/-- Art. 15(1): the variety is deleted from the catalogue on revocation or expiry. -/
def mustDelete (revoked expired : Bool) : Bool := revoked || expired

/-- Art. 15(2): latest end of a national period for certification and marketing after expiry:
    30 June of the third year after expiry. -/
def graceCap (exp : Date) : Date := ⟨exp.year + 3, 6, 30⟩

/-- Art. 15(2), first subparagraph: the national period granted, capped at `graceCap`. -/
def graceEnd (exp granted : Date) : Date :=
  if granted.toDays ≤ (graceCap exp).toDays then granted else graceCap exp

/-- Art. 15(2): the national period never exceeds the cap. -/
theorem graceEnd_le_cap (exp granted : Date) : (graceEnd exp granted).toDays ≤ (graceCap exp).toDays := by
  unfold graceEnd
  split <;> omega

/-- Art. 15(2): the cap is after expiry. -/
theorem expiry_lt_graceCap (acc : Date) : expiry acc < graceCap (expiry acc) := by
  refine Date.toDays_lt_of_key_lt (dec31_valid _ (by omega)) ?_ ?_
  · refine ⟨by simp [graceCap, expiry, dec31], by simp [graceCap], by simp [graceCap], by simp [graceCap], ?_⟩
    simp [graceCap, daysInMonth]
  · simp only [graceCap, expiry, dec31, Date.key]
    omega

/-- Helper for Art. 15(2): the latest of a list of dates. -/
def latest : List Date → Option Date
  | [] => none
  | d :: ds =>
    match latest ds with
    | none => some d
    | some e => if e.toDays ≤ d.toDays then some d else some e

/-- Helper for Art. 15(2): every date is at most the latest one. -/
theorem le_latest : ∀ (ds : List Date) (d : Date), d ∈ ds →
    ∃ e, latest ds = some e ∧ d.toDays ≤ e.toDays
  | [], _, h => by simp at h
  | x :: xs, d, h => by
    rcases List.mem_cons.mp h with rfl | h
    · simp only [latest]
      cases latest xs with
      | none => exact ⟨d, rfl, Nat.le_refl _⟩
      | some e =>
        by_cases hc : e.toDays ≤ d.toDays
        · exact ⟨d, by simp [hc], Nat.le_refl _⟩
        · exact ⟨e, by simp [hc], by omega⟩
    · obtain ⟨e, he, hle⟩ := le_latest xs d h
      simp only [latest, he]
      by_cases hc : e.toDays ≤ x.toDays
      · exact ⟨x, by simp [hc], by omega⟩
      · exact ⟨e, by simp [hc], hle⟩

/-- Art. 15(2), second subparagraph: for a variety in the common catalogue, the national period
    expiring last applies in all Member States, unless the seed was subject to a marketing
    restriction as regards the variety. -/
def commonGraceEnd (national : List (Date × Date)) (restricted : Bool) : Option Date :=
  if restricted then none else latest (national.map (fun p => graceEnd p.1 p.2))

/-- Art. 15(2), second subparagraph: the common period is at least each national period, given
    as a pair of the national expiry and the period granted. -/
theorem national_le_common (ns : List (Date × Date)) (p : Date × Date) (h : p ∈ ns) :
    ∃ e, commonGraceEnd ns false = some e ∧ (graceEnd p.1 p.2).toDays ≤ e.toDays := by
  have hm : graceEnd p.1 p.2 ∈ ns.map (fun p => graceEnd p.1 p.2) := List.mem_map.mpr ⟨p, h, rfl⟩
  simpa [commonGraceEnd] using le_latest _ _ hm

/-- Art. 15(2): marketing of seed of a deleted variety is allowed on day `d`: before expiry, or
    within the national period after expiry (not after revocation). -/
def marketingAllowed (exp : Date) (revoked : Bool) (granted : Option Date) (d : Date) : Bool :=
  !revoked &&
    (decide (d.toDays ≤ exp.toDays) ||
      match granted with
      | none => false
      | some g => decide (d.toDays ≤ (graceEnd exp g).toDays))

/-- Art. 19: another Member State may continue to accept a variety that ceased to be accepted
    in the first Member State. -/
def continuedAcceptance (requirementsMet maintenanceAssured : Bool) : Bool :=
  requirementsMet && maintenanceAssured

/-! ## Common catalogue and marketing restrictions (Arts. 16 to 18) -/

/-- Art. 23(2) and (3): committee procedure. -/
inductive Procedure where
  /-- Art. 23(2): Arts. 4 and 7 of Decision 1999/468/EC, period of one month. -/
  | art23_2
  /-- Art. 23(3): Arts. 5 and 7 of Decision 1999/468/EC, period of three months. -/
  | art23_3
  deriving DecidableEq, Repr

/-- Arts. 16(2) and 18: the procedure is that of Art. 23(3) for GM varieties, Art. 23(2)
    otherwise. -/
def restrictionProcedure (gm : Bool) : Procedure := if gm then .art23_3 else .art23_2

/-- Art. 16(2): grounds for authorising a Member State to prohibit or condition use. -/
inductive RestrictionGround where
  /-- Art. 16(2)(a): harmful to the cultivation of other varieties or species (plant health). -/
  | plantHealth
  /-- Art. 16(2)(b): official growing trials show no comparable results; application lodged on
      the given date. -/
  | trialResults (lodged : Date)
  /-- Art. 16(2)(c): valid reasons for a risk for human health or the environment. -/
  | healthOrEnvironment
  deriving DecidableEq, Repr

/-- Art. 16(2)(b): last day for an application on trial results: end of the third calendar year
    following that of acceptance. -/
def trialResultsDeadline (accepted : Date) : Date := dec31 (accepted.year + 3)

/-- Art. 16(2): the application is admissible as to its time limit. -/
def restrictionAdmissible (accepted : Date) : RestrictionGround → Bool
  | .trialResults lodged => decide (lodged.toDays ≤ (trialResultsDeadline accepted).toDays)
  | _ => true

/-- Art. 16(2)(b): the time limit concerns only point (b). -/
theorem plantHealth_no_deadline (acc : Date) : restrictionAdmissible acc .plantHealth = true := rfl

/-- Arts. 16(2)(b) and 12(2): the trial-results deadline comes before the renewal deadline. -/
theorem trialResultsDeadline_lt_renewal (acc : Date) :
    trialResultsDeadline acc < renewalDeadline (expiry acc) := by
  unfold trialResultsDeadline renewalDeadline expiry
  simp only [dec31]
  exact dec31_lt (by omega) (by omega)

/-- Arts. 16 and 17: position of a variety in a Member State. -/
structure CatalogueStatus where
  /-- Art. 17: listed in the published common catalogue. -/
  listed : Bool
  /-- Arts. 16(2) and 18: the Member State holds an authorisation for this variety. -/
  authorised : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1): a national marketing restriction relating to the variety is lawful only if the
    variety is not listed, or under an Art. 16(2) or 18 authorisation. -/
def nationalRestrictionLawful (s : CatalogueStatus) : Bool := !s.listed || s.authorised

/-- Art. 16(1) and C-165/08: a listed variety without an Art. 16(2) or 18 authorisation cannot
    be made subject to a national marketing restriction relating to the variety. For GM varieties
    also authorised under Art. 20 of Regulation 1829/2003, C-36/11 point 1 adds that their
    cultivation cannot be subjected to a national authorisation procedure. -/
theorem listed_unrestricted (s : CatalogueStatus) (h1 : s.listed = true)
    (h2 : s.authorised = false) : nationalRestrictionLawful s = false := by
  simp [nationalRestrictionLawful, h1, h2]

/-- Art. 18: last day for the decision on an application, three months after lodging, under
    Regulation 1182/71 with the given public holidays. -/
def art18DecisionDeadline (hol : List Date) (lodged : Date) : Date :=
  Reg1182_71.periodEndDate hol lodged (.months 3)

/-- Art. 18: the decision deadline is not before the application. -/
theorem lodged_le_art18Deadline (hol : List Date) {lodged : Date} (h : lodged.Valid) :
    lodged.toDays ≤ (art18DecisionDeadline hol lodged).toDays := by
  unfold art18DecisionDeadline Reg1182_71.periodEndDate
  rw [(Date.ofDays_spec _).2]
  have h1 := Reg1182_71.lastDay_le_periodEnd hol lodged (.months 3)
  have h2 := Date.toDays_le_addMonths h 3
  simp only [Reg1182_71.Period.lastDay] at h1
  omega

/-- Art. 18: an interim prohibition may apply on day `d` on imminent danger, from the lodging of
    the application until the final decision. -/
def interimProhibition (imminentDanger : Bool) (lodged : Date) (decision : Option Date)
    (d : Date) : Bool :=
  imminentDanger && decide (lodged.toDays ≤ d.toDays) &&
    match decision with
    | none => true
    | some t => decide (d.toDays < t.toDays)

/-- Arts. 9(5), 17 and 20(3)(a): indications in the catalogue. -/
inductive Indication where
  /-- Art. 9(5) and Art. 17, third subparagraph: genetically modified. -/
  | geneticallyModified
  /-- Art. 20(3)(a): conservation variety. -/
  | conservationVariety
  deriving DecidableEq, Repr

/-- Arts. 9(5), 17 and 20(3)(a): indications for an accepted variety. -/
def indications (a : Application) : List Indication :=
  (if gmRulesApply a then [.geneticallyModified] else []) ++
    (if a.conservation then [.conservationVariety] else [])

/-! ## Entry into force (Art. 27) -/

/-- Art. 27: publication in OJ L 193 of 20 July 2002. -/
def published : Date := ⟨2002, 7, 20⟩

/-- Art. 27: entry into force on the twentieth day following publication: 9 August 2002. -/
theorem entryIntoForce_2002 :
    Institutions.OfficialJournal.entryIntoForce published none = ⟨2002, 8, 9⟩ := by
  decide

end EuLaw.Agriculture.VarietiesCatalogue
