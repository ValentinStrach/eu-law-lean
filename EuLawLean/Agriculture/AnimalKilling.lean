import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Protection of animals at the time of killing, Regulation (EC) No 1099/2009

Council Regulation (EC) No 1099/2009 of 24 September 2009 on the protection of animals at the
time of killing (OJ L 303, 18.11.2009, p. 1), ELI <http://data.europa.eu/eli/reg/2009/1099/oj>.
Version used: consolidated text 02009R1099-20260806, retrieved from CELLAR in December 2026,
which includes M1 Regulation (EU) 2017/625 (Art. 2(q) replaced, Art. 22 deleted), M2
Implementing Regulation (EU) 2018/723 (Annex I, Table 3 and point 10, low atmospheric pressure
stunning), M3 Implementing Regulation (EU) 2026/1734 (Annex I, non-penetrative captive bolt and
nitrogen high expansion foam), and corrigendum C1 (OJ L 137, 24.5.2017, p. 40). CELLAR records
no amending act after M3. Pending proposals were not checked against their text; none is
modelled.

## Checked figures and rules
* Art. 1(1): killing of animals bred or kept for the production of food, wool, skin, fur or
  other products, killing for depopulation and related operations; for fish only Art. 3(1).
  Art. 1(2): Chapter II except Art. 3(1) and (2), Chapter III and Chapter IV except Art. 19 do
  not apply to emergency killing outside a slaughterhouse, or where compliance would result in
  an immediate and serious risk for human health or safety. Art. 1(3): out of scope are
  killings during scientific experiments under supervision, hunting or recreational fishing,
  cultural or sporting events, and poultry, rabbits and hares slaughtered outside a
  slaughterhouse by their owner for private domestic consumption.
* Art. 2: (c) "animal" is any vertebrate except reptiles and amphibians; (f) stunning;
  (j) slaughtering is killing for human consumption; (k) slaughterhouse is an establishment
  for slaughtering terrestrial animals within the scope of Regulation (EC) No 853/2004;
  (n) depopulation.
* Art. 3(1): animals are spared any avoidable pain, distress or suffering (only as a regime
  marker here).
* Art. 4(1): animals are killed only after stunning under Annex I; simple stunning (methods not
  resulting in instantaneous death) is followed as quickly as possible by a procedure ensuring
  death. Art. 4(4): Art. 4(1) does not apply to animals subject to particular methods of
  slaughter prescribed by religious rites, provided the slaughter takes place in a
  slaughterhouse.
* Art. 5(2): systematic checks for animals slaughtered without prior stunning under Art. 4(4).
* Art. 7(2): certificate of competence for the slaughter operations (a) to (g), (g) being
  slaughter under Art. 4(4); Art. 7(3): killing of fur animals in the presence and under the
  direct supervision of a certificate holder.
* Art. 9(1) and Art. 17(5): records kept for at least one year.
* Art. 10: only Arts. 3(1), 4(1) and 7(1) apply to slaughtering, other than poultry, rabbits and
  hares, outside a slaughterhouse by the owner for private domestic consumption; for animals
  other than poultry, rabbits, hares, pigs, sheep and goats, Art. 15(3) and Annex III points
  also apply. Art. 11: only Arts. 3(1), 4(1) and 7(1) for on-farm slaughter of poultry, rabbits
  and hares for direct supply of small quantities, up to a maximum number to be set under
  Art. 25(2); above it Chapters II and III apply.
* Art. 15(2): animals killed under Art. 4(4) without prior stunning are individually
  restrained, ruminants mechanically; bovine inversion systems only for Art. 4(4) slaughter and
  with a device restricting lateral and vertical head movement, adjustable to the animal's size.
  Art. 15(3): suspending or hoisting conscious animals, mechanical clamping or tying of legs or
  feet, severing the spinal cord, and non-stunning electric immobilisation are prohibited;
  (a) and (b) do not apply to poultry shackles.
* Art. 17(1) to (5): animal welfare officer for each slaughterhouse, holding a certificate for
  all operations there. Art. 17(6): not applicable to slaughterhouses slaughtering less than
  1 000 livestock units of mammals or 150 000 birds or rabbits per year; conversion rates
  (a) adult bovine animals and equidae 1, (b) other bovine animals 0.50, (c) pigs over 100 kg
  live weight 0.20, (d) other pigs 0.15, (e) sheep and goats 0.10, (f) lambs, kids and piglets
  of less than 15 kg live weight 0.05.
* Art. 18(1): action plan before the commencement of a depopulation operation. Art. 18(3):
  derogations in exceptional circumstances where compliance is likely to affect human health or
  significantly slow down eradication of a disease. Art. 18(4): report by 30 June each year on
  the previous year's operations, with the items (a) to (e).
* Art. 21(3): certificates indicate the categories of animals, type of equipment and operations.
  Art. 21(4): mutual recognition. Art. 21(5): temporary certificates (registration in a course,
  direct supervision by a holder, validity not exceeding three months, declaration of no earlier
  temporary certificate of the same scope or inability to take the examination). Art. 21(6):
  declaration of no serious infringement in the three years preceding the application.
* Art. 22 was deleted by Regulation (EU) 2017/625.
* Art. 26(1): national rules for more extensive protection in force at entry into force may be
  maintained. Art. 26(2): new stricter national rules only for (a) killing outside a
  slaughterhouse, (b) farmed game including reindeer, (c) slaughter under Art. 4(4). Art. 26(3):
  stricter measures on Annex I stunning methods are notified; the Commission refers them to the
  committee within 1 month (computed under Regulation 1182/71) and they are approved or
  rejected. Art. 26(4): a Member State may not
  prohibit or impede the circulation of products from animals killed in another Member State on
  the ground that its stricter national rules were not followed.
* Art. 29(1): until 8 December 2019, Art. 14(1) applies only to new slaughterhouses, layouts,
  constructions or equipment not in operation before 1 January 2013. Art. 29(2): until
  8 December 2015, simplified certificates for persons with at least three years of relevant
  professional experience.
* Art. 30: entry into force on the 20th day following publication (8 December 2009); applies
  from 1 January 2013.
