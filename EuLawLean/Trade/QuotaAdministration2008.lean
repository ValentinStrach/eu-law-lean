import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments

/-!
# Administration of quantitative quotas

Council Regulation (EC) No 717/2008 of 17 July 2008 establishing a Community procedure for
administering quantitative quotas (Codified version) (OJ L 198, 26.7.2008, p. 1), version
32008R0717, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/2008/717/oj

Checked figures and rules:
* Art. 1: quantitative import and export quotas, autonomous or conventional; Annex I Treaty
  products and products with specific quota arrangements are excluded.
* Art. 2: the three administration methods (traditional trade flows, first come first served,
  proportional to applications), the tranche option, redistribution of unused quantities, the
  licence requirement and the designation of national authorities.
* Art. 6: one portion for traditional operators, the other for the rest, the two proved to make
  the whole quota; a traditional operator is one that traded the product during the reference
  period, proved to need actual trade.
* Art. 9: applications within the reserved amount proved to be met in full; beyond it, the
  pro rata grant proved never to exceed the reference share.
* Arts. 10 and 11: the non-traditional portion, proved to be the whole quota when no
  traditional application is received and the remainder otherwise.
* Art. 13(4): proportional allocation proved to meet applications in full within the quota and
  never to grant more than applied for beyond it.
* Art. 15(2)(b): licences issued within 10 working days of the Commission notification, the
  working-day end proved to be at least ten days after it.
* Art. 17(2): validity of four months, proved to end on or after the issue date.
* Art. 18: a licence is usable only by the person in whose name it was issued.
* Art. 19(1) and (2): return within 10 working days of expiry, not required in force majeure;
  the security is forfeited only if lodged, returned late and without force majeure.
* Art. 20: unused quantities notified at most 20 days after expiry, proved after it, for
  redistribution.
* Art. 22(2): the committee period is one month.
* Art. 27: entry into force on the twentieth day following the OJ publication of 26 July 2008,
  that is 15 August 2008.

Assumptions:
* The references of Art. 9 are modelled as the applicant's reference quantity and the aggregate
  reference of all applicants.
* The months are calendar months through `Date.addMonths`.

The second part of the module adds the opening notice, the single application, the evidence and
the reports (Arts. 3 to 5, 7 and 8), first come first served (Art. 12), redistribution (Art. 14),
securities (Art. 16), monthly information (Art. 21) and the final provisions (Arts. 23 to 26).

Outside the model: the licence forms (Art. 17(4)) and the correlation table of Annex II.
-/

namespace EuLaw.Trade.QuotaAdministration2008

open EuLaw.Time EuLaw.Institutions.OfficialJournal
open EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1: scope -/

/-- Art. 1(2): the products covered, excluding Annex I Treaty products and products under
    specific quota arrangements. -/
def covered (annexIProduct otherQuotaArrangement : Bool) : Bool :=
  !annexIProduct && !otherQuotaArrangement

/-- Art. 1(2): an Annex I product is not covered. -/
theorem annexI_not_covered : covered true false = false := rfl

/-- Art. 1(2): an ordinary product is covered. -/
theorem ordinary_product_covered : covered false false = true := rfl

/-! ## Art. 2: administration methods -/

/-- The three methods of Art. 2(2). -/
inductive Method where
  | traditionalTradeFlows
  | firstComeFirstServed
  | proportional
  deriving DecidableEq, Repr

/-- The three methods in the order of Art. 2(2). -/
def methods : List Method := [.traditionalTradeFlows, .firstComeFirstServed, .proportional]

/-- Art. 2(2): three methods.
    -/
theorem three_methods : methods.length = 3 := rfl

/-- Art. 2(1): a quota is allocated in one tranche or several. -/
def trancheCount (several : Bool) : Nat :=
  if several then 2 else 1

/-- Art. 2(1): always at least one tranche. -/
theorem at_least_one_tranche (several : Bool) : 1 ≤ trancheCount several := by
  cases several <;> decide

/-! ## Art. 6: traditional operators -/

/-- An importer or exporter (Art. 6(2)). -/
structure Operator where
  /-- Traded the product during the reference period. -/
  importedInReferencePeriod : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2): traditional when the operator traded the product in the reference period. -/
def isTraditional (o : Operator) : Bool :=
  o.importedInReferencePeriod

/-- Art. 6(2): an operator without trade is not traditional. -/
theorem no_trade_not_traditional : isTraditional ⟨false⟩ = false := rfl

/-- Art. 6(2): an operator with trade is. -/
theorem trade_traditional : isTraditional ⟨true⟩ = true := rfl

/-- Art. 6(1): the portion of the quota left after the traditional share. -/
def otherPortion (quota traditionalShare : Nat) : Nat :=
  quota - traditionalShare

