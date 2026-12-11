import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerProcedure
import EuLawLean.Fisheries.IUU

/-!
# Regulation (EU) 2017/2403: sustainable management of external fishing fleets

Regulation (EU) 2017/2403 of the European Parliament and of the Council of 12 December 2017 on
the sustainable management of external fishing fleets, and repealing Council Regulation (EC)
No 1006/2008 (OJ L 347, 28.12.2017, p. 81), ELI <http://data.europa.eu/eli/reg/2017/2403/oj>.

Source: consolidated version 02017R2403-20260110 (10 January 2026), retrieved from CELLAR on
11 December 2026. It includes M1 (Regulation (EU) 2019/498, which inserted the United Kingdom
contingency rules, Section 4 of Title II Chapter II, Arts. 18a to 18d, and Title IIIa, Arts. 38a
to 38i, applicable until 31 December 2019) and M2 (Regulation (EU) 2023/2842, which deleted
Chapter VI, Art. 28; the former content of Art. 28 was not read). CELLAR also records Regulations
(EU) 2019/1797 and 2020/2227 as amending acts; the consolidated version does not list them and
their texts were not read. No amending act is dated after the consolidated version.
Pending proposals were not checked against their text; none is modelled.

Deadlines use Regulation 1182/71 (`EuLaw.Time.Reg1182_71.periodEnd`) for periods in days and
`EuLaw.Competition.MergerProcedure.addWorkingDays` for periods in working days; holidays are a
parameter. The Union IUU vessel list and the non-cooperating third countries come from the IUU
Regulation, whose procedure stages are reused (`EuLaw.Fisheries.IUU.NCStage`).

## Checked figures and rules

* Art. 1: rules for authorisations of Union vessels outside Union waters (third-country waters,
  RFMOs, high seas) and of third-country vessels in Union waters. Art. 3(2)(c): a direct
  authorisation is issued by a third country outside an SFPA or an exchange or joint management
  agreement. Art. 3(2)(f): chartering is a contract without change of flag.
* Art. 4: a Union vessel may fish outside Union waters only with an authorisation of its flag
  Member State issued under Chapters II to V.
* Art. 5(1): eligibility: (a) complete and accurate information, (b) a valid fishing licence
  under Art. 6 of the Control Regulation, (c) IMO number where required, (d) not on an RFMO or
  Union IUU vessel list, (e) where applicable, fishing opportunities available, (f) where
  applicable, compliance with Art. 6.
* Art. 6(1): reflagging applies to vessels that during the 5 years preceding the application
  left the Union fleet register, were reflagged in a third country and returned. Art. 6(2): the
  flag Member State verifies that under the third-country flag the vessel did not (a) engage in
  IUU fishing, (b) operate in waters of a country identified under Art. 4(1)(a) of Regulation
  1026/2012, (c) of a country listed under Art. 33 of the IUU Regulation, (d) of a country
  identified under Art. 31 of the IUU Regulation, after 6 weeks from the identification decision,
  unless the Council rejected the listing proposal. Art. 6(3): four documents. Art. 6(4): no
  authorisation if reflagged in such a listed, identified (after 6 weeks) or Regulation 1026/2012
  country. Art. 6(5): para. 4 does not apply if the operator ceased fishing and immediately
  started deregistration as soon as those circumstances became applicable.
* Art. 7(6) and (7): 15 days for the flag Member State to comply with a Commission decision
  before the Commission sends updated details to the RFMO or third country.
* Arts. 9 and 31: RFMO-managed stocks in third-country (or Union) waters only if that third
  country is a contracting party.
* Art. 10: SFPA authorisations: (a) Art. 5, (b) SFPA conditions, (c) fees and final financial
  sanctions paid, (d) third-country authorisation. Art. 11(3): the application reaches the
  Commission at least 10 calendar days before the SFPA deadline; Art. 11(4): preliminary
  examination of Art. 10(a) to (c), then transmission before the SFPA deadline if the 10-day
  deadline was met, or refusal.
* Art. 12(2), (4) and (6): 10 calendar days for Member States to react, a call for interest of 10
  days, extended to all Member States if the interest does not cover the total unused amount.
* Art. 14(2): exchange and joint management agreements: vessel details forwarded by the
  Commission and approved by the third country count as a valid authorisation for Art. 10(d).
* Art. 17(1): direct authorisations: (a) Art. 5, (b) no SFPA or exchange or joint management
  agreement in force or provisionally applied, (c) legislation, scientific evaluation and official
  bank account, (d) RFMO membership of the third country for RFMO species, (e) third-country
  authorisation or its written confirmation. Art. 17(2): no fishing before the third-country
  authorisation; suspension if not issued by the start. Art. 17(3): sources of the evaluation;
  one emanating from the third country is reviewed by a Member State or Union scientific body.
* Art. 18(2): Commission request within 10 working days; Art. 18(3): objection within 30
  calendar days of receipt of all required information; Art. 18(4): issue on expiry of the
  10-working-day period, or after the 30 days or an earlier notice of no objection;
  Art. 18(5): renewal on the same terms within 2 years of the initial authorisation.
* Art. 19: Chapter III applies under an RFMO authorisation regime, in or outside Union waters.
  Art. 20(1): (a) Union party to the RFMO, (b) flag authorisation, (c) RFMO register, (d) third
  country authorisation in third-country waters; Art. 20(2): (a) does not apply to vessels
  fishing only in Union waters with an Art. 7 Control Regulation authorisation. Art. 21: Art. 5,
  RFMO rules, Art. 10 or 17 in third-country waters. Art. 22(3) and (4): request within 10 days,
  transmission to the RFMO within 15 days.
* Art. 23: Chapter IV applies on the high seas outside Chapter III to vessels exceeding 24 metres
  overall length. Art. 24: Art. 5 and a scientific evaluation validated by a flag Member State
  institute, or a research programme with a validated protocol. Art. 25(2): request within 10
  calendar days; Art. 25(3): objection within five calendar days of the additional information.
* Art. 26: no chartering in SFPA waters, at most one charter and no sub-chartering, RFMO waters
  only if the chartering State is a party, catches counted against the chartering State, flag
  Member State informed before the start. Art. 27: for Art. 17, 21 or 24 authorisations,
  official confirmation by the chartering State and the charter details in the authorisation.
