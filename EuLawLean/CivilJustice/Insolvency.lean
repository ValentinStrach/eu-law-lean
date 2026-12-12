import EuLawLean.CivilJustice.Jurisdiction
import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EU) 2015/848 on insolvency proceedings (recast)

Source: Regulation (EU) 2015/848 of the European Parliament and of the Council of 20 May 2015 on
insolvency proceedings (recast), OJ L 141, 5.6.2015, p. 19, ELI
<http://data.europa.eu/eli/reg/2015/848/oj>. Text used: the consolidated version
02015R0848-20251106 retrieved from CELLAR, which incorporates Regulations (EU) 2017/353 and
2018/946 (Annexes A and B replaced), 2021/2260 (Annexes A and B replaced), 2023/2844
(digitalisation of judicial cooperation) and 2025/2073 (OJ L, 17.10.2025, Annexes amended), and
the corrigenda of OJ L 349, 21.12.2016, p. 9 and OJ L 90433, 19.5.2025 (2021/2260). CELLAR records
no amending act after 2025/2073, so the consolidated text is current.

Territorial application: Denmark does not take part in the Regulation and is not bound by it
(recital 88 of the original text); Annex A lists proceedings for the 26 other Member States only.
Denmark is therefore treated like a third State here (`participates`). Member State types are
reused from `EuLaw.CivilJustice.BrusselsIa.Country`.

## Checked figures and rules

* Art. 1(1): public collective proceedings based on insolvency law, for rescue, adjustment of
  debt, reorganisation or liquidation, with (a) divestment and a practitioner, (b) court control,
  or (c) a court or statutory stay; listed in Annex A. Art. 1(2): insurance undertakings, credit
  institutions, investment firms covered by Directive 2001/24/EC and collective investment
  undertakings are excluded.
* Art. 2(4): "insolvency proceedings" are the proceedings listed in Annex A. Art. 2(10):
  an establishment is a place of operations used in the 3 months before the request to open
  main proceedings.
* Art. 3(1): COMI; presumptions in the absence of proof to the contrary: registered office
  (3-month look-back), principal place of business of a self-employed individual (3-month
  look-back), habitual residence of any other individual (6-month look-back).
* Art. 3(2) to (4): territorial proceedings need an establishment; proceedings opened after main
  proceedings are secondary; independent territorial proceedings before main proceedings only
  under Art. 3(4)(a) or (b); they become secondary once main proceedings are opened.
* Art. 4: examination of jurisdiction of the court's own motion; the judgment states whether
  jurisdiction rests on Art. 3(1) or (2).
* Art. 5: the debtor or any creditor may challenge the opening of main proceedings on grounds
  of international jurisdiction; others or other grounds only where national law so provides.
* Art. 6(1): jurisdiction of the opening State for actions deriving directly from the
  proceedings (avoidance actions).
* Art. 7: lex concursus. Arts. 8 to 18: rights in rem (8), set-off (9), reservation of title
  (10), immoveable property contracts (11), payment systems (12), employment (13), registered
  rights (14), unitary patents and EU trade marks (15), detrimental acts (16), third-party
  purchasers (17), pending lawsuits and arbitration (18). Arts. 8(4), 9(2), 10(3): avoidance
  actions under Art. 7(2)(m) remain available.
* Arts. 19 and 20: automatic recognition from the moment the judgment becomes effective;
  same effects as in the opening State as long as no secondary proceedings are opened.
* Art. 34: secondary proceedings restricted to local assets.
* Art. 36: undertaking: written, in the local official language, approved by the known local
  creditors; binding on the estate.
* Art. 37(2): request for secondary proceedings within 30 days of notice of the approval of the
  undertaking. Art. 38(2): no secondary proceedings if the undertaking adequately protects the
  local creditors; Art. 38(3): stay of opening for at most 3 months.
* Art. 55(6): the period for a foreign creditor to lodge claims is not less than 30 days
  following publication in the insolvency register.
* Arts. 61 to 77: group coordination: objections within 30 days of receipt of notice
  (Art. 64(2)); an objecting member is not included (Art. 65); choice of court by two thirds of
  the practitioners (Art. 66(1)); opening only after the objection period (Art. 68(1)); stay of
  up to 6 months at the coordinator's request (Art. 72(2)(e)); costs deemed agreed absent
  objection within 30 days (Art. 77(3)).
