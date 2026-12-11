import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Regulation (EU) 2024/1351: asylum and migration management (successor of Dublin III)

Regulation (EU) 2024/1351 of the European Parliament and of the Council of 14 May 2024 on
asylum and migration management, amending Regulations (EU) 2021/1147 and (EU) 2021/1060 and
repealing Regulation (EU) No 604/2013, OJ L, 2024/1351, 22.5.2024, ELI
<http://data.europa.eu/eli/reg/2024/1351/oj>, CELEX 32024R1351.

## Version used

Consolidated version 02024R1351-20240522 (CELLAR). CELLAR records no amending act. The header
of the consolidated text lists a corrigendum published on 25.11.2025; its content was not
compared with the original text in this run. The consolidated text has no recitals, so the
position of Denmark and Ireland was not checked: the participating Member States are an input
of the reference key (`fairShare`), never asserted. No CJEU judgment is linked to the act by
CELLAR and none is cited. Pending proposals were not checked against their text; none is
modelled.

## Checked figures and rules

* Art. 2: points (8) family member, (10) minor below 18, (13) residence document, (14) the
  three kinds of visa, (15) diploma or qualification (at least one academic year, ISCED level 2
  or higher, no distance learning), (17) absconding.
* Art. 16(2): no criterion applies, so the first Member State of registration is responsible.
  Art. 16(4): reasonable grounds of a threat to internal security make the Member State that
  carried out the security check responsible, before any criterion.
* Art. 17(1) and (2): the application is made in the Member State of first entry, or in the
  Member State that issued a valid residence document or visa; with an expired or revoked one,
  where the person is present.
* Art. 24: criteria applied in the order of Chapter II, on the situation at first registration.
* Art. 25: unaccompanied minors: only Art. 25 applies; family member or sibling legally present
  (25(2)), then a relative who can take care (25(3)), best interests where in several States
  (25(4)), otherwise the State of first registration if in the best interests (25(5)).
* Art. 26: family member who is a beneficiary of international protection, a long-term resident
  or a former beneficiary now a citizen, with the written desire of the persons concerned.
* Art. 27: family member who is an applicant without a first decision on the substance, with
  written desire.
* Art. 28: family procedure: the State responsible for the largest number, then for the oldest.
* Art. 29: valid residence document or visa (the represented State for a visa issued under
  representation, Art. 29(2)); several documents (Art. 29(3)(a) to (c)); expired or revoked
  less than three years (residence documents) or 18 months (visas) before registration
  (Art. 29(4)); fraud after issue (Art. 29(5)).
* Art. 30: diploma issued less than six years before registration; several: longest study, then
  most recent.
* Art. 31: visa-waived entry; registration in another visa-waiving State (Art. 31(2)).
* Art. 32: application in the international transit area of an airport.
* Art. 33: irregular crossing, responsibility ceasing when the application is registered more
  than 20 months after the crossing (Art. 33(1)); disembarkation after search and rescue,
  12 months (Art. 33(2)); relocation after the crossing (Art. 33(3)).
* Art. 34: dependent persons (Boolean inputs). Art. 35(2): humanitarian take charge request,
  reply within two months.
* Art. 37: cessation: the State that issues a residence document, applies Art. 35 or misses the
  transfer time limit becomes responsible (37(1)); 15 months after a final rejection in the
  border procedure (37(2)), unless a take back procedure is pending (37(3)); absence of at least
  nine months (37(4)).
* Art. 39(1): take charge request within two months of registration, or one month of a Eurodac
  or VIS hit; otherwise the State of registration is responsible, except for unaccompanied
  minors. Art. 39(2): urgent reply period of at least one week.
* Art. 40(1), (2), (7), (8): reply within one month, two weeks after a hit or for an urgent
  request; no objection with substantiated reasons in time means acceptance.
* Art. 41: take back notification within two weeks of the Eurodac hit, whose lateness does not
  affect the obligation (41(1)); confirmation within two weeks, silence being confirmation
  (41(3), (4)).
* Art. 42(1): transfer decision within two weeks of acceptance or confirmation.
* Art. 43(2), (3): remedy period of one to three weeks; decision on suspension within one month.
* Art. 44(1), (2): detention (Boolean inputs). Art. 45: detained persons: request or
  notification within two weeks (one week if detained later), reply within one week, silence
  being acceptance, transfer within five weeks, otherwise release.
* Art. 46(1), (2): transfer within six months of acceptance, confirmation or the final decision
  on a suspensive appeal; up to one year for imprisonment; up to three years from when the
  responsible State was informed of absconding, physical resistance, intentional unfitness or
  non-compliance with medical requirements; three months after the person becomes available
  again when less than three months remain; otherwise responsibility shifts.
* Art. 12(2): Annual Solidarity Pool proposal of at least 30 000 relocations and EUR 600 million;
  Art. 12(3): the ratio between them is kept (EUR 20 000 per relocation is derived, not written);
  Art. 12(6): proposal by 15 October; Art. 57(1): Council act before the end of the year.
* Art. 56(2): relocation, financial contributions and alternative measures of equal value.
* Art. 63: responsibility offsets: 50 % threshold (63(1), 63(2)(b)), mandatory offsets below
  30 000 or 60 % of the reference number, up to the higher of the two (63(3)), not beyond the
  fair share (63(7)), conditions (63(8)).
* Art. 66 and Annex I: reference key, 50 % population and 50 % GDP.
* Art. 67(9) to (11): relocation: confirmation within one week (two weeks in complex cases),
  transfer decision within one week, notice two days (applicants) or one week (beneficiaries)
  before, transfer within four weeks.
* Arts. 83 to 85: Regulation 604/2013 repealed from 12 June 2026; entry into force on the
  twentieth day after publication (11 June 2024); application from 12 June 2026, the provisions
  listed in Art. 85, third paragraph, from 11 June 2024; Dublin III criteria for applications
  registered before 12 June 2026 (Art. 84(2)).

## Assumptions

* Procedural time limits (Arts. 35, 39 to 46, 67) are computed with Regulation 1182/71
  (`Reg1182_71.periodEnd`, with a list of public holidays); the look-back windows of
  Arts. 29(4), 30(1), 33 and 37 are computed with calendar months (`Date.addMonths`).
* Art. 84 speaks of applications registered "after" and "before" 12 June 2026: an application
  registered on 12 June 2026 itself follows this Regulation, the date from which it applies.
* Art. 16(4): the State carrying out the security check is taken to be the State of first
  registration.
* Art. 25: family members or siblings in one or more States (25(2)) exclude relatives (25(3));
  where candidates sit in several States, the best-interests choice is an input; if it is
  missing, or if registration in the State of first registration is not in the best interests
  (25(5)), the model falls back on Art. 16(2). Art. 25(2), second sentence (married minors), is
  not modelled.
