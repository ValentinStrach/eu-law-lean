import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Finance.InsuranceDistribution
import EuLawLean.Finance.SustainableFinance

/-!
# PRIIPs Regulation (EU) No 1286/2014 (partial)

Regulation (EU) No 1286/2014 of the European Parliament and of the Council of 26 November 2014
on key information documents for packaged retail and insurance-based investment products
(PRIIPs), OJ L 352, 9.12.2014, p. 1, ELI http://data.europa.eu/eli/reg/2014/1286/oj.

## Version used

Consolidated version 02014R1286-20240109 (CELLAR), which incorporates M1 Regulation (EU)
2016/2340 (application postponed to 1 January 2018), M2 Regulation (EU) 2019/1156 (review dates
of Art. 33 set at 31 December 2019), M3 Regulation (EU) 2021/2259 (end of the UCITS exemption of
Art. 32 set at 31 December 2022) and M4 Regulation (EU) 2023/2869 (ESAP, Art. 29a), plus the
corrigendum C1 to Art. 8(5). CELLAR records no amending act later than 2023/2869, so the text as
consolidated on 9 January 2024 is the text applicable on 11 December 2026. Pending proposals
were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(1): the Regulation applies to PRIIP manufacturers and to persons advising on, or
  selling, PRIIPs; Art. 2(2)(a) to (g): it does not apply to non-life insurance products
  (Annex I to Directive 2009/138/EC), life contracts paying only on death or incapacity,
  deposits other than structured deposits, the securities of points (b) to (g), (i) and (j) of
  Art. 1(2) of Directive 2003/71/EC, pension products recognised under national law,
  officially recognised occupational pension schemes and individual pension products with a
  mandatory employer contribution and no choice of product or provider.
* Art. 3(1) and (2): the Regulation applies cumulatively with Directive 2003/71/EC and with
  Directive 2009/138/EC.
* Art. 4(1) to (3): a PRIP is an investment whose repayable amount fluctuates because of
  exposure to reference values or to assets not directly purchased; an insurance-based
  investment product offers a maturity or surrender value exposed to market fluctuations; a
  PRIIP is one or both; Art. 4(4): a manufacturer also includes an entity that changes an
  existing PRIIP; Art. 4(6): retail investor.
* Art. 5(1): the KID is drawn up and published on the manufacturer's website before the PRIIP
  is made available to retail investors; Art. 5(2): Member State option of ex ante notification.
* Art. 6(1), (2), (4) to (6): accurate, fair, clear and not misleading; stand-alone, no
  cross-reference to marketing material; at most three sides of A4-sized paper when printed;
  readable; comprehensible in black and white; branding not distracting.
* Art. 7: language of the part of the Member State where the PRIIP is distributed, or a
  language accepted by the competent authority; Art. 7(2): at least the official languages of
  the marketing documents.
* Art. 8(1) to (3): the title "Key Information Document" at the top, the explanatory statement
  directly underneath, then points (a) to (i) in that sequence, with the comprehension alert
  (b) where applicable and the fixed section titles of points (c) to (i).
* Art. 9: marketing communications do not contradict the KID and say where to get it.
* Art. 10(1): regular review and revision of the KID.
* Art. 11: civil liability of the manufacturer only where the KID is misleading, inaccurate or
  inconsistent with the binding documents or with Art. 8; the investor shows loss from
  reliance; Art. 11(5): no contractual limitation or waiver.
* Art. 12: insurance undertakings owe the obligations to the policyholder only.
* Art. 13(1): the KID is provided in good time before the retail investor is bound;
  Art. 13(3): distance derogation, (a) to (d) cumulative; Art. 13(4): successive transactions
  under standing instructions, only the first and the first after a revision.
* Art. 14(1): free of charge; Art. 14(2): paper (default face to face), durable medium or
  website; Art. 14(3): paper copy on request, and information on that right; Art. 14(4) to (6):
  conditions for a durable medium and for a website, an email address being evidence of
  regular access to the internet.
* Art. 16(2), (3) and (6): EIOPA intervention conditions, review at least every three months,
  expiry if not renewed; Art. 17(2) to (4): national intervention conditions, notification not
  less than one month before effect, in urgent cases 24 hours' notice and at most three months
  of provisional action; Art. 18(3): notice of reasons when acting contrary to an EIOPA opinion.
* Art. 19(a) to (c): complaint procedures.
* Art. 22(1): administrative sanctions, Member State opt-out for criminally sanctioned
  infringements, notification by 31 December 2016.
* Art. 24(1): the sanctioned provisions; Art. 24(2)(a) to (e): sanctions; fines of at least up
  to EUR 5 000 000 or 3 % of total annual turnover for a legal entity (consolidated turnover of
  the ultimate parent where applicable), up to EUR 700 000 for a natural person, or twice the
  profits gained or losses avoided where determinable; Art. 24(3): higher levels allowed.
* Art. 25(a) to (f): circumstances taken into account.
* Art. 29(1): publication of final decisions, delayed, anonymous or omitted where disclosure
  is disproportionate; Art. 29(4): kept online for at least five years.
* Art. 29a: from 10 January 2028 the KID goes to the ESAP collection body at publication, with
  metadata (names, LEI and size for legal persons, type, personal data); collection bodies
  designated by 9 January 2028.
* Art. 30(5): objection period of three months, extendable by three; Art. 31: two months for
  unchanged RTS, extendable by one.
* Art. 32(1) and (2): UCITS management and investment companies and persons advising on or
  selling UCITS units (and non-UCITS funds under the UCITS key investor information rules) are
  exempt until 31 December 2022 (date as substituted by Regulation (EU) 2021/2259).
* Art. 33(1): review by 31 December 2019.
* Art. 34: entry into force on the twentieth day following publication (OJ of 9 December
  2014), application from 1 January 2018.

## Case law

* C-18/24 (Novis, judgment of 22 January 2026), read in this run: the Art. 155 Solvency II
  cooperation procedure applies when a host supervisor finds that an insurer operating through a
  branch or under the freedom to provide services does not comply with Regulation 1286/2014
  (ruling 1, relying on Art. 3(2)); the host supervisor may nevertheless impose penalties
  directly, provided they do not penalise non-compliance with authorisation conditions and do
  not deprive the insurer of its right to pursue business there (ruling 2).

## Assumptions

