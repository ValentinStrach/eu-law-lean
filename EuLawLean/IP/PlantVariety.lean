import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Community plant variety rights: Council Regulation (EC) No 2100/94

Council Regulation (EC) No 2100/94 of 27 July 1994 on Community plant variety rights
(OJ L 227, 1.9.1994, p. 1, CELEX 31994R2100), in the consolidated version of 31 January 2008
(ELI <http://data.europa.eu/eli/reg/1994/2100/2008-01-31>, CELLAR 01994R2100-20080131), which
includes the amendments by Regulations (EC) No 2506/95, 807/2003, 1650/2003, 873/2004 and
15/2008. Checked on CELLAR on 11 December 2026: no act amending 2100/94 after 15/2008 is
recorded. Two acts, which do not amend the text, extend the term of protection of Art. 19(1)
by five years and are modelled with Art. 19:

* Council Regulation (EC) No 2470/96 of 17 December 1996 (OJ L 335, 24.12.1996, p. 10), adopted
  under Art. 19(2): potatoes;
* Regulation (EU) 2021/1873 of the European Parliament and of the Council of 20 October 2021
  (OJ L 378, 26.10.2021, p. 1), adopted under Art. 118, first paragraph, TFEU: Asparagus
  officinalis L. and the species groups flower bulbs, woody small fruits and woody ornamentals;
  it applies to rights granted before, on or after its entry into force (recital 4).

Both reduce the extension by the longest period, in full (calendar) years, during which a
national plant variety right was effective before the Community grant (Art. 1(2) of 2470/96,
Art. 2 of 2021/1873).

## Modelled

* Arts. 6 and 10: protectable varieties (distinct, uniform, stable, new, with a suitable
  denomination); novelty: no disposal by or with the consent of the breeder, for purposes of
  exploitation, earlier than one year before the date of application inside the Community, or
  earlier than four years (six for trees and vines) outside it; the exclusions of Art. 10(2)
  and (3) are an input of each disposal. Arts. 7 to 9 (distinctness, uniformity, stability) are
  findings of the technical examination, Boolean inputs.
* Arts. 11 and 12: entitlement of the breeder (who bred, or discovered and developed, the
  variety), joint entitlement, written agreement, employees; who may file an application.
* Art. 13: the seven acts requiring authorisation, harvested material and directly obtained
  products (Art. 13(3), (4)), the varieties covered by the right (Art. 13(5)): essentially derived
  varieties (Art. 13(6)), non-distinct varieties, varieties requiring repeated use.
* Art. 14: the agricultural exemption (farm saving): the species of Art. 14(2), hybrid and
  synthetic varieties excluded, small farmers (Art. 14(3) third indent) pay no remuneration,
  other farmers an equitable remuneration; the information duty as read in C-305/00 Schulin.
* Art. 15: limitations (private, experimental, breeding, other varieties, Arts. 13(8), 14, 29).
* Art. 16: exhaustion and its two exceptions.
* Art. 19: duration until the end of the 25th or 30th calendar year following the year of grant,
  with the Art. 19(2) extensions in force; surrender (Art. 19(3)).
* Art. 20: nullity (ex tunc); Art. 21: cancellation (in futurum, or from an earlier point under
  Art. 21(1)).
* Art. 52: priority (12 months, copies within three months, Art. 52(5)); the priority date is
  the date of application for Arts. 7, 10 and 11 (Art. 52(3)).
* Art. 63: the impediments to a variety denomination (Art. 63(3) and (4)), as Boolean findings.
* Arts. 67 and 69: decisions subject to appeal, suspensory effect, the two-month time limit for
  the notice of appeal and the four-month limit for the grounds.
* Art. 94(1)(a), Art. 95 and Art. 96: infringement, compensation for acts between publication
  of the application and grant, prescription; C-176/18 Club de Variedades Vegetales Protegidas
  on fruit harvested from plants propagated during the period of provisional protection.

Not modelled: the Office, its organisation and procedure (Arts. 30 to 48, 53 to 62, 70 to 91),
property aspects (Arts. 22 to 28), compulsory licences (Art. 29, an input of Art. 15(e)), use of
denominations (Arts. 17, 18), jurisdiction (Arts. 101 to 107), the transitional derogations of
Art. 116, and the implementing rules on farm saving (Commission Regulation (EC) No 1768/95).

## Assumptions

* Art. 10(1): "earlier than one year before" the date of application compares with the same day
  of the month `n` years before; from 29 February the date `n` years before is 28 February when
  that year is not a leap year (`yearsBefore`). A disposal on exactly that day does not destroy
  novelty. Dates are compared by `Date.key`, which orders valid dates as the calendar does.
* Art. 52(3): when a valid priority is claimed, the date of the earlier application replaces the
  date of application for novelty (`relevantDate`).
* Arts. 52 and 69: periods expressed in months are computed with Regulation (EEC, Euratom)
  No 1182/71 (`periodEnd`, extension to the next working day), the Regulation being a Council
  act; the Office's own rules on time limits (Commission Regulation (EC) No 874/2009) are not
  modelled, and the list of days on which the Office is closed is an input.
* Art. 14(3) third indent: for species to which Regulation (EEC) No 1765/92 applied, a small
  farmer is one who grows on an area no larger than needed to produce 92 tonnes of cereals at
  the reference yield of Art. 8(2) of that Regulation (an input, kg per hectare); for the other
  species the "comparable appropriate criteria" are a Boolean input. Which species fall under
  the 1765/92 scheme is also an input.
* Art. 14(2)(d): linseed is covered, fibre flax is not ("with the exclusion of flax");
  Italian rye-grass is covered only in Portugal.
* C-176/18: propagation before the grant, whether during provisional protection (ruled) or
  before publication of the application (our reading: there was no right to authorise), is not
  "unauthorised use" in the sense of Art. 13(3).
* Art. 95: an act counts if done on or after the day of publication and before the day of grant.
* Art. 19 with 2470/96 and 2021/1873: a woody ornamental that is a tree species gets 30 plus
  5 years. The national-right reduction is in full years, given as an input.
* Assessments the text leaves to the Office or the courts (distinctness, uniformity, stability,
  essential derivation, denomination impediments, reasonable opportunity to exercise the right)
  are Boolean inputs.
-/

namespace EuLaw.IP.PlantVariety

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Calendar helpers -/

/-- Helper for Art. 10(1): the same day `n` years earlier; if that month is shorter (29 February
    in a non-leap year), its last day. -/
def yearsBefore (d : Date) (n : Nat) : Date :=
  ⟨d.year - n, d.month, min d.day (daysInMonth (d.year - n) d.month)⟩

/-- Helper for Art. 10(1): going back more years never gives a later date. -/
theorem yearsBefore_key_mono (d : Date) {m n : Nat} (h : n ≤ m) :
    (yearsBefore d m).key ≤ (yearsBefore d n).key := by
  unfold yearsBefore Date.key
  dsimp only
  by_cases he : d.year - m = d.year - n
  · exact Nat.le_of_eq (by rw [he])
  · have h1 := Nat.le_trans (Nat.min_le_right d.day (daysInMonth (d.year - m) d.month))
      (daysInMonth_le (d.year - m) d.month)
    have h2 := Nat.min_le_right d.day (daysInMonth (d.year - n) d.month)
    generalize min d.day (daysInMonth (d.year - m) d.month) = a at *
    generalize min d.day (daysInMonth (d.year - n) d.month) = b at *
    omega

/-- Helper for Arts. 52 and 69: adding more months never gives an earlier date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    d.addMonths n ≤ d.addMonths m := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
  by_cases hnm : n = m
  · subst hnm; exact Nat.le_refl _
  · have hl := Date.addMonths_valid hd n
    obtain ⟨_, _, _, _, h5⟩ := hl
    have := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
      ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
    simp only [Date.addMonths, Date.key] at h5 ⊢
    have hi : d.year * 12 + (d.month - 1) + n < d.year * 12 + (d.month - 1) + m := by omega
    generalize d.year * 12 + (d.month - 1) + n = ia at *
    generalize d.year * 12 + (d.month - 1) + m = ib at *
    have := Nat.min_le_left d.day (daysInMonth (ia / 12) (ia % 12 + 1))
    omega

/-! ## Novelty (Art. 10) -/

/-- Art. 10(1)(a), (b): where variety constituents or harvested material were disposed of. -/
inductive Place where
  | community
  | outside
  deriving DecidableEq, Repr

/-- Art. 10(1)(a), (b): the grace period in years before the date of application: one year
    inside the Community, four years outside it, six years for trees and vines. -/
def graceYears (p : Place) (treeOrVine : Bool) : Nat :=
  match p with
  | .community => 1
  | .outside => if treeOrVine then 6 else 4

/-- Art. 10(1): a sale or other disposal of variety constituents or harvested material. -/
structure Disposal where
  /-- Date of the disposal. -/
  date : Date
  /-- Inside or outside the territory of the Community. -/
  place : Place
  /-- By or with the consent of the breeder within the meaning of Art. 11. -/
  byOrWithConsentOfBreeder : Bool := true
  /-- For purposes of exploitation of the variety. -/
  forExploitation : Bool := true
  /-- Art. 10(2), (3): not a disposal to others or not exploitation (official body, contract
      production, wholly owned group company, exhibition, Art. 15(b), (c) by-products). -/
  excluded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(1), (2), (3): the disposal is relevant to novelty. -/
def Disposal.counts (x : Disposal) : Bool :=
  x.byOrWithConsentOfBreeder && x.forExploitation && !x.excluded

/-- Art. 10(1): the disposal took place earlier than the grace period before the date of
    application `app`, and so destroys novelty. -/
def Disposal.destroysNovelty (treeOrVine : Bool) (app : Date) (x : Disposal) : Bool :=
  x.counts && decide (x.date.key < (yearsBefore app (graceYears x.place treeOrVine)).key)

/-- Art. 10(1): the variety is new at the date of application `app`. -/
def isNew (treeOrVine : Bool) (app : Date) (ds : List Disposal) : Bool :=
  ds.all fun x => !x.destroysNovelty treeOrVine app

/-- Art. 10(1)(a), (b): the grace periods are ordered: one year inside the Community, four
    years outside, six for trees and vines. -/
theorem graceYears_ordered :
    graceYears .community false < graceYears .outside false ∧
    graceYears .outside false < graceYears .outside true ∧
    graceYears .community true = graceYears .community false := by decide

/-- Art. 10(1)(a), (b): the period inside the Community is the shortest, whatever the plant. -/
theorem graceYears_community_le (p : Place) (tv : Bool) :
    graceYears .community tv ≤ graceYears p tv := by
  cases p <;> cases tv <;> decide

/-- Art. 10(1)(b): a disposal outside the Community that destroys the novelty of a tree or vine
    variety would also destroy the novelty of any other variety (six years is longer than four). -/
theorem destroys_outside_tree_imp_other (app : Date) (x : Disposal)
    (hp : x.place = .outside) (h : x.destroysNovelty true app = true) :
    x.destroysNovelty false app = true := by
  simp only [Disposal.destroysNovelty, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨h.1, ?_⟩
  have := yearsBefore_key_mono app (show graceYears x.place false ≤ graceYears x.place true by
    rw [hp]; decide)
  omega

/-- Art. 10(1): the same disposal destroys novelty sooner if made inside the Community. -/
theorem destroys_outside_imp_community (tv : Bool) (app : Date)
    (x : Disposal) (h : x.destroysNovelty tv app = true) :
    ({ x with place := .community } : Disposal).destroysNovelty tv app = true := by
  simp only [Disposal.destroysNovelty, Disposal.counts, Bool.and_eq_true,
    decide_eq_true_eq] at h ⊢
  refine ⟨h.1, ?_⟩
  have := yearsBefore_key_mono app (graceYears_community_le x.place tv)
  omega

/-! ## Priority (Art. 52) -/

/-- Art. 52(2), (4), (5): a claim to the priority of an earlier application for a property
    right for the variety, in a Member State, a UPOV member or another State. -/
structure PriorityClaim where
  /-- Filing date of the earlier application. -/
  earlierFiling : Date
  /-- Filed by the applicant or his predecessor in title (Art. 52(2)). -/
  byApplicantOrPredecessor : Bool := true
  /-- The earlier application still exists on the date of application (Art. 52(2)). -/
  earlierStillExists : Bool := true
  /-- Date on which certified copies of the earlier application reached the Office
      (Art. 52(5)), if they did. -/
  copiesFiled : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 52(2): the date of application must be within 12 months of the earlier filing
    (end of the period under Regulation 1182/71; `closed`: days the Office is closed). -/
def priorityPeriodEnd (closed : List Date) (earlier : Date) : Nat :=
  periodEnd closed earlier (.months 12)

/-- Art. 52(5): certified copies must be submitted within three months of the date of
    application. -/
def copiesPeriodEnd (closed : List Date) (application : Date) : Nat :=
  periodEnd closed application (.months 3)

/-- Art. 52(2), (5): the priority claim is valid for an application of date `application`. -/
def PriorityClaim.valid (closed : List Date) (application : Date) (c : PriorityClaim) : Bool :=
  decide (c.earlierFiling.toDays ≤ application.toDays) &&
  decide (application.toDays ≤ priorityPeriodEnd closed c.earlierFiling) &&
  c.byApplicantOrPredecessor && c.earlierStillExists &&
  (match c.copiesFiled with
   | some d => decide (d.toDays ≤ copiesPeriodEnd closed application)
   | none => false)

/-- Art. 52(3): the date that counts as the date of application for Arts. 7, 10 and 11. -/
def relevantDate (closed : List Date) (application : Date) : Option PriorityClaim → Date
  | some c => if c.valid closed application then c.earlierFiling else application
  | none => application

/-- Art. 52(3): priority can only move the relevant date back, never forward. -/
theorem relevantDate_le (closed : List Date) (application : Date) (c : Option PriorityClaim) :
    (relevantDate closed application c).toDays ≤ application.toDays := by
  cases c with
  | none => exact Nat.le_refl _
  | some c =>
    simp only [relevantDate]
    split
    · next h =>
      simp only [PriorityClaim.valid, Bool.and_eq_true, decide_eq_true_eq] at h
      exact h.1.1.1.1
    · exact Nat.le_refl _

/-! ## Variety denomination (Art. 63) -/

/-- Art. 63(3), (4): the findings on a proposed variety denomination. -/
structure DenominationFindings where
  /-- (a) Its use in the Community is precluded by a prior right of a third party. -/
  priorRight : Bool := false
  /-- (b) It may commonly cause difficulties of recognition or reproduction. -/
  hardToRecognise : Bool := false
  /-- (c) Identical or confusable with the denomination of another variety of the same or a
      closely related species, registered or marketed. -/
  confusableWithOtherVariety : Bool := false
  /-- (c) proviso: the other variety no longer exists and its name has no special significance. -/
  otherVarietyGoneWithoutSignificance : Bool := false
  /-- (d) Identical or confusable with designations commonly used in trade or kept free. -/
  commonDesignation : Bool := false
  /-- (e) Liable to give offence in a Member State or contrary to public policy. -/
  offensive : Bool := false
  /-- (f) Liable to mislead or cause confusion on characteristics, value or identity. -/
  misleading : Bool := false
  /-- Art. 63(4): the variety is registered and marketed in a Member State, a UPOV member or an
      equivalent State under a different denomination. -/
  differsFromRegisteredElsewhere : Bool := false
  /-- Art. 63(4) proviso: the denomination used there is itself subject to an Art. 63(3)
      impediment. -/
  registeredDenominationImpeded : Bool := false
  deriving DecidableEq, Repr

/-- Art. 63(3): an impediment under one of points (a) to (f). -/
def DenominationFindings.impediment3 (f : DenominationFindings) : Bool :=
  f.priorRight || f.hardToRecognise ||
  (f.confusableWithOtherVariety && !f.otherVarietyGoneWithoutSignificance) ||
  f.commonDesignation || f.offensive || f.misleading

/-- Art. 63(4): the other impediment, for varieties already registered elsewhere. -/
def DenominationFindings.impediment4 (f : DenominationFindings) : Bool :=
  f.differsFromRegisteredElsewhere && !f.registeredDenominationImpeded

/-- Art. 63(2): a denomination is suitable if there is no impediment under Art. 63(3) or (4). -/
def DenominationFindings.suitable (f : DenominationFindings) : Bool :=
  !f.impediment3 && !f.impediment4

/-! ## Protectable varieties (Arts. 6 to 10) -/

/-- Arts. 6 to 10 and 63: the facts relevant to the grant of a Community plant variety right. -/
structure Candidate where
  /-- A variety of tree or vine species (Art. 10(1)(b), Art. 19(1)). -/
  treeOrVine : Bool := false
  /-- Art. 7: clearly distinguishable from varieties of common knowledge. -/
  distinct : Bool
  /-- Art. 8: sufficiently uniform. -/
  uniform : Bool
  /-- Art. 9: stable after repeated propagation. -/
  stable : Bool
  /-- Art. 10: the disposals of variety constituents or harvested material. -/
  disposals : List Disposal := []
  /-- Art. 63: the findings on the proposed denomination. -/
  denomination : DenominationFindings := {}
  deriving Repr

/-- Art. 6: the variety is distinct, uniform, stable and new at the relevant date `app`
    (Art. 51, or the priority date under Art. 52(3)), and designated by a suitable
    denomination (Art. 63). -/
def Candidate.protectable (app : Date) (c : Candidate) : Bool :=
  c.distinct && c.uniform && c.stable && isNew c.treeOrVine app c.disposals &&
  c.denomination.suitable

/-- Art. 6: each condition is necessary; in particular a variety that is not new is never
    protectable. -/
theorem protectable_imp_new (app : Date) (c : Candidate) (h : c.protectable app = true) :
    isNew c.treeOrVine app c.disposals = true := by
  simp only [Candidate.protectable, Bool.and_eq_true] at h
  exact h.1.2

/-! ## Entitlement (Arts. 11 and 12) -/

/-- Art. 11(1), (2): what a person did for the variety. -/
inductive Contribution where
  | bred
  | discovered
  | developed
  | discoveredAndDeveloped
  deriving DecidableEq, Repr

/-- Art. 11: a person who contributed to the variety. -/
structure Contributor where
  /-- The person. -/
  person : Nat
  /-- The contribution. -/
  contribution : Contribution
  /-- Who holds the entitlement derived from this contribution: the person, a successor in
      title (Art. 11(1)) or, for an employee, whom national law designates (Art. 11(4)). -/
  entitlementHolder : Nat := person
  deriving DecidableEq, Repr

/-- Art. 11(1), (2): the contributors together bred the variety, or discovered and developed it
    (one may discover and another develop). -/
def hasBreeder (cs : List Contributor) : Bool :=
  cs.any (fun c => c.contribution == .bred || c.contribution == .discoveredAndDeveloped) ||
  (cs.any (·.contribution == .discovered) && cs.any (·.contribution == .developed))

/-- Arts. 11(1) to (4): the persons jointly entitled to the right: the holders of each
    contributor's entitlement, plus those admitted by written declaration (Art. 11(3)). -/
def entitledPersons (cs : List Contributor) (agreedByWritten : List Nat) : List Nat :=
  if hasBreeder cs then (cs.map (·.entitlementHolder) ++ agreedByWritten).eraseDups else []

/-- Art. 11(1), (2): someone who only discovered the variety, without anyone developing it, is
    not a breeder. -/
theorem discoverer_alone_not_entitled (p : Nat) (agreed : List Nat) :
    entitledPersons [⟨p, .discovered, p⟩] agreed = [] := by
  simp [entitledPersons, hasBreeder]

/-- Art. 12: who may file an application. -/
inductive ApplicantKind where
  | naturalPerson
  | legalPerson
  | bodyRankingAsLegalPerson
  | other
  deriving DecidableEq, Repr

/-- Art. 12: any natural or legal person, or body ranking as a legal person under its law, may
    file an application, alone or jointly. -/
def mayApply : ApplicantKind → Bool
  | .other => false
  | _ => true

/-! ## Rights of the holder (Art. 13) -/

/-- Art. 13(2)(a) to (g): the acts requiring the holder's authorisation. -/
inductive Act where
  | production
  | conditioning
  | offeringForSale
  | selling
  | exporting
  | importing
  | stocking
  deriving DecidableEq, Repr

/-- Art. 13(2): the list of acts. -/
def Act.all : List Act :=
  [.production, .conditioning, .offeringForSale, .selling, .exporting, .importing, .stocking]

/-- Art. 13(2) to (4): the material concerned. -/
inductive Material where
  /-- Variety constituents (Art. 5(3)). -/
  | constituents
  /-- Harvested material (Art. 13(3)). -/
  | harvested (unauthorisedUse holderHadReasonableOpportunity : Bool)
  /-- Products obtained directly from material (Art. 13(4)), where the implementing rules so
      provide. -/
  | directProduct (providedByImplementingRules unauthorisedUse
      holderHadReasonableOpportunity : Bool)
  deriving DecidableEq, Repr

/-- Art. 13(2) to (4): the right reaches the material: always for variety constituents; for
    harvested material and direct products only if obtained through unauthorised use and the
    holder had no reasonable opportunity to exercise his right on the constituents. -/
def Material.reached : Material → Bool
  | .constituents => true
  | .harvested u o => u && !o
  | .directProduct r u o => r && u && !o

/-- Art. 13(6): the findings on essential derivation. -/
structure DerivationFindings where
  /-- (a) Predominantly derived from the initial variety, or from a variety predominantly
      derived from it. -/
  predominantlyDerived : Bool
  /-- (b) Distinct from the initial variety under Art. 7. -/
  distinct : Bool
  /-- (c) Conforms essentially to the initial variety, apart from the derivation. -/
  conformsEssentially : Bool
  deriving DecidableEq, Repr

/-- Art. 13(6): the variety is essentially derived from the initial variety. -/
def DerivationFindings.essentiallyDerived (f : DerivationFindings) : Bool :=
  f.predominantlyDerived && f.distinct && f.conformsEssentially

/-- Art. 13(1), (5): how the variety concerned relates to the protected variety. -/
inductive Relation where
  /-- The protected variety itself. -/
  | same
  /-- Art. 13(5)(a): a variety essentially derived from the protected one; the flag says
      whether the protected variety is itself essentially derived. -/
  | essentiallyDerived (protectedIsItselfEDV : Bool)
  /-- Art. 13(5)(b): not distinct from the protected variety under Art. 7. -/
  | notDistinct
  /-- Art. 13(5)(c): its production requires repeated use of the protected variety. -/
  | repeatedUse
  /-- Any other variety. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 13(1), (5): the right extends to the variety. -/
def Relation.covered : Relation → Bool
  | .same => true
  | .essentiallyDerived e => !e
  | .notDistinct => true
  | .repeatedUse => true
  | .unrelated => false

/-- Art. 13(2) to (5): the act requires the holder's authorisation (before the limitations of
    Arts. 14 to 16). Every act of Art. 13(2) is treated alike. -/
def requiresAuthorisation (r : Relation) (m : Material) (_a : Act) : Bool :=
  r.covered && m.reached

/-- Art. 13(5)(a): no cascade: the right in an essentially derived variety does not extend to
    varieties essentially derived from it. -/
theorem no_edv_cascade (m : Material) (a : Act) :
    requiresAuthorisation (.essentiallyDerived true) m a = false := by
  simp [requiresAuthorisation, Relation.covered]

/-! ## Agricultural exemption (Art. 14) -/

/-- Art. 14(2): agricultural plant species; `fibreFlax` and `other` are not listed. -/
inductive Species where
  | chickpeaMilkvetch | yellowLupin | lucerne | fieldPea | berseem | persianClover
  | fieldBean | commonVetch | italianRyeGrass
  | oats | barley | rice | canaryGrass | rye | triticale | wheat | durumWheat | spelt
  | potato
  | swedeRape | turnipRape | linseed
  | fibreFlax
  | other
  deriving DecidableEq, Repr

/-- Art. 14(2)(a) to (d): the species for which the derogation applies; Italian rye-grass only in
    Portugal; linseed with the exclusion of flax. -/
def Species.listed (s : Species) (inPortugal : Bool) : Bool :=
  match s with
  | .italianRyeGrass => inPortugal
  | .fibreFlax | .other => false
  | _ => true

/-- Art. 14(1), (2): a farmer's use of the product of the harvest for propagation. -/
structure FarmSaving where
  /-- The species of the variety. -/
  species : Species
  /-- The holding is in Portugal (Art. 14(2)(a), Lolium multiflorum). -/
  inPortugal : Bool := false
  /-- A hybrid or synthetic variety (excluded by Art. 14(1)). -/
  hybridOrSynthetic : Bool := false
  /-- Harvest obtained by planting on the farmer's own holding, used for propagating in the
      field on the same holding (Art. 14(1)). -/
  ownHolding : Bool := true
  deriving DecidableEq, Repr

/-- Art. 14(1), (2): the derogation is available. -/
def FarmSaving.available (f : FarmSaving) : Bool :=
  f.species.listed f.inPortugal && !f.hybridOrSynthetic && f.ownHolding

/-- Art. 14(3) third indent, first sub-indent: for species to which Regulation 1765/92 applies,
    the area (in hundredths of a hectare) does not exceed the area needed to produce 92 tonnes of
    cereals at the reference yield (kg per hectare). -/
def smallFarmerArable (areaCentiHa yieldKgPerHa : Nat) : Bool :=
  areaCentiHa * yieldKgPerHa ≤ 92000 * 100

/-- Art. 14(3) third indent: small farmer, by area for species under the arable-crops scheme of
    Regulation 1765/92, else by comparable appropriate criteria (input). -/
def smallFarmer (underArableScheme : Bool) (areaCentiHa yieldKgPerHa : Nat)
    (comparableCriteria : Bool) : Bool :=
  if underArableScheme then smallFarmerArable areaCentiHa yieldKgPerHa else comparableCriteria

/-- Art. 14(3): outcome of farm saving. -/
inductive FarmSavingOutcome where
  /-- The derogation does not apply: the holder's authorisation is needed (Art. 13(2)). -/
  | notAvailable
  /-- Small farmer: no remuneration (Art. 14(3) third indent). -/
  | freeOfRemuneration
  /-- Other farmers: equitable remuneration, sensibly lower than the licence fee (Art. 14(3)
      fourth indent). -/
  | equitableRemuneration
  deriving DecidableEq, Repr

/-- Art. 14(1) to (3): the outcome for a farmer. -/
def farmSavingOutcome (f : FarmSaving) (small : Bool) : FarmSavingOutcome :=
  if !f.available then .notAvailable
  else if small then .freeOfRemuneration
  else .equitableRemuneration

/-- Art. 14(2): farm saving is possible only for the listed species. -/
theorem farmSaving_only_listed (f : FarmSaving) (small : Bool)
    (h : farmSavingOutcome f small ≠ .notAvailable) : f.species.listed f.inPortugal = true := by
  unfold farmSavingOutcome at h
  unfold FarmSaving.available at h
  cases hl : f.species.listed f.inPortugal
  · simp [hl] at h
  · rfl

/-- Art. 14(1): never for hybrid or synthetic varieties. -/
theorem farmSaving_not_hybrid (f : FarmSaving) (small : Bool) (h : f.hybridOrSynthetic = true) :
    farmSavingOutcome f small = .notAvailable := by
  simp [farmSavingOutcome, FarmSaving.available, h]

/-- C-305/00 Schulin, para. 72 (operative part): the holder may require information from a
    farmer under Art. 14(3) sixth indent only where there is an indication that the farmer has
    used or will use farm-saved seed of a protected non-hybrid variety of a listed species. -/
def mayRequireInformation (f : FarmSaving) (indicationOfUse : Bool) : Bool :=
  indicationOfUse && f.available

/-- C-305/00 Schulin: no indication, no information duty. -/
theorem no_information_without_indication (f : FarmSaving) :
    mayRequireInformation f false = false := rfl

/-! ## Limitations and exhaustion (Arts. 15 and 16) -/

/-- Art. 15: the purpose or context of the act. -/
inductive Purpose where
  /-- (a) Privately and for non-commercial purposes. -/
  | privateNonCommercial
  /-- (b) Experimental purposes. -/
  | experimental
  /-- (c) Breeding, or discovering and developing other varieties. -/
  | breeding
  /-- (d) Acts of Art. 13(2) to (4) on such other varieties; the flag says whether the other
      variety is protected by a property right without a comparable provision. -/
  | otherVarietyExploitation (protectedWithoutComparableProvision : Bool)
  /-- (e) Acts whose prohibition would violate Arts. 13(8), 14 or 29 (e.g. a compulsory
      licence). -/
  | protectedByArt13_8_14_29
  /-- Ordinary commercial exploitation. -/
  | commercial
  deriving DecidableEq, Repr

/-- Art. 15: the right does not extend to the act. For (d), the limitation yields where
    Art. 13(5) applies to the other variety (`r` is its relation to the protected variety). -/
def Purpose.limited (r : Relation) : Purpose → Bool
  | .privateNonCommercial | .experimental | .breeding | .protectedByArt13_8_14_29 => true
  | .otherVarietyExploitation p => !r.covered && !p
  | .commercial => false

/-- Art. 16: material disposed of to others by the holder or with his consent. -/
structure Disposed where
  /-- Disposed of in the Community by the holder or with his consent. -/
  byHolderInCommunity : Bool
  /-- (a) The act involves further propagation. -/
  furtherPropagation : Bool := false
  /-- (a) Such propagation was intended when the material was disposed of. -/
  propagationIntended : Bool := false
  /-- (b) Export of variety constituents to a third country not protecting the genus. -/
  exportToNonProtectingCountry : Bool := false
  /-- (b) The exported material is for final consumption. -/
  forFinalConsumption : Bool := false
  deriving DecidableEq, Repr

/-- Art. 16: the right is exhausted for the act, unless (a) unintended further propagation or
    (b) export of constituents to a non-protecting third country other than for consumption. -/
def Disposed.exhausted (d : Disposed) : Bool :=
  d.byHolderInCommunity &&
  !(d.furtherPropagation && !d.propagationIntended) &&
  !(d.exportToNonProtectingCountry && !d.forFinalConsumption)

/-- Art. 16(a): exhaustion never covers unintended further propagation. -/
theorem not_exhausted_propagation (d : Disposed) (h1 : d.furtherPropagation = true)
    (h2 : d.propagationIntended = false) : d.exhausted = false := by
  simp [Disposed.exhausted, h1, h2]

/-! ## Infringement (Art. 94(1)(a)) and C-176/18 -/

/-- Art. 94(1)(a): a use of material of a variety. -/
structure Use where
  /-- Relation of the variety used to the protected variety (Art. 13(5)). -/
  relation : Relation
  /-- The material (Art. 13(2) to (4)). -/
  material : Material
  /-- The act (Art. 13(2)). -/
  act : Act
  /-- Authorised by the holder (Art. 13(2)). -/
  authorised : Bool := false
  /-- Purpose (Art. 15). -/
  purpose : Purpose := .commercial
  /-- Exhaustion facts (Art. 16), if the material was disposed of. -/
  disposed : Option Disposed := none
  /-- Covered by the agricultural exemption with any remuneration due paid (Art. 14). -/
  farmSaved : Bool := false
  deriving DecidableEq, Repr

/-- Art. 94(1)(a) with Arts. 13 to 16: the use infringes the Community plant variety right. -/
def Use.infringes (u : Use) : Bool :=
  requiresAuthorisation u.relation u.material u.act && !u.authorised &&
  !u.purpose.limited u.relation &&
  !(u.disposed.map Disposed.exhausted).getD false && !u.farmSaved

/-- Art. 15(c): breeding with the protected variety never infringes. -/
theorem breeding_never_infringes (u : Use) (h : u.purpose = .breeding) : u.infringes = false := by
  simp [Use.infringes, h, Purpose.limited]

/-- C-176/18, para. 51 and operative part: when the nursery propagated and sold the plants. -/
inductive NurseryTiming where
  /-- Before publication of the application (our reading: no right to authorise). -/
  | beforePublication
  /-- Between publication of the application and grant (Art. 95). -/
  | provisionalProtection
  /-- After grant, without the holder's authorisation. -/
  | afterGrantUnauthorised
  /-- After grant, with authorisation. -/
  | afterGrantAuthorised
  deriving DecidableEq, Repr

/-- C-176/18, operative part 2: only propagation after grant without authorisation is
    "unauthorised use of variety constituents" in the sense of Art. 13(3). -/
def NurseryTiming.unauthorisedUse : NurseryTiming → Bool
  | .afterGrantUnauthorised => true
  | _ => false

/-- C-176/18, operative part 1: the farmer's planting and harvesting of fruit (not propagating
    material) requires authorisation only where Art. 13(3) is met: unauthorised use of the
    constituents and no reasonable opportunity for the holder to act against the nursery. -/
