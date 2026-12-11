import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Competition.MergerProcedure
import EuLawLean.Migration.SchengenBorders
import EuLawLean.Migration.Return

/-!
# Regulation (EU) 2018/1861: the Schengen Information System in the field of border checks

Regulation (EU) 2018/1861 of the European Parliament and of the Council of 28 November 2018 on
the establishment, operation and use of the Schengen Information System (SIS) in the field of
border checks, and amending the Convention implementing the Schengen Agreement, and amending
and repealing Regulation (EC) No 1987/2006, OJ L 312, 7.12.2018, p. 14, ELI
<http://data.europa.eu/eli/reg/2018/1861/oj>, CELEX 32018R1861.

## Version used

Consolidated version 02018R1861-20210803 (CELLAR), which includes Regulation (EU) 2019/817
(M1, interoperability: definitions (22) to (25) of Art. 3, Art. 7(2a), Art. 34(1)(g)),
Regulation (EU) 2021/1152 (M2, ETIAS: Arts. 18b, 36b and 36c, Art. 34(1)(h)) and corrigendum
C1 (OJ L 288, 3.9.2020, p. 29).

CELLAR also records Regulation (EU) 2021/1134 (VIS reform, OJ L 248, 13.7.2021, p. 11), which is
not in the consolidated text. Its text, read on CELLAR in this run, inserts (its Art. 7) an
Art. 18a (logs for interoperability with VIS) and an Art. 36a (connection of Central SIS to the
ESP for the automated processing under Arts. 9a and 22b of Regulation (EC) No 767/2008), from
the start of VIS operations set by the Commission under its Art. 11. That date was not read in
this run, so it is a parameter (`visStart : Option Date`), as is the ETIAS start of Art. 36c(1)
(`etiasStart`); no date is asserted for either.

Start of operations: Commission Implementing Decision (EU) 2023/201 of 30 January 2023
(OJ L 27, 31.1.2023, p. 29), read on CELLAR in this run, Art. 1: "The operations of the Schengen
Information System pursuant to Regulations (EU) 2018/1861 and (EU) 2018/1862 shall start on
7 March 2023."

No judgment of the Court of Justice is linked to the act by CELLAR, and none is cited.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 3: definitions of third-country national (4), match (7), hit (8), biometric data (13).
* Art. 20(2): the 25 data categories, points (a) to (y); point (q) records the basis of the
  alert (Art. 24(2)(a), (b), (c), Art. 24(1)(b), Art. 25).
* Art. 21: proportionality; a decision under Art. 24(1)(a) related to a terrorist offence is
  adequate, relevant and important enough, but the Member State may exceptionally refrain.
* Art. 22(1): minimum data (a), (g), (k), (m), (n) and (q). Art. 22(2): point (e) only when
  strictly necessary.
* Art. 23: one alert per person per Member State; incompatible alerts need SIRENE consultation.
* Art. 24(1)(a): individual assessment, threat to public policy, public security or national
  security, a judicial or administrative decision and a national alert; Art. 24(2): conviction
  in a Member State of an offence carrying a penalty involving deprivation of liberty of at
  least one year, serious grounds (serious criminal offence, including a terrorist offence), or
  circumvention of the law on entry and stay. Art. 24(1)(b): an entry ban issued under
  Directive 2008/115/EC (`EuLaw.Migration.Return.banRule`). Art. 24(3): effect once the person
  has left. Art. 24(4): right of appeal.
* Art. 25: restrictive measures of the Council (including UN Security Council travel bans),
  entered by the Member State holding the Council Presidency at adoption, or the next
  Presidency with access to SIS.
* Art. 26(2): a hit on a beneficiary of free movement triggers immediate consultation.
* Art. 27: prior consultation before granting or extending a residence permit or long-stay
  visa: reply within 10 calendar days; silence means no objection; the final decision rests with
  the granting Member State; a grant leads to deletion (Art. 27(f)). Same consultation as
  Art. 11(4) of the Return Directive (`EuLaw.Migration.Return.consultationRequired`).
* Arts. 28 and 29: prior and a posteriori consultation for holders of a valid residence permit
  or long-stay visa: 14 calendar days from receipt, extendable on reasoned request by at most a
  further 12 calendar days; maintaining the permit bars the alert (Art. 28(f)) or requires its
  immediate deletion (Art. 29(f)). The text says nothing on silence after the deadline.
* Art. 30: a hit on such a holder: the executing Member State informs, the issuing Member State
  runs Art. 29, and entry is decided under Regulation (EU) 2016/399
  (`EuLaw.Migration.SchengenBorders`, transit under its Art. 6(5)(a)).
* Art. 32(2): one to ten flat and one to ten rolled fingerprints, up to two palm prints; quality
  check before entry (Art. 32(1)).
* Art. 33(2): dactyloscopic search allowed in all cases, compulsory when identity cannot be
  ascertained otherwise; Art. 33(3): latent prints from scenes of serious crimes or terrorist
  offences; Art. 33(4): facial images at regular border crossing points once possible.
* Art. 36c(4): data sent to the ETIAS Central System on a new alert: points (a) to (d), (f) to
  (i) and (s) to (v) of Art. 20(2).
* Art. 39: review within three years, five if the national decision is valid for longer than
  three years; shorter national periods; extensions after an individual assessment, each with a
  new review period; automatic deletion otherwise; notice four months in advance; SIRENE
  15-day procedure (Art. 39(7)).
* Art. 40: deletion grounds: decision withdrawn or annulled, consultation under Arts. 27 and 29
  (Art. 24 alerts); end of the restrictive measure (Art. 25 alerts); citizenship of a Member
  State or of a State whose nationals enjoy free movement (any alert); expiry (Art. 39).
* Art. 41(3): offline technical copies at most 48 hours; none for visa authorities except in an
  emergency after the network has been unavailable for more than 24 hours.
* Art. 42(1): national files for at most three years unless national law provides longer.
* Art. 44(5): two working days to report incorrect data; Art. 44(6): two months to agree.
* Art. 46: SIRENE cross-check within 12 hours.
* Art. 49(2): SIRENE files deleted at the latest one year after the alert.
* Art. 50: no transfer to third countries or international organisations.
* Art. 64: Art. 25 of the Schengen Convention deleted. Art. 65: Regulation (EC) No 1987/2006
  repealed from the date of application.