* Art. 2(2): each product carries one category; a structured deposit stays in scope; for
  insurance products the categories of Art. 2(2)(a), (b), (e), (f) and (g) are those of
  Art. 2(1)(17)(a) to (e) of Directive 2016/97, so the IDD product type is reused.
* Art. 8(3)(b): "where applicable" is left as an input; the criteria are in Delegated
  Regulation 2017/653, not read in this run.
* Art. 8(3)(c)(ii): a product "targets specific environmental or social objectives" when it is
  an Art. 9 product under the SFDR (`SustainableFinance.SFDR.classify`); this link is a reading.
* Art. 13(1): dates at day granularity; provision on the day the investor is bound is accepted
  if the qualitative "good time" input holds.
* Art. 14(6) is read as the test of appropriateness (email address or evidence of regular
  internet access); other evidence is not modelled.
* Art. 24(2)(e): the alternatives "or" are read as giving the higher of the amounts as the
  minimum maximum fine; the text does not say "whichever is higher". The fixed amounts are in
  euro; the national currency value on 30 December 2014 is not modelled.
* Art. 29(1): the options (a), (b), (c) are applied in that order of preference, (c) only where
  (a) and (b) are insufficient.
* Art. 32(1): the exemption is read as applying in respect of the UCITS units (and Art. 32(2)
  funds) concerned.
-/

namespace EuLaw.Finance.PRIIPs

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (Language)

/-- Art. 24(2)(e): amounts in euro cents. -/
def eur (n : Nat) : Nat := n * 100

/-! ## Dates (Arts. 22, 29a, 32, 33, 34) -/

/-- Art. 34: publication in the Official Journal (OJ L 352, 9.12.2014). -/
def published : Date := ⟨2014, 12, 9⟩

/-- Art. 34, first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 34: the Regulation entered into force on 29 December 2014. -/
theorem inForce_eq : inForce = ⟨2014, 12, 29⟩ := by decide

/-- Art. 34, second paragraph (as amended by Regulation (EU) 2016/2340): application from
    1 January 2018. -/
def application : Date := ⟨2018, 1, 1⟩

/-- Art. 22(1), third subparagraph: notification of the sanction rules by 31 December 2016. -/
def sanctionRulesNotification : Date := ⟨2016, 12, 31⟩

/-- Art. 33(1), (2) and (4): review, assessment and market survey by 31 December 2019. -/
def reviewDeadline : Date := ⟨2019, 12, 31⟩

/-- Art. 32(1) (date substituted by Regulation (EU) 2021/2259): end of the UCITS exemption. -/
def ucitsExemptionEnd : Date := ⟨2022, 12, 31⟩

/-- Art. 29a(1) and (4): ESAP submission from 10 January 2028. -/
def esapFrom : Date := ⟨2028, 1, 10⟩

/-- Art. 29a(3): collection bodies designated by 9 January 2028. -/
def collectionBodyDesignation : Date := ⟨2028, 1, 9⟩

/-- Art. 29a: the ESAP date is the one used for the SFDR (both inserted by the ESAP omnibus
    Regulation 2023/2869). -/
theorem esapFrom_eq_sfdr : esapFrom = EuLaw.Finance.SustainableFinance.SFDR.esapFrom := rfl

/-- Art. 29a(3) and (1): collection bodies are designated the day before submission starts. -/
theorem designation_before_esap : collectionBodyDesignation < esapFrom := by decide

/-- Arts. 34 and 32: the dates are in order: entry into force, application, end of the UCITS
    exemption, ESAP. -/
theorem dates_in_order :
    inForce < application ∧ application < ucitsExemptionEnd ∧ ucitsExemptionEnd < esapFrom := by
  decide

/-! ## Scope and definitions (Arts. 2 to 4) -/

/-- Art. 2(2): category of a product for the scope exclusions; `other` is any other product. -/
inductive Category where
  /-- Art. 2(2)(a): non-life insurance products (Annex I to Directive 2009/138/EC). -/
  | nonLifeInsurance
  /-- Art. 2(2)(b): life contracts paying only on death or incapacity. -/
  | deathOrIncapacityOnly
  /-- Art. 2(2)(c): a deposit; `structured` for a structured deposit (point (43) of Art. 4(1)
      of Directive 2014/65/EU). -/
  | deposit (structured : Bool)
  /-- Art. 2(2)(d): securities of points (b) to (g), (i) and (j) of Art. 1(2) of Directive
      2003/71/EC. -/
  | prospectusExemptSecurity
  /-- Art. 2(2)(e): pension products recognised under national law. -/
  | recognisedPension
  /-- Art. 2(2)(f): officially recognised occupational pension schemes. -/
  | occupationalPension
  /-- Art. 2(2)(g): individual pension products with a mandatory employer contribution and no
      choice of product or provider. -/
  | mandatoryEmployerPension
  /-- Any other product. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(2): the category is excluded from the Regulation. -/
def Category.excluded : Category → Bool
  | .deposit structured => !structured
  | .other => false
  | _ => true

/-- Art. 4(1) to (3): the features of a product relevant for the definitions. -/
structure Product where
  /-- Art. 2(2): its category. -/
  category : Category
  /-- Art. 4(1): the amount repayable fluctuates because of exposure to reference values or to
      assets not directly purchased by the retail investor. -/
  repaymentFluctuates : Bool
  /-- Art. 4(2): it is an insurance product. -/
  insurance : Bool
  /-- Art. 4(2): it offers a maturity or surrender value. -/
  maturityOrSurrenderValue : Bool
  /-- Art. 4(2): that value is wholly or partially exposed to market fluctuations. -/
  marketExposed : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): a packaged retail investment product (PRIP). -/
def Product.isPRIP (p : Product) : Bool := p.repaymentFluctuates

/-- Art. 4(2): an insurance-based investment product. -/
def Product.isIBIP (p : Product) : Bool :=
  p.insurance && p.maturityOrSurrenderValue && p.marketExposed

/-- Art. 4(3): a PRIIP is a PRIP, an insurance-based investment product, or both. -/
def Product.isPRIIP (p : Product) : Bool := p.isPRIP || p.isIBIP

/-- Arts. 2 and 4(3): the product is a PRIIP not excluded by Art. 2(2). -/
def Product.inScope (p : Product) : Bool := p.isPRIIP && !p.category.excluded

/-- Art. 2(2)(c): a structured deposit whose return depends on an index is in scope, a plain
    deposit never is. -/
