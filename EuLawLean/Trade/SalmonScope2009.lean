import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 319/2009: scope of the salmon anti-dumping duties

Source: Council Regulation (EC) No 319/2009 of 16 April 2009 clarifying the scope of the
definitive anti-dumping duties imposed by Regulation (EC) No 85/2006 on imports of farmed salmon
originating in Norway, OJ L 101, 21.4.2009, p. 1,
<https://eur-lex.europa.eu/eli/reg/2009/319/oj>, text of CELEX 32009R0319 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32009R0319>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: Art. 1(1) of Regulation 85/2006 is replaced; farmed salmon of six CN codes is covered,
  and salmon backbones (an edible by-product) of four CN codes are not covered provided that the
  attached flesh is not more than 40 % of the backbone weight.
* Art. 2: duties paid on goods not covered are repaid or remitted; the three-year time limit of
  Art. 236(2) of Regulation 2913/92 is extended by two years in duly justified cases.
* Art. 3: entry into force on the day following publication, and retroactive application from
  21 January 2006.

Assumptions and readings:
- The 40 % condition is read inclusively: at 40 % the backbone is not covered, above it is.
- The percentages are natural numbers.
-/

namespace EuLaw.Trade.SalmonScope2009

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the CN codes and the 40 % threshold -/

/-- Art. 1: the CN codes of farmed salmon. -/
def farmedSalmonCodes : List String :=
  ["ex 0302 12 00", "ex 0303 11 00", "ex 0303 19 00", "ex 0303 22 00", "ex 0304 10 13",
   "ex 0304 20 13"]

/-- Art. 1: the CN codes of salmon backbones. -/
def backboneCodes : List String :=
  ["ex 0302 12 00", "ex 0303 11 00", "ex 0303 19 00", "ex 0303 22 00"]

theorem farmed_count : farmedSalmonCodes.length = 6 := rfl

theorem backbone_count : backboneCodes.length = 4 := rfl

/-- The backbone codes are among the farmed salmon ones. -/
theorem backbone_subset :
    backboneCodes.all (fun c => farmedSalmonCodes.contains c) = true := by
  decide

/-- The backbone codes are fewer than the salmon ones. -/
theorem backbone_fewer : backboneCodes.length < farmedSalmonCodes.length := by decide

/-- Art. 1: the maximum flesh share for a backbone to fall outside the duty, in percent. -/
def fleshThresholdPercent : Nat := 40

/-- Art. 1: a backbone is not covered when the flesh share is at most 40 %. -/
def notCovered (fleshPercent : Nat) : Bool :=
  decide (fleshPercent ≤ fleshThresholdPercent)

theorem at_threshold_not_covered : notCovered 40 = true := by decide

theorem above_threshold_covered : notCovered 41 = false := by decide

theorem no_flesh_not_covered : notCovered 0 = true := by decide

/-! ## Art. 2: the time limit for repayment -/

/-- Art. 2: the customs time limit, in years.
-/
def baseTimeLimitYears : Nat := 3

/-- Art. 2: the extension, in years.
-/
def extensionYears : Nat := 2

/-- Art. 2: the extended time limit.
-/
def extendedTimeLimitYears : Nat := baseTimeLimitYears + extensionYears

theorem five_years : extendedTimeLimitYears = 5 := rfl

theorem extension_shorter : extensionYears < baseTimeLimitYears := by decide

/-! ## Art. 3: entry into force and retroactivity -/

/-- Publication date, from the OJ header ("21.4.2009"). -/
def publicationDate : Date := ⟨2009, 4, 21⟩

/-- Art. 3: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Art. 3: the retroactivity date, 21 January 2006.
-/
def retroactiveFrom : Date := ⟨2006, 1, 21⟩

/-- Art. 3: application precedes publication.
-/
theorem retroactive : retroactiveFrom.toDays < publicationDate.toDays := by
  decide

/-- Art. 3: the retroactivity covers more than three years, the base customs time limit.
-/
theorem more_than_three_years : retroactiveFrom.toDays + 3 * 365 < publicationDate.toDays := by
  decide

/-- Art. 2 and Art. 3: the retroactivity reaches back beyond the base time limit, which is why
the extension matters.
-/
theorem retroactivity_exceeds_base_limit :
    3 * 365 < publicationDate.toDays - retroactiveFrom.toDays := by
  decide

end EuLaw.Trade.SalmonScope2009
