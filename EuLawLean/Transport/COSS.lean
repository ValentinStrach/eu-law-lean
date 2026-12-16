import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology
import EuLawLean.Transport.ShipPollution

/-!
# Regulation (EC) No 2099/2002: the Committee on Safe Seas (COSS)

Source: Regulation (EC) No 2099/2002 of the European Parliament and of the Council of
5 November 2002 establishing a Committee on Safe Seas and the Prevention of Pollution from Ships
(COSS) and amending the Regulations on maritime safety and the prevention of pollution from
ships, OJ L 324, 29.11.2002, p. 1, ELI <http://data.europa.eu/eli/reg/2002/2099/oj>, CELEX
32002R2099.

Version used: the consolidated text 02002R2099-20190726, retrieved from CELLAR, which includes
Commission Regulations (EC) No 415/2004 (M1) and No 93/2007 (M2), Regulation (EC) No 596/2009
(M3, Art. 3), Regulation (EU) No 530/2012 (M4, deletion of Art. 11), Commission Regulation (EU)
2016/103 (M5, the list of Art. 2(2) as it now reads) and Regulation (EU) 2019/1243 (M6,
Arts. 7 and 7a and a deletion after Art. 3(2)). CELLAR records no amending act after Regulation
2019/1243, so the consolidated text is complete. CELLAR links no judgment of the Court of
Justice to the act; none is cited. Pending proposals were not checked against their text; none
is modelled.

## Checked figures and rules

* Art. 1: the two purposes, (a) a single committee (COSS) replacing the committees of the
  maritime legislation, and (b) a faster update of that legislation in the light of the
  international instruments.
* Art. 2(1): international instruments are those adopted by an international conference, the
  IMO, the ILO or the parties to a memorandum of understanding, and referred to in the Community
  maritime legislation in force.
* Art. 2(2): the 25 acts of points (a) to (y), as replaced by Regulation 2016/103: 8
  regulations (one of them, point (x), a Commission act) and 17 directives; point (e),
  Directive 1999/32/EC, only for the implementation of its Art. 4(d)(2). The OJ references are
  those of the footnotes.
* Art. 3(1): the Commission is assisted by COSS. Art. 3(2): Arts. 5 and 7 of Decision
  1999/468/EC (regulatory procedure), with the Art. 5(6) period set at one month. The
  consolidated text marks a provision deleted by M6 after Art. 3(2).
* Art. 4: the applicable international instruments are those in force, with their most recent
  amendments, except the amendments excluded under Art. 5.
* Art. 5(1): cooperation of the Member States and the Commission towards a common position in
  the international fora. Art. 5(2): exclusion only if, on the Commission's evaluation, there
  is a manifest risk that the amendment, within the scope of the Art. 2(2) acts, lowers the
  standard of maritime safety, pollution prevention or shipboard living and working conditions,
  or is incompatible with that legislation; only in fields covered by the regulatory procedure
  and within the implementing powers. Art. 5(3): initiated by the Commission, possibly at a
  Member State's request; proposal to COSS without delay after adoption of the amendment;
  procedure completed at least one month before the end of the international tacit acceptance
  period or the envisaged entry into force. Art. 5(4): standstill for the Member States during
  the procedure.
* Art. 6: amendments integrated under Arts. 4 and 5 are published in the Official Journal, for
  information.
* Art. 7: COSS exercises the powers conferred by the Union maritime legislation in force;
  delegated acts may add to Art. 2(2) the Union acts conferring powers on COSS that entered
  into force after the adoption of the Regulation (5 November 2002).
* Art. 7a: delegation for five years from 26 July 2019, report nine months and opposition three
  months before the end of each period, tacit extension; revocation effective the day after
  publication or at a later date; objection period of two months from notification, extended by
  two months.
* Arts. 8 to 10: amendments to Regulations (EEC) No 613/91, (EC) No 2978/94 and (EC)
  No 3051/95; the Art. 5(6) period is set at two, three and two months respectively. Art. 11
  was deleted by Regulation 530/2012 (M4).
* Art. 12: entry into force on the 20th day following publication (29 November 2002), that is
  19 December 2002.

## Assumptions

1. Art. 3(2): Decision 1999/468/EC was repealed by Regulation (EU) No 182/2011, whose
   Art. 13(1)(c) (as recorded in `Institutions.Comitology`) maps the regulatory procedure onto
   the examination procedure with Art. 5(4) second subparagraph point (b) deemed to apply: no
   opinion bars adoption. COSS is therefore modelled with `Comitology.Context` with
   `noOpinionBars := true`. The one-month Council period of Art. 5(6) of Decision 1999/468/EC
   (and the periods of Arts. 8 to 10) are kept as figures only; the old referral to the Council
   is not equated with the appeal committee.
2. Art. 5(3) third subparagraph: "at least one month before" a date `L` is read as: the
   completion date plus one calendar month (`Date.addMonths`, which clamps to the last day of a
   shorter month) is not later than `L`. The backward period is not extended under Art. 3(4) of
   Regulation 1182/71, which would move it the wrong way.