theorem deposits (r i m e : Bool) :
    (Product.mk (.deposit false) r i m e).inScope = false ∧
      (Product.mk (.deposit true) true false false false).inScope = true := by
  constructor
  · simp [Product.inScope, Category.excluded]
  · decide

/-- Art. 2(2): an excluded category is never in scope, whatever its features. -/
theorem excluded_not_inScope (p : Product) (h : p.category.excluded = true) :
    p.inScope = false := by
  simp [Product.inScope, h]

/-- Art. 4(3): a product that is neither a PRIP nor an IBIP is out of scope. -/
theorem not_priip_not_inScope (p : Product) (h : p.isPRIIP = false) : p.inScope = false := by
  simp [Product.inScope, h]

/-- Arts. 2(2) and 4(2): the category of an insurance product under Directive 2016/97
    Art. 2(1)(17). -/
def ofIddCategory : EuLaw.Finance.InsuranceDistribution.ProductClass → Category
  | .nonLife => .nonLifeInsurance
  | .deathOrIncapacityOnly => .deathOrIncapacityOnly
  | .recognisedPension => .recognisedPension
  | .occupationalPension => .occupationalPension
  | .mandatoryEmployerPension => .mandatoryEmployerPension
  | .other => .other

/-- Art. 4(2): an insurance product described as in Directive 2016/97. -/
def ofIdd (q : EuLaw.Finance.InsuranceDistribution.Product) : Product :=
  { category := ofIddCategory q.cls, repaymentFluctuates := false, insurance := true,
    maturityOrSurrenderValue := q.maturityOrSurrenderValue, marketExposed := q.marketExposed }

/-- Arts. 2(2) and 4(2): an insurance product is in the scope of this Regulation exactly when it
    is an insurance-based investment product under Art. 2(1)(17) of Directive 2016/97. -/
theorem ofIdd_inScope (q : EuLaw.Finance.InsuranceDistribution.Product) :
    (ofIdd q).inScope = q.isIbip := by
  cases q with
  | mk c a b => cases c <;> cases a <;> cases b <;> rfl

/-- Art. 4(4): who is a PRIIP manufacturer. -/
def isManufacturer (manufactures changesExisting : Bool) : Bool := manufactures || changesExisting

/-- Art. 4(6): retail investor: a MiFID retail client, or an insurance customer who would not
    be a MiFID professional client. -/
def isRetailInvestor (mifidRetailClient insuranceCustomer wouldBeProfessional : Bool) : Bool :=
  mifidRetailClient || (insuranceCustomer && !wouldBeProfessional)

/-- Art. 3(1) and (2): this Regulation and the Prospectus or Solvency II Directive both apply;
    the result lists the regimes applying to a manufacturer of an in-scope PRIIP. -/
def cumulativeRegimes (prospectus solvency : Bool) : List String :=
  ["Regulation (EU) No 1286/2014"] ++ (if prospectus then ["Directive 2003/71/EC"] else []) ++
    (if solvency then ["Directive 2009/138/EC"] else [])

/-! ## Who is subject, and when (Arts. 2(1), 32 and 34) -/

/-- Art. 2(1): roles of the persons subject to the Regulation. -/
inductive Role where
  /-- Art. 4(4): a PRIIP manufacturer. -/
  | manufacturer
  /-- Arts. 2(1) and 4(5): a person advising on, or selling, a PRIIP. -/
  | adviserOrSeller
  deriving DecidableEq, Repr

/-- Art. 32: the business concerned by an obligation. -/
structure Business where
  /-- Art. 32(1): a UCITS management company or investment company, or a person advising on or
      selling units of UCITS, in respect of those units. -/
  ucitsUnits : Bool
  /-- Art. 32(2): units of a non-UCITS fund to which the Member State applies the UCITS key
      investor information rules (Arts. 78 to 81 of Directive 2009/65/EC). -/
  nonUcitsUnderKiiRules : Bool
  deriving DecidableEq, Repr

/-- Art. 32(1) and (2): the transitional exemption applies on date `d`. -/
def ucitsExempt (b : Business) (d : Date) : Bool :=
  (b.ucitsUnits || b.nonUcitsUnderKiiRules) && decide (d ≤ ucitsExemptionEnd)

/-- Arts. 2, 32 and 34: the obligations of the Regulation apply to the product and business on
    date `d`. -/
def obligationsApply (p : Product) (b : Business) (d : Date) : Bool :=
  p.inScope && decide (application ≤ d) && !ucitsExempt b d

/-- Art. 32(1): from 1 January 2023 no UCITS exemption applies any more. -/
theorem ucits_exemption_over (b : Business) (d : Date) (h : (⟨2023, 1, 1⟩ : Date) ≤ d) :
    ucitsExempt b d = false := by
  have e : (⟨2023, 1, 1⟩ : Date).toDays = ucitsExemptionEnd.toDays + 1 := by decide
  have h' : (⟨2023, 1, 1⟩ : Date).toDays ≤ d.toDays := h
  have hn : ¬ (d ≤ ucitsExemptionEnd) := fun h2 => by
    have h3 : d.toDays ≤ ucitsExemptionEnd.toDays := h2
    omega
  simp [ucitsExempt, hn]

/-- Arts. 32 and 34: from 1 January 2023 an in-scope PRIIP is subject, whoever sells it. -/
theorem subject_from_2023 (p : Product) (b : Business) (d : Date) (hp : p.inScope = true)
    (h : (⟨2023, 1, 1⟩ : Date) ≤ d) : obligationsApply p b d = true := by
  have e : application.toDays ≤ (⟨2023, 1, 1⟩ : Date).toDays := by decide
  have h' : (⟨2023, 1, 1⟩ : Date).toDays ≤ d.toDays := h
  have ha : application ≤ d := by
    show application.toDays ≤ d.toDays
    omega
  simp [obligationsApply, hp, ha, ucits_exemption_over b d h]

/-- Art. 32(1): on 31 December 2022 a UCITS management company was still exempt. -/
theorem ucits_exempt_last_day : ucitsExempt ⟨true, false⟩ ⟨2022, 12, 31⟩ = true := by decide

/-! ## Drawing up the KID (Arts. 5 to 8) -/

/-- Art. 5(1): the PRIIP may be made available to retail investors only once the KID has been
    drawn up and published on the manufacturer's website. -/
def mayMakeAvailable (kidDrawnUp publishedOnWebsite : Bool) : Bool :=
  kidDrawnUp && publishedOnWebsite

/-- Art. 5(2): ex ante notification of the KID is required only where the Member State of
    marketing has used the option. -/
