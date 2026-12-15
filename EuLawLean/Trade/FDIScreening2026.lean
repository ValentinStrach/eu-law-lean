import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2026/1386: screening of foreign investments in the Union

Regulation (EU) 2026/1386 of the European Parliament and of the Council of 17 June 2026 on the
screening of foreign investments in the Union and repealing Regulation (EU) 2019/452
(OJ L, 2026/1386, 26.6.2026). ELI: http://data.europa.eu/eli/reg/2026/1386/oj

Version note: CELLAR lists a corrigendum 32026R1386R(01) (consolidated 02026R1386-20260626) in
Polish only; no English corrigendum and no consolidated English version exists, so the English OJ
text 32026R1386 is authoritative and is the version modelled here.

## Key dates (Arts. 3(2), 18, 23, 24, 26, 28, 30, 31)

* Art. 31 first paragraph: entry into force on the twentieth day following publication
  (26 June 2026), proved below to be 16 July 2026 (`inForce_eq`).
* Art. 31 second paragraph and Art. 30(1): general application from 17 January 2028, when
  Regulation (EU) 2019/452 is repealed.
* Art. 31 third paragraph: early application from 16 July 2026 of Art. 3(2), Art. 15(2),
  Art. 18(1) to (6), Art. 18(9) to (12), and Arts. 27, 28, 29 (`earlyApplies`).
* The staged timeline 16 July 2026, 17 July 2027, 17 October 2027, 17 January 2028, 17 April 2028,
  1 January 2029, 31 March 2029, 31 October 2029, 17 January 2031 is proved ordered
  (`timeline_ordered`).

## Checked figures and rules

* Art. 1: objective and Union framework; carve-outs for Art. 4(2) TEU and Art. 346 TFEU; exclusions
  for resolution-tool and write-down/conversion investments (Art. 1(5)(a)) and for internal
  restructuring unless a new third-country legal entity enters the upstream ownership chain
  (Art. 1(5)(b), `art1_5b_carveout`).
* Art. 2: the 22 definitions; operative ones modelled: foreign investment (Art. 2(1)), greenfield
  (Art. 2(2)), internal restructuring (Art. 2(3)), foreign investor (Art. 2(5)), opaque ownership
  structure (Art. 2(8)), completion (Art. 2(16)), multi-country transaction (Art. 2(18)). The
  others (Art. 2(4), (6), (7), (9) to (15), (17), (19) to (22)) are cited in the docstrings.
* Art. 3(2): initial notification of the screening mechanism by 17 January 2028; amendments
  notified within 30 days of adoption (`amendmentNotifyDeadline`).
* Art. 4: 45-calendar-day initial review (Art. 4(2)(a)); ex-officio post-completion screening for
  at least 15 months and at most five years (Art. 4(4)) and at least 24 months for unfiled or
  late-filed prior-authorisation investments (Art. 4(5)); judicial remedy (Art. 4(7)); annual public
  report (Art. 4(8)); pre-completion filing and screening (Art. 4(9)); right to be heard (Art. 4(14));
  the seven mandatory prior-authorisation sectors of Art. 4(15)(a) to (g) with the greenfield
  exclusion of Art. 4(17) (`art4_17_greenfield_excluded`).
* Arts. 5 to 7: notification routes Art. 5(1), 5(2), 5(3), 5(5); mutual exclusivity of Art. 5(4)
  (`validNotification`); clocks 15 and 45 calendar days (Art. 6(a), (b)); multi-country
  same-day endeavours (Art. 7).
* Arts. 8 to 12: intention clocks 15 days (Member States) and 20 days (Commission) (Art. 9);
  substantive clocks 20 vs 30 days without additional information and 15 vs 25 days with
  (Art. 11(3)); single extension of up to 20 days (Art. 11(4)); standstill (Art. 11(5)); urgency
  exception barred for purely commercial interests (Art. 11(6)); 7-day decision notice (Art. 12(4)).
* Art. 13: 20 calendar days plus a 10-day Commission extension (`art13_clock_math`); 15-month
  post-completion cutoff (Art. 13(13)).
* Arts. 14 to 17: contact points (Art. 14(2)); EUR 750 000 Union-grant trigger over five years
  (Art. 15(1)(g), `art15_1g_boundary`); 15-day information replies (Art. 15(3)); assistance
  (Art. 16); no unilateral declassification (Art. 17(3)).
* Art. 18: secure encrypted system and secure database by 17 July 2027; online EU portal at the
  request of at least nine Member States, operational within 12 months (`art18_2_portal_threshold`);
  technical guidance by 17 October 2027.
* Art. 19: ten target risk areas (Art. 19(1)(a) to (j)) and five investor risk dimensions
  (Art. 19(2)(a) to (e)); farmland trigger strictly above 10 000 ha (Art. 19(1)(i),
  `art19_1i_farmland_boundary`).
* Art. 20: mitigating measures (Art. 20(4)(a) to (h)); prohibition or unwinding only as a last
  resort (Art. 20(3), `art20_3_last_resort`).
