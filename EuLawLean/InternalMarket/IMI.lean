import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.Rights
import EuLawLean.GDPR.LawfulBasis
import EuLawLean.GDPR.Transfers

/-!
# Regulation (EU) No 1024/2012: the Internal Market Information System (IMI Regulation)

Regulation (EU) No 1024/2012 of the European Parliament and of the Council of 25 October 2012
on administrative cooperation through the Internal Market Information System and repealing
Commission Decision 2008/49/EC ('the IMI Regulation'), OJ L 316, 14.11.2012, p. 1,
ELI <http://data.europa.eu/eli/reg/2012/1024/oj>, CELEX 32012R1024.

Version used: the consolidated text 02012R1024-20220221, retrieved from CELLAR on 11 December
2026. It includes Directive 2013/55/EU (M1, point 2 of the Annex), Directive 2014/60/EU (M2,
point 8), Directive 2014/67/EU (M3, points 6 and 7), Regulation (EU) 2016/1191 (M4, point 9),
Regulation (EU) 2016/1628 (M5, point 10, as corrected by the corrigendum C1, OJ L 231,
6.9.2019, p. 29), Regulation (EU) 2018/1724 (M6: Arts. 1, 3(1), 5(a), (b), (g), 8(1)(f), 9(4),
21(2) and (3), deletion of Arts. 21(4) and 29(1), points 11 and 12 of the Annex), Directive
(EU) 2020/1057 (M7, points 13 and 14) and Regulation (EU) 2020/1055 (M8, point 15).

Amending act not yet consolidated, read on CELLAR in this run: Regulation (EU) 2026/2697 of
25 November 2026 on a public interface, connected to IMI, for the declaration of the posting of
workers (OJ L, 2026/2697, 10.12.2026). Its Art. 7 adds point 16 to the Annex (the Regulation
itself, without naming provisions); its Art. 10 sets entry into force "three months following
the date of its publication", which CELLAR records as 10 March 2027. It changes no article of
the IMI Regulation.

Pending proposals were not checked against their text; none is modelled.

Case law: CELLAR links two judgments to the Regulation. C-340/24 (20 November 2025) interprets
Arts. 45 and 49 TFEU on professional qualifications and mentions IMI only in the facts.
Joined Cases C-541/20 to C-555/20 (4 October 2024) concern the mobility package; every
annulment in the operative part (read) concerns point 3 of Art. 1 of Regulation (EU) 2020/1055
in so far as it inserts Art. 5(1)(b) in Regulation (EC) No 1071/2009, not the provisions that
amend the Annex of the IMI Regulation. Neither judgment interprets the IMI Regulation; none is
relied on.

## Modelled

* Scope (Art. 3) and the full Annex with its amendments (points 1 to 16), the proviso on
  Art. 15(7) of Directive 2006/123/EC (point 1), non-binding acts (Art. 3(2)), pilot projects
  (Arts. 4 and 29(3)).
* IMI actors (Art. 5(g)), registration and coordinators (Arts. 6(1), (2), (4), 8(1)(c), (f)),
  controllers (Arts. 6(4), 7(3)), participation of the Commission (Arts. 8(3), 29(2)).
* Access rights (Art. 9), purpose limitation (Arts. 9(5), 13), external actors (Art. 12).
* Retention of personal data (Art. 14, with Art. 29(2) and (4)) and of the data of IMI users
  (Art. 15), with the theorems that data are never active after 18 months nor present after
  three years from the formal closure (outside a repository under Art. 14(2)).
* Special categories and criminal data (Art. 16), reusing `EuLaw.GDPR.LawfulBasis`.
* Rights of access, correction and deletion and the 30-day limit (Art. 19), reusing
  `EuLaw.GDPR.Rights` and Regulation 1182/71.
* Supervision (Art. 21(1), (2)), national use (Art. 22), third countries (Art. 23(1)) with the
  adequacy decisions of `EuLaw.GDPR.Transfers`.
* Committee procedures (Art. 24), reports (Art. 25), costs (Art. 26), repeal of Decision
  2008/49/EC (Art. 27), entry into force (Art. 30).

Not modelled: Arts. 1 and 2 (subject matter, establishment), the qualitative duties of
coordinators, competent authorities and the Commission beyond those listed (Art. 6(1)(b) to (e),
6(3), 7(1), (2), 8(1)(a), (b), (d), (e), 8(2)), confidentiality (Art. 10), the content of
implementing acts (Art. 11), security (Art. 17), information to data subjects (Art. 18),
exceptions notified (Art. 20), cooperation of supervisors (Art. 21(3)), Arts. 23(2), (3) and 28,
and the substantive content of the acts listed in the Annex.

## Checked figures and rules

* Art. 3(1): IMI is used for administrative cooperation under the acts listed in the Annex or
  under a pilot project (Art. 4); Art. 3(2): non-binding acts are not made mandatory.
* Art. 6(1): one national IMI coordinator per Member State; Art. 6(2): further coordinators
  allowed; Art. 6(4): a coordinator acting as competent authority has the same access rights.
* Art. 8(3): the Commission takes no part in procedures involving personal data unless an act
  listed in the Annex requires it; Art. 29(2): exception for the SOLVIT Recommendation.
* Art. 9: only IMI users have access; need to know, area of competence, only participating
  actors for personal data; Art. 5(j): blocked data are inaccessible through the normal
  interface.
* Art. 14(1): blocking as soon as no longer necessary and, as a rule, no later than six months
  after formal closure; up to 18 months where an act listed in the Annex provides for a longer
  period; Art. 29(2): 18 months for SOLVIT; Art. 29(4): periods of up to 18 months decided
  under Art. 36 of Directive 2006/123/EC continue to apply.
* Art. 14(2): repositories under a binding act listed in the Annex, with consent or where the
  act so provides; Art. 14(3): blocked data only stored, or processed as proof of an exchange
  with consent, unless overriding reasons in the public interest; Art. 14(4): automatic
  deletion three years after formal closure; Art. 14(5): earlier deletion at the request of a
  competent authority with consent; Art. 14(7): coordinators may be involved after more than two
  months of unjustified inactivity.
* Art. 15(2), (3): user data kept while the person is a user, blocked for three years after,
  then deleted; only storage and proof of an exchange.
* Art. 19(1): correction or deletion at the latest 30 days after receipt of the request.
* Art. 25(2): report to the EDPS by 5 December 2017 and every five years thereafter.
* Art. 29(3): evaluation of the e-commerce pilot no later than two years after its launch.
* Art. 30: entry into force on the twentieth day following publication (OJ of 14.11.2012), i.e.
  4 December 2012, as CELLAR records.

