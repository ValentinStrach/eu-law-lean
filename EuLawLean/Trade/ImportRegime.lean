import EuLawLean.Trade.ImportRules

/-!
# Regulation (EU) 2015/755: common rules for imports from certain third countries

Regulation (EU) 2015/755 of the European Parliament and of the Council of 29 April 2015 on common
rules for imports from certain third countries (recast), OJ L 123, 19.5.2015, p. 33,
ELI <http://data.europa.eu/eli/reg/2015/755/oj>.

Version used: consolidated text 02015R0755-20170519, which includes the only amending act recorded
by CELLAR, Commission Delegated Regulation (EU) 2017/749 of 24 February 2017 (OJ L 113, 29.4.2017,
p. 11), whose title, read on CELLAR in this run, is "as regards the removal of Kazakhstan from the
list of countries in Annex I thereto" (marker M1 in Annex I). No act amends the Regulation after
that version. Pending proposals were not checked against their text; none is modelled.

The Regulation is the counterpart of Regulation (EU) 2015/478 (`EuLaw.Trade.ImportRules`): 2015/478
excludes products of the countries listed in Regulation (EC) No 625/2009 (its Art. 1(1)(b)), and
Art. 23 of 2015/755 reads references to 625/2009 as references to this Regulation. Where the text
is the same as 2015/478, the definitions of `EuLaw.Trade.ImportRules` are reused.

## Checked figures and rules

* Annex I (as amended by 2017/749): Azerbaijan, Belarus, North Korea, Turkmenistan, Uzbekistan.
  Kazakhstan was listed until 2017/749. The brief's list (with Kazakhstan) is the original 2015
  list; the brief's doubt is confirmed: Kazakhstan is no longer listed.
* Art. 1(1): the Regulation applies to imports of products originating in the Annex I countries,
  except textile products covered by Regulation (EC) No 517/94. Art. 1(2): those imports take place
  freely, without quantitative restrictions, without prejudice to Chapter V safeguard measures.
* Art. 2: Member States inform the Commission if import trends appear to call for surveillance or
  safeguard measures, with the available evidence on the Art. 6 criteria; the Commission passes it
  on to all Member States forthwith.
* Art. 3(1): initiation within one month of receipt of the information, with a notice in the
  Official Journal stating (a) a summary, (b) the period for written views, (c) the period for
  applying for an oral hearing; analysis normally to the Member States within 21 days. Art. 3(2):
  access to the non-confidential, relevant information used, on written request, for parties that
  made themselves known and the representatives of the exporting country. Art. 3(4): hearing
  compulsory on written application in time, showing likely effect and special reasons. Art. 3(5):
  facts available; false or misleading information disregarded. Art. 3(6): insufficient evidence
  notified within one month.
* Art. 4(2): where the Commission considers, within nine months of initiation, that no measures are
  necessary, the investigation is terminated within a month (advisory procedure). Art. 4(3):
  decisions on measures no later than nine months from initiation, extendable in exceptional
  circumstances by at most two months with a notice in the Official Journal. Correction to the
  brief: the time limits are in Art. 4, and the nine months are a limit for the decision on
  measures (and for considering termination), not for "concluding" the investigation. Art. 4(4):
  surveillance at any time; safeguard measures under Arts. 13 to 15 without waiting for the
  investigation where a critical situation calls for immediate intervention.
* Art. 5: use limited to the purpose, confidentiality, reasons, disregard of information, adverse
  effect (same text as Art. 8 of 2015/478).
* Art. 6(1): injury factors: volume of imports (absolute or relative to Union production or
  consumption), price undercutting, impact on the ten listed economic factors. Art. 6(2): account
  of the particular economic system of the Annex I countries. Art. 6(3): threat of serious injury
  requires that the development into actual injury be clearly foreseeable.
* Art. 7(1): retrospective or prior Union surveillance (advisory procedure, Art. 7(2)). Art. 7(3):
  unless otherwise provided, surveillance ceases at the end of the second six-month period
  following the six months of introduction. Correction to the brief: surveillance is Arts. 7 to 12,
  not Arts. 8 and 9.
* Art. 8(1): surveillance document issued free of charge, for any quantity requested, within a
  maximum of five working days of receipt; the application is deemed received no later than three
  working days after submission unless proven otherwise. Art. 8(2): the application contains only
  items (a) to (f), unless the surveillance decision provides otherwise. Art. 8(3): valid throughout
  the Union. Art. 8(4): price, value or quantity excess of less than 5 % does not preclude release;
  a different percentage should not normally exceed 10 %. Art. 8(5): use only while import
  arrangements remain liberalised and within the period fixed with the surveillance. Art. 8(6):
  certificate of origin where the decision so requires. Art. 8(7): a regional safeguard import
  authorisation may replace the document. Art. 8(8): two copies, No 1 for the holder and No 2 for
  the authority. Art. 8(9): paper of 55 to 65 g/m2, 210 x 297 mm, 4,24 mm line spacing, yellow
  guilloche on copy No 1. Art. 8(10): printer identified on each form.
* Art. 9: where the Art. 13(1) situation is likely to arise, the validity of documents may be
  limited, and their issue made conditional and, exceptionally, subject to a revocation clause.
* Art. 10: regional surveillance only where the product is not under prior Union surveillance.
  Art. 11(1): regional documents on the same five and three working days; required only in the
  region. Art. 12(1): Member States communicate surveillance data within the first 10 days of each
  month.
