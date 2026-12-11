import EuLawLean.Time.Reg1182_71

/-!
# Directive (EU) 2015/1535: Single Market Transparency Directive (TRIS)

Directive (EU) 2015/1535 of the European Parliament and of the Council of 9 September 2015
laying down a procedure for the provision of information in the field of technical regulations
and of rules on Information Society services (codification), OJ L 241, 17.9.2015, p. 1,
ELI <http://data.europa.eu/eli/dir/2015/1535/oj>, CELEX 32015L1535, text retrieved from CELLAR
on 11 December 2026. CELLAR holds no consolidated version (the request for
02015L1535-20150917 returns 404), so the Directive has not been amended; the crossref metadata
of the repository record it as in force with no repealing act. It codifies Directive 98/34/EC (repealed
by Art. 10); the correlation table of Annex IV maps Arts. 8 and 9 of Directive 98/34/EC to
Arts. 5 and 6. Several acts it refers to have since been repealed, as recorded in the crossref metadata
(Directive 2002/21/EC by Directive (EU) 2018/1972, Directive 2004/39/EC by Directive
2014/65/EU, Directive 2001/95/EC by Regulation (EU) 2023/988); the references are read as references to
their successors, which does not change the model.

No proposal amending the Directive is modelled.

## Modelled

* Definitions (Art. 1(1)): product (a), Information Society service and its four conditions
  (b), technical specification (c), other requirement (d), rule on services with the
  "specifically aimed" test (e), technical regulation including prohibitions and the three
  kinds of de facto technical regulation with their carve-outs (f).
* Exclusions from the Directive (Art. 1(2) to (6)), with the Art. 5(3) exception for
  regulated markets (Art. 1(5)).
* Notification of drafts (Art. 5(1)) and of the definitive text (Art. 5(3)).
* Standstill (Art. 6): three months (6(1)); four months for voluntary agreements and six months
  for other drafts on a detailed opinion on goods, four months for rules on services on a
  detailed opinion on services (6(2)); twelve months on an announced Union act (6(3), not for
  rules on services) or a pending proposal (6(4)); eighteen months on a Council position at
  first reading (6(5)); lapse (6(6)); the urgency procedure (6(7)). Month periods are counted
  with Regulation 1182/71 (Art. 3(2)(c)).
* Exemptions (Art. 7(1) to (4)).
* The reference to the Directive (Art. 9) and entry into force (Art. 11).
* Consequence of a breach: a technical regulation adopted without notification (CIA Security,
  C-194/94, operative part point 2) or during the standstill period (Unilever, C-443/98,
  operative part) is inapplicable, also in proceedings between individuals.

Not modelled: the Standing Committee (Arts. 2 and 3), standardisation requests (Art. 4), the
Commission's reports and statistics (Art. 8), the content of the information to be sent
(Art. 5(1) second to sixth subparagraphs, 5(2), 5(4), 5(5)) and the reporting duties of
Art. 6(2) last subparagraphs.

## Assumptions

* Classification findings (whether a text lays down product characteristics, whether a rule is
  specifically aimed at Information Society services, whether compliance confers a presumption
  of conformity) are Boolean inputs: the model checks how the Directive combines them.
* CIA Security and Unilever interpret Arts. 8 and 9 of Directive 83/189/EEC. Directive 98/34/EC
  is read as having kept them as its Arts. 8 and 9 (not checked against the text of 98/34 in
  this run); Annex IV maps Arts. 8 and 9 of 98/34 to Arts. 5 and 6, and Unilever, paras. 4 and
  5, quotes Arts. 8(1) and 9(1) of 83/189 in the wording of Arts. 5(1) and 6(1) here. The case
  law is read as applying to Arts. 5 and 6.
* Art. 1(1)(f): a prohibition of the provision or use of a service is a technical regulation
  when the service is an Information Society service; for the standstill it is treated like a
  rule on services (four months, no Art. 6(3)).
* Art. 6(5): the Council position extends only a 12-month standstill under Art. 6(3) or (4)
  that has not lapsed; the Boolean `councilPosition` means the position was adopted within that
  period.
* `lapsed` and `councilPosition` describe the state of the procedure on the date of adoption
  being tested: a lapse after that date does not make an earlier adoption lawful.
* Art. 6(2): one `detailedOpinion` flag stands for a detailed opinion of the kind relevant to the
  measure (goods for product rules, services for rules on services).
