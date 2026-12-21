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

Not modelled: the detailed contents of the applications (Arts. 4 and 7), the information duties
(Arts. 3, 8 and 21), first come first served (Art. 12), the detailed redistribution (Art. 14),
the forms (Art. 17(4)), data protection (Art. 24), the repeal table (Art. 26) and cooperation
(Arts. 23 and 25).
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

end EuLaw.Trade.QuotaAdministration2008