* Art. 13(1): where a product is imported in such greatly increased quantities or on such terms or
  conditions as to cause or threaten serious injury to Union producers, the Commission may require
  an import authorisation. There is no WTO "and" test (contrast Art. 15(2) of 2015/478). Art. 13(2):
  measures take effect immediately. Art. 13(3): they apply to every product put into free
  circulation after their entry into force, except goods en route whose destination cannot be
  changed (with the surveillance document where one is required). Art. 13(4): on a Member State's
  request, decision within a maximum of five working days (examination procedure, or Art. 22(4) in
  urgency). Art. 14: other appropriate safeguard measures under the examination procedure.
  Correction to the brief: safeguards are Arts. 13 to 16, not Arts. 10 to 12, and the Regulation
  sets no maximum duration (unlike Art. 19 of 2015/478): a Union-wide measure lasts until revoked
  or amended under Art. 16.
* Art. 15: regional measures only exceptionally, after examining alternative solutions, where more
  appropriate than Union-wide measures; they must be temporary.
* Art. 16: review while in operation; revocation or amendment under the examination procedure; a
  decision on regional surveillance applies from the sixth day following its publication.
* Art. 17: agreements with third countries and national measures on the listed grounds (same as
  Art. 24 of 2015/478), communicated to the Commission (immediately on adoption in extreme
  urgency).
* Art. 19(2): Arts. 7 to 12 and 16 do not apply to agricultural products needing a licence or other
  import document under the Union rules; Arts. 13, 15 and 16 do not apply where those rules provide
  quantitative import restrictions.
* Art. 20: delegated acts only to remove countries from Annex I when they become WTO members.
  Art. 21(2): delegation for five years from 20 February 2014, report no later than nine months
  before the end, tacit extension unless opposed no later than three months before the end of each
  period. Art. 21(5): objection period of two months, extended by two months.
* Art. 22: Committee on Safeguards of Regulation 2015/478; Arts. 4, 5 and 8 with 5 of Regulation
  (EU) No 182/2011.
* Art. 23: Regulations (EC) No 427/2003 and No 625/2009 repealed. Art. 24: entry into force on the
  twentieth day following publication (19 May 2015), i.e. 8 June 2015.

No judgment is linked to the act by CELLAR; none is cited.

## Representation and assumptions

Time limits for Commission action use Regulation 1182/71 with a list of holidays, as in
`EuLaw.Trade.ImportRules`; working days reuse `EuLaw.Institutions.AccessToDocuments.addWorkingDays`.

Assumptions:
* Annex I: Kazakhstan is listed before 19 May 2017 and not from that day. 19 May 2017 is the date
  of the consolidated version and the twentieth day after publication of 2017/749 (see
  `removal_inForce`); the entry-into-force clause of 2017/749 itself was not read.
* Art. 4(2): the month for termination runs from the day on which the Commission considers that no
  measures are necessary; that day must fall on or before the 1182/71 nine-month anniversary of
  initiation (without the Art. 3(4) extension of 1182/71).
* Art. 6: "significant", "greatly increased", "serious injury", "clearly foreseeable", the Union
  interest, necessity, critical situation and regional appropriateness are assessments, given as
  Boolean inputs. The figures of Art. 6(1)(a) and (b) are computed: an increase in absolute terms,
  relative to consumption or relative to production (cross multiplication, no rounding), and
  undercutting in basis points. "Greatly increased quantities" is taken to require at least one of
  these increases.
* Art. 7(3): the "six months in which the measures were introduced" are the calendar half-year of
  introduction (as in `ImportRules.surveillanceExpiry`).
* Art. 13(3): "after their entry into force" includes the day of entry into force (Art. 13(2):
  measures take effect immediately).
* Art. 13(4): the five working days and the urgency procedure apply to measures requested by a
  Member State; own-initiative measures follow the examination procedure of Art. 14(1).
* Art. 15: "temporary" is read as having a fixed last day; Union-wide measures may have none.
  The requirement is enforced on regional safeguard measures (`Safeguard.lawful`) only; the
  temporariness of regional surveillance measures is not modelled.
* Art. 6(2): the account taken of the particular economic system is a precondition of every
  finding of injury (`Assessment.injuryTest`), including for measures taken in a critical situation
  under Art. 4(4).
* Art. 21(2): the k-th period of delegation ends on the 1182/71 anniversary `20 February 2014 +
  60 k months`; the report and opposition deadlines are counted back 9 and 3 months with
  `addMonths`.

Not modelled: Art. 18 (annual report), the Annex II form layout beyond Art. 8(9), Annex IV
(correlation table), the content of the regional import authorisation.
-/

namespace EuLaw.Trade.ImportRegime

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays)

/-! ## Scope (Art. 1, Annex I, Arts. 20 and 23) -/

/-- Annex I: the countries listed now or in the past, and any other third country. -/
inductive Country where
  | azerbaijan
  | belarus
  /-- Listed until Delegated Regulation (EU) 2017/749. -/
  | kazakhstan
  | northKorea
  | turkmenistan
  | uzbekistan
  /-- Any other third country. -/
  | other
  deriving DecidableEq, Repr

/-- Annex I as amended by Delegated Regulation (EU) 2017/749: publication of 2017/749
    (OJ L 113, 29.4.2017, p. 11). -/
def removalPublished : Date := ⟨2017, 4, 29⟩

/-- Annex I as amended by Delegated Regulation (EU) 2017/749: first day on which Kazakhstan is not
    listed (date of the consolidated version 02015R0755-20170519). -/
def kazakhstanRemoved : Date := ⟨2017, 5, 19⟩

/-- Annex I: 19 May 2017 is the twentieth day following publication of 2017/749. -/
theorem removal_inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce removalPublished none = kazakhstanRemoved := by
  decide