* Art. 32(1): third-country vessels need a Commission authorisation and must meet Art. 5.
  Art. 33(1): (a) surplus under Art. 62(2) and (3) UNCLOS, (b) agreement conditions and list,
  (c) information and IMO, (d) no IUU listing, (e) flag State neither listed under the IUU
  Regulation nor identified under Regulation 1026/2012; Art. 33(2): no surplus test under
  exchange or joint management agreements. Art. 36(2) and (3): authorisations suspended from the
  notification of exhaustion, withdrawn if the suspension covers all their operations.
* Art. 39(1): electronic database with a public and a secure part, recording the owner and up to
  five main beneficial owners, used for fleet management and control only. Art. 39(2): public
  list: name, flag, CFR and IMO numbers, type and target species, time and area. Art. 39(3):
  Member States submit under Arts. 11, 18, 22 and 26, third countries under Art. 34. Art. 40(2):
  technical requirements apply not earlier than 6 and not later than 18 months after adoption.
* Art. 48: entry into force on the twentieth day after publication (17 January 2018).

## Assumptions

* Art. 6(1): both the departure from the Union register and the return fall within the 5 years
  preceding the application (the literal wording); the day exactly 60 months before the
  application counts. A vessel that left earlier is outside Art. 6 even if it returned recently.
* Art. 6(2)(b) to (d) and 6(4): the status of a third country is taken at the date of each
  operation (para. 2) or of each dated observation during the foreign-flag period (para. 4).
  The 6-week period runs under Regulation 1182/71 from the identification decision; operations
  on later days count.
* Art. 6(3): without the four documents the flag Member State cannot verify, so it cannot issue.
* Art. 6(5) lifts only para. 4; para. 2 still applies.
* Art. 11(3): "at least 10 calendar days before" means sending on or before the tenth day before
  the SFPA deadline. Art. 11(4)(a): if the Member State was late, the Commission still forwards a
  compliant application, without the guarantee of the SFPA deadline.
* Arts. 18 and 25: a Commission request or objection after its deadline is disregarded; "upon
  expiry of the period" means from the day after its last day; Reg 1182/71 applies to the
  calendar-day periods.
* Art. 17(3): only an evaluation provided by the third country itself needs the review; one made
  in cooperation with it by another body does not.
* Art. 18(5): "within 2 years" is read as 24 calendar months from the initial grant.
* Art. 23: a Union vessel of 24 metres or less on the high seas outside Chapter III falls under
  no Chapter; the module reports no applicable Chapter.

Not modelled: Arts. 2, 13, 15, 18a to 18d and Title IIIa (spent United Kingdom contingency), 29,
30, 34, 35, 37, 38 and 41 to 47 (cooperation, delegation, committee, repeal, transitional
reallocation); within the articles modelled, the information duties of Arts. 7(1) to (5), 11(5),
18(6) to (8), 22(5), 32(2) and (3) and 36(1) and (4), and the database contents of Art. 39(1)
beyond owners and the public list. Qualitative conditions (SFPA or RFMO rules, IUU fishing,
scientific evaluations) are Boolean inputs.
-/

namespace EuLaw.Fisheries.ExternalFleet

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Art. 48) -/

/-- Art. 48: publication in the Official Journal (OJ L 347, 28.12.2017). -/
def published : Date := ⟨2017, 12, 28⟩

/-- Art. 48: entry into force on the twentieth day following publication. -/
def inForce : Date := ⟨2018, 1, 17⟩

/-- Art. 48 with Reg 216/2013 conventions: the twentieth day after 28 December 2017. -/
theorem inForce_eq : Institutions.OfficialJournal.entryIntoForce published none = inForce := by
  decide

/-! ## Scope routing (Arts. 1, 4, 8, 14, 16, 19 and 23) -/

/-- Art. 1 and Art. 3(2)(d): where the operations take place. -/
inductive Waters where
  /-- Art. 3(2)(d): waters under the sovereignty or jurisdiction of a third country. -/
  | thirdCountry
  /-- Art. 23: the high seas. -/
  | highSeas
  /-- Union waters (relevant for Chapter III, Art. 19). -/
  | union
  deriving DecidableEq, Repr

/-- Arts. 8, 14 and 16: the agreement framing operations in third-country waters. -/
inductive Agreement where
  /-- Art. 8: a sustainable fisheries partnership agreement (SFPA). -/
  | sfpa
  /-- Art. 14: an agreement on exchange of fishing opportunities or joint management. -/
  | exchange
  /-- Art. 16: no agreement (direct authorisation). -/
  | none
  deriving DecidableEq, Repr

/-- Art. 4 and Title II: the Chapters and Sections under which a flag authorisation is issued. -/
inductive Chapter where
  /-- Chapter II, Section 1 (Arts. 8 to 13). -/
  | sfpa
  /-- Chapter II, Section 2 (Arts. 14 and 15). -/
  | exchange
  /-- Chapter II, Section 3 (Arts. 16 to 18). -/
  | direct
  /-- Chapter III (Arts. 19 to 22). -/
  | rfmo
  /-- Chapter IV (Arts. 23 to 25). -/
  | highSeas
  deriving DecidableEq, Repr

/-- Art. 1(a): planned operations of a Union fishing vessel. -/
structure Operations where
  /-- Where the operations take place. -/
  waters : Waters
  /-- Arts. 8, 14, 16: the agreement with the coastal third country, if any. -/
  agreement : Agreement
  /-- Art. 19: operations under the auspices of an RFMO subject to its authorisation regime. -/
  rfmoRegime : Bool
  /-- Art. 23: length overall in centimetres. -/
  lengthCm : Nat
  deriving Repr

/-- Art. 23: Chapter IV covers vessels exceeding 24 metres overall length. -/
def highSeasLengthCm : Nat := 2400

/-- Chapter II: the Section governing third-country waters. -/
def Agreement.chapter : Agreement → Chapter
  | .sfpa => .sfpa
  | .exchange => .exchange
  | .none => .direct

/-- Arts. 8, 14, 16, 19 and 23: the Chapters applicable to planned operations. Chapter III adds
    to Chapter II in third-country waters (Art. 20(1)(d) and Art. 21(c)). -/
def chapters (o : Operations) : List Chapter :=
  (if o.rfmoRegime then [Chapter.rfmo] else []) ++
    match o.waters with
    | .thirdCountry => [o.agreement.chapter]
    | .highSeas => if !o.rfmoRegime && decide (highSeasLengthCm < o.lengthCm) then [.highSeas] else []
    | .union => []