def exAnteNotificationRequired (memberStateOption : Bool) : Bool := memberStateOption

/-- Art. 6(4): maximum of three sides of A4-sized paper when printed. -/
def maxSides : Nat := 3

/-- Art. 8(1) to (3): the elements of the KID, in the order of the Article. -/
inductive Element where
  /-- Art. 8(1): the title "Key Information Document". -/
  | title
  /-- Art. 8(2): the explanatory statement. -/
  | statement
  /-- Art. 8(3)(a): name, manufacturer, competent authority, date of the document. -/
  | header
  /-- Art. 8(3)(b): the comprehension alert, where applicable. -/
  | comprehensionAlert
  /-- Art. 8(3)(c): "What is this product?". -/
  | whatIsThisProduct
  /-- Art. 8(3)(d): "What are the risks and what could I get in return?". -/
  | risksAndReturn
  /-- Art. 8(3)(e): "What happens if [manufacturer] is unable to pay out?". -/
  | unableToPayOut
  /-- Art. 8(3)(f): "What are the costs?". -/
  | costs
  /-- Art. 8(3)(g): "How long should I hold it and can I take money out early?". -/
  | holdingPeriod
  /-- Art. 8(3)(h): "How can I complain?". -/
  | complaints
  /-- Art. 8(3)(i): "Other relevant information". -/
  | otherInformation
  deriving DecidableEq, Repr

/-- Art. 8(1), second subparagraph: the sequence laid down in Art. 8(2) and (3); the
    comprehension alert only where applicable (Art. 8(3)(b)). -/
def requiredSequence (alert : Bool) : List Element :=
  [.title, .statement, .header] ++ (if alert then [.comprehensionAlert] else []) ++
    [.whatIsThisProduct, .risksAndReturn, .unableToPayOut, .costs, .holdingPeriod, .complaints,
     .otherInformation]

/-- Art. 8(1) to (3): the fixed wording of the title, statement, alert and section titles;
    `manufacturer` fills the title of point (e). -/
def Element.text (manufacturer : String) : Element → Option String
  | .title => some "Key Information Document"
  | .statement => some ("This document provides you with key information about this " ++
      "investment product. It is not marketing material. The information is required by law " ++
      "to help you understand the nature, risks, costs, potential gains and losses of this " ++
      "product and to help you compare it with other products.")
  | .header => none
  | .comprehensionAlert =>
      some "You are about to purchase a product that is not simple and may be difficult to understand."
  | .whatIsThisProduct => some "What is this product?"
  | .risksAndReturn => some "What are the risks and what could I get in return?"
  | .unableToPayOut => some s!"What happens if {manufacturer} is unable to pay out?"
  | .costs => some "What are the costs?"
  | .holdingPeriod => some "How long should I hold it and can I take money out early?"
  | .complaints => some "How can I complain?"
  | .otherInformation => some "Other relevant information"

/-- Art. 8(1): the title appears first and the explanatory statement directly underneath it. -/
theorem sequence_starts (a : Bool) : (requiredSequence a).take 2 = [.title, .statement] := by
  cases a <;> rfl

/-- Art. 8(3): eleven elements with the comprehension alert, ten without. -/
theorem sequence_length (a : Bool) :
    (requiredSequence a).length = if a then 11 else 10 := by
  cases a <;> rfl

/-- Art. 8(3)(b): the alert is in the sequence exactly when it applies. -/
theorem alert_iff (a : Bool) :
    (requiredSequence a).contains .comprehensionAlert = a := by
  cases a <;> rfl

/-- Arts. 6 and 8: a key information document as drawn up. -/
structure Kid where
  /-- Art. 6(4): number of sides of A4-sized paper when printed. -/
  sides : Nat
  /-- Art. 8(1) to (3): its elements in the order they appear. -/
  elements : List Element
  /-- Art. 6(1): accurate, fair, clear, not misleading and consistent with the binding
      documents. -/
  accurateFairClear : Bool
  /-- Art. 6(2): stand-alone, clearly separate from marketing materials. -/
  standalone : Bool
  /-- Art. 6(2): contains cross-references to marketing material. -/
  marketingCrossReferences : Bool
  /-- Art. 6(4)(a) to (c): readable, focused and clearly expressed. -/
  readable : Bool
  /-- Art. 6(5): colours do not diminish comprehensibility in black and white. -/
  blackAndWhiteComprehensible : Bool
  /-- Art. 6(6): branding or logo does not distract or obscure. -/
  brandingUnobtrusive : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1), (2), (4) to (6): the form requirements. -/
def Kid.formOk (k : Kid) : Bool :=
  decide (k.sides ≤ maxSides) && k.accurateFairClear && k.standalone &&
    !k.marketingCrossReferences && k.readable && k.blackAndWhiteComprehensible &&
    k.brandingUnobtrusive

/-- Art. 8(1) to (3): the elements are exactly those required, in the required sequence. -/
def Kid.sequenceOk (k : Kid) (alert : Bool) : Bool := k.elements == requiredSequence alert

/-- Arts. 6 and 8: the KID complies with the form and sequence requirements. -/
def Kid.compliant (k : Kid) (alert : Bool) : Bool := k.formOk && k.sequenceOk alert

/-- Art. 6(4): a four-sided KID never complies, whatever its content. -/
theorem four_sides_fail (k : Kid) (h : 3 < k.sides) (a : Bool) : k.compliant a = false := by
  have : decide (k.sides ≤ maxSides) = false := decide_eq_false (by unfold maxSides; omega)
  simp [Kid.compliant, Kid.formOk, this]

/-- Art. 8(3)(c): content of the section "What is this product?". -/
structure WhatIsIt where
  /-- Art. 8(3)(c)(i): type of the PRIIP. -/
  typeGiven : Bool
  /-- Art. 8(3)(c)(ii): objectives, means, underlying instruments, markets, how the return is
      determined. -/
  objectivesGiven : Bool
  /-- Art. 8(3)(c)(ii): the specific environmental or social objectives targeted. -/
  esObjectivesGiven : Bool
  /-- Art. 8(3)(c)(iii): the intended type of retail investor. -/
  targetInvestorGiven : Bool
  /-- Art. 8(3)(c)(iv): details of the insurance benefits and their triggers. -/
  insuranceBenefitsGiven : Bool
  /-- Art. 8(3)(c)(v): the term of the PRIIP. -/
  termGiven : Bool
  deriving DecidableEq, Repr

