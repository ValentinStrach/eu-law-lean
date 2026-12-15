import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Aircraft goods duty suspension: Council Regulation (EU) 2018/581

Source: Council Regulation (EU) 2018/581 of 16 April 2018 temporarily suspending the
autonomous Common Customs Tariff duties on certain goods of a kind to be incorporated in or
used for aircraft, and repealing Regulation (EC) No 1147/2002, OJ L 98, 18.4.2018, p. 1, ELI
<http://data.europa.eu/eli/reg/2018/581/oj>, version 32018R0581 (unamended, no consolidated
version), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the autonomous duties are suspended for parts, components and other goods to be
  incorporated in or used for aircraft in the course of their manufacture, repair,
  maintenance, rebuilding, modification or conversion, and for goods that have lost their
  airworthiness status when imported for repair or maintenance.
* Art. 1(2): the Commission establishes by implementing acts, under the examination procedure,
  the list of the eligible Combined Nomenclature headings.
* Art. 2(1): the suspension requires the authorised release certificate EASA Form 1 of Annex I
  to Regulation (EU) No 748/2012, or an equivalent certificate, made available to the customs
  authorities, with the declaration carrying a reference to the certificate's identification
  number (a previous certificate for repaired goods without airworthiness).
* Art. 2(2): the Commission lists the equivalent certificates by implementing acts.
* Art. 3: the customs authorities may ask the national aviation authorities for a paid expert
  opinion when they suspect a falsified certificate; the importer bears the cost, and the
  customs authorities weigh the cost against the suspension's benefit.
* Art. 4: the Customs Code Committee of Art. 285 of Regulation 952/2013 assists, under the
  examination procedure.
* Art. 5: Regulation (EC) No 1147/2002 is repealed, references to it construed as references
  to this Regulation.
* Art. 6: entry into force on the day following publication (OJ of 18 April 2018, so 19 April
  2018), application from the same day; Art. 1(1), Art. 2(1) and Arts. 3 and 5 apply from the
  entry into force of the implementing acts, and from 31 December 2018 at the latest.

Assumptions:
- The lists of eligible CN headings and of equivalent certificates are delegated to
  implementing acts and are not modelled.

Not covered: the content of the equivalent certificates.
-/

namespace EuLaw.Customs.AircraftDutySuspension

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope of the suspension (Art. 1) -/

/-- Art. 1(1): the five kinds of intervention for which parts suspend duties. -/
inductive Intervention where
  | manufacture
  | repair
  | maintenance
  | rebuilding
  | modification
  | conversion
  deriving DecidableEq, Repr

/-- Art. 1(1): six kinds of intervention: manufacture, repair, maintenance, rebuilding,
    modification and conversion. -/
def interventions : List Intervention :=
  [.manufacture, .repair, .maintenance, .rebuilding, .modification, .conversion]

/-- Art. 1(1): six interventions. -/
theorem intervention_count : interventions.length = 6 := rfl

/-- Art. 1(1): the suspension covers an eligible intervention. -/
def suspended (k : Intervention) : Bool := k ∈ interventions

/-- Art. 1(1): every named intervention suspends duties. -/
theorem all_suspended (k : Intervention) : suspended k = true := by
  cases k <;> rfl

/-- Art. 1(1): goods that have lost their airworthiness status suspend duties only when
    imported for repair or maintenance. -/
def lostAirworthinessOk (forRepairOrMaintenance : Bool) : Bool := forRepairOrMaintenance

/-- Art. 1(1): repair or maintenance alone justifies the suspension for these goods. -/
theorem lost_ok : lostAirworthinessOk true = true := rfl

/-- Art. 1(1): a sale of airworthiness-lost goods suspends nothing. -/
theorem lost_not : lostAirworthinessOk false = false := rfl

/-! ## The certificate (Art. 2) -/

/-- Art. 2(1): the reference certificate is the authorised release certificate EASA Form 1 of
    Annex I to Regulation (EU) No 748/2012. -/
