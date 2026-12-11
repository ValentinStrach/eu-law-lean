import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Additives for use in animal nutrition, Regulation (EC) No 1831/2003

Regulation (EC) No 1831/2003 of the European Parliament and of the Council of 22 September 2003
on additives for use in animal nutrition (OJ L 268, 18.10.2003, p. 29),
ELI <http://data.europa.eu/eli/reg/2003/1831/oj>. Version used: consolidated text
02003R1831-20210327, retrieved from CELLAR in December 2026, which includes amendments M1 to M9:
Commission Regulations (EC) No 378/2005 and No 386/2009, Regulations (EC) No 596/2009 and
No 767/2009, Commission Regulations (EU) 2015/327, 2015/2294 and 2019/962, and Regulations (EU)
2019/1243 and 2019/1381. CELLAR records no amending act dated after the consolidated version.
Pending proposals were not checked against their text; none is modelled.

Reuse: the date API (`EuLaw.Time`), Regulation 1182/71 for forward time limits and the
Official Journal module for entry into force. The Food and Agriculture modules were checked: none
models Regulation 767/2009 or Arts. 53 and 54 of Regulation 178/2002, so nothing else is imported.

## Checked figures and rules
* Art. 1(2): the Regulation does not apply to processing aids, nor to veterinary medicinal
  products other than coccidiostats and histomonostats used as feed additives.
* Art. 2(2)(a): a feed additive is intentionally added to feed or water and is neither a feed
  material nor a premixture. Art. 2(2)(i) to (k): an antibiotic is an antimicrobial produced by,
  or derived from, a micro-organism; coccidiostats and histomonostats are substances intended to
  kill or inhibit protozoa.
* Art. 3(1): placing on the market, processing or use only if (a) authorised, (b) the conditions
  of use (including Annex IV) are met and (c) the labelling is compliant; in C-13/23 (29 February
  2024, operative point 1) the Court found nothing affecting the validity of Art. 3(1)(a) and
  Art. 10(1)(a), (2) and (5) under Arts. 16, 17(1) and 52(1) of the Charter. Art. 3(2): national
  authorisation of experiments, with the exception of antibiotics. Art. 3(3): for categories (d)
  and (e) and GMO additives, only the holder, his successors or a person acting under his written
  authority may first place the product on the market. Art. 3(4): mixing for direct sale is
  allowed if the conditions of each additive are met.
* Art. 4(3): the applicant or his representative is established in the Union.
* Art. 5(1): authorisation requires all of Art. 5(2) and at least one Art. 5(3) characteristic.
  Art. 5(3): seven characteristics (a) to (g). Art. 5(4): antibiotics other than coccidiostats or
  histomonostats are not authorised.
* Art. 6(1): five categories; Art. 6(2) and Annex I: functional groups, 15 technological (a) to
  (o), 2 sensory, 4 nutritional, 5 zootechnical (a) to (e), 26 in all; Annex I gives none for
  category (e).
* Art. 7(2)(a): acknowledgement of receipt within 15 days. Art. 7(3): particulars (a) to (i);
  (f) three samples to the reference laboratory; (g) post-market monitoring proposal for
  additives belonging to neither category (a) nor (b) and for GMO additives; (i) GMO
  authorisation details.
* Art. 8(1): EFSA opinion within six months of a valid application, extended whenever EFSA seeks
  supplementary information (Art. 8(2)). Art. 8(4): contents of a favourable opinion, (e) MRL
  proposal unless not necessary or already established.
* Art. 9(1): Commission draft within three months of receipt of the opinion, extendable in
  exceptionally complex cases. Art. 9(5) to (7): contents of the authorising Regulation (holder
  for categories (d) and (e) and GMOs; MRLs where residues might be detrimental). Art. 9(8):
  valid throughout the Union for 10 years, renewable under Art. 14.
* Art. 10(1)(a): notification of existing products within one year of entry into force;
  Art. 10(1)(b): EFSA within one year of the notification. Art. 10(2): application one year
  before expiry of a limited authorisation, or within seven years of entry into force. Art. 10(5):
  withdrawal if late or incorrect. Art. 10(6): automatic extension. Art. 10(7): silage additives,
  seven years.
* Art. 11(1): report before 1 January 2008 with a view to a decision on phasing out coccidiostats
  and histomonostats by 31 December 2012 (a target, not a ban). Art. 11(2): antibiotics other than
  coccidiostats and histomonostats only until 31 December 2005; deleted from the Register from
  1 January 2006.
* Art. 12(2): holder duties to monitor and report.
* Art. 13: modification, suspension and revocation; Art. 13(5) applies Arts. 7(1), 7(2), 8 and 9.
* Art. 14(1): renewable for 10-year periods; application at the latest one year before expiry;
  who may apply. Art. 14(2): particulars. Art. 14(3): Arts. 7(1), (2), (4), (5), 8 and 9 apply.
  Art. 14(4): automatic extension where, beyond the applicant's control, no decision is taken.
* Art. 15: urgent provisional authorisation for animal welfare, at most five years.
* Art. 16(1): particulars (a) to (g); for premixtures (b), (d), (e) and (g) do not apply to the
  incorporated additives. Art. 16(2): "mixture of flavouring compounds" unless quantitatively
  limited. Art. 16(3) and Annex III: extra particulars. Art. 16(4): the word "premixture",
  carriers, moisture content. Art. 16(5): closed, tamper-evident packaging. Annex IV point 4:
  "of silage additives" after "PREMIXTURE".
* Art. 18(3): additional confidential items: efficacy study plan; impurity specifications except
  impurities with adverse effects.
* Art. 19: review request within two months of awareness; Commission decision within two months.
* Art. 20: data protection for 10 years from authorisation, plus one year per minor species
  (no cap in the text); Art. 20(3) disclosure to avoid repeating vertebrate tests; Art. 20(4).
* Art. 21a: delegation for five years from 26 July 2019, tacitly extended; report nine months and
  opposition three months before the end; objection period two months, extended by two.
* Art. 23: repeal of Directives 70/524/EEC and 87/153/EEC from the date of application.
* Art. 24: penalties notified at the latest 12 months after publication.
* Art. 25(1): pending applications under Directive 70/524/EEC; Art. 25(2): labelling exemption
  for products labelled or put into circulation before the date of application.
* Art. 26: entry into force on the 20th day after publication (7 November 2003); application
  12 months after publication (18 October 2004).

## Assumptions
* Art. 5(4) and Art. 2(2)(k): "coccidiostat or histomonostat" is read from the intended use in
  the application: the exemption covers an antibiotic allocated only to category (e) of
  Art. 6(1); an antibiotic also allocated to another category (for example zootechnical) is not
  exempt. Category (e) is read to require the Art. 5(3)(g) effect.
* Art. 3(2): the exclusion of antibiotics from experiments covers all antibiotics, including
  anti-protozoal ones; the text makes no exception.
* Art. 15: an urgent provisional authorisation is still an authorisation subject to Art. 5.
* Arts. 8(1) and 9(1): the length of the extensions is not fixed; it is a parameter (for
  Art. 8(1), the days of suspension shift the start of the six months).
* Forward time limits follow Regulation 1182/71 (`periodEnd`), so a period ending on a weekend
  or holiday moves to the next working day. "One year before expiry" (Arts. 10(2), 14(1)) is
  the same calendar day one year earlier and is not extended.
* Art. 9(8) and Art. 14(1): validity runs ten years from the date of authorisation to the same
  calendar day (Reg 1182/71 Art. 3(2)(c)); a renewal runs ten years from the renewal decision.
* Art. 14(4) and Art. 10(6): only a renewal application lodged in time can be held up "for
  reasons beyond the control of the applicant".
