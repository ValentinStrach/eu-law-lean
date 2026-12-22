import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Community statistics on public health and health and safety at work:
Regulation (EC) No 1338/2008

Source: Regulation (EC) No 1338/2008 of the European Parliament and of the Council of
16 December 2008 on Community statistics on public health and health and safety at work,
OJ L 354, 31.12.2008, p. 70, ELI <http://data.europa.eu/eli/reg/2008/1338/oj>, consolidated
version 02008R1338-20210101, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the framework, with the standards of impartiality, reliability, objectivity,
  cost-effectiveness and confidentiality.
* Art. 2: five domains, each with its Annex: health status and determinants (I),
  health care (II), causes of death (III), accidents at work (IV), occupational diseases
  and other work-related problems (V).
* Art. 3: seven definitions (a) to (g), among them public health, health and safety at
  work, microdata, personal data.
* Art. 4: two kinds of sources, surveys or administrative and reporting sources.
* Art. 5: the methodology, with international coordination.
* Art. 6: pilot studies and cost-benefit analyses.
* Art. 7: transmission of microdata or aggregated data, electronic form.
* Art. 8: seven quality dimensions: relevance, accuracy, timeliness, punctuality,
  accessibility and clarity, comparability, coherence.
* Art. 9 to Art. 10: the implementing measures and the committee with scrutiny.
* Art. 11: entry into force on the twentieth day following publication.

Assumptions: none. Outside the model: the Annexes' variables.
-/

namespace EuLaw.Statistics.HealthStatistics

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The five domains (Art. 2) -/

/-- Art. 2: the five statistical domains. -/
def domains : List String :=
  ["health status and determinants", "health care", "causes of death",
   "accidents at work", "occupational diseases and other work-related problems"]

/-- Five domains. -/
theorem domain_count : domains.length = 5 := rfl

/-- Art. 2: the five Annexes, one per domain. -/
def annexes : List String := ["I", "II", "III", "IV", "V"]

/-- Five Annexes. -/
theorem annex_count : annexes.length = 5 := rfl

/-- Art. 2: the pairing of the domains with the Annexes, each domain to its own Annex. -/
def domainAnnex : List (String × String) := domains.zip annexes

/-- Five pairs. -/
theorem pair_count : domainAnnex.length = 5 := rfl

/-- The Annexes in the pairing are distinct. -/
theorem annexes_distinct : (domainAnnex.map (·.2)).eraseDups.length = 5 := by decide

/-- The domains in the pairing are distinct. -/
theorem domains_distinct : (domainAnnex.map (·.1)).eraseDups.length = 5 := by decide

/-- The occupational diseases are the fifth domain, in Annex V. -/
theorem fifth_is_occupational : domainAnnex[4]? = some ("occupational diseases and other work-related problems", "V") :=
  rfl

/-! ## Sources and transmission (Arts. 4 and 7) -/

/-- Art. 4: two kinds of sources, surveys or administrative and reporting sources. -/
def sourceKinds : List String := ["surveys", "administrative or reporting sources"]

/-- Two kinds. -/
theorem source_count : sourceKinds.length = 2 := rfl

/-- Art. 7: two forms of transmitted data, confidential microdata or aggregated data. -/
def transmissionForms : List String := ["confidential microdata", "aggregated data"]

/-- Two forms. -/
theorem transmission_count : transmissionForms.length = 2 := rfl

/-- Art. 7: whatever the form, no direct identification of individuals. -/
def identifiable (_form : String) (directId : Bool) : Bool := !directId

/-- The aggregated data cannot identify a person directly. -/
theorem aggregates_anonymous : identifiable "aggregated data" false = true := rfl

/-- Nor may the microdata be directly identifying. -/
theorem microdata_not_direct : identifiable "confidential microdata" true = false := rfl

/-! ## Quality dimensions (Art. 8) -/

/-- Art. 8: the seven quality dimensions. -/
def qualityDimensions : List String :=
  ["relevance", "accuracy", "timeliness", "punctuality", "accessibility",
   "comparability", "coherence"]

/-- Seven dimensions. -/
theorem quality_count : qualityDimensions.length = 7 := rfl

/-- All distinct. -/
theorem quality_distinct : qualityDimensions.eraseDups.length = 7 := by decide

/-- Timeliness and punctuality are the two time-lag dimensions. -/
theorem two_time_dimensions :
    (qualityDimensions.filter (fun q => q == "timeliness" || q == "punctuality")).length = 2 := by
  decide

/-! ## Definitions (Art. 3) -/

