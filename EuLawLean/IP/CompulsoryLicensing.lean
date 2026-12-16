import EuLawLean.Time.Reg1182_71Periods

/-!
# Regulation (EU) 2025/2645: Union compulsory licensing for crisis management

Regulation (EU) 2025/2645 of the European Parliament and of the Council of 16 December 2025 on
compulsory licensing for crisis management and amending Regulation (EC) No 816/2006
(OJ L, 2025/2645, 30.12.2025, CELEX 32025R2645), ELI <http://data.europa.eu/eli/reg/2025/2645/oj>.
Unamended OJ text: CELLAR records no amending act and no consolidated version of this act.
Adopted 16 December 2025, published 30 December 2025, in force 19 January 2026 (Art. 26).

## What is modelled, article by article

* Art. 1: objective, a Union compulsory licence in a declared crisis or emergency mode, in the
  public interest and as a measure of last resort.
* Art. 2: scope over patents and published patent applications, utility models and published
  applications for utility models, and supplementary protection certificates (Art. 2(1)(a) to (c));
  without prejudice to copyright instruments (Art. 2(2)); no trade-secret disclosure obligation
  (Art. 2(3)); defence-related products excluded (Art. 2(4)); only for the declared mode's
  measures (Art. 2(5)).
* Art. 3: the eight definitions (Union compulsory licence, crisis or emergency mode,
  crisis-relevant product, relevant activities, right holder, protected invention, competent
  advisory body, customs authorities).
* Art. 4: the four cumulative conditions, including the measure-of-last-resort rule of
  Art. 4(c) (voluntary agreements could not ensure access within a reasonable timeframe) and the
  hearing of Art. 4(d).
* Art. 5: the general requirements: non-exclusive, non-assignable, Union-only, against adequate
  remuneration, capacity for swift exploitation, automatic expiry on the end of the crisis or
  emergency mode (Art. 5(1)(a) to (g)); coverage of a later-granted patent (Art. 5(2)) and of a
  supplementary protection certificate (Art. 5(3)).
* Art. 6: the competent advisory body (Annex-listed or ad hoc, Art. 6(5)), its tasks, and the
  limit that the ad hoc body is set up for a period not exceeding the crisis or emergency
  (Art. 6(6)).
* Art. 7: the procedure: notice (Art. 7(1), (2)), opinion of the advisory body with a time limit
  (Art. 7(3), (4)), non-binding opinion (Art. 7(5)), individual information and comments
  (Art. 7(6)), granting by implementing act (Art. 7(7), (8)), publication of a closing notice
  (Art. 7(9)), confidentiality (Art. 7(10)) and voluntary agreements at any time (Art. 7(11)).
* Art. 8: the mandatory content of the licence, including the maximum quantity (Art. 8(h)).
* Art. 9: adequate remuneration and its refund where a published application does not lead to a
  patent (Art. 9(3)).
* Art. 10: the seven licensee obligations (Art. 10(1)(a) to (g)), the sanctions on failure
  (Art. 10(2)) and access to books and records (Art. 10(3)).
* Art. 11: the export prohibition.
* Art. 12: customs control, suspension, immediate notification, and release for export where the
  Commission does not request maintaining the suspension within 10 working days (Art. 12(4)(a))
  or declares the product not covered (Art. 12(4)(b)); no release on non-compliance
  (Art. 12(5)).
* Art. 13: both parties must refrain from undermining the process.
* Art. 14: review, modification, mandatory and discretionary termination (Art. 14(3)), notification
  (Art. 14(4)), consultation of the advisory body (Art. 14(5)) and disposal of products
  (Art. 14(6)).
* Art. 15: fines for intentional or negligent breach of Art. 9(1), Art. 10(1) or Art. 11, capped at
  EUR 300 000, or EUR 50 000 for an SME (Art. 15(2)); amount fixed with regard to Art. 15(3).
* Art. 16: periodic penalty payments per working day capped at 1,5 % of the average daily
  turnover (0,5 % for an SME) (Art. 16(2)); definitive amount may be lower (Art. 16(4)).
* Art. 17: five-year limitation for imposing fines and periodic penalty payments, running from
  the infringement (or its cessation), interrupted by investigation actions, with an absolute
  ceiling of twice the period (10 years) extended by suspensions (Art. 17(3), (4)).
* Art. 18: five-year limitation for enforcement, running from the final decision, interrupted by
  Art. 18(3) actions and suspended under Art. 18(4).
* Art. 19: right to be heard, observations within at least 14 days (Art. 19(2)), decision only on
  arguments commented on (Art. 19(3)), access to the file (Art. 19(4)).
* Art. 20: publication of Arts. 15 and 16 decisions in the Official Journal.
* Art. 21: unlimited jurisdiction of the Court of Justice under Art. 261 TFEU.
* Art. 22: reporting of national compulsory licences with six information items (Art. 22(1)(a)
  to (f)).
* Art. 23: committee procedure under Regulation (EU) No 182/2011 (examination procedure, Art. 23(2);
  urgency procedure, Art. 23(3); no opinion bars adoption, Art. 23(4)).
* Art. 24: the three articles (18a, 18b, 18c) inserted into Regulation (EC) No 816/2006.
* Art. 25: evaluation report by the last day of the third year after the first licence, first
  Annex assessment by 31 December 2027, reports every five years from 19 January 2026.
* Art. 26: entry into force on the twentieth day following publication: 19 January 2026.

## Arithmetic and assumptions

* Monetary amounts are natural numbers of euro cents (EUR 300 000 = 30 000 000 cents; EUR 50 000
  = 5 000 000 cents); percentages are basis points (1,5 % = 150 bp; 0,5 % = 50 bp; 10 000 bp =
  100 %).
* Deadlines in days are computed under Regulation 1182/71 (`periodEnd`); the 10-working-day rule
  of Art. 12(4)(a) uses `nthWorkingDayAfter` (Art. 3(3) of Regulation 1182/71), with the holiday
  list as a parameter.
* Limitation periods in years use `Period.years ... .lastDay` (same-date rule, Art. 3(2)(c) of
  Regulation 1182/71), as in `EuLaw.Competition.Antitrust.Fines`; the Art. 3(4) working-day extension
  is not applied to them. Interruptions are given in chronological order; an interruption after
  the running period has expired has no effect. Suspensions are given in days and added to the
  final expiry.