3. Art. 5(3): where both the end of the tacit acceptance period and the envisaged entry into
   force are known, the earlier one is the reference ("or" read conservatively); where neither
   is known, the time limit has no anchor and is not checked.
4. Art. 5(3): the text does not say that an exclusion completed late is invalid; timeliness is
   modelled separately from the exclusion itself.
5. Art. 5(2): "manifest", "lower the standard" and "incompatible" are the Commission's
   evaluation, modelled as Boolean inputs.
6. Art. 7: "entered into force following the adoption of this Regulation" means a date of entry
   into force strictly after 5 November 2002.
7. Art. 2(1): "referred to in the provisions of the Community maritime legislation in force" is
   read as qualifying every instrument, not only those of the parties to a memorandum of
   understanding.
8. Art. 7a(6): the objection period is computed under Regulation 1182/71, including the
   extension of its Art. 3(4) when the last day is a Saturday, Sunday or holiday.
9. Arts. 8 and 10: the amended Regulations 613/91 and 3051/95 are repealed by the acts in points
   (l) and (n) of Art. 2(2), as their titles there say; nothing else about the in-force status
   of the listed acts is asserted.
-/

namespace EuLaw.Transport.COSS

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Art. 1: purposes -/

/-- Art. 1: the two purposes of the Regulation. -/
inductive Purpose where
  /-- Art. 1(a): centralising the tasks of the committees by a single committee, COSS. -/
  | singleCommittee
  /-- Art. 1(b): accelerating the update of the maritime legislation in the light of the
  international instruments. -/
  | fasterUpdate
  deriving DecidableEq, Repr

/-- Art. 1: the purposes, in the order of the text. -/
def purposes : List Purpose := [.singleCommittee, .fasterUpdate]

/-! ## Art. 2(1): international instruments -/

/-- Art. 2(1): the bodies whose texts can be international instruments. -/
inductive Source where
  /-- An international conference. -/
  | conference
  /-- The International Maritime Organisation. -/
  | imo
  /-- The International Labour Organisation. -/
  | ilo
  /-- The parties to a memorandum of understanding (for instance on port State control). -/
  | mouParties
  /-- Any other body. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): the kinds of text listed. -/
inductive InstrumentKind where
  | convention | protocol | resolution | code | compendium | circular | standard | provision
  deriving DecidableEq, Repr

/-- Art. 2(1): an international text. -/
structure Instrument where
  /-- Art. 2(1): the body that adopted it. -/
  source : Source
  /-- Art. 2(1): the kind of text. -/
  kind : InstrumentKind
  /-- Art. 2(1): it is referred to in the provisions of the maritime legislation in force. -/
  referredTo : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): a text is an international instrument if a listed body adopted it and the
maritime legislation in force refers to it. -/
def Instrument.isInternational (i : Instrument) : Bool :=
  i.source != .other && i.referredTo

/-! ## Art. 2(2): the Community maritime legislation -/

/-- Art. 2(2): the 25 acts of points (a) to (y), as replaced by Regulation 2016/103. -/
inductive MaritimeAct where
  | a | b | c | d | e | f | g | h | i | j | k | l | m
  | n | o | p | q | r | s | t | u | v | w | x | y
  deriving DecidableEq, Repr

/-- Art. 2(2): the form of an act. -/
inductive Form where
  | regulation
  | directive
  deriving DecidableEq, Repr

/-- Art. 2(2): the author of an act. -/
inductive Author where
  | council
  | parliamentAndCouncil
  | commission
  deriving DecidableEq, Repr

/-- Art. 2(2): what the text says about each listed act, with its OJ L reference (footnotes 1 to
25). -/
structure ActInfo where
  /-- Art. 2(2): regulation or directive. -/
  form : Form
  /-- Art. 2(2): the author. -/
  author : Author
  /-- Art. 2(2): the year of the act's number. -/
  year : Nat
  /-- Art. 2(2): the serial number. -/
  number : Nat
  /-- Art. 2(2), footnote: OJ L issue number. -/
  ojIssue : Nat
  /-- Art. 2(2), footnote: OJ date. -/
  ojDate : Date
  /-- Art. 2(2), footnote: first page. -/
  page : Nat
  /-- Art. 2(2): the act is listed only for one of its provisions. -/
  limitedTo : Option String := none
  deriving DecidableEq, Repr