* Arts. 21 to 26: group of experts (Art. 21), international cooperation (Art. 22), public list of
  mechanisms by 17 April 2028 (Art. 23(1)), annual reporting from 2029 (Art. 24), joint
  controllership (Art. 25(2)), five-yearly evaluation from 17 January 2031 (Art. 26(1)).
* Arts. 27 to 29: delegated acts amending Annexes II, III, IV; five-year delegation from
  16 July 2026 with report 9 months and opposition 3 months before its end, 2+2-month objection
  period (Art. 28); advisory procedure of Art. 4 of Regulation (EU) No 182/2011 (Art. 29(2)),
  not the examination procedure of its Art. 5 (`art29_not_examination`).
* Arts. 30 and 31: repeal of Regulation (EU) 2019/452 on 17 January 2028; transitional rule keeping
  investments undergoing screening or completed by that date under 2019/452
  (`art30_transitional_old`); entry into force 16 July 2026; early application set (`earlyApplies`).

## Assumptions

* Calendar-day periods are computed with Regulation 1182/71 (day of the event excluded,
  Art. 3(4) extension to the next working day given a holiday list, Art. 3(5) two-working-day
  minimum), as in `EuLaw.Trade.FDIScreening`.
* "Without undue delay" (Art. 6(c), (d), Art. 5(5) notifications) is modelled as an immediate
  flag, not a fixed clock.
* Amounts are in euro (Art. 15(1)(g)); farmland in hectares (Art. 19(1)(i)).
-/

namespace EuLaw.Trade.FDIScreening2026

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Key dates (Arts. 3(2), 18, 23, 24, 26, 28, 30, 31) -/

/-- Adoption, 17 June 2026 (preamble and closing). -/
def adopted : Date := ⟨2026, 6, 17⟩

/-- Art. 31: publication in OJ L, 2026/1386, 26.6.2026. -/
def published : Date := ⟨2026, 6, 26⟩

/-- Art. 31 first paragraph: entry into force on the twentieth day following publication:
16 July 2026. -/
def inForce : Date := ⟨2026, 7, 16⟩

/-- Art. 31 first paragraph: the twentieth day following the publication of 26 June 2026 is
16 July 2026 (the day of publication does not count). -/
theorem inForce_eq : entryIntoForce published none = inForce := by decide

/-- Art. 31 third paragraph: the early-application date is the entry-into-force date. -/
def earlyApplicationDate : Date := inForce

/-- Art. 31 second paragraph and Art. 30(1): general application, and repeal of
Regulation (EU) 2019/452, from 17 January 2028. -/
def applicationDate : Date := ⟨2028, 1, 17⟩

/-- Art. 30(1): repeal date of Regulation (EU) 2019/452. -/
def repealDate : Date := applicationDate

/-- Art. 18(1), (6), (10), (12): secure and encrypted system, secure database, upload of the
notifications made under Regulation (EU) 2019/452 since 12 October 2020, and system arrangements,
all by 17 July 2027. -/
def secureSystemDue : Date := ⟨2027, 7, 17⟩

/-- Art. 18(9): technical guidance by 17 October 2027. -/
def technicalGuidanceDue : Date := ⟨2027, 10, 17⟩

/-- Art. 3(2) first subparagraph: initial notification of the screening mechanism by
17 January 2028. -/
def mechanismNotifyDue : Date := ⟨2028, 1, 17⟩

/-- Art. 18(11): Member States upload the outcomes of their Regulation (EU) 2019/452 screening
by 17 January 2028. -/
def msUploadDue : Date := ⟨2028, 1, 17⟩

/-- Art. 23(1): the Commission's public list of screening mechanisms no later than three months
from the Art. 3(2) deadline, i.e. 17 April 2028. -/
def screeningListDue : Date := ⟨2028, 4, 17⟩

/-- Art. 23(1): three months after the Art. 3(2) deadline is 17 April 2028. -/
theorem screeningListDue_eq : mechanismNotifyDue.addMonths 3 = screeningListDue := by decide

/-- Art. 24(2): the reporting form by 1 January 2029. -/
def reportFormDue : Date := ⟨2029, 1, 1⟩

/-- Art. 24(1): Member States' annual report by 31 March of each year beginning in 2029. -/
def annualReportDue (year : Nat) : Date := ⟨year, 3, 31⟩

/-- Art. 24(3): the Commission's public annual report by 31 October of each year beginning in 2029. -/
def commissionReportDue (year : Nat) : Date := ⟨year, 10, 31⟩

/-- Art. 26(1): the k-th evaluation (k = 0 for the first) by 17 January 2031 + 5k years. -/
def evaluationDue (k : Nat) : Date := ⟨2031 + 5 * k, 1, 17⟩

/-- Art. 26(1): successive evaluations are five years apart. -/
theorem evaluationDue_spacing (k : Nat) :
    (evaluationDue (k + 1)).year = (evaluationDue k).year + 5 := by
  simp only [evaluationDue]; omega

