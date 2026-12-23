import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.DelegationClause

/-!
# Regulation (EU) No 540/2014: sound level of motor vehicles and of replacement silencing systems

Source: Regulation (EU) No 540/2014 of the European Parliament and of the Council of 16 April 2014
on the sound level of motor vehicles and of replacement silencing systems, and amending
Directive 2007/46/EC and repealing Directive 70/157/EEC (OJ L 158, 27.5.2014, p. 131), ELI
<http://data.europa.eu/eli/reg/2014/540/oj>, CELEX 32014R0540.

Version used: the consolidated text 02014R0540-20190527 (27 May 2019), retrieved from CELLAR,
as amended by Commission Delegated Regulation (EU) 2017/1576 (M1, OJ L 239, 19.9.2017, p. 3) and
Commission Delegated Regulation (EU) 2019/839 (M2, OJ L 138, 24.5.2019, p. 70). The Regulation
amends Annexes IV, VI and XI to Directive 2007/46/EC (Art. 12) and repeals Directive 70/157/EEC
with effect from 1 July 2027 (Art. 14).

## Units

Sound levels in dB(A) as integers (the measured value is mathematically rounded to the nearest
integer before comparison, Annex III); masses in kg; power in kW; power-to-mass ratio (PMR) in
kW per 1 000 kg; engine capacity in cm3; payload in kg; speeds in rpm; dates as `EuLaw.Time.Date`.

## Checked figures and rules

* Art. 1: administrative and technical requirements for the EU type-approval of new vehicles
  of the categories of Art. 2 with regard to their sound level, and of replacement silencing
  systems for categories M1 and N1, facilitating registration, sale and entry into service.
* Art. 2: scope is categories M1, M2, M3, N1, N2 and N3, and replacement silencing systems as
  separate technical units for M1 and N1 only.
* Art. 3: the driver mass is 75 kg (Art. 3(6)); four essential respects for M1, M2 up to
  3 500 kg and N1 (Art. 3(2)(a)), three for M2 above 3 500 kg, M3, N2 and N3 (Art. 3(2)(b)).
* Art. 4(1): Member States refuse EU type-approval of non-compliant vehicle types on
  sound-level grounds, subject to the Annex III phase dates. Art. 4(2): from 1 July 2016 they
  refuse non-compliant replacement silencing systems, while still granting approvals under
  Directive 70/157/EEC for vehicles type-approved before the phase dates. Art. 4(3): certificates
  of conformity are no longer valid and registration, sale and entry into service are
  prohibited for non-compliant new vehicles. Art. 4(4): sale and entry into service of
  conforming replacement silencing systems must be permitted.
* Art. 5: manufacturers ensure design compliance in normal use (Art. 5(1)), corrosion
  resistance of silencing systems (Art. 5(2)) and remain responsible for the approval process
  and conformity of production whether or not involved in all stages (Art. 5(3)).
* Art. 6 (ASEP): applies to M1 and N1 with an internal combustion engine and original
  equipment silencing systems (Art. 6(1)); Annex VII requirements (Art. 6(2)); deemed compliance
  without further testing when the engine-speed spread at BB' does not exceed 0,15 x S
  (Art. 6(3), modelled exactly as 100 * (max - min) <= 15 * S); no significant deviation from
  the test result on the road (Art. 6(4)); no defeat devices (Art. 6(5)); manufacturer
  statement (Art. 6(6)); N1 exemptions: engine capacity at most 660 cm3 with PMR at most 35,
  or payload at least 850 kg with PMR at most 40 (Art. 6(7)).
* Art. 7: the sound level in dB(A) is displayed at the point of sale and in technical
  promotional material; comprehensive impact assessment by the Commission by 1 July 2018,
  reported to the European Parliament and the Council.
* Art. 8 (AVAS): AVAS per Annex VIII mandatory in new types of hybrid electric and pure
  electric vehicles by 1 July 2019, in all new such vehicles by 1 July 2021; before those
  dates voluntarily fitted AVAS must still meet Annex VIII; delegated acts reviewing Annex VIII
  by 1 July 2017.
* Art. 9: the Commission may amend Annexes I, IV, VIII and X by delegated acts.
* Art. 10(2): the delegation of Art. 8 (second paragraph) and Art. 9 runs five years from
  16 June 2014, i.e. until 16 June 2019; Art. 10(3): revocable at any time, effective the day
  after publication of the revocation decision, without affecting delegated acts already in
  force; Art. 10(4): simultaneous notification; Art. 10(5): two-month objection period,
  extendable by two months. Art. 10 has no report or tacit-extension clause, unlike the
  standard clause of `Institutions.DelegationClause`, so those fields are 0 here.
* Art. 11: detailed study on sound level limits published by 1 July 2021, based on vehicles
  meeting the latest regulatory requirements, followed where appropriate by a legislative
  proposal.
* Art. 12: Annexes IV, VI and XI to Directive 2007/46/EC are amended in accordance with
  Annex XI to this Regulation.
* Art. 13(1): ISO 10844:1994 may be used as an alternative to ISO 10844:2011 for the
  test-track check until 30 June 2019 (inclusive reading). Art. 13(2): serial hybrid vehicles
  whose combustion engine has no mechanical coupling to the power train are exempt from Art. 6
  until 30 June 2019 (inclusive reading).
* Art. 14(1): Directive 70/157/EEC is repealed with effect from 1 July 2027, without prejudice
  to the second subparagraphs of Art. 4(2) and 4(4). Art. 14(2): references to the repealed
  Directive are read per the Annex XII correlation table.
