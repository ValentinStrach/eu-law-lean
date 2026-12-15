import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Economy.Euro

/-!
# Authentication of euro coins and euro coins unfit for circulation: Regulation (EU) No 1210/2010

Regulation (EU) No 1210/2010 of the European Parliament and of the Council of 15 December 2010
concerning authentication of euro coins and handling of euro coins unfit for circulation,
OJ L 339, 22.12.2010, p. 1, ELI <http://data.europa.eu/eli/reg/2010/1210/oj>.

Version used: the original text 32010R1210, retrieved from CELLAR on 11 December 2026. CELLAR
records no amending act and no corrigendum, so the act has never been consolidated; all 14
articles are in force. No judgment of the Court of Justice is linked to it by CELLAR. Pending
proposals were not checked against their text; none is modelled.

The Regulation builds on Art. 6 of Council Regulation (EC) No 1338/2001 (protection of the euro
against counterfeiting), which is not modelled in this repository; it reuses the denominations,
face values and weights of Regulation (EU) No 729/2014 from `EuLawLean/Economy/Euro.lean`.

## Units

Amounts are natural numbers of euro cents; rates are in basis points (5 % is `500`); weights
are in tenths of a gram, as in `Euro.Denomination.weight` (1 kg is `10000`). Fees are rounded
down, in favour of the person submitting the coins.

## Checked figures and rules

* Art. 1: subject matter, authentication and handling of unfit coins.
* Art. 2: (a) authentication covers authenticity and fitness; (b) unfit coins are genuine coins
  rejected during authentication or whose appearance has been significantly altered;
  (c) designated national authority (the Coin National Analysis Centre or another authority);
  (d) institutions: the first subparagraph of Art. 6(1) of Regulation 1338/2001 without its
  third indent; (e) CCEG.
* Art. 3(1): institutions authenticate the coins they received and intend to put back into
  circulation, by listed coin-processing machines or by personnel trained under national
  modalities; Art. 3(2): suspected counterfeits and unfit coins go to the designated national
  authority; Art. 3(3): no handling or other fee on counterfeits handed over; Chapter III for
  unfit coins.
* Art. 4(1): only machine types that passed a detection test by the designated national
  authority or the ETSC and were listed (Art. 5(2)) when purchased; regular adjustment;
  Art. 4(2): until 31 December 2014, national derogations (after consulting the CCEG) for
  machines in use on 11 January 2011 that proved capable; the derogation lifts only the first
  sentence of Art. 4(1), so regular adjustment stays due.
* Art. 5: testing at the authority, the ETSC or the manufacturer; Commission list of machines
  with a positive and valid detection test report summary (modelled only as the "listed" input).
* Art. 6(2): annual on-the-spot controls; Art. 6(3): the machines checked must process at least
  25 % of the cumulated net volume of coins issued by the Member State up to the end of the
  previous year, computed on the three highest denominations (EUR 2, EUR 1, EUR 0,50);
  Art. 6(4): all machines when there are not enough; Art. 6(5): 10 % until 31 December 2014
  after notifying the Commission; Art. 6(6): five capacity criteria (a) to (e); Art. 6(7):
  prompt rectification.
* Art. 7: ETSC technical provisions, as a list of the matters the ETSC defines.
* Art. 8(1): withdrawal; Art. 8(2): reimbursement or replacement of coins unfit through long
  circulation, accident or rejection for any other reason; refusal possible for coins altered
  deliberately or by a process reasonably expected to alter them, except charitable collections
  ("fountain coins"); Art. 8(3): destruction by physical and permanent deformation.
* Art. 9(1): handling fee 5 % of nominal value, plus 15 % when an entire bag or box is checked
  under Art. 11(2); Art. 9(2): national exemptions; Art. 9(3): transport costs on the person
  submitting; Art. 9(4): 1 kg per denomination per person per year exempt from the handling fee,
  and above it all the coins submitted may be charged; Art. 9(5): a further 20 % for coins
  treated with hazardous substances.
* Art. 10(1)(a): bags of 500 (EUR 2, EUR 1), 1 000 (EUR 0,50, 0,20, 0,10), 2 000 (EUR 0,05,
  0,02, 0,01), or 100 for smaller quantities; (b) labelling, packaging list, written
  declaration of hazardous substances; (c) non-standard packaging below point (a);
  Art. 10(2): national packaging rules in force on 11 January 2011 may be kept.
