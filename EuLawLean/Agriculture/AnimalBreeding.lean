import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Agriculture.AnimalHealth

/-!
# Animal Breeding Regulation (EU) 2016/1012

Regulation (EU) 2016/1012 of the European Parliament and of the Council of 8 June 2016 on
zootechnical and genealogical conditions for the breeding, trade in and entry into the Union of
purebred breeding animals, hybrid breeding pigs and the germinal products thereof (OJ L 171,
29.6.2016, p. 66), ELI <http://data.europa.eu/eli/reg/2016/1012/oj>, version 32016R1012 (the
text as adopted), retrieved from CELLAR in December 2026. CELLAR records no amending act and no
corrigendum, so the original text is the text in force. Pending proposals were not checked
against their text; none is modelled.

Time limits in days and months are computed with Regulation (EEC, Euratom) No 1182/71
(`EuLaw.Time.Reg1182_71.periodEnd`); entry into force uses
`EuLaw.Institutions.OfficialJournal.entryIntoForce`. Reliabilities are in basis points
(0,5 = 5 000).

## Checked figures and rules
* Art. 1(2) and (3): scope: breeding animals and germinal products intended for entry as
  purebred breeding animals in a breeding book or registration as hybrid breeding pigs; not
  animals for technical or scientific experiments under official supervision.
* Art. 2(1): "animal" is a domestic animal of the bovine species (Bos taurus, Bos indicus and
  Bubalus bubalis), porcine (Sus scrofa), ovine (Ovis aries), caprine (Capra hircus) or equine
  species (Equus caballus and Equus asinus). Bison bison is not listed.
  Art. 2(9): a purebred breeding animal is entered or registered and eligible for entry in the
  main section of a breeding book. Art. 2(12) and (13): main section and supplementary
  sections.
* Art. 4(1): breeders' associations, breeding organisations and public bodies may apply for
  recognition as a breed society; for hybrid pigs, also private undertakings in a closed
  production system, as a breeding operation. Art. 4(2): in writing. Art. 4(3)(a) to (d): head
  office in the Member State, Part 1 of Annex I, draft programmes (Parts 2 and, for equines, 3
  of Annex I), and an application for approval of at least one programme. Art. 4 sets no time
  limit for the decision.
* Art. 5(1): reasoned explanation of an intended refusal; reconsideration may be requested
  within 60 days from receipt, or earlier under national rules. Art. 5(2): confirmed refusal
  with reasons within 90 days from receipt of the request, or earlier under national rules.
* Art. 6(1): a modified programme may be submitted within 6 months after a refusal of approval.
  Art. 6(2): recognition is withdrawn if none is submitted and no other programme is approved.
* Art. 7(4): suspension or withdrawal shown in the list; removal after 24 months.
* Art. 8(3): approval where the programme has one or more of the aims listed (purebred:
  improvement, preservation, creation of a new breed, reconstruction; hybrid pigs:
  improvement and creation), describes the selection and breeding objectives in detail and
  meets Part 2 (equines also Part 3) of Annex I. Art. 8(5): territory adjustment after at least
  24 months without participating breeders.
* Art. 9(3): significant changes are deemed approved unless the authority indicates otherwise
  within 90 days from notification.
* Art. 10(1): an authority may refuse a programme of a breed society that would compromise an
  approved programme of another breed society for the same breed as regards (a) essential traits
  or main objectives, (b) preservation or genetic diversity, or (c) for a preservation programme
  on an endangered breed or a rare autochthonous breed, its effective implementation.
* Art. 12(2)(a): notice to the other Member State at least 90 days before commencement;
  Art. 12(2)(b): copy of the programme on request at least 60 days before; Art. 12(3): refusal
  within 90 days from receipt where an approved programme on the same breed already runs there
  and the new one would compromise it; Art. 12(5): silence for 90 days is approval;
  Art. 12(11): withdrawal after at least 12 months without participating breeder.
* Art. 13(1): right to participate (holding in the territory, breed covered).
* Art. 15 and 17: supplementary sections only where specified in the programme, for animals of
  the same species not eligible for the main section.
* Art. 16(2): where the programme adds entry conditions, at least one class for animals meeting
  only Chapter I of Part 1 of Annex II and Art. 21.
* Art. 18(1) and Annex II, Part 1, Chapter I, point 1: entry in the main section; (a)(i) for
  bovine, porcine, ovine and caprine animals, parents and grandparents entered in the main
  section of a breeding book of the same breed; (a)(ii) for equines, parents only; (b) pedigree
  established; (c) identification under Union animal health law; (d) and (e) zootechnical
  certificate where the animal or the germinal product was traded or entered the Union.
  Art. 18(2): entry may not be refused because the animal is already entered in the main
  section of another breeding book of the same breed.
* Annex II, Part 1, Chapter I, point 2: equine derogation for cross-breeding (animal entered in
  the main section of a different breed set out in the programme) and lineage breeding (stallion
  line or mare family of a different breed set out in the programme).
* Art. 20(1) and Annex II, Part 1, Chapter II: recording in a supplementary section
  (identification, conformity to the breed characteristics, minimum performance).
* Art. 20(2) and Annex II, Part 1, Chapter III, point 1(a): a female of the bovine, porcine,
  ovine or caprine species whose mother and maternal grandmother are recorded in a supplementary
  section, and whose father and two grandfathers are entered in the main section, of the same
  breed, is upgraded; her first generation offspring by a main-section male is purebred.
  Point 1(b): for equines, the programme's conditions. Point 2: for endangered breeds of those
  four species or 'hardy' sheep breeds, a Member State may authorise entry of an animal whose
  parents and grandparents are entered or recorded in the main or supplementary sections.
* Art. 21(1): acceptance for breeding: natural service, any purebred animal; artificial
  insemination: bovine semen after genetic evaluation, porcine, ovine and caprine semen after
  performance testing or genetic evaluation, equine semen after testing only where the programme
  requires it; (g) semen of untested males for testing within quantity limits. Art. 21(7): for
  preservation programmes, testing only where the programme requires it.
* Annex II, Part 2 (Art. 23(1)): a hybrid breeding pig descends from parents and grandparents
  entered in breeding books or registered in breeding registers, is identified, has an
  established parentage and, where required, a zootechnical certificate.
* Art. 25: performance testing and genetic evaluation follow Annex III (bovine, porcine, ovine,
  caprine purebred animals and hybrid pigs) or the approved programme (equines).
* Annex III, Part 3, points 7 and 8: minimum reliability of breeding values of bulls whose semen
  is used for artificial insemination: 0,5 for the main milk traits (dairy and dual-purpose
  breeds), 0,3 for the main meat traits (beef and dual-purpose breeds); not for unproven bulls
  under Art. 21(1)(g) or preservation programmes.
