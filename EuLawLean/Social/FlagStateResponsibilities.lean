import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Flag State responsibilities under the Maritime Labour Convention:
Directive 2013/54/EU

Source: Directive 2013/54/EU of the European Parliament and of the Council of 20 November
2013 concerning certain flag State responsibilities for compliance with and enforcement of
the Maritime Labour Convention, 2006, OJ L 329, 10.12.2013, p. 1, ELI
<http://data.europa.eu/eli/dir/2013/54/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 2: the relevant parts of MLC 2006 are those whose content corresponds to the
  provisions of the Annex to Directive 2009/13/EC.
* Art. 3(2): for ships of less than 200 gross tonnage not engaged in international voyages,
  Member States may adapt the monitoring mechanisms, including inspections, to their
  specific conditions.
* Art. 3(3): a Member State may authorise other bodies to inspect, but remains fully
  responsible for the inspection of the living and working conditions on its ships.
* Art. 3(5): seafarers on board have access to a copy of the Agreement, which may be
  electronic.
* Art. 4(1): inspectors may prohibit a ship from leaving port until the necessary actions
  are taken.
* Art. 4(2): an authorisation at least empowers the recognised organisation to require the
  rectification of deficiencies and to inspect at the request of a port State.
* Art. 5(2): a Member State investigates a complaint it does not consider manifestly
  unfounded, or on evidence of non-conformity.
* Art. 5(3): the source of a grievance or complaint is confidential, with no intimation to
  the shipowner or operator that an inspection followed from it.
* Art. 6(2): the Commission reports by 31 December 2018.
* Art. 7: transposition by 31 March 2015, with the text communicated to the Commission.
* Art. 8: entry into force on the twentieth day following publication: published on
  10 December 2013, in force on 30 December 2013.
* Art. 9: addressed to the Member States.

Assumptions: MLC 2006 and Directive 2009/13/EC are represented by Boolean conditions. Not
modelled: the inspection intervals of MLC 2006 and the content of the MLC certificate.

Note: the Commission considers that the title does not properly reflect the scope of the
Directive (Commission statement in the OJ text).
-/

namespace EuLaw.Social.FlagStateResponsibilities

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- Art. 1: the Directive ensures that Member States discharge their flag State obligations
    under the relevant parts of MLC 2006, without prejudice to Directives 2009/13/EC and
    2009/21/EC and to higher living and working standards for seafarers.
    -/
def withoutPrejudice (higherStandard : Bool) : Bool := higherStandard

/-- A higher standard set out in the other Directives still applies. -/
theorem higher_standard_kept : withoutPrejudice true = true := rfl

/-! ## Relevant parts of MLC 2006 (Art. 2) -/

/-- Art. 2: a part of MLC 2006 is relevant when it is part of the Convention and its content
    corresponds to provisions of the Annex to Directive 2009/13/EC. -/
def relevantPart (isPartOfMLC correspondsToAnnex : Bool) : Bool :=
  isPartOfMLC && correspondsToAnnex

/-- A part outside MLC 2006 is not relevant. -/
theorem outside_not_relevant (corresponds : Bool) : relevantPart false corresponds = false := rfl

/-- A part not corresponding to the Annex is not relevant either. -/
theorem uncorresponding_not_relevant (isPart : Bool) : relevantPart isPart false = false := by
  cases isPart <;> rfl

/-- Both conditions make it relevant. -/
theorem relevant : relevantPart true true = true := rfl

/-! ## Monitoring (Art. 3) -/

/-- Art. 3(2): a ship of less than 200 gross tonnage. -/
def smallShip (grossTonnage : Nat) : Bool := grossTonnage < 200

/-- Art. 3(2): the adaptation of monitoring is possible for small ships not engaged in
    international voyages. -/
def mayAdapt (grossTonnage : Nat) (internationalVoyage : Bool) : Bool :=
  smallShip grossTonnage && !internationalVoyage

/-- A domestic ship of 199 tonnes may adapt.
    boundary -/
theorem small_domestic_may_adapt : mayAdapt 199 false = true := by decide

/-- At 200 tonnes the ship is no longer "less than 200".
    boundary -/
theorem ship_200_not_small : mayAdapt 200 false = false := by decide

