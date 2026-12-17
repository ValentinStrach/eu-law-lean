import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Medicated feed, Regulation (EU) 2019/4

Regulation (EU) 2019/4 of the European Parliament and of the Council of 11 December 2018 on the
manufacture, placing on the market and use of medicated feed, amending Regulation (EC) No 183/2005
and repealing Council Directive 90/167/EEC (OJ L 4, 7.1.2019, p. 1),
ELI <http://data.europa.eu/eli/reg/2019/4/oj>. Version used: 32019R0004, the original text,
unamended (CELLAR records no amending act; the Annexes I to VI were verified against the CELLAR
text, and no pending amendment is modelled). Annexes II to V are modelled in full (Annex II:
24 antimicrobial active substances; Annex III: 10 label particulars; Annex IV: tolerances;
Annex V: 16 prescription items); Annex I is modelled through the obligations it creates and the
Annex VI correlation table is summarised, not reproduced.

Reuse: the date API (`EuLaw.Time`), Regulation 1182/71 for periods (`Period`, `periodEnd`) and
the Official Journal module for entry into force.

## Checked figures and rules
* Art. 1: subject matter: specific provisions for medicated feed and intermediate products,
  additional to Union feed legislation.
* Art. 2(1): scope: manufacture, storage and transport (a); placing on the market, including
  import from third countries, and use (b); export to third countries (c), but Arts. 9, 16, 17 and
  18 do not apply to products whose label indicates they are intended for export. Art. 2(2):
  veterinary medicinal products are outside the scope except once included in a medicated feed
  or an intermediate product.
* Art. 3: definitions. Art. 3(2)(a) and (b): medicated feed is ready to be fed directly,
  intermediate products are not; Art. 3(2)(c) and (d): non-target feed and cross-contamination;
  Art. 3(2)(e) to (j): operator, mixer, prescription, advertising and keeper definitions.
* Art. 4(1): manufacture, storage, transport and placing on the market in compliance with
  Annex I. Art. 4(2): farmers that only buy, store or transport medicated feed for the
  exclusive use on their farm are exempt from Art. 4(1), but Section 5 of Annex I (storage and
  transport) still applies to them. Art. 4(3) and (4): Regulation (EU) 2019/6 applies mutatis
  mutandis to intermediate products and to medicated feed.
* Art. 5(1): only veterinary medicinal products authorised for the manufacture of medicated
  feed. Art. 5(2)(a) to (d): compliance with the prescription or the summary of product
  characteristics including interactions; no coccidiostat or histomonostat feed additive already
  used as active substance in the veterinary medicinal product; total active-substance content
  within the prescribed or authorised maximum; stable mixture for the whole storage life
  respecting the expiry date. Art. 5(3): supply must comply with the Art. 16 prescription.
* Art. 6(1): the veterinary medicinal product must be homogeneously dispersed in the medicated
  feed and in the intermediate product. Art. 6(2): the Commission may set homogeneity criteria by
  implementing acts under the Art. 21(2) examination procedure.
* Art. 7(1): measures to avoid cross-contamination of non-target feed. Art. 7(2) and (3):
  delegated acts may set specific maximum levels of cross-contamination and methods of analysis,
  based on an EFSA scientific risk assessment; for the Annex II antimicrobials the acts were due
  by 28 January 2023. Art. 7(4): for an active substance also present in a feed additive, the
  feed-additive maximum content in complete feed applies. Art. 7(5): until Union levels are set,
  Member States may apply national maximum levels.
* Art. 8: medicated feed and intermediate products may be manufactured and placed on the market
  before the Art. 16 prescription is issued, except as regards supply to the animal keeper, and
  never for on-farm mixers, mobile mixers, or manufacture with veterinary medicinal products
  used under Art. 112 or 113 of Regulation (EU) 2019/6.
* Art. 9(1): labelling complies with Annex III (10 particulars). Art. 9(2): containers instead of
  packages are accompanied by a compliant document. Art. 9(3) and Annex IV: permitted
  tolerances: 10 % for antimicrobial active substances; for the others ±10 % above 500 mg/kg and
  ±20 % at or below 500 mg/kg.
* Art. 10(1): placing on the market only in sealed packages or containers whose seal is damaged
  on opening; packages not reused. Art. 10(2): exception for mobile mixers supplying medicated
  feed directly to the animal keeper.
* Art. 11(1): advertising prohibited except advertising made exclusively to veterinarians.
  Art. 11(2): no misleading information. Art. 11(3): no promotional distribution except small
  quantities of samples. Art. 11(4): never for medicated feed containing antimicrobials.
  Art. 11(5): samples labelled as samples, given directly to veterinarians.
* Art. 12(1) and (2): for intra-Union distribution and for import, the veterinary medicinal
  products used must be allowed for use, under Regulation (EU) 2019/6, in the Member State of use.
* Art. 13(1): establishments under the operator's control approved by the competent authority.
  Art. 13(2): exemptions for own-farm buyers (a), traders without premises (b) and sealed
  transport or storage (c). Art. 13(3): approval only after an on-site visit before start-up has
  demonstrated compliance with Chapter II. Art. 13(4): mobile mixers placing medicated feed on
  the market in another Member State notify that activity. Art. 13(5): national procedures for
  pet retailers and fur-animal keepers.
* Art. 14: approved establishments recorded in a national list under an individual identifying
  number (Chapter II of Annex V to Regulation (EC) No 183/2005).
* Art. 15(1): establishments already approved under Directive 90/167/EEC may continue subject to a
  declaration submitted by 28 July 2022. Art. 15(2): without the declaration within the period,
  the competent authority suspends the existing approval.
* Art. 16(1): supply of medicated feed to animal keepers requires a veterinary prescription.
  Art. 16(2): issued after a clinical examination or other proper assessment by a veterinarian,
  only for a diagnosed disease. Art. 16(3): derogation for immunological veterinary medicinal
  products, also without a diagnosed disease. Art. 16(4): derogation for antiparasitics without
  antimicrobial effects, based on the knowledge of the parasite infestation status. Art. 16(5):
  a Member State may allow issuance by a qualified professional person other than a veterinarian
  under national law of 27 January 2019; such prescriptions exclude antimicrobials and are
  valid only in that Member State. Art. 16(6): the prescription contains the Annex V items; the
  original and copies are kept five years from issuance. Art. 16(7): except for
  non-food-producing animals other than fur animals, no more than one treatment under the same
  prescription; the duration follows the summary of product characteristics and otherwise does
  not exceed one month, or two weeks for antibiotics. Art. 16(8): validity from issuance: at most
  six months for non-food-producing animals other than fur animals, three weeks for food-producing
  animals and fur animals, and five days for medicated feed containing antimicrobials.
  Art. 16(9): the medication must be justified on veterinary grounds; never more than one
  veterinary medicinal product containing antimicrobials. Art. 16(10): compliance with the
  summary of product characteristics, daily dose indicated, at least 50 % of the daily feed
  ration on a dry matter basis (for ruminants the daily dose in at least 50 % of the complementary
  feed except mineral feed), inclusion rate indicated. Art. 16(11): prescriptions under
  Art. 16(2), (3) and (4) are recognised throughout the Union. Art. 16(12): the Commission may
  set a model format, also in electronic version.