* Annex I, Chapter I: penetrative captive bolt and head-only electrical stunning are simple
  stunning for all species; head-to-body electrical stunning is simple stunning in case of
  slaughter; maceration and lethal injection are for situations other than slaughter.
  Chapter II, point 3: cervical dislocation and percussive blow to the head only where no other
  method is available and in slaughterhouses only as back-up; at most seventy animals per person
  per day by manual cervical dislocation or percussive blow; manual cervical dislocation not
  above three kg live weight. Point 4.2: head-only minimum currents 1.28 A (bovine 6 months or
  older), 1.25 A (bovine under 6 months), 1.00 A (sheep and goats), 1.30 A (pigs), 240 mA
  (chickens), 400 mA (turkeys). Point 5.1: head-to-body 1 A for sheep and goats, 1.30 A for
  pigs. Point 6.3 and Table 2: waterbath minimum currents and at least four seconds of exposure.
  Point 7: at least 80 % carbon dioxide for pigs, mustelids and chinchillas.

## Case law (operative parts and cited paragraphs read on CELLAR in this run)
* C-426/16, Liga van Moskeeën en Islamitische Organisaties Provincie Antwerpen and Others,
  29 May 2018, EU:C:2018:335: examination disclosed nothing affecting the validity of Art. 4(4)
  read with Art. 2(k); the obligation to slaughter in an approved slaughterhouse satisfying
  Regulation 853/2004 organises the freedom of ritual slaughter technically and applies
  neutrally (paras 58 and 61).
* C-497/17, Œuvre d'assistance aux bêtes d'abattoirs, 26 February 2019, EU:C:2019:137:
  Regulation 834/2007 (Art. 3 and Art. 14(1)(b)(viii)) read with Art. 13 TFEU does not authorise
  the EU organic logo of Art. 57 of Regulation 889/2008 on products from animals slaughtered by
  religious rites without prior stunning under Art. 4(4) of Regulation 1099/2009 (para 52).
* C-336/19, Centraal Israëlitisch Consistorie van België and Others, 17 December 2020,
  point (c) of Art. 26(2), first subparagraph, read with Art. 13 TFEU and
  Art. 10(1) of the Charter, does not preclude national legislation requiring, in ritual
  slaughter, a reversible stunning procedure which cannot result in death (operative part 1);
  Art. 26(2)(c) is valid (operative part 2). Member States may impose prior stunning also for
  ritual slaughter, subject to respecting the Charter (para 48); Art. 26(4) keeps the
  circulation of products from ritual slaughter in other Member States open (paras 46, 78).

## Assumptions
* Art. 1(2) is applied before Art. 10 and Art. 11: an emergency killing outside a slaughterhouse
  is in the emergency regime whoever performs it.
* Art. 4(4) is available only in the full regime: Arts. 10 and 11 apply Art. 4(1) alone, and
  their slaughter takes place outside a slaughterhouse in any case.
* "Slaughterhouse" (Art. 2(k)) is an input: whether the site is an establishment within the
  scope of Regulation 853/2004 (approved, as C-426/16 reads it). A temporary site outside that
  scope is not a slaughterhouse.
* Art. 7(2) certificates are required for slaughter operations in the full regime only.
* Art. 11 applies only to poultry, rabbits and hares; its maximum number is a parameter, since
  the Regulation leaves it to an implementing act.
* Art. 17(6): the officer is required if either threshold is reached; birds and rabbits are
  summed; mammals without a conversion rate (Art. 17(6)(a) to (f)) are not modelled; animals
  under 15 kg fall under point (f) in preference to (d) and (e). Livestock units are counted
  in hundredths.
* Art. 18(1): the action plan date must be on or before the commencement date. Art. 18(4):
  "by 30 June" is 30 June of the year following the operations, with no roll-over to a working
  day.
* Art. 21(6): an infringement counts if it falls within the 36 months before the application
  date (inclusive of the infringement date, exclusive of the same date three years later).
* Art. 26: the national overlay assumes the national rule is lawful; Charter compliance
  (C-336/19, para 48) is an input, not computed. Notification to the Commission is a duty, not a
  validity condition. A rule in force on the date of entry into force qualifies under Art. 26(1).
* Art. 29: "until" a date is read as "before" that date.
* Annex I, Table 2 of point 6.3: at exactly 400 Hz the band "from 400 to 1 500 Hz" applies; no
  current is set above 1 500 Hz.
* C-497/17 is modelled for Regulation 834/2007 only; whether it carries over to Regulation
  (EU) 2018/848 is not decided here.
-/

namespace EuLaw.Agriculture.AnimalKilling

open EuLaw.Time

/-! ## Dates (Arts. 29 and 30) -/

/-- Art. 30: publication in the Official Journal (OJ L 303, 18.11.2009). -/
def published : Date := ⟨2009, 11, 18⟩

/-- Art. 30, first paragraph: entry into force on the 20th day following publication. -/
def entryIntoForceDate : Date := ⟨2009, 12, 8⟩

/-- Art. 30: entry into force computed with the Official Journal rules is 8 December 2009. -/
theorem entry_into_force :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForceDate := by
  decide

/-- Art. 30, second paragraph: the Regulation applies from 1 January 2013. -/
def applicationDate : Date := ⟨2013, 1, 1⟩

/-- Art. 29(1): end of the transitional period for Art. 14(1). -/
def art29_1End : Date := ⟨2019, 12, 8⟩

/-- Art. 29(2): end of the simplified procedure for certificates of competence. -/
def art29_2End : Date := ⟨2015, 12, 8⟩

/-- Arts. 29 and 30: the dates are in order. -/
theorem dates_ordered :
    entryIntoForceDate < applicationDate ∧ applicationDate < art29_2End ∧
      art29_2End < art29_1End := by
  decide

/-! ## Scope (Arts. 1, 2, 10, 11) -/

/-- Art. 2(c), Art. 17(6) and Art. 26(2)(b): categories of animals used in the model. -/
inductive Species where
  | bovine | ovine | caprine | porcine | equine
  | poultry | rabbit | hare
  | furAnimal | farmedGame | fish
  | otherVertebrate
  | reptileOrAmphibian
  deriving DecidableEq, Repr

/-- Art. 1(3)(b) and Art. 11: poultry, rabbits and hares. -/
def Species.isPoultryRabbitHare : Species → Bool
  | .poultry | .rabbit | .hare => true
  | _ => false

/-- Art. 15(2): ruminants (bovine, ovine and caprine animals; farmed game is not counted). -/
def Species.isRuminant : Species → Bool
  | .bovine | .ovine | .caprine => true
  | _ => false

