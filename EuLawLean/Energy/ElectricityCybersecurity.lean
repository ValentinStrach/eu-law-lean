import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Voting
import EuLawLean.Energy.CACM
import EuLawLean.Digital.NIS2

/-!
# Commission Delegated Regulation (EU) 2024/1366: network code on cybersecurity aspects of
# cross-border electricity flows (NCCS)

Commission Delegated Regulation (EU) 2024/1366 of 11 March 2024 supplementing Regulation (EU)
2019/943 of the European Parliament and of the Council by establishing a network code on
sector-specific rules for cybersecurity aspects of cross-border electricity flows, OJ L,
2024/1366, 24.5.2024 (ELI: <http://data.europa.eu/eli/reg_del/2024/1366/oj>, CELEX 32024R1366).

## Version used

Consolidated version 02024R1366-20250914, read on EUR-Lex (status "In force"). It lists
Commission Delegated Regulation (EU) 2025/1759 of 19 June 2025 (OJ L, 2025/1759, 25.8.2025),
which corrects certain language versions only (its Article 1 "does not concern the English
language"), and the corrigendum OJ L 90383, 19.5.2026 (C1). A sentence comparison with the
original English text found only the C1 corrections: Art. 7(3)
now speaks of plans "listed in Article 6(3)" (originally 6(2)), Art. 24(7) refers to "Article 27
point (3)" (originally "(c)"), Art. 23(4) adds "Without prejudice to Article 12(4) and
Article 47(4)", and Art. 21(1) is recast. The Regulation has 49 articles and no annex.

## Checked figures and rules

* Art. 49: entry into force on the twentieth day following publication (24 May 2024), that is
  13 June 2024. The fixed dates of the Regulation are counted from that day: 13 December 2024
  (Arts. 4(1), 48(4)) is six months later, 13 March 2025 (Arts. 18(1), 48(3)) nine months,
  13 June 2025 (Arts. 12(3), 13(1), 37(8), 47(7), 48(6)) twelve months, 13 June 2026
  (Art. 37(9)) two years, 13 June 2028 (Art. 24(6)) four years and 13 June 2031 (Art. 22(1))
  seven years.
* Art. 2(1): the Regulation applies to eleven kinds of entity, only once identified as
  high-impact or critical-impact under Art. 24; Art. 2(3) adds entities not established in the
  Union identified under Art. 24(2).
* Art. 3(7), (24) and Art. 26(4)(c)(ii): a process is critical-impact (high-impact) if its
  electricity cybersecurity impact index (ECII) is above the critical-impact (high-impact)
  threshold; Art. 26(4)(c)(iii): the critical-impact (high-impact) assets are those needed for
  those processes; Art. 3(6), (27), 28(2), (3) and 29(6): minimum controls in the high-impact
  perimeter, advanced controls in the critical-impact perimeter.
* Art. 24(3), (4): additional entities of a group at risk of simultaneous attack, if the ECII
  aggregated over the group is above the threshold; their processes then take the group class.
* Art. 7: TSO qualified majority of 55 % of the Member States and 65 % of the Union population,
  blocking minority of at least four Member States (Art. 7(1), (2)); for regional plans in
  regions of more than five Member States, 72 % of the Member States concerned and 65 % of the
  population of the area, blocking minority of more than 35 % of the population plus one Member
  State (Art. 7(3), (4)). These are exactly the CACM rules (Regulation 2015/1222 Art. 9(2), (3)),
  and the CACM definitions are reused.
* Art. 8: ACER opinion on joint NRA request within six months (8(3)); decision within six months
  of receipt by the last competent authority (8(5)) or of ACER's opinion (8(6)); amended proposal
  and decision within two months each (8(7)); review at least every three years (8(11)).
  Art. 6(5): EU DSO entity opinion until three weeks before the submission deadline. Art. 9(1):
  consultation of not less than one month.
* Risk assessment cycle: methodologies by 13 March 2025 (Art. 18(1)); Union-wide assessment
  within 9 months of their approval and every three years (19(1)); ACER opinion within three
  months (19(4)); final report notified within three months of the opinion (19(5));
  identification notified within nine months of the Union report and no later than 13 June 2028
  (24(6)). From that notification: representative within three months (15(1)); entity report and
  entity crisis plan within 12 months (27, 41(6)); cybersecurity management system within 24
  months (32(1)); Member State report within 21 months (20(2)); regional report within 30 months
  (21(2)); regional mitigation plan within 36 months and no later than 13 June 2031 (22(1));
  comprehensive report within 40 months (23(1)); each then every three years.
* Controls: proposal within 7 months of the first draft Union report (28(4), 29(1), 33(1),
  34(1)); amendments within 6 months of each regional report (29(2), 33(6), 34(3)); application
  within 12 months of approval (29(6)); supply chain controls for procurements starting six
  months after adoption (33(5)); derogation decided within three months, for at most three
  years, renewable (30(2)); critical-impact verification within 24 months of adoption, repeated
  at the latest 36 months after the first verification and every three years (31(1), (4));
  national verification at least yearly, full scope every three years (25(2)(e)).
* Reporting: classification scale with five levels, the two highest "high" and "critical"
  (37(8)); a cyber-attack is reportable from "high" (38(4)); entity report within four hours of
  becoming aware that it is reportable (38(3)); competent authority assessment, sharing and
  dissemination within 24 hours (37(1)(a), (d), (e)); CSIRT dissemination of cyber threats
  within four hours (37(5)); a live response of at least Scale 2 may count as the annual test
  (39(3)(d)).
* Crisis: ad hoc group if the cyber-related electricity crisis affects more than one Member State
  (40(1)); Union plan within 24 months of the Union report, national plans within 12 months of
  it (41(1), (2)); business continuity deficiencies corrected within 180 calendar days (41(15)).
* Exercises: entity exercise by 31 December of the year after the notification and every three
  years (43(1)); Member State alternative announced by 30 June of the preceding year and six
  months ahead, postponable by one year (43(2), (3)); regional exercises by 31 December 2029 and
  every three years, announced six months ahead, postponable by one year (44(1), (3), (5));
  templates by 31 December 2026 and 2027 (43(5), 44(6)).
* Transitional (Art. 48): provisional ECII by 13 October 2024, national legislation list by
  13 September 2024, provisional process list by 13 December 2024, provisional entity list four
  months after receipt of the ECII and at the latest 13 February 2025, notification by 13 March
  2025, provisional standards list by 13 June 2025.

## Assumptions

* Periods of months and days are computed with Regulation 1182/71 Art. 3 (the period runs from
  the day after the event; an end on a Saturday, Sunday or listed holiday moves to the next
  working day), as in `EuLaw.Energy.CACM`. Periods of hours use the Art. 3(1) rule of the NIS2
  model (`EuLaw.GDPR.Breach.hourPeriodEnd`): the hour of the event does not count. Times of day
  are minutes from an arbitrary origin.
* "Every three years thereafter" is read as successive periods of 36 months from the first
  deadline's event: the k-th cycle ends 36 k months after the first.
* "Above the threshold" (Art. 3(7), (24)) is strict. The ECII is a natural number scale and the
  critical-impact threshold is not below the high-impact threshold (not stated, but implied by
  "high disruption" and "critical disruption" in Art. 3(8), (26)). An entity's class is that of
  its most severe process (Art. 3(5), (23)) and is relevant only once identified by a competent
  authority (Art. 24). The aggregation method of Art. 24(3)(b) is not specified; the aggregated
  ECII is an input.
* Art. 28(2), (3): whether minimum controls also apply inside the critical-impact perimeter is
  not stated; the model only says which set is required in which perimeter.
* Art. 33(5): "procurement processes ... that starts six months after the adoption" is read as
  starting on or after the day six calendar months after adoption.
* Art. 7(3) does not say how TSOs of a region of five Member States or fewer decide on plans if
  they cannot agree; as in the CACM model, consensus (no vote against, at least one in favour) is
  assumed. The second sentence of Art. 7(3) still speaks of proposals "listed in Article 6(2)";
  it is read as concerning the plans of Art. 6(3) named in the first sentence.
* Art. 38(3) and NIS2: Art. 38(8) makes a NIS2 Art. 23 notification count as the Art. 38(3)
  report if it contains the information required; it does not change the four-hour time limit.
  The model assumes the moment of awareness is the same under both acts.
* Art. 41(15): "180 calendar days" is computed as a period of days under Regulation 1182/71.
* Art. 43(1): "the notification of critical-impact entities" is the Art. 24(6) notification.

Not modelled: the content of the methodologies, reports, controls, procurement recommendations
and plans (Arts. 18(2), 19(2), (3), 20(2)(a) to (e), 23(2), 26(3) to (6), 32(1)(a) to (l),
33(2), 35, 36); cost recovery (Art. 11); monitoring and benchmarking content (Arts. 12, 13);
cooperation duties (Arts. 5, 10, 16, 17); information protection beyond the consent rules
(Arts. 46, 47); the early alert capabilities (Art. 42); the content of exercise reports
(Art. 45(2) to (4)).
-/

namespace EuLaw.Energy.ElectricityCybersecurity

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.GDPR.Breach (hourPeriodEnd)

/-! ## Helpers on periods of months -/

/-- Helper: adding more months never gives an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    d.addMonths n ≤ d.addMonths m := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
  rcases Nat.eq_or_lt_of_le h with rfl | hlt
  · exact Nat.le_refl _
  · have h1 := Nat.min_le_left d.day
      (daysInMonth ((d.year * 12 + (d.month - 1) + n) / 12)
        ((d.year * 12 + (d.month - 1) + n) % 12 + 1))
    obtain ⟨_, _, _, _, h5⟩ := hd
    have h6 := daysInMonth_le d.year d.month
    simp only [Date.addMonths, Date.key]
    generalize d.year * 12 + (d.month - 1) = i at *
    generalize min d.day _ = a at *
    generalize min d.day _ = b
    omega

/-- Helper: a period of more months (one or more) never ends earlier (Regulation 1182/71
    Art. 3(2)(c), (4), (5)). -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {n m : Nat}
    (hn : 1 ≤ n) (h : n ≤ m) :
    periodEnd hol d (.months n) ≤ periodEnd hol d (.months m) := by
  have h1 := nextWorkingDay_mono hol (addMonths_le_addMonths hd h)
  unfold periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay, show (n ≥ 1) = True from propext ⟨fun _ =>
    trivial, fun _ => hn⟩, show (m ≥ 1) = True from propext ⟨fun _ => trivial, fun _ => by
    omega⟩, decide_true, ↓reduceIte]
  omega

/-- Day number at the end of a period of `n` months from `event` (Regulation 1182/71 Art. 3). -/
def monthsAfter (hol : List Date) (event : Date) (n : Nat) : Nat :=
  periodEnd hol event (.months n)

/-- Day number of a fixed date. -/
def dayOf (d : Date) : Nat := d.toDays

/-! ## Entry into force and fixed dates (Arts. 4, 12, 13, 18, 22, 24, 37, 43, 44, 47, 48, 49) -/

/-- Publication in the Official Journal (OJ L, 2024/1366, 24.5.2024), relevant for Art. 49. -/
def publication : Date := ⟨2024, 5, 24⟩

/-- Art. 49: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := ⟨2024, 6, 13⟩

/-- Art. 49 computed with the shared Official Journal rule (twentieth day following
    publication, Art. 297(2) TFEU). -/
theorem entryIntoForce_eq :
    Institutions.OfficialJournal.entryIntoForce publication none = entryIntoForce := by
  decide

/-- Art. 4(1): competent authority designated by 13 December 2024; Art. 48(4): provisional list
    of Union-wide high-impact and critical-impact processes by the same date. -/
def competentAuthorityDeadline : Date := ⟨2024, 12, 13⟩

/-- Art. 18(1): proposal for the cybersecurity risk assessment methodologies by 13 March 2025;
    Art. 48(3): notification of the provisional list of entities by the same date. -/
def methodologyProposalDeadline : Date := ⟨2025, 3, 13⟩

/-- Art. 37(8): cyber-attack classification scale methodology by 13 June 2025; also Art. 12(3)
    (optional ACER guidance), Art. 13(1) (benchmarking guide), Art. 47(7) (ACER information
    exchange guidelines) and Art. 48(6) (provisional list of standards). -/
def oneYearDeadline : Date := ⟨2025, 6, 13⟩

/-- Art. 37(9): feasibility study on a common information sharing tool by 13 June 2026. -/
def feasibilityStudyDeadline : Date := ⟨2026, 6, 13⟩

/-- Art. 24(6): the identification is notified in any case no later than 13 June 2028. -/
def identificationLongstop : Date := ⟨2028, 6, 13⟩

/-- Art. 22(1): the first regional mitigation plans are due no later than 13 June 2031. -/
def mitigationPlanLongstop : Date := ⟨2031, 6, 13⟩

/-- Art. 48(5): list of national legislation by 13 September 2024. -/
def nationalLegislationListDeadline : Date := ⟨2024, 9, 13⟩

/-- Art. 48(2): recommendation for a provisional ECII by 13 October 2024. -/
def provisionalEciiDeadline : Date := ⟨2024, 10, 13⟩

/-- Art. 48(3): provisional list of high-impact and critical-impact entities at the latest by
    13 February 2025. -/
def provisionalListLongstop : Date := ⟨2025, 2, 13⟩

/-- Art. 43(5): first exercise scenario template for entity and Member State exercises by
    31 December 2026. -/
def entityTemplateDeadline : Date := ⟨2026, 12, 31⟩

/-- Art. 44(6): first exercise template for regional exercises by 31 December 2027. -/
def regionalTemplateDeadline : Date := ⟨2027, 12, 31⟩

/-- Art. 44(1): first regional or cross-regional exercise by 31 December 2029. -/
def firstRegionalExercise : Date := ⟨2029, 12, 31⟩

/-- Arts. 4(1), 18(1), 22(1), 24(6), 37(8), 37(9): every fixed 13th-of-the-month date is a whole
    number of months after the entry into force (6, 9, 12, 24, 48 and 84 months). -/
theorem fixed_dates_from_entryIntoForce :
    entryIntoForce.addMonths 6 = competentAuthorityDeadline ∧
    entryIntoForce.addMonths 9 = methodologyProposalDeadline ∧
    entryIntoForce.addMonths 12 = oneYearDeadline ∧
    entryIntoForce.addMonths 24 = feasibilityStudyDeadline ∧
    entryIntoForce.addMonths 48 = identificationLongstop ∧
    entryIntoForce.addMonths 84 = mitigationPlanLongstop := by
  decide

/-- Arts. 22(1) and 24(6): the 2031 longstop is exactly 36 months after the 2028 longstop, the
    length of the period of Art. 22(1) itself. -/
theorem mitigation_longstop_is_36_months :
    identificationLongstop.addMonths 36 = mitigationPlanLongstop := by
  decide

/-- Art. 48: the transitional steps are in chronological order: national legislation list,
    provisional ECII, process list, entity list, notification, standards list. -/
theorem transitional_in_order :
    nationalLegislationListDeadline < provisionalEciiDeadline ∧
    provisionalEciiDeadline < competentAuthorityDeadline ∧
    competentAuthorityDeadline < provisionalListLongstop ∧
    provisionalListLongstop < methodologyProposalDeadline ∧
    methodologyProposalDeadline < oneYearDeadline := by
  decide

/-- Art. 48(3): the provisional list of entities is due four months after receipt of the
    recommended provisional ECII, or at the latest by 13 February 2025. -/
def provisionalListDeadline (hol : List Date) (eciiReceived : Date) : Nat :=
  min (monthsAfter hol eciiReceived 4) (dayOf provisionalListLongstop)

/-- Art. 48(3): the provisional list is never due after 13 February 2025. -/
theorem provisionalList_le_longstop (hol : List Date) (r : Date) :
    provisionalListDeadline hol r ≤ dayOf provisionalListLongstop :=
  Nat.min_le_right _ _

/-- Art. 14(1): agreements with third-country TSOs, endeavoured within 18 months after the entry
    into force. -/
def thirdCountryAgreementDeadline (hol : List Date) : Nat := monthsAfter hol entryIntoForce 18

/-- Art. 12(2): ACER's k-th implementation report (k = 0 first), at least every three years
    after the entry into force. -/
def acerReportDue (hol : List Date) (k : Nat) : Nat := monthsAfter hol entryIntoForce (36 * (k + 1))

/-- Art. 13(2): NRA benchmarking analysis within 12 months after the benchmarking guide. -/
def benchmarkingAnalysisDeadline (hol : List Date) (guide : Date) : Nat := monthsAfter hol guide 12

/-! ## Scope and entities (Arts. 2, 3, 24) -/

/-- Art. 2(1): kinds of entity to whose activities the Regulation may apply. -/
inductive EntityKind where
  /-- Art. 2(1)(a): electricity undertaking (Art. 2(57) of Directive (EU) 2019/944). -/
  | electricityUndertaking
  /-- Art. 2(1)(b): nominated electricity market operator (NEMO). -/
  | nemo
  /-- Art. 2(1)(c): organised market place arranging transactions on products relevant to
      cross-border electricity flows. -/
  | organisedMarket
  /-- Art. 2(1)(d): critical ICT service provider (Art. 3(9)). -/
  | criticalIctProvider
  /-- Art. 2(1)(e): the ENTSO for Electricity. -/
  | entsoE
  /-- Art. 2(1)(f): the EU DSO entity. -/
  | euDsoEntity
  /-- Art. 2(1)(g): balancing responsible party. -/
  | balancingResponsibleParty
  /-- Art. 2(1)(h): operator of recharging points (Annex I to Directive (EU) 2022/2555). -/
  | rechargingOperator
  /-- Art. 2(1)(i): regional coordination centre. -/
  | regionalCoordinationCentre
  /-- Art. 2(1)(j): managed security service provider (Art. 6(40) of Directive 2022/2555). -/
  | managedSecurityProvider
  /-- Art. 2(1)(k): other entity or third party with delegated or assigned responsibilities. -/
  | delegate
  deriving DecidableEq, Repr

/-- Arts. 3(5), (7), (23), (24): impact class of a process, asset or entity. -/
inductive Impact where
  /-- Neither high-impact nor critical-impact. -/
  | low
  /-- High-impact (Art. 3(23) to (27)). -/
  | high
  /-- Critical-impact (Art. 3(4) to (8)). -/
  | critical
  deriving DecidableEq, Repr

/-- Ordering of the impact classes (helper for Arts. 3 and 26(4)(c)). -/
def Impact.rank : Impact → Nat
  | .low => 0
  | .high => 1
  | .critical => 2

/-- The more severe of two classes (helper for Arts. 3(5), (23) and 26(4)(c)(iii)). -/
def Impact.max (a b : Impact) : Impact := if a.rank ≥ b.rank then a else b

/-- Art. 19(3)(b): the high-impact and critical-impact thresholds of the ECII set in the
    Union-wide cybersecurity risk assessment report. -/
structure Thresholds where
  /-- Art. 3(26): high-impact threshold. -/
  high : Nat
  /-- Art. 3(8): critical-impact threshold. -/
  critical : Nat
  deriving DecidableEq, Repr

/-- Assumption (module docstring): the critical-impact threshold is not below the high-impact
    threshold (Art. 3(8), (26)). -/
def Thresholds.Ordered (t : Thresholds) : Prop := t.high ≤ t.critical

/-- Arts. 3(7), (24) and 26(4)(c)(ii): a process is critical-impact if its ECII is above the
    critical-impact threshold, high-impact if above the high-impact threshold. -/
def classify (t : Thresholds) (ecii : Nat) : Impact :=
  if ecii > t.critical then .critical else if ecii > t.high then .high else .low

/-- Art. 3(7), (24): with ordered thresholds, a critical-impact process is also above the
    high-impact threshold. -/
theorem critical_above_high (t : Thresholds) (ht : t.Ordered) (e : Nat)
    (h : classify t e = .critical) : e > t.high := by
  unfold classify at h
  unfold Thresholds.Ordered at ht
  split at h
  · omega
  · split at h <;> cases h

/-- Art. 3(7), (24): a process at or below the high-impact threshold is neither high-impact nor
    critical-impact, whatever the critical-impact threshold, if the thresholds are ordered. -/
theorem low_at_or_below_high (t : Thresholds) (ht : t.Ordered) (e : Nat) (h : e ≤ t.high) :
    classify t e = .low := by
  unfold Thresholds.Ordered at ht
  have h1 : ¬ e > t.critical := by omega
  have h2 : ¬ e > t.high := by omega
  simp [classify, h1, h2]

/-- Arts. 3(7), (24): a higher ECII never gives a lower class. -/
theorem classify_mono (t : Thresholds) {a b : Nat} (h : a ≤ b) :
    (classify t a).rank ≤ (classify t b).rank := by
  unfold classify
  repeat' split
  all_goals (simp only [Impact.rank]; try omega)

/-- Facts about an entity for Arts. 2 and 24. -/
structure Entity where
  /-- Art. 2(1): kind of entity. -/
  kind : EntityKind
  /-- Art. 2(3), 15: established in the Union. -/
  established : Bool := true
  /-- Art. 2(3), 24(2): delivers services to entities in the Union (for entities not established
      in the Union). -/
  servesUnion : Bool := true
  /-- Arts. 24(1), 26(4)(c)(i): the ECII of each of its business processes. For an entity
      identified under Art. 24(3), the ECII aggregated over the group (Art. 24(4)). -/
  processEcii : List Nat
  /-- Art. 24(1), (2), (6): identified and notified by a competent authority. -/
  identified : Bool
  deriving Repr

/-- Arts. 3(5), (23): the class of the most severe process carried out by the entity. -/
def Entity.processClass (t : Thresholds) (e : Entity) : Impact :=
  e.processEcii.foldr (fun x acc => (classify t x).max acc) .low

/-- Arts. 3(5), (23) and 24: the entity's class, relevant only once identified by a competent
    authority. -/
def Entity.impact (t : Thresholds) (e : Entity) : Impact :=
  if e.identified then e.processClass t else .low

/-- Art. 2(1), (3): the Regulation applies to the entity's activities. An entity not established
    in the Union must deliver services to entities in the Union (Art. 2(3), 24(2)). -/
def Entity.inScope (t : Thresholds) (e : Entity) : Bool :=
  e.impact t != .low && (e.established || e.servesUnion)

/-- Art. 2(1) chapeau: an entity that has not been identified under Art. 24 is outside the
    scope, whatever the ECII of its processes. -/
theorem unidentified_out_of_scope (t : Thresholds) (e : Entity) (h : e.identified = false) :
    e.inScope t = false := by
  simp [Entity.inScope, Entity.impact, h]

/-- Art. 3(5), (23): an entity with no process above the high-impact threshold is never in scope,
    even if identified. -/
theorem no_high_process_out_of_scope (t : Thresholds) (e : Entity)
    (h : ∀ x ∈ e.processEcii, classify t x = .low) : e.inScope t = false := by
  have key : ∀ l : List Nat, (∀ x ∈ l, classify t x = .low) →
      l.foldr (fun x acc => (classify t x).max acc) .low = .low := by
    intro l hl
    induction l with
    | nil => rfl
    | cons x xs ih =>
      simp only [List.foldr_cons]
      rw [hl x (List.mem_cons_self), ih (fun y hy => hl y (List.mem_cons_of_mem _ hy))]
      rfl
  have : e.processClass t = .low := key _ h
  simp [Entity.inScope, Entity.impact, this]

/-- Art. 24(3): a competent authority may identify an additional entity if it belongs to a group
    at significant risk of simultaneous attack and the ECII aggregated over the group is above
    the high-impact (or critical-impact) threshold. -/
def additionalIdentificationPermitted (t : Thresholds) (simultaneousRisk : Bool)
    (groupEcii : Nat) : Bool :=
  simultaneousRisk && classify t groupEcii != .low

/-- Art. 24(4): the processes of entities identified under Art. 24(3) take the class of the ECII
    aggregated over the group. -/
def groupProcessClass (t : Thresholds) (groupEcii : Nat) : Impact := classify t groupEcii

/-- Art. 24(3)(a): without a significant risk of simultaneous attack, aggregation is never a
    ground for identification. -/
theorem no_aggregation_without_simultaneous_risk (t : Thresholds) (g : Nat) :
    additionalIdentificationPermitted t false g = false := rfl

/-- Art. 24(4): if the aggregated ECII is at least an entity's own ECII, the group class is never
    lower than the entity's own class. -/
theorem group_class_ge_own (t : Thresholds) {own g : Nat} (h : own ≤ g) :
    (classify t own).rank ≤ (groupProcessClass t g).rank :=
  classify_mono t h

/-! ## Assets, perimeters and controls (Arts. 26(4)(c), 28, 29) -/

/-- Art. 26(4)(c)(iii), (iv): an asset belongs to the perimeter of the most severe process it is
    needed for. -/
def assetClass (supported : List Impact) : Impact := supported.foldr Impact.max .low

/-- Art. 28(1)(a), (b): the two sets of cybersecurity controls. -/
inductive ControlSet where
  /-- Art. 28(1)(a), (2): minimum cybersecurity controls. -/
  | minimum
  /-- Art. 28(1)(b), (3): advanced cybersecurity controls. -/
  | advanced
  deriving DecidableEq, Repr

/-- Arts. 3(6), (27), 28(2), (3) and 29(6): the controls required for an asset of the given class
    (minimum in the high-impact perimeter, advanced in the critical-impact perimeter). -/
def requiredControls : Impact → Option ControlSet
  | .low => none
  | .high => some .minimum
  | .critical => some .advanced

/-- Art. 26(4)(c)(iii): an asset needed for a critical-impact process is in the critical-impact
    perimeter and needs the advanced controls, whatever else it supports. -/
theorem critical_asset_advanced (supported : List Impact) (h : Impact.critical ∈ supported) :
    requiredControls (assetClass supported) = some .advanced := by
  have key : ∀ l : List Impact, Impact.critical ∈ l → assetClass l = .critical := by
    intro l hl
    induction l with
    | nil => cases hl
    | cons x xs ih =>
      simp only [assetClass, List.foldr_cons] at *
      rcases List.mem_cons.mp hl with rfl | hm
      · cases (List.foldr Impact.max Impact.low xs) <;> rfl
      · rw [ih hm]; cases x <;> rfl
  rw [key supported h]; rfl

/-- Art. 28(2), (3): assets outside both perimeters need no controls under the Regulation. -/
theorem low_asset_no_controls : requiredControls (assetClass []) = none := rfl

/-- Arts. 28(4), 29(1), 33(1), 34(1): proposals for the minimum and advanced controls, the supply
    chain controls and the mapping matrix, within 7 months after submitting the first draft
    Union-wide report under Art. 19(4). -/
def controlsProposalDeadline (hol : List Date) (firstDraft : Date) : Nat :=
  monthsAfter hol firstDraft 7

/-- Arts. 29(2), 33(6), 34(3): proposed amendment within 6 months after each regional report
    (Art. 21(2)); Art. 35(2): summary of the procurement work programme to ACER within 6 months
    of the regional report. -/
def controlsAmendmentDeadline (hol : List Date) (regionalReport : Date) : Nat :=
  monthsAfter hol regionalReport 6

/-- Art. 29(6): identified entities apply the controls within 12 months after their approval
    under Art. 8(5) or each update under Art. 8(10). -/
def controlsApplicationDeadline (hol : List Date) (approval : Date) : Nat :=
  monthsAfter hol approval 12

/-- Art. 33(5): the supply chain controls apply to procurement processes starting six months
    after the adoption or update of the controls (read as: on or after that day). -/
def supplyChainControlsApply (adoption procurementStart : Date) : Bool :=
  decide (adoption.addMonths 6 ≤ procurementStart)

/-- Art. 33(4): the advanced supply chain controls (verification during procurement of
    critical-impact assets) concern critical-impact entities only. -/
def procurementVerificationRequired (entityClass : Impact) : Bool := entityClass == .critical

/-- Art. 33(5): a procurement started before the six months is not caught, however late. -/
theorem procurement_before_six_months (a p : Date) (h : p < a.addMonths 6) :
    supplyChainControlsApply a p = false := by
  simp only [supplyChainControlsApply, decide_eq_false_iff_not]
  intro h'
  exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)