* Art. 30(1), (2): who issues zootechnical certificates; Art. 30(4), (5): when animals and
  germinal products must be accompanied by one; Art. 30(7), (8): test results and genetic
  defects to be indicated (for hybrid pigs only where the programme requires).
* Art. 69: entry into force on the twentieth day following publication (19 July 2016);
  application from 1 November 2018; Art. 65 from 19 July 2016.

## Case law
* C-286/23 (29 July 2024), point 1 of the operative part: Art. 4(3)(b) does not preclude
  recognising an applicant that relies on participation undertakings signed by breeders already
  registered in a programme of another recognised breed society. Point 2: Art. 10 allows the
  approval of a second programme for the same breed, territory and objective, drawing animals
  from the existing breeding population, and gives the authority only an option to refuse where
  approval could compromise one of the elements of Art. 10(1)(a) to (c).

## Assumptions
* Art. 4(3): the listed requirements are treated as necessary and sufficient for recognition.
* Art. 8(3): "one or more of the following aims" is read as: at least one aim, and every aim
  stated is among those listed for the population.
* Art. 10(1)(c): "that breeding programme" is read as the programme already approved, whose
  implementation would be compromised.
* Art. 12(3): a refusal after the 90 days, or without both grounds, is treated as no valid
  refusal, so that Art. 12(5) approval applies. "At least 90 (60) days before" is counted on
  calendar days without Regulation 1182/71 extensions, since those govern periods running
  forward from an event.
* Annex II: conditions (b) to (e) of Chapter I, point 1, are applied to every route into the
  main section, including the derogations and the upgrading routes of Chapter III.
* Art. 21(7) is applied to points (b), (c) and (e) only, as the text says; the equine rules of
  points (d) and (f) already depend on the programme.
* Qualitative requirements (Annex I, identification, conformity to breed characteristics) are
  Boolean inputs.

Not modelled: Annex I in detail, Art. 22 identity verification methods, Arts. 26 to 29,
Arts. 31 to 37 (derogations on certificates, third countries, entry into the Union), official
controls and enforcement (Arts. 38 to 60), Arts. 61 to 68.
-/

namespace EuLaw.Agriculture.AnimalBreeding

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Dates (Art. 69) -/

/-- Art. 69: publication in OJ L 171 of 29 June 2016. -/
def published : Date := ⟨2016, 6, 29⟩

/-- Art. 69, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 69, second paragraph: the Regulation applies from 1 November 2018. -/
def applicationDate : Date := ⟨2018, 11, 1⟩

/-- Art. 69, third paragraph: Art. 65 applies from 19 July 2016. -/
def art65ApplicationDate : Date := ⟨2016, 7, 19⟩

/-- Art. 69: the twentieth day following 29 June 2016 is 19 July 2016. -/
theorem entryIntoForce_eq : entryIntoForceDate = ⟨2016, 7, 19⟩ := by decide

/-- Art. 69: Art. 65 applies from the day of entry into force. -/
theorem art65_from_entryIntoForce : art65ApplicationDate = entryIntoForceDate := by decide

/-- Art. 69: the general application date is after entry into force. -/
theorem entryIntoForce_lt_application : entryIntoForceDate < applicationDate := by decide

/-- Annex II, Part 1, Chapter I, point 1(c) and point 3 refer to the identification rules of
    Union animal health law and to Regulation (EU) 2016/429. That Regulation was published before
    this one but applies only from 21 April 2021, after the application date of this one. -/
theorem animalHealthLaw_dates :
    EuLaw.Agriculture.AnimalHealth.published < published ∧
      applicationDate < EuLaw.Agriculture.AnimalHealth.applicationDate := by decide

/-! ## Scope (Art. 1) -/

/-- Art. 1(2), (3): the Regulation applies to breeding animals and germinal products intended
    for entry in a breeding book or registration in a breeding register, but not where they are
    intended for technical or scientific experiments under official supervision. -/
def inScope (intendedForBookOrRegister supervisedExperiment : Bool) : Bool :=
  intendedForBookOrRegister && !supervisedExperiment

/-- Art. 1(3): supervised experiments are outside the Regulation. -/
theorem experiments_excluded (b : Bool) : inScope b true = false := by
  cases b <;> rfl

/-! ## Species (Art. 2(1)) -/

/-- Art. 2(1)(a) to (e): the five species covered. -/
inductive Species where
  | bovine
  | porcine
  | ovine
  | caprine
  | equine
  deriving DecidableEq, Repr

/-- Art. 2(1): taxa named in the definition of "animal", plus two taxa that are not named. -/
inductive Taxon where
  | bosTaurus
  | bosIndicus
  | bubalusBubalis
  | susScrofa
  | ovisAries
  | capraHircus
  | equusCaballus
  | equusAsinus
  | bisonBison
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): the species a taxon belongs to, `none` for a taxon not listed. -/
def Taxon.species : Taxon → Option Species
  | .bosTaurus | .bosIndicus | .bubalusBubalis => some .bovine
  | .susScrofa => some .porcine
  | .ovisAries => some .ovine
  | .capraHircus => some .caprine
  | .equusCaballus | .equusAsinus => some .equine
  | .bisonBison | .other => none

/-- Art. 2(1): an "animal" is a domestic animal of a listed taxon. -/
def isAnimal (t : Taxon) (domestic : Bool) : Bool := domestic && t.species.isSome

/-- Art. 2(1)(a): the water buffalo is of the bovine species. -/
theorem buffalo_is_bovine : Taxon.bubalusBubalis.species = some .bovine := rfl

/-- Art. 2(1)(e): the donkey is of the equine species. -/
theorem donkey_is_equine : Taxon.equusAsinus.species = some .equine := rfl

/-- Art. 2(1)(a): the American bison is not listed, so it is never an "animal" here. -/
theorem bison_not_animal (d : Bool) : isAnimal .bisonBison d = false := by
  cases d <;> rfl

/-- Art. 2(1): a wild animal of a listed taxon is not an "animal". -/
theorem wild_not_animal (t : Taxon) : isAnimal t false = false := rfl

/-- Annex II, Part 1, Chapter I, point 1(a): grandparents count for the bovine, porcine, ovine
    and caprine species, not for the equine species. -/
def Species.grandparentsRequired : Species → Bool
  | .equine => false
  | _ => true

/-! ## Recognition of breed societies and breeding operations (Arts. 4 to 7) -/

/-- Art. 4(1): the kinds of body that may apply, and competent authorities (Art. 2(5), (6)). -/
inductive ApplicantKind where
  | breedersAssociation
  | breedingOrganisation
  | privateClosedSystem
  | publicBody
  | competentAuthority
  deriving DecidableEq, Repr

/-- Art. 4(1): recognition as a breed society (purebred animals) or as a breeding operation
    (hybrid breeding pigs). -/
