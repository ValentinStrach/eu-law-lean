import EuLawLean.Food.FoodInformation
import EuLawLean.Food.NutritionHealthClaims
import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Natural mineral waters, Directive 2009/54/EC

Directive 2009/54/EC of the European Parliament and of the Council of 18 June 2009 on the
exploitation and marketing of natural mineral waters (Recast) (OJ L 164, 26.6.2009, p. 45),
ELI <http://data.europa.eu/eli/dir/2009/54/oj>.

Version used: the text 32009L0054 retrieved from CELLAR. CELLAR records no amending act and no
corrigendum, so the text read is the text in force. Pending proposals were not checked against
their text; none is modelled.

Implementing acts read in this run (Art. 12 and Art. 4(1)(b), (c); by Art. 16, second
paragraph, references to Directive 80/777/EEC in them are read as references to this
Directive):
* Commission Directive 2003/40/EC (text 32003L0040 as published, OJ L 126, 22.5.2003, p. 34;
  whether it was later amended was not checked): Art. 4(1), (3) (the statement for fluoride
  above 1,5 mg/l and the actual fluoride content), Art. 5 (conditions for ozone-enriched air),
  Art. 6 (the ozone label wording), Art. 7 (both apply to spring waters). Its Annex I table of
  maximum limits was not legible in the retrieved text and is not modelled.
* Commission Regulation (EU) No 115/2010 (text 32010R0115, OJ L 37, 10.2.2010, p. 13): Art. 1
  (fluoride removal by activated alumina allowed, under Art. 4(1)(c) of the Directive), Art. 3(1)
  (notification at least three months before use), Art. 4 (label wording).

Checked figures and rules:
* Art. 1(1), (2): waters extracted in a Member State, or in a third country and imported,
  recognised by a Member State authority as satisfying Annex I, Section I; for third-country
  waters a certification by the country of extraction (Annex I, Section I, and regular checks
  of Annex II, point 2) valid for at most five years; renewal before the end avoids a new
  recognition. Art. 1(3): medicinal products (Directive 2001/83/EC) and waters used at source
  for curative purposes in thermal or hydromineral establishments are excluded. Art. 15: waters
  intended for export to third countries are excluded.
* Art. 2: only Art. 1 waters complying with the Directive may be marketed as natural mineral
  water.
* Art. 3 with Annex II, points 1 to 4: permission to exploit after compliance with Annex I,
  Section I; equipment against contamination; tank transport banned unless authorised in that
  Member State on 17 July 1980 (natural mineral water) or 13 December 1996 (spring water), for
  water extracted, exploited and marketed in that Member State; suspension of exploitation
  when the water is polluted and no longer meets Art. 5.
* Art. 4(1)(a) to (d), (2), (3): the closed list of treatments (separation of unstable
  elements by filtration or decanting, possibly after oxygenation; ozone-enriched air for iron,
  manganese and sulphur compounds and arsenic, under Commission conditions, notified and
  specifically controlled; separation of other undesirable constituents under the same
  conditions; elimination of free carbon dioxide by exclusively physical methods), the only
  addition (carbon dioxide under Annex I, Section III), and the ban on any disinfection, on
  bacteriostatic additions and on any treatment likely to change the viable colony count.
* Art. 5(1): after bottling, at most 100 per ml at 20 to 22 °C in 72 hours and 20 per ml at
  37 °C in 24 hours, measured within 12 hours of bottling at 4 °C ± 1 °C; at source the guide
  figures 20 and 5 per ml, which are not maximum concentrations. Art. 5(2): free from
  parasites and pathogenic micro-organisms, from E. coli and other coliforms, faecal
  streptococci and Pseudomonas aeruginosa in any 250 ml sample, and from sporulated
  sulphite-reducing anaerobes in any 50 ml sample. Art. 5(3): at marketing, only the normal
  increase of the count at source and no organoleptic defects.
* Art. 6: tamper-proof closures.
* Art. 7(1): the four sales descriptions and the indication "fully de-carbonated" or
  "partially de-carbonated" after a treatment of Art. 4(1)(d). Art. 7(2): analytical
  composition, place and name of the spring, information on treatments of Art. 4(1)(b), (c).
* Art. 8(1) to (3): place names in trade descriptions; one spring, one trade description;
  the spring name or place in letters at least one and a half times the height and width of
  the largest letters of a different trade description.
* Art. 9(1)(b): drinking water not satisfying Annex I, Section I may not use "mineral water".
  Art. 9(2): no claim of prevention, treatment or cure of a human illness; Annex III
  indications if they meet its criteria (or national criteria where Annex III gives none) and
  rest on physico-chemical and, where necessary, clinical analyses; national authorisation of
  "stimulates digestion", "may facilitate the hepato-biliary functions" and similar.
  Art. 9(4): the conditions for the term "spring water".
* Art. 10: no impediment by non-harmonised national rules to trade in compliant waters;
  Art. 11(1): temporary restriction or suspension on detailed grounds.
* Art. 17: entry into force on the 20th day following publication (26 June 2009), i.e.
  16 July 2009.
* Annex I, Section I, points 1 to 3: the definition; clinical analyses optional for waters
  considered natural mineral waters before 17 July 1980, in particular with at least 1 000 mg
  of total solids in solution or 250 mg of free carbon dioxide per kg. Section II, point 1.3:
  microbiological analyses at source. Section III: the three effervescent categories.
* Annex III: all sixteen indications and criteria (low mineral content at most 500 mg/l of
  fixed residue, very low at most 50 mg/l, rich in mineral salts above 1 500 mg/l; bicarbonate
  above 600, sulphate 200, chloride 200, calcium 150, magnesium 50, fluoride 1, bivalent iron 1,
  free carbon dioxide 250 ("acidic"), sodium 200 mg/l; suitable for a low-sodium diet below
  20 mg/l of sodium; four indications without criteria).

Differences from the figures given with the request: Annex III sets the indication "contains
fluoride" above 1 mg/l; the statement for fluoride above 1,5 mg/l is not in this Directive but
in Art. 4(1) of Commission Directive 2003/40/EC (modelled here). Fluoride removal is not named
in Art. 4 of the Directive; it falls under Art. 4(1)(c) and is regulated by Regulation
115/2010.