* Art. 84(1) and Art. 92: applies to proceedings opened from 26 June 2017.
* Annex A: number of national proceedings listed per Member State in the consolidated version,
  with the entries limited in time (Italy until 14 July 2022, Luxembourg until 1 November 2023).

## Case law (operative parts read on CELLAR)

* C-341/04 Eurofood IFSC (Grand Chamber, 2 May 2006), on Regulation 1346/2000, point 1: the
  registered-office presumption can be rebutted only by factors which are both objective and
  ascertainable by third parties; where a subsidiary carries on business at its registered
  office, the mere fact that its economic choices are or can be controlled by a parent company in
  another Member State is not enough. Point 2: the main proceedings must be recognised without
  review of the opening court's jurisdiction. Both carried forward by Arts. 3(1) and 19.
* C-253/19 MH and NI (Ninth Chamber, 16 July 2020): the habitual-residence presumption of
  Art. 3(1), fourth subparagraph, is not rebutted solely because the individual's only immovable
  property is located outside the Member State of habitual residence.

## Assumptions

* The look-back "within the 3-month (6-month) period prior to the request" is read as: the move
  took place no later than the request and the request is no later than the move plus 3 (6)
  months by calendar months (`Date.addMonths`). A move exactly 3 months before the request is
  treated as inside the period.
* When the presumption is off (recent move), the COMI is the place established on objective
  evidence ascertainable by third parties; without such evidence it is left undetermined.
* Annex A listing (Art. 2(4)) is the operative criterion; the Art. 1(1) conditions are Boolean
  inputs and are required together with the listing.
* The qualitative tests (appropriateness under Art. 63(1), adequate protection under
  Art. 38(2), objective evidence of the COMI) are Boolean inputs.
* The Art. 55(6) minimum period is a length: its earliest permitted end is computed with
  `Period.lastDay` of Reg 1182/71 without the working-day extension, which only lengthens it.
* Deadlines that run from an event (Arts. 37(2), 64(2), 77(3)) use Reg 1182/71 `periodEnd`.

Not modelled: the insolvency registers and their interconnection (Arts. 24 to 27), cooperation
and communication (Arts. 41 to 44, 56 to 60), the conduct of secondary proceedings beyond the
gate (Arts. 35, 39, 40, 45 to 52), information for creditors (Arts. 53, 54), Annex B, data
protection and final provisions (Arts. 78 to 91), except as stated above.
-/

namespace EuLaw.CivilJustice.Insolvency

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.CivilJustice.BrusselsIa (Country)
open EuLaw.CivilJustice.BrusselsIa.Country

/-! ## Territorial application and time -/

/-- Recital 88: the Member States bound by the Regulation, all except Denmark. -/
def participates (c : Country) : Bool := c.isMS && c != DK

/-- Art. 84(1) and Art. 92, second paragraph: the Regulation applies to insolvency proceedings
    opened from 26 June 2017. -/
def applicationDate : Date := ⟨2017, 6, 26⟩

/-- Art. 84: proceedings opened on `d` fall under this Regulation (otherwise Regulation
    1346/2000 continues to apply, Art. 84(2)). -/
def appliesInTime (d : Date) : Bool := decide (applicationDate ≤ d)

/-! ## Annex A -/

/-- Annex A: number of national insolvency proceedings listed for each Member State in the
    consolidated version 02015R0848-20251106 (including entries limited in time). -/
def annexAListed : Country → Nat
  | BE => 9 | BG => 5 | CZ => 4 | DE => 5 | EE => 3 | IE => 10 | EL => 5 | ES => 4 | FR => 4
  | HR => 4 | IT => 13 | CY => 8 | LV => 3 | .LT => 4 | LU => 8 | HU => 3 | MT => 9 | NL => 4
  | AT => 6 | PL => 6 | PT => 3 | RO => 4 | SI => 4 | SK => 4 | FI => 3 | SE => 3
  | _ => 0

/-- Annex A: entries limited in time that are no longer listed on `d`: Italy (fallimento,
    sovraindebitamento, liquidazione dei beni, "until 14 July 2022") and Luxembourg (gestion
    contrôlée, concordat préventif de faillite, "until 1 November 2023"). -/
def annexAExpired (c : Country) (d : Date) : Nat :=
  match c with
  | IT => if decide ((⟨2022, 7, 14⟩ : Date) < d) then 3 else 0
  | LU => if decide ((⟨2023, 11, 1⟩ : Date) < d) then 2 else 0
  | _ => 0

