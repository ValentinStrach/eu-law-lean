import EuLawLean.Time.Calendar
import EuLawLean.Transport.EASA

/-!
# Regulation (EEC) No 3922/91: harmonisation of technical requirements in civil aviation

Source: Council Regulation (EEC) No 3922/91 of 16 December 1991 on the harmonisation of technical
requirements and administrative procedures in the field of civil aviation, OJ L 373, 31.12.1991,
p. 4, ELI <http://data.europa.eu/eli/reg/1991/3922/oj>, CELEX 31991R3922.

Version used: the consolidated text 01991R3922-20120408, retrieved from CELLAR, which includes
Commission Regulations 2176/96 (M1), 1069/1999 (M2), 2871/2000 (M3) and 8/2008 (M7), Regulation
(EC) No 1592/2002 (M4, deletes Annex II), Regulations (EC) No 1899/2006 (M5) and 1900/2006 (M6),
Regulation (EC) No 216/2008 (M8, deletes Annex III) and Commission Regulation (EC) No 859/2008
(M9). CELLAR records no amending act after the date of this consolidated version.

## What remains in the text

The consolidated text holds Articles 1 to 14 (with 8a and 12a) and Annex I only. Annex II (the
JAR codes) is replaced by a line of dashes marked M4, and Annex III (EU-OPS, with Subpart O on
cabin crew and Subpart Q on flight and duty time limitations) by a line of dashes marked M8.
The articles still refer to Annex III and Subpart Q, which survive outside the consolidated text
only by reference in later acts, read on CELLAR in this run:

* Regulation (EC) No 216/2008, Art. 69(3): Annex III "shall be deleted as from the entry into
  force of the corresponding measures referred to in Article 8(5)"; Art. 70: Arts. 5 to 10 apply
  from the dates in their implementing rules, but not later than 8 April 2012 (the date of this
  consolidated version).
* Commission Regulation (EU) No 965/2012 (Air OPS, OJ L 296, 25.10.2012), recital 2: Annex III
  is considered repealed but remains temporarily for transitional periods and areas without
  implementing measures; Art. 6(1)(a): A-to-A CAT operations with performance class B aeroplanes
  stay subject to Annex III and related national exemptions; Art. 6(5): single-engined
  aeroplanes at night or in IMC under existing exemptions granted under Art. 8(2) of this
  Regulation; Art. 7(1): AOCs issued under this Regulation are deemed issued under 965/2012, with
  adaptation and replacement no later than 28 October 2014; Art. 10: entry into force on the
  third day following publication, application from 28 October 2012.
* Commission Regulation (EU) No 83/2014 (OJ L 28, 31.1.2014), Art. 1(1): air taxi operation
  defined (965/2012 Art. 2(6)) as a non-scheduled on demand CAT operation with an aeroplane of
  MOPSC 19 or less; Art. 1(2) replaces Art. 8 of 965/2012: CAT with aeroplanes under Subpart FTL,
  but air taxi, emergency medical service and single pilot CAT by aeroplanes stay subject to
  Art. 8(4) of this Regulation, Subpart Q of its Annex III and related national exemptions;
  helicopters under national requirements; Art. 2: application from 18 February 2016.
* Regulation (EU) 2018/1139, Art. 139(3) (modelled in `EuLaw.Transport.EASA.reg3922Repealed`):
  this Regulation is repealed from the date of application of the flight time rules adopted under
  its Art. 32(1)(a) for those three kinds of operation.

Since the consolidated text no longer contains Subpart Q, its figures (flight duty periods, rest)
are not modelled here: they would have to be read in the Annex of Regulation 1899/2006, which is
not the text in force of this act.

## Checked figures and rules

* Art. 1(1): scope, operation and maintenance of aircraft and the persons and organisations
  involved. Art. 1(2): all aircraft of an operator, registered in a Member State or a third
  country. Art. 1(3) and (4): Gibraltar airport, application suspended until the arrangements of
  the Joint Declaration of 2 December 1987 enter into operation.
* Art. 2(a): operator (natural person residing in a Member State, legal person established in a
  Member State, using aircraft under the regulations of that State, or a Community air carrier).
  Art. 2(b) to (d): product, appliance, component. Art. 2(e): certification is two acts,
  technical findings and legal findings. Art. 2(i): the Authority is the AOC issuer.
* Art. 3(1): Annex III for commercial transportation by aeroplane; Art. 3(2): references to
  Subpart M read as Part-M of Regulation 2042/2003. Art. 4(2): national rules in fields not
  covered by Annex III.
* Art. 5: Member States sign the JAA arrangements before 1 January 1992. Annex I: the
  arrangements concluded in Cyprus on 11 September 1990.
* Arts. 6 and 7: operation in other Member States without further requirements; mutual
  recognition of certification.
