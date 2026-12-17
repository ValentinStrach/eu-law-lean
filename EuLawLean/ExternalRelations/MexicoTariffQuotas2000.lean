import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1362/2000: tariff provisions of the EC-Mexico Joint Council decision

Source: Council Regulation (EC) No 1362/2000 implementing for the Community the tariff
provisions of Decision No 2/2000 of the Joint Council under the Interim Agreement on trade
and trade-related matters between the European Community and Mexico (OJ L 157, 30.6.2000,
p. 1), consolidated text 02000R1362-20200813 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02000R1362-20200813>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (13 August 2020).

## Provisions modelled (Art. 1 to Art. 7, partly)

* Art. 1: the MFN definition as the lowest of two columns, modelled as a minimum and
  proved to be one of the two rates and no more than either.
* Art. 2: the tariff quotas of the Annex for products originating in Mexico; the quota
  management procedure cited only with the Annex table not modelled.
* Art. 3: the annual increase of 500 tonnes from 1 July 2001 for quota 09.1853, modelled
  as a linear volume, proved monotone and proved to grow by exactly 500 tonnes a year.
* Art. 4: amendments and technical adaptations, recorded.
* Art. 5: the Customs Code Committee, the two articles of Decision 1999/468/EC as data,
  and the three-month period computed on a sample date.
* Art: 6: surveillance and Art. 308d of Regulation 2913/92, recorded.
* Art. 7: entry into force on 1 July 2000, the day after the 30 June 2000 publication,
  proved to coincide exactly with the application date.

## Assumptions and readings

* The Annex (products, CN codes, quotas and duty levels) is not modelled: the act is
  complete with its annex flagged as partly modelled.
-/

namespace EuLaw.ExternalRelations.MexicoTariffQuotas2000

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the MFN definition -/

/-- Art. 1: the MFN rate is the lowest of columns 3 or 4. -/
def mfn (column3 column4 : Nat) : Nat := min column3 column4

/-- It is no more than either rate. -/
theorem mfn_le (a b : Nat) : mfn a b ≤ a ∧ mfn a b ≤ b := by
  unfold mfn
  exact ⟨Nat.min_le_left a b, Nat.min_le_right a b⟩

/-- And it is one of them. -/
theorem mfn_is_one (a b : Nat) : mfn a b = a ∨ mfn a b = b := by
  unfold mfn
  by_cases h : a ≤ b
  · left
    exact Nat.min_eq_left h
  · right
    exact Nat.min_eq_right (by omega)

/-- Worked case: with 12 % in column 3 and 8 % in column 4, the MFN rate is 8 %. -/
theorem mfn_sample : mfn 1200 800 = 800 := by decide

/-! ## Art. 3: the annual quota increase -/

/-- The quota volume, `n` years after 1 July 2001, in tonnes above the base. -/
def quotaIncrease (n : Nat) : Nat := 500 * n

/-- The increase is monotone. -/
theorem quota_monotone (n : Nat) : quotaIncrease n ≤ quotaIncrease (n + 1) := by
  unfold quotaIncrease
  omega

/-- The yearly step is exactly 500 tonnes.
-/
theorem quota_step (n : Nat) : quotaIncrease (n + 1) - quotaIncrease n = 500 := by
  unfold quotaIncrease
  omega

/-- After five years the volume has grown by 2 500 tonnes. -/
theorem quota_five_years : quotaIncrease 5 = 2500 := rfl

/-! ## Art. 5: the committee and the period -/

def committeeName : String := "Customs Code Committee"
def decisionArticles : List Nat := [4, 7]

theorem decision_articles_length : decisionArticles.length = 2 := rfl

/-- Art. 5: the period of Art. 4(3) of Decision 1999/468/EC is three months. -/
def committeePeriodMonths : Nat := 3

theorem committee_period_sample :
    (⟨2000, 7, 1⟩ : Date).addMonths committeePeriodMonths = ⟨2000, 10, 1⟩ := by decide