/-- Annex I: whether country `c` is listed on day `d`. -/
def annexI (d : Date) : Country → Bool
  | .kazakhstan => decide (d < kazakhstanRemoved)
  | .other => false
  | _ => true

/-- Annex I: the list in force since 19 May 2017. -/
def annexICurrent : List Country := [.azerbaijan, .belarus, .northKorea, .turkmenistan, .uzbekistan]

/-- Annex I: since 19 May 2017 `annexI` is the five-country list. -/
theorem annexI_current {d : Date} (h : kazakhstanRemoved ≤ d) (c : Country) :
    annexI d c = annexICurrent.contains c := by
  cases c
  case kazakhstan =>
    have h' : ¬ d < kazakhstanRemoved := Nat.not_lt.mpr h
    simp only [annexI, h', decide_false]
    rfl
  all_goals rfl

/-- Annex I and Art. 20: the list only shrinks over time (a country listed later was listed
    earlier). -/
theorem annexI_antitone {d d' : Date} (h : d ≤ d') (c : Country) (h' : annexI d' c = true) :
    annexI d c = true := by
  cases c <;> simp [annexI] at h' ⊢
  exact Nat.lt_of_le_of_lt (show d.toDays ≤ d'.toDays from h)
    (show d'.toDays < kazakhstanRemoved.toDays from h')

/-- Art. 1(1): the Regulation applies to products originating in an Annex I country, except
    textile products covered by Regulation (EC) No 517/94. -/
def inScope (d : Date) (c : Country) (textile517 : Bool) : Bool := annexI d c && !textile517

/-- Art. 23 second paragraph with Art. 1(1) of Regulation 2015/478: the 2015/478 origin category of
    a product (`listed625` now means the Annex I countries of this Regulation). -/
def origin478 (d : Date) (c : Country) (textile517 : Bool) : ImportRules.Origin :=
  if textile517 then .textiles517 else if annexI d c then .listed625 else .general

/-- Art. 1(1) and Art. 23: outside textiles, exactly one of Regulations 2015/755 and 2015/478
    applies to an import from a third country. -/
theorem complementary (d : Date) (c : Country) :
    ImportRules.inScope (origin478 d c false) = !inScope d c false := by
  by_cases hc : annexI d c = true <;> simp [origin478, inScope, ImportRules.inScope, hc]

/-- Art. 1(1): textile products under Regulation 517/94 fall under neither regulation. -/
theorem textiles_neither (d : Date) (c : Country) :
    ImportRules.inScope (origin478 d c true) = false ∧ inScope d c true = false := by
  simp [origin478, inScope, ImportRules.inScope]

/-- Art. 20: an amendment of Annex I. -/
inductive AnnexChange where
  | removal (c : Country)
  | addition (c : Country)
  deriving DecidableEq, Repr

/-- Art. 20: the Commission may amend Annex I by delegated act only to remove a country that has
    become a member of the WTO. -/
def delegatedActAllowed (ch : AnnexChange) (becameWTOMember : Bool) : Bool :=
  match ch with
  | .removal _ => becameWTOMember
  | .addition _ => false

/-- Art. 20: no country can be added to Annex I by delegated act. -/
theorem no_delegated_addition (c : Country) (w : Bool) :
    delegatedActAllowed (.addition c) w = false := rfl

/-! ## Free importation and national measures (Arts. 1(2), 17) -/

/-- Art. 1(2) with Art. 17: a quantitative restriction on an import is compatible with the
    Regulation only outside its scope, under a Chapter V safeguard measure, under special rules of
    an agreement with third countries (Art. 17(1)) or on an Art. 17(2)(a) national ground (the
    grounds are those of Art. 24(2)(a) of 2015/478, reused). -/
def quantitativeRestrictionAllowed (d : Date) (c : Country) (textile517 safeguard agreement : Bool)
    (ground : Option ImportRules.NationalGround) : Bool :=
  !inScope d c textile517 || safeguard || agreement || ground.isSome

/-- Art. 1(2): the principle of free importation. -/
theorem free_importation (d : Date) (c : Country) (h : inScope d c false = true) :
    quantitativeRestrictionAllowed d c false false false none = false := by
  simp [quantitativeRestrictionAllowed, h]

/-- Art. 17(2) second and third subparagraphs: when the Commission must be informed of a national
    measure or formality (same rule as Art. 24(2) of 2015/478). -/
def notificationTiming (extremeUrgency : Bool) : String :=
  ImportRules.notificationTiming extremeUrgency

/-! ## Information and injury factors (Arts. 2, 6) -/

/-- Art. 2: information from a Member State on import trends. -/
structure TrendInformation where
  /-- Art. 2: the trends appear to call for surveillance or safeguard measures. -/
  callsForMeasures : Bool
  /-- Art. 2 second sentence: the available evidence on the Art. 6 criteria is included. -/
  evidenceOnArt6 : Bool
  deriving DecidableEq, Repr

/-- Art. 2: the Member State must inform the Commission, with the evidence. -/
def TrendInformation.complete (t : TrendInformation) : Bool := !t.callsForMeasures || t.evidenceOnArt6

/-- Art. 6(1)(c): the economic factors showing the impact on Union producers. -/
inductive ImpactFactor where
  | production
  | capacityUtilisation
  | stocks
  | sales
  | marketShare
  /-- Depression of prices or prevention of price increases. -/
  | prices
  | profits
  | returnOnCapital
  | cashFlow
  | employment
  deriving DecidableEq, Repr

/-- Art. 6(1)(c): the list of factors. -/
def impactFactors : List ImpactFactor :=
  [.production, .capacityUtilisation, .stocks, .sales, .marketShare, .prices, .profits,
   .returnOnCapital, .cashFlow, .employment]

/-- Art. 6(1)(c): ten factors are listed. -/
theorem impactFactors_length : impactFactors.length = 10 := rfl

/-- Art. 6(1)(a) and (b): import figures for two periods. Prices in cents per unit. -/
structure ImportData where
  volumeBefore : Nat
  volumeNow : Nat
  consumptionBefore : Nat
  consumptionNow : Nat
  productionBefore : Nat
  productionNow : Nat
  importPrice : Nat
  unionPrice : Nat
  deriving DecidableEq, Repr

/-- Art. 6(1)(a): increase in absolute terms. -/
def ImportData.absoluteIncrease (x : ImportData) : Bool := decide (x.volumeBefore < x.volumeNow)

/-- Art. 6(1)(a): increase relative to consumption in the Union (share of consumption). -/
def ImportData.increaseVsConsumption (x : ImportData) : Bool :=
  decide (x.volumeBefore * x.consumptionNow < x.volumeNow * x.consumptionBefore)

/-- Art. 6(1)(a): increase relative to production in the Union. -/
def ImportData.increaseVsProduction (x : ImportData) : Bool :=
  decide (x.volumeBefore * x.productionNow < x.volumeNow * x.productionBefore)

/-- Art. 6(1)(a): some increase, absolute or relative. -/
def ImportData.anyIncrease (x : ImportData) : Bool :=
  x.absoluteIncrease || x.increaseVsConsumption || x.increaseVsProduction

/-- Art. 6(1)(b): price undercutting compared with the Union like product. -/
def ImportData.undercutting (x : ImportData) : Bool := decide (x.importPrice < x.unionPrice)

/-- Art. 6(1)(b): undercutting margin in basis points of the Union price (rounded down). -/
def ImportData.undercuttingBp (x : ImportData) : Nat :=
  if x.importPrice < x.unionPrice then 10000 * (x.unionPrice - x.importPrice) / x.unionPrice else 0

/-- Art. 6(1)(b): the undercutting margin never exceeds 100 %. -/
theorem undercuttingBp_le (x : ImportData) : x.undercuttingBp ≤ 10000 := by
  unfold ImportData.undercuttingBp
  split
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm x.unionPrice 10000]
    exact Nat.mul_le_mul_left 10000 (Nat.sub_le _ _)
  · exact Nat.zero_le _

/-- Art. 6(1)(b): no undercutting, no margin. -/
theorem undercuttingBp_zero (x : ImportData) (h : x.undercutting = false) : x.undercuttingBp = 0 := by
  simp only [ImportData.undercutting, decide_eq_false_iff_not] at h
  simp [ImportData.undercuttingBp, h]

/-- Arts. 6 and 13(1): the assessment of the imports and of the injury. -/
structure Assessment where
  data : ImportData
  /-- Art. 6(1)(c): factors showing a deterioration. -/
  deteriorated : List ImpactFactor
  /-- Art. 6(2): account taken of the particular economic system of the exporting country. -/
  economicSystemConsidered : Bool
  /-- Art. 13(1): the increase is "greatly increased quantities" (assessment). -/
  greatlyIncreased : Bool
  /-- Art. 13(1): imports on such terms or conditions (assessment, e.g. undercutting). -/
  adverseTerms : Bool
  /-- Art. 13(1): serious injury to Union producers of like or directly competing products. -/
  seriousInjury : Bool
  /-- Art. 6(3): a threat of serious injury is alleged. -/
  threatAlleged : Bool
  /-- Art. 6(3): development into actual injury is clearly foreseeable. -/
  clearlyForeseeable : Bool
  deriving DecidableEq, Repr

/-- Art. 6(3) and Art. 13(1): serious injury, or a threat whose development into actual injury is
    clearly foreseeable, examined with account of the economic system (Art. 6(2)). -/
def Assessment.injuryTest (a : Assessment) : Bool :=
  a.economicSystemConsidered && (a.seriousInjury || (a.threatAlleged && a.clearlyForeseeable))

/-- Art. 13(1) with Art. 6(1): the factual trigger, in the form used by 2015/478. "Greatly
    increased quantities" requires an increase in the sense of Art. 6(1)(a). -/
def Assessment.trigger (a : Assessment) : ImportRules.Trigger :=
  { greatlyIncreasedQuantities := a.greatlyIncreased && a.data.anyIncrease
    adverseTerms := a.adverseTerms
    seriousInjuryOrThreat := a.injuryTest }

/-- Art. 13(1): the Commission may act: quantities or terms, and serious injury or its threat
    (the non-WTO branch of Art. 15(1) of 2015/478). -/
def mayAct (a : Assessment) : Bool := ImportRules.mayAct a.trigger false

/-- Art. 13(1): an assessment meeting the WTO test of 2015/478 also meets this one. -/
theorem wto_test_stricter (a : Assessment) (h : ImportRules.mayAct a.trigger true = true) :
    mayAct a = true :=
  ImportRules.wto_stricter a.trigger h

/-- Art. 6(3) and 13(1): an unforeseeable threat without actual injury never allows a measure. -/
theorem threat_needs_foreseeability (a : Assessment) (hs : a.seriousInjury = false)
    (hf : a.clearlyForeseeable = false) : mayAct a = false := by
  simp [mayAct, ImportRules.mayAct, Assessment.trigger, Assessment.injuryTest, hs, hf]

/-- Art. 13(1) with Art. 6(1)(a): without any increase and without adverse terms no measure may be
    taken. -/
theorem no_increase_no_measure (a : Assessment) (hi : a.data.anyIncrease = false)
    (ht : a.adverseTerms = false) : mayAct a = false := by
  simp [mayAct, ImportRules.mayAct, Assessment.trigger, hi, ht]

/-! ## Investigation (Arts. 3 and 4) -/

/-- Art. 3(1): last day for initiating the investigation, one month from receipt of the Member
    State's information. -/
def initiationDeadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.months 1)

