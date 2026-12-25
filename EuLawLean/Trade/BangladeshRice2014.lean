import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.DelegationClause
import EuLawLean.Institutions.Comitology
import EuLawLean.Trade.GSP

/-!
# Regulation (EU) No 539/2014: imports of rice originating in Bangladesh

Regulation (EU) No 539/2014 of the European Parliament and of the Council of 16 April 2014 on
imports of rice originating in Bangladesh and repealing Council Regulation (EEC) No 3491/90,
OJ L 158, 27.5.2014, p. 125, ELI <http://data.europa.eu/eli/reg/2014/539/oj>, CELEX
32014R0539. Legal basis: Art. 207 TFEU.

## Version used

The original text 32014R0539, read on EUR-Lex on 25 December 2026. EUR-Lex lists no
consolidated version and no amendment; the page header says "In force".

## Checked figures and rules

* Art. 1(1): preferential import arrangement for rice originating in Bangladesh of CN codes
  1006 10 (excluding 1006 10 10), 1006 20 and 1006 30.
* Art. 1(2): limited to a quantity equivalent to 4 000 tonnes of husked rice per calendar year;
  other milling stages converted with the rates of Art. 1 of Regulation (EC) No 1312/2008.
* Art. 1(3): the Commission suspends the arrangement by implementing act once imports in the
  year in progress have reached that quantity, without the procedure of Art. 6(2).
* Art. 2(1): within the quantity, the duty is (a) paddy rice: the Common Customs Tariff duty
  less 50 % and less a further EUR 4,34; (b) husked rice: the duty fixed under Art. 183 of
  Regulation (EU) No 1308/2013 less 50 % and less a further EUR 4,34; (c) semi-milled and milled
  rice: the Art. 183 duty less EUR 16,78, less a further 50 % and less an additional EUR 6,52.
  Art. 2(2): only if the competent authority of Bangladesh has issued a certificate of origin.
* Art. 3: delegated acts making participation conditional upon the lodging of a security.
* Art. 4: delegation for five years from 28 May 2014, report nine months before the end, tacit
  extension for identical periods unless opposed three months before the end, revocation,
  simultaneous notification, objection period of two months extended by two months.
* Art. 5: implementing acts on points (a) to (f), examination procedure (Art. 6(2)).
* Art. 6: Committee for the Common Organisation of the Agricultural Markets (Art. 229(1) of
  Regulation 1308/2013); Art. 6(2) refers to Art. 5 of Regulation 182/2011; Art. 6(3): a
  written procedure ends without result if the chair so decides or at least a quarter of the
  members so request.
* Art. 7: Regulation (EEC) No 3491/90 repealed; references read with the correlation table.
* Art. 8: entry into force on the day following publication (27 May 2014), so 28 May 2014.

## Does the act still have any effect?

* Bangladesh is a least-developed country and an EBA beneficiary. Under Art. 18(1) of
  Regulation (EU) No 978/2012 (module `EuLaw.Trade.GSP`), and from 1 January 2027 under Art. 18
  of Regulation (EU) 2026/1395 (OJ L, 2026/1395, 22.6.2026, read on EUR-Lex; Annex I lists
  "BD Bangladesh EBA"; Art. 50 repeals 978/2012 with effect from 1 January 2027), the duties on
  CN Chapters 1 to 97 except 93, hence on rice of Chapter 10, are suspended entirely. A reduced
  duty under this Regulation can never be lower than zero, so while EBA applies the arrangement
  brings no advantage: the act is in force but dormant.
* Regulation 2026/1395 changes this in two ways, which make the act relevant again:
  (1) Art. 34 introduces an automatic rice mechanism: when imports of CN 1006 10, 1006 20 and
  1006 30 from a beneficiary country exceed, at any point in a calendar year, its annual
  reference volume by at least 45 %, the GSP preferences are suspended for the rest of the year
  and only a tariff-rate quota benefits from them in the following year; Art. 34(2) excludes
  countries whose share of Union imports of those products does not exceed 6 %. Art. 34 does
  not exclude EBA countries. (2) Art. 17(2): a country no longer designated by the UN as least
  developed is removed from EBA after a transitional period of three years from the date on
  which it no longer fulfils the condition. Bangladesh's graduation was scheduled by the UN for
  24 November 2026; whether and when it took effect is an input here. After removal from EBA,
  rice would not be duty-free, and the 4 000 tonnes of this Regulation would again matter.