* Art. 28: point (b) is used only when point (a) does not single out one State, and refers to
  the oldest family member overall.
* Art. 29(3): residence documents prevail over visas; the period of residency and of validity is
  the number of days from start to expiry of validity.
* Art. 33(2) displaces Art. 33(1) whenever there was a disembarkation, even after the 12 months.
* Art. 34 and Art. 35 sit outside the hierarchy of Chapter II and are separate functions.
* Art. 39(1): after a Eurodac or VIS hit the one-month period replaces the two-month period.
* Art. 40(8): a tacit acceptance takes effect on the last day of the reply period, and a late
  explicit acceptance on the earlier of its date and that day.
* Art. 45(1): the detention limits cap the ordinary period.
* Art. 46(2): the one-year extension for imprisonment runs from the start of the six-month
  period; an extension or the three-month period of the second subparagraph never shortens the
  time limit (the time limit is the latest applicable end).
* Art. 66 and Annex I: the population and GDP effects (whose definitions are not in the text
  extracted) are read as the State's share of the total of the participating States; the
  population and GDP figures are inputs (the Council figures of
  `EuLaw.Institutions.population2026` can be used, but whether they are the "latest available
  Eurostat data" was not checked).
-/

namespace EuLaw.Migration.AsylumMigrationManagement

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Dates (Arts. 83 to 85) -/

/-- Art. 85: publication in the Official Journal, OJ L, 2024/1351, 22 May 2024. -/
def published : Date := ⟨2024, 5, 22⟩

/-- Art. 85, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := OfficialJournal.entryIntoForce published none

/-- Art. 85, second paragraph, and Art. 83: application from 12 June 2026, the day from which
    Regulation (EU) No 604/2013 is repealed. -/
def applicationDate : Date := ⟨2026, 6, 12⟩

/-- Art. 85, third paragraph: the listed provisions apply from 11 June 2024. -/
def earlyApplicationDate : Date := ⟨2024, 6, 11⟩

/-- Art. 85: a provision, as an article with an optional paragraph and subparagraph. -/
structure Provision where
  /-- Article number. -/
  art : Nat
  /-- Paragraph, if the reference is narrower than the article. -/
  para : Option Nat := none
  /-- Subparagraph, if the reference is narrower than the paragraph. -/
  subpara : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 85, third paragraph: the provisions applying from 11 June 2024. -/
def earlyProvisions : List Provision :=
  [7, 8, 9, 10, 11, 12, 13, 14, 15].map (fun a => { art := a }) ++
  [⟨22, some 1, some 4⟩, ⟨23, some 7, none⟩, ⟨25, some 6, none⟩, ⟨25, some 7, none⟩,
   ⟨34, some 3, none⟩, ⟨34, some 4, none⟩, ⟨39, some 3, some 2⟩, ⟨40, some 4, none⟩,
   ⟨40, some 8, some 2⟩, ⟨41, some 5, none⟩, ⟨46, some 1, some 5⟩, ⟨46, some 4, none⟩,
   ⟨48, some 4, none⟩, ⟨50, some 1, some 2⟩, ⟨50, some 5, none⟩, ⟨52, some 4, none⟩,
   ⟨56, none, none⟩, ⟨57, none, none⟩, ⟨64, some 3, none⟩, ⟨67, some 14, none⟩,
   ⟨78, none, none⟩, ⟨84, none, none⟩]

/-- Helper for Art. 85: the listed reference `e` covers the provision `p`. -/
def Provision.covers (e p : Provision) : Bool :=
  e.art == p.art &&
    (e.para.isNone || (e.para == p.para && (e.subpara.isNone || e.subpara == p.subpara)))

/-- Art. 85: the date from which a provision applies. -/
def appliesFrom (p : Provision) : Date :=
  if earlyProvisions.any (fun e => e.covers p) then earlyApplicationDate else applicationDate

/-- Art. 84(1) and (2): the rules that determine the Member State responsible. -/
inductive Regime where
  /-- Art. 84(2): Regulation (EU) No 604/2013 (Dublin III). -/
  | dublinIII
  /-- Art. 84(1): this Regulation. -/
  | ammr
  deriving DecidableEq, Repr

/-- Art. 84(1) and (2): the regime by date of registration of the application (12 June 2026
    itself follows this Regulation, see the assumptions). -/
def regime (registered : Date) : Regime :=
  if registered.toDays < applicationDate.toDays then .dublinIII else .ammr

/-- Art. 85, first paragraph: entry into force on 11 June 2024, the date of early application. -/
theorem entryIntoForce_eq : entryIntoForce = earlyApplicationDate := by decide

/-- Art. 84: once an application falls under this Regulation, later ones do too. -/
theorem regime_mono {a b : Date} (h : a ≤ b) (ha : regime a = .ammr) : regime b = .ammr := by
  have h' : a.toDays ≤ b.toDays := h
  unfold regime at *
  by_cases hb : b.toDays < applicationDate.toDays
  · have : a.toDays < applicationDate.toDays := by omega
    simp [this] at ha
  · simp [hb]

/-! ## Definitions (Art. 2) -/

/-- Art. 2, point (10): a minor is below the age of 18 years. -/
def isMinor (age : Nat) : Bool := age < 18

/-- Art. 2, point (14): the kinds of visa. -/
inductive VisaType where
  /-- Art. 2, point (14)(a): intended stay of more than 90 days. -/
  | longStay
  /-- Art. 2, point (14)(b): transit or stay of no more than 90 days in any 180-day period. -/
  | shortStay
  /-- Art. 2, point (14)(c): airport transit. -/
  | airportTransit
  deriving DecidableEq, Repr

/-- Art. 2, points (13) and (14): a residence document or a visa. -/
inductive DocKind where
  /-- Art. 2, point (13): residence document. -/
  | residence
  /-- Art. 2, point (14): visa of the given type. -/
  | visa (t : VisaType)
  deriving DecidableEq, Repr

/-- Art. 29: a residence document or visa held by the applicant. -/
structure Document where
  /-- Issuing Member State. -/
  issuer : MemberState
  /-- Residence document or visa. -/
  kind : DocKind
  /-- First day of validity. -/
  validFrom : Date
  /-- Last day of validity. -/
  validUntil : Date
  /-- Art. 29(4): date of annulment, revocation or withdrawal, if any. -/
  endedOn : Option Date := none
  /-- Art. 29(2): visa issued on behalf of this Member State under a representation
      arrangement (Art. 8 of Regulation (EC) No 810/2009). -/
  representedState : Option MemberState := none
  /-- Art. 29(5): the issuer establishes fraud committed after issue. -/
  fraudAfterIssue : Bool := false
  deriving Repr

/-- Art. 2, point (15), and Art. 30: a diploma or qualification. -/
structure Diploma where
  /-- Member State where the education establishment is established. -/
  state : MemberState
  /-- Date of issue. -/
  issued : Date
  /-- Art. 30(2): length of the period of study, in months. -/
  studyMonths : Nat
  /-- Art. 2, point (15): at least one academic year of study in the Member State. -/
  oneAcademicYear : Bool := true
  /-- Art. 2, point (15): ISCED level of the programme. -/
  iscedLevel : Nat := 3
  /-- Art. 2, point (15): online training or distance learning (excluded). -/
  distanceLearning : Bool := false
  deriving Repr

/-- Art. 2, point (15): the diploma is a "diploma or qualification". -/
def Diploma.qualifies (d : Diploma) : Bool :=
  d.oneAcademicYear && d.iscedLevel ≥ 2 && !d.distanceLearning

/-! ## Facts at first registration (Arts. 16, 24 to 33) -/

/-- Art. 25: the facts for an unaccompanied minor. -/
structure MinorFacts where
  /-- Art. 25(2): States where a family member or sibling is legally present and the transfer
      is not shown to be contrary to the best interests of the child. -/
  family : List MemberState := []
  /-- Art. 25(3): States where a relative who can take care of the minor is legally present,
      not contrary to the best interests of the child. -/
  relatives : List MemberState := []
  /-- Art. 25(4): the State chosen on the basis of the best interests of the child. -/
  bestInterestsChoice : Option MemberState := none
  /-- Art. 25(5): responsibility of the State of first registration is in the best interests. -/
  firstRegistrationInBestInterests : Bool := true
  deriving Repr

/-- Arts. 16 and 24 to 33: the situation when the application was first registered
    (Art. 24(2)). -/
structure Facts where
  /-- Art. 16(2): the first Member State in which the application was registered. -/
  registeredIn : MemberState
  /-- Date of first registration. -/
  registered : Date
  /-- Art. 16(4): reasonable grounds to consider that the applicant poses a threat to internal
      security. -/
  securityThreat : Bool := false
  /-- Art. 2, point (11): unaccompanied minor. -/
  unaccompaniedMinor : Bool := false
  /-- Art. 25: facts for an unaccompanied minor. -/
  minor : MinorFacts := {}
  /-- Art. 26: State where a family member resides as a beneficiary of international
      protection or long-term resident, or became a citizen after such protection. -/
  familyResident : Option MemberState := none
  /-- Art. 27: State where a family member is an applicant without a first decision on the
      substance. -/
  familyApplicant : Option MemberState := none
  /-- Arts. 26 and 27: the persons concerned expressed their desire in writing. -/
  writtenDesire : Bool := false
  /-- Art. 29: residence documents and visas. -/
  documents : List Document := []
  /-- Art. 30: diplomas or qualifications. -/
  diplomas : List Diploma := []
  /-- Art. 31(1): State of visa-waived entry. -/
  visaWaivedEntry : Option MemberState := none
  /-- Art. 31(2): the State of registration also waives the visa. -/
  registrationStateWaivesVisa : Bool := false
  /-- Art. 32: application made in the international transit area of an airport of the State
      of registration. -/
  airportTransitArea : Bool := false
  /-- Art. 33(1): first State entered by an irregular crossing from a third country, and date. -/
  irregularEntry : Option (MemberState × Date) := none
  /-- Art. 33(2): State of disembarkation after a search and rescue operation, and date. -/
  disembarkation : Option (MemberState × Date) := none
  /-- Art. 33(3): State of relocation under Art. 67 after the crossing. -/
  relocatedTo : Option MemberState := none
  deriving Repr

/-- Arts. 16 and 24 to 33: the ground on which a Member State is responsible. -/
inductive Ground where
  /-- Art. 16(4). -/
  | securityThreat
  /-- Art. 25. -/
  | unaccompaniedMinor
  /-- Art. 26. -/
  | familyResident
  /-- Art. 27. -/
  | familyApplicant
  /-- Art. 29. -/
  | document
  /-- Art. 30. -/
  | diploma
  /-- Art. 31. -/
  | visaWaived
  /-- Art. 32. -/
  | transitArea
  /-- Art. 33. -/
  | entry
  /-- Art. 16(2). -/
  | firstRegistration
  deriving DecidableEq, Repr

/-- Art. 16: the Member State responsible and the ground. -/
structure Determination where
  /-- The Member State responsible. -/
  state : MemberState
  /-- The provision that designates it. -/
  ground : Ground
  deriving DecidableEq, Repr

/-! ## Criteria (Arts. 25 to 33) -/

/-- Art. 25(2) to (5): the State responsible for an unaccompanied minor. -/
def art25 (firstReg : MemberState) (u : MinorFacts) : Option MemberState :=
  let cands := if u.family.isEmpty then u.relatives else u.family
  match cands.eraseDups with
  | [] => if u.firstRegistrationInBestInterests then some firstReg else none
  | [s] => some s
  | _ :: _ :: _ =>
    match u.bestInterestsChoice with
    | some s => if cands.contains s then some s else none
    | none => none

/-- Art. 26: family member legally residing, with written desire. -/
def art26 (f : Facts) : Option MemberState :=
  if f.writtenDesire then f.familyResident else none

/-- Art. 27: family member who is an applicant, with written desire. -/
def art27 (f : Facts) : Option MemberState :=
  if f.writtenDesire then f.familyApplicant else none

/-- Art. 29(4): the effective end of a document: expiry, or earlier annulment, revocation or
    withdrawal. -/
def Document.effectiveEnd (d : Document) : Date :=
  match d.endedOn with
  | some e => if e.toDays < d.validUntil.toDays then e else d.validUntil
  | none => d.validUntil

/-- Art. 29(4): look-back window in months: three years for residence documents, 18 months for
    visas. -/
def Document.window (d : Document) : Nat :=
  match d.kind with
  | .residence => 36
  | .visa _ => 18

/-- Art. 29(1), (2) and (4): the document counts at the registration date `r`: valid, or ended
    less than three years (18 months for a visa) before; Art. 29(5): not if the issuer
    establishes fraud after issue. -/
def Document.counts (r : Date) (d : Document) : Bool :=
  !d.fraudAfterIssue && d.validFrom.toDays ≤ r.toDays &&
    r.toDays < (d.effectiveEnd.addMonths d.window).toDays

/-- Art. 29(2): the State responsible for a document: the represented State for a visa issued
    under representation, otherwise the issuer. -/
def Document.responsibleState (d : Document) : MemberState :=
  match d.kind, d.representedState with
  | .visa _, some s => s
  | _, _ => d.issuer

/-- Art. 29(3): length of validity (period of residency) in days. -/
def Document.period (d : Document) : Nat := d.validUntil.toDays - d.validFrom.toDays

/-- Helper for Arts. 29(3) and 30(2): the first element with the greatest score. -/
def best {α : Type} (score : α → Nat) : List α → Option α
  | [] => none
  | x :: xs =>
    match best score xs with
    | none => some x
    | some y => if score y > score x then some y else some x

/-- Helper for Arts. 29(3) and 30(2): lexicographic score, first a length, then a date. -/
def lexScore (len : Nat) (d : Date) : Nat := len * 10000000 + d.toDays

/-- Art. 29(3): the document that decides among several: (a) residence documents, longest
    period then latest expiry; (b) visas of the same type, latest expiry; (c) visas of different
    types, longest validity then latest expiry. -/
def decidingDocument (ds : List Document) : Option Document :=
  let res := ds.filter (fun d => d.kind == .residence)
  if !res.isEmpty then best (fun d => lexScore d.period d.validUntil) res
  else
    match ds with
    | [] => none
    | d :: _ =>
      if ds.all (fun e => e.kind == d.kind) then best (fun e => e.validUntil.toDays) ds
      else best (fun e => lexScore e.period e.validUntil) ds

/-- Art. 29: the State responsible on the basis of residence documents or visas. -/
def art29 (f : Facts) : Option MemberState :=
  (decidingDocument (f.documents.filter (Document.counts f.registered))).map
    Document.responsibleState

/-- Art. 30(1): the diploma counts if it is a "diploma or qualification" and the application
    is registered less than six years after its issue. -/
def Diploma.counts (r : Date) (d : Diploma) : Bool :=
  d.qualifies && d.issued.toDays ≤ r.toDays && r.toDays < (d.issued.addMonths 72).toDays

/-- Art. 30: the State responsible on the basis of diplomas: longest study, then most recent
    (Art. 30(2)). -/
def art30 (f : Facts) : Option MemberState :=
  (best (fun d => lexScore d.studyMonths d.issued)
    (f.diplomas.filter (Diploma.counts f.registered))).map (·.state)

/-- Art. 31: visa-waived entry; Art. 31(2): registration in another State that also waives the
    visa. -/
def art31 (f : Facts) : Option MemberState :=
  match f.visaWaivedEntry with
  | some s => if s != f.registeredIn && f.registrationStateWaivesVisa then some f.registeredIn
              else some s
  | none => none

/-- Art. 32: application in the international transit area of an airport. -/
def art32 (f : Facts) : Option MemberState :=
  if f.airportTransitArea then some f.registeredIn else none

/-- Art. 33(1): the irregular entry still counts: the application is registered no more than
    20 months after the crossing. -/
def entryWindowOpen (crossing registered : Date) : Bool :=
  registered.toDays ≤ (crossing.addMonths 20).toDays

/-- Art. 33(2): the disembarkation still counts: the application is registered no more than
    12 months after it. -/
def disembarkationWindowOpen (disembarked registered : Date) : Bool :=
  registered.toDays ≤ (disembarked.addMonths 12).toDays

/-- Art. 33: entry: (3) relocation after the crossing, (2) search and rescue, (1) irregular
    crossing. -/
def art33 (f : Facts) : Option MemberState :=
  match f.relocatedTo with
  | some s => if f.irregularEntry.isSome || f.disembarkation.isSome then some s else none
  | none =>
    match f.disembarkation with
    | some (s, d) => if disembarkationWindowOpen d f.registered then some s else none
    | none =>
      match f.irregularEntry with
      | some (s, d) => if entryWindowOpen d f.registered then some s else none
      | none => none

/-- Art. 24(1): the criteria of Chapter II other than Art. 25, in their order. -/
def criteria (f : Facts) : List (Ground × Option MemberState) :=
  [(.familyResident, art26 f), (.familyApplicant, art27 f), (.document, art29 f),
   (.diploma, art30 f), (.visaWaived, art31 f), (.transitArea, art32 f), (.entry, art33 f)]

/-- Art. 24(1): the first criterion that designates a State. -/
def firstApplicable : List (Ground × Option MemberState) → Option (Ground × MemberState)
  | [] => none
  | (g, some s) :: _ => some (g, s)
  | (_, none) :: rest => firstApplicable rest

/-- Arts. 16(2), 16(4), 24 and 25: the Member State responsible. -/
def determine (f : Facts) : Determination :=
  if f.securityThreat then ⟨f.registeredIn, .securityThreat⟩
  else if f.unaccompaniedMinor then
    match art25 f.registeredIn f.minor with
    | some s => ⟨s, .unaccompaniedMinor⟩
    | none => ⟨f.registeredIn, .firstRegistration⟩
  else
    match firstApplicable (criteria f) with
    | some (g, s) => ⟨s, g⟩
    | none => ⟨f.registeredIn, .firstRegistration⟩

/-- Art. 16(4): a security threat designates the State of registration before any criterion. -/
theorem determine_security (f : Facts) (h : f.securityThreat = true) :
    determine f = ⟨f.registeredIn, .securityThreat⟩ := by
  simp [determine, h]

/-- Art. 25(1): for an unaccompanied minor only Art. 25 applies (or the Art. 16(2) fallback). -/
theorem determine_minor (f : Facts) (h1 : f.securityThreat = false)
    (h2 : f.unaccompaniedMinor = true) :
    (determine f).ground = .unaccompaniedMinor ∨ (determine f).ground = .firstRegistration := by
  simp only [determine, h1, h2, Bool.false_eq_true, ↓reduceIte]
  split <;> simp

/-- Arts. 24(1) and 26: a family member residing as a beneficiary or long-term resident, with
    written desire, prevails over every later criterion (documents, entry, ...). -/
theorem determine_familyResident (f : Facts) (s : MemberState) (h1 : f.securityThreat = false)
    (h2 : f.unaccompaniedMinor = false) (h3 : art26 f = some s) :
    determine f = ⟨s, .familyResident⟩ := by
  simp [determine, criteria, firstApplicable, h1, h2, h3]

/-- Art. 33(1): the 20-month window only closes: an earlier registration is also within it. -/
theorem entryWindow_antitone {c r r' : Date} (h : r ≤ r') (h' : entryWindowOpen c r' = true) :
    entryWindowOpen c r = true := by
  have hr : r.toDays ≤ r'.toDays := h
  simp only [entryWindowOpen, decide_eq_true_eq] at *
  omega

/-! ## Family procedure (Art. 28) -/

/-- Art. 28: a family member whose application is registered together with the others. -/
structure FamilyMember where
  /-- Date of birth (Art. 28(b): the oldest). -/
  birth : Date
  /-- State that the criteria indicate for this person. -/
  indicated : MemberState
  deriving Repr

/-- Art. 28(a): number of family members for whom the criteria indicate `s`. -/
def countFor (fam : List FamilyMember) (s : MemberState) : Nat :=
  (fam.filter (fun m => m.indicated == s)).length

/-- Art. 28(b): the oldest family member (the first one on equal birth dates). -/
def oldest : List FamilyMember → Option FamilyMember
  | [] => none
  | x :: xs =>
    match oldest xs with
    | none => some x
    | some y => if y.birth.toDays < x.birth.toDays then some y else some x

/-- Art. 28: the State responsible for the largest number, otherwise for the oldest. -/
def art28 (fam : List FamilyMember) : Option MemberState :=
  let states := (fam.map (·.indicated)).eraseDups
  let m := (states.map (countFor fam)).foldl max 0
  match states.filter (fun s => countFor fam s == m) with
  | [s] => some s
  | _ => (oldest fam).map (·.indicated)

/-! ## Dependent persons, discretionary clauses, place of application (Arts. 17, 34, 35) -/

/-- Art. 34(1): a dependency between the applicant and a child, sibling or parent. -/
structure Dependency where
  /-- Pregnancy, new-born child, serious illness, severe disability, severe psychological
      trauma or old age. -/
  ground : Bool
  /-- State where the child, sibling or parent is legally resident. -/
  relativeState : MemberState
  /-- Family ties existed before arrival. -/
  tiesBeforeArrival : Bool
  /-- The carer is able to take care of the dependent person. -/
  ableToCare : Bool
  /-- The persons concerned expressed their desire in writing. -/
  writtenDesire : Bool
  /-- Art. 34(2): the applicant's health prevents travel for a significant period of time. -/
  cannotTravel : Bool := false
  deriving Repr

/-- Art. 34(1) and (2): the State that keeps or brings the family together. -/
def art34 (present : MemberState) (d : Dependency) : Option MemberState :=
  if d.ground && d.tiesBeforeArrival && d.ableToCare && d.writtenDesire then
    if d.cannotTravel then some present else some d.relativeState
  else none

/-- Art. 17(1) and (2): where the application must be made and registered. -/
def applicationPlace (firstEntry present : MemberState) (validDocIssuer : Option MemberState)
    (expiredOrRevokedDoc : Bool) : MemberState :=
  match validDocIssuer with
  | some s => s
  | none => if expiredOrRevokedDoc then present else firstEntry

/-- Art. 35(2): reply to a humanitarian take charge request within two months of receipt. -/
def humanitarianReplyDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 2)

