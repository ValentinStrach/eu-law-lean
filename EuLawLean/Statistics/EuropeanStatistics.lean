import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.LawfulBasis
import EuLawLean.Digital.NIS2

/-!
# Regulation (EC) No 223/2009 on European statistics

Regulation (EC) No 223/2009 of the European Parliament and of the Council of 11 March 2009 on
European statistics (OJ L 87, 31.3.2009, p. 164), ELI <http://data.europa.eu/eli/reg/2009/223/oj>.

Version used: consolidated text 02009R0223-20241226 (26 December 2024), retrieved from CELLAR,
which includes (as the amendment markers of the consolidated text show):

* M1, Regulation (EU) 2015/759 (OJ L 123, 19.5.2015, p. 90): among others Art. 5a (heads of
  NSIs), Art. 6a (Director-General of Eurostat), Art. 11(3) to (5) (Commitments on Confidence),
  Art. 14(2), Art. 17, Arts. 26 and 27, and the deletion of Art. 24;
* M2, Regulation (EU) 2024/3018 (OJ L, 2024/3018, 6.12.2024): among others definitions 4a to 5b
  of Art. 3, urgent statistical actions in crisis situations (Art. 16a), administrative data
  (Art. 17a, replaced), private data holders (Arts. 17b to 17e), non-confidential data sharing
  (Art. 17f), statistics under development (Art. 17g), Art. 18(4), research access (Art. 23),
  publicly available data (Art. 25), national data governance (Art. 26a), evaluation (Art. 27a).
  Art. 19 (public use files) is original text.

CELLAR records no amending act after Regulation 2024/3018, so the version used is the one in
force on 11 December 2026. CELLAR links no judgment of the Court of Justice to the act; none is
cited. Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(1): six statistical principles, points (a) to (f).
* Art. 3(7), (9), (10): confidential data allow direct or indirect identification, judged with
  all means reasonably used by a third party; direct identification is from a name, an address
  or a publicly accessible identification number; indirect is any other means.
* Art. 5a(2)(a), (4), (5): the head of the NSI alone decides on methods and on the content and
  timing of releases; recruitment and appointment transparent and based only on professional
  criteria, with equal opportunities; dismissal reasons must not compromise independence.
  The Article sets no term of office.
* Art. 6a(3): same sole responsibility for the Director-General of Eurostat.
* Art. 7(2), (4): ESS Committee of NSI representatives, chaired by Eurostat; six consultation
  subjects (a) to (f).
* Art. 11(4), (5): progress report if no Commitment is published by 9 June 2017, updated at
  least every two years; Commission and ESGAB reports by 9 June 2018, the Commission's every two
  years thereafter.
* Art. 12(1): seven points (a) to (g), eight criteria: timeliness (c) and punctuality (d) are
  separate points; accessibility and clarity share point (e).
* Art. 14(2): temporary direct statistical action by implementing act: at most three reference
  years, data available or obtainable, Union financing of incremental costs.
* Art. 16a(1), (3), (6): urgent statistical action: strict necessity after activation of an
  emergency mechanism, needs not met under the programme, prior examination by the ESS
  Committee; implementing acts last at most the crisis and at most 12 months, extendable once by
  12 months.
* Art. 17: annual work programme to the ESS Committee by 30 April of the preceding year.
* Art. 17a(1), (3): free access to administrative data, limited to the own administrative system.
* Art. 17b(1), (2), (3), (6): requests to private data holders: strictly necessary, and not
  obtainable otherwise or a considerable burden reduction; NSI by default, Eurostat if agreed
  more efficient; micro and small enterprises excluded save duly justified cases.
* Art. 17c(4): escalation if no agreement within three months of notification (or if it is not
  fulfilled): second NSI request, or Commission decision with a period of at least 15 calendar
  days.
* Art. 17c(7): fines within one year of the data deadline or of the incorrect submission, up to
  EUR 25 000, up to EUR 50 000 on recurrence within three years; enforcement limitation five
  years from finality.
* Art. 17d: unlimited jurisdiction of the Court: cancel, reduce or increase the fine.
* Art. 17e(1), (2): exclusively statistical use, no sharing outside the ESS without the holder's
  agreement, Art. 89 GDPR safeguards with pseudonymisation.
* Art. 17g(2), (3): statistics under development need not fulfil all Art. 12(1) criteria;
  Eurostat disseminates them with NSI agreement and an explicit indication.
* Art. 18(4): Eurostat may disseminate nationally published statistics ahead of the sectoral
  deadlines if they comply with the definitions and classification.
* Art. 19: public use files of anonymised records (neither direct nor indirect identification);
  explicit NSI approval if the data were transmitted to Eurostat.
* Art. 20(2): confidential data used exclusively for statistical purposes unless the unit
  unambiguously consented to other use.
* Art. 20(3): identifying results only (a) under an act of the Parliament and Council, amended on
  the unit's request so as not to prejudice confidentiality, or (b) with the unit's unambiguous
  agreement.
* Art. 20(5), Art. 22(3): the duty survives the cessation of functions.
* Art. 21(1) to (3), (5): transmission within the ESS if necessary; to an ESCB member if
  necessary and the necessity justified; NSI approval for data at Eurostat; onward transmission
  needs the explicit authorisation of the collecting authority; statistical use only.
* Art. 22(1), (2): Eurostat officials within their domain; other staff and contractors only by
  exceptional grant, within their domain.
* Art. 23: researchers, for scientific (research) purposes, only data allowing indirect
  identification; NSI approval for data at Eurostat.
* Art. 24: deleted by Regulation 2015/759.
* Art. 25: data lawfully available to the public are not confidential.
* Art. 27a: evaluation by 27 December 2029.
* Art. 28: repeal of Regulations 1101/2008 and 322/97 and Decision 89/382; references to their
  committees construed as references to the ESS Committee.
* Art. 29: entry into force on the day following publication (31 March 2009), 1 April 2009.