* Art. 7(3)(g): "do not belong to either category (a) or category (b)" is read literally as
  "belong to neither"; an additive allocated to (a) and (d) then needs no monitoring proposal
  under (g) although Art. 3(3) makes it holder-specific.
* Art. 16(1): points (b), (d), (e) and (g) are given once for a premixture as a whole. Art. 16(3)
  refers to functional groups but Annex III is keyed on categories and kinds; it is applied by
  category and kind. Annex III point 1(b) applies to enzymes of any category; point 1(f) (the
  incorporation rate in premixtures) only to premixtures.
* Art. 20: data become usable from the day after the end of the protection period; the
  Art. 20(3) disclosure concerns only data on vertebrate toxicological tests.
* Art. 10(5): the withdrawal Regulation is taken as adopted whenever its conditions are met.
* Art. 13 with Art. 4(2): a modification, suspension or revocation needs a ground: an EFSA
  opinion that the conditions are no longer met, a measure under Arts. 53 and 54 of Regulation
  178/2002, or (modification only) the holder's application.
-/

namespace EuLaw.Agriculture.FeedAdditives

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Calendar helpers -/

/-- Helper for Arts. 10(2) and 14(1): the same calendar day one year earlier (28 February for
    29 February). -/
def oneYearBefore (d : Date) : Date :=
  ⟨d.year - 1, d.month, min d.day (daysInMonth (d.year - 1) d.month)⟩

/-- Helper for Arts. 10(2) and 14(1): one year before a valid date is a valid date. -/
theorem oneYearBefore_valid {d : Date} (hd : d.Valid) (hy : 2 ≤ d.year) :
    (oneYearBefore d).Valid := by
  obtain ⟨_, h2, h3, h4, _⟩ := hd
  have hp := daysInMonth_pos (d.year - 1) d.month h2 h3
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp only [oneYearBefore] <;> omega

/-- Helper for Arts. 10(2) and 14(1): one year before a date is strictly earlier. -/
theorem oneYearBefore_lt {d : Date} (hd : d.Valid) (hy : 2 ≤ d.year) : oneYearBefore d < d := by
  show (oneYearBefore d).toDays < d.toDays
  apply Date.toDays_lt_of_key_lt (oneYearBefore_valid hd hy) hd
  simp only [oneYearBefore, Date.key]
  omega

/-- Helper for Arts. 9(8), 20 and 21a: adding more months gives a strictly larger key. -/
theorem addMonths_key_lt {d : Date} (hd : d.Valid) {a b : Nat} (h : a < b) :
    (d.addMonths a).key < (d.addMonths b).key := by
  have h5 := hd.2.2.2.2
  have h6 := daysInMonth_le d.year d.month
  simp only [Date.addMonths, Date.key]
  omega

/-- Helper for Arts. 9(8), 20 and 21a: adding more months gives a strictly later date. -/
theorem addMonths_lt_of_lt {d : Date} (hd : d.Valid) {a b : Nat} (h : a < b) :
    d.addMonths a < d.addMonths b :=
  Date.toDays_lt_of_key_lt (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonths_key_lt hd h)

/-- Helper for Arts. 9(8) and 20: adding more months never gives an earlier date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    d.addMonths a ≤ d.addMonths b := by
  rcases Nat.lt_or_eq_of_le h with h | h
  · have := addMonths_lt_of_lt hd h
    show (d.addMonths a).toDays ≤ (d.addMonths b).toDays
    have h' : (d.addMonths a).toDays < (d.addMonths b).toDays := this
    omega
  · subst h; show (d.addMonths a).toDays ≤ (d.addMonths a).toDays; omega

/-! ## Dates (Arts. 11, 24 and 26) -/

/-- Art. 26: publication in OJ L 268, 18.10.2003, p. 29. -/
def published : Date := ⟨2003, 10, 18⟩

/-- Art. 26(1): entry into force on the 20th day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 26(2): application from 12 months after the date of publication. -/
def application : Date := published.addMonths 12

/-- Art. 11(2): last day on which antibiotics other than coccidiostats and histomonostats may be
    marketed and used as feed additives. -/
def antibioticLastDay : Date := ⟨2005, 12, 31⟩

/-- Art. 11(2): from this day those antibiotics are deleted from the Register. -/
def antibioticDeletion : Date := ⟨2006, 1, 1⟩

/-- Art. 11(1): the Commission report on coccidiostats and histomonostats was due before this
    day. -/
def coccidiostatReportBefore : Date := ⟨2008, 1, 1⟩

/-- Art. 11(1): target date for a decision on phasing out coccidiostats and histomonostats; the
    text sets no ban at this date. -/
def coccidiostatPhaseOutTarget : Date := ⟨2012, 12, 31⟩

/-- Art. 24: day number by which Member States notify their penalty rules, 12 months after
    publication. -/
def penaltiesNotificationDeadline (hol : List Date) : Nat := periodEnd hol published (.months 12)

/-! ## Definitions and scope (Arts. 1 and 2) -/

/-- Art. 2(2)(a), (e) and (h) to (j) and Art. 1(2): facts about a substance, micro-organism or
    preparation on which the definitions turn. -/
structure Substance where
  /-- Art. 2(2)(a): intentionally added to feed or water. -/
  addedToFeedOrWater : Bool
  /-- Art. 2(2)(a) and (b): a feed material. -/
  feedMaterial : Bool
  /-- Art. 2(2)(a) and (e): a premixture. -/
  premixture : Bool
  /-- Art. 2(2)(h): a processing aid. -/
  processingAid : Bool
  /-- Art. 1(2)(b): a veterinary medicinal product within Directive 2001/82/EC. -/
  veterinaryMedicinal : Bool
  /-- Art. 2(2)(i): used to kill or inhibit the growth of micro-organisms or parasites. -/
  antimicrobial : Bool
  /-- Art. 2(2)(j): produced by, or derived from, a micro-organism. -/
  fromMicroorganism : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2)(a): a feed additive, other than feed material and premixtures. -/
def Substance.isFeedAdditive (s : Substance) : Bool :=
  s.addedToFeedOrWater && !s.feedMaterial && !s.premixture

/-- Art. 2(2)(j): an antibiotic is an antimicrobial produced by, or derived from, a
    micro-organism. -/
def Substance.isAntibiotic (s : Substance) : Bool := s.antimicrobial && s.fromMicroorganism

/-! ## Categories and functional groups (Art. 6, Annex I) -/

/-- Art. 6(1): categories of feed additives. -/
inductive Category where
  /-- Art. 6(1)(a): technological additives. -/
  | technological
  /-- Art. 6(1)(b): sensory additives. -/
  | sensory
  /-- Art. 6(1)(c): nutritional additives. -/
  | nutritional
  /-- Art. 6(1)(d): zootechnical additives. -/
  | zootechnical
  /-- Art. 6(1)(e): coccidiostats and histomonostats. -/
  | coccidiostats
  deriving DecidableEq, Repr

