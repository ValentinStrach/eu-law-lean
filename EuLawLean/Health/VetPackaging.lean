import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Transitional packaging and labelling rules for veterinary medicinal products: Regulation (EU) 2022/839

Source: Regulation (EU) 2022/839 of the European Parliament and of the Council of 30 May 2022
laying down transitional rules for the packaging and labelling of veterinary medicinal
products authorised or registered in accordance with Directive 2001/82/EC or Regulation (EC)
No 726/2004, OJ L 148, 31.5.2022, p. 6, CELEX 32022R0839, ELI
<https://eur-lex.europa.eu/eli/reg/2022/839/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32022R0839).

Checked figures and rules:
* Art. 1: the definitions of veterinary medicinal product, labelling, package leaflet and
  placing on the market, by reference to Art. 4 of Regulation (EU) 2019/6.
* Art. 2: products authorised or registered under Directive 2001/82/EC or Regulation (EC)
  726/2004 that comply with Arts. 58 to 64 of Directive 2001/82/EC as in force on 27 January
  2022 may be placed on the market until 29 January 2027, even if their labelling and, where
  applicable, package leaflet do not comply with Arts. 10 to 16 of Regulation 2019/6.
* Art. 3: entry into force on the day of publication (31 May 2022) and application from
  28 January 2022, the date of application of Regulation 2019/6.

Assumptions:
* The old-law compliance and the new-labelling compliance are Booleans; only the first
  matters for placing on the market under Art. 2.
* Dates are calendar days.

Not modelled: the content of Arts. 10 to 16 of Regulation 2019/6 and of Arts. 58 to 64 of
Directive 2001/82/EC, which are cross-referenced.
-/

namespace EuLaw.Health.VetPackaging

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: definitions -/

/-- Art. 1: the four defined terms, by reference to Art. 4 of Regulation 2019/6. -/
def definedTerms : List String :=
  ["veterinary medicinal product", "labelling", "package leaflet", "placing on the market"]

/-- Art. 1: four terms. -/
theorem defined_term_count : definedTerms.length = 4 := rfl

/-! ## Art. 2: transitional rule -/

/-- Art. 2: a product compliant with the old labelling rules may be placed on the market,
    whether or not its labelling complies with the new ones. -/
def mayMarket (oldLawCompliant : Bool) (_newLabellingCompliant : Bool) : Bool :=
  oldLawCompliant

/-- Art. 2: non-compliance with the new labelling does not prevent marketing. -/
theorem new_labelling_not_required : mayMarket true false = true := rfl

/-- Art. 2: compliance with the old rules is required. -/
theorem old_law_required : mayMarket false true = false := rfl

/-- Art. 2: the end of the transitional marketing, 29 January 2027. -/
def marketingEnd : Date := ⟨2027, 1, 29⟩

/-- Art. 3: the start of application, 28 January 2022. -/
def applicableFrom : Date := ⟨2022, 1, 28⟩

/-- Art. 2: the transitional period ends after it starts. -/
theorem marketing_end_after_start : applicableFrom.toDays < marketingEnd.toDays := by decide

/-! ## Art. 3: entry into force and application -/

/-- Publication in the Official Journal (OJ L 148, 31.5.2022, p. 6). -/
def published : Date := ⟨2022, 5, 31⟩

/-- Art. 3: entry into force on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 3: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 3: the Regulation entered into force on 31 May 2022. -/
theorem in_force_day : entryOn published = published := entry_eq published

/-- Art. 3: application from 28 January 2022 precedes publication: the Regulation applies
    retroactively. -/
theorem retroactive_application : applicableFrom.toDays < published.toDays := by decide

end EuLaw.Health.VetPackaging
