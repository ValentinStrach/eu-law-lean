import EuLawLean.Competition.StateAidProcedure
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Transparency Directive 2006/111/EC: financial relations with public undertakings

Commission Directive 2006/111/EC of 16 November 2006 on the transparency of financial relations
between Member States and public undertakings as well as on financial transparency within
certain undertakings (codified version), OJ L 318, 17.11.2006, p. 17,
ELI <http://data.europa.eu/eli/dir/2006/111/oj>.

Version used: consolidated text 02006L0111-20250810, retrieved from CELLAR, which includes the
only amending act recorded by CELLAR, Commission Directive (EU) 2025/1442 of 18 July 2025
amending Directive 2006/111/EC regarding reporting obligations (OJ L, 21.7.2025). In that
version Art. 2(c) and Arts. 8 and 9 are deleted: the annual reporting duty on public
undertakings in the manufacturing sector (former Art. 8 and the definition of that sector in
former Art. 2(c)) no longer exists and is not modelled. No later amending act is recorded.

## Checked figures and rules

* Art. 1(1): transparency of public funds made available directly by public authorities to
  public undertakings, or through public undertakings or financial institutions, and of their
  actual use; Art. 1(2): separate accounts show costs and revenues of different activities and
  the allocation methods.
* Art. 2(a): public authorities include the State and regional, local and all other
  territorial authorities. Art. 2(b): a public undertaking is one over which public authorities
  may exercise, directly or indirectly, a dominant influence by ownership, financial
  participation or governing rules; dominant influence is presumed when they (i) hold the major
  part of the subscribed capital, (ii) control the majority of the votes attaching to shares,
  or (iii) can appoint more than half of the administrative, managerial or supervisory body.
* Art. 2(d): an undertaking required to maintain separate accounts enjoys a special or exclusive
  right (Art. 106(1) TFEU, ex Art. 86(1) EC) or is entrusted with a service of general economic
  interest (SGEI, Art. 106(2) TFEU), receives public service compensation in any form for it,
  and carries on other activities. Art. 2(e): different activities. Art. 2(f): exclusive rights
  reserve an activity in an area to one undertaking. Art. 2(g): special rights go to a limited
  number of undertakings otherwise than on objective, proportional and non-discriminatory
  criteria, in the three forms (i) to (iii).
* Art. 3: the transparency covers in particular (a) setting-off of operating losses, (b)
  provision of capital, (c) non-refundable grants or loans on privileged terms, (d) forgoing
  profits or the recovery of sums due, (e) forgoing a normal return on public funds, (f)
  compensation for financial burdens imposed by public authorities.
* Art. 4(1): separate internal accounts per activity, all costs and revenues assigned or
  allocated on consistently applied and objectively justifiable cost accounting principles,
  clearly established; Art. 4(2): only where no specific Union provisions apply.
* Art. 5(1) (Art. 1(1) transparency does not apply to): (a) services not liable to affect trade
  between Member States to an appreciable extent; (b) central banks; (c) deposits of public
  funds with public credit institutions on normal commercial terms; (d) public undertakings
  with a total annual net turnover below EUR 40 million over the two preceding financial years;
  for public credit institutions a balance sheet total of EUR 800 million.
* Art. 5(2) (Art. 1(2) separate accounts do not apply to): (a) services not liable to affect
  trade appreciably; (b) the same EUR 40 million and EUR 800 million thresholds over the two
  financial years preceding the year in which the right or the SGEI is held; (c) SGEI
  undertakings whose compensation was fixed for an appropriate period following an open,
  transparent and non-discriminating procedure.
* Art. 6(1): information on Art. 1(1) relations is kept for five years from the end of the
  financial year in which the funds were made available, or of the later financial year in
  which they are used; Art. 6(2): Art. 1(2) information for five years from the end of the
  financial year it refers to; Art. 6(3): supplied to the Commission on request.
* Art. 7: the Commission does not disclose information covered by professional secrecy, but may
  publish general information or surveys not relating to particular public undertakings.
* Art. 10: Directive 80/723/EEC is repealed and references to it are read as references to this
  Directive. Art. 11: entry into force on 20 December 2006. Art. 12: addressed to the Member
  States.

Amounts are in euro cents. Periods of years follow Art. 3(2)(c) of Regulation 1182/71
(`EuLaw.Time.Reg1182_71.Period.lastDay`).

## Case law (read on CELLAR in this run)

* C-160/19 P Comune di Milano v Commission (10 December 2020): the appeal was dismissed. Paras.
  34 to 37: where the State can, by exercising its dominant influence over an undertaking,
  direct the use of its resources, those resources are State resources; the General Court could
  infer this from almost entire public shareholding and public appointment of the board, and the
  reference to Art. 2(b) of this Directive did not invalidate that finding. Used in
  `viaPublicUndertaking`, which feeds `StateAidProcedure.Measure`.