def fruitHarvestRequiresAuthorisation (t : NurseryTiming) (opportunityAgainstNursery : Bool) :
    Bool :=
  requiresAuthorisation .same (.harvested t.unauthorisedUse opportunityAgainstNursery) .production

/-- C-176/18, operative part 2: plants propagated during provisional protection give fruit
    outside the right. -/
theorem fruit_provisional_free (o : Bool) :
    fruitHarvestRequiresAuthorisation .provisionalProtection o = false := rfl

/-- Art. 95: an act done between publication of the application and grant gives a claim to
    reasonable compensation (from the day of publication, before the day of grant). -/
def provisionalCompensation (publication grant act : Date) : Bool :=
  decide (publication.toDays ≤ act.toDays) && decide (act.toDays < grant.toDays)

/-- Art. 96: day on which claims under Arts. 94 and 95 become time-barred: three years from the
    later of grant and the holder's knowledge of the act and the liable person; without such
    knowledge, 30 years from the termination of the act. -/
def prescriptionEnd (closed : List Date) (grant actEnd : Date) (knowledge : Option Date) : Nat :=
  match knowledge with
  | some k => periodEnd closed (if grant.toDays ≤ k.toDays then k else grant) (.years 3)
  | none => periodEnd closed actEnd (.years 30)

