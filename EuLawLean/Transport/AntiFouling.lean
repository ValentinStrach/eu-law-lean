import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 782/2003: organotin compounds on ships

Source: Regulation (EC) No 782/2003 of the European Parliament and of the Council of 14 April
2003 on the prohibition of organotin compounds on ships, OJ L 115, 9.5.2003, p. 1, ELI
<http://data.europa.eu/eli/reg/2003/782/oj>, consolidated version 20 April 2009
(`02003R0782-20090420`, amended by Commission Regulation (EC) No 536/2008 and Regulation (EC)
No 219/2009), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02003R0782-20090420>) on 17 December 2026.

## Legal status on 17 December 2026

* In force, as amended in 2008 and 2009 (the consolidated text used here).
* Art. 11: entry into force on the day following publication, 10 May 2003 for the OJ of
  9 May 2003, before the 1 July 2003 application date of Arts. 4 and 5.

## Provisions modelled

* Art. 2(10): the interim period from 1 July 2003 to the AFS-Convention's entry into force,
  proved absent before 1 July 2003 and ending when the Convention is in force.
* Art. 3: the three bases of application (flag, authority, port call) and the overriding
  exclusion of warships and other government ships on non-commercial service, proved to
  exclude whatever the bases.
* Art. 4: the prohibition of application from 1 July 2003, restricted to flag and authority
  ships during the interim period, with a mere port call proved allowed then and prohibited
  afterwards.
* Art. 5: the bearing prohibition, a barrier coating making an organotin system compliant, its
  absence refusing it, and the pre-2003 platform exception proved to end with dry-docking.
* Art. 6(1): the survey regime from gross tonnage and length, 400 gross tonnage or more for a
  certificate, 24 m or more below that for a declaration, national measures otherwise, each
  boundary proved and the length proved irrelevant at 400.
* Art. 7: port State control during the interim period, 400 gross tonnage boundary.
* Art. 10: the report date of 10 May 2004, proved before the 1 January 2008 bearing
  prohibition.
* Art. 11: entry into force one day after publication, on 10 May 2003, proved before the
  application date.

## Assumptions and readings

* Gross tonnage and length are natural numbers (the text refers to the 1969 and 1966
  Conventions).
* The AFS-Convention's entry into force is a Boolean fact (Art. 2(10) makes the interim period
  end on that date whatever it is).
* Platforms, floating storage units and floating production units are "ships" (Art. 2(4)) but
  are excluded from the survey and certification of Art. 6(1)(a) and (b), which the survey
  regime does not model: it is a function of the thresholds only.
* Not modelled, and named in the articles JSON: Art. 1 (objective), Art. 8 (amendment powers)
  and Art. 9 (COSS committee procedure).
-/

namespace EuLaw.Transport.AntiFouling

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 2(10): the interim period -/

/-- Art. 10 start: 1 July 2003. -/
def interimStart : Date := ⟨2003, 7, 1⟩

/-- Art. 2(10): the interim period runs from 1 July 2003 until the AFS-Convention enters into
    force. -/
def inInterimPeriod (afsConventionInForce : Bool) (d : Date) : Bool :=
  decide (interimStart ≤ d) && !afsConventionInForce

/-- Before 1 July 2003 there is no interim period. -/
theorem before_interim : inInterimPeriod false ⟨2003, 6, 30⟩ = false := by decide

/-- On 1 July 2003, while the Convention is not in force, the interim period has begun. -/
theorem interim_begins : inInterimPeriod false ⟨2003, 7, 1⟩ = true := by decide

/-- Once the Convention is in force the interim period is over. -/
theorem interim_ends : inInterimPeriod true ⟨2003, 7, 1⟩ = false := by decide

/-! ## Art. 3: scope -/

/-- A ship's relation to the Member States, with the Art. 3(1) bases and the Art. 3(2)
    exclusion. -/
structure ShipSituation where
  /-- Art. 3(1)(a): it flies a Member State flag. -/
  fliesMemberStateFlag : Bool
  /-- Art. 3(1)(b): it operates under a Member State's authority. -/
  underMemberStateAuthority : Bool
  /-- Art. 3(1)(c): it calls at a Member State port or offshore terminal. -/
  callsAtMemberStatePort : Bool
  /-- Art. 3(2): a warship, naval auxiliary or other government ship on non-commercial
      service. -/
  governmentNonCommercial : Bool

