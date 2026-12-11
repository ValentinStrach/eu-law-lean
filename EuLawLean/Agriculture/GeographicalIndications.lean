import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.IP.TradeMark

/-!
# Geographical indications, traditional specialities guaranteed and optional quality terms, Regulation (EU) 2024/1143

Regulation (EU) 2024/1143 of the European Parliament and of the Council of 11 April 2024 on
geographical indications for wine, spirit drinks and agricultural products, as well as
traditional specialities guaranteed and optional quality terms for agricultural products,
amending Regulations (EU) No 1308/2013, (EU) 2019/787 and (EU) 2019/1753 and repealing Regulation
(EU) No 1151/2012 (OJ L, 2024/1143, 23.4.2024), ELI <http://data.europa.eu/eli/reg/2024/1143/oj>,
consolidated version 02024R1143-20260318,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02024R1143-20260318>, retrieved from
CELLAR in December 2026. Amendment checked: M1 Regulation (EU) 2026/471 of 24 February 2026
(OJ L, 2026/471, 26.2.2026), which deleted the second subparagraph of Art. 37(5) and added the
transitional rule for products labelled before 14 May 2026; it is included in the consolidated
version. CELLAR records no later amending act. CELLAR links no judgment of the Court of Justice
to this Regulation; none is cited. Pending proposals were not checked against their text; none
is modelled.

Day numbers come from `EuLaw.Time`; Union time limits are computed with Regulation 1182/71
(`Reg1182_71.periodEnd`). Shares are in basis points (50 % = 5 000). Trade mark precedence
reuses `EuLaw.IP.TradeMark.isEarlier`. The wine and spirit drink definitions (Regulation
1308/2013, Regulation 2019/787) are not modelled: whether a product is wine or a spirit drink is
an input.

## Checked figures and rules
* Art. 1: the quality schemes (PDO and PGI for wine and agricultural products, GIs for spirit
  drinks; TSG and optional quality terms).
* Art. 2(1)(d): "production step" includes raw materials, processing, preparation, ageing.
  Art. 2(1)(h): generic term. Art. 2(3): "traditional": proven historical usage by producers in
  a community, for at least 30 years.
* Art. 5(1): Title II covers wine, spirit drinks and agricultural products: CN Chapters 1 to 23
  and the Annex I headings (25.01, 32.03, 33.01, 35.01 to 35.05, 41.01 to 41.03, 43.01, 45.01,
  50.01 to 50.03, 51.01 to 51.03, 52.01 to 52.03, 53.01, 53.02), except wine and spirit drinks.
* Art. 9: applicant producer group; single producer under Art. 9(3)(a) to (c); designated
  authority for spirit drinks under Art. 9(2); joint cross-border application Art. 9(4).
* Art. 10(4): national opposition period of at least one month from publication (applies from
  1 January 2025, Art. 97; Art. 91(c) keeps Art. 49(3) first subparagraph of Regulation 1151/2012
  until 31 December 2024).
* Art. 11: transitional national protection from the lodging at Union stage until the
  registration decision enters into force or the application is withdrawn.
* Art. 15(2): Commission examination at most six months from reception; where it requests
  information, at most five months from the applicant's reply. Art. 15(3): delay notice with an
  estimate not exceeding one month. Art. 16(2) and (3): exemption from those deadlines while a
  national challenge is communicated.
* Art. 17(1): opposition within three months of publication under Art. 15(4). Art. 17(3): an
  opposition not stating that it opposes registration is void. Art. 17(4): invitation to
  consult within five months of publication; consultations up to three months, extendable once
  by up to three months. Art. 17(6): notification of the result within one month of the end of
  consultations. Art. 18(1): notice of comments within three months; Art. 18(2): it confers no
  rights and triggers no opposition.
* Art. 19(1): grounds of admissibility, including products legally on the market for at least
  five years before publication.
* Art. 20(1) to (3): transitional periods up to five years, and up to 15 years in total with at
  least 25 years of consistent and fair use, no intent to profit and no misleading. Art. 20(5):
  country of origin visible. Art. 20(6): national compliance period up to 10 years if five
  years of continuous legal marketing were referred to in the national opposition procedure;
  Art. 20(7): extension by up to five years where registration takes more than five years.
* Art. 21: rejection, registration without opposition, registration after agreement, decision
  under the examination procedure.
* Art. 22(4): documentation kept 10 years after cancellation.
* Art. 24: Union amendments (change of the single document and change of name or use, of
  category for wine and spirit drinks, of legal name for spirit drinks, risk of voiding the link,
  further marketing restrictions); standard amendments; temporary amendments (sanitary or
  phytosanitary measures, or formally recognised natural disaster, adverse weather or market
  disturbance). Art. 24(1): a recognised producer group is the only applicant where it exists.
* Art. 25(1)(b): cancellation after at least seven consecutive years without a product on the
  market. Art. 25(2): request by producers, only by the recognised producer group where it
  exists. Art. 25(3): one-year bar on other intellectual property rights after cancellation,
  except earlier rights. Art. 25(5): consultation of at least one month.
* Art. 26(1): protection against direct or indirect commercial use (comparable products, or
  exploitation of reputation), misuse, imitation or evocation (even with the true origin, a
  translation or "style", "type" and similar), false or misleading indications and misleading
  practices, including as an ingredient. Art. 26(2): domain names. Art. 26(4): goods in transit,
  distance selling, export. Art. 26(6): no genericide. Art. 26(7): the generic term of a
  compound name.
* Art. 27(1): use in the name of a processed product (no comparable product, essential
  characteristic, percentage on the label); Art. 27(2): prior notification to the recognised
  producer group, acknowledgement within four months; Art. 27(4): not for spirit drinks.
* Arts. 28 to 30 and Art. 48(1): generic terms, homonyms, reputed trade marks and plant variety
  or animal breed denominations bar registration.
* Art. 31(1) to (4): later trade mark applications are rejected; earlier good-faith marks
  coexist; date of first protection where no Union-stage application was submitted.
* Art. 32: producer group criteria (32(1)), non-producer members not in control (32(2)), tasks
  (32(4)), Member State tasks (b), (e), (f) where no group exists (32(6)).
* Art. 33(2): recognition: a legal form and more than 50 % of the producers, or a national
  minimum share of members and more than 50 % of volume or value. Art. 33(3): exclusive tasks.
  Art. 33(6): a single recognised group for a cross-border area, none without agreement.
  Art. 33(7): national recognitions before 13 May 2024 adapt by 14 May 2026, extendable once
  by at most one year.
* Art. 36: right to use for any operator complying with the specification.
* Art. 37(3) and (4): Union symbol mandatory for Union agricultural products, optional for
  spirit drinks. Art. 37(5) (as amended by 2026/471): producer name, voluntary for the small
  packaging of Art. 16(2) of Regulation 1169/2011, not required for products labelled before
  14 May 2026. Art. 37(8): symbols only after publication of the registration act.
* Art. 46(1): PDO: origin in a place, region or exceptionally a country; quality essentially or
  exclusively due to the geographical environment; all production steps in the area.
  Art. 46(2): PGI: origin in a place, region or country; quality, reputation or characteristic
  essentially attributable to origin; at least one step in the area. Art. 46(3): raw materials
  (only live animals, meat and milk) from a larger or different area, recognised as PDO in the
  country of origin before 1 May 2004.
* Art. 47(1) to (3): PDO feed from the area; outside feed at most 50 % of dry matter on an
  annual basis where sourcing is not practicable and quality is unaffected; temporary amendment
  derogation where the link is not entirely voided.
* Art. 51: TSG scope (Annex I TFEU products for human consumption and Annex II), not spirit
  drinks or grapevine products except wine-vinegars.
