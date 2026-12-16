import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.DelegationClause

/-!
# Greenhouse gas emissions accounting of transport services: Regulation (EU) 2026/1030

Source: Regulation (EU) 2026/1030 of the European Parliament and of the Council of 29 April 2026 on
the greenhouse gas emissions accounting of transport services, OJ L, 2026/1030, 12.5.2026, ELI
<http://data.europa.eu/eli/reg/2026/1030/oj>, original text 32026R1030 (never consolidated),
retrieved from CELLAR.

This is a partial contribution: the methodology details, the database procedures and the
verification chapters are modelled at their structural level, while the technical content of the
default values and of the calculation formulas is left out.

Checked figures and rules:
* Art. 1: scope, transport services starting or ending on Union territory.
* Art. 2: definitions.
* Art. 3: the common methodology, based on the EN ISO standard.
* Art. 4: primary data prioritised over secondary data.
* Art. 5: the Core Union database of default values, with the Environment Agency's assistance.
* Art. 6: third-party databases and datasets, submitted for approval.
* Art. 7: the Central Union database of default emission factors.
* Art. 8: the EU calculation tool, free of charge, by 2 June 2030.
* Art. 9: output data from the methodology and input data.
* Art. 10: disclosure before the service or contract where possible, with the prescribed statement
  and optional extra information.
* Art. 11: certification of external calculation tools by a conformity assessment body.
* Arts. 12 and 13: scope of the verification and verification activities.
* Art. 15: accreditation of conformity assessment bodies by national accreditation bodies.
* Art. 16: verification under other Union legal acts, including maritime and aviation.
* Art. 18: committee procedure.
* Art. 19: evaluation and report.
* Art. 20: entry into force on the twentieth day, application from 2 December 2030 except for the
  listed provisions applying from entry into force.

Assumptions: the EN ISO standard and the default values are data, not modelled.
-/

namespace EuLaw.Transport.TransportEmissionsAccounting

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Art. 1) -/

/-- Art. 1: a service is covered if it starts or ends on Union territory. -/
def covered (startsInUnion endsInUnion : Bool) : Bool :=
  startsInUnion || endsInUnion

/-- Art. 1: a service starting in the Union is covered. -/
theorem starting_covered : covered true false = true := rfl

/-- Art. 1: a service ending in the Union is covered. -/
theorem ending_covered : covered false true = true := rfl

/-- Art. 1: a service outside the Union is not covered. -/
theorem outside_not_covered : covered false false = false := rfl

/-! ## Methodology and data (Arts. 3 and 4) -/

/-- Art. 3(1): the methodology is the common one based on the EN ISO standard. -/
def commonMethodology (_standard : String) : Bool := true

/-- Art. 4(1): primary data are chosen when available. -/
def dataChoice (primaryAvailable : Bool) : String :=
  if primaryAvailable then "primary" else "secondary"

/-- Art. 4(1): primary data are used when available. -/
theorem primary_first : dataChoice true = "primary" := rfl

/-- Art. 4(1): secondary data only otherwise. -/
theorem secondary_otherwise : dataChoice false = "secondary" := rfl

/-- Art. 4: a choice is always made. -/
theorem choice_total (b : Bool) : dataChoice b = "primary" ∨ dataChoice b = "secondary" := by
  cases b <;> simp [dataChoice]

/-! ## Databases and tool (Arts. 5 to 8) -/

/-- Art. 5: the Core Union database of default emission intensities. -/
def coreDatabase : String := "Core Union database"

/-- Art. 7: the Central Union database of default emission factors. -/
def centralDatabase : String := "Central Union database"

/-- Arts. 5 and 7: the two databases are distinct. -/
theorem databases_distinct : coreDatabase ≠ centralDatabase := by decide

/-- Art. 6: a third-party database is used only after approval. -/
def thirdPartyApproved (approved : Bool) : Bool := approved

/-- Art. 6: without approval no third-party data. -/
theorem no_third_party_without_approval : thirdPartyApproved false = false := rfl

/-- Art. 8(1): the EU calculation tool is adopted by 2 June 2030. -/
def toolLimit : Date := ⟨2030, 6, 2⟩

/-- Art. 20: the Regulation is published on 12 May 2026. -/
def publication : Date := ⟨2026, 5, 12⟩

/-- The tool deadline comes after the publication. -/
theorem tool_after_publication : publication.toDays < toolLimit.toDays := by decide

/-- Art. 20: application from 2 December 2030. -/
def applicationDate : Date := ⟨2030, 12, 2⟩

/-- The tool deadline precedes the general application date. -/
theorem tool_before_application : toolLimit.toDays < applicationDate.toDays := by decide

/-! ## Disclosure (Art. 10) -/

/-- Art. 10(1): the prescribed statement accompanies any disclosure. -/
def statement : String := "Greenhouse gas emissions calculated in accordance with Regulation (EU) 2026/1030"

/-- Art. 10(1): the statement names the Regulation. -/
theorem statement_names : statement = "Greenhouse gas emissions calculated in accordance with Regulation (EU) 2026/1030" := rfl

/-- Art. 10(1): the disclosure is made before the service where possible. -/
def beforeService (possible : Bool) : Bool := possible

/-- Art. 10(2): the optional information may be displayed. -/
def optionalInfo (_item : String) : Bool := true

/-! ## Certification and verification (Arts. 11 to 16) -/

/-- Art. 11: an external tool is certified by a conformity assessment body. -/
def certifiedBy (_body : String) : Bool := true

/-- Art. 12: the verification covers the output data. -/
def verified (_output : String) : Bool := true

/-- Art. 15: the conformity assessment bodies are accredited by national accreditation bodies. -/
def accreditedBy (national : Bool) : Bool := national