## Assumptions

* Identifiability (Art. 3(7)) is an input already assessed with the means reasonably used by a
  third party, after any statistical disclosure control (Art. 20(4)).
* Art. 20(3)(a): if the unit requested protection, the dissemination is lawful only once the
  results no longer identify it, which the model expresses as identifiability `anonymous`.
* Art. 23 is the only route to researcher access to confidential data; consent does not open
  researcher access to directly identifying data (the consent routes are Art. 20(2) and (3)(b)).
* Art. 19 is strict: a public use file must be anonymous even for data covered by Art. 25.
* Art. 17b(1): "strictly necessary ... and cannot be obtained by other means or their reuse will
  result in a considerable reduction in the response burden" is read as strict necessity and
  (no other means or burden reduction).
* Art. 17b(6): micro and small enterprises are those that are not `mediumOrLarger` under
  Recommendation 2003/361 as modelled in `EuLaw.Digital.NIS2.Size`.
* Art. 17c(4): the three months run from notification under Art. 3 of Regulation 1182/71 (with
  the working-day rollover); the minimum of 15 calendar days runs from the decision and has no
  rollover.
* Art. 17c(7): the one-year and five-year periods follow Regulation 1182/71; recurrence means a
  previous infringement no more than three years (Art. 3(2)(c) without rollover) earlier.
* Art. 16a(6): the act "shall remain in force" for at most 12 months, counted from its entry into
  force; the 12-month extension is also bounded by the duration of the crisis.
* Art. 6a(2) requires a procedure "based on professional criteria" (without "only", unlike
  Art. 5a(4)); the model applies the same three conditions to both.
* Art. 5a(2)(g), (3): within other national authorities the statistical head decides, under the
  national guidelines of the head of the NSI; Art. 5a does not state this power expressly.
* Art. 17c(6), (7): a fine requires an intentional or negligent failure and a prior hearing,
  both Boolean inputs.
* Art. 17e(2): pseudonymisation is required whenever personal data are processed; special
  category data rely on Art. 9(2)(j) GDPR (statistical purposes under Art. 89(1)).

## Not modelled

Arts. 1, 4 to 6 beyond the authority types, 8 to 10, 13, 15, 16, 17f, 20(4), 21(4), (6), 26,
26a and 27 (subject matter, cooperation, programme content, collaborative networks, the European
approach, non-confidential sharing, disclosure control measures, penalties, data governance,
committee procedure); the Code of Practice itself; the content of implementing acts.
-/

namespace EuLaw.Statistics.EuropeanStatistics

open EuLaw.Time

/-! ## Statistical principles and quality (Arts. 2 and 12) -/

/-- Art. 2(1): the statistical principles governing European statistics, points (a) to (f). -/
inductive Principle where
  /-- Art. 2(1)(a). -/
  | professionalIndependence
  /-- Art. 2(1)(b). -/
  | impartiality
  /-- Art. 2(1)(c). -/
  | objectivity
  /-- Art. 2(1)(d). -/
  | reliability
  /-- Art. 2(1)(e). -/
  | statisticalConfidentiality
  /-- Art. 2(1)(f). -/
  | costEffectiveness
  deriving DecidableEq, Repr

/-- Art. 2(1): the principles in the order of the text. -/
def Principle.all : List Principle :=
  [.professionalIndependence, .impartiality, .objectivity, .reliability,
   .statisticalConfidentiality, .costEffectiveness]

/-- Art. 2(1): the point of the text defining each principle. -/
def Principle.point : Principle → Char
  | .professionalIndependence => 'a'
  | .impartiality => 'b'
  | .objectivity => 'c'
  | .reliability => 'd'
  | .statisticalConfidentiality => 'e'
  | .costEffectiveness => 'f'

/-- Art. 2(1): the list of principles is complete. -/
theorem Principle.mem_all (p : Principle) : p ∈ Principle.all := by cases p <;> decide

/-- Art. 2(1): there are six principles. -/
theorem Principle.all_length : Principle.all.length = 6 := rfl

/-- Art. 12(1): the quality criteria for European statistics. -/
inductive QualityCriterion where
  /-- Art. 12(1)(a). -/
  | relevance
  /-- Art. 12(1)(b). -/
  | accuracy
  /-- Art. 12(1)(c). -/
  | timeliness
  /-- Art. 12(1)(d). -/
  | punctuality
  /-- Art. 12(1)(e), first criterion. -/
  | accessibility
  /-- Art. 12(1)(e), second criterion. -/
  | clarity
  /-- Art. 12(1)(f). -/
  | comparability
  /-- Art. 12(1)(g). -/
  | coherence
  deriving DecidableEq, Repr

/-- Art. 12(1): the criteria in the order of the text. -/
def QualityCriterion.all : List QualityCriterion :=
  [.relevance, .accuracy, .timeliness, .punctuality, .accessibility, .clarity, .comparability,
   .coherence]

/-- Art. 12(1): the point of each criterion; accessibility and clarity share point (e). -/
def QualityCriterion.point : QualityCriterion → Char
  | .relevance => 'a'
  | .accuracy => 'b'
  | .timeliness => 'c'
  | .punctuality => 'd'
  | .accessibility => 'e'
  | .clarity => 'e'
  | .comparability => 'f'
  | .coherence => 'g'

/-- Art. 12(1): the list of criteria is complete. -/
theorem QualityCriterion.mem_all (c : QualityCriterion) : c ∈ QualityCriterion.all := by
  cases c <;> decide

/-- Art. 12(1): eight criteria in seven points (a) to (g). -/
theorem QualityCriterion.points :
    QualityCriterion.all.map QualityCriterion.point = ['a', 'b', 'c', 'd', 'e', 'e', 'f', 'g'] :=
  rfl

/-- Art. 12(1)(d): punctuality, the delay in days between the release date and the target date
    (zero when the data are released on or before the target date). -/
