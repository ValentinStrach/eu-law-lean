import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.InternalMarket.Accreditation

/-!
# Regulation (EU) 2019/1020: market surveillance and compliance of products

Regulation (EU) 2019/1020 of the European Parliament and of the Council of 20 June 2019 on
market surveillance and compliance of products and amending Directive 2004/42/EC and Regulations
(EC) No 765/2008 and (EU) No 305/2011, OJ L 169, 25.6.2019, p. 1,
ELI <http://data.europa.eu/eli/reg/2019/1020/oj>, CELEX 32019R1020.

Version used: the consolidated text 02019R1020-20260812, retrieved from CELLAR on 11 December
2026. It includes Regulation (EU) 2023/1542 (M1, batteries: Art. 4(5) and Annex I point 21),
Regulation (EU) 2024/1252 (M2, critical raw materials: Art. 4(5) and Annex I point 71),
Regulation (EU) 2025/40 (M3, packaging: Annex I points 74 and 75, deletion of Annex II point 8)
and the corrigendum C1 (OJ L 90589, 1.10.2024) to Regulation 2024/1252, which the consolidated
text marks at Art. 4(5). The replacement text of Art. 4(5) in Art. 43 of Regulation 2024/1252
(read in this run) omits Regulation 2023/1542; the consolidated text, as corrected by C1, lists
it, and that version is used here. The corrigendum itself was not read.

Amending acts recorded by CELLAR but not yet consolidated, read in this run:

* Regulation (EU) 2024/2847 (Cyber Resilience Act), Art. 66, adds Annex I point 72 (the Cyber
  Resilience Act itself); it applies from 11 December 2027 (Art. 71(2)).
* Regulation (EU) 2025/14 (non-road mobile machinery), Art. 51, also adds an Annex I "point 72"
  (Regulation 2025/14 itself); it applies from 29 January 2028 (Art. 56). Its Art. 52(3)
  disapplies Arts. 30(2) and 32 for that Regulation and reads "ADCO" as the Forum; that is not
  modelled.
* Regulation (EU) 2026/1738 (vehicle circularity and end-of-life vehicles), Art. 54, deletes
  Annex II points 10 and 11 (Directives 2000/53/EC and 2005/64/EC); it applies from
  1 September 2028 (Art. 59(2)).

Regulation (EU) 2023/988 (general product safety) does not amend this Regulation (it amends
Regulation 1025/2012 and Directive 2020/1828). It repeals Directive 2001/95/EC from 13 December
2024 and reads references to that Directive as references to itself (its Art. 50); its
Art. 26(1)(b) makes Member States notify measures under Art. 20 of this Regulation through the
Safety Gate Rapid Alert System (its Art. 25). So the RAPEX references in Arts. 2(3) and 20(4)
now lead to Regulation 2023/988. That is modelled only as the name of the alert system.

Pending proposals were not checked against their text; none is modelled.

## Modelled

* Scope (Art. 2) with the dated Annex I list of Union harmonisation legislation and the wider
  reach of the import controls (Art. 2(2)).
* Definitions used below (Art. 3): making available, placing on the market, fulfilment service
  provider, economic operator, risk and serious risk.
* The economic operator established in the Union (Art. 4): the four eligible operators, the
  tasks, the label, the dated list of Art. 4(5); the authorised representative's mandate
  (Art. 5); distance sales (Art. 6); cooperation of information society service providers
  (Art. 7(2)).
* Mutual recognition of findings (Art. 11(9)), national strategies (Art. 13), minimum powers
  and the online interface measures (Art. 14(4)), market surveillance measures (Art. 16),
  procedural rights with the 10 working-day hearing (Art. 18), products presenting a serious
  risk (Art. 19) and RAPEX notification (Art. 20).
* Mutual assistance: the 30-day time limit and the refusal grounds (Arts. 22 to 24).
* Controls on products entering the Union market (Art. 25), suspension (Art. 26), release after
  four working days (Art. 27), refusal and destruction (Art. 28).
* Penalties and Annex II (Art. 41), evaluation dates (Art. 42), the deletion of the market
  surveillance chapter of Regulation 765/2008 (Art. 39), entry into force and application
  (Art. 44).

Not modelled: subject matter (Art. 1), information to economic operators (Art. 8), joint
activities (Art. 9), designation of authorities and the single liaison office (Art. 10), the
activities of authorities other than Art. 11(9), peer reviews (Art. 12), recovery of costs
(Art. 15), transparency (Art. 17), Union testing facilities (Art. 21), the Union Product
Compliance Network, ADCOs and the Commission's tasks (Arts. 29 to 33), the information and
communication system (Art. 34), international cooperation and pre-export controls (Art. 35),
financing (Arts. 36 and 37), the amendments to Directive 2004/42/EC and Regulation 305/2011
(Arts. 38 and 40), the committee (Art. 43) and the correlation table (Annex III).

## Case law

CELLAR links one judgment to the Regulation: C-717/23 (15 May 2025), read in this run. Its
operative part interprets Art. 23(2) of Directive 2014/40/EU (tobacco products), not this
Regulation. In its reasoning (paras. 43 to 46) the Court relies on Art. 2 and Annex I point 55
(the Regulation applies to products within Directive 2014/40), on Art. 3(1) and (2) (placing on
the market is the first supply in the course of a commercial activity) and on Art. 16(3)(b).
Only that reading of Annex I point 55 and Art. 3(1) and (2) is relied on here.

## Checked figures and rules

* Art. 2(1): products subject to Annex I legislation, unless more specific provisions with the
  same objective; Art. 2(2): Arts. 25 to 28 apply to all products covered by Union law unless
  specific provisions on controls on products entering the Union market exist.
* Annex I: points 1 to 70 of the original text; point 21 (Directive 2006/66/EC) replaced by
  Regulation 2023/1542 from 18 February 2024 (Art. 91 and Art. 96(2) of that Regulation);
  point 71 (Regulation 2024/1252) from 23 May 2024 (twentieth day after publication on
  3 May 2024, its Art. 49); points 74 and 75 (Directive 2019/904, Regulation 2025/40) from
  12 August 2026 (Arts. 66 and 71 of Regulation 2025/40); the two points 72 above.
* Annex II: 19 points in the original text; point 8 (Directive 94/62/EC) deleted from
  12 August 2026; points 10 and 11 deleted from 1 September 2028.
* Art. 3(11): at least two of warehousing, packaging, addressing and dispatching, without
  ownership; postal, parcel delivery and freight transport services excluded.
* Art. 4(2): (a) manufacturer established in the Union; (b) importer where the manufacturer is
  not established in the Union; (c) authorised representative with a written mandate for the
  Art. 4(3) tasks; (d) fulfilment service provider established in the Union only where none of
  (a) to (c) is. Art. 4(5): 3 Regulations and 15 Directives in the original text, plus
  Regulation 2023/1542 (from 18 February 2024) and Regulation 2024/1252 (from 23 May 2024).
* Art. 6: an offer is targeted at end users in the Union if the operator directs its
  activities, by any means, to a Member State.
* Art. 14(4)(k): removal of content or a warning only where no other effective means is
  available to eliminate a serious risk; restriction of access by information society service
  providers only where that first request was not complied with.
* Art. 16(4): warnings, prior conditions and alerts ((e) to (g)) only where the risk arises
  only in certain conditions or for certain end users.
* Art. 18(3): opportunity to be heard within a period of not less than 10 working days,
  unless urgent; then a hearing and a review as soon as possible.
* Art. 19(2): the feasibility of higher safety and the availability of less risky products are
  not grounds for a serious risk.
* Art. 22(2): information within 30 days at the latest.
* Art. 25(6): statistics by 31 March, Commission report by 30 June each year.
* Art. 26(1): five grounds for suspension, including a false or misleading CE marking and the
  missing Art. 4(4) details. Art. 27: release when, within four working days of the suspension,
  the market surveillance authorities have not asked to maintain it, or when they approve.
