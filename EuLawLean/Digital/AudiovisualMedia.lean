import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.AccessToDocuments

/-!
# Directive 2010/13/EU, Audiovisual Media Services Directive (AVMSD)

Source: Directive 2010/13/EU of 10 March 2010 (codified version), OJ L 95, 15.4.2010, p. 1,
ELI <http://data.europa.eu/eli/dir/2010/13/oj>, CELEX 32010L0013. Version used: the consolidated
text 02010L0013-20250208 retrieved from CELLAR on 11 December 2026, which includes:
* Directive (EU) 2018/1808 (OJ L 303, 28.11.2018, p. 69), marked M1: Arts. 1(1)(aa), (ba), (bb),
  (da), Art. 2(3)(b) and (c), Art. 2(5a) to (5c), Art. 3, Art. 6a, Art. 13, Art. 23, Chapter IXA (Arts. 28a,
  28b), Art. 30;
* Regulation (EU) 2024/1083 (European Media Freedom Act, OJ L, 2024/1083, 17.4.2024), marked M2:
  its only mark in the consolidated text is the deletion of Art. 30b (ERGA), after Art. 30a.
  Art. 30 (independent regulators) is still the M1 text: the EMFA did not replace it. The
  references to "ERGA" and to "point (d) of Article 30b(3)" in Arts. 2(5c), 3(2), 3(3), 3(7), 4,
  28a(7), 30(4) and 33 are left unchanged in the consolidated text. This module models them as written; how
  they are read after the EMFA (the Board for Media Services) is a question for the EMFA, which
  was not read in this run.
* Corrigendum OJ L 263, 6.10.2010, p. 15 (Art. 14(3)), not relevant here.
This is the text applicable on 11 December 2026; no later amending act is recorded by CELLAR.

## Checked figures and rules

* Art. 1(1)(a) and (aa): an audiovisual media service has programmes under the editorial
  responsibility of a media service provider; a video-sharing platform service is one for whose
  programmes or user-generated videos the provider has no editorial responsibility, and whose
  organisation it determines, including by algorithms.
* Art. 2(3): (a) head office and editorial decisions in the same Member State; (b) head office
  and editorial decisions in two different Member States: where a significant part of the
  workforce operates; if in both, the head office; if in neither, the Member State where it
  first began its activity, provided it keeps a stable and effective link with its economy;
  (c) head office in a Member State and decisions in a third country or vice versa: the Member
  State concerned, if a significant part of the workforce operates there.
* Art. 2(4): otherwise (a) a satellite up-link situated in a Member State; (b) failing that,
  satellite capacity appertaining to a Member State. Art. 2(5): otherwise establishment within
  Arts. 49 to 55 TFEU. Art. 2(5c): ERGA opinion within 15 working days. Art. 2(6): services
  intended exclusively for third countries and not received with standard consumer equipment in
  any Member State are outside the Directive.
* Art. 3(2): provisional derogation for manifest, serious and grave infringements of Art. 6(1)(a)
  or 6a(1), or public health; conditions (a) at least two prior occasions in the previous 12
  months, (b) written notification, (c) rights of defence, (d) no amicable settlement within one
  month of the Commission's receipt of the notification. Art. 3(3): Art. 6(1)(b) or public
  security; (a) at least one prior occasion, (b) notification, and rights of defence. Arts. 3(2)
  and 3(3): Commission decision within three months of receipt of the notification of the
  measures. Art. 3(5): in urgent cases, no later than one month after the alleged infringement,
  points (a) and (b) of Art. 3(3) may be dispensed with. Art. 3(6): request for information
  within one month of receipt; the time limit is suspended, for at most one month.
  Correction to the brief: there is no one-month Commission assessment; the one-month periods
  are those of Arts. 3(2)(d), 3(5) and 3(6), and the decision period is three months.
* Art. 6(1): (a) incitement to violence or hatred; (b) public provocation to commit a terrorist
  offence (the grounds of Arts. 3(2) and 3(3)).
* Art. 6a: content which may impair minors only made available so that minors will not normally
  hear or see it; strictest measures for the most harmful content; no commercial processing of
  minors' personal data; descriptors.
* Art. 13(1): on-demand catalogues at least 30 % European works, with prominence; Art. 13(6): not
  for low turnover or low audience; waiver for impracticable or unjustified cases.
* Art. 16: a majority proportion of qualifying transmission time (excluding news, sports events,
  games, advertising, teletext services and teleshopping) for European works; Art. 16(2): if
  unattainable, not lower than the 1988 average (1990 for Greece and Portugal).
* Art. 17: at least 10 % of qualifying transmission time or, at the Member State's discretion,
  10 % of the programming budget, for European works of independent producers.
* Art. 18: Chapter VI does not apply to local broadcasts not part of a national network.
* Art. 20(2): films made for television (excluding series, serials and documentaries),
  cinematographic works and news: one interruption per scheduled period of at least 30 minutes;
  children's programmes: one advertising interruption per such period if the scheduled duration
  exceeds 30 minutes, no teleshopping; religious services: none.
* Art. 23(1): advertising and teleshopping spots at most 20 % of 6.00 to 18.00 and 20 % of 18.00
  to 24.00. Art. 23(2): excluded are (a) self-promotion and announcements of programmes of the
  same broadcasting group, (b) sponsorship announcements, (c) product placements, (d) neutral
  frames. The brief omitted (d).
* Art. 25: Chapter VI and Arts. 20 and 23 do not apply to channels exclusively devoted to
  advertising, teleshopping or self-promotion. Art. 26: for broadcasts intended solely for the
  national territory and not receivable in other Member States, Member States may lay down other
  conditions than Arts. 20(2) and 23.
* Art. 28: right of reply; Art. 28(4) grounds of rejection.
* Art. 28a: jurisdiction over video-sharing platform providers (establishment under Art. 3(1)
  of Directive 2000/31; parent, then subsidiary, then group undertaking; first activity with a
  stable and effective link); Art. 28a(7): ERGA opinion within 15 working days.
