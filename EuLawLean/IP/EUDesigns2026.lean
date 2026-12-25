import EuLawLean.IP.Designs
import EuLawLean.IP.DesignPublication

/-!
# European Union designs: Regulation (EU) 2026/715 (codification)

Regulation (EU) 2026/715 of the European Parliament and of the Council of 11 March 2026 on
European Union designs (codification), OJ L, 2026/715, 30.3.2026, CELEX 32026R0715,
ELI <http://data.europa.eu/eli/reg/2026/715/oj>. It codifies Council Regulation (EC) No 6/2002
on Community designs (OJ L 3, 5.1.2002, p. 1) as last amended by Regulation (EU) 2024/2822
(OJ L, 2024/2822, 18.11.2024) and repeals Regulation No 6/2002 (Art. 163).

## Version used

The original OJ text, read on EUR-Lex on 25 December 2026. EUR-Lex marks the act "In force"
and lists no consolidated version or amendment. The Regulation entered into force on the fixed
date of 1 July 2026 (Art. 164), not on the twentieth day after publication.

## Relationship with the existing modules

No module of the repository modelled Regulation No 6/2002. The substantive rules of the
Regulation are worded like those of the Designs Directives modelled in `EuLaw.IP.Designs`
(Directive 98/71/EC and the recast Directive (EU) 2024/2823), and this module reuses them:
`Designs.Product`, `Designs.Design`, `Designs.Feature` (Art. 9, with C-395/16 DOCERAM, decided
on the identically worded Art. 8(1) of Regulation No 6/2002), `Designs.Disclosure` (Arts. 6 to
8, with C-345/13 Karen Millen Fashions, decided on Art. 6 of Regulation No 6/2002),
`Designs.termEnd` and `Designs.protectedOn` (Art. 13), `Designs.Use` and
`Designs.limited2823` (Art. 21), `Designs.RepairUse` and `Designs.repairClause` (Art. 22),
`Designs.Ground` (Art. 27(1)), `Designs.copyrightEligible` (Art. 135(2)) and
`Designs.Publication.latestEnd` (Art. 62(1)). Agreement theorems prove where the Regulation
and the Directive models coincide (`registered_meetsRequirements_eq`,
`registeredProtectedOn_eq`, `limited_eq_recast`, `infringes_agrees_with_recast`), and
divergence theorems where they do not (no grace period for unregistered designs, the wider
Art. 27(1)(d), EEA exhaustion, no spare-part derogation).

## Renumbering (Annex III correlation table)

The codification renumbers every article from Art. 3 onwards: Arts. 2a, 3 to 12 of Regulation
No 6/2002 become Arts. 3 to 13 (definitions 3 to 4, requirements 4 to 5, novelty 5 to 6,
individual character 6 to 7, disclosure 7 to 8, technical function 8 to 9, public policy 9 to
10, scope 10 to 11, unregistered term 11 to 12, registered term 12 to 13); Arts. 14 to 18 keep
their numbers; 18a to 19, 19 to 20, 20 to 21, 20a (repair clause) to 22, 21 (exhaustion) to
23, 22 (prior use) to 24, 23 to 25, 24 to 26, 25 (grounds for invalidity) to 27, 26 to 28,
26a to 29; 38 (date of filing) to 46, 41 to 49, 43 to 52, 44 to 53, 50 (deferment) to 62, 50d
(renewal) to 66, 85 to 124, 96 to 135, 110a to 161, 111(1) to 164. `correlation` records the
pairs used here.

## Checked figures and rules

* Art. 1(2): unregistered and registered EU designs; Art. 1(3): unitary character.
* Arts. 4 to 10: definitions (products in non-physical form included), novelty, individual
  character, disclosure with the specialised-circles safeguard and confidentiality, the
  12-month grace period of Art. 8(2), (3) only for a registered EU design, technical function,
  must-fit and modular systems, public policy.
* Art. 11: scope of protection. Art. 12: unregistered design, 3 years from first making
  available within the Union. Art. 13: registered design, from registration, 5-year periods up
  to 25 years from filing.
* Arts. 14, 15(3), 16(2): entitlement, employer rule, 3-year bar save bad faith, 3-month
  licence request.
* Arts. 19 to 25: object of protection, rights (digital acts, goods in transit and its lapse,
  copying requirement for unregistered and deferred designs), limitations (a) to (h) and their
  fair-use conditions, the repair clause with the information duty, EEA exhaustion, prior use,
  government use for essential defence or security needs.
* Arts. 26 to 28: forum, invalidity after lapse, the seven grounds, standing, the Art. 27(6)
  option, consent (27(7)), no repeated application (27(8)), retroactivity and its exceptions.
* Art. 29: registration symbol. Art. 46: date of filing, fees within one month. Arts. 49, 50,
  52, 53: six-month Paris and exhibition priority, 2-month declaration, 3-month documents,
  effect of priority. Art. 56(1): grounds examined on filing. Art. 62: deferment up to 30 months,
  surrender at the latest 3 months before expiry. Art. 66: renewal windows of 6 months before
  and 6 months after expiry. Art. 124: presumption of validity. Art. 135(2): copyright.
  Art. 161: enlargement. Art. 162: evaluation by 1 January 2030 and every five years.
  Arts. 163, 164: repeal of Regulation No 6/2002, entry into force on 1 July 2026.
* Annex I (Art. 148(1)): application fee EUR 350, deferment EUR 40, each additional design
  EUR 125 and EUR 20 for its deferment, renewal fees EUR 150, 250, 400 and 700, late renewal
  25 %, invalidity EUR 320.

## Assumptions

* Qualitative assessments (overall impression, technical function, copying, good faith,
  legitimate interest, fair practice) are Boolean inputs.
* Time limits in months use `Date.addMonths` (same calendar day, or the last day of a shorter
  month). A period "of N months from" a date ends before the same day N months later; a
  deadline "within N months" may be met on that day. Art. 90 (Office time limits, extension
  to the next working day) is not applied.
* The registration expires at the end of the day before the anniversary of filing reached by
  the periods paid (`Designs.termEnd`), so the renewal request is on time from 6 months before
  that anniversary to the day before it, and late in the 6 months starting on it.
* An unregistered design is protected up to the day before the third anniversary of its first
  making available within the Union.
* Art. 15(3): proceedings brought on or after the third anniversary are barred.
* Art. 20(5): a registered design under deferment keeps the Art. 20(3) right against goods in
  transit, which is a right of every holder of a registered design; Art. 20(4) restricts only
  the acts of paras. 1 and 2.
* Art. 27(2): a public authority is not treated as a "natural or legal person" invoking grounds
  (a) and (b); it acts only under the Art. 27(6) option.
* Art. 46: if the fees are paid after one month, the date of the documents is not the date of
  filing (`none`); what date then applies is left open.