/-- Arts. 8, 14 and 16: in third-country waters exactly one Section of Chapter II applies. -/
theorem thirdCountry_one_section (o : Operations) (h : o.waters = .thirdCountry) :
    o.agreement.chapter ∈ chapters o := by
  simp [chapters, h]

/-- Art. 23: Chapter IV never applies together with Chapter III. -/
theorem highSeas_excludes_rfmo (o : Operations) (h : Chapter.highSeas ∈ chapters o) :
    o.rfmoRegime = false := by
  cases hr : o.rfmoRegime
  · rfl
  · exfalso
    unfold chapters at h
    rw [hr] at h
    cases hw : o.waters <;> cases ha : o.agreement <;> simp [hw, ha, Agreement.chapter] at h

/-- Art. 23: a high-seas vessel of 24 metres or less outside Chapter III falls under no Chapter
    (counterexample to full coverage of Art. 4). -/
theorem small_highSeas_uncovered (o : Operations) (hw : o.waters = .highSeas)
    (hr : o.rfmoRegime = false) (hl : o.lengthCm ≤ highSeasLengthCm) : chapters o = [] := by
  have : ¬ highSeasLengthCm < o.lengthCm := by omega
  simp [chapters, hw, hr, this]

/-! ## RFMO membership (Arts. 9 and 31) -/

/-- Arts. 9 and 31: operations on RFMO-managed stocks in the waters of a third country are
    allowed only if that country is a contracting party to the RFMO. -/
def rfmoMembershipOk (rfmoStock coastalParty : Bool) : Bool := !rfmoStock || coastalParty

/-! ## Third-country status (Art. 6, Art. 33(1)(e), IUU Regulation Arts. 31 and 33) -/

/-- Art. 6(2)(b) to (d), 6(4) and 33(1)(e): status of a third country on a given date. -/
structure CountryStatus where
  /-- IUU Regulation Arts. 31 to 33: stage in the non-cooperating procedure. -/
  stage : IUU.NCStage
  /-- IUU Regulation Art. 31: date of the Commission identification decision (relevant at the
      `identified` stage). -/
  identifiedOn : Date
  /-- Art. 6(2)(d): the Council rejected the proposal to list the country under Art. 33. -/
  councilRejected : Bool
  /-- Regulation 1026/2012, Art. 4(1)(a): identified as allowing non-sustainable fishing. -/
  nonSustainable : Bool
  deriving Repr

/-- Art. 6(2)(d) and 6(4)(b): number of weeks after the identification decision. -/
def identificationGraceWeeks : Nat := 6

/-- Art. 6(2)(d) and 6(4)(b): an identified country counts on day `d` if the 6-week period
    after its identification decision has expired and the Council has not rejected its listing. -/
def identifiedBlocking (hol : List Date) (c : CountryStatus) (d : Date) : Bool :=
  c.stage == .identified && !c.councilRejected &&
    decide (periodEnd hol c.identifiedOn (.weeks identificationGraceWeeks) < d.toDays)

/-- Art. 6(2)(b) to (d) and 6(4)(a) to (c): the third country is one the Regulation guards
    against on day `d`. -/
def blacklisted (hol : List Date) (c : CountryStatus) (d : Date) : Bool :=
  c.stage == .listed || identifiedBlocking hol c d || c.nonSustainable

