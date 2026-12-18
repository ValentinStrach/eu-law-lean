import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 266/2006: accompanying measures for Sugar Protocol countries

Source: Regulation (EC) No 266/2006 of the European Parliament and of the Council of
15 February 2006 establishing accompanying measures for Sugar Protocol countries affected by
the reform of the EU sugar regime, OJ L 50, 21.2.2006, p. 1,
<https://eur-lex.europa.eu/eli/reg/2006/266/oj>, text of CELEX 32006R0266 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32006R0266>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: a scheme of financial and technical assistance, implemented for 2006 (subject to
  Art. 11(3)).
* Art. 2: Sugar Protocol countries are the ACP countries listed in the Annex; sugar is raw
  cane or white cane sugar.
* Art. 3(2): requests presented by 29 April 2006; Art. 3(4): without a multiannual strategy,
  assistance in 2006 aims at developing one.
* Art. 4(1): three objectives of the multiannual adaptation strategy.
* Art. 5: the strategy adopted by the Commission after consultation, and complementary
  assistance.
* Art. 6: implementation according to the Financial Regulation (recorded).
* Art. 7(2): the committee opinion period is 30 days.
* Art. 8: the overall amount for 2006 is EUR 40 000 000.
* Art. 9(3): EUR 300 000 for developing a strategy; Art. 9(4): an indicative 3 % of the overall
  amount for administration and supervision.
* Art. 10: protection of the financial interests (recorded).
* Art. 11: entry into force on the seventh day following publication; application until
  31 December 2006, with a continued application for the 2006 commitments and an extension
  until the entry into force of the Development Cooperation and Economic Cooperation
  Instrument if that instrument is not in force on 1 January 2007.

Assumptions and readings:
- EUR amounts are kept in cents (EUR 40 000 000 is 4 000 000 000).
- The 3 % is in basis points (300) and computed on the overall amount, rounded down.
- The allocation between countries is left to the Commission (Art. 9(1) and (2)) and is not
  modelled, nor are the Annex list of countries and the strategy contents.
-/

namespace EuLaw.Agriculture.SugarAccompanyingMeasures2006

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 2: the countries and the product -/

/-- Art. 2: the two kinds of sugar. -/
inductive SugarKind where
  | rawCane
  | whiteCane
  deriving DecidableEq, Repr

/-- Art. 2: the two kinds. -/
def sugarKinds : List SugarKind := [.rawCane, .whiteCane]

theorem sugarKinds_count : sugarKinds.length = 2 := rfl

theorem sugarKinds_distinct : sugarKinds.eraseDups.length = 2 := by decide

/-! ## Art. 4: the objectives -/

/-- Art. 4(1): the three objectives of the multiannual adaptation strategy. -/
inductive StrategyObjective where
  | competitiveness
  | diversification
  | broaderImpacts
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) to (c): the three objectives. -/
def strategyObjectives : List StrategyObjective :=
  [.competitiveness, .diversification, .broaderImpacts]

theorem strategyObjectives_count : strategyObjectives.length = 3 := rfl

theorem strategyObjectives_distinct : strategyObjectives.eraseDups.length = 3 := by decide

/-! ## Art. 8 and Art. 9: the amounts -/

/-- Art. 8: the overall amount for 2006, in cents.
-/
def overallAmountCents : Nat := 4000000000

/-- Art. 9(3): the amount for developing a strategy, in cents.
-/
def strategyAmountCents : Nat := 30000000

/-- Art. 9(4): the indicative administration share, in basis points.
-/
def administrationShareBp : Nat := 300

/-- Art. 9(4): the administration amount, rounded down.
-/
def administrationReserve : Nat :=
  overallAmountCents * administrationShareBp / 10000

/-- Art. 9(4): 3 % of EUR 40 000 000 is EUR 1 200 000.
-/
theorem reserve_exact : administrationReserve = 120000000 := by decide

/-- Art. 9(3): the strategy amount is far below the overall amount.
-/
theorem strategy_below_overall : strategyAmountCents < overallAmountCents := by decide

/-- Art. 9(4): the administration reserve stays below the overall amount.
-/
theorem reserve_below_overall : administrationReserve < overallAmountCents := by decide

/-- Art. 9(4): the indicative share is at most 3 %.
-/
def withinAdministrationShare (bp : Nat) : Bool :=
  decide (bp ≤ administrationShareBp)

theorem three_percent_accepted : withinAdministrationShare 300 = true := by decide

theorem above_three_percent_refused : withinAdministrationShare 301 = false := by decide

/-! ## Art. 7(2): the committee period -/

/-- Art. 7(2): the opinion period of 30 days, as a Reg 1182/71 period. -/
def committeeOpinionDeadline (consulted : Date) : Nat :=
  periodEnd [] consulted (.days 30)

/-- Art. 7(2): the period never ends before 30 days. -/
theorem committee_not_before_thirty_days (d : Date) :
    d.toDays + 30 ≤ committeeOpinionDeadline d :=
  days_le_periodEnd [] d 30

/-! ## Art. 11: entry into force and period of validity -/

/-- Publication date, from the OJ header ("21.2.2006"). -/
def publicationDate : Date := ⟨2006, 2, 21⟩

/-- Art. 11(1): entry into force on the seventh day following publication.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 7)

/-- Art. 11(1): the period never ends before seven days after publication.
-/
theorem entry_not_before_seventh_day :
    publicationDate.toDays + 7 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 7

/-- Art. 3(2): the request deadline falls after entry into force.
-/
theorem entry_before_request_deadline :
    entryDay < (⟨2006, 4, 29⟩ : Date).toDays := by
  decide

/-- Art. 11(2): the last day of application.
-/
def applicationEnd : Date := ⟨2006, 12, 31⟩

/-- Art. 11(2): the application period ends after the request deadline.
-/
theorem request_deadline_inside :
    (⟨2006, 4, 29⟩ : Date).toDays < applicationEnd.toDays := by
  decide

/-- Art. 11(3): the validity is extended only while the new Instrument is not in force.
-/
def extendsUntilNewInstrument (instrumentInForce : Bool) : Bool :=
  !instrumentInForce

theorem extension_iff_instrument_not_in_force (b : Bool) :
    extendsUntilNewInstrument b = true ↔ b = false := by
  cases b <;> simp [extendsUntilNewInstrument]

end EuLaw.Agriculture.SugarAccompanyingMeasures2006