* Art. 28(1), (2): two notices (dangerous product; product not in conformity); Art. 28(4):
  destruction at the declarant's cost.
* Art. 41(3): penalty provisions notified by 16 October 2021. Art. 42(1): evaluation by
  31 December 2026 and every five years; Art. 42(3): report on Art. 4 by 16 July 2023.
* Art. 13(1): first strategy by 16 July 2022, then at least every four years.
* Art. 44: entry into force on the twentieth day following publication (15 July 2019);
  application from 16 July 2021, Arts. 29 to 33 and 36 from 1 January 2021.

## Assumptions

* Art. 4(2) lists the operators that may be the responsible economic operator; they are
  modelled as a set of eligible operators, not a ranking, except for the conditions written
  into points (b) and (d).
* Art. 4(2)(d) "no other economic operator as mentioned in points (a), (b) and (c)": an
  authorised representative whose mandate does not cover the Art. 4(3) tasks does not count.
* Art. 26(1)(c): a CE marking is "false or misleading" when the harmonisation legislation does
  not provide for it, when it is affixed by someone other than the manufacturer or the
  authorised representative, or when a misleading marking accompanies it (reusing
  `Accreditation.CEAffixing`); size and proportion defects alone are not.
* Art. 26(1)(d) applies only to products under Art. 4(5) legislation, on dates when Art. 4
  applies.
* Art. 27(a): the four working days run from the day after the suspension (Regulation 1182/71
  Art. 3(1)); a request made on the fourth working day is in time; holidays are a parameter.
* Art. 18(3): the period runs from the day the operator is invited to be heard; the measure may
  be taken from the day after the tenth working day.
* Art. 19(1): withdrawal or recall where no other effective means is available; otherwise at
  least a prohibition of making available.
* Art. 22(2): the 30 days run from receipt of the request (Regulation 1182/71 Arts. 3(3) and
  3(4)).
* Annex I: the two "points 72" added by Regulations 2024/2847 and 2025/14 are both listed under
  that number. No act read here adds a point 73.
-/

namespace EuLaw.InternalMarket.MarketSurveillance

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Dates (Arts. 13, 25, 39, 41, 42, 44) -/

/-- Art. 44: publication in OJ L 169 of 25 June 2019. -/
def published : Date := ⟨2019, 6, 25⟩

/-- Art. 44, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 44, first paragraph: the Regulation entered into force on 15 July 2019. -/
theorem inForce_eq : inForce = ⟨2019, 7, 15⟩ := by decide

/-- Art. 44, second paragraph: general application from 16 July 2021. -/
def applicationDate : Date := ⟨2021, 7, 16⟩

/-- Art. 44, second paragraph: Arts. 29, 30, 31, 32, 33 and 36 apply from 1 January 2021. -/
def earlyApplicationDate : Date := ⟨2021, 1, 1⟩

/-- Art. 44, second paragraph: the articles that apply early (Network, ADCOs, Commission tasks,
    financing). -/
def earlyArticles : List Nat := [29, 30, 31, 32, 33, 36]

/-- Art. 44: the date from which Article `n` applies. -/
def appliesFrom (n : Nat) : Date :=
  if earlyArticles.contains n then earlyApplicationDate else applicationDate

/-- Art. 44: Article `n` applies on day `d`. -/
def articleApplies (n : Nat) (d : Date) : Bool := decide (appliesFrom n ≤ d)

/-- Art. 44: entry into force precedes the early application date. -/
theorem inForce_before_early : inForce < earlyApplicationDate := by decide

/-- Art. 44: the early date precedes the general date. -/
theorem early_before_general : earlyApplicationDate < applicationDate := by decide

/-- Art. 44: no article applies later than 16 July 2021. -/
theorem appliesFrom_le (n : Nat) : appliesFrom n ≤ applicationDate := by
  unfold appliesFrom
  split <;> decide

/-- Art. 44: Art. 4 did not apply on 15 July 2021, the Network (Art. 29) did. -/
theorem art4_late_art29_early :
    articleApplies 4 ⟨2021, 7, 15⟩ = false ∧ articleApplies 29 ⟨2021, 7, 15⟩ = true := by
  decide

/-- Art. 39(1)(4): the deletion of Chapter III (Arts. 15 to 29) of Regulation 765/2008 takes
    effect when this Regulation applies, the date recorded in `Accreditation`. -/
theorem accreditation_deletion_date :
    Accreditation.marketSurveillanceDeleted = applicationDate := rfl

/-- Art. 13(1): first national market surveillance strategy by 16 July 2022. -/
def firstStrategyDeadline : Date := ⟨2022, 7, 16⟩

/-- Art. 13(1): the next strategy is due at the latest four years after the last one. -/
def nextStrategyDue (last : Date) : Date := last.addMonths 48

/-- Art. 13(1): the next strategy is never due before the last one. -/
theorem nextStrategyDue_after {last : Date} (h : last.Valid) : last ≤ nextStrategyDue last :=
  Date.toDays_le_addMonths h 48

/-- Art. 25(6), first subparagraph: statistics for year `y` are due by 31 March of `y + 1`. -/
def statisticsDeadline (y : Nat) : Date := ⟨y + 1, 3, 31⟩

/-- Art. 25(6), second subparagraph: the Commission's report on year `y` is due by 30 June of
    `y + 1`. -/
def commissionReportDeadline (y : Nat) : Date := ⟨y + 1, 6, 30⟩

/-- Art. 25(6): for 2026 the statistics come before the Commission's report. -/
theorem statistics_before_report_2026 :
    statisticsDeadline 2026 < commissionReportDeadline 2026 := by decide

/-- Art. 41(3): penalty provisions notified to the Commission by 16 October 2021. -/
def penaltiesNotificationDeadline : Date := ⟨2021, 10, 16⟩

/-- Art. 42(1): the `k`-th evaluation (k = 0 first) is due by 31 December 2026 + 5k. -/
def evaluationDue (k : Nat) : Date := ⟨2026 + 5 * k, 12, 31⟩

/-- Art. 42(3): evaluation report on Art. 4 by 16 July 2023. -/
def art4ReportDeadline : Date := ⟨2023, 7, 16⟩

/-- Art. 42(4): evaluation of a pre-export control system within four years after its first
    approval under Art. 35(3). -/
def preExportEvaluationDue (firstApproval : Date) : Date := firstApproval.addMonths 48

/-- Art. 42(1): the second evaluation is due by 31 December 2031. -/
theorem second_evaluation : evaluationDue 1 = ⟨2031, 12, 31⟩ := rfl

/-! ## Union acts, Annex I, Annex II and Art. 4(5) -/

/-- Annex I, Annex II, Art. 4(5): a Union act, by type, year and number. -/
inductive ActRef where
  /-- A directive, for example `.dir 2014 40` for Directive 2014/40/EU. -/
  | dir (year num : Nat)
  /-- A regulation, for example `.reg 2009 1223` for Regulation (EC) No 1223/2009. -/
  | reg (year num : Nat)
  deriving DecidableEq, Repr

/-- Annex I point 21 as replaced by Art. 91 of Regulation 2023/1542, applicable from
    18 February 2024 (Art. 96(2) of that Regulation); also its addition to Art. 4(5). -/
def batteriesAmendment : Date := ⟨2024, 2, 18⟩

/-- Annex I point 71 and Art. 4(5) as amended by Art. 43 of Regulation 2024/1252, in force on
    the twentieth day after its publication on 3 May 2024 (Art. 49 of that Regulation). -/
def crmAmendment : Date := entryIntoForce ⟨2024, 5, 3⟩ none

/-- Annex I point 71: Regulation 2024/1252 amended this Regulation on 23 May 2024. -/
theorem crmAmendment_eq : crmAmendment = ⟨2024, 5, 23⟩ := by decide

/-- Annex I points 74 and 75 and the deletion of Annex II point 8 by Art. 66 of Regulation
    2025/40, applicable from 12 August 2026 (Art. 71 of that Regulation). -/