/-- Annex A: proceedings of Member State `c` listed and applicable on `d`. -/
def annexAInForce (c : Country) (d : Date) : Nat := annexAListed c - annexAExpired c d

/-! ## Scope (Art. 1) -/

/-- Art. 1(2): sectors excluded from the Regulation. -/
inductive Sector where
  /-- Any debtor not listed in Art. 1(2). -/
  | general
  /-- Art. 1(2)(a). -/
  | insurance
  /-- Art. 1(2)(b). -/
  | creditInstitution
  /-- Art. 1(2)(c): investment firms covered by Directive 2001/24/EC. -/
  | investmentFirm
  /-- Art. 1(2)(d), Art. 2(2): UCITS and AIFs. -/
  | collectiveInvestment
  deriving DecidableEq, Repr

/-- Art. 1(1): the national proceeding to be characterised. -/
structure Proceeding where
  /-- The State whose courts open the proceeding. -/
  state : Country
  /-- Opening date (Art. 84). -/
  opened : Date
  /-- Public and collective (Art. 2(1)), based on laws relating to insolvency. -/
  publicCollectiveInsolvency : Bool
  /-- Art. 1(1)(a): divestment and appointment of an insolvency practitioner. -/
  divestment : Bool := false
  /-- Art. 1(1)(b): assets and affairs under control or supervision of a court. -/
  courtControl : Bool := false
  /-- Art. 1(1)(c): stay of individual enforcement, with creditor protection and preliminary to
      (a) or (b). -/
  qualifyingStay : Bool := false
  /-- Art. 2(4) and Annex A: the proceeding is listed for that State. -/
  listedInAnnexA : Bool
  /-- Art. 1(2): sector of the debtor. -/
  sector : Sector := .general
  deriving Repr

/-- Arts. 1 and 2(4): material conditions for the national proceeding, including Annex A
    and the sector exclusions. -/
def Proceeding.materiallyInScope (p : Proceeding) : Bool :=
  p.publicCollectiveInsolvency &&
  (p.divestment || p.courtControl || p.qualifyingStay) && p.listedInAnnexA &&
  p.sector == .general

/-- Arts. 1, 2(4) and 84: the proceeding falls within the Regulation. -/
def Proceeding.inScope (p : Proceeding) : Bool :=
  participates p.state && appliesInTime p.opened && p.materiallyInScope

/-! ## Centre of main interests (Art. 3(1)) -/

/-- Art. 3(1), second to fourth subparagraphs: the three kinds of debtor. -/
inductive DebtorKind where
  /-- A company or legal person (registered office). -/
  | company
  /-- An individual exercising an independent business or professional activity. -/
  | selfEmployed
  /-- Any other individual (habitual residence). -/
  | otherIndividual
  deriving DecidableEq, Repr

/-- Art. 3(1): the look-back period, in months, during which a move to another Member State
    switches the presumption off. -/
def lookBackMonths : DebtorKind → Nat
  | .company => 3
  | .selfEmployed => 3
  | .otherIndividual => 6

/-- Art. 3(1) (and Art. 2(10) for 3 months): `move` lies within the `n`-month period prior to
    `request`. -/
def withinLookBack (move request : Date) (n : Nat) : Bool :=
  decide (move ≤ request) && decide (request.toDays ≤ (move.addMonths n).toDays)

/-- Art. 3(1) and C-341/04 Eurofood, C-253/19 MH and NI: evidence on the actual centre of main
    interests. -/
structure Evidence where
  /-- The place where the debtor actually conducts the administration of its interests. -/
  place : Country
  /-- Art. 3(1), first subparagraph, and Eurofood point 1: objective factors ascertainable by
      third parties. -/
  objectiveAndAscertainable : Bool
  /-- C-253/19 MH and NI: the only factor is that the individual's only immovable property is in
      another State. -/
  onlyImmovableAbroad : Bool := false
  /-- C-341/04 Eurofood, point 1: the only factor is control of a subsidiary that does business
      at its registered office by a parent in another Member State. -/
  onlyParentControl : Bool := false
  deriving Repr

/-- Art. 3(1), "proof to the contrary", read with Eurofood and MH and NI. -/
def Evidence.rebuts (e : Evidence) : Bool :=
  e.objectiveAndAscertainable && !e.onlyImmovableAbroad && !e.onlyParentControl