* Art. 15(1): entry into force on the twentieth day following publication, i.e. 16 June 2014
  (publication 27 May 2014). Art. 15(2): applies from 1 July 2016. Art. 15(3): point 3.1.1 of
  Annex II applies from 1 July 2019. Art. 15(4): Part B of Annex XI applies from 1 July 2027.
* Annex III: the three phases of limit values in dB(A) are modelled in full (18 vehicle
  classes x 3 phases), with the phase dates (Phase 1 new types from 1 July 2016; Phase 2 new
  types from 1 July 2020 and first registration from 1 July 2022; Phase 3 new types from
  1 July 2024 and first registration from 1 July 2026), footnote (1) (M1 derived from N1 with
  R point above 850 mm and laden mass above 2 500 kg takes the N1 2 500 to 3 500 kg limits),
  footnote (2) (two years later for new vehicle types and one year later for first
  registration: Phase 3 values of the M3, N2 and N3 classes, i.e. 1 July 2026 and 1 July 2027,
  and also the Phase 2 values of the N2 classes, i.e. 1 July 2022 and 1 July 2023), the off-road increase of 1 dB(A) (2 dB(A) for M3 and N3, and for M1 only above
  2 000 kg laden mass) and the 2 dB(A) increase for wheelchair accessible and armoured vehicles.

## Assumptions

1. Art. 6(3): "does not exceed 0,15 x S" is modelled with exact natural arithmetic as
   100 * (maxSpeed - minSpeed) <= 15 * S, requiring minSpeed <= maxSpeed.
2. Art. 13(1) and (2): "until 30 June 2019" is read inclusively (the last day allowed is
   30 June 2019).
3. Annex III M1 rows: a vehicle matching both a general PMR row and the sports-car row
   (PMR above 200, at most 4 seats, R point at most 450 mm) is taken under the more specific
   sports-car row.
4. Annex III Phase 1 has no separate first-registration date in its heading; first
   registration follows the general application date of Art. 15(2), 1 July 2016.

## Not modelled

The Annex II measurement procedures, the Annex VII ASEP control range, the Annex VIII AVAS
technical requirements, the Annex IX replacement-silencing-system tests and the administrative
annexes (I, IV, V, VI, X, XI, XII forms and the correlation table) are summarised through the
provisions that cite them (Arts. 4, 6, 8, 9, 12, 14); the test procedures themselves are not
modelled, so the annexes are only partly modelled.
-/

namespace EuLaw.Transport.VehicleSoundLevel2014

open EuLaw.Time
open EuLaw.Institutions

/-! ## Key dates (Arts. 14 and 15) -/

/-- Adoption date: 16 April 2014. -/
def adopted : Date := ⟨2014, 4, 16⟩

/-- Publication in the Official Journal: OJ L 158, 27.5.2014, p. 131. -/
def published : Date := ⟨2014, 5, 27⟩

/-- Art. 15(1): entry into force on the twentieth day following publication. -/
def inForce : Date := OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 15(1): publication on 27 May 2014 gives entry into force on 16 June 2014. -/
theorem entry_into_force_date : inForce = ⟨2014, 6, 16⟩ := by decide

/-- Art. 15(1): the twentieth day following publication is exactly twenty days after the
    publication day (the publication day itself is not counted). -/
theorem twentieth_day : inForce.toDays = published.toDays + 20 := by decide

/-- Art. 15(2): the Regulation applies from 1 July 2016. -/
def appliesFrom : Date := ⟨2016, 7, 1⟩

/-- Art. 15(3): point 3.1.1 of Annex II applies from 1 July 2019. -/
def annexII_3_1_1_from : Date := ⟨2019, 7, 1⟩

/-- Art. 15(4): Part B of Annex XI applies from 1 July 2027. -/
def annexXI_partB_from : Date := ⟨2027, 7, 1⟩

/-- Art. 14(1): Directive 70/157/EEC is repealed with effect from 1 July 2027. -/
def repealFrom : Date := ⟨2027, 7, 1⟩

/-! ## Arts. 1 and 2: subject matter and scope -/

/-- Art. 2: the vehicle categories of Annex II to Directive 2007/46/EC in scope. -/
inductive Category where
  | m1 | m2 | m3 | n1 | n2 | n3
  deriving DecidableEq, Repr

/-- Art. 2: a replacement silencing system type-approved as a separate technical unit is in
    scope only when designed and constructed for vehicles of categories M1 and N1. -/
def replacementSystemInScope (c : Category) : Bool := c = .m1 || c = .n1

/-- Art. 2: M1 and N1 replacement silencing systems are covered, the other categories are not. -/
theorem scope_categories :
    replacementSystemInScope .m1 = true ∧ replacementSystemInScope .n1 = true ∧
    replacementSystemInScope .m2 = false ∧ replacementSystemInScope .m3 = false ∧
    replacementSystemInScope .n2 = false ∧ replacementSystemInScope .n3 = false := by decide

/-! ## Art. 3: definitions -/

/-- Art. 3(6): the mass of the driver is 75 kg. -/
def driverMassKg : Nat := 75

/-- Art. 3(6): the driver mass is exactly 75 kg. -/
theorem driverMassKg_eq : driverMassKg = 75 := rfl

/-- Art. 3(2)(a): the essential respects of a vehicle type for M1, M2 up to 3 500 kg and N1
    tested under point 4.1.2.1 of Annex II: bodywork, engine, rated maximum net power and
    silencing system (four items). -/
