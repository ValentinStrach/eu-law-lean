import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Agriculture.AnimalKilling

/-!
# Animal Health Law, Regulation (EU) 2016/429 (core provisions)

Regulation (EU) 2016/429 of the European Parliament and of the Council of 9 March 2016 on
transmissible animal diseases and amending and repealing certain acts in the area of animal
health ("Animal Health Law") (OJ L 84, 31.3.2016, p. 1), ELI
<http://data.europa.eu/eli/reg/2016/429/oj>, consolidated version 02016R0429-20210421,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0429-20210421>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Regulation (EU) 2017/625 (official controls; it
deleted Art. 281, which is therefore absent from the consolidated text) and M2 Commission
Delegated Regulation (EU) 2018/1629 (Annex II as replaced). Corrigenda C1 (OJ L 57, 3.3.2017),
C2 (OJ L 137, 24.5.2017, on 2017/625) and C3 (OJ L 48, 11.2.2021) are in the consolidated text.
CELLAR records no amending act after the consolidated version. CELLAR links no judgment of the
Court of Justice to the act; none is cited. Pending proposals were not checked against their
text; none is modelled.

The act has 282 articles in force; this module models the core: listing and categorisation of
diseases, notification, the category (a) response, disease-free status, registration and
approval of establishments, application dates and repeals. The implementing acts that assign
diseases to categories (Art. 9(2)) and fix the diseases needing immediate Union notification
(Art. 19(1)) were not read: both are inputs.

## Checked figures and rules
* Art. 4(40): an "outbreak" is the officially confirmed occurrence of a listed or emerging
  disease in one or more animals.
* Art. 5(1)(a): five diseases listed in the Regulation itself: foot and mouth disease, classical
  swine fever, African swine fever, highly pathogenic avian influenza, African horse sickness.
  Art. 5(1)(b) and Annex II (as replaced by 2018/1629): 58 further diseases.
* Art. 5(3): listing requires an assessment under Art. 7, all five criteria of (a) and at least
  one of the five criteria of (b). Art. 5(4): removal when the criteria are no longer met.
* Art. 9(1): categories (a) to (e) and the rules each attracts: (a) awareness and preparedness
  (Arts. 43 to 52), control measures (Arts. 53 to 71), compartments under Art. 37(1), plus (b)
  "as appropriate" and (d) and (e); (b) compulsory eradication (Art. 31(1)), disease-free status
  (Art. 36), compartments (Art. 37(2)), control measures (Arts. 72 to 75, 77 to 79, 81, 83), plus
  (d) and (e); (c) optional eradication (Art. 31(2)), Art. 36, Art. 37(2), control measures
  (Arts. 76, 77, 78, 80, 82, 83), plus (d) and (e); (d) movements (Arts. 124 to 169, 191 to 225,
  247 to 251) and entry and export (Arts. 229 to 243), also for (a), (b), (c) and for (e) where
  movement measures mitigate the risk; (e) notification and reporting (Arts. 18 to 23) and
  surveillance (Arts. 24 to 30), also for (a), (b), (c).
* Art. 18(1)(a): operators notify the competent authority immediately of a suspected or detected
  category (a) disease; Art. 18(1)(b): as soon as practicable for category (e) diseases other than
  (a); Art. 18(1)(c) and (2): abnormal mortality to a veterinarian, or to the competent authority
  where the Member State so decides.
* Art. 19(1): Member States notify the Commission and the other Member States "immediately" of
  outbreaks of category (e) diseases for which immediate notification is required; Art. 19(2):
  eight items of information. Art. 20(1)(a): other category (e) diseases are reported.
* Art. 31(1) and (2): compulsory programme for (b) diseases where the Member State is not free;
  optional programme for (c) diseases.
* Arts. 53(1), 54(1), 55(1): on suspicion of a category (a) disease in kept animals, operator
  measures, an investigation without delay, and preliminary measures including the epidemiological
  enquiry (Art. 55(1)(g)). Art. 61(1): on an outbreak, the competent authority immediately takes
  one or more of the measures (a) to (i); Art. 61(3): repopulation only after completion and a
  sufficient period.
* Art. 36(1) and (2): disease-free status for (b) and (c) diseases on any one of conditions (a) to
  (d), with evidence; Art. 36(3): for (a) diseases, demonstrated freedom and vaccination costs
  exceeding those of freedom without vaccination; Art. 36(4): Commission approval.
* Art. 37(1): compartments for (a) diseases; Art. 37(2): for (b) and (c) diseases.
* Art. 41(1): status maintained only while all four conditions hold; Art. 41(2): immediate
  information of the Commission otherwise.
* Art. 42(1): on a suspected breach, suspension or restriction of movements and control measures;
  Art. 42(2): lifting if no breach, or no significant impact with assurances; Art. 42(3) and (4):
  outbreak or significant breach (or likelihood) is reported and the Commission withdraws the
  status.
* Arts. 84, 85, 87, 88, 90, 91, 93: registration of establishments, transporters of kept ungulates
  between Member States or with third countries, and assembly operators, unless exempted; unique
  registration number.
* Art. 94(1): approval needed before commencing for the four listed types and the delegated type
  (e); Art. 95: confined establishments; Art. 84(3): approved types do not register separately.
* Art. 97(1): conditions (a) to (e); Art. 99(2) to (5): on-site visit, full or conditional
  approval, full approval after a check within three months, prolongation up to six months in
  total; Art. 94(2)(b): cessation when conditional approval does not become final.
* Art. 100(2) and (3): withdrawal procedure or suspension; restoration only on full compliance.
  Art. 101(1): registers, public only for approved establishments.
* Art. 270(1): eight acts repealed (applying from entry into force, Art. 283); Art. 270(2): thirty
  acts repealed from 21 April 2021. Arts. 271 and 272: listed acts continue to apply until three
  years after the date of application (21 April 2024) or an earlier delegated date; Art. 277:
  Regulation 576/2013 until 21 April 2026 for non-commercial movements of pet animals.
* Art. 274: delegated and implementing acts adopted at the latest on 20 April 2019.
* Arts. 279(1) and 280(1): existing registrations, approvals and disease-free statuses are deemed
  to be granted under this Regulation.
* Art. 283: entry into force on the twentieth day after publication (20 April 2016); application
  from 21 April 2021, except Arts. 270(1) and 274, which apply from entry into force.

## Assumptions
* The category of each disease comes from the Art. 9(2) implementing act and is an input, also
  for the five Art. 5(1)(a) diseases.
* In Art. 9(1)(d), the condition "where the risk ... can be mitigated by measures concerning
  movements" qualifies only the category (e) diseases; (a), (b) and (c) diseases always count
  under (d).
* Art. 9(1)(a) applies (b) "as appropriate": a Boolean input.
* Qualitative conditions (biosecurity adequate, evidence sufficient, risk insignificant) are
  Boolean inputs.
* Art. 99(4) conditional approval is discretionary ("may"); the decision function gives the most
  the authority may grant. A check counts for Art. 99(5) only if it is within three months, or,
  after prolongation, within six months of the grant of conditional approval.
* Art. 100(2): an operator able to guarantee elimination within a reasonable time has given
  adequate guarantees; the authority may then suspend instead of withdrawing.