* Annex I: a multiple application is either deferred for all its designs or for none.

Not modelled: Arts. 2, 3, 17, 18 (Office, legal persons, presumption of entitlement, citation of
the designer), Title III (designs as objects of property, Arts. 30 to 40), the application
procedure except the date of filing and priority (Arts. 41 to 45, 47, 48, 51, 54, 55, 57 to
61, 63 to 65, 67 to 72), the invalidity and appeal procedure (Arts. 73 to 78), the general
procedural provisions, Register and files (Arts. 79 to 117), jurisdiction and the EU design
courts except Art. 124 (Arts. 118 to 123, 125 to 134), Arts. 136 to 160 (Office, languages,
fees other than Annex I amounts, international registrations, committee and delegation) and
the recitals.
-/

namespace EuLaw.IP.EUDesigns2026

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Dates (Arts. 162 to 164) -/

/-- Signature date (Done at Strasbourg, 11 March 2026). -/
def adopted : Date := ⟨2026, 3, 11⟩

/-- Publication in the OJ L series of 30 March 2026. -/
def published : Date := ⟨2026, 3, 30⟩

/-- Art. 164: entry into force on the fixed date of 1 July 2026. -/
def inForce : Date := ⟨2026, 7, 1⟩

/-- Art. 164, computed with the reusable entry-into-force rule for a fixed date. -/
theorem inForce_eq : entryIntoForce published (some (.fixed inForce)) = inForce := rfl

/-- Art. 164: the fixed date is not the default twentieth day after publication
    (19 April 2026). -/
theorem inForce_not_default : entryIntoForce published none = ⟨2026, 4, 19⟩ ∧
    entryIntoForce published none ≠ inForce := by decide

/-- Art. 163: the Union act governing EU designs on a date. -/
inductive GoverningAct where
  /-- Regulation (EC) No 6/2002 as amended, until the codification enters into force. -/
  | reg6_2002
  /-- Regulation (EU) 2026/715. -/
  | reg2026_715
  deriving DecidableEq, Repr

/-- Arts. 163 and 164: Regulation No 6/2002 is repealed by the codification, which applies
    from its entry into force. -/
def governingAct (d : Date) : GoverningAct := if d < inForce then .reg6_2002 else .reg2026_715

/-- Arts. 163 and 164: the switch happens on 1 July 2026. -/
theorem governing_switch :
    governingAct ⟨2026, 6, 30⟩ = .reg6_2002 ∧
      governingAct ⟨2026, 7, 1⟩ = .reg2026_715 := by
  decide

/-- Art. 162(1): first evaluation by 1 January 2030. -/
def firstEvaluation : Date := ⟨2030, 1, 1⟩

/-- Art. 162(1): the n-th evaluation after the first is due five years later each time. -/
def evaluationDue (n : Nat) : Date := ⟨2030 + 5 * n, 1, 1⟩

/-- Art. 162(1): the evaluations of 2030, 2035 and 2040. -/
theorem evaluations : evaluationDue 0 = firstEvaluation ∧ evaluationDue 1 = ⟨2035, 1, 1⟩ ∧
    evaluationDue 2 = ⟨2040, 1, 1⟩ := by decide

/-! ## Correlation with Regulation No 6/2002 (Art. 163, Annex III) -/

/-- Annex III: pairs (article of Regulation No 6/2002, article of this Regulation) for the
    articles modelled here. -/
def correlation : List (String × Nat) :=
  [("1", 1), ("2", 2), ("2a", 3), ("3", 4), ("4", 5), ("5", 6), ("6", 7), ("7", 8), ("8", 9),
   ("9", 10), ("10", 11), ("11", 12), ("12", 13), ("14", 14), ("15", 15), ("16", 16),
   ("17", 17), ("18", 18), ("18a", 19), ("19", 20), ("20", 21), ("20a", 22), ("21", 23),
   ("22", 24), ("23", 25), ("24", 26), ("25", 27), ("26", 28), ("26a", 29), ("38", 46),
   ("41", 49), ("42", 50), ("43", 52), ("44", 53), ("47", 56), ("50", 62), ("50d", 66),
   ("85", 124), ("96", 135), ("110a", 161), ("110b", 162), ("111(1)", 164)]

/-- Annex III: the new number of an article of Regulation No 6/2002. -/
def newNumber (old : String) : Option Nat := (correlation.find? (·.1 == old)).map (·.2)

/-- Annex III: Arts. 3 to 12 of Regulation No 6/2002 move up by one (the Office article 2a
    became Art. 3). -/
theorem shift_by_one : (List.range 10).all (fun k => newNumber (toString (k + 3)) == some (k + 4))
    = true := by decide

/-- Annex III: the repair clause (old Art. 20a) is Art. 22, the grounds for invalidity (old
    Art. 25) Art. 27, deferment (old Art. 50) Art. 62 and renewal (old Art. 50d) Art. 66. -/
theorem key_renumbering : newNumber "20a" = some 22 ∧ newNumber "25" = some 27 ∧
    newNumber "50" = some 62 ∧ newNumber "50d" = some 66 := by decide

/-- Annex III: the correlation is injective on the pairs recorded (no two old articles merge). -/
theorem correlation_injective : (correlation.map (·.2)).Nodup := by decide

/-! ## Kinds of EU design and unitary character (Art. 1) -/

/-- Art. 1(2): the two forms of protection. -/
inductive Kind where
  /-- Art. 1(2)(a): unregistered EU design, by making available to the public. -/
  | unregistered
  /-- Art. 1(2)(b): registered EU design, by registration. -/
  | registered
  deriving DecidableEq, Repr

/-- Art. 1(3) and Art. 161(4): a prohibition of use may be limited to part of the Union only
    where this Regulation provides otherwise, here for an earlier right in a new Member State. -/
def partialProhibitionAllowed (wholeUnion art161EarlierRight : Bool) : Bool :=
  wholeUnion || art161EarlierRight

/-- Art. 1(3): absent Art. 161(4), use is prohibited for the whole Union or not at all. -/
theorem unitary (b : Bool) : partialProhibitionAllowed b false = b := by cases b <;> rfl

/-! ## Requirements for protection (Arts. 4 to 10) -/

/-- Arts. 6(1) and 7(1): the claim, with the date against which prior art is assessed. -/
inductive Claim where
  /-- Arts. 6(1)(a), 7(1)(a): unregistered, the date it was first made available. -/
  | unregistered (firstAvailable : Date)
  /-- Arts. 6(1)(b), 7(1)(b), 52: registered, filing date and optional priority date. -/
  | registered (filing : Date) (priority : Option Date)
  deriving DecidableEq, Repr

/-- Arts. 6(1), 7(1) and 52: the relevant date; for a registered design the priority date counts
    as the date of filing (reused `Designs.referenceDate`). -/
def Claim.ref : Claim → Date
  | .unregistered d => d
  | .registered f p => Designs.referenceDate f p

