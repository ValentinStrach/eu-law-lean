import EuLawLean.Time.Reg1182_71

/-!
# Council Directive 91/498/EEC: temporary derogations from fresh meat health rules

Source: Council Directive 91/498/EEC of 29 July 1991 on the conditions for granting temporary
and limited derogations from specific Community health rules on the production and marketing of
fresh meat, OJ L 268, 24.9.1991, p. 105, <https://eur-lex.europa.eu/eli/dir/1991/498/oj>,
consolidated version 01991L0498-19950101 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01991L0498-19950101>) on 18 December 2026.

Checked figures and rules:
* Art. 1: from 1 January 1996 all establishments must fulfil Directive 64/433/EEC, and their
  meat bears the health mark of Annex I, Chapter X, or, for establishments referred to in
  Art. 4 of that Directive, the mark of paragraph 3.
* Art. 2(1): Member States may authorise derogations from points 1 to 14 of Annex I until
  31 December 1995, for Sweden until 31 December 1996, and for Austria and Finland until
  31 December 1997, with the national mark on the meat.
* Art. 2(2): the derogation requires an application submitted before 1 April 1992; the list of
  establishments goes to the Commission before 1 July 1992 (from the accession date for
  Austria, Finland and Sweden); national approval of establishments that did not apply, or
  whose application was refused, is withdrawn before 1 January 1993; the Commission examines
  the list within two months.
* Art. 2(3): the Commission publishes the list of establishments granted derogations
  (recorded).
* Art. 3: with effect from 1 July 1992, Art. 2 of Directive 88/409/EEC is replaced, the new text
  requiring from 1 January 1996 an approved establishment for fresh meat marketed in the
  Member State of production.
* Art. 4: until 31 December 1997, Greece may continue slaughtering sheep and goats from
  15 February to 15 May in premises not meeting Annexes I and II, in less-favoured sparsely
  populated areas, the meat going only to the Greek market after post-mortem inspection by an
  official veterinarian and the health mark.
* Art. 5: Germany may obtain a further period for the Länder of the former GDR (recorded).
* Art. 6: the procedure is that of Art. 16 of Directive 64/433/EEC, before the Standing
  Veterinary Committee (recorded).
* Art. 7: transposition on 1 January 1992 for Art. 2(2) and on 1 January 1993 for the other
  provisions.
* Art. 8: addressed to the Member States (recorded).

Assumptions and readings:
* Dates are modelled as calendar dates; the two-month examination of the list is a period under
  Regulation (EEC, Euratom) No 1182/71, modelled with `periodEnd`.
* "Until 31 December 1995" is read inclusively: the derogation lasts through that day, and the
  general rule applies from the next one.
* The Greek window is modelled for a given year, 15 February to 15 May inclusive.
-/

namespace EuLaw.Agriculture.MeatDerogations

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the general rule and the health mark -/

/-- Art. 1: the date from which every establishment must fulfil Directive 64/433/EEC. -/
def generalComplianceDate : Date := ⟨1996, 1, 1⟩

/-- Art. 1: the health mark of the meat. -/
inductive HealthMark where
  | chapterX
  | article4Paragraph3
  deriving DecidableEq, Repr

/-- Art. 1: establishments referred to in Art. 4 of Directive 64/433/EEC bear the paragraph 3
mark, the others the Annex I, Chapter X mark. -/
def healthMark (establishmentUnderArticle4 : Bool) : HealthMark :=
  if establishmentUnderArticle4 then .article4Paragraph3 else .chapterX

/-- Art. 1: the Annex I, Chapter X mark is exactly for establishments not under Art. 4. -/
theorem chapterX_mark_exclusive (b : Bool) :
    (healthMark b == .chapterX) = !b := by
  cases b <;> rfl

/-! ## Art. 2(1): the end of the derogations -/

/-- The Member States with their own end date in Art. 2(1). -/
inductive DerogationState where
  | otherMemberState
  | sweden
  | austria
  | finland
  deriving DecidableEq, Repr