def ppwrAmendment : Date := ⟨2026, 8, 12⟩

/-- Annex I point 72 added by Art. 66 of Regulation 2024/2847, applicable from 11 December 2027
    (Art. 71(2) of that Regulation). -/
def craAmendment : Date := ⟨2027, 12, 11⟩

/-- Annex I point 72 added by Art. 51 of Regulation 2025/14, applicable from 29 January 2028
    (Art. 56 of that Regulation). -/
def nrmmAmendment : Date := ⟨2028, 1, 29⟩

/-- Annex II points 10 and 11 deleted by Art. 54 of Regulation 2026/1738, applicable from
    1 September 2028 (Art. 59(2) of that Regulation). -/
def elvAmendment : Date := ⟨2028, 9, 1⟩

/-- Annex I, points 1 to 70 of the original text (point 21: Directive 2006/66/EC). -/
def annexIOriginal : List (Nat × ActRef) :=
  [(1, .dir 1969 493), (2, .dir 1970 157), (3, .dir 1975 107), (4, .dir 1975 324),
   (5, .dir 1976 211), (6, .dir 1980 181), (7, .dir 1992 42), (8, .dir 1994 11),
   (9, .dir 1994 62), (10, .dir 1998 70), (11, .dir 1998 79), (12, .dir 2000 14),
   (13, .dir 2000 53), (14, .reg 2003 2003), (15, .reg 2004 648), (16, .reg 2004 850),
   (17, .dir 2004 42), (18, .dir 2005 64), (19, .dir 2006 42), (20, .dir 2006 40),
   (21, .dir 2006 66), (22, .reg 2006 1907), (23, .reg 2007 715), (24, .dir 2007 45),
   (25, .reg 2008 1272), (26, .reg 2009 78), (27, .reg 2009 79), (28, .dir 2009 34),
   (29, .dir 2009 48), (30, .reg 2009 595), (31, .reg 2009 661), (32, .dir 2009 125),
   (33, .reg 2009 1005), (34, .reg 2009 1222), (35, .reg 2009 1223), (36, .reg 2010 66),
   (37, .dir 2010 35), (38, .reg 2011 305), (39, .dir 2011 65), (40, .reg 2011 1007),
   (41, .reg 2012 528), (42, .dir 2012 19), (43, .reg 2013 167), (44, .reg 2013 168),
   (45, .dir 2013 29), (46, .dir 2013 53), (47, .dir 2014 28), (48, .dir 2014 29),
   (49, .dir 2014 30), (50, .dir 2014 31), (51, .dir 2014 32), (52, .dir 2014 33),
   (53, .dir 2014 34), (54, .dir 2014 35), (55, .dir 2014 40), (56, .dir 2014 53),
   (57, .dir 2014 68), (58, .dir 2014 90), (59, .reg 2014 517), (60, .reg 2014 540),
   (61, .reg 2016 424), (62, .reg 2016 425), (63, .reg 2016 426), (64, .reg 2016 1628),
   (65, .reg 2017 745), (66, .reg 2017 746), (67, .reg 2017 852), (68, .reg 2017 1369),
   (69, .reg 2018 858), (70, .reg 2018 1139)]

/-- Annex I with the amendments switched on or off: `bat` (point 21, Regulation 2023/1542),
    `crm` (point 71), `cra` and `nrmm` (the two points 72), `ppwr` (points 74 and 75). -/
def annexIWith (bat crm cra nrmm ppwr : Bool) : List (Nat × ActRef) :=
  annexIOriginal.map (fun e => if e.1 == 21 && bat then (21, .reg 2023 1542) else e)
    ++ (if crm then [(71, .reg 2024 1252)] else [])
    ++ (if cra then [(72, .reg 2024 2847)] else [])
    ++ (if nrmm then [(72, .reg 2025 14)] else [])
    ++ (if ppwr then [(74, .dir 2019 904), (75, .reg 2025 40)] else [])

/-- Annex I as it stands on day `d`. -/
def annexI (d : Date) : List (Nat × ActRef) :=
  annexIWith (decide (batteriesAmendment ≤ d)) (decide (crmAmendment ≤ d))
    (decide (craAmendment ≤ d)) (decide (nrmmAmendment ≤ d)) (decide (ppwrAmendment ≤ d))

/-- Annex I: the acts listed on day `d` ("Union harmonisation legislation", Art. 2(1)). -/
def annexIActs (d : Date) : List ActRef := (annexI d).map Prod.snd

/-- Annex II, the 19 points of the original text. -/
def annexIIOriginal : List (Nat × ActRef) :=
  [(1, .dir 1969 493), (2, .dir 1970 157), (3, .dir 1975 107), (4, .dir 1975 324),
   (5, .dir 1976 211), (6, .dir 1992 42), (7, .dir 1994 11), (8, .dir 1994 62),
   (9, .dir 2000 14), (10, .dir 2000 53), (11, .dir 2005 64), (12, .dir 2006 40),
   (13, .dir 2007 45), (14, .reg 2009 1222), (15, .dir 2010 35), (16, .reg 2011 305),
   (17, .reg 2011 1007), (18, .dir 2014 90), (19, .reg 2014 540)]

/-- Annex II with the deletions switched on or off: `ppwr` (point 8), `elv` (points 10, 11). -/
def annexIIWith (ppwr elv : Bool) : List (Nat × ActRef) :=
  annexIIOriginal.filter (fun e => !(ppwr && e.1 == 8) && !(elv && (e.1 == 10 || e.1 == 11)))

/-- Annex II as it stands on day `d`. -/
def annexII (d : Date) : List (Nat × ActRef) :=
  annexIIWith (decide (ppwrAmendment ≤ d)) (decide (elvAmendment ≤ d))

/-- Annex II: the acts listed on day `d` (legislation without penalty provisions, Art. 41(1)). -/
def annexIIActs (d : Date) : List ActRef := (annexII d).map Prod.snd

/-- Art. 4(5) with the amendments switched on or off: `bat` (Regulation 2023/1542), `crm`
    (Regulation 2024/1252). -/
def art4_5With (bat crm : Bool) : List ActRef :=
  [.reg 2011 305, .reg 2016 425, .reg 2016 426]
    ++ (if bat then [.reg 2023 1542] else [])
    ++ (if crm then [.reg 2024 1252] else [])
    ++ [.dir 2000 14, .dir 2006 42, .dir 2009 48, .dir 2009 125, .dir 2011 65, .dir 2013 29,
        .dir 2013 53, .dir 2014 29, .dir 2014 30, .dir 2014 31, .dir 2014 32, .dir 2014 34,
        .dir 2014 35, .dir 2014 53, .dir 2014 68]

/-- Art. 4(5): the legislation whose products need an economic operator in the Union, on
    day `d`. -/
def art4_5 (d : Date) : List ActRef :=
  art4_5With (decide (batteriesAmendment ≤ d)) (decide (crmAmendment ≤ d))

/-- Helper for Art. 4(5) and Annex I: inclusion for every combination of amendments. -/
theorem art4_5With_sub (bat crm cra nrmm ppwr : Bool) :
    (art4_5With bat crm).all (((annexIWith bat crm cra nrmm ppwr).map Prod.snd).contains ·)
      = true := by
  cases bat <;> cases crm <;> cases cra <;> cases nrmm <;> cases ppwr <;> decide

/-- Art. 4(5) and Annex I: on every day, every act listed in Art. 4(5) is Union harmonisation
    legislation of Annex I. -/
theorem art4_5_sub_annexI (d : Date) :
    (art4_5 d).all ((annexIActs d).contains ·) = true :=
  art4_5With_sub _ _ _ _ _

/-- Helper for Art. 41 and Annex II: inclusion for every combination of amendments. -/
theorem annexIIWith_sub (ppwr elv bat crm cra nrmm : Bool) :
    ((annexIIWith ppwr elv).map Prod.snd).all
      (((annexIWith bat crm cra nrmm ppwr).map Prod.snd).contains ·) = true := by
  cases ppwr <;> cases elv <;> cases bat <;> cases crm <;> cases cra <;> cases nrmm <;> decide