/-- Art. 1(2): the kind of a claim. -/
def Claim.kind : Claim → Kind
  | .unregistered _ => .unregistered
  | .registered _ _ => .registered

/-- Art. 8: the earlier disclosure is taken into consideration. Art. 8(1) applies to both kinds;
    the grace period of Art. 8(2), (3) applies only to a design "for which protection is claimed
    under a registered EU design" (reused `Designs.Disclosure.counts`). -/
def Claim.counts (c : Claim) (p : Designs.Disclosure) : Bool :=
  match c with
  | .unregistered d => p.madeAvailable d
  | .registered f pr => p.counts (Designs.referenceDate f pr)

/-- Art. 6: novelty, no identical earlier design taken into consideration. -/
def isNew (c : Claim) (prior : List Designs.Disclosure) : Bool :=
  !prior.any (fun p => c.counts p && p.identical)

/-- Art. 7: individual character against every earlier design taken individually
    (C-345/13 Karen Millen Fashions). -/
def hasIndividualCharacter (c : Claim) (prior : List Designs.Disclosure) : Bool :=
  !prior.any (fun p => c.counts p && p.sameOverallImpression)

/-- Arts. 4, 5, 9 and 10: the requirements for protection; Art. 27(1)(a), (b) invalidate a
    design failing them. -/
def meetsRequirements (d : Designs.Design) (c : Claim) (prior : List Designs.Disclosure) :
    Bool :=
  d.isDesign && d.visibilityMet && isNew c prior && hasIndividualCharacter c prior &&
    !d.protectedFeatures.isEmpty && !d.contraryToPublicPolicy

/-- Arts. 5 to 10 agree with Arts. 3 to 8 of Directive 98/71 (Arts. 3 to 9 of the recast) for a
    registered design: same requirements, same prior art, same grace period. -/
theorem registered_meetsRequirements_eq (d : Designs.Design) (f : Date) (pr : Option Date)
    (prior : List Designs.Disclosure) :
    meetsRequirements d (.registered f pr) prior =
      Designs.meetsRequirements d (Designs.referenceDate f pr) prior := rfl

/-- Art. 8(2): a disclosure by the designer within the 12 months before filing does not count
    against a registered EU design. -/
theorem grace_registered (f : Date) (pr : Option Date) (p : Designs.Disclosure)
    (h : p.byDesigner = true)
    (hw : Designs.withinGrace p.date (Designs.referenceDate f pr) = true) :
    (Claim.registered f pr).counts p = false :=
  Designs.grace_disclosure_ignored _ p h hw

/-- Art. 8(2): no grace period for an unregistered EU design; the designer's own earlier
    disclosure counts like any other. -/
theorem no_grace_unregistered (d : Date) (p : Designs.Disclosure) :
    (Claim.unregistered d).counts p = p.madeAvailable d := rfl

/-- Art. 8(1), second sentence: a disclosure in confidence never counts, for either kind. -/
theorem confidential_never_counts (c : Claim) (p : Designs.Disclosure)
    (h : p.confidentialOnly = true) : c.counts p = false := by
  cases c <;> simp [Claim.counts, Designs.Disclosure.counts, Designs.Disclosure.madeAvailable, h]

/-- Arts. 6 and 7: requirements are antitone in the prior art, for both kinds. -/
theorem meetsRequirements_cons {d : Designs.Design} {c : Claim} {p : Designs.Disclosure}
    {prior : List Designs.Disclosure} (h : meetsRequirements d c (p :: prior) = true) :
    meetsRequirements d c prior = true := by
  simp only [meetsRequirements, isNew, hasIndividualCharacter, List.any_cons, Bool.not_or,
    Bool.and_eq_true] at *
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, ⟨_, h3⟩⟩, ⟨_, h4⟩⟩, h5⟩, h6⟩ := h
  exact ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩

/-- Art. 5(2): a component part invisible in normal use is never protected. -/
theorem invisible_component (d : Designs.Design) (c : Claim) (prior : List Designs.Disclosure)
    (h1 : d.componentPart = true) (h2 : d.visibleInNormalUse = false) :
    meetsRequirements d c prior = false := by
  simp [meetsRequirements, Designs.Design.visibilityMet, h1, h2]

/-- Art. 10: a design contrary to public policy is never protected. -/
theorem publicPolicy (d : Designs.Design) (c : Claim) (prior : List Designs.Disclosure)
    (h : d.contraryToPublicPolicy = true) : meetsRequirements d c prior = false := by
  simp [meetsRequirements, h]

/-- Art. 19: protection covers only the features shown visibly in the application; each
    feature is paired with whether it is so shown. -/
def objectOfProtection (fs : List (Designs.Feature × Bool)) : List Designs.Feature :=
  (fs.filter (·.2)).map (·.1) |>.filter Designs.Feature.subsists

/-! ## Term of protection (Arts. 12 and 13) -/

/-- Art. 12(1): term of an unregistered EU design in months (three years). -/
def unregisteredTermMonths : Nat := 36

/-- Art. 12(2): the first disclosure makes the design available within the Union only if it
    could reasonably become known to the specialised circles operating within the Union and was
    not only confidential. -/
def availableWithinUnion (p : Designs.Disclosure) : Bool :=
  p.knowableToSpecialisedCircles && !p.confidentialOnly

/-- Art. 12(1): the unregistered design is protected on `d`, for three years from its first
    making available within the Union. -/
def unregisteredProtectedOn (first : Designs.Disclosure) (d : Date) : Bool :=
  availableWithinUnion first && decide (first.date ≤ d) &&
    decide (d < first.date.addMonths unregisteredTermMonths)

/-- Art. 13: a registered EU design is protected from registration until the end of the last
    five-year period paid (reused `Designs.protectedOn`). -/
def registeredProtectedOn (filing registration : Date) (periods : Nat) (d : Date) : Bool :=
  Designs.protectedOn filing registration periods d

/-- Art. 13 agrees with Art. 10 of Directive 98/71. -/
theorem registeredProtectedOn_eq : registeredProtectedOn = Designs.protectedOn := rfl

/-- Art. 13(2): no registered EU design survives 25 years from the date of filing. -/
theorem registered_max_25 {filing : Date} (hf : filing.Valid) (reg : Date) (n : Nat) {d : Date}
    (hd : filing.addMonths (12 * Designs.maxTermYears) ≤ d) :
    registeredProtectedOn filing reg n d = false :=
  Designs.not_protected_after_25_years hf reg n hd

/-- Art. 12(2): an obscure disclosure never starts unregistered protection. -/
theorem obscure_no_unregistered (p : Designs.Disclosure) (d : Date)
    (h : p.knowableToSpecialisedCircles = false) : unregisteredProtectedOn p d = false := by
  simp [unregisteredProtectedOn, availableWithinUnion, h]