/-! ## Duration (Art. 19) -/

/-- Art. 19(1), Regulation 2470/96 (under Art. 19(2)) and Regulation 2021/1873: the groups
    for which the term has been extended. -/
inductive ExtendedGroup where
  | none
  /-- Regulation 2470/96: potatoes. -/
  | potato
  /-- Regulation 2021/1873: Asparagus officinalis L. -/
  | asparagus
  /-- Regulation 2021/1873: flower bulbs. -/
  | flowerBulbs
  /-- Regulation 2021/1873: woody small fruits. -/
  | woodySmallFruits
  /-- Regulation 2021/1873: woody ornamentals. -/
  | woodyOrnamentals
  deriving DecidableEq, Repr

/-- Art. 19(1): 25 calendar years, 30 for varieties of vine and tree species. -/
def baseYears (vineOrTree : Bool) : Nat := if vineOrTree then 30 else 25

/-- Art. 19(1) with Art. 1 of 2470/96 and Arts. 1 and 2 of 2021/1873: five more years, reduced
    by the full years during which a national right was effective before the grant. -/
def extensionYears (g : ExtendedGroup) (nationalYears : Nat) : Nat :=
  match g with
  | .none => 0
  | _ => 5 - nationalYears

/-- Art. 19(1), (2): the last calendar year of protection for a right granted in `grantYear`. -/
def termEndYear (grantYear : Nat) (vineOrTree : Bool) (g : ExtendedGroup)
    (nationalYears : Nat := 0) : Nat :=
  grantYear + baseYears vineOrTree + extensionYears g nationalYears

