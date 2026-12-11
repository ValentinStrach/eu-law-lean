import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Citizenship.FamilyMembers
import EuLawLean.Migration.LongTermResidents

/-!
# Directive 2001/40/EC: mutual recognition of expulsion decisions

Council Directive 2001/40/EC of 28 May 2001 on the mutual recognition of decisions on the
expulsion of third country nationals, OJ L 149, 2.6.2001, p. 34, ELI
<http://data.europa.eu/eli/dir/2001/40/oj>, CELEX 32001L0040.

## Version used

The Official Journal text 32001L0040. CELLAR records no amending act and no corrigendum, and the
article list in force (Arts. 1 to 10) has no deleted article.

Article 7 is implemented by Council Decision 2004/191/EC of 23 February 2004 setting out the
criteria and practical arrangements for the compensation of the financial imbalances resulting
from the application of Directive 2001/40/EC, OJ L 60, 27.2.2004, p. 55, CELEX 32004D0191, read
on CELLAR in this run. Its articles are cited below as "Decision 2004/191, Art. N"; it takes
effect on the day following its publication, 28 February 2004 (Decision 2004/191, Art. 5).

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(1): purpose: recognition of an expulsion decision issued by a competent authority of
  the issuing Member State against a third country national present in the enforcing Member
  State, without prejudice to Arts. 23 and 96 of the Schengen Convention. Art. 1(2): implemented
  under the enforcing State's legislation. Art. 1(3): not applicable to family members of Union
  citizens who have exercised their right of free movement.
* Art. 2: definitions: (a) third country national: not a national of any Member State;
  (b) expulsion decision: taken by a competent administrative authority of the issuing State;
  (c) enforcement measure.
* Art. 3(1)(a): a decision based on a serious and present threat to public order or national
  security and safety, taken on (first indent) a conviction by the issuing State for an offence
  punishable by deprivation of liberty of at least one year, or (second indent) serious grounds
  for believing that serious criminal offences were committed or solid evidence of an intention
  to commit them in a Member State. Residence permit holders: the enforcing State consults the
  issuing State and the permit-issuing State; the permit may be withdrawn if the national
  legislation of the State which issued the permit authorises it. Art. 3(1)(b): failure to comply with national rules on the
  entry or residence of aliens. Last subparagraph: in both cases the decision must not have been
  rescinded or suspended by the issuing State. Art. 3(2): human rights. Art. 3(3): without
  prejudice to the Dublin Convention and readmission agreements.
* Art. 4: remedy against any enforcement measure, under the enforcing State's legislation.
* Art. 5: data protection under Directive 95/46/EC; data files used only for the Directive's
  purposes.
* Art. 6: cooperation; the issuing State supplies the documents certifying continued
  enforceability; the enforcing State first examines that no international instrument or
  national rule conflicts with enforcement; after enforcement it informs the issuing State.
* Art. 7: compensation of financial imbalances where expulsion cannot be effected at the expense
  of the third country national(s); Council criteria "before 2 December 2002".
  Decision 2004/191, Art. 2(1): the issuing State compensates the enforcing State.
  Decision 2004/191, Art. 2(2): minimum actual costs: (a) flights up to the official IATA
  tariff, land or sea transport on the basis of a second class ticket; (b) visa and
  laissez-passer fees; (c) per diem of escorts under national law; (d) escort accommodation, at
  most two escorts per returnee unless agreed; (e) returnee accommodation, at most three months
  unless agreed; (f) emergency medical costs; plus costs agreed between the two States.
  Decision 2004/191, Art. 3(2): only decisions issued after the Decision takes effect, and not
  issued more than four years before enforcement. Decision 2004/191, Art. 3(3): requests more
  than one year after enforcement may be rejected. Decision 2004/191, Art. 3(5): reply within
  three months. Decision 2004/191, Art. 3(6): payment within three months of acceptance.
* Art. 8: transposition not later than 2 December 2002. Art. 9: entry into force on the day of
  publication (2 June 2001). Art. 10: addressed to the Member States.
* Recitals 6 to 8: the United Kingdom notified its wish to take part (recital 6); Denmark does
  not take part and is not bound, and was to decide within six months whether to transpose
  (recital 7); the rights and obligations apply to Iceland and Norway (recital 8). Ireland is not
  mentioned in the Directive. Decision 2004/191, recitals 6, 8 and 9: Denmark not bound (same
  six-month option), the United Kingdom takes part (not as regards Art. 24 of the Schengen
  Convention), Ireland does not take part and is not bound.

## Case law

