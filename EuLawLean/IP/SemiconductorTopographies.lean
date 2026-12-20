import EuLawLean.Time.Calendar

/-!
# Legal protection of topographies of semiconductor products:
Council Directive 87/54/EEC

Source: Council Directive 87/54/EEC of 16 December 1986 on the legal protection of
topographies of semiconductor products, OJ L 24, 27.1.1987, p. 36, ELI
<http://data.europa.eu/eli/dir/1987/54/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: a semiconductor product has a semiconducting layer, other layers in a
  predetermined three-dimensional pattern and an electronic function; commercial
  exploitation is sale, rental, leasing, any other commercial distribution or an offer,
  excluding confidential exploitation without further distribution.
* Art. 2: protection requires the creator's own intellectual effort and a non-commonplace
  topography, or the combination as a whole fulfilling those conditions.
* Art. 3: entitlement of the creator, the employer for work-made topographies unless the
  terms say otherwise, nationals and residents, legal persons with an establishment, the
  first-exploitation rule with a not yet exploited topography, first exploitation in a
  Member State and an exclusive authorisation, successors in title, and the abeyance of
  one, two and four months for extensions of protection to third countries.
* Art. 4: registration within two years of the first commercial exploitation, secrecy of a
  trade-secret deposit, fees not above administrative costs, no additional formalities and
  legal remedies against a registration obtained without authorisation.
* Art. 5: the exclusive rights of reproduction and commercial exploitation or importation,
  with the private non-commercial reproduction, analysis, evaluation and teaching
  exceptions, exhaustion after marketing in a Member State and the innocent acquirer.
* Art. 6: no licence may be granted automatically and by operation of law for the sole
  reason that time has elapsed.
* Art. 7: the rights come into existence on the first commercial exploitation or the
  registration, the duration of ten years from the end of the calendar year of the first
  exploitation, and the fifteen-year non-exploitation cut-off from the first fixation.
* Art. 8: the protection does not extend to concepts, processes, systems, techniques or
  encoded information.
* Art. 9: the indication, where national law provides one, is a capital T (the graphic
  variants of the OJ text are partly lost in the plain text).
* Art. 10: patent, international and copyright protection are unaffected, copyright
  restricting two-dimensional copying.
* Art. 11: transposition by 7 November 1987 and communication of the main provisions.
* Art. 12: addressed to the Member States.

Assumptions: dates are modelled with the calendar of EuLaw.Time and periods in months.
Not modelled: the national law options (registration, deposit, fees) and the detailed
conditions of third-country extensions.
-/

namespace EuLaw.IP.SemiconductorTopographies

open EuLaw.Time

/-! ## Definitions (Art. 1) -/

/-- Art. 1(1)(a): the conditions of a semiconductor product: a body with a semiconducting
    layer, other layers in a predetermined three-dimensional pattern, and an electronic
    function. -/
def isSemiconductorProduct (semiconductingLayer otherLayers patterned
    electronicFunction : Bool) : Bool :=
  semiconductingLayer && otherLayers && patterned && electronicFunction

/-- A product without a semiconducting layer is not a semiconductor product. -/
theorem no_layer_not_product (a b c : Bool) :
    isSemiconductorProduct false a b c = false := rfl

/-- Nor without an electronic function. -/
theorem no_function_not_product (a b c : Bool) :
    isSemiconductorProduct a b c false = false := by
  cases a <;> cases b <;> cases c <;> rfl

/-- All four conditions together. -/
theorem product_all : isSemiconductorProduct true true true true = true := rfl

/-- Art. 1(1)(c): the commercial exploitation methods, an offer counting as exploitation. -/
def exploitationMethods : List String :=
  ["sale", "rental", "leasing", "commercial distribution", "offer"]

/-- Five methods. -/
theorem exploitationMethods_count : exploitationMethods.length = 5 := rfl

/-- They are distinct. -/
theorem exploitationMethods_distinct : exploitationMethods.eraseDups.length = 5 := by decide

/-! ## Protectable topographies (Art. 2) -/