## Assumptions

* 18 months is the extended blocking limit (Art. 14(1) second subparagraph, Arts. 29(2) and
  (4)), not a deletion period; deletion is always three years after formal closure
  (Art. 14(4)), earlier only under Art. 14(5). The Regulation contains no rule on "alert" data
  (the word does not occur in the consolidated text); alerts belong to the acts listed in the
  Annex and are not modelled.
* Retention periods are counted in calendar months from the formal closure with
  `Reg1182_71.Period.lastDay`, without the Art. 3(4) extension to the next working day: the
  limits are maxima on keeping data, applied by technical means (Art. 14(6)). The data may be
  held until the end of the last day; they are blocked or deleted from the next day. The 30 days
  of Art. 19(1) are a time limit for an act and use `Reg1182_71.periodEnd`.
* Art. 14(1): the necessity test of the first sentence also applies where a longer period is
  provided for; the earlier of the two dates applies. A "longer period" under an act listed in
  the Annex is never shorter than six months and is capped at 18; a period decided under Art. 36
  of Directive 2006/123/EC (Art. 29(4)) applies as decided, capped at 18 months.
* Art. 14(3): "overriding reasons in the public interest" dispense with the consent needed for
  processing as proof of an exchange; they do not open other purposes.
* Art. 14(5): early deletion takes effect on the day of the request when the data subject has
  consented.
* Art. 14(2): data in a lawful repository are outside the schedule until the date to which
  they are needed; after that the schedule applies again.
* References to Directive 95/46/EC and Regulation (EC) No 45/2001 are read as references to
  Regulation (EU) 2016/679 and Regulation (EU) 2018/1725, which replaced them: Art. 8(2) and (4) of the Directive as Art. 9(2) GDPR (Art. 16(1)), and
  Art. 25(6) of the Directive as Art. 45 GDPR (Art. 23(1)(c)), using the list of adequacy
  decisions in `EuLaw.GDPR.Transfers`.
* Annex point 12 reads "Regulation (EU) 2018/1725 ... of 2 October 2018 establishing a single
  digital gateway", in the consolidated text and in Art. 38(8) of the amending act itself, with
  a footnote to OJ L 295, 21.11.2018, p. 39. The date, the title and the provisions (Arts. 6(4),
  15 and 19) are those of Regulation (EU) 2018/1724 (OJ L 295, 21.11.2018, p. 1); it is
  identified here as Regulation (EU) 2018/1724, with the printed number kept in `printedAs`.
* Annex point 16 names Regulation (EU) 2026/2697 without listing provisions; the whole act is
  treated as listed. Points 1 to 15 are all in the version of 21 February 2022 and are not
  dated individually (several amending acts have staggered dates of application).
-/

namespace EuLaw.InternalMarket.IMI

open EuLaw.Time EuLaw.Time.Reg1182_71


/-! ## Dates (Arts. 27 and 30) -/

/-- Art. 30: publication in the Official Journal (OJ L 316, 14.11.2012). -/
def published : Date := ⟨2012, 11, 14⟩

/-- Art. 30: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 30: the Regulation entered into force on 4 December 2012. -/
theorem inForce_eq : inForce = ⟨2012, 12, 4⟩ := by decide

/-- Art. 27: Decision 2008/49/EC is repealed from the entry into force of the Regulation. -/
def decision2008_49RepealedFrom : Date := inForce

/-- Publication of Regulation (EU) 2026/2697, which adds point 16 to the Annex (its Art. 7). -/
def reg2026_2697Published : Date := ⟨2026, 12, 10⟩

/-- Annex point 16: date from which it applies, the entry into force of Regulation (EU)
    2026/2697 "three months following the date of its publication" (its Art. 10). -/
def point16From : Date := reg2026_2697Published.addMonths 3

/-- Annex point 16: the date computed is 10 March 2027, as CELLAR records. -/
theorem point16From_eq : point16From = ⟨2027, 3, 10⟩ := by decide

/-! ## The Annex (Art. 3(1)(a)) -/

/-- The Union acts listed in the Annex, in the order of its points 1 to 16. -/
inductive AnnexAct where
  /-- Point 1: Services Directive 2006/123/EC. -/
  | servicesDirective
  /-- Point 2: Directive 2005/36/EC on professional qualifications. -/
  | professionalQualifications
  /-- Point 3: Directive 2011/24/EU on patients' rights in cross-border healthcare. -/
  | patientsRights
  /-- Point 4: Regulation (EU) No 1214/2011 on cross-border transport of euro cash by road. -/
  | euroCashTransport
  /-- Point 5: Commission Recommendation of 7 December 2001 on SOLVIT. -/
  | solvitRecommendation
  /-- Point 6: Directive 96/71/EC on the posting of workers. -/
  | postingOfWorkers
  /-- Point 7: Directive 2014/67/EU, the Enforcement Directive on posting. -/
  | postingEnforcement
  /-- Point 8: Directive 2014/60/EU on the return of cultural objects. -/
  | culturalObjects
  /-- Point 9: Regulation (EU) 2016/1191 on public documents. -/
  | publicDocuments
  /-- Point 10: Regulation (EU) 2016/1628 on non-road mobile machinery engines. -/
  | nonRoadEngines
  /-- Point 11: Regulation (EU) 2016/679 (GDPR). -/
  | gdpr
  /-- Point 12: Regulation (EU) 2018/1724, single digital gateway (printed as 2018/1725). -/
  | singleDigitalGateway
  /-- Point 13: Directive 2006/22/EC on road transport social legislation enforcement. -/
  | roadTransportSocial
  /-- Point 14: Directive (EU) 2020/1057 on posting drivers. -/
  | postingDrivers
  /-- Point 15: Regulation (EC) No 1071/2009 on road transport operators. -/
  | roadTransportOperators
  /-- Point 16: Regulation (EU) 2026/2697 on the public interface for posting declarations. -/
  | postingPublicInterface
  deriving DecidableEq, Repr

/-- Art. 3(2) and Art. 14(2): whether the listed act is binding. Only the SOLVIT
    Recommendation (Annex point 5) is not. -/
def AnnexAct.binding : AnnexAct → Bool
  | .solvitRecommendation => false
  | _ => true

/-- A point of the Annex: the act, its OJ reference, the provisions on administrative
    cooperation implemented through IMI, and the act that inserted or replaced the point. -/
structure AnnexEntry where
  point : Nat
  act : AnnexAct
  /-- Short title as printed in the Annex. -/
  printedAs : String
  /-- OJ reference as given in the footnote of the Annex. -/
  oj : String
  /-- The provisions listed; empty when the point names the act without provisions. -/
  provisions : List String
  /-- The act that inserted or replaced the point ("original text" for the 2012 text). -/
  insertedBy : String
  /-- First day of application, when it is later than 21 February 2022. -/
  fromDate : Option Date := none
  deriving Repr

