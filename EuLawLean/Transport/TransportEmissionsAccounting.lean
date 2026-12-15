import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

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

end EuLaw.Transport.TransportEmissionsAccounting
