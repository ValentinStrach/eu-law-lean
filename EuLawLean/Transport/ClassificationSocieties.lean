import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.Breach

/-!
# Regulation (EC) No 391/2009: ship inspection and survey organisations (recast)

Source: Regulation (EC) No 391/2009 of the European Parliament and of the Council of 23 April 2009
on common rules and standards for ship inspection and survey organisations (Recast),
OJ L 131, 28.5.2009, p. 11, ELI <http://data.europa.eu/eli/reg/2009/391/oj>, CELEX 32009R0391.

Version used: the consolidated text 02009R0391-20210101, retrieved from CELLAR, which includes
Commission Implementing Regulation (EU) No 1355/2014 (M1, Art. 2(b), IMO Instruments
Implementation Code and RO Code exceptions), Regulation (EU) 2019/492 (M2, Art. 8(1), assessment
"at least every two years"), Regulation (EU) 2019/1243 (M3, delegated acts, Arts. 13, 14 and
14a, deletion of Art. 12(4)) and the corrigendum OJ L 74, 22.3.2010, p. 1 (Art. 6(1)). CELLAR
records no amending act after these three, so the consolidated text is the text in force.

## Checked figures and rules

* Art. 2(c), (d): an organisation is a legal entity with its subsidiaries and the entities under
  its control. Art. 4(3): recognition is granted to the parent legal entity and encompasses all
  the legal entities of the organisation. Art. 16: in the Art. 8(1) assessment the Commission
  verifies that the holder is that entity and otherwise amends the recognition.
* Art. 3(1): request by a Member State with complete information on Annex I and the undertaking
  to comply with Arts. 8(4), 9, 10 and 11. Art. 3(3): refusal for failure to meet those
  requirements or for performance that is an unacceptable threat. Art. 4(2): recognition only
  for organisations meeting Art. 3. Art. 4(4): limitation by types of ships, size, trades or a
  combination.
* Annex I: seven general minimum criteria (part A) and eleven specific minimum criteria (part B);
  A.6 independence and conflict of interest; B.1 worldwide coverage by exclusive surveyors or, in
  exceptional and duly justified cases, exclusive surveyors of other recognised organisations.
* Art. 5: preventive and remedial action where the failure or the significant worsening of
  performance is not an unacceptable threat.
* Art. 6(1): fines for (a) serious or repeated failure to fulfil Annex I or Arts. 8(4), 9, 10
  and 11, or worsening performance, revealing serious shortcomings in structure, systems,
  procedures or internal controls, or (b) deliberately incorrect, incomplete or misleading
  information or obstruction of the assessment. Art. 6(2): periodic penalty payments until the
  required action is fully carried out. Art. 6(3): the organisation and the Member States are
  heard first; the aggregate amount of fines and periodic penalty payments does not exceed 5 % of
  the total average turnover in the preceding three business years for the activities within the
  scope of the Regulation. There is no separate cap per day for periodic penalty payments (unlike
  Art. 24(1) of Regulation 1/2003): the 5 % cap is shared by both.
* Art. 7(1): mandatory withdrawal for (a) repeated and serious failure on Annex I or obligations,
  constituting an unacceptable threat, (b) repeated and serious failure in performance,
  constituting an unacceptable threat, (c) preventing or repeatedly obstructing the assessment,
  (d) unpaid fines or periodic penalty payments, (e) seeking cover or reimbursement of fines.
* Art. 8(1): assessment on a regular basis and at least every two years.
* Art. 10(1): mutual recognition of class certificates for materials, equipment and components;
  refusal of non-compliant items with immediate information of the other organisations; wheel
  mark certificates under Directive 96/98/EC recognised for classification purposes.
  Art. 10(4): electronic communication to the common inspection database at the same time as the
  recording and no later than 72 hours after the event; publication on the website except
  recommendations and conditions of class not overdue. Art. 10(5): flag State consulted before
  statutory certificates for a declassed ship or one changing class for safety reasons.
  Art. 10(6): new certificates after a transfer of class only once overdue surveys,
  recommendations and conditions of class are completed and after advising the losing
  organisation; special precautions at least for ships of 15 years or over and for transfers
  from a non-recognised organisation.
* Art. 11(1): quality assessment and certification entity by 17 June 2011. Art. 10(2): report by
  17 June 2014. Art. 15(2): re-examination of limited recognitions by 17 June 2010.
* Art. 12(3): the period of Art. 5(6) of Decision 1999/468/EC is three months.
* Art. 14a(2): delegation for five years from 26 July 2019, report nine months before the end,
  tacit extension unless opposed three months before the end. Art. 14a(6): objection period of
  two months, extendable by two months.
* Art. 19: entry into force on the 20th day following publication (28 May 2009), 17 June 2009.

Not modelled: the detailed rules on fines adopted under Art. 14(2) and the performance criteria
under Art. 14(1) (not read in this run); access of Commission inspectors (Art. 9); the
committee procedure itself (Art. 12(1), (2)); the delegated amendment of Annex I (Art. 13);
reports (Art. 17); the correlation table (Art. 18, Annex II); the judicial review of Art. 6(4).
No judgment of the Court of Justice is linked to this Regulation by CELLAR; none is cited.
Pending proposals were not checked against their text; none is modelled.

## Units

Amounts and turnover in euro cents. Times for Art. 10(4) are minutes on a common clock, as in
`EuLaw.GDPR.Breach`.

## Assumptions

1. Art. 6(1)(a): the words "reveals serious shortcomings in its structure, systems, procedures or
   internal controls" follow both indents and qualify both the failure and the worsening
   performance.
