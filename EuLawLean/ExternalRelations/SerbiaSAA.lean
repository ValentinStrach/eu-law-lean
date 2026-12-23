import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.Comitology

/-!
# Regulation (EU) No 332/2014: procedures for applying the Stabilisation and Association Agreement with Serbia

Source: Regulation (EU) No 332/2014 of the European Parliament and of the Council of 11 March 2014
on certain procedures for applying the Stabilisation and Association Agreement between the
European Communities and their Member States, of the one part, and the Republic of Serbia, of the
other part, OJ L 103, 5.4.2014, p. 10, ELI <http://data.europa.eu/eli/reg/2014/332/oj>, version
`32014R0332` (original text, unamended).

## Legal status

* In force at the date of the OJ text used (version 32014R0332, not consolidated).
* The Stabilisation and Association Agreement with Serbia (the SAA) was signed on 29 April 2008,
  concluded on 22 July 2013 and entered into force on 1 September 2013 (recital 1).
* The Interim Agreement on trade and trade-related matters between the European Community and
  Serbia entered into force on 1 February 2010 and was replaced by the SAA on 1 September 2013
  (recital 8).
* Art. 15: entry into force on the twentieth day following publication on 5 April 2014, that is
  25 April 2014; the Regulation applies from 1 September 2013, and Arts. 2, 3 and 4 apply from
  1 February 2010.

## Provisions modelled

* Art. 1: the subject matter, and the rule that references to SAA provisions are read as references
  to the corresponding provisions of the Interim Agreement whenever applicable.
* Art. 2: detailed rules for Article 14 of the Interim Agreement, and thereafter Article 29 of
  the SAA, on tariff quotas for fish and fishery products, adopted by the Commission under the
  examination procedure of Art. 13(3).
* Art. 3: preferential duty rates rounded down to the first decimal place, with the full exemption
  where the rounded result is 1 % or less for ad valorem duties or EUR 1 or less per individual
  amount for specific duties, proved at and on both sides of both thresholds and under rounding.
* Art. 4: technical adaptations following changes to Combined Nomenclature codes or TARIC
  subdivisions or arising from new or modified agreements, protocols, exchanges of letters or other
  acts with Serbia, under the examination procedure of Art. 13(3).
* Art. 5: the general safeguard clause of Article 41 of the SAA, without prejudice to Art. 7, under
  the examination procedure unless otherwise specified in Article 41 of the SAA.
* Art. 6: the shortage clause of Article 42 of the SAA, without prejudice to Art. 7, always under
  the examination procedure.
* Art. 7: exceptional and critical circumstances within the meaning of Article 41(5)(b) and
  Article 42(4) of the SAA, immediately applicable measures under the urgency procedure of
  Art. 13(4).
* Art. 8: the safeguard clause for agricultural and fishery products under Article 32(2) or
  Article 41 of the SAA, the Commission acting on a Member State request or on its own initiative,
  the three-working-day deadline of Art. 8(2)(a) where the referral procedure of Article 41 of the
  SAA does not apply, the three-day deadline of Art. 8(2)(b) after the 30-day period of
  Article 41(5)(a) of the SAA where it does, and the urgency procedure on imperative grounds.
* Art. 9: Union surveillance of imports of the goods listed in Annex V to Protocol 3 to the SAA,
  under the procedure of Article 308d of Regulation (EEC) No 2454/93.
* Art. 10: dumping and subsidy practices under Article 40(2) of the SAA, routed to Regulation
  (EC) No 1225/2009 and Regulation (EC) No 597/2009 respectively.
* Art. 11: competition practices under Article 73 of the SAA, the Commission acting on its own
  initiative or on a Member State request, aid cases under the procedures of Regulation (EC) No
  597/2009, and decisions on measures applied by Serbia under the criteria resulting from
  Articles 101, 102 and 107 TFEU.
* Art. 12: fraud or failure to provide administrative cooperation under Article 46 of the SAA:
  informing the European Parliament and the Council, notifying the Stabilisation and Association
  Committee and entering into consultations, publication in the Official Journal, and temporary
  suspension of preferential treatment under the examination procedure of Art. 13(3).
* Art. 13: the Customs Code Committee of Article 184 of Regulation (EC) No 450/2008 for Arts. 2, 4
  and 12 and the committee of Article 4 of Regulation (EC) No 260/2009 for Arts. 5 to 8, with
  the examination procedure (Article 5 of Regulation (EU) No 182/2011) and the urgency procedure
  (paragraphs 1 to 4 of Article 8 of Regulation (EU) No 182/2011 in conjunction with Article 5).
* Art. 14: notification to the Stabilisation and Association Council and the Stabilisation and
  Association Committee by the Commission acting on behalf of the Union.