/-! ## Derogations (Art. 30) -/

/-- Art. 30(1): grounds on which a derogation may be requested. -/
structure DerogationRequest where
  /-- Art. 30(1)(a): exceptional circumstances. -/
  exceptional : Bool
  /-- Art. 30(1)(a): demonstrated costs significantly exceeding the benefits. -/
  costsSignificantlyExceedBenefits : Bool
  /-- Art. 30(1)(b): entity-level risk treatment plan with alternative controls reaching a level
      acceptable under the Art. 26(3)(b) risk acceptance criteria. -/
  alternativeControlsAcceptable : Bool
  deriving DecidableEq, Repr

/-- Art. 30(1): the competent authority may grant a derogation on one of the two grounds. -/
def DerogationRequest.grantable (r : DerogationRequest) : Bool :=
  (r.exceptional && r.costsSignificantlyExceedBenefits) || r.alternativeControlsAcceptable

/-- Art. 30(2): decision within three months from the receipt of the request. -/
def derogationDecisionDeadline (hol : List Date) (received : Date) : Nat :=
  monthsAfter hol received 3

/-- Art. 30(2): a derogation lasts at most three years (renewal is a new grant). -/
def derogationDurationLawful (months : Nat) : Bool := months ≤ 36

/-- Art. 30(1)(a): costs exceeding benefits are not enough without exceptional circumstances. -/
theorem costs_alone_insufficient :
    DerogationRequest.grantable ⟨false, true, false⟩ = false := rfl

