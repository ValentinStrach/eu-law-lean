import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 519/92: procedures for applying the Interim Agreement with Hungary

Source: Council Regulation (EEC) No 519/92 of 27 February 1992 on certain procedures for
applying the Interim Agreement on trade and trade-related matters between the European Economic
Community and the Republic of Hungary, OJ L 56, 29.2.1992, p. 1, ELI
<http://data.europa.eu/eli/reg/1992/519/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31992R0519>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 11: entry into force on 1 March 1992, the day following the OJ of 29 February 1992, and
  application from 1 March 1992 or the Interim Agreement's entry into force, whichever is later.

## Provisions modelled

* Art. 5(1): the safeguard cascade, five working days to inform, ten to refer to the Council,
  twenty for the Council's decision, the three periods proved strictly ordered and each computed
  with `addWorkingDays`, with the lower bound of five calendar days proved.
* Art. 5(4): the thirty-day consultation period under Regulation 1182/71, and the possibility of
  taking measures at the end of the consultations OR on expiry of the period, the disjunction
  proved.
* Art. 6(2): the Commission's five-working-day decision on a Member State request, proved the
  same period as the first step of Art. 5.
* Art. 11: the application date, 1 March 1992 or the Agreement's entry into force, whichever is
  later, as a `latest` function, with both cases proved and the result proved never before
  either date.

## Assumptions and readings

* Working days use `addWorkingDays` of `Institutions/AccessToDocuments`, holidays being a
  parameter; "twenty working days" is the Council's period after the consultations.
* Not modelled: the agricultural procedures (Arts. 1, 8), the anti-dumping rules (Art. 4), the
  compatibility decisions (Art. 3), the exclusions (Art. 7), the notification duty (Art. 9) and
  the Treaty safeguard reservation (Art. 10).
-/

namespace EuLaw.ExternalRelations.HungaryInterimProcedures

open EuLaw.Time EuLaw.Institutions

/-! ## Art. 5(1): the safeguard cascade -/

/-- Art. 5(1): the Commission informs within five working days of the request. -/
def informationWorkingDays : Nat := 5

/-- Art. 5(1): a Member State may refer the decision to the Council within ten working days. -/
def referralWorkingDays : Nat := 10

/-- Art. 5(1): the Council decides within twenty working days of the consultations. -/
def councilDecisionWorkingDays : Nat := 20

/-- The three periods are strictly ordered. -/
theorem working_days_ordered :
    informationWorkingDays < referralWorkingDays ∧
      referralWorkingDays < councilDecisionWorkingDays :=
  ⟨by decide, by decide⟩

/-- The end of the five-working-day period, counted from the request (holidays are a
    parameter). -/
