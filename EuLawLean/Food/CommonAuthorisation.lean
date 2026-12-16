import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology
import EuLawLean.Competition.MergerProcedure

/-!
# Common authorisation procedure for food additives, enzymes and flavourings, Regulation (EC) No 1331/2008

Regulation (EC) No 1331/2008 of the European Parliament and of the Council of 16 December 2008
establishing a common authorisation procedure for food additives, food enzymes and food
flavourings (OJ L 354, 31.12.2008, p. 1), ELI <http://data.europa.eu/eli/reg/2008/1331/oj>.

Version used: consolidated version 02008R1331-20210327, retrieved from CELLAR. CELLAR records a
single amending act, Regulation (EU) 2019/1381 (Transparency Regulation, OJ L 231, 6.9.2019,
p. 1), which predates that version and is included in it. The consolidated text marks as
amended by it Art. 6(5) (publication of the additional information), Art. 11 (transparency) and
Art. 12 (confidentiality), with references to Arts. 38 to 39e of Regulation (EC) No 178/2002.
CELLAR links no judgment of the Court of Justice to the Regulation. Pending proposals were not
checked against their text; none is modelled.

Checked figures and rules:
* Art. 1(1): the substances are food additives, food enzymes, food flavourings, source materials
  of food flavourings and food ingredients with flavouring properties; smoke flavourings under
  Regulation 2065/2003 are excluded. Art. 1(2): the sectoral food laws are Regulations
  1333/2008 (additives), 1332/2008 (enzymes) and 1334/2008 (flavourings).
* Art. 2(2)(a) to (c): an update adds a substance, removes it, or adds, removes or changes
  conditions, specifications or restrictions.
* Art. 3(1): the procedure starts on the Commission's initiative or on an application by a
  Member State or an interested party, sent to the Commission. Art. 3(2): the Commission seeks
  the Authority's opinion, except for updates under Art. 2(2)(b) and (c) not liable to have an
  effect on human health. Art. 3(3), (4): the procedure ends with a regulation implementing the
  update, or the Commission ends it at any stage, informing the applicant and the Member States
  of its reasons where applicable.
* Art. 4(1)(a): acknowledgement of receipt within 14 working days; Art. 4(1)(b): notification
  of the Authority and request for its opinion where applicable; the application is made
  available to the Member States. Art. 4(2): on its own initiative the Commission informs the
  Member States and, where applicable, requests the opinion.
* Art. 5(1): the Authority gives its opinion within nine months of receipt of a valid
  application. Art. 5(2): it forwards the opinion to the Commission, the Member States and,
  where applicable, the applicant.
* Art. 6(1): the Authority's request for additional information; the Authority lays down the
  additional period and informs the Commission; unless the Commission objects within eight
  working days, the period of Art. 5(1) is automatically extended by the additional period.
  Art. 6(2): late information is disregarded. Art. 6(3): information sent on the applicant's own
  initiative leaves the original period unchanged (without prejudice to Art. 10). Art. 6(4),
  (5): the information is made available to the Member States and the Commission and made public.
* Art. 7(1): the Commission submits a draft regulation to the Committee within nine months of the
  opinion, or of receipt of a valid application where no opinion was requested. Art. 7(2), (3):
  reasons, in particular where the draft departs from the opinion. Art. 7(4): removal under the
  regulatory procedure with scrutiny of Art. 14(3); Art. 7(5): addition and conditions under
  Art. 14(4); Art. 7(6): the urgency procedure of Art. 14(5) for removal and conditions only.
* Art. 8(1), (2): additional information on risk management; the period of Art. 7 may be
  extended accordingly; late information is disregarded.
* Art. 9(1): implementing measures under Art. 14(2) within 24 months of the adoption of each
  sectoral food law. Art. 9(2): the Authority's proposal within six months of the entry into
  force of each sectoral food law.
* Art. 10: in exceptional circumstances the periods of Arts. 5(1) and 7 may be extended by the
  Commission on its own initiative or, where applicable, at the Authority's request, if the
  nature of the matter so justifies.
* Art. 11: where the opinion is requested, the Authority publishes the application, supporting
  and supplementary information, its scientific opinions, the request for its opinion and any
  Art. 6(1) extension.
* Art. 12(1) to (4): confidentiality requests upon submission with verifiable justification;
  assessed by the Authority where its opinion is required and otherwise by the Commission; the
  two additional items of Art. 12(3)(a) and (b), on demonstrated significant harm and never for
  information relevant to the assessment of safety.
* Art. 13: emergencies follow Arts. 53 and 54 of Regulation 178/2002.
* Art. 14(1): the Standing Committee on the Food Chain and Animal Health. Art. 14(2): regulatory
  procedure, the Art. 5(6) period of Decision 1999/468/EC set at three months. Art. 14(3), (4),
  (5): regulatory procedure with scrutiny, with the time-limits of Art. 5a(3)(c), (4)(b) and (e)
  set at two, two and four months under Art. 14(4), and the urgency procedure.