* C-448/19 (11 June 2020), read in this run: under Art. 1(1) the Directive concerns the
  recognition of a decision of another Member State (para. 23), so it does "not therefore
  govern the conditions for the adoption" of an expulsion decision against a long-term resident
  (para. 24) and cannot justify a different reading of Art. 12 of Directive 2003/109
  (para. 22); operative part: Art. 12 precludes expelling a long-term resident convicted of an
  offence punishable by at least one year without examining whether he represents a genuine and
  sufficiently serious threat and without weighing the personal factors. Modelled in `c448_19`,
  reusing `EuLaw.Migration.LongTermResidents`.

## Assumptions

* Recognition is permissive: Art. 1(1) speaks of making recognition "possible", so
  `recognisable` says that the Directive covers the decision, not that the enforcing State must
  enforce it.
* Art. 2(b) is read literally: the decision must be taken by an administrative authority, so a
  judicial expulsion order is outside the definition (`administrativeAuthority`).
* The one-year threshold of Art. 3(1)(a) concerns the penalty the offence is punishable by (the
  statutory maximum), not the sentence imposed, and is measured in months (one year = 12).
* The first indent of Art. 3(1)(a) requires a conviction by the issuing State; a conviction
  elsewhere does not fall under that indent (it may still fall under the second).
* "Family members" in Art. 1(3) is not defined by the Directive. `art1_3Excluded` reads it with
  the definition of Art. 2(2) of Directive 2004/38/EC (`FamilyMembers.isFamilyMember`), a later
  act; Art. 3(2) beneficiaries of that Directive are not treated as family members.
* Long-term residents under Directive 2003/109 are not excluded: Art. 1(3) names only family
  members of mobile Union citizens.
* "Without prejudice" in Art. 3(3) is modelled as a bar: enforcement is not allowed where it
  would conflict with the Dublin Convention or a readmission agreement.
* Decision 2004/191, Art. 2(2)(a): land or sea transport is reimbursed up to the second class
  fare; the cap of two escorts in point (d) is also applied to the per diem of point (c),
  since it is stated "for the purpose of reimbursement".
* Decision 2004/191, Art. 3(2): a decision issued on the day the Decision takes effect counts
  as issued after it took effect; "four years" is counted with `Date.addMonths 48`.
* Decision 2004/191, Arts. 3(3), 3(5), 3(6): periods counted under Regulation 1182/71 (a
  Council act), from enforcement, from receipt of the request and from acceptance.
-/

namespace EuLaw.Migration.ExpulsionRecognition

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Dates (Arts. 7, 8, 9) -/

/-- Art. 9 and the OJ reference: published in OJ L 149 of 2 June 2001. -/
def published : Date := ⟨2001, 6, 2⟩

/-- Art. 9: entry into force on the day of publication. -/
def entryIntoForceDate : Date := entryIntoForce published (some .dayOfPublication)

/-- Art. 8(1): transposition "not later than 2 December 2002". -/
def transpositionDeadline : Date := ⟨2002, 12, 2⟩

/-- Art. 8(1): national measures in force on `d` are timely. -/
def transposedInTime (d : Date) : Bool := decide (d ≤ transpositionDeadline)

/-- Art. 7, second paragraph: the Council criteria were due "before 2 December 2002". -/
def art7Deadline : Date := ⟨2002, 12, 2⟩

/-- Art. 7, second paragraph: adoption on `d` is timely if strictly before the deadline. -/
def art7Timely (d : Date) : Bool := decide (d < art7Deadline)

/-- Art. 7: Council Decision 2004/191 was adopted on 23 February 2004. -/
def decisionAdopted : Date := ⟨2004, 2, 23⟩

/-- Art. 7: Decision 2004/191 was published in OJ L 60 of 27 February 2004. -/
def decisionPublished : Date := ⟨2004, 2, 27⟩

/-- Art. 7 with Decision 2004/191, Art. 5: effect on the day following publication. -/
def decisionEffective : Date := entryIntoForce decisionPublished (some .dayFollowing)

/-- Art. 9: in force on 2 June 2001. -/
theorem entryIntoForce_eq : entryIntoForceDate = ⟨2001, 6, 2⟩ := by decide

/-- Art. 7 with Decision 2004/191, Art. 5: effect on 28 February 2004. -/
theorem decisionEffective_eq : decisionEffective = ⟨2004, 2, 28⟩ := by decide

/-- Art. 7: the implementing Decision came after the deadline of 2 December 2002. -/
theorem decision_late : art7Timely decisionAdopted = false := by decide

/-- Arts. 8 and 9: the transposition deadline falls after entry into force. -/
theorem entryIntoForce_before_transposition : entryIntoForceDate < transpositionDeadline := by
  decide

/-! ## Territorial position (recitals 6 to 8, Art. 10) -/

