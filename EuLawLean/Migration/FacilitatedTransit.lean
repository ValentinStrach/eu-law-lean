import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Regulation (EC) No 693/2003: Facilitated Transit Document (FTD) and Facilitated Rail Transit
Document (FRTD)

Council Regulation (EC) No 693/2003 of 14 April 2003 establishing a specific Facilitated
Transit Document (FTD), a Facilitated Rail Transit Document (FRTD) and amending the Common
Consular Instructions and the Common Manual, OJ L 99, 17.4.2003, p. 8,
ELI <http://data.europa.eu/eli/reg/2003/693/oj>, CELEX 32003R0693.

## Version used

The only consolidated text, of 18 April 2003 (02003R0693-20030418), which is the original
text: the Regulation has never been amended. No pending proposal is modelled.

## Checked figures and rules

* Art. 1(2): facilitated transit is the specific and direct transit by land of a third-country
  national who must cross one or several Member States to travel between two parts of his own
  country that are not geographically contiguous.
* Art. 2(1), (2): the FTD allows multiple entries by any means of land transport; the FRTD a
  single entry and return by rail.
* Art. 3(1): both have the value of transit visas and are valid for the issuing Member State
  and the Member States of transit. Art. 3(2): the FTD is valid for at most three years, a
  transit at most 24 hours. Art. 3(3): the FRTD is valid for at most three months, a transit at
  most six hours.
* Art. 4: the four issuing conditions; the frequent-travel reasons of point (d) apply only to
  the FTD, and the prior consultation of Art. 17(2) of the Schengen Convention does not apply
  to the FRTD (point (c)).
* Art. 5(1): an FTD application goes to a Member State that has communicated its decision to
  issue, and, if several have, to the Member State of first entry. Art. 5(2): FRTD applications
  may be transmitted via other authorities or third parties.
* Art. 6(1): issued by consular offices, never at the border; the FRTD decision is taken at the
  latest 24 hours after the electronic transmission of Art. 5(4). Art. 6(2), (3): never in an
  expired travel document, and the travel document must be valid longer than the FTD/FRTD.
  Art. 6(4): a travel document valid for no Member State takes the separate form of Regulation
  (EC) No 333/2002; one valid for some Member States limits the FTD/FRTD to them.
* Art. 7: the FTD fee is EUR 5; the FRTD is free of charge.
* Art. 8(2): reasons for a refusal are given where national law requires them.
* Art. 9: penalties for misuse include the possibility of cancelling or revoking the FTD/FRTD.
* Art. 12(1): a decision to issue enters into force on its publication; Art. 12(2): a decision
  to stop issuing on the thirtieth day following its publication.
* Art. 13: the Commission reports at the latest three years after the entry into force of the
  first decision under Art. 12(1).
* Art. 14: entry into force on the day following publication (17 April 2003), so on
  18 April 2003.

## Assumptions

* Validity periods are counted in calendar months from the first day of validity with
  `Date.addMonths` (three years as 36 months), and transit times in whole hours.
* The validity of the travel document is "longer" when it expires strictly after the FTD/FRTD;
  a travel document has expired when its expiry date is before the date of affixing.
* Art. 5(1): where several Member States issue the FTD and the applicant's first entry is in
  none of them, no Member State is designated (`none`).
* Art. 9: "cancelling or revoking" is satisfied when national law provides either measure.
* The issuing conditions of Art. 4 (valid document, entry alert, threat, valid reasons) are
  Boolean inputs.

The last part of the module covers the uniform formats (Art. 2(3)), the motives for frequent
travel and the two forms (Art. 5(1), (3), (4)), refusals under national law (Art. 8(1)), the
subsidiary visa acquis (Art. 10) and the two amendments of Art. 11, spent since the Common
Consular Instructions and the Common Manual were replaced by the Visa Code (Regulation (EC) No
810/2009) and the Schengen Borders Code.

Outside the model: the layout of the forms of Annexes I and II.
-/

namespace EuLaw.Migration.FacilitatedTransit

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 12, 13 and 14) -/

/-- Art. 14: publication in OJ L 99 of 17 April 2003. -/
def published : Date := ⟨2003, 4, 17⟩