/-- Art. 3: in scope on any of the three bases, unless it is a government ship on
    non-commercial service. -/
def inScope (s : ShipSituation) : Bool :=
  (s.fliesMemberStateFlag || s.underMemberStateAuthority || s.callsAtMemberStatePort) &&
    !s.governmentNonCommercial

/-- A merchant ship calling at a Member State port is in scope, even without flag or
    authority. -/
theorem merchant_at_port : inScope ⟨false, false, true, false⟩ = true := rfl

/-- A warship at the same port is not. -/
theorem warship_at_port : inScope ⟨false, false, true, true⟩ = false := rfl

/-- A ship under the flag is in scope without any port call. -/
theorem flagged_ship : inScope ⟨true, false, false, false⟩ = true := rfl

/-- A ship under a Member State's authority is in scope. -/
theorem authorised_ship : inScope ⟨false, true, false, false⟩ = true := rfl

/-- A ship with no link to the Member States is not in scope. -/
theorem unrelated_ship : inScope ⟨false, false, false, false⟩ = false := rfl

/-- Government non-commercial service excludes a ship whatever else it is. -/
theorem government_ship_excluded (a b c : Bool) : inScope ⟨a, b, c, true⟩ = false := by
  cases a <;> cases b <;> cases c <;> rfl

/-! ## Art. 4: prohibition of application -/

/-- Art. 4: the prohibition applies to every ship, but during the interim period only to ships
    under the flag or authority of a Member State. -/
def applicationProhibited (flagOrAuthority : Bool) (interim : Bool) : Bool :=
  !interim || flagOrAuthority

/-- During the interim period a mere port call is not covered (Art. 4, second sentence). -/
theorem port_call_during_interim : applicationProhibited false true = false := rfl

/-- After it, every ship is covered. -/
theorem port_call_after_interim : applicationProhibited false false = true := rfl

/-- A flag or authority ship is covered at any time. -/
theorem flag_ship_always (i : Bool) : applicationProhibited true i = true := by
  cases i <;> rfl

/-! ## Art. 5: bearing of organotin compounds -/

/-- Art. 5: the hull complies when it bears no organotin biocide, or bears a barrier coating
    preventing leaching. -/
def bearingCompliant (bearsOrganotin barrierCoating : Bool) : Bool :=
  !bearsOrganotin || barrierCoating

/-- Organotin without a barrier coating: non-compliant. -/
theorem organotin_without_barrier : bearingCompliant true false = false := rfl

/-- Organotin under a barrier coating: compliant. -/
theorem organotin_with_barrier : bearingCompliant true true = true := rfl

/-- No organotin: compliant either way. -/
theorem no_organotin (b : Bool) : bearingCompliant false b = true := by cases b <;> rfl

/-- Art. 5(1): the rule applies to Member State flag ships whose anti-fouling system was
    applied, changed or replaced after 1 July 2003. -/
def bearingRuleApplies2003 (flagShip changedAfter2003 : Bool) : Bool :=
  flagShip && changedAfter2003

/-- A system unchanged since before 1 July 2003 is outside Art. 5(1). -/
theorem unchanged_not_covered : bearingRuleApplies2003 true false = false := rfl

/-- Art. 5(3): platforms, FSUs and FPSOs built before 1 July 2003 and never dry-docked since are
    excepted. -/
def platformException (isPlatform builtBefore2003 dryDockedSince : Bool) : Bool :=
  isPlatform && builtBefore2003 && !dryDockedSince

/-- A platform built before 2003 is excepted. -/
theorem old_platform_excepted : platformException true true false = true := rfl

/-- Dry-docking ends the exception. -/
theorem dry_docking_ends_exception : platformException true true true = false := rfl

/-- A platform built after 1 July 2003 is not excepted. -/
theorem new_platform_not_excepted : platformException true false false = false := rfl

/-! ## Art. 6(1): survey and certification -/