* Art. 28b(3): the ten measures (a) to (j); no commercial processing of minors' data collected
  under points (f) and (h).

## Assumptions

* Art. 2(3)(b): the workforce test looks only at the two Member States concerned (head office and
  editorial decisions). The "first began its activity" Member State is an input, not restricted
  to those two.
* Art. 2(4): it applies when no Member State follows from Art. 2(3); point (b) only when there is
  no up-link in a Member State. Art. 2(5) applies when neither paragraph gives a Member State.
* Art. 3 periods are counted under Reg 1182/71 with `periodEnd`; the derogation of Art. 3(2) may
  be taken from the day after the end of the one-month consultation period. The Art. 3(6)
  suspension adds the suspended days to the last day of the three-month period (Reg 1182/71
  Art. 3(2)(c)), and only then is the end moved to the next working day (Art. 3(4)); the
  suspension is capped at one month from the request, without the working-day extension.
* Art. 13: the share is counted in titles (the Directive does not say; Art. 13(7) leaves the
  method to Commission guidelines, not modelled). Low turnover and low audience are not defined
  in the Directive: the thresholds are parameters.
* Arts. 16 and 17 are checked over one reporting period of minutes. Only Art. 16 has an input
  for whether the majority is attainable (Art. 16(2)); "where practicable", the progressive
  achievement and the Art. 17 earmarking for recent works (within 5 years of production) are not
  modelled. The Art. 16(2) floor is a parameter in basis points.
* Arts. 20(2) and 23: `maxInterruptions` and `art23Compliant` state the rule where the articles
  apply; `arts20_23Apply` (Arts. 25 and 26) is the scope guard, combined in `art23Applies`.
