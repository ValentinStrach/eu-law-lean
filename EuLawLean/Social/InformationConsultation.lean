import EuLawLean.Time.Calendar

/-!
# Directive 2002/14/EC: general framework for informing and consulting employees

Source: Directive 2002/14/EC of the European Parliament and of the Council of 11 March 2002
establishing a general framework for informing and consulting employees in the European
Community, OJ L 80, 23.3.2002, p. 29, ELI <http://data.europa.eu/eli/dir/2002/14/oj>, CELEX
32002L0014. Version used: the consolidated text 02002L0014-20151009, retrieved from CELLAR on 11
December 2026 (<http://publications.europa.eu/resource/celex/02002L0014-20151009>), which
incorporates Directive (EU) 2015/1794 (M1, OJ L 263, 8.10.2015, p. 1). Its Article 3 deletes
Art. 3(3) of this Directive (the option to derogate for crews of seagoing vessels); by its
Article 9 it entered into force on the day following its publication (9 October 2015) and by its
Article 8(1) it had to be transposed by 10 October 2017 (text of 32015L1794 read on CELLAR). No
later amendment is recorded by CELLAR.

Checked figures and rules:
* Art. 1: minimum requirements; practical arrangements set by national law and practice so as
  to be effective; spirit of cooperation (Art. 1(3), not modelled beyond a Boolean).
* Art. 2(a): an undertaking is public or private, carries out an economic activity whether or
  not for gain, and is located in the Member States. Art. 2(b): an establishment is a unit where
  an economic activity is carried out on an ongoing basis with human and material resources.
  Art. 2(f), (g): information is transmission by the employer to the representatives;
  consultation is an exchange of views and dialogue between them.
* Art. 3(1): according to the choice of each Member State, (a) undertakings employing at least
  50 employees or (b) establishments employing at least 20 employees in any one Member State;
  the method of calculating the thresholds is national. Art. 3(2): particular provisions for
  tendency undertakings (political, professional organisational, religious, charitable,
  educational, scientific, artistic aims, information and expression of opinions) only where such
  provisions already existed at entry into force. Art. 3(3) (seagoing crews) is deleted by M1.
* Art. 4(2): (a) information on the recent and probable development of activities and economic
  situation; (b) information and consultation on the employment situation, structure and
  probable development and on anticipatory measures, in particular where employment is
  threatened; (c) information and consultation on decisions likely to lead to substantial
  changes in work organisation or contractual relations, including those covered by the
  provisions referred to in Art. 9(1). Art. 4(3): timing, fashion and content of information
  enabling an adequate study. Art. 4(4)(a) to (e): appropriate consultation, relevant level, on
  the basis of the information and of the representatives' opinion, meeting and reasoned
  response, and, for (c) decisions within the employer's powers, with a view to reaching an
  agreement. Art. 4(1): without prejudice to more favourable provisions.
* Art. 5: Member States may entrust management and labour with defining the arrangements by
  agreement at any time; such agreements (and those existing on the Art. 11 date, and renewals)
  may derogate from Art. 4 while respecting Art. 1 and national conditions.
* Art. 6(1): no disclosure of information expressly provided in confidence in the legitimate
  interest of the undertaking, also after the term of office; Member States may allow onward
  disclosure to persons bound by confidentiality. Art. 6(2): no duty to inform or consult where
  this would, by objective criteria, seriously harm or prejudice the undertaking. Art. 6(3):
  administrative or judicial review where the employer requires confidentiality or withholds
  information.
* Art. 7: adequate protection of representatives; Art. 8: procedures and effective,
  proportionate and dissuasive sanctions against employer or representatives (Boolean inputs).
* Art. 9(1): without prejudice to Art. 2 of Directive 98/59/EC and Art. 7 of Directive
  2001/23/EC; Art. 9(2): to Directives 94/45/EC and 97/74/EC; Art. 9(3): to other national
  rights; Art. 9(4): no regression.
* Art. 10: a Member State with no general, permanent and statutory system of information and
  consultation, nor of workplace representation, at entry into force may limit the application
  to (a) undertakings of at least 150 or establishments of at least 100 employees until 23 March
  2007, and (b) undertakings of at least 100 or establishments of at least 50 employees in the
  following year.
* Art. 11(1): transposition by 23 March 2005. Art. 12: Commission review by 23 March 2007.
  Art. 13: entry into force on publication (23 March 2002). Art. 14: addressed to the Member
  States.

Case law of the Court of Justice (operative parts read on CELLAR on 11 December 2026):
* C-385/05 CGT and Others, point 1: Art. 3(1) precludes national legislation which excludes,
  even temporarily, a specific category of workers from the calculation of staff numbers.
  Modelled by `CountingMethod.valid`.
* C-176/12 Association de médiation sociale: Art. 27 of the Charter, alone or with the
  Directive, cannot be invoked in a dispute between individuals to disapply a national provision
  incompatible with the Directive. Modelled by `disapplicationAvailable`.

## Assumptions
* Art. 3(1): the Member State's choice is an input; the relevant unit's headcount is the result
  of the national counting method applied to its workforce.
* Art. 10: the Art. 3 choice selects which of the two transitional figures applies; "until 23
  March 2007" includes that day, and "the year following" runs from 24 March 2007 to 23 March
  2008 inclusive. The option is a "may": the Member State's use of it is an input.
* Art. 3(3) as deleted: a national exclusion of seagoing crews is treated as lawful only before
  the M1 transposition deadline of 10 October 2017.
* Art. 4(2)(c) with Art. 9(1): collective redundancies and transfers of undertakings are matters
  of type (c); whether a decision is within the employer's powers (Art. 4(4)(e)) is an input.
* Art. 4(3), Art. 4(4)(a) to (d), Art. 6(2) (serious harm), Art. 7 and Art. 8 are qualitative:
  Boolean inputs.

## Model
-/

namespace EuLaw.Social.InformationConsultation

open EuLaw.Time

/-! ## Dates (Arts. 10 to 13) -/

/-- Art. 13: publication in OJ L 80 of 23 March 2002, which is also the entry into force. -/
def entryIntoForce : Date := ⟨2002, 3, 23⟩

/-- Art. 11(1): transposition deadline, 23 March 2005. -/
def transpositionDeadline : Date := ⟨2005, 3, 23⟩

/-- Art. 10(a): last day of the first transitional phase, 23 March 2007. -/
def phaseAEnd : Date := ⟨2007, 3, 23⟩

/-- Art. 10(b): last day of the year following the Art. 10(a) date, 23 March 2008. -/
def phaseBEnd : Date := ⟨2008, 3, 23⟩

/-- Art. 12: deadline for the Commission's review, 23 March 2007. -/
def reviewDeadline : Date := ⟨2007, 3, 23⟩

/-- Art. 3(3) as deleted by Art. 3 of Directive 2015/1794, in force 9 October 2015 (its Art. 9). -/
def seafarerDeletionInForce : Date := ⟨2015, 10, 9⟩

/-- Art. 3(3) as deleted: transposition deadline of Directive 2015/1794 (its Art. 8(1)). -/
def seafarerDeletionDeadline : Date := ⟨2017, 10, 10⟩

/-- Art. 14: the addressees of the Directive. -/
inductive Addressee where
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 14: the Directive is addressed to the Member States (no horizontal effect follows from
it alone; see `disapplicationAvailable`). -/
def addressees : List Addressee := [.memberStates]

/-- Art. 11(1): national measures (or social partner agreements) are due by the deadline. -/
def transposedInTime (adopted : Date) : Bool := decide (adopted.toDays ≤ transpositionDeadline.toDays)

/-- Arts. 10 to 13: the key dates are in chronological order. -/
theorem dates_ordered :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < phaseAEnd ∧
      phaseAEnd < phaseBEnd ∧ reviewDeadline = phaseAEnd ∧
      phaseBEnd < seafarerDeletionInForce ∧ seafarerDeletionInForce < seafarerDeletionDeadline := by
  refine ⟨by decide, by decide, by decide, rfl, by decide, by decide⟩

/-! ## Definitions (Art. 2) -/

/-- Art. 2(a): an entity that may be an undertaking. -/
structure Entity where
  /-- Public (true) or private (false): both qualify. -/
  isPublic : Bool
  /-- Carries out an economic activity. -/
  economicActivity : Bool
  /-- Operates for gain. -/
  forGain : Bool
  /-- Located within the territory of the Member States. -/
  inMemberStates : Bool
  deriving DecidableEq, Repr

/-- Art. 2(a): an undertaking carries out an economic activity, whether or not for gain, and is
located in the Member States, whether public or private. -/
def Entity.isUndertaking (e : Entity) : Bool := e.economicActivity && e.inMemberStates

/-- Art. 2(a): neither public ownership nor the absence of gain matters. -/
theorem isUndertaking_gain_irrelevant (e : Entity) (p g : Bool) :
    ({ e with isPublic := p, forGain := g } : Entity).isUndertaking = e.isUndertaking := rfl

/-- Art. 2(b): a unit of business that may be an establishment. -/
structure BusinessUnit where
  /-- Located within the territory of a Member State. -/
  inMemberState : Bool
  /-- An economic activity is carried out there on an ongoing basis. -/
  ongoingActivity : Bool
  /-- With human and material resources. -/
  humanAndMaterialResources : Bool
  deriving DecidableEq, Repr

/-- Art. 2(b): definition of an establishment. -/
def BusinessUnit.isEstablishment (u : BusinessUnit) : Bool :=
  u.inMemberState && u.ongoingActivity && u.humanAndMaterialResources

/-! ## Scope (Art. 3) -/

/-- Art. 3(1): the Member State's choice of the unit to which the Directive applies. -/
inductive ScopeChoice where
  /-- Art. 3(1)(a): undertakings. -/
  | undertakings
  /-- Art. 3(1)(b): establishments. -/
  | establishments
  deriving DecidableEq, Repr

/-- Art. 3(1): the headcount threshold of the chosen unit, 50 or 20 employees. -/
def finalThreshold : ScopeChoice → Nat
  | .undertakings => 50
  | .establishments => 20

/-- Categories of workers a national counting method might treat differently (Art. 3(1),
second subparagraph). -/
inductive WorkerCategory where
  | standard
  | young
  | assistedContract
  | fixedTerm
  | partTime
  | apprentice
  deriving DecidableEq, Repr

/-- Art. 3(1), second subparagraph: the national method for calculating the thresholds, given
by the categories it leaves out of the count. -/
structure CountingMethod where
  /-- Whether workers of a category are left out. -/
  excludes : WorkerCategory → Bool

/-- Art. 3(1) with C-385/05 CGT, point 1: a valid method excludes no category of workers,
even temporarily. -/
def CountingMethod.valid (m : CountingMethod) : Prop := ∀ c, m.excludes c = false

/-- Art. 3(1): the method that counts every worker. -/
def countAll : CountingMethod := ⟨fun _ => false⟩

/-- Art. 3(1): `countAll` is a valid method. -/
theorem countAll_valid : countAll.valid := fun _ => rfl

/-- Art. 3(1): the headcount of a workforce (one category per worker) under a national method. -/
def headcount (m : CountingMethod) (ws : List WorkerCategory) : Nat :=
  (ws.filter (fun c => !m.excludes c)).length

/-- Art. 3(1) with C-385/05: under a valid method the headcount is the whole workforce. -/
theorem headcount_valid {m : CountingMethod} (hm : m.valid) (ws : List WorkerCategory) :
    headcount m ws = ws.length := by
  unfold headcount
  rw [List.filter_eq_self.mpr]
  intro c _
  simp [hm c]

/-- Art. 3(1): no method counts more workers than there are. -/
theorem headcount_le (m : CountingMethod) (ws : List WorkerCategory) :
    headcount m ws ≤ ws.length := List.length_filter_le _ _

/-- Art. 3(1): the Directive applies to the chosen unit with at least the threshold. -/
def inScope (choice : ScopeChoice) (employees : Nat) : Bool :=
  decide (finalThreshold choice ≤ employees)

/-- Art. 3(1): scope is monotone in headcount. -/
theorem inScope_mono {c : ScopeChoice} {a b : Nat} (h : inScope c a = true) (hab : a ≤ b) :
    inScope c b = true := by
  unfold inScope at *
  have := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-- Art. 3(1): the thresholds are exactly 50 and 20. -/
theorem inScope_iff (c : ScopeChoice) (n : Nat) :
    inScope c n = true ↔ finalThreshold c ≤ n := by
  unfold inScope; simp

/-- Art. 3(2): the aims of tendency undertakings or establishments. -/
inductive TendencyAim where
  | political
  | professionalOrganisational
  | religious
  | charitable
  | educational
  | scientific
  | artistic
  | informationAndExpression
  deriving DecidableEq, Repr

/-- Art. 3(2): particular national provisions for a unit with aim `aim` are allowed only if the
unit pursues such an aim directly and essentially and provisions of that nature already existed
in national legislation on 23 March 2002. -/
def particularProvisionsAllowed (aim : Option TendencyAim) (directlyAndEssentially : Bool)
    (existedAtEntryIntoForce : Bool) : Bool :=
  aim.isSome && directlyAndEssentially && existedAtEntryIntoForce

/-- Art. 3(2): no new tendency regime may be introduced after entry into force. -/
theorem no_new_tendency_regime (aim : Option TendencyAim) (d : Bool) :
    particularProvisionsAllowed aim d false = false := by
  cases aim <;> cases d <;> rfl

/-- Art. 3(3) as deleted by Directive 2015/1794: a national exclusion of crews of seagoing
vessels remains lawful only before the transposition deadline of 10 October 2017. -/
def seafarerExclusionLawful (d : Date) : Bool := decide (d.toDays < seafarerDeletionDeadline.toDays)

/-- Art. 3(3) as deleted: from 10 October 2017 seafarers cannot be excluded. -/
theorem seafarer_exclusion_ended (d : Date) (h : seafarerDeletionDeadline ≤ d) :
    seafarerExclusionLawful d = false := by
  unfold seafarerExclusionLawful
  have : seafarerDeletionDeadline.toDays ≤ d.toDays := h
  exact decide_eq_false (by omega)

/-! ## Transitional provisions (Art. 10) -/

/-- Art. 10: the transitional threshold for the chosen unit on date `d`, if any phase applies:
150/100 until 23 March 2007, then 100/50 until 23 March 2008. -/
def transitionalThreshold (c : ScopeChoice) (d : Date) : Option Nat :=
  if d.toDays ≤ phaseAEnd.toDays then
    some (match c with | .undertakings => 150 | .establishments => 100)
  else if d.toDays ≤ phaseBEnd.toDays then
    some (match c with | .undertakings => 100 | .establishments => 50)
  else none

/-- Art. 10: a Member State may use the transitional thresholds only if, at entry into force, it
had neither a general, permanent and statutory system of information and consultation nor one
of workplace representation allowing it. -/
structure MemberState where
  /-- Art. 3(1): the choice of unit. -/
  choice : ScopeChoice
  /-- Art. 10: a general, permanent and statutory information and consultation system existed
  on 23 March 2002. -/
  generalSystem : Bool
  /-- Art. 10: a general, permanent and statutory representation system existed then. -/
  representationSystem : Bool
  /-- Art. 10: the Member State uses the option to limit the application. -/
  usesArt10 : Bool
  deriving DecidableEq, Repr

/-- Art. 10: eligibility for the transitional regime. -/
def MemberState.art10Eligible (ms : MemberState) : Bool :=
  !ms.generalSystem && !ms.representationSystem

/-- Arts. 3(1) and 10: the threshold applicable on date `d`. -/
def MemberState.threshold (ms : MemberState) (d : Date) : Nat :=
  if ms.art10Eligible && ms.usesArt10 then
    (transitionalThreshold ms.choice d).getD (finalThreshold ms.choice)
  else finalThreshold ms.choice

/-- Arts. 3(1) and 10: the national provisions apply to the unit on date `d`. -/
def MemberState.applies (ms : MemberState) (d : Date) (employees : Nat) : Bool :=
  decide (ms.threshold d ≤ employees)

/-- Art. 10: each transitional threshold is higher than the final one. -/
theorem transitional_gt_final (c : ScopeChoice) (d : Date) (t : Nat)
    (h : transitionalThreshold c d = some t) : finalThreshold c < t := by
  unfold transitionalThreshold at h
  split at h
  · cases c <;> simp at h <;> subst h <;> decide
  · split at h
    · cases c <;> simp at h <;> subst h <;> decide
    · cases h

/-- Art. 10: the threshold of phase (b) is lower than that of phase (a). -/
theorem phaseB_lt_phaseA :
    transitionalThreshold .undertakings phaseAEnd = some 150 ∧
      transitionalThreshold .undertakings phaseBEnd = some 100 ∧
      transitionalThreshold .establishments phaseAEnd = some 100 ∧
      transitionalThreshold .establishments phaseBEnd = some 50 := by
  decide

/-- Arts. 3(1) and 10: the applicable threshold is never below the final one. -/
theorem final_le_threshold (ms : MemberState) (d : Date) :
    finalThreshold ms.choice ≤ ms.threshold d := by
  unfold MemberState.threshold
  split
  · cases ht : transitionalThreshold ms.choice d with
    | none => simp
    | some t => have := transitional_gt_final _ _ _ ht; simp; omega
  · exact Nat.le_refl _

/-- Arts. 3(1) and 10: coverage under the transitional regime implies coverage under Art. 3. -/
theorem applies_imp_inScope (ms : MemberState) (d : Date) (n : Nat)
    (h : ms.applies d n = true) : inScope ms.choice n = true := by
  unfold MemberState.applies at h
  unfold inScope
  have h1 := of_decide_eq_true h
  have h2 := final_le_threshold ms d
  exact decide_eq_true (by omega)

/-- Art. 10: after 23 March 2008 the final thresholds apply everywhere. -/
theorem threshold_after_phaseB (ms : MemberState) (d : Date) (hd : phaseBEnd < d) :
    ms.threshold d = finalThreshold ms.choice := by
  have h1 : phaseBEnd.toDays < d.toDays := hd
  have h2 : phaseAEnd.toDays < phaseBEnd.toDays := by decide
  unfold MemberState.threshold transitionalThreshold
  split
  · split
    · omega
    · split
      · omega
      · rfl
  · rfl

/-- Art. 10: a Member State with a general system cannot use the transitional thresholds. -/
theorem threshold_general_system (ms : MemberState) (h : ms.generalSystem = true) (d : Date) :
    ms.threshold d = finalThreshold ms.choice := by
  simp [MemberState.threshold, MemberState.art10Eligible, h]

/-- Arts. 3(1) and 10: applicability is monotone in headcount. -/
theorem applies_mono (ms : MemberState) (d : Date) {a b : Nat} (h : ms.applies d a = true)
    (hab : a ≤ b) : ms.applies d b = true := by
  unfold MemberState.applies at *
  have := of_decide_eq_true h
  exact decide_eq_true (by omega)

/-! ## Information and consultation (Arts. 4 and 9) -/

/-- Art. 4(2): the three subjects of information and consultation. -/
inductive Subject where
  /-- Art. 4(2)(a): recent and probable development of activities and economic situation. -/
  | development
  /-- Art. 4(2)(b): situation, structure and probable development of employment, anticipatory
  measures. -/
  | employment
  /-- Art. 4(2)(c): decisions likely to lead to substantial changes in work organisation or
  contractual relations. -/
  | substantialChange
  deriving DecidableEq, Repr

/-- Art. 4(2) and Art. 9(1): matters arising in an undertaking. -/
inductive Matter where
  | economicSituation
  | activitiesOutlook
  | employmentStructure
  | threatToEmployment
  | workOrganisationChange
  | contractualChange
  /-- A collective redundancy within Art. 2 of Directive 98/59/EC (Art. 9(1)). -/
  | collectiveRedundancy
  /-- A transfer within Art. 7 of Directive 2001/23/EC (Art. 9(1)). -/
  | transferOfUndertaking
  deriving DecidableEq, Repr

/-- Art. 4(2): the subject under which a matter falls. -/
def Matter.subject : Matter → Subject
  | .economicSituation | .activitiesOutlook => .development
  | .employmentStructure | .threatToEmployment => .employment
  | _ => .substantialChange

/-- Art. 9(1): procedures of other directives that apply alongside, without prejudice. -/
inductive OtherProcedure where
  /-- Art. 2 of Directive 98/59/EC. -/
  | collectiveRedundancies
  /-- Art. 7 of Directive 2001/23/EC. -/
  | transfers
  deriving DecidableEq, Repr

/-- Art. 9(1): the specific procedure that also applies to a matter. -/
def Matter.alsoGoverned : Matter → Option OtherProcedure
  | .collectiveRedundancy => some .collectiveRedundancies
  | .transferOfUndertaking => some .transfers
  | _ => none

/-- Art. 4(2)(c) with Art. 9(1): matters governed by the specific procedures are type (c). -/
theorem alsoGoverned_substantial (m : Matter) (h : m.alsoGoverned.isSome = true) :
    m.subject = .substantialChange := by
  cases m <;> simp [Matter.alsoGoverned] at h <;> rfl

/-- Art. 4(2) and (4)(e): what the default regime requires on a subject. -/
structure Obligation where
  /-- Information (Art. 4(2), (3)). -/
  inform : Bool
  /-- Consultation (Art. 4(2)(b), (c), (4)(a) to (d)). -/
  consult : Bool
  /-- Consultation with a view to reaching an agreement (Art. 4(4)(e)). -/
  aimAgreement : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2) and (4)(e): (a) information only; (b) information and consultation; (c) also with