* Qualitative findings (declaration of the mode, last-resort finding, hearing, compliance) are
  Boolean inputs; dates are `EuLaw.Time.Date`.
-/

namespace EuLaw.IP.CompulsoryLicensing

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Scope and definitions (Arts. 1 to 3) -/

/-- Art. 1: the objective is served by a licence granted in the public interest and as a measure
    of last resort; the flag records the last-resort character of the regime. -/
def objectiveLastResort : Bool := true

/-- Art. 2(1)(a) to (c): the intellectual property rights subject to Union compulsory
    licensing. -/
inductive IPRight where
  /-- Art. 2(1)(a): a patent or a published patent application. -/
  | patent
  | publishedPatentApplication
  /-- Art. 2(1)(b): a utility model or a published application for a utility model. -/
  | utilityModel
  | publishedUtilityModelApplication
  /-- Art. 2(1)(c): a supplementary protection certificate. -/
  | spc
  deriving DecidableEq, Repr

/-- Art. 2(1): every kind of right listed in Art. 2(1)(a) to (c) is in scope. -/
def IPRight.inScope (_r : IPRight) : Bool := true

/-- Art. 2(1): all five kinds are in scope. -/
theorem all_rights_in_scope (r : IPRight) : r.inScope = true := rfl

/-- Art. 2(4): defence-related products (Directive 2009/43/EC Art. 3(1), or national law) are
    excluded from the Regulation. -/
def defenceRelatedExcluded (defenceRelated : Bool) : Bool := defenceRelated

/-- Art. 2(3): the Regulation imposes no obligation to disclose trade secrets. -/
def noTradeSecretDisclosure : Bool := true

/-- Art. 3(2): a crisis or emergency mode declared under a Union crisis or emergency mechanism
    listed in the Annex. -/
structure CrisisMode where
  /-- Identifier of the Union crisis or emergency mechanism (Annex to the Regulation). -/
  mechanism : Nat
  /-- Art. 3(2): the mode has been declared. -/
  declared : Bool
  /-- Day of the declaration. -/
  start : Date
  /-- Art. 5(1)(g): the day the mode ends, if it has ended. -/
  modeEnd : Option Date
  deriving Repr

/-- Art. 3(2) and Art. 5(1)(g): the mode is ongoing on `d` while declared and not ended. -/
def CrisisMode.ongoing (m : CrisisMode) (d : Date) : Bool :=
  m.declared && (match m.modeEnd with
    | none => true
    | some e => decide (d ≤ e))

/-- Art. 3(3): a crisis-relevant product is indispensable for responding to the crisis or for
    addressing its impact (fact input). -/
def crisisRelevant (indispensable : Bool) : Bool := indispensable

/-! ## Conditions for granting (Art. 4) -/

/-- Art. 4(a) to (d): the four cumulative conditions for granting a Union compulsory licence. -/
structure GrantConditions where
  /-- Art. 4(a): a crisis or emergency mode has been declared under the relevant mechanism. -/
  crisisDeclared : Bool
  /-- Art. 4(b): use of the protected invention concerning crisis-relevant products is required
      to supply those products in the Union (concluded under Art. 7). -/
  useRequired : Bool
  /-- Art. 4(c): means other than a Union compulsory licence, including voluntary agreements,
      could not be achieved within a reasonable timeframe and could not ensure access to the
      products (the measure of last resort). -/
  lastResort : Bool
  /-- Art. 4(d): the right holder was given the opportunity to submit comments (Arts. 6 and 7). -/
  rightHolderHeard : Bool
  deriving Repr

/-- Art. 4: all four conditions must be fulfilled. -/
def GrantConditions.fulfilled (c : GrantConditions) : Bool :=
  c.crisisDeclared && c.useRequired && c.lastResort && c.rightHolderHeard

/-- Art. 4(c): without the last-resort finding (in particular where a voluntary agreement could
    ensure access), no licence may be granted. -/
theorem no_licence_without_last_resort (c : GrantConditions) (h : c.lastResort = false) :
    c.fulfilled = false := by
  simp [GrantConditions.fulfilled, h]

/-- Art. 4(d): without the opportunity to submit comments, no licence may be granted. -/
theorem no_licence_without_hearing (c : GrantConditions) (h : c.rightHolderHeard = false) :
    c.fulfilled = false := by
  simp [GrantConditions.fulfilled, h]

/-- Art. 4(a) to (d): the licence may be granted exactly when all four conditions hold. -/
theorem fulfilled_iff (c : GrantConditions) :
    c.fulfilled = true ↔ c.crisisDeclared = true ∧ c.useRequired = true ∧ c.lastResort = true ∧
      c.rightHolderHeard = true := by
  simp only [GrantConditions.fulfilled, Bool.and_eq_true]
  constructor
  · intro ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩; exact ⟨h1, h2, h3, h4⟩
  · intro ⟨h1, h2, h3, h4⟩; exact ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩

/-! ## General requirements (Art. 5) -/

/-- Art. 5(1): the mandatory features of the Union compulsory licence. -/
structure LicenceTerms where
  /-- Art. 5(1)(a): non-exclusive and non-assignable (assignable only with the part of the
      enterprise or goodwill enjoying the licence). -/
  nonExclusive : Bool
  nonAssignable : Bool
  /-- Art. 5(1)(e): strictly limited to the Union. -/
  unionOnly : Bool
  /-- Art. 5(1)(d): granted only against payment of adequate remuneration (Art. 9). -/
  remunerationPaid : Bool
  /-- Art. 5(1)(f): the licensee has the capacity to exploit swiftly the protected invention. -/
  swiftCapacity : Bool
  deriving Repr

/-- Art. 5(1)(a), (d), (e) and (f): all general requirements together. -/
def LicenceTerms.requirements (t : LicenceTerms) : Bool :=
  t.nonExclusive && t.nonAssignable && t.unionOnly && t.remunerationPaid && t.swiftCapacity

/-- Art. 5(1)(g): the licence automatically expires when the crisis or emergency mode ends. -/
def LicenceTerms.expired (m : CrisisMode) (d : Date) : Bool := !m.ongoing d