* Art. 53(1), (2) and (4): TSG eligibility. Art. 55(1) and (2): TSG producer groups.
* Arts. 59 and 61: TSG examination and opposition deadlines, identical to Arts. 15 and 17.
  Art. 62: TSG grounds of opposition. Art. 63(1): TSG transitional period up to five years after
  five years of legal use. Art. 64: TSG decision. Art. 68(1) and (3): TSG protection.
* Art. 82(1): "mountain product".
* Art. 90(1), (2), (5) and (6): pending applications received before 13 May 2024; Arts. 17,
  19, 20(1) to (5), 21 and Arts. 61 to 64 apply where publication for opposition is after
  13 May 2024. Art. 92(1) and (2): national GIs outside Regulation 1151/2012 lose protection on
  14 May 2025 unless an application is submitted before that date.
* Art. 97: published 23 April 2024, in force on the twentieth day (13 May 2024), applicable
  from 13 May 2024; Art. 10(4) and (5), Art. 39(1) and Art. 45 from 1 January 2025.

## Assumptions
* Art. 46: the PDO link of Art. 46(1)(b) is read as implying the PGI link of Art. 46(2)(b);
  the model keeps both as inputs, and `pdo_is_pgi` takes this as a hypothesis.
* Art. 46: a product has at least one production step; with Art. 46(3), the inclusion
  needs at least one step that is not a derogable raw-material step (counterexamples below).
* Art. 15(2): where the Commission requests information, the five-month period from the reply
  replaces the six-month period from reception.
* Art. 15(3): the estimated time is counted from the delay notice.
* Art. 17(4): consultations run from the invitation; the single extension brings the maximum to
  six months.
* Art. 20(1) and (3), Art. 19(1)(c), Art. 63(1), Art. 2(3): "at least n years preceding" a date
  is a calendar period of 12 n months ending on or before that date.
* Art. 20(3): the conditions of Art. 20(1) must also be met ("provided that it is also shown").
* Art. 25(1)(b): the seven years are counted from the last placing on the market.
* Art. 25(3): the bar covers filings up to the end of the anniversary of the cancellation
  (Reg 1182/71 Art. 3(2)(c) without the working-day extension, as it is a prohibition and not a
  time limit for an act).
* Art. 26(7): "as a general rule" is modelled as an exclusion of points (a) and (b); the
  exceptions are not modelled.
* Art. 27: its conditions are necessary for the use in the name of a processed product; they
  are not modelled as a safe harbour from Art. 26 ("Without prejudice to Article 26").
  Art. 27(2): the producer may start using on the day of the acknowledgement, or on the day after
  the four months expire.
* Art. 31(1) and (3): the trade mark date is the submission (filing) date; a priority date is
  not taken into account. A trade mark filed on the same day as the GI application falls under
  neither paragraph.
* Art. 37(8) and Art. 90(2): "after" a date is strict.
* Art. 92(2): where the application is rejected, national protection continues (`none`); the
  exhaustion of remedies is not modelled.
* Qualitative conditions (link, misleading, evocation, comparability, generic status) are
  Boolean inputs.

Not modelled: Arts. 3, 4, 6 to 8, 12 to 14 (content of applications, as inputs only), 23, 34,
35, 38 to 45 (controls), 49, 50, 52, 54, 56 to 58, 60, 65 to 67, 69 to 81, 83 to 89, 91 (except
the date in (c)), 93 to 96; Annexes II (listed only) to IV; the wine and spirit drink rules
amended by Arts. 84 to 86 (including Art. 116a of Regulation 1308/2013).
-/

namespace EuLaw.Agriculture.GeographicalIndications

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions

/-! ## Dates (Art. 97 and transitional provisions) -/

/-- Art. 97: publication in the Official Journal, 23 April 2024 (OJ L, 2024/1143). -/
def published : Date := ⟨2024, 4, 23⟩

/-- Art. 97, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2024, 5, 13⟩

/-- Art. 97, second paragraph: date of application, 13 May 2024. -/
def application : Date := ⟨2024, 5, 13⟩

/-- Art. 97, third paragraph: deferred application date for Art. 10(4) and (5), Art. 39(1) and
    Art. 45. -/
def deferredApplication : Date := ⟨2025, 1, 1⟩

/-- Art. 97: the twentieth day following 23 April 2024 is 13 May 2024. -/
theorem inForce_eq : OfficialJournal.entryIntoForce published none = inForce := by decide

/-- Art. 97: the Regulation applies from the day it enters into force. -/
theorem application_eq_inForce : application = inForce := rfl

/-- Art. 97: the provisions with a separate date of application. -/
inductive Provision where
  /-- Art. 10(4): national opposition procedure. -/
  | art10_4
  /-- Art. 10(5): modalities of the national opposition procedure. -/
  | art10_5
  /-- Art. 39(1): verification of compliance with the product specification. -/
  | art39_1
  /-- Art. 45: attestation of compliance. -/
  | art45
  /-- Any other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 97: date from which a provision applies. -/
def Provision.appliesFrom : Provision → Date
  | .art10_4 | .art10_5 | .art39_1 | .art45 => deferredApplication
  | .other => application

/-- Art. 97: whether a provision applies on a given day. -/
def applies (p : Provision) (d : Date) : Bool := p.appliesFrom.toDays ≤ d.toDays

/-- Art. 91(c): Art. 49(3), first subparagraph, of Regulation 1151/2012 applies until
    31 December 2024. -/
def oldNationalOppositionUntil : Date := ⟨2024, 12, 31⟩

/-- Arts. 91(c) and 97: the old national opposition rule ends the day before Art. 10(4) applies,
    so there is neither gap nor overlap. -/
theorem art91_art97_seamless :
    oldNationalOppositionUntil.toDays + 1 = deferredApplication.toDays := by decide

/-- Art. 97: no provision applies before 13 May 2024. -/
theorem nothing_applies_before (p : Provision) (d : Date) (h : d.toDays < application.toDays) :
    applies p d = false := by
  have h1 : application.toDays ≤ deferredApplication.toDays := by decide
  cases p <;> (simp only [applies, Provision.appliesFrom]; exact decide_eq_false (by omega))

/-- Art. 90(1) and (5): an application received by the Commission before 13 May 2024 stays under
    the rules applicable before that date. -/
def oldRulesApply (received : Date) : Bool := received.toDays < application.toDays

/-- Art. 90(2) and (6): Arts. 17, 19, 20(1) to (5) and 21 (for TSG, Arts. 61 to 64) apply to an
    application received before 13 May 2024 if its publication for opposition is after that
    date; they apply in any case to applications received later. -/
def newOppositionRulesApply (received publication : Date) : Bool :=
  !oldRulesApply received || application.toDays < publication.toDays

/-- Art. 92(1): cut-off for national GIs of products outside Regulation 1151/2012. -/
def nationalCutOff : Date := ⟨2025, 5, 14⟩

/-- Art. 92(1) and (2): day on which national protection ends, for a product outside Regulation
    1151/2012. `submitted` is the submission under Art. 13; `registeredOn` the Art. 21 decision
    registering the name (`none` while pending or after a rejection). -/
def nationalProtectionEnds (submitted registeredOn : Option Date) : Option Date :=
  match submitted with
  | some s =>
    if s.toDays < nationalCutOff.toDays then registeredOn else some nationalCutOff
  | none => some nationalCutOff

/-- Art. 33(7): national recognitions before 13 May 2024 must adapt by 14 May 2026. -/
def recognitionAdaptBy : Date := ⟨2026, 5, 14⟩

/-- Art. 33(7): the deadline may be prolonged once by at most one year. -/
def recognitionAdaptDeadline (prolongedMonths : Nat) : Date :=
  recognitionAdaptBy.addMonths (min prolongedMonths 12)

/-- Art. 33(7): the prolonged deadline is never later than 14 May 2027. -/
theorem recognitionAdaptDeadline_le (k : Nat) :
    (recognitionAdaptDeadline k).toDays ≤ (Date.mk 2027 5 14).toDays := by
  have hv : recognitionAdaptBy.Valid := by decide
  have h := EuLaw.Copyright.CollectiveManagement.addMonths_le_of_le hv
    (Nat.min_le_right k 12)
  exact h