/-- Art. 8(3)(c)(ii): read as an Art. 9 SFDR product (see Assumptions). -/
def targetsEsObjectives (p : EuLaw.Finance.SustainableFinance.SFDR.Product) : Bool :=
  EuLaw.Finance.SustainableFinance.SFDR.classify p == .art9

/-- Art. 8(3)(c)(i) to (v): the section is complete; (ii) environmental or social objectives
    only where targeted, (iv) only where the PRIIP offers insurance benefits, (v) only if the
    term is known. -/
def WhatIsIt.complete (w : WhatIsIt) (esTargeted insuranceBenefits termKnown : Bool) : Bool :=
  w.typeGiven && w.objectivesGiven && (!esTargeted || w.esObjectivesGiven) &&
    w.targetInvestorGiven && (!insuranceBenefits || w.insuranceBenefitsGiven) &&
    (!termKnown || w.termGiven)

/-- Art. 8(3)(c): the more conditions apply, the more must be given (monotonicity in the
    insurance-benefit condition). -/
theorem whatIsIt_mono (w : WhatIsIt) (e t : Bool)
    (h : w.complete e true t = true) : w.complete e false t = true := by
  cases e <;> cases t <;> simp_all [WhatIsIt.complete]

/-- Art. 8(3)(d): content of the section on risks and return. -/
structure RiskSection where
  /-- Art. 8(3)(d)(i): summary risk indicator with narrative explanations. -/
  summaryRiskIndicator : Bool
  /-- Art. 8(3)(d)(ii): possible maximum loss, total loss, additional commitments. -/
  maximumLoss : Bool
  /-- Art. 8(3)(d)(ii), third indent: capital protection details. -/
  capitalProtection : Bool
  /-- Art. 8(3)(d)(iii): performance scenarios and assumptions. -/
  performanceScenarios : Bool
  /-- Art. 8(3)(d)(iv): conditions for returns or built-in performance caps. -/
  returnConditions : Bool
  /-- Art. 8(3)(d)(v): statement on the tax legislation of the home Member State. -/
  taxStatement : Bool
  deriving DecidableEq, Repr

/-- Art. 8(3)(d)(i) to (v): the section is complete; capital protection and return conditions
    only where applicable. -/
def RiskSection.complete (r : RiskSection) (protectedCapital capsOrConditions : Bool) : Bool :=
  r.summaryRiskIndicator && r.maximumLoss && (!protectedCapital || r.capitalProtection) &&
    r.performanceScenarios && (!capsOrConditions || r.returnConditions) && r.taxStatement

/-- Art. 7(1) and (2): the KID's languages `kid`, the official languages `official` used where
    the PRIIP is distributed, those accepted by the competent authority `accepted`, and the
    official languages of the marketing documents `marketing`. -/
def languageOk (kid official accepted marketing : List Language) : Bool :=
  kid.any (fun l => official.contains l || accepted.contains l) &&
    marketing.all (fun l => !official.contains l || kid.contains l)

/-- Art. 7(2): marketing in an official language without a KID in that language fails. -/
theorem marketing_language_needed :
    languageOk [.en] [.de, .fr, .it] [.en] [.de] = false := by decide

/-! ## Marketing, review, liability (Arts. 9 to 12) -/

/-- Art. 9: a marketing communication containing specific information on the PRIIP. -/
structure Marketing where
  /-- Art. 9: contains a statement contradicting the KID. -/
  contradictsKid : Bool
  /-- Art. 9: diminishes the significance of the KID. -/
  diminishesKid : Bool
  /-- Art. 9: indicates that a KID is available and how and where to obtain it, including the
      manufacturer's website. -/
  saysWhereToGetKid : Bool
  deriving DecidableEq, Repr

/-- Art. 9: the marketing communication complies. -/
def Marketing.ok (m : Marketing) : Bool :=
  !m.contradictsKid && !m.diminishesKid && m.saysWhereToGetKid

/-- Art. 10(1): the KID must be revised where the review shows changes are needed. -/
def mustRevise (reviewShowsChanges : Bool) : Bool := reviewShowsChanges

/-- Art. 11: a civil liability claim against the PRIIP manufacturer. -/
structure Claim where
  /-- Art. 11(1): the KID is misleading. -/
  misleading : Bool
  /-- Art. 11(1): the KID is inaccurate. -/
  inaccurate : Bool
  /-- Art. 11(1): inconsistent with the binding pre-contractual and contractual documents. -/
  inconsistent : Bool
  /-- Art. 11(1): inconsistent with the requirements of Art. 8. -/
  breachesArt8 : Bool
  /-- Art. 11(2): the investor demonstrates loss from reliance on the KID when investing. -/
  lossFromReliance : Bool
  /-- Art. 11(5): a contractual clause purports to limit or waive liability. -/
  contractualWaiver : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1), (2) and (5): the manufacturer is liable under Art. 11. -/
def Claim.liable (c : Claim) : Bool :=
  (c.misleading || c.inaccurate || c.inconsistent || c.breachesArt8) && c.lossFromReliance

/-- Art. 11(1): no liability solely on the basis of a correct KID. -/
theorem no_liability_correct_kid (c : Claim) (h1 : c.misleading = false)
    (h2 : c.inaccurate = false) (h3 : c.inconsistent = false) (h4 : c.breachesArt8 = false) :
    c.liable = false := by
  simp [Claim.liable, h1, h2, h3, h4]

/-- Art. 11(5): a contractual waiver does not change the outcome. -/
theorem waiver_irrelevant (c : Claim) :
    ({ c with contractualWaiver := true } : Claim).liable =
      ({ c with contractualWaiver := false } : Claim).liable := rfl

/-- Art. 12: parties to an insurance contract. -/
inductive InsuranceParty where
  /-- The policyholder. -/
  | policyholder
  /-- A beneficiary of the insurance contract. -/
  | beneficiary
  deriving DecidableEq, Repr

/-- Art. 12: the insurance undertaking's obligations are owed only to the policyholder. -/
def owedTo : InsuranceParty → Bool
  | .policyholder => true
  | .beneficiary => false

/-! ## Provision of the KID (Arts. 13 and 14) -/