* "Continue to apply until" a date (Arts. 271, 272, 277) means up to the day before that date.
* Art. 36(1) is applied to diseases assigned to category (b) or (c); a category (a) disease to
  which point (b) measures are applied "as appropriate" (Art. 9(1)(a)) is assessed under
  Art. 36(3) only.
* Art. 94(2)(b) refers to conditional approval "granted in accordance with Article 99(3)" and
  Art. 89(2) to exemptions "in accordance with Article 86"; they are read as Art. 99(4) and
  Art. 88, where those rules are.
* Art. 95 confined status is not a bar on commencing activity: a confined establishment
  registers under Art. 84 and needs approval only to move animals under Art. 137.
* The three and six months of Art. 99(5) are counted with `Date.addMonths` (day clamped to the
  end of a shorter month); the Reg 1182/71 extension to the next working day is not applied.
* Only Art. 20(1)(a) reporting is modelled; Art. 20(1)(b) additional reporting is not.
* Killing under Art. 61(1)(b) is depopulation within Art. 2(n) of Regulation (EC) No 1099/2009
  (module `AnimalKilling`).

-/

namespace EuLaw.Agriculture.AnimalHealth

open EuLaw.Time

/-! ## Dates (Arts. 274, 282, 283) -/

/-- Art. 283: publication in the Official Journal (OJ L 84, 31.3.2016). -/
def published : Date := ⟨2016, 3, 31⟩

/-- Art. 283, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date := ⟨2016, 4, 20⟩

/-- Art. 283: entry into force computed with the Official Journal rules is 20 April 2016. -/
theorem entry_into_force :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForceDate := by
  decide

/-- Art. 283, second paragraph: the Regulation applies from 21 April 2021. -/
def applicationDate : Date := ⟨2021, 4, 21⟩

/-- Art. 274: delegated and implementing acts to be adopted at the latest on 20 April 2019. -/
def art274Deadline : Date := ⟨2019, 4, 20⟩

/-- Art. 282: evaluation report no later than 22 April 2026. -/
def art282Evaluation : Date := ⟨2026, 4, 22⟩

/-- Art. 283, second paragraph: provisions by date of application. -/
inductive Provision where
  /-- Art. 270(1): repeal of eight spent acts. -/
  | art270_1
  /-- Art. 274: deadline for delegated and implementing acts. -/
  | art274
  /-- Any other provision of the Regulation. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 283, second paragraph: Arts. 270(1) and 274 apply from entry into force, the rest from
21 April 2021. -/
def Provision.appliesFrom : Provision → Date
  | .art270_1 | .art274 => entryIntoForceDate
  | .other => applicationDate

/-- Arts. 274 and 283: the dates are in order. -/
theorem dates_ordered :
    published < entryIntoForceDate ∧ entryIntoForceDate < art274Deadline ∧
      art274Deadline < applicationDate ∧ applicationDate < art282Evaluation := by
  decide

/-- Art. 283: no provision applies before entry into force. -/
theorem appliesFrom_ge_entry (p : Provision) : entryIntoForceDate ≤ p.appliesFrom := by
  cases p <;> decide

/-! ## Listed diseases (Art. 5, Annex II) -/

/-- Annex II (as replaced by Delegated Regulation (EU) 2018/1629): listed diseases under
Art. 5(1)(b). -/
inductive AnnexIIDisease where
  | rinderpest | riftValleyFever | brucellosis | tuberculosisComplex | rabies | bluetongue
  | echinococcusMultilocularis | epizooticHaemorrhagicDisease | anthrax | surra | ebola
  | paratuberculosis | japaneseEncephalitis | westNileFever | qFever | lumpySkinDisease
  | contagiousBovinePleuropneumonia | ibrIpv | bovineViralDiarrhoea
  | bovineGenitalCampylobacteriosis | trichomonosis | enzooticBovineLeukosis | sheepPoxGoatPox
  | pesteDesPetitsRuminants | contagiousCaprinePleuropneumonia | ovineEpididymitis | glanders
  | equineArteritis | equineInfectiousAnaemia | dourine | venezuelanEquineEncephalomyelitis
  | contagiousEquineMetritis | equineEncephalomyelitisEW | aujeszky | prrs | newcastleDisease
  | avianMycoplasmosis | salmonellaPullorumGallinarumArizonae | lowPathogenicAvianInfluenza
  | avianChlamydiosis | varroosis | smallHiveBeetle | americanFoulbrood | tropilaelaps
  | batrachochytriumSalamandrivorans | epizooticHaematopoieticNecrosis
  | viralHaemorrhagicSepticaemia | infectiousHaematopoieticNecrosis | hprDeletedISA
  | koiHerpesVirus | mikrocytosMackini | perkinsusMarinus | bonamiaOstreae | bonamiaExitiosa
  | marteiliaRefringens | tauraSyndrome | yellowHead | whiteSpotSyndrome
  deriving DecidableEq, Repr

/-- Annex II: the list in the order of the Annex. -/
def annexII : List AnnexIIDisease :=
  [.rinderpest, .riftValleyFever, .brucellosis, .tuberculosisComplex, .rabies, .bluetongue,
   .echinococcusMultilocularis, .epizooticHaemorrhagicDisease, .anthrax, .surra, .ebola,
   .paratuberculosis, .japaneseEncephalitis, .westNileFever, .qFever, .lumpySkinDisease,
   .contagiousBovinePleuropneumonia, .ibrIpv, .bovineViralDiarrhoea,
   .bovineGenitalCampylobacteriosis, .trichomonosis, .enzooticBovineLeukosis, .sheepPoxGoatPox,
   .pesteDesPetitsRuminants, .contagiousCaprinePleuropneumonia, .ovineEpididymitis, .glanders,
   .equineArteritis, .equineInfectiousAnaemia, .dourine, .venezuelanEquineEncephalomyelitis,
   .contagiousEquineMetritis, .equineEncephalomyelitisEW, .aujeszky, .prrs, .newcastleDisease,
   .avianMycoplasmosis, .salmonellaPullorumGallinarumArizonae, .lowPathogenicAvianInfluenza,
   .avianChlamydiosis, .varroosis, .smallHiveBeetle, .americanFoulbrood, .tropilaelaps,
   .batrachochytriumSalamandrivorans, .epizooticHaematopoieticNecrosis,
   .viralHaemorrhagicSepticaemia, .infectiousHaematopoieticNecrosis, .hprDeletedISA,
   .koiHerpesVirus, .mikrocytosMackini, .perkinsusMarinus, .bonamiaOstreae, .bonamiaExitiosa,
   .marteiliaRefringens, .tauraSyndrome, .yellowHead, .whiteSpotSyndrome]

/-- Annex II: 58 diseases. -/
theorem annexII_length : annexII.length = 58 := by decide

/-- Annex II: the list has no duplicates. -/
theorem annexII_nodup : annexII.Nodup := by decide

/-- Annex II: every constructor is in the list. -/
theorem annexII_complete (x : AnnexIIDisease) : x ∈ annexII := by
  cases x <;> decide

/-- Art. 5(1): a listed disease, either named in Art. 5(1)(a) or in Annex II (Art. 5(1)(b)). -/
inductive Disease where
  /-- Art. 5(1)(a)(i). -/
  | footAndMouth
  /-- Art. 5(1)(a)(ii). -/
  | classicalSwineFever
  /-- Art. 5(1)(a)(iii). -/
  | africanSwineFever
  /-- Art. 5(1)(a)(iv). -/
  | highlyPathogenicAvianInfluenza
  /-- Art. 5(1)(a)(v). -/
  | africanHorseSickness
  /-- Art. 5(1)(b), Annex II. -/
  | annexII (d : AnnexIIDisease)
  deriving DecidableEq, Repr