/-- Art. 10 and recitals 6 to 8: the States whose position the recitals address. -/
inductive Participant where
  | unitedKingdom
  | ireland
  | denmark
  | iceland
  | norway
  /-- Any other Member State at adoption. -/
  | otherMemberState
  deriving DecidableEq, Repr

/-- Art. 10 and recitals 6 to 8: the position at adoption as stated in the text. -/
inductive Position where
  /-- Art. 10: an addressee of the Directive. -/
  | addressee
  /-- Recital 6: notified its wish to take part in adoption and application. -/
  | optedIn
  /-- Recital 7: not bound; to decide within six months whether to transpose. -/
  | notBoundMayTranspose
  /-- Recital 8: bound as a development of the Schengen acquis under the 1999 agreement. -/
  | schengenAssociated
  /-- The Directive says nothing about this State. -/
  | notStated
  deriving DecidableEq, Repr

/-- Recitals 6 to 8 and Art. 10: position at adoption (2001). Ireland is not mentioned. -/
def positionAtAdoption : Participant → Position
  | .unitedKingdom => .optedIn
  | .ireland => .notStated
  | .denmark => .notBoundMayTranspose
  | .iceland | .norway => .schengenAssociated
  | .otherMemberState => .addressee

/-- Art. 7 with Decision 2004/191, recitals 6 to 9: position as to the implementing Decision. -/
inductive DecisionPosition where
  | bound
  /-- Decision 2004/191, recital 8: the United Kingdom takes part, except as regards Art. 24 of
      the Schengen Convention. -/
  | boundExceptSchengenArt24
  /-- Decision 2004/191, recital 6: not bound; to decide within six months. -/
  | notBoundMayImplement
  /-- Decision 2004/191, recital 9: not taking part and not bound. -/
  | notBound
  /-- Decision 2004/191, recital 7: Schengen development, to the extent stated there. -/
  | schengenAssociated
  deriving DecidableEq, Repr

/-- Art. 7 with Decision 2004/191, recitals 6 to 9. -/
def decisionPosition : Participant → DecisionPosition
  | .unitedKingdom => .boundExceptSchengenArt24
  | .ireland => .notBound
  | .denmark => .notBoundMayImplement
  | .iceland | .norway => .schengenAssociated
  | .otherMemberState => .bound

/-- Recital 7: Denmark is not bound by the Directive. -/
theorem denmark_not_bound : positionAtAdoption .denmark ≠ .addressee ∧
    positionAtAdoption .denmark ≠ .optedIn := by decide

/-! ## Arts. 1 and 2: persons and decisions -/

/-- Art. 1(1): a Member State, by a code such as "FR". -/
abbrev MemberState := String

/-- Arts. 1(1), 1(3), 2(a) and 3(1)(a): the facts about the person concerned. -/
structure Person where
  /-- Art. 2(a): not a national of any Member State. -/
  thirdCountryNational : Bool := true
  /-- Art. 1(3): a family member of a Union citizen who has exercised free movement. -/
  familyMemberOfMobileCitizen : Bool := false
  /-- Art. 1(1): present within the territory of the enforcing Member State. -/
  presentInEnforcingState : Bool := true
  /-- Art. 3(1)(a), second subparagraph: the Member State that issued a residence permit. -/
  permitIssuer : Option MemberState := none
  deriving DecidableEq, Repr

/-- Art. 3(1): the basis of the expulsion decision. -/
inductive Basis where
  /-- Art. 3(1)(a), first indent: conviction (`byIssuingState`) for an offence punishable by
      deprivation of liberty of `maxPenaltyMonths` months. -/
  | conviction (byIssuingState : Bool) (maxPenaltyMonths : Nat)
  /-- Art. 3(1)(a), second indent: serious grounds for believing serious offences were
      committed, or solid evidence of an intention to commit them in a Member State. -/
  | seriousGrounds
  /-- Art. 3(1)(b): failure to comply with national rules on entry or residence of aliens. -/
  | entryOrResidence
  /-- Any other basis: outside Art. 3(1). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(b) and Art. 3(1): an expulsion decision of the issuing Member State. -/
structure Decision where
  basis : Basis
  /-- Art. 3(1)(a), chapeau: the decision is based on a serious and present threat to public
      order or to national security and safety. -/
  threatBased : Bool := false
  /-- Art. 2(b): taken by a competent administrative authority. -/
  administrativeAuthority : Bool := true
  /-- Art. 3(1), last subparagraph: rescinded or suspended by the issuing Member State. -/
  rescindedOrSuspended : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): the case a decision falls under. -/
inductive Case where
  /-- Art. 3(1)(a), first indent. -/
  | a1
  /-- Art. 3(1)(a), second indent. -/
  | a2
  /-- Art. 3(1)(b). -/
  | b
  deriving DecidableEq, Repr

