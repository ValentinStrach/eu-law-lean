import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 708/2007: alien and locally absent species in aquaculture

Source: Council Regulation (EC) No 708/2007 of 11 June 2007 concerning use of alien and
locally absent species in aquaculture, OJ L 168, 28.6.2007, p. 1, consolidated text
02007R0708-20220402 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02007R0708-20220402>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the consolidated text used (2 April 2022).

## Provisions modelled (Art. 1 to Art. 25, partly)

* Art. 1 and Art. 2: the framework's objective (assess and minimise impacts) and the
  scope, introduction of alien species and translocation of locally absent ones.
* Art. 3 and Art. 4: the definitions by reference and the biodiversity measures.
* Art. 5: the competent authority designated by Member States.
* Art. 6 and Art. 7: the permit application and the advisory committee opinion on
  routine or non-routine movement.
* Art. 8 and Art. 9: the movement kinds modelled, the routine case permitting without a
  risk assessment and the non-routine case requiring an environmental risk assessment.
* Art. 10: the decision period, at most six months, computed on a sample.
* Art. 11, Art. 12, Art. 13, Art. 14, Art. 15, Art. 16 and Art. 17: neighbouring Member
  States, withdrawal, other provisions, release, pilot release and contingency plans,
  recorded.
* Art. 18: monitoring after release for two years or a full generation cycle, whichever is
  longer, modelled as a maximum, proved at least two years and at least the cycle.
* Art. 19, Art. 20, Art. 21, Art. 22 and Art. 23: translocation provisions, quarantine,
  monitoring and the register, recorded.
* Art. 24, Art. 24a, Art. 24b and Art. 24c: the delegated-act machinery, recorded as data.
* Art. 25: entry into force twenty days after the 28 June 2007 publication, computed to
  18 July 2007, and the application six months after the implementing rules' entry, but
  not later than 1 January 2009, modelled as a minimum proved to be no later than that
  date.

## Assumptions and readings

* The Annexes (application dossier, risk assessment outline) are not modelled.
-/

namespace EuLaw.Fisheries.AlienSpeciesAquaculture2007

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 8 and Art. 9: the movement kinds -/

inductive MovementKind where
  | routine
  | nonRoutine
  deriving DecidableEq, Repr

/-- Art. 9: an environmental risk assessment is required for non-routine movements only.
-/
def riskAssessmentRequired : MovementKind → Bool
  | .routine => false
  | .nonRoutine => true

theorem routine_no_assessment : riskAssessmentRequired .routine = false := rfl
theorem non_routine_assessment : riskAssessmentRequired .nonRoutine = true := rfl

/-- Art. 8: a routine movement may be permitted by the competent authority. -/
def mayGrantPermit (kind : MovementKind) (assessmentDone : Bool) : Bool :=
  !riskAssessmentRequired kind || assessmentDone

theorem routine_permit : mayGrantPermit .routine false = true := by decide
theorem non_routine_needs_assessment : mayGrantPermit .nonRoutine false = false := by decide
theorem non_routine_with_assessment : mayGrantPermit .nonRoutine true = true := by decide

/-! ## Art. 10: the decision period -/

/-- Art. 10: the applicant is informed within six months at the latest. -/
def maxDecisionMonths : Nat := 6

theorem decision_sample :
    (⟨2008, 1, 1⟩ : Date).addMonths maxDecisionMonths = ⟨2008, 7, 1⟩ := by decide

/-! ## Art. 18: monitoring -/

/-- The monitoring period after release into open facilities: two years or a full
generation cycle, whichever is longer.
-/
def monitoringYears (generationCycleYears : Nat) : Nat := max 2 generationCycleYears

theorem short_cycle_two_years : monitoringYears 1 = 2 := by decide
theorem long_cycle_follows : monitoringYears 3 = 3 := by decide
theorem exact_cycle_two : monitoringYears 2 = 2 := by decide

theorem monitoring_at_least_two (g : Nat) : 2 ≤ monitoringYears g := by
  unfold monitoringYears
  exact Nat.le_max_left 2 g

theorem monitoring_at_least_cycle (g : Nat) : g ≤ monitoringYears g := by
  unfold monitoringYears
  exact Nat.le_max_right 2 g

/-! ## Art. 24a to Art. 24c: the delegated-act machinery -/

def delegationArticles : List String := ["Art. 24a", "Art. 24b", "Art. 24c"]

theorem delegation_length : delegationArticles.length = 3 := rfl
theorem delegation_distinct : delegationArticles.eraseDups.length = 3 := by decide

/-! ## Art. 25: entry into force and application -/

/-- OJ L 168 of 28 June 2007. -/
def publication : Date := ⟨2007, 6, 28⟩

/-- Art. 25: entry into force twenty days following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem entryIntoForce_eq : entryOn publication = ⟨2007, 7, 18⟩ := by decide

/-- Art. 25: application six months after the implementing rules, but not later than
1 January 2009.
-/
def applicationDate (implementingEntry : Date) : Date :=
  if (implementingEntry.addMonths 6).toDays ≤ (⟨2009, 1, 1⟩ : Date).toDays then
    implementingEntry.addMonths 6
  else ⟨2009, 1, 1⟩

theorem application_no_later (d : Date) : applicationDate d ≤ ⟨2009, 1, 1⟩ := by
  unfold applicationDate
  split
  · rename_i h
    exact h
  · exact Nat.le_refl _

theorem application_six_months_if_early (d : Date) (h : d.addMonths 6 ≤ ⟨2009, 1, 1⟩) :
    applicationDate d = d.addMonths 6 := by
  unfold applicationDate
  split
  · rfl
  · rename_i h'
    have h2 : (d.addMonths 6).toDays ≤ (⟨2009, 1, 1⟩ : Date).toDays := h
    omega

/-- With implementing rules entering into force on 1 January 2008, application starts on
1 July 2008, after the entry into force. -/
theorem entry_first_sample :
    entryOn publication < applicationDate ⟨2008, 1, 1⟩ := by decide

/-- And with very late implementing rules, the 1 January 2009 backstop applies, still
after the entry into force. -/
theorem backstop_sample :
    applicationDate ⟨2008, 12, 1⟩ = ⟨2009, 1, 1⟩ := by decide

end EuLaw.Fisheries.AlienSpeciesAquaculture2007