/-! ## Verification (Arts. 25, 29(3), 31) -/

/-- Art. 31(1), (2): verification of compliance concerns critical-impact entities only. -/
def verificationRequired (entityClass : Impact) : Bool := entityClass == .critical

/-- Art. 31(1): a critical-impact entity can demonstrate compliance no later than 24 months
    after the adoption of the controls and the mapping matrix and the establishment of the
    cybersecurity management system (the later event is given). -/
def firstVerificationDeadline (hol : List Date) (frameworkComplete : Date) : Nat :=
  monthsAfter hol frameworkComplete 24

/-- Art. 31(4): the verification is repeated at the latest 36 months after the end of the first
    verification, and every three years thereafter (k = 0 first repetition). -/
def repeatVerificationDue (hol : List Date) (firstEnded : Date) (k : Nat) : Nat :=
  monthsAfter hol firstEnded (36 * (k + 1))

/-- Art. 25(2)(e): in a national verification scheme, reviews at least once every year, full
    scope at least every three years. Inputs: months since the last review and since the last
    full-scope review. -/
def nationalSchemeCadenceOk (monthsSinceLast monthsSinceFull : Nat) : Bool :=
  monthsSinceLast ≤ 12 && monthsSinceFull ≤ 36

/-- Art. 25(2)(a): an auditor or peer reviewer must be independent and free of conflicts. -/
def verifierEligible (independent noConflict : Bool) : Bool := independent && noConflict