/-- The Annex: provisions on administrative cooperation in Union acts implemented by means of
    IMI, as consolidated on 21 February 2022, with point 16 added by Regulation (EU)
    2026/2697. -/
def annex : List AnnexEntry := [
  { point := 1, act := .servicesDirective, printedAs := "Directive 2006/123/EC",
    oj := "OJ L 376, 27.12.2006, p. 36",
    provisions := ["Chapter VI", "Art. 39(5)", "Art. 15(7)"], insertedBy := "original text" },
  { point := 2, act := .professionalQualifications, printedAs := "Directive 2005/36/EC",
    oj := "OJ L 255, 30.9.2005, p. 22",
    provisions := ["Art. 4a", "Art. 4b", "Art. 4c", "Art. 4d", "Art. 4e", "Art. 8", "Art. 21a",
      "Art. 50", "Art. 56", "Art. 56a"],
    insertedBy := "Directive 2013/55/EU (M1)" },
  { point := 3, act := .patientsRights, printedAs := "Directive 2011/24/EU",
    oj := "OJ L 88, 4.4.2011, p. 45", provisions := ["Art. 10(4)"],
    insertedBy := "original text" },
  { point := 4, act := .euroCashTransport, printedAs := "Regulation (EU) No 1214/2011",
    oj := "OJ L 316, 29.11.2011, p. 1", provisions := ["Art. 11(2)"],
    insertedBy := "original text" },
  { point := 5, act := .solvitRecommendation,
    printedAs := "Commission Recommendation of 7 December 2001 (SOLVIT)",
    oj := "OJ L 331, 15.12.2001, p. 79", provisions := ["Chapter I", "Chapter II"],
    insertedBy := "original text" },
  { point := 6, act := .postingOfWorkers, printedAs := "Directive 96/71/EC",
    oj := "OJ L 18, 21.1.1997, p. 1", provisions := ["Art. 4"],
    insertedBy := "Directive 2014/67/EU (M3)" },
  { point := 7, act := .postingEnforcement, printedAs := "Directive 2014/67/EU",
    oj := "OJ L 159, 28.5.2014, p. 11",
    provisions := ["Art. 6", "Art. 7", "Art. 10(3)", "Art. 14", "Art. 15", "Art. 16",
      "Art. 17", "Art. 18"],
    insertedBy := "Directive 2014/67/EU (M3)" },
  { point := 8, act := .culturalObjects, printedAs := "Directive 2014/60/EU",
    oj := "OJ L 159, 28.5.2014, p. 1", provisions := ["Art. 5", "Art. 7"],
    insertedBy := "Directive 2014/60/EU (M2)" },
  { point := 9, act := .publicDocuments, printedAs := "Regulation (EU) 2016/1191",
    oj := "OJ L 200, 26.7.2016, p. 1",
    provisions := ["Art. 14", "Art. 16", "Art. 22(1)", "Art. 22(2)"],
    insertedBy := "Regulation (EU) 2016/1191 (M4)" },
  { point := 10, act := .nonRoadEngines, printedAs := "Regulation (EU) 2016/1628",
    oj := "OJ L 252, 16.9.2016, p. 53", provisions := ["Art. 44"],
    insertedBy := "Regulation (EU) 2016/1628 (M5), as corrected (C1)" },
  { point := 11, act := .gdpr, printedAs := "Regulation (EU) 2016/679",
    oj := "OJ L 119, 4.5.2016, p. 1",
    provisions := ["Art. 56", "Art. 60", "Art. 61", "Art. 62", "Art. 63", "Art. 64", "Art. 65",
      "Art. 66", "Art. 70(1)"],
    insertedBy := "Regulation (EU) 2018/1724 (M6)" },
  { point := 12, act := .singleDigitalGateway,
    printedAs := "Regulation (EU) 2018/1725 [sic] establishing a single digital gateway",
    oj := "OJ L 295, 21.11.2018, p. 39 [sic; the gateway Regulation is at p. 1]",
    provisions := ["Art. 6(4)", "Art. 15", "Art. 19"],
    insertedBy := "Regulation (EU) 2018/1724 (M6)" },
  { point := 13, act := .roadTransportSocial, printedAs := "Directive 2006/22/EC",
    oj := "OJ L 102, 11.4.2006, p. 35", provisions := ["Art. 8"],
    insertedBy := "Directive (EU) 2020/1057 (M7)" },
  { point := 14, act := .postingDrivers, printedAs := "Directive (EU) 2020/1057",
    oj := "OJ L 249, 31.7.2020, p. 49", provisions := ["Art. 1(14)"],
    insertedBy := "Directive (EU) 2020/1057 (M7)" },
  { point := 15, act := .roadTransportOperators, printedAs := "Regulation (EC) No 1071/2009",
    oj := "OJ L 300, 14.11.2009, p. 51", provisions := ["Art. 18(8)"],
    insertedBy := "Regulation (EU) 2020/1055 (M8)" },
  { point := 16, act := .postingPublicInterface, printedAs := "Regulation (EU) 2026/2697",
    oj := "OJ L, 2026/2697, 10.12.2026", provisions := [],
    insertedBy := "Regulation (EU) 2026/2697, Art. 7", fromDate := some point16From }
]

/-- Annex: the points applicable on a date (point 16 only from 10 March 2027). -/
def annexOn (d : Date) : List AnnexEntry :=
  annex.filter fun e => match e.fromDate with
    | none => true
    | some f => decide (f ≤ d)

/-- Annex: the entry for an act, if listed on that date. -/
def entryFor (d : Date) (a : AnnexAct) : Option AnnexEntry :=
  (annexOn d).find? (·.act == a)

/-- Annex point 1: Art. 15(7) of Directive 2006/123/EC goes through IMI "unless a
    notification ... is made in accordance with Directive 98/34/EC". -/
def provisoExcludes (a : AnnexAct) (provision : String) (notifiedUnder98_34 : Bool) : Bool :=
  a == .servicesDirective && provision == "Art. 15(7)" && notifiedUnder98_34

/-- Art. 3(1)(a) and the Annex: the provision of the act is implemented through IMI on that
    date. A point without listed provisions covers the whole act. -/
def listed (d : Date) (a : AnnexAct) (provision : String)
    (notifiedUnder98_34 : Bool := false) : Bool :=
  match entryFor d a with
  | none => false
  | some e => (e.provisions.isEmpty || e.provisions.contains provision) &&
      !provisoExcludes a provision notifiedUnder98_34

