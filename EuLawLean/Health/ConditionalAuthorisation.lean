import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71

/-!
# Conditional marketing authorisation

Commission Regulation (EC) No 507/2006 of 29 March 2006 on the conditional marketing
authorisation for medicinal products for human use falling within the scope of Regulation (EC)
No 726/2004 (OJ L 92, 30.3.2006, p. 6), version 32006R0507, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/2006/507/oj

Checked figures and rules:
* Art. 1: a conditional marketing authorisation is an authorisation granted under the
  centralised procedure (Regulation (EC) No 726/2004, Art. 14(7)) and subject to specific
  obligations.
* Art. 2: it applies to human medicinal products within Art. 3(1) and (2) of Regulation (EC) No
  726/2004 that aim at the treatment, prevention or diagnosis of a seriously debilitating or
  life-threatening disease, are used in an emergency in response to a public health threat
  recognised by the WHO or the Community (Decision No 2119/98/EC), or are designated orphan
  medicinal products (Regulation (EC) No 141/2000, Art. 3).
* Art. 3: the applicant may request it together with the application, supported by details on
  the scope and on the Art. 4(1) requirements; the Committee may propose it in its opinion
  after consulting the applicant.
* Art. 4: it may be granted when comprehensive clinical data are missing but (a) the
  risk-benefit balance is positive, (b) the applicant is likely to be able to provide the
  comprehensive clinical data, (c) unmet medical needs are fulfilled and (d) the public
  health benefit of immediate availability outweighs the risk of the missing data; in an
  emergency, pre-clinical or pharmaceutical data may be missing too. Art. 4(2): an unmet
  need is a condition without a satisfactory authorised method, or where the product is of
  major therapeutic advantage over that method.
* Art. 5: the specific obligations (completing or conducting studies, collecting
  pharmacovigilance data) and their timeframe are stated in the authorisation and made public.
* Art. 6: valid one year and renewed annually on an application filed at least six months
  before expiry with an interim report; the Committee opines within 90 days of a valid
  application and the authorisation remains valid until the Commission decision.
* Art. 7: once the specific obligations are fulfilled the Committee may at any time opine in
  favour of an ordinary authorisation (Regulation (EC) No 726/2004, Art. 14(1)).
* Art. 8: the product information must mention the conditional character and the summary of
  product characteristics the renewal date.
* Art. 9: periodic safety update reports immediately on request and at least every six months
  after the grant or renewal.
* Art. 10: the Agency advises a potential applicant on the Art. 2 category and on
  Art. 4(1)(c).
* Art. 11: the Agency guidelines are adopted after consulting stakeholders and with a
  favourable opinion of the Commission.
* Art. 12: it applies to applications pending at entry into force.
* Art. 13: entry into force on the third day following publication; the OJ of 30 March 2006
  gives 2 April 2006.

Assumptions:
* The findings of the Committee under Art. 4(1) are modelled as fields of `Assessment`, so
  "(c) unmet medical needs will be fulfilled" is a finding, not a fact about the product.
* The third day following publication (Art. 13) is read as three calendar days after the OJ
  date, the reading of `EntryIntoForceRule.nthDayFollowing` used elsewhere in the tree.

Not modelled: the publication duties of Art. 5(3) and Art. 6(3) and the consultation of
stakeholders under Art. 11 are recorded as conditions, not as publication events.
-/

namespace EuLaw.Health.ConditionalAuthorisation

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: what a conditional authorisation is -/

/-- A marketing authorisation under the centralised procedure, with or without specific
    obligations. -/
structure MarketingAuthorisation where
  /-- Granted under the centralised procedure of Regulation (EC) No 726/2004. -/
  centralised : Bool
  /-- Subject to specific obligations. -/
  specificObligations : Bool
  deriving DecidableEq, Repr

/-- Art. 1: a conditional marketing authorisation is a centralised authorisation subject to
    specific obligations (Regulation (EC) No 726/2004, Art. 14(7)). -/
def isConditional (ma : MarketingAuthorisation) : Bool :=
  ma.centralised && ma.specificObligations

/-- A conditional authorisation always carries specific obligations. -/
theorem conditional_has_obligations (ma : MarketingAuthorisation)
    (h : isConditional ma = true) : ma.specificObligations = true := by
  simp only [isConditional, Bool.and_eq_true] at h
  exact h.2

/-- A centralised authorisation without specific obligations is not conditional. -/
theorem centralised_alone_not_conditional :
    isConditional ⟨true, false⟩ = false := rfl

/-! ## Art. 2: scope -/

