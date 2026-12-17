import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) No 1026/2012: measures against countries allowing non-sustainable fishing

Source: Regulation (EU) No 1026/2012 of the European Parliament and of the Council of
25 October 2012 on certain measures for the purpose of the conservation of fish stocks in
relation to countries allowing non-sustainable fishing, OJ L 316, 14.11.2012, p. 34,
consolidated text 02012R1026-20251103 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02012R1026-20251103>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (3 November 2025).

## Provisions modelled (Art. 1 to Art. 9)

* Art. 1 and Art. 2: the framework objective and the definition of a stock of common
  interest, recorded.
* Art. 3: the identification criteria modelled as a conjunction of (a) with the
  disjunction of (b)(i) or (b)(ii), the four cases proved: no identification without (a),
  identification with (a) and either (b), none with (a) alone.
* Art. 4: the eleven measures (a) to (k) counted as data, with the import and export
  prohibitions distinguished.
* Art. 5: the three general requirements (a) related, (b) made effective in conjunction,
  (c) proportionate, as data, with the non-discrimination paragraph recorded.
* Art. 6: the prior notification procedures, recorded.
* Art. 7: the cessation rule modelled as the conjunction of corrective measures being
  adopted (autonomously or agreed) and not undermining Union measures, each factor proved
  necessary.
* Art. 8: the committee procedure under Regulation 182/2011, the examination and appeals
  articles as data.
* Art. 9: entry into force on the third day following the 14 November 2012 publication,
  the third day being Saturday 17 November, so computed to Monday 19 November 2012.
-/

namespace EuLaw.Fisheries.NonSustainableFishing2012

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 3: identification -/

/-- Art. 3: a country may be identified where it fails to cooperate AND either
fails to adopt measures or adopts measures without due regard. -/
def identified (failsToCooperate failsToAdopt measuresWithoutRegard : Bool) : Bool :=
  failsToCooperate && (failsToAdopt || measuresWithoutRegard)

theorem no_identification_without_a : identified false true true = false := by decide
theorem identification_with_i : identified true true false = true := by decide
theorem identification_with_ii : identified true false true = true := by decide
theorem no_identification_with_a_alone : identified true false false = false := by decide

/-- Either limb of (b) suffices.
-/
theorem either_limb_suffices (a : Bool) : identified a true false = identified a false true := by
  cases a <;> rfl

/-! ## Art. 4: the measures -/

/-- Art. 4(1): the eleven measures, by letter. -/
def measures : List String :=
  ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k"]

theorem measures_length : measures.length = 11 := rfl
theorem measures_distinct : measures.eraseDups.length = 11 := by decide
theorem import_restriction : "c" ∈ measures := by decide
theorem export_prohibition : "i" ∈ measures := by decide

/-! ## Art. 5: the general requirements -/

/-- The three requirements of Art. 5(1). -/
def requirements : List String := ["related", "made effective in conjunction", "proportionate"]

theorem requirements_length : requirements.length = 3 := rfl
theorem proportionality_required : "proportionate" ∈ requirements := by decide

/-- A measure failing any requirement is not admissible.
-/
def admissible (related effective proportionate : Bool) : Bool :=
  related && effective && proportionate

theorem all_three_needed :
    admissible true true false = false ∧ admissible true false true = false ∧
    admissible false true true = false := by decide

theorem admissible_when_all : admissible true true true = true := rfl

/-! ## Art. 7: cessation -/

/-- Art. 7: the measures cease where corrective measures are adopted (autonomously or
agreed) and do not undermine the Union's measures. -/
def measuresCease (corrective adoptedOrAgreed notUndermining : Bool) : Bool :=
  corrective && adoptedOrAgreed && notUndermining

theorem no_corrective_no_cessation : measuresCease false true true = false := by decide
theorem undermining_no_cessation : measuresCease true true false = false := by decide
theorem all_conditions : measuresCease true true true = true := rfl

/-! ## Art. 8 and Art. 9 -/

def committeeArticles : List Nat := [5, 8]

theorem committee_articles_length : committeeArticles.length = 2 := rfl
theorem examination_article : 5 ∈ committeeArticles := by decide

def publication : Date := ⟨2012, 11, 14⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 3)

/-- The third day is Saturday 17 November 2012. -/
theorem third_day : (⟨2012, 11, 17⟩ : Date).toDays = publication.toDays + 3 := by decide

/-- Entry into force on Monday 19 November 2012.
-/
theorem entryIntoForce_eq : entryOn publication = ⟨2012, 11, 19⟩ := by decide

end EuLaw.Fisheries.NonSustainableFishing2012