def essentialRespectsLight : Nat := 4

/-- Art. 3(2)(b): the essential respects for M2 above 3 500 kg, M3, N2 and N3 tested under
    point 4.1.2.2 of Annex II: bodywork, engine, and the type/gear-ratio rule (three items). -/
def essentialRespectsHeavy : Nat := 3

/-- Art. 3(2): the light categories have more essential respects than the heavy ones. -/
theorem essential_respects_order : essentialRespectsLight > essentialRespectsHeavy := by decide

/-! ## Art. 4: general obligations of Member States -/

/-- Art. 4(2) first subparagraph: from 1 July 2016 Member States refuse EU type-approval of
    a non-compliant replacement silencing system, or components thereof, as a separate
    technical unit. -/
def replacementApprovalFrom : Date := ⟨2016, 7, 1⟩

/-- Art. 4(1): subject to the Annex III phase dates, a Member State shall refuse EU
    type-approval of a vehicle type that does not comply, on sound-level grounds. -/
def refuseVehicleTypeApproval (complies : Bool) : Bool := !complies

/-- Art. 4(2) first subparagraph: from 1 July 2016, refusal of EU type-approval of a
    non-compliant replacement silencing system as a separate technical unit. -/
def refuseReplacementApproval (d : Date) (complies : Bool) : Bool :=
  d ≥ replacementApprovalFrom && !complies

/-- Art. 4(2): before 1 July 2016 a non-compliant replacement silencing system is not refused
    on these grounds; from 1 July 2016 it is; a compliant one never is. -/
theorem replacement_refusal_boundary :
    refuseReplacementApproval ⟨2016, 6, 30⟩ false = false ∧
    refuseReplacementApproval ⟨2016, 7, 1⟩ false = true ∧
    refuseReplacementApproval ⟨2016, 7, 1⟩ true = false := by decide

/-- Art. 4(3): the measures that may be prohibited for a non-compliant new vehicle whose
    certificate of conformity is no longer valid: registration, sale and entry into service. -/
def prohibitedMeasures : List String := ["registration", "sale", "entry into service"]

/-- Art. 4(3): prohibition of a listed measure is possible exactly when the vehicle does not
    comply. -/
def mayProhibitMeasure (m : String) (complies : Bool) : Bool :=
  decide (m ∈ prohibitedMeasures) && !complies

/-- Art. 4(3): the three listed measures can be prohibited for a non-compliant vehicle, and no
    other measure; a compliant vehicle is protected. -/
theorem prohibition_cases :
    mayProhibitMeasure "registration" false = true ∧
    mayProhibitMeasure "sale" false = true ∧
    mayProhibitMeasure "entry into service" false = true ∧
    mayProhibitMeasure "registration" true = false ∧
    mayProhibitMeasure "export" false = false := by decide

/-- Art. 4(4) first subparagraph: sale and entry into service of a replacement silencing system
    conforming to an EU type-approved type must be permitted. -/
def mustPermitReplacementSale (conformsToApprovedType : Bool) : Bool := conformsToApprovedType

/-- Art. 4(4): conformity is necessary and sufficient for the duty to permit. -/
theorem permit_iff_conform : mustPermitReplacementSale true = true ∧
    mustPermitReplacementSale false = false := ⟨rfl, rfl⟩

/-! ## Art. 5: general obligations of manufacturers -/

/-- Art. 5(3): the manufacturer is responsible to the approval authority for all aspects of
    the approval process and for ensuring conformity of production, whether or not directly
    involved in all stages of construction. -/
def approvalResponsible (_directlyInvolvedInAllStages : Bool) : Bool := true

/-- Art. 5(3): responsibility holds regardless of direct involvement. -/
theorem responsible_regardless (b : Bool) : approvalResponsible b = true := by cases b <;> rfl

/-- Art. 5(1) and (2): the design obligations of the manufacturer. -/
def designObligations : List String :=
  ["vehicles, engine and silencing system designed, constructed and assembled to comply in normal use",
   "silencing systems able to reasonably resist corrosive phenomena"]

/-- Art. 5(1) and (2): two design obligations. -/
theorem designObligations_count : designObligations.length = 2 := rfl

/-! ## Art. 6: additional sound emission provisions (ASEP) -/

/-- Art. 6(1): ASEP applies to M1 and N1 vehicles equipped with an internal combustion engine
    and original equipment manufacturer silencing systems (replacement silencing systems
    for those categories are covered via Annex IX). -/
def asepApplies (c : Category) (combustionEngine oemSilencingSystem : Bool) : Bool :=
  (c = .m1 || c = .n1) && combustionEngine && oemSilencingSystem

/-- Art. 6(1): only M1 and N1 with a combustion engine and an OEM silencing system. -/
theorem asep_scope :
    asepApplies .m1 true true = true ∧ asepApplies .n1 true true = true ∧
    asepApplies .m2 true true = false ∧ asepApplies .m1 false true = false ∧
    asepApplies .m1 true false = false := by decide

/-- Art. 6(3): a vehicle or replacement silencing system is deemed to comply with Annex VII
    without further testing when the difference between the maximum and minimum engine speed
    at BB' inside the ASEP control range does not exceed 0,15 x S. Exact form over Nat:
    100 * (max - min) <= 15 * S. -/