/-- The three categories of Art. 2. -/
inductive ScopeCategory where
  | seriouslyDebilitatingOrLifeThreatening
  | emergencyPublicHealthThreat
  | orphanMedicinalProduct
  deriving DecidableEq, Repr

/-- A medicinal product for human use: whether it falls under Art. 3(1) and (2) of
    Regulation (EC) No 726/2004, and its Art. 2 category, if any. -/
structure Product where
  centralisedScope : Bool
  category : Option ScopeCategory := none
  deriving DecidableEq, Repr

/-- Art. 2: in scope when the product falls under the centralised procedure and belongs to one
    of the three categories. -/
def inScope (p : Product) : Bool :=
  p.centralisedScope && p.category.isSome

/-- Art. 2: scope needs both the centralised procedure and a category. -/
theorem inScope_iff (p : Product) :
    inScope p = true ↔ p.centralisedScope = true ∧ p.category.isSome = true := by
  simp [inScope, Bool.and_eq_true]

/-- A product outside the centralised procedure is out of scope, whatever its category. -/
theorem not_centralised_not_in_scope (c : Option ScopeCategory) :
    inScope ⟨false, c⟩ = false := rfl

/-- A product with no Art. 2 category is out of scope. -/
theorem no_category_not_in_scope : inScope ⟨true, none⟩ = false := rfl

/-- Each of the three categories is enough, within the centralised procedure. -/
theorem categories_in_scope :
    inScope ⟨true, some .seriouslyDebilitatingOrLifeThreatening⟩ = true ∧
      inScope ⟨true, some .emergencyPublicHealthThreat⟩ = true ∧
        inScope ⟨true, some .orphanMedicinalProduct⟩ = true := by decide

/-! ## Art. 3: requests and proposals -/

/-- The elements of a request for a conditional authorisation under Art. 3(1). -/
structure Request where
  /-- The request accompanies the application (Regulation (EC) No 726/2004, Art. 6). -/
  withApplication : Bool
  /-- Details show that the product falls within the scope of this Regulation. -/
  showsScope : Bool
  /-- Details show that the Art. 4(1) requirements are satisfied. -/
  showsRequirements : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the request is admissible when it accompanies the application and carries both
    sets of details. -/
def requestAdmissible (r : Request) : Bool :=
  r.withApplication && r.showsScope && r.showsRequirements

/-- Art. 3(1): an admissible request needs the details on the Art. 4(1) requirements. -/
theorem admissible_requires_requirements (r : Request)
    (h : requestAdmissible r = true) : r.showsRequirements = true := by
  simp only [requestAdmissible, Bool.and_eq_true] at h
  exact h.2

/-- Art. 3(1): a request filed without the application is not admissible. -/
theorem no_request_without_application (s q : Bool) :
    requestAdmissible ⟨false, s, q⟩ = false := rfl

/-- Art. 3(2): the Committee may propose a conditional authorisation only for a product in
    scope and after consulting the applicant. -/
def committeeMayPropose (p : Product) (consultedApplicant : Bool) : Bool :=
  inScope p && consultedApplicant

/-- Art. 3(2): no proposal without consulting the applicant. -/
theorem proposal_requires_consultation (p : Product) (h : p.centralisedScope = false)
    (c : Bool) : committeeMayPropose p c = false := by
  simp [committeeMayPropose, inScope, h]

/-! ## Art. 4: requirements -/

/-- The Committee's findings under Art. 4(1), the data supplied and the emergency situation of
    Art. 2(2). -/
structure Assessment where
  /-- Art. 4(1)(a): the risk-benefit balance is positive. -/
  positiveRiskBenefit : Bool
  /-- Art. 4(1)(b): the applicant is likely to be able to provide comprehensive clinical data. -/
  likelyComprehensiveData : Bool
  /-- Art. 4(1)(c): unmet medical needs will be fulfilled. -/
  unmetMedicalNeed : Bool
  /-- Art. 4(1)(d): the benefit of immediate availability outweighs the risk of missing data. -/
  benefitOutweighsRisk : Bool
  /-- The product is used in an emergency situation (Art. 2(2)). -/
  emergencySituation : Bool := false
  comprehensiveClinicalData : Bool := true
  comprehensivePreclinicalData : Bool := true
  comprehensivePharmaceuticalData : Bool := true
  deriving DecidableEq, Repr

/-- Art. 4(1): the four cumulative requirements (a) to (d). -/
def allRequirements (a : Assessment) : Bool :=
  a.positiveRiskBenefit && a.likelyComprehensiveData && a.unmetMedicalNeed &&
    a.benefitOutweighsRisk