/-- Art. 3(1): the legal basis of an exchange in IMI. -/
inductive Basis where
  /-- Art. 3(1)(a): a provision of an act listed in the Annex. -/
  | annex (act : AnnexAct) (provision : String) (notifiedUnder98_34 : Bool := false)
  /-- Art. 3(1)(b) and Art. 4(1): a pilot project; whether the implementing act determining
      its provisions and modalities has been adopted. -/
  | pilot (implementingActAdopted : Bool)
  /-- Art. 22: national use between competent authorities of one Member State. -/
  | national
  /-- Art. 29(3): the pilot project on Art. 3(4) to (6) of Directive 2000/31/EC, launched
      notwithstanding Art. 4(1). -/
  | ecommercePilot
  /-- Any other cooperation. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1): IMI may be used for the exchange (national use is governed by Art. 22). -/
def inScope (d : Date) : Basis → Bool
  | .annex a p n => listed d a p n
  | .pilot adopted => adopted
  | .ecommercePilot => true
  | .national => false
  | .other => false

/-- Art. 3(2): IMI makes no provision of a non-binding act mandatory; the provisions it
    implements bind only when the listed act does. -/
def mandatoryThroughIMI (a : AnnexAct) : Bool := a.binding

/-- Art. 29(3): last day for the evaluation of the e-commerce pilot project (Art. 3(4) to (6) of
    Directive 2000/31/EC), two years after its launch. -/
def ecommercePilotEvaluationDue (launch : Date) : Date := launch.addMonths 24

/-! ## IMI actors (Arts. 5 to 8) -/

/-- Art. 5(g): the IMI actors; Art. 6(1) and (2) distinguish the national coordinator from
    additional coordinators. -/
inductive Actor where
  /-- Art. 5(f) and Art. 7. -/
  | competentAuthority
  /-- Art. 6(1): the one national IMI coordinator of a Member State. -/
  | nationalCoordinator
  /-- Art. 6(2): any further IMI coordinator. -/
  | additionalCoordinator
  /-- Art. 8. -/
  | commission
  /-- Art. 5(g) and Art. 8(1)(f): Union bodies, offices and agencies. -/
  | unionBody
  deriving DecidableEq, Repr

/-- Art. 5(g): all kinds of IMI actor. -/
def Actor.all : List Actor :=
  [.competentAuthority, .nationalCoordinator, .additionalCoordinator, .commission, .unionBody]

/-- Art. 5(e): IMI coordinators. -/
def Actor.isCoordinator : Actor → Bool
  | .nationalCoordinator | .additionalCoordinator => true
  | _ => false

/-- Arts. 6(1)(a), 8(1)(c) and 8(1)(f): who registers or grants access to an actor. -/
inductive Registrar where
  | commission
  | nationalCoordinator
  deriving DecidableEq, Repr

/-- Arts. 6(1)(a), 8(1)(c), 8(1)(f): the national coordinator is registered by the Commission;
    other coordinators and competent authorities by (or with validation of) the national
    coordinator; Union bodies are granted access by the Commission. -/
def registeredBy : Actor → Option Registrar
  | .nationalCoordinator => some .commission
  | .additionalCoordinator => some .nationalCoordinator
  | .competentAuthority => some .nationalCoordinator
  | .unionBody => some .commission
  | .commission => none

/-- Art. 6(1) and (2): the coordinators appointed by a Member State are valid when exactly one
    is the national IMI coordinator. -/
def appointmentsValid (coordinators : List Actor) : Bool :=
  coordinators.all Actor.isCoordinator &&
    (coordinators.filter (· == .nationalCoordinator)).length == 1

/-- Arts. 6(4) and 7(3): the actors that the Regulation declares controllers of their own
    processing. The articles modelled do not declare the Commission or Union bodies
    controllers. -/
def declaredController : Actor → Bool
  | .competentAuthority | .nationalCoordinator | .additionalCoordinator => true
  | _ => false

/-- Art. 6(4): a coordinator acting as competent authority has the same access rights as a
    competent authority. -/
def accessRole (a : Actor) (actingAsCompetentAuthority : Bool) : Actor :=
  if a.isCoordinator && actingAsCompetentAuthority then .competentAuthority else a

/-- Art. 8(3), with Art. 29(2): the Commission may take part in a procedure involving personal
    data only where an act listed in the Annex requires it, or for SOLVIT under the earlier
    arrangements. -/
def commissionMayParticipate (personalData requiredByAnnexAct solvit : Bool) : Bool :=
  !personalData || requiredByAnnexAct || solvit

/-- Art. 21(1), (2): the supervisor of an actor's processing. -/
inductive Supervisor where
  | nationalSupervisoryAuthority
  | edps
  deriving DecidableEq, Repr

/-- Art. 21(1): national supervisory authorities for actors of the Member States; Art. 21(2):
    the EDPS for the Commission and Union bodies. -/
def supervisor : Actor → Supervisor
  | .commission | .unionBody => .edps
  | _ => .nationalSupervisoryAuthority

/-! ## Access rights and purpose (Arts. 9, 12 and 13) -/

/-- Art. 9(1) and Art. 12: who tries to access IMI. -/
inductive Accessor where
  /-- Art. 5(h): a natural person working under the authority of an IMI actor. -/
  | user (actor : Actor) (actingAsCompetentAuthority : Bool := false)
  /-- Art. 5(i): a natural or legal person other than an IMI user. -/
  | external
  deriving DecidableEq, Repr

/-- Art. 9: the facts of an access to IMI. -/
structure AccessCase where
  accessor : Accessor
  /-- Art. 5(h): registered in IMI on behalf of the actor. -/
  registered : Bool := true
  /-- Art. 9(2), (3): access rights granted in the internal market area concerned. -/
  areaGranted : Bool := true
  /-- Art. 9(4): need to know. -/
  needToKnow : Bool := true
  /-- The information includes personal data. -/
  personalData : Bool := true
  /-- Art. 9(6): the actor participates in the administrative cooperation procedure. -/
  participates : Bool := true
  /-- Art. 5(j), Art. 14(1): the data are blocked. -/
  blocked : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 9(1), (3), (4), (6), 5(j) and 12: access through the normal interface of IMI. -/
def mayAccess (c : AccessCase) : Bool :=
  match c.accessor with
  | .external => false
  | .user _ _ => c.registered && c.areaGranted &&
      (!c.personalData || (c.needToKnow && c.participates && !c.blocked))