inductive Recognition where
  | breedSociety
  | breedingOperation
  deriving DecidableEq, Repr

/-- Art. 4(1) and Art. 2(5), (6): who may apply for which recognition. -/
def mayApply : Recognition → ApplicantKind → Bool
  | .breedSociety, .breedersAssociation => true
  | .breedSociety, .breedingOrganisation => true
  | .breedSociety, .publicBody => true
  | .breedingOperation, .breedersAssociation => true
  | .breedingOperation, .breedingOrganisation => true
  | .breedingOperation, .privateClosedSystem => true
  | .breedingOperation, .publicBody => true
  | _, _ => false

/-- Art. 4(1) to (3): an application for recognition. -/
structure RecognitionApplication where
  /-- Art. 4(1): what is applied for. -/
  recognition : Recognition
  /-- Art. 4(1): who applies. -/
  kind : ApplicantKind
  /-- Art. 4(2): in writing, on paper or electronically. -/
  inWriting : Bool
  /-- Art. 4(3)(a): head office in the Member State of the authority. -/
  headOfficeInMemberState : Bool
  /-- Art. 4(3)(b): demonstrates Part 1 of Annex I for the intended programmes. -/
  annexIPart1 : Bool
  /-- Art. 4(3)(c): draft programmes with Part 2 (and, for equines, Part 3) of Annex I. -/
  draftProgrammes : Bool
  /-- Art. 4(3)(d): application for approval of at least one programme under Art. 8(2). -/
  programmeApplication : Bool
  /-- C-286/23: the applicant relies on participation undertakings of breeders already in a
      programme of another recognised breed society. -/
  reliesOnOtherSocietyBreeders : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3): the authority recognises an applicant that meets the requirements. -/
def recognised (a : RecognitionApplication) : Bool :=
  mayApply a.recognition a.kind && a.inWriting && a.headOfficeInMemberState && a.annexIPart1 &&
    a.draftProgrammes && a.programmeApplication

/-- Art. 4(1), second subparagraph: a private undertaking in a closed production system can be
    recognised only as a breeding operation. -/
theorem privateClosed_not_breedSociety (a : RecognitionApplication)
    (h1 : a.recognition = .breedSociety) (h2 : a.kind = .privateClosedSystem) :
    recognised a = false := by
  simp [recognised, h1, h2, mayApply]

/-- Art. 2(5), (6): competent authorities are never recognised as breed societies or breeding
    operations (they carry out programmes under Art. 38 instead). -/
theorem competentAuthority_not_recognised (a : RecognitionApplication)
    (h : a.kind = .competentAuthority) : recognised a = false := by
  cases hr : a.recognition <;> simp [recognised, h, hr, mayApply]

/-- Art. 4(3)(a): without a head office in the Member State there is no recognition. -/
theorem headOffice_required (a : RecognitionApplication) (h : a.headOfficeInMemberState = false) :
    recognised a = false := by
  simp [recognised, h]

/-- C-286/23, point 1: relying on undertakings of breeders of another breed society does not
    preclude recognition under Art. 4(3)(b). -/
theorem c286_23_undertakings (a : RecognitionApplication) :
    recognised { a with reliesOnOtherSocietyBreeders := true } =
      recognised { a with reliesOnOtherSocietyBreeders := false } := rfl

/-- Art. 5(1), (2): a Union time limit, shortened where national rules provide for a shorter
    one ("or earlier where national rules provide for shorter time-limits"). -/
def capped (unionDays : Nat) : Option Nat → Nat
  | none => unionDays
  | some n => min n unionDays

/-- Art. 5(1): reconsideration may be requested within 60 days from receipt of the reasoned
    explanation. Day number of the last day. -/
def reconsiderationRequestEnd (hol : List Date) (receipt : Date) (national : Option Nat) : Nat :=
  periodEnd hol receipt (.days (capped 60 national))

/-- Art. 5(2): the confirmed refusal is given within 90 days from receipt of the request. -/
def confirmedRefusalEnd (hol : List Date) (requestReceipt : Date) (national : Option Nat) : Nat :=
  periodEnd hol requestReceipt (.days (capped 90 national))

/-- Helper for Art. 5: a national limit never exceeds the Union limit. -/
theorem capped_le (u : Nat) (o : Option Nat) : capped u o ≤ u := by
  cases o <;> simp [capped, Nat.min_le_right]

/-- Helper for Arts. 5, 9 and 12: a longer period in days never ends earlier. -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {m n : Nat} (h : m ≤ n) :
    periodEnd hol e (.days m) ≤ periodEnd hol e (.days n) := by
  have h1 := nextWorkingDay_mono hol (show e.toDays + m ≤ e.toDays + n by omega)
  unfold periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay, decide_eq_true_eq]
  split <;> split
  all_goals first
    | exact h1
    | exact Nat.le_trans h1 (Nat.le_max_left _ _)
    | exact Nat.max_le.mpr ⟨Nat.le_trans h1 (Nat.le_max_left _ _), Nat.le_max_right _ _⟩
    | (exfalso; omega)

/-- Art. 5(1): national rules can only shorten the time limit for requesting reconsideration. -/
theorem reconsideration_national_le (hol : List Date) (r : Date) (o : Option Nat) :
    reconsiderationRequestEnd hol r o ≤ reconsiderationRequestEnd hol r none :=
  periodEnd_days_le hol r (capped_le 60 o)

/-- Art. 5(1): without national rules the applicant has at least 60 full days. -/
theorem reconsideration_at_least_60 (hol : List Date) (r : Date) :
    r.toDays + 60 ≤ reconsiderationRequestEnd hol r none :=
  days_le_periodEnd hol r 60

/-- Art. 5(2): without national rules the authority may take at least 90 days. -/
theorem confirmedRefusal_at_least_90 (hol : List Date) (r : Date) :
    r.toDays + 90 ≤ confirmedRefusalEnd hol r none :=
  days_le_periodEnd hol r 90

/-- Art. 6(1): a modified programme may be submitted within 6 months after the refusal. -/
def modifiedProgrammeEnd (hol : List Date) (refusal : Date) : Nat :=
  periodEnd hol refusal (.months 6)

/-- Art. 6(2): recognition is withdrawn once the 6 months have passed without a modified
    version, where no other programme of the body is approved. -/
def mustWithdrawRecognition (hol : List Date) (refusal : Date) (submitted : Option Date)
    (otherApproved : Bool) (today : Date) : Bool :=
  let last := modifiedProgrammeEnd hol refusal
  decide (last < today.toDays) && !otherApproved &&
    (match submitted with
     | none => true
     | some d => decide (last < d.toDays))

/-- Art. 6(2): another approved programme keeps the recognition. -/
theorem otherApproved_keeps (hol : List Date) (r : Date) (s : Option Date) (t : Date) :
    mustWithdrawRecognition hol r s true t = false := by
  simp [mustWithdrawRecognition]

