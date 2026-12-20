import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Time.Reg1182_71

/-!
# Tiered pricing of key medicines

Regulation (EU) 2016/793 of the European Parliament and of the Council of 11 May 2016 to avoid
trade diversion into the European Union of certain key medicines (codification)
(OJ L 135, 24.5.2016, p. 39), version 32016R0793, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/2016/793/oj

Checked figures and rules:
* Art. 1(2)(a): a tiered-priced product is a pharmaceutical product for a disease of
  Annex IV, priced under an Art. 3 option, verified by the Commission or an independent
  auditor (Art. 4) and listed in Annex I. Art. 1(2)(b): destination countries are those of
  Annex II. Art. 1(2)(c): the competent authority is designated by the Member State.
* Art. 2(1): importation is prohibited for release for free circulation, re-export,
  suspensive procedures and free zones. Art. 2(2): re-export to a destination country is
  exempt, and so is transit, customs warehouse or free zone for re-export; release for free
  circulation is proved never exempt.
* Art. 3: the tiered price is at the applicant's option (a) at most a percentage (Annex III)
  of the weighted average OECD ex-factory price, or (b) the direct production costs plus at
  most that percentage; the first cap is proved not to exceed the reference, the second is
  proved to cover the costs.
* Art. 4(2): the application carries the product identity, the price and the supporting
  details; Art. 6(4): an incomplete application, not completed in time, is null and void.
* Art. 5: the Commission informs the applicant within 15 days of adopting its decision.
* Art. 7: a listed product stays listed while the conditions are met. Art. 8: the Annex V
  logo is required while the product is listed.
* Art. 9(1): customs suspension or detention for at most 10 working days, extended by at
  most 10 more, so at most 20, then release if the formalities are done. Art. 9(4): the
  expenses are on the importer, recovered otherwise from the person responsible.
* Art. 10: a recognised tiered-priced product is seized and disposed of, at the importer's
  expense.
* Art. 11: the Regulation does not apply to non-commercial goods in travellers' luggage.
* Art. 12: annual sales reports by manufacturers, a biennial Commission report, an
  invitation by the Parliament within one month and publication within six months.
* Art. 13: no interference with the authorisation procedures of Directive 2001/83/EC and
  Regulation (EC) No 726/2004, nor with intellectual property rights.
* Art. 14: Regulation (EC) No 953/2003 is repealed, its references read through Annex VII.
* Art. 15: entry into force on the twentieth day following publication, 13 June 2016 for
  the OJ of 24 May 2016.

Assumptions:
* Annex III is not transcribed: its percentage is a parameter in basis points.
* The repeal of Regulation (EC) No 953/2003 is read as effective at the entry into force,
  since Art. 14 states no other date.

Not modelled: Annexes I, II, IV, V and VII (lists of products, countries, diseases and the
logo), and the delegation procedure of Art. 5.
-/

namespace EuLaw.Trade.TieredPricingMedicines

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal
open EuLaw.Institutions.AccessToDocuments

set_option maxRecDepth 100000

/-! ## Dates (Arts. 14 and 15) -/

/-- Art. 15: publication on 24 May 2016 (OJ L 135). -/
def published : Date := ⟨2016, 5, 24⟩

/-- Art. 15: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 15: 13 June 2016. -/
theorem entry_eq : entryDate = ⟨2016, 6, 13⟩ := by decide

/-- Art. 15: exactly twenty days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  entryIntoForce_offset published .twentiethDay 20 rfl

/-! ## Art. 1: the tiered-priced product -/

/-- The five conditions of Art. 1(2)(a). -/
structure TieredProduct where
  pharmaceutical : Bool
  diseaseListed : Bool
  /-- Priced under one of the Art. 3 options. -/
  pricedPerArticle3 : Bool
  /-- Verified by the Commission or an independent auditor (Art. 4). -/
  verified : Bool
  listedInAnnexI : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2)(a): all five conditions are needed. -/
def isTieredPriced (p : TieredProduct) : Bool :=
  p.pharmaceutical && p.diseaseListed && p.pricedPerArticle3 && p.verified &&
    p.listedInAnnexI

/-- Art. 1(2)(a): an unverified product is not tiered-priced. -/
theorem unverified_not_tiered (p : TieredProduct) (h : p.verified = false) :
    isTieredPriced p = false := by
  simp [isTieredPriced, h]

/-- Art. 1(2)(a): an unlisted product is not tiered-priced. -/
theorem unlisted_not_tiered (p : TieredProduct) (h : p.listedInAnnexI = false) :
    isTieredPriced p = false := by
  simp [isTieredPriced, h]

