import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Administrative cooperation in the field of excise duties: Regulation (EU) No 389/2012

Source: Council Regulation (EU) No 389/2012 of 2 May 2012 on administrative cooperation in the
field of excise duties and repealing Regulation (EC) No 2073/2004, OJ L 121, 8.5.2012, p. 1,
<http://publications.europa.eu/resource/celex/32012R0389>, and the consolidated version
02012R0389-20230213, both retrieved from CELLAR on 10 December 2026.

## Status on 10 December 2026

* In force (CELLAR `resource_legal_in-force` = true). CELLAR lists exactly four amending acts,
  all reflected in the consolidation of 13 February 2023, which is the latest one:
  * Reg 517/2013 (Croatian accession, from 1 July 2013): Croatia to designate its competent
    authority by 1 July 2013 (Art. 3(1)).
  * Reg 2020/261 (applies from 13 February 2023): certified consignors and consignees of
    Directive 2020/262 enter the registers (Art. 19(1)(a)(iv)-(v)), new points (f), (g), (k)
    of Art. 19(2).
  * Reg 2021/774 (applies from 13 February 2023): points (l) and (m) of Art. 19(2) on
    occasional certified consignors and consignees (Art. 35(8) of Directive 2020/262).
  * Reg 2023/246 (applies from 13 February 2023; proposal COM(2022) 539): Art. 15(1)(d), the
    first subparagraph of Art. 19(4) and Art. 20(1) extended from duty-suspension movements to
    movements of goods released for consumption (Chapter V, Section 2, of Directive 2020/262);
    Art. 19(2)(c) now refers to code list 10 of Annex II to Delegated Regulation 2022/1636.
* No amending proposal was pending on 10 December 2026. Adjacent acts not modelled: Implementing
  Regulation 612/2013 (register, SEED and statistics), amended by Commission Implementing
  Regulation 2026/51; the tobacco excise proposal COM(2025) 581 amends Directive 2020/262 only.
* Directive 2008/118/EC, cited in Arts. 2, 15, 19 and 33, was repealed by Directive 2020/262
  with effect from 13 February 2023 (Art. 55 of 2020/262); references are read according to its
  correlation table. Directive 95/46 and Reg 45/2001 (Arts. 28-29) are now the GDPR and
  Reg 2018/1725.

## Modelling choices

* Periods in months (Arts. 11, 13(3), 14(4)) follow Reg 1182/71, which applies to Council
  acts: `Reg1182_71.periodEnd` gives the day number at whose end the period expires.
* Art. 6(3): when a request reaching a liaison department or competent official must be
  forwarded, the period runs from the forwarding, but no later than one week after receipt. We
  read this as: the triggering event is the earlier of the forwarding day and the last day of a
  one-week period from receipt (`receipt + 7`).
* Open-textured conditions (disproportionate burden, impracticality, risk analysis) are Boolean
  inputs.
-/

namespace EuLaw.Tax.ExciseCooperation

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Key dates (Arts. 3, 21, 39 and the amending acts) -/

/-- Publication in OJ L 121 of 8 May 2012. -/
def publication : Date := ⟨2012, 5, 8⟩

/-- Art. 39, first paragraph: entry into force on the twentieth day after publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce publication none

/-- Art. 39, second paragraph: application from 1 July 2012. -/
def applicationDate : Date := ⟨2012, 7, 1⟩

/-- Art. 3(1), second subparagraph (Reg 517/2013): Croatia's designation deadline. -/
def croatiaDesignationDeadline : Date := ⟨2013, 7, 1⟩

/-- Application date of Regs 2020/261, 2021/774 and 2023/246 (and of Directive 2020/262). -/
def reform2023 : Date := ⟨2023, 2, 13⟩

/-- Whether a date is on or after the 2023 reform. -/
def afterReform (d : Date) : Bool := decide (reform2023 ≤ d)

/-! ## Authorities (Arts. 2 to 6) -/