/-! ## Terms, conditions, methodologies and plans (Arts. 6 to 9) -/

/-- Art. 6(2), (3): the instruments developed by the TSOs. -/
inductive Instrument where
  /-- Art. 6(2)(a), 18(1): cybersecurity risk assessment methodologies. -/
  | methodologies
  /-- Art. 6(2)(b), 23: comprehensive cross-border electricity cybersecurity risk assessment
      report. -/
  | comprehensiveReport
  /-- Art. 6(2)(c), 29, 33, 34: minimum and advanced controls, supply chain controls, mapping
      matrix. -/
  | controls
  /-- Art. 6(2)(d), 35: cybersecurity procurement recommendation. -/
  | procurement
  /-- Art. 6(2)(e), 37(8): cyber-attack classification scale methodology. -/
  | classificationScale
  /-- Art. 6(3), 22: regional cybersecurity risk mitigation plan. -/
  | regionalPlan
  deriving DecidableEq, Repr

/-- Art. 6(2), (3): who approves. -/
inductive Approver where
  /-- Art. 6(2): all competent authorities. -/
  | allCompetentAuthorities
  /-- Art. 6(3): all competent authorities of the system operation region concerned. -/
  | regionCompetentAuthorities
  deriving DecidableEq, Repr

/-- Art. 6(2), (3): approving authorities for each instrument. -/
def Instrument.approver : Instrument → Approver
  | .regionalPlan => .regionCompetentAuthorities
  | _ => .allCompetentAuthorities