/-- Art. 3(1): the debtor as relevant for jurisdiction. -/
structure Debtor where
  /-- Kind of debtor. -/
  kind : DebtorKind
  /-- Registered office, principal place of business or habitual residence. -/
  presumedPlace : Country
  /-- Date on which that place was moved from another Member State, if ever. -/
  movedOn : Option Date := none
  /-- Evidence on the actual COMI, if any. -/
  evidence : Option Evidence := none
  /-- Art. 1(2) sector. -/
  sector : Sector := .general
  deriving Repr

/-- Art. 3(1), last sentence of each presumption: the presumption applies only if the place has
    not been moved to another Member State within the look-back period. -/
def Debtor.presumptionApplies (d : Debtor) (request : Date) : Bool :=
  match d.movedOn with
  | none => true
  | some m => !withinLookBack m request (lookBackMonths d.kind)

/-- Art. 3(1): the centre of main interests at the time of the request, if it can be
    determined. -/
def Debtor.comi (d : Debtor) (request : Date) : Option Country :=
  if d.presumptionApplies request then
    match d.evidence with
    | some e => if e.rebuts then some e.place else some d.presumedPlace
    | none => some d.presumedPlace
  else
    match d.evidence with
    | some e => if e.objectiveAndAscertainable then some e.place else none
    | none => none

/-! ## International jurisdiction (Art. 3) -/

/-- Art. 3: a request to open insolvency proceedings. -/
structure Request where
  /-- State of the court seised. -/
  forum : Country
  /-- Date of the request. -/
  date : Date
  /-- The debtor. -/
  debtor : Debtor
  /-- Art. 2(10): States where the debtor has an establishment (used in the 3 months before
      the request). -/
  establishments : List Country := []
  /-- Art. 3(3): State in which main proceedings have already been opened, if any. -/
  mainOpenedIn : Option Country := none
  /-- Art. 3(4)(a): main proceedings cannot be opened under the law of the COMI State. -/
  mainBarredByComiLaw : Bool := false
  /-- Art. 3(4)(b): the request comes from a local creditor of the establishment or a
      competent public authority. -/
  localCreditorOrAuthority : Bool := false
  deriving Repr

/-- Arts. 1 and 3: the outcome of the examination of jurisdiction (Art. 4(1)). -/
inductive Outcome where
  /-- Art. 3(1): main insolvency proceedings. -/
  | main
  /-- Art. 3(2) and (3): secondary insolvency proceedings. -/
  | secondary
  /-- Art. 3(2) and (4): independent territorial proceedings before main proceedings. -/
  | territorial
  /-- Art. 3(2): no establishment, or Art. 3(4) not met. -/
  | noJurisdiction
  /-- Outside the Regulation: non-participating forum, COMI outside the participating Member
      States (recital 25), or excluded sector (Art. 1(2)). -/
  | outsideRegulation
  /-- Art. 3(1): no presumption and no evidence: the COMI cannot be determined. -/
  | comiUndetermined
  deriving DecidableEq, Repr

/-- Art. 3: the decision procedure for international jurisdiction. -/
def jurisdiction (r : Request) : Outcome :=
  if !participates r.forum || r.debtor.sector != .general then .outsideRegulation
  else
    match r.debtor.comi r.date with
    | none => .comiUndetermined
    | some c =>
      if !participates c then .outsideRegulation
      else if c == r.forum then .main
      else if !(r.establishments.contains r.forum) then .noJurisdiction
      else if r.mainOpenedIn.isSome then .secondary
      else if r.mainBarredByComiLaw || r.localCreditorOrAuthority then .territorial
      else .noJurisdiction

/-- Art. 3(4), last subparagraph: territorial proceedings become secondary once main proceedings
    are opened. -/
def afterMainOpened : Outcome → Outcome
  | .territorial => .secondary
  | o => o

/-- Art. 4(1): the paragraph of Art. 3 on which the opening judgment must rest. -/
def statedGround : Outcome → Option Nat
  | .main => some 1
  | .secondary | .territorial => some 2
  | _ => none

/-- Arts. 3(2), 20(2) and 34: whether the effects are restricted to assets in the forum State. -/
def Outcome.localAssetsOnly : Outcome → Bool
  | .secondary | .territorial => true
  | _ => false

/-! ## Judicial review (Art. 5) -/

/-- Art. 5: who challenges the decision opening main proceedings. -/
inductive Challenger where
  /-- Art. 5(1). -/
  | debtor
  /-- Art. 5(1). -/
  | creditor
  /-- Art. 5(2). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5: whether a challenge is available; `onJurisdiction` is the ground of international
    jurisdiction, `nationalLaw` the national provision of Art. 5(2). -/