/-- Art. 3(1) third subparagraph: normal last day for providing the analysis to the Member States,
    21 days from the date on which the information is provided. -/
def analysisDeadline (hol : List Date) (receipt : Date) : Nat := periodEnd hol receipt (.days 21)

/-- Art. 3(6): last day for informing the Member States that the evidence is insufficient. -/
def insufficientEvidenceDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 3(1) and (6): both answers to the information are due on the same day. -/
theorem same_answer_deadline (hol : List Date) (r : Date) :
    initiationDeadline hol r = insufficientEvidenceDeadline hol r := rfl

/-- Art. 3(1): the initiation deadline is that of Art. 5(1) of 2015/478. -/
theorem initiationDeadline_eq_478 : initiationDeadline = ImportRules.initiationDeadline := rfl

/-- Art. 3(1) and (6): the Commission's answer to a Member State's information. -/
inductive Response where
  | initiate
  | informInsufficient
  deriving DecidableEq, Repr

/-- Art. 3(1) and (6): initiation where there is sufficient evidence, otherwise information. -/
def respond (sufficientEvidence : Bool) : Response :=
  if sufficientEvidence then .initiate else .informInsufficient

/-- Art. 3(1)(a) to (c): the notice of initiation. Periods in days. -/
structure Notice where
  /-- Art. 3(1)(a). -/
  summary : Bool
  /-- Art. 3(1)(b): period for written views and information. -/
  writtenViewsDays : Option Nat
  /-- Art. 3(1)(c): period for applying to be heard orally. -/
  hearingApplicationDays : Option Nat
  deriving DecidableEq, Repr