/-- Art. 6(1): the traditional share and the other portion make the whole quota. -/
theorem portions_sum (q s : Nat) (h : s ≤ q) : s + otherPortion q s = q := by
  unfold otherPortion
  omega

/-! ## Arts. 9 to 11: allocation of the traditional portion -/

/-- Art. 9: the grant to a traditional applicant, in full within the reserved amount,
    pro rata by reference share beyond it. -/
def traditionalGrant (available applied reference aggregateReference : Nat) : Nat :=
  if applied ≤ available then reference
  else reference * available / aggregateReference

/-- Art. 9(a): within the reserved amount, full meeting of the reference.
    -/
theorem traditional_full (avail app ref aggr : Nat) (h : app ≤ avail) :
    traditionalGrant avail app ref aggr = ref := by
  simp [traditionalGrant, h]

/-- Art. 9(b): beyond it, never more than the reference share.
    -/
theorem traditional_capped (avail app ref aggr : Nat) (h : avail ≤ aggr) :
    traditionalGrant avail app ref aggr ≤ ref := by
  unfold traditionalGrant
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_of_le_mul (by
      rw [Nat.mul_comm aggr ref]
      exact Nat.mul_le_mul_left ref h)

/-- Arts. 10 and 11: the portion left to non-traditional applicants. -/
def nonTraditionalPortion (traditionalApplications : Bool) (quota traditionalShare : Nat) : Nat :=
  if traditionalApplications then quota - traditionalShare else quota

/-- Art. 11: without traditional applications, the whole quota is open to the others. -/
theorem no_traditional_whole_quota (q s : Nat) : nonTraditionalPortion false q s = q := by
  simp [nonTraditionalPortion]

/-- Art. 10: with traditional applications, the remainder plus the traditional share makes
    the quota. -/
theorem with_traditional_remainder (q s : Nat) (h : s ≤ q) :
    nonTraditionalPortion true q s + s = q := by
  simp [nonTraditionalPortion]
  exact Nat.sub_add_cancel h

/-! ## Art. 13: proportional allocation -/

/-- Art. 13(3) and (4): full within the quota, pro rata beyond it. -/
def proportionalGrant (quota applied aggregate : Nat) : Nat :=
  if aggregate ≤ quota then applied else applied * quota / aggregate

/-- Art. 13(3): applications within the quota are met in full. -/
theorem proportional_full (q a : Nat) (h : a ≤ q) : proportionalGrant q a a = a := by
  simp [proportionalGrant, h]

/-- Art. 13(4): beyond it, nobody gets more than applied for. -/
theorem proportional_capped (q a aggr : Nat) (h : q ≤ aggr) :
    proportionalGrant q a aggr ≤ a := by
  unfold proportionalGrant
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_of_le_mul (by
      rw [Nat.mul_comm aggr a]
      exact Nat.mul_le_mul_left a h)

/-! ## Arts. 15 to 19: licences -/

/-- Art. 15(2)(b): the end of the 10 working days to issue a licence after notification. -/
def issueDeadline (notified : Nat) : Nat :=
  addWorkingDays [] notified 10

/-- Art. 15(2)(b): the issue period is at least ten days. -/
theorem issue_at_least_ten (n : Nat) : n + 10 ≤ issueDeadline n :=
  le_addWorkingDays [] n 10

/-- Art. 17(2): licence validity, four months.
    -/
def validityMonths : Nat := 4

/-- Art. 17(2): the expiry of a licence issued on `d`. -/
def expiry (d : Date) : Date :=
  d.addMonths validityMonths

/-- Art. 17(2): the validity never ends before the issue date. -/
theorem issued_not_after_expiry (d : Date) (hd : d.Valid) : d.toDays ≤ (expiry d).toDays :=
  Date.toDays_le_addMonths hd validityMonths

/-- The persons of Art. 18. -/
inductive Person where
  | alice
  | bob
  deriving DecidableEq, Repr

/-- Art. 18: a licence is usable by the person in whose name it was issued.
    -/
def usableBy (holder user : Person) : Bool :=
  holder == user

/-- Art. 18: the holder may use it. -/
theorem holder_use : usableBy .alice .alice = true := rfl

/-- Art. 18: a transfer to another person is refused.
    -/
theorem transfer_refused : usableBy .alice .bob = false := rfl

/-- Art. 19(1): the return of the licence is not required in force majeure. -/
def returnRequired (forceMajeure : Bool) : Bool :=
  !forceMajeure

/-- Art. 19(1): in force majeure no return is required. -/
theorem no_return_in_force_majeure : returnRequired true = false := rfl

/-- Art. 19(1): otherwise it is.
    -/
theorem return_required_otherwise : returnRequired false = true := rfl

/-- Art. 19(1): the end of the 10 working days to return a licence after expiry. -/
def returnDeadline (expiryDay : Nat) : Nat :=
  addWorkingDays [] expiryDay 10