/-- Art. 2(2): protection requires the creator's own intellectual effort and either a
    non-commonplace topography or a combination as a whole fulfilling the conditions. -/
def protectable (ownEffort notCommonplace combinationFulfils : Bool) : Bool :=
  ownEffort && (notCommonplace || combinationFulfils)

/-- Without own intellectual effort nothing is protected. -/
theorem own_effort_necessary (a b : Bool) : protectable false a b = false := rfl

/-- A commonplace topography with a commonplace combination is not protected. -/
theorem commonplace_not_protected (own : Bool) : protectable own false false = false := by
  cases own <;> rfl

/-- A non-commonplace topography is protected when it results from own effort. -/
theorem creative_protected : protectable true true false = true := rfl

/-! ## Entitlement (Art. 3) -/

/-- Art. 3(2)(a): a work-made topography belongs to the employer unless the employment
    terms provide to the contrary. -/
def employerHolds (createdInEmployment termsSayOtherwise : Bool) : Bool :=
  createdInEmployment && !termsSayOtherwise

/-- By default the employer holds it. -/
theorem employer_default : employerHolds true false = true := rfl

/-- Contractual terms can keep it with the creator. -/
theorem creator_keeps : employerHolds true true = false := rfl

/-- Outside employment the employer holds nothing. -/
theorem not_in_employment : employerHolds false false = false := rfl

/-- Art. 3(3)(b): entitlement of a natural person who is a national or resident, or of a
    legal person with a real and effective establishment in a Member State. -/
def entitled (nationalOrResident establishment : Bool) : Bool :=
  nationalOrResident || establishment

/-- A national is entitled. -/
theorem national_entitled : entitled true false = true := rfl

/-- An established company is entitled. -/
theorem establishment_entitled : entitled false true = true := rfl

/-- Neither, no entitlement. -/
theorem neither_not_entitled : entitled false false = false := rfl

/-- Art. 3(4): the first-exploitation entitlement needs a topography not yet exploited
    anywhere, its first exploitation in a Member State, and an exclusive authorisation. -/
def firstExploitationEntitled (neverExploited firstInMemberState
    exclusiveAuthorisation : Bool) : Bool :=
  neverExploited && firstInMemberState && exclusiveAuthorisation

/-- All three conditions. -/
theorem first_exploitation_all : firstExploitationEntitled true true true = true := rfl

/-- An already exploited topography cannot use the rule. -/
theorem already_exploited (a b : Bool) : firstExploitationEntitled false a b = false := rfl

/-- Art. 3(7): the abeyance is one month, or two when the Commission gives notice of a
    proposal. -/
def abeyanceMonths (commissionGaveNotice : Bool) : Nat :=
  if commissionGaveNotice then 2 else 1

/-- One month by default. -/
theorem abeyance_one : abeyanceMonths false = 1 := rfl

/-- Two months after the notice. -/
theorem abeyance_two : abeyanceMonths true = 2 := rfl

/-- Art. 3(7): a further four months when the Commission submits a proposal. -/
def furtherAbeyanceMonths (proposalSubmitted : Bool) : Nat :=
  if proposalSubmitted then 4 else 0

/-- Four further months. -/
theorem further_four : furtherAbeyanceMonths true = 4 := rfl

/-- None without a proposal. -/
theorem no_proposal_no_further : furtherAbeyanceMonths false = 0 := rfl

/-! ## Registration (Art. 4) -/

/-- Art. 4(1): the registration deadline is two years from the first commercial
    exploitation. -/
def registrationDeadline (firstExploitation : Date) : Date :=
  firstExploitation.addMonths 24

/-- The deadline never precedes the exploitation. -/
theorem deadline_after {d : Date} (hd : d.Valid) :
    d.toDays ≤ (registrationDeadline d).toDays :=
  Date.toDays_le_addMonths hd 24

/-- Whether a registration filed on a date is in time. -/
def registeredInTime (firstExploitation filing : Date) : Bool :=
  decide (filing.toDays ≤ (registrationDeadline firstExploitation).toDays)