/-- Art. 5(1)(a): the diseases listed in the Regulation itself. -/
def art5_1a : List Disease :=
  [.footAndMouth, .classicalSwineFever, .africanSwineFever, .highlyPathogenicAvianInfluenza,
   .africanHorseSickness]

/-- Art. 5(1): all listed diseases. -/
def listedDiseases : List Disease := art5_1a ++ annexII.map Disease.annexII

/-- Art. 5(1): 63 listed diseases in the consolidated version. -/
theorem listedDiseases_length : listedDiseases.length = 63 := by decide

/-- Art. 5(2) and (4): only the Annex II list can be amended by delegated act; the Art. 5(1)(a)
diseases are fixed in the Regulation. -/
def Disease.amendableByDelegatedAct : Disease → Bool
  | .annexII _ => true
  | _ => false

/-- Art. 5(3): the assessed criteria for including a disease in Annex II. -/
structure ListingCriteria where
  /-- Art. 5(3), opening words: assessed in accordance with Art. 7. -/
  assessedUnderArt7 : Bool
  /-- Art. 5(3)(a)(i): transmissible. -/
  transmissible : Bool
  /-- Art. 5(3)(a)(ii): susceptible species, or vectors and reservoirs, exist in the Union. -/
  speciesOrVectorsInUnion : Bool
  /-- Art. 5(3)(a)(iii): negative effects on animal health or zoonotic risk. -/
  negativeEffects : Bool
  /-- Art. 5(3)(a)(iv): diagnostic tools available. -/
  diagnosticTools : Bool
  /-- Art. 5(3)(a)(v): measures effective and proportionate. -/
  measuresProportionate : Bool
  /-- Art. 5(3)(b)(i): significant effects on animal or public health. -/
  significantHealthEffects : Bool
  /-- Art. 5(3)(b)(ii): resistance to treatments. -/
  resistance : Bool
  /-- Art. 5(3)(b)(iii): significant economic impact on agriculture or aquaculture. -/
  economicImpact : Bool
  /-- Art. 5(3)(b)(iv): crisis potential or bioterrorism. -/
  crisisOrBioterrorism : Bool
  /-- Art. 5(3)(b)(v): significant impact on the environment and biodiversity. -/
  environmentalImpact : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3): all criteria of point (a) and at least one of point (b), after assessment. -/
def ListingCriteria.met (c : ListingCriteria) : Bool :=
  c.assessedUnderArt7 &&
    (c.transmissible && c.speciesOrVectorsInUnion && c.negativeEffects && c.diagnosticTools &&
      c.measuresProportionate) &&
    (c.significantHealthEffects || c.resistance || c.economicImpact || c.crisisOrBioterrorism ||
      c.environmentalImpact)

/-- Art. 5(3): without an Art. 7 assessment, a disease is not listed. -/
theorem not_listed_without_assessment (c : ListingCriteria) (h : c.assessedUnderArt7 = false) :
    c.met = false := by
  simp [ListingCriteria.met, h]

/-- Art. 5(3)(b): none of the point (b) criteria means no listing. -/
theorem not_listed_without_point_b (c : ListingCriteria)
    (h1 : c.significantHealthEffects = false) (h2 : c.resistance = false)
    (h3 : c.economicImpact = false) (h4 : c.crisisOrBioterrorism = false)
    (h5 : c.environmentalImpact = false) : c.met = false := by
  simp [ListingCriteria.met, h1, h2, h3, h4, h5]

/-- Art. 5(4): a listed Annex II disease is removed when it no longer meets Art. 5(3). -/
def mustBeRemoved (d : Disease) (c : ListingCriteria) : Bool :=
  d.amendableByDelegatedAct && !c.met

/-! ## Categories and the rules that apply (Art. 9) -/

/-- Art. 9(1): the categories assigned to a listed disease by the Art. 9(2) implementing act.
A disease may be in several categories. -/
structure Categories where
  /-- Art. 9(1)(a): immediate eradication as soon as detected. -/
  a : Bool
  /-- Art. 9(1)(b): controlled in all Member States with the goal of eradication. -/
  b : Bool
  /-- Art. 9(1)(c): relevant to some Member States, measures to prevent spread. -/
  c : Bool
  /-- Art. 9(1)(d): measures on entry into the Union and movements between Member States. -/
  d : Bool
  /-- Art. 9(1)(e): surveillance within the Union. -/
  e : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): the effective categories after the "shall also apply" and "shall also be
considered" clauses. `bAppropriate` is the "as appropriate" of Art. 9(1)(a), second
subparagraph; `movementMitigates` is the condition of Art. 9(1)(d), second subparagraph, for
category (e) diseases. -/
def Categories.close (cs : Categories) (bAppropriate movementMitigates : Bool) : Categories :=
  { a := cs.a
    b := cs.b || (cs.a && bAppropriate)
    c := cs.c
    d := cs.d || cs.a || cs.b || cs.c || (cs.e && movementMitigates)
    e := cs.e || cs.a || cs.b || cs.c }

/-- Art. 9(1): the groups of rules the categories trigger. -/
inductive RuleSet where
  /-- Art. 9(1)(a)(i): disease awareness and preparedness, Arts. 43 to 52. -/
  | awarenessPreparedness
  /-- Art. 9(1)(a)(ii): disease control measures, Arts. 53 to 71. -/
  | catAControl
  /-- Art. 9(1)(a)(iii): compartments under Art. 37(1). -/
  | compartments37_1
  /-- Art. 9(1)(b)(i): compulsory eradication programmes, Art. 31(1). -/
  | compulsoryEradication
  /-- Art. 9(1)(b)(ii) and (c)(ii): disease-free Member States and zones, Art. 36. -/
  | diseaseFreeStatus
  /-- Art. 9(1)(b)(iii) and (c)(iii): compartments under Art. 37(2). -/
  | compartments37_2
  /-- Art. 9(1)(b)(iv): control measures, Arts. 72 to 75, 77 to 79, 81 and 83. -/
  | catBControl
  /-- Art. 9(1)(c)(i): optional eradication, Art. 31(2). -/
  | optionalEradication
  /-- Art. 9(1)(c)(iv): control measures, Arts. 76, 77, 78, 80, 82 and 83. -/
  | catCControl
  /-- Art. 9(1)(d)(i): movements within the Union, Arts. 124 to 169, 191 to 225, 247 to 251. -/
  | movements
  /-- Art. 9(1)(d)(ii): entry into and export from the Union, Arts. 229 to 243. -/
  | entryExport
  /-- Art. 9(1)(e)(i): notification and reporting, Arts. 18 to 23. -/
  | notificationReporting
  /-- Art. 9(1)(e)(ii): surveillance, Arts. 24 to 30. -/
  | surveillance
  deriving DecidableEq, Repr