/-- Art. 2(2) points (a) to (y) and footnotes 1 to 25. -/
def MaritimeAct.info : MaritimeAct → ActInfo
  | .a => { form := .regulation, author := .council, year := 1994, number := 2978,
            ojIssue := 319, ojDate := ⟨1994, 12, 12⟩, page := 1 }
  | .b => { form := .directive, author := .council, year := 1996, number := 98,
            ojIssue := 46, ojDate := ⟨1997, 2, 17⟩, page := 25 }
  | .c => { form := .directive, author := .council, year := 1997, number := 70,
            ojIssue := 34, ojDate := ⟨1998, 2, 9⟩, page := 1 }
  | .d => { form := .directive, author := .council, year := 1998, number := 41,
            ojIssue := 188, ojDate := ⟨1998, 7, 2⟩, page := 35 }
  | .e => { form := .directive, author := .council, year := 1999, number := 32,
            ojIssue := 121, ojDate := ⟨1999, 5, 11⟩, page := 13, limitedTo := some "Art. 4(d)(2)" }
  | .f => { form := .directive, author := .council, year := 1999, number := 35,
            ojIssue := 138, ojDate := ⟨1999, 6, 1⟩, page := 1 }
  | .g => { form := .directive, author := .parliamentAndCouncil, year := 2000, number := 59,
            ojIssue := 332, ojDate := ⟨2000, 12, 28⟩, page := 81 }
  | .h => { form := .directive, author := .parliamentAndCouncil, year := 2001, number := 96,
            ojIssue := 13, ojDate := ⟨2002, 1, 16⟩, page := 9 }
  | .i => { form := .directive, author := .parliamentAndCouncil, year := 2002, number := 59,
            ojIssue := 208, ojDate := ⟨2002, 8, 5⟩, page := 10 }
  | .j => { form := .regulation, author := .parliamentAndCouncil, year := 2003, number := 782,
            ojIssue := 115, ojDate := ⟨2003, 5, 9⟩, page := 1 }
  | .k => { form := .directive, author := .parliamentAndCouncil, year := 2003, number := 25,
            ojIssue := 123, ojDate := ⟨2003, 5, 17⟩, page := 22 }
  | .l => { form := .regulation, author := .parliamentAndCouncil, year := 2004, number := 789,
            ojIssue := 138, ojDate := ⟨2004, 4, 30⟩, page := 19 }
  | .m => { form := .directive, author := .parliamentAndCouncil, year := 2005, number := 35,
            ojIssue := 255, ojDate := ⟨2005, 9, 30⟩, page := 11 }
  | .n => { form := .regulation, author := .parliamentAndCouncil, year := 2006, number := 336,
            ojIssue := 64, ojDate := ⟨2006, 3, 4⟩, page := 1 }
  | .o => { form := .directive, author := .parliamentAndCouncil, year := 2008, number := 106,
            ojIssue := 323, ojDate := ⟨2008, 12, 3⟩, page := 33 }
  | .p => { form := .directive, author := .parliamentAndCouncil, year := 2009, number := 15,
            ojIssue := 131, ojDate := ⟨2009, 5, 28⟩, page := 47 }
  | .q => { form := .directive, author := .parliamentAndCouncil, year := 2009, number := 16,
            ojIssue := 131, ojDate := ⟨2009, 5, 28⟩, page := 57 }
  | .r => { form := .directive, author := .parliamentAndCouncil, year := 2009, number := 18,
            ojIssue := 131, ojDate := ⟨2009, 5, 28⟩, page := 114 }
  | .s => { form := .directive, author := .parliamentAndCouncil, year := 2009, number := 21,
            ojIssue := 131, ojDate := ⟨2009, 5, 28⟩, page := 132 }
  | .t => { form := .regulation, author := .parliamentAndCouncil, year := 2009, number := 391,
            ojIssue := 131, ojDate := ⟨2009, 5, 28⟩, page := 11 }
  | .u => { form := .regulation, author := .parliamentAndCouncil, year := 2009, number := 392,
            ojIssue := 131, ojDate := ⟨2009, 5, 28⟩, page := 24 }
  | .v => { form := .directive, author := .parliamentAndCouncil, year := 2009, number := 45,
            ojIssue := 163, ojDate := ⟨2009, 6, 25⟩, page := 1 }
  | .w => { form := .regulation, author := .parliamentAndCouncil, year := 2012, number := 530,
            ojIssue := 172, ojDate := ⟨2012, 6, 30⟩, page := 3 }
  | .x => { form := .regulation, author := .commission, year := 2014, number := 788,
            ojIssue := 214, ojDate := ⟨2014, 7, 19⟩, page := 12 }
  | .y => { form := .directive, author := .parliamentAndCouncil, year := 2014, number := 90,
            ojIssue := 257, ojDate := ⟨2014, 8, 28⟩, page := 146 }

/-- Art. 2(2): the list, in the order of points (a) to (y). -/
def MaritimeAct.all : List MaritimeAct :=
  [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l, .m,
   .n, .o, .p, .q, .r, .s, .t, .u, .v, .w, .x, .y]

/-- Art. 2(2): every act of the inductive is in the list. -/
theorem MaritimeAct.mem_all (act : MaritimeAct) : act ∈ MaritimeAct.all := by
  cases act <;> decide

/-- Art. 2(2): 25 acts, 8 regulations and 17 directives. -/
theorem maritimeAct_counts :
    MaritimeAct.all.length = 25 ∧
      (MaritimeAct.all.filter (fun act => act.info.form == .regulation)).length = 8 ∧
      (MaritimeAct.all.filter (fun act => act.info.form == .directive)).length = 17 := by
  decide

/-- Art. 2(2): point (x), Regulation 788/2014, is the only Commission act on the list. -/
theorem only_commission_act (act : MaritimeAct) :
    act.info.author = .commission ↔ act = .x := by
  cases act <;> decide