/-- Art. 19(1): the right runs until the end of (31 December of) the last calendar year. -/
def termEnd (grantYear : Nat) (vineOrTree : Bool) (g : ExtendedGroup)
    (nationalYears : Nat := 0) : Date :=
  ⟨termEndYear grantYear vineOrTree g nationalYears, 12, 31⟩

/-- Art. 19(2): an extension is at most five years. -/
theorem extensionYears_le_five (g : ExtendedGroup) (n : Nat) : extensionYears g n ≤ 5 := by
  cases g <;> simp [extensionYears] <;> omega

/-- Art. 19(1): the term never ends before the end of the 25th calendar year following the
    year of grant. -/
theorem termEnd_ge_25 (y : Nat) (vt : Bool) (g : ExtendedGroup) (n : Nat) :
    (⟨y + 25, 12, 31⟩ : Date).key ≤ (termEnd y vt g n).key := by
  simp only [termEnd, termEndYear, baseYears, Date.key]
  cases vt <;> simp <;> omega

/-- Art. 19(1): for vine and tree species, never before the end of the 30th calendar year. -/
theorem termEnd_ge_30_tree (y : Nat) (g : ExtendedGroup) (n : Nat) :
    (⟨y + 30, 12, 31⟩ : Date).key ≤ (termEnd y true g n).key := by
  simp only [termEnd, termEndYear, baseYears, Date.key]
  simp
  omega