Case law (operative parts read on CELLAR):
* C-207/14 Hotel Sava Rogaška (24 June 2015): "natural mineral water from one and the same
  spring" in Art. 8(2) is water from one or more exits originating in the same water table or
  deposit with identical, stable characteristics under Annex I. Here: `Exit.sameSpring` and
  `singleTradeDescription`.
* C-157/14 Neptune Distribution (17 December 2015): Art. 9(2) with Annex III precludes claims
  that a natural mineral water is low in sodium or suitable for a low-sodium diet where total
  sodium, in all chemical forms, is 20 mg/l or more; Art. 8(1) of Regulation 1924/2006 bars
  "very low sodium/salt" for natural mineral waters. Here: `Analysis.sodium` (total sodium),
  `neptune_lowSodium` and `neptune_veryLowSodium` (reusing `NutritionHealthClaims`).
* C-462/23 Commission v Bulgaria (3 April 2025): failures under Art. 8(2), Art. 7(2)(b) and
  Art. 9(4)(c), including for spring waters. Here: `SpringWater` and its tests.

Assumptions:
* Art. 1(2): a certification "may not exceed a period of five years"; it is read as valid from
  its date until the day before the fifth anniversary (`Date.addMonths` 60).
* Art. 2 and Art. 15: waters outside the scope (Art. 1(3), Art. 15) cannot be marketed as
  natural mineral water under the Directive.
* Art. 4(1)(b)(i), (c)(i): without Commission conditions for use the treatment cannot comply;
  whether the conditions are met is an input.
* Art. 4(3): the ban on treatments likely to change the viable colony count applies to every
  treatment of Art. 4(1); "subject to paragraph 2" is read as sparing the addition of carbon
  dioxide.
* Art. 5(2): a microorganism found in a sample no larger than the stated volume (250 ml or
  50 ml) is a breach; a finding only in a larger sample is not.
* Annex I, Section III: "the usual technical tolerances" are a parameter in mg/l; an
  effervescent water whose bottled content is below the source content minus the tolerance
  falls in none of the three categories (it is de-carbonated, Art. 7(1), second subparagraph).
* Annex I, Section I, point 2, second subparagraph: the figures of 1 000 mg and 250 mg are read
  as examples ("in particular") of waters that keep their pre-1980 characteristics.
* Annex III: units are mg/l except fluoride and bivalent iron, held in µg/l.
* Art. 9(4)(d) and (5): treatments other than those allowed by Art. 4 count only if listed as
  authorised by the Commission or by national provisions (an input list).
-/

namespace EuLaw.Food.MineralWaters

open EuLaw.Time

/-! ## Scope and recognition (Arts. 1, 2, 15; Annex I, Section I) -/

/-- Art. 1(1), (2): where the water was extracted. -/
inductive Extraction where
  /-- Art. 1(1): from the ground of a Member State. -/
  | memberState
  /-- Art. 1(2): from the ground of a third country, imported into the Union. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Annex I, Section I, point 1: the elements of the definition of natural mineral water. -/
structure Nature where
  /-- Microbiologically wholesome within the meaning of Art. 5. -/
  wholesome : Bool
  /-- Originating in an underground water table or deposit. -/
  underground : Bool
  /-- Emerging from a spring tapped at one or more natural or bore exits. -/
  spring : Bool
  /-- (a): characterised by mineral content, trace elements or other constituents. -/
  distinctNature : Bool
  /-- (b): original purity, preserved because the source is protected from pollution. -/
  originalPurity : Bool
  /-- Point 3: composition and temperature stable within natural fluctuation. -/
  stable : Bool
  deriving DecidableEq, Repr

/-- Annex I, Section I, points 1 and 3: whether the water meets the definition. -/
def Nature.satisfies (n : Nature) : Bool :=
  n.wholesome && n.underground && n.spring && n.distinctNature && n.originalPurity && n.stable

/-- Art. 1: the facts on a water for recognition and scope. -/
structure Water where
  extraction : Extraction
  nature : Nature
  /-- Art. 1(1), (2): recognised by the responsible authority of a Member State. -/
  recognised : Bool
  /-- Art. 1(2), second subparagraph: date of the latest certification by the country of
      extraction (Annex I, Section I, and regular checks of Annex II, point 2). -/
  certification : Option Date := none
  /-- Art. 1(3)(a): a medicinal product within Directive 2001/83/EC. -/
  medicinalProduct : Bool := false
  /-- Art. 1(3)(b): used at source for curative purposes in a thermal or hydromineral
      establishment. -/
  curativeAtSource : Bool := false
  /-- Art. 15: intended for export to third countries. -/
  forExport : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(3) and Art. 15: whether the Directive applies. -/
def Water.inScope (w : Water) : Bool :=
  !w.medicinalProduct && !w.curativeAtSource && !w.forExport

/-- Art. 1(2), third subparagraph: the end of the five-year period of a certification. -/
def certificationExpiry (issued : Date) : Date := issued.addMonths 60

/-- Art. 1(2), third subparagraph: a certification is valid from its date until the day before
    its fifth anniversary. -/
def certificationValid (issued today : Date) : Bool :=
  decide (issued.toDays ≤ today.toDays) &&
    decide (today.toDays < (certificationExpiry issued).toDays)

/-- Art. 1(1), (2): whether the water may be recognised on `today`. -/
def Water.recognisable (w : Water) (today : Date) : Bool :=
  w.nature.satisfies &&
    match w.extraction with
    | .memberState => true
    | .thirdCountry =>
      match w.certification with
      | some d => certificationValid d today
      | none => false

/-- Art. 2: only Art. 1 waters complying with the Directive may be marketed as natural mineral
    water (`complies` summarises the other provisions). -/
def mayBeMarketed (w : Water) (today : Date) (complies : Bool) : Bool :=
  w.inScope && w.recognised && w.recognisable today && complies