/-- The authorities that exchange information: the central excise liaison office (CELO,
    Art. 4(1)), liaison departments (Art. 4(2)), competent officials (Art. 5). -/
inductive Office where
  | celo
  | liaisonDepartment
  | competentOfficial
  deriving DecidableEq, Repr

/-- Art. 6(2): liaison departments and competent officials keep the CELO informed of the
    requests and replies they send or receive. -/
def mustInformCelo : Office → Bool
  | .celo => false
  | _ => true

/-- Art. 6(1): the exchanges for which the CELO has principal responsibility. -/
inductive CeloTask where
  | requests          -- (a) Art. 8
  | notifications     -- (b) Art. 14
  | mandatoryExchange -- (c) Art. 15
  | spontaneous       -- (d) Art. 16
  | feedback          -- (e) Arts. 8(5), 16(2)
  | registers         -- (f) Art. 19
  | statistics        -- (g) Art. 34
  deriving DecidableEq, Repr

def celoTasks : List CeloTask :=
  [.requests, .notifications, .mandatoryExchange, .spontaneous, .feedback, .registers, .statistics]

/-- Art. 6(1) lists seven responsibilities, each once. -/
theorem celoTasks_complete (t : CeloTask) : t ∈ celoTasks := by cases t <;> decide

/-! ## Requests and time limits (Arts. 6(3), 8 and 11) -/

/-- Art. 6(3): the event from which the Art. 11 periods run. `none` means the request was
    received by the office competent to deal with it. -/
def periodEvent (receipt : Date) : Option Date → Date
  | none => receipt
  | some fwd => if fwd.toDays ≤ receipt.toDays + 7 then fwd else receipt.addDays 7

/-- A request for information or for an administrative enquiry (Art. 8). -/
structure Request where
  /-- Date of receipt by the requested authority. -/
  receipt : Date
  /-- Art. 6(3): date of forwarding to the CELO and competent liaison department, if any. -/
  forwarded : Option Date := none
  /-- Art. 11(1), second subparagraph: the requested authority already holds the information. -/
  alreadyHeld : Bool := false
  /-- Art. 11(2): a different time limit agreed for special categories of cases. -/
  agreedPeriod : Option Period := none
  deriving Repr

/-- Art. 11(1) and (2): the period to reply. -/
def replyPeriod (r : Request) : Period :=
  match r.agreedPeriod with
  | some p => p
  | none => if r.alreadyHeld then .months 1 else .months 3

/-- Day number at whose end the reply is due (Art. 11 with Reg 1182/71). -/
def replyDeadline (hol : List Date) (r : Request) : Nat :=
  periodEnd hol (periodEvent r.receipt r.forwarded) (replyPeriod r)

/-- Art. 11(3): where it cannot meet the time limit, the requested authority informs the
    requesting authority within one month, with reasons and an expected reply date. -/
def delayNoticeDeadline (hol : List Date) (r : Request) : Nat :=
  periodEnd hol (periodEvent r.receipt r.forwarded) (.months 1)

/-- Art. 8(3): a reasoned request for a specific enquiry may be declined only by informing the
    requesting authority immediately of the reasons. -/
inductive EnquiryOutcome where
  | enquiryConducted
  | declinedWithReasons
  deriving DecidableEq, Repr

def enquiryOutcome (enquiryNecessary : Bool) : EnquiryOutcome :=
  if enquiryNecessary then .enquiryConducted else .declinedWithReasons