/-! ## Entitlement (Arts. 14 to 16) -/

/-- Art. 14: how the design was developed. -/
inductive Origin where
  /-- Art. 14(1): by a designer alone. -/
  | designer
  /-- Art. 14(2): jointly by two or more persons. -/
  | joint
  /-- Art. 14(3): by an employee in the execution of duties or on the employer's
      instructions; the flag records an agreement or national rule to the contrary. -/
  | employee (otherwiseAgreedOrNational : Bool)
  deriving DecidableEq, Repr

/-- Art. 14: who holds the right to the EU design. -/
inductive Holder where
  /-- Art. 14(1): the designer or successor in title. -/
  | designer
  /-- Art. 14(2): the joint designers jointly. -/
  | jointDesigners
  /-- Art. 14(3): the employer. -/
  | employer
  deriving DecidableEq, Repr

/-- Art. 14: the right vests in the designer, jointly in joint designers, and in the employer for
    employee designs unless otherwise agreed or specified under national law. -/
def rightVestsIn : Origin → Holder
  | .designer => .designer
  | .joint => .jointDesigners
  | .employee false => .employer
  | .employee true => .designer

/-- Art. 15(3): an entitlement claim is barred three years after publication (registered) or
    disclosure (unregistered), unless the non-entitled person acted in bad faith. -/
def entitlementClaimBarred (start claim : Date) (badFaith : Bool) : Bool :=
  !badFaith && decide (start.addMonths 36 ≤ claim)

/-- Art. 15(3), second sentence: bad faith lifts the bar entirely. -/
theorem badFaith_never_barred (s c : Date) : entitlementClaimBarred s c true = false := rfl

/-- Art. 16(2): the former holder or licensee who exploited in good faith keeps exploiting if it
    requests a non-exclusive licence within three months of the entry of the new holder. -/
def continuedExploitation (entry request : Date) (exploitedBefore badFaith : Bool) : Bool :=
  exploitedBefore && !badFaith && decide (entry ≤ request) &&
    decide (request ≤ entry.addMonths 3)

/-! ## Rights conferred (Arts. 11, 20, 23 to 25) -/

/-- Art. 20(4), (5): the state of the EU design relied on. -/
inductive RightStatus where
  /-- Art. 20(4): unregistered EU design. -/
  | unregistered
  /-- Art. 20(5): registered, publication deferred and entries not yet opened under
      Art. 62(4). -/
  | registeredDeferred
  /-- Art. 20(1): registered and published. -/
  | registeredPublished
  deriving DecidableEq, Repr

/-- Art. 20(4), (5): the contested use must result from copying. -/
def RightStatus.copyingRequired : RightStatus → Bool
  | .registeredPublished => false
  | _ => true

/-- Art. 20(2), (3): acts that may be prohibited; goods in transit (Art. 20(3)) only by the holder
    of a registered design. The act list is the one of the Directive model. -/
def actCovered : RightStatus → Designs.Act → Bool
  | .unregistered, .transitGoods => false
  | _, _ => true

/-- Art. 20(3): the facts about non-Union goods brought into the Union without release for free
    circulation. -/
structure Transit where
  /-- Art. 20(3): brought in the course of trade. -/
  courseOfTrade : Bool
  /-- Art. 20(3): the design is identically incorporated or cannot be distinguished in its
      essential aspects. -/
  identicalOrIndistinguishable : Bool
  /-- Art. 20(3): the right holder authorised it. -/
  authorised : Bool
  /-- Art. 20(3), second subparagraph: in proceedings under Regulation (EU) No 608/2013 the
      declarant or holder of the goods proved that the right holder cannot prohibit placing on
      the market in the country of final destination. -/
  destinationProof : Bool
  deriving DecidableEq, Repr

/-- Art. 20(3): the holder of a registered design may stop the goods in transit. -/
def transitBlockable (s : RightStatus) (t : Transit) : Bool :=
  s != .unregistered && t.courseOfTrade && t.identicalOrIndistinguishable && !t.authorised &&
    !t.destinationProof

/-- Art. 20(3), second subparagraph: proof about the country of destination makes the right
    lapse. -/
theorem transit_lapses (s : RightStatus) (t : Transit) (h : t.destinationProof = true) :
    transitBlockable s t = false := by
  simp [transitBlockable, h]

/-- Art. 21: the limitations; the same list and conditions as Art. 18 of Directive 2024/2823
    (reused `Designs.limited2823`): (a) private and non-commercial, (b) experimental,
    (c) citation or teaching, (d) referential use, (e) comment, critique or parody, (f) to (h)
    third-country ships and aircraft; (c) to (e) subject to the fair-use conditions of
    Art. 21(2), (c) also to mention of the source. -/
def limited (u : Designs.Use) : Bool := Designs.limited2823 u

/-- Art. 21 coincides with the Directive model of the recast. -/
theorem limited_eq_recast (u : Designs.Use) : limited u = Designs.limited .dir2024_2823 u := rfl

/-- Art. 23: exhaustion after placing on the market in the EEA by the holder or with consent. -/
def exhausted (placedInEEA consent : Bool) : Bool := placedInEEA && consent

/-- Art. 24: facts about a claimed right of prior use against a registered EU design. -/
structure PriorUse where
  /-- Art. 24(1): date use or serious and effective preparations began. -/
  began : Date
  /-- Art. 24(1): in good faith. -/
  goodFaith : Bool
  /-- Art. 24(1): within the Union. -/
  withinUnion : Bool
  /-- Art. 24(1): use commenced, or serious and effective preparations made. -/
  useOrPreparations : Bool
  /-- Art. 24(1): the design used was not copied from the registered design. -/
  notCopied : Bool
  deriving DecidableEq, Repr

/-- Art. 24(1) and Art. 52: the right of prior use exists if all conditions are met before the
    filing or priority date. -/
def PriorUse.exists (ref : Date) (p : PriorUse) : Bool :=
  decide (p.began < ref) && p.goodFaith && p.withinUnion && p.useOrPreparations && p.notCopied

/-- Art. 24(2) to (4): what the prior user may do. -/
inductive PriorUseAct where
  /-- Art. 24(2): exploit for the purposes of the earlier use or preparations. -/
  | exploitSamePurpose
  /-- Art. 24(2): exploit for other purposes. -/
  | exploitOtherPurpose
  /-- Art. 24(3): grant a licence. -/
  | licence
  /-- Art. 24(4): transfer, with the part of the business concerned (flag). -/
  | transfer (withBusinessPart : Bool)
  deriving DecidableEq, Repr

/-- Art. 24(2) to (4): the act is covered by the right of prior use. -/
def PriorUseAct.allowed : PriorUseAct → Bool
  | .exploitSamePurpose => true
  | .exploitOtherPurpose => false
  | .licence => false
  | .transfer b => b