* C-516/19 NMI Technologietransfer (24 September 2020), para. 50: the Court relied on the
  Art. 2(a) definition of public authorities (State, regional, local and other territorial
  authorities) when reading "public body" in the SME definition of Regulation 651/2014.

## Assumptions

* Art. 2(b)(i): "the major part" of the subscribed capital is read as more than half, like the
  majority of votes in (ii) and "more than half" in (iii).
* Art. 2(b): the holdings of all public authorities and of bodies through which they hold
  indirectly are added up ("these authorities, directly or indirectly"); whether a holder counts
  as public is an input.
* Art. 2(b): the text says dominant influence "shall be presumed"; whether the presumption is
  rebuttable is not stated, so rebuttal is an input (`rebutted`). Dominant influence by other
  means (financial participation, governing rules) is also an input.
* Art. 2(d): the compensation condition is read as applying to both limbs (special or exclusive
  right holders and SGEI undertakings), as the text is written in one sentence.
* Art. 5(1)(d) and 5(2)(b): "total annual net turnover over the period of the two financial
  years" is read as an annual turnover (or balance sheet total) below the threshold in each of
  the two years. The other reading (the sum of the two years) is shown in `belowSumReading` and
  differs (`readings_differ`).
* Art. 5(1)(a) and 5(2)(a) are tied to services; the model takes the appreciable effect on trade
  as an input per flow (Art. 5(1)) and per undertaking (Art. 5(2)).
* Art. 6: the five-year retention is a minimum duty to keep information, so the Art. 3(4)
  extension of Regulation 1182/71 to the next working day is not applied; applying it would only
  lengthen the period (`Reg1182_71.lastDay_le_periodEnd`).
* The deletions made by Directive 2025/1442 are dated from its entry into force, the twentieth
  day after publication (10 August 2025, the date of the consolidated version); the text of
  2025/1442 itself was not read in this run.

Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Competition.TransparencyDirective

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates: Arts. 10 and 11, Directive 2025/1442 -/

/-- Art. 11: entry into force on 20 December 2006. -/
def inForce : Date := ⟨2006, 12, 20⟩

/-- Directive 2025/1442 (amending Arts. 2, 8 and 9): publication in the OJ on 21 July 2025. -/
def amend2025Published : Date := ⟨2025, 7, 21⟩

/-- Directive 2025/1442: entry into force on 10 August 2025 (date of the consolidated version
02006L0111-20250810), from which Art. 2(c) and Arts. 8 and 9 are deleted. -/
def amend2025InForce : Date := ⟨2025, 8, 10⟩

/-- Art. 2(c), 8 and 9 as deleted by Directive 2025/1442: entry into force of the deletion on the
twentieth day after publication, computed with
the reusable rule of `OfficialJournal.entryIntoForce`. -/
theorem amend2025_inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce amend2025Published none = amend2025InForce := by
  decide

/-- Arts. 2(c), 8 and 9: the former reporting duty on manufacturing undertakings applies only
before the entry into force of Directive 2025/1442 (Assumption: dated from that day). -/
def manufacturingReportingInForce (d : Date) : Bool := decide (d < amend2025InForce)

/-- Art. 10: acts to which a reference may point. -/
inductive Act where
  /-- Directive 80/723/EEC, repealed by Art. 10. -/
  | dir80_723
  /-- Directive 2006/111/EC. -/
  | dir2006_111
  deriving DecidableEq, Repr

/-- Art. 10, second paragraph: references to the repealed Directive 80/723/EEC are construed as
references to this Directive (read with the correlation table in Annex II). -/
def Act.readAs : Act → Act
  | _ => .dir2006_111

/-! ## Art. 2(a) and (b): public authorities and public undertakings -/

/-- Art. 2(a): the public authorities (the State and regional, local and other territorial
authorities). -/
inductive Authority where
  /-- The State. -/
  | state
  /-- Regional authorities. -/
  | regional
  /-- Local authorities. -/
  | localAuthority
  /-- All other territorial authorities. -/
  | otherTerritorial
  deriving DecidableEq, Repr

/-- Art. 2(b): a holder of capital, votes or appointment rights in an undertaking. -/
structure Holder where
  /-- A public authority (Art. 2(a)), or a body through which public authorities hold
  indirectly. -/
  isPublic : Bool
  /-- Subscribed capital held, in cents. -/
  capital : Nat
  /-- Votes attaching to the shares held. -/
  votes : Nat
  /-- Members of the administrative, managerial or supervisory body it can appoint. -/
  appoints : Nat
  deriving DecidableEq, Repr