/-- Art. 3(1)(a): point (a) cases (threat-based). -/
def Case.isA : Case → Bool
  | .a1 | .a2 => true
  | .b => false

/-! ## Art. 3(1): the grounds -/

/-- Art. 3(1)(a), first indent: "at least one year", in months. -/
def oneYearMonths : Nat := 12

/-- Art. 3(1)(a), first indent: the offence is punishable by at least one year. -/
def meetsPenaltyThreshold (maxPenaltyMonths : Nat) : Bool := decide (oneYearMonths ≤ maxPenaltyMonths)

/-- Art. 3(1)(a), first indent: a threat-based decision on a conviction by the issuing State
    for an offence punishable by at least one year. -/
def convictionQualifies (threatBased byIssuingState : Bool) (maxPenaltyMonths : Nat) : Bool :=
  threatBased && byIssuingState && meetsPenaltyThreshold maxPenaltyMonths

/-- Art. 3(1): the case the decision falls under, if any. -/
def art3Case (d : Decision) : Option Case :=
  match d.basis with
  | .conviction b m => if convictionQualifies d.threatBased b m then some .a1 else none
  | .seriousGrounds => if d.threatBased then some .a2 else none
  | .entryOrResidence => some .b
  | .other => none

/-- Arts. 1(1), 1(3), 2 and 3(1): the Directive makes recognition of the decision possible:
    issuing and enforcing States differ, the person is a third country national present in the
    enforcing State and not a family member of a mobile Union citizen, the decision is an
    administrative expulsion decision within Art. 3(1), not rescinded or suspended. -/
def recognisable (p : Person) (issuing enforcing : MemberState) (d : Decision) : Bool :=
  issuing != enforcing && p.thirdCountryNational && !p.familyMemberOfMobileCitizen &&
    p.presentInEnforcingState && d.administrativeAuthority && !d.rescindedOrSuspended &&
    (art3Case d).isSome

/-- Art. 3(1)(a), second subparagraph: the States the enforcing State must consult where the
    person holds a residence permit (the issuing State and the permit-issuing State; the
    enforcing State does not consult itself). Only in point (a) cases. -/
def toConsult (p : Person) (issuing enforcing : MemberState) (d : Decision) : List MemberState :=
  match art3Case d, p.permitIssuer with
  | some c, some s =>
    if c.isA then [issuing] ++ (if s == enforcing || s == issuing then [] else [s]) else []
  | _, _ => []

/-- Art. 3(1)(a), second subparagraph: a point (a) decision allows withdrawal of the residence
    permit if the national legislation of the permit-issuing State authorises it. -/
def permitWithdrawalAllowed (d : Decision) (permitStateLawAuthorises : Bool) : Bool :=
  ((art3Case d).map Case.isA).getD false && permitStateLawAuthorises

/-- Art. 1(3), read with Art. 2(2) of Directive 2004/38 (see Assumptions): the relative of a
    Union citizen who has exercised free movement is excluded. -/
def art1_3Excluded (relative : EuLaw.Citizenship.FamilyMembers.Person) (citizenMoved : Bool) :
    Bool :=
  citizenMoved && EuLaw.Citizenship.FamilyMembers.isFamilyMember relative

/-! ## Arts. 1(2), 3(2), 3(3), 4, 5, 6: enforcement -/

/-- Art. 1(2) and Art. 4: implementation, and the remedy, follow the enforcing State's law. -/
def governingLaw (_issuing enforcing : MemberState) : MemberState := enforcing

/-- Arts. 3(2), 3(3), 4 and 6: the facts of the enforcement procedure. -/
structure Procedure where
  /-- Art. 6, second paragraph: the issuing State supplied the documents certifying the
      continued enforceability of the decision. -/
  enforceabilityCertified : Bool := true
  /-- Art. 6, third paragraph: the enforcing State's prior examination found no conflict with
      international instruments or applicable national rules. -/
  noConflictFound : Bool := true
  /-- Art. 3(2): human rights and fundamental freedoms are respected. -/
  humanRightsRespected : Bool := true
  /-- Art. 3(3): enforcement would conflict with the Dublin Convention or a readmission
      agreement between Member States. -/
  dublinOrReadmissionConflict : Bool := false
  /-- Art. 4: a remedy is available under the enforcing State's legislation. -/
  remedyAvailable : Bool := true
  deriving DecidableEq, Repr