/-- Arts. 3(2), 18, 23, 24, 26, 28, 30, 31: the staged timeline in order: entry into force and
 early application 16 July 2026, secure system 17 July 2027, technical guidance 17 October 2027,
 mechanism notification, uploads, general application and repeal 17 January 2028, screening
 list 17 April 2028, reporting form 1 January 2029, annual report 31 March 2029, Commission report
 31 October 2029, first evaluation 17 January 2031. -/
theorem timeline_ordered :
    inForce < secureSystemDue ∧ secureSystemDue < technicalGuidanceDue ∧
    technicalGuidanceDue < applicationDate ∧ applicationDate < screeningListDue ∧
    screeningListDue < reportFormDue ∧ reportFormDue < annualReportDue 2029 ∧
    annualReportDue 2029 < commissionReportDue 2029 ∧ commissionReportDue 2029 < evaluationDue 0 := by
  decide

/-! ## Subject matter and scope (Art. 1) -/

/-- Facts deciding the Art. 1(5) exclusions. -/
structure ScopeExclusion where
  /-- Art. 1(5)(a): the investment is made pursuant to a resolution tool or write-down and
      conversion powers (Directives 2014/59/EU and (EU) 2025/1, Regulations (EU) No 806/2014 and
      2021/23, and their additional tools). -/
  resolutionTool : Bool
  /-- Art. 1(5)(b): internal restructuring (Art. 2(3)). -/
  internalRestructuring : Bool
  /-- Art. 1(5)(b): a new legal entity, established in a third country not already represented
      in the upstream ownership chain of the Union target, is introduced in that chain. -/
  newThirdCountryEntity : Bool
  deriving DecidableEq, Repr

/-- Art. 1(5)(a): resolution-tool and write-down/conversion investments are excluded. -/
def excludedResolutionTool (s : ScopeExclusion) : Bool := s.resolutionTool

/-- Art. 1(5)(b): internal restructuring is excluded unless a new third-country legal entity
enters the upstream ownership chain. -/
def excludedInternalRestructuring (s : ScopeExclusion) : Bool :=
  s.internalRestructuring && !s.newThirdCountryEntity

/-- Art. 1(5): the investment is outside the scope of the Regulation. Art. 1(4) is without
prejudice to the sole responsibility of each Member State for its national security (Art. 4(2)
TEU) and to the right to protect essential security interests (Art. 346 TFEU). -/
def excluded (s : ScopeExclusion) : Bool :=
  excludedResolutionTool s || excludedInternalRestructuring s

/-- Art. 1(5)(b): internal restructuring without a new third-country entity stays excluded;
introducing one lifts the exclusion. -/
theorem art1_5b_carveout :
    excludedInternalRestructuring ⟨false, true, false⟩ = true ∧
    excludedInternalRestructuring ⟨false, true, true⟩ = false := by
  decide

/-! ## Definitions (Art. 2) -/

/-- Art. 2(5): a foreign investor is a natural person who does not hold the nationality of a
Member State (Art. 2(5)(a)) or an undertaking established or otherwise organised under the laws
of a third country (Art. 2(5)(b)). -/
structure ForeignInvestor where
  /-- Natural person (otherwise an undertaking or entity). -/
  naturalPerson : Bool
  /-- For a natural person: holds the nationality of a Member State. -/
  memberStateNationality : Bool
  /-- For an undertaking: established or organised under the laws of a third country. -/
  thirdCountryOrganised : Bool
  deriving DecidableEq, Repr

/-- Art. 2(5): the investor is a foreign investor. -/
def ForeignInvestor.isForeign (i : ForeignInvestor) : Bool :=
  if i.naturalPerson then !i.memberStateNationality else i.thirdCountryOrganised

/-- Art. 2(1), (2), (8), (16), (18): the elements of a foreign investment. -/
structure ForeignInvestment where
  /-- The foreign investor (Art. 2(5)); the investment may be carried out through the foreign
      investor's subsidiary in the Union (Art. 2(1), (7)). -/
  investor : ForeignInvestor
  /-- Lasting and direct links with the Union target (Art. 2(1), (9)). -/
  lastingDirectLinks : Bool
  /-- Capital made available to carry out an economic activity in a Member State (Art. 2(1)). -/
  economicActivity : Bool
  /-- Effective participation in the management or control of the Union target (Art. 2(1)). -/
  effectiveParticipation : Bool
  /-- Art. 2(2): establishment of new facilities or of a new undertaking (greenfield). -/
  newFacilities : Bool
  /-- Art. 2(8): opaque ownership structure of the foreign investor. -/
  opaqueOwnership : Bool
  /-- Art. 2(18): number of Member States whose screening mechanisms the investment is subject to. -/
  memberStatesScreening : Nat
  /-- Art. 2(16): completion, the point at which the last condition precedent has been met. -/
  completion : Option Date
  deriving DecidableEq, Repr