* Art. 15: competent authorities notified within six months of entry into force of each
  sectoral food law.
* Art. 16: entry into force on the 20th day following publication (31 December 2008, hence
  20 January 2009); application, for each sectoral food law, from the date of application of the
  Art. 9(1) measures; Art. 9 from 20 January 2009.

Reuse: deadlines use `Reg1182_71.periodEnd` (months) and `MergerProcedure.addWorkingDays`
(working days); entry into force uses `OfficialJournal.entryIntoForce`; the Art. 14(2) committee
vote is read through `Institutions.Comitology` (see Assumptions).

Assumptions:
* Art. 6(1) and Art. 10 extensions are counted in calendar days from the end of the original
  period (as fixed by Art. 3(4) of Regulation 1182/71); an extended period ending on a Saturday,
  Sunday or public holiday ends on the next working day. Several extensions add up.
* Art. 6(1): an objection counts only if made within the eight working days; a late objection
  does not prevent the automatic extension.
* Art. 10: "where applicable, at the Authority's request" is read as allowing the Authority to
  ask only for the extension of its own period (Art. 5(1)), not of the Commission's (Art. 7).
* Art. 3(4): the applicant is informed only where the procedure followed an application.
* Art. 12: an item outside Art. 39(2) of Regulation 178/2002 and outside Art. 12(3) is not
  treated as confidential; for Art. 39(2) items the outcome of the assessment under Arts. 39 to
  39e of Regulation 178/2002 is an input.
* Art. 14(2): Decision 1999/468/EC has been repealed by Regulation 182/2011, whose Art. 13(1)(c)
  (as recorded in `Institutions.Comitology`) turns the regulatory procedure into the examination
  procedure with Art. 5(4)(b) deemed to apply; the Art. 9 measures are therefore read as an
  examination procedure in which "no opinion" bars adoption. The regulatory procedure with
  scrutiny (Art. 14(3) to (5)) is kept as in the text.
* Art. 9: the dates of adoption and entry into force of each sectoral food law are inputs; the
  tests use Regulation 1333/2008 (16 December 2008, in force 20 January 2009, as recorded in
  `Food.Additives`).
-/

namespace EuLaw.Food.CommonAuthorisation

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 1(1): the kinds of substances; smoke flavourings are listed to be excluded. -/
inductive SubstanceKind where
  | additive
  | enzyme
  | flavouring
  | sourceMaterial
  | ingredientWithFlavouringProperties
  /-- Art. 1(1), last sentence: smoke flavourings under Regulation 2065/2003. -/
  | smokeFlavouring
  deriving DecidableEq, Repr

/-- Art. 1(1): the common procedure applies to every kind except smoke flavourings. -/
def inScope : SubstanceKind → Bool
  | .smokeFlavouring => false
  | _ => true

/-- Art. 1(2): the sectoral food laws. -/
inductive SectoralLaw where
  /-- Regulation (EC) No 1333/2008 on food additives. -/
  | additives1333
  /-- Regulation (EC) No 1332/2008 on food enzymes. -/
  | enzymes1332
  /-- Regulation (EC) No 1334/2008 on flavourings. -/
  | flavourings1334
  deriving DecidableEq, Repr

/-- Art. 1(2): the sectoral food law whose Community list covers the substance. -/
def sectoralLaw : SubstanceKind → Option SectoralLaw
  | .additive => some .additives1333
  | .enzyme => some .enzymes1332
  | .flavouring | .sourceMaterial | .ingredientWithFlavouringProperties => some .flavourings1334
  | .smokeFlavouring => none

/-- Art. 1(1), (2): a substance is in scope exactly when a sectoral food law lists it. -/
theorem inScope_iff_sectoral (k : SubstanceKind) :
    inScope k = true ↔ (sectoralLaw k).isSome = true := by
  cases k <;> decide

/-- Art. 2(2): the three kinds of update of the Community list. -/
inductive Update where
  /-- Art. 2(2)(a). -/
  | add
  /-- Art. 2(2)(b). -/
  | remove
  /-- Art. 2(2)(c): adding, removing or changing conditions, specifications or restrictions. -/
  | changeConditions
  deriving DecidableEq, Repr

/-! ## Main stages (Art. 3) and initiation (Art. 4) -/

/-- Art. 3(1): who may apply. -/
inductive Applicant where
  | memberState
  /-- An interested party, possibly representing several interested parties. -/
  | interestedParty
  deriving DecidableEq, Repr