/-- Art. 1(1) and Art. 1(3)(a): the activity in which the animal is killed. -/
inductive Activity where
  /-- Art. 1(1): animals bred or kept for food, wool, skin, fur or other products. -/
  | production
  /-- Art. 1(1) and Art. 2(n): depopulation under the supervision of the competent authority. -/
  | depopulation
  /-- Art. 1(3)(a)(i): scientific experiments under the supervision of a competent authority. -/
  | scientificExperiment
  /-- Art. 1(3)(a)(ii): hunting or recreational fishing. -/
  | huntingOrRecreationalFishing
  /-- Art. 1(3)(a)(iii) and Art. 2(h): cultural or sporting events. -/
  | culturalOrSportingEvent
  /-- Art. 1(1): animals not bred or kept for production and not depopulated. -/
  | notBredOrKept
  deriving DecidableEq, Repr

/-- Art. 1(1) and Art. 1(3)(a): activities within the scope. -/
def Activity.inScope : Activity → Bool
  | .production | .depopulation => true
  | _ => false

/-- Arts. 1, 2(k), 10 and 11: where and by whom the animal is killed. -/
inductive Setting where
  /-- Art. 2(k): an establishment within the scope of Regulation 853/2004. -/
  | slaughterhouse
  /-- Art. 11: on the farm, for direct supply of small quantities by the producer. -/
  | onFarmDirectSupply
  /-- Art. 1(3)(b) and Art. 10: outside a slaughterhouse by the owner, or a person under the
  owner's responsibility and supervision, for private domestic consumption. -/
  | ownerPrivateConsumption
  /-- Any other place outside a slaughterhouse (farm, fur farm, depopulation site). -/
  | otherOutsideSlaughterhouse
  deriving DecidableEq, Repr

/-- Art. 2(k) as read in C-426/16: a site is a slaughterhouse only if it falls within the scope
of Regulation 853/2004; a temporary site outside that scope is another place. -/
def siteSetting (withinReg853 : Bool) : Setting :=
  if withinReg853 then .slaughterhouse else .otherOutsideSlaughterhouse

/-- Arts. 1, 2, 4, 10 and 11: the facts of a killing. -/
structure KillingCase where
  /-- Art. 2(c): the animal. -/
  species : Species
  /-- Art. 1(1) and (3)(a): the activity. -/
  activity : Activity
  /-- Arts. 2(k), 10 and 11: the setting. -/
  setting : Setting
  /-- Art. 2(j): the animal is intended for human consumption (slaughtering). -/
  humanConsumption : Bool
  /-- Art. 2(d): emergency killing. -/
  emergency : Bool
  /-- Art. 1(2): compliance would result in an immediate and serious risk for human health or
  safety. -/
  seriousRiskToHumans : Bool
  /-- Art. 4(4): the animal is subject to a particular method of slaughter prescribed by a
  religious rite (Art. 2(g)). -/
  religiousRite : Bool
  /-- Art. 11(1): number of animals slaughtered on the farm (per the implementing measure). -/
  onFarmNumber : Nat
  deriving DecidableEq, Repr

/-- Arts. 1, 10 and 11: the set of provisions that applies to a killing. -/
inductive Regime where
  /-- Art. 1(1), Art. 1(3) and Art. 2(c): outside the Regulation. -/
  | outOfScope
  /-- Art. 1(1), second subparagraph: fish, only Art. 3(1). -/
  | fishArt3_1
  /-- Art. 1(2): emergency killing outside a slaughterhouse or immediate serious risk to humans:
  Arts. 3(1), 3(2), 19 and Chapters V to VII. -/
  | emergencyArt1_2
  /-- Art. 10: private domestic consumption, Arts. 3(1), 4(1) and 7(1). -/
  | privateDomesticArt10
  /-- Art. 11(1): direct supply of small quantities, Arts. 3(1), 4(1) and 7(1). -/
  | directSupplyArt11
  /-- All of the Regulation (including Art. 11(2) above the maximum number). -/
  | full
  deriving DecidableEq, Repr

/-- Arts. 1, 2(c), 10 and 11: the regime of a killing; `maxDirect` is the Art. 11(1) maximum
number of animals. -/
def regime (maxDirect : Nat) (c : KillingCase) : Regime :=
  if c.species == .reptileOrAmphibian then .outOfScope
  else if !c.activity.inScope then .outOfScope
  else if c.species == .fish then .fishArt3_1
  else if c.setting == .ownerPrivateConsumption && c.species.isPoultryRabbitHare then .outOfScope
  else if (c.emergency && c.setting != .slaughterhouse) || c.seriousRiskToHumans then
    .emergencyArt1_2
  else if c.setting == .ownerPrivateConsumption then .privateDomesticArt10
  else if c.setting == .onFarmDirectSupply && c.species.isPoultryRabbitHare &&
      decide (c.onFarmNumber ≤ maxDirect) then .directSupplyArt11
  else .full

/-- Art. 10, second paragraph: for animals other than poultry, rabbits, hares, pigs, sheep and
goats, Art. 15(3) and Annex III points 1.8 to 1.11, 3.1 and 3.2 also apply. -/
def art10ExtraApplies (sp : Species) : Bool :=
  !(sp.isPoultryRabbitHare || sp == .porcine || sp == .ovine || sp == .caprine)

/-! ## Stunning: the EU rule (Art. 4) -/

/-- Art. 4(1): the obligation to stun applies in the full regime and under Arts. 10 and 11. -/
def art4_1Applies (maxDirect : Nat) (c : KillingCase) : Bool :=
  match regime maxDirect c with
  | .privateDomesticArt10 | .directSupplyArt11 | .full => true
  | _ => false

/-- Art. 4(4) with Art. 2(j) and (k): a particular method prescribed by a religious rite, for
slaughtering, in a slaughterhouse. -/
def art4_4Conditions (c : KillingCase) : Bool :=
  c.religiousRite && c.setting == .slaughterhouse && c.humanConsumption

/-- Art. 4: the verdict under the Regulation alone. -/
inductive EuVerdict where
  /-- Art. 4 does not apply (Arts. 1 and 2(c)). -/
  | notApplicable
  /-- Art. 4(1): killing only after stunning under Annex I. -/
  | stunningRequired
  /-- Art. 4(4): derogation, slaughter without prior stunning is allowed. -/
  | derogation
  deriving DecidableEq, Repr

/-- Art. 4(1) and (4): decision procedure for the stunning requirement under the Regulation. -/
def euVerdict (maxDirect : Nat) (c : KillingCase) : EuVerdict :=
  if art4_1Applies maxDirect c then
    if regime maxDirect c == .full && art4_4Conditions c then .derogation else .stunningRequired
  else .notApplicable