/-- Adding more months never goes back in time (in the order of `Date.key`). -/
theorem addMonths_key_le {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    (d.addMonths m).key ≤ (d.addMonths n).key := by
  obtain ⟨_, _, _, _, h5⟩ := hd
  have h31 := daysInMonth_le d.year d.month
  have h1 := Nat.min_le_left d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  by_cases hmn : m = n
  · subst hmn; exact Nat.le_refl _
  · omega

/-- A longer period in months never ends earlier (Reg 1182/71 rules included). -/
theorem periodEnd_months_le (hol : List Date) {e : Date} (he : e.Valid) {m n : Nat}
    (h : m ≤ n) (hm : 1 ≤ m) : periodEnd hol e (.months m) ≤ periodEnd hol e (.months n) := by
  have hk : (e.addMonths m).toDays ≤ (e.addMonths n).toDays :=
    Date.toDays_le_of_key_le (Date.addMonths_valid he m) (Date.addMonths_valid he n)
      (addMonths_key_le he h)
  have h1 := nextWorkingDay_mono hol hk
  have hn : 1 ≤ n := Nat.le_trans hm h
  unfold periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay, ge_iff_le, decide_eq_true hm,
    decide_eq_true hn, ite_true]
  omega

/-- Art. 11(1): information already held is due no later than information still to be
    gathered (one month against three). -/
theorem held_deadline_le (hol : List Date) (r : Request) (hv : (periodEvent r.receipt r.forwarded).Valid)
    (ha : r.agreedPeriod = none) :
    replyDeadline hol { r with alreadyHeld := true } ≤ replyDeadline hol { r with alreadyHeld := false } := by
  simp only [replyDeadline, replyPeriod, ha, ite_true]
  exact periodEnd_months_le hol hv (by decide) (by decide)

/-- Art. 11(3): the notice of delay is never due after the ordinary three-month reply. -/
theorem delayNotice_le_reply (hol : List Date) (r : Request)
    (hv : (periodEvent r.receipt r.forwarded).Valid) (ha : r.agreedPeriod = none)
    (hh : r.alreadyHeld = false) : delayNoticeDeadline hol r ≤ replyDeadline hol r := by
  simp only [delayNoticeDeadline, replyDeadline, replyPeriod, ha, hh]
  exact periodEnd_months_le hol hv (by decide) (by decide)

/-- Art. 6(3): forwarding inside the requested State delays the start by at most one week. -/
theorem periodEvent_le (receipt : Date) (f : Option Date) :
    (periodEvent receipt f).toDays ≤ receipt.toDays + 7 := by
  cases f with
  | none => simp [periodEvent]
  | some fwd =>
    simp only [periodEvent]
    split
    · assumption
    · simp

/-- Art. 6(3) with Reg 1182/71: the latest possible reply deadline is the one counted from the
    end of the week after receipt. -/
theorem replyDeadline_le_week (hol : List Date) (r : Request)
    (hv : (periodEvent r.receipt r.forwarded).Valid) :
    replyDeadline hol r ≤ periodEnd hol (r.receipt.addDays 7) (replyPeriod r) := by
  have h : periodEvent r.receipt r.forwarded ≤ r.receipt.addDays 7 := by
    show (periodEvent r.receipt r.forwarded).toDays ≤ (r.receipt.addDays 7).toDays
    rw [Date.toDays_addDays]; exact periodEvent_le _ _
  exact periodEnd_mono hv (Date.addDays_valid _ _) h hol _

/-! ## Form of exchanges (Arts. 9, 10, 15(3)-(4) and 23) -/

/-- The vehicle of an exchange. -/
inductive Form where
  /-- Mutual administrative assistance document in the computerised system (EMCS). -/
  | maad
  /-- Paper fall-back document when the computerised system is unavailable. -/
  | fallbackMaad
  /-- Other means, with an explanation of why the MAAD was impractical. -/
  | otherMeansWithExplanation
  deriving DecidableEq, Repr

/-- Arts. 9(1), 9(4), 15(3)-(4): fall-back if the system is down, otherwise the MAAD unless
    impractical. -/
def form (systemAvailable maadImpractical : Bool) : Form :=
  if !systemAvailable then .fallbackMaad
  else if maadImpractical then .otherMeansWithExplanation else .maad

/-- Art. 10(2): originals only where necessary and not contrary to the requested State's law. -/
def mustProvideOriginals (necessary allowedNationally : Bool) : Bool :=
  necessary && allowedNationally