/-- The three regimes of Art. 6(1)(a) to (c). -/
inductive SurveyRegime where
  | certificate
  | declaration
  | nationalMeasures
  deriving DecidableEq, Repr

/-- Art. 6(1): 400 gross tonnage or more needs a survey and certificate; below that, 24 m or
    more needs an AFS-Declaration; the rest falls under national measures. -/
def surveyRegime (grossTonnage lengthM : Nat) : SurveyRegime :=
  if 400 ≤ grossTonnage then .certificate
  else if 24 ≤ lengthM then .declaration
  else .nationalMeasures

/-- At 400 gross tonnage the certificate regime starts. -/
theorem at_400 : surveyRegime 400 5 = .certificate := rfl

/-- One tonne below with 24 m: a declaration. -/
theorem below_400_long : surveyRegime 399 24 = .declaration := rfl

/-- One tonne below and shorter than 24 m: national measures. -/
theorem below_400_short : surveyRegime 399 23 = .nationalMeasures := rfl

/-- At 400 gross tonnage the length does not matter. -/
theorem length_irrelevant : surveyRegime 400 0 = .certificate := rfl

/-! ## Art. 7: port State control -/

/-- Art. 7: during the interim period, port State control covers Member State flag ships of
    400 gross tonnage or more. -/
def portStateControlApplies (interim : Bool) (grossTonnage : Nat) : Bool :=
  interim && decide (400 ≤ grossTonnage)

/-- 400 gross tonnage during the interim period: controlled. -/
theorem psc_400 : portStateControlApplies true 400 = true := by decide

/-- 399 gross tonnage: not controlled. -/
theorem psc_399 : portStateControlApplies true 399 = false := by decide

/-- Outside the interim period this Article's control no longer applies. -/
theorem psc_outside_interim : portStateControlApplies false 400 = false := rfl

/-! ## Arts. 10 and 11: dates -/

/-- Art. 10: report on the AFS-Convention ratification by 10 May 2004. -/
def reportBy : Date := ⟨2004, 5, 10⟩

/-- Art. 5(2): the bearing prohibition applies from 1 January 2008. -/
def bearingProhibitionFrom : Date := ⟨2008, 1, 1⟩

/-- The report precedes the general bearing prohibition. -/
theorem report_before_prohibition : reportBy < bearingProhibitionFrom := by decide

/-- The application date of 1 July 2003 precedes the 2008 prohibition. -/
theorem interim_before_prohibition : interimStart < bearingProhibitionFrom := by decide

/-- OJ L 115 of 9 May 2003. -/
def publication : Date := ⟨2003, 5, 9⟩

/-- Art. 11: entry into force on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 11 is a one-day offset. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- The Regulation entered into force on 10 May 2003. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2003, 5, 10⟩ := by decide

/-- Entry into force precedes the 1 July 2003 application date. -/
theorem entry_before_application : entryOn publication < interimStart := by decide

/-! ## Art. 1: objective -/

/-- Art. 1: the Regulation reaches ships flying a Member State flag or operating under its
    authority, and any ship sailing to or from a Member State port. -/
def reached (memberStateFlag memberStateAuthority callsAtEuPort : Bool) : Bool :=
  memberStateFlag || memberStateAuthority || callsAtEuPort

theorem foreign_ship_calling : reached false false true = true := rfl

theorem foreign_ship_elsewhere : reached false false false = false := rfl

/-! ## Art. 8: adaptations -/

/-- Art. 8: what may be amended by the Art. 9(2) procedure. -/
def adaptable : List String :=
  ["AFS-Convention references", "AFS-Certificate", "AFS-Declaration", "AFS-Statement of Compliance",
   "Annexes"]

theorem adaptable_count : adaptable.length = 5 := rfl

/-! ## Art. 9: the COSS -/

/-- Art. 9(2): the regulatory procedure, with the Council period of Art. 5(6) of Decision
    1999/468 set at three months. -/
def councilPeriodMonths : Nat := 3

theorem council_three_months : councilPeriodMonths = 3 := rfl

/-- Art. 9(1): the committee is the COSS of Regulation 2099/2002. -/
def committee : String := "COSS (Article 3 of Regulation (EC) No 2099/2002)"

end EuLaw.Transport.AntiFouling
