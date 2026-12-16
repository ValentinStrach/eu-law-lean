import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Foods treated with ionising radiation: Directive 1999/2/EC

Source: Directive 1999/2/EC of the European Parliament and of the Council of 22 February 1999
on the approximation of the laws of the Member States concerning foods and food ingredients
treated with ionising radiation, OJ L 66, 13.3.1999, p. 16, CELEX 31999L0002, ELI
<https://eur-lex.europa.eu/eli/dir/1999/2/oj>, consolidated version 01999L0002-20241127
(amended by Regulation 1882/2003, Regulation (EC) No 596/2009 and Regulation (EU) 2019/1243),
retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: scope over the manufacture, marketing and import of irradiated foodstuffs; the
  exclusion of inspection devices within 0,01 Gy (neutrons) or 0,5 Gy and 10 MeV (X-rays),
  14 MeV (neutrons), 5 MeV (others); and of sterile diets under medical supervision.
* Art. 2: irradiated foodstuffs placed on the market only if complying with the Directive.
* Art. 3: the Annex I authorisation conditions, the wholesome state, the Annex II sources and
  the Code of Practice, the Annex III dosimetry.
* Art. 4: the positive list in the implementing Directive, with the maintained national
  authorisations under the Scientific Committee's favourable opinion and dose limits.
* Art. 5: the maximum dose may be split into partial doses but not exceeded; no combination
  with a chemical treatment of the same purpose; exceptions by committee.
* Art. 6: labelling "irradiated" or "treated with ionising radiation" for the final consumer
  and mass caterers, in bulk, and for irradiated ingredients, including compound ingredients
  below 25 % (derogation from Art. 6(7) of Directive 79/112/EEC); the facility identity or
  reference number for products not intended for the final consumer; the documents always.
* Art. 7: the approved facilities, only if meeting the Codex Code of Practice and
  designating a responsible person, with the list forwarded to the Commission.
* Art. 8: the eight record items (a) to (h), kept five years.
* Art. 9: imports only from a facility on the approved list, with the documents.
* Art. 10: packaging suitable for irradiation.
* Art. 11: Annex amendments by the Treaty procedure.
* Art. 12: the committee, with a three-month period.
* Art. 13: the Scientific Committee on Food consulted on public health matters.
* Art. 14: a Member State safeguard with clear proof, maintained until the measures enter
  into force, and adaptations only to the extent necessary, limited to prohibitions or
  restrictions.
* Art. 15: transposition by 20 September 2000 (marketing permitted) and 20 March 2001
  (non-compliant products prohibited).
* Art. 16: entry into force on the seventh day following publication (OJ of 13 March 1999,
  so 20 March 1999).
* Art. 17: addressed to the Member States.
* Annex I: four authorisation conditions and four purposes.
* Annex II: gamma rays of cobalt-60 and caesium-137, X-rays at most 5 MeV and electrons at
  most 10 MeV.
* Annex III: proportionality of the radiation chemical effects up to an overall average dose
  of 10 kGy, the ratio of maximum to minimum dose not exceeding 3, and validation
  measurements carried out 3 to 5 times.

Assumptions:
* Doses are in milligray (inspection devices) or gray (the 10 kGy proportionality), energies in
  MeV, so the thresholds are exact integers.
* The maximum dose of Art. 5 is a parameter of the implementing Directive, not fixed here.
* Shares of ingredients are in percent.

Not modelled: the detailed dosimetry procedures of Annex III beyond the ratio and the
validation count, and the contents of the implementing Directive.
-/

namespace EuLaw.Food.IrradiatedFoods

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: exclusions -/

/-- The kind of radiation of an inspection device (Art. 1(2)(a)). -/
inductive InspectionKind where
  | xray
  | neutron
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2)(a): the maximum energy of an inspection device, in MeV. -/
def inspectionMaxMeV : InspectionKind → Nat
  | .xray => 10
  | .neutron => 14
  | .other => 5

/-- Art. 1(2)(a): the absorbed dose limit of an inspection device, in milligray. -/
def inspectionMaxMilliGray : InspectionKind → Nat
  | .neutron => 10
  | _ => 500

/-- Art. 1(2)(a): an inspection device is excluded within both limits. -/
def inspectionExcluded (kind : InspectionKind) (mev milliGray : Nat) : Bool :=
  decide (mev ≤ inspectionMaxMeV kind) && decide (milliGray ≤ inspectionMaxMilliGray kind)