/-! ## Scope (Art. 5, Annex I; Art. 51, Annex II) -/

/-- Annex I: the CN headings outside Chapters 1 to 23 covered by Art. 5(1)(c), written as four
    digits (25.01 = 2501). -/
def annexIHeadings : List Nat :=
  [2501, 3203, 3301, 3501, 3502, 3503, 3504, 3505, 4101, 4102, 4103, 4301, 4501,
   5001, 5002, 5003, 5101, 5102, 5103, 5201, 5202, 5203, 5301, 5302]

/-- Art. 5(1), second subparagraph: a CN heading (four digits) in Chapters 1 to 23. -/
def inChapters1to23 (heading : Nat) : Bool := 1 ≤ heading / 100 && heading / 100 ≤ 23

/-- Art. 5(1): the three categories of Title II, or outside it. -/
inductive Category where
  | wine
  | spiritDrink
  | agricultural
  | outOfScope
  deriving DecidableEq, Repr

/-- Art. 5(1): category of a product from its CN heading; wine (Art. 2(1)(a)) and spirit drinks
    (Art. 2(1)(b)) are inputs. -/
def category (heading : Nat) (isWine isSpirit : Bool) : Category :=
  if isWine then .wine
  else if isSpirit then .spiritDrink
  else if inChapters1to23 heading || annexIHeadings.contains heading then .agricultural
  else .outOfScope

/-- Annex I: every heading listed is outside Chapters 1 to 23 (Annex I only adds headings). -/
theorem annexI_outside_chapters :
    annexIHeadings.all (fun h => !inChapters1to23 h) = true := by decide

/-- Art. 5(1): wine and spirit drinks are never "agricultural products" for Title II. -/
theorem wine_not_agricultural (h : Nat) (s : Bool) : category h true s = .wine := by
  simp [category]

/-- Annex II: products added to the TSG scope by Art. 51. -/
inductive AnnexII where
  | preparedMeals
  | beer
  | chocolate
  | bread
  | pastry
  | confectionery
  | biscuits
  | plantExtractBeverages
  | pasta
  | salt
  | aeratedWaters
  | cork
  deriving DecidableEq, Repr

/-- Art. 51: TSG scope: Annex I TFEU products for human consumption or Annex II products, not
    spirit drinks or grapevine products other than wine-vinegars. -/
def tsgScope (annexITFEU humanConsumption : Bool) (annexII : Option AnnexII)
    (spirit grapevine wineVinegar : Bool) : Bool :=
  (annexITFEU && humanConsumption || annexII.isSome) && !spirit && (!grapevine || wineVinegar)

/-! ## PDO and PGI of agricultural products (Arts. 46 and 47) -/

/-- Art. 46(3), last subparagraph: the raw materials eligible for the derogation. -/
inductive RawKind where
  | liveAnimals
  | meat
  | milk
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(d): a production step is the production of a raw material, or processing,
    preparation or ageing. -/
inductive StepKind where
  | rawMaterial (k : RawKind)
  | processing
  deriving DecidableEq, Repr

/-- Art. 2(1)(d): a production step, whether it takes place in the defined geographical area,
    and whether it takes place in the raw-material area defined under Art. 46(3)(a). -/
structure Step where
  kind : StepKind
  inArea : Bool
  inRawMaterialArea : Bool
  deriving DecidableEq, Repr

/-- Art. 46(3), last subparagraph: only live animals, meat and milk may be raw materials under
    the derogation. -/
def StepKind.derogable : StepKind → Bool
  | .rawMaterial .liveAnimals | .rawMaterial .meat | .rawMaterial .milk => true
  | _ => false

/-- Art. 46(3)(d): recognition as a designation of origin in the country of origin before
    1 May 2004. -/
def derogationCutOff : Date := ⟨2004, 5, 1⟩

/-- Art. 46(3)(a) to (d): the conditions of the raw-material derogation. -/
structure Derogation where
  rawAreaDefined : Bool
  specialConditions : Bool
  controls : Bool
  recognisedOn : Option Date
  deriving DecidableEq, Repr

/-- Art. 46(3): all four conditions are met. -/
def Derogation.holds (d : Derogation) : Bool :=
  d.rawAreaDefined && d.specialConditions && d.controls &&
    match d.recognisedOn with
    | some r => r.toDays < derogationCutOff.toDays
    | none => false

/-- Art. 46(1)(c), with Art. 46(3): a step satisfies the PDO condition if it is in the area,
    or if it is a derogable raw-material step in the raw-material area under a valid
    derogation. -/
def Step.pdoOk (der : Option Derogation) (s : Step) : Bool :=
  s.inArea ||
    match der with
    | some d => d.holds && s.kind.derogable && s.inRawMaterialArea
    | none => false

/-- Art. 46(1)(c): all production steps take place in the defined geographical area. -/
def pdoSteps (der : Option Derogation) (steps : List Step) : Bool := steps.all (Step.pdoOk der)

/-- Art. 46(2)(c): at least one production step takes place in the defined geographical area. -/
def pgiSteps (steps : List Step) : Bool := steps.any (·.inArea)

/-- Art. 46(1)(c) and (2)(c): without the derogation, a product with at least one step meeting
    the PDO step condition meets the PGI step condition. -/
theorem pdoSteps_pgiSteps (steps : List Step) (h : pdoSteps none steps = true)
    (hne : steps ≠ []) : pgiSteps steps = true := by
  match steps, hne with
  | s :: rest, _ =>
    simp only [pdoSteps, List.all_cons, Bool.and_eq_true] at h
    simp only [pgiSteps, List.any_cons, Bool.or_eq_true]
    left
    simpa [Step.pdoOk] using h.1

/-- Art. 46(3): with the derogation, the inclusion holds as soon as one step is not a derogable
    raw-material step (for example a processing step). -/
theorem pdoSteps_pgiSteps_derog (der : Option Derogation) (steps : List Step)
    (h : pdoSteps der steps = true) (s : Step) (hs : s ∈ steps)
    (hk : s.kind.derogable = false) : pgiSteps steps = true := by
  have h1 := List.all_eq_true.mp h s hs
  have h2 : s.inArea = true := by
    cases der <;> simp_all [Step.pdoOk]
  exact List.any_eq_true.mpr ⟨s, hs, h2⟩

/-- Art. 46(1)(c): an empty list of steps meets "all" but not "at least one": a product needs a
    production step. -/
theorem empty_counterexample : pdoSteps none [] = true ∧ pgiSteps [] = false := by decide

/-- Art. 46(1)(a) and (2)(a): the origin unit of the name. -/
inductive OriginUnit where
  | place
  | region
  | country
  deriving DecidableEq, Repr

/-- Art. 46(1) and (2): the facts on a name of an agricultural product. -/
structure Name where
  origin : OriginUnit
  /-- Art. 46(1)(a): the case is exceptional (needed for a country). -/
  exceptionalCase : Bool
  /-- Art. 46(1)(b): quality or characteristics essentially or exclusively due to a particular
      geographical environment with its inherent natural and human factors. -/
  pdoLink : Bool
  /-- Art. 46(2)(b): a given quality, reputation or other characteristic essentially attributable
      to geographical origin. -/
  pgiLink : Bool
  steps : List Step
  derogation : Option Derogation
  deriving Repr

/-- Art. 46(1)(a): a place or region, or a country only in exceptional cases. -/
def Name.pdoOrigin (n : Name) : Bool :=
  match n.origin with
  | .country => n.exceptionalCase
  | _ => true

/-- Art. 46(1) (with (3)): the name is a designation of origin. -/
def Name.isPDO (n : Name) : Bool := n.pdoOrigin && n.pdoLink && pdoSteps n.derogation n.steps

