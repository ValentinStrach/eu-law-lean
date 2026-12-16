import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology

/-!
# Regulation (EU) 2025/2455: common data platform on chemicals

Regulation (EU) 2025/2455 of the European Parliament and of the Council of 26 November 2025
establishing a common data platform on chemicals, laying down rules to ensure that the data
contained in it are findable, accessible, interoperable and reusable and establishing a monitoring
and outlook framework for chemicals (OJ L, 2025/2455, 12.12.2025), ELI
<http://data.europa.eu/eli/reg/2025/2455/oj>. Unamended original text (CELEX 32025R2455; no
consolidated version and no amending act on CELLAR). Adopted 26 November 2025, published
12 December 2025; entry into force on the twentieth day following publication, 1 January 2026
(Art. 33).

## Checked figures and rules

* Art. 1: objectives (consistent hazard and risk assessments, high level of protection, safe and
  sustainable chemicals, single market, public trust, reduction of animal testing); measures of
  Art. 1(2)(a) to (d): findable, accessible, interoperable and reusable data, records of studies
  commissioned by business operators, widest scientific basis, early warning and action system.
  Scope: the chemicals data of Art. 3(2) and (3) (Art. 1(3)).
* Art. 2: definitions: Agencies (ECHA, EEA, EFSA, EMA, EU-OSHA, Art. 2(1)), Authorities (2(2)), duty
  holder (2(3)), business operator (2(4)), human biomonitoring data (2(5)), reference value (2(6)),
  originator (2(7)), originating Union act (2(8)), controlled vocabularies (2(9)), chemicals data
  (2(10)), environmental sustainability-related data (2(11)), peer-reviewed published research data
  (2(12)), personal data (2(13)), processing (2(14)), data controller (2(15)), data processor
  (2(16)), interoperability (2(17)), the public (2(18)).
* Art. 3: the ECHA establishes and manages the common data platform (3(1)); data covered by
  3(2)(a) (Annex I acts, held by Agencies or Commission), 3(2)(b) (programmes or research) and
  3(2)(c) (voluntary); medicinal-product data of Annex I, Part 2 only under the cumulative
  conditions of 3(3)(a) held by the EMA, 3(3)(b)(i) to (iii) and 3(3)(c)(i) to (iii); delegated acts
  may extend 3(3)(b) and (3)(c) (3(4)); exclusions of 3(5) (Art. 45 of Regulation (EC) No
  1272/2008 information and cosmetic CPNP information); internal documents (3(6)); unique
  technical identifier (3(7)); the nine dedicated services of 3(8)(a) to (i); free easy access for
  Authorities and the public (3(9)); standard formats (3(11)); electronic access, security and
  auditability (3(12)); access-to-documents requests stay with the Commission or Agencies (3(13));
  establishment by 2 January 2029 with the Annex IV datasets, progressive incorporation of other
  datasets (including pre-2026 data) by 2 January 2036, progressive incorporation of medicinal data
  from procedures concluded before 1 January 2026 from 2 January 2032, and the 90-day rule for
  data of an already incorporated dataset (3(14)).
* Art. 4: implementation plan by implementing act by 2 July 2026 (4(1)); platform steering
  committee with at least one representative per Agency and as many Commission representatives as
  all Agency representatives combined (4(2)); advisory role (4(3)); governance scheme by
  implementing acts (4(4)); contents of the governance scheme (4(5)(a) to (f)).
* Art. 5: Agencies host and maintain data at the Commission's request (5(1)); data of Art.
  3(2) and (3) are made available to the ECHA in standard format with context data, with the
  non-public indication of 5(2); ECHA hosts workplace occurrence data (5(3)); EEA hosts human
  biomonitoring, environmental occurrence and indoor air data (5(4)); from 1 January 2026
  researchers funded by Union framework or national programmes provide human biomonitoring data to
  the EEA (5(5)) and Union-framework-funded researchers provide environmental
  sustainability-related data to the ECHA (5(6)); technical cooperation (5(7)); data provided
  without delay after validity and confidentiality assessments and incorporation of the dataset
  (5(8)); downloadable, machine readable, interoperable, curated and validated (5(9)); data
  controller role (5(10)).
* Art. 6: EEA collects human biomonitoring data (6(1)); Commission transfers its human
  biomonitoring data to the EEA by 2 January 2029 (6(2)); the closed lists of processing purposes for
  the EEA, Commission, ECHA, EFSA, EMA and EU-OSHA (6(3) to 6(8)); no sharing with third parties
  (6(9)); anonymised publication through the IPCHEM (6(10)); data controller roles (6(11));
  storage period (6(12)); pre-entry-into-force data included (6(13)).
* Art. 7: the ECHA operates the IPCHEM with occurrence data across media (7(1)); Commission
  transfers the IPCHEM data by 2 January 2029 (7(2) and (7)(3)); without-delay flows after the
  transfer (7(4)); technical cooperation (7(5)); machine readable and downloadable (7(6)).
* Art. 8: repository of reference values managed by the ECHA (8(1)); Annex I reference values
  included without delay (8(2)); Annex I Part 1 and Annex II values provided without delay in
  standard formats (8(3) and (8)(4)); programme and research reference values included (8(5));
  machine readable (8(6)).
* Art. 9: Database of Study Notifications established by the ECHA by 2 November 2027 (9(1));
  storage of Art. 26 notifications (9(2)); confidential, not public (9(3)); confidentiality
  indications from the regulatory dossier (9(4)); public availability of the notification once the
  dossier is received (9(5)); access of Authorities and national enforcement authorities before
  incorporation (9(6)); EFSA database under Art. 32b of Regulation (EC) No 178/2002 (9(7));
  cooperation on identification and traceability (9(8)).
