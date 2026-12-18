import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Tariff quota for imports of canned tuna:
Council Regulation (EC) No 975/2003

Source: Council Regulation (EC) No 975/2003 of 5 June 2003 opening and providing for the
administration of a tariff quota for imports of canned tuna covered by CN codes 1604 14 11,
1604 14 18 and 1604 20 70, OJ L 141, 7.6.2003, p. 1, ELI
<http://data.europa.eu/eli/reg/2003/975/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: from 1 July 2003, a tariff rate of 12 % for canned tuna of three CN codes from
  any country, within the quota.
* Art. 2: the quota is opened annually for an initial five-year period, with 25 000 t from
  1 July 2003 to 30 June 2004 and 25 750 t from 1 July 2004 to 30 June 2005.
* Art. 3: four parts, 52 % for Thailand (09.2005), 36 % for the Philippines (09.2006), 11 %
  for Indonesia (09.2007) and 1 % for other third countries (09.2008).
* Art. 4: the certificate of origin required for the shares of the three named countries.
* Art. 5: management under Arts. 308a to 308c.
* Art. 7: the implementation measures, including CN and TARIC amendments, by the
  Art. 8(2) procedure.
* Art. 6: revision during the second year; failing a revision three months before 30 June
  2005, the quota is extended for a further year at 25 750 t, then yearly.
* Art. 8: the Customs Code Committee, three months.
* Art. 9: entry into force on the twentieth day following publication: published on
  7 June 2003, in force on 27 June 2003.

Assumptions: shares in basis points. Not modelled: the detailed management rules of
Regulation 2454/93.
-/

namespace EuLaw.Customs.CannedTunaQuota2003

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The quota and its shares (Arts. 1 to 3) -/

/-- The tariff rate, 12 % in basis points (Art. 1). -/
def tariffRateBp : Nat := 1200

/-- Twelve per cent. -/
theorem rate_twelve : tariffRateBp = 12 * 100 := rfl

/-- The three CN codes covered (Art. 1). -/
def cnCodes : List String := ["1604 14 11", "1604 14 18", "1604 20 70"]

/-- Three codes. -/
theorem cn_count : cnCodes.length = 3 := rfl

/-- They are distinct. -/
theorem cn_distinct : cnCodes.eraseDups.length = 3 := by decide

/-- The volume of the first quota year, 25 000 t (Art. 2). -/
def firstYearT : Nat := 25000

/-- Of the second, 25 750 t. -/
def secondYearT : Nat := 25750

/-- The second year is larger by 750 t. -/
theorem second_year_increase : secondYearT - firstYearT = 750 := by decide

/-- The origin of a quota share (Art. 3). -/
inductive Origin where
  | thailand
  | philippines
  | indonesia
  | other
  deriving DecidableEq, Repr

/-- The share of each origin, in basis points (Art. 3).
    -/
def shareBp : Origin → Nat
  | .thailand => 5200
  | .philippines => 3600
  | .indonesia => 1100
  | .other => 100

/-- The four shares make the whole.
    -/
theorem shares_sum :
    shareBp .thailand + shareBp .philippines + shareBp .indonesia + shareBp .other = 10000 :=
  rfl

/-- Thailand has the largest share.
    -/
theorem thailand_largest :
    shareBp .other < shareBp .thailand ∧ shareBp .indonesia < shareBp .thailand ∧
    shareBp .philippines < shareBp .thailand := by decide

/-- Every share is positive.
    -/
theorem all_positive (o : Origin) : 0 < shareBp o := by
  cases o <;> decide

/-- The order numbers of the four shares (Art. 3). -/
def orderNumbers : List String := ["09.2005", "09.2006", "09.2007", "09.2008"]

/-- Four of them. -/
theorem order_count : orderNumbers.length = 4 := rfl

/-- They are distinct. -/
theorem order_distinct : orderNumbers.eraseDups.length = 4 := by decide

/-! ## Certificate of origin (Art. 4) -/

/-- A certificate is required for the shares of the three named countries, not for the other
    third countries (Art. 4(2)).
    -/
def certificateRequired : Origin → Bool
  | .thailand => true
  | .philippines => true
  | .indonesia => true
  | .other => false

/-- Thailand needs one.
    -/
theorem thailand_certificate : certificateRequired .thailand = true := rfl

/-- The other third countries do not.
    -/
theorem other_no_certificate : certificateRequired .other = false := rfl

/-! ## Revision and extension (Art. 6) -/

/-- The revision is possible during the second year of the quota, 1 July 2004 to
    30 June 2005.
    -/
def secondYearStart : Date := ⟨2004, 7, 1⟩

/-- Its end,
    -/
def secondYearEnd : Date := ⟨2005, 6, 30⟩

/-- The revision must be adopted three months before 30 June 2005, i.e. by 30 March 2005.
    -/
def revisionDeadline : Date := ⟨2005, 3, 30⟩

/-- Three months after the deadline is 30 June 2005. -/
theorem revision_three_months : revisionDeadline.addMonths 3 = ⟨2005, 6, 30⟩ := by decide

/-- The deadline is before the end of the second year. -/
theorem deadline_before_year_end : revisionDeadline.toDays < secondYearEnd.toDays := by decide

/-- Failing a revision, the quota is extended for a further year at the second year's volume.
    -/
def extensionVolumeT : Nat := secondYearT

/-- Which is 25 750 t. -/
theorem extension_volume : extensionVolumeT = 25750 := rfl

/-- One year after the second year end is 30 June 2006. -/
theorem extended_end : secondYearEnd.addMonths 12 = ⟨2006, 6, 30⟩ := by decide

/-! ## Committee and entry into force (Arts. 8 and 9) -/

/-- Art. 7: the implementation measures follow the Art. 8(2) procedure. -/
def implementingProcedure : String := "Article 8(2)"

/-- As stated. -/
theorem procedure_eq : implementingProcedure = "Article 8(2)" := rfl

/-- The committee period, three months (Art. 8(2)). -/
def committeeMonths : Nat := 3

/-- Three.
    -/
theorem committee_three : committeeMonths = 3 := rfl

/-- Published on 7 June 2003 (OJ L 141). -/
def publishedOn : Date := ⟨2003, 6, 7⟩

/-- Art. 9: entry on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d none

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 27 June 2003. -/
theorem inForceOn_eq : inForceOn = ⟨2003, 6, 27⟩ := by decide

/-- The quota opens on 1 July 2003.
    -/
def quotaStart : Date := ⟨2003, 7, 1⟩

/-- After the entry into force, four days later.
    -/
theorem quota_after_entry : inForceOn.toDays < quotaStart.toDays := by decide

/-- The four days.
    -/
theorem four_days : quotaStart.toDays - inForceOn.toDays = 4 := by decide

/-- The quota runs to 30 June 2004 in its first year, twelve months less a day.
    -/
theorem first_year : quotaStart.addMonths 12 = ⟨2004, 7, 1⟩ := by decide

end EuLaw.Customs.CannedTunaQuota2003