/-! ## Art. 6: surveillance -/

/-- Art. 6: the customs provision applied for surveillance. -/
def surveillanceArticle : Nat := 308

theorem surveillance_article : surveillanceArticle = 308 := rfl

/-! ## Art. 7: entry into force -/

/-- OJ L 157 of 30 June 2000. -/
def publication : Date := ⟨2000, 6, 30⟩

/-- Art. 7: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The application date of 1 July 2000. -/
def appliesFrom : Date := ⟨2000, 7, 1⟩

/-- Entry into force and application coincide exactly. -/
theorem entry_eq_application : entryOn publication = appliesFrom := by decide

/-! ## Completion: Arts. 2 and 4 -/

/-- Art. 2(1) and (4): in-quota duty, the reduction being a percentage of the duty
effectively applied outside the quota; the Annex rows are inputs. -/
def inQuotaDuty (outsideDuty reductionPercent : Nat) : Nat :=
  outsideDuty * (100 - reductionPercent) / 100

theorem full_reduction_free (d : Nat) : inQuotaDuty d 100 = 0 := by simp [inQuotaDuty]

/-- Art. 2(2): quota management under Arts. 308a to 308c of Regulation 2454/93. -/
def quotaManagementArticles : List String := ["308a", "308b", "308c"]

/-- Art. 2(3)(a): the specific export document is the EUR.1 or the invoice declaration. -/
inductive ExportDocument where
  | eur1
  | invoiceDeclaration
  | other
  deriving DecidableEq, Repr

def validExportDocument : ExportDocument → Bool
  | .other => false
  | _ => true

/-- Art. 2(5): the duty within quota 09.1857 (CN 1704 10) is 6 %. -/
def quota091857DutyPercent : Nat := 6

/-- Art. 2(6): quota years run from 1 July to 30 June, first opened on 1 July 2000
(except 09.1899). -/
def quotaYearStart (year : Nat) : Date := ⟨year, 7, 1⟩
def quotaYearEnd (year : Nat) : Date := ⟨year + 1, 6, 30⟩

theorem quota_year_2000 : quotaYearStart 2000 = ⟨2000, 7, 1⟩ ∧ quotaYearEnd 2000 = ⟨2001, 6, 30⟩ :=
  ⟨rfl, rfl⟩

/-- Art. 2(7): quota 09.1847 opened for the last time on 1 July 2007. -/
def quota091847Last : Date := ⟨2007, 7, 1⟩

def quota091847Opens (year : Nat) : Bool := 2000 ≤ year && year ≤ 2007

theorem quota091847_not_2008 : quota091847Opens 2008 = false := rfl

/-- Art. 2(8): the vehicles quota of 2500 units a year (CN 8701 20, 8702, 8704), calendar
years until December 2006, half of it from 1 July 2000. -/
def vehiclesQuotaUnits : Nat := 2500

def vehiclesQuota (year : Nat) : Nat :=
  if year = 2000 then vehiclesQuotaUnits / 2
  else if year ≤ 2006 then vehiclesQuotaUnits else 0

theorem vehicles_2000_half : vehiclesQuota 2000 = 1250 := rfl
theorem vehicles_2006 : vehiclesQuota 2006 = 2500 := rfl
theorem vehicles_2007_closed : vehiclesQuota 2007 = 0 := rfl

/-- Art. 2(8), second subparagraph: the remark in box 7 of the EUR.1 or on the invoice
declaration is required. -/
def vehiclesEligible (remarkIndicated : Bool) : Bool := remarkIndicated

/-- Art. 4: the reasons for which the Commission adapts the Annex under the management
procedure of Art. 5(2). -/
inductive AdaptationReason where
  | cnOrTaricChange
  | jointCouncilDecision
  | newAgreement
  deriving DecidableEq, Repr

def adaptationByCommission (_ : AdaptationReason) : Bool := true

end EuLaw.ExternalRelations.MexicoTariffQuotas2000