* Art. 17(1) and (2): use only for the animals of the prescription, in accordance with it, avoiding
  cross-contamination, only the identified animals, never expired medicated feed. Art. 17(3):
  medicated feed containing antimicrobials is used per Art. 107 of Regulation (EU) 2019/6 and
  never for prophylaxis. Art. 17(4) and (5): immunological and antiparasitic medicated feed per
  Art. 16(3) and (4). Art. 17(6): the keeper of food-producing animals ensures compliance with
  the withdrawal period. Art. 17(7): records kept at least five years after administration.
* Art. 18: Member States ensure collection or discard systems for expired or surplus medicated
  feed and intermediate products, consult stakeholders and make the location of collection points
  available.
* Art. 19: the Commission may amend Annexes I to V by delegated acts. Art. 20(2): the delegation
  of Arts. 7 and 19 runs five years from 27 January 2019; the Commission reports nine months before
  the end; tacit extension unless the European Parliament or the Council opposes three months
  before the end. Art. 20(3): revocation at any time. Art. 20(6): delegated acts enter into force
  absent objection within two months, extendable by two months. Art. 21: Standing Committee on
  Plants, Animals, Food and Feed; examination procedure of Art. 5 of Regulation (EU) No 182/2011.
* Art. 22: penalties effective, proportionate and dissuasive, notified to the Commission by
  28 January 2022.
* Art. 23: Article 5(1)(c) and 5(2) of Regulation (EC) No 183/2005 amended: on-farm mixing without
  veterinary medicinal products or intermediate products is exempt from Annex II, mixing with
  them requires Annex II compliance.
* Art. 24: the Art. 7(3) delegated acts may be adopted from 27 January 2019, before application.
* Art. 25: Directive 90/167/EEC repealed; references read per the Annex VI correlation table.
* Art. 26: entry into force on the twentieth day following publication (OJ 7.1.2019, so
  27.1.2019); application from 28 January 2022; binding in its entirety and directly
  applicable.

## Assumptions
* Art. 16(7) and 16(8): "one month", "two weeks", "three weeks", "six months" and "five days" are
  modelled as calendar periods (`Period` in days, weeks or months) running from the date of
  issuance, not as fixed day counts.
* Percentages are in basis points (1 % = 100 bp): 50 % = 5000 bp, 10 % = 1000 bp, 20 % = 2000 bp.
  Concentrations are in mg/kg, as in Annexes III and IV.
* Art. 16(8): a medicated feed "containing antimicrobial veterinary medicinal products" is
  modelled by the count of antimicrobial-containing products being positive.
* Forward time limits follow Regulation 1182/71 (`periodEnd`) where a period is used; validity
  under Art. 16(8) is measured with `Period.lastDay` from the issuance date.
-/

namespace EuLaw.Agriculture.MedicatedFeed

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Key dates (Arts. 7(3), 15, 20, 22, 24 and 26) -/

/-- Art. 26: publication in OJ L 4, 7.1.2019, p. 1. -/
def published : Date := ⟨2019, 1, 7⟩

/-- Art. 26(1): entry into force on the twentieth day following publication: 27 January 2019. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 26(2): the Regulation applies from 28 January 2022. -/
def application : Date := ⟨2022, 1, 28⟩

/-- Art. 7(3): delegated acts on maximum cross-contamination levels for the Annex II
    antimicrobials are due by 28 January 2023. -/
def crossContaminationLevelsDue : Date := ⟨2023, 1, 28⟩

/-- Art. 15(1): declaration by previously approved establishments due by 28 July 2022. -/
def approvalDeclarationDue : Date := ⟨2022, 7, 28⟩

/-- Art. 22(2): penalty rules notified to the Commission by 28 January 2022. -/
def penaltiesNotificationDue : Date := ⟨2022, 1, 28⟩

/-- Art. 20(2): the delegation of power (Arts. 7 and 19) runs from entry into force. -/
def delegationStart : Date := entryIntoForce

/-- Art. 20(2): end of the five-year delegation period (27 January 2024). -/
def delegationPeriodEnd : Date := delegationStart.addMonths 60

/-- Art. 20(2): the Commission report is due not later than nine months before the end of the
    five-year period. -/
def delegationReportDue : Date := delegationStart.addMonths (60 - 9)

/-- Art. 20(2): the European Parliament or the Council may oppose a tacit extension not later
    than three months before the end of the period. -/
def extensionOppositionDue : Date := delegationStart.addMonths (60 - 3)

/-- Art. 26(1): the twentieth day following the 7 January 2019 publication is 27 January 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 1, 27⟩ := by
  decide

/-- Arts. 7(3), 15, 22 and 26: publication, entry into force, application, the transitional
    declaration deadline and the cross-contamination levels deadline, in order. -/
theorem publication_order :
    published < entryIntoForce ∧ entryIntoForce < application ∧
    application < approvalDeclarationDue ∧ approvalDeclarationDue < crossContaminationLevelsDue := by
  decide

/-- Art. 22(2): the penalty rules were due exactly on the date of application. -/
theorem penalties_due_on_application : penaltiesNotificationDue = application := rfl

/-- Art. 20(2): the report deadline, then the opposition deadline, then the end of the five-year
    delegation period. -/
theorem delegation_order :
    delegationStart < delegationReportDue ∧ delegationReportDue < extensionOppositionDue ∧
    extensionOppositionDue < delegationPeriodEnd := by
  decide

/-- Art. 24: the Art. 7(3) delegated acts may be adopted from entry into force (27 January 2019),
    although the Regulation applies only from 28 January 2022. -/
theorem art24_delegated_acts_from_entry_into_force : entryIntoForce < application := by
  decide

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2(1)(c): the articles that do not apply to medicated feed and intermediate products whose
    label indicates that they are intended for export to third countries. -/
def exportExemptArticles : List Nat := [9, 16, 17, 18]

/-- Art. 2(1)(c): whether an article applies to an export-labelled product. -/
def articleAppliesToExport (n : Nat) : Bool := !exportExemptArticles.contains n

/-- Art. 2(1)(c): Arts. 9, 16, 17 and 18 are exempt for export products. -/
theorem export_exemptions :
    articleAppliesToExport 9 = false ∧ articleAppliesToExport 16 = false ∧
    articleAppliesToExport 17 = false ∧ articleAppliesToExport 18 = false := by
  decide

/-- Art. 2(1)(c) counterexample: Art. 8 (anticipated production) still applies to export products. -/
theorem export_not_exempt_art8 : articleAppliesToExport 8 = true := by
  decide

/-- Art. 2(2): a veterinary medicinal product is within the scope only once included in a
    medicated feed or an intermediate product. -/