/-- Art. 2(b): sum of a quantity over the public holders (direct or indirect). -/
def publicSum (f : Holder → Nat) : List Holder → Nat
  | [] => 0
  | h :: t => (if h.isPublic then f h else 0) + publicSum f t

/-- Helper for Art. 2(b): adding a holder never lowers the public total. -/
theorem publicSum_le_cons (f : Holder → Nat) (h : Holder) (t : List Holder) :
    publicSum f t ≤ publicSum f (h :: t) := by
  simp only [publicSum]
  split <;> omega

/-- Art. 2(b): the facts on an undertaking relevant to dominant influence. -/
structure Undertaking where
  /-- Subscribed capital, in cents. -/
  subscribedCapital : Nat
  /-- Votes attaching to the shares issued. -/
  totalVotes : Nat
  /-- Members of the administrative, managerial or supervisory body. -/
  bodyMembers : Nat
  /-- Holders of capital, votes or appointment rights. -/
  holders : List Holder
  /-- Dominant influence established by other means: ownership, financial participation or the
  rules which govern the undertaking. -/
  influenceInFact : Bool
  /-- The presumption of Art. 2(b), second subparagraph, has been rebutted (Assumption). -/
  rebutted : Bool
  deriving Repr

/-- Art. 2(b)(i): public authorities hold the major part of the subscribed capital. -/
def Undertaking.majorityCapital (u : Undertaking) : Bool :=
  decide (u.subscribedCapital < 2 * publicSum Holder.capital u.holders)

/-- Art. 2(b)(ii): public authorities control the majority of the votes. -/
def Undertaking.majorityVotes (u : Undertaking) : Bool :=
  decide (u.totalVotes < 2 * publicSum Holder.votes u.holders)

/-- Art. 2(b)(iii): public authorities can appoint more than half of the body. -/
def Undertaking.majorityAppointments (u : Undertaking) : Bool :=
  decide (u.bodyMembers < 2 * publicSum Holder.appoints u.holders)

/-- Art. 2(b), second subparagraph: dominant influence is presumed if any of (i) to (iii)
holds. -/
def Undertaking.presumed (u : Undertaking) : Bool :=
  u.majorityCapital || u.majorityVotes || u.majorityAppointments

/-- Art. 2(b): a public undertaking. -/
def Undertaking.isPublic (u : Undertaking) : Bool :=
  u.influenceInFact || (u.presumed && !u.rebutted)

/-- Art. 2(b): an unrebutted presumption makes the undertaking public. -/
theorem isPublic_of_presumed (u : Undertaking) (hp : u.presumed = true)
    (hr : u.rebutted = false) : u.isPublic = true := by
  simp [Undertaking.isPublic, hp, hr]

/-- Art. 2(b)(i): a public majority of the capital suffices, without the other criteria. -/
theorem isPublic_of_capital (u : Undertaking) (hc : u.majorityCapital = true)
    (hr : u.rebutted = false) : u.isPublic = true :=
  isPublic_of_presumed u (by simp [Undertaking.presumed, hc]) hr

/-- Art. 2(b)(iii): appointing more than half of the body suffices, even with a minority of the
capital and votes. -/
theorem isPublic_of_appointments (u : Undertaking) (ha : u.majorityAppointments = true)
    (hr : u.rebutted = false) : u.isPublic = true :=
  isPublic_of_presumed u (by simp [Undertaking.presumed, ha]) hr

/-- Art. 2(b): without any of (i) to (iii) and without dominant influence in fact, the
undertaking is not public. -/
theorem not_public (u : Undertaking) (hp : u.presumed = false)
    (hf : u.influenceInFact = false) : u.isPublic = false := by
  simp [Undertaking.isPublic, hp, hf]

/-- Art. 2(b): adding a holder keeps the presumption ("directly or indirectly", holdings of
several authorities add up). -/
theorem presumed_add_holder (u : Undertaking) (h : Holder) (hu : u.presumed = true) :
    ({ u with holders := h :: u.holders }).presumed = true := by
  have h1 := publicSum_le_cons Holder.capital h u.holders
  have h2 := publicSum_le_cons Holder.votes h u.holders
  have h3 := publicSum_le_cons Holder.appoints h u.holders
  simp only [Undertaking.presumed, Undertaking.majorityCapital, Undertaking.majorityVotes,
    Undertaking.majorityAppointments, Bool.or_eq_true, decide_eq_true_eq] at hu ⊢
  omega