/-- Art. 4(4): the derogation is only available for a religious rite in a slaughterhouse. -/
theorem derogation_requires_slaughterhouse (m : Nat) (c : KillingCase)
    (h : euVerdict m c = .derogation) :
    c.religiousRite = true ∧ c.setting = .slaughterhouse ∧ c.humanConsumption = true := by
  unfold euVerdict at h
  by_cases h1 : art4_1Applies m c = true <;>
    by_cases h2 : (regime m c == .full && art4_4Conditions c) = true <;> simp_all [art4_4Conditions]

/-- Art. 4(1): without a religious rite, the Regulation never allows killing without stunning. -/
theorem no_rite_no_derogation (m : Nat) (c : KillingCase) (h : c.religiousRite = false) :
    euVerdict m c ≠ .derogation := by
  intro hd
  have := derogation_requires_slaughterhouse m c hd
  simp_all

/-- Art. 4(4): non-vacuity witness, a ritual slaughter of a steer in a slaughterhouse falls
under the derogation. -/
theorem derogation_witness :
    ∃ c : KillingCase, euVerdict 0 c = .derogation :=
  ⟨⟨.bovine, .production, .slaughterhouse, true, false, false, true, 0⟩, by decide⟩

/-- Art. 4(4) and Art. 10: counterexample, a religious rite alone is not enough; a goat
slaughtered by its owner at home by a religious rite must be stunned. -/
theorem rite_alone_not_enough :
    ∃ c : KillingCase, c.religiousRite = true ∧ euVerdict 0 c = .stunningRequired :=
  ⟨⟨.caprine, .production, .ownerPrivateConsumption, true, false, false, true, 0⟩, by decide⟩

/-- Art. 4(4) with Art. 2(k) (C-426/16): a site outside the scope of Regulation 853/2004 never
qualifies for the derogation. -/
theorem temporary_site_no_derogation (m : Nat) (c : KillingCase)
    (h : c.setting = siteSetting false) : euVerdict m c ≠ .derogation := by
  intro hd
  have := derogation_requires_slaughterhouse m c hd
  simp_all [siteSetting]

/-- Art. 1(1), second subparagraph: Art. 4 never applies to fish. -/
theorem fish_not_applicable (m : Nat) (c : KillingCase) (h : c.species = .fish) :
    euVerdict m c = .notApplicable := by
  unfold euVerdict art4_1Applies regime
  simp only [h]
  by_cases ha : c.activity.inScope = true <;> simp [ha]

/-- Art. 10: slaughter for private domestic consumption outside a slaughterhouse always needs
stunning, even for a religious rite (Art. 4(4) needs a slaughterhouse). -/
theorem private_domestic_stunned (m : Nat) (c : KillingCase)
    (h : regime m c = .privateDomesticArt10) : euVerdict m c = .stunningRequired := by
  simp [euVerdict, art4_1Applies, h]

/-! ## Stricter national rules (Art. 26) and case law -/

/-- Art. 26(2)(c) as interpreted in C-336/19: the national rule on ritual slaughter. -/
inductive RitualRule where
  /-- No stricter national rule: the Art. 4(4) derogation is used. -/
  | noStricterRule
  /-- C-336/19, operative part 1: reversible stunning which cannot result in death. -/
  | reversibleStunning
  /-- C-336/19, para 48: prior stunning also for ritual slaughter. -/
  | priorStunning
  deriving DecidableEq, Repr

/-- Arts. 4 and 26(2)(c): the final verdict, with the national overlay. -/
inductive Verdict where
  /-- Art. 4 does not apply. -/
  | notApplicable
  /-- Art. 4(1), or a national rule requiring prior stunning. -/
  | stunningRequired
  /-- Art. 26(2)(c) and C-336/19: reversible stunning which cannot result in death. -/
  | reversibleStunningRequired
  /-- Art. 4(4): slaughter without prior stunning. -/
  | slaughterWithoutStunning
  deriving DecidableEq, Repr

/-- Art. 26(2)(c): the effect of a national rule where the Art. 4(4) derogation would apply. -/
def RitualRule.overlay : RitualRule → Verdict
  | .noStricterRule => .slaughterWithoutStunning
  | .reversibleStunning => .reversibleStunningRequired
  | .priorStunning => .stunningRequired

/-- Arts. 4 and 26(2)(c): decision procedure for stunning with the national rule (assumed
lawful; see `art26_2cPermits`). -/
def verdict (maxDirect : Nat) (r : RitualRule) (c : KillingCase) : Verdict :=
  match euVerdict maxDirect c with
  | .notApplicable => .notApplicable
  | .stunningRequired => .stunningRequired
  | .derogation => r.overlay

/-- Art. 26(2): a national rule never weakens the Regulation: where Art. 4(1) requires stunning,
stunning stays required. -/
theorem national_never_weakens (m : Nat) (r : RitualRule) (c : KillingCase)
    (h : euVerdict m c = .stunningRequired) : verdict m r c = .stunningRequired := by
  simp [verdict, h]

/-- Arts. 4(4) and 26(2)(c): slaughter without stunning is possible only under the Art. 4(4)
derogation and without a stricter national rule. -/
theorem without_stunning_iff (m : Nat) (r : RitualRule) (c : KillingCase) :
    verdict m r c = .slaughterWithoutStunning ↔
      (euVerdict m c = .derogation ∧ r = .noStricterRule) := by
  unfold verdict
  generalize euVerdict m c = v
  cases v <;> cases r <;> simp [RitualRule.overlay]

/-- Art. 26(2)(c) and C-336/19: under a reversible stunning rule, no animal is slaughtered
without stunning. -/
theorem reversible_rule_always_stuns (m : Nat) (c : KillingCase) :
    verdict m .reversibleStunning c ≠ .slaughterWithoutStunning := by
  rw [Ne, without_stunning_iff]
  simp

/-- Art. 26(2)(c): the national rule only changes the outcome of the Art. 4(4) derogation. -/
theorem overlay_only_on_derogation (m : Nat) (r : RitualRule) (c : KillingCase)
    (h : euVerdict m c ≠ .derogation) : verdict m r c = verdict m .noStricterRule c := by
  unfold verdict
  generalize euVerdict m c = v at h
  cases v <;> simp_all

/-- Art. 26(2)(c) read with Art. 10(1) of the Charter (C-336/19, operative part 1 and para 48):
a stricter rule on ritual slaughter is permitted where it respects the Charter; Charter
compliance is an input. -/
def art26_2cPermits (r : RitualRule) (charterCompliant : Bool) : Bool :=
  match r with
  | .noStricterRule => true
  | _ => charterCompliant

