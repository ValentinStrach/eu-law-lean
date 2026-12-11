import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Social.SocialSecurity

/-!
# Regulation (EC) No 859/2003: coordination extended to third-country nationals

Source: Council Regulation (EC) No 859/2003 of 14 May 2003 extending the provisions of
Regulation (EEC) No 1408/71 and Regulation (EEC) No 574/72 to nationals of third countries who
are not already covered by those provisions solely on the ground of their nationality, OJ L 124,
20.5.2003, p. 1, ELI <http://data.europa.eu/eli/reg/2003/859/oj>, CELEX 32003R0859.
Version used: the original text `32003R0859`, retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/32003R0859>). CELLAR records no consolidated
version and one later act, Regulation (EU) No 1231/2010 of the European Parliament and of the
Council of 24 November 2010 (OJ L 344, 29.12.2010, p. 1, CELEX 32010R1231), whose text was also
read from CELLAR on 11 December 2026. It does not amend 859/2003; its Art. 2 provides that
"Regulation (EC) No 859/2003 shall be repealed between the Member States that are bound by this
Regulation".

## Who is bound, and status

* Recital 18 of 859/2003: Ireland and the United Kingdom took part in its adoption and
  application. Recital 19: Denmark did not and is not bound.
* Recitals of 1231/2010: Ireland takes part; the United Kingdom and Denmark do not and are not
  bound. Art. 3 of 1231/2010: entry into force on the third day following publication
  (29.12.2010), so 1 January 2011.
* Hence, from 1 January 2011, 859/2003 is repealed between the Member States bound by
  1231/2010 and survives only in relations involving the United Kingdom; it never applied to
  Denmark. The repository's CELLAR extraction of acts in force (`tools/coverage/data/acts.tsv`)
  still lists 859/2003 as in force. The effect of the United Kingdom's withdrawal from the Union
  was not checked against the Withdrawal Agreement: whether the United Kingdom counts as a Member
  State on a given date is an input (`Context.ukMemberState`).

## Checked figures and rules

* Art. 1: Regulations 1408/71 and 574/72 apply to nationals of third countries not already
  covered by them solely on the ground of their nationality, to members of their families and to
  their survivors, if (a) legally resident in the territory of a Member State and (b) in a
  situation not confined in all respects within a single Member State; subject to the Annex.
  Recital 12: a third-country national with links only with a third country and a single Member
  State is in a confined situation.
* Annex: Germany, family benefits only for holders of an "Aufenthaltserlaubnis" or an
  "Aufenthaltsberechtigung"; Austria, family benefits only for those who fulfil the Austrian
  conditions for permanent entitlement to family allowances.
* Art. 2(1): no rights in respect of the period before 1 June 2003. Art. 2(2): periods of
  insurance, employment, self-employment or residence completed before that date are taken into
  account. Art. 2(3): a right is acquired even for a contingency before that date. Art. 2(4):
  benefits not awarded or suspended on account of nationality or residence are awarded or resumed
  from 1 June 2003 on request, unless the earlier rights gave rise to a lump-sum payment.
  Art. 2(5): pensions awarded before that date may be reviewed on request. Art. 2(6): request
  within two years from 1 June 2003: rights from that date, no forfeiture or lapse. Art. 2(7):
  later request: rights not forfeited or lapsed, from the date of the request, subject to more
  favourable national provisions.
* Art. 3: entry into force on the first day of the month following publication (20.5.2003), so
  1 June 2003, the date of Art. 2.

Case law (operative parts read on CELLAR in this run):
* C-247/09 Xhymshiti, 18 November 2010: a third-country national lawfully resident in a Member
  State and working in Switzerland is not covered in his Member State of residence, because
  859/2003 is not among the acts in section A of Annex II to the EC-Switzerland Agreement on the
  free movement of persons. Modelled by treating Switzerland (and the other non-Union States of
  `SocialSecurity.MemberState`) as giving no relevant link.
* C-465/14 Wieland and Rothwangl, 27 October 2016, point 3: Art. 2(1) and (2) do not preclude
  national legislation under which a period of employment completed by a person who was not a
  Member State national at the time is not taken into account for his pension. Modelled by
  counting under Art. 2(2) only the periods recognised by the legislation under which they were
  completed.

