import EuLawLean.Time.Calendar

/-!
# Languages of the Union: Council Regulation No 1 of 1958

Regulation No 1 determining the languages to be used by the European Economic Community
(OJ 17, 6.10.1958, p. 385, CELEX 31958R0001, ELI http://data.europa.eu/eli/reg/1958/1/oj),
as amended by the successive Acts of Accession, Council Regulation (EC) No 920/2005 (OJ L 156,
18.6.2005, p. 3, CELEX 32005R0920), Council Regulation (EC) No 1791/2006 and Council Regulation
(EU) No 517/2013 (Croatia). The Irish derogation of Regulation 920/2005 was extended by Council
Regulation (EU) No 1257/2010 (OJ L 343, 29.12.2010, p. 5, CELEX 32010R1257) and phased out by
Council Regulation (EU, Euratom) 2015/2264 (OJ L 322, 8.12.2015, p. 1, CELEX 32015R2264).
The Euratom twin of Regulation No 1 has the same content and is not modelled separately.

## Version used

Latest CELLAR consolidated version 01958R0001-20130701 (8 articles; Art. 1 lists the 24 languages
since the Croatian accession). That consolidated text does not mention the Irish derogation: it is
in Regulation 920/2005 (Arts. 2 and 3), Regulation 1257/2010 (Art. 1) and Regulation 2015/2264
(Arts. 1 to 5 and the Annex), whose original texts were read from CELLAR in this run.

## Articles

* Art. 1: official and working languages of the institutions (`Lang`, `officialOn`).
* Art. 2: documents sent by a Member State or a person subject to its jurisdiction may be drafted
  in any official language selected by the sender; the reply is in the same language
  (`senderMayDraft`, `replyLang`, `reply_in_language_of_incoming`).
* Art. 3: documents sent by an institution to a Member State or a person subject to its
  jurisdiction are drafted in the language of that State (`Recipient`, `institutionLangOk`).
* Art. 4: regulations and other documents of general application are drafted in the official
  languages (`requiredLanguages`); Art. 5: the Official Journal is published in the official
  languages (`ojLanguages`).
* Art. 6: the institutions may stipulate in their rules of procedure which languages are used in
  specific cases; Art. 7: the languages of the proceedings of the Court of Justice are laid down in
  its rules of procedure (`Procedure`, `Procedure.permits`).
* Art. 8: if a Member State has more than one official language, the language used is governed,
  at the request of that State, by the general rules of its law (`Recipient.nationalChoice`).

## Assumptions

* Dates on which a language became official: 1 January 1958 for Dutch, French, German and
  Italian (original Art. 1); 1 January 1973 Danish and English; 1 January 1981 Greek;
  1 January 1986 Spanish and Portuguese; 1 January 1995 Finnish and Swedish; 1 May 2004 Czech,
  Estonian, Hungarian, Latvian, Lithuanian, Maltese, Polish, Slovak and Slovenian; 1 January 2007
  Bulgarian and Romanian; 1 July 2013 Croatian. These are the dates of entry into force of the
  Acts of Accession. They are not in the text of Regulation No 1 (which gives only the current
  list), so they are taken from the Treaties of Accession, not read in this run.
* Irish became official and working language from 1 January 2007, the date of application of
  Regulation 920/2005 (Art. 4, second paragraph), subject to the derogation. No Council
  Regulation under Art. 4 of Regulation 2015/2264 stating otherwise is assumed, so the derogation
  ceased on 1 January 2022 (last day 31 December 2021).
* Derogation, as read: Regulation 920/2005 Art. 2 (renewable period of five years from
  1 January 2007, so to 31 December 2011), Regulation 1257/2010 Art. 1 (five years from
  1 January 2012, so to 31 December 2016), Regulation 2015/2264 Art. 1 (five years from
  1 January 2017, so to 31 December 2021) with the Annex timetable: from the date given for a
  category, the derogation no longer applies to that category. The derogation never applied to
  Regulations adopted jointly by the European Parliament and the Council. The end dates of the
  first two periods are computed from "five years from" the start date, they are not stated.
* The derogation as read: the institutions are not bound to draft all acts in Irish and to
  publish them in Irish in the Official Journal. It is modelled as lifting Irish from the required
  languages of Arts. 4 and 5 for the acts it covers. The Annex lists nine categories; every other
  act (for example judgments, which recital 4 of Regulation 920/2005 mentions) stays under the
  derogation until 31 December 2021.
* Art. 3: the languages of a State are given by the caller as data (`Recipient.languages`). A
  national language that is not an Art. 1 language on the date (Irish before 2007, Luxembourgish,
  Turkish for Cyprus) gives no Art. 3 duty.
* Arts. 6 to 8 delegate to rules outside the Regulation (rules of procedure, national law). They
  are modelled as parameters, not as the content of those rules.
-/

namespace EuLaw.Institutions.Languages

open EuLaw.Time

/-! ## Art. 1: official and working languages -/

/-- The 24 official and working languages (Art. 1), by ISO 639-1 code. -/
inductive Lang where
  | bg | hr | cs | da | nl | en | et | fi | fr | de | el | hu
  | ga | it | lv | lt | mt | pl | pt | ro | sk | sl | es | sv
  deriving DecidableEq, Repr

/-- The list in Art. 1 (alphabetical in English, as in the consolidated text). -/
def Lang.all : List Lang :=
  [.bg, .hr, .cs, .da, .nl, .en, .et, .fi, .fr, .de, .el, .hu,
   .ga, .it, .lv, .lt, .mt, .pl, .pt, .ro, .sk, .sl, .es, .sv]

/-- Date from which a language is an official and working language of the institutions (Art. 1,
as amended by the Acts of Accession and Regulations 920/2005, 1791/2006 and 517/2013). -/
def Lang.since : Lang → Date
  | .nl | .fr | .de | .it => ⟨1958, 1, 1⟩
  | .da | .en => ⟨1973, 1, 1⟩
  | .el => ⟨1981, 1, 1⟩
  | .es | .pt => ⟨1986, 1, 1⟩
  | .fi | .sv => ⟨1995, 1, 1⟩
  | .cs | .et | .hu | .lv | .lt | .mt | .pl | .sk | .sl => ⟨2004, 5, 1⟩
  | .bg | .ro | .ga => ⟨2007, 1, 1⟩
  | .hr => ⟨2013, 7, 1⟩

/-- `l` is an official and working language on date `d`: Art. 1 as in force on `d`. Languages
are never removed from Art. 1, so this is a threshold on the date. -/
def officialOn (l : Lang) (d : Date) : Prop := l.since ≤ d

instance (l : Lang) (d : Date) : Decidable (officialOn l d) :=
  inferInstanceAs (Decidable (l.since ≤ d))

/-- The set of official languages on `d` (Art. 1), as a list in the order of `Lang.all`. -/
def officialLanguages (d : Date) : List Lang := Lang.all.filter (fun l => decide (officialOn l d))

/-- Number of official languages on `d` (Art. 1). -/
def languageCount (d : Date) : Nat := (officialLanguages d).length

/-- Art. 1 is monotone in time: a language official on `d₁` is official on every later date. -/
theorem officialOn_mono {l : Lang} {d₁ d₂ : Date} (h : d₁ ≤ d₂) (ho : officialOn l d₁) :
    officialOn l d₂ :=
  Nat.le_trans ho h

/-- Art. 1: no language is ever removed: the set of official languages grows with the date. -/
theorem officialLanguages_mono {d₁ d₂ : Date} (h : d₁ ≤ d₂) :
    ∀ l, l ∈ officialLanguages d₁ → l ∈ officialLanguages d₂ := by
  intro l hl
  simp only [officialLanguages, List.mem_filter, decide_eq_true_eq] at hl ⊢
  exact ⟨hl.1, officialOn_mono h hl.2⟩

/-- Art. 1: the number of official languages never decreases. -/
theorem languageCount_mono {d₁ d₂ : Date} (h : d₁ ≤ d₂) : languageCount d₁ ≤ languageCount d₂ := by
  unfold languageCount officialLanguages
  rw [← List.countP_eq_length_filter, ← List.countP_eq_length_filter]
  apply List.countP_mono_left
  intro l _ hl
  simp only [decide_eq_true_eq] at hl ⊢
  exact officialOn_mono h hl

/-- Every language of Art. 1 is official from the date of the Croatian accession (1 July 2013),
the date of the consolidated version. -/
theorem all_official_from_2013 {l : Lang} {d : Date} (h : (⟨2013, 7, 1⟩ : Date) ≤ d) :
    officialOn l d := by
  have h' : (⟨2013, 7, 1⟩ : Date).toDays ≤ d.toDays := h
  have : ∀ l : Lang, l.since.toDays ≤ (⟨2013, 7, 1⟩ : Date).toDays := by
    intro l; cases l <;> decide
  exact Nat.le_trans (this l) h'

/-- Art. 1: there are 24 official languages on 11 December 2026. -/
theorem languageCount_2026_12_11 : languageCount ⟨2026, 12, 11⟩ = 24 := by decide

/-- Art. 1 on 11 December 2026 lists exactly the 24 languages of `Lang.all`. -/
theorem officialLanguages_2026_12_11 : officialLanguages ⟨2026, 12, 11⟩ = Lang.all := by decide

/-- Art. 1, non-vacuity: the count was smaller before the Croatian accession (23 languages on
30 June 2013). -/
theorem languageCount_2013_06_30 : languageCount ⟨2013, 6, 30⟩ = 23 := by decide

/-! ## Art. 2: documents sent to the institutions and the reply -/

/-- Art. 2, first sentence: a Member State or a person subject to its jurisdiction may draft
documents sent to the institutions in any official language selected by the sender. -/
def senderMayDraft (d : Date) (l : Lang) : Prop := officialOn l d

instance (d : Date) (l : Lang) : Decidable (senderMayDraft d l) :=
  inferInstanceAs (Decidable (officialOn l d))

/-- Art. 2, second sentence: the reply is drafted in the language of the incoming document. -/
def replyLang (incoming : Lang) : Lang := incoming

/-- Art. 2: a reply to a document in an official language is in that language. -/
theorem reply_in_language_of_incoming (incoming : Lang) : replyLang incoming = incoming := rfl

/-- Art. 2: the reply to a document the sender was entitled to draft is itself in an official language. -/
theorem reply_is_official {d : Date} {l : Lang} (h : senderMayDraft d l) :
    officialOn (replyLang l) d := h

/-- A reply in another language than the document's does not satisfy Art. 2. -/
theorem reply_other_language_fails {a b : Lang} (h : a ≠ b) : replyLang a ≠ b := h

/-! ## Arts. 3 and 8: documents sent by an institution -/

/-- Art. 3 recipient: a Member State or a person subject to its jurisdiction. The State's
languages are data, and `nationalChoice` is the language that the general rules of its law select
when the State has asked under Art. 8. -/
structure Recipient where
  languages : List Lang
  nationalChoice : Option Lang := none
  deriving Repr

/-- Languages of the recipient that are official languages of the Union on `d` (Art. 1). -/
def Recipient.usable (r : Recipient) (d : Date) : List Lang :=
  r.languages.filter (fun l => decide (officialOn l d))

/-- Arts. 3 and 8: an institution's document to the recipient is drafted in the language of the
State. If the State has more than one language and asked under Art. 8, the language is the one
its national rules select; otherwise any language of the State that is official on `d`. -/
def institutionLangOk (r : Recipient) (d : Date) (l : Lang) : Prop :=
  match r.nationalChoice with
  | some c => l = c ∧ c ∈ r.usable d
  | none => l ∈ r.usable d

instance (r : Recipient) (d : Date) (l : Lang) : Decidable (institutionLangOk r d l) := by
  unfold institutionLangOk; cases r.nationalChoice <;> infer_instance

/-- With an Art. 8 request, exactly one language is acceptable. -/
theorem art8_unique {r : Recipient} {d : Date} {c l : Lang} (hc : r.nationalChoice = some c)
    (h : institutionLangOk r d l) : l = c := by
  unfold institutionLangOk at h; rw [hc] at h; exact h.1

/-- Arts. 3 and 8: an acceptable language is always an official language of the Union on `d`. -/
theorem institutionLangOk_official {r : Recipient} {d : Date} {l : Lang}
    (h : institutionLangOk r d l) : officialOn l d := by
  unfold institutionLangOk at h
  cases hn : r.nationalChoice with
  | some c =>
      rw [hn] at h
      obtain ⟨rfl, hm⟩ := h
      simp only [Recipient.usable, List.mem_filter, decide_eq_true_eq] at hm; exact hm.2
  | none =>
      rw [hn] at h
      simp only [Recipient.usable, List.mem_filter, decide_eq_true_eq] at h; exact h.2

/-! ## Arts. 4 and 5: acts of general application and the Official Journal -/

/-- Categories of acts of the Annex to Regulation 2015/2264, plus the other acts (for example
judgments) that the derogation of Regulation 920/2005 also covered. -/
inductive ActCategory where
  | jointRegulation          -- Regulations adopted jointly by the Parliament and the Council
  | jointDirective
  | jointDecision
  | councilDirectiveToAll    -- Directives of the Council addressed to all Member States
  | councilRegulation
  | councilDecisionOpen      -- Council Decisions that do not specify to whom they are addressed
  | commissionRegulation
  | commissionDirectiveToAll
  | commissionDecisionOpen
  | otherAct
  deriving DecidableEq, Repr

/-- Annex to Regulation 2015/2264: the date "no later than" which the extended derogation stops
applying to the category. -/
def annexDate : ActCategory → Option Date
  | .jointDirective => some ⟨2017, 1, 1⟩
  | .jointDecision => some ⟨2018, 1, 1⟩
  | .councilDirectiveToAll | .councilRegulation | .councilDecisionOpen => some ⟨2020, 1, 1⟩
  | .commissionRegulation | .commissionDirectiveToAll | .commissionDecisionOpen =>
      some ⟨2021, 1, 1⟩
  | .jointRegulation | .otherAct => none

/-- First day of the derogation (Reg 920/2005, Art. 4, second paragraph: application from
1 January 2007). -/
def derogationStart : Date := ⟨2007, 1, 1⟩
/-- Last day of the last extension: five years from 1 January 2017 (Reg 2015/2264, Art. 1);
it ceases from 1 January 2022 (Art. 4). -/
def derogationEnd : Date := ⟨2021, 12, 31⟩
/-- First day of the extension of Regulation 2015/2264, the only one with the Annex timetable. -/
def annexPeriodStart : Date := ⟨2017, 1, 1⟩

/-- The Irish derogation applies to acts of category `c` on `d`: within 2007-01-01 to
2021-12-31 (Reg 920/2005 Art. 2, Reg 1257/2010 Art. 1, Reg 2015/2264 Art. 1), never for joint
Regulations (Reg 920/2005 Art. 2 second paragraph), and from 2017 not for categories whose Annex
date has been reached. -/
def irishDerogation (c : ActCategory) (d : Date) : Prop :=
  derogationStart ≤ d ∧ d ≤ derogationEnd ∧ c ≠ .jointRegulation ∧
    ¬ (annexPeriodStart ≤ d ∧ (annexDate c).any (fun a => decide (a ≤ d)) = true)

instance (c : ActCategory) (d : Date) : Decidable (irishDerogation c d) :=
  inferInstanceAs (Decidable (derogationStart ≤ d ∧ d ≤ derogationEnd ∧ c ≠ .jointRegulation ∧
    ¬ (annexPeriodStart ≤ d ∧ (annexDate c).any (fun a => decide (a ≤ d)) = true)))

/-- Languages in which an act of general application of category `c` must be drafted on `d`
(Art. 4): the official languages of Art. 1, less Irish while the derogation covers the act. -/
def requiredLanguages (c : ActCategory) (d : Date) : List Lang :=
  (officialLanguages d).filter (fun l => decide (¬ (l = .ga ∧ irishDerogation c d)))

/-- Languages in which the Official Journal must publish an act of category `c` on `d` (Art. 5),
with the same derogation (Reg 920/2005 Art. 2: "draft all acts in Irish and to publish them in
that language in the Official Journal"). -/
def ojLanguages (c : ActCategory) (d : Date) : List Lang := requiredLanguages c d

/-- Without the derogation, Art. 4 requires exactly the official languages. -/
theorem requiredLanguages_eq_official {c : ActCategory} {d : Date}
    (h : ¬ irishDerogation c d) : requiredLanguages c d = officialLanguages d := by
  unfold requiredLanguages
  apply List.filter_eq_self.mpr
  intro l _
  simp [h]

/-- From 1 January 2022 the derogation no longer applies to any act (Reg 2015/2264 Art. 4). -/
theorem no_derogation_from_2022 (c : ActCategory) {d : Date} (h : (⟨2022, 1, 1⟩ : Date) ≤ d) :
    ¬ irishDerogation c d := by
  intro ⟨_, hd, _⟩
  have h1 : (⟨2022, 1, 1⟩ : Date).toDays ≤ d.toDays := h
  have h2 : d.toDays ≤ derogationEnd.toDays := hd
  have : derogationEnd.toDays < (⟨2022, 1, 1⟩ : Date).toDays := by decide
  omega

/-- Arts. 4 and 5, Reg 2015/2264 Art. 4: from 1 January 2022 every act of general application must be in all 24 official languages,
Irish included. -/
theorem required_all_from_2022 (c : ActCategory) {d : Date} (h : (⟨2022, 1, 1⟩ : Date) ≤ d) :
    requiredLanguages c d = officialLanguages d :=
  requiredLanguages_eq_official (no_derogation_from_2022 c h)

/-- Art. 5, Reg 2015/2264 Art. 4: Irish is required in the Official Journal from 1 January 2022 whatever the act. -/
theorem irish_required_from_2022 (c : ActCategory) {d : Date} (h : (⟨2022, 1, 1⟩ : Date) ≤ d) :
    Lang.ga ∈ ojLanguages c d := by
  unfold ojLanguages
  rw [required_all_from_2022 c h]
  have h' : (⟨2022, 1, 1⟩ : Date).toDays ≤ d.toDays := h
  have h3 : (⟨2013, 7, 1⟩ : Date).toDays ≤ (⟨2022, 1, 1⟩ : Date).toDays := by decide
  have h4 : (⟨2013, 7, 1⟩ : Date) ≤ d := by
    show (⟨2013, 7, 1⟩ : Date).toDays ≤ d.toDays
    omega
  simp only [officialLanguages, List.mem_filter, decide_eq_true_eq]
  exact ⟨by decide, all_official_from_2013 h4⟩

/-- Joint Regulations were never covered by the derogation. -/
theorem joint_regulation_not_derogated (d : Date) : ¬ irishDerogation .jointRegulation d := by
  intro ⟨_, _, h, _⟩; exact h rfl

/-- Counterexample to "every act is in Irish since 2007": on 15 June 2019 a Council Regulation
need not be drafted in Irish (derogation), although Irish is an official language. -/
theorem irish_counterexample_before_2022 :
    officialOn .ga ⟨2019, 6, 15⟩ ∧
      Lang.ga ∉ requiredLanguages .councilRegulation ⟨2019, 6, 15⟩ := by
  refine ⟨by decide, by decide⟩

/-- Art. 4, Reg 920/2005 Art. 2: the claim "every act of general application must be in Irish" fails before 2022. -/
theorem not_every_act_in_irish_before_2022 :
    ¬ (∀ c d, officialOn .ga d → Lang.ga ∈ requiredLanguages c d) := by
  intro h
  exact irish_counterexample_before_2022.2 (h .councilRegulation ⟨2019, 6, 15⟩ (by decide))

/-- The derogation is partial: on 15 June 2019 a joint Regulation is in Irish. -/
theorem irish_in_joint_regulations_2019 :
    Lang.ga ∈ requiredLanguages .jointRegulation ⟨2019, 6, 15⟩ := by decide

/-! ## Arts. 6 and 7: rules of procedure -/

/-- Art. 6 and Art. 7: a rule of procedure fixes, for each kind of case or proceeding, the
languages that may be used. The content of the rules is outside Regulation No 1. -/
structure Procedure (Case : Type) where
  languages : Case → List Lang

/-- Arts. 6 and 7: a language is permitted in a case by the rules of procedure. -/
def Procedure.permits {Case : Type} (p : Procedure Case) (c : Case) (l : Lang) : Prop :=
  l ∈ p.languages c

instance {Case : Type} (p : Procedure Case) (c : Case) (l : Lang) : Decidable (p.permits c l) :=
  inferInstanceAs (Decidable (l ∈ p.languages c))

end EuLaw.Institutions.Languages