/-- Art. 7(1), (2): Union-level TSO qualified majority on Art. 6(2) proposals, identical to the
    CACM rule (Regulation 2015/1222 Art. 9(2)). The ballot gives one vote per Member State
    (Art. 7(5)); `unionPop` is the Union population. -/
def unionQualifiedMajority (b : Institutions.Ballot) (unionPop : Nat) : Bool :=
  CACM.unionQualifiedMajority b unionPop

/-- Art. 7(3), (4): TSO decision on a regional plan: consensus, or failing agreement in a region
    of more than five Member States the regional qualified majority (72 % of the Member States,
    65 % of the population, blocking minority over 35 % of the population plus one). -/
def regionalPlanDecision (b : Institutions.Ballot) : Bool :=
  CACM.consensus b || (Institutions.members b > 5 && CACM.regionalQualifiedMajority b)

/-- Art. 7(3), (4) coincide with CACM Art. 9(3) for a non-excepted proposal. -/
theorem regionalPlanDecision_eq_cacm (b : Institutions.Ballot) :
    regionalPlanDecision b = CACM.regionalTsoDecision b false := by
  simp [regionalPlanDecision, CACM.regionalTsoDecision]

/-- Art. 7(2): fewer than four Member States not in favour always give a qualified majority. -/
theorem union_deemed_attained (b : Institutions.Ballot) (p : Nat)
    (h : Institutions.members b - Institutions.yesCount b < 4) :
    unionQualifiedMajority b p = true :=
  CACM.union_no_blocking_minority b p h