* Art. 28a(3) and (4): undertakings all in one Member State designate it directly; the
  "first began its activity" Member State must be one of the listed Member States; when
  subsidiaries are in several Member States and none qualifies under Art. 28a(4), no Member
  State follows (no fallback to the other group undertakings, which Art. 28a(3) reaches only
  "in the absence of" a subsidiary's establishment).
* Art. 20(2): the number of interruptions is the scheduled duration in minutes divided by 30,
  rounded down.
* Art. 23: a spot is counted in the window in which it starts; 6.00 is in the day window, 18.00
  in the evening window; times are in seconds from midnight.
* Qualitative duties (Arts. 6a, 13 prominence, 28, 28b) are Boolean inputs.

Pending proposals: none modelled. The Commission's evaluation of the AVMSD under Art. 33 is not
an amending act.
-/

namespace EuLaw.Digital.AudiovisualMedia

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (MemberState)

/-! ## Scope (Art. 1(1)(a) and (aa)) -/

/-- Art. 1(1)(a)(i) and (aa): the facts that qualify a service (or a dissociable section of it). -/
structure Service where
  /-- A service within Arts. 56 and 57 TFEU. -/
  treatyService : Bool
  /-- Art. 1(1)(a)(i): the principal purpose (of the service or a dissociable section) is
      providing programmes. -/
  principalPurposeProgrammes : Bool
  /-- Art. 1(1)(aa): the principal purpose, a dissociable section or an essential functionality
      is providing programmes or user-generated videos. -/
  devotedToProgrammesOrUGV : Bool
  /-- The provider has editorial responsibility (Art. 1(1)(c)). -/
  editorialResponsibility : Bool
  /-- To the general public, to inform, entertain or educate. -/
  generalPublic : Bool
  /-- By means of electronic communications networks. -/
  electronicNetworks : Bool
  /-- Art. 1(1)(aa): the organisation is determined by the provider, including by algorithms. -/
  organisedByProvider : Bool
  deriving Repr

/-- Art. 1(1)(a)(i): an audiovisual media service. -/
def isAVMS (s : Service) : Bool :=
  s.treatyService && s.principalPurposeProgrammes && s.editorialResponsibility &&
    s.generalPublic && s.electronicNetworks

/-- Art. 1(1)(aa): a video-sharing platform service. -/
def isVSP (s : Service) : Bool :=
  s.treatyService && s.devotedToProgrammesOrUGV && !s.editorialResponsibility &&
    s.generalPublic && s.electronicNetworks && s.organisedByProvider

/-- Art. 1(1)(a) and (aa): the same service (or section) is never both an audiovisual media
    service and a video-sharing platform service, since editorial responsibility separates them. -/
theorem not_AVMS_and_VSP (s : Service) : ¬ (isAVMS s = true ∧ isVSP s = true) := by
  unfold isAVMS isVSP
  cases s.editorialResponsibility <;> simp

/-! ## Jurisdiction over media service providers (Art. 2) -/

/-- Art. 2(3): where the head office or the editorial decisions are located. -/
inductive Place where
  | ms (m : MemberState)
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 2(3) to 2(6): the facts that determine jurisdiction over a media service provider. -/
structure Provider where
  /-- Art. 2(3): location of the head office. -/
  headOffice : Place
  /-- Art. 2(3) and Art. 1(1)(bb): where editorial decisions are taken. -/
  editorial : Place
  /-- Art. 2(3)(b), (c): a significant part of the workforce involved operates in the Member
      State. -/
  workforce : MemberState → Bool
  /-- Art. 2(3)(b): the Member State where the provider first began its activity. -/
  firstActivity : Option MemberState
  /-- Art. 2(3)(b): it maintains a stable and effective link with that Member State's economy. -/
  stableLink : Bool
  /-- Art. 2(4)(a): Member State of the satellite up-link used, if any. -/
  uplink : Option MemberState
  /-- Art. 2(4)(b): Member State to which the satellite capacity used appertains, if any. -/
  capacity : Option MemberState
  /-- Art. 2(5): Member State of establishment within Arts. 49 to 55 TFEU, if any. -/
  treatyEstablishment : Option MemberState

/-- Art. 2(3): the provider is deemed established in Member State `m`, transcribed case by case
    (points (a), (b) in its three sentences, and (c) in both directions). -/
def EstablishedIn (p : Provider) (m : MemberState) : Prop :=
  -- (a)
  (p.headOffice = .ms m ∧ p.editorial = .ms m) ∨
  -- (b): head office in h, editorial decisions in another Member State e
  (∃ h e, p.headOffice = .ms h ∧ p.editorial = .ms e ∧ h ≠ e ∧
    ((p.workforce h = true ∧ p.workforce e = false ∧ m = h) ∨
     (p.workforce h = false ∧ p.workforce e = true ∧ m = e) ∨
     (p.workforce h = true ∧ p.workforce e = true ∧ m = h) ∨
     (p.workforce h = false ∧ p.workforce e = false ∧ p.stableLink = true ∧
        p.firstActivity = some m))) ∨
  -- (c): head office in m, decisions in a third country
  (p.headOffice = .ms m ∧ p.editorial = .thirdCountry ∧ p.workforce m = true) ∨
  -- (c), vice versa
  (p.headOffice = .thirdCountry ∧ p.editorial = .ms m ∧ p.workforce m = true)

/-- Art. 2(3): the Member State of establishment, computed. -/
def art2_3 (p : Provider) : Option MemberState :=
  match p.headOffice, p.editorial with
  | .ms h, .ms e =>
      if h = e then some h
      else if p.workforce h then some h
      else if p.workforce e then some e
      else if p.stableLink then p.firstActivity else none
  | .ms h, .thirdCountry => if p.workforce h then some h else none
  | .thirdCountry, .ms e => if p.workforce e then some e else none
  | .thirdCountry, .thirdCountry => none

/-- Art. 2(3): soundness of the computation against the case-by-case transcription. -/
theorem art2_3_of_establishedIn {p : Provider} {m : MemberState} (h : EstablishedIn p m) :
    art2_3 p = some m := by
  unfold art2_3
  rcases h with ⟨h1, h2⟩ | ⟨h, e, h1, h2, hne, hc⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
  · rw [h1, h2]; simp
  · rw [h1, h2]
    simp only [hne, ↓reduceIte]
    rcases hc with ⟨w1, _, rfl⟩ | ⟨w1, w2, rfl⟩ | ⟨w1, _, rfl⟩ | ⟨w1, w2, s, f⟩
    · simp [w1]
    · simp [w1, w2]
    · simp [w1]
    · simp [w1, w2, s, f]
  · rw [h1, h2]; simp [h3]
  · rw [h1, h2]; simp [h3]

/-- Art. 2(3): completeness of the computation against the case-by-case transcription. -/
theorem establishedIn_of_art2_3 {p : Provider} {m : MemberState} (h : art2_3 p = some m) :
    EstablishedIn p m := by
  unfold art2_3 at h
  unfold EstablishedIn
  split at h
  · rename_i h0 e0 hH hE
    by_cases hhe : h0 = e0
    · subst hhe; simp at h; subst h; exact Or.inl ⟨hH, hE⟩
    · refine Or.inr (Or.inl ⟨h0, e0, hH, hE, hhe, ?_⟩)
      simp only [hhe, ↓reduceIte] at h
      by_cases w1 : p.workforce h0 = true
      · simp [w1] at h; subst h
        by_cases w2 : p.workforce e0 = true
        · exact Or.inr (Or.inr (Or.inl ⟨w1, w2, rfl⟩))
        · exact Or.inl ⟨w1, by simpa using w2, rfl⟩
      · have w1' : p.workforce h0 = false := by simpa using w1
        by_cases w2 : p.workforce e0 = true
        · simp [w1', w2] at h; subst h
          exact Or.inr (Or.inl ⟨w1', w2, rfl⟩)
        · have w2' : p.workforce e0 = false := by simpa using w2
          by_cases s : p.stableLink = true
          · simp [w1', w2', s] at h
            exact Or.inr (Or.inr (Or.inr ⟨w1', w2', s, h⟩))
          · simp [w1', w2', s] at h
  · rename_i h0 hH hE
    by_cases w : p.workforce h0 = true
    · simp [w] at h; subst h; exact Or.inr (Or.inr (Or.inl ⟨hH, hE, w⟩))
    · simp [w] at h
  · rename_i e0 hH hE
    by_cases w : p.workforce e0 = true
    · simp [w] at h; subst h; exact Or.inr (Or.inr (Or.inr ⟨hH, hE, w⟩))
    · simp [w] at h
  · simp at h

/-- Art. 2(3): the criteria never designate two Member States. -/
theorem establishedIn_unique {p : Provider} {a b : MemberState}
    (ha : EstablishedIn p a) (hb : EstablishedIn p b) : a = b := by
  have h1 := art2_3_of_establishedIn ha
  have h2 := art2_3_of_establishedIn hb
  rw [h1] at h2
  exact Option.some.inj h2

/-- Art. 2(2) to 2(5): the Member State having jurisdiction: Art. 2(3), else the up-link
    (Art. 2(4)(a)), else the satellite capacity (Art. 2(4)(b)), else Art. 2(5). -/
def jurisdiction (p : Provider) : Option MemberState :=
  match art2_3 p with
  | some m => some m
  | none =>
    match p.uplink with
    | some m => some m
    | none =>
      match p.capacity with
      | some m => some m
      | none => p.treatyEstablishment

/-- Art. 2(3)(b), counterexample to "editorial decisions decide": head office in Germany,
    editorial decisions in France, a significant part of the workforce in both: Germany. -/
theorem editorial_not_decisive :
    art2_3 { headOffice := .ms .germany, editorial := .ms .france, workforce := fun _ => true,
             firstActivity := none, stableLink := false, uplink := none, capacity := none,
             treatyEstablishment := none } = some .germany := by decide

/-- Art. 2(3)(a), non-vacuity: a provider with head office and editorial decisions in Ireland is
    established there. -/
theorem establishedIn_witness :
    EstablishedIn { headOffice := .ms .ireland, editorial := .ms .ireland,
                    workforce := fun _ => false, firstActivity := none, stableLink := false,
                    uplink := none, capacity := none, treatyEstablishment := none } .ireland :=
  Or.inl ⟨rfl, rfl⟩

/-- Art. 2(4): the satellite criteria only matter when Art. 2(3) gives no Member State. -/
theorem jurisdiction_of_established {p : Provider} {m : MemberState} (h : EstablishedIn p m) :
    jurisdiction p = some m := by
  unfold jurisdiction
  rw [art2_3_of_establishedIn h]

/-- Art. 2(4)(a) and (b): an up-link in a Member State prevails over satellite capacity. -/
theorem uplink_before_capacity {p : Provider} {m : MemberState} (h3 : art2_3 p = none)
    (hu : p.uplink = some m) : jurisdiction p = some m := by
  unfold jurisdiction
  rw [h3, hu]

/-- Art. 2(6): the Directive does not apply to services intended exclusively for reception in
    third countries and not received with standard consumer equipment in any Member State. -/
def directiveApplies (exclusivelyThirdCountries receivedInUnion : Bool) : Bool :=
  !(exclusivelyThirdCountries && !receivedInUnion)

/-- Art. 2(5c) and Art. 28a(7): last day (day number) for the ERGA opinion, 15 working days from
    the submission of the Commission's request. -/
def ergaOpinionDue (hol : List Date) (request : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol request.toDays 15

/-! ## Freedom of reception and derogations (Art. 3) -/

/-- Arts. 3(2) and 3(3): the grounds of derogation. -/
inductive Ground where
  /-- Art. 6(1)(a): incitement to violence or hatred (Art. 3(2)). -/
  | incitement
  /-- Art. 6a(1): protection of minors (Art. 3(2)). -/
  | minors
  /-- Art. 3(2): public health. -/
  | publicHealth
  /-- Art. 6(1)(b): public provocation to commit a terrorist offence (Art. 3(3)). -/
  | terrorism
  /-- Art. 3(3): public security, including national security and defence. -/
  | publicSecurity
  deriving DecidableEq, Repr

/-- Arts. 3(2) and 3(3): the paragraph that governs a ground. -/
def Ground.paragraph : Ground → Nat
  | .incitement | .minors | .publicHealth => 2
  | .terrorism | .publicSecurity => 3

/-- Art. 3(2) to 3(5): facts of a derogation by a receiving Member State. -/
structure Derogation where
  /-- The ground invoked. -/
  ground : Ground
  /-- The infringement or risk is manifest, serious and grave. -/
  manifestSeriousGrave : Bool
  /-- Arts. 3(2)(a), 3(3)(a): prior occasions of the conduct in the previous 12 months. -/
  priorOccasions : Nat
  /-- Arts. 3(2)(b), 3(3)(b): written notification to the provider, the Member State of
      jurisdiction and the Commission. -/
  notified : Bool
  /-- Arts. 3(2)(c), 3(3): rights of defence respected. -/
  rightsOfDefence : Bool
  /-- Art. 3(2)(d): date of the Commission's receipt of the notification. -/
  commissionReceipt : Date
  /-- Art. 3(2)(d): the consultations resulted in an amicable settlement within the month. -/
  amicableSettlement : Bool
  /-- Date on which the measures are taken. -/
  measureDate : Date

/-- Art. 3(2)(d): day number of the end of the one-month consultation period. -/
def consultationEnd (hol : List Date) (d : Derogation) : Nat :=
  periodEnd hol d.commissionReceipt (.months 1)

/-- Art. 3(2): conditions (a) to (d) for a derogation on the grounds of Art. 6(1)(a), 6a(1) or
    public health. -/
def art3_2Allowed (hol : List Date) (d : Derogation) : Bool :=
  d.ground.paragraph == 2 && d.manifestSeriousGrave && 2 ≤ d.priorOccasions && d.notified &&
    d.rightsOfDefence && !d.amicableSettlement && consultationEnd hol d < d.measureDate.toDays

/-- Art. 3(3): conditions (a) and (b) and the rights of defence for a derogation on the grounds of
    Art. 6(1)(b) or public security. -/
def art3_3Allowed (d : Derogation) : Bool :=
  d.ground.paragraph == 3 && d.manifestSeriousGrave && 1 ≤ d.priorOccasions && d.notified &&
    d.rightsOfDefence

/-- Art. 3(5): in urgent cases, no later than one month after the alleged infringement, a
    derogation under Art. 3(3) without its points (a) and (b). -/
def art3_5Urgent (hol : List Date) (d : Derogation) (infringement : Date) : Bool :=
  d.ground.paragraph == 3 && d.manifestSeriousGrave && d.rightsOfDefence &&
    decide (d.measureDate.toDays ≤ periodEnd hol infringement (.months 1))

/-- Arts. 3(2), 3(3) and 3(5): the receiving Member State may derogate from Art. 3(1). -/
def derogationAllowed (hol : List Date) (d : Derogation) (infringement : Date) (urgent : Bool) :
    Bool :=
  art3_2Allowed hol d || art3_3Allowed d || (urgent && art3_5Urgent hol d infringement)

/-- Art. 3(2)(a): a single prior occasion is never enough under Art. 3(2). -/
theorem art3_2_needs_two (hol : List Date) (d : Derogation) (h : d.priorOccasions ≤ 1) :
    art3_2Allowed hol d = false := by
  unfold art3_2Allowed
  have : (2 ≤ d.priorOccasions) = False := by simp; omega
  simp [this]

/-- Art. 3(2)(d): no derogation under Art. 3(2) before the one-month consultation has run. -/
theorem art3_2_not_before_month (hol : List Date) (d : Derogation)
    (h : d.measureDate.toDays ≤ consultationEnd hol d) : art3_2Allowed hol d = false := by
  unfold art3_2Allowed
  have : ¬ (consultationEnd hol d < d.measureDate.toDays) := by omega
  simp [this]

/-- Arts. 3(2)(a), 3(3)(a): further prior occasions never withdraw a permitted derogation. -/
theorem art3_3_mono (d : Derogation) (n : Nat) (h : art3_3Allowed d = true)
    (hn : d.priorOccasions ≤ n) : art3_3Allowed { d with priorOccasions := n } = true := by
  unfold art3_3Allowed at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
  exact ⟨⟨⟨⟨h1, h2⟩, by omega⟩, h4⟩, h5⟩

/-- Art. 3(6): suspension of the Commission's time limit, in days, from the request for
    information until the information is provided, at most one month from the request. -/
def suspensionDays (request provided : Date) : Nat :=
  min (provided.toDays - request.toDays) ((Period.months 1).lastDay request - request.toDays)

/-- Art. 3(6): the request for information must be made within one month of receipt of the
    notification. -/
def requestTimely (hol : List Date) (receipt request : Date) : Bool :=
  decide (request.toDays ≤ periodEnd hol receipt (.months 1))

/-- Arts. 3(2), 3(3) and 3(6): day number by which the Commission decides on the compatibility of
    the measures: three months from receipt of their notification, plus any suspension, moved to
    the next working day (Reg 1182/71 Art. 3(4)). -/
def decisionDeadline (hol : List Date) (receipt : Date) (suspension : Nat) : Nat :=
  nextWorkingDay hol ((Period.months 3).lastDay receipt + suspension)

/-- Art. 3(6): the suspension only extends the three-month period. -/
theorem decisionDeadline_ge (hol : List Date) (receipt : Date) (s : Nat) :
    (Period.months 3).lastDay receipt + s ≤ decisionDeadline hol receipt s :=
  le_nextWorkingDay hol _

/-- Arts. 3(2), 3(3), 3(6) with Reg 1182/71 Art. 3(4): the deadline is a working day. -/
theorem decisionDeadline_isWorking (hol : List Date) (receipt : Date) (s : Nat) :
    isWorkingDay hol (decisionDeadline hol receipt s) = true :=
  nextWorkingDay_isWorking hol _

/-- Art. 3(6): a longer suspension never gives an earlier deadline. -/
theorem decisionDeadline_mono (hol : List Date) (receipt : Date) {s t : Nat} (h : s ≤ t) :
    decisionDeadline hol receipt s ≤ decisionDeadline hol receipt t :=
  nextWorkingDay_mono hol (by omega)

/-- Art. 3(6): the suspension lasts at most one month from the request. -/
theorem suspension_le_month (request provided : Date) :
    suspensionDays request provided ≤ (Period.months 1).lastDay request - request.toDays := by
  unfold suspensionDays; exact Nat.min_le_right _ _

/-! ## Protection of minors (Art. 6a) -/

/-- Art. 6a: facts about a media service provider's treatment of content harmful to minors. -/
structure MinorsCase where
  /-- Art. 6a(1): content which may impair the physical, mental or moral development of minors. -/
  mayImpair : Bool
  /-- Art. 6a(1): measures (scheduling, age verification, technical) ensure that minors will not
      normally hear or see it, proportionate to the potential harm. -/
  measuresTaken : Bool
  /-- Art. 6a(1), second subparagraph: the most harmful content (gratuitous violence,
      pornography). -/
  mostHarmful : Bool
  /-- Art. 6a(1), second subparagraph: the strictest measures are applied. -/
  strictestMeasures : Bool
  /-- Art. 6a(2): minors' personal data collected under Art. 6a(1) processed for commercial
      purposes. -/
  commercialProcessing : Bool
  /-- Art. 6a(3): a descriptor system informs viewers. -/
  descriptors : Bool
  deriving Repr

/-- Art. 6a(1) to (3): the provider complies. -/
def art6aCompliant (c : MinorsCase) : Bool :=
  (!c.mayImpair || (c.measuresTaken && c.descriptors)) &&
    (!c.mostHarmful || c.strictestMeasures) && !c.commercialProcessing

/-! ## Shares (Arts. 13, 16, 17) -/

/-- Arts. 13(1) and 17: `part` is at least `pct` % of `whole`. -/
def meetsShare (pct part whole : Nat) : Bool := decide (pct * whole ≤ 100 * part)

/-- Arts. 13(1) and 17: a lower threshold is met whenever a higher one is. -/
theorem meetsShare_threshold_mono {p q part whole : Nat} (hpq : p ≤ q)
    (h : meetsShare q part whole = true) : meetsShare p part whole = true := by
  unfold meetsShare at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right whole hpq) h

/-- Arts. 13(1) and 17: a larger part of the same whole keeps the share met. -/
theorem meetsShare_part_mono {pct a b whole : Nat} (hab : a ≤ b)
    (h : meetsShare pct a whole = true) : meetsShare pct b whole = true := by
  unfold meetsShare at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 13(1): adding a European work to the catalogue (part and whole by one) keeps a share
    of at most 100 % met. -/
theorem meetsShare_add_one {pct part whole : Nat} (hp : pct ≤ 100)
    (h : meetsShare pct part whole = true) : meetsShare pct (part + 1) (whole + 1) = true := by
  unfold meetsShare at *
  simp only [decide_eq_true_eq] at *
  rw [Nat.mul_add, Nat.mul_add]
  omega

/-- Art. 13(1), counterexample: adding a non-European title can break the share (3 of 10 meets
    30 %, 3 of 11 does not). -/
theorem meetsShare_not_mono_whole : meetsShare 30 3 10 = true ∧ meetsShare 30 3 11 = false := by
  decide

/-- Art. 13(6): thresholds for low turnover and low audience, left to Commission guidelines
    (Art. 13(7)) and national law, hence parameters. -/
structure LowThresholds where
  /-- Turnover below which the provider has a low turnover, in cents. -/
  turnoverCents : Nat
  /-- Audience share below which the provider has a low audience, in basis points. -/
  audienceBp : Nat
  deriving Repr

/-- Art. 13: an on-demand catalogue and its provider. -/
structure Catalogue where
  /-- Art. 13(1): European works in the catalogue (titles). -/
  europeanTitles : Nat
  /-- All titles in the catalogue. -/
  totalTitles : Nat
  /-- Art. 13(1): prominence of European works is ensured. -/
  prominence : Bool
  /-- Art. 13(6): the provider's turnover, in cents. -/
  turnoverCents : Nat
  /-- Art. 13(6): the provider's audience share, in basis points. -/
  audienceBp : Nat
  /-- Art. 13(6), second sentence: waived as impracticable or unjustified (nature or theme). -/
  waived : Bool
  deriving Repr

/-- Art. 13(6): exempt for low turnover, low audience or waiver. -/
def art13Exempt (t : LowThresholds) (c : Catalogue) : Bool :=
  decide (c.turnoverCents < t.turnoverCents) || decide (c.audienceBp < t.audienceBp) || c.waived

/-- Art. 13(1) and (6): at least 30 % European works with prominence, unless exempt. -/
def art13Compliant (t : LowThresholds) (c : Catalogue) : Bool :=
  art13Exempt t c || (meetsShare 30 c.europeanTitles c.totalTitles && c.prominence)

/-- Art. 13(1): a compliant, non-exempt catalogue has at least 30 % European works. -/
theorem art13_share {t : LowThresholds} {c : Catalogue} (h : art13Compliant t c = true)
    (hx : art13Exempt t c = false) : 30 * c.totalTitles ≤ 100 * c.europeanTitles := by
  unfold art13Compliant meetsShare at h
  simp [hx] at h
  exact h.1

/-- Art. 18: whether Chapter VI applies, and Art. 25: channels exclusively devoted to advertising,
    teleshopping or self-promotion. -/
structure Broadcaster where
  /-- Art. 18: broadcasts for local audiences not forming part of a national network. -/
  localNotNetwork : Bool
  /-- Art. 25: channel exclusively devoted to advertising, teleshopping or self-promotion. -/
  exclusivelyCommercial : Bool
  /-- Art. 26: broadcasts intended solely for the national territory, not receivable in other
      Member States, for which the Member State has laid down other conditions. -/
  nationalOtherConditions : Bool
  deriving Repr

/-- Arts. 18 and 25: Chapter VI (Arts. 16 and 17) applies. -/
def chapterVIApplies (b : Broadcaster) : Bool := !b.localNotNetwork && !b.exclusivelyCommercial

/-- Arts. 25 and 26: Arts. 20(2) and 23 apply as written in the Directive. -/
def arts20_23Apply (b : Broadcaster) : Bool := !b.exclusivelyCommercial && !b.nationalOtherConditions

/-- Arts. 16 and 17: transmission figures of a broadcaster over a reporting period, in minutes. -/
structure Transmission where
  /-- Total transmission time. -/
  totalMin : Nat
  /-- Time for news, sports events, games, advertising, teletext services and teleshopping. -/
  excludedMin : Nat
  /-- Art. 16(1): European works. -/
  europeanMin : Nat
  /-- Art. 17: European works by producers independent of broadcasters. -/
  independentMin : Nat
  /-- Art. 17: programming budget, in cents. -/
  budgetCents : Nat
  /-- Art. 17: budget spent on European works by independent producers, in cents. -/
  independentBudgetCents : Nat
  deriving Repr

/-- Arts. 16(1) and 17: the qualifying transmission time. -/
def Transmission.qualifying (t : Transmission) : Nat := t.totalMin - t.excludedMin

/-- Art. 16(1): a majority (strictly more than half) of qualifying time for European works. -/
def art16Majority (t : Transmission) : Bool := decide (t.qualifying < 2 * t.europeanMin)

/-- Art. 16(2): reference year for the floor (1990 for Greece and Portugal, else 1988). -/
def art16ReferenceYear : MemberState → Nat
  | .greece | .portugal => 1990
  | _ => 1988

/-- Art. 16(1) and (2): majority, or, where it cannot be attained, not below the national average
    of the reference year (`floorBp`, in basis points of qualifying time). -/
def art16Compliant (b : Broadcaster) (attainable : Bool) (floorBp : Nat) (t : Transmission) :
    Bool :=
  !chapterVIApplies b || art16Majority t ||
    (!attainable && decide (floorBp * t.qualifying ≤ 10000 * t.europeanMin))

/-- Art. 17: the basis chosen by the Member State. -/
inductive Art17Basis where
  | transmissionTime
  | programmingBudget
  deriving DecidableEq, Repr

/-- Art. 17: at least 10 % of qualifying time, or of the programming budget, for European works
    of independent producers. -/
def art17Compliant (b : Broadcaster) (basis : Art17Basis) (t : Transmission) : Bool :=
  !chapterVIApplies b ||
    match basis with
    | .transmissionTime => meetsShare 10 t.independentMin t.qualifying
    | .programmingBudget => meetsShare 10 t.independentBudgetCents t.budgetCents

/-- Art. 16(1): more European minutes never lose the majority. -/
theorem art16Majority_mono (t : Transmission) (n : Nat) (h : art16Majority t = true)
    (hn : t.europeanMin ≤ n) : art16Majority { t with europeanMin := n } = true := by
  unfold art16Majority Transmission.qualifying at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 16(1): exactly half is not a majority. -/
theorem art16_half_not_majority (t : Transmission) (h : t.qualifying = 2 * t.europeanMin) :
    art16Majority t = false := by
  unfold art16Majority; simp [h]

/-! ## Interruptions (Art. 20(2)) -/

/-- Art. 20(2): kinds of programme. -/
inductive ProgrammeKind where
  | tvFilm
  | cinematographicWork
  | news
  | children
  | religiousService
  /-- Series, serials and documentaries are excluded from the film rule. -/
  | seriesOrDocumentary
  | other
  deriving DecidableEq, Repr

/-- Art. 20(2): maximum number of interruptions for a programme of the given scheduled duration
    in minutes; `none` where Art. 20(2) sets no number (Art. 20(1) still applies). -/
def maxInterruptions : ProgrammeKind → Nat → Option Nat
  | .tvFilm, d | .cinematographicWork, d | .news, d => some (d / 30)
  | .children, d => some (if 30 < d then d / 30 else 0)
  | .religiousService, _ => some 0
  | .seriesOrDocumentary, _ | .other, _ => none

/-- Art. 20(2): teleshopping is prohibited in children's programmes and religious services. -/
def teleshoppingAllowed : ProgrammeKind → Bool
  | .children | .religiousService => false
  | _ => true

/-- Art. 20(2): a longer scheduled duration never allows fewer interruptions. -/
theorem maxInterruptions_mono (k : ProgrammeKind) {a b : Nat} (h : a ≤ b) :
    (maxInterruptions k a).getD 0 ≤ (maxInterruptions k b).getD 0 := by
  have hd : a / 30 ≤ b / 30 := Nat.div_le_div_right h
  cases k <;> simp only [maxInterruptions, Option.getD_some, Option.getD_none, Nat.le_refl]
  all_goals first | exact hd | skip
  by_cases ha : 30 < a
  · have hb : 30 < b := by omega
    simp [ha, hb, hd]
  · simp [ha]

/-! ## Advertising limits (Art. 23) -/

/-- Art. 23: kinds of spot and announcement. -/
inductive SpotKind where
  | advertising
  | teleshopping
  /-- Art. 23(2)(a): announcements of own or group programmes and derived ancillary products. -/
  | selfPromotion
  /-- Art. 23(2)(b). -/
  | sponsorship
  /-- Art. 23(2)(c). -/
  | productPlacement
  /-- Art. 23(2)(d). -/
  | neutralFrame
  deriving DecidableEq, Repr

/-- Art. 23(1) and (2): only advertising and teleshopping spots count. -/
def SpotKind.counts : SpotKind → Bool
  | .advertising | .teleshopping => true
  | _ => false

/-- Art. 23: a spot, with its start in seconds from midnight and its duration in seconds. -/
structure Spot where
  startSec : Nat
  durationSec : Nat
  kind : SpotKind
  deriving Repr

/-- Art. 23(1): seconds of counted spots starting in `[lo, hi)`. -/
def countedIn (lo hi : Nat) : List Spot → Nat
  | [] => 0
  | s :: ss =>
      (if s.kind.counts && decide (lo ≤ s.startSec) && decide (s.startSec < hi) then s.durationSec
       else 0) + countedIn lo hi ss

/-- Art. 23(1): 6.00 in seconds. -/
def sixAM : Nat := 6 * 3600
/-- Art. 23(1): 18.00 in seconds. -/
def sixPM : Nat := 18 * 3600
/-- Art. 23(1): 24.00 in seconds. -/
def midnight : Nat := 24 * 3600

/-- Art. 23(1): both windows respect the 20 % limit (5 times the spots at most the window). -/
def art23Compliant (spots : List Spot) : Bool :=
  decide (5 * countedIn sixAM sixPM spots ≤ sixPM - sixAM) &&
    decide (5 * countedIn sixPM midnight spots ≤ midnight - sixPM)

/-- Art. 23(1): in a compliant day, the share of spots is never above 20 % in either window. -/
theorem art23_share_le_20 {spots : List Spot} (h : art23Compliant spots = true) :
    100 * countedIn sixAM sixPM spots ≤ 20 * (sixPM - sixAM) ∧
    100 * countedIn sixPM midnight spots ≤ 20 * (midnight - sixPM) := by
  unfold art23Compliant at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 23(2): an excluded announcement never counts. -/
theorem countedIn_excluded (lo hi : Nat) (s : Spot) (ss : List Spot) (h : s.kind.counts = false) :
    countedIn lo hi (s :: ss) = countedIn lo hi ss := by
  simp [countedIn, h]

/-- Art. 23(2): adding a self-promotion, sponsorship, product placement or neutral frame never
    breaks compliance. -/
theorem art23_excluded_preserves {s : Spot} {ss : List Spot} (h : s.kind.counts = false) :
    art23Compliant (s :: ss) = art23Compliant ss := by
  unfold art23Compliant
  rw [countedIn_excluded _ _ _ _ h, countedIn_excluded _ _ _ _ h]

/-- Art. 23(1): spots before 6.00 are not limited. -/
theorem art23_night_free {s : Spot} {ss : List Spot} (h : s.startSec < sixAM) :
    art23Compliant (s :: ss) = art23Compliant ss := by
  unfold art23Compliant
  have h1 : countedIn sixAM sixPM (s :: ss) = countedIn sixAM sixPM ss := by
    have : ¬ sixAM ≤ s.startSec := by omega
    simp [countedIn, this]
  have h2 : countedIn sixPM midnight (s :: ss) = countedIn sixPM midnight ss := by
    have : ¬ sixPM ≤ s.startSec := by unfold sixPM; unfold sixAM at h; omega
    simp [countedIn, this]
  rw [h1, h2]

/-- Arts. 23, 25 and 26: the advertising limits of Art. 23(1) bind the broadcaster. -/
def art23Applies (b : Broadcaster) (spots : List Spot) : Bool :=
  !arts20_23Apply b || art23Compliant spots

/-- Art. 23(1), counterexample to an hourly cap: sixty minutes of spots within one evening hour
    (twelve five-minute spots from 20.00) respect the 20 % limit of the 18.00 to 24.00 window. -/
theorem art23_no_hourly_cap :
    art23Compliant ((List.range 12).map (fun i => ⟨20 * 3600 + i * 300, 300, .advertising⟩)) =
      true := by decide

/-- Art. 23(1), non-vacuity: a day with advertising in both windows can be compliant. -/
theorem art23_witness :
    art23Compliant [⟨8 * 3600, 144 * 60, .advertising⟩, ⟨19 * 3600, 72 * 60, .teleshopping⟩] =
      true ∧
    0 < countedIn sixAM sixPM [⟨8 * 3600, 144 * 60, .advertising⟩] := by decide

/-! ## Right of reply (Art. 28) -/

/-- Art. 28: a request for a reply. -/
structure ReplyRequest where
  /-- Art. 28(1): legitimate interests (reputation, good name) damaged. -/
  interestsDamaged : Bool
  /-- Art. 28(1): by an assertion of incorrect facts in a television programme. -/
  incorrectFacts : Bool
  /-- Art. 28(4): the reply would involve a punishable act. -/
  punishable : Bool
  /-- Art. 28(4): the reply would render the broadcaster liable to civil-law proceedings. -/
  civilLiability : Bool
  /-- Art. 28(4): the reply would transgress standards of public decency. -/
  indecent : Bool
  deriving Repr

/-- Art. 28(1): the conditions for a right of reply. -/
def replyJustified (r : ReplyRequest) : Bool := r.interestsDamaged && r.incorrectFacts

/-- Art. 28(4): the request may be rejected. -/
def mayRejectReply (r : ReplyRequest) : Bool :=
  !replyJustified r || r.punishable || r.civilLiability || r.indecent

/-- Art. 28(4): a justified request without a ground of Art. 28(4) cannot be rejected. -/
theorem reply_must_be_granted (r : ReplyRequest) (h : replyJustified r = true)
    (h1 : r.punishable = false) (h2 : r.civilLiability = false) (h3 : r.indecent = false) :
    mayRejectReply r = false := by
  simp [mayRejectReply, h, h1, h2, h3]

/-! ## Video-sharing platforms (Arts. 28a and 28b) -/

/-- Art. 28a(4): among undertakings in different Member States, the one where an undertaking first
    began its activity, provided there is a stable and effective link; a single Member State is
    taken directly. -/
def pickAmong (states : List MemberState) (first : Option MemberState) (link : Bool) :
    Option MemberState :=
  match states with
  | [] => none
  | m :: rest =>
    if rest.all (· == m) then some m
    else match first with
      | some f => if link && states.contains f then some f else none
      | none => none

/-- Art. 28a: the facts that determine jurisdiction over a video-sharing platform provider. -/
structure VSPProvider where
  /-- Art. 28a(1): Member State of establishment under Art. 3(1) of Directive 2000/31. -/
  established : Option MemberState
  /-- Art. 28a(2)(a), (3): Member State of the parent undertaking. -/
  parent : Option MemberState
  /-- Art. 28a(2)(a), (3), (4): Member States of the subsidiary undertakings. -/
  subsidiaries : List MemberState
  /-- Art. 28a(4): Member State where a subsidiary first began its activity. -/
  firstSubsidiary : Option MemberState
  /-- Art. 28a(4): stable and effective link with that Member State. -/
  subsidiaryLink : Bool
  /-- Art. 28a(2)(b), (3), (4): Member States of the other group undertakings. -/
  group : List MemberState
  /-- Art. 28a(4), second subparagraph: Member State where a group undertaking first began. -/
  firstGroup : Option MemberState
  /-- Art. 28a(4), second subparagraph: stable and effective link. -/
  groupLink : Bool

/-- Art. 28a(1) to (4): the Member State having jurisdiction. -/
def vspJurisdiction (v : VSPProvider) : Option MemberState :=
  match v.established with
  | some m => some m
  | none =>
    match v.parent with
    | some m => some m
    | none =>
      if v.subsidiaries.isEmpty then pickAmong v.group v.firstGroup v.groupLink
      else pickAmong v.subsidiaries v.firstSubsidiary v.subsidiaryLink

/-- Art. 28a(3): the parent undertaking's Member State prevails over the subsidiaries'. -/
theorem vsp_parent_first (v : VSPProvider) (m : MemberState) (h0 : v.established = none)
    (hp : v.parent = some m) : vspJurisdiction v = some m := by
  unfold vspJurisdiction; rw [h0, hp]

/-- Art. 28b(3): the measures, points (a) to (j). -/
inductive VSPMeasure where
  | termsArt28b1
  | termsArt9_1
  | declarationFunctionality
  | flagging
  | flaggingFeedback
  | ageVerification
  | rating
  | parentalControl
  | complaints
  | mediaLiteracy
  deriving DecidableEq, Repr

/-- Art. 28b(3): all measures. -/
def allVSPMeasures : List VSPMeasure :=
  [.termsArt28b1, .termsArt9_1, .declarationFunctionality, .flagging, .flaggingFeedback,
   .ageVerification, .rating, .parentalControl, .complaints, .mediaLiteracy]

/-- Art. 28b(3), last subparagraph: data generated by points (f) and (h) may not be processed for
    commercial purposes. -/
def minorsDataProtected : VSPMeasure → Bool
  | .ageVerification | .parentalControl => true
  | _ => false

/-- Art. 28b(3): exactly two of the ten measures carry the data restriction. -/
theorem minorsDataProtected_count :
    allVSPMeasures.length = 10 ∧ (allVSPMeasures.filter minorsDataProtected).length = 2 := by
  decide

/-- Art. 28b(1) to (3): a video-sharing platform provider's measures (qualitative, as inputs). -/
structure VSPCompliance where
  /-- Art. 28b(1)(a) to (c): appropriate measures to protect minors and the general public. -/
  appropriateMeasures : Bool
  /-- Art. 28b(2): Art. 9(1) met for communications it markets, sells or arranges. -/
  ownCommunicationsArt9 : Bool
  /-- Art. 28b(2), third subparagraph: users informed of declared or known communications. -/
  usersInformed : Bool
  /-- Art. 28b(3): no ex ante control or upload filtering contrary to Art. 15 of Directive
      2000/31. -/
  noGeneralMonitoring : Bool
  /-- Art. 28b(3): minors' data from points (f) and (h) processed commercially. -/
  minorsDataCommercial : Bool
  deriving Repr

/-- Art. 28b(1) to (3): the provider complies. -/
def art28bCompliant (c : VSPCompliance) : Bool :=
  c.appropriateMeasures && c.ownCommunicationsArt9 && c.usersInformed && c.noGeneralMonitoring &&
    !c.minorsDataCommercial

end EuLaw.Digital.AudiovisualMedia