/-- Art. 5(1)(g): once the mode has ended, the licence is expired on every later day. -/
theorem auto_expire_on_mode_end (m : CrisisMode) (e d : Date) (he : m.modeEnd = some e)
    (h : e < d) : LicenceTerms.expired m d = true := by
  have h' : e.toDays < d.toDays := h
  have hn : ¬ (d ≤ e) := fun h2 => by
    have h3 : d.toDays ≤ e.toDays := h2
    omega
  have hd : decide (d ≤ e) = false := by
    cases hd : decide (d ≤ e)
    · rfl
    · exact absurd (of_decide_eq_true hd) hn
  simp [LicenceTerms.expired, CrisisMode.ongoing, he, hd]

/-- Art. 5(2): a licence for a published patent application also covers a patent granted on that
    application while the licence is valid (mutatis mutandis for utility model applications). -/
def coversGrantedPatent (patentGrant licenceValidUntil : Date) : Bool :=
  decide (patentGrant ≤ licenceValidUntil)

/-- Art. 5(2): a patent granted while the licence is valid is covered. -/
theorem granted_patent_covered_in_time (g v : Date) (h : g ≤ v) :
    coversGrantedPatent g v = true := by
  simp [coversGrantedPatent, h]

/-- Art. 5(2): a patent granted after the licence has lapsed is not covered. -/
theorem granted_patent_not_covered_late (g v : Date) (h : v < g) :
    coversGrantedPatent g v = false := by
  have h' : v.toDays < g.toDays := h
  have hn : ¬ (g ≤ v) := fun h2 => by
    have h3 : g.toDays ≤ v.toDays := h2
    omega
  simp [coversGrantedPatent, hn]

/-! ## Competent advisory body (Art. 6) -/

/-- Art. 3(7) and Art. 6(5): the competent advisory body. -/
inductive AdvisoryBody where
  /-- The advisory body listed in the Annex for the crisis or emergency mechanism. -/
  | annexListed
  /-- Art. 6(5): an ad hoc advisory body set up by the Commission where the Annex lists none. -/
  | adHoc
  deriving DecidableEq, Repr

/-- Art. 6(6): the rules of procedure of the ad hoc advisory body must set it up for a period not
    exceeding the duration of the crisis or emergency. -/
def adHocPeriodOk (adHocPeriodDays crisisDurationDays : Nat) : Bool :=
  adHocPeriodDays ≤ crisisDurationDays

/-- Art. 6(6): an ad hoc body set up under compliant rules never outlasts the crisis or emergency. -/
theorem adHoc_never_longer (p c : Nat) (h : adHocPeriodOk p c = true) : p ≤ c := by
  simp only [adHocPeriodOk, decide_eq_true_eq] at h
  exact h

/-! ## Procedure for granting (Art. 7) -/

/-- Art. 7: the main steps of the procedure, as dates. -/
structure Procedure where
  /-- Art. 7(1): publication of the notice on the Commission website (and in the OJ without undue
      delay). -/
  notice : Date
  /-- Art. 7(3): time limit set for the opinion of the competent advisory body. -/
  opinionDeadline : Date
  /-- Art. 7(6)(c): time limit for comments after the right holder and potential licensees were
      informed individually. -/
  commentsDeadline : Date
  /-- Art. 7(7): the implementing act granting the Union compulsory licence. -/
  grant : Date
  deriving Repr

/-- Art. 7(1), (3), (6) and (7): the strict order of the procedure: notice, then the opinion
    deadline, then the comments deadline, then the granting act. -/
def Procedure.ordered (p : Procedure) : Bool :=
  decide (p.notice ≤ p.opinionDeadline) && decide (p.opinionDeadline ≤ p.commentsDeadline) &&
    decide (p.commentsDeadline ≤ p.grant)

/-- Art. 7: in an ordered procedure the licence is granted only after the notice was published. -/
theorem ordered_grant_after_notice (p : Procedure) (h : p.ordered = true) : p.notice ≤ p.grant := by
  simp only [Procedure.ordered, Bool.and_eq_true] at h
  have h1 : p.notice ≤ p.opinionDeadline := of_decide_eq_true h.1.1
  have h2 : p.opinionDeadline ≤ p.commentsDeadline := of_decide_eq_true h.1.2
  have h3 : p.commentsDeadline ≤ p.grant := of_decide_eq_true h.2
  show p.notice.toDays ≤ p.grant.toDays
  have a : p.notice.toDays ≤ p.opinionDeadline.toDays := h1
  have b : p.opinionDeadline.toDays ≤ p.commentsDeadline.toDays := h2
  have c : p.commentsDeadline.toDays ≤ p.grant.toDays := h3
  omega

/-- Art. 7(5): the opinion of the competent advisory body is not binding on the Commission. -/
def opinionNotBinding : Bool := true

/-- Art. 7(11): voluntary licensing agreements may be concluded at any time during or after the
    procedure. -/
def voluntaryAgreementsAnytime : Bool := true

/-! ## Content of the licence (Art. 8) -/

/-- Art. 8(a) to (h): the content the Commission must specify in the Union compulsory licence. -/
structure LicenceContent where
  /-- Art. 8(a): the intellectual property right (patent, published patent application, SPC,
      utility model or published application for a utility model). -/
  right : IPRight
  /-- Art. 8(b): the right holder. -/
  rightHolder : Nat
  /-- Art. 8(c)(i) to (iv): the licensee (name, trade name, contact details, identification
      number, EORI number where available). -/
  licensee : Nat
  /-- Art. 8(d): the duration of the licence, in days. -/
  durationDays : Nat
  /-- Art. 8(e) with Art. 9: the remuneration, in euro cents. -/
  remunerationEuroCents : Nat
  /-- Art. 8(e): the timeframe within which the remuneration is to be paid. -/
  paymentDeadline : Date
  /-- Art. 8(h): the maximum quantity of crisis-relevant products to be manufactured or marketed. -/
  maxQuantity : Nat
  deriving Repr

/-! ## Remuneration (Art. 9) -/

/-- Art. 9(3): the refund due when a published patent application covered by the licence does
    not lead to a granted patent (mutatis mutandis for utility model applications): the whole
    remuneration paid, in euro cents. -/