/-- Art. 6(2) and Annex I: functional groups. -/
inductive FunctionalGroup where
  /-- Annex I, 1(a). -/
  | preservatives
  /-- Annex I, 1(b). -/
  | antioxidants
  /-- Annex I, 1(c). -/
  | emulsifiers
  /-- Annex I, 1(d). -/
  | stabilisers
  /-- Annex I, 1(e). -/
  | thickeners
  /-- Annex I, 1(f). -/
  | gellingAgents
  /-- Annex I, 1(g). -/
  | binders
  /-- Annex I, 1(h): control of radionucleide contamination. -/
  | radionuclideControl
  /-- Annex I, 1(i). -/
  | anticakingAgents
  /-- Annex I, 1(j). -/
  | acidityRegulators
  /-- Annex I, 1(k). -/
  | silageAdditives
  /-- Annex I, 1(l). -/
  | denaturants
  /-- Annex I, 1(m) (Regulation 386/2009): reduction of mycotoxin contamination. -/
  | mycotoxinReduction
  /-- Annex I, 1(n) (Regulation 2015/2294): hygiene condition enhancers. -/
  | hygieneConditionEnhancers
  /-- Annex I, 1(o) (Regulation 2019/962): other technological additives. -/
  | otherTechnological
  /-- Annex I, 2(a): colourants, (i) feed colour, (ii) food of animal origin, (iii) ornamental
      fish or birds. -/
  | colourants
  /-- Annex I, 2(b). -/
  | flavouringCompounds
  /-- Annex I, 3(a): vitamins, pro-vitamins and similar substances. -/
  | vitamins
  /-- Annex I, 3(b). -/
  | traceElementCompounds
  /-- Annex I, 3(c): amino acids, their salts and analogues. -/
  | aminoAcids
  /-- Annex I, 3(d): urea and its derivatives. -/
  | urea
  /-- Annex I, 4(a). -/
  | digestibilityEnhancers
  /-- Annex I, 4(b). -/
  | gutFloraStabilisers
  /-- Annex I, 4(c): substances which favourably affect the environment. -/
  | environmentEnhancers
  /-- Annex I, 4(d). -/
  | otherZootechnical
  /-- Annex I, 4(e) (Regulation 2019/962): physiological condition stabilisers. -/
  | physiologicalConditionStabilisers
  deriving DecidableEq, Repr

/-- Annex I: the category of each functional group. -/
def FunctionalGroup.category : FunctionalGroup → Category
  | .preservatives | .antioxidants | .emulsifiers | .stabilisers | .thickeners | .gellingAgents
  | .binders | .radionuclideControl | .anticakingAgents | .acidityRegulators | .silageAdditives
  | .denaturants | .mycotoxinReduction | .hygieneConditionEnhancers | .otherTechnological =>
    .technological
  | .colourants | .flavouringCompounds => .sensory
  | .vitamins | .traceElementCompounds | .aminoAcids | .urea => .nutritional
  | .digestibilityEnhancers | .gutFloraStabilisers | .environmentEnhancers | .otherZootechnical
  | .physiologicalConditionStabilisers => .zootechnical

/-- Annex I: all functional groups, in the order of the Annex. -/
def FunctionalGroup.all : List FunctionalGroup :=
  [.preservatives, .antioxidants, .emulsifiers, .stabilisers, .thickeners, .gellingAgents,
   .binders, .radionuclideControl, .anticakingAgents, .acidityRegulators, .silageAdditives,
   .denaturants, .mycotoxinReduction, .hygieneConditionEnhancers, .otherTechnological,
   .colourants, .flavouringCompounds, .vitamins, .traceElementCompounds, .aminoAcids, .urea,
   .digestibilityEnhancers, .gutFloraStabilisers, .environmentEnhancers, .otherZootechnical,
   .physiologicalConditionStabilisers]

/-- Annex I: the list is complete. -/
theorem FunctionalGroup.mem_all (g : FunctionalGroup) : g ∈ FunctionalGroup.all := by
  cases g <;> decide

/-- Annex I: the functional groups of a category. -/
def groupsOf (c : Category) : List FunctionalGroup :=
  FunctionalGroup.all.filter (fun g => g.category == c)

/-- Annex I: 26 functional groups. -/
theorem groups_count : FunctionalGroup.all.length = 26 := rfl

/-- Annex I, point 1: 15 technological groups, (a) to (o). -/
theorem technological_count : (groupsOf .technological).length = 15 := by decide

/-- Annex I, points 2 to 4: 2 sensory, 4 nutritional and 5 zootechnical groups. -/
theorem other_counts : (groupsOf .sensory).length = 2 ∧ (groupsOf .nutritional).length = 4 ∧
    (groupsOf .zootechnical).length = 5 := by decide

/-- Annex I: no functional group for category (e) of Art. 6(1). -/
theorem coccidiostats_no_groups : groupsOf .coccidiostats = [] := by decide

/-- Art. 6: the allocation of an additive to categories and functional groups. -/
structure Allocation where
  /-- Art. 6(1): one or more categories. -/
  categories : List Category
  /-- Art. 6(2): one or more functional groups within those categories. -/
  groups : List FunctionalGroup
  deriving DecidableEq, Repr

/-- Art. 6(1) and (2): at least one category; every group lies in an allocated category; every
    allocated category with functional groups in Annex I has at least one allocated group. -/
def Allocation.valid (a : Allocation) : Bool :=
  !a.categories.isEmpty
  && a.groups.all (fun g => a.categories.contains g.category)
  && a.categories.all (fun c => c == .coccidiostats || a.groups.any (fun g => g.category == c))

/-- Art. 6(1)(e): the additive is allocated to category (e). -/
def Allocation.hasCoccidiostat (a : Allocation) : Bool := a.categories.contains .coccidiostats

/-- Art. 5(4) with Art. 2(2)(k): the additive is a coccidiostat or histomonostat only, being
    allocated to category (e) and to no other category (see Assumptions). -/
def Allocation.onlyCoccidiostat (a : Allocation) : Bool :=
  !a.categories.isEmpty && a.categories.all (· == .coccidiostats)

/-- Art. 5(4): an antibiotic that is not exempt as a coccidiostat or histomonostat. -/
def prohibitedAntibiotic (s : Substance) (al : Allocation) : Bool :=
  s.isAntibiotic && !al.onlyCoccidiostat

/-- Art. 1(2): within the scope of the Regulation (not a processing aid; a veterinary medicinal
    product only as a coccidiostat or histomonostat used as a feed additive). -/
def inScope (s : Substance) (al : Allocation) : Bool :=
  s.isFeedAdditive && !s.processingAid && (!s.veterinaryMedicinal || al.hasCoccidiostat)

/-- Art. 3(3) and Art. 9(6): authorisations tied to a holder (categories (d) and (e) and GMO
    additives). -/
def holderSpecific (al : Allocation) (gmo : Bool) : Bool :=
  al.categories.contains .zootechnical || al.categories.contains .coccidiostats || gmo

/-- Art. 3(3): who first places the additive on the market. -/
inductive FirstPlacer where
  /-- The holder named in the authorisation. -/
  | holder
  /-- His legal successor. -/
  | successor
  /-- A person acting under his written authority. -/
  | writtenAuthority
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(3): only the holder, successors and persons with written authority may first place a
    holder-specific additive on the market. -/
def mayFirstPlace (holderSpec : Bool) : FirstPlacer → Bool
  | .other => !holderSpec
  | _ => true

/-! ## Conditions for authorisation (Arts. 4 and 5) -/

/-- Art. 5(3): characteristics, at least one of which is required. -/
inductive Effect where
  /-- Art. 5(3)(a): favourably affect the characteristics of feed. -/
  | feedCharacteristics
  /-- Art. 5(3)(b): favourably affect the characteristics of animal products. -/
  | animalProducts
  /-- Art. 5(3)(c): favourably affect the colour of ornamental fish and birds. -/
  | ornamentalColour
  /-- Art. 5(3)(d): satisfy the nutritional needs of animals. -/
  | nutritionalNeeds
  /-- Art. 5(3)(e): favourably affect the environmental consequences of animal production. -/
  | environment
  /-- Art. 5(3)(f): favourably affect animal production, performance or welfare. -/
  | performance
  /-- Art. 5(3)(g): coccidiostatic or histomonostatic effect. -/
  | coccidiostatic
  deriving DecidableEq, Repr

