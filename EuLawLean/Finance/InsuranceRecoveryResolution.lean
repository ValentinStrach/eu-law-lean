import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.SolvencyII
import EuLawLean.Banking.Resolution
import EuLawLean.Company.ShareholderRights

/-!
# Insurance Recovery and Resolution Directive (IRRD): Directive (EU) 2025/1

Directive (EU) 2025/1 of the European Parliament and of the Council of 27 November 2024
establishing a framework for the recovery and resolution of insurance and reinsurance undertakings
and amending Directives 2002/47/EC, 2004/25/EC, 2007/36/EC, 2014/59/EU and (EU) 2017/1132 and
Regulations (EU) No 1094/2010, (EU) No 648/2012, (EU) No 806/2014 and (EU) 2017/1129,
OJ L, 2025/1, 8.1.2025, ELI <http://data.europa.eu/eli/dir/2025/1/oj>, CELEX 32025L0001,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32025L0001>.

## Version used

The text published in the Official Journal, read on EUR-Lex on 25 December 2026. EUR-Lex marks
the act "In force" and lists one consolidated version, 02025L0001-20250108, which is the original
text: no amendment has been consolidated. The Directive has 102 Articles and one Annex.

The law is modelled as it stands on 25 December 2026, before the transposition deadline. The
Directive is in force since 28 January 2025 (Art. 101(1)), but the national measures transposing
Arts. 1 to 91, 96 and 97 apply only from 30 January 2027 (Art. 100(1)), and the amendments of
Regulations (Arts. 92 to 95) also apply from 30 January 2027 (Art. 101(2)). Every decision of
this module therefore depends on the date: before 30 January 2027 `outcome` returns
`notYetApplicable`. National transposition is assumed to be complete and on time.

Consistency with other modules:
* `Finance.SolvencyII`: the Directive builds on Solvency II (minimum capital requirement,
  solvency capital requirement, small and non-complex undertakings of Art. 13(10a) as inserted by
  Directive (EU) 2025/2). Solvency II as amended by Directive (EU) 2025/2 applies from the same
  day (`application_eq_solvencyReview`). The IRRD does not amend Directive 2009/138/EC.
* `Company.ShareholderRights`: Art. 89 replaces Art. 1(4) of Directive 2007/36/EC so that it
  does not apply to the resolution tools of Title III of this Directive, from 30 January 2027
  (`CompanyLaw.d2025_1`); `shareholderRights_disapplied_iff` proves that both modules switch on
  the same day.
* `Banking.Resolution` (BRRD and SRMR): the public interest test of Art. 19(5) has the wording of
  the BRRD and SRMR test in force until the CMDI reform ("to the same extent"), and reuses its
  comparison type; the failing or likely to fail test has no exception for precautionary public
  support (`no_precautionary_exception`).

## Checked figures and rules

* Art. 1(1): scope, points (a) to (f); resolution tools apply to points (a) to (e) (Art. 26(1)).
* Art. 5(2) second and third subparagraphs: at least 60 % of the life market (gross technical
  provisions) and at least 60 % of the non-life market (gross written premiums) subject to
  pre-emptive recovery planning; group subsidiaries covered by a group plan may be counted.
* Art. 5(3): undertakings subject to a resolution plan are subject to pre-emptive recovery
  planning; small and non-complex undertakings are not, unless they represent a particular risk
  at national or regional level.
* Art. 5(4) and Art. 9(5): update or review at least every two years, and on material changes.
* Art. 5(5), (6), (8), (9) and (10): no extraordinary public financial support, content points
  (a) to (g) (point (g) where a recovery plan under Art. 138(2) of Directive 2009/138/EC was
  submitted in the last 10 years), SCR breach as a minimum capital indicator and remedial action
  on any SCR breach, notification of a decision to act or to refrain although an indicator is
  met, approval by the administrative, management or supervisory body.
* Art. 6(1) and (4): review within nine months; revised plan within two months, extendable by one.
* Art. 9(2): resolution plans for at least 40 % of each market, same bases; small and non-complex
  undertakings excluded unless a particular risk.
* Art. 18(2) and (3): four resolution objectives of equal significance.
* Art. 19(1), (4) and (5): the three conditions for resolution, the five FOLTF circumstances
  (MCR breach only with no reasonable prospect of restoration; no exception for extraordinary
  public financial support), the public interest test ("to the same extent").
* Art. 20(1) and (3): parent undertakings and holding companies.
* Art. 21: winding-up where only the public interest condition fails.
* Art. 22(1)(a), (b), (g): shareholders first, creditors by insolvency ranking, no creditor
  worse off.
* Art. 26(2), (3), (4): write-down or conversion where creditors bear losses; conversion of
  insurance claims only if justified; the five tools, alone or combined, the asset and liability
  separation tool only with another; winding-up of the residual entity after partial transfers by
  the sale-of-business or bridge undertaking tool only.
* Art. 27(1), (2), (6), (8), (9): solvent run-off (no new business, MCR after withdrawal of
  authorisation, quarterly actuarial reviews, winding-up decision, negative net asset value or MCR
  breach).
* Art. 30(2) and (5): asset and liability management vehicle and the three situations.
* Art. 31(1), (2), (4): sale of business on commercial terms to an authorised purchaser.
* Art. 32(2), (3), Art. 33(3): bridge undertaking, liabilities transferred not above assets
  transferred, end of bridge status (no maximum duration in the Directive).
* Art. 35(1), (5), (6), (7): purposes of the write-down or conversion tool, the mandatory
  exclusions (including the seven-day maturities and motor liability insurance), the optional
  exclusions, the part of a secured liability above the collateral.
* Art. 36(1): dilution only if the net value is positive.
* Art. 38(1): write-down in the order Tier 1, Tier 2, Tier 3, then the other eligible liabilities
  by insolvency ranking; no senior class while a junior class is not written down.
* Arts. 55 to 57: no creditor worse off, valuation of difference in treatment (replacement costs
  of policies, extraordinary public financial support disregarded), payment of the difference.
* Art. 4(2), 5(11), 5(12), 56(4), 99, 100, 101: EIOPA and Commission deadlines, transposition by
  29 January 2027, application from 30 January 2027, entry into force on 28 January 2025.

## Assumptions

* Amounts are in euro cents; market shares in basis points (6000 and 4000). A share is met when
  `total * bp <= covered * 10000`; an empty market meets every share.
* Art. 5(2) third subparagraph and Art. 9(2) second subparagraph say group subsidiaries "may" be
  counted: `countGroup` is the authority's choice.
* Art. 5(3): where an undertaking is subject to a resolution plan it is subject to pre-emptive
  recovery planning even if it is small and non-complex (the first subparagraph prevails; such a
  plan presupposes a particular risk under Art. 9(2) third subparagraph anyway).
