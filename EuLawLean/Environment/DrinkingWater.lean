import EuLawLean.Environment.Groundwater

/-!
# Directive (EU) 2020/2184 on the quality of water intended for human consumption (recast)

Source: original text 32020L2184 (CELLAR,
<http://publications.europa.eu/resource/celex/32020L2184>), ELI
<http://data.europa.eu/eli/dir/2020/2184/oj>, OJ L 435, 23.12.2020, p. 1. CELLAR records no
amending act and no corrigendum, and the act has no consolidated version: the original text is
the text in force. It recasts and repeals Council Directive 98/83/EC.

Units: chemical concentrations are in picograms per litre (pg/l), as in
`EuLawLean.Environment.Groundwater` (1 µg/l = 10^6 pg/l, 1 mg/l = 10^9 pg/l); microbiological
parameters are counts per sample volume; Legionella in CFU/l; conductivity in µS/cm at 20 °C; pH in
tenths of a pH unit; volumes supplied in litres a day (10 m3 = 10 000 l).

Checked figures and rules:
* Art. 2(1): water intended for human consumption (drinking, cooking, food preparation, other
  domestic purposes; water used in a food business).
* Art. 3: natural mineral waters and medicinal waters are outside the Directive (3(1)); passenger
  vessels that desalinate water are subject only to Arts. 1 to 6, 9, 10, 13 and 14 (3(2)); optional
  exemptions for water with no influence on health (3(3)(a)) and for individual supplies of less
  than 10 m3 a day on average or serving fewer than 50 persons, unless supplied as part of a
  commercial or public activity (3(3)(b)), with the information duty of 3(4); food business
  exemption and bottled water (3(5): Arts. 1 to 5 and Parts A and B of Annex I, Part A not for
  spring water); small suppliers in a commercial or public activity are subject only to Arts. 1 to
  6, 13, 14 and 15 (3(6)).
* Art. 4(1): wholesome and clean means no potential danger, Parts A, B and D of Annex I met, and
  the measures of Arts. 5 to 14 taken. Art. 4(3): leakage assessment covering at least suppliers of
  10 000 m3 a day or 50 000 people, results by 12 January 2026; delegated act on the threshold by
  12 January 2028; action plan within two years of its adoption.
* Art. 5: national values not less stringent than Annex I; Part C values only for monitoring and
  Art. 14.
* Art. 6(1): points of compliance for Parts A and B: the tap (distribution network), the tanker
  outlet, the point of bottling, the point of use in a food business. Art. 6(2): non-compliance
  due to the domestic distribution system deems the Member State to have fulfilled Arts. 4, 6 and
  14(2); Art. 6(3): residual duties.
* Art. 7: the three elements of the risk-based approach; first assessments by 12 July 2027
  (catchment areas) and 12 January 2029 (supply systems, domestic distribution systems); reviews
  at intervals of no longer than six years.
* Arts. 8(5)(b) and 9(4)(a): core parameters can never be removed from monitoring. Art. 9(6):
  exemption from the supply-system risk assessment between 10 and 100 m3 a day or 50 and 500
  people. Art. 10(2): measures where the general analysis finds a risk or Part D values are not met.
* Art. 11: dates for the implementing acts on materials (12 January 2024 and 12 January 2025),
  national lists to ECHA by 12 July 2021, review by 12 January 2032.
* Art. 13: microplastics methodology and PFAS guidelines by 12 January 2024; first watch list by
  12 January 2022; measures where a watch-list substance exceeds its guidance value.
* Art. 14: investigation of every failure (14(1)); remedial action (14(2)), without prejudice to
  Art. 6(2); prohibition or restriction where there is a potential danger, a failure of Parts A
  and B being a potential danger unless trivial (14(3)); consumer measures (14(4)); Part C
  (14(6)); Part D remedial action includes the Art. 10(3) measures (14(2), second subparagraph).
* Art. 15: derogations from Part B or Art. 5(3) values only, on the three grounds of 15(1), no
  potential danger, no other reasonable means, at most three years; a second derogation only for
  grounds (a) and (b), in exceptional circumstances, communicated to the Commission, at most three
  years; the trivial route of 15(3) (remedy within 30 days) barred after more than 30 days of
  failure in the previous 12 months (15(4)); information of the population (15(5)); no derogation
  for bottled water (15(6)).
* Art. 17(2): annual information to persons supplied. Art. 18(1): data sets (dates; incidents of
  more than 10 consecutive days affecting at least 1 000 people).
* Art. 19: evaluation by 12 January 2035; microplastics report by 12 January 2029.
* Art. 21(2) and (6): delegation for five years from 12 January 2021, tacitly extended; two-month
  objection period extendable by two months.
* Art. 23: penalties notified by 12 January 2023. Art. 24: transposition by 12 January 2023.
* Art. 25: by 12 January 2026 compliance with the Part B values for Bisphenol A, chlorate,
  chlorite, haloacetic acids, microcystin-LR, PFAS Total, Sum of PFAS and uranium; no monitoring
  duty for them until then.
* Art. 26: repeal of Directive 98/83/EC from 13 January 2023; derogations under its Art. 9(1)
  still applicable on 12 January 2023 continue and may be renewed under Art. 15 only if no second
  derogation was granted.
* Art. 27: entry into force on the twentieth day following publication (23 December 2020), so
  12 January 2021, which Art. 21(2) confirms.
* Annex I, Part A: intestinal enterococci and E. coli 0/100 ml (0/250 ml for bottled water).
* Annex I, Part B: all 34 rows, with the alternative values of the notes (boron 2,4 mg/l,
  chlorate and chlorite 0,70 mg/l, selenium 30 µg/l, 0,030 µg/l for aldrin, dieldrin, heptachlor
  and heptachlor epoxide), the nitrate and nitrite condition [nitrate]/50 + [nitrite]/3 ≤ 1 and
  nitrite 0,10 mg/l ex works; lead 10 µg/l then 5 µg/l and chromium 50 µg/l then 25 µg/l from
  12 January 2036.
* Annex I, Part C: the numerical indicator parameters and the pH range (6,5 to 9,5; 4,5 for still
  bottled water); the six rows without a number are not given a value.
* Annex I, Part D: Legionella < 1 000 CFU/l, lead 10 µg/l.

Differences from the figures given with the task:
* Transposition (12 January 2023) is in Art. 24; Art. 25 is the transitional period, and it
  covers eight parameters (Bisphenol A, chlorate, chlorite, haloacetic acids, microcystin-LR,
  PFAS Total, Sum of PFAS, uranium), not PFAS only.
* PFAS Total (0,50 µg/l) applies only once the technical guidelines of Art. 13(7) exist; Member
  States may then use either or both PFAS parameters.
* Art. 15 does not allow a plain renewal: a second derogation of up to three years exists only for
  grounds (a) and (b), in exceptional circumstances, with communication to the Commission; ground
  (c) gets one derogation only.
* The Art. 3(3)(b) exemption is optional, for individual supplies, and excluded where the water is
  supplied as part of a commercial or public activity; such small suppliers fall under Art. 3(6).
* Part D keeps lead at 10 µg/l after 2036 (only "best endeavours" towards 5 µg/l); after
  12 January 2036 the Part B value of 5 µg/l must be met at least at the point of supply to the
  domestic distribution system.

Reuse: the Annex I values for nitrate, individual pesticides and tetrachloroethene plus
trichloroethene equal the groundwater quality standards of `Groundwater.Entry.standard`, whose
entry 3.1 refers to the Sum of PFAS value here; `WaterFramework.identifiedForDrinkingWater`
(Art. 7(1) of Directive 2000/60/EC) leaves a gap with Art. 3(3)(b) at exactly 10 m3 and 50 persons
(`wfd_gap`).

Not modelled: Art. 1 (objectives), Art. 4(2) (non-deterioration), the Art. 5(3) duty to set
additional values, Art. 7(2) and (3), Art. 14(5), the contents of a derogation (Art. 15(2), except
its duration), the content of the risk assessments (Arts. 8 to 10 beyond the rules above), the hygiene requirements of Arts. 11 and 12,
monitoring programmes and Annexes II and III, access to water (Art. 16), Annex IV information, the
Commission's review and powers (Art. 20, Art. 22), and Annexes V to VII. Pending proposals were
not checked against their text; none is modelled.

Assumptions:
* "Shall be met, at the latest, by 12 January 2036" and "until that date" (lead, chromium): the
  new value applies from 12 January 2036 itself. Art. 25: the eight parameters are binding, and
  must be monitored, from 12 January 2026 itself.
* The chlorate and chlorite notes are read with one input each: the 0,70 mg/l value and the duty to
  measure both depend on a disinfection method generating that substance being used.
* "Less than 10 m3 a day as an average or serving fewer than 50 persons" (Arts. 3(3)(b) and 3(6))
  is a disjunction of strict bounds; "between 10 and 100 m3" and "between 50 and 500 people"
  (Art. 9(6)) are inclusive.
* Where Art. 3(2) and Art. 3(6) both apply, only the articles in both lists apply.
* Art. 6(2) concerns the Parts A and B values (those of Art. 6(1)); it does not cover Part D.
  Part C failures fall under Art. 14(6), not Art. 14(2) (Art. 5(2)).
* Lead after 12 January 2036 (Annex I, Part B, note, "at least at the point of supply to the
  domestic distribution system"; recital 6: 5 µg/l "should remain aspirational" for obligations
  related to domestic distribution systems): the tap stays the Art. 6(1)(a) point of compliance,
  where Art. 6(2) excuses failures due to the domestic distribution system, and the point of
  supply is an additional point where 5 µg/l binds. "After that date" is read as from
  12 January 2036 itself, like the "by" of the same note.
* Periods counted from an event (Art. 4(3) action plan, Art. 7 reviews, the end of an Art. 15
  derogation) are plain calendar months, without the Regulation 1182/71 rollover.
* Art. 6(2) is modelled without its proviso on priority premises (Art. 10).
* An Art. 15 derogation targets either a Part B parameter or an Art. 5(3) parameter (`none`),
  which is by definition outside Annex I.
* Legionella "< 1 000 CFU/l" is modelled as a maximum of 999 CFU/l.
* For carbonated bottled water, whose minimum pH "may be lower", no minimum is modelled.
* Qualitative findings (potential danger, triviality, health risk, exceptional circumstances,
  core parameters, authority satisfied) are inputs.
-/

namespace EuLaw.Environment.DrinkingWater

open EuLaw.Time

/-! ## Dates (Arts. 4, 7, 11, 13, 18, 19, 21, 23 to 27) -/

/-- Art. 27: publication in OJ L 435, 23.12.2020, p. 1. -/
def publication : Date := ⟨2020, 12, 23⟩

/-- Art. 27: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 27 and Art. 21(2): the Directive entered into force on 12 January 2021. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2021, 1, 12⟩ := by decide

/-- Art. 24(1): transposition of Arts. 1 to 18, Art. 23 and Annexes I to V by 12 January 2023. -/
def transpositionDeadline : Date := ⟨2023, 1, 12⟩

/-- Art. 23: rules on penalties notified to the Commission by 12 January 2023. -/
def penaltiesNotificationDeadline : Date := ⟨2023, 1, 12⟩

/-- Art. 26(1): Directive 98/83/EC is repealed with effect from 13 January 2023. -/
def repealDate : Date := ⟨2023, 1, 13⟩

/-- Art. 26(1) and Art. 24(1): the repeal takes effect the day after the transposition deadline. -/
theorem repeal_day_after_transposition : repealDate = transpositionDeadline.addDays 1 := by
  decide

/-- Art. 25(1): the transitional deadline of 12 January 2026. -/
def transitionalDeadline : Date := ⟨2026, 1, 12⟩

/-- Annex I, Part B, notes on chromium and lead: the stricter values apply from 12 January 2036. -/
def leadChromiumDate : Date := ⟨2036, 1, 12⟩

/-- Art. 4(3), second subparagraph: results of the leakage assessment by 12 January 2026. -/
def leakageAssessmentDeadline : Date := ⟨2026, 1, 12⟩

/-- Art. 4(3), third subparagraph: delegated act on the leakage threshold by 12 January 2028. -/
def leakageDelegatedActDeadline : Date := ⟨2028, 1, 12⟩

/-- Art. 4(3), fourth subparagraph: action plan within two years of the adoption of the delegated
    act. -/
def leakageActionPlanDeadline (delegatedActAdopted : Date) : Date :=
  delegatedActAdopted.addMonths 24

/-- Art. 7(1): the three elements of the risk-based approach. -/
inductive RiskAssessment where
  /-- Art. 7(1)(a) and Art. 8: catchment areas for abstraction points. -/
  | catchment
  /-- Art. 7(1)(b) and Art. 9: the supply system. -/
  | supplySystem
  /-- Art. 7(1)(c) and Art. 10: domestic distribution systems. -/
  | domesticDistribution
  deriving DecidableEq, Repr

/-- Art. 7(4) to (6): the date by which each assessment is carried out for the first time. -/
def RiskAssessment.firstDeadline : RiskAssessment → Date
  | .catchment => ⟨2027, 7, 12⟩
  | .supplySystem => ⟨2029, 1, 12⟩
  | .domesticDistribution => ⟨2029, 1, 12⟩

/-- Art. 7(4) to (6): each assessment is reviewed within six years of the previous one. -/
def RiskAssessment.reviewDue (_ : RiskAssessment) (previous : Date) : Date :=
  previous.addMonths 72

/-- Art. 7(4) and (5) with Art. 9(2)(a): the catchment assessment, which the supply-system
    assessment takes into account, is due first. -/
theorem catchment_before_supply :
    RiskAssessment.catchment.firstDeadline < RiskAssessment.supplySystem.firstDeadline := by
  decide

/-- Art. 11(3): national positive lists notified to ECHA by 12 July 2021. -/
def nationalListsToEchaDeadline : Date := ⟨2021, 7, 12⟩

/-- Art. 11(2)(a) and (c): testing methodologies and procedures by 12 January 2024. -/
def materialsMethodologiesDeadline : Date := ⟨2024, 1, 12⟩

/-- Art. 11(2)(b): European positive lists by 12 January 2025. -/
def positiveListsDeadline : Date := ⟨2025, 1, 12⟩

/-- Art. 11(12): Commission review of the materials system by 12 January 2032. -/
def materialsReviewDeadline : Date := ⟨2032, 1, 12⟩

/-- Art. 13(6) and (7): microplastics methodology and PFAS technical guidelines by 12 January 2024. -/
def pfasGuidelinesDeadline : Date := ⟨2024, 1, 12⟩

/-- Art. 13(8), third subparagraph: the first watch list by 12 January 2022. -/
def firstWatchListDeadline : Date := ⟨2022, 1, 12⟩

/-- Art. 18(1)(b): the first data set on a risk assessment (catchment areas by 12 July 2027,
    domestic distribution systems by 12 January 2029), updated every six years; Art. 18 sets no
    data set on the supply-system assessment of Art. 9. -/
def dataSetDeadline : RiskAssessment → Option Date
  | .catchment => some ⟨2027, 7, 12⟩
  | .supplySystem => none
  | .domesticDistribution => some ⟨2029, 1, 12⟩

/-- Art. 18(1)(a): the data set on access to water by 12 January 2029, updated every six years. -/
def accessDataSetDeadline : Date := ⟨2029, 1, 12⟩

/-- Art. 18(1)(b): the data sets on risk assessments are due on the same day as the first
    assessment of Art. 7(4) and (6). -/
theorem dataSet_with_assessment :
    dataSetDeadline .catchment = some RiskAssessment.catchment.firstDeadline ∧
      dataSetDeadline .domesticDistribution =
        some RiskAssessment.domesticDistribution.firstDeadline :=
  ⟨rfl, rfl⟩

/-- Art. 19(1): evaluation of the Directive by 12 January 2035. -/
def evaluationDeadline : Date := ⟨2035, 1, 12⟩

/-- Art. 19(3): report on microplastics and pharmaceuticals by 12 January 2029. -/
def microplasticsReportDeadline : Date := ⟨2029, 1, 12⟩

/-- Art. 21(2): the end of the `n`-th five-year period of the delegation (period 0 ends on
    12 January 2026), tacitly extended for identical periods. -/
def delegationPeriodEnd (n : Nat) : Date := ⟨2026 + 5 * n, 1, 12⟩

/-- Art. 21(6): the objection period in months (two, extended by two at the initiative of the
    Parliament or the Council). -/
def objectionPeriodMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Arts. 4, 7, 11, 13, 19, 24, 25 and Annex I: the main dates are in chronological order. -/
theorem timeline_ordered :
    entryIntoForce < nationalListsToEchaDeadline ∧
      nationalListsToEchaDeadline < firstWatchListDeadline ∧
      firstWatchListDeadline < transpositionDeadline ∧
      transpositionDeadline < materialsMethodologiesDeadline ∧
      materialsMethodologiesDeadline < positiveListsDeadline ∧
      positiveListsDeadline < transitionalDeadline ∧
      transitionalDeadline < RiskAssessment.catchment.firstDeadline ∧
      RiskAssessment.catchment.firstDeadline < leakageDelegatedActDeadline ∧
      leakageDelegatedActDeadline < RiskAssessment.supplySystem.firstDeadline ∧
      RiskAssessment.supplySystem.firstDeadline < evaluationDeadline ∧
      evaluationDeadline < leadChromiumDate := by
  decide

/-! ## Units -/

/-- Annex I (unit conversion): nanograms per litre in picograms per litre. -/
def ng (n : Nat) : Nat := n * 1000

/-- Annex I (unit conversion): micrograms per litre in picograms per litre. -/
def ug (n : Nat) : Nat := n * 1000000

/-- Annex I (unit conversion): milligrams per litre in picograms per litre. -/
def mg (n : Nat) : Nat := n * 1000000000

/-! ## Annex I: the parameters -/

/-- Annex I: the four parts. -/
inductive Part where
  /-- Part A: microbiological parameters. -/
  | A
  /-- Part B: chemical parameters. -/
  | B
  /-- Part C: indicator parameters. -/
  | C
  /-- Part D: parameters relevant for the risk assessment of domestic distribution systems. -/
  | D
  deriving DecidableEq, Repr

/-- Annex I: the parameters, row by row. Pesticides are split into the general row and the four
    substances with a lower value (aldrin, dieldrin, heptachlor, heptachlor epoxide); lead appears
    in Part B and Part D. -/
inductive Parameter where
  -- Part A
  | intestinalEnterococci | eColi
  -- Part B
  | acrylamide | antimony | arsenic | benzene | benzoAPyrene | bisphenolA | boron | bromate
  | cadmium | chlorate | chlorite | chromium | copper | cyanide | dichloroethane
  | epichlorohydrin | fluoride | haloaceticAcids | lead | mercury | microcystinLR | nickel
  | nitrate | nitrite | pesticide | pesticideAldrinGroup | pesticidesTotal | pfasTotal
  | sumOfPfas | polycyclicAromaticHydrocarbons | selenium | tetraAndTrichloroethene
  | trihalomethanesTotal | uranium | vinylChloride
  -- Part C
  | aluminium | ammonium | chloride | clostridiumPerfringens | colour | conductivity
  | hydrogenIon | iron | manganese | odour | oxidisability | sulphate | sodium | taste
  | colonyCount22 | coliformBacteria | totalOrganicCarbon | turbidity
  -- Part D
  | legionella | leadDomestic
  deriving DecidableEq, Repr

/-- Annex I: the part in which a parameter is listed. -/
def Parameter.part : Parameter → Part
  | .intestinalEnterococci | .eColi => .A
  | .aluminium | .ammonium | .chloride | .clostridiumPerfringens | .colour | .conductivity
  | .hydrogenIon | .iron | .manganese | .odour | .oxidisability | .sulphate | .sodium | .taste
  | .colonyCount22 | .coliformBacteria | .totalOrganicCarbon | .turbidity => .C
  | .legionella | .leadDomestic => .D
  | _ => .B

/-- Art. 25(1): the eight Part B parameters with the transitional deadline of 12 January 2026. -/
def Parameter.transitional : Parameter → Bool
  | .bisphenolA | .chlorate | .chlorite | .haloaceticAcids | .microcystinLR | .pfasTotal
  | .sumOfPfas | .uranium => true
  | _ => false

/-- Annex I, Part B, note on PFAS Total: the Member State's choice of PFAS parameters once the
    Art. 13(7) guidelines exist. -/
inductive PfasChoice where
  /-- Only "Sum of PFAS". -/
  | sumOnly
  /-- Only "PFAS Total". -/
  | totalOnly
  /-- Both parameters. -/
  | both
  deriving DecidableEq, Repr

/-- Annex I, Part B, note on PFAS Total: whether the choice includes PFAS Total. -/
def PfasChoice.usesTotal : PfasChoice → Bool
  | .sumOnly => false
  | _ => true

/-- Annex I, Part B, note on PFAS Total: whether the choice includes Sum of PFAS. -/
def PfasChoice.usesSum : PfasChoice → Bool
  | .totalOnly => false
  | _ => true

/-- Annex I notes: the circumstances of a supply that select an alternative value, a minimum pH or
    a measurement duty. -/
structure Conditions where
  /-- Water put into bottles or containers (Part A and coliforms per 250 ml). -/
  bottled : Bool := false
  /-- Still bottled water for which the reduced minimum pH of 4,5 is used. -/
  bottledStillReducedPh : Bool := false
  /-- Bottled water rich in or enriched with carbon dioxide, for which a lower minimum pH is used. -/
  bottledCarbonatedLowerPh : Bool := false
  /-- Desalinated water predominant, or geology leading to high boron in groundwater. -/
  highBoron : Bool := false
  /-- A disinfection method generating chlorate (in particular chlorine dioxide) is used. -/
  chlorateDisinfection : Bool := false
  /-- A disinfection method generating chlorite (in particular chlorine dioxide) is used. -/
  chloriteDisinfection : Bool := false
  /-- A disinfection method that can generate haloacetic acids is used. -/
  haaDisinfection : Bool := false
  /-- Potential blooms in source water (microcystin-LR). -/
  potentialBlooms : Bool := false
  /-- Geology leading to high selenium in groundwater. -/
  highSelenium : Bool := false
  /-- The technical guidelines of Art. 13(7) for PFAS Total have been developed. -/
  pfasGuidelines : Bool := false
  /-- The Member State's choice of PFAS parameters. -/
  pfasChoice : PfasChoice := .both
  /-- The risk assessment indicates that Clostridium perfringens should be measured. -/
  clostridiumIndicated : Bool := false
  /-- The parameter TOC is analysed (oxidisability then need not be measured). -/
  tocAnalysed : Bool := false
  /-- The volume supplied, in litres a day. -/
  litresPerDay : Nat := 0
  deriving Repr

/-- Annex I: the value of every parameter that does not change over time, as an inclusive maximum
    in the unit of the parameter; `none` for the Part C rows with no number. For lead and chromium
    it is the final value. -/
def baseMaxValue (c : Conditions) : Parameter → Option Nat
  -- Part A: 0 per 100 ml (per 250 ml for bottled water).
  | .intestinalEnterococci | .eColi => some 0
  -- Part B
  | .acrylamide => some (ng 100)
  | .antimony => some (ug 10)
  | .arsenic => some (ug 10)
  | .benzene => some (ug 1)
  | .benzoAPyrene => some (ng 10)
  | .bisphenolA => some (ng 2500)
  | .boron => some (if c.highBoron then ug 2400 else ug 1500)
  | .bromate => some (ug 10)
  | .cadmium => some (ug 5)
  | .chlorate => some (if c.chlorateDisinfection then ug 700 else ug 250)
  | .chlorite => some (if c.chloriteDisinfection then ug 700 else ug 250)
  | .chromium => some (ug 25)
  | .copper => some (mg 2)
  | .cyanide => some (ug 50)
  | .dichloroethane => some (ug 3)
  | .epichlorohydrin => some (ng 100)
  | .fluoride => some (ug 1500)
  | .haloaceticAcids => some (ug 60)
  | .lead => some (ug 5)
  | .mercury => some (ug 1)
  | .microcystinLR => some (ug 1)
  | .nickel => some (ug 20)
  | .nitrate => some (mg 50)
  | .nitrite => some (ug 500)
  | .pesticide => some (ng 100)
  | .pesticideAldrinGroup => some (ng 30)
  | .pesticidesTotal => some (ng 500)
  | .pfasTotal => some (ng 500)
  | .sumOfPfas => some (ng 100)
  | .polycyclicAromaticHydrocarbons => some (ng 100)
  | .selenium => some (if c.highSelenium then ug 30 else ug 20)
  | .tetraAndTrichloroethene => some (ug 10)
  | .trihalomethanesTotal => some (ug 100)
  | .uranium => some (ug 30)
  | .vinylChloride => some (ng 500)
  -- Part C
  | .aluminium => some (ug 200)
  | .ammonium => some (ug 500)
  | .chloride => some (mg 250)
  | .clostridiumPerfringens => some 0
  | .conductivity => some 2500
  | .hydrogenIon => some 95
  | .iron => some (ug 200)
  | .manganese => some (ug 50)
  | .oxidisability => some (mg 5)
  | .sulphate => some (mg 250)
  | .sodium => some (mg 200)
  | .coliformBacteria => some 0
  | .colour | .odour | .taste | .colonyCount22 | .totalOrganicCarbon | .turbidity => none
  -- Part D: Legionella < 1 000 CFU/l, lead 10 µg/l.
  | .legionella => some 999
  | .leadDomestic => some (ug 10)

/-- Annex I, Part B, note on lead: 10 µg/l until 12 January 2036, 5 µg/l from that date. -/
def leadValue (d : Date) : Nat :=
  if d.toDays < leadChromiumDate.toDays then ug 10 else ug 5

/-- Annex I, Part B, note on chromium: 50 µg/l until 12 January 2036, 25 µg/l from that date. -/
def chromiumValue (d : Date) : Nat :=
  if d.toDays < leadChromiumDate.toDays then ug 50 else ug 25

/-- Annex I: the parametric value of a parameter on date `d` (inclusive maximum). -/
def maxValue (c : Conditions) (d : Date) (p : Parameter) : Option Nat :=
  match p with
  | .lead => some (leadValue d)
  | .chromium => some (chromiumValue d)
  | _ => baseMaxValue c p

/-- Annex I, Part C, hydrogen ion concentration: the minimum pH in tenths (6,5; 4,5 for still
    bottled water if used; no minimum modelled for carbonated bottled water). -/
def phMin (c : Conditions) : Nat :=
  if c.bottledCarbonatedLowerPh then 0 else if c.bottledStillReducedPh then 45 else 65

/-- Annex I: the minimum of a parameter (only pH has one). -/
def minValue (c : Conditions) : Parameter → Nat
  | .hydrogenIon => phMin c
  | _ => 0

/-- Annex I, Parts A and C: the sample volume in ml for the microbiological counts (250 ml for
    bottled water, otherwise 100 ml). -/
def sampleVolumeMl (c : Conditions) : Parameter → Option Nat
  | .intestinalEnterococci | .eColi | .coliformBacteria => some (if c.bottled then 250 else 100)
  | .clostridiumPerfringens => some 100
  | _ => none

/-- Annex I, Part B, notes and Art. 25(1): whether the PFAS parameter is in use. -/
def pfasSelected (c : Conditions) : Parameter → Bool
  | .pfasTotal => c.pfasGuidelines && c.pfasChoice.usesTotal
  | .sumOfPfas => !c.pfasGuidelines || c.pfasChoice.usesSum
  | _ => true

/-- Art. 25(1) and Annex I, Part B, notes: whether the parametric value is binding on date `d`. -/
def applies (c : Conditions) (d : Date) (p : Parameter) : Bool :=
  (!p.transitional || decide (transitionalDeadline.toDays ≤ d.toDays)) && pfasSelected c p

/-- Annex I: a value is within the parametric value (and above the minimum, for pH). Rows with no
    number are assessed qualitatively and are not caught here. -/
def withinValue (c : Conditions) (d : Date) (p : Parameter) (v : Nat) : Bool :=
  decide (minValue c p ≤ v) &&
    (match maxValue c d p with
     | some m => decide (v ≤ m)
     | none => true)

/-- Arts. 5 and 25, Annex I: a measured value complies with the value binding on date `d`. -/
def complies (c : Conditions) (d : Date) (p : Parameter) (v : Nat) : Bool :=
  !applies c d p || withinValue c d p v

/-- Annex I, Part B, notes on nitrate and nitrite: [nitrate]/50 + [nitrite]/3 ≤ 1 (mg/l),
    multiplied by 150 and expressed in pg/l. -/
def nitrateNitriteConditionMet (nitrate nitrite : Nat) : Bool :=
  decide (3 * nitrate + 50 * nitrite ≤ mg 150)

/-- Annex I, Part B, notes on nitrate and nitrite: nitrite 0,10 mg/l ex water treatment works. -/
def nitriteExWorksMet (nitrite : Nat) : Bool := decide (nitrite ≤ ug 100)

/-- Annex I, Part B, notes: the parameters measured only in some circumstances (chlorate,
    chlorite, haloacetic acids, microcystin-LR); Part C notes (Clostridium perfringens if the risk
    assessment says so, oxidisability not if TOC is analysed, TOC not below 10 000 m3 a day); and
    Art. 25(2) (no duty for the eight parameters before 12 January 2026). -/
def measurementRequired (c : Conditions) (d : Date) (p : Parameter) : Bool :=
  applies c d p &&
    match p with
    | .chlorate => c.chlorateDisinfection
    | .chlorite => c.chloriteDisinfection
    | .haloaceticAcids => c.haaDisinfection
    | .microcystinLR => c.potentialBlooms
    | .clostridiumPerfringens => c.clostridiumIndicated
    | .oxidisability => !c.tocAnalysed
    | .totalOrganicCarbon => decide (10000000 ≤ c.litresPerDay)
    | _ => true

/-! ### Properties of the values -/

/-- Helper for Annex I: away from lead and chromium, the value does not depend on the date. -/
theorem maxValue_of_ne (c : Conditions) (d : Date) {p : Parameter} (hl : p ≠ .lead)
    (hc : p ≠ .chromium) : maxValue c d p = baseMaxValue c p := by
  cases p <;> first | rfl | exact absurd rfl hl | exact absurd rfl hc

/-- Helper for Annex I: only pH has a minimum. -/
theorem minValue_of_ne (c : Conditions) {p : Parameter} (hp : p ≠ .hydrogenIon) :
    minValue c p = 0 := by
  cases p <;> first | rfl | exact absurd rfl hp

/-- Annex I, Part B, note on lead: the value never loosens over time. -/
theorem leadValue_antitone {d₁ d₂ : Date} (h : d₁ ≤ d₂) : leadValue d₂ ≤ leadValue d₁ := by
  have h' : d₁.toDays ≤ d₂.toDays := h
  unfold leadValue ug
  split <;> split <;> omega

/-- Annex I, Part B, note on chromium: the value never loosens over time. -/
theorem chromiumValue_antitone {d₁ d₂ : Date} (h : d₁ ≤ d₂) :
    chromiumValue d₂ ≤ chromiumValue d₁ := by
  have h' : d₁.toDays ≤ d₂.toDays := h
  unfold chromiumValue ug
  split <;> split <;> omega

/-- Annex I, Part B: lead tightens from 10 µg/l to 5 µg/l on 12 January 2036. -/
theorem lead_tightens_2036 :
    leadValue ⟨2036, 1, 11⟩ = ug 10 ∧ leadValue ⟨2036, 1, 12⟩ = ug 5 := by decide

/-- Annex I, Part B: chromium tightens from 50 µg/l to 25 µg/l on 12 January 2036. -/
theorem chromium_tightens_2036 :
    chromiumValue ⟨2036, 1, 11⟩ = ug 50 ∧ chromiumValue ⟨2036, 1, 12⟩ = ug 25 := by decide

/-- Annex I: no parametric value loosens over time (the later value is never higher). -/
theorem maxValue_later_le (c : Conditions) (p : Parameter) {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    {m₁ m₂ : Nat} (h1 : maxValue c d₁ p = some m₁) (h2 : maxValue c d₂ p = some m₂) :
    m₂ ≤ m₁ := by
  by_cases hl : p = .lead
  · subst hl
    simp only [maxValue, Option.some.injEq] at h1 h2
    have := leadValue_antitone h
    omega
  · by_cases hc : p = .chromium
    · subst hc
      simp only [maxValue, Option.some.injEq] at h1 h2
      have := chromiumValue_antitone h
      omega
    · rw [maxValue_of_ne c d₁ hl hc] at h1
      rw [maxValue_of_ne c d₂ hl hc, h1] at h2
      have := Option.some.inj h2
      omega

/-- Annex I: compliance is monotone in the concentration for every parameter without a minimum
    (all but pH): a lower value complies whenever a higher one does. -/
theorem withinValue_mono (c : Conditions) (d : Date) (p : Parameter) {v w : Nat}
    (hp : minValue c p = 0) (hvw : v ≤ w) (h : withinValue c d p w = true) :
    withinValue c d p v = true := by
  unfold withinValue at h ⊢
  rw [hp] at h ⊢
  revert h
  cases maxValue c d p <;> simp <;> omega

/-- Arts. 5 and 25, Annex I: compliance is monotone in the concentration (all parameters but pH). -/
theorem complies_mono (c : Conditions) (d : Date) {p : Parameter} {v w : Nat}
    (hp : p ≠ .hydrogenIon) (hvw : v ≤ w) (h : complies c d p w = true) :
    complies c d p v = true := by
  unfold complies at h ⊢
  cases ha : applies c d p
  · simp
  · simp only [ha, Bool.not_true, Bool.false_or] at h ⊢
    exact withinValue_mono c d p (minValue_of_ne c hp) hvw h

/-- Annex I: compliance with the value binding later implies compliance earlier (values only
    tighten). -/
theorem withinValue_earlier (c : Conditions) (p : Parameter) {d₁ d₂ : Date} (h : d₁ ≤ d₂)
    {v : Nat} (hw : withinValue c d₂ p v = true) : withinValue c d₁ p v = true := by
  by_cases hl : p = .lead
  · subst hl
    have := leadValue_antitone h
    simp only [withinValue, maxValue, Bool.and_eq_true, decide_eq_true_eq] at hw ⊢
    exact ⟨hw.1, by omega⟩
  · by_cases hc : p = .chromium
    · subst hc
      have := chromiumValue_antitone h
      simp only [withinValue, maxValue, Bool.and_eq_true, decide_eq_true_eq] at hw ⊢
      exact ⟨hw.1, by omega⟩
    · unfold withinValue at hw ⊢
      rw [maxValue_of_ne c d₁ hl hc]
      rw [maxValue_of_ne c d₂ hl hc] at hw
      exact hw

/-- Annex I, hydrogen ion concentration (counterexample to monotonicity): pH 7,0 complies, the
    lower pH 6,0 does not. -/
theorem ph_not_monotone :
    withinValue {} ⟨2027, 1, 1⟩ .hydrogenIon 70 = true ∧
      withinValue {} ⟨2027, 1, 1⟩ .hydrogenIon 60 = false := by decide

/-- Annex I, Part B (non-vacuity and strictness): 7 µg/l of lead complies on 11 January 2036 but
    not on 12 January 2036. -/
theorem lead_seven_micrograms :
    complies {} ⟨2036, 1, 11⟩ .lead (ug 7) = true ∧
      complies {} ⟨2036, 1, 12⟩ .lead (ug 7) = false := by decide

/-- Annex I, Part D: lead stays at 10 µg/l, so from 12 January 2036 the Part B value is stricter. -/
theorem partB_lead_stricter_than_partD (c : Conditions) :
    maxValue c ⟨2036, 1, 12⟩ .lead = some (ug 5) ∧ maxValue c ⟨2036, 1, 12⟩ .leadDomestic =
      some (ug 10) := ⟨by simp only [maxValue]; decide, rfl⟩

/-- Annex I, Part D: Legionella must stay below 1 000 CFU/l; 1 000 itself fails. -/
theorem legionella_strict :
    withinValue {} ⟨2027, 1, 1⟩ .legionella 999 = true ∧
      withinValue {} ⟨2027, 1, 1⟩ .legionella 1000 = false := by decide

/-- Art. 25(1): 40 µg/l of uranium is not yet caught on 11 January 2026, but fails from
    12 January 2026. -/
theorem uranium_transition :
    complies {} ⟨2026, 1, 11⟩ .uranium (ug 40) = true ∧
      complies {} ⟨2026, 1, 12⟩ .uranium (ug 40) = false := by decide

/-- Annex I, Part B, note on PFAS Total: at least one PFAS parameter is always in use. -/
theorem some_pfas_selected (c : Conditions) :
    pfasSelected c .pfasTotal = true ∨ pfasSelected c .sumOfPfas = true := by
  cases hg : c.pfasGuidelines <;> cases hc : c.pfasChoice <;>
    simp [pfasSelected, hg, hc, PfasChoice.usesTotal, PfasChoice.usesSum]

/-- Annex I, Part B, note on PFAS Total: before the Art. 13(7) guidelines, PFAS Total does not
    apply. -/
theorem pfasTotal_needs_guidelines (c : Conditions) (d : Date) (h : c.pfasGuidelines = false) :
    applies c d .pfasTotal = false := by
  simp [applies, pfasSelected, h]

/-- Annex I, Part B, nitrate and nitrite: the combined condition is monotone in each
    concentration. -/
theorem nitrateNitrite_mono {a b a' b' : Nat} (ha : a' ≤ a) (hb : b' ≤ b)
    (h : nitrateNitriteConditionMet a b = true) : nitrateNitriteConditionMet a' b' = true := by
  unfold nitrateNitriteConditionMet mg at h ⊢
  have h' := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-- Annex I, Part B, nitrate and nitrite (counterexample): 45 mg/l nitrate and 0,5 mg/l nitrite
    each meet their own value, but not the combined condition. -/
theorem nitrate_nitrite_combined_stricter :
    complies {} ⟨2027, 1, 1⟩ .nitrate (mg 45) = true ∧
      complies {} ⟨2027, 1, 1⟩ .nitrite (ug 500) = true ∧
      nitrateNitriteConditionMet (mg 45) (ug 500) = false := by decide

/-- Annex I, Part B, nitrate and nitrite: at the nitrate value of 50 mg/l, any nitrite breaks the
    combined condition. -/
theorem nitrate_at_value_no_nitrite {n : Nat} (hn : 0 < n) :
    nitrateNitriteConditionMet (mg 50) n = false := by
  unfold nitrateNitriteConditionMet mg
  exact decide_eq_false (by omega)

/-! ### Reuse: groundwater standards and the Water Framework Directive -/

/-- Annex I, Part B and Annex I to Directive 2006/118/EC: the drinking water values for nitrate,
    individual pesticides and tetrachloroethene plus trichloroethene equal the groundwater quality
    standards, and the groundwater Sum of PFAS standard, read with the value here (0,10 µg/l),
    is the drinking water value. -/
theorem groundwater_alignment (c : Conditions) (d : Date) :
    maxValue c d .nitrate = some (Groundwater.Entry.standard 0 .nitrates) ∧
      maxValue c d .pesticide = some (Groundwater.Entry.standard 0 .pesticides) ∧
      maxValue c d .tetraAndTrichloroethene =
        some (Groundwater.Entry.standard 0 .triAndTetrachloroethylene) ∧
      maxValue c d .sumOfPfas =
        some (Groundwater.Entry.standard (ng 100) .sumOfPfas) :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Art. 3(3)(b) and Art. 3(6): a supply of less than 10 m3 a day on average or serving fewer than
    50 persons (volume in litres a day). -/
def smallSupply (litresPerDay persons : Nat) : Bool :=
  decide (litresPerDay < 10000) || decide (persons < 50)

/-- Art. 3(3)(b) and Art. 7(1) of Directive 2000/60/EC (counterexample): a supply of exactly
    10 m3 a day serving exactly 50 persons is neither small here nor identified for drinking water
    abstraction under the Water Framework Directive (which needs more than 10 m3 or more than 50
    persons). -/
theorem wfd_gap :
    smallSupply 10000 50 = false ∧ WaterFramework.identifiedForDrinkingWater 10 50 false = false :=
  by decide

/-! ## Art. 2(1): water intended for human consumption -/

/-- Art. 2(1): the uses of water. -/
inductive WaterUse where
  /-- Art. 2(1)(a): drinking. -/
  | drinking
  /-- Art. 2(1)(a): cooking. -/
  | cooking
  /-- Art. 2(1)(a): food preparation. -/
  | foodPreparation
  /-- Art. 2(1)(a): other domestic purposes. -/
  | otherDomestic
  /-- Art. 2(1)(b): manufacture, processing, preservation or marketing in a food business. -/
  | foodBusiness
  /-- Any other use (industrial cooling, irrigation, ...). -/
  | otherUse
  deriving DecidableEq, Repr

/-- Art. 2(1): whether water for a use is water intended for human consumption, whatever its
    origin and whether supplied from a network, a tanker or in bottles. -/
def WaterUse.humanConsumption : WaterUse → Bool
  | .otherUse => false
  | _ => true

/-! ## Art. 3: scope and exemptions -/

/-- Art. 3(1): the kind of water. -/
inductive WaterKind where
  /-- Art. 3(1)(a): natural mineral water recognised under Directive 2009/54/EC. -/
  | naturalMineral
  /-- Art. 3(1)(b): water that is a medicinal product under Directive 2001/83/EC. -/
  | medicinal
  /-- Any other water intended for human consumption. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3: the facts of a supply relevant to scope. -/
structure Supply where
  /-- Art. 3(1): the kind of water. -/
  kind : WaterKind := .other
  /-- Average volume supplied, in litres a day. -/
  litresPerDay : Nat
  /-- Persons served. -/
  persons : Nat
  /-- Art. 3(3)(b): an individual supply. -/
  individualSupply : Bool := false
  /-- Arts. 3(3)(b) and 3(6): supplied as part of a commercial or public activity. -/
  commercialOrPublic : Bool := false
  /-- Art. 3(2): a maritime vessel that desalinates water, carries passengers and supplies water. -/
  desalinatingPassengerVessel : Bool := false
  /-- Art. 3(3)(a): used exclusively for purposes where the authorities are satisfied that its
      quality has no influence on health. -/
  noHealthInfluence : Bool := false
  deriving Repr

/-- Art. 3(1): natural mineral waters and medicinal waters are outside the Directive. -/
def Supply.excluded (s : Supply) : Bool :=
  match s.kind with
  | .other => false
  | _ => true

/-- Art. 3(3)(b): the supply may be exempted by the Member State. -/
def Supply.smallIndividualExemptible (s : Supply) : Bool :=
  s.individualSupply && smallSupply s.litresPerDay s.persons && !s.commercialOrPublic

/-- Art. 3(6): a small supplier in a commercial or public activity. -/
def Supply.smallCommercial (s : Supply) : Bool :=
  smallSupply s.litresPerDay s.persons && s.commercialOrPublic

/-- Art. 3(2): the articles that apply to desalinating passenger vessels. -/
def vesselArticles : List Nat := [1, 2, 3, 4, 5, 6, 9, 10, 13, 14]

/-- Art. 3(6): the articles that apply to small suppliers in a commercial or public activity. -/
def smallCommercialArticles : List Nat := [1, 2, 3, 4, 5, 6, 13, 14, 15]

/-- Art. 3: whether article `n` applies to a supply, given whether the Member State uses the
    exemptions of Art. 3(3)(a) and (b). -/
def articleApplies (s : Supply) (usesExemptionA usesExemptionB : Bool) (n : Nat) : Bool :=
  !s.excluded && !(usesExemptionA && s.noHealthInfluence) &&
    !(usesExemptionB && s.smallIndividualExemptible) && decide (1 ≤ n ∧ n ≤ 28) &&
    (!s.desalinatingPassengerVessel || vesselArticles.contains n) &&
    (!s.smallCommercial || smallCommercialArticles.contains n)

/-- Art. 3(4): the population must be informed of the recourse to the Art. 3(3)(b) exemption. -/
def exemptionInformationDuty (s : Supply) (usesExemptionB : Bool) : Bool :=
  usesExemptionB && s.smallIndividualExemptible

/-- Art. 3(1): no article applies to natural mineral water or medicinal water. -/
theorem excluded_no_article (s : Supply) (h : s.excluded = true) (a b : Bool) (n : Nat) :
    articleApplies s a b n = false := by
  simp [articleApplies, h]

/-- Art. 3(3)(b): a supply in a commercial or public activity can never be exempted. -/
theorem commercial_not_exemptible (s : Supply) (h : s.commercialOrPublic = true) :
    s.smallIndividualExemptible = false := by
  simp [Supply.smallIndividualExemptible, h]

/-- Arts. 3(3)(b) and 3(6): smallness is monotone (fewer litres and fewer persons stay small). -/
theorem smallSupply_mono {l₁ l₂ p₁ p₂ : Nat} (hl : l₂ ≤ l₁) (hp : p₂ ≤ p₁)
    (h : smallSupply l₁ p₁ = true) : smallSupply l₂ p₂ = true := by
  simp only [smallSupply, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 3(6) (non-vacuity): a small commercial supplier remains bound by Arts. 6, 14 and 15
    but not by Art. 7. -/
theorem smallCommercial_core :
    let s : Supply := { litresPerDay := 5000, persons := 30, commercialOrPublic := true }
    articleApplies s true true 6 = true ∧ articleApplies s true true 14 = true ∧
      articleApplies s true true 15 = true ∧ articleApplies s true true 7 = false := by
  decide

/-- Art. 3(5), second and third subparagraphs: parts of Annex I binding producers of bottled
    water (Parts A and B; Part A not for spring water). -/
def bottledPartApplies (springWater : Bool) : Part → Bool
  | .A => !springWater
  | .B => true
  | _ => false

/-- Art. 3(5), first subparagraph: a food business operator may be exempted for water used for
    the specific purposes of the business. -/
def foodBusinessExemptible (cannotAffectFoodSafety supplyMeetsFoodObligations : Bool) : Bool :=
  cannotAffectFoodSafety && supplyMeetsFoodObligations

/-! ## Arts. 4 and 5: wholesome and clean, quality standards -/

/-- Annex I, Part B, nitrate and nitrite: the value of a parameter in a sample (0 if absent). -/
def sampleValue (sample : List (Parameter × Nat)) (p : Parameter) : Nat :=
  match sample.find? (fun x => decide (x.1 = p)) with
  | some x => x.2
  | none => 0

/-- Art. 4(1)(b): the sample meets the minimum requirements of Parts A, B and D of Annex I,
    including the nitrate and nitrite condition. Part C is not part of this test (Art. 5(2)). -/
def meetsPartsABD (c : Conditions) (d : Date) (sample : List (Parameter × Nat)) : Bool :=
  sample.all (fun x => decide (x.1.part = .C) || complies c d x.1 x.2) &&
    nitrateNitriteConditionMet (sampleValue sample .nitrate) (sampleValue sample .nitrite)

/-- Art. 4(1): water is wholesome and clean if (a) it holds nothing constituting a potential
    danger, (b) it meets Parts A, B and D, and (c) the measures of Arts. 5 to 14 are taken. -/
def wholesomeAndClean (c : Conditions) (d : Date) (sample : List (Parameter × Nat))
    (noPotentialDanger measuresArts5to14 : Bool) : Bool :=
  noPotentialDanger && meetsPartsABD c d sample && measuresArts5to14

/-- Art. 4(3): the leakage assessment covers at least suppliers of 10 000 m3 a day or 50 000
    people. -/
def leakageAssessmentCovers (litresPerDay persons : Nat) : Bool :=
  decide (10000000 ≤ litresPerDay) || decide (50000 ≤ persons)

/-- Art. 5(2): a national maximum value may not be less stringent than Annex I. -/
def nationalValueAllowed (national annexValue : Nat) : Bool := decide (national ≤ annexValue)

/-- Art. 5(2), second sentence: Part C values are set only for monitoring and Art. 14. -/
def Part.monitoringOnly : Part → Bool
  | .C => true
  | _ => false

/-! ## Art. 6: point of compliance -/

/-- Art. 6(1): the ways water is supplied. -/
inductive SupplyMode where
  /-- Art. 6(1)(a): distribution network. -/
  | network
  /-- Art. 6(1)(b): tanker. -/
  | tanker
  /-- Art. 6(1)(c): bottles or containers. -/
  | bottled
  /-- Art. 6(1)(d): water used in a food business. -/
  | foodBusiness
  deriving DecidableEq, Repr

/-- Art. 6(1): the points of compliance. -/
inductive CompliancePoint where
  /-- Art. 6(1)(a): where the water emerges from the taps normally used for drinking water. -/
  | tap
  /-- Art. 6(1)(b): where the water emerges from the tanker. -/
  | tankerOutlet
  /-- Art. 6(1)(c): where the water is put into bottles or containers. -/
  | bottlingPoint
  /-- Art. 6(1)(d): where the water is used in the food business. -/
  | pointOfUse
  /-- Annex I, Part B, note on lead: the point of supply to the domestic distribution system. -/
  | pointOfSupplyToDomesticSystem
  deriving DecidableEq, Repr

/-- Art. 6(1): the point of compliance for the Parts A and B values. -/
def pointOfCompliance : SupplyMode → CompliancePoint
  | .network => .tap
  | .tanker => .tankerOutlet
  | .bottled => .bottlingPoint
  | .foodBusiness => .pointOfUse

/-- Art. 6(1): the points at which a Parts A or B value must be met on date `d`; for lead in a
    network from 12 January 2036 also the point of supply to the domestic distribution system
    (Annex I, Part B, note on lead). -/
def compliancePoints (mode : SupplyMode) (d : Date) (p : Parameter) : List CompliancePoint :=
  if p = .lead ∧ mode = .network ∧ leadChromiumDate.toDays ≤ d.toDays then
    [.tap, .pointOfSupplyToDomesticSystem]
  else [pointOfCompliance mode]

/-- Art. 6(2): for network water, a failure due to the domestic distribution system or its
    maintenance deems the Member State to have fulfilled Arts. 4, 6 and 14(2). -/
def art6_2Deemed (mode : SupplyMode) (p : Parameter) (dueToDomesticSystem : Bool) : Bool :=
  decide (mode = .network) && dueToDomesticSystem && decide (p.part = .A ∨ p.part = .B)

/-- Art. 6(3): where Art. 6(2) applies and there is a risk of non-compliance, the Member State
    must still take measures to reduce the risk and inform consumers. -/
def art6_3MeasuresRequired (deemed riskOfNonCompliance : Bool) : Bool :=
  deemed && riskOfNonCompliance

/-- Art. 6(1)(a): network water is checked at the tap. -/
theorem network_at_tap : pointOfCompliance .network = .tap := rfl

/-! ## Arts. 7 to 10, 13: risk-based approach and monitoring -/

/-- Arts. 8(5)(b) and 9(4)(a): a parameter may be dropped from monitoring or measured less often
    only if it is not a core parameter (Annex II, Part B, point 1) and, under Art. 8(5)(b)(ii), no
    foreseeable factor is likely to cause deterioration (or, under Art. 9(4)(a), the authority is
    satisfied). -/
def monitoringReductionAllowed (coreParameter : Bool) (safeguardMet : Bool) : Bool :=
  !coreParameter && safeguardMet

/-- Arts. 8(5)(b) and 9(4)(a): core parameters can never be dropped. -/
theorem core_never_reduced (s : Bool) : monitoringReductionAllowed true s = false := rfl

/-- Art. 9(6): suppliers of between 10 and 100 m3 a day or serving between 50 and 500 people may
    be exempted from the supply-system risk assessment if the authority is satisfied. -/
def supplyRiskAssessmentExemptible (litresPerDay persons : Nat) (authoritySatisfied : Bool) :
    Bool :=
  (decide (10000 ≤ litresPerDay ∧ litresPerDay ≤ 100000) || decide (50 ≤ persons ∧ persons ≤ 500))
    && authoritySatisfied

/-- Art. 10(2): measures are required where the general analysis finds a risk or the Part D values
    are not met. -/
def domesticMeasuresRequired (riskFound partDExceeded : Bool) : Bool := riskFound || partDExceeded

/-- Art. 13(8), eighth subparagraph: the measures of points (a) to (d) are considered where a
    watch-list substance exceeds its guidance value. -/
def watchListMeasuresConsidered (concentration guidanceValue : Nat) : Bool :=
  decide (guidanceValue < concentration)

/-! ## Art. 14: remedial action and restrictions of use -/

/-- Art. 14: a failure to meet a parametric value. -/
structure Failure where
  /-- The parameter whose value is not met. -/
  parameter : Parameter
  /-- Supply mode (Art. 6(1)). -/
  mode : SupplyMode := .network
  /-- Art. 6(2): established to be due to the domestic distribution system or its maintenance. -/
  dueToDomesticSystem : Bool := false
  /-- Art. 14(3), second subparagraph: the competent authority considers it trivial. -/
  trivial : Bool := false
  /-- Arts. 14(3) and 14(6): a potential danger or risk to health found on other grounds. -/
  healthRisk : Bool := false
  deriving Repr

/-- Art. 14(1): every failure is investigated immediately. -/
def investigationRequired (_ : Failure) : Bool := true

/-- Art. 14(3), second subparagraph: a failure of Parts A or B is a potential danger unless
    trivial; any other potential danger counts too. -/
def potentialDanger (f : Failure) : Bool :=
  (decide (f.parameter.part = .A ∨ f.parameter.part = .B) && !f.trivial) || f.healthRisk

/-- Art. 14(2): remedial action as soon as possible, without prejudice to Art. 6(2); Part C is
    left to Art. 14(6). -/
def remedialUnder14_2 (f : Failure) : Bool :=
  decide (f.parameter.part ≠ .C) && !art6_2Deemed f.mode f.parameter f.dueToDomesticSystem

/-- Art. 14(2), second subparagraph: for Part D, remedial action includes the Art. 10(3) measures. -/
def includesArt10_3Measures (f : Failure) : Bool :=
  remedialUnder14_2 f && decide (f.parameter.part = .D)

/-- Art. 14(3): prohibition or restriction of use, whatever the parametric values. -/
def restrictionRequired (f : Failure) : Bool := potentialDanger f

/-- Art. 14(4): consumers notified and advised where there is a potential danger. -/
def consumerMeasuresRequired (f : Failure) : Bool := potentialDanger f

/-- Art. 14(6): for Part C, remedial action only where necessary to protect health. -/
def remedialUnder14_6 (f : Failure) : Bool :=
  decide (f.parameter.part = .C) && f.healthRisk

/-- Art. 14: some action beyond investigation is required. -/
def actionRequired (f : Failure) : Bool :=
  remedialUnder14_2 f || restrictionRequired f || remedialUnder14_6 f

/-- Art. 14(3) and (4): a non-trivial E. coli failure always triggers restriction and consumer
    measures, even where caused by the domestic distribution system. -/
theorem eColi_danger (m : SupplyMode) (dds : Bool) :
    restrictionRequired { parameter := .eColi, mode := m, dueToDomesticSystem := dds } = true ∧
      consumerMeasuresRequired { parameter := .eColi, mode := m, dueToDomesticSystem := dds } =
        true := by
  constructor <;> rfl

/-- Arts. 6(2) and 14(2): a failure due to the domestic distribution system does not require
    remedial action under Art. 14(2). -/
theorem dds_no_14_2 (p : Parameter) (hp : p.part = .A ∨ p.part = .B) :
    remedialUnder14_2 { parameter := p, dueToDomesticSystem := true } = false := by
  rcases hp with hp | hp <;> simp [remedialUnder14_2, art6_2Deemed, hp]

/-- Arts. 5(2) and 14(6): a Part C exceedance without health risk needs no action. -/
theorem partC_no_risk_no_action (p : Parameter) (hp : p.part = .C) :
    actionRequired { parameter := p } = false := by
  simp [actionRequired, remedialUnder14_2, restrictionRequired, potentialDanger,
    remedialUnder14_6, hp]

/-- Art. 14: every failure of Parts A, B or D requires some action unless Art. 6(2) applies. -/
theorem action_unless_deemed (f : Failure) (hp : f.parameter.part ≠ .C)
    (hd : art6_2Deemed f.mode f.parameter f.dueToDomesticSystem = false) :
    actionRequired f = true := by
  simp [actionRequired, remedialUnder14_2, hp, hd]

/-! ## Art. 15: derogations -/

/-- Art. 15(1): the grounds for a derogation. -/
inductive DerogationGround where
  /-- Art. 15(1)(a): a new catchment area. -/
  | newCatchment
  /-- Art. 15(1)(b): a new source of pollution, or parameters newly searched for or detected. -/
  | newPollution
  /-- Art. 15(1)(c): an unforeseen and exceptional situation in an existing catchment area. -/
  | unforeseenSituation
  deriving DecidableEq, Repr

/-- Art. 15(1): a second derogation is possible only on grounds (a) and (b). -/
def DerogationGround.renewable : DerogationGround → Bool
  | .unforeseenSituation => false
  | _ => true

/-- Art. 15(1), second subparagraph: the maximum duration of a derogation in months. -/
def maxDerogationMonths : Nat := 36

/-- Art. 15: a requested derogation. -/
structure DerogationRequest where
  /-- The Annex I parameter concerned, or `none` for an additional parameter whose value was set
      under Art. 5(3) (not in Annex I). -/
  parameter : Option Parameter
  /-- Art. 15(1): the ground. -/
  ground : DerogationGround
  /-- Art. 15(1): duly justified circumstances. -/
  justified : Bool := true
  /-- Art. 15(1): the derogation would constitute a potential danger. -/
  potentialDanger : Bool := false
  /-- Art. 15(1): supply could be maintained by other reasonable means. -/
  otherReasonableMeans : Bool := false
  /-- Art. 15(6): water put into bottles or containers. -/
  bottled : Bool := false
  /-- The duration requested, in months. -/
  durationMonths : Nat
  /-- Derogations already granted for this situation (0 for a first derogation). -/
  previousDerogations : Nat := 0
  /-- Art. 15(1), third subparagraph: exceptional circumstances. -/
  exceptional : Bool := false
  /-- Art. 15(1), third subparagraph: review results and grounds communicated to the Commission. -/
  communicatedToCommission : Bool := false
  deriving Repr

/-- Art. 15(1) and (6): the substantive conditions (Part B or Art. 5(3) value, not bottled,
    justified, no potential danger, no other reasonable means). -/
def DerogationRequest.substantiveOk (r : DerogationRequest) : Bool :=
  (match r.parameter with
    | none => true
    | some p => decide (p.part = .B)) && !r.bottled && r.justified &&
    !r.potentialDanger && !r.otherReasonableMeans

/-- Art. 15(1), third subparagraph: the renewal conditions (none for a first derogation; a second
    one only on grounds (a) or (b), in exceptional circumstances, communicated to the Commission;
    no third one). -/
def DerogationRequest.renewalOk (r : DerogationRequest) : Bool :=
  if r.previousDerogations = 0 then true
  else if r.previousDerogations = 1 then
    r.ground.renewable && r.exceptional && r.communicatedToCommission
  else false

/-- Art. 15(1) and (6): whether the derogation may be granted. -/
def derogationAllowed (r : DerogationRequest) : Bool :=
  decide (0 < r.durationMonths ∧ r.durationMonths ≤ maxDerogationMonths) && r.substantiveOk &&
    r.renewalOk

/-- Art. 15(1): a derogation never exceeds three years. -/
theorem derogation_le_three_years (r : DerogationRequest) (h : derogationAllowed r = true) :
    r.durationMonths ≤ 36 := by
  simp only [derogationAllowed, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.2

/-- Art. 15(1): there is no third derogation. -/
theorem no_third_derogation (r : DerogationRequest) (h : 2 ≤ r.previousDerogations) :
    derogationAllowed r = false := by
  have h0 : r.previousDerogations ≠ 0 := by omega
  have h1 : r.previousDerogations ≠ 1 := by omega
  simp [derogationAllowed, DerogationRequest.renewalOk, h0, h1]

/-- Art. 15(1): a first and a second derogation together last at most six years. -/
theorem two_derogations_six_years (r₁ r₂ : DerogationRequest) (h₁ : derogationAllowed r₁ = true)
    (h₂ : derogationAllowed r₂ = true) : r₁.durationMonths + r₂.durationMonths ≤ 72 := by
  have := derogation_le_three_years r₁ h₁
  have := derogation_le_three_years r₂ h₂
  omega

/-- Art. 15(1): no derogation from the microbiological values of Part A. -/
theorem no_derogation_partA (r : DerogationRequest) (p : Parameter) (hr : r.parameter = some p)
    (hp : p.part = .A) : derogationAllowed r = false := by
  simp [derogationAllowed, DerogationRequest.substantiveOk, hr, hp]

/-- Art. 15(6): no derogation for bottled water. -/
theorem no_derogation_bottled (r : DerogationRequest) (hb : r.bottled = true) :
    derogationAllowed r = false := by
  simp [derogationAllowed, DerogationRequest.substantiveOk, hb]

/-- Art. 15(1)(c): an unforeseen situation gets no second derogation. -/
theorem unforeseen_not_renewed (r : DerogationRequest) (hg : r.ground = .unforeseenSituation)
    (h1 : r.previousDerogations = 1) : derogationAllowed r = false := by
  simp [derogationAllowed, DerogationRequest.renewalOk, hg, h1, DerogationGround.renewable]

/-- Art. 15(1) (non-vacuity): a second derogation of three years for arsenic from a new catchment
    area, in exceptional circumstances and communicated to the Commission. -/
def secondArsenicDerogation : DerogationRequest :=
  { parameter := some .arsenic, ground := .newCatchment, durationMonths := 36,
    previousDerogations := 1,
    exceptional := true, communicatedToCommission := true }

/-- Art. 15(1) (non-vacuity): the request `secondArsenicDerogation` may be granted. -/
theorem second_derogation_witness : derogationAllowed secondArsenicDerogation = true := by
  decide

/-- Art. 15(2)(f): the end of a derogation granted from `start` for `months` months. -/
def derogationEnd (start : Date) (months : Nat) : Date := start.addMonths months

/-- Art. 15(3) and (4): the simplified derogation for a trivial failure remedied within 30 days,
    unavailable after more than 30 days of failure in the previous 12 months. -/
def trivialRouteAvailable (trivial : Bool) (daysToRemedy failureDaysPast12Months : Nat) : Bool :=
  trivial && decide (daysToRemedy ≤ 30) && decide (failureDaysPast12Months ≤ 30)

/-- Art. 15(4): more failure days never reopen the trivial route. -/
theorem trivialRoute_antitone {t : Bool} {r a b : Nat} (hab : a ≤ b)
    (h : trivialRouteAvailable t r b = true) : trivialRouteAvailable t r a = true := by
  simp only [trivialRouteAvailable, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-- Art. 15(5): the population is informed of a derogation, except under the trivial route unless
    the authorities decide otherwise. -/
def populationInformed (trivialRoute authorityDecidesOtherwise : Bool) : Bool :=
  !trivialRoute || authorityDecidesOtherwise

/-! ## Arts. 17 and 18: information -/

/-- Art. 17(2): the information sent at least once a year. -/
structure AnnualInformation where
  /-- Art. 17(2)(a): water quality, including indicator parameters. -/
  quality : Bool
  /-- Art. 17(2)(b): price per litre and cubic metre. -/
  price : Bool
  /-- Art. 17(2)(c): household volume and yearly trends. -/
  volume : Bool
  /-- Art. 17(2)(d): comparison with an average household. -/
  comparison : Bool
  /-- Art. 17(2)(e): link to the Annex IV website. -/
  link : Bool
  deriving Repr

/-- Art. 17(2): the annual information is complete; points (c) and (d) only where technically
    feasible and available. -/
def AnnualInformation.complete (i : AnnualInformation) (volumeAvailable : Bool) : Bool :=
  i.quality && i.price && i.link && (!volumeAvailable || (i.volume && i.comparison))

/-- Art. 18(1)(d): an incident goes into the data set if it caused a potential risk to health,
    lasted more than 10 consecutive days and affected at least 1 000 people. -/
def incidentInDataSet (potentialRisk : Bool) (consecutiveDays persons : Nat) : Bool :=
  potentialRisk && decide (10 < consecutiveDays) && decide (1000 ≤ persons)

/-! ## Art. 26(2): derogations under Directive 98/83/EC -/

/-- Art. 26(2): a derogation under Art. 9(1) of Directive 98/83/EC still applicable on
    12 January 2023 (expiring on that day or later) continues until its end. -/
def oldDerogationContinues (expiry : Date) : Bool :=
  decide (transpositionDeadline.toDays ≤ expiry.toDays)

/-- Art. 26(2): such a derogation may be renewed under Art. 15 only if no second derogation has
    been granted. -/
def oldDerogationRenewable (wasSecondDerogation : Bool) : Bool := !wasSecondDerogation

/-- Art. 26(2): a third derogation may still be requested under Art. 9(2) of Directive 98/83/EC
    for second derogations applicable on 12 January 2021. -/
def thirdDerogationRequestOpen (secondApplicableOn12Jan2021 : Bool) : Bool :=
  secondApplicableOn12Jan2021

end EuLaw.Environment.DrinkingWater