* The declarant obtains the lowest available duty (Union Customs Code, Art. 56(3), applied as
  in `EuLaw.Trade.GSP`); `effectiveDuty` combines both schemes.

## Assumptions

* Duties of Art. 2(1) are specific duties in euro per tonne (as the duties of CN 1006 in the
  Common Customs Tariff and under Art. 183 of Regulation 1308/2013); amounts are in cents per
  tonne. The duty never becomes negative (truncated subtraction). "Less 50 %" halves the amount
  obtained so far, rounded down to the cent (an assumption: the text gives no rounding rule).
* Art. 2(1)(c): the three deductions apply in the order of the text: first EUR 16,78, then
  50 % of the remainder, then EUR 6,52.
* The base duties (Common Customs Tariff for paddy rice, Art. 183 duty for husked and milled
  rice) are inputs; figures used in the tests are illustrative.
* Art. 1(2): the conversion rates of Art. 1 of Regulation 1312/2008 were not read in this run;
  they are inputs in basis points (husked-rice equivalent per unit of the product).
* Art. 1(2), (3): a lot qualifies up to the quantity remaining in the calendar year; the excess
  pays the full duty. The quantity is "reached" when cumulative imports equal or exceed
  4 000 tonnes.
* Art. 4(2): absent opposition, each period of five years follows the previous one; the
  current period is computed by repeated tacit extension.
* LDC status, EBA listing, Art. 34 suspension of 2026/1395 and certificates of origin are
  Boolean inputs.

Not modelled: the content of the delegated and implementing acts adopted under Arts. 3 and 5
(security amounts, licences, management method), the conversion rates of Regulation 1312/2008,
the Art. 183 duties of Regulation 1308/2013, the reference volumes of Art. 34 of Regulation
2026/1395, and the committee's internal rules beyond Art. 6(3).
-/

namespace EuLaw.Trade.BangladeshRice2014

open EuLaw.Time
open EuLaw.Institutions.DelegationClause (Terms)

/-! ## Dates (Art. 8) -/

/-- Art. 8: publication in OJ L 158 of 27 May 2014. -/
def published : Date := ⟨2014, 5, 27⟩

/-- Art. 8: entry into force on the day following publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 8: the Regulation entered into force on 28 May 2014. -/
theorem inForce_eq : inForce = ⟨2014, 5, 28⟩ := by decide

/-! ## Scope (Art. 1(1)) -/

/-- Art. 1(1), Art. 2(1): the three kinds of rice covered by the arrangement. -/
inductive RiceKind where
  /-- Art. 2(1)(a): paddy rice of CN 1006 10, except 1006 10 10. -/
  | paddy
  /-- Art. 2(1)(b): husked rice of CN 1006 20. -/
  | husked
  /-- Art. 2(1)(c): semi-milled and milled rice of CN 1006 30. -/
  | milled
  deriving DecidableEq, Repr

/-- Art. 1(1): classification of an eight-digit CN code. CN 1006 10 10 (excluded) and other
    codes, such as broken rice of CN 1006 40, are outside the arrangement. -/
def classify (cn : Nat) : Option RiceKind :=
  if cn / 100 = 100610 then (if cn = 10061010 then none else some .paddy)
  else if cn / 100 = 100620 then some .husked
  else if cn / 100 = 100630 then some .milled
  else none

/-- Art. 1(1): CN 1006 10 10 is excluded. -/
theorem excluded_10061010 : classify 10061010 = none := by decide

/-- Art. 1(1): broken rice (CN 1006 40 00) is not covered. -/
theorem broken_rice_excluded : classify 10064000 = none := by decide

/-- Art. 1(1): the CN chapter of a covered code is Chapter 10. -/
theorem covered_chapter_10 (cn : Nat) (k : RiceKind) (h : classify cn = some k) :
    cn / 1000000 = 10 := by
  unfold classify at h
  repeat (first | split at h | omega | cases h)

/-! ## Quantity limit (Art. 1(2), (3)) -/

/-- Art. 1(2): 4 000 tonnes of husked rice per calendar year, in kilograms. -/
def annualLimitKg : Nat := 4000000

/-- Art. 1(2): conversion into husked-rice equivalent with the rate of Art. 1 of Regulation
    1312/2008 in basis points (husked rice itself has rate 10 000). -/
def huskedEquivalentKg (rateBp : Nat) (kg : Nat) : Nat := kg * rateBp / 10000

/-- Art. 1(2): husked rice counts at its own weight. -/
theorem husked_identity (kg : Nat) : huskedEquivalentKg 10000 kg = kg := by
  simp [huskedEquivalentKg]