/-- Art. 3(1): how the procedure starts. -/
inductive Start where
  | commissionInitiative
  | application (a : Applicant)
  deriving DecidableEq, Repr

/-- Art. 3(2): whether the Commission must seek the Authority's opinion. Additions always need
it; removals and changes of conditions only if liable to have an effect on human health. -/
def opinionRequired (u : Update) (affectsHealth : Bool) : Bool :=
  match u with
  | .add => true
  | .remove | .changeConditions => affectsHealth

/-- Art. 3(2), first subparagraph: an addition always needs the Authority's opinion. -/
theorem add_needs_opinion (h : Bool) : opinionRequired .add h = true := rfl

/-- Art. 3(2), second subparagraph: an update with an effect on human health always needs it. -/
theorem health_needs_opinion (u : Update) : opinionRequired u true = true := by
  cases u <;> rfl

/-- Art. 3(3), (4): how the procedure ends. -/
inductive Ending where
  /-- Art. 3(3): a regulation implementing the update (Art. 7). -/
  | updateRegulation
  /-- Art. 3(4): the Commission decides not to proceed, at any stage. -/
  | discontinued
  deriving DecidableEq, Repr

/-- Addressees of letters and information under Arts. 3(4), 4 and 10. -/
inductive Addressee where
  | commission
  | applicant
  | memberStates
  | authority
  deriving DecidableEq, Repr

/-- Art. 3(4), second subparagraph: who is informed of the reasons for discontinuing. -/
def discontinuationAddressees : Start → List Addressee
  | .application _ => [.applicant, .memberStates]
  | .commissionInitiative => [.memberStates]

/-- Art. 4: the Commission's duties when the procedure starts. -/
structure InitiationDuties where
  /-- Art. 4(1)(a): written acknowledgement of receipt to the applicant. -/
  acknowledge : Bool
  /-- Art. 4(1)(b), 4(2): notify the Authority and request its opinion. -/
  requestOpinion : Bool
  /-- Art. 4(1), last subparagraph, and 4(2): the Member States get the application or are
  informed. -/
  informMemberStates : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1), (2): the duties by way of start; `opinionReq` is `opinionRequired` of Art. 3(2). -/
def initiationDuties (s : Start) (opinionReq : Bool) : InitiationDuties :=
  match s with
  | .application _ => ⟨true, opinionReq, true⟩
  | .commissionInitiative => ⟨false, opinionReq, true⟩

/-- Art. 4(1)(a): day number of the last day for acknowledging receipt, 14 working days after
receipt. -/
def acknowledgementDeadline (hol : List Date) (receipt : Date) : Nat :=
  EuLaw.Competition.MergerProcedure.addWorkingDays hol receipt.toDays 14

/-- Art. 4(1)(a): the acknowledgement period lasts at least 14 calendar days. -/
theorem acknowledgement_after_receipt (hol : List Date) (receipt : Date) :
    receipt.toDays + 14 ≤ acknowledgementDeadline hol receipt :=
  EuLaw.Competition.MergerProcedure.add_le_addWorkingDays hol _ 14

/-- Art. 4(1)(a): the acknowledgement period ends on a working day. -/
theorem acknowledgement_isWorking (hol : List Date) (receipt : Date) :
    isWorkingDay hol (acknowledgementDeadline hol receipt) = true :=
  EuLaw.Competition.MergerProcedure.addWorkingDays_isWorking hol _ 13

/-! ## Extensions (Arts. 6, 8 and 10) -/

/-- Helper for Arts. 6(1), 8(1) and 10: the end of a period of `months` months from `start`
(Art. 3 of Regulation 1182/71), extended by `ext` calendar days and then moved to the next
working day. -/
def extendedEnd (hol : List Date) (start : Date) (months ext : Nat) : Nat :=
  nextWorkingDay hol (periodEnd hol start (.months months) + ext)

/-- Helper for Arts. 5(1) and 7(1): without extension, the period is the plain 1182/71 period. -/
theorem extendedEnd_zero (hol : List Date) (start : Date) (m : Nat) :
    extendedEnd hol start m 0 = periodEnd hol start (.months m) := by
  unfold extendedEnd
  rw [Nat.add_zero]
  exact nextWorkingDay_of_isWorking hol (periodEnd_isWorking hol start _)

/-- Helper for Arts. 6(1), 8(1) and 10: a longer extension never shortens the period. -/
theorem extendedEnd_mono (hol : List Date) (start : Date) (m : Nat) {a b : Nat} (h : a ≤ b) :
    extendedEnd hol start m a ≤ extendedEnd hol start m b := by
  unfold extendedEnd
  exact nextWorkingDay_mono hol (by omega)

/-- Helper for Arts. 5(1) and 7(1): an extended period ends on a working day. -/
theorem extendedEnd_isWorking (hol : List Date) (start : Date) (m ext : Nat) :
    isWorkingDay hol (extendedEnd hol start m ext) = true :=
  nextWorkingDay_isWorking hol _