/-- Art. 1(2)(a): neutrons are excluded up to 14 MeV and 0,01 Gy. -/
theorem neutron_at_limits : inspectionExcluded .neutron 14 10 = true := rfl

/-- Art. 1(2)(a): 11 mGy is too much for neutrons. -/
theorem neutron_above_dose : inspectionExcluded .neutron 14 11 = false := rfl

/-- Art. 1(2)(a): other devices are excluded up to 0,5 Gy. -/
theorem other_at_dose : inspectionExcluded .other 5 500 = true := rfl

/-- Art. 1(2)(a): 501 mGy is too much. -/
theorem other_above_dose : inspectionExcluded .other 5 501 = false := rfl

/-- Art. 1(2)(a): above the energy limit, no exclusion. -/
theorem xray_above_energy : inspectionExcluded .xray 11 10 = false := rfl

/-- Art. 1(2)(b): the irradiation of sterile diets is excluded where supervised medically. -/
def medicalDietExcluded (underMedicalSupervision : Bool) : Bool := underMedicalSupervision

/-- Art. 1(2)(b): a medically supervised sterile diet is excluded. -/
theorem medical_exclusion : medicalDietExcluded true = true := rfl

/-! ## Art. 3 and Annex II: sources -/

/-- Annex II: the authorised sources. -/
inductive Source where
  | gamma
  | xray
  | electrons
  deriving DecidableEq, Repr

/-- Annex II: the maximum energy of a machine source in MeV (`none`: radionuclides). -/
def sourceMaxMeV : Source → Option Nat
  | .gamma => none
  | .xray => some 5
  | .electrons => some 10

/-- Annex II: a source is used within its energy limit. -/
def sourceAllowed (s : Source) (mev : Nat) : Bool :=
  match sourceMaxMeV s with
  | none => true
  | some m => decide (mev ≤ m)

/-- Annex II: X-rays at 5 MeV are allowed. -/
theorem xray_at_5 : sourceAllowed .xray 5 = true := rfl

/-- Annex II: X-rays at 6 MeV are not. -/
theorem xray_above : sourceAllowed .xray 6 = false := rfl

/-- Annex II: electrons at 10 MeV are allowed. -/
theorem electrons_at_10 : sourceAllowed .electrons 10 = true := rfl

/-- Annex II: electrons at 11 MeV are not. -/
theorem electrons_above : sourceAllowed .electrons 11 = false := rfl

/-- Annex II: the treatment X-ray limit (5 MeV) is below the inspection-device X-ray limit
    (10 MeV) of Art. 1(2)(a). -/
theorem treatment_xray_limit_lower : sourceMaxMeV .xray = some 5 ∧ inspectionMaxMeV .xray = 10 :=
  ⟨rfl, rfl⟩

/-- Annex II: the two named radionuclides. -/
def radionuclides : List String := ["cobalt-60", "caesium-137"]

/-- Annex II: two radionuclides. -/
theorem radionuclide_count : radionuclides.length = 2 := rfl

/-! ## Arts. 3 and 4, Annex I: authorisation -/

/-- Annex I point 1: the four conditions of an authorisation. -/
def authorisationConditions : List String :=
  ["reasonable technological need", "no health hazard",
    "benefit to the consumer", "not a substitute for hygiene or good practice"]

/-- Annex I point 1: four conditions. -/
theorem condition_count : authorisationConditions.length = 4 := rfl

/-- Annex I point 2: the four purposes. -/
def irradiationPurposes : List String :=
  ["destroy pathogenic organisms", "reduce spoilage",
    "reduce losses by premature ripening, germination or sprouting",
    "rid of organisms harmful to plants"]

/-- Annex I point 2: four purposes. -/
theorem purpose_count : irradiationPurposes.length = 4 := rfl

/-- Art. 3(1): irradiation only of wholesome foodstuffs. -/
def mayIrradiate (wholesome : Bool) : Bool := wholesome

/-- Art. 3(1): unwholesome foodstuffs are not irradiated. -/
theorem unwholesome_not_irradiated : mayIrradiate false = false := rfl

/-! ## Art. 5: maximum dose and chemical treatment -/