/-! ## Take charge (Arts. 39, 40 and 45) -/

/-- Arts. 39(1) and 45(1): last day for a take charge request: two months from registration,
    one month from a Eurodac or VIS hit; for a detained person at most two weeks from
    registration, or one week from a later detention. -/
def takeChargeRequestDeadline (hol : List Date) (registered : Date) (hit : Option Date)
    (detainedOn : Option Date) : Nat :=
  let normal := match hit with
    | some h => periodEnd hol h (.months 1)
    | none => periodEnd hol registered (.months 2)
  match detainedOn with
  | none => normal
  | some d =>
    if d.toDays ≤ registered.toDays then min normal (periodEnd hol registered (.weeks 2))
    else min normal (periodEnd hol d (.weeks 1))

/-- Arts. 40 and 45(2): the reply regime. -/
inductive ReplyRegime where
  /-- Art. 40(1): one month. -/
  | ordinary
  /-- Art. 40(2): two weeks after a Eurodac or VIS hit. -/
  | hit
  /-- Arts. 39(2) and 40(7): the period requested, failing that two weeks. -/
  | urgent
  /-- Art. 45(2): one week for a detained person. -/
  | detained
  deriving DecidableEq, Repr

/-- Arts. 40(1), (2), (7), (8) and 45(2): last day for an objection; afterwards silence is
    acceptance. -/