/-- Art. 7(3): in a region of five Member States or fewer, without consensus no plan is adopted
    by the TSOs (assumption: consensus required there). -/
theorem small_region_consensus (b : Institutions.Ballot) (h : Institutions.members b ≤ 5)
    (hc : CACM.consensus b = false) : regionalPlanDecision b = false := by
  rw [regionalPlanDecision_eq_cacm]
  exact CACM.small_region_needs_consensus b false h hc

/-- Art. 6(5): the EU DSO entity's reasoned opinion is in time if given at least three weeks
    before the submission deadline. -/
def dsoOpinionInTime (opinion submissionDeadline : Date) : Bool :=
  decide (opinion.toDays + 21 ≤ submissionDeadline.toDays)

/-- Art. 9(1): consultation of not less than one month (as CACM Art. 12(1)). -/
def consultationLongEnough (start close : Date) : Bool := CACM.consultationLongEnough start close

/-- Art. 8(3): ACER's opinion, upon a joint request of the NRAs, within six months of receipt of
    the proposals. -/
def acerOpinionDeadline (hol : List Date) (received : Date) : Nat := monthsAfter hol received 6

/-- Art. 8(5): decision within six months following receipt by the last competent authority
    concerned (the CACM Art. 9(10) rule). -/
def decisionDeadline (hol : List Date) (firstReceipt : Date) (others : List Date) : Nat :=
  CACM.decisionDeadline hol firstReceipt others

/-- Art. 8(6): where ACER issues an opinion, decision within six months of its receipt. -/
def decisionAfterOpinionDeadline (hol : List Date) (opinionReceived : Date) : Nat :=
  monthsAfter hol opinionReceived 6

/-- Art. 8(7): amended proposal within two months of the request (as CACM Art. 9(12)). -/
def amendedProposalDeadline (hol : List Date) (request : Date) : Nat :=
  CACM.amendedProposalDeadline hol request

/-- Art. 8(7): decision on the amended proposal within two months of its submission. -/
def amendedDecisionDeadline (hol : List Date) (submission : Date) : Nat :=
  CACM.amendedDecisionDeadline hol submission

/-- Art. 8(3): ACER has six months for its opinion here, never less than the three months of
    CACM Art. 9(9). -/
theorem acer_opinion_longer_than_cacm (hol : List Date) (d : Date) (hd : d.Valid) :
    CACM.agencyOpinionDeadline hol d ≤ acerOpinionDeadline hol d := by
  unfold CACM.agencyOpinionDeadline acerOpinionDeadline monthsAfter
  exact periodEnd_months_mono hol hd (by decide) (by decide)

/-- Art. 8(11): review of each adopted instrument at least every three years after its first
    adoption (k = 0 first review). -/
def reviewDue (hol : List Date) (firstAdoption : Date) (k : Nat) : Nat :=
  monthsAfter hol firstAdoption (36 * (k + 1))

/-! ## The risk assessment cycle (Arts. 15, 18 to 24, 27, 32, 41) -/

/-- Art. 19(1): Union-wide assessment (k-th cycle, k = 0 first) within 9 months after the
    approval of the methodologies and every three years thereafter. -/
def unionAssessmentDue (hol : List Date) (methodologyApproval : Date) (k : Nat) : Nat :=
  monthsAfter hol methodologyApproval (9 + 36 * k)

/-- Art. 19(4): ACER's opinion on the draft Union-wide report within three months of receipt. -/
def unionReportOpinionDeadline (hol : List Date) (draftReceived : Date) : Nat :=
  monthsAfter hol draftReceived 3

/-- Art. 19(5): the final Union-wide report is notified within three months of receipt of
    ACER's opinion. -/
def unionReportNotificationDeadline (hol : List Date) (opinionReceived : Date) : Nat :=
  monthsAfter hol opinionReceived 3

/-- Art. 24(6): notification of the identified entities within nine months after the Union-wide
    report is notified, and in any case no later than 13 June 2028. -/
def identificationDeadline (hol : List Date) (unionReportNotified : Date) : Nat :=
  min (monthsAfter hol unionReportNotified 9) (dayOf identificationLongstop)

/-- Art. 24(6): the notification is never due after 13 June 2028. -/
theorem identification_le_longstop (hol : List Date) (u : Date) :
    identificationDeadline hol u ≤ dayOf identificationLongstop :=
  Nat.min_le_right _ _

/-- Steps that run from the Art. 24(6) notification of the high-impact and critical-impact
    entities. -/
inductive Milestone where
  /-- Art. 15(1): designation of a representative by an entity not established in the Union. -/
  | representative
  /-- Art. 27: entity report on its risk assessment to the competent authority. -/
  | entityReport
  /-- Art. 41(6): crisis management plan at entity level. -/
  | entityCrisisPlan
  /-- Art. 20(2): Member State cybersecurity risk assessment report. -/
  | memberStateReport
  /-- Art. 32(1): cybersecurity management system established. -/
  | managementSystem
  /-- Art. 21(2): regional cybersecurity risk assessment report. -/
  | regionalReport
  /-- Art. 22(1): regional cybersecurity risk mitigation plan. -/
  | mitigationPlan
  /-- Art. 23(1): comprehensive cross-border electricity cybersecurity risk assessment report. -/
  | comprehensiveReport
  deriving DecidableEq, Repr

/-- Arts. 15(1), 20(2), 21(2), 22(1), 23(1), 27, 32(1), 41(6): months after the notification. -/
def Milestone.months : Milestone → Nat
  | .representative => 3
  | .entityReport => 12
  | .entityCrisisPlan => 12
  | .memberStateReport => 21
  | .managementSystem => 24
  | .regionalReport => 30
  | .mitigationPlan => 36
  | .comprehensiveReport => 40

/-- Arts. 20(2), 21(2), 22(1), 23(1), 27, 32(1), 41(6): the step is repeated every three years
    (Art. 32(1): the management system is reviewed); Art. 15(1) is a one-off designation. -/
def Milestone.recurring : Milestone → Bool
  | .representative => false
  | _ => true

/-- Deadline (day number) of the k-th occurrence of a milestone (k = 0 first) for a notification
    on `notified`. Art. 22(1): the mitigation plan is due in any case by 13 June 2031 for the
    first cycle. -/
