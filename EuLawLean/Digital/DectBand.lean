import EuLawLean.Time.Calendar

/-!
# Directive 91/287/EEC: the DECT band

Source: Council Directive 91/287/EEC of 3 June 1991 on the frequency band to be designated for
the coordinated introduction of digital European cordless telecommunications (DECT) into the
Community, OJ L 144, 8.6.1991, p. 45, ELI <http://data.europa.eu/eli/dir/1991/287/oj>, text
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31991L0287>) on
17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 3(1): transposition by 31 December 1991; Art. 2: the band designated by 1 January 1992.

## Provisions modelled

* Art. 1: a DECT system is the ETS-conforming technology AND the public or private systems
  directly using it, each condition proved necessary.
* Art. 2: the 1880-1900 MHz band, every boundary proved (1879 and 1901 refused, 1880 and 1900
  accepted) and its 20 MHz width proved.
* Art. 2: DECT has priority over other services in the band, both cases proved.
* Art. 2 and Art. 3(1): the transposition deadline of 31 December 1991 proved to precede the
  1 January 1992 designation date.
* Art. 4: the Commission report by the end of 1995, proved after the designation date.
* Art. 5: addressed to the Member States.

## Assumptions and readings

* Frequencies are whole megahertz.
* The ETS technical standard and the CEPT Recommendation are external references, modelled by
  the conformity Boolean.
-/

namespace EuLaw.Digital.DectBand

open EuLaw.Time

/-! ## Art. 1: what a DECT system is -/

/-- A telecommunications system, as Art. 1 sees it. -/
structure System where
  /-- It conforms to the European Telecommunications Standard. -/
  conformsToEts : Bool
  /-- It directly uses that technology. -/
  usesTechnologyDirectly : Bool
  deriving DecidableEq, Repr

/-- Art. 1: both conditions are needed, for public and private systems alike. -/
def isDect (s : System) : Bool :=
  s.conformsToEts && s.usesTechnologyDirectly

/-- Without conformity, no DECT. -/
theorem needs_conformity : isDect ⟨false, true⟩ = false := rfl

/-- Without direct use of the technology, no DECT. -/
theorem needs_direct_use : isDect ⟨true, false⟩ = false := rfl

/-- With both, it is DECT. -/
theorem both_is_dect : isDect ⟨true, true⟩ = true := rfl

/-! ## Art. 2: the band -/

/-- Lower end of the band, MHz. -/
def bandLow : Nat := 1880

/-- Upper end of the band, MHz. -/
def bandHigh : Nat := 1900

/-- Art. 2: the 1880-1900 MHz band, both ends included. -/
def inBand (freqMHz : Nat) : Bool :=
  decide (bandLow ≤ freqMHz ∧ freqMHz ≤ bandHigh)

/-- 1879 MHz is below. -/
theorem below_band : inBand 1879 = false := by decide

/-- 1880 MHz is in. -/
theorem band_start : inBand 1880 = true := by decide

/-- 1900 MHz is in. -/
theorem band_end : inBand 1900 = true := by decide

/-- 1901 MHz is above. -/
theorem above_band : inBand 1901 = false := by decide

/-- The band is 20 MHz wide. -/
theorem band_width : bandHigh - bandLow = 20 := rfl

/-! ## Art. 2: priority -/

/-- The services sharing the band. -/
inductive Service where
  | dect
  | otherService
  deriving DecidableEq, Repr

/-- Art. 2: DECT has priority in the band. -/
def hasPriority : Service → Bool
  | .dect => true
  | .otherService => false

theorem dect_priority : hasPriority .dect = true := rfl

theorem other_no_priority : hasPriority .otherService = false := rfl

/-! ## Arts. 2 and 3: the two dates -/

/-- Art. 2: the band is designated by 1 January 1992. -/
def designationDate : Date := ⟨1992, 1, 1⟩

/-- Art. 3(1): transposition by 31 December 1991. -/
def transpositionDeadline : Date := ⟨1991, 12, 31⟩

/-- Transposition is due one day before the designation. -/
theorem transposition_before_designation : transpositionDeadline < designationDate := by decide

/-! ## Art. 4: the report -/

/-- Art. 4: the Commission reports not later than the end of 1995. -/
def reportDate : Date := ⟨1995, 12, 31⟩

/-- The report comes after the designation. -/
theorem report_after_designation : designationDate < reportDate := by decide

/-! ## Art. 5: addressees -/

/-- Art. 5: addressed to the Member States. -/
def addressees : List String := ["Member States"]

theorem addressed_to_member_states : addressees = ["Member States"] := rfl

end EuLaw.Digital.DectBand