/-- Art. 2(2)(e): Directive 1999/32/EC is the only act listed for a single provision. -/
theorem only_limited_act (act : MaritimeAct) :
    act.info.limitedTo.isSome = true ↔ act = .e := by
  cases act <;> decide

/-- Art. 2(2): acts whose title in the list says they repeal an earlier act: point (i) repeals
Directive 93/75/EEC, point (l) Regulation (EEC) No 613/91, point (n) Regulation (EC)
No 3051/95 and point (y) Directive 96/98/EC. -/
def MaritimeAct.repealsInTitle : MaritimeAct → List String
  | .i => ["Directive 93/75/EEC"]
  | .l => ["Regulation (EEC) No 613/91"]
  | .n => ["Regulation (EC) No 3051/95"]
  | .y => ["Directive 96/98/EC"]
  | _ => []

/-- Art. 2(2)(b) and (y): Directive 96/98/EC is still on the list although point (y),
Directive 2014/90/EU, repeals it. -/
theorem marineEquipment_listed_twice :
    MaritimeAct.b ∈ MaritimeAct.all ∧ MaritimeAct.y.repealsInTitle = ["Directive 96/98/EC"] ∧
      MaritimeAct.b.info.number = 98 ∧ MaritimeAct.b.info.year = 1996 := by
  decide

/-- Art. 2(2)(m): the listed Directive 2005/35/EC is the one modelled in
`Transport.ShipPollution` (same OJ date of publication). -/
theorem shipPollution_listed :
    MaritimeAct.m.info.ojDate = ShipPollution.publication ∧ MaritimeAct.m.info.number = 35 ∧
      MaritimeAct.m.info.year = 2005 := by
  decide

/-! ## Art. 3: the committee -/

/-- Art. 3(1): COSS, the Committee on Safe Seas and the Prevention of Pollution from Ships. -/
def committeeName : String := "Committee on Safe Seas and the Prevention of Pollution from Ships"

/-- Art. 3(2), read with Art. 13(1)(c) of Regulation 182/2011 (Assumption 1): the examination
procedure, with no opinion barring adoption. -/
def committeeContext : Comitology.Context := { noOpinionBars := true }

/-- Art. 3(2) second subparagraph: the period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def art5_6PeriodMonths : Nat := 1

/-- Art. 3(2) with Assumption 1: when COSS delivers no opinion and nobody refers the draft to the
appeal committee, the Commission cannot adopt the measure. -/
theorem noOpinion_blocks (b : Ballot)
    (h : Comitology.examinationOpinion committeeContext.allParticipate b = .noOpinion) :
    (Comitology.finalOutcome committeeContext b none).rank = 0 :=
  Comitology.noOpinion_blocks_of_basicAct committeeContext b rfl h

/-- Art. 3(2): a negative opinion of COSS blocks the measure. -/
theorem negative_blocks (b : Ballot)
    (h : Comitology.examinationOpinion committeeContext.allParticipate b = .negative) :
    Comitology.finalOutcome committeeContext b none = .cannotAdopt :=
  Comitology.negative_no_adoption committeeContext b h

/-! ## Art. 4: dynamic reference to international instruments -/

/-- Art. 4: the status of an amendment to an international instrument. -/
structure AmendmentStatus where
  /-- Art. 4: the amendment has entered into force internationally. -/
  inForce : Bool
  /-- Art. 4 and Art. 5: the amendment was excluded by the conformity checking procedure. -/
  excluded : Bool
  deriving DecidableEq, Repr

/-- Art. 4: an amendment applies for the purposes of the maritime legislation if it is in force
and was not excluded under Art. 5. -/
def AmendmentStatus.applies (s : AmendmentStatus) : Bool := s.inForce && !s.excluded

/-- Art. 4: an excluded amendment never applies. -/
theorem excluded_not_applies (s : AmendmentStatus) (h : s.excluded = true) :
    s.applies = false := by
  simp [AmendmentStatus.applies, h]

/-- Art. 4: an amendment not yet in force does not apply. -/
theorem notInForce_not_applies (s : AmendmentStatus) (h : s.inForce = false) :
    s.applies = false := by
  simp [AmendmentStatus.applies, h]

/-- Art. 4: the reference is dynamic: an amendment in force and not excluded applies without
any further Union act. -/
theorem applies_iff (s : AmendmentStatus) :
    s.applies = true ↔ s.inForce = true ∧ s.excluded = false := by
  cases s with
  | mk i e => cases i <;> cases e <;> decide

/-! ## Art. 5: conformity checking procedure -/

/-- Art. 5(2) first subparagraph: the Commission's evaluation of an international amendment. -/
structure Evaluation where
  /-- Art. 5(2): the amendment is within the scope of the acts of Art. 2(2). -/
  withinScope : Bool
  /-- Art. 5(2): the risk identified is manifest. -/
  manifest : Bool
  /-- Art. 5(2): risk of lowering the standard of maritime safety. -/
  lowersSafety : Bool
  /-- Art. 5(2): risk of lowering the standard of prevention of pollution from ships. -/
  lowersPollutionPrevention : Bool
  /-- Art. 5(2): risk of lowering the protection of shipboard living and working conditions. -/
  lowersLivingWorking : Bool
  /-- Art. 5(2): risk of incompatibility with the maritime legislation. -/
  incompatible : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2) first subparagraph: a manifest risk within the scope of the Art. 2(2) acts. -/