def milestoneDue (hol : List Date) (notified : Date) (m : Milestone) (k : Nat) : Nat :=
  let d := monthsAfter hol notified (m.months + 36 * k)
  if m = .mitigationPlan ∧ k = 0 then min d (dayOf mitigationPlanLongstop) else d

/-- Arts. 20(2), 21(3), 23(2), 27: the cycle runs bottom up in its first round: entity reports,
    Member State report, regional report, comprehensive report, each due no earlier than the
    previous one. -/
theorem first_cycle_bottom_up (hol : List Date) (n : Date) (hn : n.Valid) :
    milestoneDue hol n .entityReport 0 ≤ milestoneDue hol n .memberStateReport 0 ∧
    milestoneDue hol n .memberStateReport 0 ≤ milestoneDue hol n .regionalReport 0 ∧
    milestoneDue hol n .regionalReport 0 ≤ milestoneDue hol n .comprehensiveReport 0 := by
  simp only [milestoneDue, Milestone.months, monthsAfter]
  refine ⟨?_, ?_, ?_⟩ <;> simp <;> exact periodEnd_months_mono hol hn (by omega) (by omega)

/-- Art. 22(1): the regional mitigation plan is due after the regional report it builds on,
    unless the 2031 longstop cuts the period short. -/
theorem mitigationPlan_after_regionalReport (hol : List Date) (n : Date) (hn : n.Valid)
    (h : monthsAfter hol n 36 ≤ dayOf mitigationPlanLongstop) :
    milestoneDue hol n .regionalReport 0 ≤ milestoneDue hol n .mitigationPlan 0 := by
  unfold milestoneDue
  simp only [Milestone.months, Nat.mul_zero, Nat.add_zero]
  simp
  rw [Nat.min_eq_left h]
  exact periodEnd_months_mono hol hn (by omega) (by omega)

/-- Art. 22(1): the first mitigation plan is never due after 13 June 2031. -/
theorem mitigationPlan_le_longstop (hol : List Date) (n : Date) :
    milestoneDue hol n .mitigationPlan 0 ≤ dayOf mitigationPlanLongstop := by
  simp [milestoneDue]
  exact Nat.min_le_right _ _

/-- Art. 15(3), (6): an entity not established in the Union falls under the jurisdiction of the
    Member State of its representative, which is not an establishment. With no representative,
    every Member State where it provides services may act (Art. 15(5)). -/
def jurisdictions (representativeState : Option Nat) (servedStates : List Nat) : List Nat :=
  match representativeState with
  | some s => [s]
  | none => servedStates

/-- Art. 15(3): the representative must be established in a Member State where the entity offers
    its services. -/
def representativeLocationLawful (representativeState : Nat) (servedStates : List Nat) : Bool :=
  servedStates.contains representativeState

/-! ## Cyber-attack reporting and information sharing (Arts. 37, 38, 39) -/

/-- Art. 37(8): the five levels of gravity of the cyber-attack classification scale; the two
    highest are "high" and "critical". -/
inductive Gravity where
  /-- Art. 37(8): level 1 (lowest). -/
  | scale1
  /-- Art. 37(8): level 2. -/
  | scale2
  /-- Art. 37(8): level 3. -/
  | scale3
  /-- Art. 37(8): level 4, "high". -/
  | high
  /-- Art. 37(8): level 5, "critical". -/
  | critical
  deriving DecidableEq, Repr

/-- Art. 37(8): the level number, 1 to 5. -/
def Gravity.level : Gravity → Nat
  | .scale1 => 1
  | .scale2 => 2
  | .scale3 => 3
  | .high => 4
  | .critical => 5

/-- Art. 38(4): a cyber-attack is reportable if assessed from "high" to "critical". -/
def reportable (g : Gravity) : Bool := g.level ≥ 4

/-- Art. 39(3)(d): a live response to a cyber-attack of at least Scale 2 with a cybersecurity
    root cause may serve as the annual test of the cyber-attack management procedures. -/
def liveResponseCountsAsTest (g : Gravity) (cyberRootCause : Bool) : Bool :=
  g.level ≥ 2 && cyberRootCause

/-- Art. 38(4): exactly the two highest of the five levels are reportable. -/
theorem reportable_iff (g : Gravity) : reportable g = true ↔ g = .high ∨ g = .critical := by
  cases g <;> decide

/-- Art. 38(3): the entity shares a reportable cyber-attack with its CSIRT and competent
    authority no later than four hours of becoming aware that it is reportable (minute `t`). -/
def entityReportDeadline (awareReportable : Nat) : Nat := hourPeriodEnd 4 awareReportable

/-- Art. 37(1)(a), (d), (e): the competent authority assesses the confidentiality and informs the
    entity, shares with the single points of contact, CSIRTs and other competent authorities, and
    disseminates to the high-impact and critical-impact entities of its Member State, each no
    later than 24 hours after receipt. -/
def authorityDeadline (received : Nat) : Nat := hourPeriodEnd 24 received

/-- Art. 37(5): a CSIRT disseminates cyber threat information no later than four hours after
    receiving it. -/
def csirtThreatDeadline (received : Nat) : Nat := hourPeriodEnd 4 received

/-- Art. 38(6): a cyber threat is reportable (if it may have a cross-border effect) when at least
    one of the three conditions is met. -/
def threatReportable (crossBorder usefulForOthers indicators contextualisable : Bool) : Bool :=
  crossBorder && (usefulForOthers || indicators || contextualisable)

/-- Arts. 37(1), 38(3): if the entity reports at the last moment and the authority disseminates
    at the last moment, the other entities are informed within 30 hours of the entity's awareness
    (4 + 24 hours plus at most one partial hour at each step, Regulation 1182/71 Art. 3(1)). -/
theorem chain_within_30_hours (t r : Nat) (hr : r < entityReportDeadline t) :
    authorityDeadline r ≤ t + 30 * 60 := by
  unfold authorityDeadline entityReportDeadline hourPeriodEnd at *
  omega

/-- Art. 38(3) and NIS2 Art. 23(4)(a): for the same moment of awareness, the four-hour report is
    due before the NIS2 early warning. -/
theorem four_hours_before_nis2_early_warning (t : Nat) :
    entityReportDeadline t < Digital.NIS2.earlyWarningDeadline ⟨t, false⟩ := by
  simp [entityReportDeadline, Digital.NIS2.earlyWarningDeadline, hourPeriodEnd]

/-- Art. 38(8): a NIS2 Art. 23 notification containing the Art. 38(3) information counts as the
    Art. 38(3) report; it is in time if it is sent before the four-hour deadline. -/
def nis2NotificationSatisfies38_3 (containsInfo : Bool) (awareReportable sentAt : Nat) : Bool :=
  containsInfo && decide (sentAt < entityReportDeadline awareReportable)

/-- Art. 38(8) does not extend the four-hour limit: an early warning sent in time under NIS2,
    20 hours after awareness, is late under Art. 38(3). -/
