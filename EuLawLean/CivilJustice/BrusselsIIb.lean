import EuLawLean.CivilJustice.LisPendens
import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU) 2019/1111 (Brussels IIb)

Council Regulation (EU) 2019/1111 of 25 June 2019 on jurisdiction, the recognition and
enforcement of decisions in matrimonial matters and the matters of parental responsibility, and
on international child abduction (recast) (OJ L 178, 2.7.2019, p. 1).

ELI: <https://eur-lex.europa.eu/eli/reg/2019/1111/oj>. Version used: the original text
(CELEX 32019R1111), retrieved from CELLAR on 11 December 2026. CELLAR records no amending act
and no corrigendum. Recitals 95 and 96 were read: Ireland takes part (Protocol No 21) and
Denmark is not bound (Protocol No 22). Pending proposals were not checked against their text;
none is modelled.

## Checked figures and rules

* Art. 1: divorce, legal separation, marriage annulment and parental responsibility
  (Art. 1(2)(a) to (e), a list "in particular"); exclusions of Art. 1(4)(a) to (g).
* Art. 2(2)(6): a child is any person below 18; Art. 22: the return procedure covers children
  under 16. Art. 2(2)(11): wrongful removal or retention. Art. 2(3): domicile replaces nationality
  for Ireland in Arts. 3 and 6 (the United Kingdom has left the Union).
* Art. 3: the seven grounds of jurisdiction in matrimonial matters: (a)(i) to (iv) habitual
  residence, (a)(v) the applicant's habitual residence after at least a year of residence,
  (a)(vi) after at least six months if the applicant is a national of the forum State, and
  (b) common nationality.
* Arts. 4 and 5: counterclaim and conversion of legal separation into divorce.
* Art. 6: residual jurisdiction under national law only if no Member State has jurisdiction
  under Arts. 3 to 5, and a respondent habitually resident in, or a national of, a Member State
  may be sued in another Member State only under Arts. 3 to 5.
* Art. 7: habitual residence of the child when the court is seised, subject to Arts. 8 to 10.
* Art. 8: after a lawful move, the former State retains jurisdiction for three months to modify
  its own access decision while the holder of access rights still lives there, unless that
  holder accepted the new courts' jurisdiction (Art. 8(2)).
* Art. 9: after a wrongful removal or retention, the State of origin retains jurisdiction until
  the child has a new habitual residence in another Member State and either every holder of
  custody rights acquiesced, or the child has resided there for at least one year after the
  holder knew or should have known of the whereabouts, is settled, and one of (i) to (v) holds.
* Art. 10: choice of court: substantial connection, agreement or express acceptance of all
  holders, best interests; acceptance in the proceedings (Art. 10(1)(b)(ii)) is exclusive
  (Art. 10(4)).
* Art. 11: presence of the child where the habitual residence cannot be established, and for
  refugee and displaced children, when Art. 10 gives no jurisdiction. Art. 14: residual
  jurisdiction where no Member State has jurisdiction under Arts. 7 to 11.
* Art. 12: transfer: the other court may accept within six weeks; the first court continues if
  it has no acceptance within seven weeks; Art. 12(4) particular connection; Art. 12(5) no
  transfer of an exclusive Art. 10 jurisdiction. Art. 13(2): six weeks for the requested court.
* Art. 15: provisional measures where the child or its property is present.
* Art. 20: lis pendens: matrimonial proceedings between the same parties, parental
  responsibility proceedings on the same child and cause of action, except jurisdiction based
  solely on Art. 15; priority of a court with exclusive Art. 10 jurisdiction (Art. 20(4), (5)).
* Art. 22: return under the 1980 Hague Convention of a child under 16. Art. 23(2): receipt
  acknowledged within five working days. Art. 24(2), (3): six weeks per instance, except where
  exceptional circumstances make it impossible (recital 42 repeats it for every instance).
* Art. 28(2): after six weeks without enforcement, a statement of reasons may be requested.
* Art. 29(3), (5): transmission within one month; seising of the State of origin within three
  months of notification of the non-return decision.
* Arts. 30 and 34: recognition without any special procedure and enforcement without any
  declaration of enforceability; Art. 35(1): copy of the decision and Art. 36 certificate.
* Art. 38: the four mandatory grounds for refusing recognition in matrimonial matters.
* Art. 39(1): the six mandatory grounds in matters of parental responsibility; Art. 39(2): the
  discretionary ground of the child not heard, with its two exceptions. Art. 41: enforcement is
  refused on the Art. 39 grounds.
* Arts. 42, 43 and 50: certified access decisions and Art. 29(6) return decisions: recognition
  refused only for irreconcilability with a later decision.
* Art. 68: grounds for refusing authentic instruments and agreements.
* Arts. 69 to 71: no review of the jurisdiction of the court of origin, no public policy test on
  jurisdiction, no refusal because the forum's law would not allow divorce, no review as to
  substance.
* Art. 100: proceedings instituted, instruments drawn up or registered and agreements
  registered on or after 1 August 2022; Regulation (EC) No 2201/2003 for earlier ones.
* Art. 105: entry into force on the twentieth day after publication (22 July 2019);
  application from 1 August 2022, Arts. 92, 93 and 103 from 22 July 2019.

## Case law (operative part read on CELLAR)

* C-395/23 (6 March 2025): a judicial authorisation, sought on behalf of a minor habitually
  resident in a Member State, to sell shares owned by the minor in immovable property situated
  in another Member State is a protection measure relating to the child's property
  (Art. 1(1)(b) and 1(2)(e)), so the courts of the Member State of habitual residence have
  jurisdiction under Art. 7(1).

## Assumptions

* "Member State" means a Member State bound by the Regulation: all except Denmark.
* Habitual residence, nationality, settlement, acquiescence, best interests, public policy,
  irreconcilability and the other qualitative findings are inputs.
* Residence periods (Art. 3(a)(v), (vi) and the year of Art. 9(b)) are counted in calendar
  months from the first day of residence (or of knowledge) under Art. 3(2)(c) of Regulation
  1182/71 (`Period.lastDay`), without extension to a working day: they are durations of fact,
  met on the anniversary date. Time limits for an act (seising under Art. 8, lodging under
  Art. 9(b)(i), decisions under Arts. 12, 13 and 24, Arts. 28(2) and 29) end at
  `periodEnd`, which applies Art. 3(4) and (5) of Regulation 1182/71.
* Art. 8: the former State's courts must be seised by the end of the three-month period, and
  while they retain jurisdiction the new State's courts have no Art. 7 jurisdiction to modify
  that access decision. Art. 9: while the State of origin retains jurisdiction, the new State
  has no Art. 7 jurisdiction.
* Art. 9 is applied literally: retention ends only when the child acquires a habitual residence
  in another Member State bound by the Regulation, so a move to a third State or to Denmark
  leaves the State of origin's jurisdiction in place. This was not checked against case law.
* Art. 9(b)(i): the condition holds if no return application was lodged by the end of the year
  after knowledge; (ii) to (v) are inputs.
* Art. 10(1)(a) lists connections "in particular": other substantial connections are an input.
* Art. 41: enforcement is refused when recognition must be refused under Art. 39(1), and may be
  refused when the discretionary ground of Art. 39(2) applies.
* Art. 100: the relevant date (proceedings instituted, instrument drawn up or registered,
  agreement registered) is an input; for agreements Art. 100(2) refers to the date they became
  enforceable, assumed not to precede their registration.
-/

namespace EuLaw.CivilJustice.BrusselsIIb

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.CivilJustice.BrusselsIa (Country Seisure)
open EuLaw.CivilJustice.BrusselsIa.Country

/-! ## Member States bound (recitals 95 and 96) -/

/-- Recitals 95 and 96: the Member States bound by the Regulation, all except Denmark. -/
def bound (c : Country) : Bool := c.isMS && c != DK

/-- Recitals 95 and 96: the list of the Member States bound (26 States). -/
def boundStates : List Country :=
  [AT, BE, BG, HR, CY, CZ, EE, FI, FR, DE, EL, HU, IE, IT, LV, .LT, LU, MT, NL, PL, PT, RO, SK,
    SI, ES, SE]