a view to an agreement on decisions within the employer's powers. -/
def defaultObligation (s : Subject) (withinEmployerPowers : Bool) : Obligation :=
  match s with
  | .development => ⟨true, false, false⟩
  | .employment => ⟨true, true, false⟩
  | .substantialChange => ⟨true, true, withinEmployerPowers⟩

/-- Arts. 5 and 6(2): the regime governing a given case. -/
structure Regime where
  /-- Art. 5: arrangements defined by an agreement derogating from Art. 4. -/
  derogatingAgreement : Bool
  /-- Art. 6(2): by objective criteria, informing or consulting would seriously harm or be
  prejudicial to the undertaking (a specific case under national law). -/
  seriousHarm : Bool
  deriving DecidableEq, Repr

/-- Art. 4 with Arts. 5 and 6(2): the obligation that applies; `none` where an Art. 5 agreement
defines the arrangements instead. -/
def obligation (r : Regime) (s : Subject) (withinEmployerPowers : Bool) : Option Obligation :=
  if r.seriousHarm then some ⟨false, false, false⟩
  else if r.derogatingAgreement then none
  else some (defaultObligation s withinEmployerPowers)

/-- Arts. 4(3) and 4(4): what actually took place. -/
structure Process where
  /-- Information given. -/
  informed : Bool
  /-- Art. 4(3): at such time, in such fashion and with such content as to allow an adequate
  study and preparation for consultation. -/
  informationAdequate : Bool
  /-- Consultation held. -/
  consulted : Bool
  /-- Art. 4(4)(a): appropriate timing, method and content. -/
  appropriate : Bool
  /-- Art. 4(4)(b): at the relevant level of management and representation. -/
  relevantLevel : Bool
  /-- Art. 4(4)(c): on the basis of the information and of the representatives' opinion. -/
  basedOnInformationAndOpinion : Bool
  /-- Art. 4(4)(d): meeting with the employer, response and reasons for it. -/
  reasonedResponse : Bool
  /-- Art. 4(4)(e): with a view to reaching an agreement. -/
  aimedAtAgreement : Bool
  deriving DecidableEq, Repr