/-- Art. 41(1), Annexes I and II: on every day, the legislation without penalty provisions is
    part of Annex I. -/
theorem annexII_sub_annexI (d : Date) :
    (annexIIActs d).all ((annexIActs d).contains ·) = true :=
  annexIIWith_sub _ _ _ _ _ _

/-- Annex I in the version used (12 August 2026): 73 points, numbered 1 to 71, 74 and 75. -/
theorem annexI_version_length : (annexI ⟨2026, 8, 12⟩).length = 73 := by decide

/-- Annex I: from 29 January 2028 two entries carry the number 72 (Regulations 2024/2847 and
    2025/14). -/
theorem annexI_two_points_72 :
    ((annexI ⟨2028, 1, 29⟩).filter (fun e => e.1 == 72)).map Prod.snd
      = [.reg 2024 2847, .reg 2025 14] := by decide

/-- Annex I point 21: Directive 2006/66/EC until 17 February 2024, Regulation 2023/1542 from
    18 February 2024. -/
theorem annexI_point21 :
    (annexIActs ⟨2024, 2, 17⟩).contains (.dir 2006 66) = true ∧
      (annexIActs ⟨2024, 2, 18⟩).contains (.dir 2006 66) = false ∧
      (annexIActs ⟨2024, 2, 18⟩).contains (.reg 2023 1542) = true := by decide

/-- Annex I point 55 (C-717/23, para. 43): the tobacco products Directive 2014/40/EU is Union
    harmonisation legislation. -/
theorem tobacco_in_annexI (d : Date) : (annexIActs d).contains (.dir 2014 40) = true := by
  unfold annexIActs annexI annexIWith
  generalize decide (batteriesAmendment ≤ d) = a
  generalize decide (crmAmendment ≤ d) = b
  generalize decide (craAmendment ≤ d) = c
  generalize decide (nrmmAmendment ≤ d) = e
  generalize decide (ppwrAmendment ≤ d) = f
  cases a <;> cases b <;> cases c <;> cases e <;> cases f <;> decide

/-! ## Scope (Art. 2) -/

/-- Art. 2: the facts relevant to the scope of the Regulation for a product. -/
structure ScopeInput where
  /-- The Union acts the product is subject to. -/
  acts : List ActRef := []
  /-- Art. 2(1): the harmonisation legislation has specific provisions with the same objective
      regulating the aspect of market surveillance at issue more specifically. -/
  moreSpecificProvisions : Bool := false
  /-- Art. 2(2): the product is covered by Union law at all. -/
  coveredByUnionLaw : Bool := true
  /-- Art. 2(2): Union law has specific provisions on controls on products entering the Union
      market for this product. -/
  specificEntryControls : Bool := false
  deriving Repr

/-- Art. 2: which parts of the Regulation apply. -/
structure Applicability where
  /-- Art. 2(1): the Regulation in general. -/
  general : Bool
  /-- Art. 2(2): Arts. 25 to 28 (controls on products entering the Union market). -/
  entryControls : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the parts of the Regulation that apply on day `d`. -/
def scope (d : Date) (i : ScopeInput) : Applicability :=
  { general := i.acts.any ((annexIActs d).contains ·) && !i.moreSpecificProvisions
    entryControls := i.coveredByUnionLaw && !i.specificEntryControls }

/-- Art. 2(2): the import controls reach products outside Annex I, for example a consumer
    product covered only by Regulation 2023/988 (general product safety). -/
theorem entry_controls_wider :
    scope ⟨2026, 12, 11⟩ { acts := [.reg 2023 988] } = ⟨false, true⟩ := by decide

/-- Art. 2(1): more specific provisions displace the Regulation in general. -/
theorem lex_specialis (d : Date) (i : ScopeInput) (h : i.moreSpecificProvisions = true) :
    (scope d i).general = false := by
  simp [scope, h]

/-! ## Making available and placing on the market (Arts. 3(1), 3(2), 6) -/

/-- Arts. 3(1), 3(2) and 6: the facts of a supply of a product. -/
structure Supply where
  /-- Art. 3(1): in the course of a commercial activity. -/
  commercial : Bool := true
  /-- Art. 3(1): for distribution, consumption or use on the Union market. -/
  forUnionMarket : Bool := true
  /-- Art. 6: offered online or through other means of distance sales. -/
  distanceSale : Bool := false
  /-- Art. 6: the operator directs its activities, by any means, to a Member State. -/
  directedAtMemberState : Bool := false
  /-- Art. 3(1): free of charge (irrelevant). -/
  freeOfCharge : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 3(1) and 6: the supply is a making available on the market. A distance offer is
    deemed made available when targeted at end users in the Union. -/
def isMakingAvailable (s : Supply) : Bool :=
  s.commercial && (if s.distanceSale then s.directedAtMemberState else s.forUnionMarket)

/-- Art. 3(2) (C-717/23, para. 44): placing on the market is the first making available. -/
def isPlacing (s : Supply) (madeAvailableBefore : Bool) : Bool :=
  isMakingAvailable s && !madeAvailableBefore

/-- Art. 3(1): payment is irrelevant. -/
theorem payment_irrelevant (s : Supply) (b : Bool) :
    isMakingAvailable { s with freeOfCharge := b } = isMakingAvailable s := rfl

/-- Art. 6: an online offer directed at a Member State is a making available. -/
theorem distance_targeted (s : Supply) (h1 : s.commercial = true) (h2 : s.distanceSale = true)
    (h3 : s.directedAtMemberState = true) : isMakingAvailable s = true := by
  simp [isMakingAvailable, h1, h2, h3]

/-- Art. 3(2): a second supply of the same product is not a placing on the market. -/
theorem placing_once (s : Supply) : isPlacing s true = false := by
  simp [isPlacing]

/-! ## Economic operators (Arts. 3(11) to 3(13), 4, 5) -/

/-- Art. 3(11): the four logistics services. -/
inductive LogisticsService where
  /-- Warehousing. -/
  | warehousing
  /-- Packaging. -/
  | packaging
  /-- Addressing. -/
  | addressing
  /-- Dispatching. -/
  | dispatching
  deriving DecidableEq, Repr

/-- Art. 3(11): all four services. -/
def allServices : List LogisticsService := [.warehousing, .packaging, .addressing, .dispatching]

/-- Art. 3(11): the facts of a logistics provider. -/
structure Provider where
  /-- The services offered in the course of commercial activity. -/
  services : List LogisticsService := []
  /-- The provider owns the products. -/
  ownsProducts : Bool := false
  /-- A postal, parcel delivery or other postal or freight transport service. -/
  postalParcelOrFreight : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(11): the number of distinct services offered. -/
def serviceCount (p : Provider) : Nat := (allServices.filter (p.services.contains ·)).length

/-- Art. 3(11): a fulfilment service provider offers at least two of the four services,
    without owning the products, and is not a postal, parcel or freight carrier. -/
def isFulfilmentServiceProvider (p : Provider) : Bool :=
  decide (2 ≤ serviceCount p) && !p.ownsProducts && !p.postalParcelOrFreight

/-- Art. 3(11): a carrier is never a fulfilment service provider, whatever it offers. -/
theorem carrier_not_fsp (p : Provider) (h : p.postalParcelOrFreight = true) :
    isFulfilmentServiceProvider p = false := by
  simp [isFulfilmentServiceProvider, h]

/-- Art. 3(11): a provider owning the products is a seller, not a fulfilment service
    provider. -/
theorem owner_not_fsp (p : Provider) (h : p.ownsProducts = true) :
    isFulfilmentServiceProvider p = false := by
  simp [isFulfilmentServiceProvider, h]

