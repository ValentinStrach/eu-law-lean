import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.Comitology

/-!
# Regulation (EU) 2015/941: procedures for applying the Stabilisation and Association Agreement with the former Yugoslav Republic of Macedonia

Source: Regulation (EU) 2015/941 of the European Parliament and of the Council of 9 June 2015
on certain procedures for applying the Stabilisation and Association Agreement between the
European Communities and their Member States, of the one part, and the former Yugoslav Republic
of Macedonia, of the other part (codification), OJ L 160, 25.6.2015, p. 76, ELI
<http://data.europa.eu/eli/reg/2015/941/oj>, version `32015R0941` (original text, unamended),
text retrieved from CELLAR.

## Legal status

* In force at the date of the OJ text used (version 32015R0941, not consolidated).
* The Regulation codifies and repeals Council Regulation (EC) No 153/2002 (Art. 14, Annex I),
  which had been amended by Council Regulation (EC) No 3/2003 and by Regulation (EU) No 37/2014
  (only point 8 of the Annex).
* The Stabilisation and Association Agreement with the former Yugoslav Republic of Macedonia
  was signed in Luxembourg on 9 April 2001 and entered into force on 1 April 2004 (recital 2).
* Art. 15: entry into force on the twentieth day following publication on 25 June 2015, that is
  15 July 2015.

## Provisions modelled

* Art. 1: the subject matter, with the implementing matters of the SAA as data.
* Art. 2: detailed rules for Article 27(2) of the SAA on the tariff quota for 'baby beef'
  products, adopted by the Commission under the examination procedure of Art. 12(4).
* Art. 3: further concessions for fishery products within tariff quotas under Article 29 of the
  SAA, adopted under the examination procedure of Art. 12(4).
* Art. 4: preferential duty rates rounded down to the first decimal place, with the full
  exemption where the rounded result is 1 % or less for ad valorem duties or EUR 1 or less per
  individual amount for specific duties, proved at and on both sides of both thresholds and
  under rounding.
* Art. 5: technical adaptations following changes to Combined Nomenclature codes or TARIC
  subdivisions or arising from new agreements, protocols, exchanges of letters or other acts
  with the former Yugoslav Republic of Macedonia, under the examination procedure of Art. 12(4).
* Art. 6: the general safeguard clause and the shortage clause of Articles 37 and 38 of the
  SAA, the supporting information for a Member State request, the five-working-day information
  deadline where the Commission responds to a request, the consultation of the Art. 12(3)
  committee, the notification and consultation opening with the former Yugoslav Republic of
  Macedonia under Articles 37(4) and 38(3) of the SAA, the decision under Art. 12(4) notified
  forthwith to the Council and the Stabilisation and Association Committee and applicable
  immediately, and the consultations deemed completed 30 days after the notification.
* Art. 7: exceptional and critical circumstances within the meaning of point (b) of
  Article 37(4) and Article 38(4) of the SAA, immediate measures, the five-working-day
  deadline for a decision on a Member State request, and the urgency procedure of Art. 12(5).
* Art. 8: the safeguard clause for agricultural and fisheries products, the bases (Article 30
  or Article 37 of the SAA, the Annexes to the SAA, Protocol 3), the distinct market-organisation
  and Article 352 TFEU procedures, and the conditions of Article 30 or Article 37(3), (4) and (5)
  of the SAA.
* Art. 9: dumping practices under Article 36(1) of the SAA, routed to Regulation (EC)
  No 1225/2009 and the procedure of Article 36(2) of the SAA.
* Art. 10: competition practices under Article 69 of the SAA, the Commission acting on its own
  initiative or at the request of a Member State, aid cases under Regulation (EC) No 597/2009 and
  other cases under the examination procedure of Art. 12(4), measures only under the
  conditions of Article 69(5) of the SAA, and decisions on measures applied by the former
  Yugoslav Republic of Macedonia based on the criteria resulting from Articles 101, 102 and 107
  of the Treaty.
* Art. 11: fraud or failure to provide administrative cooperation under Article 42 of the SAA,
  the five failures of Art. 11(1)(a) to (e), the duties to inform the Council and to enter
  immediately into consultations, the precautionary call on Member States and the Official
  Journal notice, and the further measures pending a mutually satisfactory solution under the
  examination procedure of Art. 12(4).
* Art. 12: the three assisting committees (Common Organisation of the Agricultural Markets for
  Art. 2, Customs Code Committee for Art. 4 as literally written in the codified text, Committee
  on Safeguards for Arts. 6, 7, 10 and 11), the examination procedure (Article 5 of Regulation
  (EU) No 182/2011) and the urgency procedure (Article 8 in conjunction with Article 5).
* Art. 13: notification to the Stabilisation and Association Council and the Stabilisation and
  Association Committee by the Commission acting on behalf of the Union.
* Art. 14: repeal of Regulation (EC) No 153/2002 and construction of references with the
  correlation table of Annex II.