def refundEuroCents (paidEuroCents : Nat) (patentGranted : Bool) : Nat :=
  if patentGranted then 0 else paidEuroCents

/-- Art. 9(3): without a granted patent the right holder refunds the full remuneration. -/
theorem refund_full_without_patent (paid : Nat) : refundEuroCents paid false = paid := rfl

/-- Art. 9(3): with a granted patent no refund is due. -/
theorem no_refund_with_patent (paid : Nat) : refundEuroCents paid true = 0 := rfl

/-- Art. 9(3): the refund never exceeds the remuneration paid. -/
theorem refund_le_paid (paid : Nat) (g : Bool) : refundEuroCents paid g ≤ paid := by
  unfold refundEuroCents; split <;> omega

/-! ## Obligations of the licensee (Art. 10) -/

/-- Art. 10(1)(a) with Art. 8(h): the quantity manufactured or marketed does not exceed the
    maximum quantity. -/
def quantityWithinCap (produced max : Nat) : Bool := decide (produced ≤ max)

/-- Art. 10(1)(a): producing or marketing more than the maximum quantity breaches the obligation. -/
theorem overproduction_breaches (produced max : Nat) (h : max < produced) :
    quantityWithinCap produced max = false := by
  have hn : ¬ (produced ≤ max) := by omega
  unfold quantityWithinCap
  cases hd : decide (produced ≤ max)
  · rfl
  · exact absurd (of_decide_eq_true hd) hn

/-- Art. 10(1)(a) to (g): the seven obligations of the licensee. -/
structure LicenseeObligations where
  /-- Art. 10(1)(a): quantity within the Art. 8(h) maximum. -/
  withinMaxQuantity : Bool
  /-- Art. 10(1)(b): relevant activities solely to ensure adequate supply in the Union. -/
  unionSupplyOnly : Bool
  /-- Art. 10(1)(c): clear labelling or marking as made under a Union compulsory licence. -/
  labelled : Bool
  /-- Art. 10(1)(d): regular records of the quantities manufactured or marketed. -/
  recordsKept : Bool
  /-- Art. 10(1)(e): products distinguishable from the right holder's or voluntary-licence
      products by special packaging, colouring or shaping. -/
  distinguishable : Bool
  /-- Art. 10(1)(f): packaging, marking and leaflet state Union-only distribution, no export. -/
  packagingNoExport : Bool
  /-- Art. 10(1)(g): quantities per Member State published on a website whose address is
      communicated to the Commission. -/
  websiteQuantities : Bool
  deriving Repr

/-- Art. 10(1): compliance with all the obligations of paragraph 1. -/
def LicenseeObligations.compliant (o : LicenseeObligations) : Bool :=
  o.withinMaxQuantity && o.unionSupplyOnly && o.labelled && o.recordsKept && o.distinguishable &&
    o.packagingNoExport && o.websiteQuantities

/-- Art. 10(2): where the licensee fails any obligation of Art. 10(1), the Commission may
    terminate the licence (Art. 14(3)) or impose fines (Art. 15) or periodic penalty payments
    (Art. 16). -/
def sanctionAvailable (o : LicenseeObligations) : Bool := !o.compliant

/-- Art. 10(2): a compliant licensee faces no sanction. -/
theorem no_sanction_when_compliant (o : LicenseeObligations) (h : o.compliant = true) :
    sanctionAvailable o = false := by
  simp [sanctionAvailable, h]

/-- Art. 10(2): any failure makes a sanction available. -/
theorem sanction_on_noncompliance (o : LicenseeObligations) (h : o.compliant = false) :
    sanctionAvailable o = true := by
  simp [sanctionAvailable, h]

/-! ## Export prohibition and customs control (Arts. 11 and 12) -/

/-- Art. 11: export of products manufactured or marketed under a Union compulsory licence is
    prohibited (without prejudice to Regulation (EC) No 816/2006). -/
def exportAllowed (manufacturedUnderLicence : Bool) : Bool := !manufacturedUnderLicence

/-- Art. 11: a product made under the licence may not be exported. -/
theorem export_banned_under_licence : exportAllowed true = false := by
  simp [exportAllowed]

/-- Art. 12(4)(a): day number of the end of the 10 working days, counted from the notification of
    the suspension, within which the Commission may request customs to maintain it
    (Art. 12(3)), computed under Art. 3(3) of Regulation 1182/71. -/
def maintainRequestDeadline (hol : List Date) (notified : Date) : Nat :=
  nthWorkingDayAfter hol 10 notified.toDays

/-- Art. 12(4)(a): 10 working days are never fewer than 10 calendar days. -/
theorem deadline_at_least_ten_days (hol : List Date) (notified : Date) :
    notified.toDays + 10 ≤ maintainRequestDeadline hol notified :=
  le_nthWorkingDayAfter hol 10 notified.toDays

/-- Art. 12(4): release for export is due where all other export formalities are fulfilled and
    either the Commission declared the product not covered by a licence (Art. 12(4)(b)) or it did
    not request maintaining the suspension within 10 working days of the notification
    (Art. 12(4)(a)). -/
def releaseForExport (hol : List Date) (notified : Date) (maintainRequest : Option Date)
    (declaredNotLicensed formalitiesFulfilled : Bool) : Bool :=
  formalitiesFulfilled && (declaredNotLicensed ||
    match maintainRequest with
    | none => true
    | some r => decide (maintainRequestDeadline hol notified < r.toDays))

/-- Art. 12(4)(a): with no maintain request at all, release is due once the formalities are
    fulfilled. -/
theorem release_without_request (hol : List Date) (notified : Date) :
    releaseForExport hol notified none false true = true := by
  simp [releaseForExport]

/-- Art. 12(4)(a): a maintain request made after the 10-working-day deadline does not prevent
    release. -/
theorem late_request_does_not_block (hol : List Date) (notified r : Date)
    (h : maintainRequestDeadline hol notified < r.toDays) :
    releaseForExport hol notified (some r) false true = true := by
  simp [releaseForExport, h]

/-- Art. 12(4)(a): a timely maintain request blocks release (unless the product is declared not
    covered). -/