* Art. 8(1): immediate reaction to a safety problem; immediate information where the common rules
  are inadequate; Commission decision under Art. 12(2); revocation if not justified.
  Art. 8(2): exemptions for unforeseen urgent operational circumstances or operational needs of
  limited duration; information if granted repeatedly or for more than two months; safeguard
  under Art. 12a; revocation. Art. 8(3): approval derogating from Annex III where an equivalent
  level of safety is achieved, without nationality discrimination and without distorting
  competition; notification; procedure initiated within three months. Art. 8(4): national
  provisions on OPS 1.1105 point 6, OPS 1.1110 points 1.3 and 1.4.1, OPS 1.1115 and OPS 1.1125
  point 2.1 of Subpart Q; Commission procedure within three months for derogating provisions
  adopted after the date of application of Annex III.
* Art. 8a(1): EASA evaluation of Subparts Q and O by 16 January 2009.
* Art. 11: amendments to Annex III under the regulatory procedure with scrutiny (Art. 12(3)),
  urgency procedure (Art. 12(4)); national variants decided under Art. 12(3).
* Art. 12: Air Safety Committee; Art. 12(2): period of Art. 5(6) of Decision 1999/468/EC set at
  three months. Art. 12a: safeguard procedure, Committee consulted, period of Art. 6(b) three
  months, Council by qualified majority within three months.
* Art. 14: entry into force on 1 January 1992.

## Case law (operative part read on CELLAR in this run)

* Joined Cases C-168/16 and C-169/16 Nogueira (judgment of 14 September 2017): the place where an
  air crew member habitually works under Art. 19(2)(a) of Regulation 44/2001 cannot be equated
  with the "home base" within the meaning of Annex III to this Regulation, though the home base
  is a significant indicium. The concept belongs to the deleted Annex III and is not modelled.

Pending proposals were not checked against their text; none is modelled.

## Assumptions

1. `ftlRules` describes dates from 28 October 2012, when Regulation 965/2012 applies; before that
   date Annex III applied directly under Art. 3(1), from a date of application set by Regulation
   1899/2006 that was not read here, so earlier dates return `none`.
2. Art. 3(1) and 965/2012 Art. 8: an operation outside commercial air transport falls outside the
   flight time rules derived from Annex III (`outsideCAT`); other rules may apply to it.
3. The date of application of the flight time rules under Art. 32(1)(a) of Regulation 2018/1139
   is a parameter (`none`: not yet applicable). The consolidated version used and the act being
   listed in force on CELLAR are consistent with `none` in December 2026.
4. Art. 8(2): "for a period of more than two months" is measured from the date of grant with
   `Date.addMonths`; an exemption ending exactly two months later is not caught.