/-- C-336/19, operative part 1: a reversible stunning requirement found to respect the Charter
is not precluded by Art. 26(2)(c). -/
theorem c336_19_reversible_not_precluded : art26_2cPermits .reversibleStunning true = true := by
  decide

/-- Art. 26: the fields of stricter national rules. -/
inductive StricterField where
  /-- Art. 26(2)(a): killing and related operations outside a slaughterhouse. -/
  | outsideSlaughterhouse
  /-- Art. 26(2)(b): farmed game, including reindeer. -/
  | farmedGame
  /-- Art. 26(2)(c): slaughter under Art. 4(4). -/
  | ritualSlaughter
  /-- Art. 26(3): stunning methods of Annex I. -/
  | annexIStunningMethods
  /-- Any other field. -/
  | otherField
  deriving DecidableEq, Repr

/-- Art. 26: the legal basis of a stricter national rule. -/
inductive StricterBasis where
  /-- Art. 26(1): rule in force at entry into force, maintained. -/
  | art26_1
  /-- Art. 26(2): new rule in one of the three fields. -/
  | art26_2
  /-- Art. 26(3): measure on Annex I methods approved under Art. 25(2). -/
  | art26_3
  deriving DecidableEq, Repr

/-- Art. 26(1) to (3): the basis for a stricter national rule in force since `since`, if any;
`approved` is the Art. 26(3) approval. -/
def stricterRuleBasis (f : StricterField) (since : Date) (approved : Bool) :
    Option StricterBasis :=
  if since.toDays ≤ entryIntoForceDate.toDays then some .art26_1
  else match f with
    | .outsideSlaughterhouse | .farmedGame | .ritualSlaughter => some .art26_2
    | .annexIStunningMethods => if approved then some .art26_3 else none
    | .otherField => none

/-- Art. 26(2): a new rule has the Art. 26(2) basis only in the three listed fields. -/
theorem art26_2_fields (f : StricterField) (since : Date) (a : Bool)
    (h : stricterRuleBasis f since a = some .art26_2) :
    f = .outsideSlaughterhouse ∨ f = .farmedGame ∨ f = .ritualSlaughter := by
  unfold stricterRuleBasis at h
  by_cases hs : since.toDays ≤ entryIntoForceDate.toDays
  · simp [hs] at h
  · simp only [hs, ite_false] at h
    cases f <;> cases a <;> simp_all

/-- Art. 26(3), second subparagraph: the Commission refers the measure to the committee within
1 month of the notification, computed under Regulation 1182/71 with the holidays `hol`. -/
def art26_3ReferralDeadline (hol : List Date) (notification : Date) : Date :=
  Reg1182_71.periodEndDate hol notification (.months 1)

/-- Art. 26(4): the prohibition applies where products come from animals killed in another
Member State and the ground is non-compliance with the stricter national rules. -/
def art26_4Bars (fromOtherMemberState groundIsStricterRule : Bool) : Bool :=
  fromOtherMemberState && groundIsStricterRule

/-- Art. 26(4) (C-336/19, paras 46 and 78): meat from ritual slaughter without stunning in
another Member State cannot be blocked on the ground of a national stunning rule. -/
theorem art26_4_free_circulation : art26_4Bars true true = true := by decide

/-- C-497/17 (Regulation 834/2007, Art. 3 and Art. 14(1)(b)(viii)): the EU organic logo is not
authorised for products from animals slaughtered without prior stunning under Art. 4(4);
`otherConditions` covers all other conditions of Regulation 834/2007. -/
def organicLogo834Permitted (v : Verdict) (otherConditions : Bool) : Bool :=
  otherConditions && v != .slaughterWithoutStunning

/-- C-497/17, para 52: no organic logo for meat slaughtered without stunning. -/
theorem c497_17_no_logo (o : Bool) :
    organicLogo834Permitted .slaughterWithoutStunning o = false := by
  cases o <;> decide

/-! ## Simple stunning and Annex I -/

/-- Annex I, Chapter I: the stunning methods modelled (a subset). -/
inductive Method where
  /-- Table 1, No 1: penetrative captive bolt device. -/
  | penetrativeCaptiveBolt
  /-- Table 2, No 1: head-only electrical stunning. -/
  | headOnlyElectrical
  /-- Table 2, No 2: head-to-body electrical stunning. -/
  | headToBodyElectrical
  /-- Table 1, No 4: maceration (chicks up to 72 hours and egg embryos). -/
  | maceration
  /-- Table 4, No 1: lethal injection. -/
  | lethalInjection
  deriving DecidableEq, Repr

/-- Annex I, Chapter I: whether the method may be used for slaughter. -/
def Method.forSlaughter : Method → Bool
  | .penetrativeCaptiveBolt | .headOnlyElectrical | .headToBodyElectrical => true
  | .maceration | .lethalInjection => false

/-- Art. 4(1), second subparagraph, and Annex I, Chapter I: whether the method is simple
stunning (head-to-body only in case of slaughter). -/
def Method.simpleStunning (slaughter : Bool) : Method → Bool
  | .penetrativeCaptiveBolt | .headOnlyElectrical => true
  | .headToBodyElectrical => slaughter
  | .maceration | .lethalInjection => false

/-- Art. 4(1), second subparagraph: simple stunning must be followed as quickly as possible by
a procedure ensuring death (bleeding, pithing, electrocution or prolonged anoxia). -/
def deathProcedureRequired (m : Method) (slaughter : Bool) : Bool := m.simpleStunning slaughter

/-- Annex I, Chapter II, point 4.2: categories for head-only electrical stunning. -/
inductive HeadOnlyCategory where
  | bovine6MonthsOrOlder | bovineUnder6Months | ovineCaprine | porcine | chicken | turkey
  deriving DecidableEq, Repr

/-- Annex I, Chapter II, point 4.2, Table 1: minimum currents in milliamperes. -/
def headOnlyMinMilliamps : HeadOnlyCategory → Nat
  | .bovine6MonthsOrOlder => 1280
  | .bovineUnder6Months => 1250
  | .ovineCaprine => 1000
  | .porcine => 1300
  | .chicken => 240
  | .turkey => 400

/-- Annex I, Chapter II, point 5.1: head-to-body minimum currents in milliamperes for sheep,
goats and pigs. -/
def headToBodyMinMilliamps : Species → Option Nat
  | .ovine | .caprine => some 1000
  | .porcine => some 1300
  | _ => none