* Art. 11(1): checks by weighing each bag and by a sample of at least 10 %; Art. 11(2): entire
  bag checked on anomalies or deviations from Art. 10; Art. 11(3): refusal for a health risk or
  a failure of packaging and labelling standards.
* Art. 12(1), (2), (4): annual reports and information (modelled only as a list of items);
  Art. 12(5): Commission report by 30 June 2014.
* Art. 13: penalties, effective, proportionate and dissuasive (a Boolean input).
* Art. 14: entry into force on the 20th day following publication (22 December 2010), that is
  11 January 2011, the date Arts. 4(2) and 10(2) refer to; application from 1 January 2012,
  except Chapter III (Arts. 8 to 11), applicable from entry into force.

## Assumptions

* Art. 2(d): Art. 6(1) of Regulation 1338/2001 was not read in this run. The categories are
  those of recital 15 (credit institutions, payment service providers within their payment
  activity, other institutions processing and distributing coins to the public); the excluded
  third indent is an input category, whatever it covers.
* Art. 9(1): "a handling fee of 5 % ... may be withheld" is read as a fee of exactly 5 % that the
  Member State may withhold or waive; the model gives the maximum fee.
* Art. 9(1), second sentence: the 15 % supplement is computed on the nominal value of the whole
  submission ("the submitted euro coins"), not of the bag checked, and only when the entire
  check was triggered under Art. 11(2).
* Art. 9(4), (5): the 20 % hazardous-substance fee is due even where the 5 % handling fee is not
  levied (exemption under Art. 9(2) or within the 1 kg allowance); the exemptions of Art. 9(2)
  and (4) are read as covering the handling fee of Art. 9(1) and its 15 % supplement.
* Art. 9(4): the 1 kg is measured with the nominal weights of Annex I to Regulation 729/2014
  on the yearly cumulated submissions of the same person and denomination; once exceeded, all
  coins of that submission of that denomination may be charged.
* Art. 8(2): the "notwithstanding" clause is read as an exception to the power to refuse:
  altered coins collected for charitable purposes must be reimbursed.
* Art. 10(1)(c): "smaller than the requirements referred to in point (a)" is read as a total
  below the smallest unit of point (a), 100 coins; a remainder below 100 coins in a larger
  submission is not addressed by the text and is modelled as non-compliant.
* Art. 6(3): the three-highest-denominations rule is applied to both the volume processed and
  the cumulated net issue.
* Arts. 1 and 2 formally apply from 1 January 2012 (Art. 14), but Chapter III, applicable from
  11 January 2011, uses the definitions of Art. 2; they are used for it from that date.
-/

namespace EuLaw.Economy.EuroCoinAuthentication

open EuLaw.Time
open EuLaw.Economy.Euro (Denomination)

/-! ## Art. 14: entry into force and application -/

/-- Art. 14: publication in the Official Journal, OJ L 339, 22.12.2010. -/
def published : Date := ⟨2010, 12, 22⟩

/-- Art. 14, first paragraph: entry into force on the 20th day following publication. -/
def entryIntoForceDate : Date := ⟨2011, 1, 11⟩

/-- Art. 14, first paragraph: 11 January 2011, computed with the Official Journal rules. -/
theorem entry_into_force :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForceDate := by
  decide

/-- Art. 14, second paragraph: the Regulation applies from 1 January 2012. -/
def applicationDate : Date := ⟨2012, 1, 1⟩

/-- Arts. 4(2) and 10(2): the reference date "11 January 2011" for machines in use and national
    packaging rules. -/
def referenceDate : Date := ⟨2011, 1, 11⟩

/-- Arts. 4(2), 10(2) and 14: the reference date is the date of entry into force. -/
theorem referenceDate_eq_entryIntoForce :
    referenceDate = EuLaw.Institutions.OfficialJournal.entryIntoForce published none := by
  decide

/-- Art. 14: the four chapters of the Regulation. -/
inductive Chapter where
  /-- Arts. 1 and 2. -/
  | I
  /-- Arts. 3 to 7: authentication. -/
  | II
  /-- Arts. 8 to 11: unfit coins. -/
  | III
  /-- Arts. 12 to 14: final provisions. -/
  | IV
  deriving DecidableEq, Repr

/-- Art. 14, second paragraph: Chapter III applies from entry into force, the rest from
    1 January 2012. -/
def appliesFrom : Chapter → Date
  | .III => entryIntoForceDate
  | _ => applicationDate

/-- Art. 14: whether a chapter applies on a date. -/
def applies (c : Chapter) (d : Date) : Bool := decide (appliesFrom c ≤ d)