def asepDeemedCompliant (minSpeed maxSpeed S : Nat) : Bool :=
  minSpeed ≤ maxSpeed && 100 * (maxSpeed - minSpeed) ≤ 15 * S

/-- Art. 6(3): with S = 4 000 rpm the allowed spread is exactly 600 rpm; 601 rpm fails. -/
theorem asep_spread_boundary :
    asepDeemedCompliant 3400 4000 4000 = true ∧
    asepDeemedCompliant 3399 4000 4000 = false ∧
    asepDeemedCompliant 4000 3400 4000 = false := by decide

/-- Art. 6(4): the on-road sound emission under typical on-road driving conditions shall not
    deviate from the type-approval test result in a significant manner. -/
def significantDeviationForbidden (deviatesSignificantly : Bool) : Bool := !deviatesSignificantly

/-- Art. 6(5): a device or procedure not operational during typical on-road driving, used
    solely to comply with the sound emission requirements, is a prohibited defeat device. -/
def defeatDevice (operationalOnRoad solelyForCompliance : Bool) : Bool :=
  !operationalOnRoad && solelyForCompliance

/-- Art. 6(5): a defeat device is present exactly when the device is not operational on the road
    and exists solely for compliance. -/
theorem defeatDevice_cases :
    defeatDevice false true = true ∧ defeatDevice true true = false ∧
    defeatDevice false false = false := by decide

/-- Art. 6(7): an N1 vehicle is exempt from Art. 6(1) to (6) when (a) the engine capacity does
    not exceed 660 cm3 and the power-to-mass ratio on the technically permissible maximum
    laden mass does not exceed 35, or (b) the payload is at least 850 kg and that ratio does not
    exceed 40. -/
def asepExemptN1 (engineCapacityCm3 payloadKg pmr : Nat) : Bool :=
  (engineCapacityCm3 ≤ 660 && pmr ≤ 35) || (payloadKg ≥ 850 && pmr ≤ 40)

/-- Art. 6(7): the exemption holds exactly at the stated boundaries. -/
theorem n1_exemption_boundaries :
    asepExemptN1 660 0 35 = true ∧ asepExemptN1 661 0 35 = false ∧
    asepExemptN1 0 850 40 = true ∧ asepExemptN1 0 849 40 = false ∧
    asepExemptN1 660 849 36 = false := by decide

/-! ## Art. 7: consumer information and labelling -/

/-- Art. 7 first paragraph: the sound level in dB(A) of each vehicle is displayed in a
    prominent position at the point of sale and in technical promotional material. -/
def displayLocations : List String := ["point of sale", "technical promotional material"]

/-- Art. 7 first paragraph: two display locations. -/
theorem displayLocations_count : displayLocations.length = 2 := rfl

/-- Art. 7 second paragraph: the Commission carries out a comprehensive impact assessment by
    1 July 2018 and reports to the European Parliament and the Council. -/
def impactAssessmentBy : Date := ⟨2018, 7, 1⟩

/-! ## Art. 8: Acoustic Vehicle Alerting System (AVAS) -/

/-- Art. 8 first paragraph: AVAS meeting Annex VIII is mandatory in new types of hybrid
    electric and pure electric vehicles by 1 July 2019. -/
def avasNewTypesBy : Date := ⟨2019, 7, 1⟩

/-- Art. 8 first paragraph: AVAS is mandatory in all new hybrid electric and pure electric
    vehicles by 1 July 2021. -/
def avasAllNewBy : Date := ⟨2021, 7, 1⟩

/-- Art. 8 second paragraph: delegated acts reviewing Annex VIII and adding detailed AVAS or
    active safety system requirements by 1 July 2017. -/
def annexVIIIReviewBy : Date := ⟨2017, 7, 1⟩

/-- Art. 8: the two scopes in which AVAS becomes mandatory. -/
inductive AVASScope where
  | newTypes | allNew
  deriving DecidableEq, Repr

/-- Art. 8 first paragraph: whether AVAS is mandatory for the given scope on date `d`. -/
def avasMandatory (d : Date) (s : AVASScope) : Bool :=
  match s with
  | .newTypes => d ≥ avasNewTypesBy
  | .allNew => d ≥ avasAllNewBy

/-- Art. 8: the mandatory dates, checked at their boundaries. -/
theorem avas_mandatory_boundary :
    avasMandatory ⟨2019, 6, 30⟩ .newTypes = false ∧
    avasMandatory ⟨2019, 7, 1⟩ .newTypes = true ∧
    avasMandatory ⟨2021, 6, 30⟩ .allNew = false ∧
    avasMandatory ⟨2021, 7, 1⟩ .allNew = true := by decide

/-- Art. 8 first paragraph: before "those dates" (1 July 2019 for new types, 1 July 2021 for all
    new vehicles), AVAS fitted voluntarily must still comply with Annex VIII. For a vehicle of an
    existing type, fitting stays voluntary until 1 July 2021. -/
def voluntaryAvasOk (d : Date) (avasInstalled compliesAnnexVIII : Bool) : Bool :=
  !(d < avasAllNewBy && avasInstalled) || compliesAnnexVIII

/-- Art. 8: a voluntarily fitted AVAS must meet Annex VIII, also between 1 July 2019 and
    1 July 2021. From 1 July 2021 fitting is no longer voluntary (`avasMandatory`). -/
