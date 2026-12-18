import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2009/34/EC: common provisions for measuring instruments

Source: Directive 2009/34/EC of the European Parliament and of the Council of 23 April 2009
relating to common provisions for both measuring instruments and methods of metrological
control (Recast), OJ L 106, 28.4.2009, p. 7,
<https://eur-lex.europa.eu/eli/dir/2009/34/oj>, consolidated version 02009L0034-20190726
(as amended by the 2019 act published OJ L 198, 25.7.2019), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02009L0034-20190726>) on 18 December 2026.

Checked figures and rules:
* Art. 1: scope, instruments and units of measurement with metrological control.
* Art. 2 to Art. 4: EC pattern approval, its admission to initial verification, ancillary
  equipment, and the certificate (recorded).
* Art. 5(1): pattern approval valid for 10 years, extendable for successive 10-year periods,
  with no limit on the number of instruments.
* Art. 5(2): pattern approval with limited effect for new techniques, for at most two years,
  extendable by up to three years.
* Art. 6 and Art. 11: the special sign or symbol where approval or verification is not
  required (recorded).
* Art. 7(1): the three grounds for withdrawal (non-conformity, metrological requirements not
  met, approval granted improperly); Art. 7(2): withdrawal is mandatory on a defect of a
  general nature.
* Art. 8(1): initial verification of a new or reconditioned instrument; Art. 8(4): the
  obligation lasts until the end of the year following the year of marking.
* Art. 9(2): the four examination aspects (metrological characteristics, maximum errors,
  construction, inscriptions and marking).
* Art. 13: each Member State notifies the authorised services, agencies and institutes.
* Art. 15: control of instruments in service (recorded).
* Art. 16 and Art. 16a: delegated acts for Annexes I and II, for five years from 26 July 2019,
  with a report nine months before the end and opposition three months before it.
* Art. 18: refusal, withdrawal or prohibition decisions must state their reasons and notify the
  remedies and time limits.
* Art. 19: Member States communicate their national provisions.
* Art. 20: Directive 71/316/EEC repealed, without prejudice to the transposition time limits of
  Annex III, Part B (six entries, from 30 January 1973 to 9 March 2008).
* Art. 21: entry into force on the 20th day following publication.
* Art. 22: addressed to the Member States (recorded).

Assumptions and readings:
* Dates are calendar dates; the extension of a pattern approval is read as a further period of
  the same length.
* Not modelled: the Annexes (approval application and certificate, EC marks, the repealed acts
  and their amendments, the correlation table) and the procedural details of Arts. 2 to 4, 6,
  10 to 12 and 14.
-/

namespace EuLaw.InternalMarket.MeasuringInstruments2009

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 5: validity of pattern approval -/

/-- Art. 5(1): the validity of EC pattern approval, in years. -/
def approvalValidityYears : Nat := 10

/-- Art. 5(1): the number of instruments under an approved pattern is not limited. -/
def manufactureLimit : Option Nat := none

theorem no_manufacture_limit : manufactureLimit = none := rfl

/-- Art. 5(1): the expiry of an approval granted on `d`. -/
def approvalExpiry (d : Date) : Date := d.addMonths (12 * approvalValidityYears)

/-- Art. 5(1): two successive ten-year periods are twenty years. -/
theorem two_periods_twenty_years :
    (approvalExpiry (approvalExpiry ⟨2000, 1, 1⟩)).toDays
      = ((⟨2000, 1, 1⟩ : Date).addMonths 240).toDays := by
  decide

/-- Art. 5(1): an approval expires after the date it was granted. -/
theorem expiry_after_grant :
    (⟨2000, 1, 1⟩ : Date).toDays < (approvalExpiry ⟨2000, 1, 1⟩).toDays := by
  decide

/-- Art. 5(2): the base validity of a limited-effect approval, in years. -/
def limitedApprovalBaseYears : Nat := 2

/-- Art. 5(2): the maximum extension, in years. -/
def limitedApprovalExtensionYears : Nat := 3

/-- Art. 5(2): the maximum total validity. -/
def limitedApprovalMaxYears : Nat :=
  limitedApprovalBaseYears + limitedApprovalExtensionYears

/-- Art. 5: the limited-effect approval is shorter than a normal one. -/
theorem limited_shorter_than_normal : limitedApprovalMaxYears < approvalValidityYears := by
  decide

/-- Art. 5(2): the maximum total is five years. -/
theorem limited_max_five_years : limitedApprovalMaxYears = 5 := rfl

/-! ## Art. 7: withdrawal -/

/-- Art. 7(1): the three grounds for withdrawal. -/
inductive WithdrawalGround where
  | nonConformity
  | metrologicalRequirementsNotMet
  | grantedImproperly
  deriving DecidableEq, Repr

/-- Art. 7(1)(a) to (c): the three grounds. -/
def withdrawalGrounds : List WithdrawalGround :=
  [.nonConformity, .metrologicalRequirementsNotMet, .grantedImproperly]

theorem withdrawalGrounds_count : withdrawalGrounds.length = 3 := rfl

theorem withdrawalGrounds_distinct : withdrawalGrounds.eraseDups.length = 3 := by decide

/-- Art. 7(2): withdrawal is mandatory on a defect of a general nature. -/
def withdrawalMandatory (defectOfGeneralNature : Bool) : Bool :=
  defectOfGeneralNature

theorem mandatory_with_general_defect : withdrawalMandatory true = true := rfl

theorem not_mandatory_without_general_defect : withdrawalMandatory false = false := rfl

/-! ## Art. 8: initial verification -/

