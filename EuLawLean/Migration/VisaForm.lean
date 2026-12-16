import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Citizenship.VisaFormat

/-!
# Regulation (EC) No 333/2002: uniform format for forms for affixing a visa

Council Regulation (EC) No 333/2002 of 18 February 2002 on a uniform format for forms for
affixing the visa issued by Member States to persons holding travel documents not recognised by
the Member State drawing up the form, OJ L 53, 23.2.2002, p. 4,
ELI <http://data.europa.eu/eli/reg/2002/333/oj>, CELEX 32002R0333.

## Version used

The only consolidated text, of 23 February 2002 (02002R0333-20020223), which is the original
text: the Regulation has never been amended. No pending proposal is modelled.

The Regulation is the companion of Regulation (EC) No 1683/95 on the uniform format for visas
(module `EuLaw.Citizenship.VisaFormat`): it shares its committee (Art. 6(1)), and the rules
on holders' requests and printing bodies (Arts. 3 and 4) reuse the definitions of that module.

## Checked figures and rules

* Art. 1(1): the form is the document issued by a Member State to the holder of a travel
  document that this Member State does not recognise, and the visa is affixed to it.
* Art. 1(2): the form corresponds to the Annex model. Art. 1(3): each Member State decides
  whether dependants receive separate visa sheets.
* Art. 2: the technical specifications, (a) security features and (b) filling in, are adopted
  under the committee procedure. The text refers to "the procedure referred to in Article 5(2)",
  but the committee procedure is in Art. 6(2) (Art. 5 is on recognition): this is an obvious
  cross-reference error and is read as Art. 6(2).
* Art. 3, first paragraph: the specifications are secret, available only to the designated
  printing bodies and to persons duly authorised by a Member State or the Commission.
* Art. 3, second paragraph: one printing body per Member State, notified to the Commission and
  the other Member States, possibly shared by several Member States, and changeable with the
  same information duty.
* Art. 4: the holder may verify the personal particulars and, where appropriate, ask for
  corrections or deletions; no machine-readable information unless provided for in the Annex
  or mentioned in the travel document.
* Art. 5: recognition of States, territorial units and documents stays a national competence.
* Art. 6(1): the committee of Art. 6 of Regulation (EC) No 1683/95. Art. 6(2): Arts. 5 and 7
  of Decision 1999/468/EC, with a period of two months under its Art. 5(6).
* Art. 7: other uses of the uniform format need measures that exclude confusion.
* Art. 8: use of the uniform format no later than two years after the adoption of the
  Art. 2(a) measures; authorisations already issued in another format stay valid unless the
  Member State decides otherwise.
* Art. 9: entry into force on the day of publication, 23 February 2002.

## Assumptions

* Recognition of a travel document by the issuing Member State is a Boolean input (Art. 5).
* The date of adoption of the Art. 2(a) measures is an input; "two years" is computed with
  `addMonths 24`, and the uniform format is mandatory from the day after that date.
* Conformity with the Annex model, "where appropriate" in Art. 4, the presence of an item in the
  Annex or the travel document and the anti-confusion measures of Art. 7 are Boolean inputs.

Still outside the model: the Annex model itself and the content of the secret technical
specifications (Arts. 1(2), 2), the data protection rules reserved by Art. 4, and the steps of
the regulatory procedure of Decision 1999/468/EC, which Art. 6(2) applies by reference.
-/

namespace EuLaw.Migration.VisaForm

open EuLaw.Time

/-! ## Dates (Arts. 8 and 9) -/

/-- Publication in OJ L 53 of 23 February 2002. -/
def published : Date := ⟨2002, 2, 23⟩

/-- Art. 9: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 9: the Regulation entered into force on 23 February 2002. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2002, 2, 23⟩ := by decide

/-- Art. 8, first sentence: the last day on which Member States may still issue forms in
    another format, two years after the adoption of the Art. 2(a) measures on `adopted`. -/
def uniformDeadline (adopted : Date) : Date := adopted.addMonths 24

/-- Art. 8, first sentence: the uniform format is mandatory on `d` (`adopted = none`: the
    Art. 2(a) measures have not been adopted, so the period has not started). -/
def uniformMandatory (adopted : Option Date) (d : Date) : Bool :=
  match adopted with
  | none => false
  | some a => decide (uniformDeadline a < d)

/-- Art. 8, first sentence: without the Art. 2(a) measures, the obligation does not arise. -/
theorem not_mandatory_without_measures (d : Date) : uniformMandatory none d = false := rfl