/-- Art. 9(5) and Art. 13: use of personal data for a purpose other than the original one is
    allowed only when compatible or when national law explicitly provides for it; data
    submitted by data subjects only for the purposes for which they were submitted. -/
def useAllowed (samePurpose compatible nationalLawProvides submittedByDataSubject : Bool) :
    Bool :=
  if submittedByDataSubject then samePurpose
  else samePurpose || compatible || nationalLawProvides

/-- Art. 12: the grounds on which external actors may interact with IMI through separate
    technical means. -/
inductive ExternalGround where
  /-- Art. 12(a): provided for by a Union act. -/
  | unionAct
  /-- Art. 12(b): provided for in an implementing act under Art. 11. -/
  | implementingAct
  /-- Art. 12(c): requests by data subjects under Art. 19. -/
  | dataSubjectRequest
  /-- Art. 29(2): the existing facility for external actors under the SOLVIT Recommendation,
      notwithstanding Art. 12(a) and (b). -/
  | solvitFacility
  deriving DecidableEq, Repr

/-- Arts. 12 and 29(2): an interaction of an external actor is allowed when one ground applies. -/
def externalInteractionAllowed (grounds : List ExternalGround) : Bool := !grounds.isEmpty

/-! ## Retention of personal data (Arts. 14, 15 and 29) -/

/-- Art. 14(1) second subparagraph and Art. 29(2), (4): the period applicable to blocking. -/
inductive ExtendedPeriod where
  /-- Art. 14(1) first subparagraph: six months as a general rule. -/
  | standard
  /-- Art. 14(1) second subparagraph: a longer period provided for in an act listed in the
      Annex, in months. -/
  | annexAct (months : Nat)
  /-- Art. 29(2): SOLVIT, 18 months. -/
  | solvit
  /-- Art. 29(4): a period decided under Art. 36 of Directive 2006/123/EC, in months. -/
  | servicesDirectiveArt36 (months : Nat)
  deriving DecidableEq, Repr

/-- Arts. 14(1), 29(2) and 29(4): the latest blocking date, in months after formal closure. -/
def ExtendedPeriod.capMonths : ExtendedPeriod → Nat
  | .standard => 6
  | .annexAct m => max 6 (min m 18)
  | .solvit => 18
  | .servicesDirectiveArt36 m => min m 18

/-- Art. 14(5): a request for early deletion by a competent authority. -/
structure EarlyDeletion where
  requested : Date
  dataSubjectConsent : Bool
  deriving DecidableEq, Repr

/-- Art. 14(2): a repository of information for future reference. -/
structure Repository where
  act : AnnexAct
  dataSubjectConsent : Bool
  providedByAct : Bool
  /-- Last day for which the data are needed for the repository. -/
  neededUntil : Date
  deriving DecidableEq, Repr

/-- Art. 14(2): the repository must be required by a binding act listed in the Annex, and rest
    on the data subject's consent or on that act. -/
def Repository.lawful (r : Repository) : Bool :=
  r.act.binding && (r.dataSubjectConsent || r.providedByAct)

/-- Art. 14: personal data processed in an administrative cooperation procedure. -/
structure Procedure where
  /-- Art. 5(k): the date of formal closure. -/
  closure : Date
  period : ExtendedPeriod := .standard
  /-- Art. 14(1): the date from which the data are no longer necessary, if earlier known. -/
  noLongerNecessary : Option Date := none
  earlyDeletion : Option EarlyDeletion := none
  repository : Option Repository := none
  deriving DecidableEq, Repr

/-- Art. 14(1): last day before the data must be blocked at the latest. -/
def blockingCap (p : Procedure) : Nat := Period.lastDay p.closure (.months p.period.capMonths)

/-- Art. 14(1): last day on which the data may be active: the earlier of the day they are no
    longer necessary and the cap. -/
def blockDay (p : Procedure) : Nat :=
  match p.noLongerNecessary with
  | some n => min n.toDays (blockingCap p)
  | none => blockingCap p

/-- Art. 14(4): three years after formal closure. -/
def threeYearDay (p : Procedure) : Nat := Period.lastDay p.closure (.years 3)

/-- Arts. 14(4) and 14(5): last day on which the data exist in IMI. -/
def deleteDay (p : Procedure) : Nat :=
  match p.earlyDeletion with
  | some e => if e.dataSubjectConsent then min e.requested.toDays (threeYearDay p)
      else threeYearDay p
  | none => threeYearDay p

/-- Art. 14(2): the data are held in a lawful repository on that date. -/
def inRepository (p : Procedure) (d : Date) : Bool :=
  match p.repository with
  | some r => r.lawful && decide (d.toDays ≤ r.neededUntil.toDays)
  | none => false

/-- Arts. 5(j), 14 and 15: the state of personal data in IMI. -/
inductive Status where
  | active
  | blocked
  | deleted
  | inRepository
  deriving DecidableEq, Repr

/-- Art. 14: the state of the data of a procedure on a date. -/
def statusAt (p : Procedure) (d : Date) : Status :=
  if inRepository p d then .inRepository
  else if deleteDay p < d.toDays then .deleted
  else if blockDay p < d.toDays then .blocked
  else .active

/-- Arts. 14(3) and 15(3): processing of blocked data. -/
inductive BlockedUse where
  | storage
  /-- Proof of an information exchange by means of IMI. -/
  | proofOfExchange
  | other
  deriving DecidableEq, Repr

/-- Art. 14(3): blocked data are only stored, or processed as proof of an exchange with the
    data subject's consent unless overriding reasons in the public interest apply. -/
def blockedUseAllowed (u : BlockedUse) (consent overridingPublicInterest : Bool) : Bool :=
  match u with
  | .storage => true
  | .proofOfExchange => consent || overridingPublicInterest
  | .other => false

/-- Art. 15(3): blocked data of former IMI users are only stored or processed as proof of an
    exchange. -/
def userBlockedUseAllowed : BlockedUse → Bool
  | .storage | .proofOfExchange => true
  | .other => false

/-- Art. 14(7): IMI actors may involve the coordinators in a procedure inactive without
    justification for longer than two months. -/
def mayInvolveCoordinator (lastActivity today : Date) (justified : Bool) : Bool :=
  !justified && decide (Period.lastDay lastActivity (.months 2) < today.toDays)

/-- Art. 15: an IMI user's record; the date on which the person ceased to be a user. -/
structure UserRecord where
  ceased : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 15(2), (3): data stored while the person is a user, blocked for three years from the
    day the person ceases to be a user, then deleted. -/
def userStatus (u : UserRecord) (d : Date) : Status :=
  match u.ceased with
  | none => .active
  | some c =>
    if d.toDays < c.toDays then .active
    else if d.toDays ≤ Period.lastDay c (.years 3) then .blocked
    else .deleted