/-- Art. 6(2): a modified version submitted in time keeps the recognition. -/
theorem timelyModification_keeps (hol : List Date) (r d t : Date) (o : Bool)
    (h : d.toDays ≤ modifiedProgrammeEnd hol r) :
    mustWithdrawRecognition hol r (some d) o t = false := by
  simp [mustWithdrawRecognition]
  intro _ _
  omega

/-- Art. 7(4), second subparagraph, Art. 8(5) and Art. 12(11): months after which the list
    entry is removed, the territory may be adjusted, or approval in another Member State may be
    withdrawn. -/
def removalMonths : Nat := 24

/-- Art. 7(4): a withdrawal or suspension lasting 24 months leads to definitive removal from the
    list. -/
def removeFromList (monthsWithdrawn : Nat) : Bool := decide (removalMonths ≤ monthsWithdrawn)

/-- Art. 8(5): territory may be adjusted after at least 24 months without participating
    breeders in that part. -/
def mayRequireTerritoryAdjustment (monthsWithoutBreeders : Nat) : Bool :=
  decide (24 ≤ monthsWithoutBreeders)

/-- Art. 12(11): the other Member State may withdraw its approval after at least 12 months
    without a participating breeder on its territory. -/
def mayWithdrawArt12 (monthsWithoutBreeder : Nat) : Bool := decide (12 ≤ monthsWithoutBreeder)

/-- Arts. 8(5) and 12(11): the host Member State may act sooner than the home authority. -/
theorem art12_before_art8_5 (m : Nat) (h : mayRequireTerritoryAdjustment m = true) :
    mayWithdrawArt12 m = true := by
  simp [mayRequireTerritoryAdjustment, mayWithdrawArt12] at *
  omega

/-! ## Approval of breeding programmes (Arts. 8 to 12) -/

/-- Art. 8(3)(a): aims of a breeding programme. -/
inductive Aim where
  | improvement
  | preservation
  | creation
  | reconstruction
  deriving DecidableEq, Repr

/-- Art. 2(9), (10): a programme on purebred animals of a species or on hybrid breeding pigs. -/
inductive Population where
  | purebred (s : Species)
  | hybridPigs
  deriving DecidableEq, Repr

/-- Art. 8(3)(a)(i) and (ii): aims allowed for each population. -/
def aimAllowed : Population → Aim → Bool
  | .purebred _, _ => true
  | .hybridPigs, .improvement => true
  | .hybridPigs, .creation => true
  | .hybridPigs, _ => false

/-- Art. 8(3)(c), Art. 4(3)(c): Part 3 of Annex I applies to equine programmes. -/
def Population.isEquine : Population → Bool
  | .purebred .equine => true
  | _ => false

/-- Art. 8(3): a breeding programme submitted for approval. -/
structure Programme where
  /-- Population covered. -/
  population : Population
  /-- Breed (or, for hybrid pigs, breed, line or cross) covered. -/
  breed : String
  /-- Art. 8(3)(a): aims. -/
  aims : List Aim
  /-- Art. 8(3)(b): selection and breeding objectives described in detail. -/
  objectivesDescribed : Bool
  /-- Art. 8(3)(c): Part 2 of Annex I. -/
  annexIPart2 : Bool
  /-- Art. 8(3)(c): Part 3 of Annex I (relevant for equines only). -/
  annexIPart3 : Bool
  deriving DecidableEq, Repr

/-- Art. 8(3): the conditions for approval. -/
def Programme.meetsArt8_3 (p : Programme) : Bool :=
  !p.aims.isEmpty && p.aims.all (aimAllowed p.population) && p.objectivesDescribed &&
    p.annexIPart2 && (!p.population.isEquine || p.annexIPart3)

/-- Art. 8(3)(a)(ii): a hybrid pig programme aimed at preservation cannot be approved. -/
theorem hybrid_preservation_not_approved (p : Programme) (h1 : p.population = .hybridPigs)
    (h2 : Aim.preservation ∈ p.aims) : p.meetsArt8_3 = false := by
  have : p.aims.all (aimAllowed p.population) = false := by
    rw [List.all_eq_false]
    exact ⟨_, h2, by simp [h1, aimAllowed]⟩
  simp [Programme.meetsArt8_3, this]

/-- Art. 10(1): facts about an already approved programme of another breed society for the
    same breed in the same Member State. -/
structure Art10Facts where
  /-- Another breed society's programme for the same breed is approved in the Member State. -/
  approvedForSameBreed : Bool
  /-- Art. 10(1)(a): essential traits of the breed or main objectives compromised. -/
  compromisesTraitsOrObjectives : Bool
  /-- Art. 10(1)(b): preservation of the breed or genetic diversity compromised. -/
  compromisesPreservationOrDiversity : Bool
  /-- Art. 10(1)(c): the approved programme aims at preservation. -/
  existingAimsAtPreservation : Bool
  /-- Art. 10(1)(c)(i), (ii): endangered breed or autochthonous breed not commonly found. -/
  endangeredOrRareAutochthonous : Bool
  /-- Art. 10(1)(c): its effective implementation compromised. -/
  compromisesImplementation : Bool
  /-- C-286/23, point 2: same territory and objective, animals selected from the existing
      breeding population. -/
  sameTerritoryAndObjective : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1): a ground for refusing an otherwise compliant programme of a breed society. -/
def art10Ground (f : Art10Facts) : Bool :=
  f.approvedForSameBreed &&
    (f.compromisesTraitsOrObjectives || f.compromisesPreservationOrDiversity ||
      (f.existingAimsAtPreservation && f.endangeredOrRareAutochthonous &&
        f.compromisesImplementation))

/-- Arts. 8(3), 10 and 11: the decision the authority must or may take. -/
inductive Decision where
  | mustApprove
  | mayRefuse
  | mustRefuse
  deriving DecidableEq, Repr

/-- Arts. 8(3) and 10(1): approval decision. Art. 10 is open only to breed societies, so only
    to purebred programmes. -/
def approvalDecision (p : Programme) (f : Art10Facts) : Decision :=
  if !p.meetsArt8_3 then .mustRefuse
  else match p.population with
    | .hybridPigs => .mustApprove
    | .purebred _ => if art10Ground f then .mayRefuse else .mustApprove

/-- C-286/23, point 2: a second compliant programme for the same breed, territory and objective
    must be approved where it compromises none of the elements of Art. 10(1). -/
theorem c286_23_second_programme (p : Programme) (f : Art10Facts) (h1 : p.meetsArt8_3 = true)
    (h2 : art10Ground f = false) : approvalDecision p f = .mustApprove := by
  unfold approvalDecision
  cases hp : p.population <;> simp [h1, h2]