/-- Art. 25: national government-use rules may apply to EU designs only for essential defence or
    security needs. -/
def governmentUseAllowed (nationalProvision essentialDefenceOrSecurity : Bool) : Bool :=
  nationalProvision && essentialDefenceOrSecurity

/-- Arts. 11, 20 to 24: an alleged infringement. -/
structure Infringement where
  /-- Art. 20(2): the act done. -/
  act : Designs.Act
  /-- Art. 11: the design used does not produce a different overall impression on the informed
      user, taking the designer's freedom into account. -/
  withinScope : Bool
  /-- Art. 20(1): the holder consented. -/
  consent : Bool
  /-- Art. 20(4): the use results from copying (not from independent creation by a designer
      reasonably thought not familiar with the design). -/
  copied : Bool
  /-- Art. 21: the use made. -/
  use : Designs.Use
  /-- Art. 23: placed on the market in the EEA. -/
  placedInEEA : Bool
  /-- Art. 23: by the holder or with consent. -/
  placedWithConsent : Bool
  /-- Art. 22: the use of a component part, if any. -/
  repair : Option Designs.RepairUse := none
  /-- Art. 24: the defendant holds a right of prior use covering the act (registered only). -/
  priorUser : Bool := false
  deriving Repr

/-- Arts. 11 and 20 to 24: the holder of an EU design protected on the date may prevent the act. -/
def infringes (s : RightStatus) (protectedNow : Bool) (i : Infringement) : Bool :=
  protectedNow && i.withinScope && actCovered s i.act && !i.consent &&
    (!s.copyingRequired || i.copied) && !limited i.use &&
    !exhausted i.placedInEEA i.placedWithConsent && !i.repair.any Designs.repairClause &&
    !(s != .unregistered && i.priorUser)

/-- Art. 20(4): independent creation is a full defence against an unregistered design. -/
theorem unregistered_needs_copying (b : Bool) (i : Infringement) (h : i.copied = false) :
    infringes .unregistered b i = false := by
  simp [infringes, RightStatus.copyingRequired, h]

/-- Art. 20(5): during deferment the registered design is treated like an unregistered one for
    acts other than goods in transit. -/
theorem deferred_like_unregistered (b : Bool) (i : Infringement) (ht : i.act ≠ .transitGoods)
    (hp : i.priorUser = false) :
    infringes .registeredDeferred b i = infringes .unregistered b i := by
  cases ha : i.act <;> simp_all [infringes, actCovered, RightStatus.copyingRequired]

/-- Art. 23: marketing in the EEA by the holder exhausts the right, whatever the status. -/
theorem exhausted_no_infringement (s : RightStatus) (b : Bool) (i : Infringement)
    (h1 : i.placedInEEA = true) (h2 : i.placedWithConsent = true) :
    infringes s b i = false := by
  simp [infringes, exhausted, h1, h2]

/-- Art. 22: a qualifying repair use never infringes. -/
theorem repair_no_infringement (s : RightStatus) (b : Bool) (i : Infringement)
    (u : Designs.RepairUse) (h : i.repair = some u) (hu : Designs.repairClause u = true) :
    infringes s b i = false := by
  simp [infringes, h, hu]

/-- Arts. 11, 20, 21 and 23 agree with Arts. 16 and 18 of Directive 2024/2823 (as modelled in
    `Designs.infringes`) for a published registered design, outside repair and prior use, when
    marketing in the EEA is fed in as marketing in the Union. -/
theorem infringes_agrees_with_recast (b : Bool) (i : Infringement) (hr : i.repair = none)
    (hp : i.priorUser = false) :
    infringes .registeredPublished b i =
      Designs.infringes .dir2024_2823 b ⟨i.act, i.withinScope, i.consent, i.use, i.placedInEEA,
        i.placedWithConsent⟩ := by
  cases ha : i.act <;>
    simp [infringes, Designs.infringes, actCovered, Designs.Act.covered,
      RightStatus.copyingRequired, limited, Designs.limited, exhausted, Designs.exhausted, hr, hp]

/-- Art. 23 against Art. 15 of Directive 98/71: marketing in Norway by the holder exhausts an EU
    design (EEA), while the Directive model, read literally (Community), does not. -/
theorem eea_wider_than_union :
    exhausted true true = true ∧ Designs.exhausted false true = false :=
  ⟨rfl, rfl⟩

/-! ## Repair clause (Art. 22) -/

/-- Art. 22: the EU design gives no protection against a repair use meeting the clause; unlike
    Art. 19(4) of Directive 2024/2823, there is no transitional derogation. -/
def sparePartProtected (u : Designs.RepairUse) : Bool := !Designs.repairClause u

/-- Art. 22 against Art. 19(4) of Directive 2024/2823: in 2030 a national design filed in 2020
    in a Member State that protected spare parts stays enforceable against a repair use, the EU
    design never is. -/
theorem eu_repair_vs_national_derogation :
    let u : Designs.RepairUse := ⟨true, true, true, true, true⟩
    sparePartProtected u = false ∧
      Designs.sparePartProtected ⟨2030, 1, 1⟩ ⟨true, true, ⟨2020, 5, 4⟩⟩ u = true := by
  decide

/-- Art. 22(2): a manufacturer that did not inform consumers cannot rely on the clause. -/
theorem uninformed_maker (u : Designs.RepairUse) (h1 : u.invokedByMakerOrSeller = true)
    (h2 : u.originInformed = false) : sparePartProtected u = true := by
  simp [sparePartProtected, Designs.uninformed_maker_no_clause u h1 h2]

/-! ## Invalidity (Arts. 26 to 28, 56 and 124) -/

/-- Art. 26(1), (3): the routes to a declaration of invalidity. -/
inductive Forum where
  /-- Art. 26(1): application to the Office. -/
  | office
  /-- Art. 26(3): application to an EU design court. -/
  | courtApplication
  /-- Art. 26(1), (3): counterclaim in infringement proceedings. -/
  | counterclaim
  deriving DecidableEq, Repr

/-- Art. 26(1), (3): registered designs before the Office or by counterclaim; unregistered
    designs before an EU design court by application or counterclaim. -/
def forumAvailable : Kind → Forum → Bool
  | .registered, .courtApplication => false
  | .unregistered, .office => false
  | _, _ => true

/-- Art. 26(2): after lapse or surrender, only with a legitimate interest in a decision. -/
def mayDeclareAfterLapse (lapsedOrSurrendered legitimateInterest : Bool) : Bool :=
  !lapsedOrSurrendered || legitimateInterest