/-- Recitals 95 and 96: `boundStates` lists exactly the Member States bound. -/
theorem mem_boundStates (c : Country) : bound c = true ↔ c ∈ boundStates := by
  cases c <;> decide

/-! ## Application in time (Arts. 100 and 105) -/

/-- Art. 105(1): publication in OJ L 178 of 2 July 2019. -/
def published : Date := ⟨2019, 7, 2⟩

/-- Art. 105(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := published.addDays 20

/-- Arts. 100(1) and 105(2): the date of application, 1 August 2022. -/
def applicationDate : Date := ⟨2022, 8, 1⟩

/-- Art. 105(2): Arts. 92, 93 and 103 apply from 22 July 2019, the others from 1 August 2022. -/
def appliesFrom (art : Nat) : Date :=
  if art = 92 ∨ art = 93 ∨ art = 103 then ⟨2019, 7, 22⟩ else applicationDate

/-- Art. 100: the instrument governing proceedings, authentic instruments and agreements. -/
inductive Regime where
  /-- Regulation (EU) 2019/1111. -/
  | brusselsIIb
  /-- Regulation (EC) No 2201/2003 (Art. 100(2)). -/
  | reg2201_2003
  deriving DecidableEq, Repr

/-- Art. 100: the regime by the date the proceedings were instituted, the authentic instrument
    formally drawn up or registered, or the agreement registered. -/
def regime (d : Date) : Regime :=
  if applicationDate ≤ d then .brusselsIIb else .reg2201_2003

/-- Art. 100(1): proceedings instituted on or after 1 August 2022 stay under this Regulation. -/
theorem regime_mono {a b : Date} (h : a ≤ b) (ha : regime a = .brusselsIIb) :
    regime b = .brusselsIIb := by
  unfold regime at *
  by_cases ha' : applicationDate ≤ a
  · have hb : applicationDate ≤ b :=
      Nat.le_trans (ha' : applicationDate.toDays ≤ a.toDays) (h : a.toDays ≤ b.toDays)
    simp only [hb, ↓reduceIte]
  · simp [ha'] at ha

/-- Art. 100(2): proceedings instituted before 1 August 2022 remain under Regulation 2201/2003. -/
theorem regime_old_iff (d : Date) : regime d = .reg2201_2003 ↔ d < applicationDate := by
  unfold regime
  by_cases h : applicationDate ≤ d
  · have : ¬ d.toDays < applicationDate.toDays := Nat.not_lt.2 h
    constructor
    · intro e; simp [h] at e
    · intro e; exact absurd e this
  · have : d.toDays < applicationDate.toDays := Nat.lt_of_not_le h
    constructor
    · intro _; exact this
    · intro _; simp [h]

/-! ## Scope (Art. 1) and definitions (Art. 2) -/

/-- Art. 1(2)(a) to (e): kinds of matters of parental responsibility (a list "in particular"). -/
inductive PRKind where
  /-- Art. 1(2)(a): rights of custody and rights of access. -/
  | custodyAccess
  /-- Art. 1(2)(b): guardianship, curatorship and similar institutions. -/
  | guardianship
  /-- Art. 1(2)(c): a person or body having charge of, representing or assisting the child. -/
  | personInCharge
  /-- Art. 1(2)(d): placement in institutional or foster care. -/
  | placement
  /-- Art. 1(2)(e): administration, conservation or disposal of the child's property. -/
  | propertyProtection
  /-- Art. 1(1)(b): other attribution, exercise, delegation, restriction or termination. -/
  | otherPR
  deriving DecidableEq, Repr

/-- Art. 1(1) and 1(4): the subject matter of the proceedings. -/
inductive Matter where
  /-- Art. 1(1)(a). -/
  | divorce
  /-- Art. 1(1)(a). -/
  | legalSeparation
  /-- Art. 1(1)(a). -/
  | annulment
  /-- Art. 1(1)(b) and 1(2). -/
  | parentalResponsibility (k : PRKind)
  /-- Art. 1(4)(a): establishing or contesting a parent-child relationship. -/
  | parentage
  /-- Art. 1(4)(b): adoption and related measures. -/
  | adoption
  /-- Art. 1(4)(c): the name and forenames of a child. -/
  | childName
  /-- Art. 1(4)(d): emancipation. -/
  | emancipation
  /-- Art. 1(4)(e): maintenance obligations. -/
  | maintenance
  /-- Art. 1(4)(f): trusts or succession. -/
  | trustsOrSuccession
  /-- Art. 1(4)(g): measures taken as a result of criminal offences committed by children. -/
  | juvenileOffenceMeasure
  /-- Any other matter not listed in Art. 1(1), for instance matrimonial property. -/
  | notListed
  deriving DecidableEq, Repr

/-- Art. 1(1)(a): matrimonial matters. -/
def Matter.isMatrimonial : Matter → Bool
  | .divorce | .legalSeparation | .annulment => true
  | _ => false

/-- Art. 1(1)(b): matters of parental responsibility. -/
def Matter.isPR : Matter → Bool
  | .parentalResponsibility _ => true
  | _ => false

/-- Art. 1(1) and 1(4): the matters within the scope of the Regulation. -/
def Matter.inScope (m : Matter) : Bool := m.isMatrimonial || m.isPR

/-- Art. 1(4): the excluded matters are outside the scope. -/
theorem excluded_not_inScope :
    ∀ m ∈ [Matter.parentage, .adoption, .childName, .emancipation, .maintenance,
      .trustsOrSuccession, .juvenileOffenceMeasure], m.inScope = false := by
  decide

/-- Art. 1(2)(e), as read in C-395/23: measures on the child's property are parental
    responsibility. -/
theorem propertyProtection_inScope : (Matter.parentalResponsibility .propertyProtection).inScope
    = true := rfl

/-- Art. 2(2)(6): a child is any person below the age of 18 years. -/
def isChild (age : Nat) : Bool := age < 18

/-- Art. 22: the return procedure of Chapter III covers children under 16 years. -/
def returnProcedureAge (age : Nat) : Bool := age < 16

/-- Arts. 2(2)(6) and 22: every child covered by the return procedure is a child. -/
theorem returnProcedure_child (age : Nat) (h : returnProcedureAge age = true) :
    isChild age = true := by
  simp only [returnProcedureAge, isChild, decide_eq_true_eq] at *
  omega

/-- Art. 2(2)(11): a removal or retention is wrongful if it breaches rights of custody under
    the law of the State of habitual residence immediately before, and those rights were
    actually exercised or would have been but for the removal or retention. -/
def wrongful (breachOfCustody exercisedOrWouldHaveBeen : Bool) : Bool :=
  breachOfCustody && exercisedOrWouldHaveBeen

/-! ## Matrimonial matters (Arts. 3 to 6) -/

/-- A spouse, for Arts. 3 and 6. -/
structure Spouse where
  /-- State of habitual residence. -/
  habitualResidence : Country
  /-- First day of residence in the State of habitual residence. -/
  residentSince : Date
  /-- Nationalities. -/
  nationalities : List Country
  /-- Art. 2(3): domicile in Ireland, which replaces nationality for Ireland. -/
  irishDomicile : Bool := false
  deriving Repr

/-- Arts. 2(3), 3 and 6: the connection by nationality with State `f` (domicile for Ireland). -/
def Spouse.national (s : Spouse) (f : Country) : Bool :=
  if f == IE then s.irishDomicile else s.nationalities.contains f

/-- Arts. 3 and 6: facts of a divorce, legal separation or annulment application. -/
structure DivorceCase where
  /-- The applicant spouse (either spouse for a joint application). -/
  applicant : Spouse
  /-- The respondent spouse. -/
  respondent : Spouse
  /-- Art. 3(a)(iv): joint application. -/
  joint : Bool := false
  /-- Art. 3(a)(ii): the State where the spouses were last habitually resident together. -/
  lastCommonResidence : Option Country := none
  /-- Art. 3(a)(ii): one of the spouses still resides there. -/
  oneStillResides : Bool := false
  /-- The date the application was made. -/
  filed : Date
  deriving Repr

/-- Art. 3: the grounds of jurisdiction in matrimonial matters. -/
inductive Art3Ground where
  /-- Art. 3(a)(i): both spouses habitually resident. -/
  | bothResident
  /-- Art. 3(a)(ii): last common habitual residence, one spouse still resides there. -/
  | lastCommonResidence
  /-- Art. 3(a)(iii): habitual residence of the respondent. -/
  | respondentResident
  /-- Art. 3(a)(iv): joint application, habitual residence of either spouse. -/
  | jointEither
  /-- Art. 3(a)(v): the applicant's habitual residence after at least a year of residence. -/
  | applicantOneYear
  /-- Art. 3(a)(vi): the applicant's habitual residence after at least six months of residence,
      as a national of that State. -/
  | applicantSixMonthsNational
  /-- Art. 3(b): nationality of both spouses. -/
  | commonNationality
  deriving DecidableEq, Repr

/-- Art. 3: every ground. -/
def Art3Ground.all : List Art3Ground :=
  [.bothResident, .lastCommonResidence, .respondentResident, .jointEither, .applicantOneYear,
    .applicantSixMonthsNational, .commonNationality]

/-- Helper for Art. 3: `Art3Ground.all` is complete. -/
theorem Art3Ground.mem_all (g : Art3Ground) : g ∈ Art3Ground.all := by
  cases g <;> decide

/-- Art. 3(a)(v), (vi): the applicant has resided in `f` for at least `months` months
    immediately before the application. -/
def DivorceCase.residedMonths (c : DivorceCase) (f : Country) (months : Nat) : Bool :=
  c.applicant.habitualResidence == f &&
    decide ((Period.months months).lastDay c.applicant.residentSince ≤ c.filed.toDays)

/-- Art. 3: whether a ground gives jurisdiction to the courts of State `f`. -/
def Art3Ground.holds (c : DivorceCase) (f : Country) : Art3Ground → Bool
  | .bothResident =>
      c.applicant.habitualResidence == f && c.respondent.habitualResidence == f
  | .lastCommonResidence => c.lastCommonResidence == some f && c.oneStillResides
  | .respondentResident => c.respondent.habitualResidence == f
  | .jointEither =>
      c.joint && (c.applicant.habitualResidence == f || c.respondent.habitualResidence == f)
  | .applicantOneYear => c.residedMonths f 12
  | .applicantSixMonthsNational => c.residedMonths f 6 && c.applicant.national f
  | .commonNationality => c.applicant.national f && c.respondent.national f

/-- Art. 3: the grounds giving jurisdiction to the courts of Member State `f`. -/
def art3Grounds (c : DivorceCase) (f : Country) : List Art3Ground :=
  Art3Ground.all.filter (fun g => bound f && g.holds c f)

/-- Art. 3: the courts of `f` have jurisdiction on at least one ground. -/
def hasArt3 (c : DivorceCase) (f : Country) : Bool :=
  bound f && Art3Ground.all.any (fun g => g.holds c f)

/-- Art. 3: the Member States whose courts have jurisdiction. -/
def art3States (c : DivorceCase) : List Country := boundStates.filter (hasArt3 c)

/-- Art. 3: a ground applies exactly when the forum is bound and the ground holds. -/
theorem mem_art3Grounds (c : DivorceCase) (f : Country) (g : Art3Ground) :
    g ∈ art3Grounds c f ↔ bound f = true ∧ g.holds c f = true := by
  simp [art3Grounds, List.mem_filter, Art3Ground.mem_all g]

/-- Art. 3(a)(vi): the six-month ground requires the applicant to be a national of the forum
    State (for Ireland, domiciled there, Art. 2(3)). -/
theorem sixMonths_requires_nationality (c : DivorceCase) (f : Country)
    (h : Art3Ground.applicantSixMonthsNational ∈ art3Grounds c f) :
    c.applicant.national f = true := by
  have h' := (mem_art3Grounds c f _).1 h
  cases hn : c.applicant.national f
  · simp [Art3Ground.holds, hn] at h'
  · rfl

/-- Art. 3(a)(vi): outside Ireland, the forum State must be one of the applicant's
    nationalities. -/
theorem sixMonths_requires_forum_nationality (c : DivorceCase) (f : Country) (hf : f ≠ IE)
    (h : Art3Ground.applicantSixMonthsNational ∈ art3Grounds c f) :
    f ∈ c.applicant.nationalities := by
  have := sixMonths_requires_nationality c f h
  simpa [Spouse.national, hf] using this

/-- Helper for Art. 3(a)(v), (vi): adding more months never gives an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).toDays ≤ (d.addMonths n).toDays := by
  rcases Nat.lt_or_eq_of_le h with h | h
  · apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
    obtain ⟨_, _, _, _, h5⟩ := hd
    have h31 := daysInMonth_le d.year d.month
    simp only [Date.addMonths, Date.key]
    have hi : d.year * 12 + (d.month - 1) + m < d.year * 12 + (d.month - 1) + n := by omega
    generalize d.year * 12 + (d.month - 1) + m = ia at *
    generalize d.year * 12 + (d.month - 1) + n = ib at *
    have := Nat.min_le_left d.day (daysInMonth (ia / 12) (ia % 12 + 1))
    omega
  · subst h; exact Nat.le_refl _

/-- Art. 3(a)(v), (vi): a longer residence requirement implies a shorter one. -/
theorem residedMonths_mono (c : DivorceCase) (f : Country) (hv : c.applicant.residentSince.Valid)
    {m n : Nat} (hmn : m ≤ n) (h : c.residedMonths f n = true) : c.residedMonths f m = true := by
  unfold DivorceCase.residedMonths at *
  rw [Bool.and_eq_true] at h ⊢
  refine ⟨h.1, ?_⟩
  have h2 := of_decide_eq_true h.2
  apply decide_eq_true
  simp only [Period.lastDay] at h2 ⊢
  exact Nat.le_trans (addMonths_le_addMonths hv hmn) h2

/-- Art. 3(a)(v), (vi): a national who meets the one-year ground also meets the six-month
    ground, so Art. 3(a)(vi) only matters for nationals with six to twelve months of
    residence. -/
theorem oneYear_national_sixMonths (c : DivorceCase) (f : Country)
    (hv : c.applicant.residentSince.Valid) (hn : c.applicant.national f = true)
    (h : Art3Ground.applicantOneYear ∈ art3Grounds c f) :
    Art3Ground.applicantSixMonthsNational ∈ art3Grounds c f := by
  have h' := (mem_art3Grounds c f _).1 h
  refine (mem_art3Grounds c f _).2 ⟨h'.1, ?_⟩
  have h6 := residedMonths_mono c f hv (show 6 ≤ 12 by decide) h'.2
  simp [Art3Ground.holds, h6, hn]

/-- Art. 3(a)(iii): the courts of the respondent's habitual residence in a Member State have
    jurisdiction. -/
theorem hasArt3_respondent (c : DivorceCase) (h : bound c.respondent.habitualResidence = true) :
    hasArt3 c c.respondent.habitualResidence = true := by
  simp [hasArt3, h, Art3Ground.all, Art3Ground.holds]

/-- Art. 4: the court seised under Art. 3 also hears a counterclaim within the scope. -/
def counterclaimJurisdiction (pendingUnderArt3 : Bool) (counterclaim : Matter) : Bool :=
  pendingUnderArt3 && counterclaim.inScope

/-- Art. 5: the court that granted a legal separation may convert it into a divorce, if its
    law so provides. -/
def conversionJurisdiction (gaveLegalSeparation lawProvides : Bool) : Bool :=
  gaveLegalSeparation && lawProvides

/-- Art. 6(1), (2): national rules of jurisdiction may be used in `f` only if no Member State
    has jurisdiction under Art. 3, and the respondent is neither habitually resident in nor a
    national of another Member State. -/
def residualDivorce (c : DivorceCase) (f : Country) : Bool :=
  bound f && (art3States c).isEmpty &&
    !(bound c.respondent.habitualResidence && c.respondent.habitualResidence != f) &&
    boundStates.all (fun x => !c.respondent.national x || x == f)

/-- Arts. 3(a)(iii) and 6: a respondent habitually resident in a Member State is never sued
    under national rules of jurisdiction. -/
theorem residual_excluded_of_respondent_resident (c : DivorceCase) (f : Country)
    (h : bound c.respondent.habitualResidence = true) : residualDivorce c f = false := by
  have hm : c.respondent.habitualResidence ∈ art3States c := by
    simp only [art3States, List.mem_filter]
    exact ⟨(mem_boundStates _).1 h, hasArt3_respondent c h⟩
  have hne : (art3States c).isEmpty = false := by
    cases hl : art3States c with
    | nil => rw [hl] at hm; simp at hm
    | cons _ _ => rfl
  simp [residualDivorce, hne]

/-! ## Parental responsibility (Arts. 7 to 15) -/

/-- Arts. 7 to 11 and 15: facts on the child when the court is seised. -/
structure Child where
  /-- Habitual residence; `none` if it cannot be established (Art. 11(1)). -/
  habitualResidence : Option Country
  /-- State where the child is present (Arts. 11 and 15). -/
  present : Country
  /-- Nationalities (Arts. 10(1)(a)(iii) and 12(4)(c)). -/
  nationalities : List Country := []
  /-- Art. 11(2): refugee child or child internationally displaced by disturbances. -/
  displaced : Bool := false
  deriving Repr

/-- Art. 8: a lawful move of the child, and proceedings to modify an access decision. -/
structure AccessMove where
  /-- The State of the child's former habitual residence. -/
  former : Country
  /-- The date of the move. -/
  movedOn : Date
  /-- Art. 8(1): the move was lawful. -/
  lawful : Bool
  /-- Art. 8(1): the proceedings seek to modify a decision on access rights given in the
      former State before the move. -/
  modifiesAccessDecision : Bool
  /-- Art. 8(1): the holder of access rights still habitually resides in the former State. -/
  holderStillResident : Bool
  /-- Art. 8(2): the holder accepted the new courts' jurisdiction by participating without
      contesting it. -/
  holderAcceptedNewCourts : Bool := false
  deriving Repr

/-- Art. 9: a wrongful removal or retention. -/
structure Abduction where
  /-- The State of habitual residence immediately before the removal or retention. -/
  origin : Country
  /-- Art. 9(a): every holder of rights of custody acquiesced. -/
  allAcquiesced : Bool := false
  /-- Art. 9(b): the day the holder had or should have had knowledge of the whereabouts. -/
  knowledge : Date
  /-- Art. 9(b): the child is settled in the new environment. -/
  settled : Bool := false
  /-- Art. 9(b)(i): the day a return application was lodged, if any. -/
  returnApplication : Option Date := none
  /-- Art. 9(b)(ii): application withdrawn and no new one within the time limit of (i). -/
  withdrawnNoNew : Bool := false
  /-- Art. 9(b)(iii): return refused on grounds other than Art. 13(1)(b) or 13(2) of the 1980
      Hague Convention, no longer subject to ordinary appeal. -/
  refusedOtherGroundsFinal : Bool := false
  /-- Art. 9(b)(iv): no court seised as referred to in Art. 29(3) and (5) in the State of
      origin. -/
  noCourtSeisedArt29 : Bool := false
  /-- Art. 9(b)(v): a custody decision not entailing return given in the State of origin. -/
  custodyWithoutReturn : Bool := false
  deriving Repr

/-- Art. 10(1)(b): agreement or express acceptance. -/
inductive ChoiceMode where
  /-- Art. 10(1)(b)(i): agreed freely, at the latest when the court is seised. -/
  | agreement
  /-- Art. 10(1)(b)(ii): expressly accepted in the course of the proceedings. -/
  | acceptance
  deriving DecidableEq, Repr

/-- Art. 10: a choice of the courts of a Member State. -/
structure Choice where
  /-- The chosen State. -/
  state : Country
  /-- Art. 10(1)(b)(i) or (ii). -/
  mode : ChoiceMode
  /-- Art. 10(1)(a)(i): a holder of parental responsibility is habitually resident there. -/
  holderResident : Bool := false
  /-- Art. 10(1)(a)(ii): former habitual residence of the child. -/
  formerResidence : Bool := false
  /-- Art. 10(1)(a): any other substantial connection ("in particular"). -/
  otherConnection : Bool := false
  /-- Art. 10(1)(b): the parties and every other holder of parental responsibility. -/
  allHolders : Bool
  /-- Art. 10(1)(b)(i) and 10(2): in writing, dated and signed (or in the court record),
      at the latest when the court is seised. -/
  formAndTiming : Bool := false
  /-- Art. 10(1)(b)(ii): the court ensured the parties were informed of their right not to
      accept. -/
  informed : Bool := false
  /-- Art. 10(1)(c): in the best interests of the child. -/
  bestInterests : Bool
  deriving Repr

/-- Arts. 7 to 11 and 14: facts of proceedings in matters of parental responsibility. -/
structure PRCase where
  /-- The child. -/
  child : Child
  /-- The day the court is seised (Art. 17). -/
  seised : Date
  /-- Art. 8. -/
  accessMove : Option AccessMove := none
  /-- Art. 9. -/
  abduction : Option Abduction := none
  /-- Art. 10. -/
  choice : Option Choice := none
  deriving Repr

/-- Art. 10(1): the conditions of a valid choice of court. -/
def Choice.valid (ch : Choice) (child : Child) : Bool :=
  bound ch.state &&
    (ch.holderResident || ch.formerResidence || child.nationalities.contains ch.state ||
      ch.otherConnection) &&
    ch.allHolders &&
    (match ch.mode with
      | .agreement => ch.formAndTiming
      | .acceptance => ch.informed) &&
    ch.bestInterests

/-- Art. 10(4): jurisdiction by acceptance in the proceedings is exclusive. -/
def Choice.exclusive (ch : Choice) (child : Child) : Bool :=
  ch.valid child &&
    (match ch.mode with
      | .agreement => false
      | .acceptance => true)

/-- Art. 8(1), (2): the former State retains jurisdiction; `hol` are its public holidays. -/
def AccessMove.retains (m : AccessMove) (hol : List Date) (seised : Date) : Bool :=
  m.lawful && m.modifiesAccessDecision && m.holderStillResident && !m.holderAcceptedNewCourts &&
    decide (seised.toDays ≤ periodEnd hol m.movedOn (.months 3))

/-- Art. 9(b)(i): no return application within one year after knowledge. -/
def Abduction.noApplicationWithinYear (a : Abduction) (hol : List Date) : Bool :=
  match a.returnApplication with
  | none => true
  | some d => decide (periodEnd hol a.knowledge (.years 1) < d.toDays)

/-- Art. 9: the child has acquired a habitual residence in another Member State. -/
def acquiredNewResidence (child : Child) (a : Abduction) : Bool :=
  match child.habitualResidence with
  | some h => h != a.origin && bound h
  | none => false

/-- Art. 9(b): one year of residence after knowledge, settlement, and one of (i) to (v). -/
def Abduction.yearSettled (a : Abduction) (hol : List Date) (seised : Date) : Bool :=
  a.settled && decide ((Period.years 1).lastDay a.knowledge ≤ seised.toDays) &&
    (a.noApplicationWithinYear hol || a.withdrawnNoNew || a.refusedOtherGroundsFinal ||
      a.noCourtSeisedArt29 || a.custodyWithoutReturn)

/-- Art. 9: the State of origin retains jurisdiction until a new habitual residence is acquired
    and (a) or (b) is met. -/
def Abduction.retains (a : Abduction) (hol : List Date) (c : PRCase) : Bool :=
  !(acquiredNewResidence c.child a && (a.allAcquiesced || a.yearSettled hol c.seised))

/-- Art. 10(4): the State with exclusive jurisdiction by acceptance, if any. -/
def PRCase.exclusiveForum (c : PRCase) : Option Country :=
  match c.choice with
  | some ch => if ch.exclusive c.child then some ch.state else none
  | none => none

/-- Art. 8: the new State's Art. 7 jurisdiction is displaced while the former State retains
    jurisdiction. -/
def PRCase.blockedBy8 (c : PRCase) (hol : List Date) (f : Country) : Bool :=
  match c.accessMove with
  | some m => m.retains hol c.seised && m.former != f
  | none => false

/-- Art. 9: the new State's Art. 7 jurisdiction is displaced while the State of origin retains
    jurisdiction. -/
def PRCase.blockedBy9 (c : PRCase) (hol : List Date) (f : Country) : Bool :=
  match c.abduction with
  | some a => a.retains hol c && a.origin != f
  | none => false

/-- Art. 7(1), subject to Arts. 8 and 9 (Art. 7(2)): habitual residence of the child. -/
def PRCase.art7 (c : PRCase) (hol : List Date) (f : Country) : Bool :=
  c.child.habitualResidence == some f && !c.blockedBy8 hol f && !c.blockedBy9 hol f

/-- Art. 8(1): continuing jurisdiction of the former State. -/
def PRCase.art8 (c : PRCase) (hol : List Date) (f : Country) : Bool :=
  match c.accessMove with
  | some m => m.former == f && m.retains hol c.seised
  | none => false

/-- Art. 9: retained jurisdiction of the State of origin. -/
def PRCase.art9 (c : PRCase) (hol : List Date) (f : Country) : Bool :=
  match c.abduction with
  | some a => a.origin == f && a.retains hol c
  | none => false

/-- Art. 10(1): jurisdiction by choice. -/
def PRCase.art10 (c : PRCase) (f : Country) : Bool :=
  match c.choice with
  | some ch => ch.state == f && ch.valid c.child
  | none => false

/-- Art. 11: presence of the child, where the habitual residence cannot be established (or the
    child is a refugee or displaced) and Art. 10 gives no jurisdiction. -/
def PRCase.art11 (c : PRCase) (f : Country) : Bool :=
  c.child.present == f && (c.child.habitualResidence.isNone || c.child.displaced) &&
    (match c.choice with
      | some ch => !ch.valid c.child
      | none => true)

/-- Arts. 7 to 11: the bases of jurisdiction. -/
inductive PRBase where
  /-- Art. 7. -/
  | art7
  /-- Art. 8. -/
  | art8
  /-- Art. 9. -/
  | art9
  /-- Art. 10. -/
  | art10
  /-- Art. 11. -/
  | art11
  deriving DecidableEq, Repr

/-- Arts. 7 to 11, without Art. 10(4): the bases for the courts of `f`. -/
def PRCase.coreBases (c : PRCase) (hol : List Date) (f : Country) : List PRBase :=
  (if c.art7 hol f then [.art7] else []) ++ (if c.art8 hol f then [.art8] else []) ++
    (if c.art9 hol f then [.art9] else []) ++ (if c.art10 f then [.art10] else []) ++
    (if c.art11 f then [.art11] else [])

/-- Arts. 7 to 11 and 10(4): the bases of jurisdiction of the courts of Member State `f`. -/
def PRCase.bases (c : PRCase) (hol : List Date) (f : Country) : List PRBase :=
  match c.exclusiveForum with
  | some s => if bound f && s == f then [.art10] else []
  | none => if bound f then c.coreBases hol f else []

/-- Art. 14: national rules apply where no Member State has jurisdiction under Arts. 7 to 11. -/
def PRCase.residual (c : PRCase) (hol : List Date) : Bool :=
  boundStates.all (fun f => (c.bases hol f).isEmpty)

/-- Art. 10(4): with an exclusive acceptance, only the chosen State has jurisdiction. -/
theorem exclusive_unique (c : PRCase) (hol : List Date) (s f : Country)
    (hs : c.exclusiveForum = some s) (hne : c.bases hol f ≠ []) : f = s := by
  cases hfb : (bound f && s == f)
  · simp [PRCase.bases, hs, hfb] at hne
  · simp at hfb
    exact hfb.2.symm

/-- Art. 9: while the State of origin retains jurisdiction, no other State has Art. 7
    jurisdiction. -/
theorem art9_blocks_art7 (c : PRCase) (hol : List Date) (a : Abduction)
    (ha : c.abduction = some a) (hr : a.retains hol c = true) (f : Country) (hf : f ≠ a.origin) :
    c.art7 hol f = false := by
  have hne : (a.origin != f) = true := bne_iff_ne.2 (Ne.symm hf)
  simp [PRCase.art7, PRCase.blockedBy9, ha, hr, hne]

/-- Art. 8(1): while the former State retains jurisdiction, the new State has no Art. 7
    jurisdiction to modify the access decision. -/
theorem art8_blocks_art7 (c : PRCase) (hol : List Date) (m : AccessMove)
    (hm : c.accessMove = some m) (hr : m.retains hol c.seised = true) (f : Country)
    (hf : f ≠ m.former) : c.art7 hol f = false := by
  have hne : (m.former != f) = true := bne_iff_ne.2 (Ne.symm hf)
  simp [PRCase.art7, PRCase.blockedBy8, hm, hr, hne]

/-- Art. 8(1): only a lawful move keeps the former State's jurisdiction. -/
theorem art8_requires_lawful (m : AccessMove) (hol : List Date) (d : Date)
    (h : m.lawful = false) : m.retains hol d = false := by
  simp [AccessMove.retains, h]

/-- Art. 8(2): participation without contesting jurisdiction ends the former State's
    jurisdiction. -/
theorem art8_acceptance_ends (m : AccessMove) (hol : List Date) (d : Date)
    (h : m.holderAcceptedNewCourts = true) : m.retains hol d = false := by
  simp [AccessMove.retains, h]

/-- Art. 8(1): after the three months the former State no longer has jurisdiction. -/
theorem art8_expires (m : AccessMove) (hol : List Date) (d : Date)
    (h : periodEnd hol m.movedOn (.months 3) < d.toDays) : m.retains hol d = false := by
  have : decide (d.toDays ≤ periodEnd hol m.movedOn (.months 3)) = false :=
    decide_eq_false (by omega)
  simp [AccessMove.retains, this]

/-- Art. 8(1): the period lasts at least until the same date three months after the move. -/
theorem art8_three_months (m : AccessMove) (hol : List Date) :
    (m.movedOn.addMonths 3).toDays ≤ periodEnd hol m.movedOn (.months 3) :=
  lastDay_le_periodEnd hol m.movedOn (.months 3)

/-- Art. 9(a): acquiescence of every holder ends the retained jurisdiction once the child has a
    new habitual residence. -/
theorem art9_acquiescence_ends (a : Abduction) (hol : List Date) (c : PRCase)
    (hn : acquiredNewResidence c.child a = true) (hq : a.allAcquiesced = true) :
    a.retains hol c = false := by
  simp [Abduction.retains, hn, hq]

/-- Art. 9(b): without acquiescence, the State of origin retains jurisdiction during the first
    year after knowledge of the whereabouts, however settled the child is. -/
theorem art9_retains_first_year (a : Abduction) (hol : List Date) (c : PRCase)
    (hq : a.allAcquiesced = false)
    (hy : c.seised.toDays < (Period.years 1).lastDay a.knowledge) : a.retains hol c = true := by
  have : decide ((Period.years 1).lastDay a.knowledge ≤ c.seised.toDays) = false :=
    decide_eq_false (by omega)
  simp [Abduction.retains, Abduction.yearSettled, hq, this]

/-- Art. 9: the State of origin keeps jurisdiction while the child has no habitual residence in
    another Member State. -/
theorem art9_retains_without_new_residence (a : Abduction) (hol : List Date) (c : PRCase)
    (hn : acquiredNewResidence c.child a = false) : a.retains hol c = true := by
  simp [Abduction.retains, hn]

/-- Art. 12(4): the particular connection of the child with a Member State. -/
structure ParticularConnection where
  /-- Art. 12(4)(a): habitual residence acquired after the court was seised. -/
  newHabitualResidence : Bool := false
  /-- Art. 12(4)(b): former habitual residence. -/
  formerHabitualResidence : Bool := false
  /-- Art. 12(4)(c): nationality of the child. -/
  nationality : Bool := false
  /-- Art. 12(4)(d): habitual residence of a holder of parental responsibility. -/
  holderResidence : Bool := false
  /-- Art. 12(4)(e): property of the child located there, in a case on that property. -/
  propertyCase : Bool := false
  deriving Repr

/-- Art. 12(4): at least one of points (a) to (e). -/
def ParticularConnection.holds (p : ParticularConnection) : Bool :=
  p.newHabitualResidence || p.formerHabitualResidence || p.nationality || p.holderResidence ||
    p.propertyCase

/-- Art. 12(1), (5): a court may transfer in exceptional circumstances to a better placed court
    with a particular connection, but never an exclusive Art. 10 jurisdiction. -/
def mayTransfer (exclusiveArt10 exceptional betterPlaced : Bool) (p : ParticularConnection) :
    Bool :=
  !exclusiveArt10 && exceptional && betterPlaced && p.holds

/-- Art. 12(2): the other court may accept within six weeks of its seisure or of the request. -/
def art12AcceptanceEnd (hol : List Date) (start : Date) : Nat := periodEnd hol start (.weeks 6)

/-- Art. 12(3): the first court continues without acceptance within seven weeks. -/
def art12ContinuationEnd (hol : List Date) (start : Date) : Nat := periodEnd hol start (.weeks 7)

/-- Art. 13(2): the requested court may accept within six weeks of receipt of the request. -/
def art13AcceptanceEnd (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.weeks 6)

/-- Helper for Arts. 12 and 24: a period of more weeks never ends earlier. -/
theorem periodEnd_weeks_mono (hol : List Date) (e : Date) {m n : Nat} (hm : 1 ≤ m)
    (h : m ≤ n) : periodEnd hol e (.weeks m) ≤ periodEnd hol e (.weeks n) := by
  have hmn : (Period.weeks m).lastDay e ≤ (Period.weeks n).lastDay e := by
    simp only [Period.lastDay]; omega
  have h1 := nextWorkingDay_mono hol hmn
  have t1 : (Period.weeks m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have t2 : (Period.weeks n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have e1 : periodEnd hol e (.weeks m) =
      max (nextWorkingDay hol ((Period.weeks m).lastDay e)) (secondWorkingDay hol e) := by
    unfold periodEnd; simp [t1]
  have e2 : periodEnd hol e (.weeks n) =
      max (nextWorkingDay hol ((Period.weeks n).lastDay e)) (secondWorkingDay hol e) := by
    unfold periodEnd; simp [t2]
  rw [e1, e2]
  omega

/-- Art. 12(2), (3): the six weeks for acceptance end no later than the seven weeks after which
    the first court continues. -/
theorem art12_acceptance_before_continuation (hol : List Date) (start : Date) :
    art12AcceptanceEnd hol start ≤ art12ContinuationEnd hol start :=
  periodEnd_weeks_mono hol start (by decide) (by decide)

/-- Art. 15(1): urgent provisional measures where the child or its property is present. -/
def urgentMeasures (f : Country) (child : Child) (propertyIn : List Country) : Bool :=
  bound f && (child.present == f || propertyIn.contains f)

/-! ## Lis pendens (Art. 20), reusing `BrusselsIa.Seisure` -/

/-- Art. 20: a court seised, with the basis of its jurisdiction where relevant. -/
structure Pending where
  /-- The State and moment of seising (Art. 17). -/
  seisure : Seisure
  /-- Art. 20(2): jurisdiction based solely on Art. 15. -/
  solelyArt15 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 20(1), (3): the court first seised among `l` (earliest moment, first listed on a tie). -/
def earliest : List Pending → Option Pending
  | [] => none
  | x :: xs =>
      match earliest xs with
      | none => some x
      | some y => if x.seisure.moment ≤ y.seisure.moment then some x else some y

/-- Art. 20(4): the first listed court of State `s`. -/
def pickState (s : Country) : List Pending → Option Pending
  | [] => none
  | x :: xs => if x.seisure.state == s then some x else pickState s xs

/-- Art. 20: parallel proceedings in several Member States. -/
structure Parallel where
  /-- The courts seised. -/
  pending : List Pending
  /-- Art. 20(1) (matrimonial) or 20(2) (parental responsibility). -/
  matrimonial : Bool
  /-- Art. 20(4), (5): the State whose court has exclusive jurisdiction by acceptance under
      Art. 10. -/
  exclusiveArt10 : Option Country := none
  deriving Repr

/-- Art. 20(2): courts whose jurisdiction rests solely on Art. 15 are disregarded in parental
    responsibility proceedings. -/
def Parallel.relevant (p : Parallel) : List Pending :=
  if p.matrimonial then p.pending else p.pending.filter (fun x => !x.solelyArt15)

/-- Art. 20(1) to (5): the court that proceeds; the others stay and then decline. -/
def Parallel.proceeding (p : Parallel) : Option Pending :=
  match p.exclusiveArt10 with
  | some s =>
      match pickState s p.relevant with
      | some x => some x
      | none => earliest p.relevant
  | none => earliest p.relevant

/-- Art. 20(1), (2), (4): whether the court `x` must stay its proceedings. -/
def Parallel.mustStay (p : Parallel) (x : Pending) : Bool := p.proceeding != some x

/-- Helper for Art. 20: `earliest` finds a court whenever one is seised. -/
theorem earliest_isSome : ∀ (l : List Pending), l ≠ [] → (earliest l).isSome
  | [], h => absurd rfl h
  | x :: xs, _ => by
    simp only [earliest]
    split
    · rfl
    · split <;> rfl

/-- Art. 20(1), (3): the court that proceeds was seised no later than any other. -/
theorem earliest_min : ∀ (l : List Pending) (w : Pending), earliest l = some w →
    ∀ y ∈ l, w.seisure.moment ≤ y.seisure.moment
  | [], _, h, _, _ => by simp [earliest] at h
  | x :: xs, w, h, y, hy => by
    simp only [earliest] at h
    cases he : earliest xs with
    | none =>
      simp only [he] at h
      cases h
      have hxs : xs = [] := by
        cases xs with
        | nil => rfl
        | cons z zs =>
          have := earliest_isSome (z :: zs) (by simp)
          rw [he] at this
          cases this
      subst hxs
      simp at hy
      subst hy
      exact Nat.le_refl _
    | some v =>
      simp only [he] at h
      have ih := earliest_min xs v he
      by_cases hxv : x.seisure.moment ≤ v.seisure.moment
      · simp only [hxv, ↓reduceIte] at h
        cases h
        rcases List.mem_cons.1 hy with hy | hy
        · subst hy; exact Nat.le_refl _
        · exact Nat.le_trans hxv (ih y hy)
      · simp only [hxv, ↓reduceIte] at h
        cases h
        rcases List.mem_cons.1 hy with hy | hy
        · subst hy; omega
        · exact ih y hy

/-- Helper for Art. 20(4): `pickState` finds a court of `s` whenever one is seised. -/
theorem pickState_found (s : Country) : ∀ (l : List Pending) (x : Pending), x ∈ l →
    x.seisure.state = s → ∃ y, pickState s l = some y ∧ y.seisure.state = s
  | [], _, hx, _ => by simp at hx
  | z :: zs, x, hx, hs => by
    simp only [pickState]
    split
    · rename_i hz
      exact ⟨z, rfl, beq_iff_eq.1 hz⟩
    · rename_i hz
      rcases List.mem_cons.1 hx with hx | hx
      · subst hx
        exact absurd (beq_iff_eq.2 hs) hz
      · exact pickState_found s zs x hx hs

/-- Art. 20(4), (5): a court with exclusive Art. 10 jurisdiction proceeds even if seised
    later. -/
theorem exclusive_proceeds (p : Parallel) (s : Country) (he : p.exclusiveArt10 = some s)
    (x : Pending) (hx : x ∈ p.relevant) (hs : x.seisure.state = s) :
    ∃ y, p.proceeding = some y ∧ y.seisure.state = s := by
  obtain ⟨y, hy, hys⟩ := pickState_found s p.relevant x hx hs
  exact ⟨y, by simp [Parallel.proceeding, he, hy], hys⟩

/-- Art. 20(1), (3): without exclusive jurisdiction, the court first seised proceeds. -/
theorem first_seised_proceeds (p : Parallel) (he : p.exclusiveArt10 = none) (w : Pending)
    (hw : p.proceeding = some w) : ∀ y ∈ p.relevant, w.seisure.moment ≤ y.seisure.moment := by
  simp only [Parallel.proceeding, he] at hw
  exact earliest_min _ w hw

/-! ## International child abduction (Arts. 22 to 29) -/

/-- Art. 23(2): the requested Central Authority acknowledges receipt within five working days
    (day number), reusing `AccessToDocuments.addWorkingDays`. -/
def acknowledgementEnd (hol : List Date) (received : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol received.toDays 5

/-- Art. 24(2): the first-instance court decides no later than six weeks after it is seised. -/
def firstInstanceEnd (hol : List Date) (seised : Date) : Nat := periodEnd hol seised (.weeks 6)

/-- Art. 24(3): the court of higher instance decides no later than six weeks after all required
    procedural steps are taken and it is in a position to examine the appeal. -/
def appealEnd (hol : List Date) (ready : Date) : Nat := periodEnd hol ready (.weeks 6)

/-- Art. 24(2), (3): the decision is timely if given by the end of the period, or if
    exceptional circumstances made this impossible. -/
def timely (endDay : Nat) (decided : Date) (exceptional : Bool) : Bool :=
  decide (decided.toDays ≤ endDay) || exceptional

/-- Art. 23(2): five working days take at least five days. -/
theorem acknowledgement_after_five_days (hol : List Date) (received : Date) :
    received.toDays + 5 ≤ acknowledgementEnd hol received :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol _ 5

/-- Art. 24(2): the first-instance period is at least 42 days. -/
theorem firstInstance_six_weeks (hol : List Date) (seised : Date) :
    seised.toDays + 42 ≤ firstInstanceEnd hol seised := by
  have := lastDay_le_periodEnd hol seised (.weeks 6)
  simp only [Period.lastDay] at this
  unfold firstInstanceEnd
  omega

/-- Art. 24(2): a later seising never brings the end of the period forward. -/
theorem firstInstance_mono (hol : List Date) {a b : Date} (h : a ≤ b) :
    firstInstanceEnd hol a ≤ firstInstanceEnd hol b := by
  have h' : a.toDays ≤ b.toDays := h
  unfold firstInstanceEnd periodEnd
  simp only [Period.lastDay]
  have h1 := nextWorkingDay_mono hol (show a.toDays + 7 * 6 ≤ b.toDays + 7 * 6 by omega)
  have h2 := secondWorkingDay_mono hol h
  split
  · omega
  · exact h1

/-- Art. 24: within the period, a decision is always timely, exceptional circumstances or not. -/
theorem timely_of_le (endDay : Nat) (decided : Date) (b : Bool) (h : decided.toDays ≤ endDay) :
    timely endDay decided b = true := by
  simp [timely, h]

/-- Art. 24: after the period, only exceptional circumstances save the decision. -/
theorem timely_late_iff (endDay : Nat) (decided : Date) (b : Bool) (h : endDay < decided.toDays) :
    timely endDay decided b = b := by
  have : decide (decided.toDays ≤ endDay) = false := decide_eq_false (by omega)
  simp [timely, this]

/-- Art. 28(2): enforcement not done within six weeks of the start of enforcement proceedings
    entitles the party or Central Authority to request a statement of reasons. -/
def reasonsMayBeRequested (hol : List Date) (initiated today : Date) (enforced : Bool) : Bool :=
  !enforced && decide (periodEnd hol initiated (.weeks 6) < today.toDays)

/-- Art. 29(3): the court refusing return transmits the documents within one month of its
    decision. -/
def art29TransmissionEnd (hol : List Date) (decision : Date) : Nat :=
  periodEnd hol decision (.months 1)

/-- Art. 29(5): a party seises the courts of the State of origin within three months of the
    notification of the non-return decision. -/
def art29SeisingInTime (hol : List Date) (notified seised : Date) : Bool :=
  decide (seised.toDays ≤ periodEnd hol notified (.months 3))

/-- Art. 29(1): the procedure applies only to refusals based solely on Art. 13(1)(b) or 13(2) of
    the 1980 Hague Convention. -/
inductive RefusalBasis where
  /-- Art. 13(1)(b) of the 1980 Hague Convention: grave risk. -/
  | graveRisk
  /-- Art. 13(2) of the 1980 Hague Convention: objection of the child. -/
  | childObjects
  /-- Any other ground. -/
  | otherGround
  deriving DecidableEq, Repr

/-- Art. 29(1): the refusal is based solely on Art. 13(1)(b) or 13(2). -/
def art29Applies (grounds : List RefusalBasis) : Bool :=
  !grounds.isEmpty && grounds.all (fun g => g != .otherGround)

/-- Art. 27(3): return may not be refused solely for grave risk when adequate arrangements
    secure the child's protection after return. -/
def refusalForGraveRiskAllowed (grounds : List RefusalBasis) (adequateArrangements : Bool) :
    Bool :=
  !(grounds == [.graveRisk] && adequateArrangements)

/-! ## Recognition and enforcement (Arts. 30 to 50, 68 to 71) -/

/-- Art. 38: facts on a decision in matrimonial matters, plus the facts that Arts. 69 and 70
    make irrelevant. -/
structure MatrimonialRecognition where
  /-- Art. 38(a): manifestly contrary to public policy. -/
  publicPolicy : Bool := false
  /-- Art. 38(b): given in default of appearance. -/
  defaultOfAppearance : Bool := false
  /-- Art. 38(b): served in sufficient time and in such a way as to arrange the defence. -/
  servedInTime : Bool := true
  /-- Art. 38(b): the respondent accepted the decision unequivocally. -/
  acceptedUnequivocally : Bool := false
  /-- Art. 38(c): irreconcilable with a decision between the same parties in the forum. -/
  irreconcilableForum : Bool := false
  /-- Art. 38(d): irreconcilable with an earlier recognisable decision elsewhere. -/
  irreconcilableEarlier : Bool := false
  /-- Art. 69: the court of origin may have lacked jurisdiction. -/
  originJurisdictionDoubted : Bool := false
  /-- Art. 70: the forum's law would not allow divorce on the same facts. -/
  forumLawDisallows : Bool := false
  deriving Repr

/-- Art. 38: the grounds for refusal of recognition in matrimonial matters. -/
inductive Art38Ground where
  /-- Art. 38(a). -/
  | publicPolicy
  /-- Art. 38(b). -/
  | defaultNoService
  /-- Art. 38(c). -/
  | irreconcilableForum
  /-- Art. 38(d). -/
  | irreconcilableEarlier
  deriving DecidableEq, Repr

/-- Art. 38: the grounds that apply (each one requires refusal). -/
def MatrimonialRecognition.grounds (r : MatrimonialRecognition) : List Art38Ground :=
  (if r.publicPolicy then [.publicPolicy] else []) ++
    (if r.defaultOfAppearance && !r.servedInTime && !r.acceptedUnequivocally then
      [.defaultNoService] else []) ++
    (if r.irreconcilableForum then [.irreconcilableForum] else []) ++
    (if r.irreconcilableEarlier then [.irreconcilableEarlier] else [])

/-- Arts. 30(1) and 38: recognition is refused if and only if a ground applies. -/
def MatrimonialRecognition.refused (r : MatrimonialRecognition) : Bool := !r.grounds.isEmpty

/-- Arts. 69 and 70: neither the jurisdiction of the court of origin nor the forum's own
    divorce law affects recognition. -/
theorem art69_70_irrelevant (r : MatrimonialRecognition) (b₁ b₂ : Bool) :
    ({ r with originJurisdictionDoubted := b₁, forumLawDisallows := b₂ }).refused = r.refused :=
  rfl

/-- Art. 38(b): a respondent who accepted the decision unequivocally cannot rely on defective
    service. -/
theorem acceptance_cures_service (r : MatrimonialRecognition)
    (h : r.acceptedUnequivocally = true) : Art38Ground.defaultNoService ∉ r.grounds := by
  simp [MatrimonialRecognition.grounds, h]

/-- Art. 39(1) and (2): facts on a decision in matters of parental responsibility. -/
structure PRRecognition where
  /-- Art. 39(1)(a): manifestly contrary to public policy, given the child's best interests. -/
  publicPolicy : Bool := false
  /-- Art. 39(1)(b): given in default of appearance. -/
  defaultOfAppearance : Bool := false
  /-- Art. 39(1)(b): served in sufficient time and in such a way as to arrange the defence. -/
  servedInTime : Bool := true
  /-- Art. 39(1)(b): the person in default accepted the decision unequivocally. -/
  acceptedUnequivocally : Bool := false
  /-- Art. 39(1)(c): a person whose parental responsibility is infringed applies, and was not
      given an opportunity to be heard. -/
  infringedNotHeard : Bool := false
  /-- Art. 39(1)(d): irreconcilable with a later decision of the forum State. -/
  irreconcilableLaterForum : Bool := false
  /-- Art. 39(1)(e): irreconcilable with a later recognisable decision of another Member State
      or of the non-Member State of the child's habitual residence. -/
  irreconcilableLaterOther : Bool := false
  /-- Art. 39(1)(f): the placement procedure of Art. 82 was not complied with. -/
  art82NotComplied : Bool := false
  /-- Art. 39(2): a child capable of forming views was not given an opportunity to express
      them under Art. 21. -/
  childNotHeard : Bool := false
  /-- Art. 39(2)(a): only property, and hearing the child was not required. -/
  onlyPropertyNotRequired : Bool := false
  /-- Art. 39(2)(b): serious grounds, in particular urgency. -/
  seriousGrounds : Bool := false
  /-- Art. 69: the court of origin may have lacked jurisdiction. -/
  originJurisdictionDoubted : Bool := false
  deriving Repr

/-- Art. 39(1): the mandatory grounds for refusal of recognition. -/
inductive Art39Ground where
  /-- Art. 39(1)(a). -/
  | publicPolicy
  /-- Art. 39(1)(b). -/
  | defaultNoService
  /-- Art. 39(1)(c). -/
  | notHeard
  /-- Art. 39(1)(d). -/
  | irreconcilableLaterForum
  /-- Art. 39(1)(e). -/
  | irreconcilableLaterOther
  /-- Art. 39(1)(f). -/
  | placementProcedure
  deriving DecidableEq, Repr

/-- Art. 39(1): the mandatory grounds that apply. -/
def PRRecognition.grounds (r : PRRecognition) : List Art39Ground :=
  (if r.publicPolicy then [.publicPolicy] else []) ++
    (if r.defaultOfAppearance && !r.servedInTime && !r.acceptedUnequivocally then
      [.defaultNoService] else []) ++
    (if r.infringedNotHeard then [.notHeard] else []) ++
    (if r.irreconcilableLaterForum then [.irreconcilableLaterForum] else []) ++
    (if r.irreconcilableLaterOther then [.irreconcilableLaterOther] else []) ++
    (if r.art82NotComplied then [.placementProcedure] else [])

/-- Art. 39(2): the discretionary ground (child not heard) and its exceptions (a) and (b). -/
def PRRecognition.discretionary (r : PRRecognition) : Bool :=
  r.childNotHeard && !r.onlyPropertyNotRequired && !r.seriousGrounds

/-- Arts. 30, 39 and 41: the outcome of a recognition or enforcement request. -/
inductive Outcome where
  /-- Art. 39(1) and Art. 41: recognition and enforcement shall be refused. -/
  | mustRefuse
  /-- Art. 39(2): recognition may be refused. -/
  | mayRefuse
  /-- Arts. 30(1) and 34(1): recognised and enforceable without special procedure. -/
  | recognise
  deriving DecidableEq, Repr

/-- Art. 39: the outcome for recognition. -/
def PRRecognition.recognition (r : PRRecognition) : Outcome :=
  if !r.grounds.isEmpty then .mustRefuse else if r.discretionary then .mayRefuse else .recognise

/-- Art. 41: enforcement is refused on the grounds for refusal of recognition of Art. 39. -/
def PRRecognition.enforcement (r : PRRecognition) : Outcome := r.recognition

/-- Art. 41: enforcement and recognition stand or fall together. -/
theorem enforcement_eq_recognition (r : PRRecognition) : r.enforcement = r.recognition := rfl

/-- Art. 39(2)(b): serious grounds such as urgency excuse not hearing the child. -/
theorem urgency_excuses (r : PRRecognition) (h : r.seriousGrounds = true) :
    r.recognition ≠ .mayRefuse := by
  unfold PRRecognition.recognition
  have hd : r.discretionary = false := by simp [PRRecognition.discretionary, h]
  split
  · intro e; cases e
  · rw [hd]; intro e; cases e

/-- Art. 69: the jurisdiction of the court of origin is not reviewed. -/
theorem pr_jurisdiction_irrelevant (r : PRRecognition) (b : Bool) :
    ({ r with originJurisdictionDoubted := b }).recognition = r.recognition := rfl

/-- Arts. 42, 43(1) and 50: certified access decisions and Art. 29(6) return decisions are
    refused only for irreconcilability with a later decision. -/
def PRRecognition.privilegedRefused (r : PRRecognition) : Bool :=
  r.irreconcilableLaterForum || r.irreconcilableLaterOther

/-- Arts. 43(1) and 50: public policy, lack of service and the child not being heard cannot be
    raised against a privileged decision. -/
theorem privileged_ignores_public_policy (r : PRRecognition) (b₁ b₂ b₃ : Bool) :
    ({ r with publicPolicy := b₁, defaultOfAppearance := b₂, childNotHeard := b₃ }).privilegedRefused
      = r.privilegedRefused := rfl

/-- Arts. 43 and 50: a privileged decision refused is also refused under the general rules. -/
theorem privileged_refused_general (r : PRRecognition) (h : r.privilegedRefused = true) :
    r.recognition = .mustRefuse := by
  have : r.grounds.isEmpty = false := by
    simp only [PRRecognition.privilegedRefused, Bool.or_eq_true] at h
    rcases h with h | h <;> simp [PRRecognition.grounds, h]
  simp [PRRecognition.recognition, this]

/-- Arts. 34(1) and 35(1): a request for enforcement in another Member State. -/
structure EnforcementRequest where
  /-- Art. 34(1): enforceable in the Member State of origin. -/
  enforceableInOrigin : Bool
  /-- Art. 35(1)(a): a copy satisfying the conditions of authenticity. -/
  authenticCopy : Bool
  /-- Art. 35(1)(b): the certificate issued under Art. 36. -/
  certificate : Bool
  deriving Repr

/-- Arts. 34(1), 35(1) and 41: the decision is enforced, with no declaration of enforceability,
    unless recognition must be refused or is refused under Art. 39(2). -/
def EnforcementRequest.enforced (e : EnforcementRequest) (r : PRRecognition)
    (refusesDiscretionary : Bool) : Bool :=
  e.enforceableInOrigin && e.authenticCopy && e.certificate &&
    (match r.enforcement with
      | .mustRefuse => false
      | .mayRefuse => !refusesDiscretionary
      | .recognise => true)

/-- Art. 34(1): no declaration of enforceability: a decision enforceable in the State of origin
    with its documents and no ground for refusal is enforced. -/
theorem enforced_without_declaration (e : EnforcementRequest) (r : PRRecognition) (b : Bool)
    (h1 : e.enforceableInOrigin = true) (h2 : e.authenticCopy = true)
    (h3 : e.certificate = true) (hr : r.recognition = .recognise) : e.enforced r b = true := by
  simp [EnforcementRequest.enforced, PRRecognition.enforcement, h1, h2, h3, hr]

/-- Art. 68(1): grounds for refusing an authentic instrument or agreement on legal separation or
    divorce. -/
def instrumentMatrimonialRefused (publicPolicy irreconcilableForum irreconcilableEarlier : Bool) :
    Bool :=
  publicPolicy || irreconcilableForum || irreconcilableEarlier

/-- Art. 68(2), (3): outcome for an authentic instrument or agreement in matters of parental
    responsibility. -/
def instrumentPROutcome (publicPolicy notInvolved irreconcilableLaterForum
    irreconcilableLaterOther childNotHeard : Bool) : Outcome :=
  if publicPolicy || notInvolved || irreconcilableLaterForum || irreconcilableLaterOther then
    .mustRefuse
  else if childNotHeard then .mayRefuse
  else .recognise

end EuLaw.CivilJustice.BrusselsIIb