2. Art. 6(3): "total average turnover ... in the preceding three business years" is the
   arithmetic mean of the three annual turnovers for in-scope activities; the cap is computed in
   one division, (y1 + y2 + y3) * 5 / 300, rounded down to the cent.
3. Art. 6(3): the cap applies to the aggregate of all fines and periodic penalty payments
   imposed on the organisation, against the turnover reference at the time of the decision.
   Whether the Court, under its unlimited jurisdiction (Art. 6(4)), may exceed it is not modelled.
4. Art. 7(1)(c): "repeatedly obstructs" means at least two obstructions; a single prevention
   suffices. Art. 6(1)(b): one obstruction suffices for a fine.
5. Art. 8(1): "at least every two years" is read as at most 24 calendar months (`Date.addMonths`)
   between two assessments, the first counted from the recognition.
6. Art. 10(4): "at the same time as it is recorded" is read as no later than the recording; the
   72 hours are counted as in Regulation 1182/71 Art. 3(1) (`GDPR.Breach.hourPeriodEnd`).
7. Art. 10(1): the refusal of a non-compliant item (third subparagraph) prevails over the duty to
   recognise wheel-marked certificates (fourth subparagraph).
8. Art. 14a(2): the five-year period is marked by its anniversary date, 26 July 2024; the report
   and opposition limits are counted back in months from that date.
9. Qualitative criteria of Annex I and of Arts. 3, 5, 6 and 7 (seriousness, unacceptable threat,
   shortcomings) are Boolean inputs.
-/

namespace EuLaw.Transport.ClassificationSocieties

open EuLaw.Time

/-! ## Dates (Arts. 10(2), 11(1), 15(2), 19) -/

/-- Art. 19: publication in OJ L 131 of 28 May 2009. -/
def published : Date := ⟨2009, 5, 28⟩

/-- Art. 19: entry into force, 17 June 2009. -/
def inForce : Date := ⟨2009, 6, 17⟩

/-- Art. 19: the 20th day following publication is 17 June 2009. -/
theorem inForce_eq : EuLaw.Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-- Art. 15(2): limited recognitions under Directive 94/57/EC re-examined by 17 June 2010. -/
def limitedRecognitionReviewBy : Date := ⟨2010, 6, 17⟩

/-- Art. 11(1): quality assessment and certification entity set up by 17 June 2011. -/
def qualityEntityBy : Date := ⟨2011, 6, 17⟩

/-- Art. 10(2): Commission report on harmonisation and mutual recognition by 17 June 2014. -/
def harmonisationReportBy : Date := ⟨2014, 6, 17⟩

/-- Arts. 15(2), 11(1) and 10(2): the three dates are one, two and five years after entry into
    force (Art. 19). -/
theorem dates_from_inForce :
    inForce.addMonths 12 = limitedRecognitionReviewBy ∧ inForce.addMonths 24 = qualityEntityBy ∧
    inForce.addMonths 60 = harmonisationReportBy := by
  decide

/-! ## Organisation and recognised entity (Arts. 2(c), 2(d), 4(3), 16) -/

/-- Art. 2(c), (d): a legal entity of an organisation, with the entity controlling it within the
    organisation (`none` for the parent entity). -/
structure Entity where
  /-- Identifier of the legal entity. -/
  id : Nat
  /-- Art. 2(d): the entity exercising decisive influence over it, if any. -/
  controlledBy : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 2(c): an organisation, a legal entity with its subsidiaries and controlled entities. -/
structure Organisation where
  /-- The legal entities that jointly or separately carry out tasks under the Regulation. -/
  entities : List Entity
  deriving Repr

/-- Art. 4(3): the parent entities, those controlled by no other entity of the organisation. -/
def Organisation.parents (o : Organisation) : List Nat :=
  (o.entities.filter (fun e => e.controlledBy.isNone)).map (·.id)

/-- Art. 4(3): `h` is the relevant legal entity, the single parent of the organisation. -/
def relevantHolder (o : Organisation) (h : Nat) : Bool := o.parents == [h]

/-- Art. 4(3): the recognition held by `h` encompasses entity `e` when `h` is the relevant holder
    and `e` belongs to the organisation. -/
def encompasses (o : Organisation) (h : Nat) (e : Entity) : Bool :=
  relevantHolder o h && o.entities.contains e

/-- Art. 16: after the Art. 8(1) verification, the holder is kept if it is the relevant legal
    entity; otherwise the Commission amends the recognition in favour of the parent entity. -/
def art16Holder (o : Organisation) (holder : Nat) : Nat :=
  if relevantHolder o holder then holder else o.parents.headD holder

/-- Art. 16: an amendment is needed exactly when the holder is not the relevant entity. -/
def art16AmendmentNeeded (o : Organisation) (holder : Nat) : Bool := !relevantHolder o holder

/-- Helper for Art. 4(3): an organisation with a single parent has that parent as `parents`. -/
theorem parents_single (o : Organisation) (h : o.parents.length = 1) :
    ∃ x, o.parents = [x] := by
  cases hq : o.parents with
  | nil => rw [hq] at h; simp at h
  | cons a t =>
    cases t with
    | nil => exact ⟨a, rfl⟩
    | cons b u => rw [hq] at h; simp at h

/-- Art. 16: in an organisation with a single parent entity (Art. 2(c)), the holder after the
    verification is always the relevant legal entity of Art. 4(3). -/