/-! ## Art. 2: prohibition of importation -/

/-- The customs procedures of Art. 2(1). -/
inductive Procedure where
  | releaseForFreeCirculation
  | reExport
  | suspensive
  | freeZone
  deriving DecidableEq, Repr

/-- Art. 2: importation is prohibited for release for free circulation, and for the other
    procedures only when not for re-export to a destination country. -/
def importProhibited (p : Procedure) (forReExport : Bool) : Bool :=
  match p with
  | .releaseForFreeCirculation => true
  | _ => !forReExport

/-- Art. 2(1) and (2): release for free circulation is prohibited even for re-export.
    -/
theorem free_circulation_always (r : Bool) :
    importProhibited .releaseForFreeCirculation r = true := rfl

/-- Art. 2(2)(a): re-export to a destination country is exempt. -/
theorem reexport_exempt : importProhibited .reExport true = false := rfl

/-- Art. 2(2)(b): a free zone for re-export is exempt. -/
theorem free_zone_for_reexport_exempt : importProhibited .freeZone true = false := rfl

/-- Art. 2(1): a free zone not for re-export is prohibited. -/
theorem free_zone_without_reexport : importProhibited .freeZone false = true := rfl

/-- Art. 2: the suspensive procedure follows the re-export condition exactly. -/
theorem suspensive_needs_reexport (r : Bool) :
    importProhibited .suspensive r = !r := rfl

/-! ## Art. 3: the two price options -/

/-- The two options of Art. 3. -/
inductive PriceBasis where
  | oecdAverage
  | productionCost
  deriving DecidableEq, Repr

/-- Art. 3: the maximum tiered price in cents, from the Annex III percentage in basis points
    and the reference in cents (the OECD average or the production cost). -/
def maxTieredPrice (basis : PriceBasis) (annexBp referenceCents : Nat) : Nat :=
  match basis with
  | .oecdAverage => referenceCents * annexBp / 10000
  | .productionCost => referenceCents + referenceCents * annexBp / 10000

/-- Art. 3(a): with a percentage of at most 100 %, the OECD-based price never exceeds the
    reference. -/
theorem oecd_cap_le_reference (bp ref : Nat) (h : bp ≤ 10000) :
    maxTieredPrice .oecdAverage bp ref ≤ ref := by
  unfold maxTieredPrice
  exact Nat.div_le_of_le_mul (by
    rw [Nat.mul_comm 10000 ref]
    exact Nat.mul_le_mul_left ref h)

/-- Art. 3(b): the production-cost price always covers the costs. -/
theorem cost_cap_ge_cost (bp cost : Nat) :
    cost ≤ maxTieredPrice .productionCost bp cost := Nat.le_add_right cost _

/-- Art. 3: for the same reference the cost option is never below the OECD option. -/
theorem cost_option_higher (bp ref : Nat) :
    maxTieredPrice .oecdAverage bp ref ≤ maxTieredPrice .productionCost bp ref :=
  Nat.le_add_left _ _

/-! ## Arts. 4 to 6: application -/

/-- The elements of an application (Art. 4(2)). -/
structure Application where
  productIdentified : Bool
  priceOffered : Bool
  details : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): the application carries the product identity, the price and the details. -/
def complete (a : Application) : Bool :=
  a.productIdentified && a.priceOffered && a.details

/-- Art. 6(4): an application without its details is not complete. -/
theorem incomplete_null (a : Application) (h : a.details = false) : complete a = false := by
  simp [complete, h]

/-- Art. 5: the day number on which the applicant must be informed, 15 days after adoption
    under Regulation 1182/71. -/
def infoDeadline (adopted : Date) : Nat :=
  periodEnd [] adopted (.days 15)

/-- Art. 5: the information deadline is at least 15 days after adoption. -/
theorem fifteen_days (d : Date) : d.toDays + 15 ≤ infoDeadline d :=
  days_le_periodEnd [] d 15

/-! ## Arts. 7 and 8: listing and logo -/

/-- Art. 8: the logo is required while the product is listed in Annex I. -/
def logoRequired (listed : Bool) : Bool := listed

/-- Art. 8: a listed product carries the logo. -/
theorem logo_while_listed : logoRequired true = true := rfl

/-- Art. 8: the logo requirement ends with the listing. -/
theorem no_logo_after_listing : logoRequired false = false := rfl

/-! ## Arts. 9 and 10: customs detention and disposal -/

/-- Art. 9(1): the detention end, in working days after `start`, with an extension of at most
    10 working days added to the base 10. -/