* Art. 66: entry into force on the twentieth day after publication (27 December 2018); the
  Commission decision due by 28 December 2021 (adopted 30 January 2023, a counterexample to
  on-time adoption); application from 7 March 2023; the provisions listed in Art. 66(5)(a)
  from entry into force; Art. 63 point (9) from 28 December 2019 and point (7) from
  28 December 2020; yearly reports from 28 December 2019.

## Assumptions

* Art. 24(2)(a) speaks of an offence "carrying a penalty involving the deprivation of liberty
  of at least one year": the input is the maximum penalty the offence carries, in months, not
  the sentence actually imposed; "at least one year" is 12 months or more.
* Art. 24(2) lists the situations in which the Art. 24(1)(a) threat arises; since Art. 22(1)
  makes point (q) of Art. 20(2) compulsory, an Art. 24(1)(a) alert needs one of them.
* Periods in calendar days (Arts. 27(b), 28(e), 29(e), 39(7)) and the review periods of
  Art. 39(2) are computed with Regulation (EEC, Euratom) No 1182/71 (`periodEnd`, with the
  holiday list as a parameter). SIRENE Bureaux work 24 hours a day, 7 days a week (Art. 7(2)),
  so the plain calendar reading (`plainDeadline`) is also given; they differ at weekends.
* The extension of Arts. 28(e) and 29(e) lengthens the single period running from receipt
  (14 plus at most 12 days), rather than opening a new period after the first one ends.
* A reply under Art. 27 after the 10 days does not displace the Art. 27(c) presumption.
* A reply under Arts. 28(f) and 29(f) maintaining the permit has effect even if late; silence
  after the deadline is left undetermined (`.silent`).
* Art. 32(2): each count is within its range and at least one fingerprint is given.
* Art. 39(2): a national decision without a time limit is "longer than three years"; the new
  review period after an extension runs from the extension decision; an extension decided after
  the review period has ended has no effect.
* Retention limits (Arts. 42(1) and 49(2)) are plain calendar limits (`Date.addMonths`), not
  periods for an act under Regulation 1182/71.
* Art. 40(1)(b) is read with its own text as limited to Art. 24 alerts.

## Not modelled

Arts. 1, 2, 4 to 19 (architecture, costs, security, logs, training, eu-LISA), Arts. 31, 34 to
38 (access by national authorities, Europol, Frontex teams, ETIAS Central Unit, except the data
list of Art. 36c(4)), 43, 45, 47, 48, 51 to 62 (data protection, remedies, supervision,
liability, penalties, statistics, delegation, committee) and Art. 63 (amendments to Regulation
(EC) No 1987/2006). The text served as "Article 27b" in the consolidated version speaks of
"SIS II" and of Regulation (EU) 2016/1624: it appears to be text inserted into Regulation (EC)
No 1987/2006 by Art. 63, not an article of this Regulation, and it is not modelled. Art. 18b
refers to "Articles 36a and 36b" for ETIAS, while the ETIAS articles are 36b and 36c.
-/

namespace EuLaw.Migration.SISBorders

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 64 to 66; Implementing Decision (EU) 2023/201) -/

/-- Art. 66(1): publication in OJ L 312 of 7 December 2018. -/
def published : Date := ⟨2018, 12, 7⟩

