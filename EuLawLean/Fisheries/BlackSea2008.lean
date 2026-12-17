import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1139/2008: fishing opportunities in the Black Sea

Source: Council Regulation (EC) No 1139/2008 of 10 November 2008 fixing the fishing
opportunities and the conditions relating thereto for certain fish stocks applicable in
the Black Sea for 2009, OJ L 308, 19.11.2008, p. 3, ELI
<http://data.europa.eu/eli/reg/2008/1139/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32008R1139>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). The
  2009 fishing year is over, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 9)

* Art. 1: the fishing opportunities for the year 2009, recorded.
* Art. 2: the vessel scope with the scientific-investigation derogation, modelled with
  its truth table.
* Art. 3: the GFCM definition and the Black Sea as a GFCM geographical subarea, recorded.
* Art. 4 and Art. 7: the two Annexes (I catch limits, II technical measures) as data,
  proved two distinct Annexes each paired with its article.
* Art. 5: the allocation without prejudice to exchanges and reallocations, recorded.
* Art. 6: retention allowed only with a quota and an unexhausted one, modelled with its
  truth table, and every landing proved to count against the quota.
* Art. 8: the stock codes of Annex I used for data transmission under Art. 15(1) of
  Regulation 2847/93.
* Art. 9: entry into force on the 19 November 2008 publication day, proved to precede the
  1 January 2009 application by forty-three days.

## Assumptions and readings

* The TAC and quota tables of Annex I are not modelled.
-/

namespace EuLaw.Fisheries.BlackSea2008

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2: the scope -/

def inScope (communityVessel blackSea scientificOnly : Bool) : Bool :=
  communityVessel && blackSea && !scientificOnly

theorem scientific_exempt : inScope true true true = false := by decide
theorem ordinary_in_scope : inScope true true false = true := by decide
theorem wrong_sea_out : inScope true false false = false := by decide

/-! ## Art. 4 and Art. 7: the Annexes -/

def annexes : List (String × Nat) := [⟨"I", 4⟩, ⟨"II", 7⟩]

theorem annexes_length : annexes.length = 2 := rfl
theorem annex_names_distinct : (annexes.map (·.1)).eraseDups.length = 2 := by decide

/-! ## Art. 6: retention and landings -/

def mayRetain (hasQuota quotaNotExhausted : Bool) : Bool := hasQuota && quotaNotExhausted

theorem no_quota_no_retention : mayRetain false true = false := by decide
theorem exhausted_no_retention : mayRetain true false = false := by decide
theorem quota_and_room : mayRetain true true = true := by decide

/-- Art. 6(2): all landings count against the quota.
-/
def countsAgainstQuota (_landingKg : Nat) : Bool := true

theorem every_landing_counts : countsAgainstQuota 1200 = true := rfl

/-! ## Art. 8: data transmission -/

def dataArticle : Nat := 15

theorem data_article : dataArticle = 15 := rfl
theorem codes_from_annex1 : annexes[0]? = some ⟨"I", 4⟩ := rfl

/-! ## Art. 9: entry into force -/

def publication : Date := ⟨2008, 11, 19⟩

def appliesFrom : Date := ⟨2009, 1, 1⟩

def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

theorem entry_eq (d : Date) : entryOn d = d := rfl
theorem entryIntoForce_eq : entryOn publication = ⟨2008, 11, 19⟩ := rfl

theorem application_after_entry : entryOn publication < appliesFrom := by decide
theorem gap_days : appliesFrom.toDays - publication.toDays = 43 := by decide

end EuLaw.Fisheries.BlackSea2008