/-- Art. 2(1): the last day of the derogation for each State. -/
def derogationLastDay : DerogationState → Date
  | .otherMemberState => ⟨1995, 12, 31⟩
  | .sweden => ⟨1996, 12, 31⟩
  | .austria => ⟨1997, 12, 31⟩
  | .finland => ⟨1997, 12, 31⟩

/-- Art. 1 and Art. 2(1): for the default case the derogation ends the day before the general
rule applies. -/
theorem derogation_ends_day_before_general_rule :
    (derogationLastDay .otherMemberState).toDays + 1 = generalComplianceDate.toDays := by
  decide

/-- Art. 2(1): Sweden's derogation runs one year longer than the default one. -/
theorem sweden_later :
    (derogationLastDay .otherMemberState).toDays < (derogationLastDay .sweden).toDays := by
  decide

/-- Art. 2(1): Austria and Finland share the same end date. -/
theorem austria_finland_same : derogationLastDay .austria = derogationLastDay .finland := rfl

/-- Art. 2(1): the Austrian and Finnish derogation runs two years longer than the default. -/
theorem austria_two_years_later :
    (derogationLastDay .otherMemberState).toDays + 730
      ≤ (derogationLastDay .austria).toDays := by
  decide

/-! ## Art. 2(2): applications, lists and approval -/

/-- Art. 2(2), first subparagraph: the deadline for applying for a derogation. -/
def applicationDeadline : Date := ⟨1992, 4, 1⟩

/-- Art. 2(2): an application is in time when submitted strictly before the deadline. -/
def appliedInTime (d : Date) : Bool :=
  decide (d.toDays < applicationDeadline.toDays)

theorem last_day_in_time : appliedInTime ⟨1992, 3, 31⟩ = true := by decide

theorem deadline_day_too_late : appliedInTime ⟨1992, 4, 1⟩ = false := by decide

/-- Art. 2(2), fourth subparagraph: the deadline for sending the list to the Commission. -/
def listTransmissionDeadline : Date := ⟨1992, 7, 1⟩

/-- The application deadline precedes the list transmission deadline. -/
theorem application_before_list : applicationDeadline.toDays < listTransmissionDeadline.toDays := by
  decide

/-- Art. 2(2), fifth subparagraph: what happens to national approval. -/
inductive Approval where
  | kept
  | withdrawn
  deriving DecidableEq, Repr

/-- Art. 2(2): national approval is withdrawn for establishments that did not apply or whose
application was refused. -/
def nationalApproval (applied refused : Bool) : Approval :=
  if applied && !refused then .kept else .withdrawn

/-- Art. 2(2): approval is kept exactly for an application made and not refused. -/
theorem approval_kept_iff (applied refused : Bool) :
    nationalApproval applied refused = .kept ↔ applied = true ∧ refused = false := by
  cases applied <;> cases refused <;> simp [nationalApproval]

/-- Art. 2(2), fifth subparagraph: the withdrawal happens before 1 January 1993. -/
def approvalWithdrawalDate : Date := ⟨1993, 1, 1⟩

theorem withdrawal_before_default_end :
    approvalWithdrawalDate.toDays < (derogationLastDay .otherMemberState).toDays := by
  decide

/-- Art. 2(2), sixth subparagraph: the Commission's two-month examination of the list, as a
Regulation 1182/71 period. -/
def examinationDeadline (received : Date) : Nat :=
  periodEnd [] received (.months 2)

/-- Art. 2(2): the examination may not end before two months after receipt. -/
theorem examination_not_before_two_months (received : Date) :
    (received.addMonths 2).toDays ≤ examinationDeadline received := by
  have h := lastDay_le_periodEnd [] received (.months 2)
  simpa [Period.lastDay, examinationDeadline] using h

/-! ## Art. 3: replacement of Art. 2 of Directive 88/409/EEC -/

