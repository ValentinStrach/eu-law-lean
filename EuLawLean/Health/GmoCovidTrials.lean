import EuLawLean.Institutions.OfficialJournal

/-!
# Clinical trials with GMO medicinal products for COVID-19

Regulation (EU) 2020/1043 of the European Parliament and of the Council of 15 July 2020 on the
conduct of clinical trials with and supply of medicinal products for human use containing or
consisting of genetically modified organisms intended to treat or prevent coronavirus disease
(COVID-19) (OJ L 231, 17.7.2020, p. 12), version 32020R1043, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/2020/1043/oj

Checked figures and rules:
* Art. 1: the five definitions (clinical trial, sponsor, investigational medicinal product,
  medicinal product, GMO) are by reference to Directive 2001/20/EC, Directive 2001/83/EC and
  Directive 2001/18/EC; the model carries them as the fields of `Trial`.
* Art. 2(1): operations related to the conduct of a trial of a GMO product intended for
  COVID-19 (packaging, labelling, storage, transport, destruction, disposal, distribution,
  supply, administration, use) need no prior environmental risk assessment or consent, except
  manufacturing, and only for a trial authorised under Directive 2001/20/EC. Art. 2(2): the
  sponsor still minimises foreseeable environmental impact. Art. 2(3): no copy of the consent
  for deliberate release in the marketing authorisation application for GMO COVID-19 products.
* Art. 3(1): the supply and use exemption under any of the three bases (exclusion by a Member
  State under Art. 5(1) of Directive 2001/83/EC, temporary authorisation under Art. 5(2), or
  making available under Art. 83(1) of Regulation (EC) No 726/2004), manufacturing excepted.
  Art. 3(2): Member States minimise the environmental impact where feasible.
* Art. 4(1): the Regulation applies while the WHO pandemic declaration or the Commission's
  emergency implementing act lasts. Art. 4(2): the Commission then publishes a notice.
  Art. 4(3): trials authorised before the notice may continue and support a marketing
  authorisation application; after it, only those.
* Art. 5: entry into force on the day following publication, 18 July 2020 for the OJ of
  17 July 2020.

Assumptions:
* The product conditions of Art. 2(1) (contains GMOs, intended for COVID-19) are fields of the
  trial, so the exemption function keys on the authorisation and on the operation only.

Not modelled: the detailed procedural provisions of Directive 2001/18/EC and
Directive 2009/41/EC to which the exemptions refer.
-/

namespace EuLaw.Health.GmoCovidTrials

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- A trial with an investigational medicinal product of the COVID-19 kind (Art. 1). -/
structure Trial where
  /-- Authorised under Directive 2001/20/EC. -/
  authorised : Bool
  /-- The investigational medicinal product contains or consists of GMOs. -/
  productContainsGMO : Bool
  /-- Intended to treat or prevent COVID-19. -/
  intendedCovid : Bool
  /-- The sponsor minimised foreseeable environmental impact (Art. 2(2)). -/
  impactMinimised : Bool
  /-- Authorised before the notice of Art. 4(2). -/
  authorisedBeforeNotice : Bool
  deriving DecidableEq, Repr

/-! ## Art. 2: no prior assessment, sponsor's duty, consent copy -/

/-- The operations listed in Art. 2(1), manufacturing last. -/
inductive Operation where
  | packaging
  | labelling
  | storage
  | transport
  | destruction
  | disposal
  | distribution
  | supply
  | administration
  | use
  | manufacturing
  deriving DecidableEq, Repr

/-- Art. 2(1): for an authorised trial, no prior environmental risk assessment or consent,
    manufacturing excepted. -/
def noPriorAssessment (t : Trial) (op : Operation) : Bool :=
  t.authorised && !(op == .manufacturing)

/-- Art. 2(1): manufacturing keeps the prior assessment requirement. -/
theorem manufacturing_still_assessed (t : Trial) :
    noPriorAssessment t .manufacturing = false := by
  simp [noPriorAssessment]

/-- Art. 2(1): storage in an authorised trial is exempt. -/
theorem storage_exempt :
    noPriorAssessment ⟨true, true, true, true, true⟩ .storage = true := rfl

/-- Art. 2(1): without an authorised trial there is no exemption. -/
theorem unauthorised_no_exemption (t : Trial) (op : Operation) (h : t.authorised = false) :
    noPriorAssessment t op = false := by
  simp [noPriorAssessment, h]

/-- Art. 2(2): the sponsor's duty to minimise foreseeable environmental impact. -/
def sponsorDutyMet (t : Trial) : Bool := t.impactMinimised

/-- Art. 2(2): the exemption does not imply that the duty was met: an exempt trial may have
    taken no measure. -/
theorem exempt_without_measures :
    ∃ t, noPriorAssessment t .supply = true ∧ sponsorDutyMet t = false :=
  ⟨⟨true, true, true, false, true⟩, rfl, rfl⟩

/-- Art. 2(3): a copy of the written consent for deliberate release is included in the
    marketing authorisation application unless the product contains GMOs and is intended for
    COVID-19. -/
def needsConsentCopy (t : Trial) : Bool :=
  !(t.productContainsGMO && t.intendedCovid)

/-- Art. 2(3): no consent copy for a GMO COVID-19 product. -/
theorem covid_gmo_no_consent_copy :
    needsConsentCopy ⟨true, true, true, true, true⟩ = false := rfl