/-- Annex I, Chapter II, point 6.3, Table 2: poultry categories for waterbath stunning. -/
inductive WaterbathBird where
  | chicken | turkey | duckOrGoose | quail
  deriving DecidableEq, Repr

/-- Annex I, Chapter II, point 6.3, Table 2: minimum average current per animal in milliamperes
by frequency in hertz; `none` where not permitted or not set. -/
def waterbathMinMilliamps (b : WaterbathBird) (hz : Nat) : Option Nat :=
  if hz < 200 then
    some (match b with | .chicken => 100 | .turkey => 250 | .duckOrGoose => 130 | .quail => 45)
  else if hz < 400 then
    match b with | .chicken => some 150 | .turkey => some 400 | _ => none
  else if hz ≤ 1500 then
    match b with | .chicken => some 200 | .turkey => some 400 | _ => none
  else none

/-- Annex I, Chapter II, point 6.3: the current reaches the minimum and the exposure lasts at
least four seconds. -/
def waterbathCompliant (b : WaterbathBird) (hz milliamps seconds : Nat) : Bool :=
  match waterbathMinMilliamps b hz with
  | some min => decide (min ≤ milliamps) && decide (4 ≤ seconds)
  | none => false

/-- Annex I, Chapter II, point 6.3: ducks and geese may be waterbath stunned only below
200 Hz. -/
theorem ducks_low_frequency_only (hz mA s : Nat) (h : 200 ≤ hz) :
    waterbathCompliant .duckOrGoose hz mA s = false := by
  unfold waterbathCompliant waterbathMinMilliamps
  have : ¬ hz < 200 := by omega
  simp only [this, ite_false]
  by_cases h4 : hz < 400
  · simp [h4]
  · by_cases h5 : hz ≤ 1500 <;> simp [h4, h5]

/-- Annex I, Chapter II, point 7: minimum carbon dioxide concentration (per cent) for pigs,
mustelids and chinchillas. -/
def co2HighMinPercent : Nat := 80

/-- Annex I, Chapter II, point 3: maximum animals per person per day by manual cervical
dislocation or percussive blow to the head. -/
def manualMethodsDailyMax : Nat := 70

/-- Annex I, Chapter II, point 3: manual cervical dislocation not above three kg live weight. -/
def manualCervicalMaxGrams : Nat := 3000

/-- Annex I, Table 1, Nos 5 and 6, and Chapter II, point 3: the methods of point 3. -/
inductive Point3Method where
  /-- Table 1, No 5: manual cervical dislocation. -/
  | manualCervicalDislocation
  /-- Table 1, No 5: mechanical cervical dislocation. -/
  | mechanicalCervicalDislocation
  /-- Table 1, No 6: percussive blow to the head. -/
  | percussiveBlow
  deriving DecidableEq, Repr

/-- Annex I, Chapter II, point 3: only where no other method is available, in slaughterhouses
only as back-up; the cap of seventy animals per person per day applies to manual cervical
dislocation and percussive blow, the three kg limit to manual cervical dislocation. -/
def point3Permitted (m : Point3Method) (inSlaughterhouse asBackup noOtherMethod : Bool)
    (animalsToday liveWeightGrams : Nat) : Bool :=
  noOtherMethod && (!inSlaughterhouse || asBackup) &&
    (m == .mechanicalCervicalDislocation || decide (animalsToday ≤ manualMethodsDailyMax)) &&
    (m != .manualCervicalDislocation || decide (liveWeightGrams ≤ manualCervicalMaxGrams))

/-! ## Restraint (Art. 15) -/

/-- Art. 15(2) and (3): restraint methods. -/
inductive Restraint where
  /-- Art. 15(3)(a): suspending or hoisting conscious animals. -/
  | suspendingOrHoistingConscious
  /-- Art. 15(3)(b): mechanical clamping or tying of the legs or feet. -/
  | legClampingOrTying
  /-- Art. 15(3), second subparagraph: shackles used for poultry. -/
  | poultryShackles
  /-- Art. 15(3)(c): severing the spinal cord (puntilla or dagger). -/
  | spinalCordSevering
  /-- Art. 15(3)(d): electric currents that do not stun or kill under controlled
  circumstances. -/
  | electricImmobilisation
  /-- Art. 15(2), second subparagraph: bovine restraint by inversion or unnatural position. -/
  | bovineInversion
  /-- Art. 15(2): individual mechanical restraint. -/
  | individualMechanical
  /-- Art. 15(2): individual manual restraint. -/
  | individualManual
  /-- Restraint of several animals together. -/
  | group
  deriving DecidableEq, Repr

/-- Art. 15(2) and (3): whether a restraint method is permitted; `withoutStunning` is slaughter
under Art. 4(4) without prior stunning, `headDevice` the adjustable device of Art. 15(2). -/
def restraintPermitted (m : Restraint) (sp : Species) (withoutStunning headDevice : Bool) :
    Bool :=
  match m with
  | .suspendingOrHoistingConscious | .legClampingOrTying => false
  | .poultryShackles => sp == .poultry
  | .spinalCordSevering | .electricImmobilisation => false
  | .bovineInversion => sp == .bovine && withoutStunning && headDevice
  | .individualMechanical => true
  | .individualManual => !(withoutStunning && sp.isRuminant)
  | .group => !withoutStunning

/-- Art. 15(2): ruminants slaughtered without stunning must be mechanically restrained. -/
theorem ruminant_mechanical (sp : Species) (hd : Bool) (h : sp.isRuminant = true) :
    restraintPermitted .individualManual sp true hd = false ∧
      restraintPermitted .group sp true hd = false := by
  simp [restraintPermitted, h]

/-! ## Certificate of competence (Arts. 7, 21, 29(2)) -/

/-- Art. 7(2) and (3): operations requiring a certificate of competence. -/
inductive Operation where
  /-- Art. 7(2)(a). -/
  | handlingBeforeRestraint
  /-- Art. 7(2)(b). -/
  | restraint
  /-- Art. 7(2)(c). -/
  | stunning
  /-- Art. 7(2)(d). -/
  | stunAssessment
  /-- Art. 7(2)(e). -/
  | shacklingOrHoisting
  /-- Art. 7(2)(f). -/
  | bleeding
  /-- Art. 7(2)(g): slaughtering in accordance with Art. 4(4). -/
  | ritualSlaughter
  /-- Art. 7(3): killing of fur animals. -/
  | furAnimalKilling
  deriving DecidableEq, Repr