/-- Art. 4(3) and (4): a process satisfies an obligation. -/
def complies (o : Obligation) (p : Process) : Bool :=
  (!o.inform || (p.informed && p.informationAdequate)) &&
  (!o.consult || (p.consulted && p.appropriate && p.relevantLevel &&
    p.basedOnInformationAndOpinion && p.reasonedResponse)) &&
  (!o.aimAgreement || p.aimedAtAgreement)

/-- Art. 4(4)(e): under the default regime, decisions of type (c) within the employer's powers
require consultation aimed at an agreement. -/
theorem substantial_requires_agreement_aim (p : Process)
    (h : complies (defaultObligation .substantialChange true) p = true) :
    p.consulted = true ∧ p.aimedAtAgreement = true := by
  cases p with
  | mk a b c d e f g k =>
    cases c <;> cases k <;> simp [complies, defaultObligation] at h ⊢

/-- Art. 4(2)(a): development and economic situation require information only. -/
theorem development_information_only (w : Bool) :
    defaultObligation .development w = ⟨true, false, false⟩ := rfl

/-- Art. 4(4)(e): the agreement aim attaches only to subject (c) within the employer's powers. -/
theorem aimAgreement_iff (s : Subject) (w : Bool) :
    (defaultObligation s w).aimAgreement = true ↔ s = .substantialChange ∧ w = true := by
  cases s <;> cases w <;> simp [defaultObligation]