def challengeAvailable (c : Challenger) (onJurisdiction nationalLaw : Bool) : Bool :=
  (c != .other && onJurisdiction) || nationalLaw

/-! ## Applicable law (Arts. 7 to 18) -/

/-- Arts. 7 to 18: the matter whose governing law is sought. -/
inductive Matter where
  /-- Art. 7(2): any matter not covered by an exception. -/
  | general
  /-- Art. 8: a right in rem in an asset situated in the given State. -/
  | rightInRem (assetIn : Country)
  /-- Art. 9: set-off, and whether the law applicable to the debtor's claim permits it. -/
  | setOff (permittedByClaimLaw : Bool)
  /-- Art. 10(1): seller's reservation of title, asset in the given State. -/
  | reservationOfTitle (assetIn : Country)
  /-- Art. 11(1): contract to acquire or use immoveable property in the given State. -/
  | immoveableContract (propertyIn : Country)
  /-- Art. 12: payment or settlement system or financial market governed by the given law. -/
  | paymentSystem (systemLaw : Country)
  /-- Art. 13(1): employment contract governed by the given law. -/
  | employment (contractLaw : Country)
  /-- Art. 14: immoveable property, ship or aircraft registered in the given State. -/
  | registeredRight (registerState : Country)
  /-- Art. 17: disposal after opening of a registered asset in the given State. -/
  | thirdPartyPurchase (registerState : Country)
  /-- Art. 18: pending lawsuit or arbitration in the given State. -/
  | pendingLawsuit (seat : Country)
  deriving DecidableEq, Repr

/-- Arts. 7 to 18: the answer of the conflict rule. -/
inductive Governing where
  /-- Art. 7(1): the law of the State of the opening of proceedings. -/
  | lexConcursus
  /-- The law of the given State "solely" governs the effects. -/
  | lawOf (c : Country)
  /-- Arts. 8(1), 9(1), 10(1): the opening does not affect the right. -/
  | unaffected
  deriving DecidableEq, Repr

/-- Arts. 7 to 18: the law governing the effects of proceedings opened in `opening`. -/
def governingLaw (opening : Country) : Matter → Governing
  | .general => .lexConcursus
  | .rightInRem a => if participates a && a != opening then .unaffected else .lexConcursus
  | .setOff p => if p then .unaffected else .lexConcursus
  | .reservationOfTitle a => if participates a && a != opening then .unaffected else .lexConcursus
  | .immoveableContract c => .lawOf c
  | .paymentSystem c => .lawOf c
  | .employment c => .lawOf c
  | .registeredRight c => .lawOf c
  | .thirdPartyPurchase c => .lawOf c
  | .pendingLawsuit c => .lawOf c

/-- Art. 16: a detrimental act; the beneficiary's defence. -/
structure DetrimentalAct where
  /-- The law governing the act. -/
  actLaw : Country
  /-- That law allows no means of challenging the act in the relevant case. -/
  unchallengeableUnderActLaw : Bool
  /-- The beneficiary provides proof of both points. -/
  proved : Bool
  deriving Repr

/-- Art. 7(2)(m), Art. 16, and Arts. 8(4), 9(2), 10(3): the act may be avoided under the lex
    concursus (whatever rights in rem, set-off or reservation of title exist). -/
def avoidable (opening : Country) (a : DetrimentalAct) : Bool :=
  !(a.proved && participates a.actLaw && a.actLaw != opening && a.unchallengeableUnderActLaw)

/-- Art. 15: a European patent with unitary effect or an EU trade mark may be included only in
    main proceedings. -/
def unitaryRightIncluded (o : Outcome) : Bool := o == .main

/-- Art. 6(1): jurisdiction for actions deriving directly from the proceedings lies with the
    courts of the opening State. -/
def annexActionForum (opening : Country) : Country := opening

/-! ## Recognition (Arts. 19 and 20) -/

/-- Art. 19(1): an opening judgment by a court with Art. 3 jurisdiction is recognised in all other
    participating Member States from the moment it is effective in the opening State; Eurofood,
    point 2: without review of that jurisdiction. -/
def recognised (forum otherState : Country) (o : Outcome) (effective asOf : Date) : Bool :=
  participates forum && participates otherState &&
  (o == .main || o == .secondary || o == .territorial) && decide (effective ≤ asOf)