/-- Arts. 4, 5 and 6: an application as assessed. -/
structure Application where
  /-- The substance, micro-organism or preparation. -/
  substance : Substance
  /-- Art. 6 and Art. 7(3)(b): proposed categories and functional groups. -/
  allocation : Allocation
  /-- Art. 4(3): applicant or representative established in the Union. -/
  applicantInEU : Bool
  /-- Art. 5(2)(a): adverse effect on animal health, human health or the environment. -/
  adverseEffect : Bool
  /-- Art. 5(2)(b): presented in a manner which may mislead the user. -/
  misleadsUser : Bool
  /-- Art. 5(2)(c): harms or misleads the consumer as to animal products. -/
  harmsConsumer : Bool
  /-- Art. 5(3): characteristics demonstrated. -/
  effects : List Effect
  /-- Art. 7(3)(g) and (i), Art. 9(6): within GMO legislation. -/
  gmo : Bool
  deriving DecidableEq, Repr

/-- Art. 5 with Arts. 1(2), 4(3) and 6: the conditions for authorisation. Art. 5(1): all of
    Art. 5(2) and at least one Art. 5(3) characteristic; category (e) requires the Art. 5(3)(g)
    effect; Art. 5(4): no antibiotic other than a coccidiostat or histomonostat. -/
def Application.authorisable (a : Application) : Bool :=
  inScope a.substance a.allocation && a.allocation.valid && a.applicantInEU
  && !a.adverseEffect && !a.misleadsUser && !a.harmsConsumer && !a.effects.isEmpty
  && (!a.allocation.hasCoccidiostat || a.effects.contains .coccidiostatic)
  && !prohibitedAntibiotic a.substance a.allocation

/-- Routes leading to an authorisation: Art. 9, renewal (Art. 14(3)), modification
    (Art. 13(5)) and urgent provisional authorisation (Art. 15). -/
inductive Route where
  /-- Art. 9: first authorisation. -/
  | initial
  /-- Art. 14: renewal. -/
  | renewal
  /-- Art. 13(3) and (5): modification on the holder's application. -/
  | modification
  /-- Art. 15: urgent provisional authorisation for animal welfare, for a period in months. -/
  | urgent (animalWelfare : Bool) (months : Nat)
  deriving DecidableEq, Repr

/-- Arts. 9, 13(5), 14(3) and 15: an authorisation may be granted on the route. Art. 15: at most
    five years, only where needed for animal welfare. -/
def grantable : Route → Application → Bool
  | .urgent w m, a => w && decide (m ≤ 60) && a.authorisable
  | _, a => a.authorisable

/-- Art. 5(4): an antibiotic not allocated only to category (e) is never authorisable. -/
theorem antibiotic_not_authorisable (a : Application) (hs : a.substance.isAntibiotic = true)
    (hc : a.allocation.onlyCoccidiostat = false) : a.authorisable = false := by
  simp [Application.authorisable, prohibitedAntibiotic, hs, hc]

/-- Art. 5(4) with Arts. 9, 13(5), 14(3) and 15: no route authorises an antibiotic other than a
    coccidiostat or histomonostat. -/
theorem antibiotic_never_authorised (r : Route) (a : Application)
    (hs : a.substance.isAntibiotic = true) (hc : a.allocation.onlyCoccidiostat = false) :
    grantable r a = false := by
  have h := antibiotic_not_authorisable a hs hc
  cases r <;> simp [grantable, h]

/-- Art. 5(4), non-vacuity witness: an antibiotic allocated only to category (e), with the
    Art. 5(3)(g) effect and no Art. 5(2) objection, is authorisable. -/
theorem antibiotic_coccidiostat_authorisable :
    ∃ a : Application, a.substance.isAntibiotic = true ∧ a.allocation.onlyCoccidiostat = true ∧
      a.authorisable = true :=
  ⟨⟨⟨true, false, false, false, false, true, true⟩, ⟨[.coccidiostats], []⟩, true, false, false,
    false, [.coccidiostatic], false⟩, by decide⟩

/-- Art. 5(4), counterpart: the same antibiotic, allocated to the zootechnical category for
    performance, is not authorisable. -/
theorem antibiotic_growth_promoter_refused :
    (⟨⟨true, false, false, false, false, true, true⟩, ⟨[.zootechnical], [.otherZootechnical]⟩,
      true, false, false, false, [.performance], false⟩ : Application).authorisable = false := by
  decide

/-- Art. 5(1): no authorisation without at least one Art. 5(3) characteristic. -/
theorem no_effect_not_authorisable (a : Application) (h : a.effects = []) :
    a.authorisable = false := by
  simp [Application.authorisable, h]

/-- Art. 5(2)(a): no authorisation with an adverse effect. -/
theorem adverse_not_authorisable (a : Application) (h : a.adverseEffect = true) :
    a.authorisable = false := by
  simp [Application.authorisable, h]

/-- Art. 15: no urgent authorisation beyond five years. -/
theorem urgent_max_five_years (w : Bool) (m : Nat) (a : Application) (h : 60 < m) :
    grantable (.urgent w m) a = false := by
  have : decide (m ≤ 60) = false := decide_eq_false (by omega)
  simp [grantable, this]

/-- Art. 3(2): national authorisation of experiments with substances not authorised at Union
    level, never for antibiotics. -/
def experimentAllowed (s : Substance) (inLineWithGuidelines supervised : Bool) : Bool :=
  !s.isAntibiotic && inLineWithGuidelines && supervised

/-! ## Existing products and the antibiotic phase-out (Arts. 10 and 11) -/

/-- Art. 10: a product placed on the market under Directive 70/524/EEC or 82/471/EEC. -/
structure ExistingProduct where
  /-- The substance. -/
  substance : Substance
  /-- Its categories and groups, as entered in the Register. -/
  allocation : Allocation
  /-- Art. 10(1)(a): notified within the period. -/
  notifiedInTime : Bool
  /-- Art. 10(5): particulars correct. -/
  particularsCorrect : Bool
  /-- Art. 10(2): application submitted within the period. -/
  appliedInTime : Bool
  deriving DecidableEq, Repr

/-- Art. 10(5): a withdrawal Regulation is required. -/
def ExistingProduct.withdrawalRequired (p : ExistingProduct) : Bool :=
  !(p.notifiedInTime && p.particularsCorrect && p.appliedInTime)

/-- Art. 10(1) and Art. 11(2): an existing product may be marketed on day `d` (antibiotics
    other than coccidiostats and histomonostats only until 31 December 2005). -/
def ExistingProduct.mayBeMarketed (p : ExistingProduct) (d : Date) : Bool :=
  !p.withdrawalRequired
  && (!prohibitedAntibiotic p.substance p.allocation || decide (d ≤ antibioticLastDay))

/-- Art. 11(2): the last day of marketing precedes the deletion. -/
theorem antibioticLastDay_lt_deletion : antibioticLastDay < antibioticDeletion := by decide

/-- Art. 11(2): from 1 January 2006 there is no legal basis for an antibiotic other than a
    coccidiostat or histomonostat: no authorisation (Art. 5(4)), no existing-product status
    (Art. 11(2)) and no experimental use (Art. 3(2)). -/
theorem antibiotic_no_basis (s : Substance) (al : Allocation) (hs : s.isAntibiotic = true)
    (hc : al.onlyCoccidiostat = false) (d : Date) (hd : antibioticDeletion ≤ d) :
    (∀ r a, a.substance = s → a.allocation = al → grantable r a = false) ∧
    (∀ p : ExistingProduct, p.substance = s → p.allocation = al → p.mayBeMarketed d = false) ∧
    (∀ g sup, experimentAllowed s g sup = false) := by
  refine ⟨?_, ?_, ?_⟩
  · intro r a h1 h2
    exact antibiotic_never_authorised r a (by rw [h1]; exact hs) (by rw [h2]; exact hc)
  · intro p h1 h2
    have hp : prohibitedAntibiotic p.substance p.allocation = true := by
      simp [prohibitedAntibiotic, h1, h2, hs, hc]
    have hlt : antibioticLastDay.toDays < antibioticDeletion.toDays := antibioticLastDay_lt_deletion
    have hd' : antibioticDeletion.toDays ≤ d.toDays := hd
    have hn : decide (d ≤ antibioticLastDay) = false :=
      decide_eq_false (fun h => by
        have h' : d.toDays ≤ antibioticLastDay.toDays := h
        omega)
    simp [ExistingProduct.mayBeMarketed, hp, hn]
  · intro g sup
    simp [experimentAllowed, hs]