/-! ## Special categories (Art. 16) -/

/-- Art. 16(1): special categories of data only on a ground of Art. 9(2) GDPR (formerly
    Art. 8(2) and (4) of Directive 95/46/EC) and with appropriate safeguards. -/
def specialCategoriesAllowed (grounds : List GDPR.LawfulBasis.Art9Condition)
    (safeguards : Bool) : Bool :=
  !grounds.isEmpty && safeguards

/-- Art. 16(2): data on offences, convictions and security measures, including sanctions and
    good repute, only where a Union act provides for it or with explicit consent, subject to
    safeguards. -/
def criminalDataAllowed (providedByUnionAct explicitConsent safeguards : Bool) : Bool :=
  (providedByUnionAct || explicitConsent) && safeguards

/-! ## Rights of data subjects (Art. 19) -/

/-- Art. 19(1): the rights IMI actors must make effective: access, correction of inaccurate or
    incomplete data, and deletion of unlawfully processed data (GDPR Arts. 15 to 17). -/
def art19Right : GDPR.Rights.Right → Bool
  | .access | .rectification | .erasure => true
  | _ => false

/-- Art. 19(1): deletion is owed under the Regulation only for unlawfully processed data. -/
def deletionOwed (unlawfullyProcessed : Bool) : Bool := unlawfullyProcessed

/-- Art. 19(1): last day for correction or deletion, 30 days after receipt of the request by
    the IMI actor responsible (Regulation 1182/71). -/
def correctionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 30)

/-- Art. 19(1): the correction or deletion carried out on `done` is in time. -/
def correctionOnTime (hol : List Date) (received done : Date) : Bool :=
  decide (done.toDays ≤ correctionDeadline hol received)

/-- Art. 19(1) and GDPR Art. 12(3): the one-month time limit that the GDPR sets for the same
    request (for comparison; GDPR `Rights.oneMonthDeadline`). -/
def gdprOneMonth (hol : List Date) (received : Date) : Nat :=
  GDPR.Rights.oneMonthDeadline hol { right := .rectification, receipt := received }

/-- Art. 19(2): when the accuracy or lawfulness of blocked data is contested, that fact and the
    corrected information are recorded. -/
def contestRecorded (contested factRecorded correctedRecorded : Bool) : Bool :=
  !contested || (factRecorded && correctedRecorded)

/-! ## National use and third countries (Arts. 22 and 23) -/

/-- Art. 22: an envisaged national use of IMI. -/
structure NationalUse where
  /-- Art. 22(1)(a). -/
  noSubstantialChanges : Bool
  /-- Art. 22(1)(b): notified to the supervisory authority where national law requires it. -/
  notifiedWhereRequired : Bool
  /-- Art. 22(1)(c). -/
  noNegativeImpact : Bool
  /-- Art. 22(2): systematic use for national purposes. -/
  systematic : Bool := false
  /-- Art. 22(2): prior approval of the Commission. -/
  commissionApproval : Bool := false
  deriving DecidableEq, Repr

/-- Art. 22(1), (2): the national use is allowed. -/
def nationalUseAllowed (n : NationalUse) : Bool :=
  n.noSubstantialChanges && n.notifiedWhereRequired && n.noNegativeImpact &&
    (!n.systematic || n.commissionApproval)

/-- Art. 23(1): an exchange with a counterpart in a third country. -/
structure ThirdCountryExchange where
  /-- Art. 23(1)(a): a provision of an act listed in the Annex and an equivalent provision of
      the third country's law. -/
  annexProvision : Bool
  equivalentProvision : Bool
  /-- Art. 23(1)(b)(i) to (iii): the international agreement provides for the application of
      the provision, the use of IMI, and the principles and modalities of the exchange. -/
  agreementApplication : Bool
  agreementUseOfIMI : Bool
  agreementModalities : Bool
  /-- Art. 23(1)(c): the third country and the date. -/
  destination : GDPR.Transfers.Destination
  importer : GDPR.Transfers.Importer := {}
  date : Date
  deriving DecidableEq, Repr

/-- Art. 23(1)(c): an adequacy decision in force (GDPR Art. 45, formerly Art. 25(6) of
    Directive 95/46/EC). -/
def ThirdCountryExchange.adequate (x : ThirdCountryExchange) : Bool :=
  (GDPR.Transfers.adequacyFor x.destination x.importer x.date).isSome

/-- Art. 23(1): all conditions are met. -/
def thirdCountryAllowed (x : ThirdCountryExchange) : Bool :=
  x.annexProvision && x.equivalentProvision && x.agreementApplication && x.agreementUseOfIMI &&
    x.agreementModalities && x.adequate

/-! ## Committee, reports and costs (Arts. 24 to 26) -/

/-- Art. 24(2), (3): the comitology procedures (Arts. 4 and 5 of Regulation 182/2011). -/
inductive Comitology where
  | advisory
  | examination
  deriving DecidableEq, Repr

/-- Arts. 4(1) and 11: the implementing acts provided for by the Regulation. -/
inductive ImplementingAct where
  /-- Art. 4(1): pilot projects. -/
  | pilotProject
  /-- Art. 11: technical functionality and procedural arrangements. -/
  | procedureArrangements
  deriving DecidableEq, Repr

/-- Art. 4(1) and Art. 11, with Art. 24: examination procedure for pilot projects, advisory
    procedure for the arrangements of Art. 11. -/
def comitologyFor : ImplementingAct → Comitology
  | .pilotProject => .examination
  | .procedureArrangements => .advisory

/-- Art. 25(2): the `k`th report to the EDPS (k = 0 is due by 5 December 2017). -/
def edpsReportDue (k : Nat) : Date := ⟨2017 + 5 * k, 12, 5⟩

/-- Art. 25(1): the report on the functioning of IMI is yearly. -/
def functioningReportsPerYear : Nat := 1

/-- Art. 26: kinds of cost. -/
inductive CostItem where
  /-- Art. 26(1): development, promotion, operation and maintenance of IMI. -/
  | centralSystem
  /-- Art. 26(2): operations at Member State level, training, promotion, helpdesk and national
      administration. -/
  | memberStateOperations
  deriving DecidableEq, Repr

/-- Art. 26: who bears a cost. -/
inductive CostBearer where
  | unionBudget
  | memberState
  /-- Art. 26(1), Art. 22(2), Art. 26(2): as set in a national-use agreement or Union act. -/
  | asAgreed
  deriving DecidableEq, Repr

/-- Art. 26(1), (2): the Union budget bears the central costs (without prejudice to
    agreements under Art. 22(2)); each Member State its own, unless a Union act otherwise
    stipulates. -/