* Art. 15: entry into force on 25 April 2014, the twentieth day after publication on 5 April 2014,
  application from 1 September 2013 and of Arts. 2, 3 and 4 from 1 February 2010, with binding force
  and direct applicability.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments` (holidays are a
  parameter, as under Regulation 1182/71 Art. 2); the three working days of Art. 8(2)(a) run from
  the receipt of the Member State request.
* The 30-day period referred to in Article 41(5)(a) of the SAA and the three days of Art. 8(2)(b) are
  calendar-day periods under Regulation 1182/71; the model takes the matter to be
  referred on the day the Member State request is received (with a later referral, pass the date
  of referral instead), and the three days start on the day of the end of the 30-day period.
* Art. 12(1) "without undue delay" creates no fixed numerical period; its duties on finding are
  modelled as mandatory Boolean flags, and the suspension vote reuses the examination outcome of
  `Institutions/Comitology`.
-/

namespace EuLaw.ExternalRelations.SerbiaSAA

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions

/-! ## Art. 1: subject matter -/

/-- Recital 1: the SAA with Serbia was signed on 29 April 2008. -/
def saaSignature : Date := ⟨2008, 4, 29⟩

/-- Recital 1: the SAA was concluded on 22 July 2013. -/
def saaConclusion : Date := ⟨2013, 7, 22⟩

/-- Recital 1: the SAA entered into force on 1 September 2013. -/
def saaEntryIntoForce : Date := ⟨2013, 9, 1⟩

/-- Recital 8: the Interim Agreement entered into force on 1 February 2010. -/
def interimAgreementEntryIntoForce : Date := ⟨2010, 2, 1⟩

theorem saa_chronology :
    saaSignature < saaConclusion ∧ saaConclusion < saaEntryIntoForce := by decide

theorem interim_before_saa : interimAgreementEntryIntoForce < saaEntryIntoForce := by decide

/-- Art. 1(2): references to provisions of the SAA are understood as referring to the
corresponding provisions of the Interim Agreement whenever applicable. -/
def saaReferencesViaInterim : Bool := true

theorem art1_references_via_interim : saaReferencesViaInterim = true := rfl

/-- The matters for which implementing procedures are laid down (Art. 1 read with Arts. 2 and
4 to 12). -/
inductive Matter where
  /-- Art. 2: tariff quotas for fish and fishery products. -/
  | fishQuotas
  /-- Art. 4: technical adaptations. -/
  | technicalAdaptations
  /-- Art. 5: general safeguard under Article 41 of the SAA. -/
  | generalSafeguard
  /-- Art. 6: shortage clause under Article 42 of the SAA. -/
  | shortage
  /-- Art. 7: exceptional and critical circumstances. -/
  | exceptionalAndCritical
  /-- Art. 8: safeguard for agricultural and fishery products. -/
  | agricultureAndFisheriesSafeguard
  /-- Art. 9: surveillance of imports under Article 32(2) of the SAA. -/
  | surveillance
  /-- Art. 10: dumping and subsidy. -/
  | dumpingAndSubsidy
  /-- Art. 11: competition. -/
  | competition
  /-- Art. 12: fraud or failure to provide administrative cooperation. -/
  | fraudOrFailureOfCooperation
  deriving DecidableEq, Repr

/-- Art. 1: the implementing matters covered by the Regulation. -/
def matters : List Matter :=
  [.fishQuotas, .technicalAdaptations, .generalSafeguard, .shortage,
   .exceptionalAndCritical, .agricultureAndFisheriesSafeguard, .surveillance,
   .dumpingAndSubsidy, .competition, .fraudOrFailureOfCooperation]

theorem matters_length : matters.length = 10 := rfl

theorem matters_complete (m : Matter) : m ∈ matters := by
  cases m <;> decide

/-! ## Art. 2: concessions for fish and fishery products -/

/-- The procedure referred to in Art. 13(3) and Art. 13(4). -/
inductive CommitteeProcedure where
  /-- Art. 13(3): examination procedure, referring to Article 5 of Regulation (EU) No 182/2011. -/
  | examination
  /-- Art. 13(4): urgency procedure, referring to paragraphs 1 to 4 of Article 8 of Regulation
  (EU) No 182/2011 in conjunction with Article 5 thereof. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 2: Article 14 of the Interim Agreement concerns tariff quotas for fish and fishery
products. -/
def interimFishQuotaArticle : Nat := 14

/-- Art. 2: thereafter Article 29 of the SAA concerns the same tariff quotas. -/
def saaFishQuotaArticle : Nat := 29

/-- Art. 2: detailed rules are adopted by the Commission. -/
def fishQuotaAdopter : String := "Commission"

/-- Art. 2: the detailed rules follow the examination procedure of Art. 13(3). -/
def fishQuotaProcedure : CommitteeProcedure := .examination

theorem fish_quota_examination : fishQuotaProcedure = .examination := rfl

theorem fish_quota_adopter : fishQuotaAdopter = "Commission" := rfl

theorem fish_quota_articles_distinct : interimFishQuotaArticle ≠ saaFishQuotaArticle := by
  decide

/-! ## Art. 3: tariff reductions -/

/-- Rounding down to the first decimal place, in tenths of the unit used: basis points for an
ad valorem rate (one tenth of a percent is 10 basis points) and cents for a specific duty (one
tenth of a euro is 10 cents). -/
def roundDownTenth (n : Nat) : Nat := (n / 10) * 10

/-- Rounding down never increases a rate or amount. -/
theorem roundDownTenth_le (n : Nat) : roundDownTenth n ≤ n :=
  Nat.div_mul_le_self n 10

/-- Rounding down removes less than one tenth. -/
theorem roundDownTenth_add_remainder (n : Nat) : roundDownTenth n + n % 10 = n := by
  have h := Nat.div_add_mod n 10
  unfold roundDownTenth
  rw [Nat.mul_comm (n / 10) 10]
  exact h

/-- Rounding down loses at most nine hundredths. -/
theorem roundDownTenth_gap_lt (n : Nat) : n - roundDownTenth n < 10 := by
  have h := roundDownTenth_add_remainder n
  have hlt : n % 10 < 10 := Nat.mod_lt n (by decide)
  omega

/-- Rounding down is monotone. -/
theorem roundDownTenth_mono {a b : Nat} (h : a ≤ b) :
    roundDownTenth a ≤ roundDownTenth b := by
  unfold roundDownTenth
  exact Nat.mul_le_mul_right 10 (Nat.div_le_div_right (c := 10) h)

/-- Rounding down twice changes nothing. -/
theorem roundDownTenth_idem (n : Nat) :
    roundDownTenth (roundDownTenth n) = roundDownTenth n := by
  unfold roundDownTenth
  rw [Nat.mul_div_cancel _ (by decide : 0 < 10)]

/-- Art. 3(1): the preferential rate after rounding down, in basis points. -/
def adValoremRate (bps : Nat) : Nat := roundDownTenth bps

/-- Art. 3(1): the preferential specific duty after rounding down, in cents. -/
def specificDuty (cents : Nat) : Nat := roundDownTenth cents

/-- Art. 3(2)(a): 1 % or less in the case of ad valorem duties is a full exemption (1 % is 100
basis points). -/
def fullExemptionAdValorem (bps : Nat) : Bool :=
  decide (adValoremRate bps ≤ 100)

/-- Art. 3(2)(b): EUR 1 or less per individual amount in the case of specific duties is a full
exemption (EUR 1 is 100 cents). -/
def fullExemptionSpecific (cents : Nat) : Bool :=
  decide (specificDuty cents ≤ 100)

theorem ad_valorem_one_percent_exempt : fullExemptionAdValorem 100 = true := by decide

theorem ad_valorem_above_one_percent_not_exempt :
    fullExemptionAdValorem 110 = false := by decide

/-- Rounding down turns 1.05 % (105 basis points) into 1.0 %, a full exemption, whereas 1.1 %
(110 basis points) is above the threshold. -/
theorem rounding_brings_105_below_threshold :
    fullExemptionAdValorem 105 = true ∧ fullExemptionAdValorem 110 = false := by decide

theorem ad_valorem_zero_exempt : fullExemptionAdValorem 0 = true := by decide

/-- Full exemption of ad valorem duties is downward-closed in the unrounded rate. -/
theorem ad_valorem_exempt_downward {a b : Nat} (h : a ≤ b)
    (hb : fullExemptionAdValorem b = true) : fullExemptionAdValorem a = true := by
  unfold fullExemptionAdValorem at *
  simp only [decide_eq_true_eq] at hb ⊢
  exact Nat.le_trans (roundDownTenth_mono h) hb

/-- Art. 3(2)(b): exactly EUR 1 per individual amount is a full exemption. -/
theorem specific_one_euro_exempt : fullExemptionSpecific 100 = true := by decide

/-- Art. 3(2)(b): EUR 1.05 is rounded down to EUR 1 and is a full exemption. -/
theorem specific_105_cents_exempt : fullExemptionSpecific 105 = true := by decide

/-- Art. 3(2)(b): EUR 1.10 is above EUR 1 and is not a full exemption. -/
theorem specific_110_cents_not_exempt : fullExemptionSpecific 110 = false := by decide

/-- Full exemption of specific duties is downward-closed in the unrounded amount. -/
theorem specific_exempt_downward {a b : Nat} (h : a ≤ b)
    (hb : fullExemptionSpecific b = true) : fullExemptionSpecific a = true := by
  unfold fullExemptionSpecific at *
  simp only [decide_eq_true_eq] at hb ⊢
  exact Nat.le_trans (roundDownTenth_mono h) hb

/-! ## Art. 4: technical adaptations -/

/-- The sources of adaptation listed in Art. 4. -/
inductive AdaptationTrigger where
  /-- Changes to Combined Nomenclature codes. -/
  | combinedNomenclature
  /-- Changes to TARIC subdivisions. -/
  | taricSubdivision
  /-- New or modified agreements, protocols, exchanges of letters or other acts between the Union
  and Serbia. -/
  | newOrModifiedAgreement
  /-- Any other act between the Union and Serbia. -/
  | otherAct
  deriving DecidableEq, Repr

/-- Whether a trigger is present. -/
def adaptationTriggered (cn taric agreement other : Bool) : Bool :=
  cn || taric || agreement || other

theorem adaptationTriggered_iff (cn taric agreement other : Bool) :
    adaptationTriggered cn taric agreement other = true ↔
      cn = true ∨ taric = true ∨ agreement = true ∨ other = true := by
  cases cn <;> cases taric <;> cases agreement <;> cases other <;> decide

/-- Art. 4: every technical adaptation is adopted under the examination procedure of Art. 13(3). -/
def adaptationProcedure (_t : AdaptationTrigger) : CommitteeProcedure := .examination

theorem technical_adaptation_examination (t : AdaptationTrigger) :
    adaptationProcedure t = .examination := rfl

/-! ## Art. 5: general safeguard clause -/

/-- The procedure of a safeguard measure: the examination procedure of Art. 13(3), or the
procedure specified by Article 41 of the SAA itself where Art. 5 preserves that proviso. -/
inductive SafeguardProcedure where
  | examination
  | asProvidedInSAA
  /-- Art. 7: the procedure of Art. 13(4) in exceptional and critical circumstances. -/
  | urgency
  deriving DecidableEq, Repr

/-- Article 41 of the SAA is the general safeguard clause. -/
def generalSafeguardSAAArticle : Nat := 41

/-- Art. 5: the examination procedure applies unless Article 41 of the SAA otherwise specifies. -/
def generalSafeguardRoute (otherwiseSpecifiedInArt41 : Bool) : SafeguardProcedure :=
  if otherwiseSpecifiedInArt41 then .asProvidedInSAA else .examination

theorem general_safeguard_default :
    generalSafeguardRoute false = .examination := rfl

theorem general_safeguard_proviso :
    generalSafeguardRoute true = .asProvidedInSAA := rfl

theorem general_safeguard_examination_iff (b : Bool) :
    generalSafeguardRoute b = .examination ↔ b = false := by
  cases b <;> simp [generalSafeguardRoute]

/-! ## Art. 6: shortage clause -/

/-- Article 42 of the SAA is the shortage clause. -/
def shortageSAAArticle : Nat := 42

/-- Art. 6: a measure under Article 42 of the SAA always follows the examination procedure of
Art. 13(3); unlike Art. 5 there is no proviso. -/
def shortageRoute (_otherwiseSpecified : Bool) : SafeguardProcedure := .examination

theorem shortage_always_examination (b : Bool) : shortageRoute b = .examination := rfl

theorem shortage_never_proviso (b : Bool) : shortageRoute b ≠ .asProvidedInSAA := by
  intro h
  rw [shortageRoute] at h
  cases h

/-! ## Art. 7: exceptional and critical circumstances -/

/-- Art. 7: the grounds are those of Article 41(5)(b) and Article 42(4) of the SAA. -/
def exceptionalCriticalGrounds : List String :=
  ["Article 41(5)(b) of the SAA", "Article 42(4) of the SAA"]

theorem exceptional_critical_grounds_two :
    exceptionalCriticalGrounds.length = 2 := rfl

/-- Art. 7: immediately applicable measures may be taken only where exceptional and critical
circumstances arise. -/
def art7ImmediateMeasures (exceptionalCritical : Bool) : Bool := exceptionalCritical

theorem art7_no_immediate_without_circumstances :
    art7ImmediateMeasures false = false := rfl

theorem art7_immediate_with_circumstances :
    art7ImmediateMeasures true = true := rfl

/-- Art. 7: the measures are taken under the urgency procedure of Art. 13(4). -/
def art7Procedure : CommitteeProcedure := .urgency

theorem art7_urgency : art7Procedure = .urgency := rfl

theorem art7_not_examination : art7Procedure ≠ .examination := by decide

/-- Arts. 5 and 6 are without prejudice to Art. 7: in exceptional and critical circumstances the
measure is taken under the urgency procedure of Art. 13(4), whatever Article 41 of the SAA
otherwise specifies. Otherwise the route of Art. 5 applies, with its proviso. -/
def safeguardMeasureProcedure (exceptionalCritical otherwiseSpecifiedInArt41 : Bool) :
    SafeguardProcedure :=
  if exceptionalCritical then .urgency else generalSafeguardRoute otherwiseSpecifiedInArt41

theorem art7_overrides_proviso (b : Bool) :
    safeguardMeasureProcedure true b = .urgency := by
  cases b <;> rfl

theorem ordinary_safeguard_route (b : Bool) :
    safeguardMeasureProcedure false b = generalSafeguardRoute b := rfl

/-! ## Art. 8: safeguard clause for agricultural and fishery products -/

/-- Art. 8(1): the measures concern agricultural and fishery products under Article 32(2) or
Article 41 of the SAA. -/
def art8SAAArticle32 : Nat := 32
def art8SAAArticle32Paragraph : Nat := 2
def art8SAAArticle41 : Nat := 41

theorem art8_saa_articles_distinct : art8SAAArticle32 ≠ art8SAAArticle41 := by decide

/-- Art. 8(1): the Commission acts at the request of a Member State or on its own initiative. -/
def art8MayAct (memberStateRequest ownInitiative : Bool) : Bool :=
  memberStateRequest || ownInitiative

theorem art8_own_initiative : art8MayAct false true = true := rfl

theorem art8_member_state_request : art8MayAct true false = true := rfl

theorem art8_neither_no_power : art8MayAct false false = false := rfl

/-- Art. 8(2)(a): three working days following receipt of the request, where the referral
procedure provided for in Article 41 of the SAA does not apply. -/
def art8NoReferralWorkingDays : Nat := 3

/-- Art. 8(2)(a): last day for a decision where the referral procedure does not apply. -/
def art8NoReferralDeadline (hol : List Date) (receipt : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol receipt.toDays art8NoReferralWorkingDays

theorem art8_no_referral_at_least_three_days (hol : List Date) (receipt : Date) :
    receipt.toDays + 3 ≤ art8NoReferralDeadline hol receipt :=
  AccessToDocuments.le_addWorkingDays hol receipt.toDays 3

theorem art8_no_referral_deadline_is_working (hol : List Date) (receipt : Date) :
    isWorkingDay hol (art8NoReferralDeadline hol receipt) = true :=
  AccessToDocuments.addWorkingDays_isWorking hol receipt.toDays 2

/-- Article 41(5)(a) of the SAA: the 30-day period. -/
def saaReferralDays : Nat := 30

/-- Art. 8(2)(b): the end of the 30-day period referred to in Article 41(5)(a) of the SAA. -/
def art8ReferralEndDate (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.days saaReferralDays)

/-- Art. 8(2)(b): three days from the end of that 30-day period, under Regulation 1182/71. -/
def art8ReferralDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol (art8ReferralEndDate hol receipt) (.days 3)

theorem art8_referral_end_at_least_thirty_days (hol : List Date) (receipt : Date) :
    receipt.toDays + 30 ≤ (art8ReferralEndDate hol receipt).toDays := by
  simp [art8ReferralEndDate, periodEndDate]
  exact days_le_periodEnd hol receipt 30

theorem art8_referral_three_more_days (hol : List Date) (receipt : Date) :
    (art8ReferralEndDate hol receipt).toDays + 3 ≤ art8ReferralDeadline hol receipt :=
  days_le_periodEnd hol (art8ReferralEndDate hol receipt) 3

theorem art8_referral_at_least_thirty_three_days (hol : List Date) (receipt : Date) :
    receipt.toDays + 33 ≤ art8ReferralDeadline hol receipt := by
  have h1 := art8_referral_end_at_least_thirty_days hol receipt
  have h2 := art8_referral_three_more_days hol receipt
  omega

/-- Art. 8(2)(a) and (b): the deadline selected by the two branches. -/
def art8DecisionDeadline (hol : List Date) (receipt : Date)
    (referralApplies : Bool) : Nat :=
  if referralApplies then art8ReferralDeadline hol receipt
  else art8NoReferralDeadline hol receipt

theorem art8_deadline_without_referral (hol : List Date) (receipt : Date) :
    art8DecisionDeadline hol receipt false = art8NoReferralDeadline hol receipt := rfl

theorem art8_deadline_with_referral (hol : List Date) (receipt : Date) :
    art8DecisionDeadline hol receipt true = art8ReferralDeadline hol receipt := by
  unfold art8DecisionDeadline
  simp

/-- Without holidays, the next working day is at most two days ahead: among three consecutive
days one is neither a Saturday nor a Sunday. -/
theorem nextWorkingDay_empty_le (n : Nat) : nextWorkingDay [] n ≤ n + 2 :=
  Nat.not_lt.mp fun hlt => by
    obtain ⟨j, hj, hw⟩ := exists_weekday n
    have hmin := nextWorkingDay_min [] (show n ≤ n + j by omega)
      (show n + j < nextWorkingDay [] n by omega)
    simp only [isWorkingDay, isHoliday, List.any_nil, Bool.not_false] at hmin
    rw [hw] at hmin
    simp at hmin

/-- Without holidays, each working day step advances at most three calendar days, so `k`
working days take at most `3 * k` calendar days. -/
theorem addWorkingDays_empty_le (s k : Nat) :
    AccessToDocuments.addWorkingDays [] s k ≤ s + 3 * k := by
  induction k with
  | zero => show s ≤ s + 3 * 0; omega
  | succ k ih =>
    show nextWorkingDay [] (AccessToDocuments.addWorkingDays [] s k + 1) ≤ s + 3 * (k + 1)
    have h := nextWorkingDay_empty_le (AccessToDocuments.addWorkingDays [] s k + 1)
    omega

/-- Art. 8(2): without holidays the no-referral branch always gives a deadline no later than the
referral branch (at most nine calendar days versus at least thirty-three). -/
theorem art8_no_referral_le_referral (receipt : Date) :
    art8NoReferralDeadline [] receipt ≤ art8ReferralDeadline [] receipt := by
  have h1 : art8NoReferralDeadline [] receipt ≤ receipt.toDays + 9 := by
    unfold art8NoReferralDeadline art8NoReferralWorkingDays
    have := addWorkingDays_empty_le receipt.toDays 3
    omega
  have h2 := art8_referral_at_least_thirty_three_days [] receipt
  omega

/-- Art. 8(1) last subparagraph: on duly justified imperative grounds of urgency, including the
case of paragraph 2, the Commission adopts immediately applicable implementing acts under the
procedure of Art. 13(4). -/
def art8UrgencyIncludesPara2 : Bool := true

theorem art8_urgency_includes_para2 : art8UrgencyIncludesPara2 = true := rfl

/-- Art. 8(1): examination procedure, or the Art. 13(4) procedure on imperative grounds of
urgency. -/
def art8Procedure (urgent : Bool) : CommitteeProcedure :=
  if urgent then .urgency else .examination

theorem art8_procedure_urgent_iff (u : Bool) :
    art8Procedure u = .urgency ↔ u = true := by
  cases u <;> simp [art8Procedure]

theorem art8_ordinary_examination : art8Procedure false = .examination := rfl

/-! ## Art. 9: surveillance -/

/-- Art. 9: Union surveillance of imports of the goods listed in Annex V to Protocol 3 to the SAA,
for the purposes of implementing Article 32(2) of the SAA. -/
def surveillanceSAAArticle : Nat := 32
def surveillanceSAAArticleParagraph : Nat := 2
def surveillanceGoods : String := "Annex V to Protocol 3 to the SAA"

theorem surveillance_established :
    surveillanceSAAArticle = 32 ∧ surveillanceSAAArticleParagraph = 2 := by decide

/-- Art. 9: the procedure laid down in Article 308d of Commission Regulation (EEC) No 2454/93
applies. -/
def surveillanceProcedureRegulation : String := "2454/93"
def surveillanceProcedureArticle : String := "308d"

theorem surveillance_procedure :
    surveillanceProcedureRegulation = "2454/93" ∧ surveillanceProcedureArticle = "308d" := by
  decide

/-! ## Art. 10: dumping and subsidy -/

/-- Article 40(2) of the SAA is the basis for anti-dumping and countervailing measures. -/
def dumpingSubsidySAAArticle : Nat := 40
def dumpingSubsidySAAArticleParagraph : Nat := 2

/-- The practices under Article 40(2) of the SAA. -/
inductive TradeDefencePractice where
  | dumping
  | subsidy
  | dumpingAndSubsidy
  deriving DecidableEq, Repr

/-- Art. 10: the trade-defence Regulations applicable to each practice. -/
def tradeDefenceRegulations : TradeDefencePractice → List String
  | .dumping => ["1225/2009"]
  | .subsidy => ["597/2009"]
  | .dumpingAndSubsidy => ["1225/2009", "597/2009"]

theorem dumping_uses_anti_dumping :
    tradeDefenceRegulations .dumping = ["1225/2009"] := rfl

theorem subsidy_uses_anti_subsidy :
    tradeDefenceRegulations .subsidy = ["597/2009"] := rfl

theorem dumping_excludes_anti_subsidy :
    "597/2009" ∉ tradeDefenceRegulations .dumping := by decide

theorem subsidy_excludes_anti_dumping :
    "1225/2009" ∉ tradeDefenceRegulations .subsidy := by decide

theorem both_practices_use_two_regulations :
    (tradeDefenceRegulations .dumpingAndSubsidy).length = 2 := rfl

/-- Art. 10: the practice selected by the presence of dumping and subsidy. -/
def tradeDefencePractice (dumping subsidy : Bool) : Option TradeDefencePractice :=
  match dumping, subsidy with
  | true, true => some .dumpingAndSubsidy
  | true, false => some .dumping
  | false, true => some .subsidy
  | false, false => none

theorem neither_practice_no_measure :
    tradeDefencePractice false false = none := rfl

theorem dumping_practice_selected :
    tradeDefencePractice true false = some .dumping := rfl

/-! ## Art. 11: competition -/

/-- Article 73 of the SAA is the competition article. -/
def competitionSAAArticle : Nat := 73

/-- Art. 11(1): the Commission examines the case on its own initiative or on a Member State
request. -/
def art11CommissionInitiativeOrRequest (ownInitiative memberStateRequest : Bool) : Bool :=
  ownInitiative || memberStateRequest

theorem art11_trigger_iff (ownInitiative memberStateRequest : Bool) :
    art11CommissionInitiativeOrRequest ownInitiative memberStateRequest = true ↔
      ownInitiative = true ∨ memberStateRequest = true := by
  simp [art11CommissionInitiativeOrRequest, Bool.or_eq_true]

/-- Art. 11(1): aid cases and other cases under Article 73(10) of the SAA. -/
inductive CompetitionMeasureKind where
  | aid
  | other
  deriving DecidableEq, Repr

/-- Art. 11(1): the route for measures provided for in Article 73(10) of the SAA. -/
def art11MeasureRoute : CompetitionMeasureKind → String
  | .aid => "Regulation (EC) No 597/2009 procedures"
  | .other => "Article 73 of the SAA"

theorem art11_aid_uses_anti_subsidy :
    art11MeasureRoute .aid = "Regulation (EC) No 597/2009 procedures" := rfl

theorem art11_other_uses_saa :
    art11MeasureRoute .other = "Article 73 of the SAA" := rfl

theorem art11_measure_routes_distinct :
    art11MeasureRoute .aid ≠ art11MeasureRoute .other := by decide

/-- Art. 11(2): criteria resulting from the application of Articles 101, 102 and 107 TFEU. -/
def competitionCriteria : List Nat := [101, 102, 107]

theorem competition_criteria :
    competitionCriteria.length = 3 ∧
      101 ∈ competitionCriteria ∧ 102 ∈ competitionCriteria ∧
      107 ∈ competitionCriteria ∧ 103 ∉ competitionCriteria := by decide

/-! ## Art. 12: fraud or failure to provide administrative cooperation -/

/-- Article 46 of the SAA is the fraud and administrative cooperation clause. -/
def fraudSAAArticle : Nat := 46

/-- Art. 12(1): the Commission acts on the basis of information provided by a Member State or on
its own initiative. -/
def art12FindingBasis (memberStateInfo ownInitiative : Bool) : Bool :=
  memberStateInfo || ownInitiative

theorem art12_finding_basis_iff (memberStateInfo ownInitiative : Bool) :
    art12FindingBasis memberStateInfo ownInitiative = true ↔
      memberStateInfo = true ∨ ownInitiative = true := by
  simp [art12FindingBasis, Bool.or_eq_true]

/-- Art. 12(1)(a) and (b): the duties of the Commission on finding that the conditions of
Article 46 of the SAA are fulfilled, without undue delay. -/
structure Art12Duties where
  /-- Art. 12(1)(a): inform the European Parliament. -/
  informsEuropeanParliament : Bool
  /-- Art. 12(1)(a): inform the Council. -/
  informsCouncil : Bool
  /-- Art. 12(1)(b): notify the Stabilisation and Association Committee with the objective
  information. -/
  notifiesCommittee : Bool
  /-- Art. 12(1)(b): enter into consultations within the Stabilisation and Association
  Committee. -/
  entersConsultations : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1): all the duties upon a finding are mandatory. -/
def art12DutiesOnFinding : Art12Duties :=
  { informsEuropeanParliament := true, informsCouncil := true,
    notifiesCommittee := true, entersConsultations := true }

theorem art12_european_parliament_informed :
    art12DutiesOnFinding.informsEuropeanParliament = true := rfl

theorem art12_council_informed : art12DutiesOnFinding.informsCouncil = true := rfl

theorem art12_committee_notified : art12DutiesOnFinding.notifiesCommittee = true := rfl

theorem art12_consultations_entered :
    art12DutiesOnFinding.entersConsultations = true := rfl

/-- Art. 12(2): any publication under Article 46(5) of the SAA is done by the Commission in the
Official Journal of the European Union. -/
def art12PublicationVenue : String := "Official Journal of the European Union"

def art12PublicationByCommission (publisher : String) : Bool :=
  publisher == "Commission"

theorem art12_publication_venue :
    art12PublicationVenue = "Official Journal of the European Union" := rfl

theorem art12_commission_publication :
    art12PublicationByCommission "Commission" = true := by decide

theorem art12_no_other_publication :
    art12PublicationByCommission "Member State" = false := by decide

/-- Art. 12(3): temporary suspension of the relevant preferential treatment as provided for in
Article 46(4) of the SAA is possible only where the conditions of Article 46 are found fulfilled. -/
def art12MaySuspend (conditionsFulfilled : Bool) : Bool := conditionsFulfilled

theorem art12_no_suspension_without_finding :
    art12MaySuspend false = false := rfl

theorem art12_suspension_with_finding : art12MaySuspend true = true := rfl

/-- Art. 12(3): the suspension is decided by implementing acts under the examination procedure of
Art. 13(3). -/
def art12SuspensionProcedure : CommitteeProcedure := .examination

theorem art12_suspension_under_examination :
    art12SuspensionProcedure = .examination := rfl

/-- Art. 12(3): the suspension vote under the examination procedure, reusing the examination
outcome of Regulation (EU) No 182/2011 (Article 5). -/
def art12SuspensionOutcome (ctx : Comitology.Context) (b : Ballot) : Comitology.Outcome :=
  Comitology.examinationOutcome ctx b

theorem art12_negative_opinion_blocks_suspension (ctx : Comitology.Context) (b : Ballot)
    (h : Comitology.examinationOpinion ctx.allParticipate b = .negative) :
    art12SuspensionOutcome ctx b = Comitology.Outcome.cannotAdopt := by
  simp [art12SuspensionOutcome, Comitology.examinationOutcome, h]

/-! ## Art. 13: committee procedure -/

/-- The two committees assisting the Commission. -/
inductive Committee where
  /-- Art. 13(1): the Customs Code Committee set up by Article 184 of Regulation (EC) No
  450/2008. -/
  | customsCode
  /-- Art. 13(2): the Committee set up by Article 4 of Regulation (EC) No 260/2009. -/
  | safeguards
  deriving DecidableEq, Repr

/-- Art. 13(1) and (2): each committee is a committee within the meaning of Regulation (EU) No
182/2011. -/
def committeeUnder182 (_c : Committee) : Bool := true

theorem all_committees_under_182 (c : Committee) : committeeUnder182 c = true := rfl

/-- The articles of this Regulation for which a committee assists the Commission. -/
inductive CommitteeTask where
  /-- Art. 2: fish and fishery product tariff quotas. -/
  | fishQuotas
  /-- Art. 4: technical adaptations. -/
  | technicalAdaptations
  /-- Art. 12: suspension of preferential treatment. -/
  | fraudSuspension
  /-- Arts. 5 to 8: safeguard and shortage measures. -/
  | safeguards
  deriving DecidableEq, Repr

/-- Art. 13(1) and (2): the assisting committee by article. -/
def committeeFor : CommitteeTask → Committee
  | .fishQuotas => .customsCode
  | .technicalAdaptations => .customsCode
  | .fraudSuspension => .customsCode
  | .safeguards => .safeguards

theorem committees_distinct : Committee.customsCode ≠ .safeguards := by decide

theorem committee_for_distinct :
    committeeFor .fishQuotas ≠ committeeFor .safeguards := by decide

theorem art13_arts_2_4_12_customs_code (t : CommitteeTask) (h : t ≠ .safeguards) :
    committeeFor t = .customsCode := by
  cases t <;> simp [committeeFor] at h ⊢

theorem art13_arts_5_to_8_safeguards :
    committeeFor .safeguards = .safeguards := rfl

def customsCodeCommitteeRegulation : String := "450/2008"
def customsCodeCommitteeArticle : Nat := 184
def safeguardsCommitteeRegulation : String := "260/2009"
def safeguardsCommitteeArticle : Nat := 4

theorem committee_bases_distinct :
    customsCodeCommitteeArticle ≠ safeguardsCommitteeArticle := by decide

theorem committee_regulations_distinct :
    customsCodeCommitteeRegulation ≠ safeguardsCommitteeRegulation := by decide

/-- Art. 13(3) and (4): the article of Regulation (EU) No 182/2011 to which each procedure
refers. -/
def CommitteeProcedure.regulation182Article : CommitteeProcedure → Nat
  | .examination => 5
  | .urgency => 8

theorem art13_procedure_articles_distinct :
    CommitteeProcedure.regulation182Article .examination ≠
      CommitteeProcedure.regulation182Article .urgency := by decide

/-- Art. 13(4): paragraphs 1 to 4 of Article 8 of Regulation (EU) No 182/2011 apply in
conjunction with Article 5 thereof. -/
def urgencyParagraphs : List Nat := [1, 2, 3, 4]
def urgencyArticles : List Nat := [8, 5]

theorem urgency_articles_both_present :
    5 ∈ urgencyArticles ∧ 8 ∈ urgencyArticles := by decide

theorem urgency_paragraphs :
    urgencyParagraphs = [1, 2, 3, 4] ∧ urgencyParagraphs.length = 4 := by decide

/-! ## Art. 14: notification -/

/-- The two bodies notified under the SAA. -/
inductive SaaBody where
  | stabilisationAssociationCouncil
  | stabilisationAssociationCommittee
  deriving DecidableEq, Repr

/-- Art. 14: the Commission notifies both bodies acting on behalf of the Union. -/
def art14NotificationRecipients : List SaaBody :=
  [.stabilisationAssociationCouncil, .stabilisationAssociationCommittee]

theorem art14_two_recipients : art14NotificationRecipients.length = 2 := rfl

theorem art14_all_bodies_notified (b : SaaBody) : b ∈ art14NotificationRecipients := by
  cases b <;> decide

/-- Art. 14: the notifying authority is the Commission, acting on behalf of the Union. -/
def art14NotifyingAuthority : String := "Commission"

def art14OnBehalfOfUnion : Bool := true

theorem art14_notifier_is_commission : art14NotifyingAuthority = "Commission" := rfl

theorem art14_acts_on_behalf_of_union : art14OnBehalfOfUnion = true := rfl

/-! ## Art. 15: entry into force -/

/-- Adoption at Strasbourg, 11 March 2014. -/
def adoption : Date := ⟨2014, 3, 11⟩

/-- Publication in OJ L 103 of 5 April 2014, p. 10. -/
def publication : Date := ⟨2014, 4, 5⟩

/-- Art. 15: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  OfficialJournal.entryIntoForce publication (some .twentiethDay)

/-- Art. 15: the Regulation applies from 1 September 2013, the entry into force of the SAA. -/
def applicationDate : Date := saaEntryIntoForce

/-- Art. 15: Articles 2, 3 and 4 apply from 1 February 2010, the entry into force of the Interim
Agreement. -/
def arts234ApplicationDate : Date := interimAgreementEntryIntoForce

theorem adoption_before_publication : adoption < publication := by decide

theorem adoption_to_publication_days : publication.toDays - adoption.toDays = 25 := by decide

theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 4, 25⟩ := by decide

theorem entry_after_publication : publication < entryIntoForce := by decide

theorem entry_twenty_days_after_publication :
    entryIntoForce.toDays = publication.toDays + 20 :=
  OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 15: the application date is before entry into force: the Regulation applies
retroactively from the entry into force of the SAA. -/
theorem application_before_entry_into_force : applicationDate < entryIntoForce := by decide

/-- Art. 15: Articles 2, 3 and 4 apply from before the adoption itself: their application date is
the entry into force of the Interim Agreement. -/
theorem arts234_apply_before_adoption : arts234ApplicationDate < adoption := by decide

theorem arts234_apply_before_publication : arts234ApplicationDate < publication := by decide

/-- The full chronology: Interim Agreement, SAA entry into force, adoption, publication, entry into
force. -/
theorem chronology :
    arts234ApplicationDate < applicationDate ∧ applicationDate < adoption ∧
      adoption < publication ∧ publication < entryIntoForce := by decide

/-- Art. 15: the Regulation is binding in its entirety and directly applicable in all Member
States. -/
def binding_in_entirety_and_directly_applicable : Bool := true

theorem binding_directly_applicable :
    binding_in_entirety_and_directly_applicable = true := rfl

/-- The Official Journal citation OJ L 103, 5.4.2014, p. 10. -/
def ojCitation : OfficialJournal.OJRef := .issue .L .main 103 publication 10

theorem ojCitation_wellformed : ojCitation.wellFormed = true := by decide

theorem ojCitation_text : ojCitation.cite = "OJ L 103, 5.4.2014, p. 10" := by decide

theorem eli_value :
    OfficialJournal.eli .reg 2014 332 = "http://data.europa.eu/eli/reg/2014/332/oj" := rfl

end EuLaw.ExternalRelations.SerbiaSAA