* Art. 10: database of regulatory processes on chemicals, planned, ongoing or completed since
  entry into force (10(1)); Member State information to the responsible Union agency (10(2));
  Agencies and Commission information to the ECHA in standard formats (10(3)); the six information
  items of 10(2)(a) to (f) and 10(3)(a) to (f); public availability once the process has formally
  started (10(4)).
* Art. 11: database of data on chemicals in articles or products under Annex V (11(1)); flows from
  the Commission and Agencies (11(2)); optional Member State flows (11(3)); technical cooperation
  (11(4)).
* Art. 12: database of alternatives to substances of concern (12(1)); flows (12(2) and (12)(3));
  voluntary submissions facilitated (12(4)).
* Art. 13: database of obligations under Annex I, Part 1 acts (13(1)); update at least annually
  (13(2)).
* Art. 14: repository of standard formats and controlled vocabularies (14(1)); inclusion of Annex I
  formats (14(2)); formats and vocabularies specified under Arts. 17 and 18 provided without
  delay (14(3)).
* Art. 15: database of environmental sustainability-related data by 2 January 2032 (15(1)); flows
  (15(2)); incorporation of Art. 5(6) researcher data (15(3)); functionalities designed by the
  Commission by 2 January 2029 (15(4)).
* Art. 16: promotion of tools for uptake of peer-reviewed published research data (16(1));
  cooperation (16(2)).
* Art. 17: standard formats free of charge (17(1)); qualities of 17(2)(a) to (e); interoperability
  with the platform and user-friendliness (17(3)); exchange in standard formats (17(4)); IUCLID
  for the eleven dossier acts of 17(5)(a) to (k); cooperation (17(6)); divergence monitoring, joint
  report and Commission implementing act of 17(7) and (8).
* Art. 18: controlled vocabularies established and updated (18(1)); priority to the identification
  of chemicals and characterisation of their forms (18(2)); qualities of 18(3)(a) to (d);
  interoperability (18(4)); free open datasets, incorporation in submission software and use in
  exchanges (18(5)(a) to (c)); cooperation (18(6)); divergence procedure of 18(7) and (8).
* Art. 19: public access to all platform data except data indicated under Art. 5(2) as not public
  (19(1)); access of Authorities to all data, including non-public ones (19(2)); measures so that
  non-public data are not made public (19(3)).
* Art. 20: use by Authorities for activities supporting Union law and policy (20(1)); no use to
  fulfil duty holders' obligations except completeness assessment or existing sharing provisions
  (20(2)); respect of the non-public indication, no disclosure without the originator's consent
  (20(3)).
* Art. 21: framework of indicators managed by the EEA and the ECHA with the other Agencies and the
  Commission (21(1)); aggregated territory-based risk indicator (21(2)); indicator dashboard
  established by the EEA and made public by the ECHA (21(3)).
* Art. 22: Union early warning system established by the EEA by 2 January 2027 (22(1)); the seven
  signal sources of 22(2)(a) to (g); data provision by the ECHA, EFSA, EU-OSHA and EMA (22(3)); annual
  report, the first by 2 July 2027, and consideration of actions within nine months of presentation
  (22(4)); provision of the signals and report to the ECHA (22(5)).
* Art. 23: observatory for selected chemicals managed by the ECHA (23(1)); selection by the
  Commission on the basis of scientific progress and early warning signals, including nanoscale
  materials (23(2)); list adopted by implementing act by 2 July 2026 under the examination
  procedure (23(3)); ECHA tasks of 23(4)(a) to (c).
* Art. 24: studies commissioned by the ECHA for the purposes of 24(1)(a) to (c); Commission request
  in exceptional circumstances of serious controversy or conflicting results (24(2)); obligation to
  commission upon request (24(3)); preconditions of 24(4): only where results cannot be obtained
  through existing provisions, priority to validated non-animal methods, vertebrate animal testing
  only as a last resort, no predominant research objective; avoidance of duplication (24(5));
  openness and consultation of Member States (24(6)); cooperation with the EFSA (24(7)); sample
  requests with a 30-day right to comment and confidentiality of justified characterisation
  information (24(8)); results published through the platform (24(9)).
* Art. 25: Union-wide human biomonitoring study commissioned by the ECHA and the EFSA with the
  EEA by 2 January 2030 (25(1)); Member State cooperation (25(2)).
* Art. 26: notification duties of business operators (26(1)) and laboratories (26(3)) without
  delay, with the content of 26(2) and (26(4), including the duty to inform the laboratory at
  commissioning); exclusion of studies notified under Art. 32b of Regulation (EC) No 178/2002;
  third-country laboratories (26(5)); application from 2 November 2027 (26(6)); defence and
  national-security exemptions (26(7)); practical arrangements by the ECHA (26(8)).
* Art. 27: delegated acts amending Annex I (27(1)), Annex II (27(2)), Annex III (27(3)) and Annex V
  (27(4)(a) to (c)) as new acts enter into force or are amended.
* Art. 28: delegation conferred subject to Art. 28 (28(1)); five years from 1 January 2026 for the
  powers of Art. 3(4) and Art. 27, report not later than nine months before the end, tacit
  extension unless opposition not later than three months before the end (28(2)); revocation
  (28(3)); expert consultation (28(4)); simultaneous notification (28(5)); three-month objection
  period, extended by three months (28(6)).
* Art. 29: committee within the meaning of Regulation (EU) No 182/2011 (29(1)); examination
  procedure, Art. 5 of Regulation (EU) No 182/2011 (29(2)).
* Art. 30: cooperation of the Agencies with Member States' enforcement authorities on Art. 26
  compliance.
* Art. 31: effective, proportionate and dissuasive penalties, notified to the Commission by
  2 November 2027 and without delay for later amendments (31(1) and (31)(2)).
* Art. 32: report on medicinal-product data by 2 January 2032 (32(1)); assessment on peer-reviewed
  published research data by 2 January 2030 (32(2)); assessment within two years of completing
  the Art. 25 study (32(3)); general review by 2 January 2032 (32(4)).