## Assumptions

* "Not already covered solely on the ground of nationality": Art. 2(1) of 1408/71, as quoted in
  both judgments, covers nationals of Member States and stateless persons and refugees residing in
  a Member State. Other routes into 1408/71 (for example derived rights as a family member of a
  covered worker) are an input (`otherwiseCovered`).
* "Members of their families" and "survivors" are the coordination Regulations' concepts, not
  those of Directive 2004/38, so the Citizenship modules are not reused; family status is an input.
* "Not confined to a single Member State": the situation must have a link with a second State
  between which and the State of residence the Regulation applies on that date. Residence in
  Denmark, and a link with Denmark, with Switzerland or the EEA States, or with a third country,
  do not count (C-247/09 concerns Switzerland only; the EEA States are an extension). Whether a
  link exists (work, insurance, family residence) is an input.
* The Annex entries apply when the family benefits are claimed under German or Austrian
  legislation (the competent State); the German permit is a closed list of two titles.
* The 27 current Member States are treated as Member States on every date; accession dates are
  not modelled. Regulation 1231/2010 is modelled only through its Arts. 1 to 3 (scope, repeal,
  entry into force); Regulation 883/2004 itself is in `EuLaw.Social.SocialSecurity`.
* Art. 2(6): "within two years from 1 June 2003" is read as a period running from that day under
  Regulation 1182/71 (Art. 3(2)(c)), ending on 1 June 2005, extended under Art. 3(4) if that day
  is a holiday of the list given. 1 June 2005 was a Wednesday.
* Art. 2(7): a more favourable national provision is an optional earlier date of acquisition; it
  is never earlier than 1 June 2003 (Art. 2(1)).

Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Social.ThirdCountryNationalsSS

open EuLaw.Time

/-! ## Dates (Art. 3 of 859/2003, Art. 3 of 1231/2010) -/

/-- Art. 3: publication of Regulation 859/2003 in OJ L 124 of 20 May 2003. -/
def publication859 : Date := ⟨2003, 5, 20⟩

/-- Art. 3: entry into force on the first day of the month following publication. -/
def application859 : Date :=
  EuLaw.Institutions.OfficialJournal.firstDayOfNthMonthFollowing publication859 1

/-- Art. 3: the Regulation entered into force on 1 June 2003, the date used throughout Art. 2. -/
theorem application859_eq : application859 = ⟨2003, 6, 1⟩ := by decide

/-- Art. 3 of Regulation 1231/2010: publication in OJ L 344 of 29 December 2010. -/
def publication1231 : Date := ⟨2010, 12, 29⟩

/-- Art. 3 of Regulation 1231/2010: entry into force on the third day following publication,
    from which Art. 2 of 1231/2010 repeals 859/2003 between the Member States it binds. -/
def application1231 : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publication1231 (some (.nthDayFollowing 3))

/-- Art. 3 of Regulation 1231/2010: 1 January 2011. -/
theorem application1231_eq : application1231 = ⟨2011, 1, 1⟩ := by decide

/-- Art. 3 of 859/2003 and Art. 3 of 1231/2010: the dates are in order. -/
theorem application_order : application859 < application1231 := by decide

/-! ## States and the territorial regime (recitals 18 and 19, Art. 2 of 1231/2010) -/

/-- A State relevant to Art. 1: one of the codes of `SocialSecurity.MemberState` (the 27 Member
    States plus Iceland, Liechtenstein, Norway and Switzerland), the United Kingdom, or another
    third country. -/
inductive Country where
  /-- A State listed in `SocialSecurity.MemberState`. -/
  | code (m : SocialSecurity.MemberState)
  /-- The United Kingdom. -/
  | uk
  /-- Any other third country. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1: whether a code of `SocialSecurity.MemberState` is a Member State of the Union;
    Iceland, Liechtenstein, Norway and Switzerland are not (C-247/09 for Switzerland). -/
def isUnionState : SocialSecurity.MemberState → Bool
  | .IS | .LI | .NO | .CH => false
  | _ => true

/-- Art. 1 and Art. 3: context of the assessment, the date and whether the United Kingdom is to
    be treated as a Member State on that date (an input: the Withdrawal Agreement was not
    checked). -/