/-- Art. 9(1): the rule sets each category attracts directly. -/
def Categories.direct (cs : Categories) : RuleSet → Bool
  | .awarenessPreparedness | .catAControl | .compartments37_1 => cs.a
  | .compulsoryEradication | .catBControl => cs.b
  | .diseaseFreeStatus | .compartments37_2 => cs.b || cs.c
  | .optionalEradication | .catCControl => cs.c
  | .movements | .entryExport => cs.d
  | .notificationReporting | .surveillance => cs.e

/-- Art. 9(1): whether a rule set applies to a disease with the given categories. -/
def applies (cs : Categories) (bAppropriate movementMitigates : Bool) (r : RuleSet) : Bool :=
  (cs.close bAppropriate movementMitigates).direct r

/-- Art. 9(1)(a): a category (a) disease attracts the control measures of Arts. 53 to 71 (the
immediate eradication measures), awareness and preparedness, and the rules of points (d) and
(e). -/
theorem catA_immediate_eradication (cs : Categories) (h : cs.a = true) (bA mm : Bool) :
    applies cs bA mm .catAControl = true ∧ applies cs bA mm .awarenessPreparedness = true ∧
      applies cs bA mm .notificationReporting = true ∧ applies cs bA mm .surveillance = true ∧
      applies cs bA mm .movements = true ∧ applies cs bA mm .entryExport = true := by
  simp [applies, Categories.direct, Categories.close, h]

/-- Art. 9(1): the Arts. 53 to 71 control measures apply exactly to category (a) diseases. -/
theorem catAControl_iff (cs : Categories) (bA mm : Bool) :
    applies cs bA mm .catAControl = cs.a := by
  simp [applies, Categories.direct, Categories.close]

/-- Art. 9(1)(b) and (c): category (b) and (c) diseases attract notification and surveillance
(point (e)) and movement rules (point (d)). -/
theorem catBC_attract_d_e (cs : Categories) (h : cs.b = true ∨ cs.c = true) (bA mm : Bool) :
    applies cs bA mm .notificationReporting = true ∧ applies cs bA mm .movements = true := by
  rcases h with h | h <;> simp [applies, Categories.direct, Categories.close, h]

/-- Art. 9(1)(a): point (b) applies to category (a) diseases only "as appropriate":
counterexample to automatic compulsory eradication. -/
theorem catA_not_automatically_b :
    applies ⟨true, false, false, false, false⟩ false false .compulsoryEradication = false := by
  decide

/-- Art. 9(1)(d) and (e): a disease only in category (d) is not subject to the notification
rules: the text gives no (d)-to-(e) inclusion. -/
theorem catD_alone_no_notification (bA mm : Bool) :
    applies ⟨false, false, false, true, false⟩ bA mm .notificationReporting = false := by
  cases bA <;> cases mm <;> decide

/-- Art. 9(1)(d), second subparagraph: a category (e) disease attracts movement rules only where
movement measures mitigate the risk. -/
theorem catE_movements_iff (bA mm : Bool) :
    applies ⟨false, false, false, false, true⟩ bA mm .movements = mm := by
  cases bA <;> cases mm <;> decide

/-- Helper for Art. 9(1): pointwise order on categories. -/
def Categories.le (x y : Categories) : Bool :=
  (!x.a || y.a) && (!x.b || y.b) && (!x.c || y.c) && (!x.d || y.d) && (!x.e || y.e)

/-- Art. 9(1): adding categories never removes a rule set (monotonicity). -/
theorem applies_mono (x y : Categories) (hle : x.le y = true) (bA mm : Bool) (r : RuleSet)
    (h : applies x bA mm r = true) : applies y bA mm r = true := by
  obtain ⟨xa, xb, xc, xd, xe⟩ := x
  obtain ⟨ya, yb, yc, yd, ye⟩ := y
  revert h hle
  cases r <;> cases bA <;> cases mm <;>
    simp only [applies, Categories.direct, Categories.close, Categories.le] <;>
    revert xa xb xc xd xe ya yb yc yd ye <;> decide

/-! ## Notification (Arts. 18 to 20) -/

/-- Art. 18(1)(a) and (b): the timing of an operator's notification to the competent
authority. -/
inductive OperatorNotice where
  /-- Art. 18(1)(a): immediately. -/
  | immediately
  /-- Art. 18(1)(b): as soon as practicable. -/
  | asSoonAsPracticable
  /-- No notification duty under Art. 18(1)(a) or (b). -/
  | notRequired
  deriving DecidableEq, Repr

/-- Art. 18(1)(a) and (b): suspicion or detection of a category (a) disease is notified
immediately; of a category (e) disease other than (a), as soon as practicable. -/
def operatorNotice (cs : Categories) (bA mm : Bool) : OperatorNotice :=
  if cs.a then .immediately
  else if (cs.close bA mm).e then .asSoonAsPracticable
  else .notRequired

/-- Art. 18(1)(a): category (a) diseases are always notified immediately by operators. -/
theorem catA_operator_immediately (cs : Categories) (h : cs.a = true) (bA mm : Bool) :
    operatorNotice cs bA mm = .immediately := by
  simp [operatorNotice, h]

/-- Art. 18(1)(b): category (b) and (c) diseases, not in (a), are notified as soon as
practicable. -/
theorem catBC_operator_asap (cs : Categories) (ha : cs.a = false)
    (h : cs.b = true ∨ cs.c = true) (bA mm : Bool) :
    operatorNotice cs bA mm = .asSoonAsPracticable := by
  rcases h with h | h <;> simp [operatorNotice, Categories.close, ha, h]

/-- Art. 18(1): a notification duty exists exactly when the notification rules apply
(Art. 9(1)(e)). -/
theorem operatorNotice_iff (cs : Categories) (bA mm : Bool) :
    (operatorNotice cs bA mm ≠ .notRequired) ↔ applies cs bA mm .notificationReporting = true := by
  obtain ⟨a, b, c, d, e⟩ := cs
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases bA <;> cases mm <;> decide

/-- Art. 18(1)(c) and (2): to whom abnormal mortality with an undetermined cause is notified. -/
inductive Recipient where
  /-- Art. 18(1)(c): a veterinarian. -/
  | veterinarian
  /-- Art. 18(2): the competent authority, where the Member State so decides. -/
  | competentAuthority
  deriving DecidableEq, Repr

/-- Art. 18(1)(c) and (2): abnormal mortality, serious disease signs or significant decreased
production with an undetermined cause is notified to a veterinarian, or to the competent
authority where the Member State has so decided. -/
def abnormalMortalityNotice (signsWithUndeterminedCause msRedirects : Bool) : Option Recipient :=
  if signsWithUndeterminedCause then
    some (if msRedirects then .competentAuthority else .veterinarian)
  else none

/-- Art. 19(1): Member States immediately notify the Commission and the other Member States of
outbreaks of category (e) diseases for which immediate notification is required (the latter set
by implementing rules, an input). -/
def unionImmediateNotification (cs : Categories) (bA mm requiredByProfile : Bool) : Bool :=
  (cs.close bA mm).e && requiredByProfile

/-- Art. 20(1)(a): other category (e) diseases are reported instead. -/
def unionReporting (cs : Categories) (bA mm requiredByProfile : Bool) : Bool :=
  (cs.close bA mm).e && !requiredByProfile