def punctualityDelay (release target : Date) : Nat := release.toDays - target.toDays

/-- Art. 12(1)(c): timeliness, the period in days between the event described and the
    availability of the information. -/
def timelinessLag (event available : Date) : Nat := available.toDays - event.toDays

/-- Art. 12(1)(d): a release is punctual (no delay) exactly when it is not after the target date. -/
theorem punctual_iff (release target : Date) :
    punctualityDelay release target = 0 ↔ release ≤ target := by
  unfold punctualityDelay
  show _ ↔ release.toDays ≤ target.toDays
  omega

/-- Art. 12(1) and Art. 17g: a statistic as released, with the criteria of Art. 12(1) it meets. -/
structure Statistic where
  /-- Art. 12(1): criteria met. -/
  criteriaMet : List QualityCriterion
  /-- Art. 17g(2): a statistic under development. -/
  underDevelopment : Bool := false
  /-- Art. 17g(3): agreement of the NSIs or other national authorities. -/
  nationalAgreement : Bool := false
  /-- Art. 17g(3): explicit indication that the statistic is under development. -/
  labelled : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1) and Art. 17g(2): a statistic meets the quality criteria, or is under development
    and so need not fulfil all of them. -/
def Statistic.qualityOk (s : Statistic) : Bool :=
  s.underDevelopment || QualityCriterion.all.all (fun c => s.criteriaMet.contains c)

/-- Art. 17g(3): the Commission (Eurostat) may disseminate a European statistic under development
    with the agreement of the NSIs or other national authorities and an explicit indication. -/
def Statistic.eurostatMayDisseminate (s : Statistic) : Bool :=
  !s.underDevelopment || (s.nationalAgreement && s.labelled)

/-- Art. 17g(2): a statistic under development is quality-compliant whatever criteria it meets. -/
theorem underDevelopment_qualityOk (s : Statistic) (h : s.underDevelopment = true) :
    s.qualityOk = true := by
  simp [Statistic.qualityOk, h]

/-- Art. 18(4): the Commission (Eurostat) may disseminate statistics already published at
    national level ahead of the sectoral deadlines if they comply with the relevant definitions
    and classification. -/
def earlyEurostatDissemination (publishedNationally compliesWithDefinitions : Bool) : Bool :=
  publishedNationally && compliesWithDefinitions

/-! ## Governance (Arts. 4 to 7) -/

/-- Art. 4: the statistical authorities forming the European Statistical System. -/
inductive Authority where
  /-- Art. 6(1): the Union statistical authority. -/
  | eurostat
  /-- Art. 5(1): the national statistical institute. -/
  | nsi
  /-- Art. 5(1), (2): other national authorities on the list kept by Eurostat. -/
  | otherNational
  deriving DecidableEq, Repr

/-- Art. 5a(2)(a) and Art. 6a(3): decisions on European statistics reserved to the head of the
    statistical authority. -/
inductive StatisticalDecision where
  | processes
  | methods
  | standards
  | procedures
  | releaseContent
  | releaseTiming
  deriving DecidableEq, Repr

/-- Art. 5a and Art. 6a: persons who might decide or instruct. -/
inductive Actor where
  /-- Art. 5a: head of the NSI. -/
  | headOfNSI
  /-- Art. 6a: Director-General of Eurostat. -/
  | directorGeneral
  /-- Art. 5a(3): statistical head of another national authority, acting under the national
      guidelines of the head of the NSI. -/
  | statisticalHead
  /-- Art. 5a(2)(c), Art. 6a(3): a government, Union institution or other body. -/
  | government
  deriving DecidableEq, Repr

/-- Art. 5a(2)(a) (head of the NSI, sole responsibility) and Art. 6a(3) (Director-General of
    Eurostat, sole responsibility); other national authorities act under the guidelines of the
    head of the NSI (Art. 5a(2)(g), (3)). -/
def decides (a : Authority) (_ : StatisticalDecision) : Actor :=
  match a with
  | .nsi => .headOfNSI
  | .eurostat => .directorGeneral
  | .otherNational => .statisticalHead

/-- Art. 5a(2)(a), (c) and Art. 6a(3): no government decides on methods or on the content and
    timing of releases. -/
theorem decides_not_government (a : Authority) (d : StatisticalDecision) :
    decides a d ≠ .government := by
  cases a <;> simp [decides]

/-- Art. 5a(4), (5) and Art. 6a(2): a recruitment, appointment or dismissal procedure. -/
structure Procedure where
  /-- Transparent procedure. -/
  transparent : Bool
  /-- Based only on professional criteria. -/
  professionalCriteriaOnly : Bool
  /-- Respects equal opportunities, in particular with regard to gender. -/
  equalOpportunities : Bool
  deriving DecidableEq, Repr

/-- Art. 5a(4) (heads of NSIs and statistical heads), Art. 5a(5) (members of national
    independence bodies) and Art. 6a(2) (Director-General of Eurostat). -/
def Procedure.compliant (p : Procedure) : Bool :=
  p.transparent && p.professionalCriteriaOnly && p.equalOpportunities

/-- Art. 5a(4): the reasons for dismissing or transferring a head of an NSI must not compromise
    professional independence. The Article sets no term of office. -/
def dismissalLawful (reasonsCompromiseIndependence : Bool) : Bool := !reasonsCompromiseIndependence

/-- Art. 7(2): role in the ESS Committee: NSI representatives are members, Eurostat chairs. -/
inductive CommitteeRole where
  | member
  | chair
  deriving DecidableEq, Repr

/-- Art. 7(2): composition of the ESS Committee. -/
def committeeRole : Authority → Option CommitteeRole
  | .nsi => some .member
  | .eurostat => some .chair
  | .otherNational => none