structure Context where
  /-- The date of the assessment. -/
  date : Date
  /-- Whether the United Kingdom counts as a Member State on `date`. -/
  ukMemberState : Bool
  deriving Repr

/-- Art. 1: whether a State is a Member State on the date of the context. -/
def Country.isMemberState (ctx : Context) : Country → Bool
  | .code m => isUnionState m
  | .uk => ctx.ukMemberState
  | .other => false

/-- Recitals 18 and 19 of 859/2003: bound are the Member States other than Denmark, including
    Ireland and the United Kingdom. -/
def bound859 : Country → Bool
  | .code m => isUnionState m && m != .DK
  | .uk => true
  | .other => false

/-- Art. 2 of 1231/2010 with its recitals: bound are the Member States other than Denmark and
    the United Kingdom; Ireland takes part. -/
def bound1231 : Country → Bool
  | .code m => isUnionState m && m != .DK
  | .uk => false
  | .other => false

/-- Recitals of 1231/2010 and 859/2003: a State bound by 859/2003 but not by 1231/2010 is the
    United Kingdom. Helper for Art. 2 of 1231/2010. -/
theorem bound859_not_1231 (x : Country) (h1 : bound859 x = true) (h2 : bound1231 x = false) :
    x = .uk := by
  cases x with
  | code m => cases m <;> simp_all [bound859, bound1231, isUnionState]
  | uk => rfl
  | other => simp [bound859] at h1

/-- Art. 1 of 859/2003 and Arts. 1 and 2 of 1231/2010: the coordination instrument that governs
    the relation between two States. -/
inductive Regime where
  /-- Neither Regulation applies between them. -/
  | none
  /-- Regulation 859/2003 (extending 1408/71 and 574/72). -/
  | reg859
  /-- Regulation 1231/2010 (extending 883/2004 and 987/2009). -/
  | reg1231
  deriving DecidableEq, Repr

/-- Art. 3 of 859/2003, Arts. 2 and 3 of 1231/2010: the instrument applicable between the State
    of residence `a` and another State `b` on the date of the context. Both must be Member
    States; from 1 January 2011, 1231/2010 applies between States both bound by it, and 859/2003
    remains between States both bound by it otherwise. -/
def regime (ctx : Context) (a b : Country) : Regime :=
  if (a.isMemberState ctx && b.isMemberState ctx) = false then .none
  else if ctx.date.toDays < application859.toDays then .none
  else if (bound1231 a && bound1231 b && decide (application1231.toDays ≤ ctx.date.toDays))
      = true then .reg1231
  else if (bound859 a && bound859 b) = true then .reg859
  else .none

/-- Art. 2 of 1231/2010: the relation is symmetric in the two States. -/
theorem regime_symm (ctx : Context) (a b : Country) : regime ctx a b = regime ctx b a := by
  unfold regime
  cases a.isMemberState ctx <;> cases b.isMemberState ctx <;> cases bound859 a <;>
    cases bound859 b <;> cases bound1231 a <;> cases bound1231 b <;> rfl

/-- Art. 3: before 1 June 2003 neither instrument applies. -/
theorem regime_before (ctx : Context) (a b : Country)
    (h : ctx.date.toDays < application859.toDays) : regime ctx a b = .none := by
  simp [regime, h]

/-- Art. 1: no relation with a State that is not a Member State (C-247/09 for Switzerland). -/
theorem regime_nonmember (ctx : Context) (a b : Country) (h : b.isMemberState ctx = false) :
    regime ctx a b = .none := by
  simp [regime, h]

/-- Recital 19 of 859/2003 and the recitals of 1231/2010: Denmark is bound by neither. -/
theorem regime_denmark (ctx : Context) (b : Country) :
    regime ctx (.code .DK) b = .none := by
  have h1 : bound859 (.code .DK) = false := rfl
  have h2 : bound1231 (.code .DK) = false := rfl
  simp [regime, h1, h2]

/-- Art. 2 of 1231/2010: 1231/2010 applies only between States it binds. -/
theorem reg1231_bound {ctx : Context} {a b : Country} (h : regime ctx a b = .reg1231) :
    bound1231 a = true ∧ bound1231 b = true := by
  unfold regime at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · rename_i hc
        simp only [Bool.and_eq_true] at hc
        exact ⟨hc.1.1, hc.1.2⟩
      · split at h <;> cases h

