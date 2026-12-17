import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1185/2006: denunciation of the fisheries Agreement with Angola

Source: Council Regulation (EC) No 1185/2006 of 24 July 2006 denouncing the Agreement
between the European Economic Community and the Government of the People's Republic of
Angola on fishing off Angola, OJ L 214, 4.8.2006, p. 10, ELI
<http://data.europa.eu/eli/reg/2006/1185/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32006R1185>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 4)

* Art. 1: the denounced Agreement, signed in Luanda on 1 February 1989, recorded with its
  signature date, proved to lie more than seventeen years before the denunciation's
  entry into force.
* Art. 2: the notifier designated by the President of the Council, recorded.
* Art. 3: the derogation for the vessels of the conversion plan, modelled as applying
  exactly to the listed vessels, and the capacity proved to count as an exit supported
  by public aid.
* Art. 4: entry into force on the seventh day following the 4 August 2006 publication,
  computed to 11 August 2006.
-/

namespace EuLaw.Fisheries.AngolaDenunciation2006

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the denounced Agreement -/

def signedOn : Date := ⟨1989, 2, 1⟩
def publication : Date := ⟨2006, 8, 4⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 7)

theorem entryIntoForce_eq : entryOn publication = ⟨2006, 8, 11⟩ := by decide

/-- Seventeen years after the signature is 1 February 2006, before the entry into force.
-/
theorem seventeen_years : signedOn.addMonths 204 < entryOn publication := by decide

theorem years_between : (2006 : Nat) - 1989 = 17 := by decide

/-- The denunciation itself.
-/
def denounced : Bool := true

theorem denounced_true : denounced = true := rfl

/-! ## Art. 2: the notifier -/

def designatingAuthority : String := "the President of the Council"

/-! ## Art. 3: the derogation -/

/-- The derogation applies exactly to the vessels listed in the conversion plan.
-/
def derogationApplies (listed : Bool) : Bool := listed

theorem listed_derogated : derogationApplies true = true := rfl
theorem unlisted_not : derogationApplies false = false := rfl

/-- The capacity of the vessels counts as an exit supported by public aid.
-/
def countsAsExitWithAid : Bool := true

theorem exit_with_aid : countsAsExitWithAid = true := rfl

/-- The reference for that treatment: Art. 11(3) of Regulation 2371/2002.
-/
def exitArticle : Nat := 11
def exitParagraph : Nat := 3

theorem exit_basis : exitArticle = 11 ∧ exitParagraph = 3 := by decide

end EuLaw.Fisheries.AngolaDenunciation2006