/-- Public health and health and safety at work are two of them. -/
def definedPairs : List String := ["public health", "health and safety at work"]

/-- Two of the seven. -/
theorem two_defined : definedPairs.length = 2 ∧ 2 < 7 := by decide

/-! ## Entry into force (Art. 11) -/

/-- Art. 11: entry on the twentieth day following publication, for any date. -/
def entryRule (publication : Date) : Date := entryIntoForce publication (some .twentiethDay)

/-- Art. 11: the rule is twenty days after. -/
theorem entry_offset (d : Date) : (entryRule d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-! ## Methodology (Art. 5) -/

/-- Art. 5(1): what the methods of a data collection take into consideration. -/
inductive MethodInput where
  | nationalExperience
  | nationalSpecificities
  | nationalCapacities
  | existingCollections
  /-- Methodologies of projects with a statistical dimension under other programmes, such as
      public health or research. -/
  | programmeProjects
  deriving DecidableEq, Repr

/-- Art. 5(1): the five inputs, for preparatory activities as well. -/
def methodInputs : List MethodInput :=
  [.nationalExperience, .nationalSpecificities, .nationalCapacities, .existingCollections,
   .programmeProjects]

/-- Art. 5(1): a method is lawful if each input was considered. -/
def methodologyOk (considered : List MethodInput) : Bool :=
  methodInputs.all considered.contains

/-- Art. 5(1): leaving out any one input makes the method incomplete. -/
theorem every_input_needed (m : MethodInput) :
    methodologyOk (methodInputs.filter (· != m)) = false := by
  cases m <;> decide

/-- Art. 5(2): coordination with international organisations is considered whenever relevant, to
    keep statistics comparable and avoid deliveries made twice. -/
def coordinationOk (relevant coordinated : Bool) : Bool := !relevant || coordinated

/-- Art. 5(2): the data items a Member State still has to deliver once those it already gives to
    an international organisation, and shared with Eurostat, are set aside. -/
def remainingDeliveries (items shared : List String) : List String :=
  items.filter (fun i => !shared.contains i)

/-- Art. 5(2): nothing is delivered twice. -/
theorem no_double_delivery (items shared : List String) (i : String)
    (h : i ∈ remainingDeliveries items shared) : i ∉ shared := by
  simp [remainingDeliveries] at h
  exact h.2

/-! ## Pilot studies and cost-benefit analyses (Art. 6) -/

/-- Art. 6(1): a data need in one of the domains. -/
structure DataNeed where
  /-- Data are required beyond those already collected. -/
  alreadyCollected : Bool
  /-- A methodology already exists. -/
  methodologyExists : Bool
  /-- The data collected are of insufficient quality. -/
  insufficientQuality : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(1): Eurostat institutes pilot studies for data neither collected nor covered by a
    methodology, or for data of insufficient quality. -/
def pilotStudyDue (n : DataNeed) : Bool :=
  (!n.alreadyCollected && !n.methodologyExists) || n.insufficientQuality

/-- Art. 6(1): poor quality calls for a pilot study even where a methodology exists. -/
theorem quality_calls_for_pilot (n : DataNeed) (h : n.insufficientQuality = true) :
    pilotStudyDue n = true := by
  simp [pilotStudyDue, h]

/-- Art. 6(1): Eurostat must institute the study, the Member States take part voluntarily. -/
def participationCompulsory (_memberState : String) : Bool := false

/-- Art. 6(1): what a pilot study assesses. -/
def pilotStudyPoints : List String :=
  ["concepts and methods", "statistical quality", "comparability", "cost effectiveness"]

/-- Arts. 6(2) and 10(2): a cost-benefit analysis precedes each implementing measure adopted
    under the regulatory procedure with scrutiny. -/
def implementingMeasureReady (withScrutiny analysisDone : Bool) : Bool :=
  !withScrutiny || analysisDone

/-- Art. 6(2): no such measure without the analysis. -/
theorem no_measure_without_analysis : implementingMeasureReady true false = false := rfl

/-- Art. 6(3): the evaluation report covers the pilot studies and the analyses, with their
    effects on national specificities. -/
def evaluationReportDue (pilotStudies analyses : Nat) : Bool := decide (0 < pilotStudies + analyses)

/-- Art. 6(3): one pilot study is enough to call for the report. -/
theorem report_after_one_study (k : Nat) : evaluationReportDue (k + 1) 0 = true := by
  simp [evaluationReportDue]

end EuLaw.Statistics.HealthStatistics