/-- Art. 10(1) and C-286/23, point 2: a ground under Art. 10 is an option to refuse, not a
    duty. -/
theorem art10_option (p : Programme) (s : Species) (f : Art10Facts) (h1 : p.meetsArt8_3 = true)
    (hs : p.population = .purebred s) (h2 : art10Ground f = true) :
    approvalDecision p f = .mayRefuse := by
  simp [approvalDecision, h1, hs, h2]

/-- Art. 10(1): without an approved programme of another breed society for the same breed there
    is no ground. -/
theorem art10_needs_existing (f : Art10Facts) (h : f.approvedForSameBreed = false) :
    art10Ground f = false := by
  simp [art10Ground, h]

/-- Art. 8(3): a programme that fails Art. 8(3) is refused whatever Art. 10 says. -/
theorem noncompliant_refused (p : Programme) (f : Art10Facts) (h : p.meetsArt8_3 = false) :
    approvalDecision p f = .mustRefuse := by
  simp [approvalDecision, h]

/-- Art. 9(3): last day on which the authority may object to notified changes. -/
def changesObjectionEnd (hol : List Date) (notification : Date) : Nat :=
  periodEnd hol notification (.days 90)

/-- Art. 9(3): changes are deemed approved unless the authority objected in time. -/
def changesDeemedApproved (hol : List Date) (notification : Date) (objection : Option Date)
    (today : Date) : Bool :=
  decide (changesObjectionEnd hol notification < today.toDays) &&
    (match objection with
     | none => true
     | some d => decide (changesObjectionEnd hol notification < d.toDays))

/-- Art. 9(3): the authority always has at least 90 full days. -/
theorem changes_at_least_90 (hol : List Date) (n : Date) :
    n.toDays + 90 ≤ changesObjectionEnd hol n :=
  days_le_periodEnd hol n 90

/-- Art. 9(3): before the end of the period nothing is deemed approved. -/
theorem changes_not_deemed_early (hol : List Date) (n t : Date) (o : Option Date)
    (h : t.toDays ≤ n.toDays + 90) : changesDeemedApproved hol n o t = false := by
  have := changes_at_least_90 hol n
  simp [changesDeemedApproved]
  intro h'
  omega

/-- Art. 12(2)(a): notice to the other Member State at least 90 days before commencement. -/
def noticeInTime (notified commencement : Date) : Bool :=
  decide (notified.toDays + 90 ≤ commencement.toDays)

/-- Art. 12(2)(b): copy of the approved programme at least 60 days before commencement. -/
def copyInTime (provided commencement : Date) : Bool :=
  decide (provided.toDays + 60 ≤ commencement.toDays)

/-- Art. 12(2): the latest notice day comes before the latest copy day. -/
theorem notice_before_copy (n c : Date) (h : noticeInTime n c = true) : copyInTime n c = true := by
  simp [noticeInTime, copyInTime] at *
  omega

/-- Art. 12(3): the grounds on which the other Member State may refuse. -/
structure Art12Facts where
  /-- Art. 12(3)(a): an approved programme on the same breed already runs there. -/
  sameBreedProgrammeThere : Bool
  /-- Art. 12(3)(b)(i) to (iii): the further programme would compromise it. -/
  compromises : Bool
  deriving DecidableEq, Repr

/-- Art. 12(3): last day of the 90 days from receipt of the notice. -/
def art12RefusalEnd (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 90)

/-- Art. 12(3) and (5): the programme may be carried out in the other Member State unless that
    Member State refused within 90 days on both grounds. -/
def art12Approved (hol : List Date) (receipt : Date) (refusal : Option Date) (f : Art12Facts) :
    Bool :=
  match refusal with
  | none => true
  | some r => !(decide (r.toDays ≤ art12RefusalEnd hol receipt) && f.sameBreedProgrammeThere &&
      f.compromises)

/-- Art. 12(5): silence is approval. -/
theorem art12_silence (hol : List Date) (r : Date) (f : Art12Facts) :
    art12Approved hol r none f = true := rfl

/-- Art. 12(3)(a): without a programme on the same breed there, refusal is not possible. -/
theorem art12_needs_sameBreed (hol : List Date) (r : Date) (x : Option Date) (f : Art12Facts)
    (h : f.sameBreedProgrammeThere = false) : art12Approved hol r x f = true := by
  cases x <;> simp [art12Approved, h]

/-- Art. 12(3): a refusal after the period is of no effect. -/
theorem art12_late_refusal (hol : List Date) (r x : Date) (f : Art12Facts)
    (h : art12RefusalEnd hol r < x.toDays) : art12Approved hol r (some x) f = true := by
  have : ¬ x.toDays ≤ art12RefusalEnd hol r := by omega
  simp [art12Approved, this]

/-! ## Rights of breeders (Art. 13) -/

/-- Art. 13(1): a breeder may participate where the animals are kept in the territory of the
    programme and belong to the breed covered. -/
def mayParticipate (holdingInTerritory sameBreed : Bool) : Bool := holdingInTerritory && sameBreed

/-! ## Breeding books (Arts. 15 to 20, Annex II, Part 1) -/

/-- Art. 2(12), (13), Art. 17: sections of a breeding book. -/
inductive Section where
  | main
  | supplementary
  deriving DecidableEq, Repr

/-- Art. 2(12): an entry of an animal in a breeding book: breed and section. -/
structure BookEntry where
  /-- Breed of the breeding book. -/
  breed : String
  /-- Section of the breeding book. -/
  bookSection : Section
  deriving DecidableEq, Repr

/-- Annex II, Part 1: recorded ascendants of an animal, `none` where the ascendant is not in a
    breeding book (or, for hybrid pigs, register). -/
structure Pedigree where
  /-- Father. -/
  sire : Option BookEntry
  /-- Mother. -/
  dam : Option BookEntry
  /-- Paternal grandfather. -/
  sireSire : Option BookEntry
  /-- Paternal grandmother. -/
  sireDam : Option BookEntry
  /-- Maternal grandfather. -/
  damSire : Option BookEntry
  /-- Maternal grandmother. -/
  damDam : Option BookEntry
  deriving DecidableEq, Repr

/-- Annex II, Part 1, Chapter I, point 1(a): entered in the main section of a breeding book of
    breed `b`. -/
def inMain (b : String) : Option BookEntry → Bool
  | some e => e.breed == b && e.bookSection == .main
  | none => false

/-- Annex II, Part 1, Chapter III, point 1(a)(i): recorded in a supplementary section of a
    breeding book of breed `b`. -/
def inSupplementary (b : String) : Option BookEntry → Bool
  | some e => e.breed == b && e.bookSection == .supplementary
  | none => false

/-- Annex II, Part 1, Chapter III, point 2: entered or recorded in the main or a supplementary
    section of a breeding book of breed `b`. -/