/-- Art. 1(2): a third-country water without a certification cannot be recognised. -/
theorem thirdCountry_needs_certification (w : Water) (today : Date)
    (h1 : w.extraction = .thirdCountry) (h2 : w.certification = none) :
    w.recognisable today = false := by
  simp [Water.recognisable, h1, h2]

/-- Art. 2 with Art. 1(3)(a): a medicinal product is never marketed as natural mineral water
    under the Directive. -/
theorem medicinal_not_marketed (w : Water) (today : Date) (c : Bool)
    (h : w.medicinalProduct = true) : mayBeMarketed w today c = false := by
  simp [mayBeMarketed, Water.inScope, h]

/-- Art. 2 with Art. 1(1) and Annex I, Section I: a water failing the definition is never
    marketed as natural mineral water. -/
theorem definition_needed (w : Water) (today : Date) (c : Bool)
    (h : w.nature.satisfies = false) : mayBeMarketed w today c = false := by
  simp [mayBeMarketed, Water.recognisable, h]

/-- Annex I, Section I, point 2, second subparagraph: pharmacological, physiological and
    clinical analyses may be optional for a water considered a natural mineral water in its
    Member State of origin before 17 July 1980 and keeping those characteristics, in
    particular with at least 1 000 mg of total solids in solution or 250 mg of free carbon
    dioxide per kg, both at source and after bottling. -/
def clinicalAnalysesOptional (before1980 keepsCharacteristics : Bool)
    (solidsMgPerKg freeCO2MgPerKg : Nat) : Bool :=
  before1980 && (keepsCharacteristics || decide (1000 ≤ solidsMgPerKg) ||
    decide (250 ≤ freeCO2MgPerKg))

/-- Annex I, Section I, point 2: the reference date of 17 July 1980. -/
def recognitionReferenceDate : Date := ⟨1980, 7, 17⟩

/-! ## Exploitation (Art. 3, Annex II) -/

/-- Annex II, point 2(d), second and third subparagraphs: the kind of water. -/
inductive WaterKind where
  | naturalMineral
  | spring
  deriving DecidableEq, Repr

/-- Annex II, point 2(d): the date on which tank transport must have been authorised in the
    Member State (17 July 1980 for natural mineral water, 13 December 1996 for spring
    water). -/
def tankReferenceDate : WaterKind → Date
  | .naturalMineral => ⟨1980, 7, 17⟩
  | .spring => ⟨1996, 12, 13⟩

/-- Annex II, point 2(d): transport other than in containers authorised for distribution to
    the ultimate consumer is prohibited, unless the water is extracted, exploited and marketed
    in one Member State which authorised tank transport from the spring to the bottling plant
    on the reference date. -/
def tankTransportAllowed (domestic authorisedOnReferenceDate : Bool) : Bool :=
  domestic && authorisedOnReferenceDate

/-- Art. 3 with Annex II, points 1 and 2: exploitation and bottling are lawful with permission
    (given after compliance with Annex I, Section I), equipment avoiding contamination and,
    for tank transport, the derogation of point 2(d). -/
def exploitationLawful (permission equipmentOk usesTanks tankDerogation : Bool) : Bool :=
  permission && equipmentOk && (!usesTanks || tankDerogation)

/-- Annex II, point 3: exploitation, in particular bottling, is suspended when the water is
    polluted and no longer meets Art. 5. -/
def mustSuspend (polluted meetsArt5 : Bool) : Bool := polluted && !meetsArt5

/-- Art. 6: containers must be fitted with closures avoiding adulteration or contamination. -/
def containerOk (tamperProofClosure : Bool) : Bool := tamperProofClosure

/-! ## Treatments (Art. 4) -/

/-- Art. 4(1)(a) to (c): constituents that may be separated. -/
inductive Constituent where
  | iron
  | manganese
  | sulphur
  | arsenic
  | fluoride
  | other
  deriving DecidableEq, Repr

/-- Art. 4(1)(b): the constituents for which ozone-enriched air may be used. -/
def Constituent.ozoneTarget : Constituent → Bool
  | .iron | .manganese | .sulphur | .arsenic => true
  | _ => false

/-- Art. 4(3): means of disinfection ("by whatever means"). -/
inductive DisinfectionMeans where
  | chlorine
  | ultraviolet
  | ozone
  | silver
  | other
  deriving DecidableEq, Repr

/-- Art. 4: an operation on natural mineral water in its state at source. -/
inductive Operation where
  /-- Art. 4(1)(a): separation of unstable elements by filtration or decanting, possibly
      preceded by oxygenation. -/
  | separateUnstable (oxygenated : Bool)
  /-- Art. 4(1)(b): separation with ozone-enriched air. -/
  | ozoneSeparation (target : Constituent)
  /-- Art. 4(1)(c): separation of other undesirable constituents. -/
  | separateUndesirable (target : Constituent)
  /-- Art. 4(1)(d): elimination of free carbon dioxide, total or partial. -/
  | removeCO2 (physicalOnly total : Bool)
  /-- Art. 4(2): introduction or reintroduction of carbon dioxide (Annex I, Section III). -/
  | addCO2 (fromSameDeposit : Bool)
  /-- Art. 4(3): any disinfection. -/
  | disinfect (means : DisinfectionMeans)
  /-- Art. 4(3): addition of bacteriostatic elements. -/
  | addBacteriostatic
  /-- Art. 4(2): any other addition. -/
  | addOther
  /-- Art. 4(1): any other treatment. -/
  | otherTreatment
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) to (c), (3): the facts on which the permitted treatments depend. -/
structure Conditions where
  /-- Whether the treatment alters the essential constituents that give the water its
      properties. -/
  altersEssential : Bool := false
  /-- Art. 4(1)(b)(i), (c)(i): complies with the Commission conditions for use (Directive
      2003/40/EC, Art. 5, for ozone; Regulation 115/2010 for activated alumina). -/
  commissionConditions : Bool := true
  /-- Art. 4(1)(b)(ii), (c)(ii): notified to, and specifically controlled by, the competent
      authorities. -/
  notifiedControlled : Bool := true
  /-- Art. 4(3): likely to change the viable colony count. -/
  changesColonyCount : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(1) to (3): whether an operation is allowed. -/