/-- Art. 19(1): the return period is at least ten days. -/
theorem return_at_least_ten (n : Nat) : n + 10 ≤ returnDeadline n :=
  le_addWorkingDays [] n 10

/-- Art. 19(2): the security is forfeited only if lodged, returned late and outside force
    majeure. -/
def securityForfeit (lodged returnedInTime forceMajeure : Bool) : Bool :=
  lodged && !returnedInTime && !forceMajeure

/-- Art. 19(2): a late return forfeits a lodged security. -/
theorem forfeit_on_late_return : securityForfeit true false false = true := rfl

/-- Art. 19(2): force majeure prevents the forfeiture. -/
theorem no_forfeit_in_force_majeure : securityForfeit true false true = false := rfl

/-- Art. 19(2): without a security there is nothing to forfeit. -/
theorem no_forfeit_without_security : securityForfeit false false false = false := rfl

/-! ## Art. 20: unused quantities -/

/-- Art. 20: the unused quantities are notified at most 20 days after the licence expiry. -/
def unusedNotificationDeadline (d : Date) : Date :=
  d.addDays 20

/-- Art. 20: the notification deadline comes after the expiry date. -/
theorem unused_deadline_after_expiry (d : Date) :
    d.toDays < (unusedNotificationDeadline d).toDays := by
  simp [unusedNotificationDeadline, Date.addDays]

/-! ## Arts. 22 and 27: committee and entry into force -/

/-- Art. 22(2): the period of the committee is one month. -/
def committeePeriodMonths : Nat := 1

/-- Art. 27: publication on 26 July 2008 (OJ L 198). -/
def published : Date := ⟨2008, 7, 26⟩

/-- Art. 27: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 27: 15 August 2008. -/
theorem entry_eq : entryDate = ⟨2008, 8, 15⟩ := by decide

/-- Art. 27: exactly twenty days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  entryIntoForce_offset published .twentiethDay 20 rfl

/-! ## Opening of quotas and applications (Arts. 3 to 5, 7 and 8) -/

/-- Art. 3: the notice opening a quota sets out four elements. -/
structure OpeningNotice where
  method : Option Method
  conditions : Bool
  timeLimits : Bool
  authorities : List String
  publishedInOJ : Bool
  deriving Repr

/-- Art. 3: a notice is complete when it is published with the method, the conditions, the
    time limits and the list of authorities. -/
def OpeningNotice.complete (n : OpeningNotice) : Bool :=
  n.method.isSome && n.conditions && n.timeLimits && !n.authorities.isEmpty && n.publishedInOJ

/-- Art. 3: a notice without an allocation method is incomplete. -/
theorem no_method_incomplete (c t p : Bool) (a : List String) :
    (OpeningNotice.mk none c t a p).complete = false := rfl

/-- Art. 4(1): an applicant files a single application per quota or tranche, with one
    authority of its choice; for a regional quota, in a Member State of the region. -/
def applicationAdmissible (applicationsForTranche : Nat) (regionalQuota authorityInRegion : Bool) :
    Bool :=
  decide (applicationsForTranche = 1) && (!regionalQuota || authorityInRegion)

/-- Art. 4(1): a second application for the same tranche is refused, even with another
    authority. -/
theorem second_application_refused (r a : Bool) : applicationAdmissible 2 r a = false := rfl

/-- Art. 4(1): for a Community-wide quota the choice of the authority is free. -/
theorem free_choice (a : Bool) : applicationAdmissible 1 false a = true := rfl

/-- Art. 5: a licence is for an economically significant quantity (the threshold depends on the
    product and is an input). -/
def economicallySignificant (threshold quantity : Nat) : Bool := decide (threshold ≤ quantity)

/-- Art. 7: the evidence of a traditional operator. -/
inductive Evidence where
  | certifiedDeclaration (ownName predecessor : Bool)
  | equivalentDetermined
  | other
  deriving DecidableEq, Repr

/-- Art. 7: a certified copy in the operator's name, or in that of the operator whose
    activities it took over, or equivalent evidence determined by the committee procedure. -/
def Evidence.accepted : Evidence → Bool
  | .certifiedDeclaration own pred => own || pred
  | .equivalentDetermined => true
  | .other => false

/-- Art. 7: a declaration in a third party's name proves nothing. -/
theorem third_party_declaration : (Evidence.certifiedDeclaration false false).accepted = false :=
  rfl

/-- Art. 8: what a Member State reports on the applications received. -/
structure ApplicationReport where
  traditionalCount : Nat
  otherCount : Nat
  traditionalQuantity : Nat
  otherQuantity : Nat
  previousTrade : Nat
  deriving DecidableEq, Repr

/-- Art. 8: the aggregate amount, broken down between traditional and other applicants. -/
def ApplicationReport.aggregate (r : ApplicationReport) : Nat :=
  r.traditionalQuantity + r.otherQuantity

