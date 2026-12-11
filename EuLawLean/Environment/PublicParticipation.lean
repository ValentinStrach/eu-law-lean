import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Environment.StrategicAssessment

/-!
# Directive 2003/35/EC: public participation in plans and programmes relating to the environment

Source: Directive 2003/35/EC of the European Parliament and of the Council of 26 May 2003
providing for public participation in respect of the drawing up of certain plans and programmes
relating to the environment and amending with regard to public participation and access to
justice Council Directives 85/337/EEC and 96/61/EC, OJ L 156, 25.6.2003, p. 17, ELI
<http://data.europa.eu/eli/dir/2003/35/oj>, consolidated version 02003L0035-20161231 (CELLAR,
<http://publications.europa.eu/resource/celex/02003L0035-20161231>), the latest consolidated
version. It includes Directive 2011/92/EU (M1, which deleted Art. 3, the amendments to Directive
85/337/EEC, now codified in Directive 2011/92/EU) and Directive (EU) 2016/2284 (M2, which added
Annex I point (g)). Directive 2008/1/EC, recorded by CELLAR as an amending act, codified
Directive 96/61/EC; the consolidated text shows no change attributed to it. CELLAR records no amending
act dated after 31 December 2016.

The Directive serves the Aarhus Convention. Most of its content amended other directives: the
EIA amendments (deleted Art. 3) are now in Directive 2011/92/EU (among others its Arts. 6 and 11), modelled in
`EuLawLean.Environment.EIA` (access to justice: `EIA.ReviewClaim`, `EIA.ReviewProcedure`); the
IPPC amendments (Art. 4 and Annex II) went into Directive 96/61/EC, codified by Directive
2008/1/EC and repealed by Directive 2010/75/EU. Only its own operative content is modelled here.

## Checked figures and rules

* Art. 1: two objectives, (a) participation in plans and programmes and (b) participation and
  access to justice within Directives 85/337/EEC and 96/61/EC.
* Art. 2(1): "the public" is one or more natural or legal persons and, in accordance with
  national legislation or practice, their associations, organisations or groups.
* Art. 2(2): early and effective opportunities to participate in the preparation and the
  modification or review of plans and programmes required under the provisions of Annex I:
  (a) the public is informed of the proposal, by public notice or other appropriate means such
  as electronic media, with relevant information including the right to participate and the
  competent authority for comments; (b) comments and opinions when all options are open before
  decisions are made; (c) due account taken of the results; (d) having examined the comments,
  reasonable efforts to inform the public of the decisions, the reasons and considerations, and
  the participation process.
* Art. 2(3): Member States identify the public entitled to participate, including relevant
  NGOs; detailed arrangements enable effective participation; reasonable time-frames for each
  stage.
* Art. 2(4): no application to plans designed for the sole purpose of serving national defence,
  or taken in case of civil emergencies.
* Art. 2(5): no application to Annex I plans for which a participation procedure is carried out
  under Directive 2001/42/EC (SEA) or Directive 2000/60/EC (Water Framework Directive).
* Art. 5: Commission report by 25 June 2009 (a one-off duty whose date has passed).
* Art. 6: transposition by 25 June 2005. Art. 7: entry into force on the day of publication,
  25 June 2003. Art. 8: addressed to the Member States.
* Annex I: seven provisions, (a) Art. 7(1) of Directive 75/442/EEC (waste), (b) Art. 6 of
  Directive 91/157/EEC (batteries), (c) Art. 5(1) of Directive 91/676/EEC (nitrates action
  programmes, modelled in `EuLawLean.Environment.Nitrates`), (d) Art. 6(1) of Directive
  91/689/EEC (hazardous waste), (e) Art. 14 of Directive 94/62/EC (packaging), (f) Art. 8(3) of
  Directive 96/62/EC (ambient air), (g) Art. 6(1) of Directive (EU) 2016/2284 (national air
  pollution control programmes).

Art. 4 (amendments to Directive 96/61/EC, now repealed) is modelled at the end of the module as
the rules stood in 96/61; Annex V (Annex II here) is the Art. 2(2) procedure. Case
law on the amended provisions (for example on prohibitive costs) is not cited, since none was
read in this run.

## Assumptions