5. Art. 8(3): the Member State grants the derogating approval only after a positive Commission
   decision (the text says the procedure decides "whether the proposed approval ... can be
   granted").
6. Art. 8(4): a provision the Member State maintains needs no Commission decision; a derogating
   provision adopted after the date of application of Annex III needs a positive one. The
   end condition ("until Community rules ... are established") is a Boolean input.
7. Art. 5: "before 1 January 1992" excludes signature on that date.

## Not modelled

Arts. 9, 10 and 13 (coordination, notification and information exchange) are lists of duties;
the mapping of the references to Decision 1999/468/EC onto Regulation (EU) No 182/2011
(see `EuLaw.Institutions.Comitology`) and the content of the deleted Annexes II and III.
-/

namespace EuLaw.Transport.AviationHarmonisation

open EuLaw.Time

/-! ## Dates -/

/-- Art. 14: the Regulation enters into force on 1 January 1992. -/
def inForce : Date := ⟨1992, 1, 1⟩

/-- Art. 5: Member States sign the JAA arrangements before 1 January 1992. -/
def jaaSignatureLimit : Date := ⟨1992, 1, 1⟩

/-- Art. 5: a signature is timely if it is made before 1 January 1992 (Assumption 7). -/
def art5Timely (signed : Date) : Bool := decide (signed < jaaSignatureLimit)

/-- Annex I: the Arrangements on Joint Aviation Requirements were concluded in Cyprus on
    11 September 1990. -/
def arrangementsConcluded : Date := ⟨1990, 9, 11⟩

/-- Art. 8a(1): EASA concludes its scientific and medical evaluation of Subpart Q (and, where
    relevant, Subpart O) of Annex III by 16 January 2009. -/
def easaEvaluationDeadline : Date := ⟨2009, 1, 16⟩

/-- Art. 70 of Regulation 216/2008: its Arts. 5 to 10 apply at the latest on 8 April 2012, the
    date of the consolidated version of this Regulation without Annex III. -/
def reg216LatestApplication : Date := ⟨2012, 4, 8⟩

/-- Art. 10 of Regulation 965/2012: published on 25 October 2012 (OJ L 296). -/
def reg965Published : Date := ⟨2012, 10, 25⟩

/-- Art. 10 of Regulation 965/2012: in force on the third day following publication and
    applicable from 28 October 2012 (the date from which Annex III of this Regulation is replaced,
    Art. 69(3) of Regulation 216/2008). -/
def reg965Application : Date := ⟨2012, 10, 28⟩

/-- Art. 10 of Regulation 965/2012: the application date is the third day after publication. -/
theorem reg965_third_day : reg965Published.addDays 3 = reg965Application := by decide

/-- Art. 7(1) of Regulation 965/2012: AOCs issued under this Regulation are deemed valid, but
    must be replaced no later than 28 October 2014. -/
def aocReplacementDeadline : Date := ⟨2014, 10, 28⟩

/-- Art. 2 of Regulation 83/2014: Subpart FTL applies from 18 February 2016, replacing Subpart Q
    of Annex III except for the operations kept under it. -/
def reg83Application : Date := ⟨2016, 2, 18⟩

/-- Helper for Art. 8a and Art. 3(1): the transitional dates are in chronological order. -/
theorem dates_ordered :
    inForce < easaEvaluationDeadline ∧ easaEvaluationDeadline < reg216LatestApplication ∧
    reg216LatestApplication < reg965Application ∧ reg965Application < aocReplacementDeadline ∧
    aocReplacementDeadline < reg83Application := by decide

/-- Art. 5: a signature on 1 January 1992 is late. -/
theorem art5_new_year_late : art5Timely ⟨1992, 1, 1⟩ = false := by decide

/-! ## Annexes in the consolidated text -/

/-- Annexes I to III of the Regulation. -/
inductive Annex where
  /-- Annex I: the JAA Arrangements. -/
  | i
  /-- Annex II: the JAR codes, deleted by Regulation 1592/2002. -/
  | ii
  /-- Annex III: EU-OPS, deleted by Regulation 216/2008. -/
  | iii
  deriving DecidableEq, Repr

/-- Annexes I to III: only Annex I remains in the consolidated text 01991R3922-20120408. -/
def Annex.inConsolidatedText : Annex → Bool
  | .i => true
  | .ii | .iii => false

/-- Annex III: deleted, yet still applied by reference (Art. 6(1)(a) of 965/2012 and Art. 8(2) of
    965/2012 as replaced by Regulation 83/2014). -/
theorem annexIII_deleted : Annex.inConsolidatedText .iii = false := rfl

/-! ## Art. 1 and Art. 2: scope and definitions -/

/-- Art. 2(a): the kinds of person who may be an operator. -/
inductive OperatorKind where
  /-- Art. 2(a): natural person residing in a Member State. -/
  | naturalPersonResident
  /-- Art. 2(a): legal person established in a Member State. -/
  | legalPersonEstablished
  /-- Art. 2(a): Community air carrier as defined in Community legislation. -/
  | communityAirCarrier
  /-- Art. 2(a): anyone else (for instance a carrier established only in a third country). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(a): an operator using aircraft. -/
structure Operator where
  /-- Art. 2(a): kind of person. -/
  kind : OperatorKind
  /-- Art. 2(a): uses aircraft in accordance with the regulations of that Member State. -/
  usesAircraftUnderNationalRules : Bool := true
  deriving Repr

/-- Art. 2(a): definition of operator. -/
def Operator.isOperator (o : Operator) : Bool :=
  match o.kind with
  | .naturalPersonResident | .legalPersonEstablished => o.usesAircraftUnderNationalRules
  | .communityAirCarrier => true
  | .other => false

/-- Art. 1(2): an aircraft operation. -/
structure Operation where
  /-- Art. 1(2): the operator. -/
  operator : Operator
  /-- Art. 1(2): registered in a Member State (`false`: in a third country). -/
  registeredInMemberState : Bool := true
  /-- Art. 1(4): the operation is at Gibraltar airport. -/
  atGibraltar : Bool := false
  deriving Repr

/-- Art. 1(2) and (4): the harmonised requirements apply to aircraft operated by an operator,
    wherever registered, except at Gibraltar airport while application there is suspended. -/
def applies (gibraltarArrangementsOperative : Bool) (op : Operation) : Bool :=
  op.operator.isOperator && (!op.atGibraltar || gibraltarArrangementsOperative)

/-- Art. 1(2): the State of registration does not matter. -/
theorem applies_registration_irrelevant (g : Bool) (op : Operation) (r : Bool) :
    applies g { op with registeredInMemberState := r } = applies g op := rfl

/-- Art. 1(4): no application at Gibraltar airport while the arrangements are not operative. -/
theorem gibraltar_suspended (op : Operation) (h : op.atGibraltar = true) :
    applies false op = false := by
  simp [applies, h]

/-- Art. 2(a): an operator not resident or established in a Member State and not a Community air
    carrier is outside the definition. -/
theorem other_not_operator (o : Operator) (h : o.kind = .other) : o.isOperator = false := by
  simp [Operator.isOperator, h]

/-- Art. 2(b) to (d): items of civil aviation. -/
inductive Item where
  /-- Art. 2(b): civil aircraft. -/
  | aircraft
  /-- Art. 2(b): engine. -/
  | engine
  /-- Art. 2(b): propeller. -/
  | propeller
  /-- Art. 2(c): appliance, not part of an airframe, engine or propeller. -/
  | appliance
  /-- Art. 2(d): component, a material, part or sub-assembly not covered by (b) or (c). -/
  | component
  deriving DecidableEq, Repr

/-- Art. 2(b): a product is a civil aircraft, engine, propeller or appliance. -/
def Item.isProduct : Item → Bool
  | .component => false
  | _ => true

/-- Art. 2(d): a component is by definition not a product. -/
theorem component_not_product : Item.isProduct .component = false := rfl

/-- Art. 2(e): the two acts of certification. -/
structure Certification where
  /-- Art. 2(e)(i): technical findings, compliance checked. -/
  technicalFindings : Bool
  /-- Art. 2(e)(ii): legal findings, certificate, licence, approval or other document issued. -/
  legalFindings : Bool
  /-- Art. 7: granted pursuant to this Regulation by a Member State or a body acting on its
      behalf. -/
  grantedUnderRegulation : Bool := true
  /-- Art. 7: the holder is concerned with maintenance of products or operation of aircraft. -/
  maintenanceOrOperation : Bool := true
  deriving Repr

/-- Art. 2(e): certification comprises both acts. -/
def Certification.complete (c : Certification) : Bool := c.technicalFindings && c.legalFindings

/-- Art. 7: other Member States must recognise a complete certification granted under this
    Regulation to bodies or persons concerned with maintenance or operation. -/
def Certification.mustBeRecognised (c : Certification) : Bool :=
  c.complete && c.grantedUnderRegulation && c.maintenanceOrOperation

/-- Art. 2(e) and Art. 7: technical findings alone are not recognised. -/
theorem technical_only_not_recognised (c : Certification) (h : c.legalFindings = false) :
    c.mustBeRecognised = false := by
  simp [Certification.mustBeRecognised, Certification.complete, h]

/-- Art. 6: aircraft operated under an authorisation of a Member State that complies with the
    common requirements may be operated in other Member States without further requirements. -/
def art6MayOperateElsewhere (authorisedByMemberState compliesWithCommonRules : Bool) : Bool :=
  authorisedByMemberState && compliesWithCommonRules

/-! ## Art. 3, Art. 4 and the flight time rules that survive -/

/-- Art. 3(1): kinds of aircraft (Annex III covers commercial transportation by aeroplane). -/
inductive AircraftKind where
  /-- Art. 3(1): aeroplane. -/
  | aeroplane
  /-- Art. 4(2): helicopter, outside Annex III. -/
  | helicopter
  deriving DecidableEq, Repr

/-- Art. 3(1) and Art. 2(6) and Art. 8 of Regulation 965/2012: a flight operation for the flight
    time rules. -/
structure FlightOperation where
  /-- Art. 3(1): aircraft kind. -/
  aircraft : AircraftKind := .aeroplane
  /-- Art. 3(1): commercial air transport. -/
  commercialAirTransport : Bool := true
  /-- Art. 2(6) of 965/2012: scheduled operation. -/
  scheduled : Bool := true
  /-- Art. 2(6) of 965/2012: on demand operation. -/
  onDemand : Bool := false
  /-- Art. 2(6) of 965/2012: maximum operational passenger seating configuration. -/
  mopsc : Nat
  /-- Art. 8(2) of 965/2012: emergency medical service. -/
  emergencyMedicalService : Bool := false
  /-- Art. 8(2) of 965/2012: single pilot operation. -/
  singlePilot : Bool := false
  deriving Repr

/-- Art. 2(6) of Regulation 965/2012 (inserted by Regulation 83/2014): air taxi operation, a
    non-scheduled on demand CAT operation with an aeroplane of MOPSC 19 or less. -/
def FlightOperation.airTaxi (o : FlightOperation) : Bool :=
  o.aircraft == .aeroplane && o.commercialAirTransport && !o.scheduled && o.onDemand &&
    decide (o.mopsc ≤ 19)

/-- Art. 8(2) of Regulation 965/2012: the aeroplane CAT operations kept under Art. 8(4) and
    Subpart Q of Annex III of this Regulation: air taxi, emergency medical service, single pilot. -/
def FlightOperation.keptUnderSubpartQ (o : FlightOperation) : Bool :=
  o.aircraft == .aeroplane && o.commercialAirTransport &&
    (o.airTaxi || o.emergencyMedicalService || o.singlePilot)

/-- Art. 2(6) of Regulation 965/2012: an air taxi has at most 19 passenger seats. -/
theorem airTaxi_mopsc (o : FlightOperation) (h : o.airTaxi = true) : o.mopsc ≤ 19 := by
  simp only [FlightOperation.airTaxi, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Art. 2(6) of Regulation 965/2012: a scheduled flight is never an air taxi, whatever its
    seating. -/
theorem scheduled_not_airTaxi (o : FlightOperation) (h : o.scheduled = true) :
    o.airTaxi = false := by
  simp [FlightOperation.airTaxi, h]

/-- Art. 3(1), Art. 4(2) and Art. 8 of Regulation 965/2012: the flight time rules that govern
    an operation. -/
inductive FTLRules where
  /-- Art. 8(4) and Subpart Q of Annex III of this Regulation. -/
  | subpartQ
  /-- Art. 8(1) of 965/2012: Subpart FTL of its Annex III. -/
  | subpartFTL
  /-- Art. 4(2) and Art. 8(3) of 965/2012: national requirements (helicopters). -/
  | national
  /-- Art. 139(3) of Regulation 2018/1139: new rules under its Art. 32(1)(a), this Regulation
      repealed. -/
  | rules2018_1139
  /-- Art. 3(1): not commercial air transport, outside these rules (Assumption 2). -/
  | outsideCAT
  deriving DecidableEq, Repr

/-- Art. 3(1) and Art. 4(2), with Art. 8 of Regulation 965/2012 (as replaced by Regulation
    83/2014) and Art. 139(3) of Regulation 2018/1139: the flight time rules on date `d`.
    `ftl1139` is the date of application of the rules under Art. 32(1)(a) of 2018/1139, if any.
    Dates before 28 October 2012 are not modelled (Assumption 1). -/
def ftlRules (ftl1139 : Option Date) (o : FlightOperation) (d : Date) : Option FTLRules :=
  if d < reg965Application then none
  else if !o.commercialAirTransport then some .outsideCAT
  else match o.aircraft with
    | .helicopter => some .national
    | .aeroplane =>
      if d < reg83Application then some .subpartQ
      else if !o.keptUnderSubpartQ then some .subpartFTL
      else if EuLaw.Transport.EASA.reg3922Repealed ftl1139 d then some .rules2018_1139
      else some .subpartQ

/-- Art. 4(2): helicopter CAT stays under national requirements. -/
theorem helicopter_national (f : Option Date) (o : FlightOperation) (d : Date)
    (hd : reg965Application ≤ d) (hc : o.commercialAirTransport = true)
    (hh : o.aircraft = .helicopter) : ftlRules f o d = some .national := by
  have : ¬ d < reg965Application := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hd)
  simp [ftlRules, this, hc, hh]

/-- Art. 8(4) and Subpart Q, kept by Art. 8(2) of 965/2012: an air taxi, EMS or single pilot
    aeroplane operation remains under Subpart Q while the rules of 2018/1139 do not apply. -/
theorem kept_operations_subpartQ (o : FlightOperation) (d : Date)
    (hd : reg965Application ≤ d) (ha : o.aircraft = .aeroplane)
    (hk : o.keptUnderSubpartQ = true) : ftlRules none o d = some .subpartQ := by
  have h1 : ¬ d < reg965Application := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hd)
  have hc : o.commercialAirTransport = true := by
    simp only [FlightOperation.keptUnderSubpartQ, Bool.and_eq_true] at hk
    exact hk.1.2
  simp [ftlRules, h1, hc, ha, hk, EuLaw.Transport.EASA.reg3922Repealed]