/-- Art. 4 with Art. 9(1): a collective redundancy within the employer's powers requires
consultation aimed at agreement under this Directive too. -/
theorem collectiveRedundancy_agreement_aim :
    defaultObligation Matter.collectiveRedundancy.subject true = ⟨true, true, true⟩ := rfl

/-- Art. 6(2): where serious harm is shown, no information or consultation is owed. -/
theorem seriousHarm_exempts (r : Regime) (h : r.seriousHarm = true) (s : Subject) (w : Bool) :
    obligation r s w = some ⟨false, false, false⟩ := by
  simp [obligation, h]

/-- Art. 4: with neither an Art. 5 agreement nor Art. 6(2), the default obligation applies. -/
theorem obligation_default (s : Subject) (w : Bool) :
    obligation ⟨false, false⟩ s w = some (defaultObligation s w) := rfl

/-! ## Agreements (Art. 5) -/

/-- Art. 5: an agreement of management and labour defining the arrangements. -/
structure Agreement where
  /-- The Member State has entrusted management and labour with defining them. -/
  entrusted : Bool
  /-- Respects the principles of Art. 1. -/
  respectsArt1 : Bool
  /-- Within the conditions and limitations laid down by the Member State. -/
  withinNationalLimits : Bool
  /-- Date of conclusion. -/
  concluded : Date
  deriving DecidableEq, Repr

