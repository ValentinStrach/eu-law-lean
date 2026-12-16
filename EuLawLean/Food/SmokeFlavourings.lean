import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Smoke flavourings: Regulation (EC) No 2065/2003

Source: Regulation (EC) No 2065/2003 of the European Parliament and of the Council of
27 November 2003 on smoke flavourings used or intended for use in or on foods, OJ L 309,
26.11.2003, p. 1, CELEX 32003R2065, ELI <https://eur-lex.europa.eu/eli/reg/2003/2065/oj>,
consolidated version 02003R2065-20210327 (amended by Regulations 2018/894, 2019/1243 and
2021/382), retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: the internal market for smoke flavourings with a high level of protection, and the
  two procedures: evaluation and authorisation of primary products, and the list of
  authorised ones.
* Art. 2: scope over smoke flavourings, source materials, preparation conditions and foods.
* Art. 3: primary smoke condensate, primary tar fraction, primary products, derived smoke
  flavourings.
* Art. 4: authorisation only if safe for health and not misleading, with specific
  conditions; no marketing of an unauthorised or non-derived smoke flavouring, nor with the
  conditions not adhered to.
* Art. 5: wood not chemically treated during the six months before felling or after, unless
  the substance is proved not to give toxic products; certification; the Annex I production
  conditions; the water-insoluble oily phase not used.
* Art. 6: the Community list with a unique code, name, holder, description, conditions and
  authorisation date.
* Art. 7: the application to a Member State authority, an acknowledgement within 14 days,
  information to the Authority, publication, and the application contents (a) to (d).
* Art. 8: the Authority's opinion within six months of a valid application, extendable;
  a supplement within at most 12 months, suspending that period; the validity check.
* Art. 9: the Commission's draft within three months of the opinion; authorisation valid for
  10 years, renewable; the holder's duty to inform of new scientific information.
* Art. 10: the initial list after applications in the 18 months following entry into force,
  and the Commission's draft within three months of all the opinions.
* Art. 11: modification, suspension and revocation of an authorisation.
* Art: 12: renewal for 10-year periods, on application at the latest 18 months before the
  expiry, with a six-month automatic extension where no decision is taken one month before it.
* Art. 13: traceability: the code, the conditions of use and, for a derived flavouring, its
  quantitative relation to the primary product, transmitted at every stage.
* Art. 14: public access under Regulation 178/2002 and Regulation 1049/2001.
* Art. 15: confidentiality requests with verifiable justification, assessed by the Authority.
* Art. 16: the application data not used for another applicant without agreement.
* Art. 17: inspections by the Member States, with delegated quality criteria for the
  analytical methods.
* Art. 18: Annex amendments by delegated act, the list by the regulatory procedure.
* Art. 18a: delegation for five years from 26 July 2019, report nine months before its end,
  tacit extension unless opposed three months before, revocation, and a two-month objection
  period (extended by two months).
* Art. 19: the committee of Art. 58(1) of Regulation 178/2002, with the three-month period of
  Decision 1999/468/EC.
* Art. 20: transitional trade periods (valid application before 16 June 2005, until the list;
  12 months after the list for foods; 16 June 2006 otherwise), and stocks exhausted.
* Art. 21: entry into force on the twentieth day following publication (OJ of 26 November
  2003, so 16 December 2003), Art. 4(2) applying from 16 June 2005.

Assumptions:
* The Annexes (production conditions, application information) are Booleans or lists of
  items, not reproduced.
* Days are calendar days and months calendar months.
* The list items are counted, not typed out.

Not modelled: the Annexes I and II, the detailed authorisation procedure of the Authority,
and the content of Regulation 178/2002's confidentiality provisions.
-/

namespace EuLaw.Food.SmokeFlavourings

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 1 to 3: scope and definitions -/

/-- Art. 2: the four matters in scope. -/
def scopeItems : List String :=
  ["smoke flavourings", "source materials", "conditions of preparation", "foods containing them"]

/-- Art. 2: four matters. -/
theorem scope_count : scopeItems.length = 4 := rfl

/-- Art. 3: the four defined products. -/
inductive ProductKind where
  | primarySmokeCondensate
  | primaryTarFraction
  | primaryProducts
  | derivedSmokeFlavourings
  deriving DecidableEq, Repr

/-- Art. 3: a primary product is a condensate or a tar fraction. -/
def isPrimary : ProductKind → Bool
  | .primarySmokeCondensate => true
  | .primaryTarFraction => true
  | _ => false

/-- Art. 3: the tar fraction is a primary product. -/
theorem tar_is_primary : isPrimary .primaryTarFraction = true := rfl

/-- Art. 3: a derived smoke flavouring is not a primary product. -/
theorem derived_not_primary : isPrimary .derivedSmokeFlavourings = false := rfl

/-! ## Art. 4: general use and safety requirements -/

/-- Art. 4(1): the two conditions of an authorisation. -/
def authorisationConditions (safe notMisleading : Bool) : Bool := safe && notMisleading