def replyDeadline (hol : List Date) (received : Date) : ReplyRegime → Nat
  | .ordinary => periodEnd hol received (.months 1)
  | .hit => periodEnd hol received (.weeks 2)
  | .urgent => periodEnd hol received (.weeks 2)
  | .detained => periodEnd hol received (.weeks 1)

/-- Art. 39(2): the period requested for an urgent reply is at least one week. -/
def urgentPeriodValid (days : Nat) : Bool := days ≥ 7

/-- Art. 39: a take charge request and its reply. -/
structure TakeCharge where
  /-- Date of registration of the application. -/
  registered : Date
  /-- Art. 39(1), second subparagraph: date of a Eurodac or VIS hit. -/
  hit : Option Date := none
  /-- Art. 45(1): date of detention. -/
  detainedOn : Option Date := none
  /-- Date the request was made (taken as received the same day). -/
  requestSent : Date
  /-- Art. 40: the reply regime. -/
  regime : ReplyRegime := .ordinary
  /-- Art. 39(1), fourth subparagraph: unaccompanied minor, request in the best interests. -/
  unaccompaniedMinor : Bool := false
  /-- Reply: its date and whether it objects with substantiated reasons. -/
  reply : Option (Date × Bool) := none
  deriving Repr

/-- Arts. 39 and 40: outcome of a take charge request. -/
inductive TakeChargeOutcome where
  /-- Art. 39(1), third subparagraph: the request is late, the State of registration is
      responsible. -/
  | lapsed
  /-- Art. 40(8): objection with substantiated reasons in time. -/
  | refused
  /-- Art. 40(8): accepted, explicitly or by lack of objection, on the given day number. -/
  | accepted (day : Nat)
  deriving DecidableEq, Repr