/-- Art. 5: an agreement may derogate from Art. 4 when entrusted and within the limits. -/
def Agreement.mayDerogate (a : Agreement) : Bool :=
  a.entrusted && a.respectsArt1 && a.withinNationalLimits

/-- Art. 5: agreements may be concluded "at any time": the date does not matter. -/
theorem mayDerogate_any_time (a : Agreement) (d : Date) :
    ({ a with concluded := d } : Agreement).mayDerogate = a.mayDerogate := rfl

/-! ## Confidentiality (Art. 6) -/

/-- Art. 6(1): recipients of information held by representatives or experts. -/
inductive Recipient where
  | employee
  | thirdParty
  deriving DecidableEq, Repr

/-- Art. 6(1): a piece of information held by a representative or an expert. -/
structure Information where
  /-- Expressly provided in confidence. -/
  expresslyConfidential : Bool
  /-- In the legitimate interest of the undertaking or establishment. -/
  legitimateInterest : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): disclosure is allowed unless the information is confidential; for confidential
information, only where the Member State authorises onward disclosure and the recipient is bound
by confidentiality. Whether the term of office has ended is irrelevant. -/
def mayDisclose (msAllowsOnward : Bool) (i : Information) (_r : Recipient)
    (recipientBound : Bool) (_afterTermOfOffice : Bool) : Bool :=
  !(i.expresslyConfidential && i.legitimateInterest) || (msAllowsOnward && recipientBound)