/-- Art. 10(1)(a): day number by which existing products had to be notified (one year from entry
    into force). -/
def notificationDeadline (hol : List Date) : Nat := periodEnd hol entryIntoForce (.years 1)

/-- Art. 10(1)(b): day number by which EFSA notifies the Commission, one year from the
    notification. -/
def efsaVerificationDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.years 1)

/-- Art. 10(2) and (7): day number by which an application for an existing product is due: one
    year before expiry of a limited authorisation under Directive 70/524/EEC, otherwise (no time
    limit, Directive 82/471/EEC, silage additives) seven years after entry into force. -/
def existingApplicationDeadline (hol : List Date) : Option Date → Nat
  | some exp => (oneYearBefore exp).toDays
  | none => periodEnd hol entryIntoForce (.years 7)

/-! ## Application, opinion and decision (Arts. 7 to 9) -/

/-- Art. 7(3): particulars and documents of the application. -/
inductive DossierItem where
  /-- Art. 7(3)(a). -/
  | nameAndAddress
  /-- Art. 7(3)(b): identification, classification proposal, specifications. -/
  | identification
  /-- Art. 7(3)(c): production, uses and methods of analysis. -/
  | methods
  /-- Art. 7(3)(d): studies under Art. 5(2) and (3). -/
  | studies
  /-- Art. 7(3)(e): proposed conditions, including labelling. -/
  | proposedConditions
  /-- Art. 7(3)(f): statement that three samples were sent to the reference laboratory. -/
  | samplesStatement
  /-- Art. 7(3)(g): proposal for post-market monitoring. -/
  | monitoringProposal
  /-- Art. 7(3)(h): summary. -/
  | summary
  /-- Art. 7(3)(i): GMO authorisation details. -/
  | gmoAuthorisation
  deriving DecidableEq, Repr

/-- Art. 7(3)(f): number of samples sent to the reference laboratory. -/
def samplesRequired : Nat := 3

/-- Art. 7(3)(g): a monitoring proposal is required for additives belonging to neither category
    (a) nor (b), and for GMO additives. -/
def monitoringRequired (al : Allocation) (gmo : Bool) : Bool :=
  !(al.categories.contains .technological || al.categories.contains .sensory) || gmo

/-- Art. 7(3): the particulars and documents required. -/
def requiredDossier (al : Allocation) (gmo : Bool) : List DossierItem :=
  [.nameAndAddress, .identification, .methods, .studies, .proposedConditions, .samplesStatement]
  ++ (if monitoringRequired al gmo then [.monitoringProposal] else [])
  ++ [.summary]
  ++ (if gmo then [.gmoAuthorisation] else [])

/-- Art. 7(3): the dossier is complete. -/
def dossierComplete (al : Allocation) (gmo : Bool) (submitted : List DossierItem) : Bool :=
  (requiredDossier al gmo).all submitted.contains

/-- Art. 7(2)(a): day number by which EFSA acknowledges receipt, 15 days from receipt. -/
def acknowledgementDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.days 15)

/-- Art. 8(1) and (2): day number by which EFSA gives its opinion: six months from receipt of a
    valid application, extended by the days during which supplementary information was sought. -/
def opinionDeadline (hol : List Date) (validReceipt : Date) (suspendedDays : Nat) : Nat :=
  periodEnd hol (validReceipt.addDays suspendedDays) (.months 6)

/-- Art. 8(1): a longer suspension never brings the opinion deadline forward. -/
theorem opinionDeadline_mono (hol : List Date) (r : Date) {k₁ k₂ : Nat} (h : k₁ ≤ k₂) :
    opinionDeadline hol r k₁ ≤ opinionDeadline hol r k₂ :=
  periodEnd_mono (Date.addDays_valid r k₁) (Date.addDays_valid r k₂) (Date.addDays_mono r h) hol _

/-- Art. 8(1): the extension has no upper limit in the text, so the deadline is unbounded. -/
theorem opinionDeadline_unbounded (hol : List Date) (r : Date) (n : Nat) :
    n < opinionDeadline hol r (n + 1) := by
  have h1 : ((r.addDays (n + 1)).addMonths 6).toDays ≤ periodEnd hol (r.addDays (n + 1)) (.months 6) :=
    lastDay_le_periodEnd hol _ (.months 6)
  have h2 := Date.toDays_le_addMonths (Date.addDays_valid r (n + 1)) 6
  have h3 : (r.addDays (n + 1)).toDays = r.toDays + (n + 1) := (Date.ofDays_spec _).2
  show n < periodEnd hol (r.addDays (n + 1)) (.months 6)
  omega

/-- Art. 8(4): elements of a favourable opinion. -/
inductive Element where
  /-- Art. 8(4)(a): name and address of the applicant. -/
  | applicant
  /-- Art. 8(4)(b): designation, categorisation, specification and method of analysis. -/
  | designation
  /-- Art. 8(4)(c): conditions, restrictions and post-market monitoring. -/
  | conditions
  /-- Art. 8(4)(d): additional labelling requirements. -/
  | labelling
  /-- Art. 8(4)(e) and Art. 9(7): maximum residue limits. -/
  | mrl
  /-- Art. 9(5): identification number. -/
  | identificationNumber
  /-- Art. 9(6): name of the holder. -/
  | holderName
  /-- Art. 9(6): unique identifier of the GMO. -/
  | gmoIdentifier
  deriving DecidableEq, Repr

/-- Art. 8(4): content of a favourable opinion; the MRL proposal is omitted where not necessary or
    already established. -/
def opinionElements (mrlProposalNeeded : Bool) : List Element :=
  [.applicant, .designation, .conditions, .labelling] ++ (if mrlProposalNeeded then [.mrl] else [])

/-- Art. 9(5) to (7): content of a Regulation granting authorisation. -/
def regulationElements (mrlProposed residuesDetrimental holderSpec gmo : Bool) : List Element :=
  [.designation, .conditions, .labelling]
  ++ (if mrlProposed || residuesDetrimental then [.mrl] else [])
  ++ [.identificationNumber]
  ++ (if holderSpec then [.holderName] else [])
  ++ (if gmo then [.gmoIdentifier] else [])

/-- Art. 9(5) and (6): the authorising Regulation names a person only when the authorisation is
    holder-specific. -/
theorem holderName_iff (m r g : Bool) (h : Bool) :
    Element.holderName ∈ regulationElements m r h g ↔ h = true := by
  cases m <;> cases r <;> cases h <;> cases g <;> decide

/-- Art. 9(1): day number by which the Commission prepares its draft, three months from receipt of
    the opinion, plus any extension. -/
def draftDeadline (hol : List Date) (opinionReceived : Date) (extensionDays : Nat) : Nat :=
  periodEnd hol (opinionReceived.addDays extensionDays) (.months 3)

/-- Art. 9(1): the draft is timely; an extension counts only in exceptionally complex cases. -/
def draftTimely (hol : List Date) (opinionReceived : Date) (exceptional : Bool)
    (extensionDays : Nat) (drafted : Date) : Bool :=
  decide (drafted.toDays ≤ draftDeadline hol opinionReceived (if exceptional then extensionDays else 0))

/-- Art. 9(1): outside exceptionally complex cases an extension is irrelevant. -/
theorem ordinary_no_extension (hol : List Date) (o d : Date) (k : Nat) :
    draftTimely hol o false k d = draftTimely hol o false 0 d := rfl