/-- Art. 7(2): the slaughter operations (a) to (g). -/
def Operation.listedArt7_2 : Operation → Bool
  | .furAnimalKilling => false
  | _ => true

/-- Art. 7(2), Arts. 10 and 11: a certificate is required for the listed slaughter operations in
the full regime. -/
def certificateRequired (r : Regime) (slaughtering : Bool) (op : Operation) : Bool :=
  r == .full && slaughtering && op.listedArt7_2

/-- Art. 21(3) and (5): a certificate of competence. -/
structure Certificate where
  /-- Art. 21(3): categories of animals. -/
  species : List Species
  /-- Art. 21(3): operations. -/
  operations : List Operation
  /-- Art. 21(5): temporary certificate. -/
  temporary : Bool
  /-- Date of issue. -/
  issued : Date
  /-- Last day of validity, if limited. -/
  expiry : Option Date
  deriving DecidableEq, Repr

/-- Art. 21(3): the certificate covers the species and operation. -/
def Certificate.covers (c : Certificate) (sp : Species) (op : Operation) : Bool :=
  c.species.contains sp && c.operations.contains op

/-- Art. 21(5)(c): a temporary certificate has a validity not exceeding three months. -/
def Certificate.temporaryWellFormed (c : Certificate) : Bool :=
  !c.temporary ||
    match c.expiry with
    | some e => decide (e.toDays ≤ (c.issued.addMonths 3).toDays)
    | none => false

/-- Art. 21: the certificate is valid on day `d`. -/
def Certificate.validOn (c : Certificate) (d : Date) : Bool :=
  decide (c.issued.toDays ≤ d.toDays) &&
    match c.expiry with
    | some e => decide (d.toDays ≤ e.toDays)
    | none => true

/-- Art. 21(5)(c): a well-formed temporary certificate is never valid beyond three months. -/
theorem temporary_at_most_three_months (c : Certificate) (d : Date)
    (hw : c.temporaryWellFormed = true) (ht : c.temporary = true) (hv : c.validOn d = true) :
    d.toDays ≤ (c.issued.addMonths 3).toDays := by
  unfold Certificate.temporaryWellFormed at hw
  unfold Certificate.validOn at hv
  rw [ht] at hw
  cases he : c.expiry with
  | none => simp [he] at hw
  | some e =>
    simp [he] at hw hv
    omega

/-- Art. 7(2) and Art. 21(5)(b): a person may carry out the operation on day `d` if a valid
certificate covers it; a temporary holder must work under the direct supervision of a holder. -/
def mayPerform (op : Operation) (sp : Species) (d : Date) (cert : Option Certificate)
    (supervisedByHolder : Bool) : Bool :=
  match cert with
  | none => false
  | some c => c.covers sp op && c.validOn d && (!c.temporary || supervisedByHolder)

/-- Art. 7(3): fur animals are killed in the presence and under the direct supervision of a
person holding a certificate for all operations under supervision. -/
def furKillingCompliant (sp : Species) (d : Date) (supervisor : Option Certificate)
    (present : Bool) : Bool :=
  present && mayPerform .furAnimalKilling sp d supervisor false

/-- Art. 21(6): an infringement counts if it falls in the three years preceding the
application. -/
def infringementCounts (infringement application : Date) : Bool :=
  decide (infringement.toDays ≤ application.toDays) &&
    decide (application.toDays < (infringement.addMonths 36).toDays)

/-- Art. 21(5) and (6): an application for a temporary certificate. -/
structure TemporaryApplication where
  /-- Art. 21(5)(a): registered in a training course. -/
  registeredInCourse : Bool
  /-- Art. 21(5)(b): to work under the direct supervision of a holder. -/
  supervised : Bool
  /-- Art. 21(5)(d): no earlier temporary certificate of the same scope. -/
  noEarlierTemporary : Bool
  /-- Art. 21(5)(d): unable to take the final examination (shown to the authority). -/
  unableToTakeExam : Bool
  /-- Art. 21(6): dates of serious infringements of animal protection law. -/
  infringements : List Date
  /-- Art. 21(6): a judicial or administrative decision prohibiting the handling of animals. -/
  prohibited : Bool
  /-- Date of application. -/
  applied : Date
  deriving DecidableEq, Repr

/-- Art. 21(6): the applicant can declare no serious infringement in the preceding three years. -/
def cleanRecord (infringements : List Date) (applied : Date) : Bool :=
  !(infringements.any fun i => infringementCounts i applied)

/-- Art. 21(5) and (6): a temporary certificate may be issued. -/
def temporaryIssuable (a : TemporaryApplication) : Bool :=
  a.registeredInCourse && a.supervised && (a.noEarlierTemporary || a.unableToTakeExam) &&
    cleanRecord a.infringements a.applied && !a.prohibited

/-- Art. 29(2): before 8 December 2015, a simplified procedure for persons with at least three
years (36 months) of relevant professional experience. -/
def simplifiedProcedure (d : Date) (experienceMonths : Nat) : Bool :=
  decide (d.toDays < art29_2End.toDays) && decide (36 ≤ experienceMonths)

/-! ## Animal welfare officer (Art. 17) -/

/-- Art. 17(6), points (a) to (f): categories of mammals with a conversion rate. -/
inductive MammalCategory where
  /-- Art. 17(6)(a): adult bovine animals and equidae, 1 livestock unit. -/
  | adultBovineOrEquine
  /-- Art. 17(6)(b): other bovine animals, 0.50. -/
  | otherBovine
  /-- Art. 17(6)(c): pigs over 100 kg live weight, 0.20. -/
  | pigOver100kg
  /-- Art. 17(6)(d): other pigs, 0.15. -/
  | otherPig
  /-- Art. 17(6)(e): sheep and goats, 0.10. -/
  | sheepOrGoat
  /-- Art. 17(6)(f): lambs, kids and piglets under 15 kg live weight, 0.05. -/
  | youngUnder15kg
  deriving DecidableEq, Repr

/-- Art. 17(6): conversion rates in hundredths of a livestock unit. -/
def MammalCategory.centiLU : MammalCategory → Nat
  | .adultBovineOrEquine => 100
  | .otherBovine => 50
  | .pigOver100kg => 20
  | .otherPig => 15
  | .sheepOrGoat => 10
  | .youngUnder15kg => 5

/-- Art. 17(6)(c), (d) and (f): category of a pig by live weight in grams. -/
def pigCategory (grams : Nat) : MammalCategory :=
  if 100000 < grams then .pigOver100kg
  else if grams < 15000 then .youngUnder15kg
  else .otherPig