/-- Art. 4(1): a conditional authorisation may be granted when the four requirements are met
    and comprehensive clinical data are missing, or, in an emergency situation, pre-clinical
    or pharmaceutical data are missing too. -/
def mayGrantConditional (a : Assessment) : Bool :=
  allRequirements a &&
    (!a.comprehensiveClinicalData ||
      (a.emergencySituation &&
        (!a.comprehensivePreclinicalData || !a.comprehensivePharmaceuticalData)))

/-- Art. 4(1): every grant rests on the four requirements. -/
theorem grant_requires_all (a : Assessment) (h : mayGrantConditional a = true) :
    allRequirements a = true := by
  simp only [mayGrantConditional, Bool.and_eq_true] at h
  exact h.1

/-- Art. 4(1): a grant needs incomplete data: complete clinical data, outside an emergency,
    bar it however favourable the findings. -/
theorem no_grant_with_complete_data (a : Assessment)
    (he : a.emergencySituation = false) (hc : a.comprehensiveClinicalData = true) :
    mayGrantConditional a = false := by
  simp [mayGrantConditional, he, hc]

/-- Art. 4(1): outside an emergency, missing clinical data are enough for the data condition. -/
theorem may_grant_without_clinical_data (a : Assessment)
    (he : a.emergencySituation = false) (hc : a.comprehensiveClinicalData = false)
    (hr : allRequirements a = true) : mayGrantConditional a = true := by
  simp [mayGrantConditional, he, hc, hr]

/-- Art. 4(1), second subparagraph: in an emergency, missing pre-clinical data also suffice. -/
theorem emergency_missing_preclinical (a : Assessment)
    (he : a.emergencySituation = true) (hp : a.comprehensivePreclinicalData = false)
    (hr : allRequirements a = true) : mayGrantConditional a = true := by
  simp [mayGrantConditional, he, hp, hr]

/-- Art. 4(1): the four requirements are also necessary for the emergency relaxation. -/
theorem mayGrant_iff (a : Assessment) :
    mayGrantConditional a = true ↔
      (allRequirements a = true ∧
        (a.comprehensiveClinicalData = false ∨
          (a.emergencySituation = true ∧
            (a.comprehensivePreclinicalData = false ∨
              a.comprehensivePharmaceuticalData = false)))) := by
  cases a with
  | mk prb lcd umn bor emer clin pre pharm =>
    cases clin <;> cases emer <;> cases pre <;> cases pharm <;>
      simp [mayGrantConditional, allRequirements]

/-- The elements of the Art. 4(2) assessment. -/
structure NeedSituation where
  /-- A satisfactory method of diagnosis, prevention or treatment is authorised. -/
  satisfactoryMethodAuthorised : Bool
  /-- The product offers a major therapeutic advantage over that method. -/
  majorTherapeuticAdvantage : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): unmet medical need when no satisfactory method is authorised, or when the
    product is of major therapeutic advantage over the authorised one. -/
def hasUnmetMedicalNeed (n : NeedSituation) : Bool :=
  !n.satisfactoryMethodAuthorised || n.majorTherapeuticAdvantage

/-- Art. 4(2): without any authorised method the need is unmet, whatever the advantage. -/
theorem no_method_unmet (adv : Bool) :
    hasUnmetMedicalNeed ⟨false, adv⟩ = true := rfl

/-- Art. 4(2): with an authorised method, only a major therapeutic advantage makes the need
    unmet. -/
theorem method_needs_advantage :
    hasUnmetMedicalNeed ⟨true, false⟩ = false := rfl

/-- Art. 4(2): a major therapeutic advantage is enough even where a method exists. -/
theorem advantage_unmet (auth : Bool) :
    hasUnmetMedicalNeed ⟨auth, true⟩ = true := by
  cases auth <;> rfl

/-! ## Art. 5: specific obligations -/

/-- The specific obligations of a conditional authorisation. -/
structure SpecificObligations where
  /-- Studies to complete or conduct (Art. 5(1)). -/
  studies : List String
  /-- Pharmacovigilance data to collect (Art. 5(1)). -/
  pharmacovigilanceData : Bool := false
  /-- Timeframe for completion, in months (Art. 5(2)). -/
  timeframeMonths : Nat
  /-- Art. 5(2): the obligations and their timeframe are specified in the authorisation. -/
  statedInAuthorisation : Bool := true
  deriving Repr

/-- Art. 5(1): the obligations carry some work, studies or pharmacovigilance data. -/
def carriesWork (o : SpecificObligations) : Bool :=
  !o.studies.isEmpty || o.pharmacovigilanceData