def inBook (b : String) : Option BookEntry → Bool
  | some e => e.breed == b
  | none => false

/-- Annex II, Part 1, Chapter I, point 1(a): both parents in the main section. -/
def Pedigree.parentsMain (p : Pedigree) (b : String) : Bool := inMain b p.sire && inMain b p.dam

/-- Annex II, Part 1, Chapter I, point 1(a)(i): all four grandparents in the main section. -/
def Pedigree.grandparentsMain (p : Pedigree) (b : String) : Bool :=
  inMain b p.sireSire && inMain b p.sireDam && inMain b p.damSire && inMain b p.damDam

/-- Annex II, Part 2, point (a): parents and grandparents all in a breeding book or register. -/
def Pedigree.allRecorded (p : Pedigree) : Bool :=
  p.sire.isSome && p.dam.isSome && p.sireSire.isSome && p.sireDam.isSome && p.damSire.isSome &&
    p.damDam.isSome

/-- Art. 18(1), Art. 20(2) and Annex II, Part 1: an animal for which main-section entry is
    requested in the breeding book of breed `breed`. -/
structure Candidate where
  /-- Species. -/
  species : Species
  /-- Breed of the breeding book applied for. -/
  breed : String
  /-- Female (Annex II, Part 1, Chapter III, point 1(a)). -/
  female : Bool
  /-- Recorded ascendants. -/
  pedigree : Pedigree
  /-- Chapter I, point 2(a): breeding book in whose main section the animal itself is entered. -/
  ownEntry : Option BookEntry
  /-- Chapter I, point 2(b): breed of the stallion line or mare family it belongs to. -/
  lineOrFamilyOf : Option String
  /-- Chapter III, point 1(a), second subparagraph: the dam was upgraded under point 1(a). -/
  damUpgraded : Bool
  /-- Chapter III, point 1(b): conditions of the equine programme for progeny of
      supplementary-section animals are met. -/
  equineUpgradeConditions : Bool
  /-- Chapter I, point 1(b): pedigree established under the programme. -/
  pedigreeEstablished : Bool
  /-- Chapter I, point 1(c): identified under Union animal health law and the programme. -/
  identified : Bool
  /-- Chapter I, point 1(d): traded or entered into the Union. -/
  tradedOrEntered : Bool
  /-- Chapter I, point 1(d): accompanied by a zootechnical certificate under Art. 30. -/
  certificate : Bool
  /-- Chapter I, point 1(e): produced from a germinal product traded or entered into the Union. -/
  fromMovedGerminalProduct : Bool
  /-- Chapter I, point 1(e): that germinal product had a zootechnical certificate. -/
  germinalCertificate : Bool
  deriving DecidableEq, Repr

/-- Art. 17, Annex II, Part 1, Chapter I, point 2 and Chapter III, point 2: what the approved
    programme and the Member State allow. -/
structure BookRules where
  /-- Art. 15, Art. 17: supplementary sections are established. -/
  supplementarySections : Bool
  /-- Chapter I, point 2(a): other breeds admitted for cross-breeding (equines). -/
  crossBreeds : List String
  /-- Chapter I, point 2(b): breeds whose stallion lines or mare families are admitted. -/
  lineageBreeds : List String
  /-- Chapter III, point 2: derogation authorised (endangered breed or 'hardy' sheep breed). -/
  endangeredDerogation : Bool
  deriving DecidableEq, Repr

/-- Annex II, Part 1, Chapter I, point 1(a): parentage criteria. -/
def chapterI (c : Candidate) : Bool :=
  c.pedigree.parentsMain c.breed &&
    (!c.species.grandparentsRequired || c.pedigree.grandparentsMain c.breed)

/-- Annex II, Part 1, Chapter I, point 1(b) to (e): the other conditions. -/
def otherConditions (c : Candidate) : Bool :=
  c.pedigreeEstablished && c.identified && (!c.tradedOrEntered || c.certificate) &&
    (!c.fromMovedGerminalProduct || c.germinalCertificate)

/-- Annex II, Part 1, Chapter I, point 2(a): equine cross-breeding derogation. -/
def equineCross (r : BookRules) (c : Candidate) : Bool :=
  c.species == .equine &&
    (match c.ownEntry with
     | some e => e.bookSection == .main && e.breed != c.breed && r.crossBreeds.contains e.breed
     | none => false)

/-- Annex II, Part 1, Chapter I, point 2(b): equine lineage breeding derogation. -/
def equineLineage (r : BookRules) (c : Candidate) : Bool :=
  c.species == .equine &&
    (match c.lineOrFamilyOf with
     | some b => b != c.breed && r.lineageBreeds.contains b
     | none => false)

/-- Annex II, Part 1, Chapter III, point 1(a), first subparagraph: upgraded female of the
    bovine, porcine, ovine or caprine species. -/
def upgradedFemale (r : BookRules) (c : Candidate) : Bool :=
  r.supplementarySections && c.species.grandparentsRequired && c.female &&
    inSupplementary c.breed c.pedigree.dam && inSupplementary c.breed c.pedigree.damDam &&
    inMain c.breed c.pedigree.sire && inMain c.breed c.pedigree.sireSire &&
    inMain c.breed c.pedigree.damSire

/-- Annex II, Part 1, Chapter III, point 1(a), second subparagraph: first generation offspring
    of an upgraded female and a main-section male. -/
def upgradedOffspring (r : BookRules) (c : Candidate) : Bool :=
  r.supplementarySections && c.species.grandparentsRequired && c.damUpgraded &&
    inMain c.breed c.pedigree.dam && inMain c.breed c.pedigree.sire

/-- Annex II, Part 1, Chapter III, point 1(b): equine upgrading under the programme. -/
def equineUpgrade (r : BookRules) (c : Candidate) : Bool :=
  r.supplementarySections && c.species == .equine && c.equineUpgradeConditions

/-- Annex II, Part 1, Chapter III, point 2: endangered or 'hardy' sheep breed derogation. -/
def endangeredRoute (r : BookRules) (c : Candidate) : Bool :=
  r.endangeredDerogation && r.supplementarySections && c.species.grandparentsRequired &&
    inBook c.breed c.pedigree.sire && inBook c.breed c.pedigree.dam &&
    inBook c.breed c.pedigree.sireSire && inBook c.breed c.pedigree.sireDam &&
    inBook c.breed c.pedigree.damSire && inBook c.breed c.pedigree.damDam

/-- Annex II, Part 1: every route into the main section except the Chapter III, point 2
    derogation. -/
def baseRoutes (r : BookRules) (c : Candidate) : Bool :=
  chapterI c || equineCross r c || equineLineage r c || upgradedFemale r c ||
    upgradedOffspring r c || equineUpgrade r c