def costBearer (c : CostItem) (nationalUseAgreement unionActStipulates : Bool) : CostBearer :=
  match c with
  | .centralSystem => if nationalUseAgreement then .asAgreed else .unionBudget
  | .memberStateOperations => if unionActStipulates then .asAgreed else .memberState

/-! ## Theorems -/

/-- Helper for Art. 14: `addMonths` is monotone in the number of months (on keys). -/
theorem addMonths_key_le (d : Date) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).key ≤ (d.addMonths n).key := by
  simp only [Date.addMonths, Date.key]
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  have h2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
  rcases Nat.lt_or_eq_of_le h with h | h
  · omega
  · subst h; omega

/-- Helper for Art. 14: `addMonths` is monotone in the number of months (on day numbers). -/
theorem addMonths_toDays_le {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).toDays ≤ (d.addMonths n).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
    (addMonths_key_le d h)

/-- Arts. 14(1), 29(2), 29(4): no blocking period exceeds 18 months. -/
theorem capMonths_le_eighteen (e : ExtendedPeriod) : e.capMonths ≤ 18 := by
  cases e <;> simp only [ExtendedPeriod.capMonths] <;> omega

/-- Art. 14(1): a longer period under an act listed in the Annex is never shorter than the
    general six months. -/
theorem annexAct_ge_six (m : Nat) : 6 ≤ (ExtendedPeriod.annexAct m).capMonths := by
  simp only [ExtendedPeriod.capMonths]; omega

/-- Art. 29(4): counterexample, a period decided under Art. 36 of the Services Directive can
    be shorter than six months, since it applies notwithstanding Art. 14(1). -/
theorem servicesDirective_may_be_shorter :
    (ExtendedPeriod.servicesDirectiveArt36 3).capMonths < ExtendedPeriod.standard.capMonths := by
  decide

/-- Art. 14(1): the data are blocked no later than the cap. -/
theorem blockDay_le_cap (p : Procedure) : blockDay p ≤ blockingCap p := by
  unfold blockDay
  cases p.noLongerNecessary with
  | none => exact Nat.le_refl _
  | some n => exact Nat.min_le_right _ _

/-- Art. 14(1): the cap is never later than 18 months after formal closure. -/
theorem blockingCap_le_eighteen (p : Procedure) (hv : p.closure.Valid) :
    blockingCap p ≤ Period.lastDay p.closure (.months 18) := by
  unfold blockingCap
  simp only [Period.lastDay]
  exact addMonths_toDays_le hv (capMonths_le_eighteen _)

/-- Arts. 14(1) and 14(4): 18 months end no later than three years after formal closure. -/
theorem eighteen_le_threeYears {c : Date} (hv : c.Valid) :
    Period.lastDay c (.months 18) ≤ Period.lastDay c (.years 3) := by
  simp only [Period.lastDay]
  exact addMonths_toDays_le hv (by omega)

/-- Arts. 14(4) and 14(5): the data never exist after three years from formal closure. -/
theorem deleteDay_le_threeYears (p : Procedure) : deleteDay p ≤ threeYearDay p := by
  unfold deleteDay
  cases p.earlyDeletion with
  | none => exact Nat.le_refl _
  | some e =>
    dsimp only
    split
    · exact Nat.min_le_right _ _
    · exact Nat.le_refl _

/-- Art. 14: outside a repository, personal data are never kept beyond three years after the
    formal closure of the procedure. -/
theorem never_kept_beyond_three_years (p : Procedure) (d : Date) (hr : p.repository = none)
    (hd : threeYearDay p < d.toDays) : statusAt p d = .deleted := by
  have h1 := deleteDay_le_threeYears p
  have h2 : inRepository p d = false := by simp [inRepository, hr]
  have h3 : deleteDay p < d.toDays := by omega
  simp [statusAt, h2, h3]

/-- Art. 14(1): outside a repository under Art. 14(2), data are never active (accessible
    through the normal interface) later than 18 months after formal closure. -/
theorem never_active_beyond_eighteen_months (p : Procedure) (d : Date) (hv : p.closure.Valid)
    (h : statusAt p d = .active) : d.toDays ≤ Period.lastDay p.closure (.months 18) := by
  have h1 := blockDay_le_cap p
  have h2 := blockingCap_le_eighteen p hv
  unfold statusAt at h
  by_cases hr : inRepository p d = true
  · simp [hr] at h
  · by_cases hx : deleteDay p < d.toDays
    · simp [hr, hx] at h
    · by_cases hb : blockDay p < d.toDays
      · simp [hr, hx, hb] at h
      · omega

/-- Art. 14(1) first subparagraph: under the general rule, data are never active later than
    six months after formal closure. -/
theorem standard_never_active_beyond_six_months (p : Procedure) (d : Date)
    (hp : p.period = .standard) (h : statusAt p d = .active) :
    d.toDays ≤ Period.lastDay p.closure (.months 6) := by
  have h1 := blockDay_le_cap p
  have h2 : blockingCap p = Period.lastDay p.closure (.months 6) := by
    simp [blockingCap, hp, ExtendedPeriod.capMonths]
  unfold statusAt at h
  by_cases hr : inRepository p d = true
  · simp [hr] at h
  · by_cases hx : deleteDay p < d.toDays
    · simp [hr, hx] at h
    · by_cases hb : blockDay p < d.toDays
      · simp [hr, hx, hb] at h
      · omega

