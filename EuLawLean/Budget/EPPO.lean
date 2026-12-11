import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EU) 2017/1939: the European Public Prosecutor's Office (EPPO)

## Sources

* Council Regulation (EU) 2017/1939 of 12 October 2017 implementing enhanced cooperation on
  the establishment of the European Public Prosecutor's Office ('the EPPO'), OJ L 283,
  31.10.2017, p. 1, CELEX 32017R1939, ELI <http://data.europa.eu/eli/reg/2017/1939/oj>.
* Consolidated version 02017R1939-20210110, retrieved from CELLAR on 11 December 2026,
  <http://publications.europa.eu/resource/celex/02017R1939-20210110>. Its only amending act
  is Commission Delegated Regulation (EU) 2020/2153 (Annex, categories of operational personal
  data). A CELLAR query of the acts amending 32017R1939 on 11 December 2026 returned only
  that act.
* Start of the investigative and prosecutorial tasks: Art. 1 of Commission Implementing
  Decision (EU) 2021/856 (OJ L 188, 28.5.2021, p. 100): 1 June 2021.
* Participation by Commission Decision under Art. 331(1) TFEU, all read on CELLAR on
  11 December 2026: Decision (EU) 2018/1094 (the Netherlands, OJ L 196, 2.8.2018, p. 1),
  Decision (EU) 2018/1103 (Malta, OJ L 201, 8.8.2018, p. 2), Decision (EU) 2024/807 (Poland,
  OJ L, 2024/807, 29.2.2024), Decision (EU) 2024/1952 (Sweden, OJ L, 2024/1952, 18.7.2024) and
  Decision (EU) 2026/1701 (Hungary, OJ L, 2026/1701, 13.7.2026). Recitals (5) to (9) of
  Decision 2026/1701 list the earlier decisions, and its recital (23) states that after it
  only the Member States not taking part in Title V measures by virtue of primary law
  (Denmark and Ireland) stay outside; a CELLAR title query of 2024 to 2026 decisions on
  11 December 2026 found no later one. The twenty original participants are those named in
  recital (1) of Decision 2026/1701.
* The offences are those of Directive (EU) 2017/1371 (the PIF Directive), Arts. 3 and 4, as
  implemented by national law (Art. 22(1)); that Directive is not modelled in this repository,
  so its offence types are declared here.
* Time limits use Regulation (EEC, Euratom) No 1182/71 (`EuLaw.Time.Reg1182_71`).
* Case law: C-281/22 G.K. and Others (Grand Chamber, 21 December 2023), operative part read
  on CELLAR on 11 December 2026: under Arts. 31 and 32 the court of the assisting European
  Delegated Prosecutor reviews only the enforcement of an assigned measure; its justification
  and adoption are reviewed beforehand in the Member State of the handling European Delegated
  Prosecutor where the measure seriously interferes with Charter rights.

## Modelled

* Art. 2(1) with the Commission decisions: participating Member States and the date from
  which the Regulation applies in each, the offences covered (committed after the relevant
  date) and the staggered application of Arts. 24 to 27 and 31 in Poland, Sweden and
  Hungary (twentieth day of the appointment of their European Prosecutor).
* Arts. 9, 10, 13, 14, 16, 17 and 21: the College (European Chief Prosecutor and one European
  Prosecutor per Member State, simple majority with casting vote), Permanent Chambers (a Chair
  and two permanent Members, the supervising European Prosecutor votes except on the
  matters of Art. 10(9)), delegation under Art. 10(7) (only below EUR 100 000 and never for
  lack of evidence), at least two European Delegated Prosecutors per Member State, terms of
  office (7 years non-renewable, 6 years non-renewable plus at most 3, 5 years renewable),
  two-thirds majority for the internal rules of procedure (Art. 21(2) and (3)).
* Art. 22: material competence (PIF offences; VAT fraud only if connected with two or more
  Member States and a total damage of at least EUR 10 million; criminal organisations whose
  focus is a PIF offence; inextricably linked offences; never national direct taxes).
* Art. 23: territorial and personal competence.
* Art. 24: duty to report (with Art. 24(3) and (5)) and minimum content of the report.
* Art. 25: exercise of competence: damage below EUR 10 000 only in the cases of Art. 25(2);
  Art. 25(3) cases where the EPPO refrains (sanction comparison with a linked offence, damage
  to the Union not exceeding that of another victim, the latter not for Art. 3(2)(a), (b)
  and (d) of the PIF Directive); Art. 25(4) override by consent.
* Art. 27: right of evocation within five days, prolongation by at most five days, standstill,
  late evocation after new facts (Art. 27(7)), guidelines below EUR 100 000 (Art. 27(8)).
* Art. 30(1): investigation measures at least for offences punishable by four years or more.
* Arts. 31 and 32 with C-281/22: who obtains judicial authorisation, scope of review in the
  assisting Member State, referral to the Permanent Chamber after seven working days.
* Art. 34: referral to national authorities, the three-day review by the European Chief
  Prosecutor and the 30-day limit after which the EPPO remains competent.
* Art. 36(1) and (2): decision on an indictment within 21 days, deemed acceptance.
* Art. 39: dismissal grounds (including expiry of the national limitation period),
  reopening on new facts.
* Art. 40: simplified prosecution procedures.
* Art. 120: entry into force on 20 November 2017, offences committed after that date, start
  of operations not earlier than three years after entry into force.

Not modelled: Arts. 1, 3 to 8 (only cited), Arts. 11, 12, 15, 18 to 20 (office holders, staff,
interim arrangements), Art. 21 beyond the two-thirds majority, Art. 26 (initiation and allocation), Arts. 28, 29, 33,
35, 37, 38 (conduct of investigations, immunities, arrest, evidence, confiscation), Arts. 41
to 48 (procedural safeguards and judicial review), Arts. 49 to 89 (data protection), Arts. 90
to 98 (financial and staff provisions), Arts. 99 to 106 (relations with partners),
Arts. 107 to 119 (general provisions).

## Assumptions

* Amounts are in euro cents. "Damage of at least EUR 10 million" (Art. 22(1)) is a total
  damage of 1 000 000 000 cents or more; "less than EUR 10 000" (Art. 25(2)) and "less than
  EUR 100 000" (Arts. 10(7), 27(8), 34(3)) are strict.
* Art. 25(3)(b): "does not exceed the damage caused to another victim" applies only when
  there is another victim (`otherVictimDamage = some v`); damage to the Union equal to `v`
  triggers it.