/-- Art. 14: entry into force on the day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 12(1): a Member State's decision to issue, published on `pub`, enters into force on
the date of its publication. -/
def issueDecisionInForce (pub : Date) : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce pub (some .dayOfPublication)

/-- Art. 12(2): a decision no longer to issue, published on `pub`, enters into force on the
thirtieth day following its publication. -/
def stopDecisionInForce (pub : Date) : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce pub (some (.nthDayFollowing 30))

/-- Art. 13: the latest date of the Commission's report, three years after the entry into force
of the first decision under Art. 12(1), published on `firstPub`. -/
def reportDeadline (firstPub : Date) : Date := (issueDecisionInForce firstPub).addMonths 36

/-- Art. 12: a decision to stop issuing takes effect 30 days after one to issue published the
same day. -/
theorem stop_later_than_issue (pub : Date) :
    stopDecisionInForce pub = pub.addDays 30 ∧ issueDecisionInForce pub = pub :=
  ⟨rfl, rfl⟩

/-! ## The two documents (Arts. 1 to 3) -/

/-- Art. 1(1): the two specific authorisations. -/
inductive Kind where
  /-- Art. 2(1): the Facilitated Transit Document. -/
  | ftd
  /-- Art. 2(2): the Facilitated Rail Transit Document. -/
  | frtd
  deriving DecidableEq, Repr

/-- Art. 1(2): the features of a journey relevant to facilitated transit. -/
structure Journey where
  /-- Art. 1(2): the traveller is a third-country national. -/
  thirdCountryNational : Bool := true
  /-- Art. 1(2): the journey links two parts of the traveller's own country. -/
  betweenPartsOfOwnCountry : Bool := true
  /-- Art. 1(2): those parts are not geographically contiguous. -/
  nonContiguous : Bool := true
  /-- Art. 1(2): the traveller must necessarily cross one or several Member States. -/
  mustCrossMemberStates : Bool := true
  /-- Art. 1(2): the transit is specific and direct. -/
  direct : Bool := true
  /-- Art. 1(2): the transit is by land. -/
  byLand : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(2): the journey is a facilitated transit. -/
def Journey.isFacilitatedTransit (j : Journey) : Bool :=
  j.thirdCountryNational && j.betweenPartsOfOwnCountry && j.nonContiguous &&
    j.mustCrossMemberStates && j.direct && j.byLand

/-- Art. 2: means of transport. -/
inductive Transport where
  /-- Rail. -/
  | rail
  /-- Road (car, coach, lorry). -/
  | road
  /-- Air, not a land transport (Art. 1(2)). -/
  | air
  /-- Sea, not a land transport (Art. 1(2)). -/
  | sea
  deriving DecidableEq, Repr

/-- Art. 1(2): the means of transport is a land transport. -/
def Transport.isLand : Transport → Bool
  | .rail | .road => true
  | _ => false

/-- Art. 2(1), (2): the document covers the means of transport: any land transport for the
FTD, rail only for the FRTD. -/
def transportAllowed : Kind → Transport → Bool
  | .ftd, t => t.isLand
  | .frtd, t => t == .rail

/-- Art. 2(1), (2): the document covers `entries` entries into the territory: multiple for the
FTD, a single entry (and return) for the FRTD. -/
def entriesAllowed (k : Kind) (entries : Nat) : Bool :=
  match k with
  | .ftd => true
  | .frtd => decide (entries ≤ 1)

/-- Art. 3(2), (3): the maximum period of validity in months (three years, three months). -/
def maxValidityMonths : Kind → Nat
  | .ftd => 36
  | .frtd => 3

/-- Art. 3(2), (3): the maximum duration of one transit in hours. -/
def maxTransitHours : Kind → Nat
  | .ftd => 24
  | .frtd => 6

/-- Art. 3(2), (3): the latest expiry date of a document valid from `start`. -/
def latestExpiry (k : Kind) (start : Date) : Date := start.addMonths (maxValidityMonths k)

/-- Art. 3(2), (3): a document valid from `start` to `expiry` respects the maximum validity. -/
def validityOk (k : Kind) (start expiry : Date) : Bool :=
  decide (start ≤ expiry) && decide (expiry ≤ latestExpiry k start)

/-- Art. 3(2), (3): a transit lasting `hours` respects the limit. -/
def transitOk (k : Kind) (hours : Nat) : Bool := decide (hours ≤ maxTransitHours k)