theorem timely_request_blocks (hol : List Date) (notified r : Date)
    (h : r.toDays ≤ maintainRequestDeadline hol notified) :
    releaseForExport hol notified (some r) false true = false := by
  have hn : ¬ (maintainRequestDeadline hol notified < r.toDays) := by omega
  simp [releaseForExport, hn]

/-- Art. 12(4)(b): the Commission's declaration that the product is not manufactured or marketed
    under a licence always allows release (formalities permitting). -/
theorem declared_not_licensed_releases (hol : List Date) (notified r : Date) :
    releaseForExport hol notified (some r) true true = true := by
  simp [releaseForExport]

/-- Art. 12(5): where the Commission concludes the export does not comply with Art. 11, customs
    do not authorise release for export. -/
def exportReleaseAuthorised (commissionConcludedNonCompliant : Bool) : Bool :=
  !commissionConcludedNonCompliant

/-- Art. 12(5): a non-compliant export is never released. -/
theorem noncompliant_export_not_released : exportReleaseAuthorised true = false := by
  simp [exportReleaseAuthorised]

/-! ## Conduct of the right holder and the licensee (Art. 13) -/

/-- Art. 13: when exercising rights or performing obligations under the Regulation, the right
    holder and the licensee must refrain from any actions or omissions that could undermine the
    Union compulsory licensing process. -/
structure Conduct where
  rightHolderRefrains : Bool
  licenseeRefrains : Bool
  deriving Repr

/-- Art. 13: compliant conduct of both parties. -/
def Conduct.compliant (c : Conduct) : Bool := c.rightHolderRefrains && c.licenseeRefrains

/-! ## Review, modification and termination (Art. 14) -/

/-- Art. 14(3) first subparagraph: termination is mandatory where the circumstances which led to
    the grant cease to exist and are unlikely to recur. -/
def mustTerminate (circumstancesCeased unlikelyToRecur : Bool) : Bool :=
  circumstancesCeased && unlikelyToRecur

/-- Art. 14(3) second subparagraph: the Commission may terminate where the licensee fails to
    comply with the obligations of the Regulation. -/
def mayTerminateForNoncompliance (licenseeCompliant : Bool) : Bool := !licenseeCompliant

/-- Art. 14(3): a termination needs one of the two grounds: ceased circumstances or licensee
    non-compliance. -/
theorem no_termination_without_ground (ceased recur compliant : Bool)
    (h1 : mustTerminate ceased recur = false)
    (h2 : mayTerminateForNoncompliance compliant = false) :
    (mustTerminate ceased recur || mayTerminateForNoncompliance compliant) = false := by
  simp [h1, h2]

/-! ## Fines (Art. 15) -/

/-- Art. 15(1): the obligations whose intentional or negligent breach is fineable. -/
inductive FineableObligation where
  /-- Art. 9(1): the obligation to pay adequate remuneration. -/
  | remuneration
  /-- Art. 10(1): the obligations of the licensee. -/
  | licenseeObligations
  /-- Art. 11: the export prohibition. -/
  | exportBan
  deriving DecidableEq, Repr

/-- Art. 15(1): breach of any of the three obligations is fineable. -/
def FineableObligation.fineable (_o : FineableObligation) : Bool := true

/-- Art. 15(2): the general fine cap in euro cents: EUR 300 000. -/
def fineCapEuroCents : Nat := 30_000_000

/-- Art. 15(2): the SME cap in euro cents: EUR 50 000 (micro, small or medium-sized enterprise as
    defined in Art. 2 of the Annex to Commission Recommendation 2003/361/EC). -/
def fineCapSMEEuroCents : Nat := 5_000_000

/-- Art. 15(2): the applicable fine cap, in euro cents. -/
def fineCap (sme : Bool) : Nat := if sme then fineCapSMEEuroCents else fineCapEuroCents

/-- Art. 15(2): no fine ever exceeds EUR 300 000. -/
theorem fine_le_300000_eur (f : Nat) (sme : Bool) (h : f ≤ fineCap sme) : f ≤ fineCapEuroCents := by
  unfold fineCap at h
  split at h
  · exact Nat.le_trans h (by decide)
  · exact h

/-- Art. 15(2): an SME's fine never exceeds EUR 50 000. -/
theorem sme_fine_le_50000_eur (f : Nat) (h : f ≤ fineCap true) : f ≤ fineCapSMEEuroCents := by
  simp only [fineCap, ite_true] at h
  exact h

/-- Art. 15(2): the SME cap is the lower cap. -/
theorem sme_cap_le_general_cap : fineCap true ≤ fineCap false := by
  decide

/-- Art. 15(2): the two caps in euro cents. -/
theorem caps_values : fineCap false = 30_000_000 ∧ fineCap true = 5_000_000 := by
  decide

/-! ## Periodic penalty payments (Art. 16) -/

/-- Art. 16(2): the general daily cap in basis points: 1,5 % = 150 bp of the average daily
    turnover of the preceding financial year. -/
def penaltyRateBp : Nat := 150

/-- Art. 16(2): the SME daily cap in basis points: 0,5 % = 50 bp. -/
def smePenaltyRateBp : Nat := 50

/-- Art. 16(1) and (2): the periodic penalty payment per working day, in euro cents, from the
    average daily turnover in euro cents and a rate in basis points (10 000 bp = 100 %). -/
def periodicPenaltyEuroCents (avgDailyTurnoverEuroCents rateBp : Nat) : Nat :=
  avgDailyTurnoverEuroCents * rateBp / 10000

/-- Art. 16(2): the SME daily rate never exceeds the general daily rate. -/
theorem sme_rate_le_rate : smePenaltyRateBp ≤ penaltyRateBp := by
  decide

/-- Art. 16(2): the daily payment never exceeds 1,5 % of the average daily turnover. -/
theorem penalty_le_general_cap (turnover : Nat) :
    periodicPenaltyEuroCents turnover penaltyRateBp ≤ turnover * 150 / 10000 :=
  Nat.le_refl _

/-- Art. 16(2): an SME's daily payment never exceeds 0,5 % of its average daily turnover. -/
theorem sme_penalty_le_sme_cap (turnover : Nat) :
    periodicPenaltyEuroCents turnover smePenaltyRateBp ≤ turnover * 50 / 10000 :=
  Nat.le_refl _