/-- Art. 3(1): the notice states the summary and both periods. -/
def Notice.complete (n : Notice) : Bool :=
  n.summary && n.writtenViewsDays.isSome && n.hearingApplicationDays.isSome

/-- Art. 3(2) third subparagraph: right to inspect an item of the file, on written request, for a
    party that made itself known or the representatives of the exporting country (same text as
    Art. 5(4) of 2015/478). -/
def mayInspect (cameForward writtenRequest : Bool) (i : ImportRules.FileItem) : Bool :=
  ImportRules.mayInspect cameForward writtenRequest i

/-- Art. 3(4): an interested party must be heard orally. -/
def mustHear (writtenInTime likelyAffected specialReasons : Bool) : Bool :=
  ImportRules.mustHear writtenInTime likelyAffected specialReasons

/-- Art. 3(5): findings may be made on the facts available. -/
def factsAvailable (notSuppliedInTime significantlyImpeded falseInformation : Bool) : Bool :=
  notSuppliedInTime || significantlyImpeded || falseInformation

/-- Art. 3(5) second sentence: false or misleading information is disregarded. -/
def informationTakenIntoAccount (falseOrMisleading : Bool) : Bool := !falseOrMisleading

/-- Art. 4(3): extension of the time limit for decisions (same rule as Art. 6(3) of 2015/478). -/
abbrev Extension := ImportRules.Extension

/-- Art. 4(3): last day for the decision on surveillance or safeguard measures: nine months from
    initiation, plus a valid extension of at most two months. -/
def decisionDeadline (hol : List Date) (init : Date) (ext : Option Extension) : Nat :=
  ImportRules.decisionDeadline hol init ext

/-- Art. 4(3): the decision deadline lies between the nine-month and the eleven-month deadlines. -/
theorem decisionDeadline_bounds (hol : List Date) {init : Date} (hi : init.Valid)
    (e : Option Extension) :
    periodEnd hol init (.months 9) ≤ decisionDeadline hol init e ∧
      decisionDeadline hol init e ≤ periodEnd hol init (.months 11) :=
  ⟨ImportRules.decisionDeadline_ge_nine hol hi e, ImportRules.decisionDeadline_le_eleven hol hi e⟩

/-- Art. 4(3): without a notice in the Official Journal there is no extension. -/
theorem no_notice_no_extension (hol : List Date) (init : Date) (m : Nat) (ex : Bool) :
    decisionDeadline hol init (some ⟨m, ex, false⟩) = periodEnd hol init (.months 9) := by
  simp only [decisionDeadline, ImportRules.decisionDeadline, ImportRules.no_notice_no_extension]

/-- Art. 4(2): the termination route is open if the Commission considers, within nine months of
    initiation, that no measures are necessary. -/
def terminationRouteOpen (init consideredOn : Date) : Bool :=
  decide (consideredOn.toDays ≤ Period.lastDay init (.months 9))

/-- Art. 4(2): last day for terminating the investigation, one month from the day on which the
    Commission considers that no measures are necessary. -/
def terminationDeadline (hol : List Date) (consideredOn : Date) : Nat :=
  periodEnd hol consideredOn (.months 1)

/-- Art. 4(4): kinds of measures. -/
inductive MeasureKind where
  | surveillance
  | safeguard
  deriving DecidableEq, Repr

/-- Art. 4(4): a measure may be taken before the end of the investigation: surveillance always,
    safeguard measures only where a critical situation calls for immediate intervention. -/
def mayActBeforeEnd (k : MeasureKind) (criticalSituation : Bool) : Bool :=
  match k with
  | .surveillance => true
  | .safeguard => criticalSituation

/-! ## Confidentiality (Art. 5) -/

/-- Art. 5(1): information is used only for the purpose for which it was requested. -/
def useAllowed (requestedFor usedFor : String) : Bool := requestedFor == usedFor