/-- Art. 8(1): the state of an instrument presented for verification. -/
inductive InstrumentState where
  | new
  | reconditioned
  | inService
  deriving DecidableEq, Repr

/-- Art. 8(1): initial verification covers a new or reconditioned instrument. -/
def requiresInitialVerification : InstrumentState → Bool
  | .new => true
  | .reconditioned => true
  | .inService => false

theorem new_requires_verification : requiresInitialVerification .new = true := rfl

theorem reconditioned_requires_verification : requiresInitialVerification .reconditioned = true :=
  rfl

theorem in_service_does_not : requiresInitialVerification .inService = false := rfl

/-- Art. 8(4): the obligation lasts until the end of the year following the year of marking
(unless a separate Directive provides for longer). -/
def obligationEndYear (markYear : Nat) : Nat :=
  markYear + 1

theorem obligation_extends_past_mark_year (y : Nat) : y < obligationEndYear y := by
  unfold obligationEndYear
  omega

/-! ## Art. 9: the examination aspects -/

/-- Art. 9(2): the four aspects examined at initial verification. -/
inductive ExaminationAspect where
  | metrologicalCharacteristics
  | maximumPermissibleErrors
  | construction
  | inscriptionsAndMarking
  deriving DecidableEq, Repr

/-- Art. 9(2)(a) to (d): the four aspects. -/
def examinationAspects : List ExaminationAspect :=
  [.metrologicalCharacteristics, .maximumPermissibleErrors, .construction,
   .inscriptionsAndMarking]

theorem examinationAspects_count : examinationAspects.length = 4 := rfl

theorem examinationAspects_distinct : examinationAspects.eraseDups.length = 4 := by decide

/-! ## Art. 13: notified bodies -/

/-- Art. 13: examinations only by a notified service, agency or institute. -/
def mayExamine (notified : Bool) : Bool :=
  notified

theorem no_examination_unless_notified : mayExamine false = false := rfl

/-! ## Art. 16a: the delegation -/

/-- Art. 16a(2): the start of the delegation, 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 16a(2): the delegation lasts five years. -/
def delegationYears : Nat := 5

/-- Art. 16a(2): the end of the five-year period. -/
def delegationEnd : Date := delegationStart.addMonths (12 * delegationYears)

/-- Art. 16a(2): the report comes nine months before the end. -/
theorem report_nine_months_before_end :
    (⟨2023, 10, 26⟩ : Date).addMonths 9 = delegationEnd := by
  decide

/-- Art. 16a(2): opposition is possible until three months before the end. -/
theorem opposition_three_months_before_end :
    (⟨2024, 4, 26⟩ : Date).addMonths 3 = delegationEnd := by
  decide

/-! ## Art. 18: refusal decisions -/

/-- Art. 18: the content required of a refusal, withdrawal or prohibition decision. -/
structure RefusalDecision where
  /-- Art. 18: the decision states its reasons. -/
  reasonsStated : Bool
  /-- Art. 18: the party is told of the remedies and time limits. -/
  remediesInformed : Bool
  deriving DecidableEq, Repr

/-- Art. 18: the decision is complete when it both states reasons and informs of remedies. -/
def RefusalDecision.complete (r : RefusalDecision) : Bool :=
  r.reasonsStated && r.remediesInformed

/-- Art. 18: both elements are required. -/
theorem complete_iff (r : RefusalDecision) :
    r.complete = true ↔ r.reasonsStated = true ∧ r.remediesInformed = true := by
  cases r with
  | mk a b => cases a <;> cases b <;> simp [RefusalDecision.complete]

/-! ## Art. 20: transposition time limits of the repealed Directive -/

/-- Annex III, Part B: the time limits for transposition of Directive 71/316/EEC and its
amending acts. -/
def supersededTranspositionDates : List (String × Date) :=
  [("71/316", ⟨1973, 1, 30⟩), ("83/575", ⟨1985, 1, 1⟩), ("87/354", ⟨1987, 12, 31⟩),
   ("87/355", ⟨1987, 12, 31⟩), ("2006/96", ⟨2007, 1, 1⟩), ("2007/13", ⟨2008, 3, 9⟩)]

theorem supersededDates_count : supersededTranspositionDates.length = 6 := rfl

/-- Art. 20: the six entries are in non-decreasing date order. -/
theorem supersededDates_ordered :
    ((supersededTranspositionDates.map (·.2)).zip
        ((supersededTranspositionDates.map (·.2)).drop 1) |>.all
      (fun p => decide (p.1.toDays ≤ p.2.toDays))) = true := by
  decide

/-- Art. 20: the latest time limit is the 9 March 2008 one. -/
theorem latest_superseded_date :
    (supersededTranspositionDates.map (·.2)).all
      (fun d => decide (d.toDays ≤ (⟨2008, 3, 9⟩ : Date).toDays)) = true := by
  decide

/-- Art. 20: the original Directive's time limit is the earliest. -/
theorem earliest_superseded_date :
    (supersededTranspositionDates.map (·.2)).all
      (fun d => decide (((⟨1973, 1, 30⟩ : Date).toDays) ≤ d.toDays)) = true := by
  decide

/-! ## Art. 21: entry into force -/

/-- Publication date, from the OJ header ("28.4.2009"). -/
def publicationDate : Date := ⟨2009, 4, 28⟩

/-- Art. 21: entry into force on the 20th day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 21: entry into force on 18 May 2009. -/
theorem entry_is_may : entryDate.toDays = (⟨2009, 5, 18⟩ : Date).toDays := by
  decide

end EuLaw.InternalMarket.MeasuringInstruments2009
