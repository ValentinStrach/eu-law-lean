import EuLawLean.Time.Calendar

/-!
# The Green Line regime in Cyprus: Regulation (EC) No 866/2004

Source: Council Regulation (EC) No 866/2004 of 29 April 2004 on a regime under Article 2 of
Protocol No 10 of the Act of Accession, OJ L 161, 30.4.2004, p. 128, ELI
<http://data.europa.eu/eli/reg/2004/866/oj>, consolidated text 02004R0866-20150831, retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: definitions, the "line" for checks on persons and for checks on goods.
* Art. 2: checks on all persons crossing the line, and the crossing points.
* Art. 3: surveillance of the line by the Republic of Cyprus.
* Art. 4: goods wholly obtained or last processed in the areas not under the effective control
  of the Government, crossing at the listed points with the document of the Turkish Cypriot
  Chamber of Commerce; since 2008 no customs duties and no customs declaration (Art. 4(2)).
* Art. 4a: temporary introduction of five kinds of goods, for up to six months.
* Art. 5: goods sent to those areas: no export formalities, no refund on agricultural goods, no
  VAT exemption, no movement of goods whose export is restricted.
* Art. 5a: Union goods taken out and taken back after passing through those areas.
* Art. 6: personal luggage up to EUR 260, 40 cigarettes and 1 litre of spirits from the age
  of 17; derogation of at most three months.
* Art. 7: services across the line, deemed supplied between persons established in the areas
  under effective control.
* Art. 8: implementation by the authorities of the Republic of Cyprus and of the Eastern
  Sovereign Base Area.
* Art. 9: adaptation of the Annexes by the Commission in agreement with the Government of
  Cyprus, after consulting the Turkish Cypriot Chamber of Commerce.
* Art. 10: a change in the policy of the Government on crossings takes effect only after
  notification to the Commission and if it does not object.
* Art. 11: an annual report to the Council, starting not later than one year after entry into
  force; monthly data; emergency measures before the Council.
* Art. 12: entry into force on the day of accession of Cyprus to the Union.

* Annex I: the nine crossing points; Annex II: the requirements of Art. 4(4), as an input.

Assumptions: the origin of goods, the checks of Annex II and the reasonable time span are
Boolean inputs.
-/

namespace EuLaw.Customs.GreenLine

open EuLaw.Time

/-! ## The line and checks (Arts. 1 to 3) -/

/-- Art. 1: the line is defined for persons and for goods, two uses. -/
def lineUses : List String := ["persons", "goods"]

/-- Art. 1: two uses of the line are defined. -/
theorem line_uses_count : lineUses.length = 2 := rfl

/-- Art. 2(1): every person crossing is checked. -/
def checked (_person : String) : Bool := true

/-- Art. 2(1): checks apply to everyone. -/
theorem all_checked (p : String) : checked p = true := rfl

/-- Art. 3: the line is surveyed along its whole length. -/
def surveyed (_segment : String) : Bool := true

/-! ## Goods arriving from the areas outside effective control (Arts. 4 and 4a) -/

/-- Annex I: the crossing points referred to in Art. 2(4). -/
def crossingPoints : List String :=
  ["Agios Dhometios", "Astromeritis - Zodhia", "Kato Pyrgos - Karavostasi",
   "Kato Pyrgos - Kokkina", "Kokkina - Pachyammos", "Ledra Palace", "Ledra Street",
   "Lefka - Apliki", "Deryneia"]

/-- Art. 4(3): goods also cross at Pergamos and Strovilia, under the authority of the Eastern
    Sovereign Base Area. -/
def baseAreaCrossingPoints : List String := ["Pergamos", "Strovilia"]

/-- Annex I and Art. 4(3): nine crossing points, and two more for goods. -/
theorem crossing_point_counts :
    crossingPoints.length = 9 ∧ baseAreaCrossingPoints.length = 2 := by decide

/-- A consignment arriving from the areas not under effective control (Art. 4). -/
structure Consignment where
  /-- Art. 4(1): wholly obtained in those areas. -/
  whollyObtained : Bool
  /-- Art. 4(1): last, substantial, economically justified processing in an equipped undertaking
      there. -/
  lastProcessing : Bool := false
  /-- Art. 4(3): the crossing point used. -/
  crossing : String
  /-- Art. 4(4) and Annex II: veterinary, phytosanitary and food safety requirements met and
      checks undergone. -/
  annexIIChecks : Bool := true
  /-- Art. 4(5): accompanied by the document of the Turkish Cypriot Chamber of Commerce or of
      another authorised body. -/
  document : Bool := true
  /-- Art. 4(9): live animals or animal products subject to Community veterinary requirements. -/
  animalGoods : Bool := false
  /-- Art. 4(9): the prohibition was lifted for them by a Commission decision. -/
  prohibitionLifted : Bool := false

