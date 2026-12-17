import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 1520/76: imports of durum wheat from Morocco

Source: Council Regulation (EEC) No 1520/76 of 24 June 1976 on imports of durum wheat
originating in Morocco, OJ L 169, 28.6.1976, p. 42, ELI
<http://data.europa.eu/eli/reg/1976/1520/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/31976R1520>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). The
  unit of account was replaced long since, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 3)

* Art. 1: the levy for durum wheat of subheading 10.01 B from Morocco, direct transport
  required, modelled as a conjunction; the levy is the one fixed under Art. 13 of
  Regulation 2727/75 less 0.5 unit of account per tonne, modelled in tenths of a unit with
  the reduction proved never to exceed the base levy and to reduce it strictly above
  five tenths.
* Art: 2: application from the entry into force of the Interim Agreement with Morocco,
  kept as a parameter, proved to be after the Regulation's own entry into force for any
  Agreement date after 1 July 1976.
* Art. 3: entry into force on the third day following the 28 June 1976 publication,
  computed to 1 July 1976.

## Assumptions and readings

* The levy is kept in tenths of a unit of account per tonne.
-/

namespace EuLaw.Agriculture.DurumMorocco1976

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the levy -/

/-- The levy reduction, 0.5 unit of account per tonne, in tenths. -/
def reductionTenths : Nat := 5

/-- The applicable levy for a base levy in tenths. -/
def applicableLevy (baseTenths : Nat) : Nat := baseTenths - reductionTenths

/-- The reduction never exceeds the base levy. -/
theorem levy_le (b : Nat) : applicableLevy b ≤ b := Nat.sub_le b reductionTenths

/-- Above five tenths the levy is strictly reduced. -/
theorem levy_reduced {b : Nat} (h : reductionTenths < b) : applicableLevy b < b := by
  unfold applicableLevy
  exact Nat.sub_lt (Nat.lt_of_le_of_lt (Nat.zero_le _) h) (by decide)

/-- A base levy of ten units gives nine and a half.
-/
theorem sample : applicableLevy 100 = 95 := rfl

/-- The direct transport condition.
-/
def eligible (moroccanOrigin directTransport : Bool) : Bool :=
  moroccanOrigin && directTransport

theorem both_required :
    eligible true false = false ∧ eligible false true = false := by decide
theorem eligible_when_direct : eligible true true = true := rfl

/-- The tariff subheading as data. -/
def cnSubheading : String := "10.01 B"

/-- The levy basis, Art. 13 of Regulation 2727/75.
-/
def levyArticle : Nat := 13

theorem levy_basis : levyArticle = 13 := rfl

/-! ## Art. 2 and Art. 3: application and entry into force -/

def publication : Date := ⟨1976, 6, 28⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 3)

theorem entryIntoForce_eq : entryOn publication = ⟨1976, 7, 1⟩ := by decide

/-- The arrangements apply from the Interim Agreement's entry into force, a parameter.
-/
def appliesFrom (agreementEntry : Date) : Date := agreementEntry

/-- For any Agreement entry after 1 July 1976, application follows the entry into force.
-/
theorem application_after_entry (d : Date) (h : entryOn publication < d) :
    entryOn publication < appliesFrom d := h

end EuLaw.Agriculture.DurumMorocco1976