/-- Art. 23: a translation is required only if the requested authority justifies the need. -/
def translationRequired (justified : Bool) : Bool := justified

/-! ## Presence of foreign officials (Art. 12) and simultaneous controls (Art. 13) -/

/-- Conditions for officials of the requesting authority in the requested State. -/
structure Presence where
  /-- Agreement between requesting and requested authorities (Art. 12(1), (2)). -/
  agreement : Bool
  /-- Written authority stating identity and capacity (Art. 12(3)). -/
  writtenAuthority : Bool
  /-- The question or enquiry is under the supervision of the requested officials. -/
  supervised : Bool
  deriving Repr

def mayBePresent (p : Presence) : Bool := p.agreement && p.writtenAuthority

/-- Art. 12(2), second subparagraph: questions only with agreement and under supervision. -/
def mayAskQuestions (p : Presence) : Bool := mayBePresent p && p.supervised

/-- Art. 12(2): never the inspection powers of the requested officials. -/
def mayExerciseInspectionPowers (_ : Presence) : Bool := false

theorem no_presence_without_agreement (p : Presence) (h : p.agreement = false) :
    mayBePresent p = false ∧ mayAskQuestions p = false := by
  simp [mayAskQuestions, mayBePresent, h]

/-- Art. 13(2), second subparagraph: content of a proposal for a simultaneous control. -/
structure Proposal where
  caseSpecified : Bool       -- (a)
  personsIdentified : Bool   -- (b) each person individually
  reasonsGiven : Bool        -- (c)
  periodSpecified : Bool     -- (d)
  deriving Repr

def Proposal.complete (p : Proposal) : Bool :=
  p.caseSpecified && p.personsIdentified && p.reasonsGiven && p.periodSpecified

/-- A planned simultaneous control (Art. 13(1)). -/
structure SimultaneousControl where
  /-- Number of participating Member States. -/
  participants : Nat
  riskAnalysis : Bool
  /-- More effective than controls by one Member State only. -/
  moreEffective : Bool
  proposal : Proposal
  deriving Repr

def SimultaneousControl.lawful (c : SimultaneousControl) : Bool :=
  decide (2 ≤ c.participants) && c.riskAnalysis && c.moreEffective && c.proposal.complete

/-- Art. 13(3): agreement or reasoned refusal within one month of receipt of the proposal. -/
def proposalAnswerDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