/-- Art. 2(3): a non-GMO product still needs the consent copy. -/
theorem non_gmo_needs_consent_copy :
    needsConsentCopy ⟨true, false, true, true, true⟩ = true := rfl

/-- Art. 2(3): a GMO product not intended for COVID-19 still needs the consent copy. -/
theorem gmo_non_covid_needs_consent_copy :
    needsConsentCopy ⟨true, true, false, true, true⟩ = true := rfl

/-! ## Art. 3: supply and use -/

/-- The three bases of Art. 3(1). -/
inductive SupplyBasis where
  | excludedByMemberState
  | temporaryAuthorisation
  | unionAvailability
  deriving DecidableEq, Repr

/-- Art. 3(1): the supply and use exemption for GMO COVID-19 products under one of the three
    bases, manufacturing excepted. -/
def supplyExempt (t : Trial) (basis : Option SupplyBasis) (op : Operation) : Bool :=
  t.productContainsGMO && t.intendedCovid && basis.isSome &&
    !(op == .manufacturing)

/-- Art. 3(1): without one of the three bases there is no exemption. -/
theorem no_basis_no_exemption (t : Trial) (op : Operation) :
    supplyExempt t none op = false := by
  simp [supplyExempt]

/-- Art. 3(1): the three bases are alternative and give the same exemption. -/
theorem bases_equivalent (t : Trial) (op : Operation) (b c : SupplyBasis) :
    supplyExempt t (some b) op = supplyExempt t (some c) op := rfl

/-- Art. 3(1): a temporarily authorised product is exempt for supply. -/
theorem supply_exempt_under_temporary_authorisation :
    supplyExempt ⟨true, true, true, true, true⟩ (some .temporaryAuthorisation) .supply =
      true := rfl

/-- Art. 3(1): manufacturing is not exempt. -/
theorem supply_manufacturing_not_exempt :
    supplyExempt ⟨true, true, true, true, true⟩ (some .unionAvailability) .manufacturing =
      false := by
  simp [supplyExempt]

/-- Art. 3(2): the Member States' duty, where feasible. -/
def memberStateDutyMet (feasible taken : Bool) : Bool :=
  !feasible || taken

/-- Art. 3(2): an infeasible measure imposes nothing. -/
theorem infeasible_no_duty : memberStateDutyMet false false = true := rfl

/-- Art. 3(2): a feasible measure not taken leaves the duty unmet. -/
theorem feasible_not_taken_fails : memberStateDutyMet true false = false := rfl

/-! ## Art. 4: temporal application -/

/-- Art. 4(1): the Regulation applies while the WHO pandemic declaration or the Commission's
    emergency implementing act lasts. -/
def appliesWhile (whoPandemic commissionEmergency : Bool) : Bool :=
  whoPandemic || commissionEmergency

/-- Art. 4(1): either condition is enough. -/
theorem applies_while_either :
    appliesWhile true false = true ∧ appliesWhile false true = true := ⟨rfl, rfl⟩

/-- Art. 4(1): the application ends only when both conditions have ended. -/
theorem ends_when_both_end : appliesWhile false false = false := rfl

/-- Art. 4(2): the notice is due once neither condition holds. -/
def noticeDue (whoPandemic commissionEmergency : Bool) : Bool :=
  !appliesWhile whoPandemic commissionEmergency

/-- Art. 4(2): no notice while the Regulation applies, the notice after both conditions. -/
theorem notice_only_after_both :
    noticeDue false false = true ∧ noticeDue true false = false := ⟨rfl, rfl⟩

/-- Art. 4(3): a trial may support a marketing authorisation application after the notice only
    if authorised before it; before the notice, every authorised trial may. -/
def maySupportMA (t : Trial) (afterNotice : Bool) : Bool :=
  t.authorised && (!afterNotice || t.authorisedBeforeNotice)

/-- Art. 4(3): before the notice the authorisation of the trial is the only condition. -/
theorem before_notice_no_condition (t : Trial) :
    maySupportMA t false = t.authorised := by
  cases t with
  | mk a _ _ _ _ => cases a <;> rfl

/-- Art. 4(3): after the notice, a trial authorised only afterwards cannot support an
    application. -/
theorem after_notice_needs_prior_authorisation (t : Trial)
    (h : t.authorisedBeforeNotice = false) : maySupportMA t true = false := by
  simp [maySupportMA, h]

/-- Art. 4(3): after the notice, a trial authorised before it still supports an application. -/
theorem after_notice_prior_trial_supports (t : Trial)
    (h : t.authorised = true) (h2 : t.authorisedBeforeNotice = true) :
    maySupportMA t true = true := by
  simp [maySupportMA, h, h2]

/-! ## Art. 5: entry into force -/

/-- Art. 5: publication on 17 July 2020 (OJ L 231, 17.7.2020). -/
def published : Date := ⟨2020, 7, 17⟩

/-- Art. 5: adopted on 15 July 2020. -/
def adopted : Date := ⟨2020, 7, 15⟩

/-- Art. 5: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 5: 18 July 2020. -/
theorem entry_eq : entryDate = ⟨2020, 7, 18⟩ := by decide

/-- Art. 5: exactly one day after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 5: adopted two days before publication. -/
theorem adopted_before_publication : adopted.toDays + 2 = published.toDays := by decide

end EuLaw.Health.GmoCovidTrials