/-- Art. 2 of 1231/2010 with its recitals: the United Kingdom is never in a 1231/2010
    relation. -/
theorem uk_not_reg1231 (ctx : Context) (b : Country) : regime ctx .uk b ≠ .reg1231 := by
  intro h
  have := (reg1231_bound h).1
  simp [bound1231] at this

/-- Art. 2 of 1231/2010: from 1 January 2011, 859/2003 survives only in relations involving the
    United Kingdom. -/
theorem reg859_after_1231 {ctx : Context} {a b : Country}
    (hd : application1231.toDays ≤ ctx.date.toDays) (h : regime ctx a b = .reg859) :
    a = .uk ∨ b = .uk := by
  unfold regime at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · rename_i h3 h4
          simp only [Bool.and_eq_true, decide_eq_true_eq] at h3 h4
          by_cases ha : a = .uk
          · exact Or.inl ha
          · right
            have ha1 : bound1231 a = true := by
              cases hx : bound1231 a
              · exact absurd (bound859_not_1231 a h4.1 hx) ha
              · rfl
            cases hb : bound1231 b
            · exact bound859_not_1231 b h4.2 hb
            · exact absurd ⟨⟨ha1, hb⟩, hd⟩ h3
        · cases h

/-! ## Personal scope (Art. 1 and Annex) -/

/-- Art. 1, read with Art. 2(1) of 1408/71: the nationality status of the person. -/
inductive Nationality where
  /-- A national of a Member State (covered by 1408/71 itself). -/
  | memberState
  /-- A stateless person (covered by 1408/71 itself when residing in a Member State). -/
  | stateless
  /-- A refugee (covered by 1408/71 itself when residing in a Member State). -/
  | refugee
  /-- A national of a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 1: the capacity in which the person claims. -/
inductive Capacity where
  /-- In his or her own right. -/
  | own
  /-- As a member of the family. -/
  | familyMember
  /-- As a survivor. -/
  | survivor
  deriving DecidableEq, Repr

/-- Art. 1: the facts of a person's situation. -/
structure Person where
  /-- Nationality status. -/
  nationality : Nationality
  /-- Already covered by 1408/71 on another ground (input). -/
  otherwiseCovered : Bool
  /-- Capacity of the claim. -/
  capacity : Capacity
  /-- The State of legal residence, if any. -/
  legalResidence : Option Country
  /-- States with which the situation has links (work, insurance, residence of family). -/
  links : List Country
  deriving Repr

/-- Art. 1: the person is a third-country national not already covered by 1408/71 solely on
    the ground of nationality. -/
def Person.eligibleNationality (p : Person) : Bool :=
  p.nationality == .thirdCountry && !p.otherwiseCovered

/-- Art. 1 (of 859/2003, and identically of 1231/2010): legal residence in a Member State and a
    link with another State between which and the State of residence instrument `r` applies. -/
def coveredBy (r : Regime) (ctx : Context) (p : Person) : Bool :=
  p.eligibleNationality &&
  match p.legalResidence with
  | none => false
  | some res => p.links.any (fun l => l != res && regime ctx res l == r)

/-- Art. 1 of 859/2003, read with Art. 2 of 1231/2010. -/
def covered859 (ctx : Context) (p : Person) : Bool := coveredBy .reg859 ctx p

/-- Art. 1 of 1231/2010 (same conditions, extending 883/2004 and 987/2009). -/
def covered1231 (ctx : Context) (p : Person) : Bool := coveredBy .reg1231 ctx p

/-- Art. 1: legal residence is a prerequisite (recital 11). -/
theorem not_covered_without_residence (r : Regime) (ctx : Context) (p : Person)
    (h : p.legalResidence = none) : coveredBy r ctx p = false := by
  simp [coveredBy, h]

/-- Art. 1: nationals of Member States, stateless persons and refugees are outside. -/
theorem not_covered_unless_tcn (r : Regime) (ctx : Context) (p : Person)
    (h : p.nationality ≠ .thirdCountry) : coveredBy r ctx p = false := by
  simp [coveredBy, Person.eligibleNationality, h]