theorem simultaneous_needs_two (c : SimultaneousControl) (h : c.lawful = true) :
    2 ≤ c.participants := by
  simp only [SimultaneousControl.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1.1

/-! ## Notification of decisions (Art. 14) -/

structure NotificationRequest where
  /-- The requesting State cannot notify under its own rules. -/
  ownNotificationImpossible : Bool
  ownNotificationDisproportionate : Bool
  subjectStated : Bool         -- Art. 14(2)
  addresseeIdentified : Bool   -- Art. 14(2)
  /-- A document of Art. 8 of Directive 2010/24 (recovery): excluded by Art. 14(6). -/
  recoveryDocument : Bool
  deriving Repr

def NotificationRequest.admissible (n : NotificationRequest) : Bool :=
  !n.recoveryDocument && (n.ownNotificationImpossible || n.ownNotificationDisproportionate) &&
    n.subjectStated && n.addresseeIdentified

/-- Art. 14(4): refusal on account of the content of the decision is never allowed. -/
def mayRefuseForContent (_ : NotificationRequest) : Bool := false

/-- Art. 14(4): written notice of inability to act within one month of receipt. -/
def inabilityNoticeDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-! ## Exchange without prior request (Arts. 15 to 18) -/

/-- Facts known to a competent authority. -/
structure Situation where
  irregularityInOtherState : Bool          -- Art. 15(1)(a)
  irregularityWithRepercussions : Bool     -- (b)
  fraudRiskInOtherState : Bool             -- (c)
  destructionOrLoss : Bool                 -- (d)
  /-- Whether the destroyed or lost goods were under duty suspension (relevant before 2023). -/
  underSuspension : Bool
  exceptionalEventDuringMovement : Bool    -- (e)
  /-- Otherwise useful for the correct application of excise legislation (Art. 16). -/
  otherwiseUseful : Bool
  deriving Repr

inductive MandatoryCase where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Art. 15(1): the mandatory cases met on a date. Point (d) covered only duty-suspension
    movements before 13 February 2023 (Reg 2023/246, recital 2). -/
def mandatoryCases (date : Date) (s : Situation) : List MandatoryCase :=
  (if s.irregularityInOtherState then [.a] else []) ++
  (if s.irregularityWithRepercussions then [.b] else []) ++
  (if s.fraudRiskInOtherState then [.c] else []) ++
  (if s.destructionOrLoss && (s.underSuspension || afterReform date) then [.d] else []) ++
  (if s.exceptionalEventDuringMovement then [.e] else [])

inductive Exchange where
  /-- Art. 15: regular or event-driven automatic exchange, mandatory. -/
  | mandatoryAutomatic
  /-- Art. 16: spontaneous exchange, optional. -/
  | optionalSpontaneous
  | none
  deriving DecidableEq, Repr

def exchange (date : Date) (s : Situation) : Exchange :=
  if !(mandatoryCases date s).isEmpty then .mandatoryAutomatic
  else if s.otherwiseUseful then .optionalSpontaneous else .none

/-- Art. 16(1): spontaneous exchange covers only what Art. 15 does not. -/
theorem spontaneous_only_outside_mandatory (date : Date) (s : Situation)
    (h : exchange date s = .optionalSpontaneous) : mandatoryCases date s = [] := by
  unfold exchange at h
  cases hm : mandatoryCases date s with
  | nil => rfl
  | cons x xs => simp [hm] at h

/-- Reg 2023/246 only widened point (d): a case mandatory before the reform stays mandatory. -/
theorem reform_widens (s : Situation) (d₁ d₂ : Date) (h₁ : afterReform d₁ = false)
    (h₂ : afterReform d₂ = true) (x : MandatoryCase) (hx : x ∈ mandatoryCases d₁ s) :
    x ∈ mandatoryCases d₂ s := by
  obtain ⟨a, b, c, dl, u, e, o⟩ := s
  cases dl <;> cases u <;> simp only [mandatoryCases, h₁, h₂] at hx ⊢ <;> simp at hx ⊢ <;>
    rcases hx with h | h | h | h | h <;> simp_all

/-! ## Registers of economic operators and tax warehouses (Arts. 19 to 21, SEED) -/

/-- Art. 19(1)(a): categories of economic operators. -/
inductive Category where
  | authorisedWarehousekeeper
  | registeredConsignee
  | registeredConsignor
  | certifiedConsignor   -- (iv), Reg 2020/261
  | certifiedConsignee   -- (v), Reg 2020/261
  deriving DecidableEq, Repr

/-- Whether a category is registered on a date. -/
def Category.registeredOn (d : Date) : Category → Bool
  | .certifiedConsignor | .certifiedConsignee => afterReform d
  | _ => true

/-- An operator record (Art. 19(1)(a)) with the facts that select the optional fields. -/
structure OperatorRecord where
  cat : Category
  /-- (h): registered consignee with a temporary authorisation (Art. 19(3) of 2008/118). -/
  temporary : Bool := false
  /-- (i): authorised to receive wine from small producers (Art. 40 of 2008/118). -/
  wine : Bool := false
  /-- (l), (m): certified only occasionally (Art. 35(8) of 2020/262). -/
  occasional : Bool := false
  deriving DecidableEq, Repr

/-- A record: an operator (Art. 19(1)(a)) or premises authorised as a tax warehouse ((b)). -/
inductive Record where
  | operator (o : OperatorRecord)
  | taxWarehouse
  deriving DecidableEq, Repr

/-- Art. 19(2): fields of a register record. -/
inductive Field where
  | exciseNumber        -- (a)
  | nameAndAddress      -- (b)
  | productCategory     -- (c) CAT/EPC, code list 10 of Annex II to Reg 2022/1636
  | contactOffice       -- (d)
  | validityDates       -- (e)
  | warehousesAndFlags  -- (f)
  | directDelivery      -- (g)
  | temporaryAuth       -- (h)
  | wineAuth            -- (i)
  | warehousekeepers    -- (j)
  | consigneeOmission   -- (k)
  | occasionalConsignor -- (l)
  | occasionalConsignee -- (m)
  deriving DecidableEq, Repr

/-- Art. 19(2) as amended: required fields of a record on a date. -/
def requiredFields (d : Date) : Record → List Field
  | .operator ⟨cat, temporary, wine, occasional⟩ =>
    [.exciseNumber, .nameAndAddress, .productCategory, .contactOffice, .validityDates] ++
    (match cat with
      | .authorisedWarehousekeeper => [.warehousesAndFlags]
      | .registeredConsignee =>
          (if afterReform d then [.directDelivery] else []) ++
          (if wine then [.wineAuth] else if temporary then [.temporaryAuth] else [])
      | .registeredConsignor => if afterReform d then [.consigneeOmission] else []
      | .certifiedConsignor => if occasional then [.occasionalConsignor] else []
      | .certifiedConsignee => if occasional then [.occasionalConsignee] else [])
  | .taxWarehouse =>
    [.exciseNumber, .nameAndAddress, .productCategory, .contactOffice, .validityDates,
     .warehousekeepers]

/-- Every record carries points (a) to (e). -/
theorem common_fields (d : Date) (r : Record) (f : Field)
    (hf : f ∈ [Field.exciseNumber, .nameAndAddress, .productCategory, .contactOffice,
      .validityDates]) : f ∈ requiredFields d r := by
  cases r with
  | operator o => simp only [requiredFields]; exact List.mem_append_left _ hf
  | taxWarehouse => cases f <;> simp [requiredFields] at hf ⊢

/-- Art. 19(4) as amended by Reg 2023/246: national register data on operators engaged in
    duty-suspension movements (Chapter IV of 2020/262) and, from 13 February 2023, in movements
    of goods released for consumption (Chapter V, Section 2) are exchanged automatically via the
    central register (SEED), operated by the Commission. -/
def inCentralRegister (d : Date) (suspensionMovements releasedMovements : Bool) : Bool :=
  suspensionMovements || (releasedMovements && afterReform d)

/-- Art. 20(1): persons involved in those movements can check the validity of excise numbers;
    correction requests go to the CELO or liaison department responsible. -/
def mayCheckValidity (d : Date) (suspensionMovements releasedMovements : Bool) : Bool :=
  inCentralRegister d suspensionMovements releasedMovements

/-- Art. 21(1): last calendar year during which information must still be kept, for a movement
    begun (or a record) in `year`. Five years from the end of that year; three for register
    information entered before 1 July 2012 where the Member State so limits it. -/
def retentionLastYear (year : Nat) (enteredBeforeJuly2012 : Bool := false) : Nat :=
  year + if enteredBeforeJuly2012 then 3 else 5

/-- Whether the minimum retention period has elapsed on `today`. -/
def mayErase (year : Nat) (enteredBeforeJuly2012 : Bool) (today : Date) : Bool :=
  decide (retentionLastYear year enteredBeforeJuly2012 < today.year)

/-- Art. 21(1): erasure is lawful only from 1 January of the sixth year after the movement. -/
theorem mayErase_year (year : Nat) (today : Date) (h : mayErase year false today = true) :
    year + 6 ≤ today.year := by
  simp only [mayErase, retentionLastYear] at h
  simp at h; omega

/-- The legacy three-year limit is never longer than the general rule. -/
theorem legacy_shorter (year : Nat) : retentionLastYear year true ≤ retentionLastYear year false := by
  simp [retentionLastYear]

/-! ## Limits to the obligation to assist (Arts. 7, 25, 27, 33) -/

/-- Facts relevant to a refusal. -/
structure RefusalContext where
  usualSourcesExhausted : Bool := true      -- Art. 25(1)(a)
  disproportionateBurden : Bool := false    -- Art. 25(1)(b)
  nationalLawAuthorises : Bool := true      -- Art. 25(2)
  requesterReciprocates : Bool := true      -- Art. 25(3)
  commercialSecret : Bool := false          -- Art. 25(4)
  contraryToPublicPolicy : Bool := false    -- Art. 25(4)
  judicialAuthorisationRefused : Bool := false -- Art. 7
  belowMinimumThreshold : Bool := false     -- Art. 27
  /-- Art. 33(2): assistance to a consignor who has not exhausted his own means. -/
  consignorNotExhausted : Bool := false
  /-- Art. 25(6): held by a bank, nominee, agent or fiduciary, or ownership interests. -/
  heldByBankOrFiduciary : Bool := false
  deriving Repr

inductive Ground where
  | sourcesNotExhausted | disproportionate | noNationalPower | noReciprocity
  | secret | publicPolicy | judicialRefusal | belowThreshold | consignorNotExhausted
  deriving DecidableEq, Repr

def allGrounds : List Ground :=
  [.sourcesNotExhausted, .disproportionate, .noNationalPower, .noReciprocity, .secret,
   .publicPolicy, .judicialRefusal, .belowThreshold, .consignorNotExhausted]

/-- The grounds available; Art. 25(6) makes `heldByBankOrFiduciary` irrelevant. -/
def grounds (c : RefusalContext) : List Ground :=
  allGrounds.filter fun
    | .sourcesNotExhausted => !c.usualSourcesExhausted
    | .disproportionate => c.disproportionateBurden
    | .noNationalPower => !c.nationalLawAuthorises
    | .noReciprocity => !c.requesterReciprocates
    | .secret => c.commercialSecret
    | .publicPolicy => c.contraryToPublicPolicy
    | .judicialRefusal => c.judicialAuthorisationRefused
    | .belowThreshold => c.belowMinimumThreshold
    | .consignorNotExhausted => c.consignorNotExhausted

def mayRefuse (c : RefusalContext) : Bool := !(grounds c).isEmpty

/-- Art. 25(6): bank or fiduciary holding is never in itself a ground of refusal. -/
theorem bank_secrecy_irrelevant (c : RefusalContext) :
    mayRefuse { c with heldByBankOrFiduciary := true } =
      mayRefuse { c with heldByBankOrFiduciary := false } := rfl

/-- A request meeting all conditions must be answered. -/
theorem must_answer_default : mayRefuse {} = false := by decide

/-- Art. 25(5): annual statistics, by category of ground, of refusals notified. -/
def refusalStatistics (refusals : List Ground) : List (Ground × Nat) :=
  allGrounds.map fun g => (g, refusals.count g)

/-- The annual statistics account for every refusal exactly once. -/
theorem refusalStatistics_total (refusals : List Ground) :
    ((refusalStatistics refusals).map Prod.snd).sum = refusals.length := by
  induction refusals with
  | nil => simp [refusalStatistics, allGrounds]
  | cons x xs ih =>
    simp only [refusalStatistics, List.map_map] at ih ⊢
    simp only [allGrounds, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
      Function.comp, List.count_cons, List.length_cons] at ih ⊢
    cases x <;> simp <;> omega

/-! ## Expenses, use of information, third countries (Arts. 26, 28, 32) -/

/-- Art. 26: expenses are waived mutually except fees paid to experts. -/
inductive Expense where
  | expertFees | other
  deriving DecidableEq, Repr

def reimbursable : Expense → Bool
  | .expertFees => true
  | .other => false

/-- Art. 28(2): purposes for which exchanged information may be used. -/
inductive Purpose where
  | assessmentBase | collectionOrControl | monitoringMovements | riskAnalysis | enquiries
  | otherTaxesOfDir2010_24 | penaltyProceedings | other
  deriving DecidableEq, Repr

/-- `providerAllowsSimilarUse`: the providing State's law allows similar use (second
    subparagraph); `nationalLawAllowsProceedings`: third subparagraph. -/