/-- Helper for Art. 6(2)(d): once the 6 weeks have run, later days also count. -/
theorem identifiedBlocking_mono (hol : List Date) (c : CountryStatus) {d e : Date}
    (hde : d.toDays ≤ e.toDays) (h : identifiedBlocking hol c d = true) :
    identifiedBlocking hol c e = true := by
  simp only [identifiedBlocking, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, by omega⟩

/-- Art. 6(2)(d): within the 6 weeks after identification the country does not yet count. -/
theorem identified_grace (hol : List Date) (c : CountryStatus) (d : Date)
    (h : d.toDays ≤ c.identifiedOn.toDays + 42) : identifiedBlocking hol c d = false := by
  have := days_le_periodEnd hol c.identifiedOn 42
  have hw : periodEnd hol c.identifiedOn (.weeks identificationGraceWeeks) =
      periodEnd hol c.identifiedOn (.days 42) := rfl
  simp only [identifiedBlocking, hw]
  have : ¬ periodEnd hol c.identifiedOn (.days 42) < d.toDays := by omega
  simp [this]

/-- Art. 6(2)(d): a Council rejection of the listing proposal shields the operations. -/
theorem councilRejection_shields (hol : List Date) (c : CountryStatus) (d : Date)
    (h : c.councilRejected = true) : identifiedBlocking hol c d = false := by
  simp [identifiedBlocking, h]

/-! ## Reflagging (Art. 6) -/

/-- Art. 6(2)(b) to (d): an operation in the waters of a third country, with that country's
    status on the day. Also used for dated observations of the flag State for Art. 6(4). -/
structure Visit where
  /-- Day of the operation or observation. -/
  date : Date
  /-- Status of the coastal or flag third country on that day. -/
  status : CountryStatus
  deriving Repr

/-- Art. 6: the history of a vessel that left the Union fleet register and returned. -/
structure Reflag where
  /-- Art. 6(1)(a): the day it left the Union fishing fleet register. -/
  leftUnion : Date
  /-- Art. 6(1)(b): the day it returned to the Union fishing fleet register. -/
  returned : Date
  /-- Art. 6(2)(a): it engaged in IUU fishing under the third-country flag. -/
  engagedIUU : Bool
  /-- Art. 6(2)(b) to (d): operations in third-country waters under the foreign flag. -/
  visits : List Visit
  /-- Art. 6(4): dated status of the flag State during the foreign-flag period. -/
  flagStatus : List Visit
  /-- Art. 6(5): the operator ceased fishing and immediately started deregistration. -/
  promptExit : Bool
  /-- Art. 6(3)(a) to (d): the four documents were provided. -/
  documentsProvided : Bool
  deriving Repr

/-- Art. 6(1): the look-back period, 5 years, in months. -/
def lookBackMonths : Nat := 60

/-- Art. 6(1): Art. 6 applies when both the departure and the return fall within the 5 years
    preceding the application. -/
def Reflag.applies (application : Date) (r : Reflag) : Bool :=
  decide (r.leftUnion.toDays < r.returned.toDays) &&
    decide (r.returned.toDays ≤ application.toDays) &&
    decide (application.toDays ≤ (r.leftUnion.addMonths lookBackMonths).toDays)

/-- Art. 6(2): the verification of the foreign-flag period succeeds. -/
def Reflag.para2Ok (hol : List Date) (r : Reflag) : Bool :=
  !r.engagedIUU && r.visits.all (fun v => !blacklisted hol v.status v.date)

/-- Art. 6(4): the flag State was never a guarded country during the foreign-flag period. -/
def Reflag.para4Clear (hol : List Date) (r : Reflag) : Bool :=
  r.flagStatus.all (fun v => !blacklisted hol v.status v.date)

/-- Art. 6(2) to (5): the flag Member State may issue the authorisation as far as Art. 6 is
    concerned (true when Art. 6 does not apply). -/
def Reflag.mayAuthorise (hol : List Date) (application : Date) (r : Reflag) : Bool :=
  !r.applies application ||
    (r.documentsProvided && r.para2Ok hol && (r.para4Clear hol || r.promptExit))

/-- Art. 6(1): outside the look-back period Art. 6 imposes nothing. -/
theorem reflag_outside_window (hol : List Date) (a : Date) (r : Reflag)
    (h : r.applies a = false) : r.mayAuthorise hol a = true := by
  simp [Reflag.mayAuthorise, h]

/-- Art. 6(2)(a) and 6(5): IUU fishing under the foreign flag always bars the authorisation;
    the exception of para. 5 does not cover it. -/
theorem reflag_iuu_bars (hol : List Date) (a : Date) (r : Reflag) (ha : r.applies a = true)
    (hi : r.engagedIUU = true) : r.mayAuthorise hol a = false := by
  simp [Reflag.mayAuthorise, Reflag.para2Ok, ha, hi]

/-- Art. 6(5): the prompt exit can only help. -/
theorem promptExit_helps (hol : List Date) (a : Date) (r : Reflag)
    (h : r.mayAuthorise hol a = true) : ({ r with promptExit := true }).mayAuthorise hol a = true := by
  simp only [Reflag.mayAuthorise, Reflag.applies, Reflag.para2Ok, Reflag.para4Clear,
    Bool.or_eq_true, Bool.and_eq_true] at h ⊢
  rcases h with h | ⟨⟨h1, h2⟩, _⟩
  · exact Or.inl h
  · exact Or.inr ⟨⟨h1, h2⟩, Or.inr trivial⟩

/-- Art. 6(3): without the documents no authorisation can be issued when Art. 6 applies. -/
theorem reflag_needs_documents (hol : List Date) (a : Date) (r : Reflag)
    (ha : r.applies a = true) (hd : r.documentsProvided = false) :
    r.mayAuthorise hol a = false := by
  simp [Reflag.mayAuthorise, ha, hd]

/-! ## Eligibility (Art. 5) -/

/-- Art. 5(1): the facts on which eligibility depends. -/
structure Eligibility where
  /-- Art. 5(1)(a): complete and accurate information on the vessel and its support vessels. -/
  completeInfo : Bool
  /-- Art. 5(1)(b): valid fishing licence under Art. 6 of the Control Regulation. -/
  validLicence : Bool
  /-- Art. 5(1)(c): IMO numbering applied where Union law requires it. -/
  imoApplied : Bool
  /-- Art. 5(1)(d): on an RFMO or Union IUU vessel list. -/
  onIUUList : Bool
  /-- Art. 5(1)(e): fishing opportunities available, where applicable (`none` if not). -/
  opportunities : Option Bool
  /-- Art. 5(1)(f): result of Art. 6 (`Reflag.mayAuthorise`, `true` if not a reflagged vessel). -/
  art6Ok : Bool
  deriving Repr

/-- Art. 5(1): all eligibility criteria are met. -/
def Eligibility.eligible (e : Eligibility) : Bool :=
  e.completeInfo && e.validLicence && e.imoApplied && !e.onIUUList &&
    e.opportunities.getD true && e.art6Ok

/-- Art. 5(1)(d): a vessel on an IUU list is never eligible. -/
theorem iuuListed_ineligible (e : Eligibility) (h : e.onIUUList = true) : e.eligible = false := by
  simp [Eligibility.eligible, h]

/-- Art. 5(1)(f): a vessel barred by Art. 6 is never eligible. -/
theorem reflagBarred_ineligible (e : Eligibility) (h : e.art6Ok = false) : e.eligible = false := by
  simp [Eligibility.eligible, h]

/-! ## Commission decision on compliance (Art. 7(6) and (7)) -/

/-- Art. 7(6) and (7): the Commission may send updated vessel details to the RFMO or third
    country once 15 days after its decision have run without action by the flag Member State. -/
def commissionMayAct (hol : List Date) (decision today : Date) (complied : Bool) : Bool :=
  !complied && decide (periodEnd hol decision (.days 15) < today.toDays)

/-! ## SFPAs (Arts. 10 to 12) and exchange agreements (Art. 14) -/

/-- Art. 10: an application for an authorisation under an SFPA. -/
structure SfpaApplication where
  /-- Art. 10(a): Art. 5. -/
  elig : Eligibility
  /-- Art. 10(b): the conditions of the SFPA. -/
  sfpaConditions : Bool
  /-- Art. 10(c): fees and final financial sanctions paid. -/
  feesPaid : Bool
  /-- Art. 10(d): authorisation issued by the third country. -/
  thirdCountryAuth : Bool
  deriving Repr

/-- Art. 11(1) and (4): conditions (a) to (c) of Art. 10, checked before transmission. -/
def SfpaApplication.preconditions (a : SfpaApplication) : Bool :=
  a.elig.eligible && a.sfpaConditions && a.feesPaid

/-- Art. 10: the flag Member State may issue the authorisation. -/
def SfpaApplication.mayIssue (a : SfpaApplication) : Bool :=
  a.preconditions && a.thirdCountryAuth

/-- Art. 10(a): an SFPA authorisation implies Art. 5 eligibility. -/
theorem sfpa_eligible (a : SfpaApplication) (h : a.mayIssue = true) : a.elig.eligible = true := by
  by_cases he : a.elig.eligible = true
  · exact he
  · simp [SfpaApplication.mayIssue, SfpaApplication.preconditions, he] at h

/-- Art. 11(3): days before the SFPA deadline by which the application reaches the Commission. -/
def sfpaLeadDays : Nat := 10

/-- Art. 11(3): the flag Member State sent the application in time. -/
def sentInTime (sent sfpaDeadline : Date) : Bool :=
  decide (sent.toDays + sfpaLeadDays ≤ sfpaDeadline.toDays)

/-- Art. 11(3): the last day for sending the application. -/
def lastSendDay (sfpaDeadline : Date) : Date := Date.ofDays (sfpaDeadline.toDays - sfpaLeadDays)

/-- Art. 11(4): the Commission's response after the preliminary examination. -/
inductive SfpaStep where
  /-- Art. 11(4)(a): sent to the third country before the SFPA deadline. -/
  | forwardBeforeDeadline
  /-- Art. 11(4)(a) (assumption): sent without delay, without the guarantee of the deadline. -/
  | forwardWithoutGuarantee
  /-- Art. 11(4)(b): refused. -/
  | refuse
  deriving DecidableEq, Repr

/-- Art. 11(4): the Commission's step for an application sent on `sent`. -/
def sfpaStep (a : SfpaApplication) (sent sfpaDeadline : Date) : SfpaStep :=
  if !a.preconditions then .refuse
  else if sentInTime sent sfpaDeadline then .forwardBeforeDeadline
  else .forwardWithoutGuarantee

/-- Art. 11(4)(b): an application failing Art. 10(a) to (c) is refused. -/
theorem sfpaStep_refuse (a : SfpaApplication) (s d : Date) (h : a.preconditions = false) :
    sfpaStep a s d = .refuse := by
  simp [sfpaStep, h]

/-- Art. 11(4)(a): a compliant application sent in time is forwarded before the deadline. -/
theorem sfpaStep_forward (a : SfpaApplication) (s d : Date) (h : a.preconditions = true)
    (ht : sentInTime s d = true) : sfpaStep a s d = .forwardBeforeDeadline := by
  simp [sfpaStep, h, ht]

/-- Art. 11(3): sending earlier never makes a timely application late. -/
theorem sentInTime_mono {s s' d : Date} (hs : s'.toDays ≤ s.toDays) (h : sentInTime s d = true) :
    sentInTime s' d = true := by
  simp only [sentInTime, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 12(2) and (4): the 10-calendar-day reaction periods. -/
def reallocationDays : Nat := 10

/-- Art. 12(2) and (4): last day for a Member State to react to information or a call received
    on `received`. -/
def reallocationDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days reallocationDays)

/-- Art. 12(6): the call may be extended to all Member States if the interest expressed does
    not cover the total unused amount. -/
def mayExtendCall (interest available : Nat) : Bool := decide (interest < available)

/-- Art. 14(2): under an exchange or joint management agreement the vessel holds a valid
    authorisation for Art. 10(d) once the Commission has forwarded its details (after checking
    Art. 10(a) to (c)) and the third country has approved them. -/
def exchangeAuthorised (a : SfpaApplication) (forwarded approved : Bool) : Bool :=
  a.preconditions && forwarded && approved

/-! ## Direct authorisations (Arts. 16 to 18) -/

/-- Art. 17(3): origin of the scientific evaluation. -/
inductive EvaluationSource where
  /-- An RFMO or a regional fisheries body with scientific competence. -/
  | regionalBody
  /-- Provided by the third country itself. -/
  | thirdCountry
  /-- Provided in cooperation with the third country. -/
  | withThirdCountry
  /-- Any other source. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 17(3): the evaluation has an admissible source and, if it emanates from the third
    country, was reviewed by a scientific institute or body of a Member State or the Union. -/
def evaluationAdmissible (s : EvaluationSource) (reviewed : Bool) : Bool :=
  match s with
  | .regionalBody | .withThirdCountry => true
  | .thirdCountry => reviewed
  | .other => false

/-- Art. 17(1): an application for a flag authorisation for a direct authorisation. -/
structure DirectApplication where
  /-- Art. 17(1)(a): Art. 5. -/
  elig : Eligibility
  /-- Art. 17(1)(b): an SFPA or exchange or joint management agreement with that country is in
      force or provisionally applied. -/
  agreementInForce : Bool
  /-- Art. 17(1)(c), first indent: copy of or reference to the legislation. -/
  legislation : Bool
  /-- Art. 17(1)(c), second indent and 17(3): the scientific evaluation and its source. -/
  evaluation : Option EvaluationSource
  /-- Art. 17(3): the third-country evaluation was reviewed. -/
  evaluationReviewed : Bool
  /-- Art. 17(1)(c), third indent: official public bank account for the fees. -/
  bankAccount : Bool
  /-- Art. 17(1)(d): RFMO-managed species. -/
  rfmoSpecies : Bool
  /-- Art. 17(1)(d): the third country is a party to that RFMO. -/
  coastalRfmoParty : Bool
  /-- Art. 17(1)(e), first indent: the third-country authorisation has been issued. -/
  thirdCountryAuth : Bool
  /-- Art. 17(1)(e), second indent: written confirmation of the terms by the third country. -/
  writtenConfirmation : Bool
  deriving Repr

/-- Art. 17(1): conditions (a) to (e). -/
def DirectApplication.conditions (a : DirectApplication) : Bool :=
  a.elig.eligible && !a.agreementInForce && a.legislation &&
    (match a.evaluation with
     | some s => evaluationAdmissible s a.evaluationReviewed
     | none => false) &&
    a.bankAccount && rfmoMembershipOk a.rfmoSpecies a.coastalRfmoParty &&
    (a.thirdCountryAuth || a.writtenConfirmation)

/-- Art. 17(1)(a): a direct authorisation implies Art. 5 eligibility. -/
theorem direct_eligible (a : DirectApplication) (h : a.conditions = true) :
    a.elig.eligible = true := by
  by_cases he : a.elig.eligible = true
  · exact he
  · simp [DirectApplication.conditions, he] at h

/-- Art. 17(1)(b): Section 3 is excluded where an agreement is in force. -/
theorem direct_excluded_by_agreement (a : DirectApplication) (h : a.agreementInForce = true) :
    a.conditions = false := by
  simp [DirectApplication.conditions, h]

/-- Art. 17(2): fishing may start on `start` only if the third-country authorisation was issued
    by then. -/
def mayCommence (thirdCountryIssued : Option Date) (start : Date) : Bool :=
  match thirdCountryIssued with
  | some d => decide (d.toDays ≤ start.toDays)
  | none => false

/-- Art. 17(2): the flag authorisation is suspended if the third-country authorisation has not
    been issued by the planned start. -/
def flagSuspended (thirdCountryIssued : Option Date) (start : Date) : Bool :=
  !mayCommence thirdCountryIssued start

/-- Art. 18 and 25: the Commission review of a notified application. -/
structure Review where
  /-- Arts. 18(1) and 25(1): receipt of the information by the Commission. -/
  received : Date
  /-- Arts. 18(2) and 25(2): date of a request for further information, if any. -/
  request : Option Date
  /-- Arts. 18(3) and 25(3): receipt of all the requested information. -/
  complete : Option Date
  /-- Arts. 18(3) and 25(3): date of an objection, if any. -/
  objection : Option Date
  /-- Arts. 18(3) and 25(3): date of a notice of intention not to object, if any. -/
  noObjection : Option Date
  deriving Repr

/-- Helper for Arts. 18(4) and 25(4): without a timely objection, the first day of issue given
    the last objection day `od` and an optional earlier notice of no objection. -/
def silence (od : Nat) : Option Date → Nat
  | some n => if n.toDays ≤ od then n.toDays else od + 1
  | none => od + 1

/-- Helper for Arts. 18(4) and 25(4): after a timely request, the first day of issue given the
    last objection day `od`, an objection and a notice of no objection; a late objection is
    disregarded. -/
def afterRequest (od : Nat) (objection notice : Option Date) : Option Nat :=
  match objection with
  | some o => if o.toDays ≤ od then none else some (silence od notice)
  | none => some (silence od notice)

/-- Arts. 18(4) and 25(4): first day on which the flag Member State may issue the authorisation
    (`none` if it may not, or not yet: objection, or information still awaited). `reqEnd` is
    the last day for a request; `objEnd c` the last day for an objection after receipt `c`. -/
def mayIssueFrom (reqEnd : Nat) (objEnd : Date → Nat) (r : Review) : Option Nat :=
  match r.request with
  | none => some (reqEnd + 1)
  | some q =>
    if q.toDays ≤ reqEnd then
      match r.complete with
      | none => none
      | some c => afterRequest (objEnd c) r.objection r.noObjection
    else some (reqEnd + 1)

/-- Art. 18(2): the request period, 10 working days. -/
def directRequestWorkingDays : Nat := 10

/-- Art. 18(3): the objection period, 30 calendar days. -/
def directObjectionDays : Nat := 30

/-- Art. 18(2): last day for a Commission request. -/
def directRequestEnd (hol : List Date) (received : Date) : Nat :=
  Competition.MergerProcedure.addWorkingDays hol received.toDays directRequestWorkingDays

/-- Art. 18(4): first day of issue of a direct-authorisation flag authorisation. -/
def directIssueFrom (hol : List Date) (r : Review) : Option Nat :=
  mayIssueFrom (directRequestEnd hol r.received)
    (fun c => periodEnd hol c (.days directObjectionDays)) r

/-- Art. 18(4): without a request the Member State may issue after at least 10 days. -/
theorem direct_no_request_bound (hol : List Date) (r : Review) (h : r.request = none) :
    ∃ n, directIssueFrom hol r = some n ∧ r.received.toDays + 10 < n := by
  refine ⟨directRequestEnd hol r.received + 1, by simp [directIssueFrom, mayIssueFrom, h], ?_⟩
  have := Competition.MergerProcedure.add_le_addWorkingDays hol r.received.toDays 10
  simp only [directRequestEnd, directRequestWorkingDays]
  omega

/-- Art. 18(3) and (4): a timely objection after a timely request bars the authorisation. -/
theorem direct_objection_bars (hol : List Date) (r : Review) (q c o : Date)
    (hq : r.request = some q) (hqt : q.toDays ≤ directRequestEnd hol r.received)
    (hc : r.complete = some c) (ho : r.objection = some o)
    (hot : o.toDays ≤ periodEnd hol c (.days directObjectionDays)) :
    directIssueFrom hol r = none := by
  simp [directIssueFrom, mayIssueFrom, hq, hqt, hc, ho, afterRequest, hot]

/-- Art. 18(5): a renewal on the same terms within 2 years (24 months) of the initial grant
    follows the simplified procedure. -/
def simplifiedRenewal (sameTerms : Bool) (initial renewal : Date) : Bool :=
  sameTerms && decide (renewal.toDays ≤ (initial.addMonths 24).toDays)

/-! ## RFMOs (Arts. 19 to 22) -/

/-- Art. 20(1): facts for operations under the auspices of an RFMO. -/
structure RfmoOperation where
  /-- Art. 20(1)(a): the Union is a contracting party. -/
  unionParty : Bool
  /-- Art. 20(2): the vessel fishes exclusively in Union waters with an Art. 7 Control
      Regulation authorisation. -/
  unionWatersOnly : Bool
  /-- Art. 20(1)(b): flag authorisation issued. -/
  flagAuth : Bool
  /-- Art. 20(1)(c): on the RFMO register or list. -/
  onRegister : Bool
  /-- Art. 20(1)(d): in third-country waters. -/
  thirdCountryWaters : Bool
  /-- Art. 20(1)(d): third-country authorisation under Chapter II. -/
  thirdCountryAuth : Bool
  deriving Repr

/-- Art. 20: the vessel may fish under the auspices of the RFMO. -/
def RfmoOperation.mayFish (o : RfmoOperation) : Bool :=
  (o.unionParty || o.unionWatersOnly) && o.flagAuth && o.onRegister &&
    (!o.thirdCountryWaters || o.thirdCountryAuth)

/-- Art. 21: conditions for the flag authorisation. `thirdCountryOk` is Art. 10 or 17. -/
def rfmoFlagConditions (e : Eligibility) (rfmoRules thirdCountryWaters thirdCountryOk : Bool) :
    Bool :=
  e.eligible && rfmoRules && (!thirdCountryWaters || thirdCountryOk)

/-- Art. 21(a): an RFMO authorisation implies Art. 5 eligibility. -/
theorem rfmo_eligible (e : Eligibility) (a b c : Bool) (h : rfmoFlagConditions e a b c = true) :
    e.eligible = true := by
  by_cases he : e.eligible = true
  · exact he
  · simp [rfmoFlagConditions, he] at h

/-- Art. 22(3): last day for a Commission request (10 days). -/
def rfmoRequestEnd (hol : List Date) (received : Date) : Nat := periodEnd hol received (.days 10)

/-- Art. 22(4): last day for sending the details to the RFMO (15 days). -/
def rfmoForwardEnd (hol : List Date) (received : Date) : Nat := periodEnd hol received (.days 15)

/-- Art. 22(3) and (4): the request deadline never falls after the transmission deadline. -/
theorem rfmo_deadlines_ordered (hol : List Date) (d : Date) :
    rfmoRequestEnd hol d ≤ rfmoForwardEnd hol d := by
  unfold rfmoRequestEnd rfmoForwardEnd periodEnd
  have hd : Period.lastDay d (.days 10) ≤ Period.lastDay d (.days 15) := by
    simp only [Period.lastDay]; omega
  have := nextWorkingDay_mono hol hd
  simp only [Period.twoDaysOrMore]
  simp
  omega

/-! ## High seas (Arts. 23 to 25) -/

/-- Art. 24(b): the scientific basis of high-seas operations. -/
inductive HighSeasBasis where
  /-- First indent: a scientific evaluation provided or validated by a flag Member State
      institute. -/
  | evaluation (validated : Bool)
  /-- Second indent: a research programme whose protocol a flag Member State institute
      validated. -/
  | research (protocolValidated : Bool)
  deriving DecidableEq, Repr

/-- Art. 24: conditions for a high-seas flag authorisation. -/
def highSeasConditions (e : Eligibility) : Option HighSeasBasis → Bool
  | some (.evaluation v) => e.eligible && v
  | some (.research v) => e.eligible && v
  | none => false

/-- Art. 24(a): a high-seas authorisation implies Art. 5 eligibility. -/
theorem highSeas_eligible (e : Eligibility) (b : Option HighSeasBasis)
    (h : highSeasConditions e b = true) : e.eligible = true := by
  cases b with
  | none => simp [highSeasConditions] at h
  | some b => cases b <;> simp_all [highSeasConditions]

/-- Art. 25(4): first day of issue of a high-seas flag authorisation (10 and 5 calendar days). -/
def highSeasIssueFrom (hol : List Date) (r : Review) : Option Nat :=
  mayIssueFrom (periodEnd hol r.received (.days 10)) (fun c => periodEnd hol c (.days 5)) r

/-- Arts. 18(2) and 25(2): the 10-working-day request window for direct authorisations ends no
    earlier than the 10-calendar-day window for high-seas authorisations. -/
theorem direct_window_ge_highSeas (hol : List Date) (d : Date) :
    periodEnd hol d (.days 10) ≤ directRequestEnd hol d := by
  have hwk := Competition.MergerProcedure.addWorkingDays_isWorking hol d.toDays 9
  have hle := Competition.MergerProcedure.add_le_addWorkingDays hol d.toDays 10
  have h2 := Competition.MergerProcedure.addWorkingDays_mono_days hol d.toDays
    (show 2 ≤ 10 by omega)
  have hn : nextWorkingDay hol (d.toDays + 10) ≤
      Competition.MergerProcedure.addWorkingDays hol d.toDays 10 := by
    apply Nat.le_of_not_lt
    intro hlt
    have := nextWorkingDay_min hol hle hlt
    rw [hwk] at this
    exact Bool.noConfusion this
  have hs : secondWorkingDay hol d = Competition.MergerProcedure.addWorkingDays hol d.toDays 2 :=
    rfl
  have ht : Period.twoDaysOrMore (.days 10) = true := by decide
  show (if Period.twoDaysOrMore (.days 10) then
      max (nextWorkingDay hol (d.toDays + 10)) (secondWorkingDay hol d)
    else nextWorkingDay hol (d.toDays + 10)) ≤ _
  split
  · exact Nat.max_le.mpr ⟨hn, hs ▸ h2⟩
  · exact absurd ht ‹_›

/-! ## Chartering (Arts. 26 and 27) -/

/-- Art. 26: a chartering arrangement of a Union fishing vessel. -/
structure Charter where
  /-- Art. 26(1): the waters are covered by an SFPA in force or provisionally applied. -/
  sfpaWaters : Bool
  /-- Art. 26(2): number of chartering arrangements in force at the same time, this included. -/
  simultaneous : Nat
  /-- Art. 26(2): sub-chartering. -/
  subCharter : Bool
  /-- Art. 26(3): waters under the auspices of an RFMO. -/
  rfmoWaters : Bool
  /-- Art. 26(3): the chartering State is a contracting party to that RFMO. -/
  chartererParty : Bool
  /-- Art. 26(6): the flag Member State was informed before the start. -/
  informedBeforeStart : Bool
  /-- Art. 27(a): official confirmation by the chartering State that the arrangement is in line
      with its national law. -/
  officialConfirmation : Bool
  /-- Art. 27(b): period, fishing opportunities and area specified in the authorisation. -/
  detailsInAuthorisation : Bool
  deriving Repr

/-- Art. 26(1) to (3) and (6): the arrangement is permitted. -/
def Charter.permitted (c : Charter) : Bool :=
  !c.sfpaWaters && decide (c.simultaneous ≤ 1) && !c.subCharter &&
    (!c.rfmoWaters || c.chartererParty) && c.informedBeforeStart

/-- Art. 27: verification by the flag Member State when issuing an Art. 17, 21 or 24
    authorisation for chartered operations. -/
def Charter.authorisable (c : Charter) : Bool :=
  c.permitted && c.officialConfirmation && c.detailsInAuthorisation

/-- Art. 26(1): no chartering in SFPA waters. -/
theorem charter_not_in_sfpa (c : Charter) (h : c.sfpaWaters = true) : c.permitted = false := by
  simp [Charter.permitted, h]

/-- Art. 26(4): whose fishing opportunities the catches count against. -/
inductive CountedAgainst where
  /-- The flag Member State. -/
  | flagMemberState
  /-- Art. 26(4): the chartering State. -/
  | charteringState
  deriving DecidableEq, Repr

/-- Art. 26(4): during the charter, catches count against the chartering State. -/
def countedAgainst (underCharter : Bool) : CountedAgainst :=
  if underCharter then .charteringState else .flagMemberState

/-! ## Third-country vessels in Union waters (Arts. 32 to 36) -/

/-- Art. 33(1): an application for a third-country vessel. -/
structure ThirdCountryApplication where
  /-- Art. 32(1): Art. 5 eligibility. -/
  elig : Eligibility
  /-- Art. 33(2): operations under an exchange or joint management agreement. -/
  exchangeAgreement : Bool
  /-- Art. 33(1)(a): surplus of allowable catch (Art. 62(2) and (3) UNCLOS). -/
  surplus : Bool
  /-- Art. 33(1)(b): agreement conditions, eligibility and list of vessels. -/
  agreementOk : Bool
  /-- Art. 33(1)(c): information complete and IMO numbers where required. -/
  infoOk : Bool
  /-- Art. 33(1)(e): status of the flag State. -/
  flagState : CountryStatus
  deriving Repr

/-- Art. 33(1)(e): the flag State is listed as non-cooperating under the IUU Regulation or
    identified under Regulation 1026/2012. -/
def flagStateBarred (c : CountryStatus) : Bool := c.stage == .listed || c.nonSustainable

/-- Arts. 32(1) and 33: the Commission may issue the authorisation. -/
def ThirdCountryApplication.mayIssue (a : ThirdCountryApplication) : Bool :=
  a.elig.eligible && (a.exchangeAgreement || a.surplus) && a.agreementOk && a.infoOk &&
    !flagStateBarred a.flagState

/-- Art. 33(2): under exchange or joint management agreements the surplus test does not apply. -/
theorem exchange_no_surplus (a : ThirdCountryApplication) (h : a.exchangeAgreement = true) :
    a.mayIssue = ({ a with surplus := false }).mayIssue := by
  simp [ThirdCountryApplication.mayIssue, h]

/-- Art. 33(1)(e): a vessel of a listed flag State is never authorised. -/
theorem listed_flag_barred (a : ThirdCountryApplication) (h : a.flagState.stage = .listed) :
    a.mayIssue = false := by
  simp [ThirdCountryApplication.mayIssue, flagStateBarred, h]

/-- Art. 36(2) and (3): state of an authorisation after exhaustion of fishing opportunities. -/
inductive AuthState where
  /-- Not affected. -/
  | active
  /-- Art. 36(2): suspended for the operations concerned. -/
  | suspended
  /-- Art. 36(3): withdrawn, the suspension concerning all its operations. -/
  | withdrawn
  deriving DecidableEq, Repr

/-- Art. 36(2) and (3): state on `d` given the exhaustion notification, if any. -/
def closureState (notified : Option Date) (allOperations : Bool) (d : Date) : AuthState :=
  match notified with
  | some n => if n.toDays ≤ d.toDays then (if allOperations then .withdrawn else .suspended)
              else .active
  | none => .active

/-! ## Electronic fishing authorisation database (Arts. 39 and 40) -/

/-- Art. 39(1)(a): an owner or beneficial owner. -/
structure Owner where
  /-- Name. -/
  name : String
  /-- City. -/
  city : String
  /-- Country of residence. -/
  country : String
  deriving DecidableEq, Repr

/-- Art. 39(2): the public list entry. -/
structure PublicEntry where
  /-- Art. 39(2)(a): name of the vessel. -/
  vesselName : String
  /-- Art. 39(2)(a): flag. -/
  flag : String
  /-- Art. 39(2)(a): CFR number. -/
  cfr : String
  /-- Art. 39(2)(a): IMO number where required. -/
  imo : Option String
  /-- Art. 39(2)(b): type of authorisation. -/
  authType : Chapter
  /-- Art. 39(2)(b): target species or species groups. -/
  species : List String
  /-- Art. 39(2)(c): start date. -/
  start : Date
  /-- Art. 39(2)(c): end date. -/
  stop : Date
  /-- Art. 39(2)(c): fishing area. -/
  area : String
  deriving DecidableEq, Repr

/-- Art. 39(1)(a): a database record (secure part). -/
structure Record where
  /-- Art. 39(2): the publicly listed data. -/
  entry : PublicEntry
  /-- Art. 39(1)(a): the owner. -/
  owner : Owner
  /-- Art. 39(1)(a): the main beneficial owners. -/
  beneficialOwners : List Owner
  deriving Repr

/-- Art. 39(1)(a): at most five main beneficial owners are recorded. -/
def maxBeneficialOwners : Nat := 5

/-- Art. 39(1)(a) and (2)(c): a well-formed record. -/
def Record.wellFormed (r : Record) : Bool :=
  decide (r.beneficialOwners.length ≤ maxBeneficialOwners) &&
    decide (r.entry.start.toDays ≤ r.entry.stop.toDays)

/-- Art. 39(2): what the public part shows. -/
def Record.publicView (r : Record) : PublicEntry := r.entry

/-- Art. 39(1) and (2): owner data stay in the secure part; the public view does not depend on
    them. -/
theorem publicView_hides_owners (r : Record) (o : Owner) (bs : List Owner) :
    ({ r with owner := o, beneficialOwners := bs }).publicView = r.publicView := rfl

/-- Art. 39(1)(c): purposes of use. -/
inductive Purpose where
  /-- Sustainable management of fishing fleets. -/
  | fleetManagement
  /-- Control. -/
  | control
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 39(1)(c): the database is used only for fleet management and control. -/
def purposeAllowed : Purpose → Bool
  | .fleetManagement | .control => true
  | .other => false

/-- Art. 39(3): who submits through the database, under which article. -/
def submitsViaDatabase (byMemberState : Bool) (article : Nat) : Bool :=
  if byMemberState then [11, 18, 22, 26].contains article else article == 34

/-- Art. 40(2): technical requirements become applicable not earlier than 6 and not later than
    18 months after adoption. -/
def applicabilityOk (adopted applicable : Date) : Bool :=
  decide ((adopted.addMonths 6).toDays ≤ applicable.toDays) &&
    decide (applicable.toDays ≤ (adopted.addMonths 18).toDays)

/-- Art. 40(2): non-vacuity: requirements adopted on 1 July 2018 may apply from 1 January 2019
    but not from 1 June 2018 or 1 February 2020. -/
theorem applicability_window_example :
    applicabilityOk ⟨2018, 7, 1⟩ ⟨2019, 1, 1⟩ = true ∧
      applicabilityOk ⟨2018, 7, 1⟩ ⟨2018, 12, 31⟩ = false ∧
      applicabilityOk ⟨2018, 7, 1⟩ ⟨2020, 2, 1⟩ = false := by
  decide

end EuLaw.Fisheries.ExternalFleet