/-- Art. 2 of Regulation 83/2014: from 18 February 2016 other aeroplane CAT operations are under
    Subpart FTL. -/
theorem other_aeroplane_subpartFTL (f : Option Date) (o : FlightOperation) (d : Date)
    (hd : reg83Application ≤ d) (ha : o.aircraft = .aeroplane)
    (hc : o.commercialAirTransport = true) (hk : o.keptUnderSubpartQ = false) :
    ftlRules f o d = some .subpartFTL := by
  have h1 : ¬ d < reg965Application := fun h =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (Nat.lt_trans h (by decide)) hd)
  have h2 : ¬ d < reg83Application := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hd)
  simp [ftlRules, h1, h2, ha, hc, hk]

/-- Art. 3(1): between 28 October 2012 and 17 February 2016 every aeroplane CAT operation is
    under Subpart Q. -/
theorem aeroplane_subpartQ_before_2016 (f : Option Date) (o : FlightOperation) (d : Date)
    (h1 : reg965Application ≤ d) (h2 : d < reg83Application) (ha : o.aircraft = .aeroplane)
    (hc : o.commercialAirTransport = true) : ftlRules f o d = some .subpartQ := by
  have h1' : ¬ d < reg965Application := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h1)
  simp [ftlRules, h1', h2, ha, hc]

/-- Art. 139(3) of Regulation 2018/1139: once the new rules apply, Subpart Q is no longer the
    answer for any operation. -/
theorem no_subpartQ_after_repeal (a : Date) (o : FlightOperation) (d : Date)
    (hd : reg83Application ≤ d) (ha : a ≤ d) : ftlRules (some a) o d ≠ some .subpartQ := by
  have h1 : ¬ d < reg965Application := fun h =>
    Nat.lt_irrefl _ (Nat.lt_of_lt_of_le (Nat.lt_trans h (by decide)) hd)
  have h2 : ¬ d < reg83Application := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hd)
  have h3 : EuLaw.Transport.EASA.reg3922Repealed (some a) d = true := by
    simp [EuLaw.Transport.EASA.reg3922Repealed]; exact ha
  unfold ftlRules
  simp only [h1, h2, h3, ite_false, ite_true]
  cases o.commercialAirTransport <;> cases o.aircraft <;> cases o.keptUnderSubpartQ <;> simp