def allowed (c : Conditions) : Operation → Bool
  | .separateUnstable _ => !c.altersEssential && !c.changesColonyCount
  | .ozoneSeparation t =>
    t.ozoneTarget && !c.altersEssential && c.commissionConditions && c.notifiedControlled &&
      !c.changesColonyCount
  | .separateUndesirable t =>
    !t.ozoneTarget && !c.altersEssential && c.commissionConditions && c.notifiedControlled &&
      !c.changesColonyCount
  | .removeCO2 physicalOnly _ => physicalOnly && !c.changesColonyCount
  | .addCO2 _ => true
  | .disinfect _ => false
  | .addBacteriostatic => false
  | .addOther => false
  | .otherTreatment => false

/-- Art. 4: whether every operation applied is allowed. -/
def allAllowed (c : Conditions) (ops : List Operation) : Bool := ops.all (allowed c)

/-- Art. 4(3): disinfection by whatever means is never allowed, whatever the conditions. -/
theorem disinfection_never_allowed (c : Conditions) (m : DisinfectionMeans) :
    allowed c (.disinfect m) = false := rfl

/-- Art. 4(3): a water that has undergone any disinfection fails Art. 4. -/
theorem disinfected_fails (c : Conditions) (ops : List Operation) (m : DisinfectionMeans)
    (h : Operation.disinfect m ∈ ops) : allAllowed c ops = false := by
  unfold allAllowed
  cases hb : ops.all (allowed c) with
  | false => rfl
  | true =>
    rw [List.all_eq_true] at hb
    have := hb _ h
    simp [allowed] at this

/-- Art. 4(3): bacteriostatic additions are never allowed. -/
theorem bacteriostatic_never_allowed (c : Conditions) :
    allowed c .addBacteriostatic = false := rfl

/-- Art. 4(1)(b) and (3): ozone may separate arsenic, but ozone disinfection is banned. -/
theorem ozone_separation_not_disinfection :
    allowed {} (.ozoneSeparation .arsenic) = true ∧ allowed {} (.disinfect .ozone) = false :=
  ⟨rfl, rfl⟩

/-- Art. 4(1)(b), (c): fluoride is not an ozone target; it can only be separated under
    point (c). -/
theorem fluoride_only_under_c (c : Conditions) :
    allowed c (.ozoneSeparation .fluoride) = false := rfl

/-- Art. 4(1)(c): point (c) covers only constituents other than those of points (a), (b). -/
theorem c_excludes_ozone_targets (c : Conditions) (t : Constituent) (h : t.ozoneTarget = true) :
    allowed c (.separateUndesirable t) = false := by
  simp [allowed, h]

/-- Art. 4(1)(d): carbon dioxide may be removed only by exclusively physical methods. -/
theorem removeCO2_physical (c : Conditions) (tot : Bool) :
    allowed c (.removeCO2 false tot) = false := by
  simp [allowed]

/-- Art. 4(1)(a) to (c): an allowed separation never alters the essential constituents. -/
theorem allowed_separation_preserves (c : Conditions) (op : Operation)
    (hop : (∃ o, op = .separateUnstable o) ∨ (∃ t, op = .ozoneSeparation t) ∨
      (∃ t, op = .separateUndesirable t))
    (h : allowed c op = true) : c.altersEssential = false := by
  rcases hop with ⟨o, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ <;> simp [allowed] at h <;> simp [h]

/-- Art. 4(3): apart from the addition of carbon dioxide (Art. 4(2)), no allowed operation
    changes the viable colony count. -/
theorem allowed_keeps_colony_count (c : Conditions) (op : Operation)
    (hop : ∀ b, op ≠ .addCO2 b) (h : allowed c op = true) : c.changesColonyCount = false := by
  cases op with
  | addCO2 b => exact absurd rfl (hop b)
  | _ => simp [allowed] at h <;> simp [h]

/-- Art. 4(2): the introduction or reintroduction of carbon dioxide is always allowed. -/
theorem addCO2_allowed (c : Conditions) (b : Bool) : allowed c (.addCO2 b) = true := rfl

/-- Non-vacuity for Art. 4(1)(b): treatment with ozone-enriched air needs prior notification
    and control. -/
theorem ozone_needs_notification :
    allowed {} (.ozoneSeparation .iron) = true ∧
      allowed { notifiedControlled := false } (.ozoneSeparation .iron) = false :=
  ⟨rfl, rfl⟩

/-- Regulation 115/2010, Art. 3(1): the fluoride removal treatment (activated alumina) is
    notified at least three months before use. -/
def aluminaNotificationOk (notified firstUse : Date) : Bool :=
  decide ((notified.addMonths 3).toDays ≤ firstUse.toDays)

/-! ## Microbiological requirements (Art. 5; Annex I, Section II, point 1.3) -/

/-- Art. 5(1) and Annex I, Section II, point 1.3.3: revivable total colony counts per ml, at 20
    to 22 °C in 72 hours and at 37 °C in 24 hours. -/
structure ColonyCount where
  at22 : Nat
  at37 : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1), second subparagraph: after bottling, at most 100 per ml at 20 to 22 °C and 20
    per ml at 37 °C. -/
def bottledLimitOk (c : ColonyCount) : Bool := decide (c.at22 ≤ 100) && decide (c.at37 ≤ 20)

/-- Art. 5(1), second subparagraph: the count is measured within 12 hours of bottling, the
    water kept at 4 °C ± 1 °C (temperature in tenths of a degree). -/
def measurementValid (hoursAfterBottling tempTenths : Nat) : Bool :=
  decide (hoursAfterBottling ≤ 12) && decide (30 ≤ tempTenths) && decide (tempTenths ≤ 50)

/-- Art. 5(1), third subparagraph: at source, guide figures of 20 per ml at 20 to 22 °C and 5
    per ml at 37 °C; they are not maximum permitted concentrations. -/
def withinSourceGuide (c : ColonyCount) : Bool := decide (c.at22 ≤ 20) && decide (c.at37 ≤ 5)