/-- Helper for Arts. 5(1) and 7(1): the period never ends before `m` months after its start. -/
theorem start_le_extendedEnd (hol : List Date) {start : Date} (hs : start.Valid) (m ext : Nat) :
    start.toDays ≤ extendedEnd hol start m ext := by
  unfold extendedEnd
  have h1 := Date.toDays_le_addMonths hs m
  have h2 := lastDay_le_periodEnd hol start (.months m)
  have h3 := le_nextWorkingDay hol (periodEnd hol start (.months m) + ext)
  simp only [Period.lastDay] at h2
  omega

/-- Helper for Arts. 5(1) and 7(1): a later start never gives an earlier end. -/
theorem extendedEnd_mono_start (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) (m ext : Nat) : extendedEnd hol a m ext ≤ extendedEnd hol b m ext := by
  unfold extendedEnd
  have := periodEnd_mono ha hb h hol (.months m)
  exact nextWorkingDay_mono hol (by omega)

/-- Art. 6(1): a request of the Authority for additional information. -/
structure Art6Request where
  /-- Day on which the Authority informs the Commission of the additional period needed. -/
  commissionInformed : Date
  /-- The additional period, in days, laid down after consulting the applicant. -/
  additionalDays : Nat
  /-- Art. 6(2): last day for sending the information. -/
  infoDeadline : Date
  /-- Day of the Commission's objection, if any. -/
  objection : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 6(1): day number of the last day for the Commission's objection, eight working days
after being informed. -/
def objectionDeadline (hol : List Date) (r : Art6Request) : Nat :=
  EuLaw.Competition.MergerProcedure.addWorkingDays hol r.commissionInformed.toDays 8

/-- Art. 6(1): the Commission objected within the eight working days. -/
def objectionTimely (hol : List Date) (r : Art6Request) : Bool :=
  match r.objection with
  | none => false
  | some d => decide (d.toDays ≤ objectionDeadline hol r)

/-- Art. 6(1): the automatic extension of the period of Art. 5(1), in days. -/
def art6Extension (hol : List Date) (r : Art6Request) : Nat :=
  if objectionTimely hol r then 0 else r.additionalDays

/-- Art. 6(1): without objection the period is extended by the whole additional period. -/
theorem art6_automatic (hol : List Date) (r : Art6Request) (h : r.objection = none) :
    art6Extension hol r = r.additionalDays := by
  simp [art6Extension, objectionTimely, h]

/-- Art. 6(1): a timely objection prevents the extension. -/
theorem art6_objection_blocks (hol : List Date) (r : Art6Request)
    (h : objectionTimely hol r = true) : art6Extension hol r = 0 := by
  simp [art6Extension, h]

/-- Art. 6(1): the extension never exceeds the additional period. -/
theorem art6Extension_le (hol : List Date) (r : Art6Request) :
    art6Extension hol r ≤ r.additionalDays := by
  unfold art6Extension; split <;> omega

/-- Arts. 6(2) and 8(2): additional information counts only if sent within the additional
period; otherwise the opinion or the draft rests on the information already provided. -/
def additionalInfoCounts (deadline : Date) (sent : Option Date) : Bool :=
  match sent with
  | none => false
  | some d => decide (d ≤ deadline)

/-- Art. 6(3): source of additional information. -/
inductive InfoSource where
  /-- Art. 6(1): requested by the Authority. -/
  | authorityRequest
  /-- Art. 6(3): sent on the applicant's own initiative, to the Authority and the Commission. -/
  | ownInitiative
  deriving DecidableEq, Repr

/-- Art. 6(1), (3): only information requested by the Authority can extend its period. -/
def mayExtendArt5 : InfoSource → Bool
  | .authorityRequest => true
  | .ownInitiative => false

/-- Art. 10: the two periods that may be extended. -/
inductive TimePeriod where
  /-- Art. 5(1): the Authority's opinion. -/
  | authorityOpinion
  /-- Art. 7(1): the Commission's draft regulation. -/
  | commissionDraft
  deriving DecidableEq, Repr

/-- Art. 10: who initiates the extension (the Commission always decides). -/
inductive Initiator where
  | commissionOwnInitiative
  | authorityRequest
  deriving DecidableEq, Repr

/-- Art. 10: an extension in exceptional circumstances justified by the nature of the matter;
the Authority may ask only for its own period (Assumptions). -/
def art10Available (p : TimePeriod) (i : Initiator) (exceptional natureJustifies : Bool) : Bool :=
  exceptional && natureJustifies &&
    match i, p with
    | .authorityRequest, .commissionDraft => false
    | _, _ => true