/-- Arts. 39(1), 40(8) and 45(2): the outcome of a take charge request. -/
def takeChargeOutcome (hol : List Date) (t : TakeCharge) : TakeChargeOutcome :=
  let dl := replyDeadline hol t.requestSent t.regime
  if !t.unaccompaniedMinor &&
      takeChargeRequestDeadline hol t.registered t.hit t.detainedOn < t.requestSent.toDays then
    .lapsed
  else
    match t.reply with
    | some (d, true) => if d.toDays ≤ dl then .refused else .accepted dl
    | some (d, false) => .accepted (min d.toDays dl)
    | none => .accepted dl

/-- Art. 39(1), third subparagraph: a late request (other than for an unaccompanied minor)
    leaves responsibility with the State of registration, whatever the reply. -/
theorem late_request_lapses (hol : List Date) (t : TakeCharge) (hm : t.unaccompaniedMinor = false)
    (hl : takeChargeRequestDeadline hol t.registered t.hit t.detainedOn < t.requestSent.toDays) :
    takeChargeOutcome hol t = .lapsed := by
  simp [takeChargeOutcome, hm, hl]

/-- Art. 40(8): without a reply, a timely request is accepted. -/
theorem silence_is_acceptance (hol : List Date) (t : TakeCharge) (hr : t.reply = none)
    (hl : t.requestSent.toDays ≤ takeChargeRequestDeadline hol t.registered t.hit t.detainedOn) :
    takeChargeOutcome hol t = .accepted (replyDeadline hol t.requestSent t.regime) := by
  have : ¬ takeChargeRequestDeadline hol t.registered t.hit t.detainedOn < t.requestSent.toDays :=
    by omega
  simp [takeChargeOutcome, hr, this]