/-- Art. 3(2): references to Subpart M of Annex III read as Part-M of Regulation 2042/2003. -/
def art3_2Reading : String := "Part-M of Commission Regulation (EC) No 2042/2003"

/-! ## Art. 8(1): immediate safety measures -/

/-- Art. 8(1): a national measure reacting to a safety problem. -/
structure SafetyMeasure where
  /-- Art. 8(1), first subparagraph: the problem involves a product, person or organisation
      subject to this Regulation. -/
  subjectToRegulation : Bool := true
  /-- Art. 8(1), second subparagraph: the problem results from an inadequate level of safety of
      the common requirements or shortcomings in them. -/
  dueToCommonRules : Bool
  deriving Repr

/-- Art. 8(1): outcome of a national safety measure. -/
inductive MeasureOutcome where
  /-- Art. 8(1), first subparagraph: the measure is not prevented by Arts. 3 to 7. -/
  | stands
  /-- Art. 8(1), third subparagraph: justified, continued, and the common rules are amended
      under Art. 4 or Art. 11. -/
  | continuedAndRulesAmended
  /-- Art. 8(1), third subparagraph: not justified, the Member State revokes it. -/
  | revoked
  /-- Art. 8(1): pending the Commission decision under Art. 12(2). -/
  | pendingCommission
  /-- Art. 8(1): the problem is outside the Regulation. -/
  | outside
  deriving DecidableEq, Repr