/-- Art. 4(1), (3) to (5) and (9): the goods may be introduced. -/
def goodsAdmitted (c : Consignment) : Bool :=
  (c.whollyObtained || c.lastProcessing) &&
    (crossingPoints.contains c.crossing || baseAreaCrossingPoints.contains c.crossing) &&
    c.annexIIChecks && c.document && (!c.animalGoods || c.prohibitionLifted)

/-- Art. 4(5): goods without the accompanying document are not admitted. -/
theorem no_admission_without_document (c : Consignment) (h : c.document = false) :
    goodsAdmitted c = false := by
  simp [goodsAdmitted, h]

/-- Art. 4(9): animal goods stay out until a Commission decision lifts the prohibition. -/
theorem animal_goods_prohibited (c : Consignment) (h : c.animalGoods = true)
    (hl : c.prohibitionLifted = false) : goodsAdmitted c = false := by
  simp [goodsAdmitted, h, hl]

/-- Art. 4(2), as replaced in 2008: no customs declaration, no customs duties or charges having
    equivalent effect; only the quantities are registered. The result is the duty owed on a
    customs value, whatever the rate of the tariff. -/
def dutyOwed (_customsValue _tariffRate : Nat) : Nat := 0

/-- Art. 4(11): goods complying with the Article have the status of Community goods. -/
def communityStatus (c : Consignment) : Bool := goodsAdmitted c

/-- Art. 4(7): goods meant for consumption in Cyprus are not treated as imported for VAT and
    excise. -/
def treatedAsImport (consumedInCyprus : Bool) : Bool := !consumedInCyprus

/-- Art. 4a(1): goods that may be introduced temporarily. -/
inductive TemporaryGoods where
  /-- Point (a): personal effects and goods for sport purposes. -/
  | personalEffects
  /-- Point (b): means of transport. -/
  | meansOfTransport
  /-- Point (c): professional equipment. -/
  | professionalEquipment
  /-- Point (d): goods to be repaired. -/
  | forRepair
  /-- Point (e): goods exhibited or used at a public event. -/
  | publicEvent
  deriving DecidableEq, Repr

/-- Art. 4a(1): goods subject to veterinary or phytosanitary requirements are excluded from
    temporary introduction. -/
def temporaryAllowed (vetOrPhyto : Bool) : Bool := !vetOrPhyto

/-- Art. 4a(1): veterinary goods are not covered by the temporary introduction. -/
theorem no_temporary_for_vet : temporaryAllowed true = false := rfl

/-- Art. 4a(5): points (c) to (e) need a declaration with supporting documents and registration
    at entry and exit, and may be made conditional on a guarantee; points (a) and (b) follow
    Regulation 2454/93. -/
def declarationNeeded : TemporaryGoods → Bool
  | .personalEffects | .meansOfTransport => false
  | _ => true

/-- Art. 4a(2): the last day of the temporary introduction, at most six months. -/
def temporaryEnd (introduced : Date) : Date := introduced.addMonths 6

/-- Art. 4a(4): goods not returned when the period expires are subject to confiscation. -/
def confiscable (introduced today : Date) (returned : Bool) : Bool :=
  !returned && decide (temporaryEnd introduced < today)

/-- Art. 4a(2), (4): goods introduced on 1 March 2026 become liable to confiscation on
    2 September 2026, not before. -/
theorem confiscation_boundary :
    confiscable ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ false = false ∧
      confiscable ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ false = true := by decide

/-! ## Goods sent to those areas (Art. 5) -/

/-- Art. 5: goods sent across the line from the areas under effective control. -/
structure Outgoing where
  /-- Art. 5(4): export from the customs territory is prohibited or subject to authorisation,
      restrictions, duties or other charges under Community law. -/
  exportRestricted : Bool
  /-- Art. 5(2): agricultural or processed agricultural goods. -/
  agricultural : Bool
  /-- The export refund that would be paid on export to a third country. -/
  exportRefund : Nat := 0

/-- Art. 5(4): the movement is prohibited for every good whose export is restricted, even where
    an export authorisation could be obtained. -/