def vmpInScope (includedInMedicatedFeedOrIntermediate : Bool) : Bool :=
  includedInMedicatedFeedOrIntermediate

/-- Art. 2(2): a veterinary medicinal product as such is outside the scope. -/
theorem vmp_alone_out_of_scope : vmpInScope false = false := rfl

/-! ## Definitions (Art. 3) -/

/-- Art. 3(2)(a): medicated feed is a feed ready to be directly fed to animals without further
    processing, a homogeneous mixture of one or more veterinary medicinal products or
    intermediate products with feed materials or compound feed. -/
def isMedicatedFeed (readyToFeedDirectly homogeneousMixture hasVmpOrIntermediate : Bool) : Bool :=
  readyToFeedDirectly && homogeneousMixture && hasVmpOrIntermediate

/-- Art. 3(2)(b): an intermediate product is not ready to be directly fed and is exclusively
    intended for the manufacture of medicated feed. -/
def isIntermediateProduct (readyToFeedDirectly homogeneousMixture exclusivelyForManufacture :
    Bool) : Bool :=
  !readyToFeedDirectly && homogeneousMixture && exclusivelyForManufacture

/-- Art. 3(2)(a) and (b): exclusivity: a product cannot be both medicated feed and an intermediate
    product, since one is ready to be fed directly and the other is not. -/
theorem medicatedFeed_xor_intermediate (ready h v e : Bool)
    (hm : isMedicatedFeed ready h v = true) (hi : isIntermediateProduct ready h e = true) :
    False := by
  unfold isMedicatedFeed at hm
  unfold isIntermediateProduct at hi
  have hr : ready = true := by
    cases ready with
    | false => simp at hm
    | true => rfl
  have hr' : ready = false := by
    cases ready with
    | false => rfl
    | true => simp at hi
  rw [hr] at hr'
  exact Bool.noConfusion hr'

/-- Art. 3(2)(c): non-target feed is feed, whether medicated or not, not intended to contain a
    specific active substance. -/
def isNonTargetFeed (intendedToContainActiveSubstance : Bool) : Bool :=
  !intendedToContainActiveSubstance

/-- Art. 3(2)(d): cross-contamination is contamination of a non-target feed with an active
    substance originating from the previous use of the facilities or equipment. -/
def isCrossContamination (nonTargetFeed previousUseOfFacilities : Bool) : Bool :=
  nonTargetFeed && previousUseOfFacilities

/-- Art. 3(2)(e) to (g) with Arts. 4, 8, 10 and 13: the kinds of feed business operators. -/
inductive OperatorKind where
  /-- A feed mill or other fixed establishment manufacturing medicated feed. -/
  | feedMill
  /-- Art. 3(2)(f): a specifically equipped vehicle for the manufacture of medicated feed. -/
  | mobileMixer
  /-- Art. 3(2)(g): manufacturing medicated feed for the exclusive use on its farm. -/
  | onFarmMixer
  /-- Art. 4(2) and Art. 13(2)(a): only buys, stores or transports medicated feed for the
      exclusive use on the own farm. -/
  | farmerOwnUse
  /-- Art. 13(2)(b): acts solely as a trader, without holding the products in own premises. -/
  | traderNoPremises
  /-- Art. 13(2)(c): only transports or stores medicated feed in sealed packages or
      containers. -/
  | sealedTransportOrStorage
  deriving DecidableEq, Repr

/-- Art. 3(1)(c) with Art. 16: the animal classes on which prescription validity and the
    single-treatment rule turn. -/
inductive AnimalClass where
  /-- Food-producing animals. -/
  | foodProducing
  /-- Fur animals. -/
  | fur
  /-- Non-food-producing animals other than fur animals. -/
  | nonFoodOther
  deriving DecidableEq, Repr

/-! ## General obligations (Art. 4) -/

/-- Art. 4(1): manufacture, storage, transport and placing on the market in compliance with
    Annex I; Art. 4(2): the own-farm farmer is exempt. -/
def annexIComplianceRequired (k : OperatorKind) : Bool := k != .farmerOwnUse

/-- Art. 4(2) second subparagraph: Section 5 of Annex I (storage and transport) applies also to
    farmers that only buy, store or transport medicated feed for the exclusive use on their
    farm. -/
def annexISection5Required (_k : OperatorKind) : Bool := true

/-- Art. 4(2): the own-farm farmer is exempt from Art. 4(1) but not from Annex I Section 5. -/
theorem farmer_exemption :
    annexIComplianceRequired .farmerOwnUse = false ∧ annexISection5Required .farmerOwnUse = true :=
  ⟨rfl, rfl⟩

/-! ## Composition (Art. 5) -/

/-- Art. 5: the composition checks the manufacturing feed business operator must ensure. -/
structure CompositionCheck where
  /-- Art. 5(1): the veterinary medicinal product is authorised for the purpose of the
      manufacture of medicated feed. -/
  vmpAuthorised : Bool
  /-- Art. 5(2)(a): manufacture complies with the veterinary prescription or, under Art. 8,
      the summary of product characteristics, including known interactions. -/
  followsPrescriptionOrSpc : Bool
  /-- Art. 5(2)(b): no coccidiostat or histomonostat feed additive already used as active
      substance in the veterinary medicinal product is incorporated. -/
  noCoccidiostatDuplication : Bool
  /-- Art. 5(2)(c): the total content of an active substance also present in a feed additive does
      not exceed the maximum in the prescription or the summary of product characteristics. -/
  totalWithinMaximum : Bool
  /-- Art. 5(2)(d): the mixture is stable for the entire storage life and respects the expiry
      date of the veterinary medicinal product. -/
  stableMixture : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1) and (2): all five composition checks are required. -/
def compositionCompliant (c : CompositionCheck) : Bool :=
  c.vmpAuthorised && c.followsPrescriptionOrSpc && c.noCoccidiostatDuplication &&
  c.totalWithinMaximum && c.stableMixture

/-- Art. 5(1): an unauthorised veterinary medicinal product can never be used. -/
theorem unauthorised_vmp_refused (c : CompositionCheck) (h : c.vmpAuthorised = false) :
    compositionCompliant c = false := by
  simp [compositionCompliant, h]

/-- Art. 5(2)(c) counterexample: exceeding the maximum total content fails even if the product is
    authorised. -/
theorem over_maximum_refused (c : CompositionCheck) (h : c.totalWithinMaximum = false) :
    compositionCompliant c = false := by
  simp [compositionCompliant, h]

/-! ## Homogeneity (Art. 6) -/

/-- Art. 6(1): the veterinary medicinal product must be homogeneously dispersed in the medicated
    feed and in the intermediate product. -/
def homogeneityRequired (dispersionHomogeneous : Bool) : Bool := dispersionHomogeneous

/-- Art. 6(1): a non-homogeneous batch fails the requirement. -/
theorem nonhomogeneous_fails : homogeneityRequired false = false := rfl