/-- Art. 7(4)(a) to (f): subjects on which the Commission consults the ESS Committee. -/
inductive ConsultationTopic where
  /-- (a) measures, their cost-effectiveness, means, timetables and response burden. -/
  | measures
  /-- (b) developments and priorities of the European statistical programme. -/
  | programmePriorities
  /-- (c) reprioritisation and reduction of the response burden. -/
  | burdenReduction
  /-- (d) statistical confidentiality. -/
  | confidentiality
  /-- (e) development of the Code of Practice. -/
  | codeOfPractice
  /-- (f) any other question raised by the Chair. -/
  | otherQuestion
  deriving DecidableEq, Repr

/-- Art. 7(4): the consultation subjects in the order of the text. -/
def ConsultationTopic.all : List ConsultationTopic :=
  [.measures, .programmePriorities, .burdenReduction, .confidentiality, .codeOfPractice,
   .otherQuestion]

/-- Art. 7(4): six consultation subjects. -/
theorem ConsultationTopic.all_length : ConsultationTopic.all.length = 6 := rfl

/-- Art. 28(1), (3): committees of the repealed acts. -/
inductive OldCommittee where
  /-- Art. 28(1): Committee on Statistical Confidentiality of Regulation 1101/2008. -/
  | statisticalConfidentiality
  /-- Art. 28(3): Statistical Programme Committee of Decision 89/382. -/
  | statisticalProgramme
  deriving DecidableEq, Repr

/-- Art. 28(1), (3): references to either old committee are construed as references to the ESS
    Committee of Art. 7. -/
def OldCommittee.construedAsESSCommittee (_ : OldCommittee) : Bool := true

/-- Art. 28: the acts repealed. -/
inductive Repealed where
  /-- Art. 28(1): Regulation (EC, Euratom) No 1101/2008. -/
  | reg1101_2008
  /-- Art. 28(2): Regulation (EC) No 322/97. -/
  | reg322_97
  /-- Art. 28(3): Decision 89/382/EEC, Euratom. -/
  | dec89_382
  deriving DecidableEq, Repr

/-! ## Commitments, programme and actions (Arts. 11, 14, 16a, 17) -/

/-- Art. 11(4): date by which a Commitment on Confidence had to be published. -/
def commitmentDeadline : Date := ⟨2017, 6, 9⟩

/-- Art. 11(4): a Member State without a Commitment published by 9 June 2017 must submit and
    publish a progress report on the Code of Practice. -/
def progressReportRequired (commitmentPublished : Option Date) : Bool :=
  match commitmentPublished with
  | none => true
  | some d => decide (commitmentDeadline < d)

/-- Art. 11(4): the latest date for the next update of a progress report, at least every two
    years after the previous publication. -/
def nextProgressUpdate (last : Date) : Date := last.addMonths 24

/-- Art. 11(4): the `k`th report of the Commission on Commitments, by 9 June 2018 and every two
    years thereafter. -/
def commissionReportDue (k : Nat) : Date := ⟨2018 + 2 * k, 6, 9⟩

/-- Art. 11(5): ESGAB report on the Commission's Commitment, by 9 June 2018. -/
def esgabReportDue : Date := ⟨2018, 6, 9⟩

/-- Art. 11(4): the Commission's reports fall in even years. -/
theorem commissionReportDue_even (k : Nat) : (commissionReportDue k).year % 2 = 0 := by
  simp only [commissionReportDue]
  omega

/-- Art. 14(2): a temporary direct statistical action decided by implementing act. -/
structure DirectAction where
  /-- Art. 14(2)(a): reference years covered by the data collection. -/
  referenceYears : Nat
  /-- Art. 14(2)(b): data available, accessible or directly obtainable. -/
  dataAvailable : Bool
  /-- Art. 14(2)(c): Union financial contribution to incremental costs. -/
  unionFinancesCosts : Bool
  deriving DecidableEq, Repr

/-- Art. 14(2)(a) to (c): conditions of a temporary direct statistical action. -/
def DirectAction.permitted (a : DirectAction) : Bool :=
  decide (a.referenceYears ≤ 3) && a.dataAvailable && a.unionFinancesCosts