/-- Art. 5(2) and (4): information whose disclosure would significantly harm the supplier is not
    revealed without permission (same text as Art. 8 of 2015/478). -/
theorem adverse_needs_permission (i : ImportRules.Info) (h : i.adverseEffect = true)
    (hp : i.permission = false) : ImportRules.Info.mayReveal i = false :=
  ImportRules.adverse_needs_permission i h hp

/-- Art. 5(3) second subparagraph: information may be disregarded where the confidentiality
    request is unjustified and the supplier allows neither publication nor a summary. -/
def mayDisregard (requestJustified allowsDisclosureOrSummary : Bool) : Bool :=
  ImportRules.mayDisregard requestJustified allowsDisclosureOrSummary

/-! ## Surveillance (Arts. 7 to 12) -/

/-- Art. 7(3): last day of validity of surveillance introduced on `intro`, unless the decision
    provides otherwise: the end of the second six-month period following the half-year of
    introduction. -/
def surveillanceExpiry (intro : Date) (override : Option Date) : Date :=
  ImportRules.surveillanceExpiry intro override

/-- Art. 8(1): the day on which the application is received: the proved day, or else three working
    days after submission. -/
def deemedReceipt (hol : List Date) (submission : Nat) (proved : Option Nat) : Nat :=
  ImportRules.deemedReceipt hol submission proved

/-- Art. 8(1) and Art. 11(1): last day for issuing the surveillance document, five working days
    from receipt. -/
def issueDeadline (hol : List Date) (submission : Nat) (proved : Option Nat) : Nat :=
  addWorkingDays hol (deemedReceipt hol submission proved) 5

/-- Art. 8(1): without proof of receipt, at least eight calendar days after submission. -/
theorem issueDeadline_ge (hol : List Date) (s : Nat) : s + 8 ≤ issueDeadline hol s none :=
  ImportRules.issueDeadline_ge hol s

/-- Art. 8(1): the document is issued free of charge for the quantity requested. -/
def issueTermsOk (fee quantityIssued quantityRequested : Nat) : Bool :=
  fee == 0 && quantityIssued == quantityRequested

/-- Art. 8(2) second subparagraph: the items of the importer's application. -/
inductive ApplicationItem where
  /-- (a) name, address, contact and identification numbers, VAT number if liable. -/
  | applicant
  /-- (b) declarant or representative, where appropriate. -/
  | declarant
  /-- (c) trade name, combined nomenclature code, place of origin and of consignment. -/
  | goodsDescription
  /-- (d) quantity in kilograms and additional units. -/
  | quantity
  /-- (e) CIF value at the Union frontier in euro. -/
  | cifValue
  /-- (f) signed statement of truth and establishment in the Union. -/
  | statement
  deriving DecidableEq, Repr

/-- Art. 8(2): the default list of items, (a) to (f). -/
def applicationItems : List ApplicationItem :=
  [.applicant, .declarant, .goodsDescription, .quantity, .cifValue, .statement]

/-- Art. 8(2): the items that may be required: only (a) to (f), unless the surveillance decision
    provides otherwise. -/
def requiredItems (decisionOverride : Option (List ApplicationItem)) : List ApplicationItem :=
  decisionOverride.getD applicationItems

/-- Art. 8(3), 11(1) and 13(3): a surveillance document is needed in Member State `ms`; a prior
    Union document is valid throughout the Union. -/
def documentNeeded (s : ImportRules.Surveillance) (ms : String) : Bool :=
  ImportRules.documentNeeded s ms

/-- Art. 8(4): default tolerance, 5 % in basis points. -/
def defaultTolerance : Nat := ImportRules.defaultTolerance

/-- Art. 8(4): an excess below the tolerance does not preclude release for free circulation. -/
def withinTolerance (tolBp documented actual : Nat) : Bool :=
  ImportRules.withinTolerance tolBp documented actual

/-- Art. 8(4): a different percentage should not normally exceed 10 %. -/
def toleranceNormal (tolBp : Nat) : Bool := decide (tolBp ≤ 1000)

/-- Art. 8(5) and Art. 11(1): use of a document on day `useDay` while the arrangements remain
    liberalised and not beyond its validity ending on `validUntil`. -/
def documentUsable (liberalised : Bool) (useDay validUntil : Nat) : Bool :=
  ImportRules.documentUsable liberalised useDay validUntil

/-- Art. 8(6): origin is proven where the decision requires a certificate of origin. -/
def originProofOk (certificateRequired hasCertificate : Bool) : Bool :=
  !certificateRequired || hasCertificate

/-- Art. 8(1) and (7): the document requirement for release is met; the import authorisation of a
    regional safeguard measure in the Member State may replace the surveillance document. -/
def documentRequirementMet (hasDocument regionalSafeguard hasAuthorisation : Bool) : Bool :=
  hasDocument || (regionalSafeguard && hasAuthorisation)

/-- Art. 8(8): the copies of the form. -/
inductive Copy where
  /-- Copy No 1, "Holder's copy", the surveillance document itself. -/
  | holder
  /-- Copy No 2, "Copy for the competent authority". -/
  | authority
  deriving DecidableEq, Repr

/-- Art. 8(8): number of each copy. -/
def Copy.number : Copy → Nat
  | .holder => 1
  | .authority => 2

/-- Art. 8(9): physical characteristics of a form. Line spacing in hundredths of a millimetre. -/
structure FormSpec where
  gramsPerSqm : Nat
  widthMm : Nat
  heightMm : Nat
  lineSpacingHundredthsMm : Nat
  mechanicalPulpFree : Bool
  /-- Yellow printed guilloche background on both sides of copy No 1. -/
  guilloche : Bool
  deriving DecidableEq, Repr