/-- Art. 6(2): the Commission may establish criteria for homogeneous dispersion by implementing
    acts under the Art. 21(2) examination procedure; the operator's own checks (Annex I Section 4)
  apply meanwhile. -/
def homogeneityCriteriaMayBeSet : Bool := true

/-! ## Cross-contamination (Art. 7, Annex II) -/

/-- Annex II: the 24 antimicrobial active substances for which Art. 7(3) requires specific
    maximum levels of cross-contamination in non-target feed by 28 January 2023. -/
def annexII : List String :=
  ["Amoxicillin", "Amprolium", "Apramycin", "Chlortetracycline", "Colistin", "Doxycycline",
   "Florfenicol", "Flumequine", "Lincomycin", "Neomycin", "Spectinomycin", "Sulfonamides",
   "Tetracycline", "Oxytetracycline", "Oxolinic acid", "Paromomycin", "Penicillin V", "Tiamulin",
   "Tiamfenicol", "Tilmicosin", "Trimethoprim", "Tylosin", "Valnemulin", "Tylvalosin"]

/-- Annex II: 24 active substances, all distinct. -/
theorem annexII_complete : annexII.length = 24 ∧ annexII.eraseDups.length = 24 := by
  decide

/-- Annex II: membership; non-vacuous and closed. -/
theorem annexII_membership :
    "Colistin" ∈ annexII ∧ "Tylvalosin" ∈ annexII ∧ !("Aspirin" ∈ annexII) := by
  decide

/-- Art. 7(1): the operator must apply measures to avoid cross-contamination of non-target
    feed. -/
def crossContaminationMeasuresApplied (measuresApplied : Bool) : Bool := measuresApplied

/-- Art. 7(5): until maximum levels of cross-contamination are established under Art. 7(2) and
    (3), Member States may apply national maximum levels. -/
def nationalMaximumLevelsMayApply (unionLevelsEstablished : Bool) : Bool :=
  !unionLevelsEstablished

/-- Art. 7(3): the Annex II antimicrobial maximum levels were due by 28 January 2023, after the
    date of application (28 January 2022). -/
theorem art7_3_deadline_after_application : application < crossContaminationLevelsDue := by
  decide

/-! ## Anticipated production (Art. 8) -/

/-- Art. 8: medicated feed and intermediate products may be manufactured and placed on the
    market before the prescription is issued, except for supply to the animal keeper, and never for
    on-farm mixers, mobile mixers, or manufacture with veterinary medicinal products intended to
    be used under Art. 112 or 113 of Regulation (EU) 2019/6. -/
def anticipatedProductionAllowed (k : OperatorKind) (vmpArt112or113 : Bool) : Bool :=
  k != .onFarmMixer && k != .mobileMixer && !vmpArt112or113

/-- Art. 8: on-farm mixers and mobile mixers may not produce in anticipation of a prescription. -/
theorem no_anticipation_for_mixers (v : Bool) :
    anticipatedProductionAllowed .onFarmMixer v = false ∧
    anticipatedProductionAllowed .mobileMixer v = false :=
  ⟨rfl, rfl⟩

/-- Art. 8: a feed mill may produce in anticipation unless the product uses an Art. 112 or 113
    veterinary medicinal product. -/
theorem anticipation_feedMill :
    anticipatedProductionAllowed .feedMill false = true ∧
    anticipatedProductionAllowed .feedMill true = false :=
  ⟨rfl, rfl⟩

/-! ## Labelling (Art. 9, Annexes III and IV) -/

/-- Annex III: the particulars the label of medicated feed and intermediate products must include
    in a simple, clear and easily understandable manner (Art. 9(1)). -/