def easaForm : String := "EASA Form 1"

/-- Art. 2(1): the customs declaration refers to a certificate identification number: the
    certificate's own number, or the previous certificate's number for repaired goods without
    airworthiness. -/
def declarationCompleteness (easaForm1 : Bool) (equivalentCertificate : Bool)
    (idReference : Bool) : Bool :=
  (easaForm1 || equivalentCertificate) && idReference

/-- Art. 2(1): Form 1 with its identification number suffices. -/
theorem form1_ok : declarationCompleteness true false true = true := by decide

/-- Art. 2(1): an equivalent certificate with its number also suffices. -/
theorem equivalent_ok : declarationCompleteness false true true = true := by decide

/-- Art. 2(1): without a certificate the suspension is not due. -/
theorem no_certificate : declarationCompleteness false false true = false := by decide

/-- Art. 2(1): without the identification number the declaration carries no reference. -/
theorem no_reference : declarationCompleteness true false false = false := by decide

/-! ## Falsified certificates (Art. 3) -/

/-- Art. 3: the customs suspecting a falsified certificate may request a paid expert opinion
    from the national aviation authorities; the importer bears the cost, and the customs weigh
    the cost against the benefit of the suspension. -/
def opinionRequested (suspicion : Bool) : Bool := suspicion

/-- Art. 3: a falsification suspicion enables an opinion. -/
theorem suspicion_theory : opinionRequested true = true := rfl

/-- Art. 3: without suspicion no opinion can be requested under this provision. -/
theorem no_suspicion : opinionRequested false = false := rfl

/-- Art. 3: the cost of the expert opinion falls on the importer. -/
def opinionCostBearer : String := "importer"

/-! ## Procedure and repeal (Arts. 4 and 5) -/

/-- Art. 4(2): the implementing acts follow the examination procedure. -/
inductive Procedure where
  | advisory
  | examination
  deriving DecidableEq, Repr

/-- Art. 4(2): the procedure of Arts. 1(2) and 2(2). -/
def listProcedure : Procedure := .examination

/-- Art. 4(2): the procedure is examination, not advisory. -/
theorem examination_used : listProcedure ≠ .advisory := by decide

/-- Art. 5: Regulation (EC) No 1147/2002 is repealed. -/
def repealedAct : String := "1147/2002"

/-- Art. 5: a reference to the repealed Regulation is construed as a reference to Regulation
    2018/581. -/
def construed (s : String) : String :=
  if s == "1147/2002" then "2018/581" else s

/-- Art. 5: the repealed Regulation is remapped. -/
theorem construed_repealed : construed "1147/2002" = "2018/581" := rfl

/-- Art. 5: any other reference is left alone. -/
theorem construed_other (s : String) (h : s ≠ "1147/2002") : construed s = s := by
  unfold construed
  exact ite_eq_right (by simpa using h)

/-! ## Entry into force and application (Art. 6) -/

/-- Art. 6: publication in the OJ on 18 April 2018. -/
def published : Date := ⟨2018, 4, 18⟩

/-- Art. 6: entry into force on the day following publication, under the Official Journal
    model. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 6: entry into force is the day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 6: entry into force on 19 April 2018. -/
theorem entry_eq : entryDate = ⟨2018, 4, 19⟩ := by decide

/-- Art. 6: application from 19 April 2018, equal to entry into force. -/
def applicationDate : Date := ⟨2018, 4, 19⟩

/-- Art. 6: application is the entry date. -/
theorem application_is_entry : applicationDate = entryDate := by decide

/-- Art. 6: the operative articles 1(1), 2(1), 3 and 5 apply at the latest from 31 December
    2018. -/
def operativeLatest : Date := ⟨2018, 12, 31⟩

/-- Art. 6: the latest operative date follows entry into force. -/
theorem operative_after_entry : entryDate.toDays < operativeLatest.toDays := by decide

end EuLaw.Customs.AircraftDutySuspension