/-- Art. 8(9): the form specifications are met for copy `c`; the guilloche background is required
    only on copy No 1. -/
def FormSpec.ok (f : FormSpec) (c : Copy) : Bool :=
  decide (55 ≤ f.gramsPerSqm) && decide (f.gramsPerSqm ≤ 65) && f.widthMm == 210 &&
    f.heightMm == 297 && f.lineSpacingHundredthsMm == 424 && f.mechanicalPulpFree &&
    (c != .holder || f.guilloche)

/-- Art. 8(10): forms printed by an appointed printer in another Member State carry the reference
    to the appointment, and every form identifies its printer. -/
def printerOk (printerIdentified appointedPrinter referencesAppointment : Bool) : Bool :=
  printerIdentified && (!appointedPrinter || referencesAppointment)

/-- Art. 9 first indent: validity of a document limited where the Art. 13(1) situation is likely. -/
def limitedValidity (fixed : Nat) (limit : Option Nat) : Nat :=
  match limit with
  | some l => min fixed l
  | none => fixed

/-- Art. 9: a limitation never extends the validity. -/
theorem limitedValidity_le (fixed : Nat) (limit : Option Nat) : limitedValidity fixed limit ≤ fixed := by
  cases limit <;> simp [limitedValidity, Nat.min_le_left]

/-- Art. 9: limitation, conditions or (exceptionally) a revocation clause are available only if the
    situation of Art. 13(1) is likely to arise and the Union's interests so require. -/
def art9Available (unionInterest art13Likely : Bool) : Bool := unionInterest && art13Likely

/-- Art. 9 second indent: a revocation clause only as an exceptional measure. -/
def revocationClauseAllowed (unionInterest art13Likely exceptional : Bool) : Bool :=
  art9Available unionInterest art13Likely && exceptional

/-- Art. 10: regional surveillance only where the import is not under prior Union surveillance. -/
def regionalSurveillanceAllowed (underPriorUnionSurveillance : Bool) : Bool :=
  !underPriorUnionSurveillance

/-- Art. 12(1): last day of month `m` of year `y` for communicating surveillance data. -/
def communicationDeadline (y m : Nat) : Date := ImportRules.communicationDeadline y m

/-! ## Safeguard measures (Arts. 13 to 16) -/

/-- Art. 15: territorial scope of a measure. Member States are named by strings. -/
inductive Scope where
  | union
  | regional (states : List String)
  deriving DecidableEq, Repr

/-- Arts. 13 to 16: a safeguard measure. Days are `Date.toDays` numbers. -/
structure Safeguard where
  assessment : Assessment
  /-- Art. 4(3): adopted at the end of the investigation. -/
  investigationConcluded : Bool
  /-- Art. 4(4): critical situation calling for immediate intervention. -/
  criticalSituation : Bool
  scope : Scope
  /-- Art. 15: alternative solutions examined. -/
  alternativesExamined : Bool
  /-- Art. 15: regional measures more appropriate than Union-wide measures. -/
  regionalMoreAppropriate : Bool
  /-- Art. 16: last day of application, if fixed; `none` means until revoked. -/
  lastDay : Option Nat
  deriving DecidableEq, Repr

/-- Arts. 4(4), 13(1), 14 and 15: the measure is lawful. -/
def Safeguard.lawful (s : Safeguard) : Bool :=
  mayAct s.assessment && (s.investigationConcluded || s.criticalSituation) &&
    match s.scope with
    | .union => true
    | .regional _ => s.alternativesExamined && s.regionalMoreAppropriate && s.lastDay.isSome

/-- Art. 13(1): a lawful measure requires serious injury or a foreseeable threat. -/
theorem lawful_injury (s : Safeguard) (h : s.lawful = true) : s.assessment.injuryTest = true := by
  simp only [Safeguard.lawful, mayAct, ImportRules.mayAct, Assessment.trigger,
    Bool.and_eq_true] at h
  exact h.1.1.1

/-- Art. 4(4): a lawful measure follows the investigation or a critical situation. -/
theorem lawful_investigation (s : Safeguard) (h : s.lawful = true) :
    s.investigationConcluded = true ∨ s.criticalSituation = true := by
  simp only [Safeguard.lawful, Bool.and_eq_true, Bool.or_eq_true] at h
  exact h.1.2

/-- Art. 15: a lawful regional measure is temporary. -/
theorem regional_temporary (s : Safeguard) (st : List String) (hs : s.scope = .regional st)
    (h : s.lawful = true) : s.lastDay.isSome = true := by
  simp only [Safeguard.lawful, hs, Bool.and_eq_true] at h
  exact h.2.2

/-- Arts. 13, 14 and 16: no maximum duration; a Union-wide measure is lawful or not whatever its
    last day (contrast Art. 19 of 2015/478). -/
theorem no_duration_cap (s : Safeguard) (hs : s.scope = .union) (n : Option Nat) :
    ({ s with lastDay := n } : Safeguard).lawful = s.lawful := by
  simp [Safeguard.lawful, hs]

/-- Art. 13(3): the measure covers a product released for free circulation on day `release`,
    unless it was en route under the second subparagraph. -/
def covers (entryIntoForce release : Nat) (destinationFixed underSurveillance hasDocument : Bool) :
    Bool :=
  decide (entryIntoForce ≤ release) &&
    !ImportRules.releaseEnRoute destinationFixed underSurveillance hasDocument

/-- Art. 13(3): goods released before entry into force are never covered. -/
theorem not_covered_before (e r : Nat) (h : r < e) (a b c : Bool) : covers e r a b c = false := by
  simp [covers, Nat.not_le.mpr h]