* Art. 15: entry into force on 15 July 2015, the twentieth day following publication on
  25 June 2015, with binding force and direct applicability.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments` (holidays are a
  parameter, as under Regulation 1182/71 Art. 2).
* Art. 6(2)(a): the five-working-day period runs from receipt of the Member State request and is
  computed in working days; Art. 6(4): the consultations are deemed completed 30 calendar days
  after the notification of their opening.
* Art. 12(2) literally assigns the Customs Code Committee "for the purpose of Article 4 of this
  Regulation", as the codified text reads; recital (7) and Art. 3 concern the tariff quotas that
  may result from negotiations under Article 29 of the SAA. The literal cross-reference is
  modelled as written.
* "Forthwith" and "immediately" create no fixed numerical period; they are modelled as mandatory
  Boolean flags.
-/

namespace EuLaw.ExternalRelations.NorthMacedoniaSAA

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions

/-! ## Art. 1: subject matter -/

/-- The SAA with the former Yugoslav Republic of Macedonia was signed in Luxembourg on 9 April
2001 (recital 2). -/
def saaSignature : Date := ⟨2001, 4, 9⟩

/-- The SAA entered into force on 1 April 2004 (recital 2). -/
def saaEntryIntoForce : Date := ⟨2004, 4, 1⟩

theorem saa_signature_before_entry : saaSignature < saaEntryIntoForce := by decide

/-- The matters for which implementing procedures are laid down (Art. 1 read with Arts. 2 to 11). -/
inductive Matter where
  /-- Art. 2: tariff quota for 'baby beef' products under Article 27(2) of the SAA. -/
  | babyBeef
  /-- Art. 3: further concessions for fishery products under Article 29 of the SAA. -/
  | furtherFisheryConcessions
  /-- Art. 4: tariff reductions and the full-exemption thresholds. -/
  | tariffReductions
  /-- Art. 5: technical adaptations. -/
  | technicalAdaptations
  /-- Art. 6: general safeguard clause and shortage clause of Articles 37 and 38 of the SAA. -/
  | generalSafeguardAndShortage
  /-- Art. 7: exceptional and critical circumstances. -/
  | exceptionalAndCritical
  /-- Art. 8: safeguard for agricultural and fisheries products. -/
  | agricultureAndFisheriesSafeguard
  /-- Art. 9: dumping. -/
  | dumping
  /-- Art. 10: competition. -/
  | competition
  /-- Art. 11: fraud or failure to provide administrative cooperation. -/
  | fraudOrFailureOfCooperation
  deriving DecidableEq, Repr

/-- Art. 1: the implementing matters covered by the Regulation. -/
def matters : List Matter :=
  [.babyBeef, .furtherFisheryConcessions, .tariffReductions, .technicalAdaptations,
   .generalSafeguardAndShortage, .exceptionalAndCritical, .agricultureAndFisheriesSafeguard,
   .dumping, .competition, .fraudOrFailureOfCooperation]

theorem matters_length : matters.length = 10 := rfl

theorem matters_complete (m : Matter) : m ∈ matters := by
  cases m <;> decide

/-! ## Art. 2: concessions on 'baby beef' -/

/-- The procedure under Art. 12(4) and Art. 12(5). -/
inductive CommitteeProcedure where
  /-- Art. 12(4): examination procedure, referring to Article 5 of Regulation (EU) No 182/2011. -/
  | examination
  /-- Art. 12(5): urgency procedure, referring to Article 8 of Regulation (EU) No 182/2011 in
  conjunction with Article 5 thereof. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 2: Article 27(2) of the SAA concerns the tariff quota for 'baby beef' products. -/
def babyBeefSAAArticle : Nat := 27
def babyBeefSAAParagraph : Nat := 2

/-- Art. 2: detailed rules implementing Article 27(2) of the SAA are adopted by the Commission. -/
def babyBeefAdopter : String := "Commission"

/-- Art. 2: the detailed rules follow the examination procedure of Art. 12(4). -/
def babyBeefProcedure : CommitteeProcedure := .examination

theorem baby_beef_examination : babyBeefProcedure = .examination := rfl

theorem baby_beef_adopter : babyBeefAdopter = "Commission" := rfl

/-! ## Art. 3: further concessions -/

/-- Art. 3: additional concessions for fishery products are granted under Article 29 of the SAA. -/
def fisheryConcessionSAAArticle : Nat := 29

/-- Art. 3: detailed rules for those tariff quotas are adopted by the Commission under the
  examination procedure of Art. 12(4). -/
def fisheryConcessionAdopter : String := "Commission"
def fisheryConcessionProcedure : CommitteeProcedure := .examination

theorem fishery_concession_examination : fisheryConcessionProcedure = .examination := rfl

/-! ## Art. 4: tariff reductions -/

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

/-- Art. 4(1): the preferential rate after rounding down, in basis points. -/
def adValoremRate (bps : Nat) : Nat := roundDownTenth bps

/-- Art. 4(1): the preferential specific duty after rounding down, in cents. -/
def specificDuty (cents : Nat) : Nat := roundDownTenth cents

/-- Art. 4(2)(a): 1 % or less in the case of ad valorem duties is a full exemption. -/
def fullExemptionAdValorem (bps : Nat) : Bool :=
  decide (adValoremRate bps ≤ 100)

/-- Art. 4(2)(b): EUR 1 or less per individual amount in the case of specific duties is a full
exemption (100 cents). -/
def fullExemptionSpecific (cents : Nat) : Bool :=
  decide (specificDuty cents ≤ 100)

theorem ad_valorem_one_percent_exempt : fullExemptionAdValorem 100 = true := by decide

theorem ad_valorem_above_one_percent_not_exempt :
    fullExemptionAdValorem 110 = false := by decide

/-- Rounding down turns 1.05 % (105 basis points) into 1.0 %, a full exemption, whereas 1.1 %
(110 basis points) is above the threshold: rounding can change the exemption outcome. -/
theorem rounding_brings_105_below_threshold :
    fullExemptionAdValorem 105 = true ∧ fullExemptionAdValorem 110 = false := by decide

theorem ad_valorem_zero_exempt : fullExemptionAdValorem 0 = true := by decide

/-- Full exemption of ad valorem duties is downward-closed in the unrounded rate. -/
theorem ad_valorem_exempt_downward {a b : Nat} (h : a ≤ b)
    (hb : fullExemptionAdValorem b = true) : fullExemptionAdValorem a = true := by
  unfold fullExemptionAdValorem at *
  simp only [decide_eq_true_eq] at hb ⊢
  exact Nat.le_trans (roundDownTenth_mono h) hb

/-- Art. 4(2)(b): exactly EUR 1 per individual amount is a full exemption. -/
theorem specific_one_euro_exempt : fullExemptionSpecific 100 = true := by decide

/-- Art. 4(2)(b): EUR 1.05 is rounded down to EUR 1 and is a full exemption. -/
theorem specific_105_cents_exempt : fullExemptionSpecific 105 = true := by decide

/-- Art. 4(2)(b): EUR 1.10 is above EUR 1 and is not a full exemption. -/
theorem specific_110_cents_not_exempt : fullExemptionSpecific 110 = false := by decide

/-- Full exemption of specific duties is downward-closed in the unrounded amount. -/
theorem specific_exempt_downward {a b : Nat} (h : a ≤ b)
    (hb : fullExemptionSpecific b = true) : fullExemptionSpecific a = true := by
  unfold fullExemptionSpecific at *
  simp only [decide_eq_true_eq] at hb ⊢
  exact Nat.le_trans (roundDownTenth_mono h) hb

/-! ## Art. 5: technical adaptations -/

/-- The sources of adaptation listed in Art. 5. -/
inductive AdaptationTrigger where
  /-- Changes to the Combined Nomenclature codes. -/
  | combinedNomenclature
  /-- Changes to the TARIC subdivisions. -/
  | taricSubdivision
  /-- New agreements, protocols, exchanges of letters or other acts between the Union and the
      former Yugoslav Republic of Macedonia. -/
  | newAgreementOrAct
  deriving DecidableEq, Repr

/-- Whether a trigger is present. -/
def adaptationTriggered (cn taric act : Bool) : Bool :=
  cn || taric || act

theorem adaptationTriggered_iff (cn taric act : Bool) :
    adaptationTriggered cn taric act = true ↔
      cn = true ∨ taric = true ∨ act = true := by
  cases cn <;> cases taric <;> cases act <;> decide

/-- Art. 5: every technical adaptation is adopted under the examination procedure of Art. 12(4). -/
def adaptationProcedure (_t : AdaptationTrigger) : CommitteeProcedure := .examination

theorem technical_adaptation_examination (t : AdaptationTrigger) :
    adaptationProcedure t = .examination := rfl

/-! ## Art. 6: general safeguard clause and shortage clause -/

/-- Article 37 of the SAA is the general safeguard clause. -/
def generalSafeguardSAAArticle : Nat := 37

/-- Article 38 of the SAA is the shortage clause. -/
def shortageSAAArticle : Nat := 38

/-- Art. 6(1): a Member State request must be supported by the information needed to justify
it. -/
def art6RequestSupported (infoProvided : Bool) : Bool := infoProvided

theorem art6_no_request_without_info : art6RequestSupported false = false := rfl

theorem art6_request_with_info : art6RequestSupported true = true := rfl

/-- Art. 6(2)(a): five working days from receipt of the request to inform the Member States when
the Commission responds to a Member State request. -/
def art6InformWorkingDays : Nat := 5

/-- Art. 6(2)(a): last day for informing the Member States, in working days under Regulation
1182/71. -/
def art6InformDeadline (hol : List Date) (receipt : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol receipt.toDays art6InformWorkingDays

theorem art6_inform_at_least_five_days (hol : List Date) (receipt : Date) :
    receipt.toDays + 5 ≤ art6InformDeadline hol receipt :=
  AccessToDocuments.le_addWorkingDays hol receipt.toDays 5

theorem art6_inform_mono_start (hol : List Date) {a b : Date} (h : a ≤ b) :
    art6InformDeadline hol a ≤ art6InformDeadline hol b :=
  AccessToDocuments.addWorkingDays_mono_start hol h 5

/-- Art. 6(2)(a): when the Commission acts on its own initiative, it informs the Member States
forthwith; modelled as an unconditional duty. -/
def art6OwnInitiativeInformForthwith : Bool := true

/-- Art. 6(2)(b) to (d): the three simultaneous duties of the Commission when the conditions of
Articles 37 and 38 of the SAA are fulfilled. -/
structure Art6Duties where
  /-- Art. 6(2)(b): consult the Committee referred to in Art. 12(3). -/
  consultsCommittee : Bool
  /-- Art. 6(2)(c): inform the former Yugoslav Republic of Macedonia and notify it of the
      opening of the consultations within the Stabilisation and Association Committee under
      Articles 37(4) and 38(3) of the SAA. -/
  informsAndNotifiesMacedonia : Bool
  /-- Art. 6(2)(d): provide the Stabilisation and Association Committee with all the information
      necessary for the consultations. -/
  providesInfoToCommittee : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): all the duties are mandatory and simultaneous. -/
def art6DutiesOnFinding : Art6Duties :=
  { consultsCommittee := true, informsAndNotifiesMacedonia := true,
    providesInfoToCommittee := true }

theorem art6_committee_consulted : art6DutiesOnFinding.consultsCommittee = true := rfl

theorem art6_macedonia_informed : art6DutiesOnFinding.informsAndNotifiesMacedonia = true := rfl

theorem art6_info_provided : art6DutiesOnFinding.providesInfoToCommittee = true := rfl

/-- Art. 6(3): after the consultations, the Commission decides under the examination procedure of
Art. 12(4) either not to act or to adopt appropriate measures. -/
inductive Art6Decision where
  | notAct
  | adoptMeasures
  deriving DecidableEq, Repr

/-- Art. 6(3): the decision follows the examination procedure of Art. 12(4). -/
def art6DecisionProcedure : CommitteeProcedure := .examination

theorem art6_decision_examination : art6DecisionProcedure = .examination := rfl

/-- Art. 6(3): the Decision is notified forthwith to the Council and to the Stabilisation and
Association Committee, and is applicable immediately. -/
def art6NotifiesCouncilAndCommitteeForthwith : Bool := true
def art6DecisionApplicableImmediately : Bool := true

theorem art6_notified_forthwith :
    art6NotifiesCouncilAndCommitteeForthwith = true := rfl

theorem art6_immediately_applicable : art6DecisionApplicableImmediately = true := rfl

/-- Art. 6(3): the decision vote under the examination procedure, reusing the examination outcome
of Regulation (EU) No 182/2011 (Article 5). -/
def art6DecisionOutcome (ctx : Comitology.Context) (b : Ballot) : Comitology.Outcome :=
  Comitology.examinationOutcome ctx b

theorem art6_negative_opinion_blocks_measures (ctx : Comitology.Context) (b : Ballot)
    (h : Comitology.examinationOpinion ctx.allParticipate b = .negative) :
    art6DecisionOutcome ctx b = Comitology.Outcome.cannotAdopt := by
  simp [art6DecisionOutcome, Comitology.examinationOutcome, h]

/-- Art. 6(4): the consultations are deemed completed 30 days after the notification of their
opening. -/
def art6ConsultationDays : Nat := 30

/-- Art. 6(4): the day on which the consultations are deemed completed, 30 calendar days after
the notification. -/
def art6ConsultationEnd (notification : Date) : Date :=
  notification.addDays art6ConsultationDays

theorem art6_consultation_end_offset (notification : Date) :
    art6ConsultationEnd notification = notification.addDays 30 := rfl

theorem art6_consultation_end_toDays (notification : Date) :
    (art6ConsultationEnd notification).toDays = notification.toDays + 30 := by
  simp [art6ConsultationEnd, art6ConsultationDays]

theorem art6_notification_before_consultation_end (notification : Date) :
    notification < art6ConsultationEnd notification := by
  show notification.toDays < (art6ConsultationEnd notification).toDays
  rw [art6_consultation_end_toDays]
  omega

/-- Art. 6(2)(c) and Art. 6(4): the notification of the opening of the consultations happens
after receipt of the request, so the consultations are deemed completed at least 30 calendar
days after that receipt. -/
theorem art6_consultation_end_after_receipt_plus_30 (receipt notification : Date)
    (hnotif : receipt ≤ notification) :
    receipt.toDays + 30 ≤ (art6ConsultationEnd notification).toDays := by
  have hle : receipt.toDays ≤ notification.toDays := hnotif
  rw [art6_consultation_end_toDays]
  omega

/-! ## Art. 7: exceptional and critical circumstances -/

/-- Art. 7: the grounds are those of point (b) of Article 37(4) and Article 38(4) of the SAA. -/
def exceptionalCriticalGrounds : List String :=
  ["point (b) of Article 37(4) of the SAA", "Article 38(4) of the SAA"]

theorem exceptional_critical_grounds_two :
    exceptionalCriticalGrounds.length = 2 := rfl

/-- Art. 7: immediate measures may be taken only where exceptional and critical circumstances
arise. -/
def art7ImmediateMeasures (exceptionalCritical : Bool) : Bool := exceptionalCritical

theorem art7_no_immediate_without_circumstances :
    art7ImmediateMeasures false = false := rfl

theorem art7_immediate_with_circumstances :
    art7ImmediateMeasures true = true := rfl

/-- Art. 7: five working days for the Commission to take a Decision on a Member State request. -/
def art7DecisionWorkingDays : Nat := 5

/-- Art. 7: last day for the Decision on a Member State request, under Regulation 1182/71. -/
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

/-- Art. 7: the examination procedure of Art. 12(4) applies, and in cases of urgency the
Art. 12(5) procedure applies. -/
def art7Procedure (urgent : Bool) : CommitteeProcedure :=
  if urgent then .urgency else .examination

theorem art7_procedure_urgent_iff (u : Bool) :
    art7Procedure u = .urgency ↔ u = true := by
  cases u <;> simp [art7Procedure]

theorem art7_ordinary_examination : art7Procedure false = .examination := rfl

/-! ## Art. 8: safeguard clause for agricultural and fisheries products -/

/-- The legal bases of Art. 8 measures concerning agricultural and fisheries products. -/
inductive AgriSafeguardBasis where
  /-- Article 30 of the SAA. -/
  | saaArticle30
  /-- Article 37 of the SAA. -/
  | saaArticle37
  /-- The Annexes to the SAA covering those products. -/
  | saaAnnex
  /-- Protocol 3 to the SAA. -/
  | protocol3
  deriving DecidableEq, Repr

/-- Art. 8: the four bases. -/
def agriSafeguardBases : List AgriSafeguardBasis :=
  [.saaArticle30, .saaArticle37, .saaAnnex, .protocol3]

theorem agri_bases_length : agriSafeguardBases.length = 4 := rfl

theorem agri_bases_complete (b : AgriSafeguardBasis) : b ∈ agriSafeguardBases := by
  cases b <;> decide

/-- Every procedure under which Art. 8 measures may be taken, together with the Art. 12
procedures, in one type so that their exclusivity can be stated. -/
inductive MeasureProcedure where
  /-- Examination procedure of Art. 12(4). -/
  | examination
  /-- Urgency procedure of Art. 12(5). -/
  | urgency
  /-- Procedures of the rules establishing the common organisation of the agricultural markets
      or of the markets in fishery and aquaculture products. -/
  | marketOrganisation
  /-- Specific provisions adopted pursuant to Article 352 of the Treaty for products resulting
      from the processing of agricultural and fisheries products. -/
  | article352TFEU
  deriving DecidableEq, Repr

/-- Art. 8: measures concerning agricultural and fisheries products are taken under the
market-organisation procedures or the Article 352 TFEU provisions, notwithstanding Arts. 6 and
7, so never under the Art. 12(4) examination or Art. 12(5) urgency procedure. -/
def art8Procedure (_b : AgriSafeguardBasis) (art352 : Bool) : MeasureProcedure :=
  if art352 then .article352TFEU else .marketOrganisation

theorem art8_never_examination (b : AgriSafeguardBasis) (art352 : Bool) :
    art8Procedure b art352 ≠ .examination := by
  unfold art8Procedure
  split <;> intro h <;> cases h

theorem art8_never_urgency (b : AgriSafeguardBasis) (art352 : Bool) :
    art8Procedure b art352 ≠ .urgency := by
  unfold art8Procedure
  split <;> intro h <;> cases h

theorem art8_market_organisation : art8Procedure .saaArticle30 false = .marketOrganisation := rfl

theorem art8_article_352 : art8Procedure .protocol3 true = .article352TFEU := rfl

/-- Art. 8: the conditions that must be met are those established pursuant to Article 30 of the
SAA or Article 37(3), (4) and (5) of the SAA. -/
def art8Conditions : List String :=
  ["Article 30 of the SAA", "Article 37(3) of the SAA", "Article 37(4) of the SAA",
   "Article 37(5) of the SAA"]

theorem art8_conditions_length : art8Conditions.length = 4 := rfl

/-- Art. 8: measures require the conditions to be met. -/
def art8MayAct (conditionsMet : Bool) : Bool := conditionsMet

theorem art8_no_measure_without_conditions : art8MayAct false = false := rfl

theorem art8_measure_with_conditions : art8MayAct true = true := rfl

/-! ## Art. 9: dumping -/

/-- Article 36(1) of the SAA: the practice liable to warrant anti-dumping measures. -/
def dumpingSAAArticle : Nat := 36
def dumpingSAAArticleParagraph : Nat := 1

/-- Article 36(2) of the SAA: the procedure for the introduction of anti-dumping measures. -/
def dumpingSAAProcedureParagraph : Nat := 2

/-- Art. 9: anti-dumping measures are decided under Council Regulation (EC) No 1225/2009 and the
procedure of Article 36(2) of the SAA. -/
def antiDumpingRegulation : String := "1225/2009"

theorem dumping_uses_anti_dumping_regulation : antiDumpingRegulation = "1225/2009" := rfl

/-- Art. 9: dumping is the only practice routed to Regulation (EC) No 1225/2009; subsidy cases are
routed by Art. 10(1) to Regulation (EC) No 597/2009. -/
theorem dumping_regulation_excludes_anti_subsidy :
    antiDumpingRegulation ≠ "597/2009" := by decide

/-! ## Art. 10: competition -/

/-- Article 69 of the SAA is the competition article. -/
def competitionSAAArticle : Nat := 69

/-- Art. 10(1): the Commission examines the case on its own initiative or at the request of a
Member State. -/
def art10CommissionInitiativeOrRequest (ownInitiative memberStateRequest : Bool) : Bool :=
  ownInitiative || memberStateRequest

theorem art10_trigger_iff (ownInitiative memberStateRequest : Bool) :
    art10CommissionInitiativeOrRequest ownInitiative memberStateRequest = true ↔
      ownInitiative = true ∨ memberStateRequest = true := by
  simp [art10CommissionInitiativeOrRequest, Bool.or_eq_true]

/-- Art. 10(1): aid cases and other cases. -/
inductive CompetitionMeasureKind where
  | aid
  | other
  deriving DecidableEq, Repr

/-- Art. 10(1): the route for measures: aid to which Regulation (EC) No 597/2009 applies is taken
under the procedures of that Regulation; other safeguard measures under the examination procedure
of Art. 12(4). -/
def art10MeasureRoute : CompetitionMeasureKind → String
  | .aid => "Regulation (EC) No 597/2009 procedures"
  | .other => "examination procedure of Art. 12(4)"

/-- Art. 10(1): aid cases do not use the Art. 12(4) examination procedure. -/
theorem art10_aid_not_examination :
    art10MeasureRoute .aid ≠ art10MeasureRoute .other := by decide

theorem art10_aid_uses_anti_subsidy_route :
    art10MeasureRoute .aid = "Regulation (EC) No 597/2009 procedures" := rfl

theorem art10_other_examination :
    art10MeasureRoute .other = "examination procedure of Art. 12(4)" := rfl

/-- Art. 10(1): the Regulation governing aid cases. -/
def aidRegulation : String := "597/2009"

theorem art10_aid_uses_anti_subsidy : aidRegulation = "597/2009" := rfl

theorem aid_and_anti_dumping_distinct : aidRegulation ≠ antiDumpingRegulation := by decide

/-- Art. 10(1): measures are taken only under the conditions of Article 69(5) of the SAA. -/
def art10ConditionsSAAParagraph : Nat := 5

/-- Art. 10(1): safeguard measures require the Article 69(5) conditions. -/
def art10MayAdoptMeasures (conditionsMet : Bool) : Bool := conditionsMet

theorem art10_no_measures_without_conditions : art10MayAdoptMeasures false = false := rfl

theorem art10_measures_with_conditions : art10MayAdoptMeasures true = true := rfl

/-- Art. 10(2): criteria resulting from the application of Articles 101, 102 and 107 of the
Treaty. -/
def competitionCriteria : List Nat := [101, 102, 107]

theorem competition_criteria :
    competitionCriteria.length = 3 ∧
      101 ∈ competitionCriteria ∧ 102 ∈ competitionCriteria ∧
      107 ∈ competitionCriteria ∧ 103 ∉ competitionCriteria := by decide

/-- Art. 10(2): where the former Yugoslav Republic of Macedonia may apply measures to the Union on
the basis of Article 69 of the SAA, the Commission decides on the basis of those criteria. -/
def art10_2Criteria : List Nat := competitionCriteria

theorem art10_2_uses_treaty_criteria : art10_2Criteria = competitionCriteria := rfl

/-! ## Art. 11: fraud or failure to provide administrative cooperation -/

/-- Article 42 of the SAA is the fraud and administrative cooperation clause. -/
def fraudSAAArticle : Nat := 42

/-- Art. 11(1)(a) to (e): the failures that mean failure to provide administrative cooperation as
required for the verification of evidence of origin. -/
inductive CooperationFailure where
  /-- Art. 11(1)(a): absence of administrative cooperation, such as missing authorities, stamps or
      failure to update that information. -/
  | absentCooperation
  /-- Art. 11(1)(b): repeated lack or inadequacy of action in verifying originating status under
      Protocol 4 to the SAA. -/
  | inadequateVerification
  /-- Art. 11(1)(c): repeated refusal or undue delay in subsequent verification of the proof of
      origin. -/
  | refusedSubsequentVerification
  /-- Art. 11(1)(d): repeated refusal or undue delay in authorising administrative and
      investigative cooperation missions. -/
  | refusedMissions
  /-- Art. 11(1)(e): repeated failure to comply with Protocol 5 to the SAA on mutual
      administrative assistance in customs matters. -/
  | protocol5Breach
  deriving DecidableEq, Repr

/-- Art. 11(1): the five failures, all within the interpretation of Article 42 of the SAA. -/
def cooperationFailures : List CooperationFailure :=
  [.absentCooperation, .inadequateVerification, .refusedSubsequentVerification,
   .refusedMissions, .protocol5Breach]

theorem failures_length : cooperationFailures.length = 5 := rfl

theorem failures_complete (f : CooperationFailure) : f ∈ cooperationFailures := by
  cases f <;> decide

/-- Art. 11(2): the Commission acts on the basis of information provided by a Member State or on
its own initiative. -/
def art11FindingBasis (memberStateInfo ownInitiative : Bool) : Bool :=
  memberStateInfo || ownInitiative

theorem art11_finding_basis_iff (memberStateInfo ownInitiative : Bool) :
    art11FindingBasis memberStateInfo ownInitiative = true ↔
      memberStateInfo = true ∨ ownInitiative = true := by
  simp [art11FindingBasis, Bool.or_eq_true]

/-- Art. 11(2)(a) and (b): the two mandatory duties of the Commission on finding that the
conditions of Article 42 of the SAA are fulfilled. -/
structure Art11Duties where
  /-- Art. 11(2)(a): inform the Council. -/
  informsCouncil : Bool
  /-- Art. 11(2)(b): enter immediately into consultations with the former Yugoslav Republic of
      Macedonia to find an appropriate solution as provided for in Article 42 of the SAA. -/
  entersConsultationsImmediately : Bool
  deriving DecidableEq, Repr

/-- Art. 11(2): both duties are mandatory. -/
def art11DutiesOnFinding : Art11Duties :=
  { informsCouncil := true, entersConsultationsImmediately := true }

theorem art11_council_informed : art11DutiesOnFinding.informsCouncil = true := rfl

theorem art11_consultations_immediate :
    art11DutiesOnFinding.entersConsultationsImmediately = true := rfl

/-- Art. 11(2), first subparagraph of the "In addition" part: the Commission may call on the
Member States to take precautionary measures to safeguard the Union's financial interests. -/
def art11MayCallPrecautionary : Bool := true

/-- Art. 11(2), second subparagraph of the "In addition" part: the Commission may publish a notice
in the Official Journal stating that there are grounds for reasonable doubts. -/
def art11MayPublishNotice : Bool := true

/-- Art. 11(2): the notice is published in the Official Journal of the European Union. -/
def art11PublicationVenue : String := "Official Journal of the European Union"

theorem art11_publication_venue :
    art11PublicationVenue = "Official Journal of the European Union" := rfl

/-- Art. 11(3): pending a mutually satisfactory solution, the Commission may decide on other
appropriate measures under Article 42 of the SAA and the examination procedure of Art. 12(4). -/
def art11FurtherProcedure : CommitteeProcedure := .examination

theorem art11_further_measures_examination : art11FurtherProcedure = .examination := rfl

/-- Art. 11(3): further measures are possible only while no mutually satisfactory solution has
been reached. -/
def art11MayTakeFurtherMeasures (solutionReached : Bool) : Bool := !solutionReached

theorem art11_no_further_measures_after_solution :
    art11MayTakeFurtherMeasures true = false := by decide

theorem art11_further_measures_pending_solution :
    art11MayTakeFurtherMeasures false = true := by decide

/-! ## Art. 12: committee procedure -/

/-- The three committees assisting the Commission. -/
inductive Committee where
  /-- Art. 12(1): the Committee for the Common Organisation of the Agricultural Markets,
      established by Article 229 of Regulation (EU) No 1308/2013. -/
  | commonOrganisationAgriculturalMarkets
  /-- Art. 12(2): the Customs Code Committee, established by Article 285 of Regulation (EU)
      No 952/2013. -/
  | customsCode
  /-- Art. 12(3): the Committee on Safeguards, established by Article 3(1) of Regulation (EU)
      2015/478. -/
  | safeguards
  deriving DecidableEq, Repr

/-- The purpose for which a committee assists the Commission. -/
inductive CommitteeTask where
  /-- Art. 12(1): Art. 2 of this Regulation, the 'baby beef' tariff quota. -/
  | babyBeefConcessions
  /-- Art. 12(2): Art. 4 of this Regulation, as the codified text literally reads. -/
  | tariffArticle
  /-- Art. 12(3): Arts. 6, 7, 10 and 11 of this Regulation. -/
  | safeguardMatters
  deriving DecidableEq, Repr

/-- Art. 12(1) to (3): the assisting committee by purpose. -/
def committeeFor : CommitteeTask → Committee
  | .babyBeefConcessions => .commonOrganisationAgriculturalMarkets
  | .tariffArticle => .customsCode
  | .safeguardMatters => .safeguards

theorem committees_pairwise_distinct :
    Committee.commonOrganisationAgriculturalMarkets ≠ .customsCode ∧
    Committee.commonOrganisationAgriculturalMarkets ≠ .safeguards ∧
    Committee.customsCode ≠ .safeguards := by decide

theorem committee_for_distinct :
    committeeFor .babyBeefConcessions ≠ committeeFor .tariffArticle ∧
    committeeFor .babyBeefConcessions ≠ committeeFor .safeguardMatters ∧
    committeeFor .tariffArticle ≠ committeeFor .safeguardMatters := by decide

theorem committee_for_complete (t : CommitteeTask) :
    committeeFor t = .commonOrganisationAgriculturalMarkets ∨
    committeeFor t = .customsCode ∨ committeeFor t = .safeguards := by
  cases t <;> simp [committeeFor]

def agriculturalCommitteeRegulation : String := "1308/2013"
def agriculturalCommitteeArticle : Nat := 229
def customsCodeCommitteeRegulation : String := "952/2013"
def customsCodeCommitteeArticle : Nat := 285
def safeguardsCommitteeRegulation : String := "2015/478"
def safeguardsCommitteeArticle : Nat := 3
def safeguardsCommitteeParagraph : Nat := 1

theorem committee_bases_distinct :
    agriculturalCommitteeArticle ≠ customsCodeCommitteeArticle ∧
    customsCodeCommitteeArticle ≠ safeguardsCommitteeArticle := by decide

/-- Each committee is a committee within the meaning of Regulation (EU) No 182/2011
(Art. 12(1) to (3)). -/
def committeeWithin182_2011 (_c : Committee) : Bool := true

theorem all_committees_within_182_2011 (_c : Committee) :
    committeeWithin182_2011 _c = true := by
  cases _c <;> rfl

/-- Art. 12(4) and (5): the article of Regulation (EU) No 182/2011 to which each procedure
refers. -/
def CommitteeProcedure.regulation182Article : CommitteeProcedure → Nat
  | .examination => 5
  | .urgency => 8

theorem art12_procedure_articles_distinct :
    CommitteeProcedure.regulation182Article .examination ≠
      CommitteeProcedure.regulation182Article .urgency := by decide

/-- Art. 12(5): Article 8 of Regulation (EU) No 182/2011 applies in conjunction with Article 5
thereof. -/
def urgencyArticles : List Nat := [8, 5]

theorem urgency_articles_both_present :
    5 ∈ urgencyArticles ∧ 8 ∈ urgencyArticles := by decide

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

/-- Art. 14: Regulation (EC) No 153/2002 is repealed. -/
def repealedRegulation : String := "153/2002"

/-- Annex I: the successive amendments of the repealed Regulation: Council Regulation (EC)
No 3/2003 and Regulation (EU) No 37/2014 (only point 8 of the Annex). -/
def amendingRegulations : List String := ["3/2003", "37/2014"]

theorem amending_regulations_two : amendingRegulations.length = 2 := rfl

/-- Art. 14: references to the repealed Regulation are construed as references to this
Regulation, read with the correlation table in Annex II. -/
def referencesConstruedAsThisRegulation : Bool := true

def hasCorrelationTable : Bool := true

theorem repealed_is_not_this_regulation : repealedRegulation ≠ "2015/941" := by decide

theorem references_construed : referencesConstruedAsThisRegulation = true := rfl

theorem correlation_table_present : hasCorrelationTable = true := rfl

/-! ## Art. 15: entry into force -/

/-- Adoption at Strasbourg, 9 June 2015. -/
def adoption : Date := ⟨2015, 6, 9⟩

/-- Publication in OJ L 160 of 25 June 2015, p. 76. -/
def publication : Date := ⟨2015, 6, 25⟩

/-- Art. 15: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  OfficialJournal.entryIntoForce publication (some .twentiethDay)

theorem adoption_before_publication : adoption < publication := by decide

theorem adoption_to_publication_days : publication.toDays - adoption.toDays = 16 := by decide

theorem entryIntoForce_eq : entryIntoForce = ⟨2015, 7, 15⟩ := by decide

theorem entry_after_publication : publication < entryIntoForce := by decide

theorem entry_twenty_days_after_publication :
    entryIntoForce.toDays = publication.toDays + 20 :=
  OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 15: the Regulation is binding in its entirety and directly applicable in all Member
States. -/
def binding_in_entirety_and_directly_applicable : Bool := true

theorem binding_directly_applicable :
    binding_in_entirety_and_directly_applicable = true := rfl

/-- The Official Journal citation OJ L 160, 25.6.2015, p. 76. -/
def ojCitation : OfficialJournal.OJRef := .issue .L .main 160 publication 76

theorem ojCitation_wellformed : ojCitation.wellFormed = true := by decide

theorem ojCitation_text : ojCitation.cite = "OJ L 160, 25.6.2015, p. 76" := by decide

theorem eli_value :
    OfficialJournal.eli .reg 2015 941 = "http://data.europa.eu/eli/reg/2015/941/oj" := rfl

end EuLaw.ExternalRelations.NorthMacedoniaSAA