def permittedUse (p : Purpose) (providerAllowsSimilarUse nationalLawAllowsProceedings : Bool) :
    Bool :=
  match p with
  | .penaltyProceedings => nationalLawAllowsProceedings
  | .other => providerAllowsSimilarUse
  | _ => true

/-- Art. 28(3): onward transmission to a third Member State (requested authority informed;
    its consent where it so requires). -/
def mayForwardToOtherState (requestedInformed consentRequired consentGiven : Bool) : Bool :=
  requestedInformed && (!consentRequired || consentGiven)

/-- Art. 32(2): to a third country only with its legal undertaking and the supplier's consent. -/
def mayCommunicateToThirdCountry (legalUndertaking supplierConsent : Bool) : Bool :=
  legalUndertaking && supplierConsent

/-! ## Evaluation, statistics and reports (Arts. 34 and 37) -/

/-- Art. 34(2): what Member States communicate to the Commission. -/
inductive StatItem where
  /-- (a) experience with the application, statistics for the evaluation: mandatory. -/
  | experience
  /-- (b) methods or practices revealing shortcomings: mandatory. -/
  | fraudMethods
  /-- Second subparagraph: any other information: optional. -/
  | otherInformation
  deriving DecidableEq, Repr

def StatItem.mandatory : StatItem → Bool
  | .otherInformation => false
  | _ => true