/-- Art. 8(1), second subparagraph: the Member State must inform the Commission and the other
    Member States immediately when the problem stems from the common rules. -/
def SafetyMeasure.mustInformImmediately (m : SafetyMeasure) : Bool :=
  m.subjectToRegulation && m.dueToCommonRules

/-- Art. 8(1): outcome given the Commission decision under Art. 12(2) (`none`: not yet taken). -/
def SafetyMeasure.outcome (m : SafetyMeasure) (justified : Option Bool) : MeasureOutcome :=
  if !m.subjectToRegulation then .outside
  else if !m.dueToCommonRules then .stands
  else match justified with
    | none => .pendingCommission
    | some true => .continuedAndRulesAmended
    | some false => .revoked

/-- Art. 8(1): a measure not linked to the common rules needs no Commission decision. -/
theorem measure_stands (m : SafetyMeasure) (h1 : m.subjectToRegulation = true)
    (h2 : m.dueToCommonRules = false) (j : Option Bool) : m.outcome j = .stands := by
  simp [SafetyMeasure.outcome, h1, h2]

/-! ## Art. 8(2): exemptions -/

/-- Art. 8(2), first subparagraph: grounds for an exemption. -/
inductive ExemptionGround where
  /-- Art. 8(2): unforeseen urgent operational circumstances. -/
  | unforeseenUrgent
  /-- Art. 8(2): operational needs of a limited duration. -/
  | limitedDurationNeed
  /-- Art. 8(2): any other ground, not allowed. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(2): an exemption granted by a Member State. -/
structure Exemption where
  /-- Art. 8(2): ground. -/
  ground : ExemptionGround
  /-- Art. 8(2): date of grant. -/
  granted : Date
  /-- Art. 8(2): last day of the exemption. -/
  ends : Date
  /-- Art. 8(2), second subparagraph: granted repeatedly. -/
  repeated : Bool := false
  deriving Repr

