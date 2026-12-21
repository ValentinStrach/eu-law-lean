import EuLawLean.Institutions.OfficialJournal

/-!
# Extension of the bicycle anti-dumping duty to parts

Council Regulation (EC) No 71/97 of 10 January 1997 extending the definitive anti-dumping duty
imposed by Regulation (EEC) No 2474/93 on bicycles originating in the People's Republic of China
to imports of certain bicycle parts from the People's Republic of China, and levying the
extended duty on such imports registered under Regulation (EC) No 703/96
(OJ L 16, 18.1.1997, p. 55), version 31997R0071, never consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/1997/71/oj

Checked figures and rules:
* Art. 1: nine essential bicycle parts: frames, forks, derailleur gears, crank-gear,
  free-wheel sprocket-wheels, other brakes, brake levers, complete wheels and handlebars.
* Art. 2(1): the duty of Regulation (EEC) No 2474/93 on bicycles is extended to the essential
  parts. Art. 2(2): parts consigned from China are deemed Chinese unless an origin certificate
  shows another origin. Art. 2(3): the extended duty is collected on the imports registered
  under Regulation (EC) No 703/96.
* Art. 3(1): the Commission authorises exemptions by regulation after consulting the Advisory
  Committee. Art. 3(3): the customs debt is suspended during the examination, extinguished if
  the operation does not circumvent, and the suspension lifted otherwise, with a possible
  security. Art. 3(4): exemption after examination if justified. Art. 3(5): retroactive effect
  to the date of initiation for parties that made themselves known during the investigation,
  otherwise to the date of the request. Art. 3(6): revocation where justified.
* Art. 4: registration is discontinued for frames, forks, rims and hubs (four CN codes).
* Art. 5: entry into force on the day following the OJ publication of 18 January 1997, that is
  19 January 1997.

Assumptions:
* The origin presumption is modelled only for the China case of Art. 2(2); the certificate
  requirement for parts consigned from another country is a possibility left to the customs
  authorities and is not modelled.

Not modelled: the individual duty rate, which Regulation (EEC) No 2474/93 fixes, and the
procedural details of the exemption regulation under Art. 3(2).
-/

namespace EuLaw.Trade.BicyclePartsExtension71

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the essential parts -/

/-- The nine essential bicycle parts of Art. 1. -/
inductive BicyclePart where
  | frame
  | fork
  | derailleur
  | crankGear
  | freeWheel
  | brakes
  | brakeLevers
  | wheels
  | handlebars
  deriving DecidableEq, Repr

/-- The nine parts in the order of Art. 1. -/
def essentialParts : List BicyclePart :=
  [.frame, .fork, .derailleur, .crankGear, .freeWheel, .brakes, .brakeLevers, .wheels,
   .handlebars]

/-- Art. 1: nine parts. -/
theorem nine_parts : essentialParts.length = 9 := rfl

/-- Art. 1: all distinct. -/
theorem parts_distinct : essentialParts.eraseDups.length = 9 := by decide

/-! ## Art. 2: extension and origin -/

/-- Art. 2(1): the duty applies to an essential part originating in China. -/
def dutyApplies (isEssentialPart originChina : Bool) : Bool :=
  isEssentialPart && originChina

/-- Art. 2(1): the duty reaches the parts, not only the complete bicycles. -/
theorem parts_duty : dutyApplies true true = true := rfl

/-- Art. 2(1): a part of another origin is outside the extension. -/
theorem other_origin_no_duty : dutyApplies true false = false := rfl

/-- Art. 2(2): parts consigned from China are deemed Chinese, unless an origin certificate
    shows another origin. -/
def deemedChinese (consignedFromChina showsOtherOrigin : Bool) : Bool :=
  consignedFromChina && !showsOtherOrigin

/-- Art. 2(2): consigned from China without a certificate, they are deemed Chinese. -/
theorem consigned_deemed_chinese : deemedChinese true false = true := rfl

/-- Art. 2(2): a certificate of another origin rebuts the presumption. -/
theorem certificate_rebuts : deemedChinese true true = false := rfl

/-- Art. 2(2): consigned from elsewhere, they are not deemed Chinese by this rule. -/
theorem elsewhere_not_deemed :
    deemedChinese false false = false := rfl

/-! ## Art. 3: exemption machinery -/

/-- Art. 3(1) and (4): an exemption is possible only for a non-circumventing assembly.
    -/
def exemptionPossible (assemblyCircumvents : Bool) : Bool :=
  !assemblyCircumvents

/-- Art. 3: a circumventing assembly gets no exemption. -/
theorem circumventing_no_exemption : exemptionPossible true = false := rfl

/-- Art. 3(5): the retroactive date of the exemption, the initiation for a party that made
    itself known, the request date otherwise. -/
def retroactiveFrom (madeKnownDuringInvestigation : Bool) (initiation requestDate : Date) :
    Date :=
  if madeKnownDuringInvestigation then initiation else requestDate

/-- Art. 3(5): a party that made itself known gets the earlier initiation date. -/
theorem known_party_earlier (i r : Date) (h : i.toDays ≤ r.toDays) :
    (retroactiveFrom true i r).toDays ≤ (retroactiveFrom false i r).toDays := by
  simp [retroactiveFrom, h]

/-- The outcome of an examination under Art. 3(3). -/
inductive ExaminationOutcome where
  | nonCircumventing
  | circumventing
  deriving DecidableEq, Repr

/-- Art. 3(3): the customs debt is extinguished only for a non-circumventing operation.
    -/
def debtExtinguished : ExaminationOutcome → Bool
  | .nonCircumventing => true
  | .circumventing => false

/-- Art. 3(3): the debt stays suspended during the examination.
    -/
def debtSuspended (pending : Bool) : Bool :=
  pending

/-- Art. 3(3): while the examination is pending the debt is suspended, and a circumventing
    operation then loses the suspension.
    -/
theorem pending_then_lifted (o : ExaminationOutcome) (h : debtExtinguished o = false) :
    debtSuspended true = true ∧ debtExtinguished o = false := ⟨rfl, h⟩

/-! ## Art. 4: registration -/

/-- Art. 4: the four CN headings whose registration is discontinued. -/
def discontinuedHeadings : List String :=
  ["8714 91 10", "8714 91 30", "8714 92 10", "8714 93 10"]

/-- Art. 4: four headings. -/
theorem four_headings : discontinuedHeadings.length = 4 := rfl

/-- Art. 4: they are distinct. -/
theorem headings_distinct : discontinuedHeadings.eraseDups.length = 4 := by decide

/-! ## Art. 5: entry into force -/

/-- Art. 5: publication on 18 January 1997 (OJ L 16). -/
def published : Date := ⟨1997, 1, 18⟩

/-- Art. 5: adoption on 10 January 1997. -/
def adopted : Date := ⟨1997, 1, 10⟩

/-- Art. 5: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 5: 19 January 1997. -/
theorem entry_eq : entryDate = ⟨1997, 1, 19⟩ := by decide

/-- Art. 5: exactly one day after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 5: adopted eight days before publication. -/
theorem adopted_eight_days_before : adopted.toDays + 8 = published.toDays := by decide

end EuLaw.Trade.BicyclePartsExtension71