* Art. 27(1): the five days and the prolongation are one period of `5 + k` days (k at most 5)
  counted from the day of receipt under Art. 3 of Regulation 1182/71 (the day of receipt not
  counted, an end on a Saturday, Sunday or holiday moved to the next working day).
* Arts. 34(4) and 34(5), 36(1) and 10(7): the 3-, 21- and 30-day limits are also periods of
  days under Regulation 1182/71. Art. 31(7): the seven working days start on the working day
  after the start of the bilateral consultation.
* The twentieth day of the appointment of a European Prosecutor (Art. 2 of Decisions 2024/807,
  2024/1952, 2026/1701) is the appointment date plus 20 days. No appointment of a European
  Prosecutor from Hungary was found on CELLAR by 11 December 2026, so Arts. 24 to 27 and 31 do
  not yet apply in Hungary with the default input `none`.
* For the Netherlands, Malta and Sweden, offences are covered when committed after the date
  from which the Regulation applies there (recital 12 of Decisions 2018/1094 and 2024/1952);
  for Poland and Hungary after 1 June 2021 (Art. 2(1) of Decisions 2024/807 and 2026/1701).
* College and Permanent Chamber simple majorities (Arts. 9(5), 10(6)) are majorities of the
  votes cast; the two-thirds majority of Art. 21(2) and (3) is counted on the members of the
  College.
* Art. 24(1) refers to conduct for which the EPPO "could exercise its competence in
  accordance with Article 22, Article 25(2) and (3)". The model reads Art. 25(3) as not
  removing the duty, because Art. 24(3) requires the authority to inform the EPPO also where
  it considers that the EPPO could not act under Art. 25(3): the duty depends on Arts. 22,
  23 and 25(2) (and on Art. 24(5) where the Art. 25(2) assessment is not possible).
* Art. 39(1)(e) refers to the national limitation period; the Regulation sets no limitation
  period of its own, so the expiry date is an input.
-/

namespace EuLaw.Budget.EPPO

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (EntryIntoForceRule)

/-! ## Art. 120: dates -/

/-- Art. 120(1): published in OJ L 283 of 31 October 2017. -/
def published : Date := ⟨2017, 10, 31⟩