/-- Art. 17(6)(e) and (f): category of a sheep or goat; lambs and kids under 15 kg are (f). -/
def smallRuminantCategory (lambOrKid : Bool) (grams : Nat) : MammalCategory :=
  if lambOrKid && decide (grams < 15000) then .youngUnder15kg else .sheepOrGoat

/-- Art. 17(6): annual livestock units, in hundredths, of a list of (category, number). -/
def centiLivestockUnits : List (MammalCategory × Nat) → Nat
  | [] => 0
  | (cat, n) :: rest => cat.centiLU * n + centiLivestockUnits rest

/-- Art. 17(6): thresholds, 1 000 livestock units (in hundredths) and 150 000 birds or
rabbits. -/
def luThresholdCenti : Nat := 100000

/-- Art. 17(6): bird and rabbit threshold. -/
def birdThreshold : Nat := 150000

/-- Art. 17(1) and (6): an animal welfare officer is required unless the slaughterhouse
slaughters less than both thresholds per year. -/
def welfareOfficerRequired (mammals : List (MammalCategory × Nat)) (birdsAndRabbits : Nat) :
    Bool :=
  decide (luThresholdCenti ≤ centiLivestockUnits mammals) || decide (birdThreshold ≤ birdsAndRabbits)

/-- Helper for Art. 17(6): adding animals never lowers the livestock units. -/
theorem centiLU_cons (x : MammalCategory × Nat) (xs : List (MammalCategory × Nat)) :
    centiLivestockUnits xs ≤ centiLivestockUnits (x :: xs) := by
  cases x
  simp only [centiLivestockUnits]
  omega

/-- Art. 17(6): the officer requirement is monotone in the number of birds and rabbits. -/
theorem officer_mono_birds (ms : List (MammalCategory × Nat)) {a b : Nat} (h : a ≤ b)
    (ha : welfareOfficerRequired ms a = true) : welfareOfficerRequired ms b = true := by
  simp only [welfareOfficerRequired, Bool.or_eq_true, decide_eq_true_eq] at ha ⊢
  omega

/-- Art. 17(6): the officer requirement is monotone in the mammals slaughtered. -/
theorem officer_mono_mammals (x : MammalCategory × Nat) (ms : List (MammalCategory × Nat))
    (b : Nat) (h : welfareOfficerRequired ms b = true) :
    welfareOfficerRequired (x :: ms) b = true := by
  have := centiLU_cons x ms
  simp only [welfareOfficerRequired, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 17(6): exactly 1 000 livestock units is not "less than": an officer is needed. -/
theorem officer_at_threshold :
    welfareOfficerRequired [(.adultBovineOrEquine, 1000)] 0 = true ∧
      welfareOfficerRequired [(.adultBovineOrEquine, 999)] 149999 = false := by
  decide

/-- Art. 17(4): the officer's certificate covers all operations for all species in the
slaughterhouse. -/
def officerCertificateSufficient (c : Certificate) (species : List Species)
    (ops : List Operation) : Bool :=
  species.all fun sp => ops.all fun op => c.covers sp op

/-- Art. 9(1) and Art. 17(5): records are kept for at least one year from the record date. -/
def recordRetentionEnd (recorded : Date) : Date := recorded.addMonths 12

/-! ## Depopulation (Art. 18) -/

/-- Art. 18(1): the action plan is established before the commencement of the operation. -/
def actionPlanInTime (planned commencement : Date) : Bool :=
  decide (planned.toDays ≤ commencement.toDays)

/-- Art. 18(3): derogations in exceptional circumstances where compliance is likely to affect
human health or significantly slow down the eradication of a disease. -/
def depopulationDerogation (exceptional affectsHumanHealth slowsEradication : Bool) : Bool :=
  exceptional && (affectsHumanHealth || slowsEradication)

/-- Art. 18(3): no derogation outside exceptional circumstances. -/
theorem derogation_needs_exceptional (h s : Bool) :
    depopulationDerogation false h s = false := by
  simp [depopulationDerogation]

/-- Art. 18(4): the report on the operations of year `y` is due by 30 June of year `y + 1`. -/
def depopulationReportDeadline (y : Nat) : Date := ⟨y + 1, 6, 30⟩

/-- Art. 18(4): the deadline falls after the end of the reported year. -/
theorem report_after_year (y : Nat) (hy : 1 ≤ y) :
    (⟨y, 12, 31⟩ : Date).toDays < (depopulationReportDeadline y).toDays := by
  have h1 := daysBeforeYear_succ y hy
  have h2 := daysBeforeMonth_twelve y
  have h3 : daysInMonth y 12 = 31 := by simp [daysInMonth]
  simp only [depopulationReportDeadline, Date.toDays]
  omega

/-- Art. 18(4), second subparagraph: content of the report for each operation. -/
structure DepopulationReport where
  /-- Art. 18(4)(a): reasons. -/
  reasons : Bool
  /-- Art. 18(4)(b): number and species of animals killed. -/
  numberAndSpecies : Bool
  /-- Art. 18(4)(c): stunning and killing methods used. -/
  methods : Bool
  /-- Art. 18(4)(d): difficulties and solutions. -/
  difficulties : Bool
  /-- Art. 18(4)(e): derogations granted under Art. 18(3). -/
  derogations : Bool
  deriving DecidableEq, Repr

/-- Art. 18(4): the report contains every item. -/
def DepopulationReport.complete (r : DepopulationReport) : Bool :=
  r.reasons && r.numberAndSpecies && r.methods && r.difficulties && r.derogations

/-! ## Transitional rule for slaughterhouse layout (Art. 29(1)) -/

/-- Art. 29(1) with Art. 30: Art. 14(1) applies on day `d` to a slaughterhouse (or layout,
construction or equipment) that entered into operation on `started`. -/
def art14_1Applies (d started : Date) : Bool :=
  decide (applicationDate.toDays ≤ d.toDays) &&
    (decide (art29_1End.toDays ≤ d.toDays) || decide (applicationDate.toDays ≤ started.toDays))

/-- Art. 29(1): from 8 December 2019 Art. 14(1) applies to every slaughterhouse. -/
theorem art14_1_after_transition (d started : Date) (h : art29_1End.toDays ≤ d.toDays) :
    art14_1Applies d started = true := by
  have h2 : applicationDate.toDays ≤ art29_1End.toDays := by decide
  simp [art14_1Applies]
  omega

end EuLaw.Agriculture.AnimalKilling