/-- Art. 3(3): the FRTD is valid for a shorter period than the FTD. -/
theorem frtd_validity_shorter : maxValidityMonths .frtd < maxValidityMonths .ftd := by decide

/-- Art. 3(2), (3): the transit limits are ordered, six hours for the FRTD, 24 for the FTD. -/
theorem transit_limits_ordered : maxTransitHours .frtd < maxTransitHours .ftd := by decide

/-- Art. 3(2), (3): a transit that respects the FRTD limit respects the FTD limit. -/
theorem frtd_transit_ok_ftd (h : Nat) (hk : transitOk .frtd h = true) :
    transitOk .ftd h = true := by
  have h6 : h ≤ 6 := of_decide_eq_true hk
  exact decide_eq_true (show h ≤ 24 by omega)

/-- Art. 2(2): the FRTD covers rail only. -/
theorem frtd_rail_only (t : Transport) (h : transportAllowed .frtd t = true) : t = .rail := by
  cases t <;> simp_all [transportAllowed]

/-- Art. 2: whatever the document, transport by air or sea is not covered. -/
theorem no_air_or_sea (k : Kind) : transportAllowed k .air = false ∧ transportAllowed k .sea =
    false := by
  cases k <;> decide

/-! ## Issuing conditions (Art. 4) -/

/-- Art. 4: the applicant's situation. -/
structure Applicant where
  /-- Art. 4(a): a valid document authorising the holder to cross external borders. -/
  validDocument : Bool := true
  /-- Art. 4(b): an alert has been issued for the purposes of refusing entry. -/
  entryAlert : Bool := false
  /-- Art. 4(c): considered a threat to public policy, national security or international
  relations of a Member State. -/
  threat : Bool := false
  /-- Art. 4(d): valid reasons for frequent travelling between the two parts of the country. -/
  frequentTravelReasons : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4: the applicant meets the conditions to obtain the document; point (d) applies only
to the FTD. -/
def eligible (k : Kind) (a : Applicant) : Bool :=
  a.validDocument && !a.entryAlert && !a.threat &&
    match k with
    | .ftd => a.frequentTravelReasons
    | .frtd => true

/-- Art. 4(c), second sentence: prior consultation under Art. 17(2) of the Schengen Convention
applies to the FTD but not to the FRTD. -/
def priorConsultation : Kind → Bool
  | .ftd => true
  | .frtd => false

/-- Art. 4: every applicant eligible for an FTD is eligible for an FRTD. -/
theorem ftd_eligible_frtd (a : Applicant) (h : eligible .ftd a = true) :
    eligible .frtd a = true := by
  simp_all [eligible]

/-- Art. 4(b): an entry alert excludes both documents. -/
theorem alert_excludes (k : Kind) (a : Applicant) (h : a.entryAlert = true) :
    eligible k a = false := by
  simp [eligible, h]

/-! ## Application and issuing (Arts. 5 and 6) -/

/-- Art. 5(1): the Member State to which an FTD application is presented, given the Member
States that have communicated a decision to issue under Art. 12 and the Member State of first
entry. -/
def competentState (issuing : List MemberState) (firstEntry : MemberState) :
    Option MemberState :=
  match issuing with
  | [] => none
  | [s] => some s
  | _ => if issuing.contains firstEntry then some firstEntry else none

/-- Art. 5(2): applications may as a rule be transmitted via other authorities or third
parties (for the FRTD, for example by the railway company). -/
def thirdPartyTransmission : Kind → Bool
  | .ftd => false
  | .frtd => true

/-- Art. 6(1): where the document is issued. -/
inductive Place where
  /-- A consular office of the Member State. -/
  | consulate
  /-- A border crossing point. -/
  | border
  deriving DecidableEq, Repr

/-- Art. 6(1): the document may be issued at the place. -/
def placeOk : Place → Bool
  | .consulate => true
  | .border => false

/-- Art. 6(1): the document is never issued at the border. -/
theorem never_at_border : placeOk .border = false := rfl

/-- Art. 6(1), second sentence: the FRTD decision, taken `hoursAfter` hours after the
electronic transmission of Art. 5(4), is in time. -/
def frtdDecisionInTime (hoursAfter : Nat) : Bool := decide (hoursAfter ≤ 24)