/-- Art. 14: Chapter III applied almost a year before the authentication duties. -/
theorem chapterIII_before_chapterII : appliesFrom .III < appliesFrom .II := by decide

/-- Art. 14: whatever applies to Chapter II applies to Chapter III (monotonicity in time). -/
theorem applies_III_of_II (d : Date) (h : applies .II d = true) : applies .III d = true := by
  simp only [applies, decide_eq_true_eq] at *
  exact Nat.le_trans (by decide : entryIntoForceDate.toDays ≤ applicationDate.toDays) h

/-! ## Arts. 2 and 3: institutions and outcomes of authentication -/

/-- Art. 2(d), read with recital 15: the persons handling coins, by reference to the first
    subparagraph of Art. 6(1) of Regulation 1338/2001. -/
inductive Handler where
  /-- Credit institutions. -/
  | creditInstitution
  /-- Other payment service providers, within the limits of their payment activity. -/
  | paymentServiceProvider
  /-- Other institutions engaged in the processing and distribution of coins to the public. -/
  | otherCashProcessor
  /-- Those referred to in the third indent of that subparagraph, excluded by Art. 2(d). -/
  | thirdIndent
  /-- Anyone outside Art. 6(1) of Regulation 1338/2001. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(d): whether a handler is an "institution". -/
def isInstitution : Handler → Bool
  | .creditInstitution | .paymentServiceProvider | .otherCashProcessor => true
  | .thirdIndent | .other => false

/-- Art. 2(b): a coin is unfit if it is genuine and was rejected during authentication or its
    appearance has been significantly altered. -/
def isUnfit (genuine rejected significantlyAltered : Bool) : Bool :=
  genuine && (rejected || significantlyAltered)

/-- Arts. 2(a) and 3: outcome of authentication. -/
inductive Outcome where
  /-- Authentic and fit: may go back into circulation. -/
  | fit
  /-- Genuine but unfit (Art. 2(b)). -/
  | unfit
  /-- Suspected counterfeit. -/
  | suspectedCounterfeit
  deriving DecidableEq, Repr

/-- Arts. 2(a), 2(b) and 3(2): the outcome for a coin. -/
def classify (genuine rejected significantlyAltered : Bool) : Outcome :=
  if !genuine then .suspectedCounterfeit
  else if rejected || significantlyAltered then .unfit
  else .fit

/-- Art. 2(b): the outcome is "unfit" exactly for the coins of Art. 2(b). -/
theorem classify_unfit_iff (g r a : Bool) :
    classify g r a = .unfit ↔ isUnfit g r a = true := by
  cases g <;> cases r <;> cases a <;> decide

/-- Art. 3(1): only coins found authentic and fit may be put back into circulation. -/
def mayRecirculate : Outcome → Bool
  | .fit => true
  | _ => false

/-- Art. 3(2): suspected counterfeits and unfit coins are submitted to the designated national
    authority. -/
def mustSubmit (o : Outcome) : Bool := !mayRecirculate o

/-- Art. 3(1), (2): every coin either goes back into circulation or to the authority, never
    both. -/
theorem recirculate_xor_submit (o : Outcome) : mayRecirculate o ≠ mustSubmit o := by
  cases o <;> decide

/-! ## Arts. 4 and 5: coin-processing machines -/

/-- Art. 4(2): end of the transitional derogation. -/
def derogationEnd : Date := ⟨2014, 12, 31⟩

/-- Arts. 4 and 5: the facts about a coin-processing machine. -/
structure Machine where
  /-- Art. 4(1): the type passed a detection test by the designated national authority or the
      ETSC. -/
  typePassedTest : Bool
  /-- Arts. 4(1) and 5(2): the type was on the Commission list when the machine was bought. -/
  listedAtPurchase : Bool
  /-- Art. 4(1), second sentence: regularly adjusted to keep its detection capability. -/
  regularlyAdjusted : Bool
  /-- Art. 4(2): in use on 11 January 2011. -/
  inUseOnReferenceDate : Bool
  /-- Art. 4(2): proved capable of detecting counterfeits, unfit coins and coin-like objects. -/
  provenCapable : Bool
  /-- Art. 4(2): a national derogation adopted after consulting the CCEG covers it. -/
  nationalDerogation : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): the transitional derogation is available on a date for a machine. -/
def derogationAvailable (d : Date) (m : Machine) : Bool :=
  decide (d ≤ derogationEnd) && m.nationalDerogation && m.inUseOnReferenceDate && m.provenCapable