/-- Art. 18(1), Art. 20(2) and Annex II, Part 1: eligibility for the main section. -/
def eligibleMain (r : BookRules) (c : Candidate) : Bool :=
  otherConditions c && (baseRoutes r c || endangeredRoute r c)

/-- Art. 18(1) and Annex II, Part 1, Chapter I, point 1(a)(i): an animal whose parents and
    grandparents are all in the main section of the same breed, and which meets points 1(b) to
    (e), qualifies for the main section whatever the programme's derogations. -/
theorem main_of_parents_and_grandparents (r : BookRules) (c : Candidate)
    (hp : c.pedigree.parentsMain c.breed = true) (hg : c.pedigree.grandparentsMain c.breed = true)
    (ho : otherConditions c = true) : eligibleMain r c = true := by
  simp [eligibleMain, baseRoutes, chapterI, hp, hg, ho]

/-- Annex II, Part 1, Chapter I, point 1(a)(ii): for equines the parents suffice. -/
theorem equine_parents_suffice (r : BookRules) (c : Candidate) (hs : c.species = .equine)
    (hp : c.pedigree.parentsMain c.breed = true) (ho : otherConditions c = true) :
    eligibleMain r c = true := by
  simp [eligibleMain, baseRoutes, chapterI, hp, ho, hs, Species.grandparentsRequired]

/-- Annex II, Part 1, Chapter I, point 1(a)(i): for the other four species Chapter I needs the
    grandparents too. -/
theorem chapterI_needs_grandparents (c : Candidate) (hs : c.species ≠ .equine)
    (h : chapterI c = true) : c.pedigree.grandparentsMain c.breed = true := by
  have hg : c.species.grandparentsRequired = true := by
    cases h' : c.species <;> simp_all [Species.grandparentsRequired]
  simp [chapterI, hg] at h
  exact h.2

/-- Annex II, Part 1, Chapter I, point 1(c): an unidentified animal never qualifies. -/
theorem identification_required (r : BookRules) (c : Candidate) (h : c.identified = false) :
    eligibleMain r c = false := by
  simp [eligibleMain, otherConditions, h]

/-- Annex II, Part 1, Chapter III, point 2: the derogation can only widen the main section. -/
theorem endangered_derogation_widens (r : BookRules) (c : Candidate)
    (h : eligibleMain { r with endangeredDerogation := false } c = true) :
    eligibleMain { r with endangeredDerogation := true } c = true := by
  have hb : baseRoutes { r with endangeredDerogation := false } c =
      baseRoutes { r with endangeredDerogation := true } c := rfl
  have he : endangeredRoute { r with endangeredDerogation := false } c = false := rfl
  unfold eligibleMain at h ⊢
  rw [hb, he, Bool.or_false] at h
  simp only [Bool.and_eq_true, Bool.or_eq_true] at h ⊢
  exact ⟨h.1, Or.inl h.2⟩

/-- Art. 17 and Annex II, Part 1, Chapter III: without supplementary sections, an animal of the
    bovine, porcine, ovine or caprine species enters the main section only under Chapter I. -/
theorem no_supplementary_chapterI (r : BookRules) (c : Candidate)
    (hr : r.supplementarySections = false) (hs : c.species ≠ .equine)
    (h : eligibleMain r c = true) : chapterI c = true := by
  have hq : (c.species == .equine) = false := by simp [hs]
  simp [eligibleMain, baseRoutes, equineCross, equineLineage, upgradedFemale, upgradedOffspring,
    equineUpgrade, endangeredRoute, hr, hq] at h
  exact h.2

/-- Annex II, Part 2, point (a): a pig whose parents and grandparents are in the main section
    has all its ascendants recorded, as Part 2 requires for hybrid breeding pigs. -/
theorem chapterI_pedigree_recorded (c : Candidate) (hs : c.species = .porcine)
    (h : chapterI c = true) : c.pedigree.allRecorded = true := by
  have key : ∀ (b : String) (x : Option BookEntry), inMain b x = true → x.isSome = true := by
    intro b x hx
    cases x <;> simp_all [inMain]
  simp [chapterI, hs, Species.grandparentsRequired, Pedigree.parentsMain,
    Pedigree.grandparentsMain] at h
  simp [Pedigree.allRecorded, key _ _ h.1.1, key _ _ h.1.2, key _ _ h.2.1.1.1, key _ _ h.2.1.1.2,
    key _ _ h.2.1.2, key _ _ h.2.2]

/-- Art. 20(1) and Annex II, Part 1, Chapter II: recording in a supplementary section. -/
def recordableSupplementary (r : BookRules) (identified conforms minimumPerformance : Bool) :
    Bool :=
  r.supplementarySections && identified && conforms && minimumPerformance

/-- Art. 16(2): where the programme adds entry conditions, a class for animals meeting only
    Chapter I and Art. 21 must exist. -/
def classesCompliant (additionalConditions basicClass : Bool) : Bool :=
  !additionalConditions || basicClass

/-- Art. 18(1), (2): grounds a breed society might invoke to refuse entry. -/
inductive RefusalGround where
  | notEligible
  | alreadyEnteredElsewhere
  deriving DecidableEq, Repr

/-- Art. 18(1), (2): whether a refusal ground is lawful. -/
def refusalLawful : RefusalGround → Bool
  | .notEligible => true
  | .alreadyEnteredElsewhere => false

/-- Art. 18(2): prior entry in the main section of another breeding book is never a ground. -/
theorem prior_entry_no_ground : refusalLawful .alreadyEnteredElsewhere = false := rfl

/-- Art. 23(1) and Annex II, Part 2: registration of a hybrid breeding pig in a breeding
    register. -/
def registrableHybrid (p : Pedigree) (identified parentage certificateRequired certificate : Bool) :
    Bool :=
  p.allRecorded && identified && parentage && (!certificateRequired || certificate)

/-! ## Acceptance for breeding (Art. 21) -/

/-- Art. 21(1)(b) to (f): a donor of semen, oocytes or embryos. -/
structure Donor where
  /-- Species. -/
  species : Species
  /-- Has undergone performance testing under Art. 25. -/
  performanceTested : Bool
  /-- Has undergone genetic evaluation under Art. 25. -/
  geneticallyEvaluated : Bool
  deriving DecidableEq, Repr

/-- Art. 21(1)(b) to (d) and (7): semen accepted for artificial insemination. `req` is
    whether the programme requires testing or evaluation; `preservation` whether its aim is the
    preservation of the breed or of its genetic diversity. -/
def semenAccepted (req preservation : Bool) (d : Donor) : Bool :=
  match d.species with
  | .bovine => (preservation && !req) || d.geneticallyEvaluated
  | .porcine | .ovine | .caprine =>
      (preservation && !req) || d.performanceTested || d.geneticallyEvaluated
  | .equine => !req || d.performanceTested || d.geneticallyEvaluated