* Art. 9: the reference duty applies to every technical regulation within the Directive,
  including those exempt from Arts. 5 and 6 under Art. 7, and not to rules of regulated markets
  (Art. 1(5) keeps only Art. 5(3)).
* Art. 6(7)(a): public policy is a ground of urgency only for rules on services; Art. 6(7)(b)
  (financial stability) only for rules on services, as rules on financial services are rules on
  services.
* Standstill end: the standstill ends with the last day of the month period (Reg 1182/71,
  Art. 3(2)(c)); adoption is lawful from the next day. The reading under which Art. 3(4)
  (extension to the next working day) also applies is `standstillEndExtended`, never earlier
  (`standstillLastDay_le_extended`).
* The CJEU sanction is modelled for the Directive's own duties only (notification and
  standstill); it does not decide which other national law then applies.
-/

namespace EuLaw.InternalMarket.TechnicalRegulations

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Definitions (Art. 1(1)) -/

/-- Art. 1(1)(a): "product" means any industrially manufactured product and any agricultural
    product, including fish products. Anything else is not a product. -/
inductive ProductKind where
  | industrial
  | agricultural
  | fish
  | notAProduct
  deriving DecidableEq, Repr

/-- Art. 1(1)(a): whether a good is a product within the Directive. -/
def ProductKind.isProduct : ProductKind → Bool
  | .notAProduct => false
  | _ => true

/-- Art. 1(1)(b): the four conditions of an Information Society service. -/
structure ServiceFeatures where
  /-- Art. 1(1)(b): normally provided for remuneration. -/
  remuneration : Bool := true
  /-- Art. 1(1)(b)(i): provided without the parties being simultaneously present. -/
  atDistance : Bool := true
  /-- Art. 1(1)(b)(ii): sent and received by electronic equipment, entirely by wire, radio,
      optical or other electromagnetic means. -/
  electronic : Bool := true
  /-- Art. 1(1)(b)(iii): provided through the transmission of data on individual request. -/
  individualRequest : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(1)(b): an Information Society service meets all four conditions. -/
def ServiceFeatures.isInformationSocietyService (s : ServiceFeatures) : Bool :=
  s.remuneration && s.atDistance && s.electronic && s.individualRequest

/-- Art. 1(1)(c) to (f): what a national measure lays down. -/
inductive Category where
  /-- Art. 1(1)(c): characteristics required of a product, incl. labelling and testing. -/
  | technicalSpecification
  /-- Art. 1(1)(d): a requirement affecting the life cycle of a product after placing on the
      market (conditions of use, recycling, reuse, disposal). -/
  | otherRequirement
  /-- Art. 1(1)(e): a requirement of a general nature on the taking-up and pursuit of
      Information Society service activities. -/
  | ruleOnServices
  /-- Art. 1(1)(f): a prohibition of the manufacture, importation, marketing or use of a
      product. -/
  | productProhibition
  /-- Art. 1(1)(f): a prohibition of the provision or use of a service, or of establishment
      as a service provider. -/
  | serviceProhibition
  /-- Art. 1(1)(f): none of the above (for example the authorisation of security firms in
      CIA Security, C-194/94, operative part point 1). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 1(1)(f): how compliance is made compulsory. -/
inductive Compulsion where
  /-- Art. 1(1)(f) first subparagraph: compulsory de jure. -/
  | deJure
  /-- Art. 1(1)(f)(i): de facto, compliance confers a presumption of conformity. -/
  | presumptionOfConformity
  /-- Art. 1(1)(f)(ii): de facto, a voluntary agreement to which a public authority is a
      party. -/
  | voluntaryAgreement
  /-- Art. 1(1)(f)(iii): de facto, linked to fiscal or financial measures encouraging
      compliance. -/
  | fiscalIncentive
  /-- Art. 1(1)(f): not compulsory at all (a purely voluntary standard). -/
  | notCompulsory
  deriving DecidableEq, Repr