/-- Art. 1(2): quantity still available in the calendar year, given the husked-rice
    equivalent already imported in the year in progress. -/
def remainingKg (usedKg : Nat) : Nat := annualLimitKg - usedKg

/-- Art. 1(2): part of a lot (husked-rice equivalent) that benefits from the arrangement. -/
def qualifyingKg (usedKg lotKg : Nat) : Nat := min lotKg (remainingKg usedKg)

/-- Art. 1(2): cumulative qualifying imports never exceed 4 000 tonnes. -/
theorem qualifying_within_limit (used lot : Nat) (h : used ≤ annualLimitKg) :
    used + qualifyingKg used lot ≤ annualLimitKg := by
  unfold qualifyingKg remainingKg; omega

/-- Art. 1(3): the Commission must suspend once the quantity has been reached. -/
def mustSuspend (usedKg : Nat) : Bool := decide (annualLimitKg ≤ usedKg)

/-- Art. 1(2), (3): once the quantity is reached, no further lot qualifies in that year. -/
theorem nothing_after_suspension (used lot : Nat) (h : mustSuspend used = true) :
    qualifyingKg used lot = 0 := by
  simp [mustSuspend] at h; unfold qualifyingKg remainingKg; omega

/-- Art. 1(2): the limit is per calendar year: a new year starts again at zero. -/
theorem new_year_full_quota : remainingKg 0 = annualLimitKg := rfl

/-! ## Import duty (Art. 2) -/

/-- Art. 2(1)(a), (b): EUR 4,34 per tonne, in cents. -/
def deductionAB : Nat := 434

/-- Art. 2(1)(c): EUR 16,78 per tonne, deducted first. -/
def deductionC1 : Nat := 1678

/-- Art. 2(1)(c): EUR 6,52 per tonne, deducted last. -/
def deductionC2 : Nat := 652

/-- Art. 2(1): reduced duty in cents per tonne, given the base duty: the Common Customs Tariff
    duty for paddy rice (point (a)), the duty fixed under Art. 183 of Regulation 1308/2013 for
    husked and milled rice (points (b) and (c)). -/
def reducedDuty : RiceKind → Nat → Nat
  | .paddy, base => base / 2 - deductionAB
  | .husked, base => base / 2 - deductionAB
  | .milled, base => (base - deductionC1) / 2 - deductionC2

/-- Art. 2(1): the reduced duty never exceeds the base duty. -/
theorem reduced_le_base (k : RiceKind) (b : Nat) : reducedDuty k b ≤ b := by
  cases k <;> simp only [reducedDuty] <;> omega

/-- Art. 2(1): at least half of the base duty is taken off (for points (a) and (b) halving
    then EUR 4,34; for point (c) EUR 16,78, halving and EUR 6,52). -/
theorem at_least_half_off (k : RiceKind) (b : Nat) : 2 * reducedDuty k b ≤ b := by
  cases k <;> simp only [reducedDuty] <;> omega

/-- Art. 2(1): a higher base duty never gives a lower reduced duty. -/
theorem reduced_mono (k : RiceKind) {a b : Nat} (h : a ≤ b) :
    reducedDuty k a ≤ reducedDuty k b := by
  cases k <;> simp only [reducedDuty] <;> omega

/-- Art. 2(1)(b), (c): at the same even base duty of at least EUR 29,82, milled rice pays
    EUR 10,57 per tonne less than husked rice (half of EUR 16,78 plus EUR 6,52 is EUR 14,91,
    against EUR 4,34). -/
theorem milled_deduction_gap (b : Nat) (hb : 2982 ≤ b) (he : b % 2 = 0) :
    reducedDuty .husked b = reducedDuty .milled b + 1057 := by
  simp only [reducedDuty, deductionAB, deductionC1, deductionC2]; omega

/-- Art. 2(1)(a), (b): paddy and husked rice follow the same formula. -/
theorem paddy_husked_same (b : Nat) : reducedDuty .paddy b = reducedDuty .husked b := rfl

/-- Art. 1(1), 2: the facts of one import of rice. -/
structure Import where
  /-- Art. 1(1): eight-digit CN code. -/
  cn : Nat
  /-- Art. 1(1): the rice originates in Bangladesh. -/
  originatesInBangladesh : Bool
  /-- Art. 2(2): certificate of origin issued by the competent authority of Bangladesh. -/
  certificate : Bool
  /-- Art. 2(1): base duty in cents per tonne (CCT or Art. 183 duty). -/
  baseDuty : Nat
  deriving DecidableEq, Repr