/-- Art. 2(b): a public undertaking stays public when a further holder is added. -/
theorem isPublic_add_holder (u : Undertaking) (h : Holder) (hu : u.isPublic = true) :
    ({ u with holders := h :: u.holders }).isPublic = true := by
  simp only [Undertaking.isPublic, Bool.or_eq_true, Bool.and_eq_true] at hu ⊢
  rcases hu with hf | ⟨hp, hr⟩
  · exact Or.inl hf
  · exact Or.inr ⟨presumed_add_holder u h hp, hr⟩

/-! ## Art. 2(d) to (g): special and exclusive rights, separate accounts -/

/-- Art. 2(g)(i) to (iii): the forms of a special right. -/
inductive SpecialForm where
  /-- (i) limits to two or more the number of undertakings authorised. -/
  | limitsNumber
  /-- (ii) designates several competing undertakings as authorised. -/
  | designatesCompetitors
  /-- (iii) confers legal or regulatory advantages substantially affecting others' ability to
  provide the same service in the same area on substantially equivalent conditions. -/
  | confersAdvantage
  deriving DecidableEq, Repr

/-- Art. 2(f) and (g): a grant of rights by a Member State. -/
structure Grant where
  /-- Granted through a legislative, regulatory or administrative instrument. -/
  byInstrument : Bool
  /-- Concerns a service or activity within a given geographical area. -/
  withinArea : Bool
  /-- Number of undertakings benefiting. -/
  holders : Nat
  /-- The selection follows objective, proportional and non-discriminatory criteria. -/
  objectiveCriteria : Bool
  /-- The form of the grant for Art. 2(g). -/
  form : SpecialForm
  deriving DecidableEq, Repr

/-- Art. 2(f): an exclusive right reserves the activity in the area to one undertaking. -/
def Grant.exclusive (g : Grant) : Bool :=
  g.byInstrument && g.withinArea && g.holders == 1

/-- Art. 2(g)(i) and (ii) need at least two undertakings; (iii) any undertaking or
undertakings. -/
def SpecialForm.minHolders : SpecialForm → Nat
  | .limitsNumber => 2
  | .designatesCompetitors => 2
  | .confersAdvantage => 1

/-- Art. 2(g): a special right, granted otherwise than on objective, proportional and
non-discriminatory criteria. -/
def Grant.special (g : Grant) : Bool :=
  g.byInstrument && g.withinArea && !g.objectiveCriteria && decide (g.form.minHolders ≤ g.holders)

/-- Art. 2(g): a grant on objective, proportional and non-discriminatory criteria is not a
special right. -/
theorem objective_not_special (g : Grant) (h : g.objectiveCriteria = true) :
    g.special = false := by
  simp [Grant.special, h]

/-- Art. 2(f) and 2(g)(i): an exclusive right is never a special right of form (i). -/
theorem exclusive_not_special_i (g : Grant) (hf : g.form = .limitsNumber)
    (he : g.exclusive = true) : g.special = false := by
  simp only [Grant.exclusive, Bool.and_eq_true, beq_iff_eq] at he
  simp [Grant.special, hf, SpecialForm.minHolders, he.2]

/-- Art. 2(f) and 2(g)(iii): the two notions are not exclusive; a single undertaking given an
advantage outside objective criteria holds a right that is both. -/
theorem exclusive_and_special_iii :
    let g : Grant := ⟨true, true, 1, false, .confersAdvantage⟩
    g.exclusive = true ∧ g.special = true := by
  decide

/-- Art. 2(d): the profile of an undertaking for the separate accounts duty. -/
structure Profile where
  /-- Enjoys a special or exclusive right granted under Art. 106(1) TFEU (ex Art. 86(1) EC). -/
  specialOrExclusive : Bool
  /-- Entrusted with an SGEI under Art. 106(2) TFEU (ex Art. 86(2) EC). -/
  sgei : Bool
  /-- Receives public service compensation in any form whatsoever for that service. -/
  compensation : Bool
  /-- Carries on other activities (Art. 2(e)). -/
  otherActivities : Bool
  deriving DecidableEq, Repr

/-- Art. 2(d): an undertaking required to maintain separate accounts. -/
def Profile.mustSeparate (p : Profile) : Bool :=
  (p.specialOrExclusive || p.sgei) && p.compensation && p.otherActivities

/-- Art. 2(d): an undertaking active only in the SGEI has no separate accounts duty. -/
theorem single_activity_no_duty (p : Profile) (h : p.otherActivities = false) :
    p.mustSeparate = false := by
  simp [Profile.mustSeparate, h]

/-- Art. 2(d): without public service compensation there is no separate accounts duty. -/
theorem no_compensation_no_duty (p : Profile) (h : p.compensation = false) :
    p.mustSeparate = false := by
  simp [Profile.mustSeparate, h]