def informationDeadline (hol : List Date) (request : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol request.toDays informationWorkingDays

/-- Five working days never fall before five calendar days. -/
theorem five_days_le_informationDeadline (hol : List Date) (d : Date) :
    d.toDays + 5 ≤ informationDeadline hol d :=
  AccessToDocuments.le_addWorkingDays hol d.toDays 5

/-- A later request never shortens the deadline. -/
theorem informationDeadline_mono (hol : List Date) {a b : Date} (h : a.toDays ≤ b.toDays) :
    informationDeadline hol a ≤ informationDeadline hol b :=
  AccessToDocuments.addWorkingDays_mono_start hol h 5

/-- The referral deadline, ten working days. -/
def referralDeadline (hol : List Date) (request : Date) : Nat :=
  AccessToDocuments.addWorkingDays hol request.toDays referralWorkingDays

/-- The referral comes after the information. -/
theorem information_before_referral (hol : List Date) (d : Date) :
    informationDeadline hol d ≤ referralDeadline hol d :=
  AccessToDocuments.addWorkingDays_mono hol d.toDays (by decide)

/-! ## Art. 5(4): the consultation period -/

/-- Art. 5(4): consultations within the Joint Committee are deemed completed thirty days after
    the notification (a Regulation 1182/71 period). -/
def consultationDeadline (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.days 30)

/-- The deadline never falls before thirty days after the notification. -/
theorem thirty_days_le_consultationDeadline (hol : List Date) (d : Date) :
    d.toDays + 30 ≤ consultationDeadline hol d :=
  Reg1182_71.days_le_periodEnd hol d 30

/-- Art. 5(4): measures may be taken at the end of the consultations or on expiry of the
    thirty days. -/
def mayTakeMeasures (consultationsCompleted periodExpired : Bool) : Bool :=
  consultationsCompleted || periodExpired

/-- Completed consultations suffice. -/
theorem measures_after_consultations : mayTakeMeasures true false = true := rfl

/-- Expiry of the period suffices. -/
theorem measures_after_expiry : mayTakeMeasures false true = true := rfl

/-- Neither does not. -/
theorem no_measures_meanwhile : mayTakeMeasures false false = false := rfl

/-! ## Art. 6(2): urgency -/

/-- Art. 6(2): the Commission decides within five working days of a Member State request. -/
theorem same_five_days : (5 : Nat) = informationWorkingDays := rfl

/-! ## Art. 11: entry into force and application -/

/-- OJ L 56 of 29 February 1992. -/
def publication : Date := ⟨1992, 2, 29⟩

/-- Art. 11: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := d.addDays 1

/-- The Regulation entered into force on 1 March 1992 (a Sunday). -/
theorem entryIntoForce_eq : entryOn publication = ⟨1992, 3, 1⟩ := by decide

/-- Art. 11: the application date is 1 March 1992 or the Agreement's entry into force,
    whichever is later. -/
def earliestApplication : Date := ⟨1992, 3, 1⟩

/-- The later of two dates. -/
def latest (a b : Date) : Date :=
  if a ≤ b then b else a

/-- The application date is one of the two. -/
theorem application_is_one_of (agreementEntry : Date) :
    latest earliestApplication agreementEntry = earliestApplication ∨
      latest earliestApplication agreementEntry = agreementEntry := by
  unfold latest
  split
  · exact Or.inr rfl
  · exact Or.inl rfl

/-- It is never before 1 March 1992. -/
theorem not_before_march (agreementEntry : Date) :
    earliestApplication ≤ latest earliestApplication agreementEntry := by
  unfold latest
  by_cases h : earliestApplication ≤ agreementEntry
  · rw [ite_eq_left h]
    exact h
  · rw [ite_eq_right h]
    exact Nat.le_refl _

/-- With an earlier Agreement date, 1 March 1992 applies. -/
theorem earlier_agreement :
    latest earliestApplication ⟨1992, 2, 1⟩ = earliestApplication := by
  unfold latest
  rw [ite_eq_right (by decide)]

/-- With a later Agreement date, that date applies. -/
theorem later_agreement :
    latest earliestApplication ⟨1992, 5, 1⟩ = ⟨1992, 5, 1⟩ := by
  unfold latest
  rw [ite_eq_left (by decide)]

/-! ## Arts. 1 to 4, 7 to 10: which procedure applies -/

/-- The situations the Regulation routes to a procedure. -/
inductive Situation where
  /-- Art. 1: levy products and CN 0711 90 50, 2003 10 10 under Art. 14(2), (4). -/
  | levyAgriculture
  /-- Art. 2: measures of Arts. 22 and 43(2) of the Agreement. -/
  | jointCommitteeReferral
  /-- Art. 3(1): practice justifying Community measures under Art. 32. -/
  | practiceByHungary
  /-- Art. 3(1): the same, for aid covered by Regulation 2423/88. -/
  | practiceAidUnder2423
  /-- Art. 3(2): practice that may trigger Hungarian measures under Art. 32. -/
  | practiceByCommunity
  /-- Art. 4: dumping under Art. 23 of the Agreement. -/
  | dumping
  /-- Art. 8: agricultural safeguard under Arts. 15 or 24. -/
  | agriculturalSafeguard
  /-- Other safeguard cases under Arts. 5 and 6. -/
  | otherSafeguard
  deriving DecidableEq, Repr

/-- The procedure used. -/
inductive Procedure where
  /-- Management committee procedure of Art. 26 of Regulation 2727/75 or the corresponding CMO rule (Arts. 1 and 8). -/
  | cmoCommittee
  /-- Council under Art. 113 of the Treaty (Arts. 2 and 3(1)). -/
  | councilArt113
  /-- Regulation 2423/88 (Arts. 3(1) and 4). -/
  | antiDumpingReg2423
  /-- Commission decision on Arts. 85, 86 and 92 criteria (Art. 3(2)). -/
  | commissionCompetitionCriteria
  /-- The safeguard procedure of Arts. 5 and 6. -/
  | arts5and6
  deriving DecidableEq, Repr

/-- Arts. 1 to 4 and 8. -/
def procedure : Situation → Procedure
  | .levyAgriculture => .cmoCommittee
  | .jointCommitteeReferral => .councilArt113
  | .practiceByHungary => .councilArt113
  | .practiceAidUnder2423 => .antiDumpingReg2423
  | .practiceByCommunity => .commissionCompetitionCriteria
  | .dumping => .antiDumpingReg2423
  | .agriculturalSafeguard => .cmoCommittee
  | .otherSafeguard => .arts5and6

/-- Art. 1 second sentence: import certificates may be introduced where the CMO has none. -/
def mayIntroduceImportCertificates (cmoHasCertificates : Bool) : Bool := !cmoHasCertificates

/-- Art. 2: the Commission may propose on its own initiative or at a Member State's request. -/
def commissionMayPropose (ownInitiative memberStateRequest : Bool) : Bool :=
  ownInitiative || memberStateRequest

/-- Art. 3(1) last sentence: measures only under the conditions of Art. 32(6) of the Agreement. -/
def measureAllowed (art32_6Met : Bool) : Bool := art32_6Met

/-- Art. 7: Arts. 5 and 6 do not apply to products of Protocol 1 (textiles). -/
def arts5and6Apply (protocol1Product : Bool) (s : Situation) : Bool :=
  !protocol1Product && procedure s == .arts5and6

/-- Art. 8 proviso: the CMO route needs the conditions of Art. 15 or Art. 27(2), (3). -/
def agriculturalRouteOpen (art15Met art27Met : Bool) : Bool := art15Met || art27Met

/-- Art. 9: the Commission notifies the Joint Committee on behalf of the Community. -/
inductive Notifier where
  | commission
  | council
  | memberState
  deriving DecidableEq, Repr

def jointCommitteeNotifier : Notifier := .commission

/-- Art. 10: Treaty safeguards (Arts. 108 and 109) remain available. -/
def treatySafeguardsAvailable : Bool := true

/-- Arts. 1 and 8 route agricultural cases to the CMO procedure. -/
theorem agriculture_cmo :
    procedure .levyAgriculture = .cmoCommittee ∧
      procedure .agriculturalSafeguard = .cmoCommittee := ⟨rfl, rfl⟩

/-- Art. 3(1): aid under 2423/88 leaves the Art. 113 route. -/
theorem aid_route : procedure .practiceAidUnder2423 ≠ procedure .practiceByHungary := by decide

/-- Art. 7: Protocol 1 products never use Arts. 5 and 6. -/
theorem protocol1_excluded (s : Situation) : arts5and6Apply true s = false := by
  simp [arts5and6Apply]

/-- Art. 8 derogation: an agricultural safeguard is outside Arts. 5 and 6. -/
theorem agri_outside (p : Bool) : arts5and6Apply p .agriculturalSafeguard = false := by
  cases p <;> rfl

/-- Art. 9. -/
theorem notifier_commission : jointCommitteeNotifier = .commission := rfl

end EuLaw.ExternalRelations.HungaryInterimProcedures