/-- Art. 4(1), (2): whether an institution may use a machine on a date for authentication. -/
def machineOk (d : Date) (m : Machine) : Bool :=
  m.regularlyAdjusted && ((m.typePassedTest && m.listedAtPurchase) || derogationAvailable d m)

/-- Art. 4(2): after 31 December 2014 only tested and listed machine types may be used. -/
theorem machineOk_after_derogation (d : Date) (m : Machine) (h : derogationEnd < d)
    (hm : machineOk d m = true) :
    m.typePassedTest = true ∧ m.listedAtPurchase = true := by
  have h1 : derogationEnd.toDays < d.toDays := h
  have hn : decide (d ≤ derogationEnd) = false :=
    decide_eq_false (fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h1 h'))
  simp only [machineOk, derogationAvailable, hn, Bool.false_and, Bool.or_false,
    Bool.and_eq_true] at hm
  exact hm.2

/-- Art. 4(1), second sentence: an unadjusted machine is never lawful, even under the
    derogation. -/
theorem machineOk_needs_adjustment (d : Date) (m : Machine) (h : m.regularlyAdjusted = false) :
    machineOk d m = false := by
  simp [machineOk, h]

/-! ## Art. 3(1): the authentication duty -/

/-- Art. 3(1): how an institution authenticates the coins. -/
inductive Method where
  /-- Art. 3(1)(a): a coin-processing machine. -/
  | machine (m : Machine)
  /-- Art. 3(1)(b): personnel, trained (or not) under the national modalities. -/
  | personnel (trained : Bool)
  /-- No authentication at all. -/
  | none
  deriving Repr

/-- Art. 3(1)(a), (b) with Art. 4: whether the method satisfies Art. 3(1). -/
def methodOk (d : Date) : Method → Bool
  | .machine m => machineOk d m
  | .personnel trained => trained
  | .none => false

/-- Arts. 3(1) and 14: the duty applies to institutions, for coins they intend to put back into
    circulation, from 1 January 2012. -/
def dutyApplies (h : Handler) (intendsRecirculation : Bool) (d : Date) : Bool :=
  isInstitution h && intendsRecirculation && applies .II d

/-- Art. 3(1): compliance of a handler's practice on a date. -/
def art3Compliant (h : Handler) (intendsRecirculation : Bool) (d : Date) (m : Method) : Bool :=
  !dutyApplies h intendsRecirculation d || methodOk d m

/-- Art. 3(1): recirculating without authentication breaches the duty once it applies. -/
theorem no_check_breach (h : Handler) (d : Date) (hi : isInstitution h = true)
    (hd : applies .II d = true) : art3Compliant h true d .none = false := by
  simp [art3Compliant, dutyApplies, methodOk, hi, hd]

/-- Arts. 2(d) and 3(1): the excluded third indent of Art. 6(1) of Regulation 1338/2001 is not
    bound by the duty. -/
theorem thirdIndent_exempt (i : Bool) (d : Date) (m : Method) :
    art3Compliant .thirdIndent i d m = true := by
  simp [art3Compliant, dutyApplies, isInstitution]

/-- Art. 3(1): coins kept out of circulation need no authentication under this Regulation. -/
theorem no_recirculation_no_duty (h : Handler) (d : Date) (m : Method) :
    art3Compliant h false d m = true := by
  simp [art3Compliant, dutyApplies]

/-! ## Art. 6: controls by Member States -/

/-- Art. 6(3): the three highest denominations on which the control volume is computed. -/
def controlDenominations : List Denomination := [.c50, .e1, .e2]

/-- Art. 6(3): EUR 0,50, EUR 1 and EUR 2 are the three highest denominations. -/
theorem controlDenominations_highest (d e : Denomination) (hd : d ∉ controlDenominations)
    (he : e ∈ controlDenominations) : d.face < e.face := by
  cases d <;> cases e <;> simp_all [controlDenominations, Denomination.face]

/-- Art. 6(3), (5): the minimum share in basis points, 25 %, or 10 % until 2014 after
    notification to the Commission. -/
def thresholdBp (year : Nat) (notified : Bool) : Nat :=
  if year ≤ 2014 && notified then 1000 else 2500

/-- Art. 6(3), (5): the threshold never exceeds 25 %. -/
theorem thresholdBp_le (y : Nat) (n : Bool) : thresholdBp y n ≤ 2500 := by
  unfold thresholdBp; split <;> omega

/-- Art. 6(5): from 2015 the threshold is 25 % whatever was notified. -/
theorem thresholdBp_after (y : Nat) (n : Bool) (h : 2014 < y) : thresholdBp y n = 2500 := by
  have hy : decide (y ≤ 2014) = false := decide_eq_false (by omega)
  simp [thresholdBp, hy]

/-- Art. 6(3): the checked volume reaches `bp` basis points of the cumulated net issue
    (compared without division). -/
def volumeSufficient (checkedVolume netIssue bp : Nat) : Bool :=
  decide (bp * netIssue ≤ 10000 * checkedVolume)

/-- Art. 6(3): the smallest checked volume meeting the threshold (rounded up). -/
def minCheckedVolume (netIssue bp : Nat) : Nat := (bp * netIssue + 9999) / 10000

/-- Art. 6(3), (5): meeting 25 % meets the threshold of any year. -/
theorem volumeSufficient_of_25 (c n y : Nat) (m : Bool) (h : volumeSufficient c n 2500 = true) :
    volumeSufficient c n (thresholdBp y m) = true := by
  simp only [volumeSufficient, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_right n (thresholdBp_le y m)) h

/-- Art. 6(3): `minCheckedVolume` meets the threshold. -/
theorem minCheckedVolume_sufficient (n bp : Nat) :
    volumeSufficient (minCheckedVolume n bp) n bp = true := by
  simp only [volumeSufficient, minCheckedVolume]
  apply decide_eq_true
  generalize bp * n = x
  omega

/-- Art. 6(2) to (5): one year of controls in a Member State. -/
structure ControlYear where
  /-- The calendar year of the controls. -/
  year : Nat
  /-- Art. 6(5): the Member State notified the Commission of the 10 % rule. -/
  notified : Bool
  /-- Art. 6(3): cumulated net volume of coins of the three highest denominations issued until
      the end of the previous year. -/
  netIssue : Nat
  /-- Art. 6(3): volume of those denominations processed that year by the machines checked. -/
  checkedVolume : Nat
  /-- Art. 6(2): number of machines checked on the spot. -/
  machinesChecked : Nat
  /-- Art. 6(4): number of machines operating in the Member State. -/
  machinesOperating : Nat
  deriving DecidableEq, Repr

/-- Art. 6(3) to (5): the controls of the year are sufficient. Art. 6(4): checking every
    machine always suffices. -/
def ControlYear.sufficient (c : ControlYear) : Bool :=
  decide (c.machinesOperating ≤ c.machinesChecked) ||
    volumeSufficient c.checkedVolume c.netIssue (thresholdBp c.year c.notified)

/-- Art. 6(4): checking all machines is always enough. -/
theorem all_checked_sufficient (c : ControlYear) (h : c.machinesOperating ≤ c.machinesChecked) :
    c.sufficient = true := by
  simp [ControlYear.sufficient, h]

/-- Art. 6(6): the five criteria on the capacity of an institution to authenticate coins. -/
structure Capacity where
  /-- Art. 6(6)(a): written policy on machines or manual sorting. -/
  writtenPolicy : Bool
  /-- Art. 6(6)(b): appropriate human resources. -/
  humanResources : Bool
  /-- Art. 6(6)(c): written maintenance plan for the machines. -/
  maintenancePlan : Bool
  /-- Art. 6(6)(d): written procedures for submitting coins to the designated authority. -/
  submissionProcedures : Bool
  /-- Art. 6(6)(e): internal control procedures. -/
  internalControls : Bool
  deriving DecidableEq, Repr

/-- Art. 6(6): the capacity is adequate when all five criteria are met; otherwise Art. 6(7)
    requires prompt rectification. -/
def Capacity.adequate (c : Capacity) : Bool :=
  c.writtenPolicy && c.humanResources && c.maintenancePlan && c.submissionProcedures &&
    c.internalControls

/-! ## Art. 8: withdrawal and reimbursement -/

/-- Art. 8(2): why a coin became unfit. -/
inductive UnfitCause where
  /-- Long circulation. -/
  | longCirculation
  /-- Accident. -/
  | accident
  /-- Rejected during authentication for any other reason. -/
  | rejectedOther
  /-- Altered deliberately. -/
  | deliberatelyAltered
  /-- Altered by a process that could reasonably be expected to alter it. -/
  | alteredByProcess
  deriving DecidableEq, Repr

/-- Art. 8(2), second sentence: the alterations for which reimbursement may be refused. -/
def UnfitCause.altered : UnfitCause → Bool
  | .deliberatelyAltered | .alteredByProcess => true
  | _ => false

/-- Art. 8(2): the Member State may refuse reimbursement (altered coins, except charitable
    collections such as fountain coins). -/
def mayRefuse (c : UnfitCause) (charitable : Bool) : Bool := c.altered && !charitable

/-- Art. 8(2): the Member State must reimburse or replace. -/
def mustReimburse (c : UnfitCause) (charitable : Bool) : Bool := !mayRefuse c charitable

/-- Art. 8(2): duty and power to refuse are exclusive and exhaustive. -/
theorem mustReimburse_iff_not_refuse (c : UnfitCause) (ch : Bool) :
    mustReimburse c ch = true ↔ mayRefuse c ch = false := by
  cases c <;> cases ch <;> decide

/-- Art. 8(2): fountain coins, altered by water but collected for charity, are reimbursed. -/
theorem fountain_coins_reimbursed : mustReimburse .alteredByProcess true = true := rfl

/-- Art. 8(2): worn coins are always reimbursed. -/
theorem worn_reimbursed (ch : Bool) : mustReimburse .longCirculation ch = true := by
  cases ch <;> rfl

/-! ## Art. 11: checks of submitted coins -/

/-- Art. 11(1)(b): a sample of at least 10 % of the submission. -/
def sampleOk (sample total : Nat) : Bool := decide (total ≤ 10 * sample)

/-- Art. 11(2): the entire bag or box is checked on anomalies or deviations from Art. 10. -/
def entireCheck (anomaly art10Deviation : Bool) : Bool := anomaly || art10Deviation

/-- Art. 11(3): the Member State may refuse coins that are a health risk for handlers or fail the
    packaging and labelling standards. -/
def mayRefuseAcceptance (healthRisk packagingFailure : Bool) : Bool :=
  healthRisk || packagingFailure

/-! ## Art. 9: handling fees -/

/-- Art. 9(4): the yearly allowance per denomination and person, 1 kg in tenths of a gram. -/
def allowanceWeight : Nat := 10000

/-- Art. 9: the coins of one denomination in a submission. -/
structure Lot where
  /-- The denomination (Art. 10(1): coins are sorted per denomination). -/
  denom : Denomination
  /-- Number of coins. -/
  count : Nat
  /-- Art. 9(4): weight (tenths of a gram) of the coins of that denomination already submitted
      by the same person in the same year. -/
  priorWeight : Nat
  deriving DecidableEq, Repr

/-- Art. 9(1): nominal value of the lot in cents. -/
def Lot.nominal (l : Lot) : Nat := l.count * l.denom.face

/-- Art. 9(4): weight of the lot (nominal weights of Annex I to Regulation 729/2014). -/
def Lot.weight (l : Lot) : Nat := l.count * l.denom.weight

/-- Art. 9(4): the lot stays within the yearly 1 kg allowance. -/
def Lot.withinAllowance (l : Lot) : Bool := decide (l.priorWeight + l.weight ≤ allowanceWeight)

/-- Arts. 9 and 11: a submission of unfit coins of one denomination. -/
structure Submission where
  /-- The coins. -/
  lot : Lot
  /-- Art. 9(2): a national exemption from handling fees applies. -/
  nationalExemption : Bool
  /-- Art. 11(2): anomalies found in the checks of Art. 11(1). -/
  anomaly : Bool
  /-- Art. 11(2): deviation from the packaging rules of Art. 10. -/
  art10Deviation : Bool
  /-- Art. 9(5): coins treated with chemical or other hazardous substances. -/
  hazardous : Bool
  deriving DecidableEq, Repr

/-- Arts. 9(1) and 11(2): the entire bag or box was checked. -/
def Submission.entireChecked (s : Submission) : Bool := entireCheck s.anomaly s.art10Deviation

/-- Art. 9(1), (2), (4): the handling fee in basis points, 5 % plus 15 % after an entire check,
    nothing under a national exemption or within the 1 kg allowance. -/
def handlingBp (s : Submission) : Nat :=
  if s.nationalExemption || s.lot.withinAllowance then 0
  else 500 + if s.entireChecked then 1500 else 0

/-- Art. 9(5): the further 20 % for hazardous substances. -/
def hazardBp (s : Submission) : Nat := if s.hazardous then 2000 else 0

/-- Art. 9: the maximum total fee in basis points. -/
def maxFeeBp (s : Submission) : Nat := handlingBp s + hazardBp s

/-- Art. 9: the maximum fee in cents (rounded down). -/
def maxFee (s : Submission) : Nat := s.lot.nominal * maxFeeBp s / 10000

/-- Arts. 8(2) and 9: the minimum reimbursement in cents. -/
def minPayout (s : Submission) : Nat := s.lot.nominal - maxFee s

/-- Art. 9(1), (2), (4): the handling fee is at most 20 %. -/
theorem handlingBp_le (s : Submission) : handlingBp s ≤ 2000 := by
  unfold handlingBp; split <;> (try split) <;> omega

/-- Art. 9: the total fee is at most 40 % (5 % + 15 % + 20 %). -/
theorem maxFeeBp_le (s : Submission) : maxFeeBp s ≤ 4000 := by
  have h1 := handlingBp_le s
  have h2 : hazardBp s ≤ 2000 := by unfold hazardBp; split <;> omega
  unfold maxFeeBp; omega

/-- Art. 9: the fee never exceeds 40 % of the nominal value. -/
theorem maxFee_le_forty_percent (s : Submission) : 10000 * maxFee s ≤ 4000 * s.lot.nominal := by
  unfold maxFee
  have h := Nat.mul_le_mul_left s.lot.nominal (maxFeeBp_le s)
  have h2 := Nat.div_mul_le_self (s.lot.nominal * maxFeeBp s) 10000
  rw [Nat.mul_comm] at h2
  omega

/-- Art. 9: the fee never exceeds the nominal value. -/
theorem maxFee_le_nominal (s : Submission) : maxFee s ≤ s.lot.nominal := by
  have := maxFee_le_forty_percent s
  omega

/-- Arts. 8(2) and 9: fee and reimbursement add up to the nominal value. -/
theorem fee_add_payout (s : Submission) : maxFee s + minPayout s = s.lot.nominal := by
  have := maxFee_le_nominal s
  unfold minPayout; omega

/-- Art. 9: the fee grows with the nominal value at a fixed rate. -/
theorem fee_mono {a b bp : Nat} (h : a ≤ b) : a * bp / 10000 ≤ b * bp / 10000 :=
  Nat.div_le_div_right (Nat.mul_le_mul_right bp h)

/-- Art. 9(1): the 15 % supplement requires an entire check under Art. 11(2). -/
theorem supplement_needs_entire_check (s : Submission) (h : 500 < handlingBp s) :
    s.entireChecked = true := by
  unfold handlingBp at h
  split at h
  · omega
  · cases hc : s.entireChecked
    · simp [hc] at h
    · rfl

/-- Art. 9(4): within the 1 kg allowance and without hazardous substances, no fee at all. -/
theorem no_fee_within_allowance (s : Submission) (h : s.lot.withinAllowance = true)
    (hz : s.hazardous = false) : maxFee s = 0 := by
  simp [maxFee, maxFeeBp, handlingBp, hazardBp, h, hz]

/-- Art. 9(4), second sentence (counterexample): the reimbursement is not monotone in the number
    of coins. 117 EUR 2 coins (994,5 g) are paid in full; 118 coins (1 003 g) lose 5 % on the
    whole lot and yield less. -/
theorem payout_not_monotone :
    ∃ s t : Submission, s.lot.count < t.lot.count ∧ minPayout t < minPayout s :=
  ⟨⟨⟨.e2, 117, 0⟩, false, false, false, false⟩, ⟨⟨.e2, 118, 0⟩, false, false, false, false⟩,
    by decide, by decide⟩

/-- Arts. 3(1) and 4(1) (non-vacuity): a credit institution with a listed, tested and adjusted
    machine complies in 2026. -/
theorem compliant_witness :
    art3Compliant .creditInstitution true ⟨2026, 1, 1⟩
      (.machine ⟨true, true, true, false, false, false⟩) = true := by decide

/-- Art. 3(3) with Chapter III: the fee for a coin after authentication; counterfeits handed
    over carry none. -/
def feeFor (o : Outcome) (s : Submission) : Nat :=
  match o with
  | .suspectedCounterfeit => 0
  | _ => maxFee s

/-- Art. 3(3): no handling or other fee on counterfeits. -/
theorem counterfeit_no_fee (s : Submission) : feeFor .suspectedCounterfeit s = 0 := rfl

/-! ## Art. 10: packaging -/

/-- Art. 10(1)(a)(i) to (iii): the standard number of coins per bag or box. -/
def standardBag : Denomination → Nat
  | .e2 | .e1 => 500
  | .c50 | .c20 | .c10 => 1000
  | .c5 | .c2 | .c1 => 2000

/-- Art. 10(1)(a)(iv): the unit for smaller quantities. -/
def smallBag : Nat := 100

/-- Art. 10(1)(a): the smaller unit divides every standard unit. -/
theorem smallBag_dvd (d : Denomination) : standardBag d % smallBag = 0 := by
  cases d <;> decide

/-- Art. 10(1)(a): nominal value of a standard bag in cents (EUR 1 000 for EUR 2 coins, down to
    EUR 20 for 1 cent coins). -/
theorem standardBag_values :
    Denomination.all.map (fun d => standardBag d * d.face) =
      [2000, 4000, 10000, 10000, 20000, 50000, 50000, 100000] := by decide

/-- Art. 10(1)(a): a bag holds a standard unit or 100 coins. -/
def bagOk (d : Denomination) (n : Nat) : Bool := n == standardBag d || n == smallBag

/-- Art. 10(1)(a), (c), (2): packaging of the coins of one denomination. -/
def packagingOk (nationalRules : Bool) (d : Denomination) (bags : List Nat) : Bool :=
  nationalRules || decide (bags.foldr (· + ·) 0 < smallBag) || bags.all (bagOk d)

/-- Art. 10(1)(b): labelling of a bag or box and the submission documents. -/
structure Labelling where
  /-- Identifying details of the person submitting. -/
  identity : Bool
  /-- Value and denomination contained. -/
  valueAndDenomination : Bool
  /-- Weight. -/
  weight : Bool
  /-- Date of packaging. -/
  packagingDate : Bool
  /-- Bag or box number. -/
  bagNumber : Bool
  /-- Packaging list. -/
  packagingList : Bool
  /-- Written declaration of the exact hazardous substances used. -/
  hazardDeclaration : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1)(b): the labelling is complete; the declaration is needed only for treated
    coins. -/