/-- Arts. 3(8) to 3(13): roles in the supply chain. -/
inductive Role where
  /-- Art. 3(8). -/
  | manufacturer
  /-- Art. 3(9): established in the Union by definition. -/
  | importer
  /-- Art. 3(12): established in the Union, with a written mandate. -/
  | authorisedRepresentative
  /-- Art. 3(11). -/
  | fulfilmentServiceProvider
  /-- Art. 3(10). -/
  | distributor
  /-- Anyone else (for example a platform acting only as an information society service). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(13): every listed role is an economic operator. -/
def Role.isEconomicOperator : Role → Bool
  | .other => false
  | _ => true

/-- Helper for Art. 3(13): the corresponding role under Regulation 765/2008, which had no
    fulfilment service provider. -/
def Role.toAccreditation : Role → Accreditation.Role
  | .manufacturer => .manufacturer
  | .importer => .importer
  | .authorisedRepresentative => .authorisedRepresentative
  | .distributor => .distributor
  | .fulfilmentServiceProvider | .other => .other

/-- Art. 3(13): the fulfilment service provider is a new economic operator compared with
    Art. 2(7) of Regulation 765/2008. -/
theorem fsp_new_economic_operator :
    Role.isEconomicOperator .fulfilmentServiceProvider = true ∧
      (Role.toAccreditation .fulfilmentServiceProvider).isEconomicOperator = false := by
  decide

/-- Art. 4(3): the tasks of the economic operator in the Union. -/
inductive Task where
  /-- Art. 4(3)(a): verify the declaration of conformity (or performance) and technical
      documentation, keep the declaration, ensure the documentation can be made available. -/
  | verifyDocumentation
  /-- Art. 4(3)(b): provide information on reasoned request. -/
  | provideInformation
  /-- Art. 4(3)(c): inform the authorities of a risk. -/
  | informOfRisk
  /-- Art. 4(3)(d): cooperate, including on corrective action. -/
  | cooperate
  deriving DecidableEq, Repr

/-- Art. 4(3): the tasks; point (a) only where the legislation provides for a declaration of
    conformity or performance and technical documentation. -/
def tasks (docRequired : Bool) : List Task :=
  (if docRequired then [.verifyDocumentation] else []) ++
    [.provideInformation, .informOfRisk, .cooperate]

/-- Arts. 4(2)(c) and 5(1): a mandate covers all the Art. 4(3) tasks. -/
def mandateCovers (mandate : List Task) (docRequired : Bool) : Bool :=
  (tasks docRequired).all (mandate.contains ·)

/-- Art. 4(2): the operators present for a product. -/
structure SupplyChain where
  /-- Art. 4(2)(a): the manufacturer is established in the Union. -/
  manufacturerInUnion : Bool := false
  /-- Art. 4(2)(b): there is an importer (established in the Union, Art. 3(9)). -/
  importer : Bool := false
  /-- Art. 4(2)(c): the written mandate of an authorised representative, if any. -/
  arMandate : Option (List Task) := none
  /-- Art. 4(2)(d): a fulfilment service provider established in the Union handles it. -/
  fulfilmentInUnion : Bool := false
  /-- Art. 4(3)(a): the legislation requires a declaration and technical documentation. -/
  docRequired : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 4(2)(c) and 5(1): there is an authorised representative mandated for the Art. 4(3)
    tasks. -/
def arQualifies (c : SupplyChain) : Bool :=
  match c.arMandate with
  | some m => mandateCovers m c.docRequired
  | none => false

/-- Art. 4(2): the role can be the economic operator referred to in Art. 4(1). -/
def eligible (c : SupplyChain) : Role → Bool
  | .manufacturer => c.manufacturerInUnion
  | .importer => c.importer && !c.manufacturerInUnion
  | .authorisedRepresentative => arQualifies c
  | .fulfilmentServiceProvider =>
      c.fulfilmentInUnion && !c.manufacturerInUnion && !c.importer && !arQualifies c
  | .distributor | .other => false

/-- Art. 4(2): all roles. -/
def allRoles : List Role :=
  [.manufacturer, .importer, .authorisedRepresentative, .fulfilmentServiceProvider,
   .distributor, .other]

/-- Art. 4(1): there is an economic operator established in the Union for the product. -/
def hasResponsibleOperator (c : SupplyChain) : Bool := allRoles.any (eligible c)

/-- Arts. 4(5) and 44: Art. 4 applies to a product subject to `acts` on day `d`. -/
def art4Applies (d : Date) (acts : List ActRef) : Bool :=
  articleApplies 4 d && acts.any ((art4_5 d).contains ·)

/-- Art. 4(1): the product may be placed on the market as far as Art. 4 is concerned. -/
def mayBePlaced (d : Date) (acts : List ActRef) (c : SupplyChain) : Bool :=
  !art4Applies d acts || hasResponsibleOperator c

/-- Art. 4(2)(d): the fulfilment service provider is only the last resort. -/
theorem fsp_last_resort (c : SupplyChain)
    (h : eligible c .fulfilmentServiceProvider = true) :
    eligible c .manufacturer = false ∧ eligible c .importer = false ∧
      eligible c .authorisedRepresentative = false := by
  simp only [eligible] at h ⊢
  simp_all

/-- Art. 4(2)(b): an importer is not the Art. 4 operator when the manufacturer is in the
    Union. -/
theorem importer_only_for_third_country (c : SupplyChain) (h : c.manufacturerInUnion = true) :
    eligible c .importer = false := by
  simp [eligible, h]

/-- Art. 4(2)(a): a manufacturer established in the Union suffices. -/
theorem manufacturer_suffices (d : Date) (acts : List ActRef) (c : SupplyChain)
    (h : c.manufacturerInUnion = true) : mayBePlaced d acts c = true := by
  simp [mayBePlaced, hasResponsibleOperator, allRoles, eligible, h]

/-- Art. 4(1): a product outside Art. 4(5) is never blocked by Art. 4. -/
theorem outside_art4_5 (d : Date) (acts : List ActRef) (c : SupplyChain)
    (h : acts.any ((art4_5 d).contains ·) = false) : mayBePlaced d acts c = true := by
  simp only [mayBePlaced, art4Applies, h, Bool.and_false, Bool.not_false, Bool.true_or]

/-- Art. 4(1) counterexample: a toy sold by post by a third-country manufacturer with no
    importer, representative or fulfilment service provider in the Union may not be placed. -/
theorem direct_toy_blocked : mayBePlaced ⟨2026, 12, 11⟩ [.dir 2009 48] {} = false := by decide

/-- Art. 4(5): cosmetics (Regulation 1223/2009, its own responsible person rules) are not
    covered by Art. 4. -/
theorem cosmetics_not_art4 : mayBePlaced ⟨2026, 12, 11⟩ [.reg 2009 1223] {} = true := by decide

/-- Arts. 4(2)(c) and 5(1): a mandate without the information task does not qualify. -/
theorem partial_mandate :
    arQualifies { arMandate := some [.verifyDocumentation, .informOfRisk, .cooperate] }
      = false := by decide

/-- Art. 4(4): where the details of the Art. 4 operator are shown. -/
inductive LabelCarrier where
  /-- On the product. -/
  | product
  /-- On its packaging. -/
  | packaging
  /-- On the parcel. -/
  | parcel
  /-- In an accompanying document. -/
  | accompanyingDocument
  deriving DecidableEq, Repr

/-- Art. 4(4): the details of the Art. 4 operator. -/
structure OperatorLabel where
  /-- Name, registered trade name or registered trade mark. -/
  name : Bool := true
  /-- Contact details including the postal address. -/
  postalAddress : Bool := true
  /-- Where they are shown, if anywhere. -/
  carrier : Option LabelCarrier := some .packaging
  deriving DecidableEq, Repr

/-- Art. 4(4): the label is compliant. -/
def OperatorLabel.compliant (l : OperatorLabel) : Bool :=
  l.name && l.postalAddress && l.carrier.isSome

/-! ## Cooperation and online interfaces (Arts. 7, 14) -/

/-- Art. 7(2): an information society service provider must cooperate when the authority
    requests it, in a specific case, about a product offered online through its services. -/