* Art. 33: entry into force on the twentieth day following publication (12 December 2025), i.e.
  1 January 2026; binding in its entirety and directly applicable.

## Assumptions

* Dates stated as "by D" are deadlines: the act must be done on or before D. "From D" and
  "apply from D" start on D itself. "Within X of event E" is modelled as `E.addMonths X` for
  months and `E.addDays X` for days, counting the day after the event first (Regulation 1182/71
  reading; for fixed calendar deadlines stated as dates no working-day adjustment is applied).
* The five-year delegation period of Art. 28(2) runs from 1 January 2026 and ends on
  1 January 2031; "nine months before the end" is 1 April 2030 and "three months before the end"
  is 1 October 2030.
* Art. 3(3) is read cumulatively: all of (a), one of (b)(i) to (iii) and one of (c)(i) to (iii).
* Qualitative duties (validity and confidentiality assessments, curation, security measures)
  are Boolean inputs.
-/

namespace EuLaw.Chemicals.ChemicalsDataPlatform

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal
open EuLaw.Institutions.Comitology

/-! ## Key dates (Arts. 33, 3, 4, 9, 15, 22, 23, 25, 26, 28, 31 and 32) -/

/-- Adoption: 26 November 2025. -/
def adopted : Date := ⟨2025, 11, 26⟩
/-- Publication in the Official Journal: OJ L, 2025/2455, 12.12.2025. -/
def published : Date := ⟨2025, 12, 12⟩
/-- Entry into force (Art. 33): twentieth day following publication, 1 January 2026. -/
def inForce : Date := ⟨2026, 1, 1⟩

/-- Art. 33: entry into force is the twentieth day following publication. -/
theorem entry_into_force_art33 :
    entryIntoForce published (some .twentiethDay) = inForce := by
  decide

/-- Art. 33 with Art. 297 TFEU: the publication day does not count, so entry into force is
    exactly 20 days after 12 December 2025. -/
theorem inForce_toDays : inForce.toDays = published.toDays + 20 := by
  have h := entryIntoForce_offset published .twentiethDay 20 rfl
  rw [entry_into_force_art33] at h
  exact h

/-- Art. 4(1): first implementation plan by implementing act. -/
def implementationPlanDeadline : Date := ⟨2026, 7, 2⟩
/-- Art. 23(3): list of chemicals for the observatory by implementing act. -/
def observatoryListDeadline : Date := ⟨2026, 7, 2⟩
/-- Art. 22(1): Union early warning system established by the EEA. -/
def earlyWarningSystemDeadline : Date := ⟨2027, 1, 2⟩
/-- Art. 22(4): first annual early warning report. -/
def firstEarlyWarningReportDeadline : Date := ⟨2027, 7, 2⟩
/-- Art. 9(1): Database of Study Notifications established by the ECHA. -/
def studyNotificationsDbDeadline : Date := ⟨2027, 11, 2⟩
/-- Art. 26(6): notification obligations apply from this date. -/
def notificationObligationsStart : Date := ⟨2027, 11, 2⟩
/-- Art. 31(2): penalties rules notified to the Commission. -/
def penaltiesNotificationDeadline : Date := ⟨2027, 11, 2⟩
/-- Art. 3(14) and Annex IV: the common data platform and its dedicated services established,
    with at least the Annex IV datasets; also the transfer deadlines of Arts. 6(2), 7(2), 7(3) and
    the functionalities deadline of Art. 15(4). -/
def platformEstablishedDeadline : Date := ⟨2029, 1, 2⟩
/-- Art. 25(1) and Art. 32(2): Union-wide human biomonitoring study commissioned; assessment on
    peer-reviewed published research data. -/
def hbmStudyDeadline : Date := ⟨2030, 1, 2⟩
/-- Art. 3(14): medicinal-product data from procedures concluded before 1 January 2026 incorporated
    progressively from this date; also the deadlines of Arts. 15(1), 32(1) and 32(4). -/
def progressiveMedicinalDataStart : Date := ⟨2032, 1, 2⟩
/-- Art. 15(1): database of environmental sustainability-related data. -/
def sustainabilityDbDeadline : Date := ⟨2032, 1, 2⟩
/-- Art. 32(4): general review of the Regulation. -/
def generalReviewDeadline : Date := ⟨2032, 1, 2⟩
/-- Art. 32(1): report on medicinal-product chemicals data. -/
def medicinalDataReportDeadline : Date := ⟨2032, 1, 2⟩
/-- Art. 3(14): all other relevant datasets, including pre-1 January 2026 data, incorporated
    progressively by this date. -/
def fullIntegrationDeadline : Date := ⟨2036, 1, 2⟩

/-- The phased integration timeline is ordered from entry into force to full incorporation:
    Arts. 33, 4(1), 23(3), 22(1) and (4), 9(1), 26(6), 31(2), 3(14), 25(1) and 32(1)/(4). -/
theorem application_timeline :
    inForce < implementationPlanDeadline ∧
    implementationPlanDeadline ≤ observatoryListDeadline ∧
    observatoryListDeadline < earlyWarningSystemDeadline ∧
    earlyWarningSystemDeadline < firstEarlyWarningReportDeadline ∧
    firstEarlyWarningReportDeadline < studyNotificationsDbDeadline ∧
    studyNotificationsDbDeadline ≤ notificationObligationsStart ∧
    notificationObligationsStart ≤ penaltiesNotificationDeadline ∧
    penaltiesNotificationDeadline < platformEstablishedDeadline ∧
    platformEstablishedDeadline ≤ hbmStudyDeadline ∧
    hbmStudyDeadline ≤ medicinalDataReportDeadline ∧
    medicinalDataReportDeadline ≤ sustainabilityDbDeadline ∧
    sustainabilityDbDeadline ≤ generalReviewDeadline ∧
    generalReviewDeadline < fullIntegrationDeadline := by
  decide