/-- Art. 6(1): the duty continues after expiry of the term of office. -/
theorem confidentiality_survives_term (m : Bool) (i : Information) (r : Recipient) (b : Bool) :
    mayDisclose m i r b true = mayDisclose m i r b false := rfl

/-- Art. 6(1): confidential information never goes to a recipient not bound by confidentiality. -/
theorem no_disclosure_unbound (m : Bool) (i : Information) (r : Recipient) (t : Bool)
    (h1 : i.expresslyConfidential = true) (h2 : i.legitimateInterest = true) :
    mayDisclose m i r false t = false := by
  simp [mayDisclose, h1, h2]

/-- Art. 6(3): review procedures must be available where the employer requires confidentiality
or withholds information or consultation under Art. 6(1) or (2). -/
def reviewRequired (requiresConfidentiality withholds : Bool) : Bool :=
  requiresConfidentiality || withholds

/-! ## Protection, enforcement and national law (Arts. 1, 7, 8 and 9) -/

/-- Arts. 1(2), 7 and 8: the qualitative duties of a Member State, as Boolean inputs. -/
structure NationalLaw where
  /-- Art. 1(2): practical arrangements ensuring effectiveness. -/
  effectiveArrangements : Bool
  /-- Art. 7: adequate protection and guarantees for representatives. -/
  representativeProtection : Bool
  /-- Art. 8(1): adequate administrative or judicial procedures. -/
  enforcementProcedures : Bool
  /-- Art. 8(2): effective, proportionate and dissuasive sanctions against employers and
  representatives. -/
  sanctionsEffective : Bool
  /-- Art. 6(3): review procedures. -/
  reviewProcedures : Bool
  deriving DecidableEq, Repr