theorem nis2_in_time_but_late_here (t : Nat) :
    Digital.NIS2.inTime (Digital.NIS2.earlyWarningDeadline ⟨t, false⟩) (t + 20 * 60) = true ∧
    nis2NotificationSatisfies38_3 true t (t + 20 * 60) = false := by
  unfold Digital.NIS2.inTime Digital.NIS2.earlyWarningDeadline nis2NotificationSatisfies38_3
    entityReportDeadline hourPeriodEnd
  constructor
  · exact decide_eq_true (by simp only; omega)
  · simp only [Bool.true_and, decide_eq_false_iff_not]; omega

/-- Art. 2(1)(a), (b), (h), (j) and Art. 3(19): kinds of entity that Directive (EU) 2022/2555
    lists itself in Annex I (point 1(a), electricity: electricity undertakings, NEMOs, operators
    of recharging points; point 9, ICT service management: managed security service providers),
    as types of the NIS2 model. The other kinds have no direct NIS2 Annex I type. -/
def nis2Type : EntityKind → Option Digital.NIS2.EntityType
  | .electricityUndertaking | .nemo | .rechargingOperator => some (.annexI .energy)
  | .managedSecurityProvider => some (.annexI .ictServiceManagement)
  | _ => none

/-! ## Crisis management and business continuity (Arts. 40, 41) -/

/-- Art. 40(1): an ad hoc cross-border crisis coordination group is created when an electricity
    crisis is related to a cyber-attack with an impact on more than one Member State. -/
def adHocGroupRequired (relatedToCyberAttack : Bool) (memberStatesAffected : Nat) : Bool :=
  relatedToCyberAttack && memberStatesAffected > 1

/-- Art. 41(1): Union-level crisis management and response plan within 24 months after the
    notification of the Union-wide report to ACER. -/
def unionCrisisPlanDeadline (hol : List Date) (unionReportToAcer : Date) : Nat :=
  monthsAfter hol unionReportToAcer 24

/-- Art. 41(2): national plans within 12 months after the Union-level plan. -/
def nationalCrisisPlanDeadline (hol : List Date) (unionPlan : Date) : Nat :=
  monthsAfter hol unionPlan 12

/-- Art. 41(3): the NIS2 national large-scale incident plan (Art. 9(4) of Directive 2022/2555)
    counts as the national plan if it covers cross-border electricity flows. -/
def nis2NationalPlanCounts (coversElectricityFlows : Bool) : Bool := coversElectricityFlows

/-- Art. 41(6), (7): the NIS2 Art. 21(2)(c) crisis measures count as the entity plan only if they
    contain the three elements of Art. 41(6)(a) to (c). -/
def nis2EntityPlanCounts (declarationRules roles contacts : Bool) : Bool :=
  declarationRules && roles && contacts

/-- Art. 41(13): business continuity plans tested at least once every three years (input:
    months since the last test) or after major changes in a critical-impact process. -/
def continuityTestDue (monthsSinceLast : Nat) (majorChange : Bool) : Bool :=
  monthsSinceLast ≥ 36 || majorChange

/-- Art. 41(15): deficiencies found by a test are corrected within 180 calendar days. -/
def deficiencyCorrectionDeadline (hol : List Date) (test : Date) : Nat :=
  periodEnd hol test (.days 180)

/-- Art. 41(16): reasons for a correction not made within 180 days go into the Art. 27 report. -/
def reasonsInReportRequired (hol : List Date) (test : Date) (corrected : Option Date) : Bool :=
  match corrected with
  | none => true
  | some c => decide (deficiencyCorrectionDeadline hol test < c.toDays)

/-- Art. 41(15): the correction period is never shorter than 180 days. -/
theorem correction_at_least_180 (hol : List Date) (t : Date) :
    t.toDays + 180 ≤ deficiencyCorrectionDeadline hol t :=
  days_le_periodEnd hol t 180

/-! ## Cybersecurity exercises (Arts. 43, 44) -/

/-- Art. 43(1): the k-th entity exercise (k = 0 first) of a critical-impact entity, by
    31 December of the year after the notification and every three years thereafter. -/
def entityExerciseDue (notified : Date) (k : Nat) : Date := ⟨notified.year + 1 + 3 * k, 12, 31⟩

/-- Art. 43(2)(a): critical-impact entities are informed of a Member State exercise replacing the
    entity exercise by 30 June of the year preceding the entity exercise. -/
def memberStateExerciseNotice (entityExercise : Date) : Date := ⟨entityExercise.year - 1, 6, 30⟩

/-- Art. 43(3): the RP-NCA may postpone the Member State exercise by one year. -/
def memberStateExercisePostponed (entityExercise : Date) : Date :=
  ⟨entityExercise.year + 1, entityExercise.month, entityExercise.day⟩

/-- Art. 44(1): the k-th regional or cross-regional exercise (k = 0 first), by 31 December 2029
    and every three years; Art. 44(5): postponable by one year after a Union exercise. -/
def regionalExerciseDue (k : Nat) (postponed : Bool) : Date :=
  ⟨2029 + 3 * k + (if postponed then 1 else 0), 12, 31⟩

/-- Arts. 43(2)(b), 44(3): participants are informed at least six months before the exercise. -/
def exerciseNoticeInTime (notice exercise : Date) : Bool :=
  decide (notice.addMonths 6 ≤ exercise)

/-- Art. 44(4): the regional exercise obligation does not apply where the ENTSO for Electricity
    and the EU DSO entity take part in a Union or other mandatory exercise in the same perimeter
    in which all critical-impact entities of the region take part. -/
def regionalExerciseRequired (otherExercise allCriticalParticipate : Bool) : Bool :=
  !(otherExercise && allCriticalParticipate)

/-- Art. 43(1): the first entity exercise is always in a later calendar year than the
    notification. -/
theorem entity_exercise_later_year (n : Date) : n.year < (entityExerciseDue n 0).year := by
  simp [entityExerciseDue]

/-- Art. 44(4): without full participation of the critical-impact entities, the regional exercise
    stays mandatory. -/
theorem partial_participation_keeps_obligation (o : Bool) :
    regionalExerciseRequired o false = true := by
  cases o <;> rfl

/-! ## Information protection (Art. 46) -/

/-- Art. 46(6), (8): information may go to a third party outside the scope of the Regulation with
    the originator's written agreement, or without it when a competent authority discloses it
    (informing the originator at the earliest time possible). -/
def disclosureToThirdPartyLawful (originatorAgreed byCompetentAuthority : Bool) : Bool :=
  originatorAgreed || byCompetentAuthority

/-- Art. 46(7)(a): an entity sharing outside the need-to-know rules to prevent a crisis must have
    been authorised by the competent authority. -/
def emergencySharingLawful (authorised anonymised originatorProtected : Bool) : Bool :=
  authorised && anonymised && originatorProtected

end EuLaw.Energy.ElectricityCybersecurity