/-- Art. 1(1), 2(2): the import is eligible for the arrangement. -/
def eligible (i : Import) : Bool :=
  i.originatesInBangladesh && i.certificate && (classify i.cn).isSome

/-- Art. 2: duty per tonne under this Regulation for a quantity within the limit; the base
    duty otherwise. -/
def dutyWithinLimit (i : Import) : Nat :=
  match classify i.cn, i.originatesInBangladesh && i.certificate with
  | some k, true => reducedDuty k i.baseDuty
  | _, _ => i.baseDuty

/-- Art. 2(2): without a certificate of origin, the full duty applies. -/
theorem no_certificate_full (i : Import) (h : i.certificate = false) :
    dutyWithinLimit i = i.baseDuty := by
  unfold dutyWithinLimit; simp [h]

/-- Art. 1(1): rice not originating in Bangladesh pays the full duty. -/
theorem other_origin_full (i : Import) (h : i.originatesInBangladesh = false) :
    dutyWithinLimit i = i.baseDuty := by
  unfold dutyWithinLimit; simp [h]

/-- Art. 1(2), 2(1): total duty in cents on a lot, given its weight in kilograms, its husked
    equivalent qualifying quantity and the cumulative use of the year. The qualifying share is
    `qualifyingKg` of the husked equivalent, carried back to product weight pro rata. -/
def lotDuty (i : Import) (rateBp usedKg lotKg : Nat) : Nat :=
  let eq := huskedEquivalentKg rateBp lotKg
  let qEq := if eligible i then qualifyingKg usedKg eq else 0
  let qKg := if eq = 0 then 0 else lotKg * qEq / eq
  (qKg * dutyWithinLimit i + (lotKg - qKg) * i.baseDuty) / 1000

/-! ## Relation with EBA (Regulation 978/2012, Art. 18; Regulation 2026/1395, Arts. 17, 18,
  34) -/

/-- Status of Bangladesh under the GSP on the day of import (inputs). -/
structure GspStatus where
  /-- Art. 18 of 978/2012 or 2026/1395: Bangladesh is listed as an EBA beneficiary. -/
  ebaListed : Bool
  /-- Art. 34(1)(a) of 2026/1395: preferences for rice of CN 1006 10, 20, 30 suspended for
      the rest of the calendar year, or (34(1)(b)) the lot is outside the quota of the
      following year. -/
  riceMechanismSuspended : Bool
  deriving DecidableEq, Repr

/-- Art. 18 of 978/2012 (`EuLaw.Trade.GSP.ebaCovered`) and of 2026/1395: the duty under EBA
    on covered rice is zero while preferences are not suspended. -/
def ebaRiceDuty (s : GspStatus) (i : Import) : Option Nat :=
  if s.ebaListed && !s.riceMechanismSuspended && i.originatesInBangladesh &&
      EuLaw.Trade.GSP.ebaCovered (i.cn / 1000000) then some 0 else none

/-- UCC Art. 56(3) as in `EuLaw.Trade.GSP`: the declarant obtains the lowest duty available
    under this Regulation (within the limit) or EBA. -/
def effectiveDuty (s : GspStatus) (i : Import) : Nat :=
  match ebaRiceDuty s i with
  | some d => min d (dutyWithinLimit i)
  | none => dutyWithinLimit i

/-- Art. 18 of 978/2012 and 2026/1395: rice (Chapter 10) is covered by EBA. -/
theorem rice_chapter_eba : EuLaw.Trade.GSP.ebaCovered 10 = true := by decide

/-- While EBA applies, Bangladeshi rice is duty-free and this Regulation brings nothing:
    the act is dormant. -/
theorem dormant_under_eba (s : GspStatus) (i : Import) (k : RiceKind)
    (he : s.ebaListed = true) (hs : s.riceMechanismSuspended = false)
    (ho : i.originatesInBangladesh = true) (hc : classify i.cn = some k) :
    effectiveDuty s i = 0 := by
  have h10 := covered_chapter_10 i.cn k hc
  simp [effectiveDuty, ebaRiceDuty, he, hs, ho, h10, rice_chapter_eba]

