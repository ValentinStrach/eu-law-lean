import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Classification of goods in the Combined Nomenclature:
Commission Regulation (EC) No 888/2006

Source: Commission Regulation (EC) No 888/2006 of 16 June 2006 concerning the
classification of certain goods in the Combined Nomenclature, OJ L 165, 17.6.2006, p. 6,
ELI <http://data.europa.eu/eli/reg/2006/888/oj>, original text (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the goods described in column 1 of the Annex table are classified under the CN
  code of column 2: a key-ring security device generating a six-digit sequence, classified
  under 8543 89 97.
* Art. 2: binding tariff information not in accordance with the Regulation may still be
  invoked for three months under Art. 12(6) of Regulation 2913/92.
* Art. 3: entry into force on the 20th day following publication: published on 17 June
  2006, in force on 7 July 2006.
* Annex reasons: not heading 8470 (no manual data input, no calculating function), not
  heading 8471 (not freely programmable, not a connectable unit of an ADP machine),
  classifiable under 8543 as an electrical apparatus with an individual function.

Assumptions: the device is described by Boolean features taken from the Annex text. Not
modelled: the detailed wording of the Annex reasons.
-/

namespace EuLaw.Customs.SecurityDeviceClassification

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The classification (Art. 1) -/

/-- The CN code of the Annex, 8543 89 97. -/
def securityDeviceCode : String := "8543 89 97"

/-- The code as printed. -/
theorem device_code : securityDeviceCode = "8543 89 97" := rfl

/-- Heading 8470 requires manual data input or a calculating function. -/
def in8470 (manualDataInput calculatingFunction : Bool) : Bool :=
  manualDataInput || calculatingFunction

/-- Heading 8471 requires a freely programmable machine or a connectable unit of an ADP
    machine. -/
def in8471 (freelyProgrammable unitOfAdp : Bool) : Bool :=
  freelyProgrammable && unitOfAdp

/-- Heading 8543 requires an electrical apparatus with an individual function. -/
def in8543 (individualElectricalFunction : Bool) : Bool :=
  individualElectricalFunction

/-- The device is not under 8470: no manual input, no calculating function. -/
theorem device_not_8470 : in8470 false false = false := rfl

/-- It is not under 8471: not freely programmable, not connectable.
    -/
theorem device_not_8471 : in8471 false false = false := rfl

/-- It is under 8543.
    -/
theorem device_8543 : in8543 true = true := rfl

/-- Exactly one of the three headings holds for the device.
    -/
theorem exactly_8543 :
    in8470 false false = false ∧ in8471 false false = false ∧ in8543 true = true :=
  ⟨rfl, rfl, rfl⟩

/-- A device with manual input would fall under 8470.
    -/
theorem manual_input_8470 : in8470 true false = true := rfl

/-- A connectable programmable unit would fall under 8471.
    -/
theorem adp_unit_8471 : in8471 true true = true := rfl

/-- Without an individual function it would not fall under 8543.
    -/
theorem no_function_not_8543 : in8543 false = false := rfl

/-! ## Binding tariff information (Art. 2) -/

/-- Art. 2: the three-month period for the earlier binding information. -/
def btiMonths : Nat := 3

/-- Whether binding information is still invocable after a number of months. -/
def btiValid (months : Nat) : Bool :=
  months ≤ btiMonths

/-- At three months, still valid. -/
theorem bti_three : btiValid 3 = true := by decide

/-- At four, not. -/
theorem bti_four : btiValid 4 = false := by decide

/-- The period is shorter than a year. -/
theorem bti_short : btiMonths < 12 := by decide

/-! ## Entry into force (Art. 3) -/

/-- Published on 17 June 2006 (OJ L 165). -/
def publishedOn : Date := ⟨2006, 6, 17⟩

/-- Art. 3: entry on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d none

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 7 July 2006. -/
theorem inForceOn_eq : inForceOn = ⟨2006, 7, 7⟩ := by decide

/-- It follows publication. -/
theorem published_before : publishedOn.toDays < inForceOn.toDays := by decide

end EuLaw.Customs.SecurityDeviceClassification