/-- Art. 19(1), (2): the term never exceeds 35 calendar years after the year of grant. -/
theorem termEndYear_le_35 (y : Nat) (vt : Bool) (g : ExtendedGroup) (n : Nat) :
    termEndYear y vt g n ≤ y + 35 := by
  have := extensionYears_le_five g n
  unfold termEndYear baseYears
  cases vt <;> simp <;> omega

/-- Art. 19(1): without an extension, the term is exactly 25 (or 30) years after the year of
    grant, ending on 31 December. -/
theorem termEnd_none (y : Nat) (vt : Bool) :
    termEnd y vt .none = ⟨y + baseYears vt, 12, 31⟩ := by
  simp [termEnd, termEndYear, extensionYears]

/-- Art. 19(3): a surrender takes effect from the day following receipt of the declaration by
    the Office (day number of the first day without protection). -/
def surrenderEffective (receipt : Date) : Nat := receipt.toDays + 1

/-! ## Nullity and cancellation (Arts. 20 and 21) -/

/-- Art. 20(1): grounds of nullity. -/
inductive NullityGround where
  /-- (a) Arts. 7 or 10 (distinctness or novelty) were not complied with. -/
  | notDistinctOrNotNew
  /-- (b) Arts. 8 or 9 not complied with at grant, the grant being essentially based on the
      applicant's information and documents. -/
  | notUniformOrStableOnApplicantData
  /-- (c) Granted to a non-entitled person; the flag says whether it was transferred to the
      entitled person. -/
  | notEntitled (transferred : Bool)
  deriving DecidableEq, Repr