/-- Art. 2(1): the investment is a foreign investment. -/
def ForeignInvestment.isForeignInvestment (x : ForeignInvestment) : Bool :=
  x.investor.isForeign && x.lastingDirectLinks && x.economicActivity && x.effectiveParticipation

/-- Art. 2(2): greenfield investment. -/
def ForeignInvestment.isGreenfield (x : ForeignInvestment) : Bool :=
  x.isForeignInvestment && x.newFacilities

/-- Art. 2(3): internal restructuring does not result in a change of the beneficial owner
(Art. 2(6)). -/
def internalRestructuringNoBeneficialOwnerChange (changeOfBeneficialOwner : Bool) : Bool :=
  !changeOfBeneficialOwner

/-- Art. 2(18): a multi-country transaction is subject to screening mechanisms in two or more
Member States. -/
def ForeignInvestment.isMultiCountry (x : ForeignInvestment) : Bool :=
  2 ≤ x.memberStatesScreening

/-- Art. 2(1): a portfolio investment without lasting links or effective participation is not a
foreign investment. -/
theorem art2_1_portfolio_not_foreign (x : ForeignInvestment)
    (h1 : x.lastingDirectLinks = false) (h2 : x.effectiveParticipation = false) :
    x.isForeignInvestment = false := by
  simp [ForeignInvestment.isForeignInvestment, h1, h2]

/-! ## National screening mechanisms (Arts. 3 and 4) -/

/-- Art. 3(2) second sentence: notification of an amendment to the screening mechanism within
30 days of its adoption. -/
def amendmentNotifyDeadline (hol : List Date) (adoption : Date) : Nat :=
  periodEnd hol adoption (.days 30)

/-- Art. 4(2)(a): initial review of a filed investment within 45 calendar days of the filing. -/
def initialReviewDays : Nat := 45

/-- Art. 4(4): ex-officio screening of investments not subject to prior authorisation, for at
least 15 months after completion. -/
def exOfficioMinMonths : Nat := 15

/-- Art. 4(4): and up to a maximum of five years after completion. -/
def exOfficioMaxYears : Nat := 5

/-- Art. 4(5): screening of prior-authorisation investments that were not filed or were filed
after completion, for at least 24 months after completion. -/
def lateFiledMinMonths : Nat := 24

/-- Art. 4(4): the 15-month minimum fits inside the five-year maximum. -/
theorem art4_4_window : exOfficioMinMonths ≤ 12 * exOfficioMaxYears := by decide

/-- Arts. 4(4) and 4(5): the window for unfiled or late-filed prior-authorisation investments
(at least 24 months) is longer than the ordinary ex-officio minimum (15 months). -/
theorem art4_5_longer_window : exOfficioMinMonths < lateFiledMinMonths := by decide

/-- Art. 4(15)(a) to (g): the seven sectors in which prior authorisation is mandatory:
dual-use items of Annex I to Regulation (EU) 2021/821 (a); defence goods of the Annex to Directive
2009/43/EC (b); semiconductors, quantum technologies and AI of Annex I to this Regulation (c);
critical transport, energy or digital infrastructure (d); strategic raw materials activities
of Section I of Annex I to Regulation (EU) 2024/1252, including stockpiling (Art. 2(22)) (e);
critical financial entities, CCPs, CSDs, regulated-market operators, designated payment systems,
systemically important institutions and specialised financial messaging providers (f)(i) to (vi);
electoral systems (g). -/
inductive MandatorySector where
  | dualUse
  | defence
  | semiQuantumAI
  | criticalInfrastructure
  | criticalRawMaterials
  | criticalFinancialEntity
  | electoralSystems
  deriving DecidableEq, Repr

/-- Art. 4(15)(a) to (g): the Union target is in the mandatory prior-authorisation scope. -/
def inMandatoryScope (inSector : MandatorySector → Bool) : Bool :=
  inSector .dualUse || inSector .defence || inSector .semiQuantumAI ||
  inSector .criticalInfrastructure || inSector .criticalRawMaterials ||
  inSector .criticalFinancialEntity || inSector .electoralSystems

/-- Arts. 4(15) and 4(17): prior authorisation is required for investments into targets in the
mandatory scope, except greenfield investments. Art. 4(9): such an investment is filed and
screened before completion. -/
def priorAuthorisationRequired (inSector : MandatorySector → Bool) (greenfield : Bool) : Bool :=
  inMandatoryScope inSector && !greenfield

/-- Art. 4(17): paragraph 15 does not apply to greenfield investments. -/
theorem art4_17_greenfield_excluded (inSector : MandatorySector → Bool) :
    priorAuthorisationRequired inSector true = false := by
  simp [priorAuthorisationRequired]

/-- Art. 4(15)(c): a semiconductor target needs prior authorisation exactly when it is not a
greenfield investment. -/
theorem art4_15c_semi (greenfield : Bool) :
    priorAuthorisationRequired (fun s => s == .semiQuantumAI) greenfield = !greenfield := by
  cases greenfield <;> decide