/-- Arts. 1, 3, 4 and 6: the enforcing State may take an enforcement measure (Art. 2(c)). -/
def enforcementAllowed (p : Person) (issuing enforcing : MemberState) (d : Decision)
    (pr : Procedure) : Bool :=
  recognisable p issuing enforcing d && pr.enforceabilityCertified && pr.noConflictFound &&
    pr.humanRightsRespected && !pr.dublinOrReadmissionConflict && pr.remedyAvailable

/-- Art. 6, third and fourth paragraphs: the dates of the examination, the enforcement and the
    information to the issuing State. -/
structure Timeline where
  examined : Date
  enforced : Date
  informed : Option Date
  deriving DecidableEq, Repr

/-- Art. 6: examination first, information after enforcement. -/
def Timeline.inOrder (t : Timeline) : Bool :=
  decide (t.examined ≤ t.enforced) &&
    (match t.informed with
     | some i => decide (t.enforced ≤ i)
     | none => false)

/-- Art. 5: the purposes for which personal data files are used. -/
inductive DataPurpose where
  /-- The purposes laid down in the Directive. -/
  | directive
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 5, second paragraph: data files only for the Directive's purposes. -/
def dataUseAllowed : DataPurpose → Bool
  | .directive => true
  | .other => false

/-! ## Art. 7 and Decision 2004/191: compensation -/

/-- Art. 7 and Decision 2004/191, Art. 2(1): the issuing State compensates the enforcing State
    where expulsion cannot be effected at the expense of the third country national(s). -/
def compensationDue (atExpenseOfNational : Bool) : Bool := !atExpenseOfNational

/-- Art. 7 with Decision 2004/191, Art. 2(2): the costs claimed, amounts in cents. -/
structure Costs where
  /-- Decision 2004/191, Art. 2(2)(a): actual flight costs. -/
  flightActual : Nat := 0
  /-- Decision 2004/191, Art. 2(2)(a): official IATA tariff at the time of enforcement. -/
  flightIATA : Nat := 0
  /-- Decision 2004/191, Art. 2(2)(a): actual land or sea transport costs. -/
  surfaceActual : Nat := 0
  /-- Decision 2004/191, Art. 2(2)(a): second class train or boat fare for the distance. -/
  surfaceSecondClass : Nat := 0
  /-- Decision 2004/191, Art. 2(2)(b): visa fees and return travel documents. -/
  administrative : Nat := 0
  /-- Decision 2004/191, Art. 2(2)(c): per diem per escort under national law or practice. -/
  perDiemPerEscort : Nat := 0
  /-- Decision 2004/191, Art. 2(2)(d): accommodation per escort. -/
  accommodationPerEscort : Nat := 0
  /-- Decision 2004/191, Art. 2(2)(d): number of escorts. -/
  escorts : Nat := 0
  /-- Decision 2004/191, Art. 2(2)(d): more escorts agreed with the issuing State. -/
  moreEscortsAgreed : Bool := false
  /-- Decision 2004/191, Art. 2(2)(e): daily accommodation cost of the returnee. -/
  returneeDailyRate : Nat := 0
  /-- Decision 2004/191, Art. 2(2)(e): first day of the stay. -/
  stayStart : Date := ⟨2026, 1, 1⟩
  /-- Decision 2004/191, Art. 2(2)(e): day the stay ended. -/
  stayEnd : Date := ⟨2026, 1, 1⟩
  /-- Decision 2004/191, Art. 2(2)(e): a stay beyond three months agreed. -/
  longerStayAgreed : Bool := false
  /-- Decision 2004/191, Art. 2(2)(f): emergency medical costs. -/
  medical : Nat := 0
  /-- Decision 2004/191, Art. 2(2), last subparagraph: costs agreed beyond the above. -/
  agreedAdditional : Nat := 0
  deriving DecidableEq, Repr

/-- Decision 2004/191, Art. 2(2)(c) and (d): escorts counted (two unless more agreed). -/
def escortsCounted (c : Costs) : Nat :=
  if c.moreEscortsAgreed then c.escorts else min c.escorts 2

/-- Decision 2004/191, Art. 2(2)(e): days of the returnee's stay. -/
def stayDays (c : Costs) : Nat := c.stayEnd.toDays - c.stayStart.toDays

/-- Decision 2004/191, Art. 2(2)(e): the three-month maximum, in days from the start. -/
def stayCapDays (start : Date) : Nat := (start.addMonths 3).toDays - start.toDays

/-- Decision 2004/191, Art. 2(2)(e): days reimbursed. -/
def returneeDaysCounted (c : Costs) : Nat :=
  if c.longerStayAgreed then stayDays c else min (stayDays c) (stayCapDays c.stayStart)