* Supervisory and resolution judgments (selection on the Art. 5(2) and Art. 9(2) criteria,
  failing or likely to fail, alternative measures, proportionality, commercial terms) are Boolean
  inputs. The small and non-complex status is an input determined under Directive 2009/138/EC,
  Art. 13(10a) and Arts. 29a to 29e (`SolvencyII.classifiableSNCU`).
* Periods in months are computed with `Date.addMonths` (same day number, or the last day of a
  shorter month); they are periods of national law, so no public holiday roll-over is applied.
* Art. 5(6)(g): "at some point in the last 10 years" is read as a submission date `p` with
  `p <= today <= p + 120 months`.
* Art. 26(4): "where only the sale-of-business tool and the bridge undertaking tool are used" is
  read as: at least one tool is used and every tool used is one of those two.
* Art. 38(1): the classes are given from the most junior; each class absorbs losses up to its
  amount before the next one (Tier 1 "to the extent of their capacity", the others "to the extent
  required"); write-down and conversion are not distinguished.
* Art. 56(3)(c): the replacement costs of already purchased policies reduce the value that a
  policy holder would have received in normal insolvency proceedings (the counterfactual), which
  is our reading of "take into account"; extraordinary public financial support is excluded from
  the counterfactual input (Art. 56(3)(d)).
* Art. 35(6)(b): the amount given for a substitute health or long-term care liability is only the
  part that replaces the mandatory statutory cover.

Not modelled: designation and independence of authorities (Art. 3), simplified obligations in
detail (Art. 4), group pre-emptive recovery plans and group resolution plans and their procedures
(Arts. 7, 8, 10, 11, 17), information (Art. 12), resolvability and impediments (Arts. 13 to 16,
Annex), valuation (Arts. 23 to 25), procedural requirements for sales (Arts. 28, 29), transfer to
insurance guarantee schemes (Art. 34), conversion rates and other write-down rules (Arts. 37, 39
to 41), resolution powers (Arts. 42 to 54), other safeguards (Arts. 58 to 62), procedure and
judicial review (Arts. 63 to 68), cross-border group resolution and third countries (Arts. 69 to
80), financing arrangements (Art. 81), penalties (Arts. 82 to 86), amendments of other acts other
than Art. 89 (Arts. 87, 88, 90 to 95), EIOPA (Arts. 96, 97), insurance guarantee schemes (Art. 98).
-/

namespace EuLaw.Finance.InsuranceRecoveryResolution

open EuLaw.Time

/-! ## Dates (Arts. 4, 5, 56, 99, 100, 101) -/

/-- Art. 101(1): publication in the Official Journal on 8 January 2025 (OJ L, 2025/1). -/
def publication : Date := ⟨2025, 1, 8⟩

/-- Art. 101(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 101(1): the Directive entered into force on 28 January 2025. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2025, 1, 28⟩ := by decide

/-- Art. 100(1) first subparagraph: transposition of Arts. 1 to 91, 96 and 97 by
    29 January 2027. -/
def transpositionDeadline : Date := ⟨2027, 1, 29⟩

/-- Art. 100(1) second subparagraph: the national measures apply from 30 January 2027. -/
def application : Date := ⟨2027, 1, 30⟩

/-- Art. 101(2): Arts. 92 to 95 (amendments of Regulations 1094/2010, 648/2012, 806/2014 and
    2017/1129) apply from 30 January 2027. -/
def regulationAmendmentsApply : Date := ⟨2027, 1, 30⟩

/-- Art. 5(12) second subparagraph: EIOPA draft regulatory technical standards on pre-emptive
    recovery planning by 29 July 2026. -/
def rtsRecoveryPlans : Date := ⟨2026, 7, 29⟩

/-- Art. 5(11): EIOPA guidelines on scenarios and indicators by 29 January 2027. -/
def guidelinesIndicators : Date := ⟨2027, 1, 29⟩

/-- Art. 4(2): EIOPA guidelines on the criteria for simplified obligations by 29 July 2027. -/
def guidelinesSimplified : Date := ⟨2027, 7, 29⟩

/-- Art. 56(4) second subparagraph: EIOPA draft regulatory technical standards on the valuation
    of difference in treatment by 29 July 2027. -/
def rtsDifferenceInTreatment : Date := ⟨2027, 7, 29⟩

/-- Art. 99: Commission review report by 29 January 2030. -/
def reviewReport : Date := ⟨2030, 1, 29⟩

/-- The date at which this module states the law: 25 December 2026. -/
def modelDate : Date := ⟨2026, 12, 25⟩

/-- Art. 100(1): whether the national measures transposing the Directive apply on `d`. -/
def applies (d : Date) : Bool := decide (application ≤ d)

/-- Art. 100(1): the application date is the day after the transposition deadline. -/
theorem application_after_deadline : application = transpositionDeadline.addDays 1 := by decide

/-- Art. 100(1) and Art. 101(2): national measures and Regulation amendments apply together. -/
theorem application_eq_regulations : application = regulationAmendmentsApply := rfl

/-- Arts. 100 and 101: the Directive is in force but not yet applicable on 25 December 2026. -/
theorem in_force_not_applicable_at_modelDate :
    entryIntoForce ≤ modelDate ∧ applies modelDate = false := by decide

/-- Art. 100(1): the transposed rules apply from 30 January 2027, not on 29 January 2027. -/
theorem applies_iff_from_30_january (d : Date) : applies d = true ↔ application ≤ d := by
  simp [applies]

/-- The deadlines in order: RTS on recovery plans, transposition, guidelines on simplified
    obligations, Commission review. -/
theorem deadlines_ordered :
    rtsRecoveryPlans < transpositionDeadline ∧ transpositionDeadline < guidelinesSimplified ∧
      guidelinesSimplified < reviewReport := by decide

/-- Consistency with `Finance.SolvencyII`: the Solvency II review (Directive (EU) 2025/2,
    Art. 4(1)) applies from the same day, so the small and non-complex undertakings of
    Art. 13(10a) of Directive 2009/138/EC, used by Art. 5(3) and Art. 9(2), exist when this
    Directive starts to apply. -/
theorem application_eq_solvencyReview : application = SolvencyII.application2025_2 := rfl

/-- Same day, as a statement on every date. -/
theorem applies_iff_solvencyReview (d : Date) : applies d = SolvencyII.reviewApplies d := rfl

/-- Consistency with `Company.ShareholderRights`: Art. 89 (new Art. 1(4) of Directive
    2007/36/EC) disapplies that Directive to IRRD resolution exactly when this Directive
    applies. -/
theorem shareholderRights_disapplied_iff (d : Date) :
    Company.ShareholderRights.resolutionDisapplies d .irrd = applies d := rfl

/-! ## Scope (Art. 1(1), Art. 26(1)) -/

/-- Art. 1(1): the entities to which the Directive applies. -/
inductive Entity where
  /-- Art. 1(1)(a): insurance or reinsurance undertaking established in the Union within
      Art. 2 of Directive 2009/138/EC. -/
  | undertaking
  /-- Art. 1(1)(b): parent insurance or reinsurance undertaking established in the Union. -/
  | parentUndertaking
  /-- Art. 1(1)(c): insurance holding company or mixed financial holding company. -/
  | holdingCompany
  /-- Art. 1(1)(d): parent (mixed financial) insurance holding company in a Member State. -/
  | parentHoldingInMemberState
  /-- Art. 1(1)(e): Union parent (mixed financial) insurance holding company. -/
  | unionParentHolding
  /-- Art. 1(1)(f): branch of a third-country undertaking meeting Arts. 75 to 80. -/
  | thirdCountryBranch
  deriving DecidableEq, Repr

/-- Art. 26(1) and Art. 2(29): resolution tools and resolution action concern the entities of
    Art. 1(1), points (a) to (e); Union branches of third-country undertakings are dealt with
    under Arts. 75 to 80 (Art. 78). -/
def toolsApplicable : Entity → Bool
  | .thirdCountryBranch => false
  | _ => true

/-- Art. 20(3): the holding companies of Art. 1(1), points (c) to (e). -/
def isHoldingCompany : Entity → Bool
  | .holdingCompany | .parentHoldingInMemberState | .unionParentHolding => true
  | _ => false

/-! ## Pre-emptive recovery planning and resolution planning: market coverage (Arts. 5, 9) -/

/-- Art. 5(2) and Art. 9(2): one insurance or reinsurance undertaking of a national market. -/
structure MarketEntry where
  /-- Art. 5(2) second subparagraph: gross technical provisions of life business (cents), the
      basis of the life market share. -/
  lifeProvisions : Nat
  /-- Art. 5(2) second subparagraph: gross written premiums of non-life business (cents), the
      basis of the non-life market share. -/
  nonLifePremiums : Nat
  /-- Art. 5(1) to (3): subject to pre-emptive recovery planning requirements on its own. -/
  recoveryPlanning : Bool
  /-- Art. 5(2) third subparagraph: subsidiary of a group whose ultimate parent undertaking draws
      up and maintains a group pre-emptive recovery plan (Art. 7). -/
  groupRecoveryPlan : Bool
  /-- Art. 9(1) and (2): subject to resolution planning on its own. -/
  resolutionPlanning : Bool
  /-- Art. 9(2) second subparagraph: subsidiary covered by a group resolution plan (Art. 10). -/
  groupResolutionPlan : Bool
  deriving DecidableEq, Repr

/-- Arts. 5(2) and 9(2): sum of `f` over the entries that satisfy `p`. -/
def coveredSum (p : MarketEntry → Bool) (f : MarketEntry → Nat) : List MarketEntry → Nat
  | [] => 0
  | e :: es => (if p e then f e else 0) + coveredSum p f es

/-- Arts. 5(2) and 9(2): the whole national market measured by `f`. -/
def marketTotal (f : MarketEntry → Nat) (m : List MarketEntry) : Nat :=
  coveredSum (fun _ => true) f m

/-- Arts. 5(2) and 9(2): `covered` is at least `bp` basis points of `total`. -/
def meetsShare (covered total bp : Nat) : Bool := decide (total * bp ≤ covered * 10000)

/-- Art. 5(2) second subparagraph: 60 %. -/
def recoveryShareBp : Nat := 6000

/-- Art. 9(2) second subparagraph: 40 %. -/
def resolutionShareBp : Nat := 4000

/-- Art. 5(2) second and third subparagraphs: counted for the recovery planning coverage. -/
def countsForRecovery (countGroup : Bool) (e : MarketEntry) : Bool :=
  e.recoveryPlanning || (countGroup && e.groupRecoveryPlan)

/-- Art. 9(2) second subparagraph: counted for the resolution planning coverage. -/
def countsForResolution (countGroup : Bool) (e : MarketEntry) : Bool :=
  e.resolutionPlanning || (countGroup && e.groupResolutionPlan)

/-- Art. 5(2) second subparagraph: at least 60 % of the life market (gross technical
    provisions) and at least 60 % of the non-life market (gross written premiums). -/
def recoveryCoverageMet (countGroup : Bool) (m : List MarketEntry) : Bool :=
  meetsShare (coveredSum (countsForRecovery countGroup) (·.lifeProvisions) m)
      (marketTotal (·.lifeProvisions) m) recoveryShareBp &&
    meetsShare (coveredSum (countsForRecovery countGroup) (·.nonLifePremiums) m)
      (marketTotal (·.nonLifePremiums) m) recoveryShareBp

/-- Art. 9(2) second subparagraph: at least 40 % of each market subject to resolution
    planning. -/
def resolutionCoverageMet (countGroup : Bool) (m : List MarketEntry) : Bool :=
  meetsShare (coveredSum (countsForResolution countGroup) (·.lifeProvisions) m)
      (marketTotal (·.lifeProvisions) m) resolutionShareBp &&
    meetsShare (coveredSum (countsForResolution countGroup) (·.nonLifePremiums) m)
      (marketTotal (·.nonLifePremiums) m) resolutionShareBp

/-- Arts. 5(2) and 9(2): a larger covered set never covers less of the market. -/
theorem coveredSum_le_of_imp (p q : MarketEntry → Bool) (f : MarketEntry → Nat) :
    ∀ m : List MarketEntry, (∀ e ∈ m, p e = true → q e = true) →
      coveredSum p f m ≤ coveredSum q f m
  | [], _ => by simp [coveredSum]
  | e :: es, h => by
    have ih := coveredSum_le_of_imp p q f es (fun x hx => h x (List.mem_cons_of_mem _ hx))
    have he := h e List.mem_cons_self
    simp only [coveredSum]
    cases hp : p e <;> cases hq : q e <;> simp_all <;> omega

/-- Arts. 5(2) and 9(2): the covered part never exceeds the market. -/
theorem coveredSum_le_total (p : MarketEntry → Bool) (f : MarketEntry → Nat)
    (m : List MarketEntry) : coveredSum p f m ≤ marketTotal f m :=
  coveredSum_le_of_imp p (fun _ => true) f m (fun _ _ _ => rfl)

/-- Arts. 5(2) and 9(2): meeting a higher share implies meeting a lower one. -/
theorem meetsShare_mono {c t a b : Nat} (hab : a ≤ b) (h : meetsShare c t b = true) :
    meetsShare c t a = true := by
  simp only [meetsShare, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_left t hab) h

/-- Arts. 5(2) and 9(2): meeting the 60 % recovery coverage with a covered set implies meeting
    40 % with the same set. -/
theorem sixty_implies_forty {c t : Nat} (h : meetsShare c t recoveryShareBp = true) :
    meetsShare c t resolutionShareBp = true :=
  meetsShare_mono (by decide) h

/-- Art. 5(3) first subparagraph combined with Arts. 5(2) and 9(2): if every undertaking
    subject to resolution planning is also subject to recovery planning, the life market share
    covered by recovery planning is at least that covered by resolution planning. -/
theorem recovery_covers_resolution (countGroup : Bool) (m : List MarketEntry)
    (h : ∀ e ∈ m, countsForResolution countGroup e = true →
      countsForRecovery countGroup e = true) :
    coveredSum (countsForResolution countGroup) (·.lifeProvisions) m ≤
      coveredSum (countsForRecovery countGroup) (·.lifeProvisions) m :=
  coveredSum_le_of_imp _ _ _ m h

/-! ## Who must plan (Arts. 5(1), 5(3), 9(1), 9(2)) -/

/-- Arts. 5 and 9: facts on one undertaking relevant to the planning obligations. -/
structure PlanningFacts where
  /-- Art. 5(2) first subparagraph: selected by the supervisory authority on size, business
      model, risk profile, interconnectedness, substitutability, importance and cross-border
      activity (including to reach the 60 % coverage). -/
  selectedForRecovery : Bool
  /-- Art. 9(2) first subparagraph: resolution more likely in the public interest, or critical
      functions, as assessed by the resolution authority (including to reach the 40 %). -/
  selectedForResolution : Bool
  /-- Art. 2(85): small and non-complex undertaking within Art. 13(10a) of Directive
      2009/138/EC. -/
  smallNonComplex : Bool
  /-- Art. 5(3) second subparagraph: the supervisory authority considers that it represents a
      particular risk at national or regional level. -/
  particularRiskSupervisor : Bool
  /-- Art. 9(2) third subparagraph: the resolution authority considers that it represents a
      particular risk at national or regional level. -/
  particularRiskResolution : Bool
  /-- Art. 5(1): part of a group subject to group pre-emptive recovery planning (Art. 7). -/
  inGroupRecoveryPlanning : Bool
  /-- Art. 9(1): part of a group subject to group resolution planning (Arts. 10 and 11). -/
  inGroupResolutionPlanning : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): the resolution authority draws up an individual resolution plan. -/
def resolutionPlanRequired (f : PlanningFacts) : Bool :=
  !f.inGroupResolutionPlanning && f.selectedForResolution &&
    (!f.smallNonComplex || f.particularRiskResolution)

/-- Art. 5(2) and (3): subject to pre-emptive recovery planning requirements. An undertaking with
    a resolution plan always is (Art. 5(3) first subparagraph); a small and non-complex one
    otherwise only if it represents a particular risk (second subparagraph). -/
def recoveryPlanningSubject (f : PlanningFacts) : Bool :=
  resolutionPlanRequired f ||
    (f.selectedForRecovery && (!f.smallNonComplex || f.particularRiskSupervisor))

/-- Art. 5(1): an individual pre-emptive recovery plan is due unless the group plans. -/
def individualRecoveryPlanRequired (f : PlanningFacts) : Bool :=
  recoveryPlanningSubject f && !f.inGroupRecoveryPlanning

/-- Art. 5(3) first subparagraph: a resolution plan entails recovery planning requirements. -/
theorem recovery_of_resolution (f : PlanningFacts) (h : resolutionPlanRequired f = true) :
    recoveryPlanningSubject f = true := by
  simp [recoveryPlanningSubject, h]

/-- Arts. 5(3) and 9(2): a small and non-complex undertaking that no authority considers a
    particular risk is subject to neither planning requirement. -/
theorem sncu_exempt (f : PlanningFacts) (hs : f.smallNonComplex = true)
    (h1 : f.particularRiskSupervisor = false) (h2 : f.particularRiskResolution = false) :
    recoveryPlanningSubject f = false ∧ resolutionPlanRequired f = false := by
  simp [recoveryPlanningSubject, resolutionPlanRequired, hs, h1, h2]

/-! ## Updates and review (Arts. 5(4), 6, 9(5)) -/

/-- Art. 5(4) and Art. 9(5): updates at least every two years (24 months); Art. 4(1)(b) allows
    a lower frequency under simplified obligations. -/
def standardUpdateMonths : Nat := 24

/-- Art. 5(4) and Art. 9(5): the latest date for the next regular update. -/
def nextUpdateDue (lastUpdate : Date) (months : Nat := standardUpdateMonths) : Date :=
  lastUpdate.addMonths months

/-- Art. 5(4)(a) and (b), Art. 9(5)(a) and (b): an update is due on `today` after a material
    change, when a material change of the financial position becomes foreseeable, or when the
    two-year period has run. -/
def updateDue (lastUpdate today : Date) (materialChange changeForeseeable : Bool)
    (months : Nat := standardUpdateMonths) : Bool :=
  materialChange || changeForeseeable || decide (nextUpdateDue lastUpdate months ≤ today)

/-- Art. 6(1): the supervisory authority reviews the plan within nine months of submission. -/
def reviewDeadline (submission : Date) : Date := submission.addMonths 9

/-- Art. 6(4) first subparagraph: a revised plan within two months of the notification,
    extended by one month on request where the supervisory authority agrees. -/
def revisedPlanDeadline (notification : Date) (extensionAgreed : Bool) : Date :=
  notification.addMonths (if extensionAgreed then 3 else 2)

/-- Art. 6(4): the extension never shortens the period. -/
theorem revisedPlanDeadline_extension_later {n : Date} (hn : n.Valid) :
    revisedPlanDeadline n false ≤ revisedPlanDeadline n true :=
  SolvencyII.addMonths_le_addMonths hn (by decide)

/-! ## Content of the pre-emptive recovery plan (Art. 5(5) to (10)) -/

/-- Art. 5(6)(g): a recovery plan under Art. 138(2) of Directive 2009/138/EC was submitted at
    some point in the last 10 years (120 months) before `today`. -/
def scrPlanInLastTenYears (today : Date) (planSubmissions : List Date) : Bool :=
  planSubmissions.any (fun p => decide (p ≤ today) && decide (today ≤ p.addMonths 120))

/-- Art. 5(5) to (10): what the plan contains. -/
structure RecoveryPlan where
  /-- Art. 5(6)(a): summary of the key elements, with material changes. -/
  summary : Bool
  /-- Art. 5(6)(b): description of the undertaking or the group. -/
  description : Bool
  /-- Art. 5(6)(c) and (8): framework of qualitative and quantitative indicators. -/
  indicators : Bool
  /-- Art. 5(8) first subparagraph: the capital indicators contain any breach of the SCR. -/
  scrBreachIndicator : Bool
  /-- Art. 5(6)(d): how the plan was drawn up, will be updated and applied. -/
  process : Bool
  /-- Art. 5(6)(e): a range of remedial actions. -/
  remedialActions : Bool
  /-- Art. 5(6)(f): a communication strategy. -/
  communication : Bool
  /-- Art. 5(6)(g): the earlier Solvency II recovery plan and an assessment of the measures. -/
  priorScrRecoveryPlan : Bool
  /-- Art. 5(5): the plan assumes access to extraordinary public financial support. -/
  assumesPublicSupport : Bool
  /-- Art. 5(10): assessed and approved by the administrative, management or supervisory
      body. -/
  boardApproved : Bool
  deriving DecidableEq, Repr

/-- Art. 5(5), (6) and (8): the plan has the required content; point (g) only where triggered. -/
def RecoveryPlan.contentComplete (p : RecoveryPlan) (pointGTriggered : Bool) : Bool :=
  p.summary && p.description && p.indicators && p.scrBreachIndicator && p.process &&
    p.remedialActions && p.communication && (!pointGTriggered || p.priorScrRecoveryPlan) &&
    !p.assumesPublicSupport

/-- Art. 5(10): the plan may be submitted to the supervisory authority. -/
def RecoveryPlan.submittable (p : RecoveryPlan) (pointGTriggered : Bool) : Bool :=
  p.contentComplete pointGTriggered && p.boardApproved

/-- Art. 5(5): a plan relying on extraordinary public financial support is never complete. -/
theorem publicSupport_incomplete (p : RecoveryPlan) (g : Bool)
    (h : p.assumesPublicSupport = true) : p.contentComplete g = false := by
  simp [RecoveryPlan.contentComplete, h]

/-- Art. 5(8) second subparagraph: any breach of the SCR (eligible own funds below the SCR,
    Art. 100 of Directive 2009/138/EC, `SolvencyII.coversSCR`) requires remedial action in line
    with the plan. -/
def remedialActionRequired (o : SolvencyII.OwnFunds) (scr : Nat) : Bool :=
  !SolvencyII.coversSCR o scr

/-- Art. 5(9): notification without delay of a decision to take a remedial action, or of a
    decision to refrain although an indicator has been met. -/
def mustNotify (indicatorMet takesAction : Bool) : Bool :=
  takesAction || (indicatorMet && !takesAction)

/-- Art. 5(9): nothing to notify only if no indicator is met and no action is taken. -/
theorem mustNotify_iff (i a : Bool) : mustNotify i a = false ↔ i = false ∧ a = false := by
  cases i <;> cases a <;> simp [mustNotify]

/-! ## Resolution objectives (Art. 18) -/

/-- Art. 18(2): the resolution objectives, of equal significance (Art. 18(3)). -/
inductive Objective where
  /-- Art. 18(2)(a): collective interest of policy holders, beneficiaries and claimants. -/
  | policyHolders
  /-- Art. 18(2)(b): financial stability (contagion, market discipline). -/
  | financialStability
  /-- Art. 18(2)(c): continuity of critical functions. -/
  | criticalFunctions
  /-- Art. 18(2)(d): protecting public funds. -/
  | publicFunds
  deriving DecidableEq, Repr

/-- Art. 18(2): the list of objectives. -/
def objectives : List Objective :=
  [.policyHolders, .financialStability, .criticalFunctions, .publicFunds]

/-- Art. 18(2): four objectives. -/
theorem objectives_length : objectives.length = 4 := rfl

/-! ## Conditions for resolution (Arts. 19 to 21) -/

/-- Art. 19(4): the circumstances in which an undertaking is deemed failing or likely to fail
    (each "is, or on objective elements will in the near future be"). -/
structure FoltfFacts where
  /-- Art. 19(4)(a): breach or likely breach of the Minimum Capital Requirement. -/
  mcrBreach : Bool := false
  /-- Art. 19(4)(a): no reasonable prospect of compliance with the MCR being restored. -/
  noProspectOfRestoration : Bool := false
  /-- Art. 19(4)(b): conditions for authorisation no longer met, or serious failure justifying
      withdrawal of authorisation. -/
  authorisation : Bool := false
  /-- Art. 19(4)(c): assets less than liabilities. -/
  assetsBelowLiabilities : Bool := false
  /-- Art. 19(4)(d): unable to pay debts or other liabilities, including payments to policy
      holders or beneficiaries, as they fall due. -/
  unableToPay : Bool := false
  /-- Art. 19(4)(e): extraordinary public financial support is required. -/
  publicSupportRequired : Bool := false
  deriving DecidableEq, Repr

/-- Art. 19(4): failing or likely to fail. -/
def FoltfFacts.foltf (f : FoltfFacts) : Bool :=
  (f.mcrBreach && f.noProspectOfRestoration) || f.authorisation || f.assetsBelowLiabilities ||
    f.unableToPay || f.publicSupportRequired

/-- Art. 19(4)(a) with Art. 128 of Directive 2009/138/EC: the eligible basic own funds do not
    cover the MCR (`SolvencyII.coversMCR`). -/
def mcrBreached (o : SolvencyII.OwnFunds) (mcr : Nat) : Bool := !SolvencyII.coversMCR o mcr

/-- Art. 19(4)(a): an MCR breach with a reasonable prospect of restoration is not, alone, a
    ground for failing or likely to fail. -/
theorem mcr_breach_with_prospect_not_foltf :
    ({ mcrBreach := true } : FoltfFacts).foltf = false := rfl

/-- Art. 19(4)(e): unlike Art. 32(4)(d) BRRD and Art. 18(4)(d) SRMR (`Banking.Resolution`),
    there is no exception for precautionary public support: support required always makes the
    insurer failing or likely to fail, whereas a bank receiving only precautionary support is
    not. -/
theorem no_precautionary_exception :
    ({ publicSupportRequired := true } : FoltfFacts).foltf = true ∧
      ({ epfsRequired := true, epfsPrecautionary := true } :
        Banking.Resolution.FoltfFacts).foltf = false := by decide

/-- Art. 19(5): inputs of the public interest assessment. -/
structure PublicInterestFacts where
  /-- Art. 19(5): the objectives for which resolution action is necessary and proportionate. -/
  objectivesServed : List Objective
  /-- Art. 19(5): how winding-up under normal insolvency proceedings, including the use of
      insurance guarantee schemes, would meet those objectives compared with resolution. -/
  insolvency : Banking.Resolution.InsolvencyComparison
  deriving Repr

/-- Art. 19(5): resolution action is in the public interest where necessary for and
    proportionate to one or more objectives and winding-up would not meet them to the same
    extent. -/
def PublicInterestFacts.test (p : PublicInterestFacts) : Bool :=
  !p.objectivesServed.isEmpty && p.insolvency == .worse

/-- Art. 19(5) has the wording of Art. 32(5) BRRD and Art. 18(5) SRMR before the CMDI reform:
    the test coincides with `Banking.Resolution.PublicInterestFacts.currentTest`. -/
theorem publicInterest_eq_brrd (p : PublicInterestFacts) (atRisk : Bool) :
    p.test = Banking.Resolution.PublicInterestFacts.currentTest
      ⟨atRisk, !p.objectivesServed.isEmpty, p.insolvency⟩ := rfl

/-- Art. 19(5): where winding-up would meet the objectives to the same extent, there is no public
    interest (whereas the BRRD test as amended by the CMDI reform would find one). -/
theorem tie_favours_insolvency (os : List Objective) :
    ({ objectivesServed := os, insolvency := .same } : PublicInterestFacts).test = false := by
  simp [PublicInterestFacts.test]

/-- What happens to an undertaking under Arts. 19 and 21. -/
inductive Outcome where
  /-- Art. 100(1): before 30 January 2027 the transposed rules do not apply. -/
  | notYetApplicable
  /-- Art. 19(1)(a) not met: no resolution action. -/
  | noResolution
  /-- Art. 19(1)(b) not met: alternative private sector or supervisory measures. -/
  | alternativeMeasure
  /-- Art. 21: Art. 19(1)(a) and (b) met but not (c): winding-up proceedings (Art. 268(1)(d)
      of Directive 2009/138/EC) or other national proceedings ensuring an orderly exit. -/
  | windingUp
  /-- Art. 19(1): all three conditions met, resolution action may be taken. -/
  | resolution
  deriving DecidableEq, Repr

/-- Arts. 19(1), 21 and 100(1): the outcome on date `d`; `alternative` is true where there is a
    reasonable prospect that alternative measures would prevent the failure in time. -/
def outcome (d : Date) (f : FoltfFacts) (alternative : Bool) (p : PublicInterestFacts) :
    Outcome :=
  if !applies d then .notYetApplicable
  else if !f.foltf then .noResolution
  else if alternative then .alternativeMeasure
  else if p.test then .resolution
  else .windingUp

/-- Art. 19(1): from 30 January 2027, resolution exactly when the three conditions are met. -/
theorem resolution_iff (d : Date) (f : FoltfFacts) (alt : Bool) (p : PublicInterestFacts) :
    outcome d f alt p = .resolution ↔
      applies d = true ∧ f.foltf = true ∧ alt = false ∧ p.test = true := by
  unfold outcome
  cases applies d <;> cases f.foltf <;> cases alt <;> cases p.test <;> simp

/-- Art. 21: winding-up exactly when (a) and (b) are met and (c) is not. -/
theorem windingUp_iff (d : Date) (f : FoltfFacts) (alt : Bool) (p : PublicInterestFacts) :
    outcome d f alt p = .windingUp ↔
      applies d = true ∧ f.foltf = true ∧ alt = false ∧ p.test = false := by
  unfold outcome
  cases applies d <;> cases f.foltf <;> cases alt <;> cases p.test <;> simp

/-- Art. 100(1): on 25 December 2026 no undertaking can be put under resolution under the
    transposed rules. -/
theorem outcome_at_modelDate (f : FoltfFacts) (alt : Bool) (p : PublicInterestFacts) :
    outcome modelDate f alt p = .notYetApplicable := by
  have h : applies modelDate = false := by decide
  simp [outcome, h]

/-- Arts. 19(1), 20(1) and (3): whether resolution action may be taken in relation to an entity,
    given whether it meets the Art. 19(1) conditions itself and, for holding companies, the
    conditions of Art. 20(3)(a) to (c). -/
def mayTakeResolutionAction (e : Entity) (meetsConditions subsidiaryMeets
    failureThreatensGroup necessaryForGroup : Bool) : Bool :=
  toolsApplicable e &&
    (meetsConditions ||
      (isHoldingCompany e && subsidiaryMeets && failureThreatensGroup && necessaryForGroup))

/-- Art. 20(3): a parent insurance undertaking (point (b)) cannot be resolved only because a
    subsidiary fails; the extension covers holding companies only. -/
theorem parent_undertaking_needs_own_conditions :
    mayTakeResolutionAction .parentUndertaking false true true true = false := rfl

/-! ## General principles and resolution tools (Arts. 22, 26) -/

/-- Art. 26(3): the resolution tools. -/
inductive Tool where
  /-- Art. 26(3)(a), Art. 27: solvent run-off. -/
  | solventRunOff
  /-- Art. 26(3)(b), Art. 31: sale of business. -/
  | saleOfBusiness
  /-- Art. 26(3)(c), Arts. 32 and 33: bridge undertaking. -/
  | bridgeUndertaking
  /-- Art. 26(3)(d), Art. 30: asset and liability separation. -/
  | assetLiabilitySeparation
  /-- Art. 26(3)(e), Arts. 35 to 41: write-down or conversion. -/
  | writeDownConversion
  deriving DecidableEq, Repr

/-- Art. 26(3) second subparagraph: tools alone or combined, the asset and liability separation
    tool only in combination with another tool. -/
def validCombination (ts : List Tool) : Bool := ts.any (· != .assetLiabilitySeparation)

/-- Art. 26(2) first subparagraph: where the action makes creditors, in particular policy
    holders, bear losses or have their claims restructured or converted, the write-down or
    conversion power is exercised immediately before or together with the tool. -/
def actionLawful (ts : List Tool) (creditorsBearLosses : Bool) : Bool :=
  validCombination ts && (!creditorsBearLosses || ts.contains .writeDownConversion)

/-- Art. 26(2) third subparagraph: conversion of insurance claims into capital instruments only
    where the authority justifies that the objectives cannot be achieved by other tools, or that
    it protects policy holders better than other tools and write-down. -/
def mayConvertInsuranceClaims (otherToolsInsufficient betterProtection : Bool) : Bool :=
  otherToolsInsufficient || betterProtection

/-- Art. 26(4): after a partial transfer using only the sale-of-business and bridge undertaking
    tools, the residual entity is wound up under normal insolvency proceedings. -/
def residualWoundUp (ts : List Tool) (partialTransfer : Bool) : Bool :=
  partialTransfer && !ts.isEmpty &&
    ts.all (fun t => t == .saleOfBusiness || t == .bridgeUndertaking)

/-- Art. 26(3): the asset and liability separation tool alone is not a lawful action. -/
theorem separation_alone_invalid : validCombination [.assetLiabilitySeparation] = false := rfl

/-- Art. 26(3): any combination with a tool other than separation is valid. -/
theorem valid_of_mem (ts : List Tool) (t : Tool) (h : t ∈ ts)
    (ht : t ≠ .assetLiabilitySeparation) : validCombination ts = true := by
  unfold validCombination
  rw [List.any_eq_true]
  exact ⟨t, h, by simpa using ht⟩

/-- Art. 26(2): a sale of business imposing losses on policy holders without write-down or
    conversion is unlawful. -/
theorem losses_need_writeDown : actionLawful [.saleOfBusiness] true = false := rfl

/-- Art. 26(4): when solvent run-off is part of the action, the residual entity is not wound up
    under that paragraph. -/
theorem runOff_no_residual_windingUp (ts : List Tool) (p : Bool)
    (h : Tool.solventRunOff ∈ ts) : residualWoundUp ts p = false := by
  unfold residualWoundUp
  cases p with
  | false => simp
  | true =>
    have : ts.all (fun t => t == .saleOfBusiness || t == .bridgeUndertaking) = false := by
      rw [Bool.eq_false_iff]
      intro hall
      rw [List.all_eq_true] at hall
      have := hall _ h
      simp at this
    simp [this]

/-! ## Solvent run-off (Art. 27) -/

/-- Art. 27(1): under solvent run-off the undertaking may not underwrite new business. -/
def mayUnderwriteNewBusiness (tools : List Tool) : Bool := !tools.contains .solventRunOff

/-- Art. 27(2): where the authorisation has been withdrawn, the undertaking meets the MCR
    immediately after the tool is applied. -/
def runOffStartLawful (authorisationWithdrawn mcrMetAfter : Bool) : Bool :=
  !authorisationWithdrawn || mcrMetAfter

/-- Art. 27(6): independent actuarial reviews of the technical provisions at least every three
    months. -/
def actuarialReviewMonths : Nat := 3

/-- Art. 27(8): the authority decides that the undertaking has to be wound up when (a) all or
    substantially all assets, rights or liabilities are sold or (b) the assets are wound down and
    the liabilities discharged, whichever occurs first. -/
def runOffWindUpDecision (allSold fullyDischarged : Bool) : Bool := allSold || fullyDischarged

/-- Art. 27(9): a negative net asset value, or an MCR breach, requires the authority to assess
    winding-up under normal insolvency proceedings or another resolution tool. -/
def runOffReassessment (netAssetValueNegative mcrNotMet : Bool) : Bool :=
  netAssetValueNegative || mcrNotMet

/-! ## Asset and liability separation, sale of business, bridge undertaking (Arts. 30 to 33) -/

/-- Art. 30(2): an asset and liability management vehicle is (a) wholly or partly owned by public
    authorities and controlled by the resolution authority and (b) created to receive assets,
    rights and liabilities. -/
def isManagementVehicle (publiclyOwnedAndControlled createdToReceive : Bool) : Bool :=
  publiclyOwnedAndControlled && createdToReceive

/-- Art. 30(5): the transfer only with another tool and where (a) liquidation in insolvency
    could harm financial markets, (b) it is necessary for solvent run-off or the functioning of
    the undertaking or bridge, or (c) it maximises liquidation proceeds. -/
def separationPermitted (otherTools : List Tool) (marketHarm facilitate maximise : Bool) : Bool :=
  otherTools.any (· != .assetLiabilitySeparation) && (marketHarm || facilitate || maximise)

/-- Art. 31(2) and (4): the sale is on commercial terms and the purchaser has the appropriate
    authorisation. -/
def saleLawful (commercialTerms purchaserAuthorised : Bool) : Bool :=
  commercialTerms && purchaserAuthorised

/-- Art. 32(2): a bridge undertaking is (a) wholly or partly owned by public authorities (or an
    insurance guarantee scheme) and controlled by the resolution authority and (b) created to
    receive and hold with a view to selling. -/
def isBridgeUndertaking (publiclyOwnedAndControlled createdToHoldAndSell : Bool) : Bool :=
  publiclyOwnedAndControlled && createdToHoldAndSell

/-- Art. 32(3): the liabilities transferred to the bridge undertaking do not exceed the rights
    and assets transferred (amounts in cents). -/
def bridgeTransferLawful (liabilities assets : Nat) : Bool := decide (liabilities ≤ assets)

/-- Art. 33(3): the entity stops being a bridge undertaking on (a) merger, (b) ceasing to meet
    Art. 32(2), (c) sale of all or substantially all, or (d) complete wind-down, whichever
    occurs first. The Directive sets no maximum duration. -/
def bridgeStatusEnds (merged ceasesRequirements allSold woundDown : Bool) : Bool :=
  merged || ceasesRequirements || allSold || woundDown

/-! ## Write-down or conversion (Arts. 35, 36, 38) -/

/-- Art. 35(1): the purposes of the write-down or conversion tool. -/
inductive WriteDownPurpose where
  /-- Art. 35(1)(a): recapitalise to apply solvent run-off and keep the authorisation. -/
  | recapitaliseForRunOff
  /-- Art. 35(1)(b)(i): claims or debt instruments transferred to a bridge undertaking. -/
  | bridgeTransfer
  /-- Art. 35(1)(b)(ii): claims or debt instruments transferred under the separation or sale
      tools. -/
  | separationOrSale
  deriving DecidableEq, Repr

/-- Art. 35(5) and (6): kinds of liabilities for the write-down or conversion tool. -/
inductive LiabilityKind where
  /-- Art. 35(5)(a): secured liability. -/
  | secured
  /-- Art. 35(5)(b): liability to a credit institution, investment firm or (re)insurance
      undertaking, with its original maturity in days and whether it is a group entity. -/
  | institution (sameGroup : Bool) (originalMaturityDays : Nat)
  /-- Art. 35(5)(c): liability to a designated system, its participants or a CCP, with its
      remaining maturity in days. -/
  | systemOrCcp (remainingMaturityDays : Nat)
  /-- Art. 35(5)(d)(i): accrued salary, pension benefits or other fixed remuneration. -/
  | employeeFixed
  /-- Art. 35(5)(d)(i): variable remuneration, regulated or not by a collective agreement. -/
  | employeeVariable (collectiveAgreement : Bool)
  /-- Art. 35(5)(d)(ii): supplier of goods or services needed for continuous functioning or
      continuity of insurance coverage. -/
  | essentialSupplier
  /-- Art. 35(5)(d)(iii): tax and social security authorities, where preferred. -/
  | preferredTax
  /-- Art. 35(5)(d)(iv): insurance guarantee scheme contributions due. -/
  | igsContribution
  /-- Art. 35(5)(e): compulsory motor third-party liability insurance (Directive 2009/103/EC). -/
  | motorLiability
  /-- Art. 35(6)(a): insurance claims covered by assets under Art. 275(1)(a) of Directive
      2009/138/EC. -/
  | coveredInsuranceClaim
  /-- Art. 35(6)(b): private health or long-term care insurance replacing statutory cover. -/
  | substituteHealth
  /-- Other insurance claims. -/
  | insuranceClaim
  /-- Other liabilities and capital instruments. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 35(5): liabilities excluded from the write-down or conversion tool. -/
def mandatorilyExcluded : LiabilityKind → Bool
  | .secured | .employeeFixed | .essentialSupplier | .preferredTax | .igsContribution
  | .motorLiability => true
  | .institution sameGroup days => !sameGroup && decide (days < 7)
  | .systemOrCcp days => decide (days < 7)
  | .employeeVariable collectiveAgreement => collectiveAgreement
  | _ => false

/-- Art. 35(5) to (7): one liability, amounts in cents. -/
structure Liability where
  /-- Art. 35(5) and (6): its kind. -/
  kind : LiabilityKind
  /-- The amount of the liability. -/
  amount : Nat
  /-- Art. 35(7): value of the collateral, or of the assets in the special register of
      Art. 276(1) of Directive 2009/138/EC covering it. -/
  cover : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 35(5) to (7): the amount that may be written down or converted, where
    `memberStateExcludes` says whether the Member State used the option of Art. 35(6). The part
    of a secured or covered liability above its cover remains eligible (Art. 35(7)). -/
def eligibleAmount (memberStateExcludes : Bool) (l : Liability) : Nat :=
  match l.kind with
  | .secured => l.amount - l.cover
  | .coveredInsuranceClaim => if memberStateExcludes then l.amount - l.cover else l.amount
  | .substituteHealth => if memberStateExcludes then 0 else l.amount
  | k => if mandatorilyExcluded k then 0 else l.amount

/-- Art. 35: never more than the liability. -/
theorem eligibleAmount_le (b : Bool) (l : Liability) : eligibleAmount b l ≤ l.amount := by
  unfold eligibleAmount
  split <;> (try split) <;> omega

/-- Art. 35(5)(e): compulsory motor liability claims are never written down. -/
theorem motorLiability_protected (b : Bool) (a c : Nat) :
    eligibleAmount b ⟨.motorLiability, a, c⟩ = 0 := by
  cases b <;> rfl

/-- Art. 35(5)(b): the seven-day exclusion does not protect intra-group liabilities. -/
theorem intragroup_short_term_eligible :
    eligibleAmount false ⟨.institution true 3, 100, 0⟩ = 100 := rfl

/-- Art. 36(1): actions in respect of shareholders. -/
inductive ShareholderAction where
  /-- Art. 36(1)(a): cancel, or transfer to converted creditors. -/
  | cancelOrTransfer
  /-- Art. 36(1)(b): severe dilution by conversion. -/
  | dilute
  deriving DecidableEq, Repr

/-- Art. 36(1)(b): dilution only if the Art. 23 valuation shows a positive net value. -/
def shareholderActionAllowed (positiveNetValue : Bool) : ShareholderAction → Bool
  | .cancelOrTransfer => true
  | .dilute => positiveNetValue

/-- Art. 38(1): the sum of a list of amounts. -/
def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

/-- Art. 38(1) and Art. 22(1)(a) and (b): write-down of `loss` over the classes, given from the
    most junior (Tier 1 items, Tier 2, Tier 3, then the other eligible liabilities in the
    insolvency ranking, including Art. 275(1) of Directive 2009/138/EC). -/
def writeDown : Nat → List Nat → List Nat
  | _, [] => []
  | loss, c :: cs => min loss c :: writeDown (loss - c) cs

/-- Art. 38(1): the write-down covers the loss, up to the total of the classes. -/
theorem total_writeDown (loss : Nat) (cs : List Nat) :
    total (writeDown loss cs) = min loss (total cs) := by
  induction cs generalizing loss with
  | nil => simp [writeDown, total]
  | cons c cs ih =>
    simp only [writeDown, total, ih]
    omega

/-- Art. 38(1) third subparagraph and Art. 22(1)(a): a more senior class is written down only if
    the most junior class has been written down in full. -/
theorem junior_first (loss c : Nat) (cs : List Nat)
    (h : 0 < total (writeDown (loss - c) cs)) : min loss c = c := by
  rw [total_writeDown] at h
  omega

/-- Art. 38(1): no class is written down beyond its amount. -/
theorem writeDown_head_le (loss c : Nat) : min loss c ≤ c := Nat.min_le_right _ _

/-! ## No creditor worse off (Arts. 22(1)(g), 55 to 57) -/

/-- Art. 57: the persons entitled to the safeguard. -/
inductive Party where
  /-- Art. 55: shareholder. -/
  | shareholder
  /-- Art. 55: policy holder. -/
  | policyHolder
  /-- Art. 55: beneficiary. -/
  | beneficiary
  /-- Art. 55: claimant. -/
  | claimant
  /-- Art. 55: other creditor. -/
  | otherCreditor
  /-- Art. 57: the insurance guarantee scheme, where relevant under national law. -/
  | guaranteeScheme
  deriving DecidableEq, Repr

/-- Art. 56(2) and (3): the valuation of difference in treatment for one party (cents). -/
structure Treatment where
  /-- Art. 56(2)(a), (3)(a), (b) and (d): what the party would have received in normal
      insolvency proceedings at the time of the Art. 64 decision, without the resolution action
      and disregarding extraordinary public financial support. -/
  insolvencyPayout : Nat
  /-- Art. 56(3)(c): commercially reasonable estimate of the replacement costs of already
      purchased policies (zero for parties other than policy holders). -/
  replacementCost : Nat := 0
  /-- Art. 56(2)(b): the actual treatment received in resolution. -/
  actual : Nat
  deriving DecidableEq, Repr

/-- Art. 56(3)(c): the counterfactual value, net of replacement costs (our reading). -/
def Treatment.counterfactual (t : Treatment) : Nat := t.insolvencyPayout - t.replacementCost

/-- Arts. 55 and 56(2)(c): the party is worse off than in normal insolvency proceedings. -/
def Treatment.worseOff (t : Treatment) : Bool := decide (t.actual < t.counterfactual)

/-- Art. 57: entitlement to payment of the difference; the insurance guarantee scheme only where
    relevant under national law. -/
def compensation (p : Party) (igsRelevant : Bool) (t : Treatment) : Nat :=
  match p with
  | .guaranteeScheme => if igsRelevant then t.counterfactual - t.actual else 0
  | _ => t.counterfactual - t.actual

/-- Arts. 22(1)(g) and 57: after compensation, a shareholder, policy holder, beneficiary,
    claimant or other creditor has at least the counterfactual value. -/
theorem ncwo (p : Party) (hp : p ≠ .guaranteeScheme) (b : Bool) (t : Treatment) :
    t.counterfactual ≤ t.actual + compensation p b t := by
  cases p <;> simp [compensation] at * <;> omega

/-- Art. 57: nothing is due to a party not worse off. -/
theorem no_compensation_if_not_worse (p : Party) (b : Bool) (t : Treatment)
    (h : t.worseOff = false) : compensation p b t = 0 := by
  simp [Treatment.worseOff] at h
  cases p <;> simp [compensation] <;> (try split) <;> omega

/-- Art. 56(3)(c): higher replacement costs never increase the compensation. -/
theorem compensation_antitone_replacement (p : Party) (b : Bool) (pay act r₁ r₂ : Nat)
    (h : r₁ ≤ r₂) :
    compensation p b ⟨pay, r₂, act⟩ ≤ compensation p b ⟨pay, r₁, act⟩ := by
  cases p <;> simp [compensation, Treatment.counterfactual] <;> (try split) <;> omega

end EuLaw.Finance.InsuranceRecoveryResolution