/-- Art. 27(2) to (6): who invokes a ground. -/
inductive Invoker where
  /-- Art. 27(2)(a): any natural or legal person. -/
  | person
  /-- Art. 27(2)(b): a group representing manufacturers, producers, service suppliers, traders
      or consumers; the flag records its capacity to sue and be sued in its own name. -/
  | representativeBody (capacityToSue : Bool)
  /-- Art. 27(3): the person entitled under Art. 14. -/
  | entitledPerson
  /-- Art. 27(4)(a): the applicant for or holder of the earlier right. -/
  | earlierRightHolder
  /-- Art. 27(4)(b): a person entitled under Union or national law to exercise the right. -/
  | entitledToExercise
  /-- Art. 27(4)(c): a licensee authorised by the proprietor of the earlier right. -/
  | authorisedLicensee
  /-- Art. 27(5): the person or entity concerned by the improper use. -/
  | personConcerned
  /-- Art. 27(6): the appropriate authority of a Member State acting on its own initiative. -/
  | authority
  deriving DecidableEq, Repr

/-- Art. 27(4): the holders of the earlier right and those assimilated to them. -/
def Invoker.earlierRightSide : Invoker → Bool
  | .earlierRightHolder | .entitledToExercise | .authorisedLicensee => true
  | _ => false

/-- Art. 27(2) to (6): standing; the flag is the Member State option of Art. 27(6). Every
    private invoker is a natural or legal person for grounds (a) and (b). -/
def mayInvoke (authorityOption : Bool) : Designs.Ground → Invoker → Bool
  | .notADesign, i | .requirementsNotMet, i =>
    match i with
    | .representativeBody c => c
    | .authority => false
    | _ => true
  | .notEntitled, i => i == .entitledPerson
  | .earlierDesign, i => i.earlierRightSide || (authorityOption && i == .authority)
  | .distinctiveSign, i | .copyrightWork, i => i.earlierRightSide
  | .emblem, i => i == .personConcerned || (authorityOption && i == .authority)

/-- Art. 27(3): only the entitled person may rely on lack of entitlement. -/
theorem notEntitled_only (b : Bool) (i : Invoker) (h : mayInvoke b .notEntitled i = true) :
    i = .entitledPerson := by
  cases i <;> simp_all [mayInvoke]

/-- Art. 27(4)(c): an authorised licensee may rely on an earlier copyright, unlike under
    Art. 11(4) of Directive 98/71 as modelled (holder only). -/
theorem licensee_copyright : mayInvoke false .copyrightWork .authorisedLicensee = true := rfl

/-- Art. 27(1)(d): the register on which an earlier design is protected. -/
inductive EarlierRegister where
  /-- Art. 27(1)(d)(i): registered EU design or application. -/
  | euRegistered
  /-- Art. 27(1)(d)(ii): registered national design right or application. -/
  | national
  /-- Art. 27(1)(d)(iii): Geneva Act registration with effect in the Union, or application. -/
  | geneva
  /-- An unregistered design: not an earlier right under Art. 27(1)(d). -/
  | unregistered
  deriving DecidableEq, Repr

/-- Art. 27(1)(d): an earlier design. -/
structure PriorDesign where
  /-- Art. 27(1)(d)(i) to (iii): its register. -/
  register : EarlierRegister
  /-- Art. 27(1)(d): date from which it is protected. -/
  protectedFrom : Date
  /-- Art. 27(1)(d): date it was made available to the public (irrelevant under the text). -/
  publicFrom : Date
  /-- Art. 27(1)(d): the contested design is in conflict with it. -/
  conflicts : Bool
  deriving DecidableEq, Repr

/-- Art. 27(1)(d) and Art. 52: an earlier registered design protected before the filing or
    priority date, made available to the public before or after it. -/
def priorDesignConflict (ref : Date) (e : PriorDesign) : Bool :=
  e.register != .unregistered && decide (e.protectedFrom < ref) && e.conflicts

/-- Art. 27(1)(d) against Art. 11(1)(d) of Directive 98/71 as modelled: every conflict found by
    the Directive model (made public on or after the reference date) is also one under the
    Regulation. -/
theorem priorDesign_wider (ref : Date) (e : PriorDesign) (h : e.register ≠ .unregistered)
    (hd : Designs.earlierDesignConflict ref
      ⟨e.protectedFrom, e.publicFrom, e.conflicts⟩ = true) :
    priorDesignConflict ref e = true := by
  simp only [Designs.earlierDesignConflict, Bool.and_eq_true, decide_eq_true_eq] at hd
  simp [priorDesignConflict, h, hd.1.1, hd.2]

/-- Art. 27(1)(d), "prior to or after": an earlier national design filed in May 2026 and
    published in July 2026 invalidates a design filed in September 2026, which the Directive
    model would treat only as prior art. -/
theorem priorDesign_published_before :
    priorDesignConflict ⟨2026, 9, 1⟩
        ⟨.national, ⟨2026, 5, 1⟩, ⟨2026, 7, 1⟩, true⟩ = true ∧
      Designs.earlierDesignConflict ⟨2026, 9, 1⟩
        ⟨⟨2026, 5, 1⟩, ⟨2026, 7, 1⟩, true⟩ = false := by
  decide

/-- Arts. 26 and 27: an application or counterclaim for a declaration of invalidity. -/
structure InvalidityRequest where
  /-- Art. 1(2): the kind of design attacked. -/
  kind : Kind
  /-- Art. 26: where the request is made. -/
  forum : Forum
  /-- Art. 27(1): the ground relied on. -/
  ground : Designs.Ground
  /-- Art. 27(2) to (6): who relies on it. -/
  invoker : Invoker
  /-- Art. 27(1): the ground is made out on the facts. -/
  groundMadeOut : Bool
  /-- Art. 27(7): the holder of the earlier right expressly consented to the registration before
      the request. -/
  consented : Bool := false
  /-- Art. 27(8): the right could have been invoked in an earlier application or counterclaim by
      the same holder. -/
  couldHaveBeenInvokedEarlier : Bool := false
  /-- Art. 26(2): the design has lapsed or been surrendered. -/
  lapsed : Bool := false
  /-- Art. 26(2): the applicant shows a legitimate interest. -/
  legitimateInterest : Bool := false
  deriving DecidableEq, Repr

/-- Art. 27(7), (8): the grounds based on an earlier right. -/
def earlierRightGround (g : Designs.Ground) : Bool :=
  g == .earlierDesign || g == .distinctiveSign || g == .copyrightWork

/-- Arts. 26 and 27: the EU design is declared invalid. -/
def declaredInvalid (authorityOption : Bool) (r : InvalidityRequest) : Bool :=
  forumAvailable r.kind r.forum && mayInvoke authorityOption r.ground r.invoker &&
    r.groundMadeOut && mayDeclareAfterLapse r.lapsed r.legitimateInterest &&
    !(r.kind == .registered && earlierRightGround r.ground && r.consented) &&
    !(earlierRightGround r.ground && r.couldHaveBeenInvokedEarlier)