/-- Art. 8, first sentence: once the uniform format is mandatory, it stays mandatory. -/
theorem uniformMandatory_mono (a : Option Date) {d e : Date} (hde : d ≤ e)
    (h : uniformMandatory a d = true) : uniformMandatory a e = true := by
  cases a with
  | none => cases h
  | some a =>
    simp only [uniformMandatory, decide_eq_true_eq] at h ⊢
    exact Nat.lt_of_lt_of_le h hde

/-- Art. 8, second sentence: an authorisation granted already and issued in another format stays
    valid, unless the Member State concerned decides otherwise. -/
def earlierAuthorisationValid (memberStateDecidedOtherwise : Bool) : Bool :=
  !memberStateDecidedOtherwise

/-- Art. 8, second sentence: only a decision of the Member State ends the validity of an
    earlier authorisation; the introduction of the uniform format alone does not. -/
theorem earlier_valid_iff (b : Bool) : earlierAuthorisationValid b = true ↔ b = false := by
  cases b <;> simp [earlierAuthorisationValid]

/-! ## Scope (Arts. 1 and 5) -/

/-- Art. 1(1): where the visa issued by a Member State is affixed. -/
inductive Carrier where
  /-- The travel document itself, which the Member State recognises. -/
  | travelDocument
  /-- The form for affixing a visa, because the Member State does not recognise the travel
      document. -/
  | form
  deriving DecidableEq, Repr

/-- Arts. 1(1) and 5: the carrier of the visa, given whether the issuing Member State recognises
    the travel document (a national decision under Art. 5). -/
def carrier (recognisedByIssuingState : Bool) : Carrier :=
  if recognisedByIssuingState then .travelDocument else .form

/-- Art. 1(1): the form is used exactly when the issuing Member State does not recognise the
    travel document. -/
theorem form_iff (r : Bool) : carrier r = .form ↔ r = false := by
  cases r <;> simp [carrier]

/-- Art. 5: recognition by each Member State, a national competence. -/
abbrev Recognition := String → Bool

/-- Arts. 1(1) and 5: the carrier when Member State `state` issues the visa. -/
def carrierFor (rec : Recognition) (state : String) : Carrier := carrier (rec state)

/-- Art. 5: the same travel document may need a form in one Member State and not in another,
    because each decides on recognition. -/
theorem depends_on_state :
    carrierFor (fun s => s == "A") "A" = .travelDocument ∧
    carrierFor (fun s => s == "A") "B" = .form := by
  constructor <;> rfl

/-- Art. 1(3): the national choice on dependants. -/
structure NationalLaw where
  /-- Art. 1(3): separate visa sheets are issued to the principal and to each dependant. -/
  separateSheets : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(3): the number of visa sheets for a principal accompanied by `dependants`
    dependants. -/
def sheets (l : NationalLaw) (dependants : Nat) : Nat :=
  if l.separateSheets then 1 + dependants else 1

/-- Art. 1(3): a principal travelling alone always gets one sheet. -/
theorem sheets_alone (l : NationalLaw) : sheets l 0 = 1 := by
  unfold sheets; split <;> rfl

/-! ## The form (Arts. 1(2) and 4, second paragraph) -/

/-- Art. 4, second paragraph: an item of information in machine-readable form. -/
structure MrzItem where
  /-- The item is provided for in the Annex. -/
  inAnnex : Bool
  /-- The item is mentioned in the relevant travel document. -/
  inTravelDocument : Bool
  deriving DecidableEq, Repr

/-- Art. 4, second paragraph: the item may be given in machine-readable form. -/
def mrzAllowed (i : MrzItem) : Bool := i.inAnnex || i.inTravelDocument

/-- Art. 4, second paragraph: an item neither in the Annex nor in the travel document is
    excluded. -/
theorem mrz_excluded : mrzAllowed ⟨false, false⟩ = false := rfl

/-- A form for affixing a visa as issued. -/
structure Form where
  /-- Art. 1(2): the form corresponds to the model in the Annex (input). -/
  matchesAnnex : Bool
  /-- Art. 4, second paragraph: the machine-readable items on the form. -/
  mrz : List MrzItem := []
  deriving DecidableEq, Repr

/-- Arts. 1(2) and 4, second paragraph: the form follows the Annex and carries only permitted
    machine-readable information. -/
def formCompliant (f : Form) : Bool := f.matchesAnnex && f.mrz.all mrzAllowed

/-! ## Specifications and committee (Arts. 2, 3 and 6) -/

/-- Art. 2: the matters of the specifications. -/
inductive SpecTopic where
  /-- Art. 2, introductory words: the technical specifications of the uniform format. -/
  | technical
  /-- Art. 2(a): security features and requirements, including anti-forgery standards. -/
  | security
  /-- Art. 2(b): procedures and technical methods for filling in the form. -/
  | fillingIn
  deriving DecidableEq, Repr