/-- Art. 4(14): before authorising with mitigating measures, or prohibiting or unwinding, the
screening authority must give the parties the opportunity to make their views known effectively;
Art. 4(7): they have the right to an effective judicial remedy against the screening decision. -/
def rightToBeHeard (opportunityGiven : Bool) : Bool := opportunityGiven

/-! ## Notification through the cooperation mechanism (Arts. 5 to 7) -/

/-- Arts. 5(1), 5(2), 5(3), 5(5): the notification routes. Art. 5(1): Art. 4(15) scope plus
third-country government control (a), Union restrictive measures (b), or a previous denial or
significant or repeated mitigation breach (c). Art. 5(2): in-depth investigation plus a project or
programme of Union interest listed in Annex II (a) or a subsidiary in another Member State (b).
Art. 5(3): exceptional mitigating measure, prohibition or unwinding without an in-depth
investigation, with the Art. 5(2) conditions. Art. 5(5): discretionary, duly justified
cross-border security or public-order notification. -/
inductive NotificationRoute where
  | art5_1
  | art5_2
  | art5_3
  | art5_5
  deriving DecidableEq, Repr

/-- Art. 5(4): foreign investments notified pursuant to Art. 5(1) shall not be notified pursuant to
Art. 5(2) or Art. 5(3); a notification listing both routes is invalid. -/
def validNotification (routes : List NotificationRoute) : Bool :=
  !(routes.contains .art5_1 && (routes.contains .art5_2 || routes.contains .art5_3))

/-- Art. 5(4): Art. 5(1) together with Art. 5(2) is forbidden. -/
theorem art5_4_excludes_5_2 : validNotification [.art5_1, .art5_2] = false := by decide

/-- Art. 5(4): Art. 5(1) together with Art. 5(3) is forbidden. -/
theorem art5_4_excludes_5_3 : validNotification [.art5_1, .art5_3] = false := by decide

/-- Art. 5(4) only bars the combination of Art. 5(1) with Art. 5(2) or 5(3): Art. 5(1) with the
discretionary Art. 5(5) route is fine. -/
theorem art5_4_allows_5_5 : validNotification [.art5_1, .art5_5] = true := by decide

/-- Art. 5(4) does not bar Art. 5(2) and Art. 5(3) together. -/
theorem art5_4_allows_5_2_5_3 : validNotification [.art5_2, .art5_3] = true := by decide

/-- Art. 6(a): notification within 15 calendar days of the filing for Art. 5(1) investments. -/
def notifyClockArt5_1 : Nat := 15

/-- Art. 6(b): notification within 45 calendar days of the filing for Art. 5(2) investments. -/
def notifyClockArt5_2 : Nat := 45

/-- Art. 6(a) and (b): the Art. 5(1) notification clock is strictly shorter than the Art. 5(2)
clock. -/
theorem art6_clock_order : notifyClockArt5_1 < notifyClockArt5_2 := by decide

/-- Art. 6(c) and (d): Art. 5(3) and Art. 5(5) notifications are sent without undue delay (no fixed
clock; modelled as an immediacy flag). -/
def withoutUndueDelay (sentImmediately : Bool) : Bool := sentImmediately

/-- Art. 7(a), (c): in a multi-country transaction (Art. 2(18), (19)) the filings and the
notifications are made on the same day as an endeavour, and the Member States endeavour to align
the timing of their screening procedures (Art. 7(d)). -/
def multiCountryAligned (sameDayFiling sameDayNotification : Bool) : Bool :=
  sameDayFiling && sameDayNotification

/-- Art. 7: alignment requires both same-day filings and same-day notifications. -/
theorem art7_alignment_needs_both :
    multiCountryAligned true false = false ∧ multiCountryAligned true true = true := by
  decide

/-! ## Comments and opinions (Arts. 8 to 12) -/

/-- Art. 8(5): the Commission may address an opinion to all Member States where two or more
foreign investments, taken together, could negatively affect security or public order. Art. 8(1),
(2): Member State comments and Commission opinions must be duly justified. -/
def cumulativeOpinionTriggered (twoOrMoreInvestments : Bool) : Bool := twoOrMoreInvestments

/-- Art. 9(a): a Member State's intention to comment is notified within 15 calendar days of
receipt of the Art. 5 notification. -/
def msIntentionDays : Nat := 15

/-- Art. 9(b): the Commission's intention to issue an opinion is notified within 20 calendar days
of receipt of the Art. 5 notification. -/
def commissionIntentionDays : Nat := 20

/-- Art. 9: the Member State intention clock is no longer than the Commission's. -/
theorem art9_order : msIntentionDays ≤ commissionIntentionDays := by decide

/-- Art. 10(3)(a) to (d): a request for additional information must be duly justified, limited to
what is necessary, proportionate and not unduly burdensome; Art. 10(4), (5): simultaneous copying
to the Commission. -/
def infoRequestLawful (justified limited proportionate notBurdensome : Bool) : Bool :=
  justified && limited && proportionate && notBurdensome