/-- Art. 10: no extension without exceptional circumstances. -/
theorem art10_needs_exceptional (p : TimePeriod) (i : Initiator) (j : Bool) :
    art10Available p i false j = false := rfl

/-- Art. 10, second sentence: where appropriate, the Commission informs these addressees of the
extension and the reasons. -/
def art10Addressees (s : Start) : List Addressee :=
  match s with
  | .application _ => [.applicant, .memberStates]
  | .commissionInitiative => [.memberStates]

/-! ## The Authority's opinion (Arts. 5 and 6) -/

/-- Arts. 5(1), 6 and 10: the facts fixing the Authority's period. -/
structure AssessmentFacts where
  /-- Art. 5(1): receipt of a valid application. -/
  validReceipt : Date
  /-- Art. 6(1): requests for additional information (several add up). -/
  requests : List Art6Request := []
  /-- Art. 10: days of extension decided by the Commission. -/
  art10Days : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 6(1): total automatic extension of the period of Art. 5(1). -/
def AssessmentFacts.art6Days (hol : List Date) (f : AssessmentFacts) : Nat :=
  (f.requests.map (art6Extension hol)).foldr (· + ·) 0

/-- Art. 5(1): day number of the last day for the Authority's opinion, nine months after
receipt of a valid application, extended under Arts. 6(1) and 10. -/
def opinionDeadline (hol : List Date) (f : AssessmentFacts) : Nat :=
  extendedEnd hol f.validReceipt 9 (f.art6Days hol + f.art10Days)

/-- Art. 5(1): without extension, nine months under Regulation 1182/71. -/
theorem opinionDeadline_plain (hol : List Date) (d : Date) :
    opinionDeadline hol { validReceipt := d } = periodEnd hol d (.months 9) := by
  unfold opinionDeadline
  exact extendedEnd_zero hol d 9

/-- Arts. 6(1) and 10: an Art. 10 extension never shortens the Authority's period. -/
theorem opinionDeadline_art10_mono (hol : List Date) (f : AssessmentFacts) {a b : Nat}
    (h : a ≤ b) :
    opinionDeadline hol { f with art10Days := a } ≤ opinionDeadline hol { f with art10Days := b } := by
  unfold opinionDeadline
  exact extendedEnd_mono hol _ 9 (by simp only [AssessmentFacts.art6Days]; omega)

/-- Art. 6(1): a further request for additional information never shortens the period. -/
theorem opinionDeadline_request_mono (hol : List Date) (f : AssessmentFacts) (r : Art6Request) :
    opinionDeadline hol f ≤ opinionDeadline hol { f with requests := r :: f.requests } := by
  unfold opinionDeadline
  apply extendedEnd_mono
  simp only [AssessmentFacts.art6Days, List.map_cons, List.foldr_cons]
  omega

/-- Art. 5(1): the Authority's period ends after receipt of the valid application. -/
theorem receipt_le_opinionDeadline (hol : List Date) (f : AssessmentFacts)
    (hv : f.validReceipt.Valid) : f.validReceipt.toDays ≤ opinionDeadline hol f :=
  start_le_extendedEnd hol hv _ _

/-- Art. 5(2): who receives the opinion: the Commission, the Member States and, where the
procedure followed an application, the applicant. -/
def opinionAddressees (s : Start) : List Addressee :=
  match s with
  | .application _ => [.commission, .memberStates, .applicant]
  | .commissionInitiative => [.commission, .memberStates]

/-! ## The Commission's draft (Arts. 7 and 8) -/

/-- Arts. 7(1), 8(1) and 10: the facts fixing the Commission's period. -/
structure ManagementFacts where
  /-- Art. 7(1), second subparagraph: receipt of a valid application. -/
  validReceipt : Date
  /-- Art. 7(1), first subparagraph: the day the Authority gave its opinion; `none` if no
  opinion was requested. -/
  opinion : Option Date
  /-- Art. 8(1): extension for additional information on risk management, in days. -/
  art8Days : Nat := 0
  /-- Art. 10: extension decided by the Commission, in days. -/
  art10Days : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 7(1): the nine months run from the opinion or, without opinion, from receipt of the
valid application. -/
def ManagementFacts.start (m : ManagementFacts) : Date := m.opinion.getD m.validReceipt

/-- Art. 7(1): day number of the last day for submitting the draft regulation to the Committee. -/
def draftDeadline (hol : List Date) (m : ManagementFacts) : Nat :=
  extendedEnd hol m.start 9 (m.art8Days + m.art10Days)

/-- Art. 7(1): the draft deadline never precedes the opinion. -/
theorem opinion_le_draftDeadline (hol : List Date) (m : ManagementFacts) (d : Date)
    (h : m.opinion = some d) (hd : d.Valid) : d.toDays ≤ draftDeadline hol m := by
  have := start_le_extendedEnd hol hd 9 (m.art8Days + m.art10Days)
  simp only [draftDeadline, ManagementFacts.start, h, Option.getD_some]
  exact this