/-- Art. 27(7): express prior consent of the earlier right holder saves a registered design. -/
theorem consent_saves (b : Bool) (r : InvalidityRequest) (hk : r.kind = .registered)
    (hg : earlierRightGround r.ground = true) (hc : r.consented = true) :
    declaredInvalid b r = false := by
  simp [declaredInvalid, hk, hg, hc]

/-- Art. 26(1): a registered design cannot be attacked by a stand-alone court action. -/
theorem registered_no_court_application (b : Bool) (r : InvalidityRequest)
    (hk : r.kind = .registered) (hf : r.forum = .courtApplication) :
    declaredInvalid b r = false := by
  simp [declaredInvalid, forumAvailable, hk, hf]

/-- Art. 28: matters decided or performed before the invalidity decision. -/
inductive PastMatter where
  /-- Art. 28(2)(a): a final infringement decision enforced before the invalidity decision. -/
  | enforcedFinalDecision
  /-- Art. 28(2)(b): a contract concluded and performed before the invalidity decision. -/
  | performedContract
  /-- Art. 28(1): anything else, such as a pending action or an unperformed contract. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 28: invalidity works from the outset, but does not reach the matters of Art. 28(2)
    (save national rules on negligence, bad faith and unjust enrichment, and equitable
    repayment under a contract, not modelled). -/
def retroactivityReaches : PastMatter → Bool
  | .other => true
  | _ => false

/-- Art. 56(1): the defects the Office examines on filing; Art. 27(1): defects that invalidate.
    -/
inductive Defect where
  /-- Arts. 4(1), 27(1)(a), 56(1): not a design. -/
  | notADesign
  /-- Arts. 6, 27(1)(b): lack of novelty. -/
  | lackOfNovelty
  /-- Arts. 7, 27(1)(b): lack of individual character. -/
  | lackOfIndividualCharacter
  /-- Arts. 9, 27(1)(b): features solely dictated by function or must-fit. -/
  | technicalOrMustFit
  /-- Arts. 10, 27(1)(b), 56(1): contrary to public policy or morality. -/
  | contraryToPublicPolicy
  /-- Arts. 27(1)(g), 56(1): improper use of Art. 6ter items or emblems, without consent. -/
  | emblem
  /-- Art. 27(1)(c) to (f): entitlement and earlier rights. -/
  | conflictWithOthers
  deriving DecidableEq, Repr

/-- Art. 56(1): only the definition, public policy and emblems are examined ex officio. -/
def Defect.examinedOnFiling : Defect → Bool
  | .notADesign | .contraryToPublicPolicy | .emblem => true
  | _ => false

/-- Art. 27(1): every defect listed is an invalidity ground. -/
def Defect.ground : Defect → Designs.Ground
  | .notADesign => .notADesign
  | .lackOfNovelty | .lackOfIndividualCharacter | .technicalOrMustFit
  | .contraryToPublicPolicy => .requirementsNotMet
  | .emblem => .emblem
  | .conflictWithOthers => .earlierDesign

/-- Art. 56(1): novelty and individual character are not examined on filing; they can only be
    raised in invalidity proceedings (Art. 27(1)(b)). -/
theorem novelty_not_examined :
    Defect.examinedOnFiling .lackOfNovelty = false ∧
      Defect.ground .lackOfNovelty = .requirementsNotMet := ⟨rfl, rfl⟩

/-- Art. 124: how validity is challenged in infringement proceedings. -/
inductive Challenge where
  /-- Art. 124(1), (2): counterclaim for a declaration of invalidity. -/
  | counterclaim
  /-- Art. 124(1), (2): plea; the flag records a plea based on an earlier national design
      right of the defendant (Art. 27(1)(d)). -/
  | plea (earlierNationalDesignOfDefendant : Bool)
  deriving DecidableEq, Repr

/-- Art. 124(1), (2): admissibility of the challenge. -/
def challengeAdmissible : Kind → Challenge → Bool
  | .registered, .counterclaim => true
  | .registered, .plea b => b
  | .unregistered, _ => true

/-- Art. 124: the court treats the EU design as valid; for an unregistered design only if the
    holder proves the Art. 12 conditions and indicates its individual character. -/
def presumedValid (k : Kind) (art12Proved individualCharacterIndicated : Bool) : Bool :=
  match k with
  | .registered => true
  | .unregistered => art12Proved && individualCharacterIndicated

/-- Art. 124(1): an ordinary plea of invalidity against a registered design is inadmissible. -/
theorem registered_plea_inadmissible : challengeAdmissible .registered (.plea false) = false :=
  rfl

/-- Art. 161(2), (3): grounds that became applicable merely because of an accession are
    disregarded for refusal and invalidity. -/
def groundCounts (onlyBecauseOfAccession : Bool) : Bool := !onlyBecauseOfAccession

/-! ## Registration procedure: filing, priority, deferment, renewal -/

/-- Art. 46: the date of filing is the date the Art. 42(1) documents are filed, provided the
    fees are paid within one month; otherwise that date is not established (`none`). -/
def dateOfFiling (documents feesPaid : Date) : Option Date :=
  if feesPaid ≤ documents.addMonths 1 then some documents else none

/-- Art. 49(1): the priority period in months; Art. 53(1): the same for exhibition priority. -/
def priorityMonths : Nat := 6

/-- Art. 49(1): priority from a first application filed on `first` is available for an EU
    application filed within six months. -/
def priorityAvailable (first euFiling : Date) : Bool :=
  decide (first ≤ euFiling) && decide (euFiling ≤ first.addMonths priorityMonths)

/-- Art. 53(1): exhibition priority from the first disclosure at an officially recognised
    international exhibition. -/
def exhibitionPriorityAvailable (firstShown euFiling : Date) : Bool :=
  priorityAvailable firstShown euFiling

/-- Art. 53(3): an exhibition priority granted in a Member State or a third country does not
    extend the Art. 49 period, which still runs from the first application. -/
def parisDeadline (firstApplication : Date) (_foreignExhibitionPriority : Option Date) : Date :=
  firstApplication.addMonths priorityMonths

/-- Art. 53(3): the foreign exhibition priority never moves the deadline. -/
theorem exhibition_no_extension (f : Date) (e : Option Date) :
    parisDeadline f e = parisDeadline f none := rfl

/-- Art. 50(1), Art. 53(2): the declaration of priority is filed with the application or within
    two months; the documents within three months of the declaration. -/
def priorityClaimTimely (filing declaration documents : Date) : Bool :=
  decide (filing ≤ declaration) && decide (declaration ≤ filing.addMonths 2) &&
    decide (documents ≤ declaration.addMonths 3)

/-- Art. 52: the priority date counts as the filing date, so for the reference date of
    Arts. 6 to 8. -/
theorem priority_counts (f p : Date) : (Claim.registered f (some p)).ref = p := rfl

/-- Art. 62(1): the latest end of deferment, 30 months from filing or priority (reused
    `Designs.Publication.latestEnd`, the same rule as Art. 30(1) of Directive 2024/2823). -/