/-! ## Arts. 1(1) and 3: financial relations -/

/-- Art. 3(a) to (f): the aspects of financial relations covered "in particular". -/
inductive Relation where
  /-- (a) setting-off of operating losses. -/
  | settingOffLosses
  /-- (b) provision of capital. -/
  | capital
  /-- (c) non-refundable grants, or loans on privileged terms. -/
  | grantOrPrivilegedLoan
  /-- (d) financial advantages by forgoing profits or the recovery of sums due. -/
  | forgoingProfitsOrRecovery
  /-- (e) forgoing a normal return on public funds used. -/
  | forgoingNormalReturn
  /-- (f) compensation for financial burdens imposed by the public authorities. -/
  | compensationForBurdens
  /-- Any other financial relation (the list of Art. 3 is not exhaustive). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3: the relation is one of those listed. -/
def Relation.listed : Relation → Bool
  | .other => false
  | _ => true

/-- Art. 1(1)(a) and (b): how public funds reach the public undertaking. -/
inductive Channel where
  /-- (a) directly from public authorities. -/
  | direct
  /-- (b) through the intermediary of a public undertaking. -/
  | viaPublicUndertaking
  /-- (b) through the intermediary of a financial institution. -/
  | viaFinancialInstitution
  deriving DecidableEq, Repr

/-- Art. 1(1) and 3: a flow of public funds to a public undertaking. -/
structure Flow where
  /-- Art. 3: the aspect of the financial relation. -/
  relation : Relation
  /-- Art. 1(1)(a) or (b): the channel. -/
  channel : Channel
  /-- Art. 5(1)(a): the service concerned is not liable to affect trade between Member States
  to an appreciable extent. -/
  noAppreciableTradeEffect : Bool
  /-- Art. 5(1)(c): a deposit of public funds placed by public authorities on normal commercial
  terms. -/
  depositOnNormalTerms : Bool
  deriving DecidableEq, Repr

/-! ## Art. 5: exclusions -/

/-- Art. 5(1)(b) and (c), 5(1)(d) and 5(2)(b): the kind of undertaking. -/
inductive Kind where
  /-- Any other public undertaking. -/
  | ordinary
  /-- A central bank. -/
  | centralBank
  /-- A public credit institution. -/
  | publicCreditInstitution
  deriving DecidableEq, Repr

/-- Art. 5(1)(d) and 5(2)(b): EUR 40 million of annual net turnover, in cents. -/
def turnoverThreshold : Nat := 4000000000

/-- Art. 5(1)(d) and 5(2)(b): EUR 800 million of balance sheet total for public credit
institutions, in cents. -/
def creditThreshold : Nat := 80000000000

/-- Art. 5(1)(d) and 5(2)(b): the size of an undertaking over the two preceding financial
years. -/
structure Size where
  /-- Kind of undertaking. -/
  kind : Kind
  /-- Annual net turnover (balance sheet total for a public credit institution), in cents, in
  the second financial year preceding the relevant year. -/
  prev2 : Nat
  /-- The same figure for the financial year immediately preceding the relevant year. -/
  prev1 : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1)(d) and 5(2)(b): the threshold that applies to the undertaking. -/
def Kind.threshold : Kind → Nat
  | .publicCreditInstitution => creditThreshold
  | _ => turnoverThreshold

/-- Art. 5(1)(d) and 5(2)(b): below the threshold in each of the two preceding financial years
(Assumption). -/
def Size.below (s : Size) : Bool :=
  decide (s.prev2 < s.kind.threshold) && decide (s.prev1 < s.kind.threshold)

/-- Art. 5(1)(d) and 5(2)(b): the other reading, the sum of the two years below the threshold;
shown for comparison, not used. -/
def Size.belowSumReading (s : Size) : Bool :=
  decide (s.prev2 + s.prev1 < s.kind.threshold)

/-- Art. 5(1)(d): the two readings differ (EUR 30 million in each year). -/
theorem readings_differ :
    let s : Size := ⟨.ordinary, 3000000000, 3000000000⟩
    s.below = true ∧ s.belowSumReading = false := by
  decide

/-- Art. 5(1)(d): the sum reading is the stricter one (helper showing the chosen reading never
excludes fewer undertakings). -/
theorem below_of_sumReading (s : Size) (h : s.belowSumReading = true) : s.below = true := by
  simp only [Size.belowSumReading, Size.below, decide_eq_true_eq, Bool.and_eq_true] at h ⊢
  omega