/-- Art. 1 and recital 12: a situation whose only links outside the State of residence are with
    non-member States (a third country, Switzerland in C-247/09) is confined. -/
theorem confined_not_covered (ctx : Context) (p : Person) (res : Country)
    (hr : p.legalResidence = some res)
    (hl : ∀ l ∈ p.links, l = res ∨ l.isMemberState ctx = false) :
    covered859 ctx p = false := by
  unfold covered859 coveredBy
  rw [hr]
  simp only [Bool.and_eq_false_iff]
  right
  simp only [List.any_eq_false]
  intro l hm
  rcases hl l hm with h | h
  · simp [h]
  · simp [regime_nonmember ctx res l h]

/-- Art. 1 and Art. 2 of 1231/2010: from 1 January 2011 a person resident in a Member State
    bound by 1231/2010 is covered by 859/2003 only through a link with the United Kingdom. -/
theorem covered859_after_needs_uk (ctx : Context) (p : Person) (res : Country)
    (hr : p.legalResidence = some res) (hres : res ≠ .uk)
    (hd : application1231.toDays ≤ ctx.date.toDays) (h : covered859 ctx p = true) :
    Country.uk ∈ p.links := by
  unfold covered859 coveredBy at h
  rw [hr] at h
  simp only [Bool.and_eq_true, List.any_eq_true] at h
  obtain ⟨l, hl, hl2⟩ := h.2
  simp only [bne_iff_ne, ne_eq, beq_iff_eq] at hl2
  rcases reg859_after_1231 hd hl2.2 with h1 | h1
  · exact absurd h1 hres
  · exact h1 ▸ hl

/-- Annex: the branch of social security of the claim. -/
inductive Branch where
  /-- Family benefits. -/
  | familyBenefits
  /-- Any other branch. -/
  | otherBranch
  deriving DecidableEq, Repr

/-- Annex, point I: the German residence title held. -/
inductive GermanPermit where
  /-- "Aufenthaltserlaubnis". -/
  | aufenthaltserlaubnis
  /-- "Aufenthaltsberechtigung". -/
  | aufenthaltsberechtigung
  /-- Any other title, or none. -/
  | otherTitle
  deriving DecidableEq, Repr

/-- Annex: a claim for a benefit under the legislation of a competent State. -/
structure Claim where
  /-- The branch of social security. -/
  branch : Branch
  /-- The State under whose legislation the benefit is claimed. -/
  competent : Country
  /-- Annex, point I: the German residence title. -/
  germanPermit : GermanPermit
  /-- Annex, point II: the Austrian conditions for permanent entitlement are fulfilled. -/
  austrianPermanentEntitlement : Bool
  deriving Repr

/-- Annex, points I (Germany) and II (Austria): the special conditions for family benefits. -/
def annexAllows (c : Claim) : Bool :=
  match c.branch, c.competent with
  | .familyBenefits, .code .DE => c.germanPermit != .otherTitle
  | .familyBenefits, .code .AT => c.austrianPermanentEntitlement
  | _, _ => true

/-- Art. 1 and Annex: 1408/71 and 574/72 apply to the claim by virtue of 859/2003. -/
def applies859 (ctx : Context) (p : Person) (c : Claim) : Bool :=
  covered859 ctx p && annexAllows c

/-- Annex: the special conditions concern family benefits only. -/
theorem annex_only_family (c : Claim) (h : c.branch = .otherBranch) : annexAllows c = true := by
  unfold annexAllows
  rw [h]

/-- Annex: outside Germany and Austria there is no special condition. -/
theorem annex_other_states (c : Claim) (hde : c.competent ≠ .code .DE)
    (hat : c.competent ≠ .code .AT) : annexAllows c = true := by
  unfold annexAllows
  split <;> simp_all

/-! ## Transitional provisions (Art. 2) -/

/-- Art. 2(1) and 2(3): the date from which a right exists; never before 1 June 2003, even
    for a contingency (or other starting event) that arose earlier. -/
def rightsFrom (start : Date) : Date :=
  if start.toDays < application859.toDays then application859 else start

