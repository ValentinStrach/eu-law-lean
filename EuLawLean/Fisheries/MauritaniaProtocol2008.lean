import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 704/2008: Mauritania Protocol

Source: Council Regulation (EC) No 704/2008 of 15 July 2008 on the conclusion of the
Protocol setting out the fishing opportunities and financial contribution provided for in
the Fisheries Partnership Agreement between the European Community and the Islamic
Republic of Mauritania, OJ L 203, 31.7.2008, p. 1, ELI
<http://data.europa.eu/eli/reg/2008/704/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32008R0704>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX). The
  Protocol period ended in 2012, so its operation is spent.

## Provisions modelled (Art. 1 to Art. 6, and the Protocol's articles cited)

* Art. 1: the Protocol for the period 1 August 2008 to 31 July 2012, proved to be exactly
  four years.
* Art. 2: the allocation of the opportunities among Member States; the licence table is
  rendered as HTML cells and is not modelled.
* Art. 3: the management under Art. 20 of Regulation 2371/2002, recorded.
* Art. 4: the catch notification under Regulation 500/2001, recorded.
* Art. 5: the signature by persons designated by the President of the Council, recorded.
* Art. 6: entry into force on the seventh day following the 31 July 2008 publication,
  computed to 7 August 2008, proved to come after the Protocol's own start.
* Art. 7, Art. 8, Art. 9, Art. 10, Art. 11, Art. 12, Art. 13 and Art. 14: these articles
  belong to the annexed Protocol text, not to the Regulation's own operative part; they
  are cited only.

## Assumptions and readings

* The financial contribution of the Protocol is not modelled.
-/

namespace EuLaw.Fisheries.MauritaniaProtocol2008

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the period -/

def periodStart : Date := ⟨2008, 8, 1⟩
def periodEnd : Date := ⟨2012, 7, 31⟩

/-- Four years exactly. -/
theorem four_years : periodStart.addMonths 48 = ⟨2012, 8, 1⟩ := by decide
theorem end_is_eve : periodEnd.toDays + 1 = (⟨2012, 8, 1⟩ : Date).toDays := by decide

/-! ## Art. 3 to Art. 5 -/

def managementArticle : Nat := 20
def notificationRegulation : String := "500/2001"

theorem management_basis : managementArticle = 20 := rfl

/-- The signature authority.
-/
def signatory : String := "persons designated by the President of the Council"

/-! ## Art. 6: entry into force -/

def publication : Date := ⟨2008, 7, 31⟩

def entryOn (d : Date) : Date := periodEndDate [] d (.days 7)

theorem entryIntoForce_eq : entryOn publication = ⟨2008, 8, 7⟩ := by decide

/-- The Protocol started before the Regulation entered into force.
-/
theorem protocol_started_first : periodStart < entryOn publication := by decide

theorem gap_days : (entryOn publication).toDays - periodStart.toDays = 6 := by decide

end EuLaw.Fisheries.MauritaniaProtocol2008