/-- Art. 3(14): data received under Art. 5 for an already incorporated dataset are made available
    through the platform within 90 days of receipt. -/
def platformAvailabilityDeadline (receipt : Date) : Date := receipt.addDays 90

theorem availability_within_90_days (r : Date) :
    (platformAvailabilityDeadline r).toDays = r.toDays + 90 := by
  simp [platformAvailabilityDeadline, Date.toDays_addDays]

theorem receipt_before_availability_deadline (r : Date) :
    r < platformAvailabilityDeadline r := by
  show r.toDays < (platformAvailabilityDeadline r).toDays
  simp [platformAvailabilityDeadline, Date.toDays_addDays]

/-! ## Delegation (Arts. 27 and 28) -/

/-- Art. 28(2): the delegation for the powers of Art. 3(4) and Art. 27 runs five years from
    1 January 2026. -/
def delegationStart : Date := inForce
/-- Art. 28(2): end of the five-year period, 1 January 2031. -/
def delegationEnd : Date := inForce.addMonths 60

theorem delegation_period_five_years : delegationEnd = ⟨2031, 1, 1⟩ := by
  decide

/-- Art. 28(2): the Commission report on the delegation is due not later than nine months
    before the end of the five-year period, i.e. 1 April 2030. -/
def delegationReportDeadline : Date := ⟨2030, 4, 1⟩

theorem report_nine_months_before_end :
    delegationReportDeadline.addMonths 9 = delegationEnd := by
  decide

/-- Art. 28(2): opposition to tacit extension not later than three months before the end of the
    period, i.e. 1 October 2030. -/
def oppositionDeadline : Date := ⟨2030, 10, 1⟩

theorem opposition_three_months_before_end :
    oppositionDeadline.addMonths 3 = delegationEnd := by
  decide

/-- Art. 28(2): the delegation dates are ordered: start, report, opposition, end. -/
theorem delegation_timeline :
    delegationStart < delegationReportDeadline ∧
    delegationReportDeadline < oppositionDeadline ∧
    oppositionDeadline < delegationEnd := by
  decide

/-- Art. 28(6): the objection period is three months, extended by three months at the initiative
    of the European Parliament or of the Council, six months at most. -/
def objectionPeriodMonths : Nat := 3
def objectionExtensionMonths : Nat := 3

theorem objection_period_max_six_months :
    objectionPeriodMonths + objectionExtensionMonths = 6 := by
  decide

/-- Art. 27: Annexes I, II, III and V are all amendable by delegated acts under Art. 28. -/
inductive Annex where
  | annexI | annexII | annexIII | annexV
  deriving DecidableEq

/-- Art. 27(1) to (4): every listed annex may be amended by delegated act. -/
def annexAmendable (_a : Annex) : Bool := true

theorem all_annexes_amendable : ∀ a : Annex, annexAmendable a = true := fun _ => rfl

/-! ## Agencies and the steering committee (Arts. 2(1) and 4(2)) -/

/-- Art. 2(1): the five Agencies. -/
inductive Agency where
  | echa | eea | efsa | ema | euOsha
  deriving DecidableEq, Repr

/-- Art. 2(1): there are exactly five Agencies. -/
def agencies : List Agency := [.echa, .eea, .efsa, .ema, .euOsha]

theorem agencies_count : agencies.length = 5 := rfl

theorem agencies_distinct :
    Agency.echa ≠ Agency.eea ∧ Agency.echa ≠ Agency.efsa ∧ Agency.echa ≠ Agency.ema ∧
    Agency.echa ≠ Agency.euOsha ∧ Agency.eea ≠ Agency.efsa ∧ Agency.eea ≠ Agency.ema ∧
    Agency.eea ≠ Agency.euOsha ∧ Agency.efsa ≠ Agency.ema ∧ Agency.efsa ≠ Agency.euOsha ∧
    Agency.ema ≠ Agency.euOsha := by
  decide

/-- Art. 4(2): the platform steering committee includes at least one representative from each
    of the five Agencies and as many representatives from the Commission as from all of the
    Agencies combined. -/
def steeringCommitteeValid (agencyReps commissionReps : Nat) : Bool :=
  decide (5 ≤ agencyReps) && commissionReps == agencyReps

theorem steering_five_and_five : steeringCommitteeValid 5 5 = true := by
  decide

theorem steering_too_few_agency_reps : steeringCommitteeValid 4 4 = false := by
  decide

theorem steering_commission_must_match : steeringCommitteeValid 5 6 = false := by
  decide

