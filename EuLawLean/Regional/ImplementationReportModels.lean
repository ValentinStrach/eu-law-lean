import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Models and electronic data exchange under the CPR: Implementing Regulation (EU) No 1011/2014

Source: Commission Implementing Regulation (EU) No 1011/2014 of 22 September 2014 laying down
detailed rules for implementing Regulation (EU) No 1303/2013 as regards the models for submission
of information to the Commission and the exchanges of information between beneficiaries, managing
authorities, certifying authorities, audit authorities and intermediate bodies,
OJ L 286, 30.9.2014, p. 1, ELI <http://data.europa.eu/eli/reg_impl/2014/1011/oj>, consolidated
text 02014R1011-20210313, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: format for the notification of a selected major project, Annex I.
* Art. 2: model for the transmission of financial data, Annex II.
* Art. 3: model for the description of the functions and procedures of the managing and certifying
  authorities, Annex III, a single description possible for a common system.
* Art. 4: model for the audit report, Annex IV, a single report possible.
* Art. 5: model for the audit opinion, Annex V, a single opinion possible.
* Art. 6: model for the payment application, Annex VI, with financial instrument information.
* Art. 7: model for the accounts, Annex VII.
* Art. 8: definition of the electronic data exchange systems.
* Art. 9: the systems ensure data security, integrity, confidentiality and authentication, and
  are available during and outside office hours, except for technical maintenance.
* Art. 10: transmission of documents and data through the systems, in the format defined by the
  Member State.
* Art. 11: entry into force on the twentieth day following publication.

Assumptions: the Annex models are data, not modelled; the system characteristics are.
-/

namespace EuLaw.Regional.ImplementationReportModels

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The Annex models (Arts. 1 to 7) -/

/-- The seven models of the Annexes: major project, financial data, functions description, audit
    report, audit opinion, payment application, accounts. -/
def annexModels : List String :=
  ["major project notification", "financial data", "functions description", "audit report",
   "audit opinion", "payment application", "accounts"]

/-- Seven models are provided, Annexes I to VII. -/
theorem model_count : annexModels.length = 7 := rfl

/-- The accounts are the seventh model, Annex VII. -/
theorem accounts_seventh : annexModels[6]? = some "accounts" := rfl

/-- The major project notification is the first, Annex I. -/
theorem major_project_first : annexModels[0]? = some "major project notification" := rfl

/-- No model is repeated. -/
theorem models_distinct : annexModels.Nodup := by decide

/-- Arts. 3 to 5: a single description, report or opinion may cover several programmes when a
    common system applies. -/
def singleDocument (commonSystem : Bool) : Bool := commonSystem

/-- With a common system, one document suffices. -/
theorem single_with_common_system : singleDocument true = true := rfl

/-- Without it, one document per programme is needed. -/
theorem no_single_without_common_system : singleDocument false = false := rfl

/-! ## The electronic data exchange systems (Arts. 8 to 10) -/

/-- Art. 9: the system is compliant only if it ensures security, integrity, confidentiality and
    authentication. -/
def systemCompliant (security integrity confidentiality authentication : Bool) : Bool :=
  security && integrity && confidentiality && authentication

/-- All four characteristics are required. -/
theorem needs_all (a b c : Bool) : systemCompliant a b c false = false := by
  cases a <;> cases b <;> cases c <;> rfl

/-- With all four, the system is compliant. -/
theorem compliant : systemCompliant true true true true = true := rfl

/-- Art. 9: the system is available during and outside office hours, except for technical
    maintenance. -/
def available (maintenance : Bool) : Bool :=
  !maintenance

/-- Art. 9: without maintenance it is available. -/
theorem available_without_maintenance : available false = true := rfl

/-- Art. 9: during maintenance it is not. -/
theorem unavailable_in_maintenance : available true = false := rfl

/-- Art. 10: the format is defined by the Member State, modelled by the name of the format. -/
def formatOf (_memberState : String) : String := "the format defined by the Member State"

/-- Art. 10: the format is the Member State's. -/
theorem format_member_state :
    formatOf "FR" = "the format defined by the Member State" := rfl

/-- Art. 10: documents and data are added to the system with their updates. -/
def added (documents updates : Nat) : Nat := documents + updates

/-- Art. 10: two documents and one update make three entries. -/
theorem entries : added 2 1 = 3 := rfl

/-- Art. 8: the systems allow the exchange of documents and data, including scanned documents
    and electronic files. -/
def exchangeForms : List String := ["documents", "data", "scanned documents", "electronic files"]

/-- Art. 8: four forms are mentioned. -/
theorem exchange_count : exchangeForms.length = 4 := rfl

/-! ## Entry into force (Art. 11) -/

/-- Art. 11: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 11: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Regional.ImplementationReportModels