/-- Art. 20(1): main proceedings produce in `other` the same effects as in the opening State as
    long as no secondary proceedings are opened there. -/
def sameEffectsIn (secondaryOpenedInOther : Bool) : Bool := !secondaryOpenedInOther

/-! ## Undertaking and secondary proceedings (Arts. 36 to 38) -/

/-- Art. 36: an undertaking given by the practitioner in the main proceedings. -/
structure Undertaking where
  /-- Art. 36(4): made in writing. -/
  inWriting : Bool
  /-- Art. 36(3): in an official language of the State (or place) concerned. -/
  localLanguage : Bool
  /-- Art. 36(1): specifies its factual assumptions. -/
  statesAssumptions : Bool
  /-- Art. 36(5): approved by the known local creditors under the national voting rules. -/
  approved : Bool
  /-- Art. 37(2): date the requester received notice of the approval. -/
  noticeOfApproval : Date
  deriving Repr

/-- Art. 36(6): the undertaking is binding on the estate. -/
def Undertaking.binding (u : Undertaking) : Bool :=
  u.inWriting && u.localLanguage && u.statesAssumptions && u.approved

/-- Art. 37(2): day number of the last day for requesting secondary proceedings after a binding
    undertaking: 30 days from notice of approval (Reg 1182/71). -/
def secondaryRequestDeadline (hol : List Date) (u : Undertaking) : Nat :=
  periodEnd hol u.noticeOfApproval (.days 30)

/-- Art. 37(2): a request lodged on `d` is in time. -/
def secondaryRequestTimely (hol : List Date) (u : Undertaking) (d : Date) : Bool :=
  !u.binding || decide (d.toDays ≤ secondaryRequestDeadline hol u)

/-- Art. 38(2): the court shall not open secondary proceedings at the practitioner's request if
    the undertaking adequately protects the general interests of local creditors. -/
def secondaryBlocked (u : Undertaking) (practitionerRequests adequate : Bool) : Bool :=
  u.binding && practitionerRequests && adequate

/-- Art. 38(3): maximum stay of the opening of secondary proceedings, in months. -/
def maxSecondaryStayMonths : Nat := 3

/-! ## Lodging of claims (Art. 55(6)) -/

/-- Art. 55(6): minimum period for a foreign creditor, in days. -/
def minClaimsPeriodDays : Nat := 30

/-- Art. 55(6): a national period ending on `periodEnd'` after publication on `publication` in the
    insolvency register respects the minimum for foreign creditors. -/