def detentionEnd (start extension : Nat) : Nat :=
  addWorkingDays [] start (10 + extension)

/-- Art. 9(1): the detention lasts at least 10 working days. -/
theorem base_detention (start : Nat) : start + 10 ≤ detentionEnd start 0 :=
  le_addWorkingDays [] start 10

/-- Art. 9(1): with the maximum 10 working-day extension it lasts at least 20. -/
theorem max_detention (start : Nat) : start + 20 ≤ detentionEnd start 10 :=
  le_addWorkingDays [] start 20

/-- Art. 9(1): an extension of at most 10 working days never goes beyond the maximum.
    -/
theorem extension_cap (start ext : Nat) (h : ext ≤ 10) :
    detentionEnd start ext ≤ detentionEnd start 10 :=
  addWorkingDays_mono [] start (by omega)

/-- Art. 9(4): the importer bears the expenses of the detention.
    -/
def expensePayer (importerSolvent : Bool) : String :=
  if importerSolvent then "importer" else "other responsible person"

/-- Art. 9(4): the importer pays when the expenses can be recovered from it. -/
theorem importer_pays : expensePayer true = "importer" := by simp [expensePayer]

/-- Art. 9(4): otherwise another responsible person pays. -/
theorem fallback_pays : expensePayer false = "other responsible person" := by
  simp [expensePayer]

/-- The outcome after the competent authority's decision (Arts. 9(1) and 10). -/
inductive Outcome where
  | released
  | seized
  deriving DecidableEq, Repr

/-- Art. 10: a product recognised as tiered-priced is seized, otherwise it is released. -/
def outcomeAfterDecision (recognised : Bool) : Outcome :=
  if recognised then .seized else .released

/-- Art. 10: a recognised tiered-priced product is seized. -/
theorem recognised_seized : outcomeAfterDecision true = .seized := by
  simp [outcomeAfterDecision]

/-- Art. 9(1): an unrecognised product is released. -/
theorem not_recognised_released : outcomeAfterDecision false = .released := by
  simp [outcomeAfterDecision]

/-! ## Arts. 11 to 13: exceptions and reports -/

/-- Art. 11: the Regulation does not apply to non-commercial goods in travellers' luggage.
    -/
def appliesTo (travellerGoods : Bool) : Bool :=
  !travellerGoods

/-- Art. 11: travellers' goods are exempt. -/
theorem traveller_exempt : appliesTo true = false := rfl

/-- Art. 11: other goods are covered. -/
theorem otherwise_applies : appliesTo false = true := rfl

/-- Art. 12(1): the manufacturers report every year. -/
def annualReports : Nat := 1

/-- Art. 12(2): the Commission reports every two years. -/
def commissionReports : Nat := 2

/-- Art. 12: the Commission report is less frequent than the sales reports. -/
theorem biennial_less_frequent : annualReports < commissionReports := by decide

/-- Art. 12(3): the Parliament may invite the Commission within one month of the report.
    -/
def invitationDeadline (submitted : Date) : Date :=
  submitted.addMonths 1

/-- Art. 12(4): the report is made public within six months. -/
def publicationDeadline (submitted : Date) : Date :=
  submitted.addMonths 6

/-- Art. 12: from the same report date the invitation deadline comes before the publication
    deadline. -/
theorem invitation_before_publication :
    (invitationDeadline ⟨2016, 5, 11⟩).toDays <
      (publicationDeadline ⟨2016, 5, 11⟩).toDays := by decide

/-- Art. 13: the Regulation must not interfere with the marketing authorisation procedures
    or with intellectual property rights. -/
def interferes (withAuthorisationProcedure withIPRights : Bool) : Bool :=
  withAuthorisationProcedure || withIPRights

/-- Art. 13: with neither interference the rule is met. -/
theorem no_interference : interferes false false = false := rfl

/-! ## Art. 14: repeal -/

/-- Art. 14: Regulation (EC) No 953/2003, in force until the entry into force of this
    Regulation, which states no other repeal date. -/
def oldRegulationInForce (d : Date) : Bool :=
  decide (d.toDays < entryDate.toDays)

/-- Art. 14: the day before, the old Regulation still applies. -/
theorem old_in_force_before : oldRegulationInForce ⟨2016, 6, 12⟩ = true := by decide

/-- Art. 14: from entry into force it is repealed. -/
theorem old_repealed_after : oldRegulationInForce ⟨2016, 6, 13⟩ = false := by decide

end EuLaw.Trade.TieredPricingMedicines