/-- Art. 34 of 2026/1395 or removal from EBA (Art. 17(2)): this Regulation applies again. -/
theorem revives_without_eba (s : GspStatus) (i : Import)
    (h : s.ebaListed = false ∨ s.riceMechanismSuspended = true) :
    effectiveDuty s i = dutyWithinLimit i := by
  rcases h with h | h <;> simp [effectiveDuty, ebaRiceDuty, h]

/-- Art. 34(2) of 2026/1395: the rice mechanism does not apply to a country whose share of
    Union imports of CN 1006 10, 20 and 30 does not exceed 6 %. -/
def riceMechanismCanApply (countryKg unionKg : Nat) : Bool :=
  decide (countryKg * 100 > 6 * unionKg)

/-- Art. 34(1) of 2026/1395: suspension once imports exceed the reference volume by at least
    45 %. -/
def riceThresholdExceeded (importsKg referenceKg : Nat) : Bool :=
  decide (importsKg * 100 ≥ 145 * referenceKg) && decide (importsKg > referenceKg)

/-- Art. 17(2) of 2026/1395: the earliest date of removal from EBA, three years after the date
    on which the country is no longer least developed. -/
def ebaEarliestRemoval (graduation : Date) : Date := graduation.addMonths 36

/-- Art. 17(2) of 2026/1395: with UN graduation on 24 November 2026, EBA can end no earlier
    than 24 November 2029. -/
theorem bangladesh_eba_until_2029 : ebaEarliestRemoval ⟨2026, 11, 24⟩ = ⟨2029, 11, 24⟩ := by
  decide

/-! ## Delegated acts (Arts. 3, 4) -/

/-- Art. 3: the only subject of the delegation. -/
inductive DelegatedSubject where
  /-- Art. 3: participation conditional upon the lodging of a security. -/
  | security
  deriving DecidableEq, Repr

/-- Art. 3: the delegation concerns the security, to ensure reliability and efficiency. -/
def delegatedFor : DelegatedSubject → String
  | .security => "participation conditional upon the lodging of a security"

/-- Art. 4(2), (5): the terms of the delegation. -/
def delegation : Terms :=
  { start := ⟨2014, 5, 28⟩, periodYears := some 5, reportMonthsBefore := 9,
    oppositionMonthsBefore := 3, objectionMonths := 2, extensionMonths := 2 }

/-- Art. 4(2), 8: the delegation starts on the day of entry into force. -/
theorem delegation_starts_in_force : delegation.start = inForce := by decide

/-- Art. 4(2): first period ends 28 May 2019, report by 28 August 2018, opposition by
    28 February 2019. -/
theorem delegation_dates :
    delegation.firstEnd = some ⟨2019, 5, 28⟩ ∧
      delegation.reportBy = some ⟨2018, 8, 28⟩ ∧
      delegation.oppositionBy = some ⟨2019, 2, 28⟩ := by decide

/-- Art. 4(2): end of the `n`-th period (from 1) if tacitly extended each time. -/
def periodEnd (n : Nat) : Date := delegation.start.addMonths (60 * n)

/-- Art. 4(2): the number of the period running on a date (tacit extension assumed). -/
def currentPeriod (d : Date) : Nat :=
  (List.range 20).foldr (fun k acc => if d < periodEnd (k + 1) then min acc (k + 1) else acc) 21

/-- Art. 4(2): on 25 December 2026 the third period runs, until 28 May 2029. -/
theorem period_on_christmas_2026 :
    currentPeriod ⟨2026, 12, 25⟩ = 3 ∧ periodEnd 3 = ⟨2029, 5, 28⟩ := by decide

/-- Art. 4(2): the delegation is extended unless the Parliament or the Council opposes. -/
def extended (parliamentOpposed councilOpposed : Bool) : Bool :=
  EuLaw.Institutions.DelegationClause.extended parliamentOpposed councilOpposed

/-- Art. 4(3): revocation takes effect the day after publication or on a later date. -/
def revocationEffect (published : Date) (later : Option Date) : Date :=
  EuLaw.Institutions.DelegationClause.revocationEffect published later

/-- Art. 4(4): notification simultaneously to the Parliament and the Council. -/
def notifiedProperly (toParliament toCouncil : Date) : Bool :=
  EuLaw.Institutions.DelegationClause.notificationSimultaneous toParliament toCouncil

/-- Art. 4(5): a delegated act on the security enters into force only without objection. -/
def delegatedActInForce (notified today : Date) (extendedByInstitution objection ep council :
    Bool) : Bool :=
  EuLaw.Institutions.DelegationClause.entersIntoForce delegation notified today
    extendedByInstitution objection ep council

