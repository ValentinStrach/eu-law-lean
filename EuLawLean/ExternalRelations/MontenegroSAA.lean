import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.Comitology

/-!
# Regulation (EU) 2015/752: procedures for applying the Stabilisation and Association Agreement with Montenegro

Source: Regulation (EU) 2015/752 of the European Parliament and of the Council of 29 April 2015
on certain procedures for applying the Stabilisation and Association Agreement between the
European Communities and their Member States, of the one part, and the Republic of Montenegro, of
the other part (codification), OJ L 123, 19.5.2015, p. 16, ELI
<http://data.europa.eu/eli/reg/2015/752/oj>, version `32015R0752` (original text, unamended),
text retrieved from CELLAR on 20 December 2026.

## Legal status on 20 December 2026

* In force at the date of the OJ text used (version 32015R0752, not consolidated).
* The Regulation codifies and repeals Council Regulation (EC) No 140/2008, which had been
  amended by Regulation (EU) No 37/2014 (only point 15 of the Annex).
* The Stabilisation and Association Agreement with Montenegro was signed on 15 October 2007
  and entered into force on 1 May 2010 (recital 2).
* Art. 15: entry into force on the twentieth day following publication on 19 May 2015, that is
  8 June 2015.

## Provisions modelled

* Art. 1: the subject matter, with the implementing matters of the SAA for the Republic of
  Montenegro as data.
* Art. 2: detailed rules for Article 29 of the SAA on tariff quotas for fish and fishery
  products, adopted by the Commission under the examination procedure of Art. 9(3).
* Art. 3: preferential duty rates rounded down to the first decimal place, with the full
  exemption where the rounded result is 1 % or less for ad valorem duties or EUR 1 or less per
  individual amount for specific duties, proved at and on both sides of both thresholds and
  under rounding.
* Art. 4: technical adaptations following changes to Combined Nomenclature codes or TARIC
  subdivisions or arising from new or modified agreements, protocols, exchanges of letters or
  other acts with Montenegro, under the examination procedure.
* Art. 5: the general safeguard clause of Article 41 of the SAA, under the examination procedure
  unless otherwise specified in Article 41 of the SAA.
* Art. 6: the shortage clause of Article 42 of the SAA, always under the examination procedure.
* Art. 7: exceptional and critical circumstances within the meaning of point (b) of
  Article 41(5) and Article 42(4) of the SAA, immediate measures, the five-working-day deadline
  for a decision on a Member State request, and the urgency procedure of Art. 9(4).
* Art. 8: the safeguard clause for agricultural and fishery products, the Commission acting on
  a Member State request or on its own initiative, the three-working-day deadline where the
  referral procedure does not apply, the three-day deadline after the 30-day period where it
  does, notification to the Council, and the examination or urgency procedure.
* Art. 9: the Customs Code Committee of Article 285 of Regulation (EU) No 952/2013 for Art. 4
  and the Committee on Safeguards of Article 3(1) of Regulation (EU) 2015/478 for Arts. 5 to 8,
  with the examination procedure (Article 5 of Regulation (EU) No 182/2011) and the urgency
  procedure (Article 8 of Regulation (EU) No 182/2011 in conjunction with Article 5).
* Art. 10: dumping and subsidy practices under Article 40(2) of the SAA, routed to Regulation
  (EC) No 1225/2009 and Regulation (EC) No 597/2009 respectively.
* Art. 11: competition practices under Article 73 of the SAA, the Commission acting on its own
  initiative or on a Member State request, aid cases under Regulation (EC) No 597/2009 and other
  cases under Article 207 of the Treaty; decisions on measures applied by Montenegro based on
  the criteria resulting from Articles 101, 102 and 107 of the Treaty.
* Art. 12: fraud or failure to provide administrative cooperation under Article 46 of the SAA:
  informing the Council, notifying the Stabilisation and Association Committee and entering
  consultations, publication in the Official Journal, and temporary suspension of preferential
  treatment under the examination procedure of Art. 9(3).
* Art. 13: notification to the Stabilisation and Association Council and the Stabilisation and
  Association Committee by the Commission acting on behalf of the Union.
