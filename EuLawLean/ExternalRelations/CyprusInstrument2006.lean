import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EC) No 389/2006: financial support for the Turkish Cypriot community

Source: Council Regulation (EC) No 389/2006 of 27 February 2006 establishing an instrument of
financial support for encouraging the economic development of the Turkish Cypriot community and
amending Council Regulation (EC) No 2667/2000 on the European Agency for Reconstruction, OJ L 65,
7.3.2006, p. 5, <https://eur-lex.europa.eu/eli/reg/2006/389/oj>, text of CELEX 32006R0389
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/32006R0389>) on
18 December 2026. The act was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1(1): the assistance aims at the reunification of Cyprus by the economic development of
  the Turkish Cypriot community; Art. 1(2): the beneficiaries; Art. 1(3): no recognition of any
  public authority in the areas other than the Government of the Republic of Cyprus.
* Art. 2: six supporting objectives, from social and economic development to preparation for
  the acquis.
* Art. 3(3): the committee gives its opinion on financing decisions in excess of EUR 5 million;
  amendments not exceeding 15 % of the financial envelope need no opinion; Art. 3(4): the
  committee is informed no later than one week after the decision.
* Art. 4: the types of assistance (contracts, grants, loans, guarantees) recorded.
* Art. 5(1): individual legal commitments concluded no later than three years following the
  budgetary commitment.
* Art. 6: the amendment of Regulation 2667/2000 entrusting the Agency with the implementation.
* Art. 7(2): a draft financing decision that might affect property rights goes to the committee
  two months before the decision.
* Art. 8: protection of the Community's financial interests (recorded).
* Art. 9(1): participation open to persons of Member States, the EEA and candidate countries.
* Art. 10: an annual report (recorded).
* Art. 11: in the event of a settlement, the Council decides unanimously on adaptations.
* Art. 12: entry into force on the third day following publication.

Assumptions and readings:
* Amounts are kept in cents (EUR 5 million is 500 000 000).
* The 15 % amendment rule is modelled by cross-multiplication.
* The third-day period is a Regulation (EEC, Euratom) No 1182/71 period.
-/

namespace EuLaw.ExternalRelations.CyprusInstrument2006

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: beneficiaries and recognition -/

/-- Art. 1(3): the only recognised authority.
-/
def recognisedAuthorities : List String := ["Government of the Republic of Cyprus"]

theorem recognisedAuthorities_count : recognisedAuthorities.length = 1 := rfl

/-- Art. 1(3): any recognised authority is the Government of the Republic of Cyprus.
-/
theorem only_government_recognised (a : String) (h : a ∈ recognisedAuthorities) :
    a = "Government of the Republic of Cyprus" := by
  simpa [recognisedAuthorities] using h

/-- Art. 1(2): a sample of the beneficiaries.
-/
def beneficiarySample : List String :=
  ["local bodies", "cooperatives", "civil society", "non-governmental organisations",
   "natural and legal persons"]

theorem beneficiaries_distinct : beneficiarySample.eraseDups.length = 5 := by decide

/-! ## Art. 2: the objectives -/

/-- Art. 2: the six objectives, by short name.
-/
inductive Objective where
  | socioEconomicDevelopment
  | infrastructure
  | reconciliation
  | closerToUnion
  | legalTexts
  | acquisPreparation
  deriving DecidableEq, Repr

/-- Art. 2: the six objectives.
-/
def objectives : List Objective :=
  [.socioEconomicDevelopment, .infrastructure, .reconciliation, .closerToUnion, .legalTexts,
   .acquisPreparation]

theorem objectives_count : objectives.length = 6 := rfl

theorem objectives_distinct : objectives.eraseDups.length = 6 := by decide

/-! ## Art. 3: the committee thresholds -/

/-- Art. 3(3): the opinion threshold, in cents (EUR 5 million).
-/
def opinionThresholdCents : Nat := 500000000

/-- Art. 3(3): the committee needs to give an opinion only above the threshold.
-/
def needsOpinion (amountCents : Nat) : Bool :=
  decide (opinionThresholdCents < amountCents)

theorem at_threshold_no_opinion : needsOpinion 500000000 = false := by decide

theorem above_threshold_opinion : needsOpinion 500000001 = true := by decide

/-- Art. 3(3): an amendment within 15 % of the envelope.
-/
def withinAmendmentLimit (amendment envelope : Nat) : Bool :=
  decide (100 * amendment ≤ 15 * envelope)

theorem exactly_fifteen_percent : withinAmendmentLimit 150 1000 = true := by decide

theorem above_fifteen_percent : withinAmendmentLimit 151 1000 = false := by decide

/-- Art. 3(4): the committee is informed within one week, a Reg 1182/71 period.
-/
def informationDeadline (decided : Date) : Nat :=
  periodEnd [] decided (.days 7)

theorem information_not_before_seven_days (d : Date) :
    d.toDays + 7 ≤ informationDeadline d :=
  days_le_periodEnd [] d 7

/-! ## Art. 5 and Art. 7: the commitment periods -/

/-- Art. 5(1): the legal commitments are concluded within three years.
-/
def commitmentsMonths : Nat := 12 * 3

/-- Art. 5(1): the three years are 36 months.
-/
theorem commitments_thirty_six_months : commitmentsMonths = 36 := rfl

/-- Art. 5(1): the deadline for a budgetary commitment on `d`.
-/
def commitmentDeadline (d : Date) : Date :=
  d.addMonths commitmentsMonths

/-- Art. 7(2): two months before a 1 July 2006 decision is 1 May 2006.
-/
theorem two_months_before : (⟨2006, 5, 1⟩ : Date).addMonths 2 = ⟨2006, 7, 1⟩ := by
  decide

/-! ## Art. 9: participation -/

/-- Art. 9(1): the three groups of eligible persons.
-/
def eligibleGroups : List String := ["Member States", "EEA", "candidate countries"]

theorem eligibleGroups_count : eligibleGroups.length = 3 := rfl

theorem eligibleGroups_distinct : eligibleGroups.eraseDups.length = 3 := by decide

/-! ## Art. 11: the settlement procedure -/

/-- The Council decision rules.
-/
inductive DecisionRule where
  | qualifiedMajority
  | unanimity
  deriving DecidableEq, Repr

/-- Art. 11: an adaptation after a settlement is decided unanimously.
-/
def settlementRule : DecisionRule := .unanimity

theorem settlement_needs_unanimity : settlementRule = .unanimity := rfl

/-! ## Art. 12: entry into force -/

/-- Publication date, from the OJ header ("7.3.2006"). -/
def publicationDate : Date := ⟨2006, 3, 7⟩

/-- Art. 12: the third-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 3)

/-- Art. 12: the period never ends before the third day.
-/
theorem entry_not_before_third_day : publicationDate.toDays + 3 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 3

/-- Adoption date, from the title ("27 February 2006"). -/
def adoptionDate : Date := ⟨2006, 2, 27⟩

/-- Art. 12: entry into force comes after adoption.
-/
theorem entry_after_adoption : adoptionDate.toDays < entryDay := by
  decide

end EuLaw.ExternalRelations.CyprusInstrument2006