/-- Art. 4(1): a misleading use is not authorised. -/
theorem not_misleading_required : authorisationConditions true false = false := rfl

/-- Art. 4(2): the product may be marketed only if authorised or derived, and used as authorised. -/
def mayMarketFlavouring (authorised derived conditionsMet : Bool) : Bool :=
  (authorised || derived) && conditionsMet

/-- Art. 4(2): an unauthorised, underived product may not. -/
theorem unauthorised_not_marketed : mayMarketFlavouring false false true = false := rfl

/-- Art. 4(2): conditions not adhered to, it may not either. -/
theorem conditions_required : mayMarketFlavouring true false false = false := rfl

/-! ## Art. 5: production conditions -/

/-- Art. 5(1): the months before felling during which the wood must not be treated. -/
def untreatedMonths : Nat := 6

/-- Art. 5(1): a treated wood is allowed only if the substance is proved not toxic. -/
def woodAllowed (treated : Bool) (provenNonToxic : Bool) : Bool := !treated || provenNonToxic

/-- Art. 5(1): untreated wood is allowed.
    (The same holds whatever the demonstration.) -/
theorem untreated_allowed (p : Bool) : woodAllowed false p = true := rfl

/-- Art. 5(1): treated wood without demonstration is not. -/
theorem treated_needs_demonstration : woodAllowed true false = false := rfl

/-- Art. 5(2): the water-insoluble oily phase by-product is not used. -/
def oilyPhaseAllowed (isOilyPhase : Bool) : Bool := !isOilyPhase

/-- Art. 5(2): the oily phase is excluded. -/
theorem oily_phase_excluded : oilyPhaseAllowed true = false := rfl

/-! ## Art. 6: the Community list -/

/-- Art. 6(2): the items given for each authorised primary product. -/
def listItems : List String :=
  ["unique code", "name", "authorisation holder", "description", "conditions of use",
    "date of authorisation"]

/-- Art. 6(2): six items. -/
theorem list_item_count : listItems.length = 6 := rfl

/-- Art. 6(1): a product is listed or not. -/
def listed (inList : Bool) : Bool := inList

/-! ## Art. 7: application -/

/-- Art. 7(2)(b)(i): the days for the acknowledgement of receipt. -/
def acknowledgementDays : Nat := 14

/-- Art. 7(2)(b)(i): the acknowledgement is sent within 14 days. -/
def acknowledgedInTime (days : Nat) : Bool := decide (days ≤ acknowledgementDays)

/-- Art. 7(2)(b)(i): on the fourteenth day, in time. -/
theorem ack_at_14 : acknowledgedInTime 14 = true := rfl

/-- Art. 7(2)(b)(i): on the fifteenth, late. -/
theorem ack_at_15 : acknowledgedInTime 15 = false := rfl

/-- Art. 7(3): the four items accompanying the application. -/
def applicationItems : List String :=
  ["name and address", "Annex II information", "reasoned statement of safety", "summary"]

/-- Art. 7(3): four items. -/
theorem application_item_count : applicationItems.length = 4 := rfl

/-! ## Art. 8: opinion of the Authority -/

/-- Art. 8(1): the opinion is given within six months. -/
def opinionMonths : Nat := 6

/-- Art. 8(2): the maximum period granted to supplement the application. -/
def supplementMonths : Nat := 12

/-- Art. 8(2): the supplement period is longer than the opinion period. -/
theorem supplement_longer : opinionMonths < supplementMonths := by decide

/-- Art. 8(2): the opinion period is suspended while a supplement is prepared. -/
def suspended (supplementRequested : Bool) : Bool := supplementRequested

/-- Art. 8(3): a valid application is one with the Art. 7(3) particulars. -/
def validApplication (particularsComplete : Bool) : Bool := particularsComplete

/-- Art. 8(3): without the particulars, the application is not valid. -/
theorem invalid_without_particulars : validApplication false = false := rfl

/-! ## Art. 9: Community authorisation -/

/-- Art. 9(1): the months for the Commission's draft after the opinion. -/
def draftMonths : Nat := 3

/-- Art. 9(3): the years of validity of an authorisation. -/
def authorisationYears : Nat := 10

/-- Art. 9(3): an authorisation is valid within its ten years. -/
def validWithin (years : Nat) : Bool := decide (years ≤ authorisationYears)

/-- Art. 9(3): at ten years, valid. -/
theorem ten_valid : validWithin 10 = true := rfl

/-- Art. 9(3): at eleven, not. -/
theorem eleven_not_valid : validWithin 11 = false := rfl

/-- Art. 9(5): the holder informs the Commission of new scientific information. -/
def informsNewInformation (newInformation : Bool) : Bool := newInformation

/-! ## Arts. 10 and 11: initial list, modification -/

/-- Art. 10(1): the months after entry into force to submit the initial applications. -/
def initialApplicationMonths : Nat := 18

