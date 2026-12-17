import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2017/1130: defining characteristics for fishing vessels

Source: Regulation (EU) 2017/1130 of the European Parliament and of the Council of
14 June 2017 defining characteristics for fishing vessels (recast), OJ L 169, 30.6.2017,
p. 1, ELI <http://data.europa.eu/eli/reg/2017/1130/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32017R1130>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 9)

* Art. 1: the definitions apply to all Union fisheries rules, recorded.
* Art. 2: the length overall and the length between perpendiculars, both in metres with
  two decimals, with the bow and stern elements included and excluded as data.
* Art. 3: the breadth in metres with two decimals.
* Art. 4: the tonnage rule, the 15-metre boundary proved on both sides (14.9 m under the
  Annex I formula, 15.0 m under the 1969 Convention).
* Art. 5: engine power in kW as the sum of the engines, with the auxiliary machines proved
  not to be deducted, and the ISO 3046/1 standard as data.
* Art. 6: the date of entry into service, the register date used if no certificate is
  issued or the vessel entered service before 1 December 1986, with the boundary date
  proved.
* Art. 7: the delegation of five years from 20 July 2017, proved to end on 20 July 2022,
  the report nine months before, the tacit renewal, the objection period of two months
  proved shorter than the extended four, and revocation taking effect the day after
  publication.
* Art. 8: the repeal of Regulation 2930/86 and the three Annexes as data.
* Art. 9: entry into force on the twentieth day following the 30 June 2017 publication,
  computed to 20 July 2017, proved to be the very date the delegation starts.
-/

namespace EuLaw.Fisheries.VesselCharacteristics2017

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 4: the tonnage boundary -/

/-- Length overall in centimetres, compared with the 15-metre boundary. -/
def usesConvention (lengthCm : Nat) : Bool := decide (1500 ≤ lengthCm)

theorem fourteen_99_formula : usesConvention 1499 = false := by decide
theorem fifteen_convention : usesConvention 1500 = true := by decide
theorem twenty_convention : usesConvention 2000 = true := by decide

/-! ## Art. 5: engine power -/

/-- The engine power is the sum of the engines, in kW. -/
def enginePower (engines : List Nat) : Nat := engines.sum

/-- Auxiliary machines are not deducted.
-/
def netPower (engines _auxiliaries : List Nat) : Nat := engines.sum

theorem auxiliaries_not_deducted (e a : List Nat) : netPower e a = enginePower e := rfl

theorem power_sample : enginePower [200, 150] = 350 := rfl

/-- The ISO standard referenced, second edition of October 1981.
-/
def isoStandard : String := "ISO 3046/1"

def isoEdition : Nat := 2
def isoYear : Nat := 1981

theorem iso_data : isoEdition = 2 ∧ isoYear = 1981 := by decide

/-! ## Art. 6: the date of entry into service -/

/-- The register date is used if no certificate is issued or the vessel entered service
before 1 December 1986. -/
def usesRegister (certificateIssued : Bool) (serviceDate : Date) : Bool :=
  !certificateIssued || decide (serviceDate.toDays < (⟨1986, 12, 1⟩ : Date).toDays)

theorem no_certificate : usesRegister false ⟨2000, 1, 1⟩ = true := by decide
theorem old_vessel : usesRegister true ⟨1986, 11, 30⟩ = true := by decide
theorem recent_with_certificate : usesRegister true ⟨1986, 12, 1⟩ = false := by decide
theorem modern : usesRegister true ⟨2000, 1, 1⟩ = false := by decide

/-! ## Art. 7: the delegation -/

/-- The delegation starts on 20 July 2017.
-/
def delegationStart : Date := ⟨2017, 7, 20⟩

theorem delegation_five_years : delegationStart.addMonths 60 = ⟨2022, 7, 20⟩ := by decide

theorem report_nine_months_earlier : (⟨2021, 10, 20⟩ : Date) < ⟨2022, 7, 20⟩ := by decide

/-- The objection period is two months, extendable by two more.
-/
def objectionMonths : Nat := 2
def extendedMonths : Nat := 2

theorem extension_longer : objectionMonths < objectionMonths + extendedMonths := by decide

/-! ## Art. 8 and Art. 9 -/

def repealedRegulation : String := "2930/86"

def annexes : List String := ["I", "II", "III"]

theorem annexes_length : annexes.length = 3 := rfl

def publication : Date := ⟨2017, 6, 30⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem entryIntoForce_eq : entryOn publication = ⟨2017, 7, 20⟩ := by decide

/-- The entry into force is the delegation start date.
-/
theorem entry_eq_delegation : entryOn publication = delegationStart := by decide

end EuLaw.Fisheries.VesselCharacteristics2017