/-- Art. 7 with Decision 2004/191, Art. 2(2): the reimbursable amount, in cents. -/
def reimbursable (c : Costs) : Nat :=
  min c.flightActual c.flightIATA + min c.surfaceActual c.surfaceSecondClass + c.administrative +
    escortsCounted c * (c.perDiemPerEscort + c.accommodationPerEscort) +
    returneeDaysCounted c * c.returneeDailyRate + c.medical + c.agreedAdditional

/-- Helper for Art. 7 (Decision 2004/191, Art. 2(2)): the actual costs incurred, in cents. -/
def actualTotal (c : Costs) : Nat :=
  c.flightActual + c.surfaceActual + c.administrative +
    c.escorts * (c.perDiemPerEscort + c.accommodationPerEscort) +
    stayDays c * c.returneeDailyRate + c.medical

/-- Art. 7 with Decision 2004/191, Art. 3(2): the expulsion decision was issued after the
    Decision took effect and not more than four years before enforcement. -/
def claimAdmissible (issued enforced : Date) : Bool :=
  decide (decisionEffective ≤ issued) && decide (enforced ≤ issued.addMonths 48)

/-- Art. 7 with Decision 2004/191, Art. 3(3): the one-year period from enforcement. -/
def requestPeriodEnd (hol : List Date) (enforced : Date) : Nat :=
  periodEnd hol enforced (.years 1)

/-- Art. 7 with Decision 2004/191, Art. 3(3): a late request may (not must) be rejected. -/
def mayReject (hol : List Date) (enforced request : Date) : Bool :=
  decide (requestPeriodEnd hol enforced < request.toDays)

/-- Art. 7 with Decision 2004/191, Art. 3(5): reply within three months of receipt. -/
def replyDeadline (hol : List Date) (received : Date) : Date :=
  periodEndDate hol received (.months 3)

/-- Art. 7 with Decision 2004/191, Art. 3(6): payment within three months of acceptance. -/
def paymentDeadline (hol : List Date) (accepted : Date) : Date :=
  periodEndDate hol accepted (.months 3)

/-! ## Theorems: Art. 3(1) -/

/-- Art. 3(1)(a), first indent: the one-year threshold is monotone in the penalty. -/
theorem meetsPenaltyThreshold_mono {m m' : Nat} (h : m ≤ m')
    (hm : meetsPenaltyThreshold m = true) : meetsPenaltyThreshold m' = true := by
  unfold meetsPenaltyThreshold oneYearMonths at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Art. 3(1)(a), first indent: exactly one year qualifies, eleven months do not. -/
theorem threshold_boundary : meetsPenaltyThreshold 12 = true ∧ meetsPenaltyThreshold 11 = false :=
  by decide

/-- Art. 3(1)(a), first indent: the threshold, stated over `Nat`. -/
theorem meetsPenaltyThreshold_iff (m : Nat) : meetsPenaltyThreshold m = true ↔ 12 ≤ m := by
  unfold meetsPenaltyThreshold oneYearMonths
  simp only [decide_eq_true_eq]

/-- Art. 3(1)(a), first indent: monotone in the penalty, all else equal. -/
theorem convictionQualifies_mono {t b : Bool} {m m' : Nat} (h : m ≤ m')
    (hq : convictionQualifies t b m = true) : convictionQualifies t b m' = true := by
  unfold convictionQualifies at *
  simp only [Bool.and_eq_true] at *
  exact ⟨hq.1, meetsPenaltyThreshold_mono h hq.2⟩

/-- Helper for Art. 3(1)(a), first indent: a conviction decision is within Art. 3(1) exactly
    when it qualifies. -/
theorem art3Case_conviction_isSome (d : Decision) (b : Bool) (m : Nat) :
    (art3Case { d with basis := .conviction b m }).isSome =
      convictionQualifies d.threatBased b m := by
  simp only [art3Case]
  cases convictionQualifies d.threatBased b m <;> simp