/-- Helper for Arts. 40 to 45: a period of `a` weeks ends no later than one of `b ≥ a` weeks. -/
theorem weeks_mono (hol : List Date) (e : Date) {a b : Nat} (ha : 1 ≤ a) (hab : a ≤ b) :
    periodEnd hol e (.weeks a) ≤ periodEnd hol e (.weeks b) := by
  have h1 : (Period.weeks a).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have h2 : (Period.weeks b).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  unfold periodEnd
  simp only [h1, h2, ↓reduceIte]
  apply Nat.max_le.mpr
  constructor
  · exact Nat.le_trans (nextWorkingDay_mono hol (by simp only [Period.lastDay]; omega))
      (Nat.le_max_left _ _)
  · exact Nat.le_max_right _ _

/-- Arts. 40(2) and 45(2): the detention reply period ends no later than the hit reply period. -/
theorem detained_reply_le_hit (hol : List Date) (e : Date) :
    replyDeadline hol e .detained ≤ replyDeadline hol e .hit :=
  weeks_mono (a := 1) (b := 2) hol e (by decide) (by decide)

/-- Art. 39(1), counterexample: on the reading that the one-month period after a hit replaces
    the two-month period, a late hit (25 October 2026) extends the time for the request. -/
theorem late_hit_extends :
    takeChargeRequestDeadline [] ⟨2026, 9, 1⟩ none none <
      takeChargeRequestDeadline [] ⟨2026, 9, 1⟩ (some ⟨2026, 10, 25⟩) none := by decide

/-! ## Take back (Arts. 41 and 45) -/

/-- Arts. 41(1) and 45(1): take back notification within two weeks of the Eurodac hit. -/
def takeBackNotificationDeadline (hol : List Date) (hit : Date) : Nat :=
  periodEnd hol hit (.weeks 2)

/-- Art. 41(3): confirmation of receipt, or proof of non-responsibility, within two weeks. -/
def takeBackConfirmationDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.weeks 2)

/-- Art. 41: a take back notification. -/
structure TakeBack where
  /-- Date of the Eurodac hit. -/
  hit : Date
  /-- Date of the notification (taken as received the same day). -/
  notified : Date
  /-- Art. 41(3): date on which the notified State demonstrates it is not responsible
      (Art. 37) or that the indication in Eurodac is incorrect. -/
  rebuttal : Option Date := none
  deriving Repr

/-- Art. 41(3) and (4): the notified State is bound to take back, unless it rebutted in time.
    Art. 41(1), second sentence: a late notification does not affect the obligation. -/
def takeBackConfirmed (hol : List Date) (t : TakeBack) : Bool :=
  match t.rebuttal with
  | some d => takeBackConfirmationDeadline hol t.notified < d.toDays
  | none => true

/-- Art. 41(1), second sentence: unlike a take charge request (`late_request_lapses`), a take
    back notification made after the two weeks still binds the responsible State. -/
theorem late_notification_binds (hol : List Date) (t : TakeBack) (h : t.rebuttal = none) :
    takeBackConfirmed hol t = true := by
  simp [takeBackConfirmed, h]

/-! ## Transfer decision, remedies, detention (Arts. 42 to 45) -/

/-- Art. 42(1): transfer decision within two weeks of acceptance or confirmation. -/
def transferDecisionDeadline (hol : List Date) (acceptance : Date) : Nat :=
  periodEnd hol acceptance (.weeks 2)

/-- Art. 43(2): the national period for an appeal is at least one week and at most three
    weeks (in days). -/
def remedyPeriodValid (days : Nat) : Bool := 7 ≤ days && days ≤ 21

/-- Art. 43(3): decision on suspension within one month of receipt of the request. -/
def suspensionDecisionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-- Art. 44(1) and (2): detention for transfer is permitted only on a risk of absconding or for
    national security or public order, after an individual assessment, proportionate, where
    less coercive measures cannot be applied effectively; never only because the person is
    subject to the procedure. -/
def detentionPermitted (riskOfAbsconding securityOrOrder individualAssessment proportional
    alternativesIneffective : Bool) : Bool :=
  (riskOfAbsconding || securityOrOrder) && individualAssessment && proportional &&
    alternativesIneffective

/-- Art. 45(3): a detained person is transferred within five weeks of acceptance or
    confirmation, or of the end of suspensive effect. -/
def detainedTransferDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.weeks 5)

/-- Art. 45(4): the person is no longer detained once the five weeks have passed without
    transfer. -/
def mustRelease (hol : List Date) (start today : Date) (transferred : Bool) : Bool :=
  !transferred && detainedTransferDeadline hol start < today.toDays

/-! ## Transfer time limits (Art. 46) -/

/-- Art. 46: the facts governing the transfer time limit. -/
structure Transfer where
  /-- Art. 46(1): acceptance, confirmation, or final decision on an appeal with suspensive
      effect. -/
  start : Date
  /-- Art. 46(2): the transfer could not be carried out because of imprisonment. -/
  imprisoned : Bool := false
  /-- Art. 46(2): date on which the responsible State was informed of absconding, physical
      resistance, intentional unfitness or non-compliance with medical requirements. -/
  abscondingInformed : Option Date := none
  /-- Art. 46(2), second subparagraph: date the person became available again. -/
  availableAgain : Option Date := none
  deriving Repr

/-- Art. 46(1): the six-month time limit. -/
def transferBase (hol : List Date) (t : Transfer) : Nat :=
  periodEnd hol t.start (.months 6)

/-- Art. 46(2): extension up to one year for imprisonment. -/
def afterImprisonment (hol : List Date) (t : Transfer) : Nat :=
  if t.imprisoned then max (transferBase hol t) (periodEnd hol t.start (.years 1))
  else transferBase hol t

/-- Art. 46(2): extension up to three years from the information on absconding. -/
def afterAbsconding (hol : List Date) (t : Transfer) : Nat :=
  match t.abscondingInformed with
  | some i => max (afterImprisonment hol t) (periodEnd hol i (.years 3))
  | none => afterImprisonment hol t