def isspMustCooperate (requested specificCase offeredThroughService : Bool) : Bool :=
  requested && specificCase && offeredThroughService

/-- Art. 7(2): no general monitoring duty; without a request there is no duty. -/
theorem issp_no_request (s o : Bool) : isspMustCooperate false s o = false := rfl

/-- Art. 14(4)(a) to (k): the minimum powers of market surveillance authorities. -/
inductive Power where
  /-- (a) documents, data, embedded software. -/
  | documents
  /-- (b) supply chain information. -/
  | supplyChain
  /-- (c) website ownership. -/
  | websiteOwnership
  /-- (d) unannounced inspections. -/
  | unannouncedInspections
  /-- (e) entry to premises. -/
  | entry
  /-- (f) own-initiative investigations. -/
  | ownInitiative
  /-- (g) require corrective action. -/
  | requireAction
  /-- (h) prohibit, restrict, withdraw or recall. -/
  | restrictOrWithdraw
  /-- (i) penalties under Art. 41. -/
  | penalties
  /-- (j) samples, including under a cover identity, and reverse engineering. -/
  | coverIdentitySamples
  /-- (k) online interface measures. -/
  | onlineInterface
  deriving DecidableEq, Repr

/-- Art. 14(4): the list of minimum powers. -/
def minimumPowers : List Power :=
  [.documents, .supplyChain, .websiteOwnership, .unannouncedInspections, .entry, .ownInitiative,
   .requireAction, .restrictOrWithdraw, .penalties, .coverIdentitySamples, .onlineInterface]

/-- Art. 14(1) and (4): national law confers at least the minimum powers. -/
def powersSufficient (conferred : List Power) : Bool := minimumPowers.all (conferred.contains ·)

/-- Art. 14(4)(k): the facts of an online case. -/
structure OnlineCase where
  /-- The product presents a serious risk. -/
  seriousRisk : Bool
  /-- Other effective means are available to eliminate it. -/
  otherEffectiveMeans : Bool
  /-- A request under point (i) was made. -/
  contentRequestMade : Bool
  /-- That request was complied with. -/
  contentRequestComplied : Bool
  deriving DecidableEq, Repr

/-- Art. 14(4)(k): the online interface measure available. -/
inductive OnlineMeasure where
  /-- None under point (k). -/
  | none
  /-- Point (i): removal of content or an explicit warning. -/
  | removeContentOrWarn
  /-- Point (ii): restriction of access by information society service providers. -/
  | restrictAccess
  deriving DecidableEq, Repr

/-- Art. 14(4)(k): the measure the authority may require. -/
def onlineMeasure (c : OnlineCase) : OnlineMeasure :=
  if !c.seriousRisk || c.otherEffectiveMeans then .none
  else if c.contentRequestMade && !c.contentRequestComplied then .restrictAccess
  else .removeContentOrWarn

/-- Art. 14(4)(k)(ii): access is restricted only for a serious risk, with no other means, and
    after an unmet request under point (i). -/
theorem restrict_requires (c : OnlineCase) (h : onlineMeasure c = .restrictAccess) :
    c.seriousRisk = true ∧ c.otherEffectiveMeans = false ∧ c.contentRequestMade = true ∧
      c.contentRequestComplied = false := by
  revert h
  cases c with
  | mk s o m k => cases s <;> cases o <;> cases m <;> cases k <;> decide

/-! ## Risk (Arts. 3(18) to 3(20), 19, 20) -/

/-- Arts. 3(19), 3(20) and 19(2): a risk assessment. -/
structure RiskAssessment where
  /-- Art. 3(19): the potential adverse effect goes beyond what is reasonable and acceptable. -/
  beyondAcceptable : Bool := false
  /-- Art. 3(20): probability and severity require rapid intervention. -/
  requiresRapidIntervention : Bool := false
  /-- Art. 19(2): higher safety levels are feasible (irrelevant). -/
  higherSafetyFeasible : Bool := false
  /-- Art. 19(2): less risky products are available (irrelevant). -/
  lessRiskyAlternatives : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 3(19) and 3(20): the level of risk. -/
inductive RiskLevel where
  /-- No risk in the sense of Art. 3(19). -/
  | noRisk
  /-- Art. 3(19). -/
  | risk
  /-- Art. 3(20). -/
  | serious
  deriving DecidableEq, Repr

/-- Arts. 3(19), 3(20) and 19(2): the classification; a serious risk is a risk requiring rapid
    intervention. -/
def classify (r : RiskAssessment) : RiskLevel :=
  if !r.beyondAcceptable then .noRisk
  else if r.requiresRapidIntervention then .serious
  else .risk

/-- Art. 19(2): feasibility of higher safety and less risky alternatives do not change the
    classification. -/
theorem classify_ignores_alternatives (r : RiskAssessment) (a b : Bool) :
    classify { r with higherSafetyFeasible := a, lessRiskyAlternatives := b } = classify r :=
  rfl

/-- Art. 3(20): a product presenting a serious risk presents a risk. -/
theorem serious_is_risk (r : RiskAssessment) (h : classify r = .serious) :
    r.beyondAcceptable = true := by
  revert h
  unfold classify
  cases r.beyondAcceptable <;> cases r.requiresRapidIntervention <;> decide

/-- Art. 19(1): measures against a serious risk. -/
inductive SeriousRiskMeasure where
  /-- Withdrawal or recall. -/
  | withdrawOrRecall
  /-- Prohibition of making available. -/
  | prohibitMakingAvailable
  deriving DecidableEq, Repr

/-- Art. 19(1): the measures the authority must ensure; withdrawal or recall where no other
    effective means is available. -/
def seriousRiskMeasures (otherEffectiveMeans : Bool) : List SeriousRiskMeasure :=
  if otherEffectiveMeans then [.prohibitMakingAvailable]
  else [.withdrawOrRecall, .prohibitMakingAvailable]

/-- Art. 20(1): immediate RAPEX notification of an Art. 19 measure whose reasons or effects go
    beyond the Member State. -/
def mustNotifyMeasure (art19Measure beyondTerritory : Bool) : Bool :=
  art19Measure && beyondTerritory

/-- Art. 20(2): immediate notification of voluntary measures for a serious-risk product made
    available, when communicated by the operator. -/
def mustNotifyVoluntary (seriousRiskMadeAvailable communicated : Bool) : Bool :=
  seriousRiskMadeAvailable && communicated

/-- Art. 20(4): the alert system used. -/
inductive AlertSystem where
  /-- RAPEX under Art. 12 of Directive 2001/95/EC. -/
  | rapex
  /-- The Safety Gate Rapid Alert System of Regulation 2023/988 (its Arts. 25, 26(1)(b), 50). -/
  | safetyGate
  deriving DecidableEq, Repr

/-- Art. 20(4) read with Art. 50 of Regulation 2023/988: Safety Gate from 13 December 2024. -/
def gpsrApplication : Date := ⟨2024, 12, 13⟩

/-- Art. 20(4): the alert system on day `d`. -/
def alertSystem (d : Date) : AlertSystem :=
  if gpsrApplication ≤ d then .safetyGate else .rapex

/-! ## Market surveillance measures (Arts. 11(9), 16, 18) -/

/-- Art. 16(1): the findings that trigger measures. -/
structure Finding where
  /-- Art. 16(1)(a): liable to compromise health or safety of users. -/
  compromisesHealthOrSafety : Bool := false
  /-- Art. 16(1)(b): does not conform to the applicable legislation. -/
  nonConformity : Bool := false
  deriving DecidableEq, Repr

/-- Art. 16(1), (2): appropriate measures and a corrective action request are required. -/
def measuresRequired (f : Finding) : Bool := f.compromisesHealthOrSafety || f.nonConformity