/-- Art. 7(1)(a) to (f): grounds on which Arts. 5 and 6 do not apply. -/
inductive Art7Ground where
  /-- Art. 7(1)(a): compliance with binding Union acts. -/
  | bindingUnionAct
  /-- Art. 7(1)(b): obligations under international agreements. -/
  | internationalAgreement
  /-- Art. 7(1)(c): safeguard clauses in binding Union acts. -/
  | safeguardClause
  /-- Art. 7(1)(d): Art. 12(1) of the General Product Safety Directive. -/
  | productSafetyAlert
  /-- Art. 7(1)(e): implementing a judgment of the Court of Justice. -/
  | courtJudgment
  /-- Art. 7(1)(f): amending a technical regulation at the Commission's request. -/
  | commissionRequest
  deriving DecidableEq, Repr

/-- Art. 6(7): grounds of urgency. -/
inductive Urgency where
  /-- Art. 6(7)(a): public health or safety, animals or plants. -/
  | healthOrSafety
  /-- Art. 6(7)(a): public policy, in particular the protection of minors (rules on services
      only). -/
  | publicPolicy
  /-- Art. 6(7)(b): security and integrity of the financial system (rules on financial
      services). -/
  | financialSystem
  deriving DecidableEq, Repr

/-- Art. 1(1)(a) to (f), 1(2) to (6) and 7: a draft or adopted national measure. -/
structure Measure where
  /-- Art. 1(1)(c) to (f): what the measure lays down. -/
  category : Category
  /-- Art. 1(1)(f): how compliance is compulsory. -/
  compulsion : Compulsion := .deJure
  /-- Art. 1(1)(a): the good concerned (for product measures). -/
  product : ProductKind := .industrial
  /-- Art. 1(1)(b): the service concerned (for service measures). -/
  service : ServiceFeatures := {}
  /-- Art. 1(1)(e)(i), (ii): the rule is specifically aimed at Information Society services,
      not affecting them only implicitly or incidentally. -/
  specificallyAimed : Bool := true
  /-- Art. 1(1)(f)(ii): a public procurement tender specification. -/
  procurementSpecification : Bool := false
  /-- Art. 1(1)(f)(iii): linked to national social security systems. -/
  socialSecurityLinked : Bool := false
  /-- Art. 1(2): concerns radio or television broadcasting services. -/
  broadcasting : Bool := false
  /-- Art. 1(3): a matter covered by Union telecommunications legislation. -/
  telecomMatter : Bool := false
  /-- Art. 1(4), Annex II: a matter covered by Union financial services legislation. -/
  financialServicesMatter : Bool := false
  /-- Art. 1(5): a rule enacted by or for a regulated market or its clearing or settlement
      bodies. -/
  regulatedMarketRule : Bool := false
  /-- Art. 1(6): a measure protecting persons, in particular workers, when products are used,
      which does not affect the products. -/
  workerProtection : Bool := false
  /-- Art. 7(1): an exemption ground, if any. -/
  art7Ground : Option Art7Ground := none
  /-- Art. 7(2): a prohibition of manufacture which does not impede the free movement of
      products. -/
  manufactureBanOnly : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(1)(e), (f): the measure concerns services (rules on services and service
    prohibitions). -/
def Measure.concernsServices (m : Measure) : Bool :=
  m.category == .ruleOnServices || m.category == .serviceProhibition

/-- Art. 1(1)(a) to (f): the content of the measure falls within one of the categories of a
    technical regulation. -/
def Measure.qualifyingContent (m : Measure) : Bool :=
  match m.category with
  | .technicalSpecification | .otherRequirement | .productProhibition => m.product.isProduct
  | .ruleOnServices => m.service.isInformationSocietyService && m.specificallyAimed
  | .serviceProhibition => m.service.isInformationSocietyService
  | .other => false

/-- Art. 1(1)(f): compliance is compulsory de jure or de facto, with the carve-outs for
    procurement specifications (point (ii)) and social security (point (iii)). -/
def Measure.compulsory (m : Measure) : Bool :=
  match m.compulsion with
  | .deJure | .presumptionOfConformity => true
  | .voluntaryAgreement => !m.procurementSpecification
  | .fiscalIncentive => !m.socialSecurityLinked
  | .notCompulsory => false

/-- Art. 1(1)(f): a technical regulation. -/
def Measure.isTechnicalRegulation (m : Measure) : Bool :=
  m.qualifyingContent && m.compulsory

/-- Art. 1(2), (3), (4) and (6): exclusions from the whole Directive. -/
def Measure.fullyExcluded (m : Measure) : Bool :=
  m.broadcasting || m.telecomMatter || m.financialServicesMatter || m.workerProtection