/-- Art. 46(2): the name is a geographical indication (a place, region or country). -/
def Name.isPGI (n : Name) : Bool := n.pgiLink && pgiSteps n.steps

/-- Art. 46: every PDO meets the PGI conditions, given the link inclusion (Assumptions) and a
    production step that is not a derogable raw-material step. -/
theorem pdo_is_pgi (n : Name) (h : n.isPDO = true) (hlink : n.pdoLink = true → n.pgiLink = true)
    (s : Step) (hs : s ∈ n.steps) (hk : s.kind.derogable = false) : n.isPGI = true := by
  simp only [Name.isPDO, Bool.and_eq_true] at h
  simp only [Name.isPGI, Bool.and_eq_true]
  exact ⟨hlink h.1.2, pdoSteps_pgiSteps_derog n.derogation n.steps h.2 s hs hk⟩

/-- Art. 46: without Art. 46(3), every PDO with at least one step meets the PGI conditions. -/
theorem pdo_is_pgi_plain (n : Name) (h : n.isPDO = true)
    (hlink : n.pdoLink = true → n.pgiLink = true) (hd : n.derogation = none)
    (hne : n.steps ≠ []) : n.isPGI = true := by
  simp only [Name.isPDO, Bool.and_eq_true] at h
  simp only [Name.isPGI, Bool.and_eq_true]
  rw [hd] at h
  exact ⟨hlink h.1.2, pdoSteps_pgiSteps n.steps h.2 hne⟩

/-- Art. 46: a PGI need not be a PDO: one step out of the area suffices for a PGI only. -/
theorem pgi_not_pdo :
    let n : Name := ⟨.region, false, true, true,
      [⟨.rawMaterial .other, false, false⟩, ⟨.processing, true, false⟩], none⟩
    n.isPGI = true ∧ n.isPDO = false := by decide

/-- Art. 46(3): a valid derogation recognised in 1996. -/
def derogation1996 : Derogation := ⟨true, true, true, some ⟨1996, 6, 12⟩⟩

/-- Art. 46(3): counterexample to the inclusion when every step is a derogated raw-material step
    outside the area: the PDO step condition holds and the PGI step condition fails. -/
theorem derogation_counterexample :
    pdoSteps (some derogation1996) [⟨.rawMaterial .milk, false, true⟩] = true ∧
    pgiSteps [⟨.rawMaterial .milk, false, true⟩] = false := by decide

/-- Art. 46(3)(d): a recognition on 1 May 2004 is too late. -/
theorem derogation_cutoff_strict : (Derogation.holds ⟨true, true, true, some ⟨2004, 5, 1⟩⟩) =
    false := by decide

/-- Art. 47(1) to (3): feed for a PDO product of animal origin. `outsideBp` is the share of feed
    from outside the area, in basis points of dry matter on an annual basis. -/
def feedCompliant (outsideBp : Nat) (notPracticable qualityUnaffected temporaryAmendment
    linkNotVoided : Bool) : Bool :=
  outsideBp == 0 || (notPracticable && qualityUnaffected && outsideBp ≤ 5000) ||
    (temporaryAmendment && linkNotVoided)

/-- Art. 47(2): outside a temporary amendment, outside feed never exceeds 50 %. -/
theorem feed_cap (x : Nat) (np q l : Bool) (h : feedCompliant x np q false l = true) :
    x ≤ 5000 := by
  simp [feedCompliant] at h
  omega

/-- Art. 47(2): less outside feed never breaks compliance. -/
theorem feed_mono {x y : Nat} (hxy : y ≤ x) (np q t l : Bool)
    (h : feedCompliant x np q t l = true) : feedCompliant y np q t l = true := by
  simp only [feedCompliant, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq,
    decide_eq_true_eq] at h ⊢
  rcases h with (h | ⟨h1, h⟩) | h
  · exact Or.inl (Or.inl (by omega))
  · exact Or.inl (Or.inr ⟨h1, by omega⟩)
  · exact Or.inr h

/-! ## Registration (Arts. 9, 10, 15 to 21, 28 to 30, 48) -/

/-- Art. 9: facts about the applicant. -/
structure ApplicantFacts where
  /-- Art. 9(1): an association of producers of the same product. -/
  producerAssociation : Bool
  /-- Art. 9(3): a single producer. -/
  singleProducer : Bool
  /-- Art. 9(3)(a): the only producer willing to apply. -/
  onlyWilling : Bool
  /-- Art. 9(3)(b): area defined by the link, not by property boundaries. -/
  areaByLink : Bool
  /-- Art. 9(3)(c): appreciably different area or product characteristics. -/
  distinctArea : Bool
  /-- Art. 9(2): an authority designated by a Member State. -/
  designatedAuthority : Bool
  /-- Art. 9(2): a group is not feasible (number, location, organisation). -/
  groupNotFeasible : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1) to (3): who may apply. Art. 9(2) is limited to spirit drinks. -/
def eligibleApplicant (c : Category) (a : ApplicantFacts) : Bool :=
  a.producerAssociation ||
    (a.singleProducer && a.onlyWilling && a.areaByLink && a.distinctArea) ||
    (c == .spiritDrink && a.designatedAuthority && a.groupNotFeasible)

/-- Art. 9(2): a designated authority cannot apply for an agricultural product. -/
theorem authority_only_spirits (a : ApplicantFacts) (h1 : a.producerAssociation = false)
    (h2 : a.singleProducer = false) : eligibleApplicant .agricultural a = false := by
  simp [eligibleApplicant, h1, h2]

/-- Art. 10(4): the national opposition period ends no earlier than one month after publication. -/
def nationalOppositionOk (publication closing : Date) : Bool :=
  Period.lastDay publication (.months 1) ≤ closing.toDays

/-- Art. 11: transitional national protection on day `d`, from the lodging at Union stage until
    the registration decision enters into force or the application is withdrawn (`ended`). -/
def transitionalNationalProtection (lodged : Date) (ended : Option Date) (d : Date) : Bool :=
  lodged.toDays ≤ d.toDays &&
    match ended with
    | some e => d.toDays < e.toDays
    | none => true

/-- Art. 15(2): end of the Commission's examination: six months from reception, or five months
    from the applicant's reply if information was requested. -/
def examinationEnd (hol : List Date) (reception : Date) (reply : Option Date) : Nat :=
  match reply with
  | some r => periodEnd hol r (.months 5)
  | none => periodEnd hol reception (.months 6)

/-- Art. 16(2) and (3): the examination deadline is suspended while a national challenge is
    communicated. -/
def examinationDeadline (hol : List Date) (reception : Date) (reply : Option Date)
    (nationalChallenge : Bool) : Option Nat :=
  if nationalChallenge then none else some (examinationEnd hol reception reply)

/-- Art. 15(3): the estimated time to conclude does not exceed one month from the delay
    notice. -/
def delayEstimateOk (notice estimatedConclusion : Date) : Bool :=
  estimatedConclusion.toDays ≤ Period.lastDay notice (.months 1)

/-- Art. 17(1): end of the opposition period, three months from publication under Art. 15(4). -/
def oppositionEnd (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.months 3)

/-- Art. 17(1) and (3): an opposition is in time and states that it opposes registration. -/
def oppositionValid (hol : List Date) (publication lodged : Date) (statesOpposition : Bool) :
    Bool :=
  statesOpposition && publication.toDays ≤ lodged.toDays &&
    lodged.toDays ≤ oppositionEnd hol publication

/-- Art. 18(1): end of the period for a notice of comments (three months). -/
def commentsEnd (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.months 3)

/-- Art. 17(4): last day for the Commission to invite consultations (five months). -/
def invitationEnd (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.months 5)

/-- Art. 17(4): end of the consultations, three months, or six with the single extension. -/
def consultationEnd (hol : List Date) (invitation : Date) (extended : Bool) : Nat :=
  periodEnd hol invitation (.months (if extended then 6 else 3))