/-- Art. 14(2)(a): a permitted action never covers more than three reference years. -/
theorem DirectAction.years_le (a : DirectAction) (h : a.permitted = true) :
    a.referenceYears ≤ 3 := by
  simp only [DirectAction.permitted, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.1

/-- Art. 16a(1), (3): an urgent statistical action in a crisis situation. -/
structure UrgentAction where
  /-- Art. 16a(1)(a): an established emergency mechanism has been activated. -/
  emergencyMechanismActivated : Bool
  /-- Art. 16a(1)(a): strictly necessary to respond to urgent policy needs. -/
  strictlyNecessary : Bool
  /-- Art. 16a(1)(b): the needs cannot be met under the European statistical programme. -/
  notUnderProgramme : Bool
  /-- Art. 16a(3): prior examination by the ESS Committee. -/
  priorExamination : Bool
  deriving DecidableEq, Repr

/-- Art. 16a(1), (3): Eurostat may undertake the urgent statistical action. Participation of
    Member States is voluntary (Art. 16a(4)). -/
def UrgentAction.mayUndertake (u : UrgentAction) : Bool :=
  u.emergencyMechanismActivated && u.strictlyNecessary && u.notUnderProgramme && u.priorExamination

/-- Art. 16a(6): last day (as a day number) of an implementing act on urgent statistical actions,
    in force from `inForceFrom`: no later than the end of the crisis and no more than 12 months, or 24 months after one
    extension by a further 12 months. -/
def urgentActExpiry (inForceFrom crisisEnd : Date) (extended : Bool) : Nat :=
  let base := inForceFrom.addMonths 12
  min crisisEnd.toDays (if extended then (base.addMonths 12).toDays else base.toDays)

/-- Art. 16a(6): the act never outlives the crisis. -/
theorem urgentActExpiry_le_crisis (adopted crisisEnd : Date) (e : Bool) :
    urgentActExpiry adopted crisisEnd e ≤ crisisEnd.toDays := by
  unfold urgentActExpiry
  exact Nat.min_le_left _ _

/-- Art. 16a(6): the extension never shortens the act. -/
theorem urgentActExpiry_extension_mono (adopted crisisEnd : Date) (hd : adopted.Valid) :
    urgentActExpiry adopted crisisEnd false ≤ urgentActExpiry adopted crisisEnd true := by
  have h := Date.toDays_le_addMonths (Date.addMonths_valid hd 12) 12
  simp only [urgentActExpiry, Bool.false_eq_true, ite_false, ite_true]
  omega

/-- Art. 17: the annual work programme for `programmeYear` is submitted to the ESS Committee by
    30 April of the preceding year. -/
def workProgrammeDeadline (programmeYear : Nat) : Date := ⟨programmeYear - 1, 4, 30⟩

/-! ## Access to data (Arts. 17a to 17e) -/

/-- Art. 17a(1), (3): access by an NSI or other national authority to administrative data. -/
structure AdminAccess where
  /-- Art. 17a(1): data relevant and necessary for European statistics. -/
  relevantAndNecessary : Bool
  /-- Art. 17a(3): the source belongs to the authority's own public administrative system. -/
  ownAdministrativeSystem : Bool
  deriving DecidableEq, Repr

/-- Art. 17a(1), (3): the body in charge must allow access, use and integration. -/
def AdminAccess.due (a : AdminAccess) : Bool := a.relevantAndNecessary && a.ownAdministrativeSystem

/-- Art. 17a(1): access is free of charge (fee in cents). -/
def adminAccessFeeCents : Nat := 0

/-- Art. 17b(1), (2), (3), (6): a request for data to a private data holder. -/
structure DataRequest where
  /-- Art. 17b(1): the requesting authority (an NSI, possibly on behalf of another national
      authority under Art. 17b(2), or Eurostat). -/
  requester : Authority
  /-- Art. 17b(1): the data are strictly necessary for European statistics. -/
  strictlyNecessary : Bool
  /-- Art. 17b(1): the data cannot be obtained by other means. -/
  noOtherMeans : Bool
  /-- Art. 17b(1): their reuse considerably reduces the response burden. -/
  burdenReduction : Bool
  /-- Art. 17b(6): size of the data holder (Recommendation 2003/361). -/
  holderSize : EuLaw.Digital.NIS2.Size
  /-- Art. 17b(6): duly justified specific interest of a micro or small enterprise's data. -/
  specificInterest : Bool := false
  /-- Art. 17b(3): Eurostat and the NSIs concerned agree that a Eurostat request is more
      efficient. -/
  eurostatMoreEfficient : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17b(1), (3), (6): the request may be made. Other national authorities request through
    the NSI (Art. 17b(2)). -/
def DataRequest.permitted (q : DataRequest) : Bool :=
  q.strictlyNecessary && (q.noOtherMeans || q.burdenReduction) &&
  (q.holderSize.mediumOrLarger || q.specificInterest) &&
  (match q.requester with
   | .nsi => true
   | .eurostat => q.eurostatMoreEfficient
   | .otherNational => false)

/-- Art. 17b(6): no request to a micro or small enterprise without a duly justified specific
    interest. -/
theorem DataRequest.small_exempt (q : DataRequest) (hs : q.holderSize.mediumOrLarger = false)
    (hi : q.specificInterest = false) : q.permitted = false := by
  simp [DataRequest.permitted, hs, hi]

/-- Art. 17c(4): the step open to the requester when no agreement is reached. -/
inductive Escalation where
  /-- Art. 17c(4)(a): second request by the NSI, with a specific deadline. -/
  | secondRequest
  /-- Art. 17c(4)(b): decision of the Commission (Eurostat). -/
  | decision
  deriving DecidableEq, Repr

/-- Art. 17c(4)(a), (b): the escalation step depends on the requester. -/
def escalationFor : Authority → Option Escalation
  | .nsi => some .secondRequest
  | .eurostat => some .decision
  | .otherNational => none

/-- Art. 17c(4): end (day number) of the three months following notification of the request,
    under Art. 3 of Regulation 1182/71. -/
def agreementPeriodEnd (hol : List Date) (notified : Date) : Nat :=
  Reg1182_71.periodEnd hol notified (.months 3)

/-- Art. 17c(4): escalation is open on day `today` if the agreement is not fulfilled, or if no
    agreement was concluded within the three months following notification. -/
def mayEscalate (hol : List Date) (notified today : Date) (concluded breached : Bool) : Bool :=
  breached || (!concluded && decide (agreementPeriodEnd hol notified < today.toDays))

/-- Art. 17c(4)(b): the decision gives a period of at least 15 calendar days. -/
def decisionPeriodOk (decision deadline : Date) : Bool :=
  decide (decision.toDays + 15 ≤ deadline.toDays)

/-- Art. 17c(4): without breach, escalation is never open before three calendar months after
    notification. -/
theorem mayEscalate_after_three_months (hol : List Date) (notified today : Date) (c : Bool)
    (h : mayEscalate hol notified today c false = true) :
    (Reg1182_71.Period.months 3).lastDay notified < today.toDays := by
  have hl := Reg1182_71.lastDay_le_periodEnd hol notified (.months 3)
  simp [mayEscalate, agreementPeriodEnd] at h
  exact Nat.lt_of_le_of_lt hl (of_decide_eq_true h.2)

/-- Art. 17c(7): maximum fine in cents: EUR 25 000, or EUR 50 000 on recurrence. -/
def fineCapCents (recurrence : Bool) : Nat := if recurrence then 5000000 else 2500000

/-- Art. 17c(7): recurrence within three years of a previous infringement. -/
def isRecurrence (previous : Option Date) (now : Date) : Bool :=
  match previous with
  | none => false
  | some p => decide (p.toDays ≤ now.toDays) &&
      decide (now.toDays ≤ (Reg1182_71.Period.years 3).lastDay p)

/-- Art. 17c(7): the failure that triggers the fining period. -/
inductive Failure where
  /-- No data submitted by the deadline of the decision. -/
  | noData (deadline : Date)
  /-- Incorrect, incomplete or misleading data submitted. -/
  | incorrectData (submitted : Date)
  deriving DecidableEq, Repr

/-- Art. 17c(7): the date from which the one-year fining period runs. -/
def Failure.start : Failure → Date
  | .noData d => d
  | .incorrectData d => d

/-- Art. 17c(7): last day (day number) for a decision imposing a fine, one year after the start. -/
def fineDecisionLastDay (hol : List Date) (f : Failure) : Nat :=
  Reg1182_71.periodEnd hol f.start (.years 1)

/-- Art. 17c(7): last day (day number) for enforcing a fine, five years after the decision
    becomes final. -/
def enforcementLastDay (hol : List Date) (final : Date) : Nat :=
  Reg1182_71.periodEnd hol final (.years 5)

/-- Art. 17c(6), (7): a fine is lawful if the failure was intentional or negligent, the data
    holder was heard on the preliminary findings, and the fine is adopted in time and within the
    cap. -/
def fineLawful (hol : List Date) (f : Failure) (adopted : Date) (previous : Option Date)
    (amountCents : Nat) (faultOrNegligence heard : Bool) : Bool :=
  faultOrNegligence && heard &&
  decide (adopted.toDays ≤ fineDecisionLastDay hol f) &&
  decide (amountCents ≤ fineCapCents (isRecurrence previous adopted))

/-- Art. 17c(7): no fine ever exceeds EUR 50 000. -/
theorem fineLawful_le (hol : List Date) (f : Failure) (a : Date) (p : Option Date) (n : Nat)
    (x y : Bool) (h : fineLawful hol f a p n x y = true) : n ≤ 5000000 := by
  simp only [fineLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  have := h.2
  unfold fineCapCents at this
  split at this <;> omega

/-- Art. 17c(7): the cap for a recurrence is never lower. -/
theorem fineCap_mono (r : Bool) : fineCapCents r ≤ fineCapCents true := by
  cases r <;> decide

/-- Art. 17d: what the Court of Justice may do with a fine (unlimited jurisdiction). -/
inductive CourtOutcome where
  | confirm
  | cancel
  | reduce (cents : Nat)
  | increase (cents : Nat)
  deriving DecidableEq, Repr

/-- Art. 17d: the fine after review by the Court. -/
def CourtOutcome.apply (fine : Nat) : CourtOutcome → Nat
  | .confirm => fine
  | .cancel => 0
  | .reduce d => fine - d
  | .increase d => fine + d

/-- Art. 17e(1), (2): use of data made available by a private data holder. -/
structure PrivateDataUse where
  /-- Art. 17e(1)(a): used exclusively for statistical purposes. -/
  statisticalOnly : Bool
  /-- Art. 17e(1)(c): shared outside the ESS. -/
  sharedOutsideESS : Bool := false
  /-- Art. 17e(1)(c): the data holder agreed to the sharing. -/
  holderAgreed : Bool := false
  /-- Art. 17e(2): personal data are processed. -/
  personal : Bool := false
  /-- Art. 17e(2): the personal data are pseudonymised. -/
  pseudonymised : Bool := false
  deriving DecidableEq, Repr

/-- Art. 17e(1)(a), (c) and (2): the use complies. -/
def PrivateDataUse.compliant (u : PrivateDataUse) : Bool :=
  u.statisticalOnly && (!u.sharedOutsideESS || u.holderAgreed) && (!u.personal || u.pseudonymised)

/-- Art. 17e(2): the condition of Art. 9(2) GDPR relied on for special categories of personal
    data processed for European statistics (statistical purposes under Art. 89(1) GDPR). -/
def gdprSpecialCategoryCondition : EuLaw.GDPR.LawfulBasis.Art9Condition := .j_archivingResearch

/-! ## Statistical confidentiality (Arts. 3, 19 to 23, 25) -/

/-- Art. 3(9), (10): how the data identify a statistical unit, judged with all relevant means
    reasonably used by a third party (Art. 3(7)). -/
inductive Identifiability where
  /-- The unit cannot be identified. -/
  | anonymous
  /-- Art. 3(10): identification by any means other than direct identification. -/
  | indirect
  /-- Art. 3(9): identification from the name, the address or a publicly accessible
      identification number. -/
  | direct
  deriving DecidableEq, Repr

/-- Art. 3(9), (10): the identifiers the data contain. -/
structure Identifiers where
  /-- Art. 3(9): the name of the unit. -/
  name : Bool := false
  /-- Art. 3(9): its address. -/
  address : Bool := false
  /-- Art. 3(9): a publicly accessible identification number. -/
  publicIdNumber : Bool := false
  /-- Art. 3(7), (10): identification by other means reasonably used by a third party. -/
  otherMeans : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(9), (10): classification of identifiability. -/
def Identifiers.classify (i : Identifiers) : Identifiability :=
  if i.name || i.address || i.publicIdNumber then .direct
  else if i.otherMeans then .indirect
  else .anonymous

/-- Art. 3(9): a name always gives direct identification. -/
theorem classify_name (i : Identifiers) (h : i.name = true) : i.classify = .direct := by
  simp [Identifiers.classify, h]

/-- Arts. 19 to 23: the ways in which confidential data may be used or disclosed. -/
inductive Channel where
  /-- Art. 20(2), 21(5), 22(3): use for non-statistical purposes. -/
  | nonStatisticalUse
  /-- Art. 20(3): dissemination of statistical results. -/
  | release
  /-- Art. 19: dissemination of a public use file. -/
  | publicUseFile
  /-- Art. 23: access for researchers. -/
  | researchAccess
  /-- Art. 21(1): transmission between ESS authorities. -/
  | essTransmission
  /-- Art. 21(2): transmission between an ESS authority and an ESCB member. -/
  | escbTransmission
  deriving DecidableEq, Repr

/-- Art. 3(4), 19, 20(2), (3), 23: channels through which data leave the statistical
    authorities or their statistical purpose (transmissions under Art. 21 stay within the ESS
    and the ESCB). -/
def Channel.isDisclosure : Channel → Bool
  | .nonStatisticalUse | .release | .publicUseFile | .researchAccess => true
  | .essTransmission | .escbTransmission => false

/-- Arts. 19 to 23 and 25: a proposed use or disclosure of data on statistical units. -/
structure Request where
  /-- The channel. -/
  channel : Channel
  /-- Art. 3(7), (9), (10): identifiability of what is used or disclosed. -/
  identifiability : Identifiability
  /-- Art. 25: data lawfully available to the public and remaining so. -/
  publiclyAvailable : Bool := false
  /-- Art. 20(2), (3)(b): unambiguous consent or agreement of the statistical unit. -/
  consent : Bool := false
  /-- Art. 20(3)(a): an act of the Parliament and the Council lays down conditions. -/
  legislativeAct : Bool := false
  /-- Art. 20(3)(a): the statistical unit requested protection of its confidentiality. -/
  unitRequestedProtection : Bool := false
  /-- Arts. 19, 21(1), (2), 23: the data were transmitted to the Commission (Eurostat). -/
  atEurostat : Bool := false
  /-- Arts. 19, 21(1), (2), 23: approval of the NSI or other national authority that provided
      the data. -/
  providerApproval : Bool := false
  /-- Art. 21(1), (2): the transmission is necessary for European statistics or their quality. -/
  necessary : Bool := false
  /-- Art. 21(2): the necessity has been justified. -/
  necessityJustified : Bool := false
  /-- Art. 21(3): a transmission beyond the first one. -/
  onward : Bool := false
  /-- Art. 21(3): explicit authorisation of the collecting authority. -/
  collectorAuthorisation : Bool := false
  /-- Art. 23: researchers carrying out statistical analyses for scientific purposes. -/
  research : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(7) and Art. 25: the data are confidential: they identify a unit and are not lawfully
    public. -/
def Request.confidential (r : Request) : Bool :=
  r.identifiability != .anonymous && !r.publiclyAvailable

/-- Arts. 19, 21(1), (2), 23: approval of the providing national authority for data held by
    Eurostat. -/
def Request.approvalOk (r : Request) : Bool := !r.atEurostat || r.providerApproval

/-- Arts. 19 to 23 and 25: the confidentiality decision.

* Art. 20(2): non-statistical use only with the unit's consent.
* Art. 20(3): identifying results only (a) under a legislative act, unless the unit requested
  protection, or (b) with the unit's agreement.
* Art. 19: public use files only of anonymous records, with approval for data at Eurostat.
* Art. 23: researchers only data allowing indirect identification, with approval.
* Art. 21(1) to (3): transmissions if necessary (and justified for the ESCB), with approval and,
  for onward transmission, the collecting authority's authorisation. -/
def allowed (r : Request) : Bool :=
  match r.channel with
  | .nonStatisticalUse => !r.confidential || r.consent
  | .release => !r.confidential || r.consent || (r.legislativeAct && !r.unitRequestedProtection)
  | .publicUseFile => r.identifiability == .anonymous && r.approvalOk
  | .researchAccess =>
      !r.confidential || (r.identifiability == .indirect && r.research && r.approvalOk)
  | .essTransmission =>
      !r.confidential || (r.necessary && r.approvalOk && (!r.onward || r.collectorAuthorisation))
  | .escbTransmission =>
      !r.confidential || (r.necessary && r.necessityJustified && r.approvalOk &&
        (!r.onward || r.collectorAuthorisation))

/-- Art. 19: a public use file never contains records allowing direct identification. -/
theorem direct_never_publicUseFile (r : Request) (hc : r.channel = .publicUseFile)
    (hd : r.identifiability = .direct) : allowed r = false := by
  simp [allowed, hc, hd]

/-- Art. 19: every public use file allowed is anonymous. -/
theorem publicUseFile_anonymous (r : Request) (hc : r.channel = .publicUseFile)
    (h : allowed r = true) : r.identifiability = .anonymous := by
  simp only [allowed, hc, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

/-- Art. 23: researchers never get confidential data allowing direct identification. -/
theorem direct_never_research (r : Request) (hc : r.channel = .researchAccess)
    (hd : r.identifiability = .direct) (hp : r.publiclyAvailable = false) :
    allowed r = false := by
  simp [allowed, hc, hd, hp, Request.confidential]

/-- Art. 20(3): confidential results are disseminated only with the unit's agreement or under a
    legislative act where the unit did not request protection. -/
theorem release_requires (r : Request) (hc : r.channel = .release) (hconf : r.confidential = true)
    (h : allowed r = true) :
    r.consent = true ∨ (r.legislativeAct = true ∧ r.unitRequestedProtection = false) := by
  simp only [allowed, hc, hconf, Bool.not_true, Bool.false_or, Bool.or_eq_true,
    Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h

/-- Arts. 19, 20(2), (3), 23 and 25: data allowing direct identification that are not lawfully
    public are never disclosed or used for non-statistical purposes without the unit's consent,
    unless a legislative act under Art. 20(3)(a) provides for it. -/
theorem direct_disclosure_requires_consent (r : Request) (hc : r.channel.isDisclosure = true)
    (hd : r.identifiability = .direct) (hp : r.publiclyAvailable = false)
    (hl : r.legislativeAct = false) (h : allowed r = true) : r.consent = true := by
  cases hch : r.channel <;>
    simp_all [allowed, Request.confidential, Request.approvalOk, Channel.isDisclosure]

/-- Art. 20(3)(a): counterexample to the unqualified property: under a legislative act, results
    identifying a unit directly may be disseminated without its consent if it did not request
    protection. -/
def legislativeActRelease : Request :=
  { channel := .release, identifiability := .direct, legislativeAct := true }

/-- Art. 20(3)(a): the counterexample is allowed although there is no consent. -/
theorem legislativeAct_counterexample :
    legislativeActRelease.consent = false ∧ allowed legislativeActRelease = true := by decide

/-- Art. 25: counterexample: lawfully public data on a unit (its name in a public register) are
    not confidential and may be disseminated without consent. -/
def publicRegisterRelease : Request :=
  { channel := .release, identifiability := .direct, publiclyAvailable := true }

/-- Art. 25: the counterexample is allowed although there is no consent. -/
theorem publicRegister_counterexample :
    publicRegisterRelease.consent = false ∧ allowed publicRegisterRelease = true := by decide

/-- Art. 20(3)(a): if the unit requested protection, an identifying result is not disseminated
    without its agreement, even under a legislative act. -/
theorem protection_request_blocks (r : Request) (hc : r.channel = .release)
    (hconf : r.confidential = true) (hu : r.unitRequestedProtection = true)
    (hn : r.consent = false) : allowed r = false := by
  simp [allowed, hc, hconf, hu, hn]

/-- Art. 20(3)(b): non-vacuity: with the unit's agreement a directly identifying result is
    disseminated. -/
def consentedRelease : Request :=
  { channel := .release, identifiability := .direct, consent := true }

/-- Art. 20(3)(b): the consented release is allowed. -/
theorem consentedRelease_allowed : allowed consentedRelease = true := by decide

/-- Arts. 19 to 23: consent never makes a use or disclosure unlawful. -/
theorem allowed_consent_mono (r : Request) (h : allowed r = true) :
    allowed { r with consent := true } = true := by
  cases hch : r.channel <;>
    simp_all [allowed, Request.confidential, Request.approvalOk]

/-- Art. 21(1), (2): data transmitted to Eurostat are not transmitted further without the
    approval of the national authority that provided them. -/
theorem eurostat_needs_approval (r : Request)
    (hc : r.channel = .essTransmission ∨ r.channel = .escbTransmission)
    (hconf : r.confidential = true) (he : r.atEurostat = true) (ha : r.providerApproval = false) :
    allowed r = false := by
  rcases hc with hc | hc <;> simp [allowed, hc, hconf, he, ha, Request.approvalOk]

/-- Art. 21(3): onward transmission needs the authorisation of the collecting authority. -/
theorem onward_needs_authorisation (r : Request)
    (hc : r.channel = .essTransmission ∨ r.channel = .escbTransmission)
    (hconf : r.confidential = true) (ho : r.onward = true)
    (ha : r.collectorAuthorisation = false) : allowed r = false := by
  rcases hc with hc | hc <;> simp [allowed, hc, hconf, ho, ha]

/-- Art. 21(2): a transmission to the ESCB allowed is also allowed within the ESS. -/
theorem escb_stricter (r : Request) (h : allowed { r with channel := .escbTransmission } = true) :
    allowed { r with channel := .essTransmission } = true := by
  simp only [allowed, Request.confidential, Request.approvalOk, Bool.or_eq_true,
    Bool.and_eq_true] at h ⊢
  rcases h with h | ⟨⟨⟨⟨h1, _⟩, h3⟩, h4⟩⟩
  · exact Or.inl h
  · exact Or.inr ⟨⟨h1, h3⟩, h4⟩

/-- Art. 3(7): data that identify no unit are not confidential and may be released or used. -/
theorem anonymous_free (r : Request) (ha : r.identifiability = .anonymous)
    (hc : r.channel ≠ .publicUseFile ∨ r.approvalOk = true) : allowed r = true := by
  cases hch : r.channel <;> simp_all [allowed, Request.confidential]

/-- Art. 22(1), (2): categories of persons working for the Commission (Eurostat). -/
inductive StaffCategory where
  /-- Art. 3(11), 22(1): officials of the Commission (Eurostat). -/
  | official
  /-- Art. 3(12), 22(2): other staff. -/
  | otherStaff
  /-- Art. 22(2): natural persons working for Eurostat under contract. -/
  | contractor
  deriving DecidableEq, Repr

/-- Art. 22(1), (2): access to confidential data within the Commission (Eurostat). -/
def staffAccess (c : StaffCategory) (withinDomain exceptionalGrant : Bool) : Bool :=
  withinDomain && (c == .official || exceptionalGrant)

/-- Art. 22(1), (2): nobody has access outside the specific domain of work. -/
theorem staffAccess_domain (c : StaffCategory) (g : Bool) : staffAccess c false g = false := by
  simp [staffAccess]

/-- Art. 22(2): staff other than officials need an exceptional grant. -/
theorem staffAccess_nonOfficial (c : StaffCategory) (hc : c ≠ .official) (d : Bool) :
    staffAccess c d false = false := by
  cases c <;> simp_all [staffAccess]

/-- Art. 20(5) and Art. 22(3): the confidentiality duty binds anyone who had access, even after
    the cessation of their functions. -/
def confidentialityDuty (hadAccess _functionsCeased : Bool) : Bool := hadAccess

/-- Art. 20(5) and Art. 22(3): the duty does not end with the functions. -/
theorem duty_survives (a : Bool) : confidentialityDuty a true = confidentialityDuty a false := rfl

/-! ## Final provisions (Arts. 27a and 29) -/

/-- Art. 27a: the Commission's evaluation report is due by 27 December 2029. -/
def evaluationDeadline : Date := ⟨2029, 12, 27⟩

/-- Art. 29: publication in the Official Journal (OJ L 87, 31.3.2009). -/
def published : Date := ⟨2009, 3, 31⟩

/-- Art. 29: entry into force on the day following publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 29: the Regulation entered into force on 1 April 2009. -/
theorem inForce_eq : inForce = ⟨2009, 4, 1⟩ := by decide

end EuLaw.Statistics.EuropeanStatistics