/-- Art. 46(1) and (2): the last day for the transfer, with the three-month period after the
    person becomes available again when less than three months of the six remain. -/
def transferEnd (hol : List Date) (t : Transfer) : Nat :=
  match t.availableAgain with
  | some r =>
    if transferBase hol t < periodEnd hol r (.months 3) then
      max (afterAbsconding hol t) (periodEnd hol r (.months 3))
    else afterAbsconding hol t
  | none => afterAbsconding hol t

/-- Arts. 37(1) and 46(2): responsibility passes to the transferring State if the transfer has
    not taken place by the end of the time limit. -/
def responsibilityShifts (hol : List Date) (t : Transfer) (transferredOn : Option Date)
    (today : Date) : Bool :=
  match transferredOn with
  | some d => transferEnd hol t < d.toDays
  | none => transferEnd hol t < today.toDays

/-- Helper for Art. 46(2): the imprisonment extension never shortens the time limit. -/
theorem base_le_afterImprisonment (hol : List Date) (t : Transfer) :
    transferBase hol t ≤ afterImprisonment hol t := by
  unfold afterImprisonment
  split
  · exact Nat.le_max_left _ _
  · exact Nat.le_refl _

/-- Helper for Art. 46(2): the absconding extension never shortens the time limit. -/
theorem afterImprisonment_le_afterAbsconding (hol : List Date) (t : Transfer) :
    afterImprisonment hol t ≤ afterAbsconding hol t := by
  unfold afterAbsconding
  split
  · exact Nat.le_max_left _ _
  · exact Nat.le_refl _

/-- Helper for Art. 46(2): the three-month period never shortens the time limit. -/
theorem afterAbsconding_le_transferEnd (hol : List Date) (t : Transfer) :
    afterAbsconding hol t ≤ transferEnd hol t := by
  unfold transferEnd
  split
  · split
    · exact Nat.le_max_left _ _
    · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- Art. 46: the time limit is never shorter than six months. -/
theorem base_le_transferEnd (hol : List Date) (t : Transfer) :
    transferBase hol t ≤ transferEnd hol t :=
  Nat.le_trans (base_le_afterImprisonment hol t)
    (Nat.le_trans (afterImprisonment_le_afterAbsconding hol t)
      (afterAbsconding_le_transferEnd hol t))

/-- Art. 46(2): after absconding, the time limit runs at least three years from the
    information. -/
theorem absconding_three_years (hol : List Date) (t : Transfer) (i : Date)
    (h : t.abscondingInformed = some i) :
    periodEnd hol i (.years 3) ≤ transferEnd hol t := by
  have : periodEnd hol i (.years 3) ≤ afterAbsconding hol t := by
    simp only [afterAbsconding, h]
    exact Nat.le_max_right _ _
  exact Nat.le_trans this (afterAbsconding_le_transferEnd hol t)

/-! ## Cessation of responsibilities (Art. 37) -/

/-- Art. 37(1): events that make the acting State responsible. -/
inductive CessationEvent where
  /-- It issues a residence document to the applicant. -/
  | residenceDocument
  /-- It decides to apply Art. 35. -/
  | discretionaryClause
  /-- It considers the transfer of an unaccompanied minor not in the best interests. -/
  | minorBestInterests
  /-- It does not transfer within the time limits of Art. 46. -/
  | transferTimeLimitMissed
  deriving DecidableEq, Repr

/-- Art. 37(1): the State that acts becomes the State responsible. -/
def art37NewResponsible (acting : MemberState) (_e : CessationEvent) : MemberState := acting

/-- Art. 37(2) and (3): after a final rejection in the border procedure the obligations cease
    15 months later, unless a take back procedure is pending at that date. -/
def borderObligationsCeased (finalDecision today : Date) (takeBackPending : Bool) : Bool :=
  (finalDecision.addMonths 15).toDays < today.toDays && !takeBackPending

/-- Art. 37(4): the obligations cease after an absence from the territory of at least nine
    months, unless the person holds a valid residence document of the responsible State. -/
def absenceCessation (left returned : Date) (validResidenceDoc : Bool) : Bool :=
  !validResidenceDoc && (left.addMonths 9).toDays ≤ returned.toDays

/-! ## Solidarity (Arts. 12, 56, 57, 63, 66, Annex I) -/

/-- Art. 12(2)(a): at least 30 000 relocations a year. -/
def minRelocations : Nat := 30000

/-- Art. 12(2)(b): at least EUR 600 million of financial contributions a year, in cents. -/
def minFinancialCents : Nat := 60000000000

/-- Art. 12(2): the Commission proposal meets the minimum numbers. -/
def meetsMinimum (relocations cents : Nat) : Bool :=
  relocations ≥ minRelocations && cents ≥ minFinancialCents

/-- Art. 12(3), second subparagraph: the ratio between relocations and financial contributions
    of Art. 12(2) is maintained. -/
def ratioMaintained (relocations cents : Nat) : Bool :=
  cents * minRelocations == relocations * minFinancialCents

/-- Art. 12(3): with the ratio kept, each relocation is worth EUR 20 000 (2 000 000 cents); the
    figure is derived from Art. 12(2), it is not written in the Regulation. -/
theorem ratio_value (relocations cents : Nat) (h : ratioMaintained relocations cents = true) :
    cents = relocations * 2000000 := by
  simp only [ratioMaintained, minRelocations, minFinancialCents, beq_iff_eq] at h
  omega

/-- Art. 12(2): the minimum pool keeps the ratio and meets the minimums (non-vacuity). -/
theorem minimum_pool : meetsMinimum minRelocations minFinancialCents = true ∧
    ratioMaintained minRelocations minFinancialCents = true := by decide

/-- Art. 12(6): the Commission proposal is adopted by 15 October each year. -/
def proposalDeadline (year : Nat) : Date := ⟨year, 10, 15⟩

/-- Art. 57(1): the Council implementing act is adopted before the end of each calendar year. -/
def councilActDeadline (year : Nat) : Date := ⟨year, 12, 31⟩

/-- Art. 56(2): the types of solidarity measures, of equal value. -/
inductive SolidarityMeasure where
  /-- Art. 56(2)(a): relocation. -/
  | relocation
  /-- Art. 56(2)(b): financial contributions. -/
  | financial
  /-- Art. 56(2)(c): alternative solidarity measures. -/
  | alternative
  deriving DecidableEq, Repr

/-- Art. 57(4): alternative measures not requested by benefitting States are converted into
    financial contributions. -/
def convertedMeasure (m : SolidarityMeasure) (requested : Bool) : SolidarityMeasure :=
  if m == .alternative && !requested then .financial else m