/-- Arts. 5(1) and 7(1) in order: if the Authority gives its opinion on or before the last day
of its period, the Commission's deadline is no later than if the opinion had come on that last
day. -/
theorem draftDeadline_le_of_timely_opinion (hol : List Date) (m : ManagementFacts) (d e : Date)
    (h : m.opinion = some d) (hd : d.Valid) (he : e.Valid) (hde : d ≤ e) :
    draftDeadline hol m ≤ draftDeadline hol { m with opinion := some e } := by
  simp only [draftDeadline, ManagementFacts.start, h, Option.getD_some]
  exact extendedEnd_mono_start hol hd he hde 9 _

/-- Art. 8(1): an extension for risk-management information never shortens the period. -/
theorem draftDeadline_art8_mono (hol : List Date) (m : ManagementFacts) {a b : Nat} (h : a ≤ b) :
    draftDeadline hol { m with art8Days := a } ≤ draftDeadline hol { m with art8Days := b } := by
  show extendedEnd hol m.start 9 (a + m.art10Days) ≤ extendedEnd hol m.start 9 (b + m.art10Days)
  exact extendedEnd_mono hol _ 9 (by omega)

/-- Art. 7(2), (3): the reasons the regulation must state. -/
structure Reasons where
  /-- Art. 7(2): the considerations on which it is based. -/
  considerations : Bool
  /-- Art. 7(3): the reasons for departing from the Authority's opinion. -/
  departureReasons : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2), (3): the draft is properly reasoned. -/
def reasonsSufficient (followsOpinion : Bool) (r : Reasons) : Bool :=
  r.considerations && (followsOpinion || r.departureReasons)

/-! ## Committee procedures (Arts. 7(4) to (6), 9 and 14) -/

/-- Art. 14: the committee procedures referred to. -/
inductive Procedure where
  /-- Art. 14(2): Arts. 5 and 7 of Decision 1999/468/EC. -/
  | regulatory
  /-- Art. 14(3): Art. 5a(1) to (4) of Decision 1999/468/EC. -/
  | scrutiny
  /-- Art. 14(4): Art. 5a(1) to (4) and (5)(b), with shortened time-limits. -/
  | scrutinyShortened
  /-- Art. 14(5): Art. 5a(1), (2), (4) and (6), urgency. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 7(4) to (6): the procedure for an update; `urgent` means imperative grounds of urgency.
Urgency is not available for an addition. -/
def updateProcedure (u : Update) (urgent : Bool) : Procedure :=
  match u, urgent with
  | .add, _ => .scrutinyShortened
  | .remove, true => .urgency
  | .remove, false => .scrutiny
  | .changeConditions, true => .urgency
  | .changeConditions, false => .scrutinyShortened

/-- Art. 7(6): the urgency procedure is never used to add a substance. -/
theorem add_never_urgent (b : Bool) : updateProcedure .add b ≠ .urgency := by
  cases b <;> decide

/-- Art. 7(4) to (6): updates never use the plain regulatory procedure (that is for Art. 9). -/
theorem update_not_regulatory (u : Update) (b : Bool) : updateProcedure u b ≠ .regulatory := by
  cases u <;> cases b <;> decide

/-- Art. 7(4), (5): without urgency, only a removal uses the unshortened procedure of
Art. 14(3). -/
theorem scrutiny_iff_remove (u : Update) :
    updateProcedure u false = .scrutiny ↔ u = .remove := by
  cases u <;> decide

/-- Art. 14(1): the committee assisting the Commission. -/
def committeeName : String := "Standing Committee on the Food Chain and Animal Health"

/-- Art. 14(2), second subparagraph: the period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def regulatoryCouncilMonths : Nat := 3

/-- Art. 14(4), second subparagraph: the time-limits shortened under Art. 14(4). -/
inductive ScrutinyLimit where
  /-- Art. 5a(3)(c) of Decision 1999/468/EC. -/
  | art5a3c
  /-- Art. 5a(4)(b) of Decision 1999/468/EC. -/
  | art5a4b
  /-- Art. 5a(4)(e) of Decision 1999/468/EC. -/
  | art5a4e
  deriving DecidableEq, Repr

/-- Art. 14(4), second subparagraph: two months, two months and four months. -/
def scrutinyLimitMonths : ScrutinyLimit → Nat
  | .art5a3c => 2
  | .art5a4b => 2
  | .art5a4e => 4

/-- Art. 14(4): day number of the end of a shortened time-limit running from `start`. -/
def scrutinyLimitEnd (hol : List Date) (start : Date) (l : ScrutinyLimit) : Nat :=
  periodEnd hol start (.months (scrutinyLimitMonths l))