/-- Art. 5(1): a dose within the maximum. -/
def withinMaxDose (dose maxDose : Nat) : Bool := decide (dose ≤ maxDose)

/-- Art. 5(1): exactly at the maximum is allowed. -/
theorem at_max : withinMaxDose 1000 1000 = true := rfl

/-- Art. 5(1): above it is not. -/
theorem above_max : withinMaxDose 1001 1000 = false := rfl

/-- Art. 5(1): the total of the partial doses. -/
def totalDose (doses : List Nat) : Nat := doses.foldl (· + ·) 0

/-- Art. 5(1): three partial doses. -/
theorem partial_doses : totalDose [100, 200, 300] = 600 := rfl

/-- Art. 5(1): if the maximum is below the total of the partial doses, it is exceeded. -/
theorem accumulated_over_max (maxDose : Nat) (h : maxDose < 600) :
    withinMaxDose (totalDose [100, 200, 300]) maxDose = false := by
  rw [show totalDose [100, 200, 300] = 600 from rfl]
  simp [withinMaxDose, Nat.not_le_of_lt h]

/-- Art. 5(1): no combination with a chemical treatment of the same purpose. -/
def chemicalTreatmentAllowed (samePurpose : Bool) : Bool := !samePurpose

/-- Art. 5(1): the same-purpose combination is forbidden. -/
theorem same_purpose_forbidden : chemicalTreatmentAllowed true = false := rfl

/-! ## Art. 6: labelling -/

/-- The ordinary rule of Directive 79/112/EEC: a compound ingredient below 25 % need not be
    named. -/
def ordinaryIngredientLabelled (sharePercent : Nat) : Bool := decide (25 ≤ sharePercent)

/-- Art. 6(1)(c): an irradiated ingredient is named whatever its share. -/
def irradiatedIngredientLabelled (sharePercent : Nat) : Bool := decide (0 < sharePercent)

/-- Under the ordinary rule, an ingredient of 10 % is not named. -/
theorem ordinary_exempts_10 : ordinaryIngredientLabelled 10 = false := rfl

/-- Art. 6(1)(c): an irradiated ingredient of 10 % is named. -/
theorem irradiated_10_labelled : irradiatedIngredientLabelled 10 = true := rfl

/-- Art. 6(1)(c): even below 25 %. -/
theorem irradiated_24_labelled : irradiatedIngredientLabelled 24 = true := rfl

/-- Art. 6(2): the documents accompanying the irradiated foodstuffs carry the indication. -/
def documentStatement (documents : Bool) : Bool := documents

/-! ## Art. 7: approved facilities -/

/-- Art. 7(2): an irradiation facility. -/
structure Facility where
  codexCompliant : Bool
  responsiblePerson : Bool
  deriving Repr

/-- Art. 7(2): approval needs both the Codex compliance and a responsible person. -/
def facilityApproved (f : Facility) : Bool := f.codexCompliant && f.responsiblePerson

/-- Art. 7(2): without a responsible person, no approval. -/
theorem facility_needs_responsible :
    facilityApproved { codexCompliant := true, responsiblePerson := false } = false := rfl

/-! ## Art. 8: records -/

/-- Art. 8(1): the record items (a) to (h). -/
def recordItems : List String :=
  ["foodstuffs", "batch number", "person ordering", "recipient", "date", "packaging",
    "dosimetry", "initial validation"]

/-- Art. 8(1): eight items. -/
theorem record_item_count : recordItems.length = 8 := rfl

/-- Art. 8(2): the records are kept five years. -/
def recordsKeptYears : Nat := 5

/-- Art. 8(2): kept at 5 years. -/
theorem kept_at_5 : decide (recordsKeptYears ≤ 5) = true := rfl

/-- Art. 8(2): not at 4. -/
theorem not_kept_at_4 : decide (recordsKeptYears ≤ 4) = false := rfl

/-! ## Arts. 9 and 10: imports and packaging -/

/-- Art. 9(1): an import needs an approved facility and the documents. -/
def importAllowed (approvedFacility documents : Bool) : Bool := approvedFacility && documents

/-- Art. 9(1): without the documents, no import. -/
theorem import_needs_documents : importAllowed true false = false := rfl

/-- Art. 9(1): without an approved facility, no import. -/
theorem import_needs_approval : importAllowed false true = false := rfl