/-- Arts. 1(2), 6(3), 7 and 8: the qualitative duties are all met. -/
def NationalLaw.compliant (l : NationalLaw) : Bool :=
  l.effectiveArrangements && l.representativeProtection && l.enforcementProcedures &&
  l.sanctionsEffective && l.reviewProcedures

/-- Arts. 1(1), 4(1) and 9(3): national thresholds may be more favourable (lower) than the
Directive's. -/
def nationalThresholdValid (choice : ScopeChoice) (national : Nat) : Bool :=
  decide (national ≤ finalThreshold choice)

/-- Arts. 4(1) and 9(3): a more favourable national threshold covers every unit the Directive
covers. -/
theorem moreFavourable_covers (c : ScopeChoice) (nat n : Nat)
    (hv : nationalThresholdValid c nat = true) (h : inScope c n = true) : nat ≤ n := by
  unfold nationalThresholdValid at hv; unfold inScope at h
  have := of_decide_eq_true hv; have := of_decide_eq_true h; omega

/-- Art. 9(4): implementation is not a ground for regression: a national level of protection
(a threshold, lower is better) may not rise on implementation. -/
def noRegression (before after : Nat) : Bool := decide (after ≤ before)

/-- C-176/12 Association de médiation sociale: in a dispute between individuals, a national
provision incompatible with the Directive cannot be disapplied on the basis of Art. 27 of the
Charter, alone or with the Directive; disapplication is available only against the State. -/
def disapplicationAvailable (againstState : Bool) : Bool := againstState