/-- Art. 2(1): no rights for the period before 1 June 2003. -/
theorem rightsFrom_ge (d : Date) : application859.toDays ≤ (rightsFrom d).toDays := by
  unfold rightsFrom
  split <;> omega

/-- Art. 2(3): a contingency before 1 June 2003 gives a right from that date. -/
theorem contingency_before (d : Date) (h : d.toDays < application859.toDays) :
    rightsFrom d = application859 := by
  simp [rightsFrom, h]

/-- Art. 2(1) and 2(3): from 1 June 2003 the starting date is kept. -/
theorem rightsFrom_after (d : Date) (h : application859.toDays ≤ d.toDays) : rightsFrom d = d := by
  unfold rightsFrom
  split
  · exfalso; omega
  · rfl

/-- Art. 2(1): the starting date of rights is monotone in the date of the contingency. -/
theorem rightsFrom_mono (a b : Date) (h : a.toDays ≤ b.toDays) :
    (rightsFrom a).toDays ≤ (rightsFrom b).toDays := by
  unfold rightsFrom
  split <;> split <;> omega

/-- Art. 2(2): a period of insurance, employment, self-employment or residence. -/
structure InsurancePeriod where
  /-- The Member State under whose legislation it was completed. -/
  state : Country
  /-- The date it started. -/
  startDate : Date
  /-- Length in months. -/
  months : Nat
  /-- Recognised as such a period by the legislation under which it was completed
      (C-465/14, point 3 of the operative part). -/
  recognised : Bool
  deriving Repr

/-- Art. 2(2): the months taken into account; the date of completion, before or after 1 June
    2003, does not matter. -/
def countedMonths : List InsurancePeriod → Nat
  | [] => 0
  | p :: ps => (if p.recognised then p.months else 0) + countedMonths ps

/-- Art. 2(2): counting is additive. -/
theorem countedMonths_append (a b : List InsurancePeriod) :
    countedMonths (a ++ b) = countedMonths a + countedMonths b := by
  induction a with
  | nil => simp [countedMonths]
  | cons p ps ih => simp only [List.cons_append, countedMonths, ih]; omega

/-- Art. 2(2): moving a period's start date (for example before 1 June 2003) never changes the
    count. -/
theorem countedMonths_date_irrelevant (p : InsurancePeriod) (d : Date) (ps : List InsurancePeriod) :
    countedMonths ({ p with startDate := d } :: ps) = countedMonths (p :: ps) := by
  simp [countedMonths]

/-- Art. 2(2) as read in C-465/14: a period not recognised by national legislation adds
    nothing. -/
theorem unrecognised_not_counted (p : InsurancePeriod) (ps : List InsurancePeriod)
    (h : p.recognised = false) : countedMonths (p :: ps) = countedMonths ps := by
  simp [countedMonths, h]

/-- Art. 2(4) and 2(5): the situation before 1 June 2003 on which a request is based. -/
inductive Prior where
  /-- Art. 2(4): a benefit not awarded on account of nationality or residence. -/
  | notAwarded
  /-- Art. 2(4): a benefit suspended on account of nationality or residence. -/
  | suspended
  /-- Art. 2(5): a pension awarded before 1 June 2003. -/
  | pensionAwarded
  /-- None of these. -/
  | noneOfThese
  deriving DecidableEq, Repr

/-- Art. 2(4) to 2(7): a request lodged by the person concerned. -/
structure Request where
  /-- The prior situation. -/
  prior : Prior
  /-- Art. 2(4): the earlier rights gave rise to a lump-sum payment. -/
  lumpSum : Bool
  /-- The date the request was lodged. -/
  lodged : Date
  /-- Art. 2(7): an earlier date of acquisition under more favourable national provisions. -/
  nationalEarlier : Option Date
  deriving Repr

/-- Art. 2(4) and 2(5): the request opens an award, resumption or review. -/
def Request.eligible (r : Request) : Bool :=
  match r.prior with
  | .notAwarded | .suspended => !r.lumpSum
  | .pensionAwarded => true
  | .noneOfThese => false

/-- Art. 2(6): the end of the two years from 1 June 2003 (Regulation 1182/71, Art. 3), with the
    public holidays `hol`. -/
