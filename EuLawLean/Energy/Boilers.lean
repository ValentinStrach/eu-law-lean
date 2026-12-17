/-!
# Efficiency requirements for new hot-water boilers: Council Directive 92/42/EEC

Source: Council Directive 92/42/EEC of 21 May 1992 on efficiency requirements for new
hot-water boilers fired with liquid or gaseous fuels, OJ L 167, 22.6.1992, p. 17, ELI
<http://data.europa.eu/eli/dir/1992/42/oj>, consolidated version of 26 September 2013
(`01992L0042-20130926`), retrieved from CELLAR.

Checked figures and rules:
* Art. 7(2): the conformity of series-produced boilers is certified by an examination of the
  efficiency of a boiler type (module B, Annex III) together with a declaration of
  conformity to the approved type (module C, D or E, Annex IV); both steps are needed.
* Art. 7(2), third subparagraph: for boilers burning gaseous fuels, the efficiency
  conformity procedures are those used for the safety requirements of Directive
  90/396/EEC.
* Art. 8(1): Member States inform the Commission and the other Member States of the bodies
  appointed for the Art. 7 procedures, of their specific tasks and of the identification
  numbers assigned to them beforehand by the Commission; the Commission publishes and keeps
  up to date the list of notified bodies.
* Art. 8(2): Member States apply the minimum criteria of Annex V; a body satisfying the
  corresponding harmonized standards is deemed to comply with those criteria.
* Art. 8(3): a Member State that finds a notified body no longer satisfying the criteria
  must withdraw the notification and immediately inform the other Member States and the
  Commission.

Assumptions: none. Not modelled: the modules of Annexes III and IV in detail, the minimum
criteria of Annex V, and the efficiency requirements themselves, repealed by the
amendments consolidated here (only Arts. 7 and 8 remain in force, so the entry-into-force
article is spent).
-/

namespace EuLaw.Energy.Boilers

/-! ## Certification of series-produced boilers (Art. 7(2)) -/

/-- The modules of the declaration of conformity to the approved type (Art. 7(2)). -/
inductive ConformityModule where
  | c
  | d
  | e
  deriving DecidableEq, Repr

/-- The three modules the Directive allows for the declaration (Art. 7(2)). -/
def declarationModules : List ConformityModule := [.c, .d, .e]

/-- Three modules. -/
theorem declaration_count : declarationModules.length = 3 := rfl

/-- They are distinct. -/
theorem declaration_distinct : declarationModules.eraseDups.length = 3 := by decide

/-- Whether a module is one of the three allowed. -/
def moduleAllowed (m : ConformityModule) : Bool := decide (m ∈ declarationModules)

/-- Every module of the enumeration is allowed. -/
theorem all_allowed (m : ConformityModule) : moduleAllowed m = true := by
  cases m <;> decide

/-- Art. 7(2): a series-produced boiler is certified when its type was examined (module B)
    and a declaration of conformity to the approved type was made (module C, D or E). -/
def certified (typeExamined declared : Bool) : Bool := typeExamined && declared

/-- Without the type examination nothing is certified. -/
theorem no_type_no_certificate (declared : Bool) : certified false declared = false := rfl

/-- Without the declaration nothing is certified either. -/
theorem no_declaration_no_certificate (typeExamined : Bool) :
    certified typeExamined false = false := by
  cases typeExamined <;> rfl

/-- Both steps together certify. -/
theorem certified_both : certified true true = true := rfl

/-- Art. 7(2): for gaseous fuels the efficiency procedures are those of Directive
    90/396/EEC, otherwise the modules of Annexes III and IV. -/
def efficiencyProcedure (gaseous : Bool) : String :=
  if gaseous then "Directive 90/396/EEC" else "Annexes III and IV"

/-- Gaseous fuels follow Directive 90/396/EEC. -/
theorem gas_uses_90_396 : efficiencyProcedure true = "Directive 90/396/EEC" := rfl

/-- Liquid fuels follow the Annexes. -/
theorem liquid_uses_annexes : efficiencyProcedure false = "Annexes III and IV" := rfl

/-! ## Notified bodies (Art. 8) -/

/-- What a Member State notifies for a body (Art. 8(1)): the body, its specific tasks and
    the identification number assigned beforehand by the Commission. -/
structure Notification where
  body : String
  tasks : List String
  identificationNumber : Option Nat

/-- Art. 8(1): a notification is complete only with an identification number from the
    Commission and at least one specific task. -/
def complete (n : Notification) : Bool :=
  n.identificationNumber.isSome && n.tasks.length > 0

/-- Without an identification number the notification is incomplete. -/
theorem incomplete_without_number (tasks : List String) :
    complete ⟨"body", tasks, none⟩ = false := rfl

/-- Without a specific task it is incomplete too. -/
theorem incomplete_without_tasks (id : Option Nat) :
    complete ⟨"body", [], id⟩ = false := by
  cases id <;> rfl

/-- A complete notification. -/
theorem complete_example :
    complete ⟨"body", ["module B"], some 1234⟩ = true := by decide

/-- Art. 8(2): a body meeting the Annex V criteria or the corresponding harmonized
    standards satisfies them, the standards deeming compliance. -/
def satisfiesCriteria (meetsAnnexV meetsHarmonized : Bool) : Bool :=
  meetsAnnexV || meetsHarmonized

/-- Harmonized standards alone are deemed to satisfy the criteria. -/
theorem harmonized_deemed (annexV : Bool) : satisfiesCriteria annexV true = true := by
  cases annexV <;> rfl

/-- The Annex V criteria alone satisfy them. -/
theorem annexV_satisfies : satisfiesCriteria true false = true := rfl

/-- Neither, and the body does not satisfy them. -/
theorem neither_fails : satisfiesCriteria false false = false := rfl

/-- Art. 8(3): a Member State must withdraw the notification of a notified body that no
    longer satisfies the criteria. -/
def mustWithdraw (notified noLongerSatisfies : Bool) : Bool :=
  noLongerSatisfies && notified

/-- A notified body that no longer satisfies the criteria must be withdrawn. -/
theorem withdrawal_required : mustWithdraw true true = true := rfl

/-- A body still satisfying them need not be withdrawn. -/
theorem no_withdrawal_if_satisfying : mustWithdraw true false = false := rfl

/-- An unnotified body has no notification to withdraw. -/
theorem no_withdrawal_if_not_notified : mustWithdraw false true = false := rfl

end EuLaw.Energy.Boilers