def Labelling.ok (l : Labelling) (hazardous : Bool) : Bool :=
  l.identity && l.valueAndDenomination && l.weight && l.packagingDate && l.bagNumber &&
    l.packagingList && (!hazardous || l.hazardDeclaration)

/-! ## Art. 12: reporting -/

/-- Art. 12(5): the Commission report to the Parliament and the Council by 30 June 2014. -/
def commissionReportDeadline : Date := ⟨2014, 6, 30⟩

/-- Art. 12(5): the report was due before the transitional periods of Arts. 4(2) and 6(5)
    ended. -/
theorem report_before_transition_end : commissionReportDeadline < derogationEnd := by decide

/-- Art. 12(2): items an institution provides on request, at least annually. -/
inductive InstitutionInfo where
  /-- Art. 12(2)(a): types and number of machines. -/
  | machineTypes
  /-- Art. 12(2)(b): location of each machine. -/
  | locations
  /-- Art. 12(2)(c): volume per machine, year and denomination. -/
  | volumes
  deriving DecidableEq, Repr

/-- Art. 13: national penalties must be effective, proportionate and dissuasive. -/
def penaltiesOk (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-! ## Machine testing, technical provisions, information -/

/-- Art. 5(1): where a coin-processing machine may be tested for adjustment: at the designated
    national authority, at the ETSC or, by bilateral agreement, on the manufacturer's premises;
    a detection test report summary then goes to the manufacturer, copied to the ETSC. -/
inductive TestSite where
  | nationalAuthority | etsc | manufacturerByAgreement
  deriving DecidableEq, Repr

/-- Art. 5(2): the Commission lists machines with a positive and valid detection test report
    summary. -/
def listed (positive valid : Bool) : Bool := positive && valid

/-- Art. 7: the matters the ETSC defines after consulting the CCEG. -/
def etscProvisions : List String :=
  ["technical specifications for the detection test", "training practices",
   "validity period of the detection test report summary", "content of the Art. 5(2) list",
   "guidelines on Member State controls, checks and auditing",
   "rules for rectification of non-compliance", "thresholds for accepting genuine coins"]

/-- Art. 12(3): information on reimbursement authorities and modalities (packaging, fees) is
    published; Art. 12(4): the Commission reports annually to the Economic and Financial
    Committee. -/
def reimbursementInfoPublished (authorities packaging fees : Bool) : Bool :=
  authorities && packaging && fees

end EuLaw.Economy.EuroCoinAuthentication