/-- Art. 5(1), read with Arts. 1(2) to (6) and 7(1): the draft must be notified to the
    Commission. -/
def Measure.mustNotify (m : Measure) : Bool :=
  m.isTechnicalRegulation && !m.fullyExcluded && !m.regulatedMarketRule && m.art7Ground.isNone

/-- Art. 5(3), read with Art. 1(5) and 7(1): the definitive text must be communicated. Rules of
    regulated markets are subject to Art. 5(3) only. -/
def Measure.mustCommunicateDefinitive (m : Measure) : Bool :=
  m.isTechnicalRegulation && !m.fullyExcluded && m.art7Ground.isNone

/-- Art. 6(7): whether an urgency ground is available for the measure. -/
def Urgency.availableFor (u : Urgency) (m : Measure) : Bool :=
  match u with
  | .healthOrSafety => true
  | .publicPolicy | .financialSystem => m.concernsServices

/-! ## Standstill (Art. 6) -/

/-- Art. 6: the course of the procedure after notification. -/
structure Procedure where
  /-- Art. 6(1): date of receipt of the notification by the Commission. -/
  receipt : Date
  /-- Art. 6(2): a detailed opinion delivered within three months of receipt. -/
  detailedOpinion : Bool := false
  /-- Art. 6(3): the Commission announces within three months its intention to propose or
      adopt a binding act on the matter. -/
  unionActAnnounced : Bool := false
  /-- Art. 6(4): the Commission finds within three months that the matter is covered by a
      pending proposal. -/
  pendingProposal : Bool := false
  /-- Art. 6(5): the Council adopts a position at first reading during the 12-month period. -/
  councilPosition : Bool := false
  /-- Art. 6(6): the obligations of Art. 6(3) to (5) have lapsed. -/
  lapsed : Bool := false
  /-- Art. 6(7): the urgency ground relied on, if any. -/
  urgency : Option Urgency := none
  deriving DecidableEq, Repr

/-- Art. 6(7): a valid urgency ground is relied on. -/
def Procedure.urgent (p : Procedure) (m : Measure) : Bool :=
  match p.urgency with
  | some u => u.availableFor m
  | none => false

/-- Art. 6(1) to (5), read with Arts. 6(7), 7(2) and 7(4): the standstill obligation applies. -/
def standstillApplies (m : Measure) (p : Procedure) : Bool :=
  m.mustNotify && !m.manufactureBanOnly && m.compulsion != .fiscalIncentive && !p.urgent m

/-- Art. 6(1) and (2): months of standstill under the national procedure (three months, or
    four or six months on a detailed opinion). -/
def opinionMonths (m : Measure) (p : Procedure) : Nat :=
  if p.detailedOpinion then
    if m.compulsion == .voluntaryAgreement || m.concernsServices then 4 else 6
  else 3

/-- Art. 6(3) to (6) and 7(3): months of standstill on account of Union harmonisation, zero
    when none applies. -/
def unionMonths (m : Measure) (p : Procedure) : Nat :=
  if m.compulsion == .voluntaryAgreement || p.lapsed then 0
  else if (p.unionActAnnounced && !m.concernsServices) || p.pendingProposal then
    if p.councilPosition then 18 else 12
  else 0

/-- Art. 6(1) to (5): length of the standstill in months; zero when Art. 6 does not apply. -/
def standstillMonths (m : Measure) (p : Procedure) : Nat :=
  if standstillApplies m p then max (opinionMonths m p) (unionMonths m p) else 0

/-- Art. 6(1), with Reg 1182/71 Art. 3(2)(c): day number of the last day of the standstill,
    if there is one. -/
def standstillLastDay (m : Measure) (p : Procedure) : Option Nat :=
  if standstillApplies m p then
    some ((Period.months (standstillMonths m p)).lastDay p.receipt)
  else none

/-- Art. 6(1), with Reg 1182/71 Art. 3(4): the other reading, extending the end of the
    standstill to the next working day (see Assumptions). -/
def standstillEndExtended (hol : List Date) (m : Measure) (p : Procedure) : Option Nat :=
  if standstillApplies m p then
    some (periodEnd hol p.receipt (.months (standstillMonths m p)))
  else none