/-- Art. 8: each part of the breakdown is at most the aggregate. -/
theorem breakdown_le (r : ApplicationReport) : r.traditionalQuantity ≤ r.aggregate :=
  Nat.le_add_right _ _

/-! ## First come, first served (Art. 12) and redistribution (Art. 14) -/

/-- Art. 12(1) and (2): each operator is assigned the same quantity while the balance lasts. -/
def firstComeGrant (uniform balance : Nat) : Nat := min uniform balance

/-- Art. 12(2): the balance after a grant. -/
def balanceAfter (uniform balance : Nat) : Nat := balance - firstComeGrant uniform balance

/-- Art. 12(2): a grant and the balance left add up to the balance before it. -/
theorem first_come_conserves (u b : Nat) : firstComeGrant u b + balanceAfter u b = b := by
  unfold balanceAfter firstComeGrant
  omega

/-- Art. 12(1): once the quota is exhausted nothing is granted. -/
theorem exhausted (u : Nat) : firstComeGrant u 0 = 0 := by simp [firstComeGrant]

/-- Art. 12(3): a new application is possible once the holder proves the use of the whole
    licence, or of the portion determined (in per cent), while a balance remains. -/
def mayReapply (used licensed portionPercent balance : Nat) : Bool :=
  decide (licensed * portionPercent ≤ used * 100) && decide (0 < balance)

/-- Art. 12(3): with a portion of 100 %, one unit short is not enough. -/
theorem reapply_boundary :
    mayReapply 100 100 100 1 = true ∧ mayReapply 99 100 100 1 = false := by decide

/-- Art. 14: the way the quantities for redistribution are used. -/
inductive Redistribution where
  | addedToBalance
  | committeeProcedureWithNotice
  deriving DecidableEq, Repr

/-- Art. 14(2) and (3): they are added at once to the balance under first come, first served;
    under another method they go through the committee procedure with an additional notice. -/
def redistribution : Method → Redistribution
  | .firstComeFirstServed => .addedToBalance
  | _ => .committeeProcedureWithNotice

/-- Art. 14(3): both other methods need an additional notice. -/
theorem other_methods_notice :
    redistribution .traditionalTradeFlows = .committeeProcedureWithNotice ∧
      redistribution .proportional = .committeeProcedureWithNotice := ⟨rfl, rfl⟩

/-! ## Securities, information and final provisions (Arts. 16, 21 and 23 to 26) -/

/-- Art. 16: a security is due only when the committee procedure has made the licence
    conditional on it. -/
def securityRequired (decidedByProcedure : Bool) : Bool := decidedByProcedure

/-- Art. 21: the data on a month are sent by the end of the following month. -/
def monthlyReportDue (year month : Nat) : Date :=
  let next : Nat × Nat := if month = 12 then (year + 1, 1) else (year, month + 1)
  ⟨next.1, next.2, daysInMonth next.1 next.2⟩

/-- Art. 21: January 2024 is reported by 29 February, December 2024 by 31 January 2025. -/
theorem monthly_report_examples :
    monthlyReportDue 2024 1 = ⟨2024, 2, 29⟩ ∧ monthlyReportDue 2024 12 = ⟨2025, 1, 31⟩ := by
  decide

/-- Art. 23: matters settled by the application procedures. -/
def applicationProcedures : List String :=
  ["methods of allocation", "information from the competent authorities",
    "measures ensuring compliance"]

/-- Art. 24(1): information is used only for the purpose for which it was requested. -/
def useAllowed (requestedFor usedFor : String) : Bool := requestedFor == usedFor

/-- Art. 24(2) and (3): a piece of information may be disclosed when it is general, when no
    substantiated confidentiality request covers it, or with the provider's express
    authorisation. -/
def disclosureAllowed (general substantiatedRequest expressAuthorisation : Bool) : Bool :=
  general || !substantiatedRequest || expressAuthorisation

/-- Art. 24(2): the only refusal is specific information under a substantiated request without
    authorisation. -/
theorem disclosure_refused_iff (g s e : Bool) :
    disclosureAllowed g s e = false ↔ g = false ∧ s = true ∧ e = false := by
  cases g <;> cases s <;> cases e <;> decide

/-- Art. 25: information and cooperation are owed on both sides. -/
def cooperationMet (memberStates commission : Bool) : Bool := memberStates && commission

/-- Art. 26: references to Regulation (EC) No 520/94 are read as references to this Regulation
    (with the correlation table of Annex II, not reproduced). -/
def readReference (act : String) : String :=
  if act == "(EC) No 520/94" then "(EC) No 717/2008" else act

theorem repealed_reference : readReference "(EC) No 520/94" = "(EC) No 717/2008" := by decide

end EuLaw.Trade.QuotaAdministration2008