theorem voluntary_avas_cases :
    voluntaryAvasOk ⟨2019, 6, 30⟩ true false = false ∧
    voluntaryAvasOk ⟨2019, 6, 30⟩ true true = true ∧
    voluntaryAvasOk ⟨2019, 6, 30⟩ false false = true ∧
    voluntaryAvasOk ⟨2019, 7, 1⟩ true false = false ∧
    voluntaryAvasOk ⟨2021, 6, 30⟩ true false = false := by decide

/-- Art. 8: the review deadline precedes both mandatory AVAS dates. -/
theorem avas_chronology :
    annexVIIIReviewBy < avasNewTypesBy ∧ avasNewTypesBy < avasAllNewBy := by decide

/-! ## Art. 9: amendment of the annexes -/

/-- Art. 9: the annexes the Commission may amend by delegated acts to adapt them to technical
    progress. -/
def amendableAnnexes : List String := ["I", "IV", "VIII", "X"]

/-- Art. 9: four amendable annexes. -/
theorem amendable_count : amendableAnnexes.length = 4 := rfl

/-- Art. 9: exactly the four annexes are amendable. -/
theorem amendable_cases : decide ("I" ∈ amendableAnnexes) ∧ decide ("X" ∈ amendableAnnexes) ∧
    ¬ decide ("II" ∈ amendableAnnexes) ∧ ¬ decide ("III" ∈ amendableAnnexes) := by decide

/-! ## Art. 10: exercise of the delegation -/

/-- Art. 10(2): the power to adopt delegated acts under Art. 8 (second paragraph) and Art. 9 is
    conferred for five years from 16 June 2014. Art. 10 contains no report and no tacit
    extension, so those two fields of the standard clause are 0; Art. 10(5) gives a two-month
    objection period extendable by two months. -/
def delegation : DelegationClause.Terms :=
  { start := ⟨2014, 6, 16⟩, periodYears := some 5, reportMonthsBefore := 0,
    oppositionMonthsBefore := 0, objectionMonths := 2, extensionMonths := 2 }

/-- Art. 10(2): the delegation starts on the entry-into-force date and ends five years later,
    on 16 June 2019; the objection period is two months, or four when extended. -/
theorem delegation_dates :
    delegation.start = inForce ∧ delegation.firstEnd = some ⟨2019, 6, 16⟩ ∧
    DelegationClause.objectionMonthsTotal delegation false = 2 ∧
    DelegationClause.objectionMonthsTotal delegation true = 4 := by decide

/-- Art. 10(2): five years is sixty months from 16 June 2014. -/
theorem delegation_sixty_months : delegation.start.addMonths (12 * 5) = ⟨2019, 6, 16⟩ := by decide

/-- Art. 10(3): a revocation decision published on 15 January 2019 takes effect the day
    following publication, and never affects delegated acts already in force. -/
theorem revocation_rule :
    DelegationClause.revocationEffect ⟨2019, 1, 15⟩ none = ⟨2019, 1, 16⟩ ∧
    DelegationClause.stillValidAfterRevocation true = true := by decide

/-! ## Art. 11: revision clause -/

/-- Art. 11: the Commission carries out and publishes a detailed study on sound level limits by
    1 July 2021, based on vehicles meeting the latest regulatory requirements, and submits a
    legislative proposal where appropriate. -/
def soundStudyBy : Date := ⟨2021, 7, 1⟩

/-- Art. 11 and Art. 8: the study is due on the same day AVAS becomes mandatory for all new
    vehicles, and after the review deadline. -/
theorem study_chronology :
    annexVIIIReviewBy < soundStudyBy ∧ avasAllNewBy ≤ soundStudyBy := by decide

/-! ## Art. 12: amendments to Directive 2007/46/EC -/

/-- Art. 12: the annexes of Directive 2007/46/EC amended in accordance with Annex XI to this
    Regulation. -/
def amendedDirectiveAnnexes : List String := ["IV", "VI", "XI"]

/-- Art. 12: three annexes amended. -/
theorem amended_count : amendedDirectiveAnnexes.length = 3 := rfl

/-! ## Art. 13: transitional provisions -/

/-- Art. 13(1): ISO 10844:1994 may be applied as an alternative to ISO 10844:2011 for the
    test-track compliance check (point 3.1.1 of Annex II) until 30 June 2019, read inclusively. -/
def iso1994AlternativeUntil : Date := ⟨2019, 6, 30⟩

/-- Art. 13(1): whether the 1994 standard may still be applied on date `d`. -/
def iso1994Allowed (d : Date) : Bool := d ≤ iso1994AlternativeUntil

/-- Art. 13(2): serial hybrid vehicles whose combustion engine has no mechanical coupling to
    the power train are exempt from Art. 6 until 30 June 2019, read inclusively. -/
def serialHybridAsepExemptUntil : Date := ⟨2019, 6, 30⟩

/-- Art. 13(2): whether the serial-hybrid exemption from Art. 6 still applies on date `d`. -/
def serialHybridAsepExempt (d : Date) : Bool := d ≤ serialHybridAsepExemptUntil

/-- Art. 13: both transitional allowances end on 30 June 2019 and not after. -/
theorem transitional_boundaries :
    iso1994Allowed ⟨2019, 6, 30⟩ = true ∧ iso1994Allowed ⟨2019, 7, 1⟩ = false ∧
    serialHybridAsepExempt ⟨2019, 6, 30⟩ = true ∧ serialHybridAsepExempt ⟨2019, 7, 1⟩ = false :=
  by decide

/-! ## Art. 14: repeal -/

/-- Art. 14(2): references to the repealed Directive 70/157/EEC are construed as references
    to this Regulation, read per the Annex XII correlation table. -/
