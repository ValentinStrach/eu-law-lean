import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Cableway installations: Regulation (EU) 2016/424

Source: Regulation (EU) 2016/424 of the European Parliament and of the Council of
9 March 2016 on cableway installations and repealing Directive 2000/9/EC, OJ L 81,
31.3.2016, p. 1, ELI <http://data.europa.eu/eli/reg/2016/424/oj>, consolidated version
02016R0424-20260529, retrieved from CELLAR.

Checked figures and rules:
* Annex I: a cableway installation is divided into infrastructure and five listed
  subsystem groups: cables and connections, drives and brakes, mechanical equipment,
  vehicles, electrotechnical devices.
* Annex II: the essential requirements.
* Annexes III to VII: the five conformity assessment modules, B (EU-type examination),
  D (conformity to type based on quality assurance of the production process), F
  (product verification), G (unit verification) and H1 (conformity based on full quality
  assurance).
* Annex VIII: the technical documentation; Annex IX: the EU declaration of conformity;
  Annex X: the correlation table with Directive 2000/9/EC.
* Art. 30: the Commission and the Member States have two weeks to comment on a notified
  body notification when an accreditation certificate is used, two months when it is
  not.
* Art. 40: the Union safeguard procedure, with the objections of the other Member States
  or the Commission within three months of the receipt of the information.
* Art. 48: entry into force on the twentieth day following publication (OJ of
  31 March 2016, so 20 April 2016); application from 21 April 2018, except Arts. 22 to
  38 and 44, applying from 21 October 2016, and Art. 45(1), from 21 March 2018.

Assumptions: none. Not modelled: the essential requirements and modules in detail.
-/

namespace EuLaw.Transport.Cableway

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Structure (Annex I) -/

/-- Annex I: the five subsystem groups. -/
def subsystemGroups : List String :=
  ["cables and cable connections", "drives and brakes", "mechanical equipment",
   "vehicles", "electrotechnical devices"]

/-- Annex I: five groups. -/
theorem subsystem_count : subsystemGroups.length = 5 := rfl

/-- Annex I: with the infrastructure, six parts of the installation. -/
def installationParts : Nat := 1 + 5

/-- Annex I: infrastructure plus five subsystems. -/
theorem parts_eq : installationParts = 6 := rfl

/-! ## Conformity modules (Annexes III to VII) -/

/-- The five conformity assessment modules. -/
def modules : List String := ["B", "D", "F", "G", "H1"]

/-- Five modules. -/
theorem module_count : modules.length = 5 := rfl

/-- The modules with their meaning, as pairs. -/
def moduleNames : List (String × String) :=
  [("B", "EU-type examination"), ("D", "conformity to type, production quality assurance"),
   ("F", "product verification"), ("G", "unit verification"),
   ("H1", "conformity based on full quality assurance")]

/-- Each module has a name and a distinct one. -/
theorem module_names :
    (moduleNames.map (·.1)) = modules ∧ (moduleNames.map (·.2)).eraseDups.length = 5 := by
  decide

/-! ## Annexes -/

/-- The ten Annexes with their roles. -/
def annexes : List (String × String) :=
  [("I", "subsystems"), ("II", "essential requirements"), ("III", "module B"),
   ("IV", "module D"), ("V", "module F"), ("VI", "module G"), ("VII", "module H1"),
   ("VIII", "technical documentation"), ("IX", "EU declaration of conformity"),
   ("X", "correlation table")]

/-- Ten Annexes. -/
theorem annex_count : annexes.length = 10 := rfl

/-- The five module Annexes are III to VII. -/
theorem module_annexes :
    ((annexes.drop 2).take 5).map (·.1) = ["III", "IV", "V", "VI", "VII"] := rfl

/-! ## Notified bodies (Art. 30) -/

/-- Art. 30: the comment period, two weeks with an accreditation certificate, two
    months without. -/
def commentPeriodDays (accredited : Bool) : Nat :=
  if accredited then 14 else 60

/-- Art. 30: both cases. -/
theorem comment_periods :
    commentPeriodDays true = 14 ∧ commentPeriodDays false = 60 := by decide

/-- Art. 30: the certificate shortens the period. -/
theorem certificate_shortens : commentPeriodDays true < commentPeriodDays false := by decide

/-! ## Union safeguard (Art. 40) -/

/-- Art. 40: the objection window of three months after the notification. -/
def objectionDeadline (notified : Date) : Date := notified.addMonths 3

/-- Art. 40: an objection on the deadline is in time. -/
def objectionInTime (notified objected : Date) : Bool :=
  decide (objected.toDays ≤ (objectionDeadline notified).toDays)

/-- Art. 40: 1 January 2026 notified, 1 April 2026 objected: in time. -/
theorem in_time : objectionInTime ⟨2026, 1, 1⟩ ⟨2026, 4, 1⟩ = true := by decide

/-- Art. 40: one day later, late. -/
theorem too_late : objectionInTime ⟨2026, 1, 1⟩ ⟨2026, 4, 2⟩ = false := by decide

/-! ## Dates (Art. 48) -/

/-- Art. 48(2): the general application date, 21 April 2018. -/
def generalApplication : Date := ⟨2018, 4, 21⟩

/-- Art. 48(2)(a): the earlier date for Arts. 22 to 38 and 44, 21 October 2016. -/
def earlierApplication : Date := ⟨2016, 10, 21⟩

/-- Art. 48(2)(b): the date for Art. 45(1), 21 March 2018. -/
def article45Application : Date := ⟨2018, 3, 21⟩

/-- Art. 48(2): the earlier block applies first. -/
theorem earlier_first : earlierApplication.toDays < generalApplication.toDays := by decide

/-- Art. 48(2)(b): Art. 45(1) one month before the general date. -/
theorem article45_before : article45Application.toDays < generalApplication.toDays := by
  decide

/-- Art. 48: publication in the Official Journal on 31 March 2016. -/
def published : Date := ⟨2016, 3, 31⟩

/-- Art. 48(1): entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 48(1): the Regulation entered into force on 20 April 2016. -/
theorem entry_eq : entryDate = ⟨2016, 4, 20⟩ := by decide

/-- Art. 48(1) and (2): the entry into force precedes the earlier application block. -/
theorem entry_before_application : entryDate.toDays < earlierApplication.toDays := by decide

end EuLaw.Transport.Cableway