/-- Art. 6(1) to (5): the measure may be adopted on `d` as far as the standstill goes. -/
def mayAdoptOn (m : Measure) (p : Procedure) (d : Date) : Bool :=
  match standstillLastDay m p with
  | none => true
  | some e => decide (e < d.toDays)

/-! ## Consequence of a breach (CIA Security, Unilever) -/

/-- CIA Security (C-194/94), operative part point 2, and Unilever (C-443/98), operative part,
    on Arts. 5 and 6: a technical regulation subject to notification is applicable against
    individuals only if it was notified and not adopted during the standstill. -/
def applicableAgainstIndividuals (m : Measure) (p : Procedure) (notified : Bool)
    (adoptedOn : Date) : Bool :=
  if m.mustNotify then notified && mayAdoptOn m p adoptedOn else true

/-! ## Arts. 9 and 11 -/

/-- Art. 9, read with Art. 1(2) to (6): the reference duty applies to technical regulations
    within the Directive; Art. 7 disapplies only Arts. 5 and 6, and Art. 1(5) keeps only
    Art. 5(3) for regulated markets. -/
def Measure.needsReference (m : Measure) : Bool :=
  m.isTechnicalRegulation && !m.fullyExcluded && !m.regulatedMarketRule

/-- Art. 9: an adopted technical regulation contains, or is published with, a reference to the
    Directive. -/
def referenceCompliant (m : Measure) (containsReference : Bool) : Bool :=
  !m.needsReference || containsReference

/-- Art. 11: publication in the Official Journal, 17 September 2015. -/
def publication : Date := ⟨2015, 9, 17⟩

/-- Art. 11: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := publication.addDays 20

/-- Art. 11: the Directive entered into force on 7 October 2015. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2015, 10, 7⟩ := by decide

/-! ## Theorems: periods -/

/-- Helper for Art. 6: adding more months gives a strictly later date (by calendar key). -/
theorem addMonths_key_lt {d : Date} (hd : d.Valid) {a b : Nat} (h : a < b) :
    (d.addMonths a).key < (d.addMonths b).key := by
  obtain ⟨_, _, _, _, h5⟩ := hd
  have h31 := daysInMonth_le d.year d.month
  simp only [Date.addMonths, Date.key]
  have ha := Nat.min_le_left d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
    ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
  have hi : d.year * 12 + (d.month - 1) + a < d.year * 12 + (d.month - 1) + b := by omega
  generalize d.year * 12 + (d.month - 1) + a = ia at *
  generalize d.year * 12 + (d.month - 1) + b = ib at *
  generalize min d.day (daysInMonth (ia / 12) (ia % 12 + 1)) = da at *
  generalize min d.day (daysInMonth (ib / 12) (ib % 12 + 1)) = db
  omega

/-- Helper for Art. 6: with Reg 1182/71, a longer month period ends strictly later. -/
theorem lastDay_months_lt {r : Date} (hr : r.Valid) {a b : Nat} (h : a < b) :
    (Period.months a).lastDay r < (Period.months b).lastDay r :=
  Date.toDays_lt_of_key_lt (Date.addMonths_valid hr a) (Date.addMonths_valid hr b)
    (addMonths_key_lt hr h)

/-- Art. 6(1) to (5): the five standstill periods (3, 4, 6, 12 and 18 months from receipt)
    end in strictly increasing order. -/
theorem standstill_ends_ordered {r : Date} (hr : r.Valid) :
    (Period.months 3).lastDay r < (Period.months 4).lastDay r ∧
    (Period.months 4).lastDay r < (Period.months 6).lastDay r ∧
    (Period.months 6).lastDay r < (Period.months 12).lastDay r ∧
    (Period.months 12).lastDay r < (Period.months 18).lastDay r :=
  ⟨lastDay_months_lt hr (by decide), lastDay_months_lt hr (by decide),
   lastDay_months_lt hr (by decide), lastDay_months_lt hr (by decide)⟩

/-- Art. 6 with Reg 1182/71 Art. 3(4): under the extended reading, a longer standstill never
    ends earlier (only `≤`: a holiday list can make two ends coincide). -/