/-- Arts. 8(1) and 9(1): if EFSA delivers by day `t`, the Commission's draft is due no later than
    three months after `t`. -/
theorem draftDeadline_le_of_opinion_by (hol : List Date) (o : Date) {t : Nat}
    (h : o.toDays ≤ t) : draftDeadline hol o 0 ≤ periodEnd hol (Date.ofDays t) (.months 3) := by
  unfold draftDeadline
  refine periodEnd_mono (Date.addDays_valid o 0) (Date.ofDays_valid t) ?_ hol _
  show (o.addDays 0).toDays ≤ (Date.ofDays t).toDays
  have h1 : (o.addDays 0).toDays = o.toDays + 0 := (Date.ofDays_spec _).2
  have h2 := (Date.ofDays_spec t).2
  omega

/-- Arts. 8(1) and 9(1): with an on-time opinion, the draft is due at most three months after the
    six-month opinion deadline. -/
theorem draft_within_opinion_plus_three (hol : List Date) (r o : Date) (k : Nat)
    (h : o.toDays ≤ opinionDeadline hol r k) :
    draftDeadline hol o 0 ≤ periodEnd hol (Date.ofDays (opinionDeadline hol r k)) (.months 3) :=
  draftDeadline_le_of_opinion_by hol o h

/-! ## Validity, renewal and data protection (Arts. 9(8), 14 and 20) -/

/-- Art. 9(8) and Art. 14(1): end of the ten-year validity of an authorisation, or of a renewal,
    taking effect on `start`. -/
def expiry (start : Date) : Date := start.addMonths 120

/-- Art. 14(1): last day for a renewal application, one year before expiry. -/
def renewalDeadline (exp : Date) : Date := oneYearBefore exp

/-- Helper for Art. 14(1): the expiry year is ten years after the start year. -/
theorem expiry_year {g : Date} (hg : g.Valid) : (expiry g).year = g.year + 10 := by
  have := hg.2.1
  have := hg.2.2.1
  simp only [expiry, Date.addMonths]
  omega

/-- Art. 14(1): the renewal deadline falls before expiry. -/
theorem renewalDeadline_lt_expiry {g : Date} (hg : g.Valid) :
    renewalDeadline (expiry g) < expiry g := by
  have hv : (expiry g).Valid := Date.addMonths_valid hg 120
  have h1 := hg.1
  exact oneYearBefore_lt hv (by rw [expiry_year hg]; omega)

/-- Art. 14(1): the renewal deadline falls after the authorisation (nine years later). -/
theorem start_lt_renewalDeadline {g : Date} (hg : g.Valid) : g < renewalDeadline (expiry g) := by
  have hv : (expiry g).Valid := Date.addMonths_valid hg 120
  have hy := expiry_year hg
  have h0 := hg.1
  show g.toDays < (oneYearBefore (expiry g)).toDays
  apply Date.toDays_lt_of_key_lt hg (oneYearBefore_valid hv (by rw [hy]; omega))
  have h1 := hg.2.2.1
  have h2 := hg.2.2.2.2
  have h3 := daysInMonth_le g.year g.month
  simp only [oneYearBefore, Date.key]
  rw [hy]
  omega

/-- Arts. 9(8) and 14: an authorisation, with any renewal application. -/
structure Authorisation where
  /-- Art. 9(8): date of authorisation (or of the last renewal). -/
  start : Date
  /-- Art. 14(1): date on which a renewal application was sent, if any. -/
  renewalLodged : Option Date
  /-- Art. 14(4): the Commission has decided on the renewal. -/
  renewalDecided : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1): the renewal application was lodged in time. -/
def Authorisation.renewalInTime (a : Authorisation) : Bool :=
  match a.renewalLodged with
  | some l => decide (l ≤ renewalDeadline (expiry a.start))
  | none => false

/-- Art. 9(8) and Art. 14(4): the authorisation is valid on day `d`, including the automatic
    extension where no decision is taken for reasons beyond the applicant's control. -/
def Authorisation.validOn (a : Authorisation) (beyondControl : Bool) (d : Date) : Bool :=
  decide (a.start ≤ d)
  && (decide (d ≤ expiry a.start) || (beyondControl && !a.renewalDecided && a.renewalInTime))

/-- Art. 9(8): valid on every day of the ten years. -/
theorem validOn_within (a : Authorisation) (b : Bool) (d : Date) (h1 : a.start ≤ d)
    (h2 : d ≤ expiry a.start) : a.validOn b d = true := by
  simp [Authorisation.validOn, h1, h2]

/-- Art. 14(4): a timely renewal application held up beyond the applicant's control keeps the
    authorisation valid until the decision. -/
theorem validOn_extended (a : Authorisation) (d : Date) (h1 : a.start ≤ d)
    (hi : a.renewalInTime = true) (hd : a.renewalDecided = false) : a.validOn true d = true := by
  simp [Authorisation.validOn, h1, hi, hd]