/-- Art. 14(4): once deleted, data stay deleted (outside a repository). -/
theorem deleted_stays_deleted (p : Procedure) {d d' : Date} (hr : p.repository = none)
    (h : statusAt p d = .deleted) (hle : d ≤ d') : statusAt p d' = .deleted := by
  have h2 : ∀ x, inRepository p x = false := fun x => by simp [inRepository, hr]
  have hle' : d.toDays ≤ d'.toDays := hle
  by_cases hx : deleteDay p < d.toDays
  · have h3 : deleteDay p < d'.toDays := by omega
    simp [statusAt, h2, h3]
  · unfold statusAt at h
    by_cases hb : blockDay p < d.toDays
    · simp [h2, hx, hb] at h
    · simp [h2, hx, hb] at h

/-- Art. 14(5): early deletion with consent never extends the retention. -/
theorem early_deletion_not_later (p : Procedure) (e : EarlyDeletion)
    (he : p.earlyDeletion = some e) (hc : e.dataSubjectConsent = true) :
    deleteDay p ≤ e.requested.toDays := by
  simp only [deleteDay, he, hc, ite_true]
  exact Nat.min_le_left _ _

/-- Art. 14(2): a register of professionals kept under Directive 2005/36/EC with the data
    subject's consent, needed until 1 January 2035, for a procedure closed on 15 January
    2026. -/
def repositoryExample : Procedure where
  closure := ⟨2026, 1, 15⟩
  repository := some
    { act := .professionalQualifications, dataSubjectConsent := true, providedByAct := false,
      neededUntil := ⟨2035, 1, 1⟩ }

/-- Art. 14(2): counterexample, data in a lawful repository may be kept beyond three years. -/
theorem repository_beyond_three_years :
    statusAt repositoryExample ⟨2030, 6, 1⟩ = .inRepository := by
  decide

/-- Art. 14(2): a repository under the SOLVIT Recommendation (not binding) is not lawful. -/
theorem solvit_no_repository (c n : Bool) (d : Date) :
    Repository.lawful
      { act := .solvitRecommendation, dataSubjectConsent := c, providedByAct := n,
        neededUntil := d } = false := by
  simp [Repository.lawful, AnnexAct.binding]

/-- Art. 14: non-vacuity, a procedure closed on 15 January 2026 is active on 1 May 2026,
    blocked on 1 August 2026 and deleted on 1 February 2029. -/
theorem schedule_witness :
    statusAt { closure := ⟨2026, 1, 15⟩ } ⟨2026, 5, 1⟩ = .active ∧
    statusAt { closure := ⟨2026, 1, 15⟩ } ⟨2026, 8, 1⟩ = .blocked ∧
    statusAt { closure := ⟨2026, 1, 15⟩ } ⟨2029, 2, 1⟩ = .deleted := by
  decide

/-- Art. 15(3): the data of a former IMI user are deleted after three years. -/
theorem user_data_deleted_after_three_years (u : UserRecord) (c d : Date) (hv : c.Valid)
    (hc : u.ceased = some c) (hd : Period.lastDay c (.years 3) < d.toDays) :
    userStatus u d = .deleted := by
  have h := Date.toDays_le_addMonths hv (12 * 3)
  simp only [Period.lastDay] at hd
  have h1 : ¬ d.toDays < c.toDays := by omega
  have h2 : ¬ d.toDays ≤ (c.addMonths (12 * 3)).toDays := by omega
  simp [userStatus, hc, Period.lastDay, h1, h2]

/-- Art. 15(2): the data of a current IMI user are kept. -/
theorem current_user_active (d : Date) : userStatus {} d = .active := rfl

/-- Art. 14(3): blocked data are never processed for other purposes. -/
theorem blocked_other_never (c o : Bool) : blockedUseAllowed .other c o = false := rfl

/-- Art. 14(3): without consent or overriding public interest, blocked data serve only for
    storage. -/
theorem blocked_proof_needs_consent :
    blockedUseAllowed .proofOfExchange false false = false := rfl

/-- Arts. 5(j) and 9: blocked personal data are not accessible to any IMI user. -/
theorem blocked_not_accessible (c : AccessCase) (hp : c.personalData = true)
    (hb : c.blocked = true) : mayAccess c = false := by
  unfold mayAccess
  cases c.accessor <;> simp [hp, hb]

/-- Arts. 9(1) and 12: external actors never access IMI. -/
theorem external_never_access (c : AccessCase) (h : c.accessor = .external) :
    mayAccess c = false := by
  simp [mayAccess, h]

/-- Art. 9(6): actors not participating in a procedure have no access to its personal data. -/
theorem non_participant_no_access (c : AccessCase) (hp : c.personalData = true)
    (hn : c.participates = false) : mayAccess c = false := by
  unfold mayAccess
  cases c.accessor <;> simp [hp, hn]

/-- Art. 9: non-vacuity, a registered user with all rights reads the personal data of a
    procedure in which the actor participates. -/
theorem access_witness : mayAccess { accessor := .user .competentAuthority } = true := rfl

/-- Art. 6(4): a coordinator acting as competent authority has the access rights of a
    competent authority. -/
theorem coordinator_as_competent_authority (a : Actor) (h : a.isCoordinator = true) :
    accessRole a true = .competentAuthority := by
  simp [accessRole, h]

/-- Art. 8(3): without a requirement in an act listed in the Annex (and outside SOLVIT), the
    Commission takes no part in procedures involving personal data. -/
theorem commission_excluded : commissionMayParticipate true false false = false := rfl

/-- Art. 6(1): two national coordinators are not allowed. -/
theorem two_national_coordinators_invalid :
    appointmentsValid [.nationalCoordinator, .nationalCoordinator] = false := by decide

/-- Art. 21: the Commission and Union bodies are supervised by the EDPS, every other actor by
    a national supervisory authority. -/
theorem supervisor_edps_iff (a : Actor) :
    supervisor a = .edps ↔ (a = .commission ∨ a = .unionBody) := by
  cases a <;> decide

/-- Art. 19(1): the correction deadline is never shorter than 30 days. -/
theorem thirty_days_le_correctionDeadline (hol : List Date) (received : Date) :
    received.toDays + 30 ≤ correctionDeadline hol received :=
  days_le_periodEnd hol received 30

/-- Art. 3(2): the SOLVIT Recommendation is not made mandatory through IMI. -/
theorem solvit_not_mandatory : mandatoryThroughIMI .solvitRecommendation = false := rfl

/-- Annex point 16: Regulation (EU) 2026/2697 is not listed before 10 March 2027 and is from
    that day. -/
theorem point16_dates :
    listed ⟨2027, 3, 9⟩ .postingPublicInterface "Art. 6" = false ∧
    listed ⟨2027, 3, 10⟩ .postingPublicInterface "Art. 6" = true := by
  decide

/-- Annex: the Annex has 16 points, numbered in order. -/
theorem annex_points : annex.map (·.point) = (List.range 16).map (· + 1) := by decide

/-- Art. 16(1): without a ground of Art. 9(2) GDPR special categories are never processed. -/
theorem special_needs_ground (s : Bool) : specialCategoriesAllowed [] s = false := rfl

/-- Art. 22(2): systematic national use requires the Commission's prior approval. -/
theorem systematic_needs_approval (n : NationalUse) (hs : n.systematic = true)
    (ha : n.commissionApproval = false) : nationalUseAllowed n = false := by
  simp [nationalUseAllowed, hs, ha]

/-- Art. 23(1)(c): no exchange with a third country lacking an adequacy decision. -/
theorem third_country_needs_adequacy (x : ThirdCountryExchange) (h : x.adequate = false) :
    thirdCountryAllowed x = false := by
  simp [thirdCountryAllowed, h]

end EuLaw.InternalMarket.IMI