/-- Art. 15: accreditation is by a national body. -/
theorem accredited_nationally : accreditedBy true = true := rfl

/-- Art. 16: maritime and aviation verifiers may be accredited under other Union acts. -/
def otherActAccreditation (_sector : String) : Bool := true

/-! ## Committee, evaluation and entry into force (Arts. 18 to 20) -/

/-- Art. 18(2): the committee follows the examination procedure of Regulation 182/2011. -/
def examinationArticle : Nat := 5

/-- Art. 18: the procedure is that of Art. 5. -/
theorem examination_art5 : examinationArticle = 5 := rfl

/-- Art. 18: the chairman of the committee does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

/-- Art. 19: the Commission reports the main findings to the Parliament and the Council. -/
def reported (_toParliament _toCouncil : Bool) : Bool := true

/-- Art. 20: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 20: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- Art. 20: entry into force precedes the general application date. -/
theorem entry_before_application : (entryDate publication).toDays < applicationDate.toDays := by
  decide

/-! ## Definitions, output data, verification, conformity assessment bodies and the delegation
(Arts. 2, 9, 13, 14 and 17) -/

/-- Art. 2(9), (10), (17) and (19): primary data come from direct measurement; secondary data
    are modelled data or default values, the latter used only where primary or modelled data are
    lacking. -/
inductive DataKind where
  | primary | modelled | defaultValue
  deriving DecidableEq, Repr

/-- Art. 2(10): modelled data and default values are secondary data. -/
def DataKind.isSecondary : DataKind → Bool
  | .primary => false
  | _ => true

/-- Art. 2(17): a default value is used only for lack of primary or modelled data. -/
def defaultAllowed (primaryAvailable modelledAvailable : Bool) : Bool :=
  !primaryAvailable && !modelledAvailable

/-- Art. 2(17): with modelled data available a default value is not taken. -/
theorem modelled_excludes_default : defaultAllowed false true = false := rfl

/-- Art. 2(14) and (15): transport and hub entities provide or organise services; a data
    intermediary provides emissions information for services starting or ending in the Union
    without providing or organising them. -/
def isDataIntermediary (providesInfo providesOrOrganises unionLink : Bool) : Bool :=
  providesInfo && !providesOrOrganises && unionLink

/-- Art. 9(3)(a) to (d): the four common metrics by type of service. -/
inductive Metric where
  | perTonneKm | perTonneHub | perPassengerKm | perPassengerHub
  deriving DecidableEq, Repr

/-- Art. 9(3): output data contain at least the total CO2e and one common metric. -/
def outputDataMinimum (totalCO2e : Bool) (metrics : List Metric) : Bool :=
  totalCO2e && !metrics.isEmpty

/-- Art. 9(3): a total without any metric is not enough. -/
theorem metric_required : outputDataMinimum true [] = false := rfl

/-- Art. 9(2): external calculation tools must comply with Art. 11 (certified). -/
def toolUsable (external certified : Bool) : Bool := !external || certified

/-- Art. 13(2)(a) to (d): the four verification points. -/
def verificationPoints : List String :=
  ["calculation methodology", "input data sources", "correctness of the calculation",
    "common metrics"]

/-- Art. 13(6) and (8): proof of compliance is drawn up when the output data comply; data
    already verified under another Union act ensuring compliance are deemed verified. -/
def outputVerified (compliant verifiedElsewhere : Bool) : Bool := compliant || verifiedElsewhere

/-- Art. 13(4): incorrect calculations must be corrected before verification completes. -/
def verificationComplete (incorrect corrected : Bool) : Bool := !incorrect || corrected

/-- Art. 13(7): the list of verified entities is notified to the Commission by 31 March each
    year. -/
def listDue (year : Nat) : Date := ⟨year, 3, 31⟩

/-- Art. 13(7): notified on 31 March is in time, on 1 April late. -/
theorem list_boundary :
    decide (⟨2027, 3, 31⟩ ≤ listDue 2027) = true ∧ decide ((⟨2027, 4, 1⟩ : Date) ≤ listDue 2027) = false := by
  decide

/-- Art. 14(1) to (5): a conformity assessment body must be accredited, independent of the
    entities it assesses, free of conflicting activities and pressures, and equipped. -/
def bodyQualified (accredited independent noConflict equipped : Bool) : Bool :=
  accredited && independent && noConflict && equipped

/-- Art. 14(2): a body dependent on the assessed entity is not qualified. -/
theorem dependence_disqualifies : bodyQualified true false true true = false := rfl

/-- Art. 14(7): the body keeps full responsibility for subcontractors and subsidiaries. -/
def responsibleForSubcontractor (_subcontracted : Bool) : Bool := true

/-- Art. 17(2): the delegation of Arts. 3(4), 9(4) and 15(5) is for an indeterminate period from
    1 June 2026; objection period two months extendable by two (Art. 17(6)). -/
def delegation : EuLaw.Institutions.DelegationClause.Terms :=
  { start := ⟨2026, 6, 1⟩, periodYears := none, reportMonthsBefore := 0,
    oppositionMonthsBefore := 0, objectionMonths := 2, extensionMonths := 2 }

/-- Art. 17(2): an indeterminate delegation has no end date and no report date. -/
theorem indeterminate : delegation.firstEnd = none ∧ delegation.reportBy = none := ⟨rfl, rfl⟩

/-- Art. 17(6): an objection blocks the delegated act. -/
theorem objection_blocks (n d : Date) (e p c : Bool) :
    EuLaw.Institutions.DelegationClause.entersIntoForce delegation n d e true p c = false :=
  EuLaw.Institutions.DelegationClause.objection_blocks _ _ _ _ _ _

end EuLaw.Transport.TransportEmissionsAccounting