def Evaluation.manifestRisk (e : Evaluation) : Bool :=
  e.withinScope && e.manifest &&
    (e.lowersSafety || e.lowersPollutionPrevention || e.lowersLivingWorking || e.incompatible)

/-- Art. 5(2) second subparagraph: limits on what the procedure may change. -/
structure Field where
  /-- Art. 5(2): the field is expressly covered by the regulatory procedure. -/
  regulatoryProcedure : Bool
  /-- Art. 5(2): the measure stays within the implementing powers conferred on the Commission. -/
  withinImplementingPowers : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the conformity checking procedure may exclude the amendment. -/
def mayExclude (e : Evaluation) (f : Field) : Bool :=
  e.manifestRisk && f.regulatoryProcedure && f.withinImplementingPowers

/-- Art. 5(2): without a manifest risk there is no exclusion ("only if"). -/
theorem no_exclusion_without_risk (e : Evaluation) (f : Field) (h : e.manifestRisk = false) :
    mayExclude e f = false := by
  simp [mayExclude, h]

/-- Art. 5(2): a mere (non-manifest) risk never suffices. -/
theorem manifest_needed (e : Evaluation) (h : e.manifest = false) : e.manifestRisk = false := by
  simp [Evaluation.manifestRisk, h]

/-- Art. 5(2): an amendment outside the scope of the Art. 2(2) acts cannot be excluded. -/
theorem scope_needed (e : Evaluation) (f : Field) (h : e.withinScope = false) :
    mayExclude e f = false := by
  simp [mayExclude, Evaluation.manifestRisk, h]

/-- Art. 5(2) second subparagraph: outside the fields of the regulatory procedure there is no
exclusion. -/
theorem field_needed (e : Evaluation) (f : Field) (h : f.regulatoryProcedure = false) :
    mayExclude e f = false := by
  simp [mayExclude, h]

/-- Art. 5(2) and Art. 3(2): the exclusion measure is adoptable if the procedure is open and
the committee procedure (COSS, then possibly the appeal committee) allows adoption. -/
def exclusionAdoptable (e : Evaluation) (f : Field) (coss : Ballot) (appeal : Option Ballot) :
    Bool :=
  mayExclude e f && decide (1 ≤ (Comitology.finalOutcome committeeContext coss appeal).rank)

/-- Art. 5(2) and Art. 3(2): with no manifest risk no vote can bring about an exclusion. -/
theorem exclusionAdoptable_needs_risk (e : Evaluation) (f : Field) (coss : Ballot)
    (appeal : Option Ballot) (h : e.manifestRisk = false) :
    exclusionAdoptable e f coss appeal = false := by
  simp [exclusionAdoptable, mayExclude, h]

/-- Art. 5(3) first subparagraph: who asks for the procedure. -/
inductive Initiative where
  /-- The Commission acts of its own motion. -/
  | commission
  /-- The Commission acts at the request of a Member State. -/
  | memberStateRequest
  deriving DecidableEq, Repr

/-- Art. 5(3) first subparagraph: the institution that initiates the procedure is always the
Commission, even at a Member State's request. -/
def initiator (_i : Initiative) : String := "Commission"

/-- Art. 5(3) third subparagraph (Assumption 3): the reference date, the earlier of the end of
the international tacit acceptance period and the envisaged entry into force. -/
def referenceDate : Option Date → Option Date → Option Date
  | some t, some e => some (if t ≤ e then t else e)
  | some t, none => some t
  | none, some e => some e
  | none, none => none

/-- Art. 5(3) third subparagraph (Assumption 2): completion on `c` is at least one month before
`limit`. -/
def completedInTime (c limit : Date) : Bool := decide (c.addMonths 1 ≤ limit)

/-- Art. 5(3) (Assumptions 2 and 3): the procedure is completed in time for an amendment with
the given tacit acceptance and envisaged entry-into-force dates. -/
def completedInTimeFor (c : Date) (tacit envisaged : Option Date) : Bool :=
  match referenceDate tacit envisaged with
  | some l => completedInTime c l
  | none => true

/-- Helper for Art. 5(3): the reference date is never later than either known date. -/
theorem referenceDate_le (t e l : Date) (h : referenceDate (some t) (some e) = some l) :
    l ≤ t ∧ l ≤ e := by
  simp only [referenceDate, Option.some.injEq] at h
  subst h
  by_cases hte : t ≤ e
  · rw [ite_eq_left hte]
    exact ⟨show t.toDays ≤ t.toDays from Nat.le_refl _, hte⟩
  · rw [ite_eq_right hte]
    have : e.toDays < t.toDays := Nat.lt_of_not_le hte
    exact ⟨show e.toDays ≤ t.toDays from Nat.le_of_lt this,
      show e.toDays ≤ e.toDays from Nat.le_refl _⟩