/-- Art. 17(6): the applicant notifies the result within one month of the end of the
    consultations. -/
def resultNotificationEnd (hol : List Date) (consultationsEnded : Date) : Nat :=
  periodEnd hol consultationsEnded (.months 1)

/-- Helper for Arts. 15 and 17: a longer period in months from the same day ends no earlier. -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hv : d.Valid) {m n : Nat}
    (hm : 1 ≤ m) (h : m ≤ n) : periodEnd hol d (.months m) ≤ periodEnd hol d (.months n) := by
  have hl : (d.addMonths m).toDays ≤ (d.addMonths n).toDays :=
    EuLaw.Copyright.CollectiveManagement.addMonths_le_of_le hv h
  have hw := nextWorkingDay_mono hol hl
  have e1 : (Period.months m).twoDaysOrMore = true := by
    simp [Period.twoDaysOrMore]; omega
  have e2 : (Period.months n).twoDaysOrMore = true := by
    simp [Period.twoDaysOrMore]; omega
  unfold periodEnd
  simp only [e1, e2, ↓reduceIte]
  simp only [Period.lastDay]
  omega

/-- Art. 17(1) and (4): the opposition period ends no later than the invitation deadline. -/
theorem oppositionEnd_le_invitationEnd (hol : List Date) {p : Date} (hv : p.Valid) :
    oppositionEnd hol p ≤ invitationEnd hol p :=
  periodEnd_months_mono hol hv (by decide) (by decide)

/-- Art. 18(1): the notice of comments has the same deadline as an opposition. -/
theorem commentsEnd_eq (hol : List Date) (p : Date) : commentsEnd hol p = oppositionEnd hol p :=
  rfl

/-- Art. 17(4): the extension never shortens the consultations. -/
theorem consultation_extension_mono (hol : List Date) {i : Date} (hv : i.Valid) :
    consultationEnd hol i false ≤ consultationEnd hol i true :=
  periodEnd_months_mono hol hv (by decide) (by decide)

/-- Art. 15(2): the examination deadline is a working day (Reg 1182/71 Art. 3(4)). -/
theorem examinationEnd_working (hol : List Date) (r : Date) (rep : Option Date) :
    isWorkingDay hol (examinationEnd hol r rep) = true := by
  cases rep <;> exact periodEnd_isWorking _ _ _

/-- Art. 19(1)(c), Art. 20, Art. 63(1), Art. 2(3): a period of at least `n` years from `since`
    ends on or before `ref`. -/
def yearsBefore (since ref : Date) (n : Nat) : Bool :=
  (since.addMonths (12 * n)).toDays ≤ ref.toDays

/-- Helper for Art. 20: a longer period of use implies a shorter one. -/
theorem yearsBefore_mono {since : Date} (hv : since.Valid) (ref : Date) {m n : Nat} (h : m ≤ n)
    (hn : yearsBefore since ref n = true) : yearsBefore since ref m = true := by
  simp only [yearsBefore, decide_eq_true_eq] at *
  have := EuLaw.Copyright.CollectiveManagement.addMonths_le_of_le hv
    (Nat.mul_le_mul_left 12 h)
  exact Nat.le_trans this hn

/-- Art. 19(1): the grounds an opponent may show. -/
structure OppositionGrounds where
  /-- Art. 19(1)(a): non-compliance with the definition or the requirements. -/
  nonCompliant : Bool
  /-- Art. 19(1)(b): a bar of Art. 28, 29, 30 or 48(1). -/
  barred : Bool
  /-- Art. 19(1)(c): jeopardises a wholly or partially identical name or a trade mark. -/
  jeopardisesNameOrMark : Bool
  /-- Art. 19(1)(c): products legally on the market since this date. -/
  marketedSince : Option Date
  deriving DecidableEq, Repr

/-- Art. 19(1)(c): products legally on the market at least five years before publication. -/
def OppositionGrounds.fiveYears (g : OppositionGrounds) (publication : Date) : Bool :=
  match g.marketedSince with
  | some s => yearsBefore s publication 5
  | none => false

/-- Art. 19(1): the opposition is admissible. -/
def admissible (g : OppositionGrounds) (publication : Date) : Bool :=
  g.nonCompliant || g.barred || g.jeopardisesNameOrMark || g.fiveYears publication

/-- Arts. 28, 29, 30 and 48(1): the facts that bar registration. -/
structure Bars where
  /-- Art. 28(1): the name is a generic term (Art. 2(1)(h)). -/
  generic : Bool
  /-- Art. 29(1): later homonym without sufficient distinction in practice. -/
  homonymNotDistinct : Bool
  /-- Art. 29(2): homonym misleading as to the territory. -/
  homonymMisleading : Bool
  /-- Art. 30: misleading in the light of a trade mark's reputation, renown and length of use. -/
  reputedMark : Bool
  /-- Art. 48(1): conflict with a plant variety or animal breed denomination that misleads or
      causes confusion. -/
  varietyOrBreed : Bool
  deriving DecidableEq, Repr

/-- Arts. 28 to 30 and 48(1): no bar to registration. -/
def Bars.clear (b : Bars) : Bool :=
  !(b.generic || b.homonymNotDistinct || b.homonymMisleading || b.reputedMark || b.varietyOrBreed)

/-- Art. 28(1): a generic term is never registered. -/
theorem generic_not_registrable (b : Bars) (h : b.generic = true) : b.clear = false := by
  simp [Bars.clear, h]

/-- Art. 21 (and Art. 64 for TSG): the outcome of the Union stage. -/
inductive Decision where
  /-- Art. 21(1): rejection by implementing act (examination procedure). -/
  | reject
  /-- Art. 21(2): registration without opposition, without the examination procedure. -/
  | registerUnopposed
  /-- Art. 21(3)(a): registration after an agreement, without the examination procedure. -/
  | registerAfterAgreement
  /-- Art. 21(3)(b): decision under the examination procedure, no agreement. -/
  | decideByExaminationProcedure
  deriving DecidableEq, Repr

/-- Art. 21: decision from the examination, the admissible opposition and the agreement. -/
def commissionDecision (conditionsMet admissibleOpposition agreement : Bool) : Decision :=
  if !conditionsMet then .reject
  else if !admissibleOpposition then .registerUnopposed
  else if agreement then .registerAfterAgreement
  else .decideByExaminationProcedure

/-- Art. 21(2): without an admissible opposition, a compliant application is registered. -/
theorem unopposed_registered (a : Bool) :
    commissionDecision true false a = .registerUnopposed := by
  simp [commissionDecision]

/-! ## Transitional periods (Art. 20; Art. 63 for TSG) -/

/-- Art. 20(1) and (3): facts for a transitional period for a contravening designation. -/
structure TransitionFacts where
  /-- Art. 20(1): an admissible opposition under Art. 10(4) or 17. -/
  admissibleOpposition : Bool
  /-- Art. 20(1)(a): registration would jeopardise an identical name in the designation. -/
  jeopardisesName : Bool
  /-- Art. 20(1)(b): legal marketing under the name since this date. -/
  marketedSince : Option Date
  /-- Art. 20(3)(a): consistent and fair legal use since this date. -/
  fairUseSince : Option Date
  /-- Art. 20(3)(b): never used to profit from the reputation. -/
  noProfitIntent : Bool
  /-- Art. 20(3)(c): the consumer has not been and could not have been misled. -/
  notMisled : Bool
  deriving DecidableEq, Repr

/-- Art. 20(1)(b) and (3)(a): an optional starting date covers at least `n` years before
    `ref`. -/
def sinceYears (since : Option Date) (ref : Date) (n : Nat) : Bool :=
  match since with
  | some s => yearsBefore s ref n
  | none => false

