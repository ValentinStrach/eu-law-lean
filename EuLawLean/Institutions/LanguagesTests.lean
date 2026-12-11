import EuLawLean.Institutions.Languages

/-!
# Languages of the Union: tests

Concrete checks of Regulation No 1: the number of official languages at each enlargement, the
Irish derogation and its phase-out (Regulation 920/2005, 1257/2010, 2015/2264), the reply rule of
Art. 2 and the recipient rules of Arts. 3 and 8.
-/

namespace EuLaw.Institutions.Languages.Tests

open EuLaw.Time EuLaw.Institutions.Languages

/-! ## Art. 1 across the enlargements -/

#guard languageCount ⟨1958, 1, 1⟩ == 4
#guard languageCount ⟨1972, 12, 31⟩ == 4
#guard languageCount ⟨1973, 1, 1⟩ == 6
#guard languageCount ⟨1981, 1, 1⟩ == 7
#guard languageCount ⟨1986, 1, 1⟩ == 9
#guard languageCount ⟨1995, 1, 1⟩ == 11
#guard languageCount ⟨2004, 4, 30⟩ == 11
#guard languageCount ⟨2004, 5, 1⟩ == 20
#guard languageCount ⟨2007, 1, 1⟩ == 23
#guard languageCount ⟨2013, 6, 30⟩ == 23
#guard languageCount ⟨2013, 7, 1⟩ == 24
#guard languageCount ⟨2026, 12, 11⟩ == 24

/-- Irish is official from 1 January 2007, Croatian from 1 July 2013. -/
example : ¬ officialOn .ga ⟨2006, 12, 31⟩ := by decide
example : officialOn .ga ⟨2007, 1, 1⟩ := by decide
example : ¬ officialOn .hr ⟨2013, 6, 30⟩ := by decide
example : officialOn .hr ⟨2013, 7, 1⟩ := by decide

/-! ## Art. 2: replies -/

example : replyLang .mt = .mt := rfl
example : senderMayDraft ⟨2026, 12, 11⟩ .ga := by decide
example : ¬ senderMayDraft ⟨2012, 1, 1⟩ .hr := by decide

/-! ## Arts. 4 and 5: the Irish derogation -/

-- A Council Regulation on 15 June 2019 needs 23 languages: Irish is not required.
#guard (requiredLanguages .councilRegulation ⟨2019, 6, 15⟩).length == 23
-- A joint Regulation on the same day needs all 24.
#guard (requiredLanguages .jointRegulation ⟨2019, 6, 15⟩).length == 24
-- A joint Directive on 15 June 2016: derogation still applies (Annex date is 1 January 2017).
#guard (requiredLanguages .jointDirective ⟨2016, 6, 15⟩).length == 23
#guard (requiredLanguages .jointDirective ⟨2017, 1, 1⟩).length == 24
#guard (requiredLanguages .councilRegulation ⟨2019, 12, 31⟩).length == 23
#guard (requiredLanguages .councilRegulation ⟨2020, 1, 1⟩).length == 24
#guard (requiredLanguages .commissionRegulation ⟨2020, 6, 1⟩).length == 23
#guard (requiredLanguages .commissionRegulation ⟨2021, 1, 1⟩).length == 24
-- Other acts (for example judgments) stay under the derogation until 31 December 2021.
#guard (requiredLanguages .otherAct ⟨2021, 12, 31⟩).length == 23
#guard (requiredLanguages .otherAct ⟨2022, 1, 1⟩).length == 24
-- Before 2007 there is no Irish and no derogation: 21 languages needed on 31 Dec 2006 is 20.
#guard (requiredLanguages .otherAct ⟨2006, 12, 31⟩).length == 20
-- 2007: Irish is official but the derogation applies, so 23 official languages give 22 drafts.
#guard (requiredLanguages .otherAct ⟨2007, 1, 1⟩).length == 22
-- Between 2012 and 2016 the Annex timetable does not apply yet.
#guard (requiredLanguages .jointDecision ⟨2016, 12, 31⟩).length == 23
#guard (requiredLanguages .jointDecision ⟨2018, 1, 1⟩).length == 24

example : irishDerogation .otherAct ⟨2021, 12, 31⟩ := by decide
example : ¬ irishDerogation .otherAct ⟨2022, 1, 1⟩ := by decide
example : Lang.ga ∈ ojLanguages .commissionDecisionOpen ⟨2021, 1, 1⟩ := by decide
example : Lang.ga ∉ ojLanguages .commissionDecisionOpen ⟨2020, 12, 31⟩ := by decide

/-! ## Arts. 3 and 8: recipients -/

/-- Ireland in 2026: Irish and English. -/
def ireland : Recipient := { languages := [.ga, .en] }
/-- Ireland in 2006: Irish was not yet a language of Regulation No 1. -/
example : ¬ institutionLangOk ireland ⟨2006, 1, 1⟩ .ga := by decide
example : institutionLangOk ireland ⟨2006, 1, 1⟩ .en := by decide
example : institutionLangOk ireland ⟨2026, 12, 11⟩ .ga := by decide
example : institutionLangOk ireland ⟨2026, 12, 11⟩ .en := by decide
example : ¬ institutionLangOk ireland ⟨2026, 12, 11⟩ .fr := by decide

/-- Belgium: Dutch, French and German; after an Art. 8 request only the language its law selects
(here Dutch, an illustration, not a statement of Belgian law). -/
def belgiumAsked : Recipient := { languages := [.nl, .fr, .de], nationalChoice := some .nl }
example : institutionLangOk belgiumAsked ⟨2026, 12, 11⟩ .nl := by decide
example : ¬ institutionLangOk belgiumAsked ⟨2026, 12, 11⟩ .fr := by decide

/-- Rules of procedure: a toy Court rule that allows Maltese in one kind of case. -/
def toyRules : Procedure Bool := ⟨fun b => if b then [.mt] else [.fr]⟩
example : toyRules.permits true .mt := by decide
example : ¬ toyRules.permits false .mt := by decide

end EuLaw.Institutions.Languages.Tests