/-- Art. 10: the packaging is suitable for irradiation. -/
def packagingSuitable (suitable : Bool) : Bool := suitable

/-- Art. 10: unsuitable packaging is refused. -/
theorem unsuitable_packaging_refused : packagingSuitable false = false := rfl

/-! ## Arts. 11 to 14: Annexes, committee, scientific advice, safeguard -/

/-- Art. 11: Annex amendments follow the Treaty procedure. -/
def annexAmendment (treatyProcedure : Bool) : Bool := treatyProcedure

/-- Art. 12(2): the period of the committee procedure, in months. -/
def committeeMonths : Nat := 3

/-- Art. 13: the Scientific Committee on Food is consulted on public health matters. -/
def consultScf (publicHealthMatter : Bool) : Bool := publicHealthMatter

/-- Art. 14(1): a suspension needs clear proof of danger. -/
def maySuspend (clearProof : Bool) : Bool := clearProof

/-- Art. 14(1): without clear proof, no suspension. -/
theorem no_suspension_without_proof : maySuspend false = false := rfl

/-- Art. 14(2): a Member State may keep its measures until the Commission's enter into force.
    -/
def mayMaintain (measuresInForce : Bool) : Bool := !measuresInForce

/-- Art. 14(3): an adaptation is allowed only if protective and restrictive. -/
def adaptationAllowed (protective restrictive : Bool) : Bool := protective && restrictive

/-- Art. 14(3): an adaptation widening the scope is refused. -/
theorem widening_refused : adaptationAllowed true false = false := rfl

/-! ## Art. 15: transposition -/

/-- Art. 15: marketing and use permitted by 20 September 2000. -/
def permitBy : Date := ⟨2000, 9, 20⟩

/-- Art. 15: non-compliant products prohibited by 20 March 2001. -/
def prohibitBy : Date := ⟨2001, 3, 20⟩

/-- Art. 15: the second date is later. -/
theorem transposition_order : permitBy.toDays < prohibitBy.toDays := by decide

/-! ## Art. 16: entry into force -/

/-- Publication in the Official Journal (OJ L 66, 13.3.1999, p. 16). -/
def published : Date := ⟨1999, 3, 13⟩

/-- Art. 16: entry into force on the seventh day following publication. -/
def inForce : Date := entryIntoForce published (some (.nthDayFollowing 7))

/-- Art. 16: the offset is seven days. -/
theorem inForce_offset : inForce.toDays = published.toDays + 7 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published (.nthDayFollowing 7) 7 rfl

/-- Art. 16: entry into force on 20 March 1999. -/
theorem inForce_day : inForce.toDays = (⟨1999, 3, 20⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 15: transposition comes after entry into force. -/
theorem transposition_after_entry : inForce.toDays < permitBy.toDays := by
  rw [inForce_offset]
  decide

/-! ## Annex III: dosimetry -/

/-- Annex III point 1: proportionality may be assumed up to 10 kGy (in gray). -/
def proportionalAssumed (doseGray : Nat) : Bool := decide (doseGray ≤ 10000)

/-- Annex III point 1: at 10 kGy. -/
theorem proportional_at_10kGy : proportionalAssumed 10000 = true := rfl

/-- Annex III point 1: not above. -/
theorem not_proportional_above : proportionalAssumed 10001 = false := rfl

/-- Annex III point 1: the ratio of maximum to minimum dose does not exceed 3. -/
def ratioOk (dmax dmin : Nat) : Bool := decide (dmax ≤ 3 * dmin)

/-- Annex III point 1: a ratio of exactly 3 is allowed. -/
theorem ratio_at_3 : ratioOk 30 10 = true := rfl

/-- Annex III point 1: above 3 it is not. -/
theorem ratio_above : ratioOk 31 10 = false := rfl

/-- Annex III point 2.1: validation measurements are carried out 3 to 5 times. -/
def validationCount (n : Nat) : Bool := decide (3 ≤ n) && decide (n ≤ 5)

/-- Annex III point 2.1: three measurements. -/
theorem validation_3 : validationCount 3 = true := rfl

/-- Annex III point 2.1: five measurements. -/
theorem validation_5 : validationCount 5 = true := rfl

/-- Annex III point 2.1: six measurements are outside the range. -/
theorem validation_6 : validationCount 6 = false := rfl

end EuLaw.Food.IrradiatedFoods