/-- Art. 13(3) second subparagraph: goods en route without the required surveillance document are
    covered. -/
theorem enRoute_needs_document (e r : Nat) (h : e ≤ r) (fixed : Bool) :
    covers e r fixed true false = true := by
  simp [covers, ImportRules.releaseEnRoute, h]

/-- Art. 13(4): last day for the decision on a Member State's request, five working days from
    receipt. -/
def requestDecisionDeadline (hol : List Date) (receipt : Nat) : Nat := addWorkingDays hol receipt 5

/-- Art. 13(4): the time limit is that of Art. 15(6) of 2015/478. -/
theorem requestDecisionDeadline_eq_478 :
    requestDecisionDeadline = ImportRules.requestDecisionDeadline := rfl

/-- Art. 16(1): outcome of the review of a measure in operation. -/
inductive ReviewOutcome where
  /-- Art. 16(1) second subparagraph: the Member States are informed that it is still necessary. -/
  | informStillNecessary
  /-- Art. 16(2): revocation or amendment under the examination procedure. -/
  | revokeOrAmend
  deriving DecidableEq, Repr

/-- Art. 16(1) and (2): the review outcome. -/
def review (stillNecessary : Bool) : ReviewOutcome :=
  if stillNecessary then .informStillNecessary else .revokeOrAmend

/-- Art. 16(2) second subparagraph: a decision on regional surveillance applies from the sixth day
    following its publication. -/
def regionalRevocationApplies (published : Date) : Date := published.addDays 6

/-! ## Procedures (Art. 22) -/

/-- Arts. 4(2), 7(2), 10, 13(4), 14(1), 16(2): decisions for which a procedure is named. -/
inductive Decision where
  /-- Art. 4(2). -/
  | termination
  /-- Art. 7(2). -/
  | surveillance
  /-- Art. 10. -/
  | regionalSurveillance
  /-- Art. 13(4): measure requested by a Member State. -/
  | art13Request (urgent : Bool)
  /-- Art. 14(1). -/
  | art14
  /-- Art. 16(2). -/
  | revocation
  deriving DecidableEq, Repr

/-- Art. 22(2) to (4): the Reg 182/2011 procedure for each decision. -/
def procedureFor : Decision → ImportRules.Procedure
  | .termination => .advisory
  | .surveillance => .advisory
  | .regionalSurveillance => .advisory
  | .art13Request true => .immediatelyApplicable
  | .art13Request false => .examination
  | .art14 => .examination
  | .revocation => .examination

/-- Art. 22: surveillance decisions use the advisory procedure; safeguard decisions never do. -/
theorem safeguards_not_advisory (u : Bool) :
    procedureFor (.art13Request u) ≠ .advisory ∧ procedureFor .art14 ≠ .advisory := by
  cases u <;> decide

/-! ## Agricultural products (Art. 19) -/

/-- Art. 19(2): whether article `art` applies to a product (the CMO flags of 2015/478 reused). -/
def articleApplies (p : ImportRules.AgriProduct) (art : Nat) : Bool :=
  !(p.cmoCovered && p.licenceRequired && ((decide (7 ≤ art) && decide (art ≤ 12)) || art == 16)) &&
  !(p.cmoCovered && p.cmoQuantitativeRestrictions && (art == 13 || art == 15 || art == 16))

/-- Art. 19(2): the investigation (Art. 3) and Art. 14 safeguards are never excluded. -/
theorem art3_art14_apply (p : ImportRules.AgriProduct) :
    articleApplies p 3 = true ∧ articleApplies p 14 = true := by
  simp [articleApplies]

/-- Art. 19(2): a product needing a licence is outside surveillance. -/
theorem licence_no_surveillance (p : ImportRules.AgriProduct) (hc : p.cmoCovered = true)
    (hl : p.licenceRequired = true) : articleApplies p 8 = false := by
  simp [articleApplies, hc, hl]

/-! ## Delegation (Art. 21) -/

/-- Art. 21(2): start of the delegation. -/
def delegationStart : Date := ⟨2014, 2, 20⟩

/-- Art. 21(2): end of the k-th five-year period (tacit extensions). -/
def delegationEnd (k : Nat) : Date := delegationStart.addMonths (60 * k)

/-- Art. 21(2): report no later than nine months before the end of the k-th period. -/
def reportDeadline (k : Nat) : Date := delegationStart.addMonths (60 * k - 9)

/-- Art. 21(2): opposition to extension no later than three months before the end of the period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * k - 3)

/-- Art. 21(2): report, opposition and end are in calendar order. -/
theorem delegation_order (k : Nat) :
    (reportDeadline k).key ≤ (oppositionDeadline k).key ∧
      (oppositionDeadline k).key ≤ (delegationEnd k).key :=
  ⟨ImportRules.addMonths_key_mono_n _ (by omega), ImportRules.addMonths_key_mono_n _ (by omega)⟩

/-- Art. 21(5): months for objection to a delegated act, two or, extended, four. -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 21(5): last day for objection, counted from notification. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (objectionMonths extended)

/-! ## Repeal and entry into force (Arts. 23, 24) -/

/-- Art. 23: the repealed Regulations (EC) No 427/2003 and No 625/2009. -/
def repealed : List String := ["32003R0427", "32009R0625"]

/-- Art. 24: publication in OJ L 123 of 19 May 2015. -/
def published : Date := ⟨2015, 5, 19⟩

/-- Art. 24: entry into force on the twentieth day following publication, 8 June 2015. -/
theorem inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = ⟨2015, 6, 8⟩ := by
  decide

end EuLaw.Trade.ImportRegime
