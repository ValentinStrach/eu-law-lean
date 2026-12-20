import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 579/2003: termination of the magnesium anti-dumping proceeding

Source: Council Regulation (EC) No 579/2003 of 27 March 2003 terminating the anti-dumping
proceeding concerning imports of unwrought unalloyed magnesium originating in the People's
Republic of China, OJ L 83, 1.4.2003, p. 32,
<https://eur-lex.europa.eu/eli/reg/2003/579/oj>, text of CELEX 32003R0579 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32003R0579>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the anti-dumping proceeding, including the review investigation, on CN codes
  8104 11 00 and ex 8104 19 00 from China is terminated.
* Art. 2: entry into force on the day of publication.
* Recitals: seven replies from the user industry supported repeal, the sole Community producer
  confirmed the measures were no longer appropriate, and retroactive repeal was requested and
  rejected (repeal applies from the conclusion of the review).

Assumptions and readings:
* The termination rule of Art. 9(1) of the basic Regulation is modelled as: termination possible
  when the complaint is withdrawn and it is not against the Community interest.
-/

namespace EuLaw.Trade.MagnesiumAD2003

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the products and the termination -/

/-- The two CN codes of Art. 1, one of them with "ex". -/
def coveredCnCodes : List String := ["8104 11 00", "ex 8104 19 00"]

theorem coveredCnCodes_count : coveredCnCodes.length = 2 := rfl

theorem coveredCnCodes_distinct : coveredCnCodes.eraseDups.length = 2 := by decide

/-- The termination rule: complaint withdrawn and not contrary to the Community interest. -/
def terminates (complaintWithdrawn contraryToInterest : Bool) : Bool :=
  complaintWithdrawn && !contraryToInterest

/-- The rule exactly. -/
theorem terminates_iff (w i : Bool) :
    terminates w i = true ↔ w = true ∧ i = false := by
  cases w <;> cases i <;> simp [terminates]

/-- With the withdrawal and no contrary interest, termination follows. -/
theorem terminates_here : terminates true false = true := rfl

/-- Without a withdrawal, no termination. -/
theorem no_termination_without_withdrawal : terminates false false = false := rfl

/-- The withdrawal date, from recital 4 ("18 June 2002"). -/
def withdrawalDate : Date := ⟨2002, 6, 18⟩

/-- The notice of the Commission's investigation, from recital 6 ("27 September 2002"). -/
def investigationNoticeDate : Date := ⟨2002, 9, 27⟩

theorem withdrawal_before_notice : withdrawalDate.toDays < investigationNoticeDate.toDays := by
  decide

/-! ## Art. 1: the user industry replies -/

/-- Recital 6: the number of replies from the user industry.
-/
def userIndustryReplies : Nat := 7

/-- A count of replies all supporting repeal: the opposed ones are none. -/
def opposed (replies supporting : Nat) : Nat :=
  replies - supporting

theorem all_seven_supported : opposed 7 7 = 0 := by decide

theorem not_all_supporting : opposed 7 6 = 1 := by decide

/-! ## Retroactivity -/

/-- Recital 8: a repeal is requested retroactively but the Regulation applies from the conclusion
of the review.
-/
def retroactiveRepeal (requested : Bool) : Bool :=
  requested && false

theorem retroactive_rejected : retroactiveRepeal true = false := by decide

/-- The measures remain in force while termination or modification is warranted.
-/
def measuresRemain (terminationWarranted : Bool) : Bool :=
  terminationWarranted

theorem remain_while_warranted : measuresRemain true = true := rfl

/-! ## Art. 2: entry into force -/

/-- Publication date, from the OJ header ("01/04/2003"). -/
def publicationDate : Date := ⟨2003, 4, 1⟩

/-- Art. 2: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .dayOfPublication)

theorem entry_is_publication : entryDate = publicationDate := rfl

/-- Adoption date, from the title ("27 March 2003"). -/
def adoptionDate : Date := ⟨2003, 3, 27⟩

theorem adoption_before_entry : adoptionDate.toDays < entryDate.toDays := by
  decide

end EuLaw.Trade.MagnesiumAD2003