/-- Art. 16(2): the SME daily payment never exceeds the general daily payment. -/
theorem sme_penalty_le_general (turnover : Nat) :
    periodicPenaltyEuroCents turnover smePenaltyRateBp ≤
      periodicPenaltyEuroCents turnover penaltyRateBp := by
  unfold periodicPenaltyEuroCents smePenaltyRateBp penaltyRateBp
  omega

/-- Art. 16(2): the daily payment is monotone in the average daily turnover. -/
theorem penalty_mono_turnover {t1 t2 : Nat} (h : t1 ≤ t2) (rateBp : Nat) :
    periodicPenaltyEuroCents t1 rateBp ≤ periodicPenaltyEuroCents t2 rateBp := by
  have hm : t1 * rateBp ≤ t2 * rateBp := Nat.mul_le_mul h (Nat.le_refl _)
  unfold periodicPenaltyEuroCents
  exact Nat.div_le_div_right hm

/-- Art. 16(4): where the licensee has satisfied the obligation, the Commission may fix the
    definitive amount lower than under the original decision. -/
def definitiveMayBeLower (original definitive : Nat) : Bool := definitive ≤ original

/-- Art. 16(4): a definitive amount accepted under Art. 16(4) never exceeds the original one. -/
theorem definitive_never_exceeds_original (orig final : Nat)
    (h : definitiveMayBeLower orig final = true) : final ≤ orig := by
  simp only [definitiveMayBeLower, decide_eq_true_eq] at h
  exact h

/-! ## Limitation for imposing fines and periodic penalty payments (Art. 17) -/

/-- Art. 17(1): the limitation period for the Commission's powers under Arts. 15 and 16 is five
    years. -/
def impositionLimitationYears : Nat := 5

/-- Art. 17(3): the absolute ceiling is twice the limitation period, i.e. ten years. -/
def impositionAbsoluteYears : Nat := 2 * impositionLimitationYears

/-- The facts relevant to the limitation period for imposition (Art. 17). -/
structure ImpositionLimitation where
  /-- Art. 17(2): the day the infringement is committed, or the day it ceases for continuing or
      repeated infringements. -/
  start : Date
  /-- Art. 17(3): days of Commission or Member State actions for investigation or proceedings, in
      chronological order. -/
  interruptions : List Date
  /-- Art. 17(4): days during which the period is suspended (proceedings before the Court of
      Justice). -/
  suspensionDays : Nat
  deriving Repr

/-- Day number of the last day of the ordinary five-year period running from `d`
    (Art. 17(1) and (2)). -/
def impOrdinaryEnd (d : Date) : Nat := (Period.years impositionLimitationYears).lastDay d

/-- Art. 17(3): day number of the last day of the absolute ten-year period from `start`. -/
def impAbsoluteEnd (start : Date) : Nat := (Period.years impositionAbsoluteYears).lastDay start

/-- Art. 17(3): each interruption starts time running afresh; the anchor is the last interruption
    made while the period was still running. -/
def impAnchor : Date → List Date → Date
  | a, [] => a
  | a, i :: is =>
      if a ≤ i ∧ i.toDays ≤ impOrdinaryEnd a then impAnchor i is else impAnchor a is

/-- Art. 17(3) and (4): the last day on which a fine or periodic penalty payment may still be
    imposed: the ordinary five-year period from the anchor, but at the latest the absolute ten-year
    period from the start, extended by the suspension. -/
def ImpositionLimitation.expiry (l : ImpositionLimitation) : Nat :=
  min (impOrdinaryEnd (impAnchor l.start l.interruptions)) (impAbsoluteEnd l.start) +
    l.suspensionDays

/-- Art. 17: a decision adopted on `d` comes too late. -/
def ImpositionLimitation.timeBarred (l : ImpositionLimitation) (d : Date) : Bool :=
  decide (l.expiry < d.toDays)

/-- Art. 17(3): whatever the interruptions, the period expires at the latest at the absolute
    ceiling, extended by the suspension. -/
theorem expiry_le_absolute (l : ImpositionLimitation) :
    l.expiry ≤ impAbsoluteEnd l.start + l.suspensionDays := by
  unfold ImpositionLimitation.expiry
  have h := Nat.min_le_right (impOrdinaryEnd (impAnchor l.start l.interruptions))
    (impAbsoluteEnd l.start)
  omega

/-- Art. 17(1) and (3): with a five-year limitation period the absolute ceiling is ten years
    from the start, plus any suspension. -/
theorem ten_year_ceiling (l : ImpositionLimitation) :
    l.expiry ≤ (Period.years 10).lastDay l.start + l.suspensionDays := by
  have h := expiry_le_absolute l
  unfold impAbsoluteEnd impositionAbsoluteYears impositionLimitationYears at h
  exact h

/-- The anchor is one of the dates, valid, and never before the start (helper for Art. 17). -/
theorem impAnchor_spec (is : List Date) :
    ∀ a : Date, a.Valid → (∀ i ∈ is, i.Valid) →
      (impAnchor a is).Valid ∧ a.toDays ≤ (impAnchor a is).toDays := by
  induction is with
  | nil => intro a ha _; exact ⟨ha, Nat.le_refl _⟩
  | cons i is ih =>
    intro a ha hall
    have hi : i.Valid := hall i (List.mem_cons_self ..)
    have hrest : ∀ x ∈ is, x.Valid := fun x hx => hall x (List.mem_cons_of_mem _ hx)
    simp only [impAnchor]
    split
    · next hc =>
      have ⟨h1, h2⟩ := ih i hi hrest
      exact ⟨h1, Nat.le_trans hc.1 h2⟩
    · exact ih a ha hrest

/-- Art. 17(3): interruptions never shorten the limitation period. -/
theorem interruptions_extend (l : ImpositionLimitation) (hs : l.start.Valid)
    (hi : ∀ i ∈ l.interruptions, i.Valid) :
    ({ l with interruptions := [] } : ImpositionLimitation).expiry ≤ l.expiry := by
  have ⟨hv, hle⟩ := impAnchor_spec l.interruptions l.start hs hi
  have hm := lastDay_mono hs hv hle (Period.years impositionLimitationYears)
  unfold ImpositionLimitation.expiry
  simp only [impAnchor]
  unfold impOrdinaryEnd
  omega