/-- Art. 20(1): the Office shall declare the right null and void. -/
def NullityGround.declared : NullityGround → Bool
  | .notEntitled t => !t
  | _ => true

/-- Art. 21: grounds of cancellation. -/
inductive CancellationGround where
  /-- Art. 21(1): Arts. 8 or 9 no longer complied with (mandatory). -/
  | noLongerUniformOrStable
  /-- Art. 21(2)(a): obligation under Art. 64(3) not fulfilled. -/
  | technicalVerificationDuty
  /-- Art. 21(2)(b): no suitable new denomination proposed (Art. 66). -/
  | noNewDenomination
  /-- Art. 21(2)(c): fees not paid. -/
  | feesUnpaid
  /-- Art. 21(2)(d): the holder no longer satisfies Arts. 12 and 82. -/
  | holderConditions
  deriving DecidableEq, Repr

/-- Art. 21(1), (2): the Office shall cancel (Art. 21(1)) or may cancel after a request and the
    expiry of the time limit it specified (Art. 21(2)). -/
def CancellationGround.mayCancel (g : CancellationGround) (requestedAndTimeLimitExpired : Bool) :
    Bool :=
  match g with
  | .noLongerUniformOrStable => true
  | _ => requestedAndTimeLimitExpired

/-- Arts. 19 to 21: how a right came to an end, if it did. -/
inductive Termination where
  /-- Art. 20(2): nullity: no effects from the outset. -/
  | nullity
  /-- Art. 21: cancellation, effective from the given day (in futurum, or from an earlier point
      under Art. 21(1)). -/
  | cancellation (effectiveFrom : Date)
  /-- Art. 19(3): surrender, the declaration being received on the given day. -/
  | surrender (receipt : Date)
  deriving DecidableEq, Repr