/-- Art. 13(3)(a) to (d): the distance derogation. -/
structure DistanceDerogation where
  /-- Art. 13(3)(a): the investor, on own initiative, contacts the seller and concludes at a
      distance. -/
  investorInitiativeAtDistance : Bool
  /-- Art. 13(3)(b): provision before conclusion is not possible. -/
  priorProvisionImpossible : Bool
  /-- Art. 13(3)(c): the investor was told so and that the transaction may be delayed. -/
  informedOfDelayOption : Bool
  /-- Art. 13(3)(d): the investor consents to receiving the KID after conclusion. -/
  consents : Bool
  deriving DecidableEq, Repr

/-- Art. 13(3): all four conditions are met. -/
def DistanceDerogation.applies (d : DistanceDerogation) : Bool :=
  d.investorInitiativeAtDistance && d.priorProvisionImpossible && d.informedOfDelayOption &&
    d.consents

/-- Art. 13(3): no derogation. -/
def noDerogation : DistanceDerogation := ⟨false, false, false, false⟩

/-- Art. 13(1) and (3): provision on `provided` (or never) is timely, the investor being bound
    on `bound`; `goodTime` is the qualitative requirement of Art. 13(1); `withoutUndueDelay`
    that of Art. 13(3) for provision after conclusion. -/
def timelyProvision (provided : Option Date) (bound : Date) (goodTime : Bool)
    (der : DistanceDerogation) (withoutUndueDelay : Bool) : Bool :=
  match provided with
  | none => false
  | some p => (decide (p ≤ bound) && goodTime) || (der.applies && withoutUndueDelay)

/-- Art. 13(1): without the derogation, a KID provided after the investor is bound is late. -/
theorem late_without_derogation (p bound : Date) (h : bound < p) (g u : Bool) :
    timelyProvision (some p) bound g noDerogation u = false := by
  have : ¬ (p ≤ bound) := fun h2 => by
    have a : bound.toDays < p.toDays := h
    have b : p.toDays ≤ bound.toDays := h2
    omega
  simp [timelyProvision, this, DistanceDerogation.applies, noDerogation]

/-- Art. 13(1): never providing the KID is never compliant. -/
theorem never_provided (bound : Date) (g u : Bool) (d : DistanceDerogation) :
    timelyProvision none bound g d u = false := rfl

/-- Art. 13(4): under standing instructions given before the first transaction, the KID is
    due only for transaction `index` 0 and the first after a revision under Art. 10. -/
def kidRequiredFor (standingInstructions : Bool) (index : Nat) (firstAfterRevision : Bool) :
    Bool :=
  !standingInstructions || index == 0 || firstAfterRevision

/-- Art. 13(4): the first transaction always needs the KID. -/
theorem first_transaction_needs_kid (s r : Bool) : kidRequiredFor s 0 r = true := by
  cases s <;> cases r <;> rfl

/-- Art. 14(2): the medium of provision. -/
inductive Medium where
  /-- Art. 14(2)(a): paper. -/
  | paper
  /-- Art. 14(2)(b): a durable medium other than paper. -/
  | durable
  /-- Art. 14(2)(c): a website. -/
  | website
  deriving DecidableEq, Repr

/-- Art. 14: the circumstances of provision. -/
structure Delivery where
  /-- Art. 14(2): the medium used. -/
  medium : Medium
  /-- Art. 14(1): free of charge. -/
  freeOfCharge : Bool
  /-- Art. 14(2)(a): the PRIIP is offered face to face. -/
  faceToFace : Bool
  /-- Art. 14(2)(a): the investor requested a medium other than paper. -/
  investorRequestedOther : Bool
  /-- Art. 14(6): the investor provided an email address for the business. -/
  emailProvided : Bool
  /-- Art. 14(6): other evidence of regular access to the internet. -/
  regularInternetEvidence : Bool
  /-- Art. 14(4)(b) and (5)(b): choice offered against paper, and chosen in an evidenced way. -/
  evidencedChoice : Bool
  /-- Art. 14(5)(c): notified of the website address and the place of the KID. -/
  addressNotified : Bool
  /-- Art. 14(5)(d): the KID remains accessible and downloadable as long as needed. -/
  accessibleDownloadable : Bool
  /-- Art. 14(3): informed of the right to a free paper copy. -/
  informedOfPaperRight : Bool
  deriving DecidableEq, Repr

/-- Art. 14(4)(a), (5)(a) and (6): provision other than on paper is appropriate. -/
def Delivery.appropriate (d : Delivery) : Bool := d.emailProvided || d.regularInternetEvidence

/-- Art. 14(2) to (5): the medium used is allowed. -/
def Delivery.mediumOk (d : Delivery) : Bool :=
  match d.medium with
  | .paper => true
  | .durable => d.appropriate && d.evidencedChoice && (!d.faceToFace || d.investorRequestedOther)
  | .website => d.appropriate && d.evidencedChoice && d.addressNotified &&
      d.accessibleDownloadable && (!d.faceToFace || d.investorRequestedOther)

/-- Art. 14: the provision complies (free, allowed medium, paper-copy information). -/
def Delivery.compliant (d : Delivery) : Bool :=
  d.freeOfCharge && d.mediumOk && (d.medium == .paper || d.informedOfPaperRight)

/-- Art. 14(5): a website delivery that is allowed would also be allowed on a durable medium. -/
theorem website_implies_durable (d : Delivery) (h : d.medium = .website)
    (ok : d.mediumOk = true) : ({ d with medium := .durable } : Delivery).mediumOk = true := by
  simp only [Delivery.mediumOk, h] at ok
  simp only [Delivery.mediumOk]
  simp only [Bool.and_eq_true] at ok ⊢
  exact ⟨⟨ok.1.1.1.1, ok.1.1.1.2⟩, ok.2⟩

/-- Art. 14(1): a charged KID never complies. -/
theorem charged_fails (d : Delivery) (h : d.freeOfCharge = false) : d.compliant = false := by
  simp [Delivery.compliant, h]

/-! ## Product intervention (Arts. 16 to 18) -/

/-- Art. 16(2) and (3): an EIOPA intervention. -/
structure EiopaMeasure where
  /-- Art. 16(2)(a): significant investor protection concern or threat. -/
  significantConcern : Bool
  /-- Art. 16(2)(b): Union requirements do not address the threat. -/
  unionLawInsufficient : Bool
  /-- Art. 16(2)(c): competent authorities have not acted adequately. -/
  nationalActionInadequate : Bool
  /-- Art. 16(3)(a): no disproportionate detrimental effect. -/
  proportionate : Bool
  /-- Art. 16(3)(b): no risk of regulatory arbitrage. -/
  noArbitrage : Bool
  deriving DecidableEq, Repr