/-- Art. 8(2), first subparagraph: the ground is admissible. -/
def Exemption.groundAllowed (e : Exemption) : Bool := e.ground != .other

/-- Art. 8(2), second subparagraph: the Commission and the other Member States are informed of
    exemptions granted repeatedly or for more than two months (Assumption 4). -/
def Exemption.mustInform (e : Exemption) : Bool :=
  e.repeated || decide (e.granted.addMonths 2 < e.ends)

/-- Art. 8(2): a longer exemption is notified whenever a shorter one is. -/
theorem mustInform_mono (e : Exemption) (later : Date) (h : e.ends ≤ later)
    (hi : e.mustInform = true) : ({ e with ends := later } : Exemption).mustInform = true := by
  simp only [Exemption.mustInform, Bool.or_eq_true, decide_eq_true_eq] at hi ⊢
  rcases hi with hi | hi
  · exact Or.inl hi
  · exact Or.inr (Nat.lt_of_lt_of_le hi h)

/-- Art. 8(2), third to fifth subparagraphs: outcome of an exemption. -/
inductive ExemptionOutcome where
  /-- Art. 8(2), first subparagraph: ground not allowed. -/
  | notAllowed
  /-- Art. 8(2): no information duty, no Commission examination. -/
  | stands
  /-- Art. 8(2), third subparagraph: complies with the safety objectives. -/
  | approved
  /-- Art. 8(2), fourth and fifth subparagraphs: safeguard measures under Art. 12a, revoked. -/
  | revokedAfterSafeguard
  /-- Art. 8(2): examination pending. -/
  | pending
  deriving DecidableEq, Repr

/-- Art. 8(2) and Art. 12a: outcome given the Commission finding (`none`: pending). -/
def Exemption.outcome (e : Exemption) (complies : Option Bool) : ExemptionOutcome :=
  if !e.groundAllowed then .notAllowed
  else if !e.mustInform then .stands
  else match complies with
    | none => .pending
    | some true => .approved
    | some false => .revokedAfterSafeguard

/-- Art. 8(2): a short, single exemption is never examined by the Commission. -/
theorem short_exemption_stands (e : Exemption) (hg : e.groundAllowed = true)
    (hi : e.mustInform = false) (c : Option Bool) : e.outcome c = .stands := by
  simp [Exemption.outcome, hg, hi]

/-! ## Art. 8(3): approval of equivalent means -/

/-- Art. 8(3): a proposed approval derogating from Annex III. -/
structure EquivalentApproval where
  /-- Art. 8(3): an equivalent level of safety is achieved by other means. -/
  equivalentSafety : Bool
  /-- Art. 8(3): no discrimination on grounds of the nationality of the applicants. -/
  nondiscriminatory : Bool := true
  /-- Art. 8(3): the need not to distort competition is respected. -/
  noDistortion : Bool := true
  /-- Art. 8(3), second subparagraph: date of notification to the Commission. -/
  notified : Option Date
  deriving Repr

/-- Art. 8(3), third subparagraph: the Commission initiates the Art. 12(2) procedure within three
    months following notification. -/
def initiationDeadline (notified : Date) : Date := notified.addMonths 3

/-- Art. 8(3): the substantive conditions and the notification are met. -/
def EquivalentApproval.eligible (a : EquivalentApproval) : Bool :=
  a.equivalentSafety && a.nondiscriminatory && a.noDistortion && a.notified.isSome

/-- Art. 8(3): the Member State may grant the approval after a positive Commission decision
    (Assumption 5); every Member State may then apply the measure, with Arts. 6 and 7. -/
def EquivalentApproval.mayGrant (a : EquivalentApproval) (decision : Option Bool) : Bool :=
  a.eligible && decision == some true

/-- Art. 8(3): no approval without notification. -/
theorem no_grant_without_notification (a : EquivalentApproval) (h : a.notified = none)
    (d : Option Bool) : a.mayGrant d = false := by
  simp [EquivalentApproval.mayGrant, EquivalentApproval.eligible, h]

/-- Art. 8(3): the initiation deadline is after the notification. -/
theorem notified_le_initiationDeadline (n : Date) (hn : n.Valid) : n ≤ initiationDeadline n :=
  Date.toDays_le_addMonths hn 3

/-! ## Art. 8(4): national flight time provisions -/

/-- Art. 8(4): the points of Subpart Q of Annex III open to national provisions. -/
inductive SubpartQPoint where
  /-- Art. 8(4): OPS 1.1105 point 6. -/
  | ops1105_6
  /-- Art. 8(4): OPS 1.1110 point 1.3. -/
  | ops1110_1_3
  /-- Art. 8(4): OPS 1.1110 point 1.4.1. -/
  | ops1110_1_4_1
  /-- Art. 8(4): OPS 1.1115. -/
  | ops1115
  /-- Art. 8(4): OPS 1.1125 point 2.1. -/
  | ops1125_2_1
  /-- Art. 8(4): any other provision of Subpart Q. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(4), first subparagraph: the five listed points. -/