/-- Art. 16(3)(a) to (g): corrective actions. -/
inductive CorrectiveAction where
  /-- (a) bring into compliance, including formal non-compliance. -/
  | bringIntoCompliance
  /-- (b) prevent making available. -/
  | preventMakingAvailable
  /-- (c) withdraw or recall and alert the public. -/
  | withdrawOrRecall
  /-- (d) destroy or render inoperable. -/
  | destroy
  /-- (e) affix warnings. -/
  | warnings
  /-- (f) prior conditions for making available. -/
  | priorConditions
  /-- (g) alert end users at risk. -/
  | alertEndUsers
  deriving DecidableEq, Repr

/-- Art. 16(4): actions (e), (f) and (g) are only for limited risks. -/
def CorrectiveAction.limitedRiskOnly : CorrectiveAction → Bool
  | .warnings | .priorConditions | .alertEndUsers => true
  | _ => false

/-- Art. 16(4): the authority may require the action. -/
def mayRequire (riskOnlyInConditionsOrForSomeUsers : Bool) (a : CorrectiveAction) : Bool :=
  !a.limitedRiskOnly || riskOnlyInConditionsOrForSomeUsers

/-- Art. 16(4): a warning alone cannot be required for a general risk. -/
theorem no_warning_for_general_risk : mayRequire false .warnings = false := rfl

/-- Art. 16(3)(b), (c), (d) and (a) are always available. -/
theorem strong_actions_always (r : Bool) :
    mayRequire r .withdrawOrRecall = true ∧ mayRequire r .destroy = true := by
  cases r <;> decide

/-- Art. 16(5): the authority must itself ensure withdrawal, recall, prohibition or
    restriction, and inform the public, the Commission and the other Member States. -/
def authorityMustAct (f : Finding) (operatorFailed persists : Bool) : Bool :=
  measuresRequired f && (operatorFailed || persists)

/-- Art. 16(5): nothing to do without a finding under Art. 16(1). -/
theorem no_finding_no_measure (a b : Bool) : authorityMustAct {} a b = false := rfl

/-- Art. 11(9): a product found non-compliant in one Member State is presumed non-compliant in
    another unless that authority concluded the contrary after its own investigation. -/
def presumedNonCompliant (decidedElsewhere ownContraryConclusion : Bool) : Bool :=
  decidedElsewhere && !ownContraryConclusion

/-- Art. 16(7): the other Member States must take the necessary measures where the measure is
    justified under the safeguard procedure or nobody concluded the contrary (Art. 11(9)). -/
def otherStatesMustAct (justifiedUnderSafeguard noContraryConclusion : Bool) : Bool :=
  justifiedUnderSafeguard || noContraryConclusion

/-- Helper for Arts. 18(3) and 27: the `k`-th working day after `start`, reusing
    `AccessToDocuments.addWorkingDays`. -/
def workingDaysAfter (hol : List Date) (start : Date) (k : Nat) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol start.toDays k

/-- Art. 18(3): the last day of the 10 working-day hearing period from the invitation. -/
def hearingPeriodEnd (hol : List Date) (invited : Date) : Nat := workingDaysAfter hol invited 10

/-- Art. 18: the procedure followed for a measure, decision or order. -/
structure Procedure where
  /-- Art. 18(3): the day the operator was invited to be heard, if it was. -/
  invited : Option Date := none
  /-- The day number on which the measure is taken. -/
  takenOn : Nat
  /-- Art. 18(3): urgency based on health, safety or other public interests. -/
  urgent : Bool := false
  /-- Art. 18(1): the exact grounds are stated. -/
  groundsStated : Bool := true
  /-- Art. 18(2): communicated without delay with the remedies and time limits. -/
  remediesInformed : Bool := true
  deriving DecidableEq, Repr

/-- Art. 18(3): the right to be heard is respected before the measure. -/
def hearingRespected (hol : List Date) (p : Procedure) : Bool :=
  match p.invited with
  | some i => decide (hearingPeriodEnd hol i < p.takenOn)
  | none => p.urgent

/-- Art. 18(1) to (3): the measure respects the procedural rights. -/
def procedureLawful (hol : List Date) (p : Procedure) : Bool :=
  p.groundsStated && p.remediesInformed && hearingRespected hol p

/-- Art. 18(3), second subparagraph: hearing afterwards and prompt review. -/
def reviewAfterwards (p : Procedure) : Bool := p.invited.isNone

/-- Art. 18(3): the hearing period lasts at least 10 calendar days. -/
theorem hearing_at_least_10_days (hol : List Date) (i : Date) :
    i.toDays + 10 ≤ hearingPeriodEnd hol i :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol i.toDays 10

/-- Art. 18(3): without urgency, a measure taken without inviting the operator is unlawful. -/
theorem no_hearing_unlawful (hol : List Date) (p : Procedure) (h1 : p.invited = none)
    (h2 : p.urgent = false) : procedureLawful hol p = false := by
  simp [procedureLawful, hearingRespected, h1, h2]

/-! ## Mutual assistance (Arts. 22 to 24) -/

/-- Art. 22(2): last day for the requested authority to supply information, 30 days from
    receipt, extended to a working day (Regulation 1182/71 Art. 3(4)). -/
def infoDeadline (hol : List Date) (received : Date) : Nat := periodEnd hol received (.days 30)

/-- Art. 22(2): the deadline is never earlier than 30 days after receipt. -/
theorem infoDeadline_ge (hol : List Date) (r : Date) : r.toDays + 30 ≤ infoDeadline hol r :=
  days_le_periodEnd hol r 30

/-- Art. 22(5): grounds to refuse a request for information. -/
def mayRefuseInformation (notSubstantiated substantiallyImpairs : Bool) : Bool :=
  notSubstantiated || substantiallyImpairs

/-- Art. 23(3), second subparagraph: grounds to refuse a request for enforcement measures. -/
def mayRefuseEnforcement (insufficientInfo contraryToLegislation substantiallyImpairs : Bool) :
    Bool :=
  insufficientInfo || contraryToLegislation || substantiallyImpairs

/-- Art. 24(5), (6): the language of a request: the agreed one, else the applicant's. -/
def requestLanguage {α : Type} (agreed : Option α) (applicantLanguage : α) : α :=
  agreed.getD applicantLanguage

/-- Art. 24(5), (6): the language of a reply: the agreed one, else the requested authority's. -/
def replyLanguage {α : Type} (agreed : Option α) (requestedLanguage : α) : α :=
  agreed.getD requestedLanguage

/-! ## Products entering the Union market (Arts. 25 to 28) -/

/-- Art. 26(1)(c) with Art. 30 of Regulation 765/2008: a CE marking affixed in a false or
    misleading manner. -/
def ceFalseOrMisleading (a : Accreditation.CEAffixing) : Bool :=
  !a.legislationProvidesCE || !a.affixedBy.mayAffixCE || a.misleadingMarking

/-- Art. 26(1)(c): a CE marking lawful under Regulation 765/2008 is never a ground. -/
theorem lawful_ce_not_ground (a : Accreditation.CEAffixing) (h : a.lawful = true) :
    ceFalseOrMisleading a = false := by
  unfold Accreditation.CEAffixing.lawful at h
  unfold ceFalseOrMisleading
  revert h
  cases a.affixedBy.mayAffixCE <;> cases a.legislationProvidesCE <;>
    cases a.misleadingMarking <;> simp

/-- Art. 26(1): what the control under Art. 25(3) establishes. -/
structure ImportControl where
  /-- Art. 26(1)(a): documentation missing, or reasonable doubt about it. -/
  documentationProblem : Bool := false
  /-- Art. 26(1)(b): not marked or labelled as required. -/
  notMarkedOrLabelled : Bool := false
  /-- Art. 26(1)(c): the CE marking on the product, if any. -/
  ceMarking : Option Accreditation.CEAffixing := none
  /-- Art. 26(1)(c): another required marking affixed in a false or misleading manner. -/
  otherMarkingFalse : Bool := false
  /-- Arts. 4(4) and 26(1)(d): the details of the Art. 4 operator. -/
  operatorLabel : OperatorLabel := {}
  /-- Art. 26(1)(e): any other cause to believe in non-compliance or a serious risk. -/
  otherCause : Bool := false
  deriving Repr