/-- Art. 5(1): the source guide figures are stricter than the bottled limits. -/
theorem guide_imp_limit (c : ColonyCount) (h : withinSourceGuide c = true) :
    bottledLimitOk c = true := by
  simp only [withinSourceGuide, bottledLimitOk, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 5(1): the converse fails; 50 per ml at 20 to 22 °C is within the bottled limit and
    above the guide figure. -/
theorem limit_not_guide :
    bottledLimitOk ⟨50, 3⟩ = true ∧ withinSourceGuide ⟨50, 3⟩ = false := ⟨rfl, rfl⟩

/-- Art. 5(2)(b) to (d) and Annex I, Section II, point 1.3.2: the indicator organisms. -/
inductive Indicator where
  | eColi
  | otherColiforms
  | faecalStreptococci
  | sulphiteReducingAnaerobes
  | pseudomonasAeruginosa
  deriving DecidableEq, Repr

/-- Art. 5(2)(b) to (d): the sample volume in ml (50 ml for sporulated sulphite-reducing
    anaerobes, 250 ml otherwise). -/
def sampleMl : Indicator → Nat
  | .sulphiteReducingAnaerobes => 50
  | _ => 250

/-- Art. 5(2): a laboratory finding. -/
structure Finding where
  indicator : Indicator
  volumeMl : Nat
  present : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): a finding breaches the requirement if the organism is present in a sample no
    larger than the stated volume. -/
def Finding.breach (f : Finding) : Bool := f.present && decide (f.volumeMl ≤ sampleMl f.indicator)

/-- Art. 5(2): at source and during marketing, free from parasites and pathogenic
    micro-organisms and from the indicator organisms. -/
def art5_2Ok (pathogens : Bool) (fs : List Finding) : Bool := !pathogens && fs.all (!·.breach)

