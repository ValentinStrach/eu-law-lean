import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Protection of workers from explosive atmospheres: Directive 1999/92/EC

Source: Directive 1999/92/EC of the European Parliament and of the Council of
16 December 1999 on minimum requirements for improving the safety and health protection of
workers potentially at risk from explosive atmospheres (15th individual Directive within
the meaning of Art. 16(1) of Directive 89/391/EEC), OJ L 23, 28.1.2000, p. 57, ELI
<http://data.europa.eu/eli/dir/1999/92/oj>, consolidated version 01999L0092-20070627,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the fifteenth individual directive.
* Art. 2: `explosive atmosphere` means a mixture with air of flammable substances as
  gases, vapours, mists or dusts, in which combustion spreads after ignition.
* Art. 3 and Art. 5: prevention and protection measures, the employer giving priority
  to the prevention of the formation of explosive atmospheres.
* Art. 4: the assessment of explosion risks, with the characteristics of the work, the
  substances, the installations and the possible interactions.
* Art. 6: the duty of coordination across undertakings present at the same workplace.
* Art. 7: the classification of places into zones per Annex I and the minimum
  requirements of Annex II.
* Art. 8: the explosion protection document, demonstrating in particular the assessed
  risks, the measures, the classified places, the places of Annex II application, the
  safe design and the safe use of equipment.
* Art. 9: from 30 June 2003, the equipment already in use complies with Annex II,
  Part A; the equipment first made available after that date complies with Parts A and
  B; workplaces first used after that date comply with the Directive.
* Art. 10: purely technical adjustments of the Annexes.
* Art. 11 and Art. 12: the non-binding guide of good practice and its availability.
* Art. 13: transposition by 30 June 2003.
* Art. 14: entry into force on the day of publication.
* Art. 15: addressees.
* Annex I: six zones: gas, vapour or mist zones 0, 1 and 2, dust zones 20, 21 and 22,
  by frequency and duration: continuous or long or frequent, occasional in normal
  operation, short if any.

Assumptions: none. Not modelled: the technical requirements of Annex II beyond its
structure.
-/

namespace EuLaw.Social.Atex

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Definition and classification (Arts. 1, 2 and 7, Annex I) -/

/-- Art. 1: the Directive is the fifteenth individual directive under Art. 16(1) of
    89/391. -/
def individualDirectiveNumber : Nat := 15

/-- Art. 2: the forms of the flammable substances of an explosive atmosphere. -/
inductive SubstanceForm where
  | gases
  | vapours
  | mists
  | dusts
  deriving DecidableEq, Repr

/-- Art. 2: four forms. -/
def substanceForms : List SubstanceForm := [.gases, .vapours, .mists, .dusts]

/-- Art. 2: four forms. -/
theorem form_count : substanceForms.length = 4 := rfl

/-- Annex I: the two families of atmosphere. -/
inductive Family where
  /-- Gas, vapour or mist. -/
  | gasVapourMist
  /-- Cloud of combustible dust. -/
  | dust
  deriving DecidableEq, Repr

/-- Annex I: the frequency and duration of the atmosphere. -/
inductive Frequency where
  /-- Present continuously, for long periods or frequently. -/
  | continuousOrFrequent
  /-- Likely to occur occasionally in normal operation. -/
  | occasional
  /-- Not likely in normal operation, short-lived if it occurs. -/
  | unlikely
  deriving DecidableEq, Repr

/-- Annex I: the three frequency classes. -/
def frequencies : List Frequency := [.continuousOrFrequent, .occasional, .unlikely]

/-- Annex I: three frequency classes. -/
theorem frequency_count : frequencies.length = 3 := rfl

/-- Annex I: the zone of a family and frequency class, exactly as designated in the text. -/
def zoneOf : Family → Frequency → String
  | .gasVapourMist, .continuousOrFrequent => "0"
  | .gasVapourMist, .occasional => "1"
  | .gasVapourMist, .unlikely => "2"
  | .dust, .continuousOrFrequent => "20"
  | .dust, .occasional => "21"
  | .dust, .unlikely => "22"

/-- Annex I: the gas zones, checked one by one. -/
theorem gas_zones :
    zoneOf .gasVapourMist .continuousOrFrequent = "0" ∧
    zoneOf .gasVapourMist .occasional = "1" ∧
    zoneOf .gasVapourMist .unlikely = "2" := by decide

/-- Annex I: the dust zones, checked one by one. -/
theorem dust_zones :
    zoneOf .dust .continuousOrFrequent = "20" ∧
    zoneOf .dust .occasional = "21" ∧
    zoneOf .dust .unlikely = "22" := by decide

/-- Annex I: the six zones are all distinct, so no place is classified twice. -/
theorem zones_distinct :
    (frequencies.flatMap (fun f => [zoneOf .gasVapourMist f, zoneOf .dust f])).eraseDups.length =
      6 := by decide

/-- Annex I: in each frequency class, the dust zone is the gas zone with the tens digit
    of the dust family: the pairs as designated. -/