def correlationTable : String := "Annex XII"

/-- Art. 14(2): the correlation table is Annex XII. -/
theorem correlationTable_eq : correlationTable = "Annex XII" := rfl

/-! ## Annex III: phased limit values -/

/-- Annex III: the three phases of application of the limit values. -/
inductive Phase where
  | phase1 | phase2 | phase3
  deriving DecidableEq, Repr

/-- Annex III: Phase 1 applies to new vehicle types from 1 July 2016; Phase 2 to new vehicle
    types from 1 July 2020; Phase 3 to new vehicle types from 1 July 2024. -/
def Phase.newTypeFrom : Phase → Date
  | .phase1 => ⟨2016, 7, 1⟩
  | .phase2 => ⟨2020, 7, 1⟩
  | .phase3 => ⟨2024, 7, 1⟩

/-- Annex III: first registration dates per phase: 1 July 2016 for Phase 1 (via the general
    application date of Art. 15(2)), 1 July 2022 for Phase 2 and 1 July 2026 for Phase 3. -/
def Phase.firstRegistrationFrom : Phase → Date
  | .phase1 => ⟨2016, 7, 1⟩
  | .phase2 => ⟨2022, 7, 1⟩
  | .phase3 => ⟨2026, 7, 1⟩

/-- Annex III: the phase dates are strictly ordered for new types, and non-decreasing then
    strictly ordered for first registration. -/
theorem phases_ordered :
    Phase.phase1.newTypeFrom < Phase.phase2.newTypeFrom ∧
    Phase.phase2.newTypeFrom < Phase.phase3.newTypeFrom ∧
    Phase.phase1.firstRegistrationFrom ≤ Phase.phase2.firstRegistrationFrom ∧
    Phase.phase2.firstRegistrationFrom < Phase.phase3.firstRegistrationFrom := by decide

/-- Annex III: the vehicle classes of the limit-value table. -/
inductive VehicleClass where
  | m1PmrLe120 | m1Pmr120to160 | m1PmrGt160 | m1Sports
  | m2MassLe2500 | m2Mass2500to3500 | m2Mass3500to5000PwrLe135 | m2Mass3500to5000PwrGt135
  | m3PwrLe150 | m3Pwr150to250 | m3PwrGt250
  | n1MassLe2500 | n1Mass2500to3500
  | n2PwrLe135 | n2PwrGt135
  | n3PwrLe150 | n3Pwr150to250 | n3PwrGt250
  deriving DecidableEq, Repr

/-- Annex III: the sound-level limit in dB(A) for a vehicle class in a phase. The measured
    value, rounded to the nearest integer, must not exceed it. -/
def VehicleClass.limit : VehicleClass → Phase → Nat
  | .m1PmrLe120, .phase1 => 72
  | .m1PmrLe120, .phase2 => 70
  | .m1PmrLe120, .phase3 => 68
  | .m1Pmr120to160, .phase1 => 73
  | .m1Pmr120to160, .phase2 => 71
  | .m1Pmr120to160, .phase3 => 69
  | .m1PmrGt160, .phase1 => 75
  | .m1PmrGt160, .phase2 => 73
  | .m1PmrGt160, .phase3 => 71
  | .m1Sports, .phase1 => 75
  | .m1Sports, .phase2 => 74
  | .m1Sports, .phase3 => 72
  | .m2MassLe2500, .phase1 => 72
  | .m2MassLe2500, .phase2 => 70
  | .m2MassLe2500, .phase3 => 69
  | .m2Mass2500to3500, .phase1 => 74
  | .m2Mass2500to3500, .phase2 => 72
  | .m2Mass2500to3500, .phase3 => 71
  | .m2Mass3500to5000PwrLe135, .phase1 => 75
  | .m2Mass3500to5000PwrLe135, .phase2 => 73
  | .m2Mass3500to5000PwrLe135, .phase3 => 72
  | .m2Mass3500to5000PwrGt135, .phase1 => 75
  | .m2Mass3500to5000PwrGt135, .phase2 => 74
  | .m2Mass3500to5000PwrGt135, .phase3 => 72
  | .m3PwrLe150, .phase1 => 76
  | .m3PwrLe150, .phase2 => 74
  | .m3PwrLe150, .phase3 => 73
  | .m3Pwr150to250, .phase1 => 78
  | .m3Pwr150to250, .phase2 => 77
  | .m3Pwr150to250, .phase3 => 76
  | .m3PwrGt250, .phase1 => 80
  | .m3PwrGt250, .phase2 => 78
  | .m3PwrGt250, .phase3 => 77
  | .n1MassLe2500, .phase1 => 72
  | .n1MassLe2500, .phase2 => 71
  | .n1MassLe2500, .phase3 => 69
  | .n1Mass2500to3500, .phase1 => 74
  | .n1Mass2500to3500, .phase2 => 73
  | .n1Mass2500to3500, .phase3 => 71
  | .n2PwrLe135, .phase1 => 77
  | .n2PwrLe135, .phase2 => 75
  | .n2PwrLe135, .phase3 => 74
  | .n2PwrGt135, .phase1 => 78
  | .n2PwrGt135, .phase2 => 76
  | .n2PwrGt135, .phase3 => 75
  | .n3PwrLe150, .phase1 => 79
  | .n3PwrLe150, .phase2 => 77
  | .n3PwrLe150, .phase3 => 76
  | .n3Pwr150to250, .phase1 => 81
  | .n3Pwr150to250, .phase2 => 79
  | .n3Pwr150to250, .phase3 => 77
  | .n3PwrGt250, .phase1 => 82
  | .n3PwrGt250, .phase2 => 81
  | .n3PwrGt250, .phase3 => 79

