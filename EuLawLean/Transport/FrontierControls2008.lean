import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EC) No 1100/2008: elimination of frontier controls in transport

Source: Regulation (EC) No 1100/2008 of the European Parliament and of the Council of
22 October 2008 on the elimination of controls performed at the frontiers of Member States
in the field of road and inland waterway transport, OJ L 304, 14.11.2008, p. 63, ELI
<http://data.europa.eu/eli/reg/2008/1100/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32008R1100>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).

## Provisions modelled (Art. 1 to Art. 6)

* Art. 1: the scope, vehicles registered in a Member State, as a condition.
* Art. 2: the two definitions: frontier (internal, or external when carriage crosses a
  third country) and control (four actions); a control is a frontier control exactly when
  it is performed at a frontier and signifies a stop or a restriction, the four cases of
  the truth table proved.
* Art. 3: the central rule: for intra-Member-State carriage, a control listed in Annex I
  is never performed as a frontier control, but as a normal, non-discriminatory procedure
  across the territory, both branches proved.
* Art. 4: the Commission as the only proposer of Annex I amendments.
* Art. 5: the repealed Regulation as data, and the three Annexes.
* Art. 6: entry into force on the twentieth day following the 14 November 2008
  publication, computed to 4 December 2008.

## Assumptions and readings

* The Annex I list of controls is not modelled; the rule is modelled for an arbitrary
  membership in it.
-/

namespace EuLaw.Transport.FrontierControls2008

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1 and Art. 2: scope and definitions -/

/-- Art. 1: the Regulation applies to vehicles registered or put into circulation in a
Member State. -/
def inScope (registeredInMemberState : Bool) : Bool := registeredInMemberState

theorem third_country_vehicle_out : inScope false = false := rfl
theorem member_state_vehicle_in : inScope true = true := rfl

/-- Art. 2(a): a frontier is internal, or external when carriage crosses a third country.
-/
inductive Frontier where
  | internal
  | external
  deriving DecidableEq, Repr

/-- Art. 2(b): the four actions of a control. -/
def controlActions : List String := ["check", "inspection", "verification", "formality"]

theorem controlActions_length : controlActions.length = 4 := rfl

/-- Art. 2(b): a control is a frontier control when performed at a frontier and
signifying a stop or a restriction. -/
def isFrontierControl (atFrontier signifiesStop : Bool) : Bool :=
  atFrontier && signifiesStop

theorem at_frontier_stop : isFrontierControl true true = true := rfl
theorem at_frontier_no_stop : isFrontierControl true false = false := rfl
theorem no_frontier : isFrontierControl false true = false := rfl
theorem no_frontier_no_stop : isFrontierControl false false = false := rfl

/-! ## Art. 3: the rule -/

/-- Art. 3: for carriage between Member States, a control listed in Annex I is not
performed as a frontier control. -/
def frontierControlPermitted (listedInAnnex1 : Bool) : Bool := !listedInAnnex1

theorem listed_not_frontier : frontierControlPermitted true = false := rfl
theorem unlisted_may_be_frontier : frontierControlPermitted false = true := rfl

/-- Where it is listed, it is performed as a normal procedure, non-discriminatory
throughout the territory. -/
def normalProcedure (nonDiscriminatoryThroughoutTerritory : Bool) : Bool :=
  nonDiscriminatoryThroughoutTerritory

theorem normal_needs_non_discrimination :
    normalProcedure false = false := rfl
theorem normal_with_non_discrimination :
    normalProcedure true = true := rfl

/-! ## Art. 4 and Art. 5 -/

/-- Art. 4: only the Commission proposes Annex I amendments. -/
def amendmentInitiator : String := "the Commission"

theorem commission_proposes : amendmentInitiator = "the Commission" := rfl

/-- Art. 5: the repealed Regulation and the three Annexes. -/
def repealedRegulation : String := "(EEC) No 4060/89"

def annexes : List String := ["I", "II", "III"]

theorem annexes_length : annexes.length = 3 := rfl
theorem correlation_annex : "III" ∈ annexes := by decide

/-! ## Art. 6: entry into force -/

/-- OJ L 304 of 14 November 2008. -/
def publication : Date := ⟨2008, 11, 14⟩

/-- Art. 6: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

theorem entryIntoForce_eq : entryOn publication = ⟨2008, 12, 4⟩ := by decide

theorem entry_after_publication : publication < entryOn publication := by decide

end EuLaw.Transport.FrontierControls2008
