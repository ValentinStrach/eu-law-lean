import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Duty-free treatment for pharmaceutical active ingredients: Council Regulation (EC)
No 129/2007

Source: Council Regulation (EC) No 129/2007 of 12 February 2007 providing for duty-free
treatment for specified pharmaceutical active ingredients bearing an international
non-proprietary name (INN) from the World Health Organisation and specified products used
for the manufacture of finished pharmaceuticals, OJ L 52, 20.2.2007, p. 1, ELI
<http://data.europa.eu/eli/reg/2007/129/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: from 1 January 2007, duty-free treatment for the INNs listed in Annex I.
* Art. 2: the list of prefixes and suffixes describing salts, esters or hydrates of INNs
  (Annex II) also qualifies, provided they are classifiable in the same six-digit HS
  subheading as the INN.
* Art. 3: duty-free treatment for the intermediates of Annex III.
* Art. 4: the intermediates of Annex IV no longer benefit.
* Art. 5: Annexes 3, 4 and 6 of Section II of Part three of Annex I to Regulation
  2658/87 are amended accordingly.
* Art. 6: entry into force on the day following publication (the CELEX text gives no
  publication date, so only the rule is proved).

Assumptions: none. Not modelled: the thousands of INN entries of Annex I.
-/

namespace EuLaw.Customs.PharmaceuticalInns

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The annexes (Arts. 1 to 5) -/

/-- The four Annexes of the act: INNs, prefixes and suffixes, added intermediates,
    removed intermediates. -/
def actAnnexes : List String := ["I", "II", "III", "IV"]

/-- Four Annexes. -/
theorem annex_count : actAnnexes.length = 4 := rfl

/-- Art. 5: the three TARIC Annex I lists amended (3, 4 and 6). -/
def amendedTariffLists : List String := ["3", "4", "6"]

/-- Three lists. -/
theorem amended_count : amendedTariffLists.length = 3 := rfl

/-- Art. 5: the three amended lists are distinct. -/
theorem lists_distinct : amendedTariffLists.eraseDups.length = 3 := by decide

/-- Art. 5: list 6 is among them. -/
theorem six_amended : amendedTariffLists.contains "6" = true := by decide

/-! ## Salts, esters and hydrates (Art. 2) -/

/-- Art. 2: the three modification kinds. -/
def modificationKinds : List String := ["salts", "esters", "hydrates"]

/-- Art. 2: three. -/
theorem kind_count : modificationKinds.length = 3 := rfl

/-- Art. 2: a modified INN is eligible only if listed in Annex II AND classifiable in
    the same six-digit subheading. -/
def modifiedEligible (listedInAnnexII sameSixDigit : Bool) : Bool :=
  listedInAnnexII && sameSixDigit

/-- Art. 2: both conditions together. -/
theorem eligible_both : modifiedEligible true true = true := rfl

/-- Art. 2: a listed prefix in another subheading does not qualify. -/
theorem wrong_subheading : modifiedEligible true false = false := by
  cases true <;> rfl

/-- Art. 2: an unlisted prefix does not qualify either. -/
theorem unlisted : modifiedEligible false true = false := rfl

/-! ## Added and removed intermediates (Arts. 3 and 4) -/

/-- Arts. 3 and 4: the net effect of the two lists, zero when the removals reach the
    additions. -/
def netAdded (added removed : Nat) : Nat :=
  if removed ≤ added then added - removed else 0

/-- With ten added and five removed, five remain. -/
theorem net_positive : netAdded 10 5 = 5 := by decide

/-- With more removed than added, nothing remains (the list shrinks). -/
theorem net_zero : netAdded 5 10 = 0 := by decide

/-- The net effect never exceeds the added ones. -/
theorem net_bounded (a r : Nat) : netAdded a r ≤ a := by
  unfold netAdded
  split
  · omega
  · omega

/-! ## Duty-free eligibility (Art. 1) -/

/-- Art. 1: from 1 January 2007. -/
def appliesFrom : Date := ⟨2007, 1, 1⟩

/-- Art. 1: whether a date is covered. -/
def appliesOn (d : Date) : Bool := decide (appliesFrom.toDays ≤ d.toDays)

/-- Art. 1: on 1 January 2007, applies. -/
theorem on_date : appliesOn ⟨2007, 1, 1⟩ = true := by decide

/-- Art. 1: on 31 December 2006, not yet. -/
theorem not_before : appliesOn ⟨2006, 12, 31⟩ = false := by decide

/-! ## Entry into force (Art. 6) -/

/-- Art. 6: entry on the day following publication, for any date. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some .dayFollowing)

/-- Art. 6: the rule is one day after. -/
theorem entry_offset (d : Date) : (entryRule d).toDays = d.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .dayFollowing 1 rfl

end EuLaw.Customs.PharmaceuticalInns