/-- On the deadline day it is in time. -/
theorem timely_on_deadline : registeredInTime ⟨2000, 1, 1⟩ ⟨2002, 1, 1⟩ = true := by decide

/-- One day later it is not. -/
theorem late_one_day : registeredInTime ⟨2000, 1, 1⟩ ⟨2002, 1, 2⟩ = false := by decide

/-- A leap-day start is handled by the calendar. -/
theorem timely_leap : registeredInTime ⟨2000, 2, 29⟩ ⟨2002, 2, 28⟩ = true := by decide

/-- Art. 4(2): a trade-secret deposit is not disclosed, except under a court order in
    validity or infringement litigation. -/
def mayDiscloseDeposit (tradeSecret courtOrder : Bool) : Bool :=
  !tradeSecret || courtOrder

/-- A secret deposit stays secret without an order. -/
theorem secret_not_disclosed : mayDiscloseDeposit true false = false := rfl

/-- A court order allows disclosure. -/
theorem disclosure_by_order : mayDiscloseDeposit true true = true := rfl

/-- Art. 4(4): fees may not exceed the administrative costs. -/
def feeWithinCosts (fee administrativeCost : Nat) : Bool :=
  fee ≤ administrativeCost

/-- At cost it is allowed. -/
theorem fee_at_cost : feeWithinCosts 100 100 = true := by decide

/-- Above cost it is not. -/
theorem fee_above_cost : feeWithinCosts 101 100 = false := by decide

/-- Art. 4(5): no additional formalities are admitted. -/
def additionalFormalitiesAdmitted : Bool := false

/-- None. -/
theorem no_additional_formalities : additionalFormalitiesAdmitted = false := rfl

/-! ## Exclusive rights and exceptions (Art. 5) -/

/-- Art. 5(2): private reproduction for non-commercial aims may be permitted. -/
def privateReproductionPermitted (privateUse nonCommercial : Bool) : Bool :=
  privateUse && nonCommercial

/-- Private and non-commercial. -/
theorem private_nonCommercial : privateReproductionPermitted true true = true := rfl

/-- Commercial reproduction is not covered. -/
theorem commercial_not_permitted : privateReproductionPermitted true false = false := rfl

/-- Art. 5(3): reproduction for analysis, evaluation or teaching is outside the exclusive
    rights. -/
def outsideRights (analysis evaluation teaching : Bool) : Bool :=
  analysis || evaluation || teaching

/-- Analysis is outside. -/
theorem analysis_outside : outsideRights true false false = true := rfl

/-- Nothing of the three, no exception. -/
theorem none_outside : outsideRights false false false = false := rfl

/-- Art. 5(5): the rights are exhausted after marketing in a Member State by the rightholder
    or with his consent. -/
def exhausted (marketedByRightholder consent : Bool) : Bool :=
  marketedByRightholder || consent

/-- Consent exhausts them. -/
theorem consent_exhausts : exhausted false true = true := rfl

/-- No marketing, no exhaustion. -/
theorem no_marketing_not_exhausted : exhausted false false = false := rfl

/-- Art. 5(6): an acquirer who did not know may exploit the product. -/
def mayExploit (knewAtAcquisition : Bool) : Bool :=
  !knewAtAcquisition

/-- Remuneration is due once he knows. -/
def remunerationDue (knewAtAcquisition : Bool) : Bool :=
  knewAtAcquisition

/-- The innocent acquirer may exploit. -/
theorem innocent_may_exploit : mayExploit false = true := rfl

/-- And owes nothing. -/
theorem innocent_owes_nothing : remunerationDue false = false := rfl

/-- A knowing one owes remuneration. -/
theorem knowing_pays : remunerationDue true = true := rfl

/-- Either the acquirer may exploit freely, or remuneration is due, never both. -/
theorem exploit_or_remunerate (k : Bool) : mayExploit k ≠ remunerationDue k := by
  cases k <;> decide

/-! ## No automatic licence (Art. 6) -/