/-- Art. 11(4): a modification specifies the new conditions of use. -/
def modificationChanges (conditions : Bool) : Bool := conditions

/-! ## Art. 12: renewal -/

/-- Art. 12(1): the application is made at the latest 18 months before the expiry. -/
def renewalMonthsBefore : Nat := 18

/-- Art. 12(4): the automatic extension, in months, where no decision is taken one month
    before the expiry. -/
def extensionMonths : Nat := 6

/-- Art. 12(4): the extension applies where no decision was taken by one month before the
    expiry. -/
def extended (decisionTaken : Bool) (monthsBeforeExpiry : Nat) : Bool :=
  !decisionTaken && decide (monthsBeforeExpiry ≤ 1)

/-- Art. 12(4): one month before the expiry without decision, the authorisation is extended.
    -/
theorem extended_at_one_month : extended false 1 = true := rfl

/-- Art. 12(4): with a decision, no extension. -/
theorem no_extension_with_decision : extended true 1 = false := rfl

/-! ## Art. 13: traceability -/

/-- Art. 13(1): the information transmitted, the quantitative relation only for a derived
    flavouring. -/
def traceInfo (derived code conditions relation : Bool) : Bool :=
  code && conditions && (!derived || relation)

/-- Art. 13(1): a derived flavouring needs its quantitative relation. -/
theorem derived_needs_relation : traceInfo true true true false = false := rfl

/-- Art. 13(1): a primary product does not. -/
theorem primary_without_relation : traceInfo false true true false = true := rfl

/-! ## Arts. 14 to 16: access, confidentiality, data protection -/

/-- Art. 14: confidential information is not public. -/
def publiclyAccessible (confidential : Bool) : Bool := !confidential

/-- Art. 15(1): confidentiality requires a request and a verifiable justification. -/
def confidentialityGranted (requested justified : Bool) : Bool := requested && justified

/-- Art. 15(1): without justification, no confidentiality. -/
theorem confidentiality_needs_justification : confidentialityGranted true false = false := rfl

/-- Art. 16: the data may be used for another applicant only if the holder agreed. -/
def mayUseForAnother (agreed : Bool) : Bool := agreed

/-- Art. 16: without agreement, no use. -/
theorem no_use_without_agreement : mayUseForAnother false = false := rfl

/-! ## Arts. 17 to 19: controls, amendments, committee -/

/-- Art. 17(3): the quality criteria are set by delegated act. -/
def delegatedQualityCriteria (delegatedAct : Bool) : Bool := delegatedAct

/-- Art. 18(1): the Annexes are amended by delegated act. -/
def annexAmendment (delegatedAct : Bool) : Bool := delegatedAct

/-- Art. 18(2): the list is amended by the regulatory procedure. -/
def listAmendment (regulatoryProcedure : Bool) : Bool := regulatoryProcedure

/-- Art. 19(2): the period of the committee procedure, in months. -/
def committeeMonths : Nat := 3

/-! ## Art. 18a: exercise of the delegation -/

/-- Art. 18a(2): the delegation lasts five years from 26 July 2019. -/
def delegationYears : Nat := 5

/-- Art. 18a(2): the report is due nine months before the end. -/
def reportMonthsBefore : Nat := 9

/-- Art. 18a(2): opposition three months before the end. -/
def oppositionMonths : Nat := 3

/-- Art. 18a(6): the objection period is two months. -/
def objectionMonths : Nat := 2

/-- Art. 18a(6): it may be extended by two months. -/
def extendedObjectionMonths : Nat := 4

/-- Art. 18a(6): the extended period is twice the ordinary one. -/
theorem extended_twice : extendedObjectionMonths = 2 * objectionMonths := rfl

/-- Art. 18a(2): the report precedes the opposition period. -/
theorem report_before_opposition : oppositionMonths < reportMonthsBefore := by decide

/-! ## Art. 20: transitional measures -/

/-- Art. 20: the application deadline of the transitional regime. -/
def transitionalApplication : Date := ⟨2005, 6, 16⟩

/-- Art. 20(c): the end of the transitional trade without a valid application. -/
def transitionalEnd : Date := ⟨2006, 6, 16⟩

/-- Art. 20: the second date is later. -/
theorem transitional_dates_ordered :
    transitionalApplication.toDays < transitionalEnd.toDays := by decide

/-- Art. 20: a 12-month period after the list for foods containing the products. -/
def monthsAfterList : Nat := 12

/-! ## Art. 21: entry into force -/

/-- Publication in the Official Journal (OJ L 309, 26.11.2003, p. 1). -/
def published : Date := ⟨2003, 11, 26⟩

/-- Art. 21: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 21: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 21: entry into force on 16 December 2003. -/
theorem inForce_day : inForce.toDays = (⟨2003, 12, 16⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 21: Art. 4(2) applies only later, from 16 June 2005. -/
theorem art4_later : inForce.toDays < transitionalApplication.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Food.SmokeFlavourings