/-- Art. 21(1)(g): semen of untested males of the bovine, porcine, ovine and caprine species,
    used solely for testing within the necessary quantity limits. -/
def testingSemenAccepted (s : Species) (solelyForTesting withinLimits : Bool) : Bool :=
  s.grandparentsRequired && solelyForTesting && withinLimits

/-- Art. 21(1)(b): outside preservation programmes, performance testing alone does not make bovine
    semen acceptable; genetic evaluation is needed. -/
theorem bovine_needs_evaluation (r : Bool) :
    semenAccepted r false ⟨.bovine, true, false⟩ = false := by
  cases r <;> rfl

/-- Art. 21(1)(b) to (d): genetic evaluation is always sufficient. -/
theorem evaluation_sufficient (r p : Bool) (d : Donor) (h : d.geneticallyEvaluated = true) :
    semenAccepted r p d = true := by
  cases hs : d.species <;> simp [semenAccepted, hs, h]

/-- Art. 21(7): a preservation programme not requiring tests accepts semen of untested bulls. -/
theorem preservation_untested (d : Donor) : semenAccepted false true d = true := by
  cases hs : d.species <;> simp [semenAccepted, hs]

/-! ## Performance testing and genetic evaluation (Art. 25, Annex III) -/

/-- Art. 25(a), (b): where the testing rules come from. -/
inductive RuleSource where
  | annexIII
  | breedingProgramme
  deriving DecidableEq, Repr

/-- Art. 25: Annex III, except for equines, whose programme governs. -/
def testingRules (p : Population) : RuleSource :=
  if p.isEquine then .breedingProgramme else .annexIII

/-- Art. 25(a): hybrid breeding pigs follow Annex III. -/
theorem hybrid_annexIII : testingRules .hybridPigs = .annexIII := rfl

/-- Annex III, Part 3, point 7: kinds of cattle breed. -/
inductive CattleType where
  | dairy
  | beef
  | dualPurpose
  deriving DecidableEq, Repr

/-- Annex III, Part 3, point 7(a): minimum reliability 0,5 for the main milk traits. -/
def milkReliabilityMin : Nat := 5000

/-- Annex III, Part 3, point 7(b): minimum reliability 0,3 for the main meat traits. -/
def meatReliabilityMin : Nat := 3000

/-- Annex III, Part 3, points 7 and 8: reliability requirement for AI bulls. Reliabilities in
    basis points. -/
def reliabilityMet (t : CattleType) (milk meat : Nat) (unproven preservation : Bool) : Bool :=
  unproven || preservation ||
    match t with
    | .dairy => decide (milkReliabilityMin ≤ milk)
    | .beef => decide (meatReliabilityMin ≤ meat)
    | .dualPurpose => decide (milkReliabilityMin ≤ milk) && decide (meatReliabilityMin ≤ meat)

/-- Annex III, Part 3, point 7: higher reliabilities never fail the requirement. -/
theorem reliability_mono (t : CattleType) {a b c d : Nat} (u p : Bool) (hab : a ≤ b)
    (hcd : c ≤ d) (h : reliabilityMet t a c u p = true) : reliabilityMet t b d u p = true := by
  cases u
  · cases p
    · cases t
      · have h' : milkReliabilityMin ≤ a := by simpa [reliabilityMet] using h
        have : milkReliabilityMin ≤ b := Nat.le_trans h' hab
        simpa [reliabilityMet] using this
      · have h' : meatReliabilityMin ≤ c := by simpa [reliabilityMet] using h
        have : meatReliabilityMin ≤ d := Nat.le_trans h' hcd
        simpa [reliabilityMet] using this
      · have h' : milkReliabilityMin ≤ a ∧ meatReliabilityMin ≤ c := by
          simpa [reliabilityMet] using h
        have : milkReliabilityMin ≤ b ∧ meatReliabilityMin ≤ d :=
          ⟨Nat.le_trans h'.1 hab, Nat.le_trans h'.2 hcd⟩
        simpa [reliabilityMet] using this
    · simp [reliabilityMet]
  · simp [reliabilityMet]

/-- Annex III, Part 3, point 7: a dual-purpose bull must meet both thresholds. -/
theorem dualPurpose_strictest (milk meat : Nat)
    (h : reliabilityMet .dualPurpose milk meat false false = true) :
    reliabilityMet .dairy milk meat false false = true ∧
      reliabilityMet .beef milk meat false false = true := by
  simp [reliabilityMet] at h ⊢
  exact h

/-- Annex III, Part 3, point 8(a): unproven bulls are exempt. -/
theorem unproven_exempt (t : CattleType) (a b : Nat) (p : Bool) :
    reliabilityMet t a b true p = true := by
  simp [reliabilityMet]

/-! ## Zootechnical certificates (Art. 30) -/

/-- Art. 30(2): possible issuers. -/
inductive Issuer where
  | breedSocietyOrOperationWithProgramme
  | competentAuthority (decidedToIssue : Bool)
  | listedBreedingBody
  | other
  deriving DecidableEq, Repr

/-- Art. 30(2)(a) to (c): who may issue zootechnical certificates. -/
def mayIssue : Issuer → Bool
  | .breedSocietyOrOperationWithProgramme => true
  | .competentAuthority d => d
  | .listedBreedingBody => true
  | .other => false

/-- Art. 30(4), (5): a certificate must accompany animals or germinal products traded, or
    entering the Union from a listed breeding body, where they or the offspring are intended for
    entry or registration in another breeding book or register. -/
def certificateRequired (traded enteringFromListedBody intendedForBook : Bool) : Bool :=
  (traded || enteringFromListedBody) && intendedForBook

/-- Art. 30(7), (8): what a certificate indicates. -/
structure Indications where
  /-- Results of performance testing. -/
  performanceResults : Bool
  /-- Up-to-date results of genetic evaluation. -/
  evaluationResults : Bool
  /-- Genetic defects and peculiarities. -/
  geneticDefects : Bool
  deriving DecidableEq, Repr

/-- Art. 30(7), (8): the certificate indicates the results of the testing done and genetic
    defects; for hybrid pigs only where the programme requires it. -/
def indicationsComplete (hybrid programmeRequires tested evaluated : Bool) (i : Indications) :
    Bool :=
  let needed := (tested || evaluated) && (!hybrid || programmeRequires)
  !needed || ((!tested || i.performanceResults) && (!evaluated || i.evaluationResults) &&
    i.geneticDefects)

/-- Art. 30(8): a hybrid pig programme that does not require indications needs none. -/
theorem hybrid_no_requirement (t e : Bool) (i : Indications) :
    indicationsComplete true false t e i = true := by
  simp [indicationsComplete]

/-- Art. 30(2): an unlisted third body may never issue. -/
theorem other_may_not_issue : mayIssue .other = false := rfl

end EuLaw.Agriculture.AnimalBreeding