/-- Arts. 19 to 21: the right is in force on `day`, given the grant date and the term
    (Art. 19(1), (2)). -/
def inForce (grant : Date) (vineOrTree : Bool) (g : ExtendedGroup) (nationalYears : Nat)
    (t : Option Termination) (day : Date) : Bool :=
  decide (grant.toDays ≤ day.toDays) &&
  decide (day.key ≤ (termEnd grant.year vineOrTree g nationalYears).key) &&
  match t with
  | none => true
  | some .nullity => false
  | some (.cancellation f) => decide (day.toDays < f.toDays)
  | some (.surrender r) => decide (day.toDays < surrenderEffective r)

/-- Art. 20(2): a right declared null and void never had effect. -/
theorem nullity_never_inForce (grant : Date) (vt : Bool) (g : ExtendedGroup) (n : Nat)
    (day : Date) : inForce grant vt g n (some .nullity) day = false := by
  simp [inForce]

/-- Art. 19(3): the right is still in force on the day the surrender is received. -/
theorem surrender_receipt_day (grant : Date) (vt : Bool) (g : ExtendedGroup) (n : Nat)
    (r : Date) : inForce grant vt g n (some (.surrender r)) r = inForce grant vt g n none r := by
  simp [inForce, surrenderEffective]

/-! ## Appeals (Arts. 67 and 69) -/