/-- Art. 26(1)(a) to (e): the grounds for suspension. -/
inductive SuspensionGround where
  /-- (a) documentation. -/
  | documentation
  /-- (b) marking or labelling. -/
  | marking
  /-- (c) false or misleading CE or other marking. -/
  | falseMarking
  /-- (d) no identifiable Art. 4 operator. -/
  | noOperatorDetails
  /-- (e) other cause. -/
  | otherCause
  deriving DecidableEq, Repr

/-- Art. 26(1): the grounds established for a product subject to `acts`, on day `d`. -/
def suspensionGrounds (d : Date) (acts : List ActRef) (c : ImportControl) :
    List SuspensionGround :=
  (if c.documentationProblem then [.documentation] else []) ++
  (if c.notMarkedOrLabelled then [.marking] else []) ++
  (if c.otherMarkingFalse || (c.ceMarking.map ceFalseOrMisleading).getD false
    then [.falseMarking] else []) ++
  (if art4Applies d acts && !c.operatorLabel.compliant then [.noOperatorDetails] else []) ++
  (if c.otherCause then [.otherCause] else [])

/-- Art. 26(1): the release must be suspended. -/
def mustSuspend (d : Date) (acts : List ActRef) (c : ImportControl) : Bool :=
  !(suspensionGrounds d acts c).isEmpty

/-- Arts. 4(4) and 26(1)(d): missing operator details on an Art. 4(5) product lead to
    suspension. -/
theorem missing_label_suspends (d : Date) (acts : List ActRef) (c : ImportControl)
    (h1 : art4Applies d acts = true) (h2 : c.operatorLabel.compliant = false) :
    mustSuspend d acts c = true := by
  simp [mustSuspend, suspensionGrounds, h1, h2]

/-- Art. 26(1): a clean control establishes no ground. -/
theorem clean_no_suspension (d : Date) (acts : List ActRef) :
    mustSuspend d acts {} = false := by
  simp [mustSuspend, suspensionGrounds, OperatorLabel.compliant]

/-- Art. 26(3): the market surveillance authority must request suspension. -/
def mustRequestSuspension (reasonableGrounds : Bool) : Bool := reasonableGrounds

/-- Arts. 26 and 27: a suspension and what followed. -/
structure Suspension where
  /-- The day of the suspension. -/
  suspendedOn : Date
  /-- Art. 27(a): the day number of a request to maintain the suspension, if any. -/
  maintainRequest : Option Nat := none
  /-- Art. 27(b): the day number of the authority's approval for release, if any. -/
  approval : Option Nat := none
  /-- Art. 27: all other requirements and formalities for release are fulfilled. -/
  formalitiesFulfilled : Bool := true
  /-- Art. 28(1), (2): the authority required refusal of release. -/
  refused : Bool := false
  deriving DecidableEq, Repr

/-- Art. 27(a): the fourth working day after the suspension. -/
def maintainDeadline (hol : List Date) (s : Suspension) : Nat :=
  workingDaysAfter hol s.suspendedOn 4

/-- Art. 27(a): a request to maintain was made within four working days. -/
def timelyMaintainRequest (hol : List Date) (s : Suspension) : Bool :=
  match s.maintainRequest with
  | some r => decide (r ≤ maintainDeadline hol s)
  | none => false

/-- Art. 27: the product must be released for free circulation on day `today`. Release is not
    proof of conformity (Art. 27, last sentence). -/
def mustRelease (hol : List Date) (s : Suspension) (today : Nat) : Bool :=
  s.formalitiesFulfilled && !s.refused &&
    ((match s.approval with
      | some a => decide (a ≤ today)
      | none => false) ||
     (decide (maintainDeadline hol s < today) && !timelyMaintainRequest hol s))

/-- Art. 27(a): the four working days take at least four calendar days. -/
theorem maintainDeadline_ge (hol : List Date) (s : Suspension) :
    s.suspendedOn.toDays + 4 ≤ maintainDeadline hol s :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol s.suspendedOn.toDays 4

/-- Art. 27(a): silence for four working days releases the product. -/
theorem silence_releases (hol : List Date) (s : Suspension) (today : Nat)
    (h1 : s.formalitiesFulfilled = true) (h2 : s.refused = false)
    (h3 : s.maintainRequest = none) (h4 : maintainDeadline hol s < today) :
    mustRelease hol s today = true := by
  simp [mustRelease, timelyMaintainRequest, h1, h2, h3, h4]

/-- Art. 27: without approval, no release within the four working days. -/
theorem no_early_release (hol : List Date) (s : Suspension) (today : Nat)
    (h1 : s.approval = none) (h2 : today ≤ maintainDeadline hol s) :
    mustRelease hol s today = false := by
  have h3 : ¬ maintainDeadline hol s < today := Nat.not_lt.mpr h2
  simp [mustRelease, h1, h3]

/-- Art. 28: a refused product is never released. -/
theorem refused_not_released (hol : List Date) (s : Suspension) (today : Nat)
    (h : s.refused = true) : mustRelease hol s today = false := by
  simp [mustRelease, h]

/-- Art. 28(1), (2): the two notices entered in the customs data-processing system. -/
inductive Notice where
  /-- Art. 28(1): dangerous product, release not authorised, Regulation (EU) 2019/1020. -/
  | dangerousProduct
  /-- Art. 28(2): product not in conformity, release not authorised, Regulation (EU)
      2019/1020. -/
  | notInConformity
  deriving DecidableEq, Repr

/-- Art. 28(1), (2): the notice required, if release is refused. -/
def refusalNotice (level : RiskLevel) (nonCompliant : Bool) : Option Notice :=
  if level = .serious then some .dangerousProduct
  else if nonCompliant then some .notInConformity
  else none

/-- Art. 28(1): a serious risk always gives the dangerous-product notice. -/
theorem serious_dangerous (b : Bool) : refusalNotice .serious b = some .dangerousProduct := rfl

/-- Art. 28: no refusal for a compliant product without serious risk. -/
theorem refusal_none_iff (r : RiskLevel) (b : Bool) :
    refusalNotice r b = none ↔ r ≠ .serious ∧ b = false := by
  cases r <;> cases b <;> decide

/-- Art. 28(3): the notice also goes on documents for another customs procedure unless the
    market surveillance authorities object. -/
def noticeOnOtherProcedure (n : Option Notice) (authorityObjects : Bool) : Bool :=
  n.isSome && !authorityObjects

/-- Art. 28(4): who bears the cost of destruction. -/
inductive CostBearer where
  /-- The person declaring the product for free circulation. -/
  | declarant
  /-- The authority. -/
  | authority
  deriving DecidableEq, Repr

/-- Art. 28(4): destruction or rendering inoperable is allowed for a risk to the health and
    safety of end users, where necessary and proportionate. -/
def destructionAllowed (riskToEndUsers necessaryAndProportionate : Bool) : Bool :=
  riskToEndUsers && necessaryAndProportionate

/-- Art. 28(4): the declarant bears the cost of destruction. -/
def destructionCostBearer : CostBearer := .declarant

/-! ## Penalties (Art. 41) -/

/-- Art. 41(1): Member States must lay down penalties under this Regulation for infringements
    of the act on day `d` (acts in Annex II, which have no penalty provisions). -/
def penaltiesUnderThisRegulation (d : Date) (a : ActRef) : Bool := (annexIIActs d).contains a

/-- Art. 41(1) and Annex II: Directive 2000/53/EC (end-of-life vehicles) relies on Art. 41 until
    31 August 2028, not from 1 September 2028. -/
theorem elv_penalties :
    penaltiesUnderThisRegulation ⟨2028, 8, 31⟩ (.dir 2000 53) = true ∧
      penaltiesUnderThisRegulation ⟨2028, 9, 1⟩ (.dir 2000 53) = false := by decide

end EuLaw.InternalMarket.MarketSurveillance