/-- Art. 14(2), read with Art. 13(1)(c) of Regulation 182/2011 (Assumptions): the Art. 9
measures follow the examination procedure, with "no opinion" barring adoption. -/
def art9Context : EuLaw.Institutions.Comitology.Context :=
  { subject := .other, noOpinionBars := true }

/-- Art. 14(2): under the examination procedure as applied to Art. 9 measures, a vote without
qualified majority either way does not allow the Commission to adopt. -/
theorem art9_noOpinion_blocks (b : EuLaw.Institutions.Ballot)
    (h : EuLaw.Institutions.Comitology.examinationOpinion art9Context.allParticipate b = .noOpinion) :
    (EuLaw.Institutions.Comitology.examinationOutcome art9Context b).rank = 0 :=
  EuLaw.Institutions.Comitology.noOpinion_blocks_of_basicAct art9Context b rfl h

/-! ## Implementing measures and competent authorities (Arts. 9 and 15) -/

/-- Art. 9(1): latest date for the implementing measures, 24 months from the adoption of the
sectoral food law. -/
def art9MeasuresDeadline (sectoralAdoption : Date) : Date := sectoralAdoption.addMonths 24

/-- Art. 9(2): latest date for the Authority's proposal on the data required, six months from
the entry into force of the sectoral food law. -/
def art9ProposalDeadline (sectoralInForce : Date) : Date := sectoralInForce.addMonths 6

/-- Art. 15: latest date for notifying the competent authority and its contact point, six months
after the entry into force of the sectoral food law. -/
def art15Deadline (sectoralInForce : Date) : Date := sectoralInForce.addMonths 6

/-! ## Transparency and confidentiality (Arts. 6(5), 11 and 12) -/

/-- Art. 11 and Art. 6(5): what the Authority makes public. -/
inductive PublicItem where
  | application
  | supportingInformation
  | supplementaryInformation
  | scientificOpinion
  | requestForOpinion
  | art6Extension
  deriving DecidableEq, Repr

/-- Art. 11: where the opinion is requested, the Authority makes public these items; otherwise
Art. 11 imposes nothing. -/
def mustPublish (opinionRequested : Bool) : List PublicItem :=
  if opinionRequested then
    [.application, .supportingInformation, .supplementaryInformation, .scientificOpinion,
      .requestForOpinion, .art6Extension]
  else []

/-- Art. 12: the items for which confidentiality may be requested. -/
inductive ConfItem where
  /-- An item of Art. 39(2) of Regulation 178/2002. -/
  | art39_2Item
  /-- Art. 12(3)(a): starting substances and preparations, manufacturing use, nature and
  composition of the materials or products. -/
  | startingSubstancesAndComposition
  /-- Art. 12(3)(b): variability and stability of production batches. -/
  | batchVariability
  | other
  deriving DecidableEq, Repr

/-- Art. 12(1) to (3): a confidentiality request. -/
structure ConfRequest where
  item : ConfItem
  /-- Art. 12(1): made upon submission of the application. -/
  atSubmission : Bool
  /-- Art. 12(1): accompanied by verifiable justification. -/
  verifiableJustification : Bool
  /-- Art. 12(3): disclosure demonstrated to potentially harm the applicant's interests to a
  significant degree. -/
  significantHarm : Bool
  /-- Art. 12(3)(a), (b): the information is relevant to the assessment of safety. -/
  relevantToSafety : Bool
  /-- Art. 12(2): outcome of the assessment under Arts. 39 to 39e of Regulation 178/2002 for an
  Art. 39(2) item. -/
  art39Granted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(2), (4): who assesses the request. -/
inductive Assessor where
  | authority
  | commission
  deriving DecidableEq, Repr

/-- Art. 12(2), (4): the Authority where its opinion is required, otherwise the Commission. -/
def assessor (opinionRequired : Bool) : Assessor :=
  if opinionRequired then .authority else .commission

/-- Art. 12(1) to (4): confidential treatment granted (the same test for either assessor, by
Art. 12(4) mutatis mutandis). -/
def confidential (r : ConfRequest) : Bool :=
  r.atSubmission && r.verifiableJustification &&
    match r.item with
    | .art39_2Item => r.art39Granted
    | .startingSubstancesAndComposition | .batchVariability =>
      r.significantHarm && !r.relevantToSafety
    | .other => false

/-- Art. 12(3)(a), (b): information relevant to the assessment of safety is never confidential
under those points. -/
theorem safety_info_not_confidential (r : ConfRequest) (h : r.relevantToSafety = true)
    (hi : r.item = .startingSubstancesAndComposition ∨ r.item = .batchVariability) :
    confidential r = false := by
  rcases hi with hi | hi <;> simp [confidential, hi, h]