def SubpartQPoint.listed : SubpartQPoint → Bool
  | .other => false
  | _ => true

/-- Art. 8(4): a national provision on a point of Subpart Q. -/
structure NationalFTLProvision where
  /-- Art. 8(4): the point concerned. -/
  point : SubpartQPoint
  /-- Art. 8(4), third subparagraph: derogating from the OPS 1 provision. -/
  derogating : Bool
  /-- Art. 8(4), third subparagraph: adopted after the date of application of Annex III. -/
  adoptedAfterAnnexIII : Bool
  deriving Repr

/-- Art. 8(4), third subparagraph: a Commission decision under Art. 12(2) is required. -/
def NationalFTLProvision.needsDecision (p : NationalFTLProvision) : Bool :=
  p.derogating && p.adoptedAfterAnnexIII

/-- Art. 8(4): the provision may apply (Assumption 6). `communityRules` is whether Community rules
    based on scientific knowledge and best practices are established; `decision` the Commission
    decision. -/
def NationalFTLProvision.permitted (p : NationalFTLProvision) (communityRules : Bool)
    (decision : Option Bool) : Bool :=
  p.point.listed && !communityRules && (!p.needsDecision || decision == some true)

/-- Art. 8(4), second subparagraph: the Member State informs the Commission of the provisions it
    maintains. -/
def NationalFTLProvision.mustInform (p : NationalFTLProvision) : Bool := p.point.listed

/-- Art. 8(4): no national provision on an unlisted point. -/
theorem unlisted_not_permitted (p : NationalFTLProvision) (h : p.point = .other) (c : Bool)
    (d : Option Bool) : p.permitted c d = false := by
  simp [NationalFTLProvision.permitted, h, SubpartQPoint.listed]

/-- Art. 8(4): once Community rules are established the derogation ends. -/
theorem ends_with_community_rules (p : NationalFTLProvision) (d : Option Bool) :
    p.permitted true d = false := by
  simp [NationalFTLProvision.permitted]

/-! ## Arts. 11, 12 and 12a: procedures -/

/-- Arts. 11, 12 and 12a: the committee procedures referred to. -/
inductive Procedure where
  /-- Art. 12(2): Arts. 5 and 7 of Decision 1999/468/EC (regulatory procedure). -/
  | regulatory
  /-- Art. 12(3): Art. 5a(1) to (4) of Decision 1999/468/EC (regulatory procedure with
      scrutiny). -/
  | scrutiny
  /-- Art. 12(4): Art. 5a(1), (2), (4) and (6) (urgency). -/
  | urgency
  /-- Art. 12a: Art. 6 of Decision 1999/468/EC (safeguard procedure). -/
  | safeguard
  deriving DecidableEq, Repr

/-- Arts. 8 and 11: the decisions taken under these procedures. -/
inductive Decision where
  /-- Art. 8(1): continued application of a national safety measure. -/
  | art8_1
  /-- Art. 8(2): safeguard measures on exemptions. -/
  | art8_2
  /-- Art. 8(3): equivalent means approval. -/
  | art8_3
  /-- Art. 8(4): derogating national flight time provisions. -/
  | art8_4
  /-- Art. 11(1): amendments to Annex III for scientific and technical progress. -/
  | art11_1 (urgent : Bool)
  /-- Art. 11(2): national variants. -/
  | art11_2
  deriving DecidableEq, Repr

/-- Arts. 8, 11 and 12a: the procedure for each decision. -/
def Decision.procedure : Decision → Procedure
  | .art8_1 | .art8_3 | .art8_4 => .regulatory
  | .art8_2 => .safeguard
  | .art11_1 true => .urgency
  | .art11_1 false | .art11_2 => .scrutiny

/-- Art. 12(2): the period of Art. 5(6) of Decision 1999/468/EC, in months. -/
def art12_2PeriodMonths : Nat := 3

/-- Art. 12a, third paragraph: the period of Art. 6(b) of Decision 1999/468/EC, in months. -/
def art12aPeriodMonths : Nat := 3

/-- Art. 12a, fourth paragraph: the Council may take a different decision within three months of
    the referral. -/
def councilDeadline (referral : Date) : Date := referral.addMonths 3

/-- Art. 12a, second paragraph: the Committee is consulted before a safeguard decision. -/
def Procedure.committeeConsulted : Procedure → Bool
  | _ => true

/-- Art. 8(2) and Art. 12a: exemption safeguards follow the safeguard procedure. -/
theorem exemption_safeguard : Decision.procedure .art8_2 = .safeguard := rfl

end EuLaw.Transport.AviationHarmonisation