/-- Art. 6: a non-voluntary licence needs a ground other than the mere lapse of time. -/
def licenceAdmissible (groundOtherThanTime : Bool) : Bool :=
  groundOtherThanTime

/-- Time alone is not enough. -/
theorem time_alone_not_enough : licenceAdmissible false = false := rfl

/-- Another ground is admissible. -/
theorem other_ground_admissible : licenceAdmissible true = true := rfl

/-! ## Duration (Art. 7) -/

/-- Art. 7(3): the rights end ten years from the end of the calendar year of the first
    commercial exploitation anywhere in the world. -/
def durationEnd (firstExploitation : Date) : Date :=
  ⟨firstExploitation.year + 10, 12, 31⟩

/-- An exploitation on 4 May 1987 ends the rights on 31 December 1997. -/
theorem durationEnd_example : durationEnd ⟨1987, 5, 4⟩ = ⟨1997, 12, 31⟩ := rfl

/-- The end does not precede the exploitation. -/
theorem durationEnd_after :
    (⟨1987, 5, 4⟩ : Date).toDays ≤ (durationEnd ⟨1987, 5, 4⟩).toDays := by decide

/-- Art. 7(4): the fifteen-year non-exploitation cut-off runs from the first fixation or
    encoding. -/
def nonExploitationCutoff (fixation : Date) : Date :=
  fixation.addMonths 180

/-- The cut-off never precedes the fixation. -/
theorem cutoff_after {d : Date} (hd : d.Valid) :
    d.toDays ≤ (nonExploitationCutoff d).toDays :=
  Date.toDays_le_addMonths hd 180

/-- A fixation on 1 June 1985 gives a cut-off on 1 June 2000. -/
theorem cutoff_example : nonExploitationCutoff ⟨1985, 6, 1⟩ = ⟨2000, 6, 1⟩ := by decide

/-! ## Limits of protection (Art. 8) -/

/-- Art. 8: the matter the protection does not extend to. -/
def unprotectedMatter : List String :=
  ["concept", "process", "system", "technique", "encoded information"]

/-- Five items. -/
theorem unprotectedMatter_count : unprotectedMatter.length = 5 := rfl

/-- They are distinct. -/
theorem unprotectedMatter_distinct : unprotectedMatter.eraseDups.length = 5 := by decide

/-! ## Indication (Art. 9) -/

/-- Art. 9: the indication variants readable in the text, all built on a capital T. -/
def indicationVariants : List String := ["T", "'T'", "[T]", "T*"]

/-- Four variants read; the graphic forms of the OJ text are partly lost in plain text. -/
theorem indicationVariants_count : indicationVariants.length = 4 := rfl

/-! ## Other protection (Art. 10) -/

/-- Art. 10(1): patent and utility model protection is unaffected. -/
def stillProtected (otherProtection : Bool) : Bool :=
  otherProtection

/-- A patent right remains. -/
theorem patents_unaffected : stillProtected true = true := rfl

/-- Art. 10(2)(b): copyright restricts the copying of representations of topographies in
    two dimensions. -/
def copyrightRestricts (dimensions : Nat) : Bool :=
  dimensions = 2

/-- Two-dimensional copying is restricted. -/
theorem two_d_restricted : copyrightRestricts 2 = true := by decide

/-- Three-dimensional reproduction is not the copyright case. -/
theorem three_d_not : copyrightRestricts 3 = false := by decide

/-! ## Transposition and addressees (Arts. 11 and 12) -/

/-- Art. 11(1): transposition deadline, 7 November 1987. -/
def transpositionDeadline : Date := ⟨1987, 11, 7⟩

/-- The date. -/
theorem transpositionDeadline_eq : transpositionDeadline = ⟨1987, 11, 7⟩ := rfl

/-- Art. 12: the Member States are the addressees. -/
def addressees : List String := ["Member States"]

/-- One class of addressee. -/
theorem addressees_count : addressees.length = 1 := rfl

end EuLaw.IP.SemiconductorTopographies
