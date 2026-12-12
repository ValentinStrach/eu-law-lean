import EuLawLean.CivilJustice.Insolvency

/-!
# Implementing Regulation (EU) 2017/1105: standard forms in insolvency proceedings

[OJ L 160, 22.6.2017, p. 1](https://eur-lex.europa.eu/eli/reg_impl/2017/1105/oj/eng),
CELEX 32017R1105. CELLAR lists no consolidation or amending act (checked 12 December 2026).
Art. 1 prescribes four templates under [Regulation (EU) 2015/848, consolidated
6 November 2025](https://eur-lex.europa.eu/eli/reg/2015/848/2025-11-06/eng).
Art. 2 brings the forms into force on 26 June 2017. The corrected Art. 84(1) of the basic act
includes proceedings opened on that date. Pending proposals are outside the model.

The model uses the material conditions and Annex A listing of Regulation 2015/848 and checks
the opening date and participating States. Recitals 2 and 3 include Ireland
and the UK at adoption and exclude Denmark. In UK cases the
[Withdrawal Agreement](https://eur-lex.europa.eu/eli/treaty/withd_2020/2026-02-03/eng),
Arts. 67(3)(c), 126 and 127, preserves the basic act after transition if the **main**
proceedings opened before transition ended. Dates for that cutoff use Brussels time.

This module checks form use, selected information in a claim, and the grounds and time for a
group objection. Art. 92 of Regulation 2015/848 applied the national register obligation from
26 June 2018 and interconnection from 26 June 2019. Annex IV concerns an actual electronic
request to the competent authority through the portal; its availability in a particular State
is an input. Notification language, translations, communication channels, form layout and the
admission or ranking of the claim under national law are outside the model.

The Annex II instructions require only the mandatory particulars when another format is used.
We therefore read the reference in Art. 55(4) to the information in Art. 55(2) together with
Art. 55(3): the creditor's bank details and personal ID remain optional on a free-form claim.
-/

namespace EuLaw.CivilJustice.InsolvencyForms

open EuLaw.Time (Date)
open EuLaw.CivilJustice.BrusselsIa (Country)

/-- Art. 1(1) and (4), Regulation 2015/848, Arts. 54(4) and 27(3): the notice exception uses
    the absence of business or professional activity; the register provision also covers a
    professional whose independent activity is unrelated to the proceedings. -/
inductive DebtorActivity where
  | legalPerson
  | individualWithoutBusinessOrProfession
  | individualWithActivity (independent relatedToProceeding : Bool)
  deriving DecidableEq, Repr

/-- Art. 1 and Withdrawal Agreement Art. 67(3)(c): the proceedings may themselves be main,
    or territorial proceedings with or without related main proceedings. -/
inductive ProceedingsLevel where
  | main | territorial (mainOpening : Option Date)
  deriving Repr

/-- Art. 1 and Regulation 2015/848, Art. 84(1): facts common to the four forms. -/
structure Case extends Insolvency.Proceeding where
  debtor : DebtorActivity
  level : ProceedingsLevel := .main
  deriving Repr

/-- Art. 2, recitals 2 and 3, and Withdrawal Agreement Arts. 67(3)(c), 126 and 127:
    the State participates on the date of the step, including qualifying UK cases. -/
def Case.participates (c : Case) (onDate : Date) (s : Country) : Bool :=
  let mainOpened := match c.level with
    | .main => some c.opened
    | .territorial mainOpening => mainOpening
  Insolvency.participates s || (s == .UK &&
    (decide (onDate < (⟨2021, 1, 1⟩ : Date)) || mainOpened.any fun d =>
      Insolvency.appliesInTime d && decide (d < (⟨2021, 1, 1⟩ : Date))))

/-- Art. 2 and Regulation 2015/848, Arts. 1, 2(4) and 84(1): proceedings within the material,
    territorial and temporal scope at the time of this step. -/
def Case.inScope (c : Case) (onDate : Date) : Bool :=
  c.toProceeding.materiallyInScope && c.participates onDate c.state &&
    Insolvency.appliesInTime c.opened && decide (c.opened ≤ onDate)

/-- Art. 1(1), (2) and Regulation 2015/848, Art. 2(12): habitual residence, domicile or
    registered office in a participating State other than the opening State. Supply the actual
    connecting places, including for tax or social security authorities. -/
def Case.foreignCreditor (c : Case) (onDate : Date) (places : List Country) : Bool :=
  places.any fun s => s != c.state && c.participates onDate s

/-- Art. 1(4), Annex IV and Regulation 2015/848, Art. 27(3): individuals whose mandatory
    register information can be made subject to an individual request. -/
def DebtorActivity.restrictedRegisterEligible : DebtorActivity → Bool
  | .legalPerson => false
  | .individualWithoutBusinessOrProfession => true
  | .individualWithActivity independent related => !(independent && related)

/-- Art. 1(4), Annex IV, section 4 and Regulation 2015/848, Art. 27(4): the State may require
    a request alone or a request supported by a legitimate interest. -/
inductive RegisterAccess where
  | directAccess | requestRequired | requestAndLegitimateInterest
  deriving DecidableEq, Repr

/-- Art. 1(1) to (4): the four annex forms. -/
inductive Form where
  | notice | claim | groupObjection | registerRequest
  deriving DecidableEq, Repr

/-- Art. 1: a required or optional standard form for an applicable procedural step. -/
inductive Use where
  | required (form : Form) | optional (form : Form)
  deriving DecidableEq, Repr

/-- Art. 1(1) to (4): the procedural event. For Annex IV the authority offers the electronic
    request through the interconnected portal in this case. Direct access is a separate route. -/
inductive Step where
  | notify (creditorPlaces : List Country) (knownCreditor lodgingNeededForConsideration : Bool)
  | lodgeClaim (creditorPlaces : List Country)
  | groupObjection (practitionerAppointedForNotifiedGroupMember : Bool)
  | electronicRegisterRequest (access : RegisterAccess) (portalOperationalForState : Bool)
  deriving DecidableEq, Repr

/-- Art. 1(1) to (4), Annexes I to IV, with Regulation 2015/848, Arts. 54, 55, 64 and 27.
    For notice, either result with a form means that the court or practitioner must still
    inform the known foreign creditor individually and immediately. The Art. 54(4) exception
    changes only the obligation to use the standard form. For Annex IV the form is prescribed
    for electronic submission where the State makes access conditional on a request to
    the competent authority. -/
def formUse (c : Case) (onDate : Date) (step : Step) : Option Use :=
  if !c.inScope onDate then none else
  match step with
  | .notify places known lodgingNeeded =>
    if !(known && c.foreignCreditor onDate places) then none
    else if c.debtor == .individualWithoutBusinessOrProfession && !lodgingNeeded then
      some (.optional .notice)
    else some (.required .notice)
  | .lodgeClaim places =>
    if c.foreignCreditor onDate places then some (.optional .claim) else none
  | .groupObjection appointed =>
    if appointed then some (.optional .groupObjection) else none
  | .electronicRegisterRequest access operational =>
    if operational && c.debtor.restrictedRegisterEligible && access != .directAccess then
      some (.required .registerRequest)
    else none

/-- Art. 1(1), Annex I and Regulation 2015/848, Art. 54(4): the exception for using an
    alternative notice requires both the specified type of debtor and automatic consideration
    of claims without lodging. -/
theorem optional_notice_requires_both (c : Case) (d : Date) (places : List Country)
    (known lodgingNeeded : Bool)
    (h : formUse c d (.notify places known lodgingNeeded) = some (.optional .notice)) :
    c.debtor = .individualWithoutBusinessOrProfession ∧ lodgingNeeded = false := by
  simp [formUse] at h
  exact h.2.2

/-- Art. 1(1), Annex I and Regulation 2015/848, Art. 54(2): the creditor receives a copy
    of the claims form or information on where it is available. -/
inductive ClaimFormAccess where
  | enclosed | instructionsWhereAvailable | neither
  deriving DecidableEq, Repr

/-- Art. 1(1) and Regulation 2015/848, Art. 54(2) to (4): assess the use of the notice
    template and access to the claims form. Other content and prompt individual delivery
    are assumed. An optional notice template still has to convey access to the claims form. -/
def noticeFormatAndEnclosure (c : Case) (d : Date) (places : List Country)
    (known lodgingNeeded onAnnexI : Bool) (access : ClaimFormAccess) : Option Bool :=
  match formUse c d (.notify places known lodgingNeeded) with
  | some (.required .notice) => some (onAnnexI && access != .neither)
  | some (.optional .notice) => some (access != .neither)
  | _ => none

/-- Art. 1(2), Annex II and Regulation 2015/848, Art. 55(2) to (4): nature of the creditor's
    particular claim. For multiple claims boxes 6 to 10 are repeated for each claim. -/
structure ClaimFeatures where
  interest : Bool := false
  costsOfAssertingClaim : Bool := false
  preferentialStatus : Bool := false
  securityOrReservationOfTitle : Bool := false
  setOff : Bool := false
  deriving Repr

/-- Art. 1(2), Annex II and Regulation 2015/848, Art. 55(2), (3): information categories,
    including two expressly optional identifiers. Each supplied category stands for all its
    applicable particulars, including registration details when the security is registered. -/
inductive Detail where
  | identityAndContact | amountAndDates | natureOfClaim
  | interestDetails | costsDetails | preferenceAndBasis | securityDetails | mutualClaimsAndNetAmount
  | creditorBankDetails | creditorPersonalId
  deriving DecidableEq, Repr

/-- Art. 1(2), Annex II and Regulation 2015/848, Art. 55(2) to (4): information a foreign
    creditor must supply, whether using Annex II or another permitted format. Interest, costs,
    preferences, security and set-off require their particulars only if claimed. -/
def ClaimFeatures.requires (f : ClaimFeatures) : Detail → Bool
  | .identityAndContact | .amountAndDates | .natureOfClaim => true
  | .interestDetails => f.interest
  | .costsDetails => f.costsOfAssertingClaim
  | .preferenceAndBasis => f.preferentialStatus
  | .securityDetails => f.securityOrReservationOfTitle
  | .mutualClaimsAndNetAmount => f.setOff
  | .creditorBankDetails | .creditorPersonalId => false

/-- Art. 1(2), Annex II: checks the information in a claim for either permitted format. The
    filing channel and any supporting documents are assumed in order. -/
def claimInformationComplete (f : ClaimFeatures) (supplied : List Detail) : Bool :=
  [.identityAndContact, .amountAndDates, .natureOfClaim, .interestDetails, .costsDetails,
   .preferenceAndBasis, .securityDetails, .mutualClaimsAndNetAmount].all fun d =>
    !f.requires d || supplied.contains d

/-- Art. 1(2), Annex II, box 9, and Regulation 2015/848, Art. 55(2)(h) and (4): a creditor
    relying on set-off cannot omit the particulars of the mutual claims and the net amount
    by choosing another format. -/
theorem setoff_requires_details (f : ClaimFeatures) (ds : List Detail)
    (hs : f.setOff = true) (h : claimInformationComplete f ds = true) :
    Detail.mutualClaimsAndNetAmount ∈ ds := by
  simpa [claimInformationComplete, ClaimFeatures.requires, hs] using
    (List.all_eq_true.mp h .mutualClaimsAndNetAmount (by decide))

/-- Art. 1(3), Annex III and Regulation 2015/848, Arts. 64(1) and 67: a practitioner may
    object to inclusion of its proceedings, to the proposed coordinator, or to both. -/
inductive Objection where
  | inclusion | coordinator | both
  deriving DecidableEq, Repr

/-- Art. 1(3), Annex III and Regulation 2015/848, Art. 64(2), (3): test the time and prior
    approval conditions for the specified grounds. Assume an appointed practitioner filing with
    the court seised. Prior national approval, where required, concerns participation only. -/
def objectionComplies (holidays : List Date) (received lodged : Date) (ground : Objection)
    (nationalApprovalRequired approvalObtained : Bool) : Bool :=
  decide (received ≤ lodged) &&
    decide (lodged.toDays ≤ Insolvency.objectionDeadline holidays received) &&
    (ground == .coordinator || !nationalApprovalRequired || approvalObtained)

/-- Art. 1(4), Annex IV, box 4.1: whether the electronic request requires an explanation of the
    requester's legitimate interest. An answer of `none` means this form does not apply. -/
def registerInterestRequired (c : Case) (d : Date) (access : RegisterAccess)
    (portalOperationalForState : Bool) : Option Bool :=
  match formUse c d (.electronicRegisterRequest access portalOperationalForState) with
  | some (.required .registerRequest) => some (access == .requestAndLegitimateInterest)
  | _ => none

/-- Art. 1(4), Annex IV and Regulation 2015/848, Arts. 25 and 92(c): from this date Art. 25
    on register interconnection applies. This does not establish operational availability of
    the portal for any particular register. -/
def registerInterconnectionDue (onDate : Date) : Bool :=
  decide ((⟨2019, 6, 26⟩ : Date) ≤ onDate)

/-- Art. 1(4), Annex IV: an unavailable portal cannot provide the electronic request route,
    irrespective of the date or the State's conditions on access to its register. -/
theorem unavailable_portal_no_electronic_form (c : Case) (d : Date) (a : RegisterAccess) :
    formUse c d (.electronicRegisterRequest a false) = none := by
  simp [formUse]

end EuLaw.CivilJustice.InsolvencyForms