/-- Art. 5(1)(d): the size exclusion is monotone; an undertaking smaller in both years is also
excluded. -/
theorem below_mono (s t : Size) (hk : s.kind = t.kind) (h2 : s.prev2 ≤ t.prev2)
    (h1 : s.prev1 ≤ t.prev1) (ht : t.below = true) : s.below = true := by
  simp only [Size.below, decide_eq_true_eq, Bool.and_eq_true] at ht ⊢
  rw [hk]
  omega

/-- Art. 5(1)(d): exactly EUR 40 million is not "less than" EUR 40 million. -/
theorem threshold_not_below : (⟨.ordinary, turnoverThreshold, 0⟩ : Size).below = false := by
  decide

/-- Art. 5(1)(d), second sentence: a public credit institution with a balance sheet total of
EUR 799 million in both years is excluded, though above EUR 40 million. -/
theorem credit_institution_threshold :
    (⟨.publicCreditInstitution, 79900000000, 79900000000⟩ : Size).below = true ∧
    (⟨.ordinary, 79900000000, 79900000000⟩ : Size).below = false := by
  decide

/-- Art. 5(1): the flow is excluded from the Art. 1(1) transparency. -/
def excludedArt5_1 (s : Size) (f : Flow) : Bool :=
  f.noAppreciableTradeEffect
    || s.kind == .centralBank
    || (s.kind == .publicCreditInstitution && f.depositOnNormalTerms)
    || s.below

/-- Arts. 1(1), 2(b) and 5(1): the transparency of Art. 1(1) applies to the flow. -/
def art1_1Applies (u : Undertaking) (s : Size) (f : Flow) : Bool :=
  u.isPublic && !excludedArt5_1 s f

/-- Art. 5(1)(b): financial relations with central banks are always excluded. -/
theorem central_bank_excluded (u : Undertaking) (s : Size) (f : Flow)
    (h : s.kind = .centralBank) : art1_1Applies u s f = false := by
  simp [art1_1Applies, excludedArt5_1, h]

/-- Arts. 1(1) and 2(b): no transparency duty for an undertaking that is not public. -/
theorem private_not_covered (u : Undertaking) (s : Size) (f : Flow) (h : u.isPublic = false) :
    art1_1Applies u s f = false := by
  simp [art1_1Applies, h]

/-- Art. 5(1)(c): a deposit on normal terms is excluded for a public credit institution only;
the same flag has no effect for an ordinary public undertaking. -/
theorem deposit_only_credit_institutions :
    let f : Flow := ⟨.other, .direct, false, true⟩
    excludedArt5_1 ⟨.publicCreditInstitution, 100000000000, 100000000000⟩ f = true ∧
    excludedArt5_1 ⟨.ordinary, 100000000000, 100000000000⟩ f = false := by
  decide

/-- Art. 5(2): facts on an undertaking for the separate accounts duty in a given year. -/
structure AccountsCase where
  /-- Art. 2(d): the profile. -/
  profile : Profile
  /-- Art. 5(2)(b): size over the two financial years preceding the year concerned. -/
  size : Size
  /-- Art. 5(2)(a): its services are not liable to affect trade between Member States to an
  appreciable extent. -/
  noAppreciableTradeEffect : Bool
  /-- Art. 5(2)(c): the SGEI compensation was fixed for an appropriate period following an
  open, transparent and non-discriminating procedure. -/
  openProcedure : Bool
  /-- Art. 4(2): the activities are covered by specific Union provisions. -/
  specificUnionRules : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the undertaking is excluded from the Art. 1(2) transparency. -/
def AccountsCase.excluded (c : AccountsCase) : Bool :=
  c.noAppreciableTradeEffect || c.size.below || (c.profile.sgei && c.openProcedure)

/-- Arts. 2(d), 4 and 5(2): the undertaking must keep separate accounts under Art. 4(1). -/
def AccountsCase.art4Applies (c : AccountsCase) : Bool :=
  c.profile.mustSeparate && !c.excluded && !c.specificUnionRules

/-- Art. 5(2)(c): SGEI compensation fixed by an open procedure removes the duty. -/
theorem open_procedure_excluded (c : AccountsCase) (hs : c.profile.sgei = true)
    (ho : c.openProcedure = true) : c.art4Applies = false := by
  simp [AccountsCase.art4Applies, AccountsCase.excluded, hs, ho]

/-- Art. 5(2)(c) covers SGEI undertakings only: an open procedure does not help an undertaking
holding only a special or exclusive right. -/
theorem open_procedure_needs_sgei :
    let c : AccountsCase :=
      ⟨⟨true, false, true, true⟩, ⟨.ordinary, 9000000000, 9000000000⟩, false, true, false⟩
    c.art4Applies = true := by
  decide

