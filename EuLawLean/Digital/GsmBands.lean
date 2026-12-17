import EuLawLean.Time.Calendar

/-!
# Directive 87/372/EEC: the 900 MHz band for GSM

Source: Council Directive 87/372/EEC of 25 June 1987 on the frequency bands to be reserved for
the coordinated introduction of public pan-European cellular digital land-based mobile
communications in the Community, consolidated version of 9 November 2009
(`01987L0372-20091109`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/01987L0372-20091109>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended in 2009 (the consolidated text used here; the 2009 amendment adds UMTS
  and coexisting systems and moves the transposition deadline to 9 May 2010).

## Provisions modelled

* Art. 1(1): the 880-915 MHz and 925-960 MHz bands (the 900 MHz band), both ends included,
  with all eight boundaries proved (879 and 916, 924 and 961 refused; 880 and 915, 925 and 960
  accepted).
* The geometry of the band: the two ranges are proved equal, 35 MHz each, the duplex gap
  between them 10 MHz, the whole band 70 MHz.
* Art. 2: GSM and UMTS systems available as of right, any other terrestrial system only if
  proved able to coexist.
* Art. 3: the transposition deadline of 9 May 2010, proved later than the consolidated version
  and exactly six months after its date.
* Art. 5: addressed to the Member States.

## Assumptions and readings

* Frequencies are whole megahertz, as the text gives them (880-915 and 925-960).
* "Can coexist" is a Boolean fact supplied by the technical implementing measures under the
  Radio Spectrum Decision, not modelled here.
* Art. 1(2) (competition distortion examination) and Art. 2's reference to ETSI standards are
  documented, not computable.
-/

namespace EuLaw.Digital.GsmBands

open EuLaw.Time

/-! ## Art. 1(1): the 900 MHz band -/

/-- Lower end of the uplink range, MHz. -/
def uplinkLow : Nat := 880

/-- Upper end of the uplink range, MHz. -/
def uplinkHigh : Nat := 915

/-- Lower end of the downlink range, MHz. -/
def downlinkLow : Nat := 925

/-- Upper end of the downlink range, MHz. -/
def downlinkHigh : Nat := 960

/-- Art. 1(1): the 900 MHz band, two ranges with both ends included. -/
def in900Band (freqMHz : Nat) : Bool :=
  decide (uplinkLow ≤ freqMHz ∧ freqMHz ≤ uplinkHigh) ||
    decide (downlinkLow ≤ freqMHz ∧ freqMHz ≤ downlinkHigh)

/-- 879 MHz is below the uplink range. -/
theorem below_uplink : in900Band 879 = false := by decide

/-- 880 MHz is in it. -/
theorem uplink_start : in900Band 880 = true := by decide

/-- 915 MHz is still in it. -/
theorem uplink_end : in900Band 915 = true := by decide

/-- 916 MHz is not. -/
theorem above_uplink : in900Band 916 = false := by decide

/-- 924 MHz is in the duplex gap. -/
theorem duplex_gap_outside : in900Band 924 = false := by decide

/-- 925 MHz starts the downlink range. -/
theorem downlink_start : in900Band 925 = true := by decide

/-- 960 MHz is still in it. -/
theorem downlink_end : in900Band 960 = true := by decide

/-- 961 MHz is not. -/
theorem above_downlink : in900Band 961 = false := by decide

/-- The uplink range is 35 MHz wide. -/
theorem uplink_width : uplinkHigh - uplinkLow = 35 := rfl

/-- The downlink range is 35 MHz wide. -/
theorem downlink_width : downlinkHigh - downlinkLow = 35 := rfl

/-- Both ranges have the same width. -/
theorem equal_widths : uplinkHigh - uplinkLow = downlinkHigh - downlinkLow := rfl

/-- The duplex gap between them is 10 MHz. -/
theorem duplex_gap_width : downlinkLow - uplinkHigh = 10 := rfl

/-- The whole band is 70 MHz wide. -/
theorem total_width : (uplinkHigh - uplinkLow) + (downlinkHigh - downlinkLow) = 70 := rfl

/-! ## Art. 2: the systems -/

/-- The systems Art. 1(1) and Art. 2 name, and any other terrestrial system. -/
inductive System where
  | gsm
  | umts
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1): GSM and UMTS are available as of right, another system only when it can coexist
    with GSM. -/
def available (s : System) (coexists : Bool) : Bool :=
  match s with
  | .gsm => true
  | .umts => true
  | .other => coexists

/-- GSM is available without any coexistence condition. -/
theorem gsm_available (c : Bool) : available .gsm c = true := by cases c <;> rfl

/-- UMTS too. -/
theorem umts_available (c : Bool) : available .umts c = true := by cases c <;> rfl

/-- Another system that cannot coexist is refused. -/
theorem other_refused : available .other false = false := rfl

/-- One that can coexist is accepted. -/
theorem other_coexisting : available .other true = true := rfl

/-! ## Art. 3: transposition -/

/-- The consolidated version used, 9 November 2009. -/
def consolidatedVersionDate : Date := ⟨2009, 11, 9⟩

/-- Art. 3(1): transposition by 9 May 2010. -/
def transpositionDeadline : Date := ⟨2010, 5, 9⟩

/-- The deadline comes after the version used. -/
theorem deadline_after_version : consolidatedVersionDate < transpositionDeadline := by decide

/-- It is exactly six months after it. -/
theorem deadline_six_months : transpositionDeadline = consolidatedVersionDate.addMonths 6 := by
  decide

/-! ## Art. 5: addressees -/

/-- Art. 5: addressed to the Member States. -/
def addressees : List String := ["Member States"]

theorem addressed_to_member_states : addressees = ["Member States"] := rfl

end EuLaw.Digital.GsmBands