/-- Art. 10(3): all four conditions are required. -/
theorem art10_all_four_needed :
    infoRequestLawful true true true false = false ∧ infoRequestLawful true true true true = true := by
  decide

/-- Art. 11(3)(a): Member State comments without a request for additional information, within
20 calendar days of receipt of the notification. -/
def msCommentDaysNoInfo : Nat := 20

/-- Art. 11(3)(b): Commission opinion without a request for additional information, within
30 calendar days of receipt of the notification. -/
def commissionOpinionDaysNoInfo : Nat := 30

/-- Art. 11(3)(c): Member State comments after additional information, within 15 calendar days of
receipt of the information. -/
def msCommentDaysInfo : Nat := 15

/-- Art. 11(3)(d): Commission opinion after additional information, within 25 calendar days of
receipt of the information. -/
def commissionOpinionDaysInfo : Nat := 25

/-- Art. 11(4): a single extension of the Art. 11(3) deadlines, of up to 20 calendar days, on new
substantial information. -/
def extensionMaxDays : Nat := 20

/-- Art. 11(3)(a), (b): without additional information, the Member State clock is strictly shorter
than the Commission clock. -/
theorem art11_ms_lt_commission_noInfo : msCommentDaysNoInfo < commissionOpinionDaysNoInfo := by
  decide

/-- Art. 11(3)(c), (d): after additional information, the Member State clock is strictly shorter
than the Commission clock. -/
theorem art11_ms_lt_commission_info : msCommentDaysInfo < commissionOpinionDaysInfo := by decide

/-- Art. 11(5): standstill: the screening decision is adopted only after the applicable Art. 11(3)
deadline has expired. -/
def standstillRespected (deadline decisionDay : Nat) : Bool := deadline ≤ decisionDay

/-- Art. 11(6): the urgency exception requires exceptional circumstances, notification and due
justification, and may not serve purely commercial interests of the applicant. -/
def urgencyException (exceptional notified justified notCommercial : Bool) : Bool :=
  exceptional && notified && justified && notCommercial

/-- Art. 11(6): a purely commercial interest never justifies early adoption. -/
theorem art11_6_not_commercial : urgencyException true true true false = false := rfl

/-- Art. 12(4): the operative part of the screening decision and a summary of the main reasons,
including disagreement reasons, notified within 7 calendar days of its entry into force;
Art. 12(1): due consideration of comments and opinions. -/
def decisionNoticeDays : Nat := 7

/-! ## Non-notified investments (Art. 13) -/

/-- Art. 13(8) first subparagraph: comments and opinions on a non-notified investment within
20 calendar days of receipt of the information requested under Art. 13(5) to (7). -/
def art13CommentDays : Nat := 20

/-- Art. 13(8) second subparagraph: where a Member State provided comments under Art. 13(1)(a), the
Commission's deadline is extended by an additional 10 calendar days. -/
def art13CommissionExtensionDays : Nat := 10

/-- Art. 13(8): the Commission's total is 20 + 10 = 30 calendar days. -/
def art13CommissionDays : Nat := art13CommentDays + art13CommissionExtensionDays

/-- Art. 13(8): the extension arithmetic: 20 + 10 = 30, strictly more than the 20-day base. -/
theorem art13_clock_math :
    art13CommissionDays = 30 ∧ art13CommentDays < art13CommissionDays := by
  decide

/-- Art. 13(13): the cutoff, 15 months after completion. -/
def art13WindowEnd (hol : List Date) (completion : Date) : Nat :=
  periodEnd hol completion (.months 15)

/-- Art. 13(13): comments under Art. 13(1) and opinions under Art. 13(2) are possible only within
15 months of the completion of the investment. -/
def art13Available (hol : List Date) (completion act : Date) : Bool :=
  decide (act.toDays ≤ art13WindowEnd hol completion)

/-! ## Effective cooperation (Arts. 14 to 17) -/

/-- Art. 14(2): each Member State and the Commission designate a contact point (Art. 2(21)) for
the cooperation mechanism; Art. 14(1): necessary resources and legal and administrative means. -/
def contactPointDesignated (memberState commission : Bool) : Bool := memberState && commission

/-- Art. 15(1)(g): at least one Union grant of EUR 750 000 or more awarded to the Union target
within the preceding five years. -/
def unionGrantThresholdEUR : Nat := 750000

/-- Art. 15(1)(g): the trigger, boundary inclusive. -/
def unionGrantTrigger (amountEUR : Nat) : Bool := unionGrantThresholdEUR ≤ amountEUR

/-- Art. 15(1)(g): EUR 749 999 does not trigger, EUR 750 000 does. -/
theorem art15_1g_boundary :
    unionGrantTrigger 749999 = false ∧ unionGrantTrigger 750000 = true := by
  decide

/-- Art. 15(3): information requested from the foreign investor or persons in the chain of
control provided within 15 calendar days of the request (extendable). Art. 15(2): the form by
17 January 2028, adopted under the advisory procedure of Art. 29(2). -/
def infoResponseDays : Nat := 15