theorem art16Holder_relevant (o : Organisation) (holder : Nat) (h : o.parents.length = 1) :
    relevantHolder o (art16Holder o holder) = true := by
  obtain ⟨x, hx⟩ := parents_single o h
  unfold art16Holder relevantHolder
  rw [hx]
  by_cases hxh : x = holder
  · subst hxh; simp
  · simp [hxh]

/-- Art. 16: a relevant holder is left unchanged. -/
theorem art16Holder_keeps (o : Organisation) (holder : Nat)
    (h : relevantHolder o holder = true) : art16Holder o holder = holder := by
  simp [art16Holder, h]

/-! ## Limitation of recognition (Art. 4(4)) -/

/-- Art. 4(4): types of ships for a limitation (illustrative list). -/
inductive ShipType where
  | passenger | tanker | bulkCarrier | container | generalCargo | gasCarrier | other
  deriving DecidableEq, Repr

/-- Art. 4(4): trades for a limitation (illustrative list). -/
inductive Trade where
  | international | domestic
  deriving DecidableEq, Repr

/-- Art. 4(4): the features of a ship relevant to a limited recognition. -/
structure ShipProfile where
  /-- Type of ship. -/
  type : ShipType
  /-- Size, as gross tonnage. -/
  grossTonnage : Nat
  /-- Trade. -/
  trade : Trade
  deriving Repr

/-- Art. 4(4): a limitation by types of ships, size, trades or a combination (`none`: no limit). -/
structure Limitation where
  /-- Types of ships covered. -/
  types : Option (List ShipType) := none
  /-- Largest size covered, in gross tonnage. -/
  maxGrossTonnage : Option Nat := none
  /-- Trades covered. -/
  trades : Option (List Trade) := none
  deriving Repr

/-- Art. 4(4): whether a (possibly limited) recognition covers a ship. -/
def Limitation.covers (l : Limitation) (s : ShipProfile) : Bool :=
  (match l.types with | none => true | some ts => ts.contains s.type) &&
  (match l.maxGrossTonnage with | none => true | some m => decide (s.grossTonnage ≤ m)) &&
  (match l.trades with | none => true | some ts => ts.contains s.trade)

/-- Art. 4(1): an unlimited recognition. -/
def unlimited : Limitation := {}

/-- Art. 4(4): an unlimited recognition covers every ship. -/
theorem unlimited_covers (s : ShipProfile) : unlimited.covers s = true := rfl

/-- Art. 4(4): a size limitation covering a ship covers every smaller ship of the same type and
    trade. -/