* Annex I references are modelled as written; references to repealed directives (75/442,
  91/157, 91/689, 96/62) are not resolved to their successors.
* "When all options are open" (Art. 2(2)(b)) is read as: the whole comment period ends strictly
  before the first decision that forecloses an option, and strictly before the decision on the
  plan. The public notice comes no later than the opening of the comment period ("early").
* Art. 2(2)(d) is an obligation of means: it is met when the decisions, the reasons and
  considerations and the information on the participation process are published after the
  decision, or when the authority shows reasonable efforts to do so (an input).
* "Due account" (Art. 2(2)(c)), the identification of the public and of NGOs, effective
  arrangements and reasonable time-frames (Art. 2(3)) are qualitative findings, given as inputs.
* "Sole purpose" in Art. 2(4) qualifies national defence only; a plan taken in case of civil
  emergency is exempt whatever its other purposes.
* Art. 2(5) applies where an SEA or WFD participation procedure is actually carried out; under
  the SEA Directive this is read as the outcome `assess` of `StrategicAssessment.outcome`
  (participation under its Art. 6). A plan screened out of SEA stays under Art. 2.
-/

namespace EuLaw.Environment.PublicParticipation

open EuLaw.Time

/-! ## Art. 1: objective -/

/-- Art. 1: the two objectives of the Directive in implementing the Aarhus Convention. -/
inductive Objective where
  /-- Art. 1(a): public participation in the drawing up of certain environmental plans and
      programmes. -/
  | plansAndProgrammes
  /-- Art. 1(b): improved participation and access to justice within Directives 85/337/EEC and
      96/61/EC. -/
  | eiaAndIppc
  deriving DecidableEq, Repr

/-- Art. 1: the operative articles of the Directive. -/
inductive Provision where
  /-- Art. 2 and Annex I. -/
  | art2
  /-- Art. 3 (deleted by Directive 2011/92/EU; amended Directive 85/337/EEC). -/
  | art3
  /-- Art. 4 and Annex II (amended Directive 96/61/EC). -/
  | art4
  deriving DecidableEq, Repr

/-- Art. 1: the objective each operative article serves. -/
def Provision.objective : Provision → Objective
  | .art2 => .plansAndProgrammes
  | .art3 => .eiaAndIppc
  | .art4 => .eiaAndIppc

/-- Art. 1: every objective is served by some operative article. -/
theorem objective_surjective (o : Objective) : ∃ p : Provision, p.objective = o := by
  cases o
  · exact ⟨.art2, rfl⟩
  · exact ⟨.art4, rfl⟩

/-! ## Art. 2(1): the public -/

