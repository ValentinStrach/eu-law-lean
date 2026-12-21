import EuLawLean.Institutions.OfficialJournal

/-!
# Cereals and rice for the Cyprus affected populations

Council Regulation (EEC) No 836/76 of 6 April 1976 derogating from Regulation (EEC) No 2750/75
in respect of mobilization procedures for cereals and rice to be supplied to the Office of the
United Nations High Commissioner for Refugees as food aid for the sections of the population
affected by the events in Cyprus (OJ L 96, 10.4.1976, p. 2), consolidated
01976R0836-19760819.
ELI: https://eur-lex.europa.eu/eli/reg/1976/836/oj

Checked figures and rules:
* Art. 1: by way of derogation from Art. 4(1) and (2) of Regulation (EEC) No 2750/75, a
  procedure other than tendering may be used for the supply to the port of unloading (or at a
  corresponding stage) of cereals and rice supplied to the UNHCR for the populations affected
  by the events in Cyprus.
* Art. 2: entry into force on the third day following publication, 13 April 1976 for the OJ of
  10 April 1976.

Assumptions:
* The two products are modelled as an exhaustive pair, the text naming cereals and rice.

Not modelled: the quantities and costs of the aid.
-/

namespace EuLaw.Trade.CyprusAidCereals836

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: products and procedure -/

/-- The two products of Art. 1. -/
inductive Product where
  | cereals
  | rice
  deriving DecidableEq, Repr

/-- The products in the order of Art. 1. -/
def products : List Product := [.cereals, .rice]

/-- Art. 1: two products. -/
theorem two_products : products.length = 2 := rfl

/-- Art. 1: they are distinct. -/
theorem products_distinct : products.eraseDups.length = 2 := by decide

/-- The procedures of Art. 1. -/
inductive Procedure where
  | tendering
  | other
  deriving DecidableEq, Repr

/-- Art. 1: tendering always, another procedure only under the derogation. -/
def procedureAllowed (derogation : Bool) : Procedure → Bool
  | .tendering => true
  | .other => derogation

/-- Art. 1: without the derogation, no other procedure. -/
theorem no_other_procedure : procedureAllowed false .other = false := rfl

/-- Art. 1: with it, another procedure is allowed. -/
theorem other_procedure_under_derogation : procedureAllowed true .other = true := rfl

/-- Art. 1: tendering remains allowed in any case. -/
theorem tendering_always : procedureAllowed false .tendering = true := rfl

/-- Art. 1: the supply stage covered is the port of unloading or a corresponding stage.
    -/
inductive Stage where
  | portOfUnloading
  | correspondingStage
  | earlier
  deriving DecidableEq, Repr

/-- Art. 1: the first two stages are covered, an earlier one is not. -/
def stageCovered : Stage → Bool
  | .earlier => false
  | _ => true

/-- Art. 1: the port of unloading is covered. -/
theorem port_covered : stageCovered .portOfUnloading = true := rfl

/-- Art. 1: a corresponding stage is covered. -/
theorem corresponding_covered : stageCovered .correspondingStage = true := rfl

/-- Art. 1: an earlier stage is not. -/
theorem earlier_not_covered : stageCovered .earlier = false := rfl

/-! ## Art. 2: entry into force -/

/-- Art. 2: publication on 10 April 1976 (OJ L 96). -/
def published : Date := ⟨1976, 4, 10⟩

/-- Art. 2: adoption on 6 April 1976. -/
def adopted : Date := ⟨1976, 4, 6⟩

/-- Art. 2: entry into force on the third day following publication. -/
def entryDate : Date := entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 2: 13 April 1976. -/
theorem entry_eq : entryDate = ⟨1976, 4, 13⟩ := by decide

/-- Art. 2: exactly three days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 3 :=
  entryIntoForce_offset published (.nthDayFollowing 3) 3 rfl

/-- Art. 2: adopted four days before publication. -/
theorem adopted_four_days_before : adopted.toDays + 4 = published.toDays := by decide

end EuLaw.Trade.CyprusAidCereals836