/-- Art. 17(4): a suspension never shortens the limitation period. -/
theorem suspension_extends (l : ImpositionLimitation) (n : Nat) :
    l.expiry ≤ ({ l with suspensionDays := l.suspensionDays + n } : ImpositionLimitation).expiry := by
  unfold ImpositionLimitation.expiry
  simp only
  omega

/-- Art. 17: once imposition is time-barred on a day, it stays time-barred on every later day. -/
theorem timeBarred_mono (l : ImpositionLimitation) {d e : Date} (h : d ≤ e)
    (hd : l.timeBarred d = true) : l.timeBarred e = true := by
  have h' : d.toDays ≤ e.toDays := h
  simp only [ImpositionLimitation.timeBarred, decide_eq_true_eq] at *
  omega

/-- Art. 17(3): a decision after the absolute ceiling is time-barred whatever the
    interruptions. -/
theorem timeBarred_after_absolute (l : ImpositionLimitation) (d : Date)
    (h : impAbsoluteEnd l.start + l.suspensionDays < d.toDays) : l.timeBarred d = true := by
  have h1 := expiry_le_absolute l
  simp only [ImpositionLimitation.timeBarred, decide_eq_true_eq]
  omega

/-! ## Limitation for enforcement (Art. 18) -/

/-- Art. 18(1): the limitation period for enforcing decisions under Arts. 15 and 16 is five years. -/
def enforcementLimitationYears : Nat := 5

/-- The facts relevant to the limitation period for enforcement (Art. 18). -/
structure EnforcementLimitation where
  /-- Art. 18(2): the day the decision becomes final. -/
  finalDecision : Date
  /-- Art. 18(3): days of notifications of modifying decisions or of enforcement actions by the
      Commission or a Member State, in chronological order. -/
  interruptions : List Date
  /-- Art. 18(4): days of suspension (time to pay allowed, or suspension by the Court or a national
      court). -/
  suspensionDays : Nat
  deriving Repr

/-- Day number of the last day of the ordinary five-year enforcement period from `d`
    (Art. 18(1) and (2)). -/
def enfOrdinaryEnd (d : Date) : Nat := (Period.years enforcementLimitationYears).lastDay d

/-- Art. 18(3): each interruption starts time running afresh, anchored on the final decision. -/
def enfAnchor : Date → List Date → Date
  | a, [] => a
  | a, i :: is =>
      if a ≤ i ∧ i.toDays ≤ enfOrdinaryEnd a then enfAnchor i is else enfAnchor a is

/-- Art. 18(2) to (4): the last day on which the decision may still be enforced: the five-year
    period from the anchor, extended by the suspension. -/
def EnforcementLimitation.expiry (l : EnforcementLimitation) : Nat :=
  enfOrdinaryEnd (enfAnchor l.finalDecision l.interruptions) + l.suspensionDays

/-- Art. 18: enforcement on `d` is time-barred. -/
def EnforcementLimitation.timeBarred (l : EnforcementLimitation) (d : Date) : Bool :=
  decide (l.expiry < d.toDays)

/-- The anchor is one of the dates, valid, and never before the final decision (helper for
    Art. 18). -/
theorem enfAnchor_spec (is : List Date) :
    ∀ a : Date, a.Valid → (∀ i ∈ is, i.Valid) →
      (enfAnchor a is).Valid ∧ a.toDays ≤ (enfAnchor a is).toDays := by
  induction is with
  | nil => intro a ha _; exact ⟨ha, Nat.le_refl _⟩
  | cons i is ih =>
    intro a ha hall
    have hi : i.Valid := hall i (List.mem_cons_self ..)
    have hrest : ∀ x ∈ is, x.Valid := fun x hx => hall x (List.mem_cons_of_mem _ hx)
    simp only [enfAnchor]
    split
    · next hc =>
      have ⟨h1, h2⟩ := ih i hi hrest
      exact ⟨h1, Nat.le_trans hc.1 h2⟩
    · exact ih a ha hrest

/-- Art. 18(2): enforcement always remains possible for at least five years from the day the
    decision becomes final; interruptions and suspensions (Arts. 18(3) and (4)) only extend it. -/
theorem expiry_ge_five_years (l : EnforcementLimitation) (hs : l.finalDecision.Valid)
    (hi : ∀ i ∈ l.interruptions, i.Valid) :
    (Period.years enforcementLimitationYears).lastDay l.finalDecision ≤ l.expiry := by
  have ⟨hv, hle⟩ := enfAnchor_spec l.interruptions l.finalDecision hs hi
  have hm := lastDay_mono hs hv hle (Period.years enforcementLimitationYears)
  unfold EnforcementLimitation.expiry enfOrdinaryEnd
  omega

/-- Art. 18: once enforcement is time-barred on a day, it stays time-barred on every later day. -/
theorem enforcement_timeBarred_mono (l : EnforcementLimitation) {d e : Date} (h : d ≤ e)
    (hd : l.timeBarred d = true) : l.timeBarred e = true := by
  have h' : d.toDays ≤ e.toDays := h
  simp only [EnforcementLimitation.timeBarred, decide_eq_true_eq] at *
  omega

/-! ## Right to be heard (Art. 19) -/

/-- Art. 19(2): the deadline for submitting observations on the alleged infringement, computed
    under Regulation 1182/71 from the notification of the invitation. -/
def observationsDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.days 14)

/-- Art. 19(2): the period for submitting observations is never less than 14 days from the
    notification. -/
theorem observations_at_least_14_days (hol : List Date) (notified : Date) :
    notified.toDays + 14 ≤ observationsDeadline hol notified :=
  days_le_periodEnd hol notified 14

/-! ## Publication of decisions (Art. 20) -/

/-- Art. 20(1): decisions under Arts. 15 and 16 are published in the Official Journal, stating
    the main content including any fine or periodic penalty payment and, when duly justified, the
    names of the parties; Art. 20(2) requires regard to confidential information and data
    protection. -/
def publishDecisionInOJ : Bool := true

/-! ## Review by the Court of Justice (Art. 21) -/

/-- Art. 21, in accordance with Art. 261 TFEU: the unlimited jurisdiction of the Court of Justice
    to review decisions imposing fines or periodic penalty payments. -/