/-- A communication under Art. 34. -/
structure StatCommunication where
  items : List StatItem
  /-- Art. 34(4): no individual or personal data. -/
  containsPersonalData : Bool
  deriving Repr

/-- Art. 34(2) and (4): both mandatory items present, no personal data. -/
def StatCommunication.compliant (c : StatCommunication) : Bool :=
  c.items.contains .experience && c.items.contains .fraudMethods && !c.containsPersonalData

/-- Art. 37: the Commission reports every five years from entry into force; the `k`-th report. -/
def reportDate (k : Nat) : Date := entryIntoForce.addMonths (60 * k)

/-! ## Correlation table (Art. 36 and Annex) -/

/-- Annex: articles of Reg 2073/2004 and the corresponding articles of this Regulation. -/
def correlation : List (Nat × List Nat) :=
  [(1, [1]), (2, [2]), (3, [3, 4, 5, 6]), (4, [7]), (5, [8]), (6, [9]), (7, [7, 10]), (8, [11]),
   (9, [11]), (10, [11]), (11, [12]), (12, [13]), (13, [13]), (14, [14]), (15, [14]),
   (16, [14]), (17, [15]), (18, [15]), (19, [16]), (20, [17]), (21, [18]), (22, [19, 20]),
   (23, []), (24, [33]), (25, [21]), (26, [34]), (27, [32]), (28, [9, 15, 16, 22]), (29, [23]),
   (30, [25, 27, 28]), (31, [28, 29, 32]), (32, [30]), (33, [31]), (34, [35]), (35, [37]),
   (36, [38]), (37, [39])]

/-- Articles of this Regulation with no predecessor in Reg 2073/2004. -/
def newArticles : List Nat :=
  (List.range 40).filter fun n => 1 ≤ n && !(correlation.any fun p => p.2.contains n)

/-- Only Art. 24 (quality of service), Art. 26 (expenses) and Art. 36 (repeal) are new. -/
theorem newArticles_eq : newArticles = [24, 26, 36] := by decide

end EuLaw.Tax.ExciseCooperation