/-- Art. 5(3): a procedure completed in time ends no later than the reference date. -/
theorem completedInTime_le {c limit : Date} (hc : c.Valid) (h : completedInTime c limit = true) :
    c ≤ limit := by
  have h1 : (c.addMonths 1).toDays ≤ limit.toDays := of_decide_eq_true h
  have h2 := Date.toDays_le_addMonths hc 1
  show c.toDays ≤ limit.toDays
  omega

/-- Art. 5(3): a later reference date leaves a timely completion timely. -/
theorem completedInTime_mono_limit {c l l' : Date} (hl : l ≤ l')
    (h : completedInTime c l = true) : completedInTime c l' = true := by
  have h1 : (c.addMonths 1).toDays ≤ l.toDays := of_decide_eq_true h
  have h2 : l.toDays ≤ l'.toDays := hl
  exact decide_eq_true (show (c.addMonths 1).toDays ≤ l'.toDays by omega)

/-- Art. 5(3): completing earlier keeps the procedure in time. -/
theorem completedInTime_earlier {c c' l : Date} (hc : c.Valid) (hc' : c'.Valid) (hle : c' ≤ c)
    (h : completedInTime c l = true) : completedInTime c' l = true := by
  have h1 : (c.addMonths 1).toDays ≤ l.toDays := of_decide_eq_true h
  have h2 : (c'.addMonths 1).toDays ≤ (c.addMonths 1).toDays := Date.addMonths_mono hc' hc hle 1
  exact decide_eq_true (show (c'.addMonths 1).toDays ≤ l.toDays by omega)

/-- Art. 5(3): being in time for the earlier of the two dates means being in time for both. -/
theorem completedInTimeFor_both {c t e : Date} (h : completedInTimeFor c (some t) (some e) = true) :
    completedInTime c t = true ∧ completedInTime c e = true := by
  unfold completedInTimeFor at h
  cases hr : referenceDate (some t) (some e) with
  | none => simp [referenceDate] at hr
  | some l =>
    rw [hr] at h
    have hle := referenceDate_le t e l hr
    exact ⟨completedInTime_mono_limit hle.1 h, completedInTime_mono_limit hle.2 h⟩

/-- Art. 5(2): non-vacuity: an amendment manifestly lowering the safety standard, in a field of
the regulatory procedure, may be excluded. -/
theorem mayExclude_witness :
    mayExclude { withinScope := true, manifest := true, lowersSafety := true,
                 lowersPollutionPrevention := false, lowersLivingWorking := false,
                 incompatible := false }
      { regulatoryProcedure := true, withinImplementingPowers := true } = true := by decide

/-- Art. 5(3) (Assumption 2), counterexample to "one month means at least 28 days less one":
completion on 31 January 2027 is in time for 28 February 2027, only 28 days later, because one
month after 31 January is 28 February. -/
theorem monthEnd_counterexample :
    completedInTime ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = true ∧
      (Date.mk 2027 2 28).toDays - (Date.mk 2027 1 31).toDays = 28 := by decide

/-- Art. 5(3) (Assumption 3): which date governs matters: completion on 1 December 2027 is in
time for an entry into force on 1 January 2028 but not for a tacit acceptance period ending on
1 July 2027. -/
theorem reference_matters :
    completedInTimeFor ⟨2027, 12, 1⟩ none (some ⟨2028, 1, 1⟩) = true ∧
      completedInTimeFor ⟨2027, 12, 1⟩ (some ⟨2027, 7, 1⟩) (some ⟨2028, 1, 1⟩) = false := by
  decide

/-- Art. 5(4): during the procedure, where a risk under Art. 5(2) was identified, a Member State
may not integrate or apply the amendment. -/
def memberStateMayIntegrate (riskIdentified procedurePending : Bool) : Bool :=
  !(riskIdentified && procedurePending)

/-- Art. 5(4): the standstill lasts only as long as the procedure. -/
theorem standstill_ends (risk : Bool) : memberStateMayIntegrate risk false = true := by
  simp [memberStateMayIntegrate]

/-- Art. 5(4): during the procedure, with a risk, integration is barred. -/
theorem standstill_applies : memberStateMayIntegrate true true = false := rfl

/-- Art. 5(1): the Member States and the Commission cooperate towards a common position in the
international fora (a duty of means, recorded as a flag). -/
def cooperationDue (amendmentUnderDiscussion : Bool) : Bool := amendmentUnderDiscussion

/-! ## Art. 6: publication for information -/

/-- Art. 6: a relevant amendment integrated under Arts. 4 and 5 is published in the Official
Journal, for information purposes. -/
def publishForInformation (relevant : Bool) (s : AmendmentStatus) : Bool :=
  relevant && s.applies

/-- Art. 6 with Art. 4: every relevant amendment that applies is published. (Publication is for
information only: it is not an input of `AmendmentStatus.applies`.) -/
theorem integrated_is_published (s : AmendmentStatus) (h : s.applies = true) :
    publishForInformation true s = true := by
  simp [publishForInformation, h]

/-! ## Art. 7: powers of COSS and delegated acts -/

/-- Art. 7 second subparagraph: the adoption of the Regulation, 5 November 2002. -/
def adoption : Date := ⟨2002, 11, 5⟩

/-- Art. 7 second subparagraph (Assumption 6): a Union act conferring powers on COSS and in
force after the adoption of the Regulation may be added to Art. 2(2) by delegated act. -/
def mayAddByDelegatedAct (confersPowersOnCOSS : Bool) (actInForce : Date) : Bool :=
  confersPowersOnCOSS && decide (adoption < actInForce)

/-- Art. 7: an act that confers no power on COSS is never added. -/
theorem noPowers_not_added (d : Date) : mayAddByDelegatedAct false d = false := rfl

/-! ## Art. 7a: exercise of the delegation -/

/-- Art. 7a(2): the delegation runs from 26 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 26⟩

/-- Art. 7a(2): the end of the `n`-th five-year period (the first is `n = 0`). -/
def periodEndDate (n : Nat) : Date := delegationStart.addMonths (60 * n + 60)

/-- Art. 7a(2): the Commission report, nine months before the end of the period. -/
def delegationReportDue (n : Nat) : Date := delegationStart.addMonths (60 * n + 51)

/-- Art. 7a(2): the last day to oppose the tacit extension, three months before the end. -/
def oppositionDeadline (n : Nat) : Date := delegationStart.addMonths (60 * n + 57)

/-- Art. 7a(2): first period ends 26 July 2024; report by 26 October 2023; opposition by
26 April 2024. -/
theorem firstPeriod :
    periodEndDate 0 = ⟨2024, 7, 26⟩ ∧ delegationReportDue 0 = ⟨2023, 10, 26⟩ ∧
      oppositionDeadline 0 = ⟨2024, 4, 26⟩ := by decide

/-- Art. 7a(2): after the first tacit extension, the second period ends 26 July 2029. -/
theorem secondPeriod : periodEndDate 1 = ⟨2029, 7, 26⟩ := by decide

/-- Art. 7a(2): in the first three periods the report precedes the opposition deadline, which
precedes the end of the period. -/
theorem deadlines_in_order :
    delegationReportDue 0 < oppositionDeadline 0 ∧ oppositionDeadline 0 < periodEndDate 0 ∧
      delegationReportDue 1 < oppositionDeadline 1 ∧ oppositionDeadline 1 < periodEndDate 1 ∧
      delegationReportDue 2 < oppositionDeadline 2 ∧ oppositionDeadline 2 < periodEndDate 2 := by
  decide

/-- Art. 7a(3): a revocation takes effect the day following publication or at the later date
specified in the decision. -/
def revocationEffective : Date × Option Date → Date
  | (pub, none) => pub.addDays 1
  | (pub, some later) => if pub.addDays 1 ≤ later then later else pub.addDays 1

/-- Art. 7a(3): a revocation never takes effect on the day of publication or earlier. -/
theorem revocation_after_publication (pub : Date) (later : Option Date) :
    pub < revocationEffective (pub, later) := by
  have h1 : (pub.addDays 1).toDays = pub.toDays + 1 := (Date.ofDays_spec _).2
  cases later with
  | none => show pub.toDays < (pub.addDays 1).toDays; omega
  | some l =>
    simp only [revocationEffective]
    by_cases hl : pub.addDays 1 ≤ l
    · rw [ite_eq_left hl]
      have : (pub.addDays 1).toDays ≤ l.toDays := hl
      show pub.toDays < l.toDays; omega
    · rw [ite_eq_right hl]
      show pub.toDays < (pub.addDays 1).toDays; omega

/-- Art. 7a(2) and (3): the history of the delegation. -/
structure Delegation where
  /-- Art. 7a(2): the period at whose end the extension was opposed, if any. -/
  opposedAtEndOf : Option Nat
  /-- Art. 7a(3): publication of a decision to revoke, with the later date it specifies. -/
  revocation : Option (Date × Option Date)
  deriving DecidableEq, Repr

/-- Art. 7a(2) and (3): whether the Commission holds the power on day `d`. -/
def delegationActive (h : Delegation) (d : Date) : Bool :=
  decide (delegationStart ≤ d) &&
    (match h.opposedAtEndOf with
      | none => true
      | some k => decide (d < periodEndDate k)) &&
    (match h.revocation with
      | none => true
      | some r => decide (d < revocationEffective r))

/-- Art. 7a(6): day number of the end of the objection period, two months from notification,
four if extended, computed under Regulation 1182/71. -/
def objectionPeriodEnd (hol : List Date) (notified : Date) (extended : Bool) : Nat :=
  periodEnd hol notified (.months (if extended then 4 else 2))

/-- Art. 7a(6): the delegated act enters into force if no objection is expressed, and either the
period expired or both institutions said they will not object. -/
def delegatedActInForce (objection periodExpired bothWaived : Bool) : Bool :=
  !objection && (periodExpired || bothWaived)

/-- Art. 7a(6): an objection by either institution stops the delegated act. -/
theorem objection_blocks (e w : Bool) : delegatedActInForce true e w = false := rfl

/-! ## Arts. 8 to 11: amendments to other Regulations -/

/-- Arts. 8 to 10: the Regulations amended by this Regulation. -/
inductive AmendedRegulation where
  /-- Art. 8: Regulation (EEC) No 613/91. -/
  | reg613_91
  /-- Art. 9: Regulation (EC) No 2978/94. -/
  | reg2978_94
  /-- Art. 10: Regulation (EC) No 3051/95. -/
  | reg3051_95
  deriving DecidableEq, Repr

/-- Arts. 8(2), 9(3) and 10(2): the period of Art. 5(6) of Decision 1999/468/EC set in the
amended Regulation, in months. -/
def AmendedRegulation.periodMonths : AmendedRegulation → Nat
  | .reg613_91 => 2
  | .reg2978_94 => 3
  | .reg3051_95 => 2

/-- Arts. 8 to 10 with Art. 2(2): the listed act whose title says it repeals the amended
Regulation (Assumption 9). -/
def AmendedRegulation.repealedBy : AmendedRegulation → Option MaritimeAct
  | .reg613_91 => some .l
  | .reg2978_94 => none
  | .reg3051_95 => some .n

/-- Arts. 8 and 10 with Art. 2(2)(l) and (n): the amendments to Regulations 613/91 and 3051/95
are spent, those Regulations being repealed by listed acts; Regulation 2978/94 is itself listed
in point (a). -/
theorem amendments_spent :
    AmendedRegulation.reg613_91.repealedBy = some .l ∧
      MaritimeAct.l.repealsInTitle = ["Regulation (EEC) No 613/91"] ∧
      AmendedRegulation.reg3051_95.repealedBy = some .n ∧
      MaritimeAct.n.repealsInTitle = ["Regulation (EC) No 3051/95"] ∧
      MaritimeAct.a.info.number = 2978 ∧ MaritimeAct.a.info.year = 1994 := by
  decide

/-- Art. 3(2), Arts. 8 to 10: the Art. 5(6) periods range from one to three months. -/
theorem periods_bounded (r : AmendedRegulation) :
    art5_6PeriodMonths ≤ r.periodMonths ∧ r.periodMonths ≤ 3 := by
  cases r <;> decide

/-! ## Art. 12: entry into force -/

/-- Art. 12: publication in OJ L 324 of 29 November 2002. -/
def published : Date := ⟨2002, 11, 29⟩

/-- Art. 12: entry into force on the 20th day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 12: the Regulation entered into force on 19 December 2002. -/
theorem inForce_eq : inForce = ⟨2002, 12, 19⟩ := by decide

/-- Art. 7 and Art. 12: the Regulation was adopted before it entered into force. -/
theorem adoption_before_inForce : adoption < inForce := by decide

/-! ## Wave completion: Arts. 1, 5 to 10 -/

/-- Art. 1: the three fields whose legislation the Regulation aims to implement better. -/
inductive ImprovedField where
  | maritimeSafety | pollutionPrevention | shipboardConditions
  deriving DecidableEq, Repr

def improvedFields : List ImprovedField := [.maritimeSafety, .pollutionPrevention, .shipboardConditions]

theorem improvedFields_length : improvedFields.length = 3 := rfl

/-- Art. 5(1): means of cooperation to define a common position in international fora. -/
inductive CoordinationMeans where
  | coordinationMeeting | otherAppropriate
  deriving DecidableEq, Repr

/-- Art. 5(2), second sentence: the procedure only amends acts within implementing powers
    in fields covered by the regulatory procedure. -/
def conformityProcedureUsable (regulatoryProcedureField withinImplementingPowers : Bool) : Bool :=
  regulatoryProcedureField && withinImplementingPowers

theorem not_outside_implementing : conformityProcedureUsable true false = false := rfl

/-- Art. 5(3): the Commission submits its proposal to COSS without delay after adoption of
    the international amendment; a Member State may request initiation. -/
def proposalTrigger (amendmentAdopted : Bool) : Bool := amendmentAdopted

/-- Art. 6: integrated amendments are published "for information purposes" only. -/
def publicationIsConstitutive : Bool := false

/-- Art. 7, first subparagraph: COSS exercises the powers conferred by Union maritime
    legislation in force; a power from a repealed act lapses. -/
def cossExercises (conferredByActInForce : Bool) : Bool := conferredByActInForce

/-- Arts. 8 and 9: the up-to-date versions of the Conventions apply (dynamic reference). -/
def conventionsUpToDate : Bool := true

/-- Arts. 8(2) and 9(2): Conventions named in the amended definitions. -/
def art8Conventions : List String := ["SOLAS 1974", "Load Lines 1966 (LL66)", "MARPOL 73/78"]

/-- Arts. 8 and 9, and Art. 10 (Regulation 3051/95): in each amended Regulation, the committee adopts its own rules of procedure,
    and Arts. 5 and 7 of Decision 1999/468 apply having regard to its Art. 8. -/
def amendedCommitteeDecisionArticles : List Nat := [5, 7]

end EuLaw.Transport.COSS