* Art. 14: repeal of Regulation (EC) No 140/2008 and construction of references with the
  correlation table of Annex II.
* Art. 15: entry into force on the twentieth day following publication on 19 May 2015, proved
  to be 8 June 2015, with binding force and direct applicability.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments` (holidays are a
  parameter, as under Regulation 1182/71 Art. 2).
* The 30-day period of point (a) of Article 41(5) of the SAA and the three-day period of
  Art. 8(1)(b) run from receipt of the Member State request; both are computed under
  Regulation 1182/71, so the second period starts on the day of the end of the first.
* Art. 12 "without undue delay" creates no fixed numerical period; its duties on finding are
  modelled as mandatory Boolean flags, and the suspension vote reuses the examination outcome
  of `Institutions/Comitology`.
-/

namespace EuLaw.ExternalRelations.MontenegroSAA

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions

/-! ## Art. 1: subject matter -/

/-- The SAA with Montenegro was signed on 15 October 2007 (recital 2). -/
def saaSignature : Date := ⟨2007, 10, 15⟩

/-- The SAA entered into force on 1 May 2010 (recital 2). -/
def saaEntryIntoForce : Date := ⟨2010, 5, 1⟩

theorem saa_signature_before_entry : saaSignature < saaEntryIntoForce := by decide

/-- The matters for which implementing procedures are laid down (Art. 1 read with Art. 2 and
Arts. 4 to 12). -/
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
   .exceptionalAndCritical, .agricultureAndFisheriesSafeguard, .dumpingAndSubsidy,
   .competition, .fraudOrFailureOfCooperation]

theorem matters_length : matters.length = 9 := rfl

theorem matters_complete (m : Matter) : m ∈ matters := by
  cases m <;> decide

/-! ## Art. 2: concessions for fish and fishery products -/

/-- The procedure under Art. 9(3) and Art. 9(4). -/
inductive CommitteeProcedure where
  /-- Art. 9(3): examination procedure, referring to Article 5 of Regulation (EU) No 182/2011. -/
  | examination
  /-- Art. 9(4): urgency procedure, referring to Article 8 of Regulation (EU) No 182/2011 in
  conjunction with Article 5. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 2: Article 29 of the SAA concerns tariff quotas for fish and fishery products. -/
def fishQuotaSAAArticle : Nat := 29

/-- Art. 2: detailed rules implementing Article 29 of the SAA are adopted by the Commission. -/
def fishQuotaAdopter : String := "Commission"

/-- Art. 2: the detailed rules follow the examination procedure of Art. 9(3). -/
def fishQuotaProcedure : CommitteeProcedure := .examination

theorem fish_quota_examination : fishQuotaProcedure = .examination := rfl

theorem fish_quota_adopter : fishQuotaAdopter = "Commission" := rfl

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

/-- Art. 3(2)(a): 1 % or less in the case of ad valorem duties is a full exemption. -/
def fullExemptionAdValorem (bps : Nat) : Bool :=
  decide (adValoremRate bps ≤ 100)

/-- Art. 3(2)(b): EUR 1 or less per individual amount in the case of specific duties is a full
exemption (100 cents). -/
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

/-- The four sources of adaptation listed in Art. 4. -/
inductive AdaptationTrigger where
  /-- Changes to Combined Nomenclature codes. -/
  | combinedNomenclature
  /-- Changes to TARIC subdivisions. -/
  | taricSubdivision
  /-- New or modified agreements, protocols, exchanges of letters or other acts. -/
  | newOrModifiedAgreement
  /-- Any other act between the Union and Montenegro. -/
  | otherAct
  deriving DecidableEq, Repr

/-- Whether a trigger is present. -/
def adaptationTriggered (cn taric agreement other : Bool) : Bool :=
  cn || taric || agreement || other

theorem adaptationTriggered_iff (cn taric agreement other : Bool) :
    adaptationTriggered cn taric agreement other = true ↔
      cn = true ∨ taric = true ∨ agreement = true ∨ other = true := by
  cases cn <;> cases taric <;> cases agreement <;> cases other <;> decide

/-- Art. 4: every technical adaptation is adopted under the examination procedure of Art. 9(3). -/
def adaptationProcedure (_t : AdaptationTrigger) : CommitteeProcedure := .examination

theorem technical_adaptation_examination (t : AdaptationTrigger) :
    adaptationProcedure t = .examination := rfl

/-! ## Art. 5: general safeguard clause -/

/-- The procedure of a safeguard measure: the examination procedure of Art. 9(3), or the
procedure specified by Article 41 of the SAA itself where Art. 5 preserves that proviso. -/
inductive SafeguardProcedure where
  | examination
  | asProvidedInSAA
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
Art. 9(3); unlike Art. 5 there is no proviso. -/
def shortageRoute (_otherwiseSpecified : Bool) : SafeguardProcedure := .examination

theorem shortage_always_examination (b : Bool) : shortageRoute b = .examination := rfl

theorem shortage_never_proviso (b : Bool) : shortageRoute b ≠ .asProvidedInSAA := by
  intro h
  rw [shortageRoute] at h
  cases h

/-! ## Art. 7: exceptional and critical circumstances -/

/-- Art. 7: the grounds are those of point (b) of Article 41(5) and Article 42(4) of the SAA. -/
def exceptionalCriticalGrounds : List String :=
  ["point (b) of Article 41(5) of the SAA", "Article 42(4) of the SAA"]

theorem exceptional_critical_grounds_two :
    exceptionalCriticalGrounds.length = 2 := rfl

/-- Art. 7: immediate measures may be taken only where exceptional and critical circumstances
arise. -/
def art7ImmediateMeasures (exceptionalCritical : Bool) : Bool := exceptionalCritical

theorem art7_no_immediate_without_circumstances :
    art7ImmediateMeasures false = false := rfl

theorem art7_immediate_with_circumstances :
    art7ImmediateMeasures true = true := rfl

/-- Art. 7: five working days for the Commission to decide on a Member State request. -/
def art7DecisionWorkingDays : Nat := 5

/-- Art. 7: last day for a decision on a Member State request, under Regulation 1182/71. -/
def art7DecisionDeadline (hol : List Date) (receipt : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol receipt.toDays art7DecisionWorkingDays

theorem art7_decision_at_least_five_days (hol : List Date) (receipt : Date) :
    receipt.toDays + 5 ≤ art7DecisionDeadline hol receipt :=
  AccessToDocuments.le_addWorkingDays hol receipt.toDays 5

theorem art7_decision_mono_start (hol : List Date) {a b : Date} (h : a ≤ b) :
    art7DecisionDeadline hol a ≤ art7DecisionDeadline hol b :=
  AccessToDocuments.addWorkingDays_mono_start hol h 5

/-- Art. 7: whether a decision taken on `decision` is within the five-working-day period. -/
def art7Timely (hol : List Date) (receipt decision : Date) : Bool :=
  decide (decision.toDays ≤ art7DecisionDeadline hol receipt)

theorem art7_timely_iff (hol : List Date) (receipt decision : Date) :
    art7Timely hol receipt decision = true ↔
      decision.toDays ≤ art7DecisionDeadline hol receipt := by
  simp [art7Timely]

/-- Art. 7: the examination procedure applies, and in cases of urgency the Art. 9(4)
procedure applies. -/
def art7Procedure (urgent : Bool) : CommitteeProcedure :=
  if urgent then .urgency else .examination

theorem art7_procedure_urgent_iff (u : Bool) :
    art7Procedure u = .urgency ↔ u = true := by
  cases u <;> simp [art7Procedure]

theorem art7_ordinary_examination : art7Procedure false = .examination := rfl

/-! ## Art. 8: safeguard clause for agricultural and fishery products -/

/-- Art. 8(1): the Commission acts at the request of a Member State or on its own initiative. -/
def art8MayAct (memberStateRequest ownInitiative : Bool) : Bool :=
  memberStateRequest || ownInitiative

theorem art8_own_initiative : art8MayAct false true = true := rfl

theorem art8_member_state_request : art8MayAct true false = true := rfl

theorem art8_neither_no_power : art8MayAct false false = false := rfl

/-- Art. 8(1)(a): three working days after receipt of the request where the referral
procedure of Article 41 of the SAA does not apply. -/
def art8NoReferralWorkingDays : Nat := 3

/-- Art. 8(1)(a): last day for a decision where the referral procedure does not apply. -/
def art8NoReferralDeadline (hol : List Date) (receipt : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol receipt.toDays art8NoReferralWorkingDays

theorem art8_no_referral_at_least_three_days (hol : List Date) (receipt : Date) :
    receipt.toDays + 3 ≤ art8NoReferralDeadline hol receipt :=
  AccessToDocuments.le_addWorkingDays hol receipt.toDays 3

/-- Point (a) of Article 41(5) of the SAA: the 30-day period. -/
def saaReferralDays : Nat := 30

/-- Art. 8(1)(b): the end of the 30-day period of point (a) of Article 41(5) of the SAA. -/
def art8ReferralEndDate (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.days saaReferralDays)

/-- Art. 8(1)(b): three days from the end of that 30-day period, under Regulation 1182/71. -/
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

/-- Art. 8(1)(a) and (b): the deadline selected by the two branches. -/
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

/-- Art. 8(1) last subparagraph: the Commission notifies the Council of the measures. -/
def art8NotifiesCouncil (_decided : Bool) : Bool := true

theorem art8_council_notified (decided : Bool) : art8NotifiesCouncil decided = true := rfl

/-- Art. 8(2): examination procedure, or the Art. 9(4) procedure in cases of urgency. -/
def art8Procedure (urgent : Bool) : CommitteeProcedure :=
  if urgent then .urgency else .examination

theorem art8_procedure_same_as_art7 (urgent : Bool) :
    art8Procedure urgent = art7Procedure urgent := rfl

/-! ## Art. 9: committee procedure -/

/-- The two committees assisting the Commission. -/
inductive Committee where
  /-- The Customs Code Committee established by Article 285 of Regulation (EU) No 952/2013. -/
  | customsCode
  /-- The Committee on Safeguards established by Article 3(1) of Regulation (EU) 2015/478. -/
  | safeguards
  deriving DecidableEq, Repr

/-- The task for which a committee assists the Commission. -/
inductive CommitteeTask where
  /-- Art. 4: technical adaptations. -/
  | technicalAdaptations
  /-- Arts. 5 to 8: safeguard and shortage measures. -/
  | safeguards
  deriving DecidableEq, Repr

/-- Art. 9(1) and (2): the assisting committee by purpose. -/
def committeeFor : CommitteeTask → Committee
  | .technicalAdaptations => .customsCode
  | .safeguards => .safeguards

theorem committees_distinct : Committee.customsCode ≠ .safeguards := by decide

theorem committee_for_distinct :
    committeeFor .technicalAdaptations ≠ committeeFor .safeguards := by decide

def customsCodeCommitteeRegulation : String := "952/2013"
def customsCodeCommitteeArticle : Nat := 285
def safeguardsCommitteeRegulation : String := "2015/478"
def safeguardsCommitteeArticle : Nat := 3
def safeguardsCommitteeParagraph : Nat := 1

theorem committee_bases_distinct :
    customsCodeCommitteeArticle ≠ safeguardsCommitteeArticle := by decide

/-- Art. 9(3) and (4): the article of Regulation (EU) No 182/2011 to which each procedure
refers. -/
def CommitteeProcedure.regulation182Article : CommitteeProcedure → Nat
  | .examination => 5
  | .urgency => 8

theorem art9_procedure_articles_distinct :
    CommitteeProcedure.regulation182Article .examination ≠
      CommitteeProcedure.regulation182Article .urgency := by decide

/-- Art. 9(4): Article 8 of Regulation (EU) No 182/2011 applies in conjunction with Article 5
thereof. -/
def urgencyArticles : List Nat := [8, 5]

theorem urgency_articles_both_present :
    5 ∈ urgencyArticles ∧ 8 ∈ urgencyArticles := by decide

/-! ## Art. 10: dumping and subsidy -/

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

/-- Article 40(2) of the SAA is the basis for anti-dumping and countervailing measures. -/
def dumpingSubsidySAAArticle : Nat := 40
def dumpingSubsidySAAArticleParagraph : Nat := 2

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

/-- Art. 11(1): the route for measures under Article 73(10) of the SAA. -/
def art11MeasureRoute : CompetitionMeasureKind → String
  | .aid => "Regulation (EC) No 597/2009 procedures"
  | .other => "Article 207 of the Treaty procedure"

theorem art11_aid_uses_anti_subsidy :
    art11MeasureRoute .aid = "Regulation (EC) No 597/2009 procedures" := rfl

theorem art11_other_uses_article_207 :
    art11MeasureRoute .other = "Article 207 of the Treaty procedure" := rfl

theorem art11_measure_routes_distinct :
    art11MeasureRoute .aid ≠ art11MeasureRoute .other := by decide

/-- Art. 11(2): criteria resulting from the application of Articles 101, 102 and 107 of the
Treaty. -/
def competitionCriteria : List Nat := [101, 102, 107]

theorem competition_criteria :
    competitionCriteria.length = 3 ∧
      101 ∈ competitionCriteria ∧ 102 ∈ competitionCriteria ∧
      107 ∈ competitionCriteria ∧ 103 ∉ competitionCriteria := by decide

/-- Art. 11(2): the Commission takes appropriate decisions where necessary, on those criteria. -/
def art11_2Criteria : List Nat := competitionCriteria

theorem art11_2_uses_treaty_criteria :
    art11_2Criteria = competitionCriteria := rfl

/-! ## Art. 12: fraud or failure to provide administrative cooperation -/

/-- Article 46 of the SAA is the fraud and administrative cooperation clause. -/
def fraudSAAArticle : Nat := 46

/-- Art. 12: the Commission acts on the basis of information from a Member State or on its own
initiative. -/
def art12FindingBasis (memberStateInfo ownInitiative : Bool) : Bool :=
  memberStateInfo || ownInitiative

theorem art12_finding_basis_iff (memberStateInfo ownInitiative : Bool) :
    art12FindingBasis memberStateInfo ownInitiative = true ↔
      memberStateInfo = true ∨ ownInitiative = true := by
  simp [art12FindingBasis, Bool.or_eq_true]

/-- Art. 12(a) and (b): the duties of the Commission on finding that the conditions of
Article 46 of the SAA are fulfilled. -/
structure Art12Duties where
  /-- Art. 12(a): inform the Council. -/
  informsCouncil : Bool
  /-- Art. 12(b): notify the Stabilisation and Association Committee. -/
  notifiesCommittee : Bool
  /-- Art. 12(b): enter into consultations within the Stabilisation and Association Committee. -/
  entersConsultations : Bool
  deriving DecidableEq, Repr

/-- Art. 12: all the duties upon a finding are mandatory and without undue delay. -/
def art12DutiesOnFinding : Art12Duties :=
  { informsCouncil := true, notifiesCommittee := true, entersConsultations := true }

theorem art12_council_informed : art12DutiesOnFinding.informsCouncil = true := rfl

theorem art12_committee_notified : art12DutiesOnFinding.notifiesCommittee = true := rfl

theorem art12_consultations_entered :
    art12DutiesOnFinding.entersConsultations = true := rfl

/-- Art. 12: any publication under Article 46(5) of the SAA is effected by the Commission in
the Official Journal of the European Union. -/
def art12PublicationVenue : String := "Official Journal of the European Union"

def art12PublicationByCommission (publisher : String) : Bool :=
  publisher == "Commission"

theorem art12_publication_venue :
    art12PublicationVenue = "Official Journal of the European Union" := rfl

theorem art12_commission_publication :
    art12PublicationByCommission "Commission" = true := by decide

theorem art12_no_other_publication :
    art12PublicationByCommission "Member State" = false := by decide

/-- Art. 12: temporary suspension of preferential treatment is decided under the examination
procedure of Art. 9(3). -/
def art12SuspensionProcedure : CommitteeProcedure := .examination

theorem art12_suspension_under_examination :
    art12SuspensionProcedure = .examination := rfl

/-- Art. 12: suspension is possible only where the conditions of Article 46 of the SAA are
found fulfilled. -/
def art12MaySuspend (conditionsFulfilled : Bool) : Bool := conditionsFulfilled

theorem art12_no_suspension_without_finding :
    art12MaySuspend false = false := rfl

/-- Art. 12: the suspension vote under the examination procedure, reusing the examination
outcome of Regulation (EU) No 182/2011 (Article 5). -/
def art12SuspensionOutcome (ctx : Comitology.Context) (b : Ballot) : Comitology.Outcome :=
  Comitology.examinationOutcome ctx b

theorem art12_negative_opinion_blocks_suspension (ctx : Comitology.Context) (b : Ballot)
    (h : Comitology.examinationOpinion ctx.allParticipate b = .negative) :
    art12SuspensionOutcome ctx b = Comitology.Outcome.cannotAdopt := by
  simp [art12SuspensionOutcome, Comitology.examinationOutcome, h]

/-! ## Art. 13: notification -/

/-- The two bodies notified under the SAA. -/
inductive SaaBody where
  | stabilisationAssociationCouncil
  | stabilisationAssociationCommittee
  deriving DecidableEq, Repr

/-- Art. 13: the Commission notifies both bodies acting on behalf of the Union. -/
def art13NotificationRecipients : List SaaBody :=
  [.stabilisationAssociationCouncil, .stabilisationAssociationCommittee]

theorem art13_two_recipients : art13NotificationRecipients.length = 2 := rfl

theorem art13_all_bodies_notified (b : SaaBody) : b ∈ art13NotificationRecipients := by
  cases b <;> decide

/-- Art. 13: the notifying authority is the Commission, acting on behalf of the Union. -/
def art13NotifyingAuthority : String := "Commission"

def art13OnBehalfOfUnion : Bool := true

theorem art13_notifier_is_commission : art13NotifyingAuthority = "Commission" := rfl

theorem art13_acts_on_behalf_of_union : art13OnBehalfOfUnion = true := rfl

/-! ## Art. 14: repeal -/

/-- Art. 14: Regulation (EC) No 140/2008 is repealed. -/
def repealedRegulation : String := "140/2008"

/-- Recital 1: the repealed Regulation had been amended by Regulation (EU) No 37/2014 (only
point 15 of the Annex). -/
def amendingRegulation : String := "37/2014"

/-- Art. 14: references to the repealed Regulation are construed as references to this
Regulation, read with the correlation table in Annex II. -/
def referencesConstruedAsThisRegulation : Bool := true

def hasCorrelationTable : Bool := true

theorem repealed_is_not_this_regulation : repealedRegulation ≠ "2015/752" := by decide

theorem references_construed : referencesConstruedAsThisRegulation = true := rfl

theorem correlation_table_present : hasCorrelationTable = true := rfl

/-! ## Art. 15: entry into force -/

/-- Adoption at Strasbourg, 29 April 2015. -/
def adoption : Date := ⟨2015, 4, 29⟩

/-- Publication in OJ L 123 of 19 May 2015, p. 16. -/
def publication : Date := ⟨2015, 5, 19⟩

/-- Art. 15: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  OfficialJournal.entryIntoForce publication (some .twentiethDay)

theorem adoption_before_publication : adoption < publication := by decide

theorem adoption_to_publication_days : publication.toDays - adoption.toDays = 20 := by decide

theorem entryIntoForce_eq : entryIntoForce = ⟨2015, 6, 8⟩ := by decide

theorem entry_after_publication : publication < entryIntoForce := by decide

theorem entry_twenty_days_after_publication :
    entryIntoForce.toDays = publication.toDays + 20 :=
  OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 15: the Regulation is binding in its entirety and directly applicable in all Member
States. -/
def binding_in_entirety_and_directly_applicable : Bool := true

theorem binding_directly_applicable :
    binding_in_entirety_and_directly_applicable = true := rfl

/-- The Official Journal citation OJ L 123, 19.5.2015, p. 16. -/
def ojCitation : OfficialJournal.OJRef := .issue .L .main 123 publication 16

theorem ojCitation_wellformed : ojCitation.wellFormed = true := by decide

theorem ojCitation_text : ojCitation.cite = "OJ L 123, 19.5.2015, p. 16" := by decide

theorem eli_value :
    OfficialJournal.eli .reg 2015 752 = "http://data.europa.eu/eli/reg/2015/752/oj" := rfl

end EuLaw.ExternalRelations.MontenegroSAA