/-- Art. 20(1) and (3): maximum transitional period, in years: 0, 5, or 15 in total.
    `publication` is the Art. 15(4) publication, `submission` the submission to the Commission. -/
def maxTransitionYears (f : TransitionFacts) (publication submission : Date) : Nat :=
  if f.admissibleOpposition && (f.jeopardisesName || sinceYears f.marketedSince publication 5)
  then
    if sinceYears f.fairUseSince submission 25 && f.noProfitIntent && f.notMisled then 15 else 5
  else 0

/-- Art. 20(3): the total never exceeds 15 years. -/
theorem maxTransitionYears_le (f : TransitionFacts) (p s : Date) :
    maxTransitionYears f p s ≤ 15 := by
  unfold maxTransitionYears; split
  · split <;> omega
  · omega

/-- Art. 20(3): 15 years require at least 25 years of fair use. -/
theorem fifteen_needs_25 (f : TransitionFacts) (p s : Date)
    (h : maxTransitionYears f p s = 15) : sinceYears f.fairUseSince s 25 = true := by
  unfold maxTransitionYears at h
  split at h
  · split at h
    · rename_i h2; simp only [Bool.and_eq_true] at h2; exact h2.1.1
    · omega
  · omega

/-- Art. 20(1): without an admissible opposition no transitional period can be granted. -/
theorem no_opposition_no_transition (f : TransitionFacts) (p s : Date)
    (h : f.admissibleOpposition = false) : maxTransitionYears f p s = 0 := by
  simp [maxTransitionYears, h]

/-- Art. 20(6) and (7): maximum national compliance period in years: 10 if the operators
    marketed the product continuously for five years before lodging with the Member State and
    referred to it in the national opposition, plus up to 5 if registration came more than five
    years after the application at Union stage. -/
def nationalComplianceYears (marketedSince : Option Date) (lodgedNationally : Date)
    (referredInOpposition : Bool) (unionApplication registration : Date) : Nat :=
  if sinceYears marketedSince lodgedNationally 5 && referredInOpposition then
    10 + (if (unionApplication.addMonths 60).toDays < registration.toDays then 5 else 0)
  else 0

/-- Art. 20(6) and (7): the national compliance period never exceeds 15 years. -/
theorem nationalComplianceYears_le (m : Option Date) (l : Date) (r : Bool) (a g : Date) :
    nationalComplianceYears m l r a g ≤ 15 := by
  unfold nationalComplianceYears; split
  · split <;> omega
  · omega

/-! ## Amendments and cancellation (Arts. 22, 24, 25) -/

/-- Art. 24(2): the categories of amendment (Art. 24(5): temporary amendments are standard
    amendments of a particular kind). -/
inductive AmendmentKind where
  | union
  | standard
  | temporary
  deriving DecidableEq, Repr

/-- Art. 24(5): the causes of a temporary amendment. -/
inductive TemporaryCause where
  | sanitaryMeasures
  | naturalDisaster
  | adverseWeather
  | marketDisturbance
  deriving DecidableEq, Repr

/-- Art. 24(3) and (5): the facts of an amendment. -/
structure Amendment where
  changesSingleDocument : Bool
  /-- Art. 24(3)(a): change in the name or in the use of the name. -/
  nameOrUse : Bool
  /-- Art. 24(3)(a)(ii) and (iii): change in the category (wine, spirit drinks). -/
  categoryChange : Bool
  /-- Art. 24(3)(a)(iii): change in the legal name (spirit drinks). -/
  legalNameChange : Bool
  /-- Art. 24(3)(b): risks voiding the link. -/
  risksVoidingLink : Bool
  /-- Art. 24(3)(c): further restrictions on marketing. -/
  furtherRestrictions : Bool
  temporaryCause : Option TemporaryCause
  formallyRecognised : Bool
  deriving DecidableEq, Repr

/-- Art. 24(3)(a): the change of point (a) for each category. -/
def Amendment.pointA (c : Category) (a : Amendment) : Bool :=
  match c with
  | .agricultural => a.nameOrUse
  | .wine => a.nameOrUse || a.categoryChange
  | .spiritDrink => a.nameOrUse || a.categoryChange || a.legalNameChange
  | .outOfScope => false

/-- Art. 24(3) to (5): classification of an amendment. -/
def Amendment.classify (c : Category) (a : Amendment) : AmendmentKind :=
  if a.changesSingleDocument && (a.pointA c || a.risksVoidingLink || a.furtherRestrictions)
  then .union
  else
    match a.temporaryCause with
    | some .sanitaryMeasures => .temporary
    | some _ => if a.formallyRecognised then .temporary else .standard
    | none => .standard

/-- Art. 24(3): an amendment that does not change the single document is never a Union
    amendment. -/