theorem periodEnd_months_mono (hol : List Date) {r : Date} (hr : r.Valid) {a b : Nat}
    (ha : 1 ≤ a) (h : a ≤ b) :
    periodEnd hol r (.months a) ≤ periodEnd hol r (.months b) := by
  have hl : (Period.months a).lastDay r ≤ (Period.months b).lastDay r := by
    rcases Nat.lt_or_eq_of_le h with h' | h'
    · exact Nat.le_of_lt (lastDay_months_lt hr h')
    · subst h'; exact Nat.le_refl _
  have hn := nextWorkingDay_mono hol hl
  have ta : (Period.months a).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true ha
  have tb : (Period.months b).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (Nat.le_trans ha h)
  unfold periodEnd
  rw [ta, tb]
  simp only [ite_true]
  omega

/-- Art. 6(1) to (5): when the standstill applies, it lasts between three and 18 months. -/
theorem standstillMonths_bounds (m : Measure) (p : Procedure) (h : standstillApplies m p) :
    3 ≤ standstillMonths m p ∧ standstillMonths m p ≤ 18 := by
  unfold standstillMonths opinionMonths unionMonths
  simp only [h, ite_true]
  constructor
  · apply Nat.le_trans _ (Nat.le_max_left _ _)
    split
    · split <;> decide
    · decide
  · apply Nat.max_le.mpr
    constructor
    · split
      · split <;> decide
      · decide
    · split
      · decide
      · split
        · split <;> decide
        · decide

/-- Art. 6(1) to (5): the standstill never ends before the three-month period. -/
theorem standstill_at_least_three_months (m : Measure) (p : Procedure) (hr : p.receipt.Valid)
    (h : standstillApplies m p) :
    ∃ e, standstillLastDay m p = some e ∧ (Period.months 3).lastDay p.receipt ≤ e := by
  refine ⟨(Period.months (standstillMonths m p)).lastDay p.receipt,
    by simp only [standstillLastDay, h, ite_true], ?_⟩
  have hb := (standstillMonths_bounds m p h).1
  rcases Nat.lt_or_eq_of_le hb with h' | h'
  · exact Nat.le_of_lt (lastDay_months_lt hr h')
  · rw [← h']; exact Nat.le_refl _

/-- Art. 6 with Reg 1182/71 Art. 3(4): the extended reading never ends the standstill
    earlier. -/
theorem standstillLastDay_le_extended (hol : List Date) (m : Measure) (p : Procedure)
    (h : standstillApplies m p) :
    ∃ a b, standstillLastDay m p = some a ∧ standstillEndExtended hol m p = some b ∧ a ≤ b :=
  ⟨(Period.months (standstillMonths m p)).lastDay p.receipt,
    periodEnd hol p.receipt (.months (standstillMonths m p)),
    by simp only [standstillLastDay, h, ite_true],
    by simp only [standstillEndExtended, h, ite_true], lastDay_le_periodEnd hol _ _⟩

/-! ## Theorems: scope of the standstill -/

/-- Art. 6(7): a valid urgency ground removes the standstill. -/
theorem urgency_removes_standstill (m : Measure) (p : Procedure) (u : Urgency)
    (hu : p.urgency = some u) (hv : u.availableFor m = true) :
    standstillMonths m p = 0 ∧ ∀ d, mayAdoptOn m p d = true := by
  have hs : standstillApplies m p = false := by
    simp only [standstillApplies, Procedure.urgent, hu, hv, Bool.not_true, Bool.and_false]
  refine ⟨by simp only [standstillMonths, hs]; rfl, fun d => ?_⟩
  simp only [mayAdoptOn, standstillLastDay, hs]
  rfl

/-- Art. 5(1) and CIA Security (C-194/94), operative part point 2: an unnotified technical
    regulation subject to notification is inapplicable against individuals. -/
theorem unnotified_inapplicable (m : Measure) (p : Procedure) (d : Date)
    (h : m.mustNotify = true) : applicableAgainstIndividuals m p false d = false := by
  simp only [applicableAgainstIndividuals, h, ite_true, Bool.false_and]

/-- Art. 6(7) with Art. 5(1): urgency removes the standstill, so adoption is possible on any
    day, but not the duty to notify, so an urgent technical regulation that is not notified is
    still inapplicable (CIA Security, C-194/94, operative part point 2). -/
theorem urgency_does_not_cure_non_notification (m : Measure) (p : Procedure) (u : Urgency)
    (hu : p.urgency = some u) (hv : u.availableFor m = true) (h : m.mustNotify = true)
    (d : Date) :
    mayAdoptOn m p d = true ∧ applicableAgainstIndividuals m p false d = false :=
  ⟨(urgency_removes_standstill m p u hu hv).2 d, unnotified_inapplicable m p d h⟩

/-- Art. 6 and Unilever (C-443/98), operative part: a notified technical regulation adopted
    on or before the last day of the standstill is inapplicable in proceedings between
    individuals. -/
theorem adopted_during_standstill_inapplicable (m : Measure) (p : Procedure) (d : Date)
    (e : Nat) (hl : standstillLastDay m p = some e) (hd : d.toDays ≤ e)
    (h : m.mustNotify = true) : applicableAgainstIndividuals m p true d = false := by
  have : decide (e < d.toDays) = false := decide_eq_false (Nat.not_lt.mpr hd)
  simp only [applicableAgainstIndividuals, h, ite_true, mayAdoptOn, hl, this, Bool.true_and]

/-- Art. 7(1): a measure covered by an Art. 7(1) ground needs no notification and remains
    applicable even if not notified. -/
theorem art7_exempt_applicable (m : Measure) (p : Procedure) (d : Date) (g : Art7Ground)
    (hg : m.art7Ground = some g) : applicableAgainstIndividuals m p false d = true := by
  have : m.mustNotify = false := by simp only [Measure.mustNotify, hg, Option.isNone_some, Bool.and_false]
  simp only [applicableAgainstIndividuals, this]
  rfl

/-- Art. 6(2) third indent and 6(3): a rule on services never has a six-month standstill
    (a detailed opinion gives four months, and Art. 6(3) does not apply). -/
theorem services_never_six_months (m : Measure) (p : Procedure) (h : m.concernsServices = true) :
    standstillMonths m p ≠ 6 := by
  unfold standstillMonths opinionMonths unionMonths
  simp only [h, Bool.or_true, ite_true, Bool.not_true, Bool.and_false, Bool.false_or]
  split
  · split <;> (split <;> (try split) <;> (try split) <;> decide)
  · decide

/-- Art. 7(3): a voluntary agreement has at most a four-month standstill (Art. 6(3) to (6) do
    not apply). -/
theorem voluntary_agreement_at_most_four (m : Measure) (p : Procedure)
    (h : m.compulsion = .voluntaryAgreement) : standstillMonths m p ≤ 4 := by
  unfold standstillMonths opinionMonths unionMonths
  by_cases hs : standstillApplies m p <;> by_cases hd : p.detailedOpinion <;> simp [hs, hd, h]

/-! ## Counterexamples and witnesses -/

/-- Art. 1(1)(f)(i): a de facto technical regulation on a pressure vessel (witness of the
    general theorems: it must be notified and gets the 18-month standstill). -/
def witnessMeasure : Measure :=
  { category := .technicalSpecification, compulsion := .presumptionOfConformity }

/-- Art. 6(3) and (5): a procedure with an announced Union act and a Council position. -/
def witnessProcedure : Procedure :=
  { receipt := ⟨2026, 1, 15⟩, detailedOpinion := true, unionActAnnounced := true,
    councilPosition := true }

/-- Art. 6(5): non-vacuity witness, a de facto technical regulation with an 18-month standstill
    ending on 15 July 2027. -/
theorem witness_eighteen_months :
    witnessMeasure.mustNotify = true ∧ standstillMonths witnessMeasure witnessProcedure = 18 ∧
    standstillLastDay witnessMeasure witnessProcedure = some (Date.toDays ⟨2027, 7, 15⟩) := by
  decide

/-- Art. 6(2) and (3): counterexample to "a detailed opinion and an announced Union act give
    the same standstill for goods and services": on the same procedure a rule on services gets
    four months where the product rule gets 18. -/
theorem services_and_goods_differ :
    standstillMonths { category := .ruleOnServices } witnessProcedure = 4 ∧
    standstillMonths witnessMeasure witnessProcedure = 18 := by
  decide

/-- Art. 7(4): counterexample to "every notified technical regulation has a standstill": a
    fiscal incentive must be notified but has none. -/
theorem fiscal_incentive_no_standstill :
    let m : Measure := { category := .technicalSpecification, compulsion := .fiscalIncentive }
    m.mustNotify = true ∧ standstillMonths m witnessProcedure = 0 := by
  decide

end EuLaw.InternalMarket.TechnicalRegulations