/-- Art. 14(4): without an application there is no extension after expiry. -/
theorem no_application_no_extension (a : Authorisation) (b : Bool) (d : Date)
    (hn : a.renewalLodged = none) (h : expiry a.start < d) : a.validOn b d = false := by
  have h' : decide (d ≤ expiry a.start) = false :=
    decide_eq_false (fun hle => by
      have x : d.toDays ≤ (expiry a.start).toDays := hle
      have y : (expiry a.start).toDays < d.toDays := h
      omega)
  simp [Authorisation.validOn, Authorisation.renewalInTime, hn, h']

/-- Art. 14(1): who may apply for renewal (holder-specific authorisations: the holder or his
    successors; others: any first placer or interested party). -/
def mayApplyForRenewal (holderSpec : Bool) : FirstPlacer → Bool
  | .holder | .successor => true
  | .writtenAuthority | .other => !holderSpec

/-- Art. 14(2): particulars of a renewal application. -/
def renewalParticulars (monitoringImposed : Bool) : List String :=
  ["copy of the authorisation"]
  ++ (if monitoringImposed then ["post-market monitoring report"] else [])
  ++ ["new safety information"]

/-- Art. 20(1) and (2): end of data protection, ten years from authorisation plus one year per
    minor species with a use extension authorisation. -/
def protectionEnd (authorised : Date) (minorSpecies : Nat) : Date :=
  authorised.addMonths (12 * (10 + minorSpecies))

/-- Art. 20(3): kinds of data, for the Commission's disclosure power. -/
inductive DataKind where
  /-- Toxicological tests on vertebrates. -/
  | vertebrateToxicology
  /-- Other scientific data and information. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 20: data of a previous applicant may be used for another applicant on day `d` (agreement,
    Commission disclosure for vertebrate tests, or expiry of protection under Art. 20(4)). -/
def dataUsable (authorised : Date) (minorSpecies : Nat) (k : DataKind) (agreed disclosed : Bool)
    (d : Date) : Bool :=
  agreed || (k == .vertebrateToxicology && disclosed) || decide (protectionEnd authorised minorSpecies < d)

/-- Art. 20(2): each minor species extension lengthens protection. -/
theorem protectionEnd_mono {a : Date} (ha : a.Valid) {m₁ m₂ : Nat} (h : m₁ ≤ m₂) :
    protectionEnd a m₁ ≤ protectionEnd a m₂ :=
  addMonths_le_of_le ha (by omega)

/-- Art. 20(2): one more minor species strictly lengthens protection. -/
theorem protectionEnd_succ {a : Date} (ha : a.Valid) (m : Nat) :
    protectionEnd a m < protectionEnd a (m + 1) :=
  addMonths_lt_of_lt ha (by omega)

/-- Arts. 9(8) and 20(1): data protection lasts at least as long as the first authorisation. -/
theorem expiry_le_protectionEnd {a : Date} (ha : a.Valid) (m : Nat) :
    expiry a ≤ protectionEnd a m :=
  addMonths_le_of_le ha (by omega)

/-! ## Supervision, modification and review (Arts. 12, 13, 18 and 19) -/

/-- Art. 12(2): duties of the holder. -/
def holderCompliant (monitoringImposed monitoringReported newInfoCommunicated
    thirdCountryBansReported : Bool) : Bool :=
  (!monitoringImposed || monitoringReported) && newInfoCommunicated && thirdCountryBansReported

/-- Art. 13: measures on an authorisation. -/
inductive Measure where
  /-- Modification. -/
  | modification
  /-- Suspension. -/
  | suspension
  /-- Revocation. -/
  | revocation
  deriving DecidableEq, Repr

/-- Art. 13 with Art. 4(2): grounds for a measure. -/
inductive Ground where
  /-- Art. 13(1) and (2): EFSA opinion that the authorisation no longer meets the conditions. -/
  | conditionsNoLongerMet
  /-- Art. 13(2) and Art. 4(2): emergency measures under Arts. 53 and 54 of Regulation 178/2002. -/
  | emergency
  /-- Art. 13(3): application of the holder to change the terms. -/
  | holderApplication
  /-- No ground under the Regulation. -/
  | none
  deriving DecidableEq, Repr

/-- Arts. 4(2) and 13: a measure is available on the ground. -/
def measureAvailable : Ground → Measure → Bool
  | .conditionsNoLongerMet, _ => true
  | .emergency, _ => true
  | .holderApplication, .modification => true
  | _, _ => false

/-- Art. 13(3) and (5): a modification on the holder's application must satisfy Arts. 5 to 9 for
    the new terms. -/
def modificationGranted (newTerms : Application) : Bool :=
  measureAvailable .holderApplication .modification && grantable .modification newTerms

/-- Art. 13(3): a holder's application cannot lead to suspension or revocation. -/
theorem holder_no_revocation : measureAvailable .holderApplication .revocation = false ∧
    measureAvailable .holderApplication .suspension = false := ⟨rfl, rfl⟩

/-- Art. 13(5) with Art. 5(4): a modification cannot extend an authorisation to an antibiotic
    other than a coccidiostat or histomonostat. -/
theorem modification_no_antibiotic (a : Application) (hs : a.substance.isAntibiotic = true)
    (hc : a.allocation.onlyCoccidiostat = false) : modificationGranted a = false := by
  simp [modificationGranted, antibiotic_never_authorised .modification a hs hc]

/-- Art. 18(3) (partly): items EFSA may additionally treat as confidential. -/
inductive ConfidentialItem where
  /-- Art. 18(3)(a): study plan for efficacy studies. -/
  | efficacyStudyPlan
  /-- Art. 18(3)(b): impurity specifications; `adverse` for impurities with adverse effects. -/
  | impuritySpecification (adverse : Bool)
  deriving DecidableEq, Repr

/-- Art. 18(3): confidential treatment if disclosure is shown to harm the applicant to a
    significant degree, never for impurities with adverse effects. -/
def mayTreatConfidential (i : ConfidentialItem) (significantHarm : Bool) : Bool :=
  significantHarm && match i with
    | .efficacyStudyPlan => true
    | .impuritySpecification adverse => !adverse

/-- Art. 19: who may ask the Commission to review an act or omission of EFSA. -/
inductive Requester where
  /-- A Member State. -/
  | memberState
  /-- A person directly and individually concerned. -/
  | directlyConcerned
  /-- Any other person. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 19, first paragraph. -/
def Requester.mayRequest : Requester → Bool
  | .other => false
  | _ => true

/-- Art. 19, second paragraph: day number by which a review request is due, two months from
    awareness. -/
def reviewRequestDeadline (hol : List Date) (aware : Date) : Nat := periodEnd hol aware (.months 2)

/-- Art. 19, third paragraph: day number by which the Commission decides, two months from the
    request. -/
def reviewDecisionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 2)

/-! ## Labelling and packaging (Art. 16, Annexes III and IV) -/

/-- Art. 16, Annex III and Annex IV point 4: particulars on the label. -/
inductive Particular where
  /-- Art. 16(1)(a): specific name preceded by the functional group. -/
  | nameWithGroup
  /-- Art. 16(1)(b): person responsible. -/
  | responsiblePerson
  /-- Art. 16(1)(c): net weight or volume. -/
  | netQuantity
  /-- Art. 16(1)(d): approval number of the establishment, where appropriate. -/
  | approvalNumber
  /-- Art. 16(1)(e): directions for use, safety recommendations, species and categories. -/
  | directionsAndSafety
  /-- Art. 16(1)(f): identification number. -/
  | identificationNumber
  /-- Art. 16(1)(g): batch reference number and date of manufacture. -/
  | batchAndDate
  /-- Annex III, 1(a), (c), (d): expiry date of the guarantee or storage life. -/
  | expiryOrStorageLife
  /-- Annex III, 1(a), (c): directions for use. -/
  | directionsForUse
  /-- Annex III, 1(a): concentration. -/
  | concentration
  /-- Annex III, 1(b): specific name of the active components by enzyme activity. -/
  | enzymeName
  /-- Annex III, 1(b): International Union of Biochemistry number. -/
  | iubNumber
  /-- Annex III, 1(b): units of activity instead of concentration. -/
  | unitsOfActivity
  /-- Annex III, 1(c): strain identification number. -/
  | strainNumber
  /-- Annex III, 1(c): colony-forming units per gram. -/
  | cfuPerGram
  /-- Annex III, 1(d), (e): active substance level. -/
  | activeSubstanceLevel
  /-- Annex III, 1(f): incorporation rate in premixtures. -/
  | incorporationRate
  /-- Annex III, 2(a)(i): technological additives with maximum levels in a preparation. -/
  | preparationTechAdditive
  /-- Art. 16(4): the word "premixture". -/
  | premixtureWord
  /-- Annex IV point 4: "of silage additives" after "PREMIXTURE". -/
  | silageWording
  /-- Art. 16(4): carriers that are feed materials. -/
  | carriers
  /-- Art. 16(4): moisture content where water is the carrier. -/
  | moistureContent
  deriving DecidableEq, Repr

/-- Annex III: facts about a contained additive. -/
structure LabelledAdditive where
  /-- Its categories. -/
  categories : List Category
  /-- Annex III, 1(b): an enzyme. -/
  enzyme : Bool
  /-- Annex III, 1(c): a micro-organism. -/
  microorganism : Bool
  /-- Annex III, 1(e) and (f), Art. 16(2): a flavouring compound. -/
  flavouring : Bool
  /-- Annex III, 2(a): a preparation containing a technological additive with a maximum level. -/
  preparationWithLimitedTech : Bool
  /-- Annex I, 1(k) and Annex IV point 4: a silage additive. -/
  silage : Bool
  deriving DecidableEq, Repr

/-- Annex III: additional particulars for an additive (`inPremixture` for point 1(f)). -/
def annexIII (x : LabelledAdditive) (inPremixture : Bool) : List Particular :=
  let has := fun c => x.categories.contains c
  (if x.enzyme then [.expiryOrStorageLife, .directionsForUse, .enzymeName, .iubNumber,
      .unitsOfActivity]
   else if has .zootechnical || has .coccidiostats then
     [.expiryOrStorageLife, .directionsForUse, .concentration]
   else [])
  ++ (if x.microorganism then [.expiryOrStorageLife, .directionsForUse, .strainNumber, .cfuPerGram]
      else [])
  ++ (if has .nutritional then [.activeSubstanceLevel, .expiryOrStorageLife] else [])
  ++ (if (has .technological || has .sensory) && !x.flavouring then [.activeSubstanceLevel] else [])
  ++ (if x.flavouring && inPremixture then [.incorporationRate] else [])
  ++ (if x.preparationWithLimitedTech && (has .technological || has .sensory || has .nutritional)
      then [.preparationTechAdditive] else [])