theorem covers_smaller (l : Limitation) (s : ShipProfile) (g : Nat) (hg : g ≤ s.grossTonnage)
    (h : l.covers s = true) : l.covers { s with grossTonnage := g } = true := by
  unfold Limitation.covers at *
  cases hm : l.maxGrossTonnage with
  | none => simp_all
  | some m =>
    simp only [hm, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨⟨h.1.1, by omega⟩, h.2⟩

/-! ## Annex I: minimum criteria -/

/-- Annex I, point B.1: how worldwide coverage is provided. -/
inductive Coverage where
  /-- By the organisation's own exclusive surveyors. -/
  | ownExclusive
  /-- By exclusive surveyors of other recognised organisations; `justified` if the case is
      exceptional and duly justified. -/
  | otherRecognised (justified : Bool)
  /-- By non-exclusive surveyors, or not worldwide. -/
  | insufficient
  deriving DecidableEq, Repr

/-- Annex I, point B.1: worldwide coverage requirement. -/
def Coverage.ok : Coverage → Bool
  | .ownExclusive => true
  | .otherRecognised j => j
  | .insufficient => false

/-- Annex I, point A.6: independence of the organisation. -/
structure Independence where
  /-- Controlled by shipowners, shipbuilders or others engaged commercially in the manufacture,
      equipping, repair or operation of ships. -/
  controlledByShippingInterests : Bool := false
  /-- Substantially dependent on a single commercial enterprise for its revenue. -/
  dependentOnSingleEnterprise : Bool := false
  deriving Repr

/-- Annex I, point A.6: the independence criterion. -/
def Independence.ok (i : Independence) : Bool :=
  !i.controlledByShippingInterests && !i.dependentOnSingleEnterprise

/-- Annex I: the minimum criteria, each as a finding of the assessment. -/
structure AnnexI where
  /-- A.1: legal personality in the State of its location (Art. 2(j)). -/
  legalPersonality : Bool := true
  /-- A.1: accounts certified by independent auditors. -/
  auditedAccounts : Bool := true
  /-- A.2: extensive experience in assessing design and construction of merchant ships. -/
  experience : Bool := true
  /-- A.3: significant managerial, technical, support and research staff. -/
  staff : Bool := true
  /-- A.4: own comprehensive published rules and procedures of international quality. -/
  rules : Bool := true
  /-- A.5: register of ships published annually or in a public electronic database. -/
  registerPublished : Bool := true
  /-- A.6: independence. -/
  independence : Independence := {}
  /-- A.7: operation in accordance with IMO Resolution A.789(19). -/
  resolutionA789 : Bool := true
  /-- B.1: worldwide coverage. -/
  coverage : Coverage := .ownExclusive
  /-- B.2: code of ethics. -/
  codeOfEthics : Bool := true
  /-- B.3: confidentiality of information required by the administration. -/
  confidentiality : Bool := true
  /-- B.4: relevant information to the administration, the Commission and interested parties. -/
  information : Bool := true
  /-- B.5: respect of intellectual property, no disclosure of commercially relevant data. -/
  intellectualProperty : Bool := true
  /-- B.6: documented quality policy with safety and pollution prevention targets. -/
  qualityPolicy : Bool := true
  /-- B.7: all of the twelve requirements (a) to (l) on rules, supervision, surveyors, records,
      internal audits, IMO Resolution A.948(23) and lines of responsibility. -/
  qualityItems : Bool := true
  /-- B.8: internal quality system (EN ISO/IEC 17020, EN ISO 9001) certified by the entity of
      Art. 11(1). -/
  qualitySystemCertified : Bool := true
  /-- B.9: reliable and objective declaration on safety from its own knowledge. -/
  ownJudgment : Bool := true
  /-- B.10: means to assess safety management systems under IMO Resolution A.913(22). -/
  ismAssessment : Bool := true
  /-- B.11: participation of the administration and other parties in rule development. -/
  participation : Bool := true
  deriving Repr

/-- Annex I, part A: the seven general minimum criteria. -/
def AnnexI.general (a : AnnexI) : Bool :=
  a.legalPersonality && a.auditedAccounts && a.experience && a.staff && a.rules &&
  a.registerPublished && a.independence.ok && a.resolutionA789

/-- Annex I, part B: the eleven specific minimum criteria. -/
def AnnexI.specific (a : AnnexI) : Bool :=
  a.coverage.ok && a.codeOfEthics && a.confidentiality && a.information &&
  a.intellectualProperty && a.qualityPolicy && a.qualityItems && a.qualitySystemCertified &&
  a.ownJudgment && a.ismAssessment && a.participation

/-- Annex I: all minimum criteria met. -/
def AnnexI.met (a : AnnexI) : Bool := a.general && a.specific

/-- Annex I, point A.6: class or statutory work for a given shipowner or operator. -/
structure Job where
  /-- The organisation is identical to, or has business, personal or family links to, the
      shipowner or operator. -/
  organisationLinked : Bool := false
  /-- The surveyor has such links (the incompatibility also applies to surveyors). -/
  surveyorLinked : Bool := false
  deriving Repr

/-- Annex I, point A.6: the work may be carried out only without such links. -/
def Job.permitted (j : Job) : Bool := !j.organisationLinked && !j.surveyorLinked

/-- Annex I, point B.1: coverage through other organisations' surveyors in an unjustified case
    fails the criteria. -/
theorem unjustified_coverage_fails (a : AnnexI) (h : a.coverage = .otherRecognised false) :
    a.met = false := by
  simp [AnnexI.met, AnnexI.specific, h, Coverage.ok]

/-- Annex I, point A.6: an organisation controlled by a shipowner fails the criteria. -/
theorem controlled_fails (a : AnnexI) (h : a.independence.controlledByShippingInterests = true) :
    a.met = false := by
  simp [AnnexI.met, AnnexI.general, Independence.ok, h]

/-! ## Recognition (Arts. 3 and 4) -/

/-- Art. 3(1): a request for recognition submitted by a Member State, with the findings of the
    Art. 3(2) assessment. -/
structure Request where
  /-- Annex I as found in the assessment. -/
  annexI : AnnexI := {}
  /-- Art. 3(1): complete information and evidence of compliance with Annex I. -/
  completeInformation : Bool := true
  /-- Art. 3(1): undertaking to comply with Arts. 8(4), 9, 10 and 11. -/
  undertaking : Bool := true
  /-- Art. 3(3): performance considered an unacceptable threat under the Art. 14 criteria. -/
  unacceptableThreat : Bool := false
  deriving Repr

/-- Arts. 3(3) and 4(1): the Commission's decision on a request. -/
inductive Decision where
  | grant | refuse
  deriving DecidableEq, Repr

/-- Art. 3(1): the requirements referred to in Art. 3(1) are met. -/
def Request.meetsArt3 (r : Request) : Bool :=
  r.annexI.met && r.completeInformation && r.undertaking

/-- Arts. 3(3), 4(1) and 4(2): grant if the Art. 3 requirements are met and the performance is
    not an unacceptable threat; otherwise refuse. -/
def decision (r : Request) : Decision :=
  if r.meetsArt3 && !r.unacceptableThreat then .grant else .refuse

/-- Art. 4(2): recognition is granted only to organisations meeting Art. 3, in particular
    Annex I. -/
theorem grant_meets_annexI (r : Request) (h : decision r = .grant) : r.annexI.met = true := by
  unfold decision Request.meetsArt3 at h
  by_cases hm : r.annexI.met = true
  · exact hm
  · simp [hm] at h

/-- Art. 3(3): an unacceptable threat always leads to refusal. -/
theorem threat_refused (r : Request) (h : r.unacceptableThreat = true) :
    decision r = .refuse := by
  simp [decision, h]

/-! ## Enforcement (Arts. 5, 6 and 7) -/

/-- Arts. 5 to 7: the Commission's findings on a recognised organisation. -/
structure Findings where
  /-- Arts. 5, 7(1)(a): failure to fulfil Annex I or obligations under the Regulation. -/
  failure : Bool := false
  /-- Art. 6(1)(a): the failure concerns Annex I or Arts. 8(4), 9, 10 and 11. -/
  failureInArt6Scope : Bool := false
  /-- Arts. 6(1)(a), 7(1)(a): the failure is serious. -/
  failureSerious : Bool := false
  /-- Arts. 6(1)(a), 7(1)(a): the failure is repeated. -/
  failureRepeated : Bool := false
  /-- Art. 6(1)(a): worsening performance. -/
  worsening : Bool := false
  /-- Art. 5: performance worsened significantly. -/
  worseningSignificant : Bool := false
  /-- Art. 6(1)(a): serious shortcomings in structure, systems, procedures or internal controls
      revealed. -/
  seriousShortcomings : Bool := false
  /-- Art. 7(1)(b): repeated and serious failure in safety and pollution prevention
      performance. -/
  performanceFailureRepeatedSerious : Bool := false
  /-- Arts. 5, 7(1)(a), (b): an unacceptable threat to safety or the environment. -/
  unacceptableThreat : Bool := false
  /-- Art. 6(1)(b): deliberately incorrect, incomplete or misleading information. -/
  misleadingInformation : Bool := false
  /-- Arts. 6(1)(b), 7(1)(c): number of obstructions of the assessment. -/
  obstructions : Nat := 0
  /-- Art. 7(1)(c): the assessment was prevented. -/
  prevented : Bool := false
  /-- Art. 6(2): preventive and remedial action required under Art. 5. -/
  remedialRequired : Bool := false
  /-- Art. 6(2): that action was not undertaken or was unjustifiably delayed. -/
  remedialFailedOrDelayed : Bool := false
  /-- Art. 7(1)(d): fines or periodic penalty payments unpaid. -/
  unpaid : Bool := false
  /-- Art. 7(1)(e): financial cover or reimbursement of fines sought. -/
  soughtCover : Bool := false
  deriving Repr

/-- Art. 5: the Commission requires preventive and remedial action. -/
def art5Applies (f : Findings) : Bool :=
  (f.failure || f.worseningSignificant) && !f.unacceptableThreat

/-- Art. 6(1)(a) (Assumption 1): serious or repeated failure on Annex I or Arts. 8(4), 9, 10,
    11, or worsening performance, revealing serious shortcomings. -/
def art6_1a (f : Findings) : Bool :=
  ((f.failure && f.failureInArt6Scope && (f.failureSerious || f.failureRepeated)) || f.worsening)
    && f.seriousShortcomings

/-- Art. 6(1)(b): misleading information or obstruction of the Art. 8(1) assessment. -/
def art6_1b (f : Findings) : Bool := f.misleadingInformation || decide (1 ≤ f.obstructions)

/-- Art. 6(1): a fine may be imposed. -/
def fineGround (f : Findings) : Bool := art6_1a f || art6_1b f

/-- Art. 6(2): periodic penalty payments may be imposed. -/
def periodicPenaltyGround (f : Findings) : Bool := f.remedialRequired && f.remedialFailedOrDelayed

/-- Art. 7(1)(a): repeated and serious failure constituting an unacceptable threat. -/
def art7_1a (f : Findings) : Bool :=
  f.failure && f.failureSerious && f.failureRepeated && f.unacceptableThreat

/-- Art. 7(1)(b): repeated and serious performance failure constituting an unacceptable
    threat. -/
def art7_1b (f : Findings) : Bool := f.performanceFailureRepeatedSerious && f.unacceptableThreat

/-- Art. 7(1)(c) (Assumption 4): prevention, or at least two obstructions. -/
def art7_1c (f : Findings) : Bool := f.prevented || decide (2 ≤ f.obstructions)

/-- Art. 7(1): the Commission shall withdraw the recognition. -/
def mustWithdraw (f : Findings) : Bool :=
  art7_1a f || art7_1b f || art7_1c f || f.unpaid || f.soughtCover

/-- Arts. 5 and 7(1)(a), (b): where Art. 5 applies (no unacceptable threat), the threat-based
    withdrawal grounds cannot. -/
theorem art5_excludes_threat_grounds (f : Findings) (h : art5Applies f = true) :
    art7_1a f = false ∧ art7_1b f = false := by
  simp only [art5Applies, Bool.and_eq_true, Bool.not_eq_true'] at h
  simp [art7_1a, art7_1b, h.2]

/-- Arts. 6(1)(a) and 7(1)(a): "repeated and serious" implies "serious or repeated". -/
theorem art7_failure_serious_or_repeated (f : Findings) (h : art7_1a f = true) :
    (f.failureSerious || f.failureRepeated) = true := by
  simp only [art7_1a, Bool.and_eq_true] at h
  simp [h.1.1.2]

/-- Art. 7(1)(c) implies Art. 6(1)(b) where the assessment was obstructed: repeated obstruction
    is also a ground for a fine. -/
theorem repeated_obstruction_fine (f : Findings) (h : 2 ≤ f.obstructions) :
    fineGround f = true ∧ mustWithdraw f = true := by
  constructor
  · simp [fineGround, art6_1b, show 1 ≤ f.obstructions by omega]
  · simp [mustWithdraw, art7_1c, h]

/-- Art. 7(1): failure to pay a fine always leads to withdrawal. -/
theorem unpaid_withdraw (f : Findings) (h : f.unpaid = true) : mustWithdraw f = true := by
  simp [mustWithdraw, h]

/-- Arts. 6(1)(b) and 7(1)(c): a single obstruction allows a fine but does not by itself require
    withdrawal. -/
theorem single_obstruction : fineGround { obstructions := 1 } = true ∧
    mustWithdraw { obstructions := 1 } = false := by
  decide

/-- Arts. 6 and 7: withdrawal does not presuppose a ground for a fine (a repeated and serious
    failure outside Arts. 8(4), 9, 10, 11, without serious shortcomings found). -/
theorem withdraw_without_fine :
    let f : Findings := { failure := true, failureSerious := true, failureRepeated := true,
                          unacceptableThreat := true }
    mustWithdraw f = true ∧ fineGround f = false := by
  decide

/-! ## Cap on fines and periodic penalty payments (Art. 6(3)) -/

/-- Art. 6(3): turnover for the activities within the scope of the Regulation in the preceding
    three business years, in cents. -/
structure Turnovers where
  /-- Third preceding business year. -/
  y1 : Nat
  /-- Second preceding business year. -/
  y2 : Nat
  /-- Last preceding business year. -/
  y3 : Nat
  deriving Repr

/-- Art. 6(3): the cap as a rate of the average turnover, 5 % in basis points. -/
def capBps : Nat := 500

/-- Art. 6(3) (Assumption 2): 5 % of the average turnover over the preceding three business
    years, in one division. -/
def aggregateCap (t : Turnovers) : Nat := (t.y1 + t.y2 + t.y3) * capBps / (3 * 10000)

/-- Helper for Art. 6(3): the total of the amounts imposed. -/
def total (xs : List Nat) : Nat := xs.foldr (· + ·) 0

/-- Art. 6(3): the aggregate amount of fines and periodic penalty payments imposed stays within
    the cap. -/
def withinCap (t : Turnovers) (imposed : List Nat) : Bool := decide (total imposed ≤ aggregateCap t)

/-- Art. 6(3): what remains available under the cap. -/
def headroom (t : Turnovers) (imposed : List Nat) : Nat := aggregateCap t - total imposed

/-- Art. 6(3): the cap is 5 % of the sum of the three turnovers divided by three. -/
theorem aggregateCap_eq (t : Turnovers) : aggregateCap t = (t.y1 + t.y2 + t.y3) * 5 / 300 := by
  unfold aggregateCap capBps; omega

/-- Art. 6(3): the cap grows with the turnover of each year. -/
theorem aggregateCap_mono (t u : Turnovers) (h1 : t.y1 ≤ u.y1) (h2 : t.y2 ≤ u.y2)
    (h3 : t.y3 ≤ u.y3) : aggregateCap t ≤ aggregateCap u := by
  rw [aggregateCap_eq, aggregateCap_eq]; omega

/-- Art. 6(3): with a constant turnover `m`, the cap is 5 % of `m`. -/
theorem aggregateCap_constant (m : Nat) : aggregateCap ⟨m, m, m⟩ = m * 5 / 100 := by
  simp only [aggregateCap_eq]; omega

/-- Art. 6(3): the cap never exceeds 5 % of the highest of the three turnovers. -/
theorem aggregateCap_le_max (t : Turnovers) (m : Nat) (h1 : t.y1 ≤ m) (h2 : t.y2 ≤ m)
    (h3 : t.y3 ≤ m) : aggregateCap t ≤ m * 5 / 100 := by
  rw [aggregateCap_eq]; omega

/-- Art. 6(3): the cap is at least 5 % of the lowest of the three turnovers. -/
theorem le_aggregateCap_min (t : Turnovers) (m : Nat) (h1 : m ≤ t.y1) (h2 : m ≤ t.y2)
    (h3 : m ≤ t.y3) : m * 5 / 100 ≤ aggregateCap t := by
  rw [aggregateCap_eq]; omega

/-- Art. 6(3): the cap is not 5 % of the last year's turnover (counterexample with a declining
    turnover: EUR 300, 200 and 100 million give a cap of EUR 10 million, not 5 million). -/
theorem cap_not_last_year :
    aggregateCap ⟨30000000000, 20000000000, 10000000000⟩ = 1000000000 ∧
    10000000000 * 5 / 100 = 500000000 := by
  decide

/-- Art. 6(3): a further fine or periodic penalty payment keeps the aggregate within the cap
    exactly when the earlier ones were within it and the new amount fits in the headroom. -/
theorem withinCap_cons (t : Turnovers) (p : Nat) (xs : List Nat) :
    withinCap t (p :: xs) = true ↔ withinCap t xs = true ∧ p ≤ headroom t xs := by
  unfold withinCap headroom
  rw [decide_eq_true_iff, decide_eq_true_iff]
  simp only [total, List.foldr]
  constructor
  · intro h; omega
  · intro h; omega

/-- Art. 6(3): the cap is shared: once fines reach it, no periodic penalty payment remains
    possible. -/
theorem cap_exhausted (t : Turnovers) (xs : List Nat) (h : aggregateCap t ≤ total xs) (p : Nat)
    (hp : 0 < p) : withinCap t (p :: xs) = false := by
  unfold withinCap
  rw [decide_eq_false_iff_not]
  simp only [total, List.foldr] at h ⊢
  omega

/-- Art. 6(2): periodic penalty payments accrue at a daily amount until the action is carried
    out; under Art. 6(3) the amount payable stops at the headroom. -/
def periodicPayable (t : Turnovers) (imposed : List Nat) (daily days : Nat) : Nat :=
  min (daily * days) (headroom t imposed)

/-- Arts. 6(2) and 6(3): earlier amounts within the cap plus the periodic penalty payment
    payable stay within the cap. -/
theorem periodicPayable_within (t : Turnovers) (imposed : List Nat) (daily days : Nat)
    (h : withinCap t imposed = true) :
    withinCap t (periodicPayable t imposed daily days :: imposed) = true := by
  rw [withinCap_cons]
  exact ⟨h, Nat.min_le_right _ _⟩

/-- Art. 6(3): the number of full days of a periodic penalty payment that fit in the
    headroom. -/
def maxDays (t : Turnovers) (imposed : List Nat) (daily : Nat) : Nat :=
  headroom t imposed / daily

/-- Art. 6(3): accrual for `maxDays` days fits in the headroom. -/
theorem maxDays_fits (t : Turnovers) (imposed : List Nat) (daily : Nat) :
    maxDays t imposed daily * daily ≤ headroom t imposed :=
  Nat.div_mul_le_self _ _

/-- Art. 6(3): a decision imposing a fine or periodic penalty payment. -/
structure PenaltyDecision where
  /-- Amount imposed, in cents. -/
  amount : Nat
  /-- Art. 6(3): the recognised organisation was given the opportunity to submit observations. -/
  organisationHeard : Bool := true
  /-- Art. 6(3): the Member States concerned were given that opportunity. -/
  memberStatesHeard : Bool := true
  deriving Repr

/-- Art. 6(1) and (3): a fine is lawful if there is a ground, both hearings took place and the
    aggregate stays within the cap. -/
def lawfulFine (f : Findings) (t : Turnovers) (imposed : List Nat) (d : PenaltyDecision) : Bool :=
  fineGround f && d.organisationHeard && d.memberStatesHeard && withinCap t (d.amount :: imposed)

/-- Art. 6(3): a lawful fine never takes the aggregate above 5 % of the average turnover. -/
theorem lawfulFine_cap (f : Findings) (t : Turnovers) (imposed : List Nat) (d : PenaltyDecision)
    (h : lawfulFine f t imposed d = true) : d.amount + total imposed ≤ aggregateCap t := by
  simp only [lawfulFine, Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

/-! ## Assessment at least every two years (Art. 8(1)) -/

/-- Art. 8(1) (Assumption 5): the latest date of the next assessment, 24 months after the last
    one (or after the recognition). -/
def nextAssessmentDue (last : Date) : Date := last.addMonths 24

/-- Art. 8(1): the assessment is overdue on `asOf`. -/
def overdue (last asOf : Date) : Bool := decide (nextAssessmentDue last < asOf)

/-- Art. 8(1): a chain of dates (recognition, then assessments) has no gap above two years. -/
def scheduleCompliant : List Date → Bool
  | a :: b :: rest => decide (b ≤ nextAssessmentDue a) && scheduleCompliant (b :: rest)
  | _ => true

/-- Art. 8(1): the next assessment is not due before the last one. -/
theorem last_le_due (last : Date) (h : last.Valid) : last ≤ nextAssessmentDue last :=
  Date.toDays_le_addMonths h 24

/-- Art. 8(1): a later assessment pushes the due date back. -/
theorem due_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    nextAssessmentDue a ≤ nextAssessmentDue b :=
  Date.addMonths_mono ha hb h 24

/-- Art. 8(1): a compliant schedule respects the interval between its first two dates. -/
theorem scheduleCompliant_head (a b : Date) (rest : List Date)
    (h : scheduleCompliant (a :: b :: rest) = true) : b ≤ nextAssessmentDue a := by
  simp only [scheduleCompliant, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-- Art. 8(1): compliance of a schedule is preserved when its first date is dropped. -/
theorem scheduleCompliant_tail (a : Date) (rest : List Date)
    (h : scheduleCompliant (a :: rest) = true) : scheduleCompliant rest = true := by
  match rest, h with
  | [], _ => rfl
  | b :: r, h =>
    simp only [scheduleCompliant, Bool.and_eq_true] at h
    exact h.2

/-- Art. 8(1): 24 months differ from 730 days across a leap year (counterexample to the days
    reading). -/
theorem months_not_days :
    nextAssessmentDue ⟨2023, 3, 1⟩ = ⟨2025, 3, 1⟩ ∧ (⟨2023, 3, 1⟩ : Date).addDays 730 = ⟨2025, 2, 28⟩ := by
  decide

/-! ## Mutual recognition and information (Art. 10) -/

/-- Art. 10(1): a class certificate for material, equipment or a component presented to a
    recognised organisation. -/
structure EquipmentCertificate where
  /-- Fourth subparagraph: marine equipment bearing the wheel mark under Directive 96/98/EC. -/
  wheelMark : Bool := false
  /-- First subparagraph: the organisations agreed on mutual recognition based on equivalent
      standards. -/
  mutualRecognitionAgreed : Bool := false
  /-- Third subparagraph: the item was ascertained not to comply with its certificate. -/
  nonCompliant : Bool := false
  deriving Repr

/-- Art. 10(1): outcome for the certificate. -/
inductive EquipmentOutcome where
  /-- The certificate must be recognised. -/
  | recognise
  /-- The organisation may refuse (and must inform the others if it refuses a non-compliant
      item). -/
  | mayRefuse
  deriving DecidableEq, Repr

/-- Art. 10(1) (Assumption 7): non-compliance first, then wheel mark or agreed mutual
    recognition. -/
def equipmentOutcome (c : EquipmentCertificate) : EquipmentOutcome :=
  if c.nonCompliant then .mayRefuse
  else if c.wheelMark || c.mutualRecognitionAgreed then .recognise else .mayRefuse

/-- Art. 10(1), third subparagraph: refusing a non-compliant item obliges the organisation to
    inform the other recognised organisations immediately, with reasons. -/
def mustInformOthers (c : EquipmentCertificate) (refused : Bool) : Bool := c.nonCompliant && refused

/-- Art. 10(1), fourth subparagraph: a compliant wheel-marked item must be recognised for
    classification purposes. -/
theorem wheelMark_recognised (c : EquipmentCertificate) (hw : c.wheelMark = true)
    (hc : c.nonCompliant = false) : equipmentOutcome c = .recognise := by
  simp [equipmentOutcome, hw, hc]

/-- Art. 10(4): kinds of information about the classed fleet. -/
inductive ClassInfo where
  | transfer | change | suspension | withdrawal | overdueSurvey
  /-- A recommendation, overdue or not. -/
  | recommendation (overdue : Bool)
  /-- A condition of class, overdue or not. -/
  | conditionOfClass (overdue : Bool)
  | operatingCondition | operatingRestriction
  deriving DecidableEq, Repr

/-- Art. 10(4), second subparagraph: published on the organisation's website, except
    recommendations and conditions of class which are not overdue. -/
def publishedOnWebsite : ClassInfo → Bool
  | .recommendation o => o
  | .conditionOfClass o => o
  | _ => true

/-- Art. 10(4): the first minute after the 72 hours from an event at minute `event`
    (Assumption 6, reusing `GDPR.Breach.hourPeriodEnd`). -/
def databaseDeadline (event : Nat) : Nat := EuLaw.GDPR.Breach.hourPeriodEnd 72 event

/-- Art. 10(4): communication to the common inspection database no later than the recording
    in the organisation's own systems and within 72 hours of the event. -/
def databaseOnTime (event recorded sent : Nat) : Bool :=
  decide (sent ≤ recorded) && decide (sent < databaseDeadline event)

/-- Art. 10(4): a communication made with the recording within 72 hours of clock time is on
    time. -/
theorem databaseOnTime_of (event t : Nat) (h : t ≤ event + 72 * 60) :
    databaseOnTime event t t = true := by
  unfold databaseOnTime databaseDeadline EuLaw.GDPR.Breach.hourPeriodEnd
  rw [Bool.and_eq_true, decide_eq_true_iff, decide_eq_true_iff]
  omega

/-- Art. 10(5): a statutory certificate for a ship declassed or changing class for safety
    reasons only after the flag State had the opportunity to give its opinion. -/
def mayIssueStatutory (declassedOrSafetyChange flagStateConsulted : Bool) : Bool :=
  !declassedOrSafetyChange || flagStateConsulted

/-- Art. 10(6): a transfer of class between organisations. -/
structure Transfer where
  /-- Overdue surveys not yet satisfactorily completed. -/
  openOverdueSurveys : Nat := 0
  /-- Overdue recommendations or conditions of class not yet completed. -/
  openOverdueRecommendations : Nat := 0
  /-- The gaining organisation advised the losing one of the date of issue and confirmed the
      action taken on each overdue item. -/
  losingAdvised : Bool := true
  /-- Age of the ship in years. -/
  shipAgeYears : Nat := 0
  /-- The losing organisation is a recognised organisation. -/
  fromRecognised : Bool := true
  deriving Repr

/-- Art. 10(6), second and third subparagraphs: the gaining organisation may issue new
    certificates. -/
def Transfer.mayIssue (t : Transfer) : Bool :=
  t.openOverdueSurveys == 0 && t.openOverdueRecommendations == 0 && t.losingAdvised

/-- Art. 10(6), fourth subparagraph: the minimum cases requiring special precautions. -/
def Transfer.specialPrecautions (t : Transfer) : Bool :=
  decide (15 ≤ t.shipAgeYears) || !t.fromRecognised

/-- Art. 10(6): no new certificate while an overdue survey is open. -/
theorem open_survey_blocks (t : Transfer) (h : 0 < t.openOverdueSurveys) :
    t.mayIssue = false := by
  simp only [Transfer.mayIssue, Bool.and_eq_false_iff]
  left; left
  simp only [beq_eq_false_iff_ne]
  omega

/-- Art. 10(6): special precautions are required for every ship aged 15 years or more. -/
theorem old_ship_precautions (t : Transfer) (h : 15 ≤ t.shipAgeYears) :
    t.specialPrecautions = true := by
  simp [Transfer.specialPrecautions, h]

/-! ## Committee and delegated acts (Arts. 12(3), 14a) -/

/-- Art. 12(3): the period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def councilPeriodMonths : Nat := 3

/-- Art. 14a(2): start of the delegation of power. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 14a(2) (Assumption 8): end of the `k`-th five-year period (from 0), tacit extensions
    included. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 14a(2): the Commission's report, nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 9)

/-- Art. 14a(2): the last date for the Parliament or the Council to oppose an extension, three
    months before the end of the period. -/
def oppositionDeadline (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1) - 3)

/-- Art. 14a(2): the first period ends on 26 July 2024, the report was due by 26 October 2023
    and any opposition by 26 April 2024. -/
theorem first_period :
    delegationPeriodEnd 0 = ⟨2024, 7, 26⟩ ∧ delegationReportDue 0 = ⟨2023, 10, 26⟩ ∧
    oppositionDeadline 0 = ⟨2024, 4, 26⟩ := by
  decide

/-- Art. 14a(6): end of the objection period after notification of a delegated act, two months,
    extended by two months on request. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 14a(6): the objection period ends after the notification. -/
theorem notified_le_objectionEnd (notified : Date) (h : notified.Valid) (e : Bool) :
    notified ≤ objectionPeriodEnd notified e :=
  Date.toDays_le_addMonths h _

/-! ## Transitional provisions (Art. 15) -/

/-- Art. 15(1): organisations recognised under Directive 94/57/EC at the entry into force keep
    their recognition, subject to Art. 15(2) and to Arts. 5 and 7. -/
def retainsRecognition (recognisedUnder94_57 : Bool) (withdrawn : Bool) : Bool :=
  recognisedUnder94_57 && !withdrawn

/-- Art. 15(2): an earlier limitation applies until the Commission has decided. -/
def oldLimitationApplies (commissionDecided : Bool) : Bool := !commissionDecided

end EuLaw.Transport.ClassificationSocieties