/-- Arts. 4(1) and 5(2)(b): the separate accounts duty never applies below the threshold. -/
theorem small_excluded (c : AccountsCase) (h : c.size.below = true) : c.art4Applies = false := by
  simp [AccountsCase.art4Applies, AccountsCase.excluded, h]

/-! ## Art. 4(1): separate accounts -/

/-- Art. 2(e) and 4(1)(a): the internal account of one activity. -/
structure ActivityAccount where
  /-- Products or services under the special or exclusive right, or the SGEI (Art. 2(e)). -/
  covered : Bool
  /-- Costs assigned or allocated to the activity, in cents. -/
  costs : Nat
  /-- Revenues assigned or allocated to the activity, in cents. -/
  revenues : Nat
  deriving DecidableEq, Repr

/-- Art. 4(1)(b): total costs assigned over the activity accounts. -/
def sumCosts : List ActivityAccount → Nat
  | [] => 0
  | a :: t => a.costs + sumCosts t

/-- Art. 4(1)(b): total revenues assigned over the activity accounts. -/
def sumRevenues : List ActivityAccount → Nat
  | [] => 0
  | a :: t => a.revenues + sumRevenues t

/-- Art. 1(2)(a): costs of the covered activities (rights or SGEI). -/
def coveredCosts : List ActivityAccount → Nat
  | [] => 0
  | a :: t => (if a.covered then a.costs else 0) + coveredCosts t

/-- Art. 1(2)(a): costs of the other activities. -/
def otherCosts : List ActivityAccount → Nat
  | [] => 0
  | a :: t => (if a.covered then 0 else a.costs) + otherCosts t

/-- Art. 1(2)(a): the costs split exactly between covered and other activities. -/
theorem sumCosts_split (l : List ActivityAccount) : sumCosts l = coveredCosts l + otherCosts l := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [sumCosts, coveredCosts, otherCosts]
    split <;> omega

/-- Art. 4(1): the separate accounts of an undertaking for a financial year. -/
structure Accounts where
  /-- Art. 4(1)(a): one internal account per different activity. -/
  activities : List ActivityAccount
  /-- Total costs of the undertaking, in cents. -/
  totalCosts : Nat
  /-- Total revenues of the undertaking, in cents. -/
  totalRevenues : Nat
  /-- Art. 4(1)(b): allocation on consistently applied and objectively justifiable cost
  accounting principles (qualitative input). -/
  principlesJustified : Bool
  /-- Art. 4(1)(c): the cost accounting principles are clearly established. -/
  principlesEstablished : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1)(a): covered and other activities have separate accounts. -/
def Accounts.separated (a : Accounts) : Bool :=
  a.activities.any (·.covered) && a.activities.any (fun x => !x.covered)

/-- Art. 4(1)(b): all costs and revenues are assigned or allocated. -/
def Accounts.fullyAllocated (a : Accounts) : Bool :=
  sumCosts a.activities == a.totalCosts && sumRevenues a.activities == a.totalRevenues

/-- Art. 4(1): the accounts comply. -/
def Accounts.compliant (a : Accounts) : Bool :=
  a.separated && a.fullyAllocated && a.principlesJustified && a.principlesEstablished

/-- Art. 4(1)(b) with Art. 1(2)(a): in compliant accounts the costs of the covered and of the
other activities add up to the total costs. -/
theorem compliant_costs_split (a : Accounts) (h : a.compliant = true) :
    coveredCosts a.activities + otherCosts a.activities = a.totalCosts := by
  simp only [Accounts.compliant, Accounts.fullyAllocated, Bool.and_eq_true, beq_iff_eq] at h
  rw [← sumCosts_split]
  exact h.1.1.2.1

/-! ## Arts. 6 and 7: keeping and disclosing information -/

/-- Art. 6(1): the financial year from whose end the period runs: that of availability of the
funds, or the later one in which they are used. Dates are financial year ends. -/
def art6_1Start (available : Date) (laterUse : Option Date) : Date :=
  match laterUse with
  | some u => if available < u then u else available
  | none => available

/-- Art. 6(1) and (2): end of the five-year retention period from the end of a financial year
(a period of years under Art. 3(2)(c) of Regulation 1182/71). -/
def retentionEnd (fyEnd : Date) : Date := fyEnd.addMonths 60

/-- Art. 6: `retentionEnd` is the last day of a five-year period under Regulation 1182/71. -/
theorem retentionEnd_eq_period (fyEnd : Date) :
    (retentionEnd fyEnd).toDays = (Period.years 5).lastDay fyEnd := rfl

/-- Art. 6(1): end of the retention of information on Art. 1(1) financial relations. -/
def art6_1End (available : Date) (laterUse : Option Date) : Date :=
  retentionEnd (art6_1Start available laterUse)