def mayBeSent (g : Outgoing) : Bool := !g.exportRestricted

/-- Art. 5(1): no export formalities; equivalent documentation is provided on request. -/
def documentationOwed (requested : Bool) : Bool := requested

/-- Art. 5(2): no refund is paid on agricultural goods crossing the line. -/
def refundPaid (g : Outgoing) : Nat := if g.agricultural then 0 else g.exportRefund

/-- Art. 5(2): whatever the refund for third countries, nothing is paid. -/
theorem no_agricultural_refund (g : Outgoing) (h : g.agricultural = true) :
    refundPaid g = 0 := by
  simp [refundPaid, h]

/-- Art. 5(3): the supply is not exempt as an export under Art. 15(1) and (2) of Directive
    77/388/EEC: VAT is charged at the domestic rate, in basis points. -/
def vatOnSupply (price rateBp : Nat) : Nat := price * rateBp / 10000

/-- Art. 5(3): 100 euros supplied across the line at 19 % bear 19 euros of VAT. -/
theorem supply_bears_vat : vatOnSupply 10000 1900 = 1900 := by decide

/-! ## Goods passing through those areas and taken back (Art. 5a) -/

/-- Art. 5a(1): the requirements for Union goods taken out and taken back. -/
structure Transit where
  /-- Points (a) and (e): the documentation, or the producer's own declaration, is presented at
      both crossing points. -/
  sameDocuments : Bool
  /-- Point (b): for personal use the particulars are not required. -/
  personalUse : Bool := false
  /-- Point (b): names, quantity, marks, description and gross mass are stated. -/
  particulars : Bool := true
  /-- Point (c): the return crossing point was designated on departure. -/
  returnPointDesignated : Bool := true
  /-- Point (d): seals, where required, are intact. -/
  sealsIntact : Bool := true
  /-- Point (f): Annex I crossing points and a reasonable time span. -/
  annexIPoints : Bool := true
  reasonableTime : Bool := true
  /-- Point (g): the goods correspond to the documentation. -/
  goodsMatch : Bool := true

/-- Art. 5a(1)(a) to (g): every requirement is met. -/
def Transit.compliant (x : Transit) : Bool :=
  x.sameDocuments && (x.personalUse || x.particulars) && x.returnPointDesignated &&
    x.sealsIntact && x.annexIPoints && x.reasonableTime && x.goodsMatch

/-- Art. 5a(1)(h): goods that fail a requirement come back only after a risk assessment with
    targeted measures. Art. 5a(2): live animals under veterinary requirements never do. -/
def mayComeBack (x : Transit) (liveAnimals riskAssessed : Bool) : Bool :=
  !liveAnimals && (x.compliant || riskAssessed)

/-- Art. 5a(2): no live animal is taken back, even with a risk assessment. -/
theorem live_animals_never_back (x : Transit) (r : Bool) : mayComeBack x true r = false := rfl

/-- Art. 5a(1)(b): personal use dispenses with the particulars, not with the documentation. -/
theorem personal_use_still_documented :
    Transit.compliant { sameDocuments := true, personalUse := true, particulars := false } = true ∧
      Transit.compliant { sameDocuments := false, personalUse := true } = false := by decide

/-! ## Allowances and taxation (Arts. 6 and 7) -/

/-- Art. 6(1): goods in personal luggage, without commercial character, are exempt up to
    EUR 260 per person. -/
def allowanceEuros : Nat := 260

/-- Art. 6(1): the value and character of the goods open the exemption. -/
def valueExempt (euros : Nat) (commercial : Bool) : Bool :=
  !commercial && decide (euros ≤ allowanceEuros)

/-- Art. 6(1): the limit is inclusive ("does not exceed"). -/
theorem allowance_boundary :
    valueExempt 260 false = true ∧ valueExempt 261 false = false ∧
      valueExempt 10 true = false := by decide

/-- Art. 6(2), (3): 40 cigarettes and 1 litre of spirits, not for persons under 17 years. -/
def quantitiesExempt (age cigarettes spiritsMl : Nat) : Bool :=
  if cigarettes = 0 ∧ spiritsMl = 0 then true
  else decide (17 ≤ age) && decide (cigarettes ≤ 40) && decide (spiritsMl ≤ 1000)

/-- Art. 6(3): the age limit bites on the first cigarette. -/
theorem under_seventeen : quantitiesExempt 16 1 0 = false ∧ quantitiesExempt 17 40 1000 = true := by
  decide