/-- An international voyage excludes the adaptation. -/
theorem international_no_adapt : mayAdapt 199 true = false := by decide

/-- Art. 3(3): authorising another body does not transfer the Member State's
    responsibility. -/
def remainsResponsible (_delegated : Bool) : Bool := true

/-- The Member State remains fully responsible whether or not it delegated the
    inspection. -/
theorem responsibility_kept (delegated : Bool) : remainsResponsible delegated = true := rfl

/-- Art. 3(5): access to a copy of the Agreement, in paper or electronically. -/
def accessProvided (paper electronic : Bool) : Bool := paper || electronic

/-- Electronic access suffices. -/
theorem electronic_suffices (paper : Bool) : accessProvided paper true = true := by
  cases paper <;> rfl

/-- Without either there is no access. -/
theorem no_access : accessProvided false false = false := rfl

/-! ## Power to stop a ship (Art. 4) -/

/-- Art. 4(1): an inspector may prohibit departure while a deficiency is not rectified. -/
def mayDetain (deficiencyFound actionsTaken : Bool) : Bool :=
  deficiencyFound && !actionsTaken

/-- A ship with an unrectified deficiency may be detained. -/
theorem detain_unrectified : mayDetain true false = true := rfl

/-- Once the actions are taken, no detention. -/
theorem no_detention_rectified : mayDetain true true = false := rfl

/-- Without a deficiency, none either. -/
theorem no_detention_without_deficiency : mayDetain false false = false := rfl

/-- Art. 4(2): the minimum powers of a recognised organisation. -/
def orgPowers (mayRequireRectification mayInspectAtPortStateRequest : Bool) : Bool :=
  mayRequireRectification && mayInspectAtPortStateRequest

/-- Both powers are the minimum. -/
theorem org_minimum_powers : orgPowers true true = true := rfl

/-- An organisation without the rectification power falls short of the minimum. -/
theorem org_without_rectification : orgPowers false true = false := rfl

/-! ## Complaints (Art. 5) -/

/-- Art. 5(2): a Member State investigates when the complaint is not manifestly
    unfounded, or when it has evidence of non-conformity. -/
def mustInvestigate (notManifestlyUnfounded evidenceOfNonConformity : Bool) : Bool :=
  notManifestlyUnfounded || evidenceOfNonConformity

/-- A founded complaint suffices. -/
theorem founded_investigated : mustInvestigate true false = true := rfl

/-- Evidence alone suffices. -/
theorem evidence_investigated : mustInvestigate false true = true := rfl

/-- A manifestly unfounded complaint without evidence needs no investigation. -/
theorem unfounded_not_investigated : mustInvestigate false false = false := rfl

/-- Art. 5(3): the shipowner or operator may not be told that an inspection followed from a
    grievance or complaint. -/
def mayInformShipowner (inspectionFromComplaint : Bool) : Bool :=
  !inspectionFromComplaint

/-- No intimation in that case. -/
theorem complaint_confidential : mayInformShipowner true = false := rfl

/-- Other inspections may be communicated. -/
theorem other_inspection_informable : mayInformShipowner false = true := rfl

/-! ## Dates (Arts. 6 to 8) -/

/-- Art. 7(1): transposition by 31 March 2015. -/
def transpositionDeadline : Date := ⟨2015, 3, 31⟩

/-- Art. 6(2): the Commission report deadline, 31 December 2018. -/
def reportDeadline : Date := ⟨2018, 12, 31⟩

/-- The transposition deadline precedes the report deadline. -/
theorem transposition_before_report :
    transpositionDeadline.toDays < reportDeadline.toDays := by decide

/-- Published on 10 December 2013 (OJ L 329). -/
def publishedOn : Date := ⟨2013, 12, 10⟩

/-- Art. 8: the twentieth day following publication, the Treaty default. -/
def entryOn (d : Date) : Date := entryIntoForce d none

/-- Twenty days after the publication day. -/
theorem entry_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 := twentieth_toDays d

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 30 December 2013. -/
theorem inForceOn_eq : inForceOn = ⟨2013, 12, 30⟩ := by decide

/-- Entry follows publication. -/
theorem published_lt_entry : publishedOn.toDays < inForceOn.toDays := by decide

end EuLaw.Social.FlagStateResponsibilities