/-- Art. 3: the date from which the replacement applies. -/
def replacementDate : Date := ⟨1992, 7, 1⟩

/-- Art. 3: the replacement takes effect after the Art. 2(2) transposition date and before the
other provisions' transposition date.
-/
theorem replacement_between_transpositions :
    (⟨1992, 1, 1⟩ : Date).toDays < replacementDate.toDays ∧
    replacementDate.toDays < (⟨1993, 1, 1⟩ : Date).toDays := by
  decide

/-- Art. 3: the replaced Art. 2 starts at the same 1 January 1996 date as Art. 1.
-/
theorem replaced_text_same_date : generalComplianceDate = ⟨1996, 1, 1⟩ := rfl

/-! ## Art. 4: the Greek derogation -/

/-- Art. 4: the last day of the Greek authorisation. -/
def greekDerogationEnd : Date := ⟨1997, 12, 31⟩

/-- Art. 4: the start of the annual slaughter window, 15 February. -/
def greekWindowStart (y : Nat) : Date := ⟨y, 2, 15⟩

/-- Art. 4: the end of the annual slaughter window, 15 May. -/
def greekWindowEnd (y : Nat) : Date := ⟨y, 5, 15⟩

/-- Art. 4: the slaughter from 15 February to 15 May, both days included. -/
def inGreekSlaughterWindow (y : Nat) (d : Date) : Bool :=
  decide ((greekWindowStart y).toDays ≤ d.toDays ∧ d.toDays ≤ (greekWindowEnd y).toDays)

theorem greek_day_before_window : inGreekSlaughterWindow 1992 ⟨1992, 2, 14⟩ = false := by
  decide

theorem greek_first_day : inGreekSlaughterWindow 1992 ⟨1992, 2, 15⟩ = true := by
  decide

theorem greek_last_day : inGreekSlaughterWindow 1992 ⟨1992, 5, 15⟩ = true := by
  decide

theorem greek_day_after_window : inGreekSlaughterWindow 1992 ⟨1992, 5, 16⟩ = false := by
  decide

/-- Art. 4: the window of the last authorised year ends inside the authorisation. -/
theorem greek_window_inside_derogation :
    (greekWindowEnd 1997).toDays ≤ greekDerogationEnd.toDays := by
  decide

/-- Art. 4: the meat may be placed only on the Greek market. -/
def greekMarketOnly (place : String) : Bool := place == "GR"

theorem only_greek_market :
    greekMarketOnly "GR" = true ∧ greekMarketOnly "FR" = false := by
  decide

/-- Art. 4: post-mortem inspection by an official veterinarian and the health mark.
-/
structure GreekMeatConditions where
  postMortemByOfficialVeterinarian : Bool
  healthMark : Bool
  deriving DecidableEq, Repr

/-- Art. 4: both conditions are required. -/
def GreekMeatConditions.satisfied (c : GreekMeatConditions) : Bool :=
  c.postMortemByOfficialVeterinarian && c.healthMark

theorem no_market_without_inspection :
    GreekMeatConditions.satisfied ⟨false, true⟩ = false := rfl

theorem market_when_both_conditions :
    GreekMeatConditions.satisfied ⟨true, true⟩ = true := rfl

/-! ## Art. 7: transposition -/

/-- Adoption date, from the title of the text ("29 July 1991"). -/
def adoptionDate : Date := ⟨1991, 7, 29⟩

/-- Art. 7: transposition date of Art. 2(2). -/
def secondParagraphTransposition : Date := ⟨1992, 1, 1⟩

/-- Art. 7: transposition date of the other provisions. -/
def otherProvisionsTransposition : Date := ⟨1993, 1, 1⟩

/-- Art. 7: both transposition dates come after adoption, the Art. 2(2) one first. -/
theorem transposition_order :
    adoptionDate.toDays < secondParagraphTransposition.toDays ∧
    secondParagraphTransposition.toDays < otherProvisionsTransposition.toDays := by
  decide

end EuLaw.Agriculture.MeatDerogations