/-- Art. 2(1): the kinds of member of "the public". -/
inductive Member where
  /-- A natural person. -/
  | naturalPerson
  /-- A legal person. -/
  | legalPerson
  /-- An association, organisation or group of persons; it counts only where national
      legislation or practice so provides (`nationallyRecognised`). -/
  | association (nationallyRecognised : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(1): whether a member belongs to "the public". -/
def Member.isPublic : Member → Bool
  | .naturalPerson => true
  | .legalPerson => true
  | .association r => r

/-- Art. 2(1): "the public" is one or more qualifying members. -/
def isThePublic (ms : List Member) : Bool := !ms.isEmpty && ms.all Member.isPublic

/-! ## Annex I: plans and programmes -/

/-- Annex I: the provisions requiring plans and programmes covered by Art. 2. -/
inductive AnnexI where
  /-- Annex I(a): Art. 7(1) of Council Directive 75/442/EEC on waste. -/
  | waste
  /-- Annex I(b): Art. 6 of Council Directive 91/157/EEC on batteries and accumulators. -/
  | batteries
  /-- Annex I(c): Art. 5(1) of Council Directive 91/676/EEC (nitrates action programmes; see
      `Nitrates.actionProgrammeDeadline`). -/
  | nitrates
  /-- Annex I(d): Art. 6(1) of Council Directive 91/689/EEC on hazardous waste. -/
  | hazardousWaste
  /-- Annex I(e): Art. 14 of Directive 94/62/EC on packaging and packaging waste. -/
  | packaging
  /-- Annex I(f): Art. 8(3) of Council Directive 96/62/EC on ambient air quality. -/
  | ambientAir
  /-- Annex I(g), added by Directive (EU) 2016/2284: Art. 6(1) of that Directive (national
      air pollution control programmes). -/
  | nationalEmissions
  deriving DecidableEq, Repr

/-- Annex I: the list of points (a) to (g), in order. -/
def annexI : List AnnexI :=
  [.waste, .batteries, .nitrates, .hazardousWaste, .packaging, .ambientAir, .nationalEmissions]

/-- Annex I: the point letter of each entry. -/
def AnnexI.point : AnnexI → Char
  | .waste => 'a'
  | .batteries => 'b'
  | .nitrates => 'c'
  | .hazardousWaste => 'd'
  | .packaging => 'e'
  | .ambientAir => 'f'
  | .nationalEmissions => 'g'

/-- Annex I: the source act (`"75/442/EEC"`) and provision of each entry. -/
def AnnexI.source : AnnexI → String × String
  | .waste => ("75/442/EEC", "Art. 7(1)")
  | .batteries => ("91/157/EEC", "Art. 6")
  | .nitrates => ("91/676/EEC", "Art. 5(1)")
  | .hazardousWaste => ("91/689/EEC", "Art. 6(1)")
  | .packaging => ("94/62/EC", "Art. 14")
  | .ambientAir => ("96/62/EC", "Art. 8(3)")
  | .nationalEmissions => ("(EU) 2016/2284", "Art. 6(1)")

/-- Annex I: seven entries, all distinct, every entry listed. -/
theorem annexI_complete : annexI.length = 7 ∧ annexI.Nodup ∧ ∀ a : AnnexI, a ∈ annexI := by
  refine ⟨rfl, by decide, ?_⟩
  intro a; cases a <;> decide

/-- Annex I: the entries carry the letters (a) to (g) in order. -/
theorem annexI_points : annexI.map AnnexI.point = ['a', 'b', 'c', 'd', 'e', 'f', 'g'] := rfl

/-! ## Art. 2(2), (4) and (5): scope -/

/-- Art. 2(2): the stage of the plan at which participation is required. -/
inductive Stage where
  /-- Preparation of a new plan or programme. -/
  | preparation
  /-- Modification of an existing plan or programme. -/
  | modification
  /-- Review of an existing plan or programme. -/
  | review
  deriving DecidableEq, Repr

/-- Art. 2(4): how far a plan serves national defence. -/
inductive DefencePurpose where
  /-- It does not serve national defence. -/
  | unrelated
  /-- It serves national defence among other purposes (not exempt). -/
  | amongOthers
  /-- It is designed for the sole purpose of serving national defence (exempt). -/
  | sole
  deriving DecidableEq, Repr

/-- Art. 2(2), (4) and (5): the facts on a plan or programme. -/
structure Plan where
  /-- Art. 2(2): the Annex I provision under which it is required to be drawn up, if any. -/
  requiredUnder : Option AnnexI := none
  /-- Art. 2(2): the stage (all three stages are covered). -/
  stage : Stage := .preparation
  /-- Art. 2(4): its relation to national defence. -/
  defence : DefencePurpose := .unrelated
  /-- Art. 2(4): taken in case of civil emergencies. -/
  civilEmergency : Bool := false
  /-- Art. 2(5): a participation procedure is carried out under Directive 2001/42/EC. -/
  seaParticipation : Bool := false
  /-- Art. 2(5): a participation procedure is carried out under Directive 2000/60/EC. -/
  wfdParticipation : Bool := false
  deriving Repr

/-- Art. 2(4): the defence and civil emergency exemption. -/
def Plan.art2_4Exempt (p : Plan) : Bool := p.defence == .sole || p.civilEmergency

/-- Art. 2(5): the exemption for Annex I plans with an SEA or WFD participation procedure. -/
def Plan.art2_5Exempt (p : Plan) : Bool :=
  p.requiredUnder.isSome && (p.seaParticipation || p.wfdParticipation)

/-- Art. 2(2), (4) and (5): Art. 2 applies to the plan. -/
def Plan.applies (p : Plan) : Bool :=
  p.requiredUnder.isSome && !p.art2_4Exempt && !p.art2_5Exempt

/-- Art. 2(5) with Directive 2001/42/EC: an SEA participation procedure is carried out when the
    SEA outcome is an environmental assessment (participation under Art. 6 of 2001/42). -/
def seaParticipationCarriedOut (sp : StrategicAssessment.Plan)
    (d : Option StrategicAssessment.Determination) : Bool :=
  match StrategicAssessment.outcome sp d with
  | .assess => true
  | _ => false

/-- Art. 2(5): a plan screened out of SEA has no SEA participation procedure, so the Art. 2(5)
    exemption does not follow from the SEA Directive. -/
theorem screenedOut_no_sea_participation (sp : StrategicAssessment.Plan)
    (d : Option StrategicAssessment.Determination)
    (h : StrategicAssessment.outcome sp d = .screenedOut) :
    seaParticipationCarriedOut sp d = false := by
  simp [seaParticipationCarriedOut, h]

/-! ## Art. 2(2) and (3): the participation procedure -/

/-- Art. 2(2)(a): means of informing the public. -/
inductive Means where
  /-- Public notices. -/
  | publicNotice
  /-- Electronic media where available. -/
  | electronic
  /-- Other appropriate means. -/
  | otherAppropriate
  /-- No means used. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 2(2)(a): the information made available about the proposal. -/
inductive InfoItem where
  /-- The proposal for the plan, or for its modification or review. -/
  | proposal
  /-- Relevant information about the proposal. -/
  | relevantInformation
  /-- The right to participate in decision-making. -/
  | rightToParticipate
  /-- The competent authority to which comments or questions may be submitted. -/
  | competentAuthority
  deriving DecidableEq, Repr

/-- Art. 2(2)(a): the minimum items ("including inter alia"). -/
def requiredInfo : List InfoItem :=
  [.proposal, .relevantInformation, .rightToParticipate, .competentAuthority]

/-- Art. 2(2)(d): the items of the information on the decision. -/
inductive DecisionItem where
  /-- The decisions taken. -/
  | decisions
  /-- The reasons and considerations on which they are based. -/
  | reasonsAndConsiderations
  /-- Information about the public participation process. -/
  | participationProcess
  deriving DecidableEq, Repr

/-- Art. 2(2)(d): the items to be communicated. -/
def requiredDecisionInfo : List DecisionItem :=
  [.decisions, .reasonsAndConsiderations, .participationProcess]

/-- Art. 2(2) and (3): the record of a participation procedure. -/
structure Procedure where
  /-- Art. 2(2)(a): means used to inform the public. -/
  means : Means := .publicNotice
  /-- Art. 2(2)(a): date on which the public is informed. -/
  notice : Date
  /-- Art. 2(2)(a): items made available. -/
  info : List InfoItem := requiredInfo
  /-- Art. 2(2)(b): first day on which comments and opinions may be expressed. -/
  commentsOpen : Date
  /-- Art. 2(2)(b): last day on which comments and opinions may be expressed. -/
  commentsClose : Date
  /-- Art. 2(2)(b): date of the first decision foreclosing an option, if one precedes the
      decision on the plan. -/
  optionsForeclosed : Option Date := none
  /-- Art. 2(2)(b) and (c): date of the decision on the plan. -/
  decision : Date
  /-- Art. 2(2)(c): due account taken of the results of the participation (input). -/
  dueAccountTaken : Bool := true
  /-- Art. 2(2)(d): date on which the decision information is published, if it is. -/
  decisionInfoPublished : Option Date := none
  /-- Art. 2(2)(d): items of the decision information published. -/
  decisionInfo : List DecisionItem := []
  /-- Art. 2(2)(d): the authority shows reasonable efforts to inform (input). -/
  reasonableEffortsShown : Bool := false
  /-- Art. 2(3): the public entitled to participate, including relevant NGOs, is identified
      (input). -/
  publicIdentified : Bool := true
  /-- Art. 2(3): the detailed arrangements enable effective participation (input). -/
  effectiveArrangements : Bool := true
  /-- Art. 2(3): reasonable time-frames for each stage (input). -/
  reasonableTimeFrames : Bool := true
  deriving Repr

/-- Art. 2(2)(a): the public is informed by an appropriate means with the required items. -/
def Procedure.informed (pr : Procedure) : Bool :=
  pr.means != .none && requiredInfo.all (pr.info.contains ·)

/-- Art. 2(2)(b): comments are possible early and while all options are open: notice no later
    than the opening of the period, a non-empty period, and its end strictly before any
    foreclosing decision and before the decision on the plan. -/
def Procedure.allOptionsOpen (pr : Procedure) : Bool :=
  decide (pr.notice ≤ pr.commentsOpen) && decide (pr.commentsOpen ≤ pr.commentsClose) &&
    decide (pr.commentsClose < pr.decision) &&
    match pr.optionsForeclosed with
    | none => true
    | some f => decide (pr.commentsClose < f)

/-- Art. 2(2)(d): the decision information is published after the decision with all items, or
    reasonable efforts are shown. -/
def Procedure.decisionCommunicated (pr : Procedure) : Bool :=
  pr.reasonableEffortsShown ||
    match pr.decisionInfoPublished with
    | none => false
    | some d => decide (pr.decision ≤ d) && requiredDecisionInfo.all (pr.decisionInfo.contains ·)

/-- Art. 2(2) and (3): every requirement of the procedure is met. -/
def Procedure.meetsArt2 (pr : Procedure) : Bool :=
  pr.informed && pr.allOptionsOpen && pr.dueAccountTaken && pr.decisionCommunicated &&
    pr.publicIdentified && pr.effectiveArrangements && pr.reasonableTimeFrames

/-- Art. 2: the plan's procedure complies, either because Art. 2 does not apply or because the
    procedure meets it. -/
def compliant (p : Plan) (pr : Procedure) : Bool := !p.applies || pr.meetsArt2

/-! ## Theorems on Art. 2 -/

/-- Art. 2(2)(b): in a compliant procedure for a plan within Art. 2, the comment period ends
    before the decision on the plan. -/
theorem compliant_comments_before_decision (p : Plan) (pr : Procedure)
    (ha : p.applies = true) (hc : compliant p pr = true) :
    pr.commentsClose.toDays < pr.decision.toDays := by
  simp only [compliant, ha, Bool.not_true, Bool.false_or, Procedure.meetsArt2,
    Bool.and_eq_true, Procedure.allOptionsOpen, decide_eq_true_eq] at hc
  exact hc.1.1.1.1.1.2.1.2

/-- Art. 2(2)(b): in a compliant procedure for a plan within Art. 2, all options are still open
    when the public comments: the comment period ends before any foreclosing decision. -/
theorem compliant_options_open (p : Plan) (pr : Procedure) (f : Date)
    (ha : p.applies = true) (hc : compliant p pr = true) (hf : pr.optionsForeclosed = some f) :
    pr.commentsClose.toDays < f.toDays := by
  simp only [compliant, ha, Bool.not_true, Bool.false_or, Procedure.meetsArt2,
    Bool.and_eq_true, Procedure.allOptionsOpen, hf, decide_eq_true_eq] at hc
  exact hc.1.1.1.1.1.2.2

/-- Art. 2(2)(a) and (b): in a compliant procedure the notice precedes the comment period. -/
theorem compliant_notice_first (p : Plan) (pr : Procedure)
    (ha : p.applies = true) (hc : compliant p pr = true) :
    pr.notice.toDays ≤ pr.commentsOpen.toDays := by
  simp only [compliant, ha, Bool.not_true, Bool.false_or, Procedure.meetsArt2,
    Bool.and_eq_true, Procedure.allOptionsOpen, decide_eq_true_eq] at hc
  exact hc.1.1.1.1.1.2.1.1.1

/-- Art. 2(4): a plan designed for the sole purpose of national defence is outside Art. 2, so
    any procedure (or none) complies. -/
theorem defence_exempt (p : Plan) (pr : Procedure) (h : p.defence = .sole) :
    p.applies = false ∧ compliant p pr = true := by
  have : p.applies = false := by simp [Plan.applies, Plan.art2_4Exempt, h]
  exact ⟨this, by simp [compliant, this]⟩

/-- Art. 2(4): a plan taken in case of civil emergencies is outside Art. 2. -/
theorem emergency_exempt (p : Plan) (h : p.civilEmergency = true) : p.applies = false := by
  simp [Plan.applies, Plan.art2_4Exempt, h]

/-- Art. 2(2): a plan not required under an Annex I provision is outside Art. 2. -/
theorem notAnnexI_outside (p : Plan) (h : p.requiredUnder = none) : p.applies = false := by
  simp [Plan.applies, h]

/-- Art. 2(5): an Annex I plan with an SEA participation procedure is outside Art. 2. -/
theorem sea_exempt (p : Plan) (h : p.seaParticipation = true) : p.applies = false := by
  unfold Plan.applies Plan.art2_5Exempt
  cases p.requiredUnder <;> simp [h]

/-- Art. 2(4), counterexample: a plan serving national defence among other purposes (an
    Annex I waste plan also covering military sites) is not exempt. -/
theorem mixed_defence_not_exempt :
    ({ requiredUnder := some .waste, defence := .amongOthers } : Plan).applies = true ∧
    ({ requiredUnder := some .waste, defence := .sole } : Plan).applies = false := by
  decide

/-- Example procedure (Art. 2(2)): notice on 1 March 2026, comments 2 March to 30 April 2026,
    decision 15 June 2026, decision information published 22 June 2026. -/
def exampleProcedure : Procedure where
  notice := ⟨2026, 3, 1⟩
  commentsOpen := ⟨2026, 3, 2⟩
  commentsClose := ⟨2026, 4, 30⟩
  decision := ⟨2026, 6, 15⟩
  decisionInfoPublished := some ⟨2026, 6, 22⟩
  decisionInfo := requiredDecisionInfo

/-- Example plan (Art. 2(2), Annex I(c)): a nitrates action programme under review. -/
def examplePlan : Plan := { requiredUnder := some .nitrates, stage := .review }

/-- Art. 2, non-vacuity: a plan within Art. 2 with a procedure meeting every requirement. -/
theorem nonVacuous : examplePlan.applies = true ∧ exampleProcedure.meetsArt2 = true := by
  decide

/-- Art. 2(2)(b), counterexample: the same procedure, with an option foreclosed on 15 April 2026
    during the comment period, fails; the public is still informed, and without the foreclosure
    the procedure meets Art. 2 (`nonVacuous`). -/
theorem foreclosed_during_comments_fails :
    ({ exampleProcedure with optionsForeclosed := some ⟨2026, 4, 15⟩ } : Procedure).meetsArt2
      = false ∧
    ({ exampleProcedure with optionsForeclosed := some ⟨2026, 4, 15⟩ } : Procedure).informed
      = true := by
  decide

/-! ## Arts. 5 to 8: final provisions -/

/-- Art. 7: publication in the Official Journal, OJ L 156, 25.6.2003, p. 17. -/
def publication : Date := ⟨2003, 6, 25⟩

/-- Art. 7: entry into force on the day of publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce publication (some .dayOfPublication)

/-- Art. 7: entry into force on 25 June 2003. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2003, 6, 25⟩ := rfl

/-- Art. 6: transposition deadline, 25 June 2005. -/
def transpositionDeadline : Date := ⟨2005, 6, 25⟩

/-- Art. 5: deadline for the Commission report on application and effectiveness, 25 June 2009. -/
def reportDeadline : Date := ⟨2009, 6, 25⟩

/-- Art. 8: the addressees of the Directive. -/
inductive Addressee where
  /-- The Member States. -/
  | memberStates
  deriving DecidableEq, Repr

/-- Art. 8: the Directive is addressed to the Member States only. -/
def addressees : List Addressee := [.memberStates]

/-- Arts. 5 to 7: entry into force, then transposition, then the report, strictly in order. -/
theorem final_dates_ordered :
    entryIntoForce < transpositionDeadline ∧ transpositionDeadline < reportDeadline := by
  decide

/-- Art. 5: the report deadline has passed by 11 December 2026 (a one-off duty). -/
theorem report_deadline_passed : reportDeadline < (⟨2026, 12, 11⟩ : Date) := by decide

/-! ## Art. 4: amendments to Directive 96/61/EC (IPPC)

Art. 4 amended Directive 96/61/EC, since repealed (codified by 2008/1/EC, then recast in
Directive 2010/75/EU). The amended rules are modelled as they stood in 96/61. -/

/-- Art. 4(1)(a), new last sentence of Art. 2(10)(b) of 96/61: a change or extension is
    substantial if, in itself, it meets the Annex I threshold, if any. -/
def substantialByThreshold (changeCapacity : Nat) (threshold : Option Nat) : Bool :=
  match threshold with
  | some t => decide (t ≤ changeCapacity)
  | none => false

/-- Art. 4(1)(b), new Art. 2(14) of 96/61: a member of the public is "concerned" if affected or
    likely to be affected by, or having an interest in, the permit decision; an environmental
    NGO meeting national requirements is deemed to have an interest. -/
structure Concerned where
  member : Member
  affected : Bool
  interest : Bool
  environmentalNgoMeetingNationalRules : Bool := false
  deriving DecidableEq, Repr

def Concerned.isConcerned (c : Concerned) : Bool :=
  c.member.isPublic && (c.affected || c.interest || c.environmentalNgoMeetingNationalRules)

/-- Art. 4(3)(a), new Art. 15(1) of 96/61: the permit procedures in which the public concerned
    has early and effective opportunities to participate, under the Annex V procedure. -/
inductive PermitProcedure where
  | newInstallation
  | substantialChange
  | updateUnderArt13_2
  | otherUpdate
  deriving DecidableEq, Repr

def PermitProcedure.participation : PermitProcedure → Bool
  | .otherUpdate => false
  | _ => true

/-- Art. 4(2), new indent of Art. 6(1) of 96/61: the application describes the main
    alternatives, if any, studied by the applicant, in outline. Art. 4(3)(b), new Art. 15(5):
    after the decision, the public is told its content (with the permit and conditions) and the
    reasons, including on the participation process. -/
structure PermitFile where
  mainAlternativesOutlined : Bool
  alternativesStudied : Bool
  decisionContentPublished : Bool
  reasonsPublished : Bool
  deriving DecidableEq, Repr

def PermitFile.ok (f : PermitFile) : Bool :=
  (!f.alternativesStudied || f.mainAlternativesOutlined) && f.decisionContentPublished &&
    f.reasonsPublished

/-- Art. 4(4), new Art. 15a of 96/61: standing to challenge decisions, acts or omissions subject
    to participation: a member of the public concerned with a sufficient interest or, where
    national law requires it, maintaining the impairment of a right; a qualifying NGO is deemed
    to satisfy both. -/
def hasStanding (c : Concerned) (impairmentTest sufficientInterest rightImpaired : Bool) : Bool :=
  c.isConcerned &&
    (c.environmentalNgoMeetingNationalRules ||
      (if impairmentTest then rightImpaired else sufficientInterest))

/-- Art. 15a: an NGO meeting national requirements always has standing, whatever test applies. -/
theorem ngo_standing (m : Member) (hm : m.isPublic = true) (a i t s r : Bool) :
    hasStanding ⟨m, a, i, true⟩ t s r = true := by
  simp [hasStanding, Concerned.isConcerned, hm]

/-- Art. 4(5), new Art. 17(1), (3) and (4) of 96/61: transboundary cases. Information goes to the
    other Member State at the same time as to the own nationals, the consultation results are
    taken into consideration, and the decision and Art. 15(5) information are forwarded. -/
structure Transboundary where
  significantEffectsOrRequest : Bool
  informedSimultaneously : Bool
  resultsConsidered : Bool
  decisionForwarded : Bool
  deriving DecidableEq, Repr

def Transboundary.ok (t : Transboundary) : Bool :=
  !t.significantEffectsOrRequest ||
    (t.informedSimultaneously && t.resultsConsidered && t.decisionForwarded)

/-- Art. 4(6) and Annex II: Annex V added to 96/61 (public participation procedure); the
    procedure itself is that of Art. 2(2) of this Directive, modelled above. -/
theorem threshold_rule_example : substantialByThreshold 60 (some 50) = true ∧
    substantialByThreshold 40 (some 50) = false ∧ substantialByThreshold 1000 none = false := by
  decide

end EuLaw.Environment.PublicParticipation