/-- Art. 6(2), (3): the document valid until `docExpiry` may be affixed on `affixedOn` in a
travel document expiring on `travelDocExpiry`: not expired, and valid longer. -/
def mayAffix (affixedOn travelDocExpiry docExpiry : Date) : Bool :=
  decide (affixedOn ≤ travelDocExpiry) && decide (docExpiry < travelDocExpiry)

/-- Art. 6(4): the Member States for which the travel document is valid. -/
inductive DocValidity where
  /-- Valid for all Member States. -/
  | all
  /-- Valid only for the listed Member States. -/
  | only (states : List MemberState)
  /-- Valid for no Member State. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 6(4): where the document is affixed. -/
inductive Support where
  /-- In the travel document. -/
  | travelDocument
  /-- On the separate form for affixing a visa of Regulation (EC) No 333/2002. -/
  | separateForm
  deriving DecidableEq, Repr

/-- Art. 6(4), first and second sentences: a travel document valid for no Member State takes
the separate form. -/
def support : DocValidity → Support
  | .none => .separateForm
  | _ => .travelDocument

/-- Art. 3(1) and 6(4), third sentence: the document is territorially valid for `s`, given the
issuing Member State, the Member States of transit and the validity of the travel document. -/
def validFor (issuing : MemberState) (transit : List MemberState) (v : DocValidity)
    (s : MemberState) : Bool :=
  (s == issuing || transit.contains s) &&
    match v with
    | .only states => states.contains s
    | _ => true

/-- Art. 3(1): the document is never valid for a Member State that is neither the issuing one
nor a transit one. -/
theorem not_valid_outside (i : MemberState) (t : List MemberState) (v : DocValidity)
    (s : MemberState) (h1 : (s == i) = false) (h2 : t.contains s = false) :
    validFor i t v s = false := by
  unfold validFor
  rw [h1, h2]
  rfl

/-! ## Fees (Art. 7) -/

/-- Art. 7: the fee in euro cents, EUR 5 for the FTD and nothing for the FRTD. -/
def feeCents : Kind → Nat
  | .ftd => 500
  | .frtd => 0

/-- Art. 7(2): the FRTD is free of charge. -/
theorem frtd_free : feeCents .frtd = 0 := rfl

/-- Art. 7: no fee exceeds EUR 5. -/
theorem fee_le_five_euro (k : Kind) : feeCents k ≤ 500 := by cases k <;> decide

/-! ## Refusal and penalties (Arts. 8 and 9) -/

/-- Art. 8(2): the reasons for a refusal are communicated when national law requires them. -/
def mustCommunicateReasons (refused nationalLawRequires : Bool) : Bool :=
  refused && nationalLawRequires

/-- Art. 9: penalties available in national law for misuse of the scheme. -/
inductive Penalty where
  /-- A fine. -/
  | fine
  /-- A ban on further applications. -/
  | applicationBan
  /-- Cancelling the FTD/FRTD. -/
  | cancellation
  /-- Revoking the FTD/FRTD. -/
  | revocation
  deriving DecidableEq, Repr

/-- Art. 9, second paragraph: the national penalties include the possibility of cancelling or
revoking the document. -/
def penaltiesComply (ps : List Penalty) : Bool :=
  ps.contains .cancellation || ps.contains .revocation

/-! ## Applications, refusals and the visa acquis (Arts. 2(3), 5, 8, 10 and 11) -/

/-- Art. 2(3): FTDs and FRTDs are issued in the uniform formats of Regulation (EC) No 694/2003. -/
def formatOk (uniformFormat : Bool) : Bool := uniformFormat

/-- Art. 5(1), third sentence: the motives an applicant documents when frequent travel has to be
    shown. -/
inductive FrequentTravelMotive where
  | familyLinks
  | social
  | economic
  | other
  deriving DecidableEq, Repr

/-- Art. 5(1), third sentence: documents on at least one motive are produced when the authorities
    find it appropriate. -/
def frequentTravelShown (asked : Bool) (documented : List FrequentTravelMotive) : Bool :=
  !asked || !documented.isEmpty

/-- Art. 5(1): a request for documents left without any fails. -/
theorem no_motive_documented : frequentTravelShown true [] = false := rfl