/-- Art. 3(1)(a), first indent: recognisability is monotone in the penalty. -/
theorem recognisable_penalty_mono (p : Person) (i e : MemberState) (d : Decision) (b : Bool)
    {m m' : Nat} (h : m ≤ m')
    (hr : recognisable p i e { d with basis := .conviction b m } = true) :
    recognisable p i e { d with basis := .conviction b m' } = true := by
  unfold recognisable at *
  rw [art3Case_conviction_isSome] at hr ⊢
  simp only [Bool.and_eq_true] at *
  exact ⟨hr.1, convictionQualifies_mono h hr.2⟩

/-- Art. 3(1)(a): a conviction alone, without a threat-based decision, is not enough. -/
theorem conviction_without_threat (b : Bool) (m : Nat) :
    art3Case { basis := .conviction b m, threatBased := false } = none := by
  simp [art3Case, convictionQualifies]

/-- Art. 3(1)(a), first indent: a conviction by another State is not under that indent. -/
theorem conviction_elsewhere (t : Bool) (m : Nat) :
    art3Case { basis := .conviction false m, threatBased := t } = none := by
  simp [art3Case, convictionQualifies]

/-- Art. 3(1)(b): no threat is required for a breach of entry or residence rules. -/
theorem entryOrResidence_case (d : Decision) (h : d.basis = .entryOrResidence) :
    art3Case d = some .b := by
  simp [art3Case, h]

/-- Art. 3(1), last subparagraph: a rescinded or suspended decision is never recognisable. -/
theorem rescinded_not_recognisable (p : Person) (i e : MemberState) (d : Decision)
    (h : d.rescindedOrSuspended = true) : recognisable p i e d = false := by
  simp [recognisable, h]

/-- Art. 1(3): family members of mobile Union citizens are excluded. -/
theorem family_member_excluded (p : Person) (i e : MemberState) (d : Decision)
    (h : p.familyMemberOfMobileCitizen = true) : recognisable p i e d = false := by
  simp [recognisable, h]

/-- Art. 2(a): Union citizens are outside the Directive. -/
theorem union_citizen_excluded (p : Person) (i e : MemberState) (d : Decision)
    (h : p.thirdCountryNational = false) : recognisable p i e d = false := by
  simp [recognisable, h]

/-- Art. 2(b): a decision not taken by an administrative authority is outside. -/
theorem judicial_order_excluded (p : Person) (i e : MemberState) (d : Decision)
    (h : d.administrativeAuthority = false) : recognisable p i e d = false := by
  simp [recognisable, h]

/-- Art. 1(1): the issuing and enforcing States must differ. -/
theorem same_state_excluded (p : Person) (s : MemberState) (d : Decision) :
    recognisable p s s d = false := by
  simp [recognisable]

/-- Art. 3(1)(a), second subparagraph: no consultation in a point (b) case. -/
theorem no_consultation_case_b (p : Person) (i e : MemberState) (d : Decision)
    (h : art3Case d = some .b) : toConsult p i e d = [] := by
  unfold toConsult
  rw [h]
  cases p.permitIssuer <;> rfl

/-- Art. 3(1)(a), second subparagraph: in a point (a) case with a permit, the issuing State is
    always consulted. -/
theorem issuing_consulted (p : Person) (i e s : MemberState) (d : Decision) (c : Case)
    (hc : art3Case d = some c) (ha : c.isA = true) (hp : p.permitIssuer = some s) :
    i ∈ toConsult p i e d := by
  unfold toConsult
  rw [hc, hp]
  simp [ha]

/-- Art. 3(1)(a), second subparagraph: no permit withdrawal on a point (b) decision. -/
theorem no_withdrawal_case_b (d : Decision) (h : art3Case d = some .b) (law : Bool) :
    permitWithdrawalAllowed d law = false := by
  simp [permitWithdrawalAllowed, h, Case.isA]

/-- Arts. 1(1) and 3(1)(a): non-vacuity: a decision on a one-year conviction is recognisable. -/
theorem recognisable_witness :
    recognisable {} "FR" "DE" { basis := .conviction true 12, threatBased := true } = true := by
  decide

/-- Art. 1(1) and Art. 6: enforcement requires recognisability. -/
theorem enforcement_needs_recognition (p : Person) (i e : MemberState) (d : Decision)
    (pr : Procedure) (h : enforcementAllowed p i e d pr = true) :
    recognisable p i e d = true := by
  unfold enforcementAllowed at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1.1.1.1

/-- Art. 1(3), read with Art. 2(2) of Directive 2004/38: the spouse of a mobile citizen is
    excluded. -/
theorem spouse_excluded (r : EuLaw.Citizenship.FamilyMembers.Person) (h : r.relation = .spouse) :
    art1_3Excluded r true = true := by
  simp [art1_3Excluded, EuLaw.Citizenship.FamilyMembers.isFamilyMember, h]

/-- Art. 1(3): counterexample: the Directive names no exclusion for long-term residents, so a
    long-term resident (an ordinary third country national) can be within its scope. -/
theorem longTermResident_not_excluded :
    recognisable { familyMemberOfMobileCitizen := false } "ES" "FR"
      { basis := .entryOrResidence } = true := by
  decide

/-- Art. 3(1)(a), first indent, after C-448/19 (paras. 22 to 24, operative part): a decision within
    that indent does not show that expulsion of a long-term resident is allowed under Art. 12
    of Directive 2003/109, which requires an actual and sufficiently serious threat assessed
    individually. -/
theorem c448_19 :
    art3Case { basis := .conviction true 12, threatBased := true } = some .a1 ∧
      EuLaw.Migration.LongTermResidents.expulsionAllowed .publicPolicy false = false := by
  decide

/-! ## Theorems: Art. 6 and Art. 7 -/

/-- Art. 6: a timeline in order has the examination no later than the information. -/
theorem inOrder_examined_le_informed (t : Timeline) (i : Date) (hi : t.informed = some i)
    (h : t.inOrder = true) : t.examined.toDays ≤ i.toDays := by
  unfold Timeline.inOrder at h
  rw [hi] at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have h1 := h.1
  have h2 := h.2
  change t.examined.toDays ≤ t.enforced.toDays at h1
  change t.enforced.toDays ≤ i.toDays at h2
  omega

/-- Decision 2004/191, Art. 2(2)(d): without agreement at most two escorts are reimbursed. -/
theorem escorts_le_two (c : Costs) (h : c.moreEscortsAgreed = false) : escortsCounted c ≤ 2 := by
  unfold escortsCounted
  simp only [h, Bool.false_eq_true, ite_false]
  omega

/-- Helper for Art. 7 (Decision 2004/191, Art. 2(2)(d)): escorts counted never exceed escorts. -/
theorem escortsCounted_le (c : Costs) : escortsCounted c ≤ c.escorts := by
  unfold escortsCounted
  split <;> omega

/-- Decision 2004/191, Art. 2(2)(e): without agreement at most three months are reimbursed. -/
theorem stay_le_cap (c : Costs) (h : c.longerStayAgreed = false) :
    returneeDaysCounted c ≤ stayCapDays c.stayStart := by
  unfold returneeDaysCounted
  simp only [h, Bool.false_eq_true, ite_false]
  omega

/-- Helper for Art. 7 (Decision 2004/191, Art. 2(2)(e)): days counted never exceed the stay. -/
theorem returneeDaysCounted_le (c : Costs) : returneeDaysCounted c ≤ stayDays c := by
  unfold returneeDaysCounted
  split <;> omega

/-- Decision 2004/191, Art. 2(2)(a): flights are reimbursed at most at the IATA tariff. -/
theorem flight_le_iata (c : Costs) : min c.flightActual c.flightIATA ≤ c.flightIATA :=
  Nat.min_le_right _ _

/-- Decision 2004/191, Art. 2(2): absent agreed extra costs, the reimbursement never exceeds
    the actual costs ("minimum actual costs"). -/
theorem reimbursable_le_actual (c : Costs) (h : c.agreedAdditional = 0) :
    reimbursable c ≤ actualTotal c := by
  have h1 := Nat.mul_le_mul_right (c.perDiemPerEscort + c.accommodationPerEscort)
    (escortsCounted_le c)
  have h2 := Nat.mul_le_mul_right c.returneeDailyRate (returneeDaysCounted_le c)
  have h3 := Nat.min_le_left c.flightActual c.flightIATA
  have h4 := Nat.min_le_left c.surfaceActual c.surfaceSecondClass
  unfold reimbursable actualTotal
  omega

/-- Decision 2004/191, Art. 3(2): an admissible claim concerns a decision issued on or after
    28 February 2004. -/
theorem claimAdmissible_after_effect (issued enforced : Date)
    (h : claimAdmissible issued enforced = true) : decisionEffective ≤ issued := by
  unfold claimAdmissible at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-- Decision 2004/191, Art. 3(3): once a request may be rejected, any later one may too. -/
theorem mayReject_mono (hol : List Date) (enforced : Date) {r r' : Date} (h : r ≤ r')
    (hr : mayReject hol enforced r = true) : mayReject hol enforced r' = true := by
  unfold mayReject at *
  simp only [decide_eq_true_eq] at *
  have : r.toDays ≤ r'.toDays := h
  omega

/-- Decision 2004/191, Art. 3(3): a request on the anniversary is never rejectable. -/
theorem not_mayReject_at_year (hol : List Date) (enforced : Date) :
    mayReject hol enforced (enforced.addMonths 12) = false := by
  unfold mayReject requestPeriodEnd
  have := lastDay_le_periodEnd hol enforced (.years 1)
  simp only [Period.lastDay, Nat.mul_one] at this
  simp only [decide_eq_false_iff_not, Nat.not_lt]
  exact this

/-- Decision 2004/191, Art. 3(5) and (6): the reply deadline is never before three months
    after receipt. -/
theorem replyDeadline_after (hol : List Date) (received : Date) :
    (received.addMonths 3).toDays ≤ (replyDeadline hol received).toDays := by
  unfold replyDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact lastDay_le_periodEnd hol received (.months 3)

end EuLaw.Migration.ExpulsionRecognition