def deferralLimit (filing : Date) (priority : Option Date) : Date :=
  Designs.Publication.latestEnd filing priority

/-- Art. 62(1): the limit is 30 months from the Art. 52 reference date. -/
theorem deferralLimit_eq (f : Date) (p : Option Date) :
    deferralLimit f p = (Claim.registered f p).ref.addMonths 30 := rfl

/-- Art. 62(1): a requested end of deferment is admissible. -/
def deferralAdmissible (filing : Date) (priority : Option Date) (finish : Date) : Bool :=
  decide (filing ≤ finish) && decide (finish ≤ deferralLimit filing priority)

/-- Art. 62(5): a surrender preventing publication must be requested at the latest three months
    before the end of deferment. -/
def surrenderTimely (request deferralEnd : Date) : Bool :=
  decide (request.addMonths 3 ≤ deferralEnd)

/-- Art. 62(4): entries opened at expiry or at the earlier date requested; Art. 20(5): until then
    the holder needs copying. -/
def statusDuringDeferral (deferralEnd : Date) (earlierRequested : Option Date) (d : Date) :
    RightStatus :=
  let opens := match earlierRequested with
    | some e => if e < deferralEnd then e else deferralEnd
    | none => deferralEnd
  if d < opens then .registeredDeferred else .registeredPublished

/-- Art. 66(3): length of each renewal window in months. -/
def renewalWindowMonths : Nat := 6

/-- Art. 66(3): timing of a renewal request (with payment). -/
inductive RenewalTiming where
  /-- Before the six-month period. -/
  | tooEarly
  /-- Art. 66(3), first subparagraph: in the six months before expiry. -/
  | onTime
  /-- Art. 66(3), second subparagraph: in the further six months, with the late fee. -/
  | late
  /-- Art. 66(8): after the further period; the registration has expired. -/
  | tooLate
  /-- Art. 13(2): the 25-year maximum is already reached. -/
  | maximumReached
  deriving DecidableEq, Repr

/-- Art. 66(3) and Art. 13(2): timing of a request on `d` for a registration filed on `filing`
    whose `periods` five-year periods have been paid. -/
def renewalTiming (filing : Date) (periods : Nat) (d : Date) : RenewalTiming :=
  if Designs.maxPeriods ≤ periods then .maximumReached
  else
    let expiry := filing.addMonths (60 * periods)
    if d < filing.addMonths (60 * periods - renewalWindowMonths) then .tooEarly
    else if d < expiry then .onTime
    else if d < expiry.addMonths renewalWindowMonths then .late
    else .tooLate

/-- Annex I, point 6 (Art. 148(1)): renewal fee in euro cents for the n-th renewal (1 to 4). -/
def renewalFeeCents : Nat → Nat
  | 1 => 15000
  | 2 => 25000
  | 3 => 40000
  | 4 => 70000
  | _ => 0

/-- Annex I, point 8: the late fee is 25 % of the renewal fee. -/
def lateFeeCents (n : Nat) : Nat := renewalFeeCents n * 25 / 100

/-- Art. 66(3) and Annex I: amount due for the renewal following `periods` periods paid. -/
def renewalDueCents (filing : Date) (periods : Nat) (d : Date) : Option Nat :=
  match renewalTiming filing periods d with
  | .onTime => some (renewalFeeCents periods)
  | .late => some (renewalFeeCents periods + lateFeeCents periods)
  | _ => none

/-- Annex I, point 6: the four renewals to reach 25 years cost EUR 1 500 per design. -/
theorem renewals_total : renewalFeeCents 1 + renewalFeeCents 2 + renewalFeeCents 3 +
    renewalFeeCents 4 = 150000 := rfl

/-- Annex I, point 8: the late fees are exact (no rounding needed). -/
theorem lateFees : lateFeeCents 1 = 3750 ∧ lateFeeCents 2 = 6250 ∧ lateFeeCents 3 = 10000 ∧
    lateFeeCents 4 = 17500 := by decide

/-- Art. 13(2): no renewal beyond the fifth period. -/
theorem no_sixth_period (f d : Date) (n : Nat) (h : 5 ≤ n) :
    renewalTiming f n d = .maximumReached := by
  simp [renewalTiming, Designs.maxPeriods, h]

/-- Annex I, points 1, 3 to 5: fees in euro cents for an application with `designs` designs
    (at least one), all deferred or none. -/
def applicationFeeCents (designs : Nat) (deferred : Bool) : Nat :=
  35000 + 12500 * (designs - 1) + (if deferred then 4000 + 2000 * (designs - 1) else 0)

/-- Annex I, point 9: the fee for an application for a declaration of invalidity. -/
def invalidityFeeCents : Nat := 32000

/-! ## Copyright and other protection (Art. 135) -/

/-- Art. 135(2): an EU design is also eligible for copyright if the copyright requirements are
    met (reused `Designs.copyrightEligible`, with C-683/17 Cofemel). -/
def copyrightEligible (a : Designs.CopyrightAssessment) : Bool := Designs.copyrightEligible true a

/-- Art. 135(2): copyright runs from creation or fixation in any form. -/
def copyrightFrom (createdOrFixed : Date) : Date := createdOrFixed

/-- Art. 29: the registration symbol (letter D in a circle) is for registered designs. -/
def symbolAllowed : Kind → Bool
  | .registered => true
  | .unregistered => false

/-! ## Non-vacuity -/

/-- Witness: a lamp design shown by its designer at a Milan fair on 1 June 2025 (unregistered
    protection from that day) and filed as a registered design on 1 March 2026. -/
def witnessFair : Designs.Disclosure := Designs.witnessFair

/-- Arts. 5 to 8 and 12: the witness is protected both as unregistered (from the fair) and as
    registered (the fair falls in the grace period). -/
theorem witness_both :
    meetsRequirements Designs.witnessDesign
        (.unregistered ⟨2025, 6, 1⟩) [witnessFair] = true ∧
      meetsRequirements Designs.witnessDesign
        (.registered ⟨2026, 3, 1⟩ none) [witnessFair] = true ∧
      unregisteredProtectedOn witnessFair ⟨2028, 5, 31⟩ = true ∧
      unregisteredProtectedOn witnessFair ⟨2028, 6, 1⟩ = false := by
  decide

/-- Art. 8(2)(b): filed two days too late, the registered design fails, while the unregistered
    one (claimed from the fair itself) is unaffected. -/
theorem witness_late :
    meetsRequirements Designs.witnessDesign
        (.registered ⟨2026, 6, 3⟩ none) [witnessFair] = false ∧
      meetsRequirements Designs.witnessDesign
        (.unregistered ⟨2025, 6, 1⟩) [witnessFair] = true := by
  decide

end EuLaw.IP.EUDesigns2026