theorem no_single_document_not_union (c : Category) (a : Amendment)
    (h : a.changesSingleDocument = false) : a.classify c ≠ .union := by
  unfold Amendment.classify
  simp only [h, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
  split <;> (try split) <;> simp

/-- Art. 24(1) and Art. 25(2) (Art. 33(3)(f) and (g)): a producer group may apply, but only the
    recognised producer group where one exists. -/
def mayApplyAsGroup (isGroup isRecognised recognisedExists : Bool) : Bool :=
  isGroup && (!recognisedExists || isRecognised)

/-- Art. 22(4): documentation kept 10 years after cancellation. -/
def retentionEnd (cancellation : Date) : Date := cancellation.addMonths 120

/-- Art. 25(1)(b): cancellation possible after at least seven consecutive years without a
    product placed on the market. -/
def cancellableForNonUse (lastPlaced today : Date) : Bool := yearsBefore lastPlaced today 7

/-- Art. 25(3): a trade mark or other right filed on `filing` is barred after cancellation on
    `cancellation`, unless it existed or was registered before the registration of the GI. -/
def barredAfterCancellation (cancellation filing : Date) (earlierRight : Bool) : Bool :=
  !earlierRight && cancellation.toDays ≤ filing.toDays &&
    filing.toDays ≤ Period.lastDay cancellation (.years 1)

/-- Art. 25(5): the consultation lasts at least one month. -/
def consultationOk (start closing : Date) : Bool :=
  Period.lastDay start (.months 1) ≤ closing.toDays

/-! ## Protection (Arts. 26, 27, 31, 36) -/

/-- Art. 26(1): the facts of a use of a registered name. -/
structure Use where
  /-- The product is covered by the registration (complies with the specification). -/
  covered : Bool
  /-- Art. 26(1)(a): direct or indirect commercial use. -/
  commercialUse : Bool
  /-- Art. 26(1)(a): the products are comparable to the registered products. -/
  comparable : Bool
  /-- Art. 26(1)(a): the use exploits, weakens, dilutes or is detrimental to the reputation. -/
  exploitsReputation : Bool
  /-- Art. 26(1)(b). -/
  misuse : Bool
  imitation : Bool
  evocation : Bool
  /-- Art. 26(1)(c): other false or misleading indication, or misleading container. -/
  falseIndication : Bool
  /-- Art. 26(1)(d): other practice liable to mislead as to the true origin. -/
  misleadingPractice : Bool
  /-- Art. 26(1)(a) and (b): the products are used as an ingredient. -/
  asIngredient : Bool
  /-- Art. 26(1)(b): the true origin is indicated. -/
  trueOriginIndicated : Bool
  /-- Art. 26(1)(b): translated, transcribed or transliterated. -/
  translated : Bool
  /-- Art. 26(1)(b): accompanied by "style", "type", "method", "imitation", "flavour" and the
      like. -/
  delocalisingTerm : Bool
  /-- Art. 26(7): only the generic term of a compound name is used. -/
  onlyGenericComponent : Bool
  deriving DecidableEq, Repr

/-- Art. 26(1)(a) and (b), subject to Art. 26(7). -/
def Use.pointsAB (u : Use) : Bool :=
  ((!u.covered && u.commercialUse && (u.comparable || u.exploitsReputation)) ||
    u.misuse || u.imitation || u.evocation) && !u.onlyGenericComponent

/-- Art. 26(1): the use infringes the protection of a registered geographical indication. -/
def Use.infringes (u : Use) : Bool := u.pointsAB || u.falseIndication || u.misleadingPractice

/-- Art. 26(1)(b): evocation infringes, unless only the generic term of a compound name is used
    (Art. 26(7)). -/
theorem evocation_infringes (u : Use) (h : u.evocation = true)
    (hg : u.onlyGenericComponent = false) : u.infringes = true := by
  simp [Use.infringes, Use.pointsAB, h, hg]

/-- Art. 26(1)(b): indicating the true origin, translating, adding "style" or "type", or using
    the product as an ingredient does not remove an infringement. -/
theorem even_if (u : Use) (a b c d : Bool) :
    Use.infringes
      { u with trueOriginIndicated := a, translated := b, delocalisingTerm := c, asIngredient := d }
      = u.infringes := rfl

/-- Art. 26(1)(a): commercial use for a comparable product not covered by the registration
    infringes, ingredient use included. -/
theorem comparable_use_infringes (u : Use) (h1 : u.covered = false) (h2 : u.commercialUse = true)
    (h3 : u.comparable = true) (hg : u.onlyGenericComponent = false) : u.infringes = true := by
  simp [Use.infringes, Use.pointsAB, h1, h2, h3, hg]

/-- Art. 26(1)(a): commercial use for a non-comparable product infringes only if it exploits or
    harms the reputation (counterexample to protection of every use). -/
theorem non_comparable_counterexample :
    (Use.infringes ⟨false, true, false, false, false, false, false, false, false, false, false,
      false, false, false⟩) = false := by decide

/-- Art. 26(4): the channels where the protection applies. -/
inductive Channel where
  | internalMarket
  /-- Art. 26(4)(a): goods not released for free circulation. -/
  | transit
  /-- Art. 26(4)(b): distance selling, e-commerce. -/
  | distanceSelling
  /-- Art. 26(4)(c): goods intended for export. -/
  | exportToThirdCountries
  /-- Art. 26(2): domain names accessible in the Union. -/
  | domainName
  deriving DecidableEq, Repr

/-- Art. 26(2) and (4): the protection applies in every listed channel. -/
def Channel.isCovered : Channel → Bool := fun _ => true

/-- Art. 26(2) and (4): no channel escapes the protection. -/
theorem all_channels (c : Channel) : c.isCovered = true := rfl

/-- Art. 26(6): a registered geographical indication cannot become generic in the Union. -/
def mayBecomeGeneric (registered : Bool) : Bool := !registered

/-- Art. 27(1) and (4): use of the GI of an ingredient in the name of a processed product. -/
def ingredientNameOk (c : Category) (noComparable essentialCharacteristic percentageOnLabel :
    Bool) : Bool :=
  c != .spiritDrink && noComparable && essentialCharacteristic && percentageOnLabel

/-- Art. 27(2): first day on which the producer of a prepacked food may use the GI in its name:
    the day of the acknowledgement, or the day after the four months expire, whichever is
    first; without a recognised producer group no notification is needed (`none`). -/
def prepackedUseFrom (hol : List Date) (recognisedGroup : Bool) (notified : Date)
    (ack : Option Date) : Option Nat :=
  if recognisedGroup then
    let expiry := periodEnd hol notified (.months 4) + 1
    match ack with
    | some a => some (min a.toDays expiry)
    | none => some expiry
  else none

/-- Art. 27(2): silence of the recognised group never delays use beyond four months. -/
theorem prepackedUseFrom_le (hol : List Date) (n : Date) (ack : Option Date) (k : Nat)
    (h : prepackedUseFrom hol true n ack = some k) : k ≤ periodEnd hol n (.months 4) + 1 := by
  simp only [prepackedUseFrom, ↓reduceIte] at h
  cases ack with
  | none => simp at h; omega
  | some a => simp at h; omega

/-- Art. 31(4): the reference date of the GI: the submission to the Commission, or the first
    day of protection where no Union-stage application was submitted. -/
def giReference (submission : Option Date) (firstProtection : Date) : Date :=
  submission.getD firstProtection

/-- Art. 31(1): a trade mark whose use would contravene Art. 26 and whose application is
    submitted after the GI reference date is rejected. -/
def markRejected (giDate markFiling : Date) (contravenes : Bool) : Bool :=
  contravenes && EuLaw.IP.TradeMark.isEarlier giDate.toDays markFiling.toDays

/-- Art. 31(3): an earlier trade mark applied for, registered or established in good faith
    continues to be used and renewed if no ground of invalidity or revocation exists. -/
def markCoexists (giDate markDate : Date) (contravenes goodFaith noInvalidityGround : Bool) :
    Bool :=
  contravenes && goodFaith && noInvalidityGround &&
    EuLaw.IP.TradeMark.isEarlier markDate.toDays giDate.toDays

/-- Art. 31(1) and (3): a trade mark is never both rejected and coexisting. -/
theorem rejected_coexists_exclusive (g m : Date) (c gf ni : Bool) :
    !(markRejected g m c && markCoexists g m c gf ni) = true := by
  simp only [markRejected, markCoexists, EuLaw.IP.TradeMark.isEarlier]
  by_cases h : g.toDays < m.toDays
  · have : ¬ m.toDays < g.toDays := by omega
    simp [this]
  · simp [h]

/-- Art. 36: any operator marketing a product that complies with the specification may use the
    registered name, including a name containing a single applicant's estate. -/
def rightToUse (compliesWithSpecification : Bool) : Bool := compliesWithSpecification

/-! ## Producer groups (Arts. 32 and 33) -/

/-- Art. 32(4): the tasks of a producer group. -/
inductive Task where
  /-- Point (a): specification, applications, own controls. -/
  | specification
  /-- Point (b): protection and legal action, customs applications. -/
  | protection
  /-- Point (c): representation in enforcement networks. -/
  | enforcementNetworks
  /-- Point (d): sustainable practices. -/
  | sustainability
  /-- Point (e): performance, marketing, promotion, analyses, advice. -/
  | performance
  /-- Point (f): combating infringements. -/
  | combatInfringements
  /-- Point (g): enhancing value. -/
  | valueEnhancement
  deriving DecidableEq, Repr

/-- Art. 32(1) and (2): the facts on a group. -/
structure Group where
  sameProduct : Bool
  voluntaryByProducers : Bool
  democratic : Bool
  tasks : List Task
  /-- Art. 32(2): non-producer members control the group. -/
  nonProducersControl : Bool
  deriving DecidableEq, Repr

/-- Art. 32(1) and (2): the group is a producer group. -/
def Group.isProducerGroup (g : Group) : Bool :=
  g.sameProduct && g.voluntaryByProducers && g.democratic && !g.tasks.isEmpty &&
    !g.nonProducersControl

/-- Art. 32(6): where no producer group exists, a Member State may exercise tasks (b), (e)
    and (f). -/
def memberStateMayExercise (groupExists : Bool) (t : Task) : Bool :=
  !groupExists && [Task.protection, Task.performance, Task.combatInfringements].contains t

/-- Art. 33(2): the facts relevant for recognition, shares in basis points. -/
structure RecognitionFacts where
  legalForm : Bool
  memberShareBp : Nat
  volumeOrValueShareBp : Nat
  /-- Art. 33(2)(b)(ii): the minimum share of members set by the Member State. -/
  nationalMinMemberBp : Nat
  deriving DecidableEq, Repr

/-- Art. 33(2): a producer group may be recognised. -/
def recognisable (r : RecognitionFacts) : Bool :=
  r.legalForm && (decide (r.memberShareBp > 5000) ||
    (decide (r.memberShareBp ≥ r.nationalMinMemberBp) && decide (r.volumeOrValueShareBp > 5000)))

/-- Art. 33(2)(b)(i): a majority of the producers with the required legal form suffices. -/
theorem majority_suffices (r : RecognitionFacts) (h1 : r.legalForm = true)
    (h2 : r.memberShareBp > 5000) : recognisable r = true := by
  simp [recognisable, h1, h2]

/-- Art. 33(2): exactly 50 % of the producers and of the volume is not "more than 50 %". -/
theorem exactly_half_counterexample : recognisable ⟨true, 5000, 5000, 1000⟩ = false := by decide

/-- Art. 33(2): recognition is monotone in the shares. -/
theorem recognisable_mono (r : RecognitionFacts) (m v : Nat) (hm : r.memberShareBp ≤ m)
    (hv : r.volumeOrValueShareBp ≤ v) (h : recognisable r = true) :
    recognisable { r with memberShareBp := m, volumeOrValueShareBp := v } = true := by
  simp only [recognisable, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨hl, h⟩ := h
  refine ⟨hl, ?_⟩
  rcases h with h | ⟨h1, h2⟩
  · exact Or.inl (by omega)
  · exact Or.inr ⟨by omega, by omega⟩

/-- Art. 33(6): a single recognised group for a cross-border area exists only if every Member
    State concerned applies the system and they agree. -/
def crossBorderRecognition (allApplySystem agreement : Bool) : Bool :=
  allApplySystem && agreement

/-- Art. 33(3): tasks reserved to the recognised producer group. -/
inductive ExclusiveTask where
  /-- Point (a): Art. 32 tasks on behalf of all producers. -/
  | onBehalfOfAll
  /-- Point (b): receiving Art. 27(2) notifications. -/
  | receiveNotification
  /-- Point (c): supply regulation under Art. 166a of Regulation 1308/2013. -/
  | supplyRegulation
  /-- Point (d): value sharing clauses under Art. 172a of Regulation 1308/2013. -/
  | valueSharing
  /-- Point (e): sustainable practices. -/
  | sustainablePractices
  /-- Point (f): amendment applications under Art. 24(1). -/
  | amendment
  /-- Point (g): cancellation requests under Art. 25(2). -/
  | cancellation
  deriving DecidableEq, Repr

/-- Art. 33(3)(c): supply regulation may be requested for up to six years. -/
def supplyRegulationMaxYears : Nat := 6

/-- Art. 33(3): where a recognised producer group exists, only it may perform the reserved
    tasks. -/
def mayPerformExclusive (recognisedExists isRecognised : Bool) (_ : ExclusiveTask) : Bool :=
  !recognisedExists || isRecognised

/-- Art. 33(3)(f) and Art. 24(1): the two rules on amendment applications agree. -/
theorem amendment_rules_agree (r e : Bool) :
    mayApplyAsGroup true r e = mayPerformExclusive e r .amendment := by
  cases r <;> cases e <;> rfl

/-! ## Labelling (Art. 37) -/

/-- Art. 37(3) and (4): the Union symbol is mandatory for agricultural products originating in
    the Union marketed under a GI; for spirit drinks it may be omitted. -/
def symbolMandatory (c : Category) (originatesInUnion : Bool) : Bool :=
  originatesInUnion && c == .agricultural

/-- Art. 37(5) (as amended by Regulation 2026/471): date before which labelled products are
    exempt from the producer name rule until stocks are exhausted. -/
def producerNameCutOff : Date := ⟨2026, 5, 14⟩

/-- Art. 37(5): the name of the producer or operator must appear in the same field of vision,
    except on small packaging (Art. 16(2) of Regulation 1169/2011) or for products labelled
    before 14 May 2026. -/
def producerNameRequired (c : Category) (smallPackaging : Bool) (labelled : Date) : Bool :=
  c == .agricultural && !smallPackaging && producerNameCutOff.toDays ≤ labelled.toDays

/-- Art. 37(8): symbols, indications and abbreviations only after publication of the act of
    registration. -/
def symbolAllowed (registrationPublished : Option Date) (d : Date) : Bool :=
  match registrationPublished with
  | some p => p.toDays < d.toDays
  | none => false

/-! ## Traditional specialities guaranteed (Arts. 2(3), 53, 55, 59 to 64, 68) -/

/-- Art. 2(3): "traditional": proven historical usage in a community for at least 30 years
    before `ref` (Assumptions: the date of the application). -/
def traditional (provenUsageInCommunity : Bool) (firstUse ref : Date) : Bool :=
  provenUsageInCommunity && yearsBefore firstUse ref 30

/-- Art. 2(3): 29 years of use are not enough. -/
theorem traditional_29_years : traditional true ⟨1996, 1, 10⟩ ⟨2025, 1, 10⟩ = false := by decide

/-- Art. 53(1), (2) and (4): eligibility of a name as a TSG. `traditionalPractice` covers
    Art. 53(1)(a) or (b); `traditionalName` Art. 53(2)(a) or (b); `onlyGeneralClaims` Art. 53(4). -/
def tsgEligible (traditionalPractice traditionalName onlyGeneralClaims : Bool) : Bool :=
  traditionalPractice && traditionalName && !onlyGeneralClaims

/-- Art. 55(1) and (2): a TSG producer group: same product, producers' initiative, transparent
    and non-discriminatory, democratic, not controlled by non-producers. -/
def tsgGroup (sameProduct producerInitiative transparent democratic nonProducersControl : Bool) :
    Bool :=
  sameProduct && producerInitiative && transparent && democratic && !nonProducersControl

/-- Art. 59(2): the TSG examination deadline, identical to Art. 15(2). -/
def tsgExaminationEnd (hol : List Date) (reception : Date) (reply : Option Date) : Nat :=
  examinationEnd hol reception reply

/-- Art. 61(1): the TSG opposition deadline, three months from publication under Art. 59(4). -/
def tsgOppositionEnd (hol : List Date) (publication : Date) : Nat :=
  periodEnd hol publication (.months 3)

/-- Arts. 17(1) and 61(1): GIs and TSGs have the same opposition period. -/
theorem tsg_same_opposition (hol : List Date) (p : Date) :
    tsgOppositionEnd hol p = oppositionEnd hol p := rfl

/-- Art. 62(1): a TSG opposition is admissible if the name does not comply with Chapter 2 or
    would jeopardise an identical or partially identical name. -/
def tsgAdmissible (nonCompliant jeopardisesName : Bool) : Bool := nonCompliant || jeopardisesName

/-- Art. 63(1): TSG transitional period: up to five years if the designation was legally used
    on the internal market at least five years before publication under Art. 59(4). -/
def tsgTransitionYears (admissibleOpposition : Bool) (usedSince : Option Date)
    (publication : Date) : Nat :=
  if admissibleOpposition && sinceYears usedSince publication 5 then 5 else 0

/-- Art. 68(1): a TSG is protected against misuse, imitation, evocation (also translated and
    as an ingredient) and practices liable to mislead; there is no protection against mere use
    for comparable products. -/
def tsgInfringes (misuse imitation evocation misleading : Bool) : Bool :=
  misuse || imitation || evocation || misleading

/-! ## Optional quality terms (Art. 82) -/

/-- Art. 82(1): "mountain product": Annex I TFEU products for human consumption whose raw
    materials and feed come essentially from mountain areas, processed there if processed. -/
def mountainProduct (annexITFEU humanConsumption rawMaterialsMountain feedMountain processed
    processingMountain : Bool) : Bool :=
  annexITFEU && humanConsumption && rawMaterialsMountain && feedMountain &&
    (!processed || processingMountain)

/-- Art. 82(1)(b): an unprocessed product needs no processing in mountain areas. -/
theorem unprocessed_mountain (pm : Bool) :
    mountainProduct true true true true false pm = true := by
  cases pm <;> rfl

end EuLaw.Agriculture.GeographicalIndications