/-- Art. 4(5): the objection period is two months, four if extended. -/
theorem objection_periods :
    EuLaw.Institutions.DelegationClause.objectionMonthsTotal delegation false = 2 ∧
      EuLaw.Institutions.DelegationClause.objectionMonthsTotal delegation true = 4 := by decide

/-- Art. 4(5): an objection by either institution blocks the delegated act. -/
theorem objection_blocks (n d : Date) (e p c : Bool) :
    delegatedActInForce n d e true p c = false :=
  EuLaw.Institutions.DelegationClause.objection_blocks delegation n d e p c

/-! ## Implementing acts and committee (Arts. 1(3), 5, 6) -/

/-- Art. 1(3), 5: the measures the Commission adopts by implementing act. -/
inductive Measure where
  /-- Art. 1(3): suspension once the quantity is reached. -/
  | suspension
  /-- Art. 5(a): administrative method of management. -/
  | managementMethod
  /-- Art. 5(b): means of determining origin. -/
  | originMeans
  /-- Art. 5(c): form and period of validity of the certificate of origin. -/
  | certificateForm
  /-- Art. 5(d): period of validity of import licences, where appropriate. -/
  | licenceValidity
  /-- Art. 5(e): amount of the security of Art. 3. -/
  | securityAmount
  /-- Art. 5(f): notifications by Member States to the Commission. -/
  | notifications
  deriving DecidableEq, Repr

/-- Procedures for the adoption of implementing acts. -/
inductive Procedure where
  /-- Art. 5, second paragraph; Art. 6(2): examination procedure, Art. 5 of 182/2011. -/
  | examination
  /-- Art. 1(3): adopted without applying the procedure of Art. 6(2). -/
  | withoutCommittee
  deriving DecidableEq, Repr

/-- Art. 1(3), 5: procedure applicable to each measure. -/
def procedure : Measure → Procedure
  | .suspension => .withoutCommittee
  | _ => .examination

/-- Art. 1(3): only the suspension escapes the committee. -/
theorem only_suspension_without_committee (m : Measure) :
    procedure m = .withoutCommittee ↔ m = .suspension := by
  cases m <;> decide

/-- Art. 6(2): outcome of the vote in the committee for measures of Art. 5, by Art. 5 of
    Regulation 182/2011 (`EuLaw.Institutions.Comitology.examinationOutcome`). -/
def committeeOutcome (b : EuLaw.Institutions.Ballot) : EuLaw.Institutions.Comitology.Outcome :=
  EuLaw.Institutions.Comitology.examinationOutcome {} b

/-- Art. 6(1): the committee assisting the Commission. -/
def committee : String :=
  "Committee for the Common Organisation of the Agricultural Markets (Art. 229(1) of 1308/2013)"

/-- Art. 6(3): a written procedure ends without result if the chair so decides or at least a
    quarter of the committee members so request, within the time limit. -/
def writtenProcedureTerminated (chairDecides : Bool) (requests members : Nat) : Bool :=
  chairDecides || decide (4 * requests ≥ members)

/-- Art. 6(3): with 27 members, 7 requests suffice and 6 do not. -/
theorem quarter_of_27 :
    writtenProcedureTerminated false 7 27 = true ∧
      writtenProcedureTerminated false 6 27 = false := by decide

/-! ## Repeal (Art. 7, Annex) -/

/-- Art. 7, Annex: provisions of Regulation (EEC) No 3491/90. -/
inductive OldProvision where
  /-- Art. 1 of 3491/90. -/
  | art1
  /-- Art. 2(1) of 3491/90. -/
  | art2_1
  /-- Art. 2(2) of 3491/90. -/
  | art2_2
  /-- Art. 3 of 3491/90. -/
  | art3
  deriving DecidableEq, Repr

/-- Art. 7, Annex: correlation table; references are read as references to these provisions. -/
def correlation : OldProvision → String
  | .art1 => "Article 2"
  | .art2_1 => "Article 1(2)"
  | .art2_2 => "Article 1(3)"
  | .art3 => "Articles 3 to 6"

/-- Art. 7: Regulation 3491/90 is repealed from the entry into force of this Regulation. -/
def oldRegulationApplies (d : Date) : Bool := decide (d < inForce)

/-- Art. 7, 8: Regulation 3491/90 no longer applied on 28 May 2014. -/
theorem old_repealed : oldRegulationApplies ⟨2014, 5, 28⟩ = false := by decide

end EuLaw.Trade.BangladeshRice2014
