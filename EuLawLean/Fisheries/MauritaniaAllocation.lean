import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Mauritania Protocol: Regulation (EU) 2021/2061

Source: Council Regulation (EU) 2021/2061 of 11 November 2021 on the allocation of fishing
opportunities under the Protocol on the implementation of the Sustainable Fisheries
Partnership Agreement between the European Union and the Islamic Republic of Mauritania
(2021-2026), OJ L 421, 26.11.2021, p. 1, CELEX 32021R2061, ELI
<https://eur-lex.europa.eu/eli/reg/2021/2061/oj>, consolidated version
02021R2061-20231208 (amended by Regulation (EU) 2024/2054), retrieved from CELLAR on
16 December 2026.

Checked figures and rules:
* Art. 1: the opportunities of the Protocol are allocated among the Member States:
  (1) crustaceans other than spiny lobster: Spain 4 150 t, Italy 600 t, Portugal 250 t, at
  most 18 vessels at any one time;
  (2) black hake (non-freezer) trawlers and bottom longliners: Spain 6 000 t, at most four
  vessels;
  (2a) black hake (freezer) trawlers: Spain 3 500 t of black hake, 1 450 t of squid, 600 t of
  cuttlefish, at most six vessels;
  (3) demersal species other than black hake, gear other than trawls: Spain 3 000 t, at most
  six vessels;
  (4) tuna seiners (14 000 t reference tonnage): Spain 17 annual licences, France 12;
  (5) pole-and-line and surface longliners (7 000 t reference tonnage): Spain 14 licences,
  France 1;
  (6) pelagic freezer trawlers: Germany 13 038,4 t, France 2 714,6 t, Latvia 55 966,6 t,
  Lithuania 59 837,6 t, Netherlands 64 976,1 t, Poland 27 106,6 t, Ireland 8 860,1 t, with
  quarterly licences (4, 2, 20, 22, 16, 8 and 2), at most 19 vessels;
  (7) non-freezer pelagic vessels: Ireland 15 000 t, at most two vessels, transferable to
  category 6 if unused.
* Art. 2: entry into force on the day following publication (OJ of 26 November 2021, so
  27 November 2021) and application from 15 November 2021, the signature of the Protocol.

Assumptions:
- The tonnages are tenths of a tonne (13 038,4 t is 130 384), so that sums are exact.
- The category caps are natural numbers.
- Dates are calendar days.

Not modelled: the Protocol itself and the conditions of the fishing authorisations.
-/

namespace EuLaw.Fisheries.MauritaniaAllocation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the categories -/

/-- Art. 1: the eight categories numbered (1), (2), (2a), (3) to (7). -/
def categoryCount : Nat := 8

/-- Eight categories. -/
theorem category_count : categoryCount = 8 := rfl

/-- Art. 1(1): the crustacean tonnages, in tenths of a tonne. -/
def crustaceanTonnages : List Nat := [41500, 6000, 2500]

/-- Art. 1(1): they total exactly 5 000 tonnes. -/
theorem crustacean_total : crustaceanTonnages.foldl (· + ·) 0 = 50000 := rfl

/-- Art. 1(1): the vessel cap. -/
def crustaceanVesselCap : Nat := 18

/-- Art. 1(1): the cap is positive. -/
theorem crustacean_cap_positive : 0 < crustaceanVesselCap := by decide

/-- Art. 1(2a): the black hake, squid and cuttlefish tonnages, in tenths of a tonne. -/
def freezerTrawlerTonnages : List Nat := [35000, 14500, 6000]

/-- Art. 1(2a): they total 5 550 tonnes. -/
theorem freezer_trawler_total : freezerTrawlerTonnages.foldl (· + ·) 0 = 55500 := rfl

/-- Art. 1(6): the pelagic freezer trawler tonnages per Member State, in tenths of a tonne. -/
def pelagicTonnages : List Nat :=
  [130384, 27146, 559666, 598376, 649761, 271066, 88601]

/-- Art. 1(6): seven Member States. -/
theorem pelagic_count : pelagicTonnages.length = 7 := rfl

/-- Art. 1(6): they total exactly 232 500 tonnes. -/
theorem pelagic_total : pelagicTonnages.foldl (· + ·) 0 = 2325000 := rfl

/-- Art. 1(6): the Netherlands receive the largest share. -/
theorem netherlands_largest : pelagicTonnages[4]? = some 649761 := rfl

/-- Art. 1(6): the quarterly licences per Member State. -/
def quarterlyLicences : List Nat := [4, 2, 20, 22, 16, 8, 2]

/-- Art. 1(6): 74 quarterly licences in total. -/
theorem licence_total : quarterlyLicences.foldl (· + ·) 0 = 74 := rfl

/-- Art. 1(6): as many licence entries as Member States. -/
theorem licences_match_states : quarterlyLicences.length = pelagicTonnages.length := rfl

/-- Art. 1(6): the vessel cap. -/
def pelagicVesselCap : Nat := 19

/-- Art. 1(6): the cap is positive. -/
theorem pelagic_cap_positive : 0 < pelagicVesselCap := by decide

/-- Art. 1(7): Ireland's non-freezer pelagic tonnage, in tenths of a tonne. -/
def nonFreezerTonnage : Nat := 150000

/-- Art. 1(7): the non-freezer share is smaller than the whole of category 6. -/
theorem non_freezer_smaller : nonFreezerTonnage < 2325000 := by decide

/-- Art. 1(4): the reference tonnage of the tuna seiners, in tenths of a tonne. -/
def seinerReference : Nat := 140000

/-- Art. 1(5): the reference tonnage of the longliners and pole-and-line vessels. -/
def longlinerReference : Nat := 70000

/-- Art. 1: the tuna seiner reference is twice the longliner one. -/
theorem seiner_twice : seinerReference = 2 * longlinerReference := rfl

/-- Art. 1(4): the annual licences for the tuna seiners. -/
def seinerLicences : List Nat := [17, 12]

/-- Art. 1(4): 29 licences. -/
theorem seiner_licence_total : seinerLicences.foldl (· + ·) 0 = 29 := rfl

/-- Art. 1(5): the licences for the pole-and-line vessels and longliners. -/
def longlinerLicences : List Nat := [14, 1]

/-- Art. 1(5): 15 licences. -/
theorem longliner_licence_total : longlinerLicences.foldl (· + ·) 0 = 15 := rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 421, 26.11.2021, p. 1). -/
def published : Date := ⟨2021, 11, 26⟩

/-- Art. 2: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: one day after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 2: entry into force on 27 November 2021. -/
theorem inForce_day : inForce.toDays = (⟨2021, 11, 27⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 2: the date of application, 15 November 2021. -/
def appliesFrom : Date := ⟨2021, 11, 15⟩

/-- Art. 2: application precedes entry into force (retroactive). -/
theorem retroactive : appliesFrom.toDays < inForce.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Fisheries.MauritaniaAllocation