def claimsPeriodValid (publication periodEnd' : Date) : Bool :=
  decide ((Period.days minClaimsPeriodDays).lastDay publication ≤ periodEnd'.toDays)

/-! ## Group coordination proceedings (Arts. 61 to 77) -/

/-- Art. 64(2): day number of the last day for an objection, 30 days from receipt of the notice
    (Reg 1182/71). -/
def objectionDeadline (hol : List Date) (noticeReceived : Date) : Nat :=
  periodEnd hol noticeReceived (.days 30)

/-- Arts. 61 to 65: a group member and its practitioner. -/
structure Member where
  /-- Art. 64(2): date the practitioner received the notice of the request. -/
  noticeReceived : Date
  /-- Art. 64(1)(a): date of an objection to inclusion, if any. -/
  objectedOn : Option Date := none
  deriving Repr

/-- Art. 64(2): the objection is lodged in time. -/
def Member.timelyObjection (hol : List Date) (m : Member) : Bool :=
  match m.objectedOn with
  | none => false
  | some d => decide (d.toDays ≤ objectionDeadline hol m.noticeReceived)

/-- Art. 65(1): the member is included unless its practitioner objected in time. -/
def Member.included (hol : List Date) (m : Member) : Bool := !m.timelyObjection hol

/-- Art. 68(1): group coordination proceedings may be opened only after the period of Art. 64(2)
    has elapsed for every member: the earliest day number of the opening. -/
def earliestOpening (hol : List Date) (ms : List Member) : Nat :=
  ms.foldr (fun m acc => max (objectionDeadline hol m.noticeReceived + 1) acc) 0

/-- Art. 66(1): a court chosen by at least two thirds of all practitioners has exclusive
    jurisdiction. -/
def choiceOfCourtValid (agreeing total : Nat) : Bool := decide (2 * total ≤ 3 * agreeing)

/-- Art. 72(2)(e): maximum stay of a member's proceedings requested by the coordinator, in
    months. -/
def maxCoordinatorStayMonths : Nat := 6

/-- Art. 77(3): the costs statement is deemed agreed if no objection is received within 30 days
    of receipt (Reg 1182/71). -/
def costsDeemedAgreed (hol : List Date) (received : Date) (objection : Option Date) : Bool :=
  match objection with
  | none => true
  | some d => decide (periodEnd hol received (.days 30) < d.toDays)

/-! ## Theorems -/

/-- Art. 3(1): the look-back is 3 months for companies and the self-employed, 6 for other
    individuals. -/
theorem lookBack_values :
    lookBackMonths .company = 3 ∧ lookBackMonths .selfEmployed = 3 ∧
    lookBackMonths .otherIndividual = 6 := ⟨rfl, rfl, rfl⟩

/-- Art. 3(1): the individual's look-back is the longest. -/
theorem lookBack_le_six (k : DebtorKind) : lookBackMonths k ≤ lookBackMonths .otherIndividual := by
  cases k <;> decide

/-- Helper for Art. 3(1): `addMonths` is monotone in the number of months (on keys). -/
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

/-- Helper for Art. 3(1): `addMonths` is monotone in the number of months (on day numbers). -/
theorem addMonths_toDays_le {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).toDays ≤ (d.addMonths n).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
    (addMonths_key_le d h)

/-- Art. 3(1): a move within a shorter look-back is within a longer one. -/
theorem withinLookBack_mono {move request : Date} (hd : move.Valid) {m n : Nat} (h : m ≤ n)
    (hw : withinLookBack move request m = true) : withinLookBack move request n = true := by
  have := addMonths_toDays_le hd h
  simp only [withinLookBack, Bool.and_eq_true, decide_eq_true_eq] at hw ⊢
  exact ⟨hw.1, Nat.le_trans hw.2 this⟩

/-- Art. 3(1): a relocation within the look-back keeps the presumption off. -/
theorem relocation_disables_presumption (d : Debtor) (request m : Date) (hm : d.movedOn = some m)
    (hw : withinLookBack m request (lookBackMonths d.kind) = true) :
    d.presumptionApplies request = false := by
  simp [Debtor.presumptionApplies, hm, hw]

/-- Art. 3(1): a move that switches off the company presumption also switches off the
    habitual-residence presumption (3 months is shorter than 6). -/
theorem company_off_implies_individual_off (d : Debtor) (request m : Date) (hd : m.Valid)
    (hm : d.movedOn = some m) (hk : d.kind = .company)
    (hoff : d.presumptionApplies request = false) :
    ({ d with kind := .otherIndividual }).presumptionApplies request = false := by
  simp only [Debtor.presumptionApplies, hm, hk, Bool.not_eq_false'] at hoff ⊢
  exact withinLookBack_mono hd (by decide) hoff

/-- Art. 3(1): with no move and no rebutting evidence the COMI is the presumed place. -/
theorem comi_presumed (d : Debtor) (request : Date) (hm : d.movedOn = none)
    (he : d.evidence = none) : d.comi request = some d.presumedPlace := by
  simp [Debtor.comi, Debtor.presumptionApplies, hm, he]

/-- C-253/19 MH and NI: the location of the only immovable property alone never rebuts the
    presumption. -/
theorem immovable_alone_no_rebuttal (d : Debtor) (request : Date) (e : Evidence)
    (hp : d.presumptionApplies request = true) (he : d.evidence = some e)
    (hi : e.onlyImmovableAbroad = true) : d.comi request = some d.presumedPlace := by
  simp [Debtor.comi, hp, he, Evidence.rebuts, hi]

/-- Art. 3(1): main jurisdiction lies only in the COMI State. -/
theorem main_iff_comi (r : Request) (h : jurisdiction r = .main) :
    r.debtor.comi r.date = some r.forum := by
  unfold jurisdiction at h
  split at h
  · cases h
  · split at h
    · cases h
    · rename_i c hc
      split at h
      · cases h
      · split at h
        · rename_i heq
          have : c = r.forum := by simpa using heq
          rw [hc, this]
        · split at h
          · cases h
          · split at h
            · cases h
            · split at h <;> cases h

/-- Art. 3(2): secondary or territorial jurisdiction requires an establishment in the forum. -/
theorem local_needs_establishment (r : Request)
    (h : jurisdiction r = .secondary ∨ jurisdiction r = .territorial) :
    r.establishments.contains r.forum = true := by
  unfold jurisdiction at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · split at h
        · simp at h
        · split at h
          · simp at h
          · rename_i hne
            simpa using hne

/-- Recital 88: a Danish court never has jurisdiction under the Regulation. -/
theorem denmark_outside (r : Request) (h : r.forum = DK) : jurisdiction r = .outsideRegulation := by
  simp [jurisdiction, h, participates]

/-- Annex A: exactly the participating Member States have listed proceedings. -/
theorem annexA_iff_participates (c : Country) : (0 < annexAListed c) = (participates c = true) := by
  cases c <;> decide

/-- Art. 37(2): the deadline is at least 30 days after notice of approval. -/
theorem secondaryDeadline_after_notice (hol : List Date) (u : Undertaking) :
    u.noticeOfApproval.toDays + 30 ≤ secondaryRequestDeadline hol u :=
  days_le_periodEnd hol u.noticeOfApproval 30

/-- Arts. 64(2) and 68(1): deadlines in order: notice, then end of the objection period, then the
    earliest opening of group coordination proceedings. -/
theorem group_deadlines_ordered (hol : List Date) (m : Member) (ms : List Member) (hm : m ∈ ms) :
    m.noticeReceived.toDays + 30 ≤ objectionDeadline hol m.noticeReceived ∧
    objectionDeadline hol m.noticeReceived < earliestOpening hol ms := by
  refine ⟨days_le_periodEnd hol m.noticeReceived 30, ?_⟩
  induction ms with
  | nil => cases hm
  | cons x xs ih =>
    simp only [earliestOpening, List.foldr_cons] at ih ⊢
    rcases List.mem_cons.mp hm with h | h
    · subst h; omega
    · have := ih h; omega

/-- Art. 55(6): any national period ending later than a valid one is valid too. -/
theorem claimsPeriod_mono (p e₁ e₂ : Date) (h : e₁ ≤ e₂) (hv : claimsPeriodValid p e₁ = true) :
    claimsPeriodValid p e₂ = true := by
  have h' : e₁.toDays ≤ e₂.toDays := h
  have hv' := of_decide_eq_true hv
  exact decide_eq_true (Nat.le_trans hv' h')

/-- Art. 66(1): unanimity is always a valid choice of court. -/
theorem unanimous_choice (n : Nat) : choiceOfCourtValid n n = true := by
  simp only [choiceOfCourtValid, decide_eq_true_eq]; omega

/-- Art. 3(4): territorial proceedings turn into secondary proceedings and keep the local-asset
    restriction. -/
theorem territorial_becomes_secondary :
    afterMainOpened .territorial = .secondary ∧ Outcome.localAssetsOnly .secondary = true :=
  ⟨rfl, rfl⟩

/-- Arts. 8(4), 9(2), 10(3) and 16: without the beneficiary's Art. 16 proof, a detrimental act is
    always avoidable. -/
theorem avoidable_without_proof (o : Country) (a : DetrimentalAct) (h : a.proved = false) :
    avoidable o a = true := by
  simp [avoidable, h]

/-- Fixture for the counterexample: a debtor of kind `k` whose place was moved to Germany on
    15 January 2026 (Art. 3(1)). -/
def movedDebtor (k : DebtorKind) : Debtor :=
  { kind := k, presumedPlace := DE, movedOn := some ⟨2026, 1, 15⟩ }

/-- Counterexample (Art. 3(1)): the same move four months before the request leaves the company
    presumption on but switches the habitual-residence presumption off. -/
theorem lookBack_counterexample :
    (movedDebtor .company).presumptionApplies ⟨2026, 5, 20⟩ = true ∧
    (movedDebtor .otherIndividual).presumptionApplies ⟨2026, 5, 20⟩ = false := by
  decide

/-- Fixture for non-vacuity (Art. 3(1)): a request in Germany concerning a company whose
    registered office moved to Germany in 2020. -/
def germanRequest : Request :=
  { forum := DE, date := ⟨2026, 3, 2⟩,
    debtor := { kind := .company, presumedPlace := DE, movedOn := some ⟨2020, 1, 1⟩ } }

/-- Non-vacuity (Art. 3(1)): that request yields main proceedings in Germany. -/
theorem nonvacuous_main : jurisdiction germanRequest = .main := by
  decide

end EuLaw.CivilJustice.Insolvency