/-- Art. 66(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 66(1): 27 December 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 12, 27⟩ := by decide

/-- Art. 66(2): the Commission decision setting the start of operations is due by
    28 December 2021. -/
def startDecisionDeadline : Date := ⟨2021, 12, 28⟩

/-- Art. 66(2): Implementing Decision (EU) 2023/201 was adopted on 30 January 2023. -/
def startDecisionAdopted : Date := ⟨2023, 1, 30⟩

/-- Art. 66(5), first subparagraph, with Art. 1 of Implementing Decision (EU) 2023/201: the
    Regulation applies from 7 March 2023. -/
def operationsStart : Date := ⟨2023, 3, 7⟩

/-- Art. 66(5)(b): point (9) of Art. 63 applies from 28 December 2019. -/
def art63Point9From : Date := ⟨2019, 12, 28⟩

/-- Art. 66(5)(c): point (7) of Art. 63 applies from 28 December 2020. -/
def art63Point7From : Date := ⟨2020, 12, 28⟩

/-- Art. 66(2): the decision came after its deadline (counterexample to "the start decision was
    adopted on time"). -/
theorem decision_late : startDecisionDeadline < startDecisionAdopted := by decide

/-- Art. 66: the dates are in order. -/
theorem dates_ordered :
    published < entryIntoForce ∧ entryIntoForce < art63Point9From ∧
      art63Point9From < art63Point7From ∧ art63Point7From < startDecisionDeadline ∧
      startDecisionAdopted < operationsStart := by decide

/-- Art. 66(5)(a): the provisions that apply from entry into force. -/
def earlyProvisions : List String :=
  ["4(4)", "5", "8(4)", "9(1)", "9(5)", "15(7)", "19", "20(3)", "20(4)", "32(4)", "33(4)",
   "47(4)", "48(6)", "60(6)", "60(9)", "61", "62", "63(1)", "63(2)", "63(3)", "63(4)", "63(5)",
   "63(6)", "63(8)", "66(3)", "66(4)"]

/-- Art. 66(5): the date from which a provision (written as in `earlyProvisions`) applies. -/
def appliesFrom (p : String) : Date :=
  if earlyProvisions.contains p then entryIntoForce
  else if p == "63(9)" then art63Point9From
  else if p == "63(7)" then art63Point7From
  else operationsStart

/-- Art. 66(4): the yearly report due by 28 December 2019 and each year after, until the
    start decision (`k = 0` is 2019). -/
def reportDue (k : Nat) : Date := ⟨2019 + k, 12, 28⟩

/-- Art. 66(4): the reports due before the decision of 30 January 2023 (2019 to 2022). -/
def reportsDue : List Date :=
  (List.range 4).map reportDue |>.filter (fun d => decide (d < startDecisionAdopted))

/-- Art. 66(2)(a) to (c): the conditions verified before the start decision. -/
structure StartConditions where
  /-- Art. 66(2)(a): implementing acts adopted. -/
  implementingActs : Bool
  /-- Art. 66(2)(b): Member States have notified their technical and legal arrangements. -/
  memberStatesReady : Bool
  /-- Art. 66(2)(c): eu-LISA has notified the completion of testing. -/
  testingDone : Bool
  deriving DecidableEq, Repr

/-- Art. 66(2): the Commission may set the start date only when all conditions are met. -/
def StartConditions.met (c : StartConditions) : Bool :=
  c.implementingActs && c.memberStatesReady && c.testingDone

/-- Art. 65 and Art. 66(5): the act governing refusal-of-entry alerts on a date. -/
inductive Regime where
  /-- Regulation (EC) No 1987/2006 (SIS II), repealed by Art. 65. -/
  | reg1987_2006
  /-- This Regulation. -/
  | reg2018_1861
  deriving DecidableEq, Repr

/-- Art. 65: Regulation 1987/2006 is repealed from the date of application of this Regulation. -/
def regime (d : Date) : Regime :=
  if operationsStart ≤ d then .reg2018_1861 else .reg1987_2006

/-- Art. 64: Art. 25 of the Schengen Convention is deleted from the date of application
    (Art. 64 is not among the early provisions of Art. 66(5)(a)). -/
def cisaArt25InForce (d : Date) : Bool := decide (d < operationsStart)

/-- Arts. 18a and 36a (inserted by Regulation (EU) 2021/1134, Art. 7) and Art. 36c(1): a feature
    starting on a date set by the Commission, `none` when that date is not known. -/
def startedBy (start : Option Date) (d : Date) : Bool :=
  match start with
  | none => false
  | some s => decide (s ≤ d)

/-! ## Definitions (Art. 3) -/

/-- Art. 3(4): a third-country national is neither a Union citizen nor a beneficiary of
    equivalent free movement rights under an agreement with third countries. -/
def isThirdCountryNational (unionCitizen equivalentFreeMovement : Bool) : Bool :=
  !unionCitizen && !equivalentFreeMovement

/-- Art. 3(7) and (8): facts about a search in SIS. -/
structure Search where
  /-- Art. 3(7)(a): search conducted by an end-user. -/
  byEndUser : Bool
  /-- Art. 3(7)(b): it revealed an alert entered by another Member State. -/
  alertByOtherState : Bool
  /-- Art. 3(7)(c): the alert data match the search data. -/
  dataMatch : Bool
  /-- Art. 3(8)(a)(i): confirmed by the end-user. -/
  confirmedByEndUser : Bool
  /-- Art. 3(8)(a)(ii): the match was based on a comparison of biometric data. -/
  biometric : Bool
  /-- Art. 3(8)(a)(ii): confirmed by the competent authority under national procedures. -/
  confirmedByAuthority : Bool
  /-- Art. 3(8)(b): further actions are requested. -/
  furtherActions : Bool
  deriving DecidableEq, Repr

/-- Art. 3(7): a match. -/
def Search.isMatch (s : Search) : Bool := s.byEndUser && s.alertByOtherState && s.dataMatch

/-- Art. 3(8): a hit is a confirmed match on which further actions are requested. -/
def Search.isHit (s : Search) : Bool :=
  s.isMatch && (s.confirmedByEndUser || (s.biometric && s.confirmedByAuthority)) &&
    s.furtherActions

/-- Art. 3(8): every hit is a match. -/
theorem hit_isMatch (s : Search) (h : s.isHit = true) : s.isMatch = true := by
  simp only [Search.isHit, Bool.and_eq_true] at h
  exact h.1.1

/-! ## Data categories (Arts. 20, 22 and 36c(4)) -/

/-- Art. 20(2)(a) to (y): the data an alert on a person may contain. -/
inductive Field where
  /-- (a) surnames. -/
  | surnames
  /-- (b) forenames. -/
  | forenames
  /-- (c) names at birth. -/
  | namesAtBirth
  /-- (d) previously used names and aliases. -/
  | previousNames
  /-- (e) specific, objective, physical characteristics not subject to change. -/
  | physicalCharacteristics
  /-- (f) place of birth. -/
  | placeOfBirth
  /-- (g) date of birth. -/
  | dateOfBirth
  /-- (h) gender. -/
  | gender
  /-- (i) nationalities. -/
  | nationalities
  /-- (j) armed, violent, absconded, suicide risk, threat to public health, terrorism. -/
  | warnings
  /-- (k) reason for the alert. -/
  | reason
  /-- (l) authority which created the alert. -/
  | authority
  /-- (m) reference to the decision giving rise to the alert. -/
  | decisionReference
  /-- (n) action to be taken in the case of a hit. -/
  | action
  /-- (o) links to other alerts (Art. 48). -/
  | links
  /-- (p) family member of a Union citizen or other free movement beneficiary (Art. 26). -/
  | freeMovement
  /-- (q) basis of the decision (`AlertBasis`). -/
  | basis
  /-- (r) type of offence. -/
  | offenceType
  /-- (s) category of identification documents. -/
  | documentCategory
  /-- (t) country of issue of identification documents. -/
  | documentCountry
  /-- (u) numbers of identification documents. -/
  | documentNumber
  /-- (v) date of issue of identification documents. -/
  | documentIssueDate
  /-- (w) photographs and facial images. -/
  | photographs
  /-- (x) dactyloscopic data. -/
  | dactyloscopic
  /-- (y) copy of the identification documents. -/
  | documentCopy
  deriving DecidableEq, Repr

/-- Art. 20(2): all 25 categories, in the order of the text. -/
def allFields : List Field :=
  [.surnames, .forenames, .namesAtBirth, .previousNames, .physicalCharacteristics,
   .placeOfBirth, .dateOfBirth, .gender, .nationalities, .warnings, .reason, .authority,
   .decisionReference, .action, .links, .freeMovement, .basis, .offenceType,
   .documentCategory, .documentCountry, .documentNumber, .documentIssueDate, .photographs,
   .dactyloscopic, .documentCopy]

/-- Art. 20(2): points (a) to (y) are 25 categories. -/
theorem allFields_length : allFields.length = 25 := by decide

/-- Art. 3(13) with Art. 20(2)(w) and (x): biometric data are photographs, facial images and
    dactyloscopic data. -/
def Field.biometric : Field → Bool
  | .photographs | .dactyloscopic => true
  | _ => false

/-- Art. 22(1): the minimum set: points (a), (g), (k), (m), (n) and (q). -/
def minimumSet : List Field := [.surnames, .dateOfBirth, .reason, .decisionReference, .action, .basis]

/-- Art. 22(1): the alert contains the minimum set. -/
def minimumMet (fs : List Field) : Bool := minimumSet.all (fs.contains ·)

/-- Art. 22(2): point (e) only when strictly necessary for identification. -/
def physicalOk (fs : List Field) (strictlyNecessary : Bool) : Bool :=
  !fs.contains .physicalCharacteristics || strictlyNecessary

/-- Art. 22: the data allow the alert to be entered. -/
def dataOk (fs : List Field) (strictlyNecessary : Bool) : Bool :=
  minimumMet fs && physicalOk fs strictlyNecessary

/-- Art. 22(1): no biometric datum is in the minimum set (an alert may be entered without
    fingerprints or a photograph). -/
theorem minimumSet_not_biometric : minimumSet.all (fun f => !f.biometric) = true := by decide

/-- Art. 36c(4): the data Central SIS sends to the ETIAS Central System on a new alert for
    refusal of entry and stay: points (a) to (d), (f) to (i) and (s) to (v) of Art. 20(2). -/
def etiasTransmitted : List Field :=
  [.surnames, .forenames, .namesAtBirth, .previousNames, .placeOfBirth, .dateOfBirth, .gender,
   .nationalities, .documentCategory, .documentCountry, .documentNumber, .documentIssueDate]

/-- Art. 36c(4): no biometric data and not the reason for the alert go to ETIAS. -/
theorem etiasTransmitted_no_biometric :
    etiasTransmitted.all (fun f => !f.biometric) = true ∧ !etiasTransmitted.contains .reason := by
  decide

/-! ## Alerts for refusal of entry and stay (Arts. 21, 23, 24 and 25) -/

/-- Art. 20(2)(q): the basis of the decision for refusal of entry and stay. -/
inductive AlertBasis where
  /-- (q)(i), Art. 24(2)(a): previous conviction. -/
  | conviction
  /-- (q)(ii), Art. 24(2)(b): serious security threat. -/
  | seriousThreat
  /-- (q)(iii), Art. 24(2)(c): circumvention of the law on entry and stay. -/
  | circumvention
  /-- (q)(iv), Art. 24(1)(b): entry ban under Directive 2008/115/EC. -/
  | entryBan
  /-- (q)(v), Art. 25: restrictive measure. -/
  | restrictiveMeasure
  deriving DecidableEq, Repr

/-- Art. 20(2)(q): the provision each basis refers to. -/
def AlertBasis.provision : AlertBasis → String
  | .conviction => "Art. 24(2)(a)"
  | .seriousThreat => "Art. 24(2)(b)"
  | .circumvention => "Art. 24(2)(c)"
  | .entryBan => "Art. 24(1)(b)"
  | .restrictiveMeasure => "Art. 25"

/-- Art. 24(1) and (2): facts about the third-country national and the national decision. -/
structure Art24Facts where
  /-- Art. 24(1)(a): individual assessment including personal circumstances and the
      consequences of refusing entry and stay. -/
  individualAssessment : Bool := false
  /-- Art. 24(1)(a): the assessment concluded to a threat to public policy, public security or
      national security. -/
  threat : Bool := false
  /-- Art. 24(1)(a): judicial or administrative decision refusing entry and stay. -/
  nationalDecision : Bool := false
  /-- Art. 24(1)(a): national alert for refusal of entry and stay issued. -/
  nationalAlert : Bool := false
  /-- Art. 24(2)(a): convicted in a Member State. -/
  convictedInMemberState : Bool := false
  /-- Art. 24(2)(a): the deprivation of liberty the offence carries, in months. -/
  offencePenaltyMonths : Nat := 0
  /-- Art. 24(2)(b): serious grounds for believing a serious criminal offence was committed, or
      clear indications of an intention to commit one. -/
  seriousGrounds : Bool := false
  /-- Art. 21(2) and Art. 24(2)(b): the decision is related to a terrorist offence. -/
  terroristOffence : Bool := false
  /-- Art. 24(2)(c): circumvention, or attempted circumvention, of the law on entry and stay. -/
  circumvention : Bool := false
  /-- Art. 24(1)(b): entry ban issued under procedures respecting Directive 2008/115/EC. -/
  returnEntryBan : Bool := false
  deriving DecidableEq, Repr

/-- Art. 24(2)(a): one year, in months. -/
abbrev convictionThresholdMonths : Nat := 12

/-- Art. 24(2): the situations found in the facts. -/
def art24_2Bases (f : Art24Facts) : List AlertBasis :=
  (if f.convictedInMemberState && decide (convictionThresholdMonths ≤ f.offencePenaltyMonths)
    then [.conviction] else []) ++
  (if f.seriousGrounds then [.seriousThreat] else []) ++
  (if f.circumvention then [.circumvention] else [])

/-- Art. 24(1)(a) with Art. 24(2): the threat condition. -/
def conditionA (f : Art24Facts) : Bool :=
  f.individualAssessment && f.threat && f.nationalDecision && f.nationalAlert &&
    !(art24_2Bases f).isEmpty

/-- Art. 24(1)(b): the entry-ban condition. -/
def conditionB (f : Art24Facts) : Bool := f.returnEntryBan

/-- Art. 20(2)(q): the bases recorded in the alert. -/
def bases (f : Art24Facts) : List AlertBasis :=
  (if conditionA f then art24_2Bases f else []) ++ (if conditionB f then [.entryBan] else [])

/-- Art. 21: the proportionality assessment. -/
structure Proportionality where
  /-- Art. 21(1): the case is adequate, relevant and important enough. -/
  adequate : Bool
  /-- Art. 21(2): an alert is likely to obstruct official or legal inquiries, investigations or
      procedures. -/
  obstructsInquiries : Bool
  deriving DecidableEq, Repr

/-- Arts. 21 and 24(1): the outcome for the Member State. -/
inductive Art24Outcome where
  /-- Art. 24(1): the alert must be entered. -/
  | mustEnter
  /-- Art. 21(2), second sentence: the Member State may exceptionally refrain. -/
  | mayRefrain
  /-- Art. 21(1): not adequate, relevant and important enough. -/
  | notProportionate
  /-- Art. 24(1): neither condition is met. -/
  | noAlert
  deriving DecidableEq, Repr

/-- Arts. 21 and 24(1). -/
def art24Outcome (f : Art24Facts) (p : Proportionality) : Art24Outcome :=
  if !(conditionA f || conditionB f) then .noAlert
  else if conditionA f && f.terroristOffence then
    (if p.obstructsInquiries then .mayRefrain else .mustEnter)
  else if p.adequate then .mustEnter
  else .notProportionate

/-- Art. 24(1): no alert without a condition met. -/
theorem noAlert_iff (f : Art24Facts) (p : Proportionality) :
    art24Outcome f p = .noAlert ↔ (conditionA f || conditionB f) = false := by
  unfold art24Outcome
  cases h : (conditionA f || conditionB f) <;> simp
  · split <;> (try split) <;> simp

/-- Art. 21(2): a terrorist-related Art. 24(1)(a) decision needs no adequacy finding. -/
theorem terrorist_mustEnter (f : Art24Facts) (p : Proportionality) (ha : conditionA f = true)
    (ht : f.terroristOffence = true) (ho : p.obstructsInquiries = false) :
    art24Outcome f p = .mustEnter := by
  simp [art24Outcome, ha, ht, ho]

/-- Art. 24(2)(a): an offence carrying 11 months does not suffice (counterexample to "any
    conviction"). -/
theorem eleven_months_not_enough :
    art24_2Bases { convictedInMemberState := true, offencePenaltyMonths := 11 } = [] := by decide

/-- Art. 24(2)(a): a heavier penalty keeps the conviction basis. -/
theorem conviction_mono (f : Art24Facts) (m : Nat) (hm : f.offencePenaltyMonths ≤ m)
    (h : AlertBasis.conviction ∈ art24_2Bases f) :
    AlertBasis.conviction ∈ art24_2Bases { f with offencePenaltyMonths := m } := by
  by_cases hc : f.convictedInMemberState && decide (convictionThresholdMonths ≤ f.offencePenaltyMonths)
  · have hc' : (f.convictedInMemberState && decide (convictionThresholdMonths ≤ m)) = true := by
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc ⊢
      exact ⟨hc.1, Nat.le_trans hc.2 hm⟩
    simp [art24_2Bases, hc']
  · cases hf : f.seriousGrounds <;> cases hg : f.circumvention <;>
      simp_all [art24_2Bases]

/-- Art. 24(1)(a): the threat condition alone, without a decision and a national alert, does not
    suffice (counterexample). -/
theorem threat_needs_decision :
    conditionA { individualAssessment := true, threat := true, seriousGrounds := true } = false := by
  decide

/-- Art. 24(1)(b) with Art. 11 of Directive 2008/115/EC: whether an entry ban is issued, assuming
    the Member State follows the Directive (`optionalIssued` is its choice for an optional ban). -/
def entryBanIssued (b : Return.BanFacts) (optionalIssued : Bool) : Bool :=
  match Return.banRule b with
  | .mandatory => true
  | .optional => optionalIssued
  | .prohibited => false

/-- Art. 24(1)(b): a mandatory entry ban under Art. 11(1) of the Return Directive leads to an
    alert, subject only to the proportionality test of Art. 21(1). -/
theorem mandatory_ban_alert (b : Return.BanFacts) (o : Bool) (p : Proportionality)
    (h : Return.banRule b = .mandatory) :
    art24Outcome { returnEntryBan := entryBanIssued b o } p ≠ .noAlert := by
  simp [art24Outcome, entryBanIssued, h, conditionB]
  cases p.adequate <;> simp

/-- Art. 24(1)(b): no entry ban under Art. 11(3), second subparagraph, of the Return Directive
    (trafficking victims), so no alert on that basis. -/
theorem trafficking_no_alert :
    conditionB { returnEntryBan := entryBanIssued ⟨true, false, true, false, false⟩ true } = false := by
  decide

/-- Art. 24(3): the alert takes effect once the person has left the territory of the Member
    States, or as soon as possible on clear indications that he or she has left. -/
def takesEffect (left clearIndications : Bool) : Bool := left || clearIndications

/-- Art. 24(4): a person subject to a decision under Art. 24(1) has the right to appeal before
    a court. -/
def rightToAppeal (f : Art24Facts) : Bool := conditionA f || conditionB f

/-- Art. 25(1): an alert on a restrictive measure is entered when data quality allows. -/
def art25Alert (restrictiveMeasure dataQuality : Bool) : Bool := restrictiveMeasure && dataQuality

/-- Art. 25(2): the Member State responsible: the Presidency at the adoption of the measure, or
    the next Presidency with access to SIS and to these alerts. `presidencies` lists the
    Presidency at adoption first, then the following ones. -/
def responsibleState {α : Type} (presidencies : List α) (hasAccess : α → Bool) : Option α :=
  presidencies.find? hasAccess

/-- Art. 25(2): the responsible Member State has access to SIS. -/
theorem responsible_hasAccess {α : Type} (ps : List α) (acc : α → Bool) (s : α)
    (h : responsibleState ps acc = some s) : acc s = true :=
  List.find?_some h

/-- Art. 25(2): the Presidency at adoption is responsible when it has access. -/
theorem presidency_first {α : Type} (p : α) (ps : List α) (acc : α → Bool) (h : acc p = true) :
    responsibleState (p :: ps) acc = some p := by
  simp [responsibleState, List.find?, h]

/-- Art. 26(2): a hit on an Art. 24 alert on a beneficiary of free movement requires immediate
    consultation of the issuing Member State. -/
def art26Consultation (beneficiary hitOnArt24Alert : Bool) : Bool :=
  beneficiary && hitOnArt24Alert

/-- Art. 23: the outcome when a Member State wishes to enter an alert. -/
inductive Art23Outcome where
  /-- Art. 23(3): no incompatibility, or no earlier alert: the alert may be entered. -/
  | enter
  /-- Art. 23(2): only one alert per person per Member State. -/
  | duplicate
  /-- Art. 23(3): incompatible alerts: SIRENE Bureaux consult each other. -/
  | consult
  deriving DecidableEq, Repr

/-- Art. 23(2) and (3): `issuers` are the Member States with an alert on the person. -/
def art23 {α : Type} [BEq α] (issuers : List α) (ms : α) (incompatible : Bool) : Art23Outcome :=
  if issuers.contains ms then .duplicate
  else if !issuers.isEmpty && incompatible then .consult
  else .enter

/-! ## Consultation procedures (Arts. 27 to 30) -/

/-- Helper for Arts. 27 to 29: a period of more days never ends earlier (two days or more). -/
theorem periodEnd_days_le (hol : List Date) (event : Date) {a b : Nat} (ha : 2 ≤ a)
    (h : a ≤ b) : periodEnd hol event (.days a) ≤ periodEnd hol event (.days b) := by
  have h1 := nextWorkingDay_mono hol (show event.toDays + a ≤ event.toDays + b by omega)
  have hta : (Period.days a).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  have htb : (Period.days b).twoDaysOrMore = true := by simp [Period.twoDaysOrMore]; omega
  unfold periodEnd
  simp only [hta, htb, ↓reduceIte, Period.lastDay] at *
  omega

/-- Art. 27(b): the issuing Member State replies within 10 calendar days of the request
    (Regulation 1182/71). -/
def art27Deadline (hol : List Date) (request : Date) : Date :=
  periodEndDate hol request (.days 10)

/-- Assumption (Art. 7(2): SIRENE Bureaux work every day): the plain calendar end of a period of
    `n` days, without the Art. 3(4) extension of Regulation 1182/71. -/
def plainDeadline (event : Date) (n : Nat) : Date := event.addDays n

/-- Art. 27 with Art. 11(4) of Directive 2008/115/EC: consultation applies when a Member State
    considers granting or extending a permit to a person with an alert by another Member State. -/
def art27Applies (alertByOther permitConsidered : Bool) : Bool := alertByOther && permitConsidered

/-- Art. 27 and Art. 11(4) of the Return Directive set the same trigger. -/
theorem art27_matches_return (a p : Bool) :
    art27Applies a p = Return.consultationRequired a p := rfl

/-- Art. 27(b) and (c): the position of the issuing Member State. -/
inductive Art27Position where
  /-- Art. 27(b): it objected in time. -/
  | objection
  /-- Art. 27(b): it replied in time without objecting. -/
  | noObjection
  /-- Art. 27(c): no reply by the deadline means no objection. -/
  | deemedNoObjection
  /-- Art. 27(b): the period is still running. -/
  | pending
  deriving DecidableEq, Repr

/-- Art. 27(b) and (c): `reply` is the date of the reply and whether it objects. -/
def art27Position (hol : List Date) (request asOf : Date) (reply : Option (Date × Bool)) :
    Art27Position :=
  let dl := art27Deadline hol request
  match reply with
  | some (d, objects) =>
      if d ≤ asOf ∧ d ≤ dl then (if objects then .objection else .noObjection)
      else if dl < asOf then .deemedNoObjection else .pending
  | none => if dl < asOf then .deemedNoObjection else .pending

/-- Art. 27, last sentence: the final decision rests with the granting Member State; even an
    objection does not bar the grant (counterexample to a veto). -/
def art27MayGrant (_ : Art27Position) : Bool := true

/-- Art. 27(f) and Art. 40(1)(b): when the granting Member State intends to grant or has granted,
    the issuing Member State deletes the alert. -/
def art27DeletesAlert (grantIntendedOrDecided : Bool) : Bool := grantIntendedOrDecided

/-- Arts. 28(e) and 29(e): the extension is at most a further 12 calendar days. -/
abbrev maxExtension : Nat := 12

/-- Arts. 28(e) and 29(e): the response period: 14 calendar days from receipt, plus `ext`
    days (at most 12) on a reasoned request (Regulation 1182/71). -/
def responseDeadline (hol : List Date) (receipt : Date) (ext : Nat) : Date :=
  periodEndDate hol receipt (.days (14 + min ext maxExtension))

/-- Arts. 28(e) and 29(e): an extension beyond 12 days has no effect. -/
theorem extension_capped (hol : List Date) (r : Date) (ext : Nat) (h : maxExtension ≤ ext) :
    responseDeadline hol r ext = responseDeadline hol r maxExtension := by
  simp [responseDeadline, Nat.min_eq_right h]

/-- Arts. 27(b), 28(e) and 29(e): the 10-day reply period never ends after the 14-day period,
    which never ends after the extended one. -/
theorem deadlines_ordered (hol : List Date) (r : Date) (ext : Nat) :
    periodEnd hol r (.days 10) ≤ periodEnd hol r (.days 14) ∧
      periodEnd hol r (.days 14) ≤ periodEnd hol r (.days (14 + min ext maxExtension)) :=
  ⟨periodEnd_days_le hol r (by decide) (by decide),
   periodEnd_days_le hol r (by decide) (by omega)⟩

/-- Arts. 28(e) and 29(e): the granting Member State's decision. -/
inductive GrantingDecision where
  /-- Arts. 28(f) and 29(f): it maintains the permit or long-stay visa. -/
  | maintains
  /-- Arts. 28(c) and 29(c): it withdraws the permit or long-stay visa. -/
  | withdraws
  deriving DecidableEq, Repr

/-- Arts. 28 and 29: the effect on the alert. -/
inductive ConsultationEffect where
  /-- Art. 28(f): the alert is not entered; Art. 29(f): it is deleted immediately. -/
  | noAlert
  /-- The permit is withdrawn: the alert may be entered, or kept. -/
  | alertStands
  /-- The response period is still running. -/
  | pending
  /-- No decision notified by the end of the period: the text does not say what follows. -/
  | silent
  deriving DecidableEq, Repr

/-- Arts. 28(e), (f) and 29(e), (f): `reply` is the notification date and the decision. -/
def consultationEffect (hol : List Date) (receipt asOf : Date) (ext : Nat)
    (reply : Option (Date × GrantingDecision)) : ConsultationEffect :=
  let dl := responseDeadline hol receipt ext
  match reply with
  | some (d, g) =>
      if d ≤ asOf then (match g with | .maintains => .noAlert | .withdraws => .alertStands)
      else if dl < asOf then .silent else .pending
  | none => if dl < asOf then .silent else .pending

/-- Arts. 28(f) and 29(f): maintaining the permit always defeats the alert. -/
theorem maintains_noAlert (hol : List Date) (r asOf d : Date) (ext : Nat) (h : d ≤ asOf) :
    consultationEffect hol r asOf ext (some (d, .maintains)) = .noAlert := by
  simp [consultationEffect, h]

/-- Arts. 28 and 29: silence after the deadline is neither a deemed maintenance nor a deemed
    withdrawal (counterexample to transposing Art. 27(c)). -/
theorem silence_undetermined :
    consultationEffect [] ⟨2026, 1, 5⟩ ⟨2026, 3, 1⟩ 0 none = .silent := by decide

/-- Art. 30(a) and (b): a hit on a holder of a valid permit or long-stay visa issued by another
    Member State starts the Art. 29 procedure. -/
def art30StartsArt29 (hit holderOfPermitByOther : Bool) : Bool := hit && holderOfPermitByOther

/-- Art. 30, last sentence, with Art. 6(5)(a) of Regulation (EU) 2016/399: the executing Member
    State decides on entry; a holder of a residence permit or long-stay visa whose name is not on
    its national list may transit to the issuing State despite an SIS alert. -/
theorem art30_transit (a : SchengenBorders.Applicant) (h1 : a.permitOrLongStayVisa = true)
    (h2 : a.nationalAlert = false) : SchengenBorders.derogationApplies a .transit = true := by
  simp [SchengenBorders.derogationApplies, h1, h2]

/-- Art. 30 with Art. 6(1)(d) of Regulation (EU) 2016/399: an SIS alert is a ground for refusal
    of entry (letter (H) of Annex V, Part B). -/
theorem sisAlert_ground (a : SchengenBorders.Applicant) (h : a.sisAlert = true) :
    SchengenBorders.RefusalGround.alert ∈ SchengenBorders.refusalGrounds a := by
  simp [SchengenBorders.refusalGrounds, h]

/-! ## Biometric data (Arts. 32 and 33) -/

/-- Art. 32(2): the dactyloscopic data in an alert. -/
structure Dactylo where
  /-- Flat fingerprints. -/
  flat : Nat
  /-- Rolled fingerprints. -/
  rolled : Nat
  /-- Palm prints. -/
  palm : Nat
  deriving DecidableEq, Repr

/-- Art. 32(2): one to ten flat and one to ten rolled fingerprints, up to two palm prints
    (Assumption: at least one fingerprint in all). -/
def Dactylo.ok (d : Dactylo) : Bool :=
  decide (d.flat ≤ 10) && decide (d.rolled ≤ 10) && decide (d.palm ≤ 2) &&
    decide (1 ≤ d.flat + d.rolled)

/-- Art. 32(1) and (2): the data may be entered after a successful quality check. -/
def biometricEntryAllowed (qualityCheckPassed : Bool) (d : Dactylo) : Bool :=
  qualityCheckPassed && d.ok

/-- Art. 32(2): at most 22 prints in one alert. -/
theorem dactylo_bound (d : Dactylo) (h : d.ok = true) : d.flat + d.rolled + d.palm ≤ 22 := by
  simp only [Dactylo.ok, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Art. 33(2): the status of a dactyloscopic search to identify a person. -/
inductive FingerprintSearch where
  /-- Art. 33(2), second sentence: compulsory. -/
  | compulsory
  /-- Art. 33(2), first sentence: allowed. -/
  | allowed
  deriving DecidableEq, Repr

/-- Art. 33(2): compulsory when identity cannot be ascertained by other means. -/
def fingerprintSearch (identityOtherwiseAscertained : Bool) : FingerprintSearch :=
  if identityOtherwiseAscertained then .allowed else .compulsory

/-- Art. 33(3): a search with prints found at a crime scene. -/
def latentPrintSearch (seriousCrimeOrTerrorism highProbability simultaneousNational : Bool) :
    Bool :=
  seriousCrimeOrTerrorism && highProbability && simultaneousNational

/-- Art. 33(4): facial images to identify persons at regular border crossing points, once
    technically possible and after the Commission report. -/
def facialIdentificationAllowed (technicallyPossible reportPresented : Bool) : Bool :=
  technicallyPossible && reportPresented

/-! ## Review and deletion (Arts. 39 and 40) -/

/-- Art. 39(2): the validity of the national decision. -/
inductive Validity where
  /-- A validity of `n` months. -/
  | months (n : Nat)
  /-- No time limit (Assumption: longer than three years). -/
  | unlimited
  deriving DecidableEq, Repr

/-- Art. 39(2) and (3): the review period in months: 36, or 60 if the decision is valid for
    longer than three years, or a shorter national period. -/
def reviewMonths (v : Validity) (national : Option Nat) : Nat :=
  let base := match v with
    | .months n => if 36 < n then 60 else 36
    | .unlimited => 60
  match national with
  | some m => min m base
  | none => base

/-- Art. 39(2): the review period is never more than five years. -/
theorem reviewMonths_le (v : Validity) (n : Option Nat) : reviewMonths v n ≤ 60 := by
  unfold reviewMonths
  cases v with
  | months k =>
    by_cases hk : 36 < k
    · cases n <;> simp [hk] <;> omega
    · cases n <;> simp [hk] <;> omega
  | unlimited => cases n <;> simp <;> omega

/-- Art. 39(2): a decision valid exactly three years gives three years (counterexample to "five
    years from three years"). -/
theorem three_years_exactly : reviewMonths (.months 36) none = 36 := by decide

/-- Art. 39(2): the last day of the review period from `start` (Regulation 1182/71). -/
def reviewEnd (hol : List Date) (v : Validity) (national : Option Nat) (start : Date) : Nat :=
  periodEnd hol start (.months (reviewMonths v national))

/-- Art. 39(4) and (5): the last day the alert stays in SIS, from its entry `start` and the
    dates of the extension decisions communicated to CS-SIS. -/
def keptUntil (hol : List Date) (v : Validity) (national : Option Nat) (start : Date) :
    List Date → Nat
  | [] => reviewEnd hol v national start
  | e :: es =>
      if start ≤ e ∧ e.toDays ≤ reviewEnd hol v national start then
        keptUntil hol v national e es
      else reviewEnd hol v national start

/-- Art. 39(5): without an extension, the alert is deleted after the review period. -/
theorem keptUntil_nil (hol : List Date) (v : Validity) (n : Option Nat) (s : Date) :
    keptUntil hol v n s [] = reviewEnd hol v n s := rfl

/-- Art. 39(4): extensions never shorten the life of an alert. -/
theorem reviewEnd_le_keptUntil (hol : List Date) (v : Validity) (n : Option Nat) :
    ∀ (s : Date) (es : List Date), s.Valid → (∀ e ∈ es, e.Valid) →
      reviewEnd hol v n s ≤ keptUntil hol v n s es
  | _, [], _, _ => Nat.le_refl _
  | s, e :: es, hs, he => by
    have hev : e.Valid := he e (by simp)
    have hrest : ∀ x ∈ es, x.Valid := fun x hx => he x (by simp [hx])
    simp only [keptUntil]
    split
    · rename_i hc
      have h1 := periodEnd_mono hs hev hc.1 hol (.months (reviewMonths v n))
      have h2 := reviewEnd_le_keptUntil hol v n e es hev hrest
      unfold reviewEnd at *
      omega
    · exact Nat.le_refl _

/-- Art. 39(4) and (5): whether the alert is still in SIS on day `d`. -/
def inSIS (hol : List Date) (v : Validity) (national : Option Nat) (entry : Date)
    (extensions : List Date) (d : Date) : Bool :=
  decide (entry ≤ d) && decide (d.toDays ≤ keptUntil hol v national entry extensions)

/-- Art. 39(5): CS-SIS informs the issuing Member State four months before the scheduled
    deletion. -/
def noticeTimely (notice deletion : Date) : Bool := decide (notice.addMonths 4 ≤ deletion)

/-- Art. 39(7): the authority that created the alert replies within 15 calendar days of the
    SIRENE notification (Regulation 1182/71). -/
def sireneReplyDeadline (hol : List Date) (receipt : Date) : Date :=
  periodEndDate hol receipt (.days 15)

/-- Art. 39(7): without a reply by the end of the 15 days, the SIRENE Bureau ensures deletion. -/
def sireneEnsuresDeletion (hol : List Date) (receipt asOf : Date) (replied : Bool) : Bool :=
  !replied && decide (sireneReplyDeadline hol receipt < asOf)

/-- Art. 40: the kind of alert. -/
inductive AlertKind where
  /-- Art. 24. -/
  | refusal
  /-- Art. 25. -/
  | restrictiveMeasure
  deriving DecidableEq, Repr

/-- Art. 40: the events that may lead to deletion. -/
inductive DeletionEvent where
  /-- Art. 40(1)(a): the decision was withdrawn or annulled. -/
  | decisionWithdrawn
  /-- Art. 40(1)(b) with Art. 27(f): the granting Member State grants or extends a permit. -/
  | permitGranted
  /-- Art. 40(1)(b) with Art. 29(f): the granting Member State maintains the permit. -/
  | permitMaintained
  /-- Art. 40(2): the restrictive measure was terminated, suspended or annulled. -/
  | measureEnded
  /-- Art. 40(3): citizenship of a Member State or of a State whose nationals enjoy free
      movement under Union law. -/
  | citizenshipAcquired
  /-- Art. 40(4): expiry under Art. 39. -/
  | expired
  /-- Not a ground in Art. 40: for instance a residence permit granted by the issuing Member
      State itself without consultation. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 40(1) to (4). -/
def mustDelete : AlertKind → DeletionEvent → Bool
  | .refusal, .decisionWithdrawn => true
  | .refusal, .permitGranted => true
  | .refusal, .permitMaintained => true
  | .restrictiveMeasure, .measureEnded => true
  | _, .citizenshipAcquired => true
  | _, .expired => true
  | _, _ => false

/-- Art. 40(3) and (4): citizenship and expiry delete any alert. -/
theorem citizenship_deletes (k : AlertKind) :
    mustDelete k .citizenshipAcquired = true ∧ mustDelete k .expired = true := by
  cases k <;> decide

/-- Art. 40(2): the end of a restrictive measure does not delete an Art. 24 alert
    (counterexample). -/
theorem measureEnded_not_refusal : mustDelete .refusal .measureEnded = false := by decide

/-- Art. 40(1)(b): the consultation grounds concern Art. 24 alerts only. -/
theorem consultation_not_art25 :
    mustDelete .restrictiveMeasure .permitGranted = false ∧
      mustDelete .restrictiveMeasure .permitMaintained = false := by decide

/-! ## Processing and retention (Arts. 41, 42, 44, 46, 49 and 50) -/

/-- Art. 41(3): an offline technical copy is lawful: at most 48 hours, and none for visa
    authorities except after more than 24 hours of network unavailability. -/
def offlineCopyOk (hoursRetained : Nat) (visaAuthority : Bool) (networkDownHours : Nat) : Bool :=
  decide (hoursRetained ≤ 48) && (!visaAuthority || decide (24 < networkDownHours))

/-- Art. 42(1): the retention period in national files, in months: three years, or a longer
    national period. -/
def nationalFileMonths (nationalLonger : Option Nat) : Nat :=
  match nationalLonger with
  | some m => max m 36
  | none => 36

/-- Art. 42(1): the last day of retention in national files after action was taken. -/
def nationalFileLimit (action : Date) (nationalLonger : Option Nat) : Date :=
  action.addMonths (nationalFileMonths nationalLonger)

/-- Art. 44(5): another Member State informs the issuing one not later than two working days
    after the evidence came to its attention (working days as in `MergerProcedure`). -/
def incorrectDataDeadline (hol : List Date) (evidence : Date) : Date :=
  Competition.MergerProcedure.periodEnd hol evidence 2

/-- Art. 44(6): without agreement within two months, the matter goes to the supervisory
    authorities and the EDPS. -/
def disagreementDeadline (hol : List Date) (evidence : Date) : Date :=
  periodEndDate hol evidence (.months 2)

/-- Art. 46: the outcome of the SIRENE cross-check on a person with the same identity. -/
inductive CrossCheck where
  /-- Art. 46(2): same person: the procedure for multiple alerts of Art. 23. -/
  | multipleAlerts
  /-- Art. 46(3): two persons: the second alert is approved with distinguishing data. -/
  | approveWithDistinguishingData
  deriving DecidableEq, Repr

/-- Art. 46(1): the SIRENE Bureau contacts the issuing Member State within 12 hours. -/
def crossCheckTimely (hours : Nat) : Bool := decide (hours ≤ 12)

/-- Art. 46(2) and (3). -/
def crossCheck (samePerson : Bool) : CrossCheck :=
  if samePerson then .multipleAlerts else .approveWithDistinguishingData

/-- Art. 49(2): SIRENE files are deleted at the latest one year after the alert. -/
def sireneFileLimit (alertDeleted : Date) : Date := alertDeleted.addMonths 12

/-- Art. 50: SIS data and supplementary information are never transferred to third countries
    or international organisations. -/
def transferAllowed (toThirdCountryOrOrganisation : Bool) : Bool := !toThirdCountryOrOrganisation

end EuLaw.Migration.SISBorders