/-- Annex III: every vehicle class tightens strictly from Phase 1 to Phase 2 to Phase 3. -/
theorem limits_tighten (c : VehicleClass) :
    c.limit .phase1 > c.limit .phase2 ∧ c.limit .phase2 > c.limit .phase3 := by
  cases c <;> decide

/-- Annex III footnote (2): the Phase 3 limit values of the M3, N2 and N3 classes carry the
    footnote, deferring their application. -/
def VehicleClass.footnote2 : VehicleClass → Bool
  | .m3PwrLe150 | .m3Pwr150to250 | .m3PwrGt250
  | .n2PwrLe135 | .n2PwrGt135
  | .n3PwrLe150 | .n3Pwr150to250 | .n3PwrGt250 => true
  | _ => false

/-- Annex III footnote (2): for the footnoted classes, Phase 3 applies to new vehicle types
    from 1 July 2026 (two years after 1 July 2024); for the others from 1 July 2024. -/
def VehicleClass.phase3NewTypeFrom (c : VehicleClass) : Date :=
  if c.footnote2 then ⟨2026, 7, 1⟩ else Phase.phase3.newTypeFrom

/-- Annex III footnote (2): for the footnoted classes, Phase 3 applies to first registration
    from 1 July 2027 (one year after 1 July 2026); for the others from 1 July 2026. -/
def VehicleClass.phase3FirstRegistrationFrom (c : VehicleClass) : Date :=
  if c.footnote2 then ⟨2027, 7, 1⟩ else Phase.phase3.firstRegistrationFrom

/-- Annex III footnote (2): the deferred Phase 3 new-type date is 1 July 2026 exactly for the
    footnoted (M3, N2, N3) classes. -/
theorem footnote2_newType_iff (c : VehicleClass) :
    c.footnote2 = true ↔ c.phase3NewTypeFrom = ⟨2026, 7, 1⟩ := by
  cases c <;> decide

/-- Annex III footnote (2): the deferred Phase 3 first-registration date is 1 July 2027 exactly
    for the footnoted (M3, N2, N3) classes. -/
theorem footnote2_registration_iff (c : VehicleClass) :
    c.footnote2 = true ↔ c.phase3FirstRegistrationFrom = ⟨2027, 7, 1⟩ := by
  cases c <;> decide

/-- Annex III footnote (2): the N2 classes carry the footnote on their Phase 2 values too (75 and
    76 dB(A)); no other class does. -/
def VehicleClass.footnote2Phase2 : VehicleClass → Bool
  | .n2PwrLe135 | .n2PwrGt135 => true
  | _ => false

/-- Annex III footnote (2): for the N2 classes, Phase 2 applies to new vehicle types from
    1 July 2022 (two years after 1 July 2020); for the others from 1 July 2020. -/
def VehicleClass.phase2NewTypeFrom (c : VehicleClass) : Date :=
  if c.footnote2Phase2 then ⟨2022, 7, 1⟩ else Phase.phase2.newTypeFrom

/-- Annex III footnote (2): for the N2 classes, Phase 2 applies to first registration from
    1 July 2023 (one year after 1 July 2022); for the others from 1 July 2022. -/
def VehicleClass.phase2FirstRegistrationFrom (c : VehicleClass) : Date :=
  if c.footnote2Phase2 then ⟨2023, 7, 1⟩ else Phase.phase2.firstRegistrationFrom

/-- Annex III footnote (2): Phase 2 is deferred exactly for the N2 classes. -/
theorem footnote2_phase2_iff (c : VehicleClass) :
    (c.footnote2Phase2 = true ↔ c.phase2NewTypeFrom = ⟨2022, 7, 1⟩) ∧
    (c.footnote2Phase2 = true ↔ c.phase2FirstRegistrationFrom = ⟨2023, 7, 1⟩) := by
  cases c <;> decide

/-- Annex III footnote (2): with the deferrals, Phase 2 still starts before Phase 3 for every
    class, for new types and for first registration. -/
theorem deferred_phases_ordered (c : VehicleClass) :
    c.phase2NewTypeFrom < c.phase3NewTypeFrom ∧
    c.phase2FirstRegistrationFrom < c.phase3FirstRegistrationFrom := by
  cases c <;> decide

/-- Annex III, M1 rows: the limit for an M1 vehicle given its power-to-mass ratio (kW per
    1 000 kg), number of seats and R point of the driver seat in mm. The sports-car row
    (PMR above 200, at most 4 seats, R point at most 450 mm) is checked first, then the
    general PMR rows. -/
def m1Limit (p : Phase) (pmr seats rPoint : Nat) : Nat :=
  if pmr > 200 && seats ≤ 4 && rPoint ≤ 450 then
    match p with | .phase1 => 75 | .phase2 => 74 | .phase3 => 72
  else if pmr > 160 then
    match p with | .phase1 => 75 | .phase2 => 73 | .phase3 => 71
  else if pmr > 120 then
    match p with | .phase1 => 73 | .phase2 => 71 | .phase3 => 69
  else
    match p with | .phase1 => 72 | .phase2 => 70 | .phase3 => 68