/-- Art. 2: the matters adopted by the committee procedure. -/
def specTopics : List SpecTopic := [.technical, .security, .fillingIn]

/-- Art. 2: the list is exhaustive. -/
theorem specTopics_complete (t : SpecTopic) : t ∈ specTopics := by
  cases t <;> decide

/-- Art. 2: the article and paragraph of the committee procedure. The text says "Article 5(2)",
    an obvious cross-reference error (Art. 5 is on recognition); it is read as Art. 6(2). -/
def art2Procedure : Nat × Nat := (6, 2)

/-- Art. 6(2), second subparagraph: the period of Art. 5(6) of Decision 1999/468/EC, in
    months. -/
def committeePeriodMonths : Nat := 2

/-- Art. 6(1), (2): the same committee and the same two-month period as Art. 6 of Regulation
    (EC) No 1683/95. -/
theorem same_period_as_visa_format :
    committeePeriodMonths = EuLaw.Citizenship.VisaFormat.committeePeriodMonths := rfl

/-- Art. 3, first paragraph: who asks for the specifications. -/
inductive Accessor where
  /-- A body designated by a Member State for printing the uniform format. -/
  | printingBody
  /-- A person duly authorised by a Member State. -/
  | authorisedByMemberState
  /-- A person duly authorised by the Commission. -/
  | authorisedByCommission
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3, first paragraph: the secret specifications are made available to the accessor. -/
def mayAccessSpecs : Accessor → Bool
  | .other => false
  | _ => true

/-- Art. 3, first paragraph: unlike Art. 2(2) of Regulation 1683/95, secrecy is not optional;
    both deny access to unauthorised persons. -/
theorem secret_like_visa_format :
    mayAccessSpecs .other = EuLaw.Citizenship.VisaFormat.mayAccessSpecs true false := rfl

/-- Art. 3, second paragraph: designations, as for visa stickers under Art. 3(2) of Regulation
    1683/95. -/
abbrev Designation := EuLaw.Citizenship.VisaFormat.Designation

/-- Art. 3, second paragraph: each Member State has one notified printing body; a body may
    serve two or more Member States. -/
def designationsOk (states : List String) (ds : List Designation) : Bool :=
  EuLaw.Citizenship.VisaFormat.designationsOk states ds

/-- Art. 3, second paragraph: a Member State changes its designated body to `body`; the change
    counts as notified only if the Commission and the other Member States are informed. -/
def changeBody (ds : List Designation) (state body : String) (informed : Bool) :
    List Designation :=
  ds.filter (·.state != state) ++ [{ state, body, notified := informed }]

/-! ## Holders' rights (Art. 4, first paragraph) -/

/-- Art. 4, first paragraph: verification, correction or deletion (as in Art. 4(1) of
    Regulation 1683/95). -/
abbrev HolderRequest := EuLaw.Citizenship.VisaFormat.HolderRequest

/-- Art. 4, first paragraph: the holder may always verify the particulars and may ask for
    corrections or deletions where appropriate (input). -/
def holderEntitled (r : HolderRequest) (appropriate : Bool) : Bool :=
  EuLaw.Citizenship.VisaFormat.holderEntitled r appropriate

/-- Art. 4, first paragraph: verification does not depend on appropriateness. -/
theorem verify_always (b : Bool) : holderEntitled .verify b = true := rfl

/-! ## Other uses (Art. 7) -/

/-- Art. 7: the purpose for which a Member State uses the uniform format. -/
inductive Purpose where
  /-- Art. 1: affixing a visa for the holder of a travel document not recognised. -/
  | art1
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7: the use is lawful for the Art. 1 purpose, or for another purpose with measures
    ensuring no confusion with the Art. 1 form. -/
def useLawful (p : Purpose) (antiConfusionMeasures : Bool) : Bool :=
  p == .art1 || antiConfusionMeasures

/-- Art. 7: another use without anti-confusion measures is unlawful. -/
theorem other_needs_measures : useLawful .other false = false := rfl

/-- Art. 6(2), first subparagraph: the procedure applied, by reference to Arts. 5 and 7 of
    Decision 1999/468/EC (the regulatory procedure). -/
def committeeProcedureArticles : List Nat := [5, 7]

/-- Art. 6(3): the Committee adopts its own rules of procedure; the Regulation leaves their
    content to it. -/
def committeeAdoptsOwnRules : Bool := true

/-- Art. 6(3): the rules of procedure are the Committee's own act. -/
theorem rules_by_committee : committeeAdoptsOwnRules = true := rfl

end EuLaw.Migration.VisaForm