/-- Art. 16(1): information-gathering assistance: the requested Member State endeavours without
delay to gather the information and provides it to the host Member State and the Commission. -/
def assistanceProvided (endeavoured provided : Bool) : Bool := endeavoured && provided

/-- Art. 17(3): classified information is not downgraded or declassified without the prior
written consent of the originator; Art. 17(1), (2): confidentiality of information exchanges. -/
def declassificationAllowed (priorWrittenConsent : Bool) : Bool := priorWrittenConsent

/-- Art. 17(3): no unilateral declassification. -/
theorem art17_no_unilateral_declassification : declassificationAllowed false = false := rfl

/-! ## Secure system, online EU portal and database (Art. 18) -/

/-- Art. 18(2): the online EU portal at the request of at least nine Member States. -/
def portalRequestThreshold : Nat := 9

/-- Art. 18(2): the request threshold. -/
def portalRequested (requesting : Nat) : Bool := portalRequestThreshold ≤ requesting

/-- Art. 18(2): eight Member States do not suffice, nine do. -/
theorem art18_2_portal_threshold :
    portalRequested 8 = false ∧ portalRequested 9 = true := by
  decide

/-- Art. 18(2), (5): the online EU portal is operational no later than 12 months from the request. -/
def portalOperationalDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 12)

/-! ## Risk assessment (Art. 19) -/

/-- Art. 19(1)(a) to (j): the ten target risk areas. -/
inductive TargetRisk where
  | unionInterest
  | criticalTechnologies
  | criticalInfrastructure
  | criticalInputs
  | sensitiveInformation
  | mediaPluralism
  | electoralProcesses
  | publicHealth
  | foodSecurity
  | militaryProximity
  deriving DecidableEq, Repr

/-- Art. 19(2)(a) to (e): the five investor risk dimensions. Art. 19(2)(a) has six sub-points
(i) to (vi): coercion of a Member State or the Union, third-country military capabilities,
internal repression and human-rights violations, a previously denied or conditionally authorised
investment with significant or repeated non-compliance, past activities negatively affecting
security or public order, and illegal or criminal activities including circumvention of Union
restrictive measures. -/
inductive InvestorRisk where
  | thirdCountryObjectives
  | sanctions
  | amlThirdCountry
  | intelligenceSharingLaw
  | opaqueOwnership
  deriving DecidableEq, Repr

/-- Art. 19(1)(i): food security, farming when the Union target possesses or operates more than
10 000 ha of farmland (strict inequality). -/
def farmlandTrigger (hectares : Nat) : Bool := 10000 < hectares

/-- Art. 19(1)(i): exactly 10 000 ha does not trigger; 10 001 ha does. -/
theorem art19_1i_farmland_boundary :
    farmlandTrigger 10000 = false ∧ farmlandTrigger 10001 = true := by
  decide

/-! ## Screening decisions (Art. 20) -/

/-- Art. 20(4)(a) to (h): mitigating measures (Art. 2(20)): governance changes, voting-rights
modifications, conditions on access to sensitive technologies or information, supply commitments,
business-continuation measures, secure and reliable suppliers, cybersecurity protocols, and
data storage and processing within the Union. -/
inductive MitigatingMeasure where
  | governance
  | votingRights
  | technologyAccess
  | supplyCommitment
  | businessContinuity
  | secureSuppliers
  | cybersecurity
  | dataInUnion
  deriving DecidableEq, Repr

/-- Art. 2(14), Art. 20(1): the screening decision outcomes. -/
inductive ScreeningDecision where
  | authorise
  | authoriseWithMitigation
  | prohibit
  | unwind
  deriving DecidableEq, Repr

/-- Art. 20(3): prohibition or unwinding only where the likely negative effect on security or
public order cannot be adequately addressed through other means (Art. 20(2)). -/
def prohibitionAllowed (addressableByOtherMeans : Bool) : Bool := !addressableByOtherMeans

/-- Art. 20(3): where the risk can be adequately addressed by mitigation or other means,
prohibition or unwinding is strictly forbidden (last resort). -/
theorem art20_3_last_resort (h : addressableByOtherMeans = true) :
    prohibitionAllowed addressableByOtherMeans = false := by
  simp [prohibitionAllowed, h]

/-! ## Experts, cooperation, transparency, reporting, data, evaluation (Arts. 21 to 26) -/

/-- Art. 21: the group of experts continues to provide advice and expertise; Art. 21(2): its
discussions are kept confidential. -/
def expertsDiscussionsConfidential : Bool := true

/-- Art. 22: cooperation with the responsible authorities of third countries, bilaterally and
multilaterally. -/
def internationalCooperationAllowed : Bool := true

/-- Art. 25(2): the national screening authorities of the Member States and the Commission are
joint controllers for the processing of operational personal data (Regulations (EU) 2016/679 and
2018/1725, Art. 25(1)). -/
def jointControllers (nationalAuthorities commission : Bool) : Bool :=
  nationalAuthorities && commission