/-- Art. 120(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 120(1): the Regulation entered into force on 20 November 2017. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2017, 11, 20⟩ := by decide

/-- Art. 120(2), second subparagraph, with Art. 1 of Implementing Decision 2021/856: the EPPO
    assumed its investigative and prosecutorial tasks on 1 June 2021. -/
def tasksAssumed : Date := ⟨2021, 6, 1⟩

/-- Art. 120(2), third subparagraph: the date set by the Commission is not earlier than three
    years after entry into force. -/
theorem tasksAssumed_not_early : entryIntoForce.addMonths 36 ≤ tasksAssumed := by decide

/-- Art. 120(2): the EPPO handles a case on a given day only once it has assumed its tasks. -/
def operational (d : Date) : Bool := decide (tasksAssumed ≤ d)

/-! ## Art. 2(1) and Art. 120(2): participating Member States -/

/-- Art. 2(1): the Member States of the European Union (participating or not). -/
inductive MemberState where
  | AT | BE | BG | HR | CY | CZ | DK | EE | FI | FR | DE | EL | HU | IE
  | IT | LV | LT | LU | MT | NL | PL | PT | RO | SK | SI | ES | SE
  deriving DecidableEq, Repr

/-- Art. 2(1): the 27 Member States, for counting. -/
def MemberState.all : List MemberState :=
  [.AT, .BE, .BG, .HR, .CY, .CZ, .DK, .EE, .FI, .FR, .DE, .EL, .HU, .IE,
   .IT, .LV, .LT, .LU, .MT, .NL, .PL, .PT, .RO, .SK, .SI, .ES, .SE]

/-- Art. 2(1): the twenty Member States that established the enhanced
    cooperation under the third subparagraph of Art. 86(1) TFEU (recital (1) of Decision
    2026/1701). -/
def MemberState.original : MemberState → Bool
  | .BE | .BG | .HR | .CY | .CZ | .FI | .FR | .DE | .EL | .LT | .LU | .PT | .RO | .SK
  | .SI | .ES | .LV | .EE | .AT | .IT => true
  | _ => false

/-- Art. 120(2), fourth subparagraph: a Commission decision confirming participation under the
    second or third subparagraph of Art. 331(1) TFEU. -/
structure JoiningDecision where
  /-- Art. 120(2): CELEX number of the decision. -/
  celex : String
  /-- Art. 120(2): date of publication of the decision. -/
  published : Date
  /-- Art. 120(2): entry-into-force clause of the decision (its Art. 3). -/
  rule : EntryIntoForceRule
  /-- Art. 120(2): date from which the Regulation applies in the Member State (the entry into
      force of the decision), checked against `rule` in `JoiningDecision.inForce_correct`. -/
  inForce : Date
  /-- Art. 120(2), first subparagraph, as set by the decision: offences committed after this
      date are covered. -/
  offencesAfter : Date
  /-- Art. 120(2): Arts. 24 to 27 and 31 apply only from the twentieth day of the
      appointment of the European Prosecutor of the Member State. -/
  staggered : Bool

/-- Art. 120(2) with Decision 2018/1094 (the Netherlands). -/
def decisionNL : JoiningDecision :=
  { celex := "32018D1094", published := ⟨2018, 8, 2⟩, rule := .twentiethDay,
    inForce := ⟨2018, 8, 22⟩, offencesAfter := ⟨2018, 8, 22⟩, staggered := false }

/-- Art. 120(2) with Decision 2018/1103 (Malta). -/
def decisionMT : JoiningDecision :=
  { celex := "32018D1103", published := ⟨2018, 8, 8⟩, rule := .twentiethDay,
    inForce := ⟨2018, 8, 28⟩, offencesAfter := ⟨2018, 8, 28⟩, staggered := false }

/-- Art. 120(2) with Decision 2024/807 (Poland): offences committed after 1 June 2021. -/
def decisionPL : JoiningDecision :=
  { celex := "32024D0807", published := ⟨2024, 2, 29⟩, rule := .twentiethDay,
    inForce := ⟨2024, 3, 20⟩, offencesAfter := ⟨2021, 6, 1⟩, staggered := true }

/-- Art. 120(2) with Decision 2024/1952 (Sweden), in force on the day after publication. -/
def decisionSE : JoiningDecision :=
  { celex := "32024D1952", published := ⟨2024, 7, 18⟩, rule := .dayFollowing,
    inForce := ⟨2024, 7, 19⟩, offencesAfter := ⟨2024, 7, 19⟩, staggered := true }

/-- Art. 120(2) with Decision 2026/1701 (Hungary): offences committed after 1 June 2021. -/
def decisionHU : JoiningDecision :=
  { celex := "32026D1701", published := ⟨2026, 7, 13⟩, rule := .twentiethDay,
    inForce := ⟨2026, 8, 2⟩, offencesAfter := ⟨2021, 6, 1⟩, staggered := true }

/-- Art. 120(2): the five joining decisions. -/
def joiningDecisions : List JoiningDecision :=
  [decisionNL, decisionMT, decisionPL, decisionSE, decisionHU]

/-- Art. 120(2): each recorded date of application is the entry into force of the decision
    computed from its publication and its entry-into-force clause. -/
theorem JoiningDecision.inForce_correct :
    joiningDecisions.all (fun j =>
      Institutions.OfficialJournal.entryIntoForce j.published (some j.rule) == j.inForce)
      = true := by decide

/-- Art. 120(2): the decision by which a Member State joined, if any. -/
def MemberState.joining : MemberState → Option JoiningDecision
  | .NL => some decisionNL
  | .MT => some decisionMT
  | .PL => some decisionPL
  | .SE => some decisionSE
  | .HU => some decisionHU
  | _ => none

/-- Art. 120(1) and (2): date from which the Regulation applies in a Member State (`none` for
    Denmark and Ireland). -/
def MemberState.appliesFrom (ms : MemberState) : Option Date :=
  if ms.original then some ⟨2017, 11, 20⟩ else ms.joining.map (·.inForce)

/-- Art. 2(1): a Member State participating in the enhanced cooperation on a given day. -/
def MemberState.participates (ms : MemberState) (d : Date) : Bool :=
  match ms.appliesFrom with
  | some a => decide (a ≤ d)
  | none => false

/-- Art. 120(2), first subparagraph, with the joining decisions: an offence committed in or by
    a national of the Member State on `committed` is covered. -/
def MemberState.offenceCovered (ms : MemberState) (committed : Date) : Bool :=
  if ms.original then decide (entryIntoForce < committed)
  else match ms.joining with
    | some j => decide (j.offencesAfter < committed)
    | none => false

/-- Art. 120(2) with Art. 2(2) of Decisions 2024/807, 2024/1952 and 2026/1701: Arts. 24 to 27
    and 31 apply in the Member State on `d`, given the appointment date of its European
    Prosecutor under Art. 16. -/
def MemberState.evocationRulesApply (ms : MemberState) (epAppointed : Option Date)
    (d : Date) : Bool :=
  ms.participates d &&
    match ms.joining with
    | some j =>
      if j.staggered then
        match epAppointed with
        | some a => decide (a.addDays 20 ≤ d)
        | none => false
      else true
    | none => true

/-- Art. 2(1): the participating Member States on a given day. -/
def participants (d : Date) : List MemberState :=
  MemberState.all.filter (·.participates d)

/-- Art. 2(1): on 11 December 2026, 25 Member States participate. -/
theorem participants_2026 : (participants ⟨2026, 12, 11⟩).length = 25 := by decide

/-- Art. 2(1): on 11 December 2026 only Denmark and Ireland stay outside. -/
theorem nonParticipants_2026 :
    MemberState.all.filter (fun ms => !ms.participates ⟨2026, 12, 11⟩) = [.DK, .IE] := by
  decide

/-- Art. 2(1): Denmark never participates under the model (Protocol No 22). -/
theorem denmark_never (d : Date) : MemberState.DK.participates d = false := rfl

/-- Art. 2(1): on 1 June 2021 the EPPO started with 22 participating Member States. -/
theorem participants_start : (participants tasksAssumed).length = 22 := by decide

/-! ## Arts. 22 and 23: competence -/

/-- Art. 22(1): the criminal offences of Directive (EU) 2017/1371 (Arts. 3 and 4). -/
inductive PifOffence where
  /-- Art. 3(2)(a) of Directive 2017/1371: non-procurement-related expenditure fraud. -/
  | expenditureFraud
  /-- Art. 3(2)(b) of Directive 2017/1371: procurement-related expenditure fraud. -/
  | procurementFraud
  /-- Art. 3(2)(c) of Directive 2017/1371: revenue fraud other than VAT own resources. -/
  | revenueFraud
  /-- Art. 3(2)(d) of Directive 2017/1371: fraud affecting VAT own resources. -/
  | vatFraud
  /-- Art. 4(1) of Directive 2017/1371: money laundering of property derived from a PIF
      offence. -/
  | moneyLaundering
  /-- Art. 4(2)(a) of Directive 2017/1371: passive corruption. -/
  | passiveCorruption
  /-- Art. 4(2)(b) of Directive 2017/1371: active corruption. -/
  | activeCorruption
  /-- Art. 4(3) of Directive 2017/1371: misappropriation. -/
  | misappropriation
  deriving DecidableEq, Repr

/-- Art. 22(1), second sentence: the offence is VAT fraud (Art. 3(2)(d) of the Directive). -/
def PifOffence.isVAT : PifOffence → Bool
  | .vatFraud => true
  | _ => false

/-- Arts. 25(3), second subparagraph: point (b) of Art. 25(3) does not apply to
    Art. 3(2)(a), (b) and (d) of the Directive. -/
def PifOffence.victimRuleApplies : PifOffence → Bool
  | .expenditureFraud | .procurementFraud | .vatFraud => false
  | _ => true

/-- Arts. 34(3), 39(3) and 40(1): expenditure fraud under Art. 3(2)(a) and (b) of the
    Directive, for which a larger damage to another victim calls for national involvement. -/
def PifOffence.isExpenditureFraud : PifOffence → Bool
  | .expenditureFraud | .procurementFraud => true
  | _ => false

/-- Art. 25(3)(a): an offence inextricably linked to the PIF offence (Art. 22(3)). -/
structure LinkedOffence where
  /-- Art. 25(3)(a): maximum sanction under national law for the PIF offence, in months. -/
  maxSanctionPif : Nat
  /-- Art. 25(3)(a): maximum sanction for the linked offence, in months. -/
  maxSanctionLinked : Nat
  /-- Art. 25(3)(a): the linked offence was instrumental to commit the PIF offence. -/
  instrumental : Bool
  deriving DecidableEq, Repr

/-- Arts. 22 to 25: the facts of a case relevant to competence. -/
structure Case where
  /-- Art. 22(1): the PIF offence concerned. -/
  offence : PifOffence
  /-- Art. 22(1), second sentence: number of Member States the acts are connected with. -/
  memberStatesConnected : Nat
  /-- Art. 22(1), second sentence: total damage, in cents (for VAT fraud, Union and national). -/
  totalDamage : Nat
  /-- Art. 25(2) and (3)(b): damage caused or likely to be caused to the Union, in cents. -/
  unionDamage : Nat
  /-- Art. 25(3)(b): damage to another victim, in cents, if there is one. -/
  otherVictimDamage : Option Nat := none
  /-- Art. 22(4): the offence concerns national direct taxes. -/
  directTax : Bool := false
  /-- Art. 23(a): committed in whole or in part in a participating Member State. -/
  committedInMemberState : Bool
  /-- Art. 23(b): committed by a national of a participating Member State. -/
  byNational : Bool := false
  /-- Art. 23(c): committed by a person subject to the Staff Regulations. -/
  byUnionStaff : Bool := false
  /-- Art. 23(b) and (c): a Member State has jurisdiction for the offence when committed
      outside its territory. -/
  extraterritorialJurisdiction : Bool := false
  /-- Art. 25(2)(a): repercussions at Union level requiring an EPPO investigation. -/
  unionLevelRepercussions : Bool := false
  /-- Art. 25(2)(b): Union officials, servants or members of institutions could be suspects. -/
  unionStaffSuspected : Bool := false
  /-- Art. 22(3) and 25(3)(a): an inextricably linked offence, if any. -/
  linked : Option LinkedOffence := none
  /-- Art. 25(4): the competent national authorities consent. -/
  nationalConsent : Bool := false
  /-- Art. 25(4): the EPPO appears better placed to investigate or prosecute. -/
  eppoBetterPlaced : Bool := false
  deriving DecidableEq, Repr

/-- Art. 22(1): EUR 10 million, in cents. -/
def vatThreshold : Nat := 1_000_000_000

/-- Art. 25(2): EUR 10 000, in cents. -/
def lowDamageThreshold : Nat := 1_000_000

/-- Arts. 10(7), 27(8) and 34(3): EUR 100 000, in cents. -/
def guidelinesThreshold : Nat := 10_000_000

/-- Art. 22(1), second sentence: VAT fraud connected with two or more Member States with a
    total damage of at least EUR 10 million. -/
def Case.vatSerious (c : Case) : Bool :=
  decide (2 ≤ c.memberStatesConnected) && decide (vatThreshold ≤ c.totalDamage)

/-- Art. 22(1) and (4): material competence for the PIF offence. -/
def Case.materialCompetence (c : Case) : Bool :=
  !c.directTax && (!c.offence.isVAT || c.vatSerious)

/-- Art. 23: territorial and personal competence. -/
def Case.territorialCompetence (c : Case) : Bool :=
  c.committedInMemberState || (c.extraterritorialJurisdiction && (c.byNational || c.byUnionStaff))

/-- Arts. 22 and 23: the EPPO is competent. -/
def Case.competent (c : Case) : Bool := c.materialCompetence && c.territorialCompetence

/-- Art. 22(2): participation in a criminal organisation (Framework Decision 2008/841/JHA) is
    within competence if the focus of its activity is to commit an offence of Art. 22(1). -/
def organisationCompetence (focusOnPifOffence : Bool) : Bool := focusOnPifOffence

/-- Art. 22(3) and (4): an inextricably linked offence is within competence unless it concerns
    national direct taxes; it is exercised only in conformity with Art. 25(3). -/
def linkedCompetence (inextricablyLinked directTax : Bool) : Bool :=
  inextricablyLinked && !directTax

/-- Art. 25(2): below EUR 10 000 the EPPO may exercise competence only in the listed cases. -/
def Case.lowDamageAllows (c : Case) : Bool :=
  decide (lowDamageThreshold ≤ c.unionDamage) || c.unionLevelRepercussions ||
    c.unionStaffSuspected

/-- Art. 25(3)(a): the maximum sanction for the PIF offence is not more severe than that for
    the linked offence, which was not instrumental. -/
def Case.refrainSanction (c : Case) : Bool :=
  match c.linked with
  | some l => decide (l.maxSanctionPif ≤ l.maxSanctionLinked) && !l.instrumental
  | none => false

/-- Art. 25(3)(b) and second subparagraph: the damage to the Union does not exceed that of
    another victim, except for Art. 3(2)(a), (b) and (d) of the Directive. -/
def Case.refrainVictim (c : Case) : Bool :=
  match c.otherVictimDamage with
  | some v => c.offence.victimRuleApplies && decide (c.unionDamage ≤ v)
  | none => false

/-- Art. 25(3): the conditions under which the EPPO refrains and refers the case under
    Art. 34, before the consent override of Art. 25(4) for point (b). -/
def Case.mustRefrain (c : Case) : Bool := c.refrainSanction || c.refrainVictim

/-- Art. 25(4): with national consent the EPPO may act despite Art. 25(3)(b) if better placed. -/
def Case.victimOverride (c : Case) : Bool := c.nationalConsent && c.eppoBetterPlaced

/-- Arts. 22, 23 and 25(2) to (4): the EPPO may exercise its competence. -/
def Case.mayExercise (c : Case) : Bool :=
  c.competent && c.lowDamageAllows && !c.refrainSanction && (!c.refrainVictim || c.victimOverride)

/-- Art. 22(1): VAT fraud is within competence only if it is connected with two or more Member
    States and the total damage is at least EUR 10 million. -/
theorem vat_requires_both (c : Case) (hv : c.offence = .vatFraud) (h : c.competent = true) :
    2 ≤ c.memberStatesConnected ∧ vatThreshold ≤ c.totalDamage := by
  have hm : c.materialCompetence = true := by
    simp only [Case.competent, Bool.and_eq_true] at h; exact h.1
  simp only [Case.materialCompetence, hv, PifOffence.isVAT, Bool.not_true, Bool.false_or,
    Bool.and_eq_true, Case.vatSerious, decide_eq_true_eq] at hm
  exact hm.2

/-- Art. 22(1): conversely, a cross-border VAT fraud of at least EUR 10 million committed in a
    Member State and not concerning direct taxes is within competence. -/
theorem vat_competent_of (c : Case) (h2 : 2 ≤ c.memberStatesConnected)
    (h10 : vatThreshold ≤ c.totalDamage) (hd : c.directTax = false)
    (ht : c.committedInMemberState = true) : c.competent = true := by
  simp [Case.competent, Case.materialCompetence, Case.vatSerious, Case.territorialCompetence,
    h2, h10, hd, ht]

/-- Art. 22(4): offences concerning national direct taxes are never within competence. -/
theorem directTax_excluded (c : Case) (h : c.directTax = true) : c.competent = false := by
  simp [Case.competent, Case.materialCompetence, h]

/-- Art. 25(2): below EUR 10 000 of damage to the Union, the EPPO exercises competence only if
    the case has repercussions at Union level or Union staff could be suspects. -/
theorem low_damage_requires_listed (c : Case) (h : c.unionDamage < lowDamageThreshold)
    (hx : c.mayExercise = true) :
    c.unionLevelRepercussions = true ∨ c.unionStaffSuspected = true := by
  have hl : c.lowDamageAllows = true := by
    simp only [Case.mayExercise, Bool.and_eq_true] at hx; exact hx.1.1.2
  simp only [Case.lowDamageAllows, Bool.or_eq_true, decide_eq_true_eq] at hl
  rcases hl with (h1 | h1) | h1
  · exact absurd h1 (Nat.not_le.mpr h)
  · exact Or.inl h1
  · exact Or.inr h1

/-- Art. 25(2): from EUR 10 000 the low-damage condition is always met. -/
theorem lowDamage_from_threshold (c : Case) (h : lowDamageThreshold ≤ c.unionDamage) :
    c.lowDamageAllows = true := by
  simp [Case.lowDamageAllows, h]

/-- Art. 25(3)(a): a non-instrumental linked offence with an equal or heavier maximum sanction
    excludes the exercise of competence. -/
theorem refrainSanction_excludes (c : Case) (h : c.refrainSanction = true) :
    c.mayExercise = false := by
  simp [Case.mayExercise, h]

/-- Art. 25(3), second subparagraph: for expenditure fraud and VAT fraud the comparison of
    victims never applies. -/
theorem victimRule_not_for_fraud (c : Case)
    (h : c.offence = .expenditureFraud ∨ c.offence = .procurementFraud ∨
      c.offence = .vatFraud) : c.refrainVictim = false := by
  unfold Case.refrainVictim
  split
  · rcases h with h | h | h <;> simp [h, PifOffence.victimRuleApplies]
  · rfl

/-- Art. 25(3)(b) and (4): without national consent, a larger damage to another victim excludes
    the exercise of competence for revenue fraud. -/
theorem refrainVictim_excludes (c : Case) (h : c.refrainVictim = true)
    (hc : c.nationalConsent = false) : c.mayExercise = false := by
  simp [Case.mayExercise, Case.victimOverride, h, hc]

/-! ## Art. 24: reporting -/

/-- Art. 24(1), (2) and (5): national authorities and Union bodies must report to the EPPO
    conduct for which it could exercise competence under Arts. 22 and 25(2), and also cases
    where the Art. 25(2) assessment is not possible. Art. 24(3): cases that the authority
    considers fall under Art. 25(3) must still be reported. -/
def Case.mustReport (c : Case) (assessmentPossible : Bool) : Bool :=
  c.competent && (!assessmentPossible || c.lowDamageAllows)

/-- Art. 24(4): the minimum content of a report. -/
structure Report where
  /-- Art. 24(4): a description of the facts. -/
  facts : Bool
  /-- Art. 24(4): an assessment of the damage caused or likely to be caused. -/
  damageAssessment : Bool
  /-- Art. 24(4): the possible legal qualification. -/
  legalQualification : Bool
  /-- Art. 24(4): available information about victims, suspects and other persons. -/
  persons : Bool
  /-- Art. 24(1) and (2): the report was made without undue delay. -/
  withoutUndueDelay : Bool
  deriving DecidableEq, Repr

/-- Art. 24(1), (2) and (4): a compliant report. -/
def Report.compliant (r : Report) : Bool :=
  r.facts && r.damageAssessment && r.legalQualification && r.persons && r.withoutUndueDelay

/-- Art. 24(3): under the reading of the Assumptions, a report is due even if the authority
    considers that the EPPO must refrain under Art. 25(3). -/
theorem mustReport_despite_refrain (c : Case) (hc : c.competent = true)
    (hl : c.lowDamageAllows = true) (b : Bool) : c.mustReport b = true := by
  simp [Case.mustReport, hc, hl]

/-! ## Art. 27: right of evocation -/

/-- Art. 27(1): the decision on evocation is due within 5 days of receiving the information,
    prolonged by a reasoned decision of the European Chief Prosecutor by at most 5 days (day
    number of the last day). -/
def evocationDeadline (hol : List Date) (received : Date) (prolongation : Nat) : Nat :=
  periodEnd hol received (.days (5 + min prolongation 5))

/-- Art. 27(1): a decision on evocation taken on `decided` is in time. -/
def evocationInTime (hol : List Date) (received : Date) (prolongation : Nat)
    (decided : Date) : Bool :=
  decide (decided.toDays ≤ evocationDeadline hol received prolongation)

/-- Helper for Art. 27(1): a period of `n ≥ 2` days ends at least `n` days after the event. -/
theorem le_periodEnd_days (hol : List Date) (r : Date) {n : Nat} (h : 2 ≤ n) :
    r.toDays + n ≤ periodEnd hol r (.days n) := by
  unfold periodEnd
  have h2 : (Period.days n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; exact h
  simp only [h2, ↓reduceIte]
  have := le_nextWorkingDay hol ((Period.days n).lastDay r)
  simp only [Period.lastDay] at this
  exact Nat.le_trans this (Nat.le_max_left _ _)

/-- Helper for Art. 27(1): longer periods of days do not end earlier. -/
theorem periodEnd_days_mono (hol : List Date) (r : Date) {a b : Nat} (ha : 2 ≤ a)
    (hab : a ≤ b) : periodEnd hol r (.days a) ≤ periodEnd hol r (.days b) := by
  unfold periodEnd
  have h2a : (Period.days a).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; exact ha
  have h2b : (Period.days b).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  simp only [h2a, h2b, ↓reduceIte]
  have hm := nextWorkingDay_mono hol
    (show (Period.days a).lastDay r ≤ (Period.days b).lastDay r by
      simp only [Period.lastDay]; omega)
  exact Nat.max_le.mpr ⟨Nat.le_trans hm (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Art. 27(1): a decision taken within five days of receipt is always in time. -/
theorem evocation_within_five (hol : List Date) (received decided : Date) (k : Nat)
    (h : decided.toDays ≤ received.toDays + 5) :
    evocationInTime hol received k decided = true := by
  have h1 := le_periodEnd_days hol received (n := 5 + min k 5) (by omega)
  simp only [evocationInTime, evocationDeadline]
  exact decide_eq_true (by omega)

/-- Art. 27(1): the prolongation is capped at five days. -/
theorem evocation_prolongation_capped (hol : List Date) (received : Date) {k : Nat}
    (h : 5 ≤ k) : evocationDeadline hol received k = evocationDeadline hol received 5 := by
  simp only [evocationDeadline, Nat.min_eq_right h, Nat.min_self]

/-- Art. 27(1): a prolongation never shortens the time limit. -/
theorem evocation_prolongation_mono (hol : List Date) (received : Date) (k : Nat) :
    evocationDeadline hol received 0 ≤ evocationDeadline hol received k := by
  unfold evocationDeadline
  exact periodEnd_days_mono hol received (by omega) (by omega)

/-- Art. 27(1): a decision after the end of the prolonged period is late whatever the
    prolongation granted. -/
theorem evocation_late_always (hol : List Date) (received decided : Date) (k : Nat)
    (h : evocationDeadline hol received 5 < decided.toDays) :
    evocationInTime hol received k decided = false := by
  have hle : evocationDeadline hol received k ≤ evocationDeadline hol received 5 := by
    unfold evocationDeadline
    exact periodEnd_days_mono hol received (by omega) (by omega)
  simp only [evocationInTime]
  exact decide_eq_false (by omega)

/-- Art. 27(2): the national authorities must refrain from decisions that could preclude
    evocation while the period runs (on day number `today`). -/
def standstill (hol : List Date) (received : Date) (prolongation today : Nat) : Bool :=
  decide (received.toDays ≤ today) && decide (today ≤ evocationDeadline hol received prolongation)

/-- Art. 27(7): after refraining, the EPPO may still evoke on new facts if the national
    investigation is not finalised and no indictment has been submitted to a court. -/
def mayEvokeLate (newFacts finalised indicted : Bool) : Bool :=
  newFacts && !finalised && !indicted

/-- Art. 27(7): an indictment closes the door to late evocation. -/
theorem no_late_evocation_after_indictment (n f : Bool) : mayEvokeLate n f true = false := by
  cases n <;> cases f <;> rfl

/-- Art. 27(8): the College's guidelines allowing a European Delegated Prosecutor not to evoke
    are available only below EUR 100 000 of damage to the Union. -/
def notEvokeGuidelinesAvailable (unionDamage : Nat) : Bool :=
  decide (unionDamage < guidelinesThreshold)

/-! ## Arts. 8 to 17: structure -/

/-- Art. 9(1): statutory number of seats in the College: the European Chief Prosecutor and one
    European Prosecutor per participating Member State. -/
def collegeSize (d : Date) : Nat := 1 + (participants d).length

/-- Art. 9(1): statutory composition on 11 December 2026: 26 seats (one per participating
    Member State plus the European Chief Prosecutor), whether or not the European Prosecutor
    of Hungary has yet been appointed. -/
theorem collegeSize_2026 : collegeSize ⟨2026, 12, 11⟩ = 26 := by decide

/-- Art. 9(5): simple majority, one vote each, casting vote of the European Chief Prosecutor
    in a tie. -/
def collegeAdopts (votesFor votesAgainst : Nat) (chiefFor : Bool) : Bool :=
  decide (votesAgainst < votesFor) || (decide (votesFor = votesAgainst) && chiefFor)

/-- Art. 21(2) and (3): internal rules of procedure need a two-thirds majority of the College. -/
def twoThirds (votesFor members : Nat) : Bool := decide (2 * members ≤ 3 * votesFor)

/-- Art. 10(9): matters on which the supervising European Prosecutor does not vote. -/
inductive ChamberMatter where
  /-- Art. 10(7): delegation or withdrawal of delegation. -/
  | delegation
  /-- Arts. 26(3) to (5) and 27(6): allocation and reallocation. -/
  | allocation
  /-- Art. 36(3): bringing to judgment where several Member States have jurisdiction. -/
  | judgmentSeveralStates
  /-- Art. 31(8): disputes on assigned measures. -/
  | assignedMeasure
  /-- Art. 10(3) and (4): any other decision. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 10(1) and 10(9): voting members of a Permanent Chamber: the Chair, two permanent
    Members and, except on the matters of Art. 10(9), the supervising European Prosecutor. -/
def ChamberMatter.voters : ChamberMatter → Nat
  | .other => 4
  | _ => 3

/-- Art. 10(6): simple majority with casting vote of the Chair. -/
def chamberAdopts (votesFor votesAgainst : Nat) (chairFor : Bool) : Bool :=
  collegeAdopts votesFor votesAgainst chairFor

/-- Art. 39(1): grounds for dismissal of a case. -/
inductive DismissalGround where
  /-- Art. 39(1)(a): death of the suspect or winding up of a legal person. -/
  | death
  /-- Art. 39(1)(b): insanity of the suspect. -/
  | insanity
  /-- Art. 39(1)(c): amnesty. -/
  | amnesty
  /-- Art. 39(1)(d): immunity not lifted. -/
  | immunity
  /-- Art. 39(1)(e): expiry of the national statutory limitation to prosecute. -/
  | limitation
  /-- Art. 39(1)(f): the case has been finally disposed of in relation to the same acts. -/
  | neBisInIdem
  /-- Art. 39(1)(g): lack of relevant evidence. -/
  | lackOfEvidence
  deriving DecidableEq, Repr

/-- Art. 10(7): decisions a Permanent Chamber may delegate to the supervising European
    Prosecutor. -/
inductive Delegable where
  /-- Art. 10(3)(a): bringing a case to judgment. -/
  | bringToJudgment
  /-- Art. 10(3)(b): dismissal on a ground of Art. 39(1). -/
  | dismiss (g : DismissalGround)
  deriving DecidableEq, Repr

/-- Art. 10(7): delegation is possible only below EUR 100 000 of damage to the Union and, for
    dismissal, only on the grounds of Art. 39(1)(a) to (f). -/
def mayDelegate (unionDamage : Nat) : Delegable → Bool
  | .bringToJudgment => decide (unionDamage < guidelinesThreshold)
  | .dismiss .lackOfEvidence => false
  | .dismiss _ => decide (unionDamage < guidelinesThreshold)

/-- Art. 10(7): a dismissal for lack of evidence is never delegated. -/
theorem lackOfEvidence_not_delegable (dmg : Nat) :
    mayDelegate dmg (.dismiss .lackOfEvidence) = false := rfl

/-- Art. 10(7): nothing is delegated from EUR 100 000. -/
theorem no_delegation_large (dmg : Nat) (h : guidelinesThreshold ≤ dmg) (x : Delegable) :
    mayDelegate dmg x = false := by
  have : ¬ dmg < guidelinesThreshold := Nat.not_lt.mpr h
  cases x with
  | bringToJudgment => simp [mayDelegate, this]
  | dismiss g => cases g <;> simp [mayDelegate, this]

/-- Arts. 10(7) and 34(4): the European Chief Prosecutor may request a review within 3 days of
    being informed of a delegation or a referral under Art. 34(3). -/
def chiefReviewInTime (hol : List Date) (informed requested : Date) : Bool :=
  decide (requested.toDays ≤ periodEnd hol informed (.days 3))

/-- Art. 13(2): there are two or more European Delegated Prosecutors in each Member State. -/
def delegatedProsecutorsValid (n : Nat) : Bool := decide (2 ≤ n)

/-- Arts. 14(1), 16(3) and 17(1): terms of office, in years. -/
inductive Office where
  /-- Art. 14(1): the European Chief Prosecutor. -/
  | chiefProsecutor
  /-- Art. 16(3): a European Prosecutor. -/
  | europeanProsecutor
  /-- Art. 17(1): a European Delegated Prosecutor. -/
  | delegatedProsecutor
  deriving DecidableEq, Repr

/-- Arts. 14(1), 16(3) and 17(1): length of a term in years. -/
def Office.termYears : Office → Nat
  | .chiefProsecutor => 7
  | .europeanProsecutor => 6
  | .delegatedProsecutor => 5

/-- Arts. 14(1), 16(3) and 17(1): whether a term may be renewed. -/
def Office.renewable : Office → Bool
  | .delegatedProsecutor => true
  | _ => false

/-- Art. 16(3): a European Prosecutor's mandate may be extended by at most 3 years. -/
def Office.maxExtensionYears : Office → Nat
  | .europeanProsecutor => 3
  | _ => 0

/-- Arts. 14(1) and 16(3): the longest single mandate is nine years (European Prosecutor
    extended). -/
theorem longest_mandate (o : Office) (h : o.renewable = false) :
    o.termYears + o.maxExtensionYears ≤ 9 := by
  cases o <;> simp_all [Office.termYears, Office.maxExtensionYears, Office.renewable]

/-! ## Arts. 30 to 32: investigation measures and cross-border investigations -/

/-- Art. 30(1): the listed investigation measures must at least be available for offences
    punishable by a maximum of at least four years of imprisonment (in months). -/
def measuresGuaranteed (maxPenaltyMonths : Nat) : Bool := decide (48 ≤ maxPenaltyMonths)

/-- Art. 31(3): where judicial authorisation of an assigned measure is obtained. -/
inductive Authorisation where
  /-- Art. 31(3), first subparagraph: by the assisting European Delegated Prosecutor. -/
  | assistingState
  /-- Art. 31(3), third subparagraph: by the handling European Delegated Prosecutor. -/
  | handlingState
  deriving DecidableEq, Repr

/-- Art. 31(3): authorisation is obtained in the assisting Member State if its law requires
    it, otherwise in the handling Member State if that law requires it. -/
def authorisationIn (assistingRequires handlingRequires : Bool) : Option Authorisation :=
  if assistingRequires then some .assistingState
  else if handlingRequires then some .handlingState
  else none

/-- Arts. 31 and 32 as interpreted in C-281/22: aspects of an assigned measure. -/
inductive MeasureAspect where
  /-- C-281/22: the justification of the measure. -/
  | justification
  /-- C-281/22: the adoption of the measure. -/
  | adoption
  /-- C-281/22: the enforcement of the measure. -/
  | enforcement
  deriving DecidableEq, Repr

/-- C-281/22 (Arts. 31(3) and 32): the court of the assisting Member State reviews only the
    enforcement of the measure. -/
def MeasureAspect.reviewableInAssistingState : MeasureAspect → Bool
  | .enforcement => true
  | _ => false

/-- C-281/22 (Art. 31(2)): justification and adoption are subject to prior judicial review in
    the Member State of the handling European Delegated Prosecutor where the measure seriously
    interferes with Charter rights. -/
def MeasureAspect.priorReviewInHandlingState (seriousInterference : Bool) :
    MeasureAspect → Bool
  | .enforcement => false
  | _ => seriousInterference

/-- C-281/22: no aspect is reviewed in both Member States. -/
theorem review_exclusive (a : MeasureAspect) (s : Bool) :
    !(a.reviewableInAssistingState && a.priorReviewInHandlingState s) = true := by
  cases a <;> cases s <;> rfl

/-- C-281/22: for a seriously interfering measure, every aspect is reviewed in one of the two
    Member States. -/
theorem review_complete (a : MeasureAspect) :
    (a.reviewableInAssistingState || a.priorReviewInHandlingState true) = true := by
  cases a <;> rfl

/-- Helper for Art. 31(7): day number of the `k`-th working day after day number `n`. -/
def nthWorkingDayAfter (hol : List Date) (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => nextWorkingDay hol (nthWorkingDayAfter hol n k + 1)

/-- Art. 31(7): the matter goes to the Permanent Chamber if the European Delegated Prosecutors
    have not resolved it within 7 working days and the assignment is maintained. -/
def referToChamber (hol : List Date) (consultationStart today : Date)
    (resolved maintained : Bool) : Bool :=
  !resolved && maintained &&
    decide (nthWorkingDayAfter hol consultationStart.toDays 7 < today.toDays)

/-! ## Art. 34: referral to national authorities -/

/-- Art. 34(1) and (2): the Permanent Chamber must refer a case where the EPPO is not competent,
    or where the conditions of Art. 25(2) and (3) are no longer met (before prosecution). -/
def mustRefer (c : Case) (prosecutionInitiated : Bool) : Bool :=
  !c.competent || (!prosecutionInitiated && !c.mayExercise)

/-- Arts. 25(4) and 34(2): a case the EPPO may exercise competence over is never referred, in
    particular not where national consent overrides Art. 25(3)(b). -/
theorem mayExercise_no_refer (c : Case) (h : c.mayExercise = true) (p : Bool) :
    mustRefer c p = false := by
  have hc : c.competent = true := by
    simp only [Case.mayExercise, Bool.and_eq_true] at h; exact h.1.1.1
  simp [mustRefer, h, hc]

/-- Art. 34(3): the College's referral guidelines cover cases below EUR 100 000, and cases of
    Art. 3(2)(a) and (b) of the Directive where the damage to the Union does not exceed that of
    another victim. -/
def referralGuidelinesCover (c : Case) : Bool :=
  decide (c.unionDamage < guidelinesThreshold) ||
    (c.offence.isExpenditureFraud &&
      match c.otherVictimDamage with
      | some v => decide (c.unionDamage ≤ v)
      | none => false)

/-- Art. 34(5): the EPPO remains competent if the national authorities do not accept to take
    over a case referred under Art. 34(2) or (3) within at most 30 days. -/
def remainsCompetent (hol : List Date) (referred : Date) (accepted : Option Date) : Bool :=
  match accepted with
  | some a => decide (periodEnd hol referred (.days 30) < a.toDays)
  | none => true

/-- Art. 34(1): a case outside Arts. 22 and 23 is always referred. -/
theorem refer_if_not_competent (c : Case) (h : c.competent = false) (p : Bool) :
    mustRefer c p = true := by
  simp [mustRefer, h]

/-- Art. 34(5): an acceptance within the 30 days ends the EPPO's competence. -/
theorem accepted_in_time (hol : List Date) (r a : Date)
    (h : a.toDays ≤ r.toDays + 30) : remainsCompetent hol r (some a) = false := by
  have := le_periodEnd_days hol r (n := 30) (by omega)
  simp only [remainsCompetent, decide_eq_false_iff_not, Nat.not_lt]
  omega

/-! ## Art. 36: prosecution -/

/-- Art. 36(1): responses of the Permanent Chamber to a draft decision to bring a case to
    judgment. -/
inductive ChamberResponse where
  /-- Art. 36(1): the Chamber accepts the draft. -/
  | accepts
  /-- Arts. 35(2) and 36(1): the Chamber reviews the file and gives further instructions. -/
  | instructs
  /-- Art. 36(1): dismissal, which the Chamber cannot decide on such a draft. -/
  | dismisses
  deriving DecidableEq, Repr

/-- Art. 36(1): the Chamber cannot dismiss when the draft proposes bringing the case to
    judgment. -/
def ChamberResponse.permitted : ChamberResponse → Bool
  | .dismisses => false
  | _ => true

/-- Art. 36(1) and (2): the case is brought to judgment if the Chamber accepts within 21 days,
    or if it does not decide within 21 days (deemed acceptance). -/
def bringsToJudgment (hol : List Date) (submitted : Date)
    (response : Option (Date × ChamberResponse)) : Bool :=
  match response with
  | some (d, r) =>
    if d.toDays ≤ periodEnd hol submitted (.days 21) then r == .accepts else true
  | none => true

/-- Art. 36(2): silence of the Permanent Chamber means acceptance. -/
theorem silence_is_acceptance (hol : List Date) (s : Date) :
    bringsToJudgment hol s none = true := rfl

/-! ## Arts. 39 and 40: alternatives to prosecution -/

/-- Art. 39(1)(e): the national limitation period, ending on `expires`, has run out on
    `today`. -/
def limitationExpired (expires today : Date) : Bool := decide (expires < today)

/-- Art. 39(1): the Permanent Chamber dismisses the case where prosecution has become
    impossible on one of the listed grounds. -/
def mustDismiss (grounds : List DismissalGround) : Bool := !grounds.isEmpty

/-- Art. 39(2): reopening requires new facts unknown to the EPPO at the time of dismissal. -/
def mayReopen (newFacts knownAtDismissal : Bool) : Bool := newFacts && !knownAtDismissal

/-- Art. 39(2): facts already known never justify reopening. -/
theorem no_reopen_on_known_facts (n : Bool) : mayReopen n true = false := by
  cases n <;> rfl

/-- Art. 39(3) and Art. 40(1), second subparagraph: national authorities must be consulted
    for expenditure fraud where the damage to the Union does not exceed that of another
    victim. -/
def Case.consultNational (c : Case) : Bool :=
  c.offence.isExpenditureFraud &&
    match c.otherVictimDamage with
    | some v => decide (c.unionDamage ≤ v)
    | none => false

/-- Art. 40: a proposal of a simplified prosecution procedure. -/
structure SimplifiedProcedure where
  /-- Art. 40(1): national law provides a procedure on agreed terms. -/
  nationalLawProvides : Bool
  /-- Art. 40(1), second subparagraph: national prosecution authorities were consulted. -/
  consulted : Bool
  /-- Art. 40(2) and (3): the Permanent Chamber agrees. -/
  chamberAgrees : Bool
  /-- Art. 40(3): the terms agreed with the suspect have been fulfilled. -/
  termsFulfilled : Bool
  deriving DecidableEq, Repr

/-- Art. 40(1): the handling European Delegated Prosecutor may propose the procedure. -/
def SimplifiedProcedure.mayPropose (c : Case) (p : SimplifiedProcedure) : Bool :=
  p.nationalLawProvides && (!c.consultNational || p.consulted)

/-- Art. 40(3): the case is finally disposed of. -/
def SimplifiedProcedure.disposed (c : Case) (p : SimplifiedProcedure) : Bool :=
  p.mayPropose c && p.chamberAgrees && p.termsFulfilled

/-- Art. 40(1): without a national procedure there is no simplified prosecution. -/
theorem no_simplified_without_national_law (c : Case) (p : SimplifiedProcedure)
    (h : p.nationalLawProvides = false) : p.disposed c = false := by
  simp [SimplifiedProcedure.disposed, SimplifiedProcedure.mayPropose, h]

/-! ## Counterexample and non-vacuity -/

/-- Art. 22(1) counterexample: a EUR 50 million VAT fraud confined to one Member State. -/
def domesticVatFraud : Case :=
  { offence := .vatFraud, memberStatesConnected := 1, totalDamage := 5_000_000_000,
    unionDamage := 5_000_000_000, committedInMemberState := true }

/-- Art. 22(1): large damage alone does not found competence over VAT fraud. -/
theorem large_damage_not_enough : domesticVatFraud.competent = false := by decide

/-- Art. 22(1): the same damage on a two-state VAT carousel. -/
def carouselFraud : Case := { domesticVatFraud with memberStatesConnected := 2 }

/-- Arts. 22 to 25: non-vacuity, the EPPO may exercise competence over the carousel fraud. -/
theorem carousel_mayExercise : carouselFraud.mayExercise = true := by decide

/-- Art. 25(2) non-vacuity: a EUR 5 000 fraud involving a suspected Union official. -/
def smallOfficialFraud : Case :=
  { offence := .expenditureFraud, memberStatesConnected := 1, totalDamage := 500_000,
    unionDamage := 500_000, committedInMemberState := true, unionStaffSuspected := true }

/-- Art. 25(2)(b): the EPPO may exercise competence below EUR 10 000 in a listed case. -/
theorem smallOfficialFraud_mayExercise : smallOfficialFraud.mayExercise = true := by decide

end EuLaw.Budget.EPPO
