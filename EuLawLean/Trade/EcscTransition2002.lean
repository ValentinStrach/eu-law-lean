import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 963/2002: ECSC trade-defence measures after the ECSC Treaty

Source: Council Regulation (EC) No 963/2002 of 3 June 2002 laying down transitional provisions
concerning anti-dumping and anti-subsidy measures adopted pursuant to Commission Decisions
No 2277/96/ECSC and No 1889/98/ECSC as well as pending anti-dumping and anti-subsidy
investigations, complaints and applications, OJ L 155, 13.6.2002, p. 1,
<https://eur-lex.europa.eu/eli/reg/2002/963/oj>, consolidated version 02002R0963-20020724,
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/02002R0963-20020724>) on
18 December 2026.

Checked figures and rules:
* Recitals: the ECSC Treaty expires on 23 July 2002 and its products pass to the EC Treaty on
  24 July 2002; the measures are normally imposed for a 5-year period.
* Art. 1(1): anti-dumping measures of Annex I still in force on 23 July 2002 continue under
  Regulation 384/96 with effect from 24 July 2002; Art. 1(2): the expiry calculation has regard
  to the original date of entry into force; Art. 1(3): pending investigations, complaints and
  applications also continue.
* Art. 2: the same for countervailing measures under Regulation 2026/97.
* Art. 3: entry into force on 24 July 2002.

Assumptions and readings:
* The 5-year duration is the normal period of Art. 11(2) of the basic anti-dumping Regulation
  and Art. 18(1) of the anti-subsidy Regulation.
* The Annex lists of measures are not modelled.
-/

namespace EuLaw.Trade.EcscTransition2002

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The transfer date -/

/-- The last day of the ECSC Treaty, from the recitals.
-/
def ecscExpiry : Date := ⟨2002, 7, 23⟩

/-- The first day under the EC Treaty.
-/
def ecAppliesFrom : Date := ⟨2002, 7, 24⟩

/-- The two dates are consecutive.
-/
theorem consecutive : ecscExpiry.toDays + 1 = ecAppliesFrom.toDays := by
  decide

/-! ## Art. 1 and Art. 2: the two regimes -/

/-- The two basic Regulations to which the measures pass.
-/
inductive BasicRegulation where
  | antiDumping
  | antiSubsidy
  deriving DecidableEq, Repr

/-- Art. 1 and Art. 2: the two Regulations.
-/
def continuingRegulations : List String := ["384/96", "2026/97"]

theorem regulations_count : continuingRegulations.length = 2 := rfl

theorem regulations_distinct : continuingRegulations.eraseDups.length = 2 := by decide

/-- A measure is continued when still in force on the ECSC expiry day.
-/
def inForceOnExpiry (endDate : Date) : Bool :=
  decide (ecscExpiry.toDays ≤ endDate.toDays)

theorem in_force_at_the_boundary : inForceOnExpiry ⟨2002, 7, 23⟩ = true := by decide

theorem expired_before : inForceOnExpiry ⟨2002, 7, 22⟩ = false := by decide

/-! ## Art. 1(2) and Art. 2(2): expiry from the original date -/

/-- The normal duration of the measures, in months, 5 years.
-/
def measureDurationMonths : Nat := 12 * 5

/-- Expiry counted from an original entry into force.
-/
def expiry (original : Date) : Date :=
  original.addMonths measureDurationMonths

/-- An original date of 1 January 1999 gives an expiry of 1 January 2004.
-/
theorem original_expiry :
    (expiry ⟨1999, 1, 1⟩).toDays = (⟨2004, 1, 1⟩ : Date).toDays := by
  decide

/-- Counting from the transfer date instead would give 24 July 2007, much later: the rule of
Art. 1(2) avoids that.
-/
theorem transfer_counting_later :
    (expiry ⟨1999, 1, 1⟩).toDays < (expiry ecAppliesFrom).toDays := by
  decide

/-! ## Art. 3: entry into force -/

/-- Art. 3: entry into force on 24 July 2002.
-/
def entryDate : Date := ⟨2002, 7, 24⟩

/-- Art. 3: entry into force on the first day of the EC regime.
-/
theorem entry_is_transfer_day : entryDate = ecAppliesFrom := rfl

/-- Adoption date, from the title ("3 June 2002").
-/
def adoptionDate : Date := ⟨2002, 6, 3⟩

theorem adoption_before_entry : adoptionDate.toDays < entryDate.toDays := by
  decide

end EuLaw.Trade.EcscTransition2002