/-- Art. 6(2): end of the retention of information on the financial and organisational
structure (Art. 1(2)), from the end of the financial year it refers to. -/
def art6_2End (fyEnd : Date) : Date := retentionEnd fyEnd

/-- Art. 6(1): the start is never before the end of the year of availability. -/
theorem start_ge_available (a : Date) (u : Option Date) : a ≤ art6_1Start a u := by
  cases u with
  | none => exact Nat.le_refl _
  | some x =>
    simp only [art6_1Start]
    split
    · rename_i h
      exact Nat.le_of_lt h
    · exact Nat.le_refl _

/-- Helper for Art. 6(1): the start is a valid date if both financial year ends are. -/
theorem start_valid {a : Date} {u : Option Date} (ha : a.Valid) (hu : ∀ x, u = some x → x.Valid) :
    (art6_1Start a u).Valid := by
  cases u with
  | none => exact ha
  | some x =>
    simp only [art6_1Start]
    split
    · exact hu x rfl
    · exact ha

/-- Art. 6(1), second sentence: a later use of the funds never shortens the retention. -/
theorem later_use_extends {a : Date} {u : Option Date} (ha : a.Valid)
    (hu : ∀ x, u = some x → x.Valid) : art6_1End a none ≤ art6_1End a u :=
  Date.addMonths_mono ha (start_valid ha hu) (start_ge_available a u) 60

/-- Art. 6: the retention ends no earlier than the end of the financial year. -/
theorem fyEnd_le_retentionEnd {d : Date} (hd : d.Valid) : d ≤ retentionEnd d :=
  Date.toDays_le_addMonths hd 60

/-- Art. 6: retention is monotone in the end of the financial year. -/
theorem retentionEnd_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    retentionEnd a ≤ retentionEnd b :=
  Date.addMonths_mono ha hb h 60

/-- Art. 6(1) and (2): information must be kept at the Commission's disposal on day `d`. -/
def mustKeep (fyEnd d : Date) : Bool := decide (d ≤ retentionEnd fyEnd)

/-- Art. 7: information supplied to the Commission under Art. 6(3). -/
structure Info where
  /-- Of a kind covered by the obligation of professional secrecy. -/
  secret : Bool
  /-- Contains information relating to particular public undertakings. -/
  relatesToParticular : Bool
  deriving DecidableEq, Repr

/-- Art. 7: Art. 7 does not prevent the Commission from publishing the information: it is not
covered by professional secrecy, or it is general information or a survey not relating to
particular public undertakings. -/
def Info.mayPublish (i : Info) : Bool := !i.secret || !i.relatesToParticular

/-- Art. 7, first paragraph: secret information on a particular undertaking is not disclosed. -/
theorem secret_particular_not_published (i : Info) (hs : i.secret = true)
    (hp : i.relatesToParticular = true) : i.mayPublish = false := by
  simp [Info.mayPublish, hs, hp]

/-- Art. 7, second paragraph: general surveys may always be published. -/
theorem general_published (i : Info) (h : i.relatesToParticular = false) :
    i.mayPublish = true := by
  simp [Info.mayPublish, h]

/-! ## Link with State aid (Art. 107(1) TFEU, `StateAidProcedure`) -/

open EuLaw.Competition.StateAidProcedure in
/-- Art. 2(b) with C-160/19 P, paras. 34 to 37: funds granted by a public undertaking whose use
the State can direct through its dominant influence are State resources. Imputability remains a
separate input of the measure. -/
def viaPublicUndertaking (u : Undertaking) (stateCanDirect : Bool) (m : Measure) : Measure :=
  { m with stateResources := m.stateResources || (u.isPublic && stateCanDirect) }

open EuLaw.Competition.StateAidProcedure in
/-- Art. 2(b) and C-160/19 P: a public undertaking's funds directed by the State are State
resources. -/
theorem viaPublicUndertaking_resources (u : Undertaking) (m : Measure) (hu : u.isPublic = true) :
    (viaPublicUndertaking u true m).stateResources = true := by
  simp [viaPublicUndertaking, hu]

open EuLaw.Competition.StateAidProcedure in
/-- Art. 2(b): public ownership alone does not make a measure aid; it is not aid if it is not
imputable to the State (Art. 107(1) TFEU, `not_aid_of_not_imputable`). -/
theorem viaPublicUndertaking_needs_imputability (u : Undertaking) (c : Bool) (m : Measure)
    (h : m.imputable = false) : (viaPublicUndertaking u c m).isAid = false :=
  not_aid_of_not_imputable _ h

end EuLaw.Competition.TransparencyDirective