/-- Annex III, M1 rows: the PMR boundaries 120, 160 and 200 kW per 1 000 kg. -/
theorem m1_pmr_boundaries :
    m1Limit .phase1 120 5 600 = 72 ∧ m1Limit .phase1 121 5 600 = 73 ∧
    m1Limit .phase1 160 5 600 = 73 ∧ m1Limit .phase1 161 5 600 = 75 := by decide

/-- Annex III, M1 sports row: PMR above 200 with at most 4 seats and R point at most 450 mm
    takes the sports limits; relaxing any one condition falls back to the general row. -/
theorem m1_sports_boundaries :
    m1Limit .phase2 250 4 450 = 74 ∧ m1Limit .phase2 250 5 450 = 73 ∧
    m1Limit .phase2 250 4 451 = 73 ∧ m1Limit .phase2 200 4 450 = 73 := by decide

/-- Annex III: the computed M1 limits agree with the table rows. -/
theorem m1Limit_matches_table (p : Phase) :
    m1Limit p 100 5 600 = VehicleClass.m1PmrLe120.limit p ∧
    m1Limit p 121 5 600 = VehicleClass.m1Pmr120to160.limit p ∧
    m1Limit p 161 5 600 = VehicleClass.m1PmrGt160.limit p ∧
    m1Limit p 250 4 450 = VehicleClass.m1Sports.limit p := by
  cases p <;> decide

/-- Annex III footnote (1): an M1 vehicle derived from an N1 vehicle, with an R point above
    850 mm from the ground and a total permissible laden mass above 2 500 kg, has to fulfil the
    N1 limit values for 2 500 kg < mass <= 3 500 kg. -/
def m1DerivedFromN1 (rPoint ladenMassKg : Nat) : Bool := rPoint > 850 && ladenMassKg > 2500

/-- Annex III footnote (1): the boundary values 850 mm and 2 500 kg. -/
theorem derived_boundaries :
    m1DerivedFromN1 851 2501 = true ∧ m1DerivedFromN1 850 2501 = false ∧
    m1DerivedFromN1 851 2500 = false := by decide

/-- Annex III footnote (1): the limits such a derived M1 vehicle must fulfil are those of the
    N1 class 2 500 kg < mass <= 3 500 kg. -/
theorem derived_limit (p : Phase) :
    VehicleClass.n1Mass2500to3500.limit p =
      match p with | .phase1 => 74 | .phase2 => 73 | .phase3 => 71 := by
  cases p <;> rfl

/-- Annex III: the measured sound level, rounded to the nearest integer, complies exactly when
    it does not exceed the limit. -/
def compliesWithLimit (measuredDbA limitDbA : Nat) : Bool := measuredDbA ≤ limitDbA

/-- Annex III: one dB(A) over the limit does not comply (counterexample at the boundary). -/
theorem one_over_limit_fails :
    compliesWithLimit 73 (VehicleClass.m1PmrLe120.limit .phase1) = false ∧
    compliesWithLimit 72 (VehicleClass.m1PmrLe120.limit .phase1) = true := by decide

/-- Annex III: off-road vehicles get +1 dB(A), except the M3 and N3 classes which get
    +2 dB(A). -/
def offRoadBonus (c : VehicleClass) : Nat :=
  match c with
  | .m3PwrLe150 | .m3Pwr150to250 | .m3PwrGt250
  | .n3PwrLe150 | .n3Pwr150to250 | .n3PwrGt250 => 2
  | _ => 1

/-- Annex III: the bonus is 2 dB(A) exactly for the M3 and N3 classes. -/
theorem offRoadBonus_cases :
    offRoadBonus .m3PwrGt250 = 2 ∧ offRoadBonus .n3PwrLe150 = 2 ∧
    offRoadBonus .m1PmrLe120 = 1 ∧ offRoadBonus .n1MassLe2500 = 1 := by decide

/-- Annex III: for M1 vehicles the off-road increase is valid only if the technically
    permissible maximum laden mass exceeds 2 tonnes (2 000 kg). -/
def m1OffRoadBonusValid (technicallyPermissibleLadenMassKg : Nat) : Bool :=
  technicallyPermissibleLadenMassKg > 2000

/-- Annex III: the M1 off-road increase is valid above 2 000 kg and not at or below. -/
theorem m1_offroad_mass_boundary :
    m1OffRoadBonusValid 2001 = true ∧ m1OffRoadBonusValid 2000 = false := by decide

/-- Annex III: wheelchair accessible vehicles and armoured vehicles get +2 dB(A). -/
def specialVehicleBonus : Nat := 2

/-! ## Arts. 14 and 15 with Annex III: the overall chronology -/

/-- Arts. 14 and 15 with Annex III: entry into force precedes application; application
    coincides with Phase 1 for new types; the Annex II point 3.1.1 date of Art. 15(3) is three
    years after application; Phase 3 first registration precedes the repeal of
    Directive 70/157/EEC, which coincides with the Art. 15(4) date and with the deferred Phase 3
    first-registration date of the footnoted classes. -/
theorem chronology :
    inForce < appliesFrom ∧ appliesFrom = Phase.phase1.newTypeFrom ∧
    annexII_3_1_1_from = appliesFrom.addMonths 36 ∧
    Phase.phase3.firstRegistrationFrom < repealFrom ∧ repealFrom = annexXI_partB_from ∧
    repealFrom = VehicleClass.n3PwrGt250.phase3FirstRegistrationFrom := by decide

end EuLaw.Transport.VehicleSoundLevel2014