/-- Art. 5(2): the obligations are properly specified when they carry work, are stated in the
    authorisation and have a positive timeframe. -/
def properlySpecified (o : SpecificObligations) : Bool :=
  carriesWork o && o.statedInAuthorisation && decide (0 < o.timeframeMonths)

/-- Art. 5(2): a properly specified authorisation states the obligations and a positive
    timeframe. -/
theorem specified_has_work (o : SpecificObligations) (h : properlySpecified o = true) :
    carriesWork o = true ∧ o.timeframeMonths > 0 := by
  simp only [properlySpecified, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.2⟩

/-- Art. 5(1): no studies and no pharmacovigilance data means no specific obligation. -/
theorem empty_obligations_no_work (o : SpecificObligations) (hs : o.studies = [])
    (hp : o.pharmacovigilanceData = false) : carriesWork o = false := by
  simp [carriesWork, hs, hp]

/-- Art. 5(2): the completion deadline of the obligations, counted in months from the grant. -/
def obligationDeadline (granted : Date) (o : SpecificObligations) : Date :=
  granted.addMonths o.timeframeMonths

/-- Art. 5(2): for a valid grant date the deadline is not before the grant. -/
theorem grant_le_obligationDeadline (granted : Date) (hd : granted.Valid)
    (o : SpecificObligations) : granted.toDays ≤ (obligationDeadline granted o).toDays :=
  Date.toDays_le_addMonths hd o.timeframeMonths

/-! ## Arts. 6 and 7: renewal and conversion -/

/-- Art. 6(1): the conditional authorisation is valid one year, then renewed annually. -/
def firstExpiry (granted : Date) : Date := granted.addMonths 12

/-- Art. 6(1): each renewal lasts one more year. -/
def nextExpiry (expiry : Date) : Date := expiry.addMonths 12

/-- Art. 6(2): the renewal application is on time when six months after it are no later than
    the expiry, that is when it is filed at least six months before. -/
def renewalOnTime (submitted expiry : Date) : Bool :=
  decide (submitted.addMonths 6 ≤ expiry)

/-- Art. 6(2): an application filed exactly six months before expiry is on time. -/
theorem renewal_at_six_months (submitted : Date) :
    renewalOnTime submitted (submitted.addMonths 6) = true := by
  unfold renewalOnTime
  exact decide_eq_true (Nat.le_refl _)

/-- Art. 6(2): an application filed later is late. -/
theorem renewal_late (submitted expiry : Date)
    (h : expiry.toDays < (submitted.addMonths 6).toDays) : renewalOnTime submitted expiry = false := by
  unfold renewalOnTime
  rw [decide_eq_false_iff_not]
  exact Nat.not_le.mpr h

/-- Art. 6(3): the Committee's opinion is due within 90 days of receipt of a valid renewal
    application (Regulation 1182/71). -/
def opinionDeadline (received : Date) : Nat :=
  periodEnd [] received (.days 90)

/-- Art. 6(3): the opinion cannot be due before the 90th day. -/
theorem ninety_days_le_opinionDeadline (received : Date) :
    received.toDays + 90 ≤ opinionDeadline received :=
  days_le_periodEnd [] received 90

/-- The kind of authorisation held (Arts. 1 and 7). -/
inductive AuthorisationKind where
  | conditional
  | ordinary
  deriving DecidableEq, Repr

/-- Art. 7: once the specific obligations are fulfilled the authorisation becomes ordinary. -/
def kindAfter (obligationsFulfilled : Bool) : AuthorisationKind :=
  if obligationsFulfilled then .ordinary else .conditional

/-- Art. 6: the annual renewal concerns the conditional authorisation only. -/
def renewsAnnually (k : AuthorisationKind) : Bool :=
  k == .conditional

/-- Art. 7: with the obligations fulfilled the authorisation is ordinary. -/
theorem fulfilled_ordinary : kindAfter true = .ordinary := by simp [kindAfter]

/-- Art. 7: an ordinary authorisation no longer follows the annual renewal of Art. 6. -/
theorem ordinary_no_annual_renewal : renewsAnnually (kindAfter true) = false := rfl

/-- Art. 6: an unfulfilled conditional authorisation renews annually. -/
theorem conditional_renews : renewsAnnually (kindAfter false) = true := rfl

/-! ## Art. 8: product information -/

/-- The product information of a conditional authorisation. -/
structure ProductInformation where
  /-- The summary of product characteristics and the package leaflet mention the
      conditional character. -/
  mentionsConditional : Bool
  /-- The renewal date shown in the summary of product characteristics. -/
  renewalDate : Option Date
  deriving DecidableEq, Repr

/-- Art. 8: compliant information mentions the conditional character and shows the renewal
    date. -/
def informationCompliant (pi : ProductInformation) : Bool :=
  pi.mentionsConditional && pi.renewalDate.isSome

/-- Art. 8: without the mention the information is not compliant. -/
theorem no_mention_not_compliant (rd : Option Date) :
    informationCompliant ⟨false, rd⟩ = false := rfl

/-- Art. 8: without a renewal date the information is not compliant. -/
theorem no_renewal_date_not_compliant (m : Bool) :
    informationCompliant ⟨m, none⟩ = false := by
  cases m <;> rfl

/-! ## Art. 9: periodic safety update reports -/

/-- Art. 9: the next periodic safety update report is due six months after the grant or
    renewal (and immediately on request). -/
def psurDue (grantOrRenewal : Date) : Date := grantOrRenewal.addMonths 6

/-- Art. 9: the six-monthly report falls after the event it follows. -/
theorem due_after_event (d : Date) (hd : d.Valid) : d.toDays ≤ (psurDue d).toDays :=
  Date.toDays_le_addMonths hd 6

/-- Art. 9: two six-monthly reports do not always land on the annual date: from a 31 August
    grant the second is due 28 August, three days before the first anniversary, because
    February clamps to the 28th. -/
theorem monthly_drift :
    (psurDue (psurDue ⟨2026, 8, 31⟩)).toDays <
      ((⟨2026, 8, 31⟩ : Date).addMonths 12).toDays := by decide

/-! ## Art. 10: Agency advice -/

/-- Art. 10: the advice covers the Art. 2 category and the Art. 4(1)(c) requirement. -/
def adviceCovers (p : Product) (a : Assessment) : Bool :=
  inScope p && a.unmetMedicalNeed

/-- Art. 10: no advice for a product outside the scope of the Regulation. -/
theorem advice_only_in_scope (p : Product) (a : Assessment) (h : p.centralisedScope = false) :
    adviceCovers p a = false := by
  simp [adviceCovers, inScope, h]

/-- Art. 10: no advice without the unmet-need finding. -/
theorem advice_needs_unmet_need (p : Product) (a : Assessment)
    (h : a.unmetMedicalNeed = false) : adviceCovers p a = false := by
  simp [adviceCovers, h]

/-! ## Art. 11: guidelines -/

/-- Art. 11: the Agency guidelines are adopted after consulting stakeholders and with a
    favourable opinion of the Commission. -/
def guidelinesAdoptable (stakeholdersConsulted commissionOpinion : Bool) : Bool :=
  stakeholdersConsulted && commissionOpinion

/-- Art. 11: a Commission opinion alone does not allow adoption. -/
theorem no_adoption_without_consultation :
    guidelinesAdoptable false true = false := rfl

/-- Art. 11: consultation alone does not allow adoption. -/
theorem no_adoption_without_commission :
    guidelinesAdoptable true false = false := rfl

/-! ## Art. 12: transitional provision -/

/-- An application for a marketing authorisation. -/
structure Application where
  submitted : Date
  decided : Bool
  deriving DecidableEq, Repr

/-- Art. 12: the Regulation applies to applications pending at entry into force, that is,
    submitted before it and not yet decided. -/
def pendingAt (app : Application) (entry : Date) : Bool :=
  decide (app.submitted.toDays < entry.toDays) && !app.decided

/-- Art. 12: a decided application is not pending. -/
theorem decided_not_pending (d e : Date) : pendingAt ⟨d, true⟩ e = false := by
  simp [pendingAt]

/-- Art. 12: an application submitted after entry into force is not a pending one. -/
theorem later_not_pending (d e : Date) (h : e.toDays ≤ d.toDays) :
    pendingAt ⟨d, false⟩ e = false := by
  simp [pendingAt, Nat.not_lt.mpr h]

/-! ## Art. 13: entry into force -/

/-- Art. 13: OJ publication, 30 March 2006 (OJ L 92, 30.3.2006). -/
def published : Date := ⟨2006, 3, 30⟩

/-- Art. 13: adopted in Brussels on 29 March 2006. -/
def adopted : Date := ⟨2006, 3, 29⟩

/-- Art. 13: the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 13: 2 April 2006. -/
theorem entry_eq : entryDate = ⟨2006, 4, 2⟩ := by decide

/-- Art. 13: adopted the day before publication. -/
theorem adopted_before_publication : adopted.toDays + 1 = published.toDays := by decide

end EuLaw.Health.ConditionalAuthorisation