/-! ## Counterexamples and witnesses -/

/-- Art. 3(1) with C-385/05: excluding young workers can take an undertaking of 50 out of scope,
so the validity of the counting method matters. -/
theorem exclusion_counterexample :
    let m : CountingMethod := ⟨fun c => c == .young⟩
    let ws := List.replicate 45 WorkerCategory.standard ++ List.replicate 5 WorkerCategory.young
    inScope .undertakings (headcount countAll ws) = true ∧
      inScope .undertakings (headcount m ws) = false ∧ ¬ m.valid := by
  refine ⟨by decide, by decide, fun h => ?_⟩
  have := h .young
  simp at this

/-- Arts. 4(4)(e) and 5: with a derogating agreement the default (c) duty does not apply, so the
agreement aim is not required by Art. 4 itself. -/
theorem agreement_counterexample :
    obligation ⟨true, false⟩ .substantialChange true = none := rfl

/-- Art. 4(4)(e): consultation on subject (b) complies without any aim of agreement. -/
theorem employment_no_agreement_aim :
    complies (defaultObligation .employment true)
      ⟨true, true, true, true, true, true, true, false⟩ = true := rfl

/-- Arts. 3, 4 and 10: non-vacuity witness: an undertaking of 120 employees in an eligible
Member State using Art. 10 was outside scope in 2006, inside in 2007-2008, and a complete
process on a (c) decision complies. -/
theorem witness :
    let ms : MemberState := ⟨.undertakings, false, false, true⟩
    ms.applies ⟨2006, 6, 1⟩ 120 = false ∧ ms.applies ⟨2007, 6, 1⟩ 120 = true ∧
      complies (defaultObligation .substantialChange true)
        ⟨true, true, true, true, true, true, true, true⟩ = true := by
  decide

end EuLaw.Social.InformationConsultation