def requestDeadline (hol : List Date) : Date :=
  Reg1182_71.periodEndDate hol application859 (.years 2)

/-- Art. 2(6): the request is lodged within two years from 1 June 2003. -/
def Request.timely (hol : List Date) (r : Request) : Bool :=
  decide (r.lodged.toDays ≤ (requestDeadline hol).toDays)

/-- Art. 2(6) and 2(7): the effect of an eligible request. -/
structure Effect where
  /-- The date from which rights are acquired. -/
  acquiredFrom : Date
  /-- Whether national rules on forfeiture or lapse may be applied. -/
  forfeitureMayApply : Bool
  deriving DecidableEq, Repr

/-- Art. 2(7): the date of acquisition for a late request: the date of the request, or an
    earlier date under more favourable national provisions, never before 1 June 2003. -/
def lateFrom (r : Request) : Date :=
  match r.nationalEarlier with
  | some d => if d.toDays < r.lodged.toDays then rightsFrom d else r.lodged
  | none => r.lodged

/-- Art. 2(4) to 2(7): the effect of a request, if any. -/
def effect (hol : List Date) (r : Request) : Option Effect :=
  if !r.eligible then none
  else if r.timely hol then some ⟨application859, false⟩
  else some ⟨lateFrom r, true⟩

/-- Art. 2(4): a lump-sum payment of the earlier rights excludes award or resumption. -/
theorem lumpSum_excluded (hol : List Date) (r : Request)
    (hp : r.prior = .notAwarded ∨ r.prior = .suspended) (hl : r.lumpSum = true) :
    effect hol r = none := by
  rcases hp with hp | hp <;> simp [effect, Request.eligible, hp, hl]

/-- Art. 2(5): the lump-sum condition does not concern pension reviews. -/
theorem review_ignores_lumpSum (r : Request) (hp : r.prior = .pensionAwarded) :
    r.eligible = true := by
  simp [Request.eligible, hp]

/-- Art. 2(6): a timely eligible request gives rights from 1 June 2003, without forfeiture. -/
theorem timely_effect (hol : List Date) (r : Request) (he : r.eligible = true)
    (ht : r.timely hol = true) : effect hol r = some ⟨application859, false⟩ := by
  simp [effect, he, ht]

/-- Art. 2(7): a late eligible request gives rights from the date of the request (or an earlier
    national date), subject to forfeiture and lapse. -/
theorem late_effect (hol : List Date) (r : Request) (he : r.eligible = true)
    (ht : r.timely hol = false) : effect hol r = some ⟨lateFrom r, true⟩ := by
  simp [effect, he, ht]

/-- Art. 2(7): national provisions can only bring the date forward, never past the request. -/
theorem lateFrom_le_lodged (r : Request) (h : application859.toDays ≤ r.lodged.toDays) :
    (lateFrom r).toDays ≤ r.lodged.toDays := by
  unfold lateFrom
  split
  · split
    · rename_i d _ hd
      unfold rightsFrom
      split <;> omega
    · omega
  · omega

/-- Art. 2(7) with Art. 2(1): even a late request never gives rights before 1 June 2003, if
    lodged from that date. -/
theorem lateFrom_ge (r : Request) (h : application859.toDays ≤ r.lodged.toDays) :
    application859.toDays ≤ (lateFrom r).toDays := by
  unfold lateFrom
  split
  · split
    · exact rightsFrom_ge _
    · exact h
  · exact h

/-- Art. 2(6): the deadline is not before the last day of the two years. Helper for Art. 2(6). -/
theorem requestDeadline_ge (hol : List Date) :
    (Reg1182_71.Period.years 2).lastDay application859 ≤ (requestDeadline hol).toDays := by
  unfold requestDeadline Reg1182_71.periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact Reg1182_71.lastDay_le_periodEnd hol application859 (.years 2)

/-- Art. 2(6): timeliness is monotone: a request lodged earlier than a timely one is timely. -/
theorem timely_mono (hol : List Date) (r s : Request) (hrs : r.lodged.toDays ≤ s.lodged.toDays)
    (hs : s.timely hol = true) : r.timely hol = true := by
  simp only [Request.timely, decide_eq_true_eq] at *
  omega

end EuLaw.Social.ThirdCountryNationalsSS
