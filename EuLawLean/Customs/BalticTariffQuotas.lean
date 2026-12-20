import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community tariff quotas for Estonia, Latvia and Lithuania:
Council Regulation (EC) No 2178/95

Source: Council Regulation (EC) No 2178/95 of 8 August 1995 opening and providing for the
administration of Community tariff quotas for certain industrial and fishery products
originating in Estonia, Latvia and Lithuania, and establishing the detailed provisions for
adapting these quotas, OJ L 223, 20.9.1995, p. 1, ELI
<http://data.europa.eu/eli/reg/1995/2178/oj>, consolidated version of 16 October 1998
(`01995R2178-19981016`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: from 1 January to 31 December of each year, the goods originating in Estonia,
  Latvia and Lithuania listed in Annexes I to VIII are subject to tariff quotas as set out
  in those Annexes.
* Art. 2: the Commission administers the quotas; a drawing follows the customs authorities'
  acceptance of a free-circulation declaration, unused quantities are returned, and a
  request above the balance is allocated pro rata.
* Art. 3 is no longer in the in-force list (repealed by the 1998 amendment).
* Art. 4: the Commission takes all appropriate measures in close cooperation with the
  Member States.
* Art. 5: importers have equal and uninterrupted access while the balance permits.
* Art. 6: implementing measures by the Art. 7(2) procedure, which may not carry over,
  transfer or open new quotas.
* Art. 7: the Customs Code Committee; the Commission adopts immediately and defers for
  three months when the measures are not in accordance with the opinion, the Council then
  deciding by qualified majority.
* Art. 8: the origin protocol of the Free Trade Agreements with the three Republics applies.
* Art. 9: entry into force on the day of publication (20 September 1995), application from
  1 January 1995, so retroactively.

Assumptions: none. Not modelled: the quota volumes and rates of Annexes I to VIII, the
weighted majority of Art. 148(2) of the Treaty, and the pro-rata formula, which the
Regulation does not state.
-/

namespace EuLaw.Customs.BalticTariffQuotas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The quotas (Art. 1) -/

/-- Art. 1: the three beneficiary Republics. -/
def beneficiaryCountries : List String := ["Estonia", "Latvia", "Lithuania"]

/-- Three countries. -/
theorem beneficiaryCountries_count : beneficiaryCountries.length = 3 := rfl

/-- They are distinct. -/
theorem beneficiaryCountries_distinct : beneficiaryCountries.eraseDups.length = 3 := by decide

/-- Art. 1: the Annexes carrying the goods and the quota volumes. -/
def quotaAnnexes : List String :=
  ["I", "II", "III", "IV", "V", "VI", "VII", "VIII"]

/-- Eight Annexes. -/
theorem quotaAnnexes_count : quotaAnnexes.length = 8 := rfl

/-- The start of the annual quota period, 1 January (Art. 1). -/
def periodStart (year : Nat) : Date := ⟨year, 1, 1⟩

/-- Its end, 31 December (Art. 1). -/
def periodEnd (year : Nat) : Date := ⟨year, 12, 31⟩

/-- The 1995 period has 365 days. -/
theorem period_1995_days :
    (periodEnd 1995).toDays - (periodStart 1995).toDays + 1 = 365 := by decide

/-- The 1996 period is a leap year, 366 days. -/
theorem period_1996_days :
    (periodEnd 1996).toDays - (periodStart 1996).toDays + 1 = 366 := by decide

/-- The start precedes the end in 1995. -/
theorem period_1995_ordered : periodStart 1995 ≤ periodEnd 1995 := by decide

/-! ## Drawings (Art. 2) -/

/-- Art. 2(2) and (4): a drawing is granted up to the available balance. -/
def draw (balance requested : Nat) : Nat :=
  min requested balance

/-- A drawing never exceeds the balance. -/
theorem draw_le_balance (balance requested : Nat) : draw balance requested ≤ balance :=
  Nat.min_le_right requested balance

/-- It never exceeds the request either. -/
theorem draw_le_requested (balance requested : Nat) : draw balance requested ≤ requested :=
  Nat.min_le_left requested balance

/-- Within the balance, the full request is drawn. -/
theorem draw_full {balance requested : Nat} (h : requested ≤ balance) :
    draw balance requested = requested := by
  unfold draw; exact Nat.min_eq_left h

/-- Above the balance, the balance is drawn. -/
theorem draw_balance {balance requested : Nat} (h : balance ≤ requested) :
    draw balance requested = balance := by
  unfold draw; exact Nat.min_eq_right h

/-! ## Equal access (Art. 5) -/

/-- Art. 5: access lasts as long as the balance permits. -/
def access (balance : Nat) : Bool :=
  balance > 0

/-- Access with a remaining balance. -/
theorem access_with_balance : access 1 = true := by decide

/-- None at zero. -/
theorem no_access_at_zero : access 0 = false := by decide

/-! ## Limits of the implementing powers (Art. 6) -/

/-- The measures of Art. 6: technical adaptations are allowed, the three listed ones are
    not. -/
inductive Measure where
  | technicalAdaptation
  | carryOver
  | transfer
  | openNewQuota
  deriving DecidableEq, Repr

/-- Art. 6(2): the Commission may not carry over, transfer or open new quotas. -/
def mayAdopt : Measure → Bool
  | .technicalAdaptation => true
  | .carryOver | .transfer | .openNewQuota => false

/-- No carry-over. -/
theorem carryOver_forbidden : mayAdopt .carryOver = false := rfl

/-- No transfer between quotas. -/
theorem transfer_forbidden : mayAdopt .transfer = false := rfl

/-- No new quota. -/
theorem newQuota_forbidden : mayAdopt .openNewQuota = false := rfl

/-- Technical adaptation is allowed. -/
theorem adaptation_allowed : mayAdopt .technicalAdaptation = true := rfl

/-! ## The committee (Art. 7) -/

/-- Art. 7(2): when the measures are not in accordance with the committee's opinion, the
    Commission defers their application for three months. -/
def deferMonths (inAccordanceWithOpinion : Bool) : Nat :=
  if inAccordanceWithOpinion then 0 else 3

/-- Three months of deferral. -/
theorem defer_three : deferMonths false = 3 := rfl

/-- None when the opinion agrees. -/
theorem no_defer : deferMonths true = 0 := rfl

/-! ## Entry into force and application (Art. 9) -/

/-- Published on 20 September 1995 (OJ L 223). -/
def publishedOn : Date := ⟨1995, 9, 20⟩

/-- Art. 9: application from 1 January 1995. -/
def appliesFrom : Date := ⟨1995, 1, 1⟩

/-- Art. 9: entry into force on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- The entry is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- Which is the publication day. -/
theorem inForceOn_eq : inForceOn = publishedOn := rfl

/-- The application date precedes the publication, a retroactive application. -/
theorem retroactive : appliesFrom.toDays < publishedOn.toDays := by decide

/-- By 262 days. -/
theorem retroactive_span : publishedOn.toDays - appliesFrom.toDays = 262 := by decide

end EuLaw.Customs.BalticTariffQuotas