/-- Arts. 19(1) and 20(1)(a): for a category (e) disease, immediate Union notification and
Art. 20(1)(a) reporting do not coincide (the additional reporting of Art. 20(1)(b) is not
modelled). -/
theorem notification_or_reporting (cs : Categories) (bA mm req : Bool)
    (h : applies cs bA mm .notificationReporting = true) :
    unionImmediateNotification cs bA mm req ≠ unionReporting cs bA mm req := by
  simp only [applies, Categories.direct] at h
  cases req <;> simp [unionImmediateNotification, unionReporting, h]

/-- Art. 19(1): the Union notification depends on the implementing list; a category (a)
disease outside that list is not notified under Art. 19(1) (counterexample to "every category
(a) outbreak triggers Art. 19"). -/
theorem catA_union_needs_list :
    unionImmediateNotification ⟨true, false, false, false, false⟩ false false false = false := by
  decide

/-- Art. 19(2): the content of an outbreak notification. -/
structure OutbreakNotification where
  /-- Art. 19(2)(a): disease agent and subtype. -/
  agent : Bool
  /-- Art. 19(2)(b): dates of suspicion and confirmation. -/
  dates : Bool
  /-- Art. 19(2)(c): type and location. -/
  typeAndLocation : Bool
  /-- Art. 19(2)(d): related outbreaks. -/
  relatedOutbreaks : Bool
  /-- Art. 19(2)(e): animals involved. -/
  animals : Bool
  /-- Art. 19(2)(f): control measures taken. -/
  controlMeasures : Bool
  /-- Art. 19(2)(g): possible or known origin. -/
  origin : Bool
  /-- Art. 19(2)(h): diagnostic methods. -/
  diagnosticMethods : Bool
  deriving DecidableEq, Repr

/-- Art. 19(2): all eight items are present. -/
def OutbreakNotification.complete (n : OutbreakNotification) : Bool :=
  n.agent && n.dates && n.typeAndLocation && n.relatedOutbreaks && n.animals &&
    n.controlMeasures && n.origin && n.diagnosticMethods

/-! ## Eradication programmes (Art. 31) -/

/-- Art. 31(1) and (2): the eradication programme a Member State not free from a disease must or
may establish. -/
inductive Programme where
  /-- Art. 31(1): compulsory, for category (b) diseases. -/
  | compulsory
  /-- Art. 31(2): optional, for category (c) diseases, submitted where Union guarantees are
  sought. -/
  | optional
  /-- No programme required. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 31(1) and (2): programme for a Member State, zone or compartment not known to be free. -/
def programme (cs : Categories) (bA : Bool) (knownFree : Bool) : Programme :=
  if knownFree then .none
  else if (cs.close bA false).b then .compulsory
  else if cs.c then .optional
  else .none

/-! ## Category (a): suspicion and outbreak (Arts. 53 to 55, 61) -/

/-- Art. 4(40): before official confirmation there is a suspicion; after it, an outbreak. -/
inductive Stage where
  /-- Arts. 53 to 55: suspicion. -/
  | suspicion
  /-- Art. 4(40) and Art. 61: officially confirmed outbreak. -/
  | outbreak
  deriving DecidableEq, Repr

/-- Arts. 18, 53, 54, 55 and 61: duties triggered by a category (a) disease. -/
inductive Duty where
  /-- Art. 18(1)(a): operator notifies the competent authority immediately. -/
  | operatorNotifiesImmediately
  /-- Art. 53(1): operator applies the measures of Art. 55(1)(c), (d) and (e). -/
  | operatorControlMeasures
  /-- Art. 54(1): investigation without delay. -/
  | investigationWithoutDelay
  /-- Art. 55(1)(a) to (f): preliminary disease control measures. -/
  | preliminaryMeasures
  /-- Art. 55(1)(g): epidemiological enquiry under Art. 57(1). -/
  | epidemiologicalEnquiry
  /-- Art. 61(1): immediately one or more of the measures (a) to (i). -/
  | immediateControlMeasures
  deriving DecidableEq, Repr

/-- Arts. 18(1)(a), 53(1), 54(1), 55(1) and 61(1): duties for a category (a) disease; Arts. 53 to
61 concern kept animals, Art. 18(1)(a) any animals. -/
def catADuties (cs : Categories) (kept : Bool) : Stage → List Duty
  | .suspicion =>
    if cs.a then
      .operatorNotifiesImmediately ::
        (if kept then [.operatorControlMeasures, .investigationWithoutDelay, .preliminaryMeasures,
          .epidemiologicalEnquiry] else [])
    else []
  | .outbreak =>
    if cs.a then
      .operatorNotifiesImmediately :: (if kept then [.immediateControlMeasures] else [])
    else []

/-- Art. 61(1): an outbreak of a category (a) disease in kept animals triggers immediate control
measures (the immediate eradication of Art. 9(1)(a)). -/
theorem catA_outbreak_immediate_measures (cs : Categories) (h : cs.a = true) :
    Duty.immediateControlMeasures ∈ catADuties cs true .outbreak := by
  simp [catADuties, h]

/-- Art. 54(1): a suspicion in kept animals triggers an investigation without delay. -/
theorem catA_suspicion_investigation (cs : Categories) (h : cs.a = true) :
    Duty.investigationWithoutDelay ∈ catADuties cs true .suspicion := by
  simp [catADuties, h]

/-- Arts. 53 to 61: no category (a) duties for a disease outside category (a). -/
theorem catADuties_only_catA (cs : Categories) (h : cs.a = false) (k : Bool) (s : Stage) :
    catADuties cs k s = [] := by
  cases s <;> simp [catADuties, h]

/-- Art. 61(1)(a) to (i): the disease control measures in an affected establishment. -/
inductive Art61Measure where
  /-- Art. 61(1)(a): movement restrictions. -/
  | movementRestrictions
  /-- Art. 61(1)(b): killing and disposal or slaughtering. -/
  | killingAndDisposal
  /-- Art. 61(1)(c): destruction or treatment of products, feed, equipment. -/
  | destructionOrTreatment
  /-- Art. 61(1)(d): vaccination or treatment. -/
  | vaccination
  /-- Art. 61(1)(e): isolation, quarantine or treatment. -/
  | isolation
  /-- Art. 61(1)(f): cleaning, disinfection, insect and rodent control. -/
  | cleaningDisinfection
  /-- Art. 61(1)(g): sampling for the epidemiological enquiry. -/
  | sampling
  /-- Art. 61(1)(h): laboratory examination. -/
  | laboratoryExamination
  /-- Art. 61(1)(i): other appropriate measures. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 61(1): the competent authority takes "one or more" of the measures. -/
def art61Complies (measures : List Art61Measure) : Bool := !measures.isEmpty

/-- Art. 61(1)(b) and Regulation (EC) No 1099/2009, Art. 2(n): killing ordered under
Art. 61(1)(b) is depopulation within `AnimalKilling` (an assumption of this module). -/
def Art61Measure.killingActivity : Art61Measure → Option EuLaw.Agriculture.AnimalKilling.Activity
  | .killingAndDisposal => some .depopulation
  | _ => none

/-- Art. 61(1)(b): such killing is within the scope of Regulation (EC) No 1099/2009. -/
theorem killing_in_scope_of_1099 (m : Art61Measure) (a : EuLaw.Agriculture.AnimalKilling.Activity)
    (h : m.killingActivity = some a) : a.inScope = true := by
  cases m <;> simp [Art61Measure.killingActivity] at h
  subst h; rfl

/-- Art. 61(1): killing is one option, not a requirement: a response with movement restrictions
alone complies. -/
theorem art61_killing_not_required :
    art61Complies [.movementRestrictions] = true ∧
      Art61Measure.killingAndDisposal ∉ [Art61Measure.movementRestrictions] := by
  decide

/-- Art. 61(3): repopulation only when all measures and examinations are completed and a
sufficient period has elapsed. -/
def mayRepopulate (measuresCompleted periodElapsed : Bool) : Bool :=
  measuresCompleted && periodElapsed

/-! ## Disease-free status (Arts. 36 to 42, 280) -/

/-- Art. 36(1) and (2): the conditions of an application for disease-free status. -/
structure Art36Application where
  /-- Art. 36(1)(a): no listed species present. -/
  noListedSpecies : Bool
  /-- Art. 36(1)(b): the agent cannot survive (criteria of Art. 39(a)(ii)). -/
  agentCannotSurvive : Bool
  /-- Art. 36(1)(c): the disease is only transmitted by vectors. -/
  vectorOnly : Bool
  /-- Art. 36(1)(c): no vectors present, or they cannot survive. -/
  noVectors : Bool
  /-- Art. 36(1)(d)(i): freedom demonstrated by an eradication programme under Art. 32(1). -/
  eradicationProgramme : Bool
  /-- Art. 36(1)(d)(ii): freedom demonstrated by historical and surveillance data. -/
  historicalData : Bool
  /-- Art. 36(2): evidence included in the application. -/
  evidence : Bool
  deriving DecidableEq, Repr

/-- Art. 36(1)(d) and (3)(a): freedom demonstrated. -/
def Art36Application.freedomDemonstrated (x : Art36Application) : Bool :=
  x.eradicationProgramme || x.historicalData

/-- Art. 36(1): at least one of conditions (a) to (d). -/
def Art36Application.anyCondition (x : Art36Application) : Bool :=
  x.noListedSpecies || x.agentCannotSurvive || (x.vectorOnly && x.noVectors) ||
    x.freedomDemonstrated

/-- Art. 36(1), (2) and (4): disease-free status for a category (b) or (c) disease may be
approved. -/
def eligible36_1 (cs : Categories) (x : Art36Application) : Bool :=
  (cs.b || cs.c) && x.anyCondition && x.evidence

/-- Art. 36(3) and (4): disease-free (non-vaccination) status for a category (a) disease:
demonstrated freedom and higher vaccination costs. -/
def eligible36_3 (cs : Categories) (x : Art36Application) (vaccinationCostsExceed : Bool) : Bool :=
  cs.a && x.freedomDemonstrated && vaccinationCostsExceed && x.evidence

/-- Art. 36(1)(c): absence of vectors counts only for diseases transmitted only by vectors. -/
theorem vectors_only_for_vector_borne (cs : Categories) (x : Art36Application)
    (hv : x.vectorOnly = false) (h1 : x.noListedSpecies = false)
    (h2 : x.agentCannotSurvive = false) (h3 : x.freedomDemonstrated = false) :
    eligible36_1 cs x = false := by
  simp [eligible36_1, Art36Application.anyCondition, hv, h1, h2, h3]

/-- Art. 36(1) and (3): a category (d) or (e) disease alone cannot obtain disease-free status. -/
theorem no_status_for_d_e (x : Art36Application) (v : Bool) (d e : Bool) :
    eligible36_1 ⟨false, false, false, d, e⟩ x = false ∧
      eligible36_3 ⟨false, false, false, d, e⟩ x v = false := by
  simp [eligible36_1, eligible36_3]

/-- Art. 37(1) and (2): a compartment application. -/
structure CompartmentApplication where
  /-- Art. 37(1)(a), (2)(a): introduction can be prevented at compartment level. -/
  introductionPrevented : Bool
  /-- Art. 37(1)(b), (2)(c): a single common biosecurity management system. -/
  singleBiosecurity : Bool
  /-- Art. 37(1)(c), (2)(d): approved for movements under Arts. 99 and 100 (or 183 and 184). -/
  approvedForMovements : Bool
  /-- Art. 37(2)(b)(ii): establishments started or resumed with a common biosecurity system. -/
  startedWithCommonBiosecurity : Bool
  /-- Art. 37(3): evidence included. -/
  evidence : Bool
  deriving DecidableEq, Repr

/-- Art. 37(1) to (3): recognition of a disease-free compartment; (1) for category (a), (2) for
(b) and (c), where (2)(b)(i) refers to the Art. 36(1) conditions. -/
def compartmentEligible (cs : Categories) (x : CompartmentApplication) (art36 : Art36Application) :
    Bool :=
  x.introductionPrevented && x.singleBiosecurity && x.approvedForMovements && x.evidence &&
    (cs.a || ((cs.b || cs.c) && (art36.anyCondition || x.startedWithCommonBiosecurity)))

/-- Art. 41(1): the four conditions for maintaining disease-free status. -/
structure Maintenance where
  /-- Art. 41(1)(a): the conditions of Arts. 36(1) and 37 still fulfilled. -/
  conditionsFulfilled : Bool
  /-- Art. 41(1)(b): surveillance (Art. 27). -/
  surveillance : Bool
  /-- Art. 41(1)(c): movement restrictions under Parts IV and V. -/
  movementRestrictions : Bool
  /-- Art. 41(1)(d): other biosecurity measures. -/
  biosecurity : Bool
  deriving DecidableEq, Repr

/-- Art. 41(1): status is maintained only while all four conditions hold. -/
def Maintenance.ok (m : Maintenance) : Bool :=
  m.conditionsFulfilled && m.surveillance && m.movementRestrictions && m.biosecurity

/-- Art. 41(2): the Commission is informed immediately when a condition fails. -/
def mustInformCommission41 (m : Maintenance) : Bool := !m.ok

/-- Art. 42(2) and (3): the result of the further investigation after a suspected breach. -/
inductive Finding where
  /-- Art. 42(2)(a): the suspected breach has not taken place. -/
  | noBreach
  /-- Art. 42(2)(b): no significant impact and assurances that the conditions are again met. -/
  | insignificantWithAssurances
  /-- No significant impact but no assurances given. -/
  | insignificantNoAssurances
  /-- Art. 42(3): an outbreak of the disease. -/
  | outbreak
  /-- Art. 42(3): other significant breaches of Art. 41(1). -/
  | significantBreach
  /-- Art. 42(3): a significant likelihood of either. -/
  | significantLikelihood
  deriving DecidableEq, Repr

/-- Art. 42(1) to (4): what follows a finding. -/
inductive StatusOutcome where
  /-- Art. 42(2): the Art. 42(1) measures are lifted; status maintained. -/
  | measuresLifted
  /-- Art. 42(3) and (4): the Commission is informed and withdraws the status. -/
  | withdrawalByCommission
  /-- Art. 42(1): the movement measures stay in place. -/
  | measuresRemain
  deriving DecidableEq, Repr

/-- Art. 42(2) to (4): outcome of the investigation. -/
def statusOutcome : Finding → StatusOutcome
  | .noBreach | .insignificantWithAssurances => .measuresLifted
  | .outbreak | .significantBreach | .significantLikelihood => .withdrawalByCommission
  | .insignificantNoAssurances => .measuresRemain

/-- Art. 42(3) and (4): an outbreak always leads to withdrawal of the status. -/
theorem outbreak_withdraws : statusOutcome .outbreak = .withdrawalByCommission := rfl

/-- Art. 42(2)(b): without assurances the measures are not lifted (counterexample to "no
significant impact suffices"). -/
theorem no_assurances_no_lifting : statusOutcome .insignificantNoAssurances ≠ .measuresLifted := by
  decide

/-- Arts. 279(1) and 280(1): registrations, approvals and disease-free statuses under the
repealed Directives are deemed granted under this Regulation. -/
def deemedUnderAHL (grantedUnderRepealedActs : Bool) : Bool := grantedUnderRepealedActs

/-! ## Registration and approval of establishments (Arts. 84 to 101) -/

/-- Arts. 84, 94(1) and 95: types of establishments. -/
inductive EstablishmentType where
  /-- Art. 94(1)(a): assembly operations of ungulates and poultry with intra-Union movements. -/
  | assemblyIntraUnion
  /-- Art. 94(1)(b): germinal product establishments (bovine, porcine, ovine, caprine, equine)
  moving products to another Member State. -/
  | germinalIntraUnion
  /-- Art. 94(1)(c): hatcheries moving hatching eggs or poultry to another Member State. -/
  | hatcheryIntraUnion
  /-- Art. 94(1)(d): poultry for purposes other than slaughter, or hatching eggs, moved to another
  Member State. -/
  | poultryIntraUnion
  /-- Art. 94(1)(e): other types designated by delegated act for significant risk. -/
  | delegatedSignificantRisk
  /-- Art. 95: confined establishment status. -/
  | confined
  /-- Art. 84(1): any other establishment keeping terrestrial animals or germinal products. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 94(1): approval is needed before commencing activities (not for Art. 95 confined
status, which is sought by choice). -/
def EstablishmentType.requiresApproval : EstablishmentType → Bool
  | .other | .confined => false
  | _ => true

/-- Arts. 84(1), 84(3) and 85: registration is needed unless the establishment is subject to
approval or exempted by the Member State for insignificant risk. -/
def requiresRegistration (t : EstablishmentType) (exempted85 : Bool) : Bool :=
  !t.requiresApproval && !exempted85

/-- Art. 84(3): approval and registration are exclusive. -/
theorem approval_excludes_registration (t : EstablishmentType) (ex : Bool) :
    !(t.requiresApproval && requiresRegistration t ex) := by
  cases t <;> simp [EstablishmentType.requiresApproval, requiresRegistration]

/-- Arts. 87(1) and 88: transporters of kept ungulates between Member States or with a third
country register, unless exempted. -/
def transporterRegistration (ungulates crossBorder exempted88 : Bool) : Bool :=
  ungulates && crossBorder && !exempted88

/-- Arts. 90(1) and 91: assembly operators independent of an establishment (ungulates and
poultry) register, unless exempted. -/
def assemblyOperatorRegistration (ungulatesOrPoultry exempted91 : Bool) : Bool :=
  ungulatesOrPoultry && !exempted91

/-- Art. 97(1)(a) to (e): conditions for approval. -/
structure Art97 where
  /-- Art. 97(1)(a)(i): quarantine, isolation and biosecurity. -/
  biosecurity : Bool
  /-- Art. 97(1)(a)(ii): surveillance (Arts. 24 and 25). -/
  surveillance : Bool
  /-- Art. 97(1)(a)(iii): record-keeping (Arts. 102 and 103). -/
  records : Bool
  /-- Art. 97(1)(b): adequate facilities, equipment and capacity. -/
  facilities : Bool
  /-- Art. 97(1)(c): no unacceptable risk of spread. -/
  noUnacceptableRisk : Bool
  /-- Art. 97(1)(d): adequately trained personnel. -/
  trainedPersonnel : Bool
  /-- Art. 97(1)(e): a system to demonstrate compliance. -/
  complianceSystem : Bool
  deriving DecidableEq, Repr

/-- Art. 97(1): all conditions met. -/
def Art97.all (r : Art97) : Bool :=
  r.biosecurity && r.surveillance && r.records && r.facilities && r.noUnacceptableRisk &&
    r.trainedPersonnel && r.complianceSystem

/-- Art. 99(3) and (4): approval decisions. -/
inductive Decision where
  /-- Art. 99(3): full approval. -/
  | full
  /-- Art. 99(4): conditional approval. -/
  | conditional
  /-- No approval. -/
  | refused
  deriving DecidableEq, Repr

/-- Art. 95(b): animals move to or from a confined establishment under Art. 137(1) only after
approval of that status under Arts. 97 and 99. -/
def confinedMovementsAllowed (d : Decision) : Bool := d == .full || d == .conditional

/-- Art. 99(2) to (4): after an on-site visit, full approval if Art. 97 is met; otherwise
conditional approval where the main requirements give sufficient guarantees. -/
def art99Decision (r : Art97) (onSiteVisit mainRequirementsMet : Bool) : Decision :=
  if !onSiteVisit then .refused
  else if r.all then .full
  else if mainRequirementsMet then .conditional
  else .refused

/-- Art. 99(2): no approval of any kind without an on-site visit. -/
theorem no_approval_without_visit (r : Art97) (m : Bool) :
    art99Decision r false m = .refused := by
  simp [art99Decision]

/-- Art. 99(3): full approval exactly when Art. 97(1) is met after a visit. -/
theorem full_iff (r : Art97) (v m : Bool) :
    art99Decision r v m = .full ↔ v = true ∧ r.all = true := by
  unfold art99Decision
  cases v <;> cases hr : r.all <;> cases m <;> simp

/-- Art. 94(1) and Art. 84(1): an establishment subject to approval may commence only once
approved (fully or conditionally, Art. 94(2)(b)); others once registered or exempted. -/
def mayCommence (t : EstablishmentType) (registered exempted : Bool) (d : Decision) : Bool :=
  if t.requiresApproval then d == .full || d == .conditional
  else registered || exempted

/-- Art. 94(1): an establishment subject to approval may not commence when refused. -/
theorem refused_no_commence (t : EstablishmentType) (h : t.requiresApproval = true)
    (r e : Bool) : mayCommence t r e .refused = false := by
  simp [mayCommence, h]

/-- Art. 99(5): the outcome of the review of a conditional approval. -/
inductive ConditionalOutcome where
  /-- Art. 99(5), first subparagraph: full approval. -/
  | full
  /-- Art. 99(5), second subparagraph: conditional approval prolonged. -/
  | prolonged
  /-- Art. 94(2)(b): no final approval; activity ceases. -/
  | lapse
  deriving DecidableEq, Repr

/-- Art. 99(5): the three-month check, or six months in total after prolongation. -/
def checkWindow (granted : Date) (prolonged : Bool) : Date :=
  granted.addMonths (if prolonged then 6 else 3)

/-- Art. 99(5): six-month cap on conditional approval. -/
def conditionalCap (granted : Date) : Date := granted.addMonths 6

/-- Art. 99(5): full approval if all requirements are met at a check within the window;
prolongation if clear progress and the cap is not reached; otherwise cessation. -/
def art99_5 (granted check : Date) (prolonged allMet progress : Bool) : ConditionalOutcome :=
  if check.toDays ≤ (checkWindow granted prolonged).toDays ∧
      check.toDays ≤ (conditionalCap granted).toDays then
    if allMet then .full
    else if progress ∧ check.toDays < (conditionalCap granted).toDays then .prolonged
    else .lapse
  else .lapse

/-- Art. 99(5): after the six-month cap, no full approval and no prolongation. -/
theorem after_cap_lapse (g c : Date) (p a pr : Bool)
    (h : (conditionalCap g).toDays < c.toDays) : art99_5 g c p a pr = .lapse := by
  unfold art99_5
  split
  · rename_i hc
    omega
  · rfl

/-- Art. 99(5): full approval requires all requirements to be met. -/
theorem full_needs_allMet (g c : Date) (p pr : Bool) : art99_5 g c p false pr ≠ .full := by
  unfold art99_5
  repeat' split
  all_goals simp_all

/-- Art. 99(5): the window starts on the grant of conditional approval. -/
theorem grant_le_window {g : Date} (hg : g.Valid) (p : Bool) :
    g.toDays ≤ (checkWindow g p).toDays :=
  Date.toDays_le_addMonths hg _

/-- Art. 100(2): outcomes of the review of an approval. -/
inductive ReviewOutcome where
  /-- Art. 100(1): approval kept. -/
  | maintain
  /-- Art. 100(2), second subparagraph: suspension instead of withdrawal is possible. -/
  | suspensionPossible
  /-- Art. 100(2), first subparagraph: withdrawal procedure. -/
  | withdrawalProcedure
  deriving DecidableEq, Repr

/-- Art. 100(2): serious deficiencies without adequate guarantees lead to withdrawal; with a
guarantee of elimination within a reasonable time, suspension is possible. -/
def art100 (seriousDeficiencies adequateGuarantees : Bool) : ReviewOutcome :=
  if !seriousDeficiencies then .maintain
  else if adequateGuarantees then .suspensionPossible
  else .withdrawalProcedure

/-- Art. 100(3): restoration after suspension, or a new grant after withdrawal, only on full
compliance. -/
def mayRestore (fullCompliance : Bool) : Bool := fullCompliance

/-- Art. 101(1): an entry in the registers; the approved-establishments register is public
(as far as relevant for intra-Union movements). -/
def publicRegister (approved relevantForMovements : Bool) : Bool :=
  approved && relevantForMovements

/-! ## Repeals and transitional measures (Arts. 270 to 272, 277) -/

/-- Art. 270(1) and (2): the repealed acts. -/
inductive RepealedAct where
  | dec78_642 | dec89_455 | dec90_678 | dir79_110 | dir81_6 | dir90_423 | dir92_36 | dir98_99
  | dir64_432 | dir77_391 | dir78_52 | dir80_1095 | dir82_894 | dir88_407 | dir89_556
  | dir90_429 | dir91_68 | dec91_666 | dir92_35 | dir92_65 | dir92_66 | dir92_118 | dir92_119
  | dec95_410 | dir2000_75 | dec2000_258 | dir2001_89 | dir2002_60 | dir2002_99 | dir2003_85
  | reg21_2004 | dir2004_68 | dir2005_94 | dir2006_88 | dir2008_71 | dir2009_156 | dir2009_158
  | reg576_2013
  deriving DecidableEq, Repr

/-- Art. 270(1): acts repealed from entry into force (Art. 283). -/
def art270_1 : List RepealedAct :=
  [.dec78_642, .dec89_455, .dec90_678, .dir79_110, .dir81_6, .dir90_423, .dir92_36, .dir98_99]

/-- Art. 270(2): acts repealed from 21 April 2021. -/
def art270_2 : List RepealedAct :=
  [.dir64_432, .dir77_391, .dir78_52, .dir80_1095, .dir82_894, .dir88_407, .dir89_556,
   .dir90_429, .dir91_68, .dec91_666, .dir92_35, .dir92_65, .dir92_66, .dir92_118, .dir92_119,
   .dec95_410, .dir2000_75, .dec2000_258, .dir2001_89, .dir2002_60, .dir2002_99, .dir2003_85,
   .reg21_2004, .dir2004_68, .dir2005_94, .dir2006_88, .dir2008_71, .dir2009_156, .dir2009_158,
   .reg576_2013]

/-- Art. 270: eight and thirty acts. -/
theorem art270_counts : art270_1.length = 8 ∧ art270_2.length = 30 := by decide

/-- Art. 270 and Art. 283: the date from which an act is repealed. -/
def RepealedAct.repealDate (x : RepealedAct) : Date :=
  if x ∈ art270_1 then Provision.art270_1.appliesFrom else applicationDate

/-- Arts. 271(1) and 272(1): three years after the date of application. -/
def art271End : Date := applicationDate.addMonths 36

/-- Arts. 271(1) and 272(1): the end date is 21 April 2024. -/
theorem art271End_eq : art271End = ⟨2024, 4, 21⟩ := by decide

/-- Art. 277: Regulation 576/2013 for non-commercial movements of pet animals until
21 April 2026. -/
def art277End : Date := ⟨2026, 4, 21⟩

/-- Arts. 271(1) and 272(1): the end of continued application, or an earlier delegated date. -/
def cappedEnd (earlier : Option Date) : Date :=
  match earlier with
  | some e => if e.toDays ≤ art271End.toDays then e else art271End
  | none => art271End

/-- Arts. 271(1), 272(1) and 277: the date until which a repealed act continues to apply. -/
def continuedEnd (x : RepealedAct) (earlier : Option Date) : Option Date :=
  match x with
  | .reg21_2004 | .dir2008_71 => some (cappedEnd earlier)
  | .dir92_66 | .dir2000_75 | .dir2001_89 | .dir2002_60 | .dir2003_85 | .dir2005_94 =>
    some (cappedEnd earlier)
  | .reg576_2013 => some art277End
  | _ => none

/-- Arts. 270 to 272 and 277: whether a repealed act still applies on a date (for Regulation
576/2013, only to non-commercial movements of pet animals). -/
def stillApplies (x : RepealedAct) (earlier : Option Date) (d : Date) : Bool :=
  decide (d.toDays < x.repealDate.toDays) ||
    (match continuedEnd x earlier with
     | some e => decide (d.toDays < e.toDays)
     | none => false)

/-- Arts. 270 to 272 and 277: if a repealed act applies on a date, it applied on every earlier
date. -/
theorem stillApplies_antitone (x : RepealedAct) (e : Option Date) {d d' : Date}
    (hd : d'.toDays ≤ d.toDays) (h : stillApplies x e d = true) : stillApplies x e d' = true := by
  unfold stillApplies at h ⊢
  cases hc : continuedEnd x e with
  | none =>
    simp only [hc, Bool.or_false, decide_eq_true_eq] at h ⊢
    omega
  | some y =>
    simp only [hc, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
    omega

/-- Art. 272(1): the Avian Influenza Directive 2005/94/EC still applied after 21 April 2021 when
no earlier date is set (counterexample to "everything in Art. 270(2) stopped on 21 April
2021"). -/
theorem dir2005_94_after_application : stillApplies .dir2005_94 none ⟨2021, 6, 1⟩ = true := by
  decide

/-- Art. 270(2): Directive 64/432/EEC has no transitional extension. -/
theorem dir64_432_repealed : stillApplies .dir64_432 none applicationDate = false := by
  decide

end EuLaw.Agriculture.AnimalHealth