/-- Art. 16: a package placed on the market. -/
structure Package where
  /-- Art. 16(4): a premixture. -/
  premixture : Bool
  /-- The additives contained. -/
  additives : List LabelledAdditive
  /-- Art. 16(1)(d): an approval number applies. -/
  approvalApplicable : Bool
  /-- Art. 16(4): a feed material is used as carrier. -/
  feedMaterialCarrier : Bool
  /-- Art. 16(4): water is used as carrier. -/
  waterCarrier : Bool
  deriving DecidableEq, Repr

/-- Art. 16(1) and (3): particulars for each contained additive; in a premixture, points (b),
    (d), (e) and (g) are not given per additive. -/
def perAdditiveRequired (p : Package) (x : LabelledAdditive) : List Particular :=
  (if p.premixture then [.nameWithGroup, .netQuantity, .identificationNumber]
   else [.nameWithGroup, .responsiblePerson, .netQuantity, .directionsAndSafety,
     .identificationNumber, .batchAndDate] ++ (if p.approvalApplicable then [.approvalNumber] else []))
  ++ annexIII x p.premixture

/-- Art. 16(1), (4) and Annex IV point 4: particulars given once for a premixture. -/
def packageRequired (p : Package) : List Particular :=
  if p.premixture then
    [.responsiblePerson, .directionsAndSafety, .batchAndDate, .premixtureWord]
    ++ (if p.approvalApplicable then [.approvalNumber] else [])
    ++ (if p.additives.any (·.silage) then [.silageWording] else [])
    ++ (if p.feedMaterialCarrier then [.carriers] else [])
    ++ (if p.waterCarrier then [.moistureContent] else [])
  else []

/-- Art. 16: a label. -/
structure Label where
  /-- Particulars given for the package as a whole. -/
  general : List Particular
  /-- Particulars given for each additive, in the order of `Package.additives`. -/
  perAdditive : List (List Particular)
  /-- Art. 16(1): in the national language or languages of the Member State of marketing. -/
  nationalLanguage : Bool
  /-- Art. 16(1): conspicuous, clearly legible and indelible. -/
  legible : Bool
  /-- Art. 16(1): the person responsible is established in the Union. -/
  responsibleInEU : Bool
  /-- Art. 16(5): closed package whose fastener is damaged on opening. -/
  tamperEvident : Bool
  deriving DecidableEq, Repr

/-- Art. 16: the label and packaging comply. -/
def labelCompliant (p : Package) (l : Label) : Bool :=
  l.nationalLanguage && l.legible && l.responsibleInEU && l.tamperEvident
  && (packageRequired p).all l.general.contains
  && l.perAdditive.length == p.additives.length
  && (p.additives.zip l.perAdditive).all (fun xl => (perAdditiveRequired p xl.1).all xl.2.contains)

/-- Art. 16(4): a premixture label always bears the word "premixture". -/
theorem premixtureWord_required (p : Package) (h : p.premixture = true) :
    Particular.premixtureWord ∈ packageRequired p := by
  simp [packageRequired, h]

/-- Art. 16(5): no compliant label without tamper-evident packaging. -/
theorem tamper_required (p : Package) (l : Label) (h : l.tamperEvident = false) :
    labelCompliant p l = false := by
  simp [labelCompliant, h]

/-- Annex III, 1(a): a zootechnical additive's label always shows an expiry date or storage
    life. -/
theorem zootechnical_expiry (x : LabelledAdditive) (b : Bool)
    (h : x.categories.contains .zootechnical = true) :
    Particular.expiryOrStorageLife ∈ annexIII x b := by
  have hm : Category.zootechnical ∈ x.categories := by simpa using h
  cases he : x.enzyme <;> simp [annexIII, he, hm]

/-- Art. 16(2): the list of flavouring compounds may be replaced by "mixture of flavouring
    compounds" unless one of them is subject to a quantitative limitation. -/
def mayUseFlavouringMixtureWording (quantitativelyLimited : List Bool) : Bool :=
  !quantitativelyLimited.any id

/-- Annex IV point 1: added and naturally present quantities together do not exceed the maximum
    level of the authorisation (same unit, for example mg/kg). -/
def withinMaximum (added natural maximum : Nat) : Bool := decide (added + natural ≤ maximum)

/-- Annex IV point 1: a feed material richer in the element leaves less room for the additive. -/
theorem withinMaximum_antitone (a n₁ n₂ m : Nat) (h : n₁ ≤ n₂) (hw : withinMaximum a n₂ m = true) :
    withinMaximum a n₁ m = true := by
  simp only [withinMaximum, decide_eq_true_eq] at *
  omega

/-- Art. 3(4) and Annex IV point 2: mixing for direct sale needs no specific authorisation if
    each additive's conditions are met and the components are compatible. -/
def mixingAllowed (eachConditionsMet : List Bool) (compatible : Bool) : Bool :=
  eachConditionsMet.all id && compatible

/-- Art. 3(1): placing on the market, processing or use is lawful only if covered by an
    authorisation, the conditions of use are met and the labelling complies. -/
def mayPlaceOnMarket (authorised conditionsOfUse labellingCompliant : Bool) : Bool :=
  authorised && conditionsOfUse && labellingCompliant

/-! ## Delegated acts, repeals and transitional measures (Arts. 21a, 23 and 25) -/

/-- Art. 21a(2): start of the delegation, 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 21a(2): end of the five-year delegation period after `k` tacit extensions. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 21a(2): report due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 21a(2): Parliament or Council opposes an extension three months before the end. -/
def oppositionDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 21a(2): report, then opposition deadline, then end of the period. -/
theorem delegation_order (k : Nat) :
    delegationReportDue k < oppositionDue k ∧ oppositionDue k < delegationPeriodEnd k := by
  have hv : delegationStart.Valid := by decide
  exact ⟨addMonths_lt_of_lt hv (by omega), addMonths_lt_of_lt hv (by omega)⟩

/-- Art. 21a(6): day number at which the objection period ends, two months from notification,
    extended by two months on the initiative of Parliament or Council. -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 21a(6): a delegated act enters into force if no objection is expressed and the period
    has expired or both institutions said they will not object. -/
def delegatedActInForce (objection periodExpired bothWaived : Bool) : Bool :=
  !objection && (periodExpired || bothWaived)

/-- Art. 23(1) and (3) (partly): Directives 70/524/EEC and 87/153/EEC are repealed from the date
    of application of this Regulation. -/
def repealDate : Date := application

/-- Art. 23(1): Art. 16 of Directive 70/524/EEC survives until Directive 79/373/EEC is revised. -/
def dir70_524Art16InForce (dir79_373Revised : Bool) : Bool := !dir79_373Revised

/-- Art. 25(1): regime of an application pending under Directive 70/524/EEC. -/
inductive PendingRegime where
  /-- Treated as an application under Art. 7. -/
  | art7
  /-- Still treated under Art. 4 of Directive 70/524/EEC. -/
  | dir70_524
  deriving DecidableEq, Repr

/-- Art. 25(1): an application lodged before the date of application goes to Art. 7 unless the
    initial comments were already forwarded to the Commission. -/
def pendingRegime (commentsForwarded : Bool) : PendingRegime :=
  if commentsForwarded then .dir70_524 else .art7

/-- Art. 25(2): Chapter III labelling applies to products manufactured and labelled (or imported
    and put into circulation) on or after the date of application. -/
def chapterIIIApplies (labelledOrCirculated : Date) : Bool := decide (application ≤ labelledOrCirculated)

end EuLaw.Agriculture.FeedAdditives