/-- Art. 16(2) and (3): EIOPA may impose the measure. -/
def EiopaMeasure.lawful (m : EiopaMeasure) : Bool :=
  m.significantConcern && m.unionLawInsufficient && m.nationalActionInadequate &&
    m.proportionate && m.noArbitrage

/-- Art. 16(6): an EIOPA measure reviewed or renewed on `lastRenewal` expires three months
    later if not renewed. -/
def eiopaExpiry (lastRenewal : Date) : Date := lastRenewal.addMonths 3

/-- Art. 17(2): a national intervention. -/
structure NationalMeasure where
  /-- Art. 17(2)(a): significant concern or threat in at least one Member State. -/
  significantConcern : Bool
  /-- Art. 17(2)(b): Union law and better supervision do not sufficiently address it. -/
  unionLawInsufficient : Bool
  /-- Art. 17(2)(c): proportionate. -/
  proportionate : Bool
  /-- Art. 17(2)(d): affected authorities properly consulted. -/
  consulted : Bool
  /-- Art. 17(2)(e): no discriminatory effect. -/
  nonDiscriminatory : Bool
  deriving DecidableEq, Repr

/-- Art. 17(2): the conditions are met. -/
def NationalMeasure.conditionsMet (m : NationalMeasure) : Bool :=
  m.significantConcern && m.unionLawInsufficient && m.proportionate && m.consulted &&
    m.nonDiscriminatory

/-- Art. 17(3): notification not less than one month before the measure takes effect. -/
def noticeOk (notified effect : Date) : Bool := decide (notified.addMonths 1 ≤ effect)

/-- Art. 17(4): urgent provisional action, with notice in hours before effect; the one-month
    period must be shown to be inadequate. -/
def urgentNoticeOk (noticeHours : Nat) (oneMonthInadequate : Bool) : Bool :=
  decide (24 ≤ noticeHours) && oneMonthInadequate

/-- Art. 17(4): provisional action lasts at most three months from taking effect. -/
def provisionalEnd (effect : Date) : Date := effect.addMonths 3

/-- Art. 17(3): a later effective date never makes a timely notification late. -/
theorem noticeOk_mono (n : Date) {e₁ e₂ : Date} (h : e₁ ≤ e₂) (ok : noticeOk n e₁ = true) :
    noticeOk n e₂ = true := by
  simp only [noticeOk, decide_eq_true_eq] at ok ⊢
  have a : (n.addMonths 1).toDays ≤ e₁.toDays := ok
  have b : e₁.toDays ≤ e₂.toDays := h
  show (n.addMonths 1).toDays ≤ e₂.toDays
  omega

/-- Art. 18(3): acting contrary to an EIOPA opinion requires an immediate notice of reasons. -/
def mustPublishReasons (contraryToOpinion : Bool) : Bool := contraryToOpinion

/-! ## Complaints (Art. 19) -/

/-- Art. 19(a) to (c): complaint arrangements of the manufacturer and the seller. -/
def complaintsOk (effectiveSubmission substantiveTimelyReply crossBorderRedress : Bool) : Bool :=
  effectiveSubmission && substantiveTimelyReply && crossBorderRedress

/-! ## Administrative sanctions (Arts. 22 to 29) -/

/-- Art. 22(1), second subparagraph: administrative sanction rules are required unless the
    infringement is criminally sanctioned and the Member State opts out. -/
def adminRulesRequired (criminallySanctioned memberStateOptOut : Bool) : Bool :=
  !(criminallySanctioned && memberStateOptOut)

/-- Art. 23(a) to (d): ways of exercising sanctioning powers. -/
inductive SanctionWay where
  | directly
  | withOtherAuthorities
  | byDelegation
  | byApplicationToCourts
  deriving DecidableEq, Repr

/-- Art. 24(1): provisions of the Regulation, sanctioned under Art. 24 or not. -/
inductive Infringed where
  | art5_1 | art5_2 | art6 | art7 | art8_1to3 | art9 | art10_1 | art11 | art12
  | art13_1 | art13_2 | art13_3 | art13_4 | art14 | art19
  deriving DecidableEq, Repr

/-- Art. 24(1): the infringement falls under Art. 24. -/
def Infringed.sanctionable : Infringed → Bool
  | .art5_2 | .art11 | .art12 | .art13_2 => false
  | _ => true

/-- Art. 24(2)(a) to (e): sanctions and measures. -/
inductive Sanction where
  /-- Art. 24(2)(a): prohibition of marketing. -/
  | prohibitMarketing
  /-- Art. 24(2)(b): suspension of marketing. -/
  | suspendMarketing
  /-- Art. 24(2)(c): public warning. -/
  | publicWarning
  /-- Art. 24(2)(d): prohibition of a non-compliant KID and publication of a new version. -/
  | prohibitKid
  /-- Art. 24(2)(e): administrative fine. -/
  | fine
  deriving DecidableEq, Repr

/-- Art. 24(2)(d): applies only to breaches of Arts. 6, 7, 8 or 10. -/
def Sanction.available (s : Sanction) (i : Infringed) : Bool :=
  i.sanctionable &&
    match s with
    | .prohibitKid => [Infringed.art6, .art7, .art8_1to3, .art10_1].contains i
    | _ => true

/-- Art. 24(2)(e)(i): EUR 5 000 000 for a legal entity. -/
def legalEntityFixed : Nat := eur 5000000

/-- Art. 24(2)(e)(ii): EUR 700 000 for a natural person. -/
def naturalPersonFixed : Nat := eur 700000

/-- Art. 24(2)(e)(i): 3 % of total annual turnover, in basis points. -/
def turnoverBp : Nat := 300

/-- Art. 24(2)(e): twice the profits gained or losses avoided, where determinable. -/
def twiceBenefit : Option Nat → Nat
  | some b => 2 * b
  | none => 0

/-- Art. 24(2), second subparagraph: the relevant turnover is that of the ultimate parent's
    consolidated statements where the entity belongs to such a group. -/
def relevantTurnover (own : Nat) (ultimateParentConsolidated : Option Nat) : Nat :=
  ultimateParentConsolidated.getD own

/-- Art. 24(2)(e)(i): the minimum maximum fine for a legal entity (see Assumptions). -/
def legalEntityMax (turnover : Nat) (benefit : Option Nat) : Nat :=
  max (max legalEntityFixed (turnover * turnoverBp / 10000)) (twiceBenefit benefit)