/-- Art. 67(1), (3): the provisions under which the Office took the decision. -/
inductive DecisionBasis where
  | nullity        -- Art. 20
  | cancellation   -- Art. 21
  | compulsoryLicence  -- Art. 29
  | objections     -- Art. 59
  | refusal        -- Art. 61
  | grant          -- Art. 62
  | denomination   -- Art. 63
  | amendedDenomination  -- Art. 66
  | fees           -- Art. 83
  | costs          -- Art. 85
  | register       -- Art. 87
  | publicInspection  -- Art. 88
  | art100_2       -- Art. 100(2)
  | other
  deriving DecidableEq, Repr

/-- Art. 67(1), (3): an appeal lies from the decision (for Arts. 29 and 100(2), unless a direct
    action is brought under Art. 74). -/
def DecisionBasis.appealable (b : DecisionBasis) (directAction : Bool) : Bool :=
  match b with
  | .other => false
  | .compulsoryLicence | .art100_2 => !directAction
  | _ => true

/-- Art. 67(2), (3): the appeal has suspensory effect, except under Art. 67(3) or where the
    Office orders otherwise. -/
def DecisionBasis.suspensive (b : DecisionBasis) (officeOrderedNoSuspension : Bool) : Bool :=
  match b with
  | .other | .compulsoryLicence | .art100_2 => false
  | _ => !officeOrderedNoSuspension

/-- Art. 69: notice of appeal within two months of service (or publication) of the decision. -/
def appealNoticeEnd (closed : List Date) (service : Date) : Nat :=
  periodEnd closed service (.months 2)

/-- Art. 69: statement of grounds within four months of service (or publication). -/
def appealGroundsEnd (closed : List Date) (service : Date) : Nat :=
  periodEnd closed service (.months 4)

/-- Art. 69: the time limit for the grounds never ends before that for the notice. -/
theorem appealNotice_le_grounds (closed : List Date) {s : Date} (hs : s.Valid) :
    appealNoticeEnd closed s ≤ appealGroundsEnd closed s := by
  unfold appealNoticeEnd appealGroundsEnd periodEnd
  have h := nextWorkingDay_mono closed
    (show Period.lastDay s (.months 2) ≤ Period.lastDay s (.months 4) from
      addMonths_le_of_le hs (by decide))
  simp only [Period.twoDaysOrMore]
  simp only [show (2 ≥ 1) = True from by simp, show (4 ≥ 1) = True from by simp, ite_true,
    decide_true]
  omega

/-! ## Non-vacuity -/

/-- Arts. 6 and 10: a witness that the protectability test can succeed: a variety sold in the
    Community eleven months before the date of application is still new. -/
theorem protectable_witness :
    Candidate.protectable ⟨2026, 12, 1⟩
      { distinct := true, uniform := true, stable := true,
        disposals := [{ date := ⟨2026, 1, 15⟩, place := .community }] } = true := by
  decide

/-- Art. 10(1)(a): counterexample: a sale in the Community 13 months before the date of
    application destroys novelty, although a sale outside the Community on the same day would
    not. -/
theorem novelty_counterexample :
    isNew false ⟨2026, 12, 1⟩ [{ date := ⟨2025, 11, 1⟩, place := .community }] = false ∧
    isNew false ⟨2026, 12, 1⟩ [{ date := ⟨2025, 11, 1⟩, place := .outside }] = true := by
  decide

end EuLaw.IP.PlantVariety