/-- Art. 5(3) and (4): the support of the application: the standard form of Annex I for the FTD,
    the Personal Data Sheet of Annex II for the FRTD. -/
inductive ApplicationForm where
  | annexIForm
  | annexIIPersonalDataSheet
  deriving DecidableEq, Repr

/-- Art. 5(3) and (4): the form for each document. -/
def applicationForm : Kind → ApplicationForm
  | .ftd => .annexIForm
  | .frtd => .annexIIPersonalDataSheet

/-- Art. 5(4): where a Personal Data Sheet is filled in. -/
inductive SheetMoment where
  | beforeBoarding
  | onBoard
  deriving DecidableEq, Repr

/-- Art. 5(4): the steps of an FRTD application, on a common clock in hours. -/
structure FrtdSteps where
  ticketRequest : Nat
  /-- Electronic transmission of the basic personal data. -/
  basicDataSent : Option Nat
  sheetFilled : Nat
  sheetMoment : SheetMoment
  affixing : Nat
  entry : Nat
  deriving DecidableEq, Repr

/-- Art. 5(4): on board, the sheet is filled in before the affixing and before the entry into
    the transit State, and only if the basic data were sent when the ticket was requested. -/
def FrtdSteps.ok (s : FrtdSteps) : Bool :=
  decide (s.sheetFilled < s.affixing) && decide (s.sheetFilled < s.entry) &&
    (match s.sheetMoment with
      | .beforeBoarding => true
      | .onBoard => s.basicDataSent == some s.ticketRequest)

/-- Art. 5(4): without the electronic transmission the sheet cannot be filled in on board. -/
theorem onboard_needs_transmission (s : FrtdSteps) (h : s.basicDataSent = none)
    (hb : s.sheetMoment = .onBoard) : s.ok = false := by
  simp [FrtdSteps.ok, h, hb]

/-- Art. 5(4): an ordinary case: data sent with the ticket request, sheet filled in on board. -/
theorem onboard_example :
    FrtdSteps.ok ⟨0, some 0, 30, .onBoard, 31, 32⟩ = true := by decide

/-- Art. 8(1): the refusals governed by national law: the refusal to examine and the refusal to
    issue. -/
inductive ConsularRefusal where
  | toExamine
  | toIssue
  deriving DecidableEq, Repr

/-- Arts. 8 and 10: the law that answers a question on an FTD or FRTD. -/
inductive ApplicableLaw where
  | thisRegulation
  | nationalLaw
  | schengenVisaAcquis
  deriving DecidableEq, Repr

/-- Art. 8(1): the procedures and the appeal follow the national law of the Member State whose
    consular post refused. -/
def refusalLaw : ConsularRefusal → ApplicableLaw
  | .toExamine | .toIssue => .nationalLaw

/-- Art. 10: the Schengen visa acquis applies where the Regulation has no specific rule. -/
def applicableLaw (specificRule : Option ApplicableLaw) : ApplicableLaw :=
  specificRule.getD .schengenVisaAcquis

/-- Art. 10: a specific rule always comes first, and refusals have one. -/
theorem specific_rule_first (l : ApplicableLaw) (r : ConsularRefusal) :
    applicableLaw (some l) = l ∧ applicableLaw (some (refusalLaw r)) = .nationalLaw ∧
      applicableLaw none = .schengenVisaAcquis := by
  cases r <;> exact ⟨rfl, rfl, rfl⟩

/-- Art. 11: an amendment of a Schengen instrument: the point added to its Part I and the annex
    that receives the text of Regulations 693/2003 and 694/2003. -/
structure SchengenAmendment where
  instrument : String
  pointAdded : String
  annexAdded : Nat
  deriving DecidableEq, Repr

/-- Art. 11(1) and (2): the two amendments, both spent since the Visa Code and the Schengen
    Borders Code replaced the instruments. -/
def schengenAmendments : List SchengenAmendment :=
  [⟨"Common Consular Instructions", "2.5", 17⟩, ⟨"Common Manual", "3.4", 15⟩]

/-- Art. 11: both instruments give the FTD and the FRTD the same value as a visa. -/
def sameValueAsVisa : Kind → Bool
  | .ftd | .frtd => true

end EuLaw.Migration.FacilitatedTransit