/-- Helper for Art. 66: the sum of a figure over the participating States. -/
def total (x : MemberState → Nat) (ms : List MemberState) : Nat :=
  (ms.map x).foldl (· + ·) 0

/-- Art. 66 and Annex I: reference key in basis points, 50 % population and 50 % GDP effect,
    each the State's share of the total of the participating States `ms`. -/
def referenceKeyBp (pop gdp : MemberState → Nat) (ms : List MemberState) (s : MemberState) :
    Nat :=
  let p := total pop ms
  let g := total gdp ms
  if p = 0 || g = 0 then 0 else (5000 * pop s) / p + (5000 * gdp s) / g

/-- Helper for Arts. 57(3) and 66: `ref × (p/P + g/G) / 2`, rounded down. -/
def shareOf (ref p g bigP bigG : Nat) : Nat := ref * (p * bigG + g * bigP) / (2 * bigP * bigG)

/-- Arts. 57(3) and 66: the mandatory fair share of a reference number (relocations, or cents
    of financial contributions). -/
def fairShare (pop gdp : MemberState → Nat) (ms : List MemberState) (ref : Nat)
    (s : MemberState) : Nat :=
  shareOf ref (pop s) (gdp s) (total pop ms) (total gdp ms)

/-- Art. 66: a higher reference number never gives a lower fair share. -/
theorem shareOf_mono {r r' : Nat} (h : r ≤ r') (p g bigP bigG : Nat) :
    shareOf r p g bigP bigG ≤ shareOf r' p g bigP bigG :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Art. 66: no State's fair share exceeds the reference number. -/
theorem shareOf_le (ref p g bigP bigG : Nat) (hp : p ≤ bigP) (hg : g ≤ bigG) :
    shareOf ref p g bigP bigG ≤ ref := by
  unfold shareOf
  apply Nat.div_le_of_le_mul
  have h1 : p * bigG ≤ bigP * bigG := Nat.mul_le_mul_right bigG hp
  have h2 : g * bigP ≤ bigP * bigG := by
    rw [Nat.mul_comm bigP bigG]; exact Nat.mul_le_mul_right bigP hg
  have h3 : p * bigG + g * bigP ≤ 2 * bigP * bigG := by
    rw [Nat.mul_assoc, Nat.two_mul]; exact Nat.add_le_add h1 h2
  rw [Nat.mul_comm (2 * bigP * bigG) ref]
  exact Nat.mul_le_mul_left ref h3

/-- Arts. 57(3) and 66, counterexample: rounded fair shares need not add up to the reference
    number (three equal States sharing 10 relocations get 3 each). -/
theorem shareOf_rounding : 3 * shareOf 10 1 1 3 3 < 10 := by decide

/-- Art. 63(1) and (2)(a): relocation pledges of at least 50 % of the number in the Commission
    proposal open responsibility offsets. -/
def offsetsAvailable (pledged proposed : Nat) : Bool := 2 * pledged ≥ proposed

/-- Art. 63(2)(b): a contributing State that pledged 50 % or more of its fair share as
    relocations may offer offsets. -/
def offsetsOffered (pledgedRelocations fairShareRelocations : Nat) : Bool :=
  2 * pledgedRelocations ≥ fairShareRelocations

/-- Art. 63(3): mandatory offsets when relocation pledges are below 30 000 or below 60 % of the
    reference number. -/
def mandatoryOffsets (pledged reference : Nat) : Bool :=
  pledged < minRelocations || 100 * pledged < 60 * reference

/-- Art. 63(3): offsets up to the higher of 30 000 and 60 % of the reference number (rounded
    down). -/
def offsetCeiling (reference : Nat) : Nat := max minRelocations (60 * reference / 100)

/-- Art. 63(7): a State is not obliged beyond its fair share. -/
def offsetObligation (requested fairShareRelocations : Nat) : Nat :=
  min requested fairShareRelocations

/-- Art. 63(8)(b): the grounds of Arts. 29 to 33. -/
def offsetGround : Ground → Bool
  | .document | .diploma | .visaWaived | .transitArea | .entry => true
  | _ => false

/-- Art. 63(8): an application can be offset: not an unaccompanied minor, benefitting State
    responsible under Arts. 29 to 33, transfer time limit not expired, no absconding from the
    contributing State, not a beneficiary of international protection, not an admitted person. -/
def offsetEligible (g : Ground) (minor timeLimitExpired absconded beneficiary admitted : Bool) :
    Bool :=
  !minor && offsetGround g && !timeLimitExpired && !absconded && !beneficiary && !admitted

/-- Art. 63(8)(b): responsibility based on family links (Arts. 25 to 27) is never offset. -/
theorem family_not_offset (minor e a b ad : Bool) :
    offsetEligible .unaccompaniedMinor minor e a b ad = false ∧
    offsetEligible .familyResident minor e a b ad = false ∧
    offsetEligible .familyApplicant minor e a b ad = false := by
  simp [offsetEligible, offsetGround]

/-- Art. 63(3): the ceiling is never below 30 000. -/
theorem offsetCeiling_ge (reference : Nat) : minRelocations ≤ offsetCeiling reference :=
  Nat.le_max_left _ _

/-! ## Relocation (Art. 67) -/

/-- Art. 67(9): confirmation within one week of receipt of the information, two weeks in
    complex cases; silence entails the obligation to relocate. -/
def relocationConfirmationDeadline (hol : List Date) (received : Date) (complex : Bool) : Nat :=
  if complex then periodEnd hol received (.weeks 2) else periodEnd hol received (.weeks 1)

/-- Art. 67(10): transfer decision within one week of the confirmation. -/
def relocationDecisionDeadline (hol : List Date) (confirmed : Date) : Nat :=
  periodEnd hol confirmed (.weeks 1)

/-- Art. 67(10): the latest day for notifying the decision: two days before the transfer for an
    applicant, one week before for a beneficiary of international protection. -/
def relocationNoticeLatest (transfer : Date) (beneficiary : Bool) : Nat :=
  if beneficiary then transfer.toDays - 7 else transfer.toDays - 2

/-- Art. 67(11): transfer within four weeks of the confirmation or the final decision on an
    appeal with suspensive effect. -/
def relocationTransferDeadline (hol : List Date) (start : Date) : Nat :=
  periodEnd hol start (.weeks 4)

/-- Art. 67(9): the complex-case period ends no earlier than the ordinary one. -/
theorem relocation_complex_later (hol : List Date) (e : Date) :
    relocationConfirmationDeadline hol e false ≤ relocationConfirmationDeadline hol e true := by
  simp only [relocationConfirmationDeadline, Bool.false_eq_true, ↓reduceIte]
  exact weeks_mono (a := 1) (b := 2) hol e (by decide) (by decide)

end EuLaw.Migration.AsylumMigrationManagement