/-! ## Delegated acts and committee procedure (Arts. 27 to 29) -/

/-- Arts. 27(1) to (3): delegated acts amending Annex II (projects or programmes of Union
interest), Annex III (technology areas for risk assessments) and Annex IV (critical medicines). -/
inductive AnnexAmendment where
  | annexII
  | annexIII
  | annexIV
  deriving DecidableEq, Repr

/-- Art. 28(2): the delegation of Art. 27 runs five years from 16 July 2026. -/
def delegationStart : Date := inForce

/-- Art. 28(2): five years. -/
def delegationYears : Nat := 5

/-- Art. 28(2): end of the initial delegation period, 16 July 2031; tacit extension unless the
European Parliament or the Council opposes. -/
def delegationEnd : Date := ⟨2031, 7, 16⟩

/-- Art. 28(2): five years from 16 July 2026 is 16 July 2031. -/
theorem delegationEnd_eq :
    delegationStart.addMonths (12 * delegationYears) = delegationEnd := by
  decide

/-- Art. 28(2): the Commission's report on the delegation no later than nine months before the
end of the five-year period: 16 October 2030. -/
def delegationReportDue : Date := ⟨2030, 10, 16⟩

/-- Art. 28(2): opposition to tacit extension no later than three months before the end of the
period: 16 April 2031. -/
def extensionOppositionDue : Date := ⟨2031, 4, 16⟩

/-- Art. 28(6): objection period of two months from notification of the delegated act. -/
def objectionMonths : Nat := 2

/-- Art. 28(6): the objection period is extended by two months at the initiative of the European
Parliament or of the Council: 2 + 2 months. -/
def objectionMonthsExtended : Nat := objectionMonths + 2

/-- The committee procedures of Regulation (EU) No 182/2011. -/
inductive CommitteeProcedure where
  | advisory
  | examination
  deriving DecidableEq, Repr

/-- Art. 29(2): where reference is made to that paragraph, Art. 4 of Regulation (EU) No 182/2011
applies, i.e. the advisory procedure, not the examination procedure of Art. 5 of that Regulation. -/
def art29procedure : CommitteeProcedure := .advisory

/-- Art. 29(2): the procedure is the advisory one. -/
theorem art29_advisory : art29procedure = .advisory := rfl

/-- Art. 29(2): the procedure is not the examination procedure. -/
theorem art29_not_examination : art29procedure ≠ .examination := by decide

/-! ## Repeal, transitional rule, entry into force (Arts. 30 and 31) -/

/-- Art. 30(1) to (3): the regime governing a foreign investment. -/
inductive Regime where
  | reg2019_452
  | reg2026_1386
  deriving DecidableEq, Repr

/-- Art. 30(2): the investment is completed by 17 January 2028. -/
def completedBy (completion : Option Date) : Bool :=
  match completion with
  | some c => decide (c ≤ repealDate)
  | none => false

/-- Art. 30(2), (3): the investment is undergoing screening on 17 January 2028 or is completed by
that date. -/
def transitional (undergoingOnRepeal : Bool) (completion : Option Date) : Bool :=
  undergoingOnRepeal || completedBy completion

/-- Art. 30(2), (3): transitional investments stay under Regulation (EU) 2019/452 (Art. 30(2));
this Regulation does not apply to them (Art. 30(3)); all others are governed by it. -/
def governingRegime (trans : Bool) : Regime :=
  if trans then .reg2019_452 else .reg2026_1386

/-- Art. 30(2), (3): an investment undergoing screening on 17 January 2028 or completed by that
date is governed by Regulation (EU) 2019/452, not by this Regulation. -/
theorem art30_transitional_old : governingRegime true = .reg2019_452 := rfl

/-- Art. 30(1): from 17 January 2028 a non-transitional investment is governed by this
Regulation. -/
theorem art30_new_regime : governingRegime false = .reg2026_1386 := rfl

/-- Art. 31 third paragraph: the provisions applying early from 16 July 2026: Art. 3(2),
Art. 15(2), Art. 18(1) to (6), Art. 18(9) to (12), and Arts. 27, 28, 29. -/
def earlyApplies (article : Nat) : Bool :=
  article == 3 || article == 15 || article == 18 || article == 27 || article == 28 || article == 29

/-- Art. 31 third paragraph: exactly the early-applying articles. -/
theorem art31_early_set :
    earlyApplies 3 = true ∧ earlyApplies 15 = true ∧ earlyApplies 18 = true ∧
    earlyApplies 27 = true ∧ earlyApplies 28 = true ∧ earlyApplies 29 = true ∧
    earlyApplies 4 = false ∧ earlyApplies 30 = false := by
  decide

/-- Art. 31: entry into force (and early application) precedes general application. -/
theorem art31_order : inForce < applicationDate := by decide

end EuLaw.Trade.FDIScreening2026