inductive LabelParticular where
  /-- Annex III (1): the expression "Medicated feed" or "Intermediate product for the
      manufacturing of medicated feed". -/
  | expression
  /-- Annex III (2): the approval number of the feed business operator responsible for the
      labelling (or the manufacturer's name, address or approval number). -/
  | approvalNumber
  /-- Annex III (3): active substances with name and added amount (mg/kg) and veterinary
      medicinal products with marketing authorisation number and holder, under "medication". -/
  | medication
  /-- Annex III (4): contra-indications and adverse events necessary for the use. -/
  | contraindications
  /-- Annex III (5): for food-producing animals, the withdrawal period or "no withdrawal
      period". -/
  | withdrawalPeriod
  /-- Annex III (6): for non-food-producing animals except fur animals, the warnings that the
      feed is only for treatment and must be kept out of the sight and reach of children. -/
  | nonFoodWarnings
  /-- Annex III (7): a free telephone number or other means to obtain the package leaflet. -/
  | communicationMeans
  /-- Annex III (8): instructions for use per the prescription or the summary of product
      characteristics. -/
  | instructions
  /-- Annex III (9): the minimum storage life ("use before ...") and special storage precautions. -/
  | storageLife
  /-- Annex III (10): the warning that inappropriate disposal poses serious threats to the
      environment and may contribute to antimicrobial resistance. -/
  | disposalWarning
  deriving DecidableEq, Repr

/-- Annex III: all ten particulars, in the order of the Annex. -/
def annexIII : List LabelParticular :=
  [.expression, .approvalNumber, .medication, .contraindications, .withdrawalPeriod,
   .nonFoodWarnings, .communicationMeans, .instructions, .storageLife, .disposalWarning]

/-- Annex III: the list is complete: ten particulars. -/
theorem annexIII_count : annexIII.length = 10 ∧ ∀ p, p ∈ annexIII := by
  refine ⟨rfl, fun p => ?_⟩
  cases p <;> decide

/-- Art. 9(1): the label must include every Annex III particular. -/
def labelCompliant (items : List LabelParticular) : Bool := annexIII.all items.contains

/-- Art. 9(1) counterexample: a label missing the disposal warning is not compliant. -/
theorem missing_disposal_warning :
    labelCompliant (annexIII.erase .disposalWarning) = false := by
  decide

/-- Art. 9(2): containers used instead of packages are accompanied by a document complying with
    Art. 9(1). -/
def containerDocumentCompliant (documentComplies : Bool) : Bool := documentComplies

/-- Art. 9(3) and Annex IV: permitted tolerance between the labelled content and the content
    analysed in official controls, in basis points of the labelled content (10 % = 1000 bp).
    Antimicrobial active substances: 10 %. Other active substances: ±10 % above 500 mg/kg,
    ±20 % at or below 500 mg/kg. -/
def toleranceBp (antimicrobial : Bool) (mgPerKg : Nat) : Nat :=
  if antimicrobial then 1000 else if 500 < mgPerKg then 1000 else 2000

/-- Annex IV: antimicrobials always get the 10 % tolerance, whatever the concentration. -/
theorem antimicrobial_tolerance (mgPerKg : Nat) : toleranceBp true mgPerKg = 1000 := by
  simp [toleranceBp]

/-- Annex IV: the 500 mg/kg boundary: at 500 mg/kg the ±20 % tolerance applies, above it ±10 %. -/
theorem tolerance_boundary :
    toleranceBp false 500 = 2000 ∧ toleranceBp false 501 = 1000 := by
  decide

/-- Annex IV: if the ±20 % tolerance applies at concentration `b`, it also applies at any lower
    concentration (monotonicity). -/
theorem tolerance_antitone {a b : Nat} (h : a ≤ b) (hb : toleranceBp false b = 2000) :
    toleranceBp false a = 2000 := by
  simp [toleranceBp] at hb ⊢
  omega

/-- Art. 9(3) and Annex IV: whether an analysed content is within the permitted tolerance of the
    labelled content. Quantities in mg/kg, tolerance in basis points of the labelled content:
    10000 * |analysed - labelled| ≤ toleranceBp * labelled. -/
def withinTolerance (labelled analysed tolBp : Nat) : Bool :=
  10000 * (if labelled < analysed then analysed - labelled else labelled - analysed)
    ≤ tolBp * labelled

/-- Annex IV worked example: a label of 1000 mg/kg of an antimicrobial (10 % tolerance) admits an
    analysed content of 1100 mg/kg but not 1101 mg/kg. -/
theorem tolerance_example :
    withinTolerance 1000 1100 (toleranceBp true 1000) = true ∧
    withinTolerance 1000 1101 (toleranceBp true 1000) = false := by
  decide

/-! ## Packaging (Art. 10) -/

/-- Art. 10(1): medicated feed and intermediate products are placed on the market only in sealed
    packages or containers whose seal is damaged and cannot be reused on opening; packages are
    not reused. -/
def sealedRequired (sealed sealDamagedOnOpening notReused : Bool) : Bool :=
  sealed && sealDamagedOnOpening && notReused

/-- Art. 10(2): the sealed-packaging requirement does not apply to mobile mixers that supply
    medicated feed directly to the animal keeper. -/
def packagingExemption (k : OperatorKind) (directSupplyToKeeper : Bool) : Bool :=
  k == .mobileMixer && directSupplyToKeeper

/-- Art. 10: a feed mill must use sealed packaging; a mobile mixer supplying directly to the
    keeper is exempt. -/
theorem packaging_rules :
    packagingExemption .feedMill true = false ∧ packagingExemption .mobileMixer true = true ∧
    packagingExemption .mobileMixer false = false :=
  ⟨rfl, rfl, rfl⟩

/-! ## Advertising (Art. 11) -/

/-- Art. 11(1): advertising of medicated feed and intermediate products is prohibited, except
    advertising made exclusively to veterinarians. -/
def advertisingAllowed (exclusivelyVeterinarians : Bool) : Bool := exclusivelyVeterinarians

/-- Art. 11(3) and (4): medicated feed is not distributed for promotional purposes except small
    quantities of samples, and never when it contains antimicrobial veterinary medicinal
    products. -/
def promotionalDistributionAllowed (antimicrobial smallSamples : Bool) : Bool :=
  !antimicrobial && smallSamples

/-- Art. 11(4): antimicrobial medicated feed is never distributed as samples. -/
theorem antimicrobial_never_sampled : promotionalDistributionAllowed true true = false := rfl

/-- Art. 11(2) and (5): advertising must not mislead; samples are labelled as samples and given
    directly to veterinarians. -/
def sampleRulesOk (notMisleading labelledAsSample givenDirectlyToVets : Bool) : Bool :=
  notMisleading && labelledAsSample && givenDirectlyToVets

/-! ## Intra-Union trade and import (Art. 12) -/

/-- Art. 12(1) and (2): the veterinary medicinal products used for the manufacture must be
    allowed for use, under Regulation (EU) 2019/6, in the Member State of use (the destination
    Member State for intra-Union distribution, the Member State of use for import). -/
def memberStateOfUseAllowed (vmpAllowedInMemberStateOfUse : Bool) : Bool :=
  vmpAllowedInMemberStateOfUse

/-- Art. 12 counterexample: distribution or import with a product not allowed in the Member State
    of use is unlawful. -/
theorem not_allowed_in_member_state : memberStateOfUseAllowed false = false := rfl

/-! ## Approval of establishments (Arts. 13 and 14) -/

/-- Art. 13(1) and (2): approval by the competent authority is required unless the operator falls
    under one of the three exemptions of Art. 13(2)(a) to (c). -/
def approvalRequired (k : OperatorKind) : Bool :=
  k != .farmerOwnUse && k != .traderNoPremises && k != .sealedTransportOrStorage

/-- Art. 13(2): the three exemptions from the approval obligation. -/
theorem approval_exemptions :
    approvalRequired .farmerOwnUse = false ∧ approvalRequired .traderNoPremises = false ∧
    approvalRequired .sealedTransportOrStorage = false := by
  decide

/-- Art. 13(1): feed mills, mobile mixers and on-farm mixers need approval. -/
theorem approval_required_for_producers :
    approvalRequired .feedMill = true ∧ approvalRequired .mobileMixer = true ∧
    approvalRequired .onFarmMixer = true := by
  decide

/-- Art. 13(3): approval only where an on-site visit prior to start-up has demonstrated that the
    system meets the specific requirements of Chapter II. -/
def approvalConditionsMet (onSiteVisitDone compliantWithChapterII : Bool) : Bool :=
  onSiteVisitDone && compliantWithChapterII

/-- Art. 13(4): a mobile mixer placing medicated feed on the market in a Member State different
    from the one where it is approved must notify that activity to the competent authority there. -/
def notificationRequired (k : OperatorKind) (otherMemberState : Bool) : Bool :=
  k == .mobileMixer && otherMemberState

/-- Art. 13(5): national procedures must make the activities of retailers of medicated feed for
    pets and of keepers of fur animals feeding animals with medicated feed available to the
    competent authorities. -/
def nationalProcedureForPetRetailersAndFurKeepers (inPlace : Bool) : Bool := inPlace

/-- Art. 14: approved establishments are recorded in a national list under an individual
    identifying number attributed in the form set out in Chapter II of Annex V to Regulation
    (EC) No 183/2005. -/
def nationalListEntry (hasIdentifyingNumber : Bool) : Bool := hasIdentifyingNumber

/-! ## Transitional approval measures (Art. 15) -/

/-- Art. 15(1): an establishment already approved under Directive 90/167/EEC (or otherwise
    authorised) may continue its activities subject to a declaration submitted by 28 July 2022;
    before the deadline the activity may continue in any case. -/
def mayContinueUnderTransitional (declarationSubmitted : Bool) (today : Date) : Bool :=
  declarationSubmitted || decide (today ≤ approvalDeclarationDue)

/-- Art. 15(2): where the declaration is not submitted within the period, the competent
    authority suspends the existing approval. -/
def suspensionRequired (declarationSubmitted : Bool) (today : Date) : Bool :=
  !declarationSubmitted && decide (approvalDeclarationDue < today)

/-- Art. 15: on 29 July 2022 an establishment that did not submit the declaration must be
    suspended; one that did may continue. -/
theorem art15_suspension :
    suspensionRequired false ⟨2022, 7, 29⟩ = true ∧
    mayContinueUnderTransitional true ⟨2022, 7, 29⟩ = true ∧
    mayContinueUnderTransitional false ⟨2022, 7, 28⟩ = true := by
  decide

/-! ## Prescription: calendar helpers and validity (Art. 16(7) and (8)) -/

/-- Helper: every month has at least 28 days. -/
theorem daysInMonth_ge_28 (y m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 12) : 28 ≤ daysInMonth y m := by
  unfold daysInMonth
  split
  · split <;> omega
  · split
    · omega
    · split <;> omega

/-- Helper: adding more months to a valid date gives a strictly larger lexicographic key. -/
theorem addMonths_key_lt {d : Date} (hd : d.Valid) {a b : Nat} (h : a < b) :
    (d.addMonths a).key < (d.addMonths b).key := by
  have h5 := hd.2.2.2.2
  have h6 := daysInMonth_le d.year d.month
  simp only [Date.addMonths, Date.key]
  omega

/-- Helper: adding one month to a valid date always adds at least 28 days. -/
theorem addMonths_one_ge_28 (d : Date) (hd : d.Valid) :
    d.toDays + 28 ≤ (d.addMonths 1).toDays := by
  have hy := hd.1
  have hm1 := hd.2.1
  have hm2 := hd.2.2.1
  have hd2 := hd.2.2.2.2
  have h28 : 28 ≤ daysInMonth d.year d.month := daysInMonth_ge_28 d.year d.month hm1 hm2
  have hv1 := Date.addMonths_valid hd 1
  have h28' : 28 ≤ daysInMonth (d.addMonths 1).year (d.addMonths 1).month :=
    daysInMonth_ge_28 _ _ hv1.2.1 hv1.2.2.1
  have hstart : daysBeforeYear (d.addMonths 1).year + daysBeforeMonth (d.addMonths 1).year
      (d.addMonths 1).month =
      daysBeforeYear d.year + daysBeforeMonth d.year d.month + daysInMonth d.year d.month := by
    simp only [Date.addMonths]
    by_cases h12 : d.month = 12
    · have e1 : (d.year * 12 + (d.month - 1) + 1) / 12 = d.year + 1 := by omega
      have e2 : (d.year * 12 + (d.month - 1) + 1) % 12 + 1 = 1 := by omega
      rw [e1, e2, h12]
      rw [daysBeforeYear_succ d.year hy, ← daysBeforeMonth_twelve d.year]
      have h0 : daysBeforeMonth (d.year + 1) 1 = 0 := by simp [daysBeforeMonth, daysInMonth]
      rw [h0]
      omega
    · have e1 : (d.year * 12 + (d.month - 1) + 1) / 12 = d.year := by omega
      have e2 : (d.year * 12 + (d.month - 1) + 1) % 12 + 1 = d.month + 1 := by omega
      rw [e1, e2]
      simp only [daysBeforeMonth]
      omega
  show daysBeforeYear d.year + daysBeforeMonth d.year d.month + (d.day - 1) + 28 ≤
    daysBeforeYear (d.addMonths 1).year + daysBeforeMonth (d.addMonths 1).year
      (d.addMonths 1).month +
    (min d.day (daysInMonth (d.addMonths 1).year (d.addMonths 1).month) - 1)
  rcases Nat.lt_or_ge d.day (daysInMonth (d.addMonths 1).year (d.addMonths 1).month) with hlt | hle
  · rw [Nat.min_eq_left (Nat.le_of_lt hlt)]; omega
  · rw [Nat.min_eq_right hle]; omega

/-- Art. 16(8): for any date of issuance, five days is strictly shorter than three weeks, and
    three weeks strictly shorter than six months. -/
theorem validity_periods_ordered (d : Date) (hd : d.Valid) :
    (Period.days 5).lastDay d < (Period.weeks 3).lastDay d ∧
    (Period.weeks 3).lastDay d < (Period.months 6).lastDay d := by
  have h56 : (Period.days 5).lastDay d < (Period.weeks 3).lastDay d := by
    show d.toDays + 5 < d.toDays + 21; omega
  have h36 : (Period.weeks 3).lastDay d < (Period.months 6).lastDay d := by
    have hk := addMonths_key_lt hd (by omega : 1 < 6)
    have hle : (d.addMonths 1).toDays ≤ (d.addMonths 6).toDays :=
      Date.toDays_le_of_key_le (Date.addMonths_valid hd 1) (Date.addMonths_valid hd 6)
        (Nat.le_of_lt hk)
    have hge := addMonths_one_ge_28 d hd
    show d.toDays + 21 < (d.addMonths 6).toDays
    omega
  exact ⟨h56, h36⟩

/-- Art. 16(7): two weeks is always strictly shorter than one month. -/
theorem antibiotic_treatment_shorter (d : Date) (hd : d.Valid) :
    (Period.weeks 2).lastDay d < (Period.months 1).lastDay d := by
  have hge := addMonths_one_ge_28 d hd
  show d.toDays + 14 < (d.addMonths 1).toDays
  omega

/-! ## Prescription (Art. 16, Annex V) -/

/-- Art. 16(2) to (5): the basis on which a veterinary prescription for medicated feed may be
    issued. -/
inductive PrescriptionBasis where
  /-- Art. 16(2): after a clinical examination or other proper assessment of the health
      status by a veterinarian, and only for a diagnosed disease. -/
  | diagnosedDisease
  /-- Art. 16(3): immunological veterinary medicinal products, also in the absence of a diagnosed
      disease. -/
  | immunological
  /-- Art. 16(4): antiparasitics without antimicrobial effects, based on the knowledge of the
      parasite infestation status of the animal or group of animals. -/
  | antiparasiticInfestation
  /-- Art. 16(5): issued by a professional person qualified to do so other than a veterinarian,
      allowed by national law applicable on 27 January 2019. -/
  | qualifiedProfessional
  deriving DecidableEq, Repr

/-- Art. 16(8): the maximum validity of a prescription as a period running from the date of
    issuance: five days for medicated feed containing antimicrobial veterinary medicinal
    products; three weeks for food-producing animals and fur animals; six months for
    non-food-producing animals other than fur animals. -/
def prescriptionValidity (a : AnimalClass) (containsAntimicrobial : Bool) : Period :=
  if containsAntimicrobial then .days 5
  else match a with
    | .foodProducing => .weeks 3
    | .fur => .weeks 3
    | .nonFoodOther => .months 6

/-- Art. 16(8): the last day on which a prescription issued on `issued` is valid. -/
def prescriptionLastValidDay (issued : Date) (a : AnimalClass) (containsAntimicrobial : Bool) :
    Nat :=
  (prescriptionValidity a containsAntimicrobial).lastDay issued

/-- Art. 16(8): a prescription for medicated feed containing antimicrobials is valid for five
    days whatever the animal class. -/
theorem antimicrobial_validity_five_days (a : AnimalClass) :
    prescriptionValidity a true = .days 5 := by
  cases a <;> rfl

/-- Art. 16: a veterinary prescription for medicated feed, with the facts the validity and use
    rules turn on. -/
structure Prescription where
  /-- Art. 16(2) to (5): the basis of issuance. -/
  basis : PrescriptionBasis
  /-- The date of issuance. -/
  issued : Date
  /-- The class of the animals treated. -/
  animalClass : AnimalClass
  /-- Art. 16(9): number of veterinary medicinal products containing antimicrobials in the
      prescribed medicated feed. -/
  antimicrobialVmps : Nat
  /-- Whether the medicated feed contains an antibiotic (Art. 16(7)). -/
  containsAntibiotic : Bool
  /-- Art. 16(10)(c): share of the daily feed ration covered by the medicated feed, on a dry
      matter basis, in basis points. -/
  dailyRationBp : Nat
  /-- Whether the target animals are ruminants (Art. 16(10)(c)). -/
  ruminants : Bool
  /-- Art. 16(10)(c) for ruminants: share of the complementary feed containing the daily dose, in
      basis points. -/
  complementaryFeedBp : Nat
  /-- Whether the complementary feed is mineral feed (Art. 16(10)(c) exception). -/
  mineralFeed : Bool
  deriving DecidableEq, Repr

/-- Art. 16(8): whether the prescribed medicated feed contains antimicrobial veterinary
    medicinal products. -/
def Prescription.containsAntimicrobial (p : Prescription) : Bool := 0 < p.antimicrobialVmps

/-- Art. 16(1) and (8): the supply of medicated feed to an animal keeper is subject to a valid
    veterinary prescription; `validOn` says whether the prescription is valid on day `d`. -/
def Prescription.validOn (p : Prescription) (d : Date) : Bool :=
  decide (d.toDays ≤ prescriptionLastValidDay p.issued p.animalClass p.containsAntimicrobial)

/-- Art. 16(9): the veterinarian shall not prescribe medicated feed with more than one veterinary
    medicinal product containing antimicrobials. -/
def atMostOneAntimicrobial (p : Prescription) : Bool := p.antimicrobialVmps ≤ 1

/-- Art. 16(10)(c): the medicated feed containing the dosage must correspond to at least 50 %
    (5000 basis points) of the daily feed ration on a dry matter basis. -/
def rationShareOk (bp : Nat) : Bool := 5000 ≤ bp

/-- Art. 16(10)(c): for ruminants, the daily dose must be contained in at least 50 % (5000 bp) of
    the complementary feed, except for mineral feed. -/
def ruminantShareOk (bp : Nat) (mineralFeed : Bool) : Bool := mineralFeed || 5000 ≤ bp

/-- Art. 16(7) first sentence: except for non-food-producing animals other than fur animals,
    medicated feed shall not be used for more than one treatment under the same prescription. -/
def singleTreatmentOnly (a : AnimalClass) : Bool :=
  match a with
  | .foodProducing => true
  | .fur => true
  | .nonFoodOther => false

/-- Art. 16(7): the single-treatment rule applies to food-producing and fur animals only. -/
theorem single_treatment_rule :
    singleTreatmentOnly .foodProducing = true ∧ singleTreatmentOnly .fur = true ∧
    singleTreatmentOnly .nonFoodOther = false :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 16(8) worked example: a prescription issued 28 January 2022 for medicated feed
    containing an antimicrobial is valid on 2 February 2022 (five days) but not on
    3 February 2022, whatever the animal class. -/
theorem antimicrobial_prescription_window (a : AnimalClass) :
    (Prescription.validOn
      { basis := .diagnosedDisease, issued := ⟨2022, 1, 28⟩, animalClass := a,
        antimicrobialVmps := 1, containsAntibiotic := true, dailyRationBp := 5000,
        ruminants := false, complementaryFeedBp := 0, mineralFeed := false }
      ⟨2022, 2, 2⟩) = true ∧
    (Prescription.validOn
      { basis := .diagnosedDisease, issued := ⟨2022, 1, 28⟩, animalClass := a,
        antimicrobialVmps := 1, containsAntibiotic := true, dailyRationBp := 5000,
        ruminants := false, complementaryFeedBp := 0, mineralFeed := false }
      ⟨2022, 2, 3⟩) = false := by
  cases a <;> decide

/-- Art. 16(5): a prescription issued by a qualified professional person other than a
    veterinarian excludes antimicrobial veterinary medicinal products and is valid only in the
    issuing Member State. -/
def professionalPrescriptionConstraints (containsAntimicrobial sameMemberState : Bool) : Bool :=
  !containsAntimicrobial && sameMemberState

/-- Art. 16(5): professional prescriptions with antimicrobials are never allowed. -/
theorem professional_excludes_antimicrobials :
    professionalPrescriptionConstraints true true = false := rfl

/-- Art. 16(11): prescriptions issued under Art. 16(2), (3) and (4) are recognised throughout
    the Union; Art. 16(5) prescriptions are valid only in the issuing Member State. -/
def recognisedThroughoutUnion (b : PrescriptionBasis) : Bool :=
  match b with
  | .diagnosedDisease | .immunological | .antiparasiticInfestation => true
  | .qualifiedProfessional => false

/-- Art. 16(11): the recognition rule per basis. -/
theorem recognition_rule :
    recognisedThroughoutUnion .diagnosedDisease = true ∧
    recognisedThroughoutUnion .immunological = true ∧
    recognisedThroughoutUnion .antiparasiticInfestation = true ∧
    recognisedThroughoutUnion .qualifiedProfessional = false :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Annex V: the information to be included in the veterinary prescription for medicated feed
    (Art. 16(6)). -/
inductive PrescriptionInfo where
  /-- Annex V (1): full name and contact details of the veterinarian. -/
  | veterinarianDetails
  /-- Annex V (2): issue date, unique number, expiry date and signature. -/
  | issueDateNumberExpiry
  /-- Annex V (3): full name and contact details of the animal keeper. -/
  | keeperDetails
  /-- Annex V (4): identification and number of the animals. -/
  | animalIdentification
  /-- Annex V (5): diagnosed disease to be treated (or to be prevented). -/
  | disease
  /-- Annex V (6): designation of the veterinary medicinal products and active substances. -/
  | vmpDesignation
  /-- Annex V (7): statement if prescribed under Art. 107(4), 112, 113 or 114 of Regulation (EU)
      2019/6. -/
  | cascadeStatement
  /-- Annex V (8): inclusion rate of the products and active substances. -/
  | inclusionRate
  /-- Annex V (9): quantity of medicated feed. -/
  | quantity
  /-- Annex V (10): instructions for use, including the duration of the treatment. -/
  | instructionsForUse
  /-- Annex V (11): percentage of medicated feed in the daily ration. -/
  | dailyRationShare
  /-- Annex V (12): for food-producing animals, the withdrawal period. -/
  | withdrawalPeriod
  /-- Annex V (13): warnings necessary for proper use, including prudent use of antimicrobials. -/
  | warnings
  /-- Annex V (14): for food-producing animals and fur animals, "This prescription shall not be
      re-used". -/
  | noReuseMention
  /-- Annex V (15): details to be completed by the supplier or on-farm mixer. -/
  | supplierDetails
  /-- Annex V (16): signature of the supplier or on-farm mixer. -/
  | supplierSignature
  deriving DecidableEq, Repr

/-- Annex V: all sixteen items, in the order of the Annex. -/
def annexV : List PrescriptionInfo :=
  [.veterinarianDetails, .issueDateNumberExpiry, .keeperDetails, .animalIdentification,
   .disease, .vmpDesignation, .cascadeStatement, .inclusionRate, .quantity, .instructionsForUse,
   .dailyRationShare, .withdrawalPeriod, .warnings, .noReuseMention, .supplierDetails,
   .supplierSignature]

/-- Annex V: the list is complete: sixteen items. -/
theorem annexV_count : annexV.length = 16 ∧ ∀ p, p ∈ annexV := by
  refine ⟨rfl, fun p => ?_⟩
  cases p <;> decide

/-- Art. 16(6) and Art. 17(7): the end of the five-year record-keeping period (60 months) from
    the date of issuance or administration. -/
def recordRetentionEnd (startDate : Date) : Date := startDate.addMonths 60

/-- Art. 16(6) and Art. 17(7): the five-year record retention always outlasts the longest
    prescription validity (six months). -/
theorem retention_outlasts_validity (d : Date) (hd : d.Valid) :
    (Period.months 6).lastDay d < (recordRetentionEnd d).toDays := by
  have hk := addMonths_key_lt hd (by omega : 6 < 60)
  simp only [recordRetentionEnd]
  exact Date.toDays_lt_of_key_lt (Date.addMonths_valid hd 6) (Date.addMonths_valid hd 60) hk

/-- Art. 16(12): the Commission may set a model format for the Annex V information, also made
    available in electronic version, by implementing acts under Art. 21(2). -/
def modelFormatMayBeSetElectronically : Bool := true

/-! ## Use (Art. 17) -/

/-- Art. 17(1) and (2): the prescribed medicated feed is used only for the animals of the
    prescription, only in accordance with the prescription, taking measures to avoid
    cross-contamination, only for the identified animals, and never when expired. -/
def useCompliant (perPrescription identifiedAnimals noCrossContamination notExpired : Bool) :
    Bool :=
  perPrescription && identifiedAnimals && noCrossContamination && notExpired

/-- Art. 17(3): medicated feed containing antimicrobial veterinary medicinal products shall not be
    used for prophylaxis. -/
def prophylaxisAllowed (containsAntimicrobial : Bool) : Bool := !containsAntimicrobial

/-- Art. 17(3): the prophylaxis ban bites exactly for antimicrobials. -/
theorem no_prophylaxis_for_antimicrobials :
    prophylaxisAllowed true = false ∧ prophylaxisAllowed false = true :=
  ⟨rfl, rfl⟩

/-- Art. 17(6): the keeper of food-producing animals ensures compliance with the withdrawal
    period provided for in the prescription. -/
def withdrawalPeriodRespected (withdrawalPeriodElapsed : Bool) : Bool := withdrawalPeriodElapsed

/-! ## Collection or discard systems (Art. 18) -/

/-- Art. 18: Member States ensure appropriate collection or discard systems for expired or
    surplus medicated feed and intermediate products, consult relevant stakeholders and make the
    location of collection or discard points available. -/
def collectionSystemInPlace (systemsInPlace stakeholdersConsulted infoAvailable : Bool) : Bool :=
  systemsInPlace && stakeholdersConsulted && infoAvailable

/-! ## Delegated acts, committee and penalties (Arts. 19 to 22) -/

/-- Art. 19: the Commission may amend these annexes by delegated acts under Art. 20. -/
def amendableAnnexes : List Nat := [1, 2, 3, 4, 5]

/-- Art. 19: Annexes I to V are amendable. -/
theorem annexes_I_to_V_amendable : amendableAnnexes = [1, 2, 3, 4, 5] := rfl

/-- Art. 20(3): revocation of the delegation by the European Parliament or the Council takes
    effect the day following publication in the Official Journal (or later as specified) and does
    not affect delegated acts already in force. -/
def revocationEffect (dayAfterPublication existingActsUnaffected : Bool) : Bool :=
  dayAfterPublication && existingActsUnaffected

/-- Art. 20(6): the objection period after notification of a delegated act is two months,
    extended by two months at the initiative of the European Parliament or the Council. -/
def objectionPeriod (extended : Bool) : Period := .months (if extended then 4 else 2)

/-- Art. 20(6): the objection period is two months, or four when extended. -/
theorem objection_period_length :
    objectionPeriod false = .months 2 ∧ objectionPeriod true = .months 4 :=
  ⟨rfl, rfl⟩

/-- Art. 21(1) and (2): the Commission is assisted by the Standing Committee on Plants, Animals,
    Food and Feed; where Art. 21(2) is referenced, Art. 5 of Regulation (EU) No 182/2011 (the
    examination procedure) applies. -/
def examinationProcedureApplies : Bool := true

/-- Art. 22(1): penalties must be effective, proportionate and dissuasive. -/
def penaltiesAdequate (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 22(2): the penalty rules were due to the Commission by 28 January 2022. -/
theorem penalties_deadline : penaltiesNotificationDue = application := rfl

/-! ## Amendment, repeal and entry into force (Arts. 23 to 26) -/

/-- Art. 23: Article 5 of Regulation (EC) No 183/2005 as amended: point (1)(c) exempts mixing of
    feed for the exclusive requirements of the own holding without veterinary medicinal products
    or intermediate products, and paragraph 2 requires compliance with Annex II when mixing with
    them. -/
def reg183_2005Art5 (onFarmMixingWithoutVmp annexIIComplied : Bool) : Bool :=
  onFarmMixingWithoutVmp || annexIIComplied

/-- Art. 23: on-farm mixing without veterinary medicinal products is exempt from Annex II; any
    other mixing (including with them) requires Annex II compliance. -/
theorem art23_effect :
    reg183_2005Art5 true false = true ∧ reg183_2005Art5 false true = true ∧
    reg183_2005Art5 false false = false :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 25: Council Directive 90/167/EEC is repealed; references to it are construed as
    references to this Regulation per the Annex VI correlation table. -/
def repealedDirective : String := "90/167/EEC"

/-- Art. 26: entry into force on the twentieth day following publication (27 January 2019 for
    the OJ of 7 January 2019), application from 28 January 2022; the Regulation is binding in
    its entirety and directly applicable in all Member States. -/
theorem entry_and_application :
    published < entryIntoForce ∧ entryIntoForce = ⟨2019, 1, 27⟩ ∧ entryIntoForce < application ∧
    application = ⟨2022, 1, 28⟩ := by
  decide

end EuLaw.Agriculture.MedicatedFeed
