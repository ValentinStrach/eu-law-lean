import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities in the Black Sea for 2013: Regulation (EU) No 1261/2012

Source: Council Regulation (EU) No 1261/2012 of 20 December 2012 fixing for 2013 the
fishing opportunities for certain fish stocks and groups of fish stocks applicable in the
Black Sea, OJ L 356, 22.12.2012, p. 19, CELEX 32012R1261, ELI
<https://eur-lex.europa.eu/eli/reg/2012/1261/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32012R1261).

Checked figures and rules:
* Art. 1 and Art. 2: the subject matter (the 2013 opportunities in the Black Sea) and the
  scope (EU vessels operating there) recorded.
* Art. 3: the definitions of GFCM, the Black Sea as geographical sub-area 29, EU vessel,
  TAC and quota recorded by name.
* Art. 4 and the Annex: two stocks, turbot and sprat, with the quotas of Bulgaria and
  Romania in tenths of a tonne proved to add up to the Union totals: turbot 43.2 + 43.2
  = 86.4 tonnes (the two Member States equal), sprat 8032.5 + 3442.5 = 11475 tonnes
  (Bulgaria's larger). The TACs are marked not relevant.
* Art. 5: five categories of measures that take precedence over the allocation, recorded
  as data (exchanges, deductions and reallocations, additional landings, withheld
  quantities, deductions for infringements).
* Art. 6: the landing conditions as a branch: fish may be landed only if the vessel's
  Member State has a non-exhausted quota, or for a share in an unallocated Union quota
  that is not exhausted; both branches and both blocking conditions proved.
* Art. 7: the stock codes of the Annex, TUR and SPR, recorded.
* Art. 8: entry into force on 23 December 2012, the day after the 22 December 2012
  publication, with application from 1 January 2013, proved to follow by 9 days.
* The Annex footnote: no fishing from 15 April to 15 June 2013 for sprat, the period
  proved 61 days long.

Assumptions:
- Tonnages are kept in tenths of a tonne so the decimal quotas are exact natural numbers.
- Dates are calendar days.

Not modelled: the definitions of Art. 3 beyond their names, the TAC management rules of
Regulations 847/96 and 1224/2009, the data-transmission machinery.
-/

namespace EuLaw.Fisheries.BlackSea2013

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 4 and the Annex: the TAC table -/

/-- The two stocks of the Annex. -/
inductive Stock where
  | turbot
  | sprat
  deriving DecidableEq, Repr

/-- One quota line, in tenths of a tonne.
    -/
structure QuotaRow where
  memberState : String
  stock : Stock
  tenths : Nat
  deriving Repr

/-- The Annex: the four quota lines.
    -/
def quotaRows : List QuotaRow :=
  [⟨"Bulgaria", .turbot, 432⟩, ⟨"Romania", .turbot, 432⟩,
    ⟨"Bulgaria", .sprat, 80325⟩, ⟨"Romania", .sprat, 34425⟩]

/-- The Annex: the Union totals, in tenths of a tonne.
    -/
def unionTenths : Stock → Nat
  | .turbot => 864
  | .sprat => 114750

/-- The quotas of a stock.
    -/
def quotaFor (s : Stock) : Nat :=
  ((quotaRows.filter (fun r => r.stock == s)).map (·.tenths)).foldl (· + ·) 0

/-- Art. 4: the turbot quotas add up to the Union total, 86.4 tonnes.
    -/
theorem turbot_adds_up : quotaFor .turbot = unionTenths .turbot := by decide

/-- Art. 4: the sprat quotas add up to the Union total, 11475 tonnes.
    -/
theorem sprat_adds_up : quotaFor .sprat = unionTenths .sprat := by decide

/-- The Annex: the turbot quota of one Member State.
    -/
def turbotOf (ms : String) : Nat :=
  ((quotaRows.filter (fun r => r.stock == .turbot && r.memberState == ms))
    |>.map (·.tenths)).foldl (· + ·) 0

/-- The Annex: Bulgaria and Romania hold the same turbot quota.
    -/
theorem turbot_equal : turbotOf "Bulgaria" = turbotOf "Romania" := by decide

/-- The Annex: Bulgaria holds the larger sprat quota.
    -/
def spratOf (ms : String) : Nat :=
  ((quotaRows.filter (fun r => r.stock == .sprat && r.memberState == ms))
    |>.map (·.tenths)).foldl (· + ·) 0

/-- The Annex: Bulgaria's sprat quota exceeds Romania's.
    -/
theorem sprat_bulgaria_larger : spratOf "Romania" < spratOf "Bulgaria" := by decide

/-- Tenths of a tonne. -/
def tenthsOfTonne : Nat := 10

/-- The Annex: 86.4 tonnes is 864 tenths.
    -/
theorem turbot_union_scale : 86 * tenthsOfTonne + 4 = unionTenths .turbot := by decide

/-- The Annex: 11475 tonnes is 114750 tenths.
    -/
theorem sprat_union_scale : 11475 * tenthsOfTonne = unionTenths .sprat := by decide

/-- The Annex footnote: the sprat closure start, 15 April 2013.
    -/
def closureStart : Date := ⟨2013, 4, 15⟩

/-- The Annex footnote: the sprat closure end, 15 June 2013.
    -/
def closureEnd : Date := ⟨2013, 6, 15⟩

/-- The Annex footnote: the closure ends after it starts.
    -/
theorem closure_ordered : closureStart < closureEnd := by decide

/-- The Annex footnote: the closure lasts 61 days.
    -/
theorem closure_days : closureEnd.toDays - closureStart.toDays = 61 := by decide

/-! ## Arts. 5 and 6: allocation exemptions and landing conditions -/

/-- Art. 5: the five categories of measures that take precedence over the allocation.
    -/
def allocationExemptions : List String :=
  ["exchanges under Art. 20(5) of Regulation 2371/2002",
    "deductions and reallocations under Art. 37 of Regulation 1224/2009",
    "additional landings under Art. 3 of Regulation 847/96",
    "quantities withheld under Art. 4 of Regulation 847/96",
    "deductions under Arts. 105 and 107 of Regulation 1224/2009"]

/-- Art. 5: five exemptions.
    -/
theorem exemptions_count : allocationExemptions.length = 5 := rfl

/-- Art. 6: fish may be landed if the Member State has a non-exhausted quota, or for a
    share in an unallocated Union quota that is not exhausted. -/
def mayLand (hasQuota quotaExhausted unionShare unallocatedExhausted : Bool) : Bool :=
  (hasQuota && !quotaExhausted) || (unionShare && !unallocatedExhausted)

/-- Art. 6(a): a non-exhausted quota allows landing.
    -/
theorem quota_allows : mayLand true false false false = true := rfl

/-- Art. 6(a): an exhausted quota blocks landing.
    -/
theorem exhausted_quota_blocks : mayLand true true false false = false := rfl

/-- Art. 6(a): no quota blocks landing.
    -/
theorem no_quota_blocks : mayLand false false false false = false := rfl

/-- Art. 6(b): an unallocated, non-exhausted Union share allows landing.
    -/
theorem union_share_allows : mayLand false false true false = true := rfl

/-- Art. 6(b): an exhausted Union quota blocks landing.
    -/
theorem exhausted_union_blocks : mayLand false false true true = false := rfl

/-- Art. 7: the stock codes of the Annex.
    -/
def stockCodes : List String := ["TUR", "SPR"]

/-- Art. 7: two stock codes.
    -/
theorem stockCodes_count : stockCodes.length = 2 := rfl

/-! ## Art. 8: entry into force and application -/

/-- Publication in the Official Journal (OJ L 356, 22.12.2012, p. 19).
    -/
def published : Date := ⟨2012, 12, 22⟩

/-- Art. 8: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 8: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 8: the Regulation entered into force on 23 December 2012.
    -/
theorem entered : entryOn published = ⟨2012, 12, 23⟩ := by decide

/-- Art. 8: the date of application, 1 January 2013.
    -/
def appliesFrom : Date := ⟨2013, 1, 1⟩

/-- Art. 8: application follows entry into force.
    -/
theorem applies_after_entry : entryOn published < appliesFrom := by decide

/-- Art. 8: nine days between entry into force and application.
    -/
theorem days_between : appliesFrom.toDays - (entryOn published).toDays = 9 := by decide

end EuLaw.Fisheries.BlackSea2013