/-- Art. 12(1): a request made after submission of the application is not granted. -/
theorem late_request_refused (r : ConfRequest) (h : r.atSubmission = false) :
    confidential r = false := by
  simp [confidential, h]

/-- Art. 12(3): non-vacuity, a batch-variability request meeting every condition is granted. -/
theorem batch_request_granted :
    confidential ⟨.batchVariability, true, true, true, false, false⟩ = true := rfl

/-! ## Emergencies (Art. 13) -/

/-- Art. 13: emergency measures follow Arts. 53 and 54 of Regulation 178/2002. -/
def emergencyArticles178 : List Nat := [53, 54]

/-! ## Entry into force and application (Art. 16) -/

/-- Art. 16: publication in OJ L 354 of 31 December 2008. -/
def published : Date := ⟨2008, 12, 31⟩

/-- Art. 16, first paragraph: entry into force on the 20th day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 16, first paragraph: 20 January 2009. -/
theorem inForce_eq : inForce = ⟨2009, 1, 20⟩ := by decide

/-- Art. 16, third paragraph: Art. 9 applies from 20 January 2009. -/
def art9Application : Date := ⟨2009, 1, 20⟩

/-- Art. 16: Art. 9 applies from the day of entry into force. -/
theorem art9_from_entry_into_force : art9Application = inForce := by decide

/-- Art. 16, second paragraph: for a sectoral food law, the Regulation applies from the date of
application of the Art. 9(1) measures (an input). -/
def appliesFor (measuresApplication d : Date) : Bool := decide (measuresApplication ≤ d)

/-- Art. 16, second paragraph: once applicable, it stays applicable. -/
theorem appliesFor_mono {m d e : Date} (h : appliesFor m d = true) (hde : d ≤ e) :
    appliesFor m e = true := by
  simp only [appliesFor, decide_eq_true_eq] at *
  exact Nat.le_trans h hde

/-! ## Wave completion: Arts. 2, 3, 6, 9, 10, 12 and 13 -/

/-- Art. 2(1): the Community list is updated by the Commission and published in the OJ. -/
def listUpdater : String := "Commission"
def listPublishedInOJ : Bool := true

/-- Art. 3(1): one applicant may represent several interested parties; applications go to the
    Commission. -/
def applicationAddressee : String := "Commission"
def applicantMayRepresent (represented : Nat) : Bool := decide (1 ≤ represented)

/-- Art. 3(4): factors the Commission takes into account, where applicable, when it ends the
    procedure without an update. -/
inductive DiscontinuationFactor where
  | authorityOpinion | memberStateViews | unionLaw | otherLegitimate
  deriving DecidableEq, Repr

/-- Art. 3(3)-(4): the procedure ends with an implementing regulation, unless the Commission
    judges the update not justified. -/
def endsWithRegulation (updateJustified : Bool) : Bool := updateJustified

/-- Art. 6(2): without the information in the additional period, the opinion is finalised on
    the information already provided. -/
def opinionBasis (infoReceivedInTime : Bool) : String :=
  if infoReceivedInTime then "information including the additional data" else "information already provided"

/-- Art. 6(3): information sent on the applicant's own initiative goes to the Authority and the
    Commission and does not extend the period. -/
def ownInitiativeRecipients : List String := ["Authority", "Commission"]

/-- Art. 6(4)-(5): additional information is made available to the Member States and the
    Commission and made public under Arts. 11 and 12. -/
def additionalInfoPublic (confidentialityGranted : Bool) : Bool := !confidentialityGranted

/-- Art. 9(1): topics of the implementing measures. -/
inductive Art9Topic where
  | applicationContent | validityChecks | opinionInformation
  deriving DecidableEq, Repr

def art9Topics : List Art9Topic := [.applicationContent, .validityChecks, .opinionInformation]

/-- Art. 10: extension requires exceptional circumstances and the nature of the matter. -/
def art10Justified (exceptional natureJustifies : Bool) : Bool := exceptional && natureJustifies

theorem art10_both_needed : art10Justified true false = false := rfl

/-- Art. 12(3): extra confidential items only on demonstration of significant harm and never for
    safety-relevant information. -/
def art12_3Confidential (significantHarmShown safetyRelevant : Bool) : Bool :=
  significantHarmShown && !safetyRelevant

/-- Art. 12(5): Art. 41 of Regulation 178/2002 (access to documents) is unaffected. -/
def art12Unaffected : String := "Regulation (EC) No 178/2002, Art. 41"

/-- Art. 13: emergencies concern a substance already on the Community list. -/
def art13Applies (onList emergency : Bool) : Bool := onList && emergency

end EuLaw.Food.CommonAuthorisation