theorem steering_needs_all_five_agencies {a c : Nat}
    (h : steeringCommitteeValid a c = true) : 5 ≤ a := by
  simp only [steeringCommitteeValid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-! ## Common data platform content (Art. 3) -/

/-- Art. 3(3)(b): qualifying conditions of the active substance. -/
inductive MedActiveSubstanceCondition where
  | regulatoryProcessUnderPart1
  | pbtProperties
  | highEnvironmentalResidues
  deriving DecidableEq

/-- Art. 3(3)(c): qualifying data categories. -/
inductive MedDataCategory where
  | nonClinicalSafety
  | envRiskAssessment
  | maximumResidueLevels
  deriving DecidableEq

/-- Chemicals data related to human and veterinary medicinal products (Art. 3(3)). -/
structure MedicinalChemicalsData where
  heldByEMA : Bool
  cond : Option MedActiveSubstanceCondition
  category : Option MedDataCategory
  deriving DecidableEq

/-- Art. 3(3): such data enter the common data platform only if cumulatively held by the EMA
    (3(3)(a)), the active substance meets one of 3(3)(b)(i) to (iii), and the data fall into one
    of the 3(3)(c)(i) to (iii) categories. -/
def medicinalDataAdmissible (d : MedicinalChemicalsData) : Bool :=
  d.heldByEMA && d.cond.isSome && d.category.isSome

theorem medicinal_needs_ema (d : MedicinalChemicalsData) (h : d.heldByEMA = false) :
    medicinalDataAdmissible d = false := by
  simp [medicinalDataAdmissible, h]

theorem medicinal_needs_condition (d : MedicinalChemicalsData)
    (h : d.cond = none) : medicinalDataAdmissible d = false := by
  simp [medicinalDataAdmissible, h]

theorem medicinal_needs_category (d : MedicinalChemicalsData)
    (h : d.category = none) : medicinalDataAdmissible d = false := by
  simp [medicinalDataAdmissible, h]

theorem medicinal_admissible_example :
    medicinalDataAdmissible
      { heldByEMA := true, cond := some .pbtProperties, category := some .nonClinicalSafety }
      = true := by
  decide

/-- Art. 3(5): information excluded from the common data platform. -/
inductive ExcludedData where
  | clpArt45Info
  | cosmeticCpnpInfo
  deriving DecidableEq

/-- Art. 3(5)(a) and (b): the Art. 45 CLP information and the cosmetic CPNP information are not
    included in the platform. -/
def excludedFromPlatform : ExcludedData → Bool
  | .clpArt45Info | .cosmeticCpnpInfo => true

theorem clp_art45_excluded : excludedFromPlatform .clpArt45Info = true := rfl
theorem cosmetic_cpnp_excluded : excludedFromPlatform .cosmeticCpnpInfo = true := rfl

/-- Art. 3(8)(a) to (i): the dedicated services of the common data platform. -/
inductive DedicatedService where
  | ipchem
  | referenceValues
  | studyNotifications
  | regulatoryProcesses
  | articlesProducts
  | alternatives
  | obligations
  | standardFormats
  | sustainability
  deriving DecidableEq, Repr

/-- The nine dedicated services listed in Art. 3(8)(a) to (i). -/
def dedicatedServices : List DedicatedService :=
  [.ipchem, .referenceValues, .studyNotifications, .regulatoryProcesses, .articlesProducts,
    .alternatives, .obligations, .standardFormats, .sustainability]

theorem dedicatedServices_count : dedicatedServices.length = 9 := rfl

/-! ## Data flows (Art. 5) -/

/-- Funding source of a research activity (Art. 5(5) and (6)). -/
inductive FundingSource where
  | unionFramework
  | nationalProgramme
  | other
  deriving DecidableEq

/-- Art. 5(5): from 1 January 2026, researchers or research consortia funded by Union framework
    programmes or national programmes make all human biomonitoring data available to the EEA. -/
def mustProvideHbmToEEA (f : FundingSource) (d : Date) : Bool :=
  decide (inForce ≤ d) && (f == .unionFramework || f == .nationalProgramme)

/-- Art. 5(6): from 1 January 2026, researchers or research consortia funded by Union framework
    programmes make all environmental sustainability-related data available to the ECHA. -/
def mustProvideSustainabilityToECHA (f : FundingSource) (d : Date) : Bool :=
  decide (inForce ≤ d) && f == .unionFramework

theorem hbm_duty_starts_at_entry_into_force (f : FundingSource)
    (hf : (f == .unionFramework || f == .nationalProgramme) = true) :
    mustProvideHbmToEEA f ⟨2025, 12, 31⟩ = false ∧ mustProvideHbmToEEA f inForce = true := by
  have h1 : decide (inForce ≤ (⟨2025, 12, 31⟩ : Date)) = false := by decide
  have h2 : decide (inForce ≤ inForce) = true := by decide
  simp [mustProvideHbmToEEA, h1, h2, hf]

theorem sustainability_duty_union_framework_only :
    mustProvideSustainabilityToECHA .nationalProgramme inForce = false ∧
    mustProvideSustainabilityToECHA .unionFramework inForce = true := by
  decide

/-! ## Human biomonitoring purposes (Art. 6) -/

/-- The processing purposes named in Art. 6(3) to (8). -/
inductive HbmPurpose where
  | impactHealthEnv
  | exposureTrends
  | indicators
  | regulatoryIntervention
  | riskAssessment
  | needForAction
  | policyLegislation
  | studiesArt24_25
  | facilitateAgencies
  deriving DecidableEq

/-- Art. 6(3) to (8): the actors processing personal-data human biomonitoring data. -/
inductive HbmActor where
  | commission | eea | echa | efsa | ema | euOsha
  deriving DecidableEq

/-- The closed lists of purposes of Art. 6(3) (EEA: (a) to (g)), 6(4) (Commission: (a) to (h)),
    6(5) (ECHA: (a) to (i)), 6(6) (EFSA: (a) to (h)), 6(7) (EMA: (a) to (f)) and 6(8) (EU-OSHA:
    (a) to (g)). -/
def hbmPurposes : HbmActor → List HbmPurpose
  | .eea =>
      [.impactHealthEnv, .exposureTrends, .indicators, .regulatoryIntervention, .riskAssessment,
        .policyLegislation, .facilitateAgencies]
  | .commission =>
      [.impactHealthEnv, .exposureTrends, .indicators, .regulatoryIntervention, .riskAssessment,
        .needForAction, .policyLegislation, .studiesArt24_25]
  | .echa =>
      [.impactHealthEnv, .exposureTrends, .indicators, .regulatoryIntervention, .riskAssessment,
        .needForAction, .policyLegislation, .studiesArt24_25, .facilitateAgencies]
  | .efsa =>
      [.impactHealthEnv, .exposureTrends, .indicators, .regulatoryIntervention, .riskAssessment,
        .needForAction, .policyLegislation, .studiesArt24_25]
  | .ema =>
      [.impactHealthEnv, .exposureTrends, .riskAssessment, .needForAction,
        .regulatoryIntervention, .policyLegislation]
  | .euOsha =>
      [.impactHealthEnv, .exposureTrends, .indicators, .regulatoryIntervention, .riskAssessment,
        .needForAction, .policyLegislation]

/-- Art. 6(3) to (8): processing of human biomonitoring data constituting personal data is allowed
    only for the listed purposes. -/
def hbmProcessingAllowed (a : HbmActor) (p : HbmPurpose) : Bool :=
  (hbmPurposes a).contains p

theorem hbm_purpose_counts :
    (hbmPurposes .eea).length = 7 ∧ (hbmPurposes .commission).length = 8 ∧
    (hbmPurposes .echa).length = 9 ∧ (hbmPurposes .efsa).length = 8 ∧
    (hbmPurposes .ema).length = 6 ∧ (hbmPurposes .euOsha).length = 7 := by
  decide

theorem ema_no_indicators : hbmProcessingAllowed .ema .indicators = false := rfl
theorem eea_no_need_for_action : hbmProcessingAllowed .eea .needForAction = false := rfl
theorem echa_facilitates : hbmProcessingAllowed .echa .facilitateAgencies = true := rfl
theorem commission_studies : hbmProcessingAllowed .commission .studiesArt24_25 = true := rfl

/-- Art. 6(9) and (10): no sharing with third parties; the EEA and the ECHA publish the data only
    in anonymised form through the IPCHEM. -/
def hbmThirdPartySharingAllowed : Bool := false
def hbmPublicFormAnonymised : Bool := true

/-! ## Dedicated services (Arts. 7 to 16) -/

/-- Art. 22(2)(a) to (g) signal sources are listed below with the early warning system; here the
    regulatory process fields. Art. 10(2)(a) to (f) and 10(3)(a) to (f): the six information items
    for each regulatory process or activity. -/
inductive RegProcessField where
  | chemicalIdentity
  | legalActAndProcess
  | responsible
  | status
  | outcome
  | dates
  deriving DecidableEq, Repr

/-- The six items of Art. 10(2)(a) to (f). -/
def regProcessFields : List RegProcessField :=
  [.chemicalIdentity, .legalActAndProcess, .responsible, .status, .outcome, .dates]

theorem regProcessFields_count : regProcessFields.length = 6 := rfl

/-- Art. 10(4): the information on a regulatory process is made available to the public once the
    process has formally started. -/
def regulatoryProcessPublic (formallyStarted : Bool) : Bool := formallyStarted

theorem not_started_not_public : regulatoryProcessPublic false = false := rfl
theorem started_public : regulatoryProcessPublic true = true := rfl

/-- Art. 13(2): the obligations database is updated on a regular basis, at least annually, so
    the gap between two updates is at most twelve months. -/
def obligationsUpdateTimely (last next : Date) : Bool := decide (next ≤ last.addMonths 12)

theorem obligations_annual_boundary :
    obligationsUpdateTimely ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ = true := by
  decide

theorem obligations_annual_exceeded :
    obligationsUpdateTimely ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ = false := by
  decide

/-- Art. 9(3): the data in the Database of Study Notifications are confidential and not public,
    while Art. 9(6) gives Authorities and national enforcement authorities access before
    incorporation. -/
def studyNotificationsPublic : Bool := false
def studyNotificationsAuthorityAccess : Bool := true

/-! ## Standard formats and controlled vocabularies (Arts. 17 and 18) -/

/-- A standard format with the qualities of Art. 17(2)(a) to (e) and the mandatory requirements
    of Art. 17(3). -/
structure StandardFormat where
  avoidsProprietary : Bool
  reusesExisting : Bool
  oecdOrInternational : Bool
  consistentWithOthers : Bool
  interoperableWithSubmission : Bool
  interoperableWithPlatform : Bool
  userFriendly : Bool
  deriving DecidableEq

/-- Art. 17(2)(a) to (e): qualities to be pursued to the extent possible. -/
def formatDesirableQualities (f : StandardFormat) : Bool :=
  f.avoidsProprietary && f.reusesExisting && f.oecdOrInternational && f.consistentWithOthers &&
    f.interoperableWithSubmission

/-- Art. 17(3): the standard format shall be interoperable with the common data platform and
    user-friendly; these two are mandatory. -/
def formatMandatoryQualities (f : StandardFormat) : Bool :=
  f.interoperableWithPlatform && f.userFriendly

theorem platform_interoperability_mandatory (f : StandardFormat)
    (h : f.interoperableWithPlatform = false) : formatMandatoryQualities f = false := by
  simp [formatMandatoryQualities, h]

theorem user_friendliness_mandatory (f : StandardFormat)
    (h : f.userFriendly = false) : formatMandatoryQualities f = false := by
  simp [formatMandatoryQualities, h]

/-- Art. 17(5)(a) to (k): the eleven Union legal acts whose dossiers are made available in IUCLID. -/
def iuclidDossierActs : List String :=
  ["1831/2003", "1935/2004", "1331/2008", "1332/2008", "1333/2008", "1334/2008", "1223/2009",
    "234/2011", "2009/48/EC", "1107/2009", "396/2005"]

theorem iuclid_acts_count : iuclidDossierActs.length = 11 := rfl

/-- Arts. 17(7) and (8) and 18(7) and (8): an identified divergence between formats or vocabularies
    is handled either by the agencies concerned or by a Commission implementing act. -/
def divergenceHandled (identified agenciesResolved commissionAct : Bool) : Bool :=
  !identified || agenciesResolved || commissionAct

theorem unresolved_divergence_needs_commission_act
    (h1 : identified = true) (h2 : agenciesResolved = false) (h3 : commissionAct = false) :
    divergenceHandled identified agenciesResolved commissionAct = false := by
  simp [divergenceHandled, h1, h2, h3]

theorem resolved_divergence_no_commission_act_needed
    (h1 : identified = true) (h2 : agenciesResolved = true) :
    divergenceHandled identified agenciesResolved false = true := by
  simp [divergenceHandled, h1, h2]

/-- Art. 18(2): controlled vocabularies are prioritised for the identification of chemicals and
    the characterisation of their forms. -/
def vocabularyPriorities : List String :=
  ["identification of chemicals", "characterisation of their forms"]

/-- Art. 18(5)(a): controlled vocabularies are made available free of charge as open datasets. -/
def vocabulariesOpenData : Bool := true

/-! ## Access, confidentiality and use (Arts. 19 and 20) -/

/-- Chemicals data on the platform, with the Art. 5(2) indication whether it is not made
    available to the public under the originating Union act. -/
structure PlatformData where
  indicatedNotPublic : Bool
  deriving DecidableEq

/-- Art. 19(1): the public has access to all platform data except data indicated under Art. 5(2)
    as not public. -/
def publicAccess (d : PlatformData) : Bool := !d.indicatedNotPublic

/-- Art. 19(2): the Authorities have access to all platform data, including non-public ones. -/
def authorityAccess (_d : PlatformData) : Bool := true

/-- Art. 20(3): data indicated as not public may not be made public without the originator's
    consent. -/
def disclosureAllowed (d : PlatformData) (originatorConsent : Bool) : Bool :=
  !d.indicatedNotPublic || originatorConsent

theorem public_data_accessible_to_authorities (d : PlatformData)
    (_h : publicAccess d = true) : authorityAccess d = true := rfl

theorem non_public_needs_consent (d : PlatformData)
    (h : d.indicatedNotPublic = true) : disclosureAllowed d false = false := by
  simp [disclosureAllowed, h]

theorem non_public_with_consent (d : PlatformData)
    (h : d.indicatedNotPublic = true) : disclosureAllowed d true = true := by
  simp [disclosureAllowed, h]

/-- Art. 9(3) with Arts. 19 and 20: Database of Study Notifications data are never public,
    but Authorities do have access to them. -/
theorem study_notifications_confidential_but_authority_access :
    studyNotificationsPublic = false ∧ studyNotificationsAuthorityAccess = true := by
  decide

/-- Art. 20(2): platform data may not be used to fulfil duty holders' legal obligations except
    for the completeness assessment or where an Annex I act provides for sharing. -/
def useForDutyHolderObligations (completenessAssessment sharingProvided : Bool) : Bool :=
  completenessAssessment || sharingProvided

theorem no_use_for_obligations_without_exception :
    useForDutyHolderObligations false false = false := rfl

/-! ## Monitoring and outlook (Arts. 21 to 23) -/

/-- Art. 21(1)(a) to (c): the three purposes of the framework of indicators. -/
inductive IndicatorPurpose where
  | lifecyclePollution
  | exposureDriversImpacts
  | effectiveness
  deriving DecidableEq, Repr

/-- Art. 21(1): the three indicator purposes. -/
def indicatorPurposes : List IndicatorPurpose :=
  [.lifecyclePollution, .exposureDriversImpacts, .effectiveness]

theorem indicatorPurposes_count : indicatorPurposes.length = 3 := rfl

/-- Art. 21(2): the aggregated territory-based risk indicator covers both time and spatial trends
    in exposure and the associated health risks; both components are required. -/
def aggregatedRiskIndicatorComplete (trends healthRisks : Bool) : Bool :=
  trends && healthRisks

theorem aggregated_indicator_needs_both :
    aggregatedRiskIndicatorComplete true false = false ∧
    aggregatedRiskIndicatorComplete true true = true := by
  decide

/-- Art. 21(3): the indicator dashboard is established by the EEA and made available to the
    public by the ECHA through the common data platform. -/
def indicatorDashboardPublic : Bool := true

/-- Art. 22(2)(a) to (g): the sources of early warning signals. -/
inductive WarningSignalSource where
  | efsaEmergingRisksNetwork
  | nationalEarlyWarningSystems
  | eeaData
  | targetedLiteratureSearches
  | agencyData
  | euDatasetCatalogue
  | unionLawImplementation
  deriving DecidableEq, Repr

/-- The seven signal sources of Art. 22(2)(a) to (g). -/
def warningSignalSources : List WarningSignalSource :=
  [.efsaEmergingRisksNetwork, .nationalEarlyWarningSystems, .eeaData, .targetedLiteratureSearches,
    .agencyData, .euDatasetCatalogue, .unionLawImplementation]

theorem warningSignalSources_count : warningSignalSources.length = 7 := rfl

/-- Art. 22(4): within nine months of the presentation of each annual report, the Authorities
    consider regulatory, policy or enforcement actions. -/
def actionConsiderationDeadline (reportPresented : Date) : Date := reportPresented.addMonths 9

theorem first_report_action_deadline :
    actionConsiderationDeadline firstEarlyWarningReportDeadline = ⟨2028, 4, 2⟩ := by
  decide

theorem report_presented_before_deadline :
    firstEarlyWarningReportDeadline < actionConsiderationDeadline firstEarlyWarningReportDeadline := by
  decide

/-- Art. 23(2): the Commission selects the observatory chemicals on the basis of scientific and
    technical progress and using the signals of the early warning system (Art. 22). -/
def observatorySelectionOk (scientificProgress signalsAvailable : Bool) : Bool :=
  scientificProgress && signalsAvailable

theorem observatory_needs_signals :
    observatorySelectionOk true false = false ∧ observatorySelectionOk true true = true := by
  decide

/-- Art. 23(3) with Art. 29 and Art. 5 of Regulation (EU) No 182/2011: the list of observatory
    chemicals is adopted under the examination procedure, where a negative opinion of the committee
    bars adoption. -/
theorem examination_negative_bars_adoption (ctx : Context) (b : EuLaw.Institutions.Ballot)
    (h : examinationOpinion ctx.allParticipate b = .negative) :
    examinationOutcome ctx b = .cannotAdopt := by
  simp [examinationOutcome, h]

/-! ## Data generation mechanism and human biomonitoring study (Arts. 24 and 25) -/

/-- A scientific study considered for commissioning by the ECHA under Art. 24. -/
structure CommissionedStudy where
  obtainableThroughExistingProvisions : Bool
  predominantResearchObjective : Bool
  usesVertebrateAnimals : Bool
  validatedNonAnimalMethodAvailable : Bool
  deriving DecidableEq

/-- Art. 24(4): the ECHA commissions a study only where results cannot be obtained through
    existing legal provisions under Annex I, Part 1 acts, gives priority to validated non-animal
    methods with vertebrate animal testing only as a last resort, and does not commission studies
    with a predominant research objective. -/
def studyCommissionAllowed (s : CommissionedStudy) : Bool :=
  !s.obtainableThroughExistingProvisions && !s.predominantResearchObjective &&
    (!s.usesVertebrateAnimals || !s.validatedNonAnimalMethodAvailable)

theorem not_allowed_when_obtainable_elsewhere (s : CommissionedStudy)
    (h : s.obtainableThroughExistingProvisions = true) :
    studyCommissionAllowed s = false := by
  simp [studyCommissionAllowed, h]

theorem not_allowed_with_predominant_research_objective (s : CommissionedStudy)
    (h : s.predominantResearchObjective = true) :
    studyCommissionAllowed s = false := by
  simp [studyCommissionAllowed, h]

theorem vertebrate_testing_only_as_last_resort (s : CommissionedStudy)
    (h1 : s.usesVertebrateAnimals = true) (h2 : s.validatedNonAnimalMethodAvailable = true) :
    studyCommissionAllowed s = false := by
  simp [studyCommissionAllowed, h1, h2]

theorem non_animal_study_allowed :
    studyCommissionAllowed
      { obtainableThroughExistingProvisions := false, predominantResearchObjective := false,
        usesVertebrateAnimals := false, validatedNonAnimalMethodAvailable := true }
      = true := by
  decide

/-- Art. 24(2): the Commission may request verification studies in exceptional circumstances of
    serious controversy or conflicting results. -/
def verificationRequestGrounds (seriousControversy conflictingResults : Bool) : Bool :=
  seriousControversy || conflictingResults

theorem verification_grounds :
    verificationRequestGrounds true false = true ∧ verificationRequestGrounds false true = true ∧
    verificationRequestGrounds false false = false := by
  decide

/-- Art. 24(8): the business operator has 30 days from receipt to comment on a sample request. -/
def sampleRequestCommentDeadline (receipt : Date) : Date := receipt.addDays 30

theorem sample_comment_period_30_days (r : Date) :
    (sampleRequestCommentDeadline r).toDays = r.toDays + 30 := by
  simp [sampleRequestCommentDeadline, Date.toDays_addDays]

/-- Art. 32(3): within two years of completing the Art. 25 human biomonitoring study, the
    Commission assesses whether to require regular studies. -/
def hbmRegularityReviewDeadline (completed : Date) : Date := completed.addMonths 24

theorem hbm_review_within_two_years_of_study :
    hbmRegularityReviewDeadline hbmStudyDeadline = ⟨2032, 1, 2⟩ := by
  decide

/-! ## Notification of studies (Art. 26) -/

/-- Art. 26(1) and (3): the notifiers. -/
inductive StudyNotifier where
  | businessOperator
  | laboratory
  deriving DecidableEq

/-- A study whose notification is considered. -/
structure Study where
  notifiedUnder178Art32b : Bool
  defenceExemption : Bool
  deriving DecidableEq

/-- Arts. 26(1), (3), (6) and (7): business operators and laboratories notify studies to the
    Database of Study Notifications without delay from 2 November 2027, except studies notified
    under Art. 32b of Regulation (EC) No 178/2002 and studies covered by a defence or
    national-security exemption. -/
def notificationRequired (_n : StudyNotifier) (s : Study) (d : Date) : Bool :=
  decide (notificationObligationsStart ≤ d) && !s.notifiedUnder178Art32b && !s.defenceExemption

theorem no_duty_before_2027_11_02 (n : StudyNotifier) (s : Study) :
    notificationRequired n s ⟨2027, 11, 1⟩ = false := by
  have h : decide (notificationObligationsStart ≤ (⟨2027, 11, 1⟩ : Date)) = false := by decide
  simp [notificationRequired, h]

theorem duty_from_2027_11_02 (s : Study) (h1 : s.notifiedUnder178Art32b = false)
    (h2 : s.defenceExemption = false) :
    notificationRequired .businessOperator s ⟨2027, 11, 2⟩ = true ∧
    notificationRequired .laboratory s ⟨2027, 11, 2⟩ = true := by
  have h : decide (notificationObligationsStart ≤ (⟨2027, 11, 2⟩ : Date)) = true := by decide
  simp [notificationRequired, h, h1, h2]

theorem studies_178_32b_never_notified_here (n : StudyNotifier) (d : Date) :
    notificationRequired n { notifiedUnder178Art32b := true, defenceExemption := false } d
      = false := by
  simp [notificationRequired]

theorem defence_exempted_never_notified_here (n : StudyNotifier) (d : Date) :
    notificationRequired n { notifiedUnder178Art32b := false, defenceExemption := true } d
      = false := by
  simp [notificationRequired]

theorem same_duty_for_both_notifiers (s : Study) (d : Date) :
    notificationRequired .businessOperator s d = notificationRequired .laboratory s d := rfl

/-! ## Penalties (Art. 31) -/

/-- Art. 31(1): penalties must be effective, proportionate and dissuasive; all three qualities
    are required. -/
def penaltiesAdequate (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

theorem penalties_need_all_three :
    penaltiesAdequate true true false = false ∧ penaltiesAdequate true false true = false ∧
    penaltiesAdequate false true true = false ∧ penaltiesAdequate true true true = true := by
  decide

end EuLaw.Chemicals.ChemicalsDataPlatform