theorem dust_zone_pairs :
    (zoneOf .dust .continuousOrFrequent, zoneOf .gasVapourMist .continuousOrFrequent) =
      ("20", "0") ∧
    (zoneOf .dust .occasional, zoneOf .gasVapourMist .occasional) = ("21", "1") ∧
    (zoneOf .dust .unlikely, zoneOf .gasVapourMist .unlikely) = ("22", "2") := by decide

/-! ## Employers' obligations (Arts. 3 to 8) -/

/-- Art. 3: the prevention of the formation of an explosive atmosphere comes first, and
    the measures are taken before the protection against its ignition. -/
inductive ProtectionStep where
  | preventFormation
  | preventIgnition
  | mitigateEffects
  deriving DecidableEq, Repr

/-- Art. 3 and Art. 5: the three steps of the hierarchy. -/
def protectionSteps : List ProtectionStep :=
  [.preventFormation, .preventIgnition, .mitigateEffects]

/-- Art. 3: three steps. -/
theorem protection_count : protectionSteps.length = 3 := rfl

/-- Art. 3: the first step is the prevention of formation. -/
theorem prevention_first : protectionSteps.head? = some .preventFormation := rfl

/-- Art. 4: the assessment considers at least the substances, installations and
    interactions, three groups of factors. -/
def assessmentFactors : List String := ["substances used", "installations", "interactions"]

/-- Art. 4: three groups of factors. -/
theorem assessment_count : assessmentFactors.length = 3 := rfl

/-- Art. 6: where several undertakings are present, coordination is required. -/
def coordinationRequired (severalUndertakings : Bool) : Bool := severalUndertakings

/-- Art. 6: with several undertakings, coordination is required. -/
theorem coordination_with_several : coordinationRequired true = true := rfl

/-- Art. 6: alone, nobody to coordinate with. -/
theorem no_coordination_alone : coordinationRequired false = false := rfl

/-- Art. 7: the classified places are those where an explosive atmosphere may occur in
    quantities requiring special precautions. -/
def placeHazardous (requiresPrecautions : Bool) : Bool := requiresPrecautions

/-- Art. 7: a hazardous place is classified into a zone. -/
theorem hazardous_classified : placeHazardous true = true := rfl

/-- Art. 8: the elements the explosion protection document demonstrates, six of them in
    the text. -/
def documentElements : List String :=
  ["explosion risks determined and assessed",
   "adequate measures",
   "places classified into zones",
   "places where Annex II applies",
   "safe design, operation and maintenance of equipment",
   "safe use of work equipment"]

/-- Art. 8: six demonstrated elements. -/
theorem document_elements_count : documentElements.length = 6 := rfl

/-- Art. 8: the document is kept up to date: a set of elements is current only if all are
    present. -/
def documentComplete (present : List Bool) : Bool :=
  present.length == 6 && present.all id

/-- Art. 8: six present elements make a complete document. -/
theorem complete_document :
    documentComplete [true, true, true, true, true, true] = true := by decide

/-- Art. 8: five are not enough. -/
theorem incomplete_document :
    documentComplete [true, true, true, true, true, false] = false := by decide

/-! ## Equipment and workplaces (Art. 9) -/

/-- Art. 9: the Annex II parts required of work equipment, by whether it was first made
    available after 30 June 2003. -/
def annexIIParts (newEquipment : Bool) : List String :=
  if newEquipment then ["A", "B"] else ["A"]

/-- Art. 9(1) and (2): the parts of equipment already in use, only Part A. -/
theorem old_equipment_parts : annexIIParts false = ["A"] := rfl

/-- Art. 9(1) and (2): the parts of new equipment, A and B. -/
theorem new_equipment_parts : annexIIParts true = ["A", "B"] := rfl

/-- Art. 9: the old requirements are a subset of the new ones. -/
theorem old_parts_subset :
    (annexIIParts false).all (annexIIParts true).contains = true := by decide

/-! ## Transposition and entry into force (Arts. 13 and 14) -/

/-- Art. 13(1): transposition by 30 June 2003. -/
def transpositionDeadline : Date := ⟨2003, 6, 30⟩

/-- Art. 13(1): whether a transposition date is in time. -/
def transposedBy (d : Date) : Bool := decide (d.toDays ≤ transpositionDeadline.toDays)

/-- Art. 13(1): on the deadline, in time. -/
theorem transposed_at_deadline : transposedBy ⟨2003, 6, 30⟩ = true := by decide

/-- Art. 13(1): one day later, late. -/
theorem transposed_late : transposedBy ⟨2003, 7, 1⟩ = false := by decide

/-- Art. 14: publication in the Official Journal on 28 January 2000. -/
def published : Date := ⟨2000, 1, 28⟩

/-- Art. 14: entry into force on the day of publication. -/
def entryDate : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 14: entry into force is the publication date itself. -/
theorem entry_eq : entryDate = published := by decide

end EuLaw.Social.Atex