/-- Art. 6(4): within the quantities of paragraph 2, the value of cigarettes and spirits does
    not count towards the EUR 260. -/
def countedValue (other cigarettesAndSpirits : Nat) (withinQuantities : Bool) : Nat :=
  if withinQuantities then other else other + cigarettesAndSpirits

/-- Art. 6(5): Cyprus may derogate from Art. 6(1), after approval by the Commission, for at
    most three months, against serious disturbances in a sector of its economy. -/
def derogationLawful (seriousDisturbance approved : Bool) (months : Nat) : Bool :=
  seriousDisturbance && approved && decide (months ≤ 3)

/-- Where a party to a supply of services is established for VAT purposes (Art. 7). -/
inductive Establishment where
  | effectiveControl
  | notEffectiveControl
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 7: for services supplied across the line, a party established outside the areas under
    effective control is deemed established inside them. -/
def deemedEstablishment : Establishment → Establishment
  | .notEffectiveControl => .effectiveControl
  | e => e

/-- Art. 7: after the fiction, nobody is established in the areas outside effective control. -/
theorem fiction_exhaustive (e : Establishment) :
    deemedEstablishment e ≠ .notEffectiveControl := by
  cases e <;> decide

/-! ## Implementation, Annexes and policy (Arts. 8 to 10) -/

/-- Art. 8: the authorities take all measures to ensure compliance. -/
def compliant (_authority : String) : Bool := true

/-- Art. 9: the Annexes are amended by the Commission in agreement with the Government, after
    consulting the Chamber of Commerce and, if the Sovereign Base Areas are affected, the
    United Kingdom. -/
def annexAmended (agreement chamberConsulted baseAreasAffected ukConsulted : Bool) : Bool :=
  agreement && chamberConsulted && (!baseAreasAffected || ukConsulted)

/-- Art. 9: without the agreement of the Government no Annex is amended. -/
theorem annex_needs_agreement (c b u : Bool) : annexAmended false c b u = false := rfl

/-- Art. 10: a change of policy on crossings takes effect only once notified and after one month
    without objection of the Commission. -/
def policyChangeEffective (notified : Option Date) (objected : Bool) (today : Date) : Bool :=
  match notified with
  | none => false
  | some n => !objected && decide (n.addMonths 1 < today)

/-- Art. 10: an objection blocks the change for good. -/
theorem objection_blocks (n : Option Date) (d : Date) :
    policyChangeEffective n true d = false := by
  cases n <;> rfl

/-- Art. 10: notified on 1 June 2026, a change is effective from 2 July 2026. -/
theorem policy_change_month :
    policyChangeEffective (some ⟨2026, 6, 1⟩) false ⟨2026, 7, 1⟩ = false ∧
      policyChangeEffective (some ⟨2026, 6, 1⟩) false ⟨2026, 7, 2⟩ = true := by decide

/-! ## Review and entry into force (Arts. 11 and 12) -/

/-- Art. 11: the Commission reports annually to the Council. -/
def annualReport (_year : Nat) : Bool := true

/-- Art. 11: the first report comes at most one year after entry into force. -/
def firstReportMaxYears : Nat := 1

/-- Art. 11(2): Cyprus communicates its trade data every month. -/
def dataIntervalMonths : Nat := 1

/-- Art. 11(4): emergency measures are referred to the Council within 10 working days, and the
    Council may change or annul them, by qualified majority, within 21 working days. -/
def emergencyWorkingDays : Nat × Nat := (10, 21)

/-- Art. 11(4): the fate of an emergency measure of the Commission. -/
def measureStands (councilAnnulled : Bool) (workingDaysSinceReceipt : Nat) : Bool :=
  !(councilAnnulled && decide (workingDaysSinceReceipt ≤ emergencyWorkingDays.2))

/-- Art. 11(4): a Council decision after the 21st working day comes too late. -/
theorem late_annulment (d : Nat) (h : 21 < d) : measureStands true d = true := by
  have : ¬ d ≤ 21 := by omega
  simp [measureStands, emergencyWorkingDays, this]

/-- Art. 11(5): a Member State asks for the trade details with one month's notice. -/
def requestNoticeMonths : Nat := 1

/-- Art. 12: the Regulation enters into force on the day of accession of Cyprus. -/
def entryDate (accession : Date) : Date := accession

/-- Art. 12: entry into force coincides with the accession. -/
theorem entry_is_accession (d : Date) : entryDate d = d := rfl

end EuLaw.Customs.GreenLine