inductive CourtRevision where
  /-- Cancel the fine or periodic penalty payment. -/
  | cancel
  /-- Reduce it. -/
  | reduce
  /-- Increase it. -/
  | increase
  deriving DecidableEq, Repr

/-- Art. 21: every revision (cancel, reduce, increase) is within the Court's jurisdiction. -/
def CourtRevision.withinJurisdiction (_r : CourtRevision) : Bool := true

/-- Art. 21: all three revisions are allowed. -/
theorem all_revisions_allowed (r : CourtRevision) : r.withinJurisdiction = true := rfl

/-! ## Reporting on national compulsory licences (Art. 22) -/

/-- Art. 22(1)(a) to (f): the information a Member State must provide without undue delay when
    granting a national compulsory licence corresponding in nature to a Union crisis or
    emergency (Art. 2(4) applies mutatis mutandis). -/
structure NationalLicenceReport where
  /-- Art. 22(1)(a): purpose of the licence and its legal basis in national law. -/
  purposeAndLegalBasis : Bool
  /-- Art. 22(1)(b): name and address of the licensee. -/
  licenseeNameAddress : Bool
  /-- Art. 22(1)(c): products concerned and, to the extent possible, the IP rights and right holder. -/
  productsAndRights : Bool
  /-- Art. 22(1)(d): remuneration to be paid to the right holder. -/
  remuneration : Bool
  /-- Art. 22(1)(e): quantity of products to be supplied. -/
  quantity : Bool
  /-- Art. 22(1)(f): duration of the licence. -/
  duration : Bool
  deriving Repr

/-- Art. 22(1): a complete report contains all six items. -/
def NationalLicenceReport.complete (r : NationalLicenceReport) : Bool :=
  r.purposeAndLegalBasis && r.licenseeNameAddress && r.productsAndRights && r.remuneration &&
    r.quantity && r.duration

/-- Art. 22(1)(a) to (f): completeness is exactly the presence of all six items. -/
theorem complete_iff (r : NationalLicenceReport) :
    r.complete = true ↔ r.purposeAndLegalBasis = true ∧ r.licenseeNameAddress = true ∧
      r.productsAndRights = true ∧ r.remuneration = true ∧ r.quantity = true ∧ r.duration = true := by
  simp only [NationalLicenceReport.complete, Bool.and_eq_true]
  constructor
  · intro ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩; exact ⟨h1, h2, h3, h4, h5, h6⟩
  · intro ⟨h1, h2, h3, h4, h5, h6⟩; exact ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩

/-! ## Committee procedure (Art. 23) -/

/-- Art. 23(2) and (3): the procedure for the implementing acts of this Regulation. -/
inductive CommitteeProcedure where
  /-- Art. 23(2): the examination procedure, Art. 5 of Regulation (EU) No 182/2011. -/
  | examination
  /-- Art. 23(3): on duly justified imperative grounds of urgency, an immediately applicable
      implementing act under Art. 8 of Regulation (EU) No 182/2011 in conjunction with Art. 5. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 23(4): where the committee delivers no opinion, the Commission does not adopt the draft
    implementing act. -/
def noOpinionBarsDraft : Bool := true

/-! ## Amendments to Regulation (EC) No 816/2006 (Art. 24) -/

/-- Art. 24(1) to (3): the articles inserted into Regulation (EC) No 816/2006. -/
inductive InsertedArticle where
  /-- Art. 24(1): new Art. 18a, Union compulsory licence for the manufacture of pharmaceutical
      products for export across Member States. -/
  | art18a
  /-- Art. 24(2): new Art. 18b, committee procedure for that licence. -/
  | art18b
  /-- Art. 24(3): new Art. 18c, non-applicability to the United Kingdom in respect of Northern
      Ireland. -/
  | art18c
  deriving DecidableEq, Repr

/-- Art. 24: the three inserted articles. -/
def insertedArticles : List InsertedArticle := [.art18a, .art18b, .art18c]

/-- Art. 24: exactly three articles are inserted. -/
theorem three_articles_inserted : insertedArticles.length = 3 := rfl

/-! ## Evaluation (Art. 25) -/

/-- Art. 25 first paragraph: the evaluation report to the European Parliament, the Council and the
    European Economic and Social Committee is due by the last day of the third year following the
    granting of the first Union compulsory licence (36 months). -/
def evaluationDeadline (firstGrant : Date) : Date := firstGrant.addMonths 36

/-- Art. 25 second paragraph: the first assessment of the Annex (including semiconductors for
    medical equipment) is due by 31 December 2027. -/
def firstAnnexAssessmentDeadline : Date := ⟨2027, 12, 31⟩

/-- Art. 25 third paragraph: the five-year reporting cycle starts on 19 January 2026, the entry
    into force date of Art. 26. -/
def fiveYearReportStart : Date := ⟨2026, 1, 19⟩

/-- Art. 25 third paragraph: the `k`-th five-year report, `k` times five years from
    19 January 2026. -/
def fiveYearReport (k : Nat) : Date := fiveYearReportStart.addMonths (60 * k)

/-- Art. 25: the first five-year report is due by 19 January 2031. -/
theorem first_five_year_report : fiveYearReport 1 = ⟨2031, 1, 19⟩ := by
  decide

/-! ## Entry into force (Art. 26) -/

/-- Adoption: 16 December 2025, Strasbourg. -/
def adopted : Date := ⟨2025, 12, 16⟩

/-- Publication in the Official Journal: OJ L, 2025/2645, 30.12.2025. -/
def published : Date := ⟨2025, 12, 30⟩

/-- Art. 26: entry into force on the twentieth day following that of publication in the Official
    Journal (the publication day does not count). -/
def entryIntoForce : Date := published.addDays 20

/-- Art. 26: the twentieth day after 30 December 2025 is 19 January 2026. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2026, 1, 19⟩ := by
  decide

/-- Art. 26: entry into force is strictly after publication. -/
theorem published_lt_inForce : published < entryIntoForce := by
  show published.toDays < entryIntoForce.toDays
  simp only [entryIntoForce, Date.toDays_addDays]
  omega

end EuLaw.IP.CompulsoryLicensing