/-- Art. 5(2): a presence found in a sample is also a breach in any smaller sample. -/
theorem breach_smaller (i : Indicator) (v w : Nat) (hw : w ≤ v)
    (h : Finding.breach ⟨i, v, true⟩ = true) : Finding.breach ⟨i, w, true⟩ = true := by
  simp only [Finding.breach, Bool.true_and, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 5(1) to (3): the microbiological state of a bottled water at marketing. -/
structure Microbiology where
  /-- Art. 5(1): count within 12 hours of bottling. -/
  bottled : ColonyCount
  /-- Art. 5(1): the measurement conditions were respected. -/
  hoursAfterBottling : Nat
  tempTenths : Nat
  /-- Art. 5(2)(a). -/
  pathogens : Bool
  /-- Art. 5(2)(b) to (d). -/
  findings : List Finding
  /-- Art. 5(3)(a): the count at marketing results only from the normal increase. -/
  normalIncrease : Bool
  /-- Art. 5(3)(b). -/
  organolepticDefect : Bool
  deriving DecidableEq, Repr

/-- Art. 5: whether the microbiological requirements are met (only measurements taken under
    the conditions of Art. 5(1) count). -/
def Microbiology.ok (m : Microbiology) : Bool :=
  measurementValid m.hoursAfterBottling m.tempTenths && bottledLimitOk m.bottled &&
    art5_2Ok m.pathogens m.findings && m.normalIncrease && !m.organolepticDefect

/-! ## Effervescence and sales description (Art. 7(1), Annex I, Section III) -/

/-- Annex I, Section III: the three categories of effervescent natural mineral water. -/
inductive CO2Category where
  /-- (a): same CO2 content as at source, allowing reintroduction of CO2 from the same table or
      deposit. -/
  | naturallyCarbonated
  /-- (b): CO2 from the same table or deposit, content greater than at source. -/
  | fortifiedFromSpring
  /-- (c): CO2 of another origin added. -/
  | carbonated
  deriving DecidableEq, Repr

/-- Annex I, Section III: the carbon dioxide facts, in mg/l. -/
structure Gas where
  /-- Gives off CO2 spontaneously and visibly under normal temperature and pressure. -/
  effervescent : Bool
  atSource : Nat
  bottled : Nat
  /-- CO2 of an origin other than the water table or deposit was added. -/
  foreignCO2 : Bool := false
  /-- The usual technical tolerances. -/
  tolerance : Nat := 0
  deriving DecidableEq, Repr

/-- Annex I, Section III: the category of an effervescent natural mineral water. -/
def Gas.category (g : Gas) : Option CO2Category :=
  if !g.effervescent then none
  else if g.foreignCO2 then some .carbonated
  else if g.atSource + g.tolerance < g.bottled then some .fortifiedFromSpring
  else if g.atSource ≤ g.bottled + g.tolerance then some .naturallyCarbonated
  else none

/-- Annex I, Section III(c): foreign carbon dioxide always gives "carbonated", whatever the
    amounts. -/
theorem foreign_is_carbonated (g : Gas) (he : g.effervescent = true) (hf : g.foreignCO2 = true) :
    g.category = some .carbonated := by
  simp [Gas.category, he, hf]

/-- Art. 7(1), second subparagraph: the de-carbonation indications. -/
inductive Decarbonation where
  | fully
  | partially
  deriving DecidableEq, Repr

/-- Art. 7(1), second subparagraph, with Art. 4(1)(d): the indication required by the
    operations applied. -/
def decarbonation (ops : List Operation) : Option Decarbonation :=
  if ops.any (fun o => o matches .removeCO2 _ true) then some .fully
  else if ops.any (fun o => o matches .removeCO2 _ false) then some .partially
  else none

/-- Art. 7(1): the sales description and, where relevant, the de-carbonation indication. -/
def salesDescription (cat : Option CO2Category) (d : Option Decarbonation) : List String :=
  [match cat with
    | none => "natural mineral water"
    | some .naturallyCarbonated => "naturally carbonated natural mineral water"
    | some .fortifiedFromSpring => "natural mineral water fortified with gas from the spring"
    | some .carbonated => "carbonated natural mineral water"] ++
  (match d with
    | none => []
    | some .fully => ["fully de-carbonated"]
    | some .partially => ["partially de-carbonated"])

/-! ## Labelling (Arts. 7(2), 8; Directive 2003/40, Arts. 4, 6; Regulation 115/2010, Art. 4) -/

/-- Art. 7(2) and the implementing acts: mandatory label statements. -/
inductive Statement where
  /-- Art. 7(2)(a): analytical composition with the characteristic constituents. -/
  | analyticalComposition
  /-- Art. 7(2)(b): the place where the spring is exploited and the name of the spring. -/
  | placeAndSpringName
  /-- Art. 7(2)(c) with Directive 2003/40, Art. 6. -/
  | ozoneTreatment
  /-- Art. 7(2)(c) with Regulation 115/2010, Art. 4. -/
  | fluorideRemoval
  /-- Art. 7(2)(c), (3): information on another treatment of Art. 4(1)(c) (national rules). -/
  | otherTreatmentInfo
  /-- Directive 2003/40, Art. 4(1). -/
  | fluorideWarning
  /-- Directive 2003/40, Art. 4(3): the actual fluoride content. -/
  | fluorideContent
  deriving DecidableEq, Repr

/-- Directive 2003/40, Art. 6: wording after ozone-enriched air treatment. -/
def ozoneWording : String :=
  "water subjected to an authorised ozone-enriched air oxidation technique"

/-- Regulation 115/2010, Art. 4: wording after fluoride removal with activated alumina. -/
def aluminaWording : String := "water subjected to an authorised adsorption technique"

/-- Directive 2003/40, Art. 4(1): wording above 1,5 mg/l of fluoride. -/
def fluorideWarningWording : String :=
  "contains more than 1,5 mg/l of fluoride: not suitable for regular consumption by infants " ++
    "and children under 7 years of age"

/-- Directive 2003/40, Art. 4(1): the fluoride threshold, 1,5 mg/l, in µg/l. -/
def fluorideWarningUg : Nat := 1500

/-- Art. 7(2) with the implementing acts: the statements required on the label. -/
def requiredStatements (ops : List Operation) (fluorideUg : Nat) : List Statement :=
  [.analyticalComposition, .placeAndSpringName] ++
  (if ops.any (fun o => o matches .ozoneSeparation _) then [.ozoneTreatment] else []) ++
  (if ops.contains (.separateUndesirable .fluoride) then [.fluorideRemoval] else []) ++
  (if ops.any (fun o => o matches .separateUndesirable .other) then [.otherTreatmentInfo]
    else []) ++
  (if fluorideWarningUg < fluorideUg then [.fluorideWarning, .fluorideContent] else [])

/-- Art. 7(2): a label is compliant if it carries every required statement. -/
def labelOk (ops : List Operation) (fluorideUg : Nat) (label : List Statement) : Bool :=
  (requiredStatements ops fluorideUg).all label.contains

/-- Art. 7(2)(a), (b): every label states the composition and the spring. -/
theorem always_spring_name (ops : List Operation) (f : Nat) :
    Statement.placeAndSpringName ∈ requiredStatements ops f := by
  simp [requiredStatements]

/-- Art. 8(1): a place name in a trade description refers to the place of exploitation and is
    not misleading. -/
def placeNameOk (springExploitedThere misleading : Bool) : Bool :=
  springExploitedThere && !misleading

/-- Art. 8(3): where the trade description differs from the spring name or place, that name or
    place is in letters at least one and a half times the height and width of the largest
    letter of the trade description (sizes in tenths of a mm). -/
def letterSizeOk (differs : Bool) (nameH nameW tradeH tradeW : Nat) : Bool :=
  !differs || (decide (3 * tradeH ≤ 2 * nameH) && decide (3 * tradeW ≤ 2 * nameW))

/-- Art. 8(2) as read in C-207/14: an exit identified by its water table or deposit and by its
    characteristics under Annex I. -/
structure Exit where
  aquifer : Nat
  characteristics : Nat
  deriving DecidableEq, Repr

/-- C-207/14: exits belong to one and the same spring when they draw from the same table or
    deposit and the water has identical characteristics. -/
def Exit.sameSpring (a b : Exit) : Bool :=
  a.aquifer == b.aquifer && a.characteristics == b.characteristics

/-- Art. 8(2): a water placed on the market. -/
structure Listing where
  exit : Exit
  tradeDescription : String
  deriving DecidableEq, Repr

/-- Art. 8(2): water from one and the same spring is marketed under one trade description. -/
def singleTradeDescription (ls : List Listing) : Bool :=
  ls.all fun p => ls.all fun q =>
    !p.exit.sameSpring q.exit || p.tradeDescription == q.tradeDescription

/-- Art. 8(2): two trade descriptions for water of the same spring breach the ban. -/
theorem two_descriptions_breach (ls : List Listing) (p q : Listing) (hp : p ∈ ls) (hq : q ∈ ls)
    (hs : p.exit.sameSpring q.exit = true) (hd : p.tradeDescription ≠ q.tradeDescription) :
    singleTradeDescription ls = false := by
  cases h : singleTradeDescription ls with
  | false => rfl
  | true =>
    unfold singleTradeDescription at h
    rw [List.all_eq_true] at h
    have h1 := h p hp
    rw [List.all_eq_true] at h1
    have h2 := h1 q hq
    simp [hs, hd] at h2

/-- C-207/14: water with the same characteristics from different tables is not one spring, so
    Art. 8(2) does not apply to it. -/
theorem different_aquifers :
    singleTradeDescription [⟨⟨1, 7⟩, "Alpha"⟩, ⟨⟨2, 7⟩, "Beta"⟩] = true := by decide

/-! ## Indications (Art. 9, Annex III) -/

/-- Annex III: an analysis, in mg/l except fluoride and bivalent iron in µg/l. `sodium` is the
    total sodium in all chemical forms (C-157/14). -/
structure Analysis where
  fixedResidue : Nat
  bicarbonate : Nat := 0
  sulphate : Nat := 0
  chloride : Nat := 0
  calcium : Nat := 0
  magnesium : Nat := 0
  fluorideUg : Nat := 0
  ferrousIronUg : Nat := 0
  freeCO2 : Nat := 0
  sodium : Nat := 0
  deriving DecidableEq, Repr

/-- Annex III: the sixteen indications. -/
inductive Indication where
  | lowMineralContent
  | veryLowMineralContent
  | richInMineralSalts
  | containsBicarbonate
  | containsSulphate
  | containsChloride
  | containsCalcium
  | containsMagnesium
  | containsFluoride
  | containsIron
  | acidic
  | containsSodium
  | infantFood
  | lowSodiumDiet
  | mayBeLaxative
  | mayBeDiuretic
  deriving DecidableEq, Repr

/-- Annex III: every indication. -/
def allIndications : List Indication :=
  [.lowMineralContent, .veryLowMineralContent, .richInMineralSalts, .containsBicarbonate,
    .containsSulphate, .containsChloride, .containsCalcium, .containsMagnesium,
    .containsFluoride, .containsIron, .acidic, .containsSodium, .infantFood, .lowSodiumDiet,
    .mayBeLaxative, .mayBeDiuretic]

/-- Annex III: the English wording of each indication. -/
def Indication.wording : Indication → String
  | .lowMineralContent => "Low mineral content"
  | .veryLowMineralContent => "Very low mineral content"
  | .richInMineralSalts => "Rich in mineral salts"
  | .containsBicarbonate => "Contains bicarbonate"
  | .containsSulphate => "Contains sulphate"
  | .containsChloride => "Contains chloride"
  | .containsCalcium => "Contains calcium"
  | .containsMagnesium => "Contains magnesium"
  | .containsFluoride => "Contains fluoride"
  | .containsIron => "Contains iron"
  | .acidic => "Acidic"
  | .containsSodium => "Contains sodium"
  | .infantFood => "Suitable for the preparation of infant food"
  | .lowSodiumDiet => "Suitable for a low-sodium diet"
  | .mayBeLaxative => "May be laxative"
  | .mayBeDiuretic => "May be diuretic"

/-- Annex III: the criterion of each indication, or `none` where the Annex gives none (a dash in the table). -/
def Indication.criterion : Indication → Analysis → Option Bool
  | .lowMineralContent, a => some (decide (a.fixedResidue ≤ 500))
  | .veryLowMineralContent, a => some (decide (a.fixedResidue ≤ 50))
  | .richInMineralSalts, a => some (decide (1500 < a.fixedResidue))
  | .containsBicarbonate, a => some (decide (600 < a.bicarbonate))
  | .containsSulphate, a => some (decide (200 < a.sulphate))
  | .containsChloride, a => some (decide (200 < a.chloride))
  | .containsCalcium, a => some (decide (150 < a.calcium))
  | .containsMagnesium, a => some (decide (50 < a.magnesium))
  | .containsFluoride, a => some (decide (1000 < a.fluorideUg))
  | .containsIron, a => some (decide (1000 < a.ferrousIronUg))
  | .acidic, a => some (decide (250 < a.freeCO2))
  | .containsSodium, a => some (decide (200 < a.sodium))
  | .infantFood, _ => none
  | .lowSodiumDiet, a => some (decide (a.sodium < 20))
  | .mayBeLaxative, _ => none
  | .mayBeDiuretic, _ => none

/-- Annex III: whether the analysis meets the Annex criterion (false where there is none). -/
def Indication.meets (i : Indication) (a : Analysis) : Bool := (i.criterion a).getD false

/-- Art. 9(2), second subparagraph: an Annex III indication is authorised if it meets the
    Annex criterion or, where the Annex gives none, the national criterion, and rests on
    physico-chemical and, where necessary, clinical analyses (Annex I, Section I, point 2). -/
def Indication.authorised (i : Indication) (a : Analysis) (nationalCriterion scientific : Bool) :
    Bool :=
  scientific && (i.criterion a).getD nationalCriterion

/-- Annex III: the indications without a Union criterion are exactly the infant-food, laxative
    and diuretic ones. -/
theorem no_criterion (i : Indication) (a : Analysis) :
    i.criterion a = none ↔ i = .infantFood ∨ i = .mayBeLaxative ∨ i = .mayBeDiuretic := by
  cases i <;> simp [Indication.criterion]

/-- Annex III: "very low mineral content" implies "low mineral content". -/
theorem veryLow_imp_low (a : Analysis) (h : Indication.veryLowMineralContent.meets a = true) :
    Indication.lowMineralContent.meets a = true := by
  simp only [Indication.meets, Indication.criterion, Option.getD_some, decide_eq_true_eq] at h ⊢
  omega

/-- Annex III: "low mineral content" and "rich in mineral salts" exclude each other. -/
theorem low_rich_exclusive (a : Analysis) (h : Indication.lowMineralContent.meets a = true) :
    Indication.richInMineralSalts.meets a = false := by
  simp only [Indication.meets, Indication.criterion, Option.getD_some, decide_eq_true_eq,
    decide_eq_false_iff_not] at h ⊢
  omega

/-- Annex III: "suitable for a low-sodium diet" and "contains sodium" exclude each other. -/
theorem lowSodium_sodium_exclusive (a : Analysis) (h : Indication.lowSodiumDiet.meets a = true) :
    Indication.containsSodium.meets a = false := by
  simp only [Indication.meets, Indication.criterion, Option.getD_some, decide_eq_true_eq,
    decide_eq_false_iff_not] at h ⊢
  omega

/-- Annex III: between 51 and 500 mg/l the water is low but not very low in minerals. -/
theorem low_not_veryLow :
    Indication.lowMineralContent.meets ⟨300, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩ = true ∧
      Indication.veryLowMineralContent.meets ⟨300, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩ = false :=
  ⟨rfl, rfl⟩

/-- Directive 2003/40, Art. 4(1), and Annex III: a water needing the fluoride statement also
    meets "contains fluoride". -/
theorem warning_imp_contains (ops : List Operation) (a : Analysis)
    (h : Statement.fluorideWarning ∈ requiredStatements ops a.fluorideUg) :
    Indication.containsFluoride.meets a = true := by
  by_cases hf : fluorideWarningUg < a.fluorideUg
  · simp only [Indication.meets, Indication.criterion, Option.getD_some, decide_eq_true_eq]
    simp only [fluorideWarningUg] at hf
    omega
  · simp [requiredStatements, hf] at h

/-- Annex III and Directive 2003/40: the converse fails; at 1,2 mg/l the water "contains
    fluoride" without the statement for infants. -/
theorem contains_without_warning :
    Indication.containsFluoride.meets { fixedResidue := 200, fluorideUg := 1200 } = true ∧
      Statement.fluorideWarning ∉ requiredStatements [] 1200 := by
  refine ⟨rfl, ?_⟩
  simp [requiredStatements, fluorideWarningUg]

/-- C-157/14, point 1 (second paragraph): with total sodium of 20 mg/l or more, "suitable for
    a low-sodium diet" is not authorised, whatever national criteria and analyses exist. -/
theorem neptune_lowSodium (a : Analysis) (n s : Bool) (h : 20 ≤ a.sodium) :
    Indication.lowSodiumDiet.authorised a n s = false := by
  simp only [Indication.authorised, Indication.criterion, Option.getD_some]
  have : decide (a.sodium < 20) = false := by simp; omega
  simp [this]

/-- C-157/14, point 1 (first paragraph), with the Annex to Regulation 1924/2006: the claim "very
    low sodium/salt" is never available for a natural mineral water. -/
theorem neptune_veryLowSodium (c : NutritionHealthClaims.Composition)
    (h : c.naturalMineralWater = true) : NutritionHealthClaims.veryLowSodium c = false := by
  simp [NutritionHealthClaims.veryLowSodium, h]

/-- Art. 9(2): a claim on a natural mineral water. -/
inductive Claim where
  /-- First subparagraph: prevention, treatment or cure of a human illness. -/
  | diseaseProperty
  /-- Second subparagraph: an Annex III indication. -/
  | annexIII (i : Indication)
  /-- Third subparagraph: "stimulates digestion", "may facilitate the hepato-biliary
      functions" or similar, or another indication compatible with the principles. -/
  | nationallyAuthorisable
  deriving DecidableEq, Repr

/-- Art. 9(2): whether a claim is allowed. -/
def claimAllowed (cl : Claim) (a : Analysis) (nationalCriterion scientific msAuthorised : Bool) :
    Bool :=
  match cl with
  | .diseaseProperty => false
  | .annexIII i => i.authorised a nationalCriterion scientific
  | .nationallyAuthorisable => msAuthorised

/-- Art. 9(2), first subparagraph: disease claims are never allowed. -/
theorem disease_claim_banned (a : Analysis) (n s m : Bool) :
    claimAllowed .diseaseProperty a n s m = false := rfl

/-- Art. 9(1)(b): packaged drinking water not satisfying Annex I, Section I, may not use the
    description "mineral water". -/
def mineralWaterTermAllowed (satisfiesAnnexI : Bool) : Bool := satisfiesAnnexI

/-! ## Spring water (Art. 9(4), (5)) -/

/-- Art. 9(4): the facts for the term "spring water". -/
structure SpringWater where
  /-- Intended for human consumption in its natural state and bottled at source. -/
  naturalStateBottledAtSource : Bool
  /-- (a): Annex II, points 2 and 3. -/
  annexII : Bool
  /-- (b): the microbiological requirements of Art. 5. -/
  art5 : Bool
  /-- (c): Art. 7(2)(b), place and name of the spring on the label. -/
  springNamed : Bool
  /-- (c): Art. 7(2)(c), information on treatments. -/
  treatmentInfo : Bool
  /-- (c): Art. 8, one spring one trade description and letter size. -/
  art8 : Bool
  /-- (d): the operations applied. -/
  treatments : List Operation
  /-- Third subparagraph: Directive 98/83/EC on drinking water. -/
  drinkingWaterDirective : Bool
  deriving DecidableEq, Repr

/-- Art. 9(4), (5): whether the term "spring water" may be used; `extra` lists treatments
    authorised by the Commission or by national provisions (Art. 9(4)(d), (5)). -/
def SpringWater.termAllowed (s : SpringWater) (c : Conditions) (extra : List Operation) : Bool :=
  s.naturalStateBottledAtSource && s.annexII && s.art5 && s.springNamed && s.treatmentInfo &&
    s.art8 && s.treatments.all (fun o => allowed c o || extra.contains o) &&
    s.drinkingWaterDirective

/-- C-462/23: a label without the name of the spring bars the term "spring water". -/
theorem spring_needs_name (s : SpringWater) (c : Conditions) (e : List Operation)
    (h : s.springNamed = false) : s.termAllowed c e = false := by
  simp [SpringWater.termAllowed, h]

/-! ## Free movement and safeguard (Arts. 10, 11) -/

/-- Art. 10 and Art. 11(1): trade in a natural mineral water may be impeded only if it does not
    comply with the Directive or under a temporary safeguard on detailed grounds (non-compliance
    or danger to public health), notified at once to the Commission and the Member States. -/
def tradeMayBeImpeded (complies detailedGrounds notified : Bool) : Bool :=
  !complies || (detailedGrounds && notified)

/-- Art. 10: a compliant water without an Art. 11 safeguard circulates freely. -/
theorem compliant_free (n : Bool) : tradeMayBeImpeded true false n = false := rfl

/-! ## Entry into force (Art. 17) and other food law -/

/-- Art. 17: publication in OJ L 164 of 26 June 2009. -/
def published : Date := ⟨2009, 6, 26⟩

/-- Art. 17: entry into force on the 20th day following publication, 16 July 2009. -/
theorem entry_into_force :
    Institutions.OfficialJournal.entryIntoForce published none = ⟨2009, 7, 16⟩ := by decide

/-- Regulation 1169/2011, Annex V (waters): a bottle of natural mineral water as a food. -/
def bottle : FoodInformation.Food :=
  { name := "natural mineral water", ingredients := [], largestSurface := 30000,
    netQuantity := 1500, liquid := true, annexV := some .water }

/-- Regulation 1169/2011, Art. 16(3) and Annex V: no mandatory nutrition declaration for the
    water; Art. 7(2)(a) of the Directive requires the analytical composition instead. -/
theorem bottle_no_nutrition : bottle.nutritionRequired = false := by decide

end EuLaw.Food.MineralWaters