/-- Art. 24(2)(e)(ii): the minimum maximum fine for a natural person. -/
def naturalPersonMax (benefit : Option Nat) : Nat :=
  max naturalPersonFixed (twiceBenefit benefit)

/-- Art. 24(2)(e)(i): never below EUR 5 000 000. -/
theorem legalEntityMax_floor (t : Nat) (b : Option Nat) : legalEntityFixed ≤ legalEntityMax t b := by
  simp only [legalEntityMax]
  omega

/-- Art. 24(2)(e)(i): the ceiling grows with turnover. -/
theorem legalEntityMax_mono {t₁ t₂ : Nat} (h : t₁ ≤ t₂) (b : Option Nat) :
    legalEntityMax t₁ b ≤ legalEntityMax t₂ b := by
  have : t₁ * turnoverBp / 10000 ≤ t₂ * turnoverBp / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  simp only [legalEntityMax]
  omega

/-- Art. 24(2)(e): the ceiling for a legal entity is at least that for a natural person. -/
theorem natural_le_legal (t : Nat) (b : Option Nat) : naturalPersonMax b ≤ legalEntityMax t b := by
  simp only [naturalPersonMax, legalEntityMax, naturalPersonFixed, legalEntityFixed, eur]
  omega

/-- Art. 24(2)(e)(i): the turnover alternative overtakes EUR 5 000 000 above EUR 166 666 667
    of turnover (counterexample to reading the fixed amount as a cap). -/
theorem turnover_overtakes : legalEntityMax (eur 200000000) none = eur 6000000 := by decide

/-- Art. 25(a) to (f): circumstances taken into account. -/
inductive Circumstance where
  | gravityAndDuration
  | degreeOfResponsibility
  | impactOnInvestors
  | cooperation
  | previousInfringements
  | remedialMeasures
  deriving DecidableEq, Repr

/-- Art. 25: the six circumstances listed. -/
def circumstances : List Circumstance :=
  [.gravityAndDuration, .degreeOfResponsibility, .impactOnInvestors, .cooperation,
   .previousInfringements, .remedialMeasures]

/-- Art. 26: decisions imposing sanctions are subject to a right of appeal. -/
def appealable (sanctionDecision : Bool) : Bool := sanctionDecision

/-- Art. 29(1): how a final sanction decision is published. -/
inductive Publication where
  /-- Art. 29(1), first subparagraph: published with the identity of the persons. -/
  | named
  /-- Art. 29(1), third subparagraph, point (a): delayed. -/
  | delayed
  /-- Art. 29(1), third subparagraph, point (b): anonymous. -/
  | anonymous
  /-- Art. 29(1), third subparagraph, point (c), and investigatory measures: not published. -/
  | notPublished
  deriving DecidableEq, Repr

/-- Art. 29(1): the publication mode (see Assumptions for the order of (a) to (c)). -/
def publication (investigatory disproportionateOrJeopardy reasonsWillCease anonymousEffective :
    Bool) : Publication :=
  if investigatory then .notPublished
  else if !disproportionateOrJeopardy then .named
  else if reasonsWillCease then .delayed
  else if anonymousEffective then .anonymous
  else .notPublished

/-- Art. 29(4): the publication stays online for at least five years. -/
def retentionUntil (published : Date) : Date := published.addMonths 60

/-- Art. 29(1): without a proportionality or stability concern, publication is named. -/
theorem publication_named (r a : Bool) : publication false false r a = .named := rfl

/-! ## ESAP (Art. 29a) -/

/-- Art. 29a(1)(b) and (4)(b): metadata accompanying the information. -/
inductive Metadata where
  | names
  | lei
  | size
  | infoType
  | personalData
  deriving DecidableEq, Repr

/-- Art. 29a(1): the KID must be submitted to the collection body on date `d`. -/
def esapSubmissionRequired (d : Date) : Bool := decide (esapFrom ≤ d)

/-- Art. 29a(1)(b): metadata of a KID; LEI and size only for legal persons. -/
def kidMetadata (legalPerson : Bool) : List Metadata :=
  [.names] ++ (if legalPerson then [.lei, .size] else []) ++ [.infoType, .personalData]

/-- Art. 29a(4)(b): metadata of published sanctions; the LEI where available, never the size. -/
def sanctionMetadata (leiAvailable : Bool) : List Metadata :=
  [.names] ++ (if leiAvailable then [.lei] else []) ++ [.infoType, .personalData]

/-- Art. 29a(2): a legal person needs an LEI for its KID metadata. -/
theorem legal_person_lei : (kidMetadata true).contains .lei = true := rfl

/-! ## Delegated acts and RTS (Arts. 30 and 31) -/

/-- Art. 30(5): end of the objection period for a delegated act notified on `notified`. -/
def delegatedObjectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 6 else 3)

/-- Art. 31: end of the objection period for RTS identical to the ESAs' drafts. -/
def rtsObjectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 3 else 2)

/-! ## Case law: C-18/24, Novis (Art. 3(2)) -/

/-- C-18/24: supervision by a host Member State of an insurer from another Member State. -/
structure HostSupervision where
  /-- The insurer operates through a branch or under the freedom to provide services. -/
  insurerFromOtherMemberState : Bool
  /-- The penalty penalises non-compliance with the conditions of authorisation. -/
  targetsAuthorisationConditions : Bool
  /-- The penalty deprives the insurer of its right to pursue business in the host State. -/
  deprivesRightToPursue : Bool
  deriving DecidableEq, Repr

/-- C-18/24, ruling 1 (with Art. 3(2)): the Art. 155 Solvency II cooperation procedure applies
    to a finding of non-compliance with this Regulation. -/
def HostSupervision.cooperationApplies (h : HostSupervision) : Bool :=
  h.insurerFromOtherMemberState

/-- C-18/24, ruling 2: the host authority may impose penalties directly, without the
    procedure of Art. 155(1) to (3) Solvency II, under the two provisos. -/
def HostSupervision.mayPenaliseDirectly (h : HostSupervision) : Bool :=
  !h.targetsAuthorisationConditions && !h.deprivesRightToPursue

/-- C-18/24: the cooperation procedure applying does not prevent a direct fine for a KID
    breach (non-vacuity of ruling 2). -/
theorem novis_witness :
    (HostSupervision.mk true false false).cooperationApplies = true ∧
      (HostSupervision.mk true false false).mayPenaliseDirectly = true := by decide

end EuLaw.Finance.PRIIPs
