import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Time.Reg1182_71Periods
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology

/-!
# Welfare of dogs and cats and their traceability, Regulation (EU) 2026/1818

Regulation (EU) 2026/1818 of the European Parliament and of the Council of 17 June 2026 on the
welfare of dogs and cats and their traceability, OJ L, 2026/1818, 10.8.2026,
ELI <http://data.europa.eu/eli/reg/2026/1818/oj>.

Version used: the original unamended OJ text (CELEX 32026R1818). CELLAR records no amending act
and no consolidated version. Pending proposals were not checked against their text; none is
modelled.

## Provisions modelled

* Art. 1: subject matter (welfare of dogs and cats bred or kept in establishments or placed on
  the market, and their traceability).
* Art. 2: material scope (breeding, keeping, tracing, placing on the market and entry into the
  Union) and the Art. 2(2) exclusion of dogs and cats intended or used for scientific purposes
  or clinical trials required for the marketing authorisation of veterinary medicinal products.
* Art. 3: personal scope (Chapter II operators, Chapter III owners, Chapter V persons bringing
  animals into the Union) and the Art. 3(4) farmer refuge exemption for free-roaming stray cats
  useful for pest control, where the farmer is not an operator and does not place cats on the
  market.
* Art. 4: definitions, including dog and cat species, welfare, hybrid generations one to four,
  breeding, keeping, placing on the market, advertising, online platform, bitch, queen,
  livestock guardian and herding dogs, the four establishment types, operator, competent
  authorities, breeding strategy, euthanasia, mutilation, neutering, suffering, housing, kennel,
  cattery, animal carer, enrichments, tethering, container, responsible ownership, pet owner,
  pet, Rapid Alert System, AAC Network and non-commercial movement.
* Art. 5: reduced obligations for a breeding establishment producing no more than two litters per
  calendar year and for a shelter keeping no more than a combined total of 15 dogs or cats at any
  given time, or any foster home.
* Art. 6: general welfare principles (nutrition, environment, health, species-specific
  behaviour, mental state).
* Art. 7: general welfare obligations of operators, the foster home limit of five dogs or cats
  or one litter and the Member State derogation, the bans on cruelty, abuse and abandonment,
  rehoming on cessation, sufficient animal carers, monitoring of animal-based indicators and the
  Art. 7(8) delegated acts.
* Art. 8: breeding strategy obligations, the veterinarian assessment of excessive conformational
  traits, the Art. 8(3) delegated acts by 30 June 2030 and 30 June 2036, and the Art. 8(4)
  prohibitions on close-relative breeding without competent-authority approval and on breeding
  for hybrids.
* Art. 9: notification and registration of establishments, the fields of the notification, the
  five-working-day cessation notice, reuse of the Art. 84 register of Regulation (EU) 2016/429
  and the register kept by the competent authority.
* Art. 10: approval of breeding establishments producing or intending to produce more than five
  litters per calendar year or keeping more than a combined total of five bitches or queens,
  on-site or remote inspections, certificates and the public list of approved establishments.
* Art. 11: written information to the acquirer on responsible ownership, feeding, care, health,
  housing and behavioural needs, and the minimum content of the health history.
* Art. 12: animal carer competences, documentation, at least one trained carer other than a
  volunteer or intern, transfer of knowledge and the implementing acts by 31 August 2029.
* Art. 13: advisory welfare visits by a veterinarian, the initial deadline of 31 August 2029 or
  one year after notification of a new establishment, record retention for at least four years
  and the delegated acts by 31 August 2028.
* Art. 14: feeding and watering, clean fresh water ad libitum, appropriate feed, avoidance of
  harmful substances and abrupt changes, clean facilities, equal access and the written
  veterinarian adjustment recorded for its duration.
* Art. 15: housing, the applicability of Annex I, building and resting place conditions, the
  container ban and its exceptions, the one-hour daily outdoor access for dogs older than eight
  weeks, cattery design, thermoneutral zones, heating and cooling, light and dark periods and
  the exemptions for livestock guardian and herding dogs.
* Art. 16: health (daily inspection and more frequent inspection of vulnerable animals, separate
  area and treatment, euthanasia under anaesthesia and analgesia and its emergency exemption,
  parasite and vaccination measures, safe enrichments, breeding health, minimum ages, litter
  frequency, recuperation, lactation bar and the disposition of retired animals).
* Art. 17: behavioural needs, restrictions on movement areas, the one-hour tethering limit and
  its exceptions, the military, police and customs exemption, socialisation, the documented
  socialisation strategy and accessible enrichments.
* Art. 18: painful practices, the medical justification for mutilations with anaesthesia,
  prolonged analgesia and a veterinarian, documentation and three-year retention after transfer,
  the trap-neuter-return cat ear exception, neutering and the male-cat veterinary nurse option,
  the banned handling practices and the service-dog exemption.
* Art. 19: aesthetic shows, exhibitions and competitions, excluding excessive conformational
  traits and mutilations altering physical characteristics.
* Art. 20: individual identification by a single injectable transponder with a readable
  microchip, the three-month, 30-day and arrival deadlines, the pre-31 August 2028 microchip
  equivalence, registration within two working days, ownership change within two weeks, death
  recording, unreadable transponders and the staged dates of 31 August 2030, 2036 and 2041.
* Art. 21: online advertising warnings, the mandatory operator wording and the equivalent
  responsible-ownership wording for other persons, proof of identification and registration,
  species, sex, date and country of birth and breed, the unique verification token and weblink,
  online platform design without general monitoring, the free public verification system and the
  implementing acts by 31 August 2028 and 31 August 2029.
* Art. 22: training courses for animal carers, approval of content, certification and the Union
  Reference Centre for Animal Welfare.
* Art. 23: national databases, use of another Member State's database, interoperability, the
  Commission index database and the implementing acts by 31 August 2028 and 31 August 2029.
* Art. 24: collection and publication of Annex III animal welfare data and the three-yearly
  report first due by 31 August 2032, covering the previous three years.
* Art. 25: controllers, purpose limitation and the ban on divulging personal data, and the
  retention periods of 10 years, 18 months, 25 years or five years after death, and five years.
* Art. 26: entry into the Union, the welfare and listing conditions, the official certificate,
  pre-entry identification by a veterinarian, registration within five working days, the
  non-commercial pre-notification at least five working days before crossing, the six-month
  registration rule and the implementing acts by 31 August 2034.
* Art. 27: amendment of the Annexes by delegated acts, the listed topics, scientific or
  technical evidence and transition periods.
* Art. 28: exercise of the delegation, indeterminate delegation from 30 August 2026, revocation
  on the day after publication, consultation of experts and the two-month objection period
  extendable by two months.
* Art. 29: the Standing Committee on Plants, Animals, Food and Feed, examination procedure and
  the bar on adoption where no opinion is delivered.
* Art. 30: stricter national rules that do not interfere with the internal market, notification
  by 31 August 2028 and the ban on prohibiting or impeding animals from another Member State.
* Art. 31: monitoring reports by 31 August 2033 and every three years, evaluation by 31 August
  2040, its findings and the information supplied by Member States.
* Art. 32: effective, proportionate and dissuasive penalties, including for abandonment, and
  notification of national rules and amendments.
* Art. 33: entry into force on 30 August 2026 and the staged application from 31 August 2028,
  31 August 2029, 1 July 2030, 31 August 2030, 31 August 2031, 31 August 2033, 31 August 2034,
  1 July 2036 and 31 August 2036.

## Assumptions

* Purely qualitative assessments (welfare adequacy, appropriate environment, sufficient carers,
  suitable facilities, medical indications, exceptional circumstances) are Boolean inputs.
* Dates are calendar dates of the proleptic Gregorian calendar (`EuLaw.Time.Date`). Periods in
  working days use `EuLaw.Time.Reg1182_71Periods.workingDaysPeriodEnd` with the list of public
  holidays supplied; the day of the event does not count (Art. 3(1) and (3) of Regulation
  (EEC, Euratom) No 1182/71).
* Periods in months and years use calendar months (`Date.addMonths`), as in Art. 3(2)(c) of
  Regulation (EEC, Euratom) No 1182/71.
* "At any given time" limits (Art. 5(2), Art. 7(2), Art. 10(1)) are compared on the number of
  animals or bitches and queens kept simultaneously.
* Art. 7(2) is read literally: no more than five dogs or cats in total, or one litter with or
  without its mother, may be in a foster home at any given time. A Member State may allow more
  where space and carers are sufficient.
* A vulnerable dog or cat under Art. 16(1)(a) is read as requiring more than one inspection per
  day; other animals require at least one inspection per day.
* Puppies and kittens under Annex I point 1.1 are read as requiring more than two meals per day,
  modelled as at least three; all other dogs and cats require at least two.
* Annex I point 3.1 fixes 10 months as the minimum breeding age of female cats; point 3.2 does
  not state a numeric age for bitches and is modelled by the second oestrus. Point 3.4 gives a
  recuperation period of one year (12 months) after three litters within two years.
* Ear-tipping of cats under Art. 18(3) is confined to trap-neuter-return programmes and does not
  extend the medical justification of Art. 18(1) to other mutilations.
* The online verification token of Art. 21(3) is required for every online advertisement for
  placing a dog or cat on the Union market; Art. 21(2) permits non-operators to use different
  wording with the same meaning.
* The five working days of Art. 26(4) pre-notification are counted under Regulation 1182/71: a
  notification satisfies the rule if the fifth working day after it falls on or before the day
  of border crossing.
* The staged dates of Art. 20(7), Art. 24(2), Art. 31 and Art. 33 and the delegated and
  implementing act deadlines are fixed calendar dates as printed in the OJ text.
-/

namespace EuLaw.Agriculture.DogsAndCatsWelfare

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Institutions
open EuLaw.Institutions.OfficialJournal
open EuLaw.Institutions.Comitology

/-! ## Dates and staged application (Arts. 13, 20, 21, 23, 24, 26, 28, 30, 31 and 33) -/

/-- Signature date: 17 June 2026. -/
def adopted : Date := ⟨2026, 6, 17⟩

/-- Publication in OJ L, 2026/1818 of 10 August 2026. -/
def published : Date := ⟨2026, 8, 10⟩

/-- Art. 33: entry into force on the twentieth day following publication, 30 August 2026. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 33: general application from 31 August 2028. -/
def generalApplication : Date := ⟨2028, 8, 31⟩

/-- Art. 33(a): application of Art. 16 from 31 August 2029. -/
def art16Application : Date := ⟨2029, 8, 31⟩

/-- Art. 33(b): application of Art. 21(3) and Art. 23(1) from 31 August 2030. -/
def art21_3_23_1Application : Date := ⟨2030, 8, 31⟩

/-- Art. 33(c): application of Art. 8(2) from 1 July 2030. -/
def art8_2Application : Date := ⟨2030, 7, 1⟩

/-- Art. 33(d): application of Art. 15, Art. 21(3) second subparagraph, Art. 21(4) and (5),
    Art. 22(1)(a) to (c), Art. 23(3) and (4), and Art. 26(1), (2) and (3) from 31 August 2031. -/
def art2031Application : Date := ⟨2031, 8, 31⟩

/-- Art. 33(e): application of Art. 12(2) and (3) from 31 August 2033. -/
def art12Application : Date := ⟨2033, 8, 31⟩

/-- Art. 33(f): application of Art. 10 from 31 August 2034. -/
def art10Application : Date := ⟨2034, 8, 31⟩

/-- Art. 33(c): application of Art. 8(1) from 1 July 2036. -/
def art8_1Application : Date := ⟨2036, 7, 1⟩

/-- Art. 33(g): application of Art. 26(4) from 31 August 2036. -/
def art26_4Application : Date := ⟨2036, 8, 31⟩

/-- Art. 20(7)(a): identification and registration for operators and persons placing on the
    market from 31 August 2030. -/
def identificationOperators : Date := ⟨2030, 8, 31⟩

/-- Art. 20(7)(b): identification and registration for pet owners and other non-operators who do
    not place dogs on the market from 31 August 2036. -/
def identificationNonOperatorsDogs : Date := ⟨2036, 8, 31⟩

/-- Art. 20(7)(c): identification and registration for pet owners and other non-operators who do
    not place cats on the market from 31 August 2041. -/
def identificationNonOperatorsCats : Date := ⟨2041, 8, 31⟩

/-- Art. 13(2): delegated acts on the minimum criteria of the advisory visit by 31 August 2028. -/
def art13DelegatedDeadline : Date := ⟨2028, 8, 31⟩

/-- Art. 21(6)(a): implementing acts on proof of identification and registration by 31 August
    2028. -/
def art21ProofDeadline : Date := ⟨2028, 8, 31⟩

/-- Art. 23(4): implementing acts on the minimum content and proof functionality by 31 August
    2028. -/
def art23ContentDeadline : Date := ⟨2028, 8, 31⟩

/-- Art. 30(2): Member State notification of existing stricter national rules by 31 August
    2028. -/
def art30NotificationDeadline : Date := ⟨2028, 8, 31⟩

/-- Art. 12(4): implementing acts on training courses by 31 August 2029. -/
def art12ImplementingDeadline : Date := ⟨2029, 8, 31⟩

/-- Art. 21(6)(b) and (c): implementing acts on the verification system by 31 August 2029. -/
def art21SystemDeadline : Date := ⟨2029, 8, 31⟩

/-- Art. 23(4): implementing acts on interoperability, registry and interconnection by 31 August
    2029. -/
def art23InteroperabilityDeadline : Date := ⟨2029, 8, 31⟩

/-- Art. 8(3): delegated acts on excessive conformational traits by 30 June 2030. -/
def art8ConformationDeadline : Date := ⟨2030, 6, 30⟩

/-- Art. 24(2): first three-yearly report by 31 August 2032. -/
def art24FirstReport : Date := ⟨2032, 8, 31⟩

/-- Art. 31(1): first monitoring report by 31 August 2033. -/
def art31FirstReport : Date := ⟨2033, 8, 31⟩

/-- Art. 26(4): implementing acts on the Union pet traveller database by 31 August 2034. -/
def art26ImplementingDeadline : Date := ⟨2034, 8, 31⟩

/-- Art. 8(3): delegated acts on genotypes by 30 June 2036. -/
def art8GenotypeDeadline : Date := ⟨2036, 6, 30⟩

/-- Art. 31(2): evaluation and report by 31 August 2040. -/
def art31EvaluationDeadline : Date := ⟨2040, 8, 31⟩

/-- Art. 33: the entry into force is the twentieth day after publication. -/
theorem inForce_eq_published_add_twenty : inForce = published.addDays 20 := rfl

/-- Art. 33: entry into force on 30 August 2026. -/
theorem inForce_eq : inForce = ⟨2026, 8, 30⟩ := by decide

/-- Art. 33: all staged application dates are ordered from entry into force to evaluation. -/
theorem staged_application_order :
    inForce.toDays < generalApplication.toDays ∧
    generalApplication.toDays < art16Application.toDays ∧
    art16Application.toDays < art8_2Application.toDays ∧
    art8_2Application.toDays < art21_3_23_1Application.toDays ∧
    art21_3_23_1Application.toDays < art2031Application.toDays ∧
    art2031Application.toDays < art12Application.toDays ∧
    art12Application.toDays < art10Application.toDays ∧
    art10Application.toDays < art8_1Application.toDays ∧
    art8_1Application.toDays < art26_4Application.toDays ∧
    art26_4Application.toDays < art31EvaluationDeadline.toDays := by decide

/-- Art. 33: the Art. 8(2) date precedes the Art. 21(3) and Art. 23(1) date in 2030. -/
theorem art8_2_before_2030_august :
    art8_2Application.toDays < art21_3_23_1Application.toDays := by decide

/-- Art. 20(7): the three identification stages are ordered. -/
theorem identification_stages_order :
    identificationOperators.toDays < identificationNonOperatorsDogs.toDays ∧
    identificationNonOperatorsDogs.toDays < identificationNonOperatorsCats.toDays := by decide

/-- Art. 20(7)(a) coincides with the Art. 33(b) date of 31 August 2030. -/
theorem identification_operators_eq_art21_3 : identificationOperators = art21_3_23_1Application := rfl

/-- Art. 24(2): the three-yearly report for index `k` (first report at `k = 0`). -/
def art24ReportDue (k : Nat) : Date := ⟨2032 + 3 * k, 8, 31⟩

/-- Art. 24(2): the covered calendar years of report index `k`. -/
def art24CoveredYears (k : Nat) : List Nat := [2029 + 3 * k, 2030 + 3 * k, 2031 + 3 * k]

/-- Art. 24(2): first report due 31 August 2032. -/
theorem art24_first_report : art24ReportDue 0 = ⟨2032, 8, 31⟩ := rfl

/-- Art. 24(2): second report due 31 August 2035. -/
theorem art24_second_report : art24ReportDue 1 = ⟨2035, 8, 31⟩ := rfl

/-- Art. 24(2): third report due 31 August 2038. -/
theorem art24_third_report : art24ReportDue 2 = ⟨2038, 8, 31⟩ := rfl

/-- Art. 24(2): the first report covers 2029, 2030 and 2031. -/
theorem art24_first_covered_years : art24CoveredYears 0 = [2029, 2030, 2031] := rfl

/-- Art. 24(2) and Art. 31(1): the first monitoring report follows the first Article 24 report. -/
theorem art24_first_before_art31_first :
    art24FirstReport.toDays < art31FirstReport.toDays := by decide

/-- Art. 31(1): the three-yearly monitoring report for index `k` (first at `k = 0`). -/
def art31MonitoringDue (k : Nat) : Date := ⟨2033 + 3 * k, 8, 31⟩

/-- Art. 31(1): first monitoring report due 31 August 2033. -/
theorem art31_first_monitoring : art31MonitoringDue 0 = ⟨2033, 8, 31⟩ := rfl

/-- Art. 31(1): second monitoring report due 31 August 2036. -/
theorem art31_second_monitoring : art31MonitoringDue 1 = ⟨2036, 8, 31⟩ := rfl

/-- Art. 31(1) and (2): the 2040 evaluation falls after the third monitoring report and before
    the fourth. -/
theorem art31_evaluation_between_reports :
    (art31MonitoringDue 2).toDays < art31EvaluationDeadline.toDays ∧
    art31EvaluationDeadline.toDays < (art31MonitoringDue 3).toDays := by decide

/-- Art. 28(2): delegated power is conferred from 30 August 2026. -/
def delegationStart : Date := inForce

/-- Art. 28(2): delegation starts on entry into force. -/
theorem delegationStart_eq_inForce : delegationStart = inForce := rfl

/-- Art. 28(6): objection period of two months and the two-month extension. -/
def objectionMonths : Nat := 2

/-- Art. 28(6): maximum extension of the objection period, in months. -/
def objectionExtensionMonths : Nat := 2

/-- Art. 28(6): the objection period can reach four months. -/
theorem objection_total_months :
    objectionMonths + objectionExtensionMonths = 4 := by decide

/-- Art. 28(3): a revocation takes effect the day following publication of the decision, or a
    later date specified in it. -/
def revocationEffective (decisionPublished : Date) (later : Option Date) : Date :=
  match later with
  | none => decisionPublished.addDays 1
  | some d => d

/-- Art. 28(3): without a later date the revocation takes effect the day after publication. -/
theorem revocation_next_day :
    revocationEffective ⟨2026, 9, 1⟩ none = ⟨2026, 9, 2⟩ := by decide

/-! ## Calendar and retention helpers -/

/-- The later of two dates (as a `Date`). -/
def latestDate (a b : Date) : Date :=
  Date.ofDays (max a.toDays b.toDays)

/-- `latestDate a b` is not earlier than `a`. -/
theorem toDays_le_latestDate_left (a b : Date) : a.toDays ≤ (latestDate a b).toDays := by
  unfold latestDate
  rw [(Date.ofDays_spec _).2]
  exact Nat.le_max_left _ _

/-- `latestDate a b` is not earlier than `b`. -/
theorem toDays_le_latestDate_right (a b : Date) : b.toDays ≤ (latestDate a b).toDays := by
  unfold latestDate
  rw [(Date.ofDays_spec _).2]
  exact Nat.le_max_right _ _

/-- A retention period of `months` calendar months ending from a starting date. -/
def retentionEnd (start : Date) (months : Nat) : Date := start.addMonths months

/-- The record must be kept on day `d` when `d` is between the start and the end of the
    retention period. -/
def mustRetain (start : Date) (months : Nat) (d : Date) : Bool :=
  decide (start.toDays ≤ d.toDays) &&
    decide (d.toDays < (retentionEnd start months).toDays)

/-- A retention period never ends before it starts. -/
theorem retentionEnd_ge_start {start : Date} (h : start.Valid) (months : Nat) :
    start.toDays ≤ (retentionEnd start months).toDays :=
  Date.toDays_le_addMonths h months

/-- Once the retention period has ended, the duty to retain does not revive. -/
theorem mustRetain_false_after {start d d' : Date} {months : Nat}
    (h : (retentionEnd start months).toDays ≤ d.toDays) (hd : d.toDays ≤ d'.toDays) :
    mustRetain start months d' = false := by
  simp only [mustRetain, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right
  omega

/-! ## Scope and definitions (Arts. 1 to 4) -/

/-- Art. 4(a) and (b): the two species covered. -/
inductive Species where
  /-- A dog (Canis lupus familiaris). -/
  | dog
  /-- A cat (Felis silvestris catus). -/
  | cat
  deriving DecidableEq, Repr

/-- Art. 2(1) and (2): the purpose of breeding, keeping, tracing, marketing or entry. -/
inductive Purpose where
  /-- Ordinary breeding, keeping, tracing or placing on the market. -/
  | ordinary
  /-- Scientific purposes (excluded by Art. 2(2)). -/
  | scientific
  /-- Clinical trials required for the marketing authorisation of veterinary medicinal
      products (excluded by Art. 2(2)). -/
  | clinicalTrial
  deriving DecidableEq, Repr

/-- Art. 2(2): scientific purposes and those clinical trials are outside the Regulation. -/
def Purpose.inScope : Purpose → Bool
  | .ordinary => true
  | .scientific | .clinicalTrial => false

/-- Art. 3(4): farmers offering refuge to free-roaming stray cats useful for pest control are
    excluded where they are not operators and do not place those cats on the market. -/
def farmerRefugeExempt (farmerRefuge isOperator placesOnMarket : Bool) : Bool :=
  farmerRefuge && !isOperator && !placesOnMarket

/-- Arts. 1 to 3: whether an activity or animal is within the Regulation. -/
def activityInScope (purpose : Purpose) (farmerRefuge isOperator placesOnMarket : Bool) : Bool :=
  purpose.inScope && !farmerRefugeExempt farmerRefuge isOperator placesOnMarket

/-- Art. 2(2): a scientific purpose or required clinical trial is always excluded. -/
theorem scientific_out_of_scope (p : Purpose) (hp : p = .scientific) :
    activityInScope p false false false = false := by
  simp [activityInScope, Purpose.inScope, hp]

/-- Art. 2(2): a clinical trial for a veterinary medicinal product is excluded. -/
theorem clinical_trial_out_of_scope :
    activityInScope .clinicalTrial false false false = false := by decide

/-- Art. 3(4): the farmer refuge exemption needs all three conditions. -/
theorem farmer_refuge_exempt_iff (fr op pm : Bool) :
    farmerRefugeExempt fr op pm = true ↔ fr = true ∧ op = false ∧ pm = false := by
  cases fr <;> cases op <;> cases pm <;> simp [farmerRefugeExempt]

/-- Art. 3(4): a farmer offering refuge who is an operator is not exempt. -/
theorem farmer_operator_not_exempt :
    farmerRefugeExempt true true false = false := by decide

/-- Art. 3(4): a farmer offering refuge who places the cats on the market is not exempt. -/
theorem farmer_marketing_not_exempt :
    farmerRefugeExempt true false true = false := by decide

/-- Art. 3(4): a non-operator farmer not placing the cats on the market is exempt. -/
theorem farmer_refuge_exempt_example :
    farmerRefugeExempt true false false = true := by decide

/-- Art. 3(4): the exemption removes the activity from scope. -/
theorem farmer_refuge_activity_out_of_scope :
    activityInScope .ordinary true false false = false := by decide

/-- Art. 4(d): hybrids are offspring in the first to fourth generations after crossbreeding. -/
def isHybridGeneration (generation : Nat) : Bool := decide (1 ≤ generation) && decide (generation ≤ 4)

/-- Art. 4(d): generation four is a hybrid. -/
theorem hybrid_generation_four : isHybridGeneration 4 = true := by decide

/-- Art. 4(d): generation five is outside the hybrid definition. -/
theorem hybrid_generation_five : isHybridGeneration 5 = false := by decide

/-- Art. 4(d): generation one is a hybrid. -/
theorem hybrid_generation_one : isHybridGeneration 1 = true := by decide

/-- Art. 4(x): an intervention is a mutilation unless therapeutic or diagnostic, neutering or
    transponder implantation, and only where it damages a sensitive part or alters bone. -/
structure Intervention where
  /-- Carried out for therapeutic or diagnostic purposes. -/
  therapeuticOrDiagnostic : Bool
  /-- The intervention is neutering. -/
  neutering : Bool
  /-- The intervention is implanting a transponder. -/
  transponder : Bool
  /-- Damage to a sensitive part of the body or alteration of bone structure. -/
  damagesSensitivePartOrBone : Bool
  deriving DecidableEq, Repr

/-- Art. 4(x): definition of mutilation. -/
def Intervention.isMutilation (i : Intervention) : Bool :=
  !i.therapeuticOrDiagnostic && !i.neutering && !i.transponder && i.damagesSensitivePartOrBone

/-- Art. 4(x): neutering is excluded from mutilation. -/
theorem neutering_not_mutilation (i : Intervention) (h : i.neutering = true) :
    i.isMutilation = false := by
  simp [Intervention.isMutilation, h]

/-- Art. 4(x): implanting a transponder is excluded from mutilation. -/
theorem transponder_not_mutilation (i : Intervention) (h : i.transponder = true) :
    i.isMutilation = false := by
  simp [Intervention.isMutilation, h]

/-- Art. 4(x): a therapeutic or diagnostic intervention is not a mutilation. -/
theorem therapeutic_not_mutilation (i : Intervention) (h : i.therapeuticOrDiagnostic = true) :
    i.isMutilation = false := by
  simp [Intervention.isMutilation, h]

/-- Art. 4(x): a non-therapeutic damaging intervention that is neither neutering nor a
    transponder is a mutilation. -/
theorem damaging_intervention_is_mutilation (i : Intervention)
    (ht : i.therapeuticOrDiagnostic = false) (hn : i.neutering = false)
    (htr : i.transponder = false) (hd : i.damagesSensitivePartOrBone = true) :
    i.isMutilation = true := by
  simp [Intervention.isMutilation, ht, hn, htr, hd]

/-! ## Exemptions, foster homes and approval thresholds (Arts. 5, 7 and 10) -/

/-- Art. 4(n): the four types of establishment. -/
inductive EstablishmentKind where
  | breeding
  | selling
  | shelter
  | fosterHome
  deriving DecidableEq, Repr

/-- The facts about an establishment relevant to the thresholds of Arts. 5, 7 and 10. -/
structure Establishment where
  /-- Type of establishment. -/
  kind : EstablishmentKind
  /-- Combined total of dogs or cats kept at any given time. -/
  animals : Nat
  /-- Litters produced per calendar year. -/
  littersPerCalendarYear : Nat
  /-- Combined total of bitches or queens kept at any given time. -/
  bitchesOrQueens : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1): a breeding establishment producing no more than two litters per calendar year is
    subject only to the reduced list of obligations. -/
def smallBreedingExemption (e : Establishment) : Bool :=
  decide (e.kind = .breeding) && decide (e.littersPerCalendarYear ≤ 2)

/-- Art. 5(1): the reduced obligations apply exactly to breeding establishments with at most two
    litters per calendar year. -/
theorem smallBreedingExemption_iff (e : Establishment) :
    smallBreedingExemption e = true ↔
      e.kind = .breeding ∧ e.littersPerCalendarYear ≤ 2 := by
  simp [smallBreedingExemption, decide_eq_true_eq]

/-- Art. 5(1): a breeding establishment with three litters is outside the reduced regime. -/
theorem three_litters_not_small :
    smallBreedingExemption ⟨.breeding, 4, 3, 2⟩ = false := by decide

/-- Art. 5(1): a breeding establishment with two litters is inside the reduced regime. -/
theorem two_litters_small :
    smallBreedingExemption ⟨.breeding, 4, 2, 2⟩ = true := by decide

/-- Art. 5(2): a shelter keeping no more than a combined total of 15 dogs or cats at any given
    time, or any foster home, is subject only to the reduced list of obligations. -/
def smallShelterOrFosterExemption (e : Establishment) : Bool :=
  (decide (e.kind = .shelter) && decide (e.animals ≤ 15)) ||
    decide (e.kind = .fosterHome)

/-- Art. 5(2): a shelter with 15 animals is within the reduced regime. -/
theorem shelter_fifteen_exempt :
    smallShelterOrFosterExemption ⟨.shelter, 15, 0, 0⟩ = true := by decide

/-- Art. 5(2): a shelter with 16 animals is outside the reduced regime. -/
theorem shelter_sixteen_not_exempt :
    smallShelterOrFosterExemption ⟨.shelter, 16, 0, 0⟩ = false := by decide

/-- Art. 5(2): any foster home is within the reduced regime, whatever the number of animals
    (subject to the Art. 7(2) placement limit). -/
theorem foster_any_number_reduced :
    smallShelterOrFosterExemption ⟨.fosterHome, 50, 2, 0⟩ = true := by decide

/-- Art. 7(2): the default foster home limit of five dogs or cats, or one litter with or without
    its mother, at any given time. -/
def fosterPlacementAllowed (animals litters : Nat) : Bool :=
  decide (animals ≤ 5) || decide (litters = 1)

/-- Art. 7(2): a Member State may allow a greater number where space and carers are sufficient. -/
def fosterPlacementAllowedWithDerogation (msPermits spaceSufficient carersSufficient : Bool)
    (animals litters : Nat) : Bool :=
  fosterPlacementAllowed animals litters || (msPermits && spaceSufficient && carersSufficient)

/-- Art. 7(2): six animals with two litters are not allowed by default. -/
theorem foster_six_two_fails : fosterPlacementAllowed 6 2 = false := by decide

/-- Art. 7(2): five animals are allowed by default. -/
theorem foster_five_allowed : fosterPlacementAllowed 5 0 = true := by decide

/-- Art. 7(2): one litter is allowed by default even with more than five animals. -/
theorem foster_one_litter_allowed : fosterPlacementAllowed 9 1 = true := by decide

/-- Art. 7(2): a greater number requires the Member State permission, sufficient space and
    sufficient carers. -/
theorem foster_derogation_needs_both :
    fosterPlacementAllowedWithDerogation true false false 9 2 = false := by decide

/-- Art. 7(2): with all three conditions a greater number is allowed. -/
theorem foster_derogation_example :
    fosterPlacementAllowedWithDerogation true true true 9 2 = true := by decide

/-- Art. 10(1): a breeding establishment needs approval when it produces or intends to produce
    more than five litters per calendar year or keeps more than a combined total of five bitches
    or queens at any given time. -/
def approvalRequired (e : Establishment) : Bool :=
  decide (e.kind = .breeding) &&
    (decide (5 < e.littersPerCalendarYear) || decide (5 < e.bitchesOrQueens))

/-- Art. 10(1): the exact approval condition. -/
theorem approvalRequired_iff (e : Establishment) :
    approvalRequired e = true ↔
      e.kind = .breeding ∧
        (5 < e.littersPerCalendarYear ∨ 5 < e.bitchesOrQueens) := by
  simp [approvalRequired, decide_eq_true_eq]

/-- Art. 10(1): no approval is required exactly where the establishment is not a breeding
    establishment, or stays within five litters and five bitches or queens. -/
theorem approvalRequired_false_iff (e : Establishment) :
    approvalRequired e = false ↔
      e.kind ≠ .breeding ∨
        (e.littersPerCalendarYear ≤ 5 ∧ e.bitchesOrQueens ≤ 5) := by
  unfold approvalRequired
  by_cases h : e.kind = .breeding
  · simp [h]
  · simp [h]

/-- Art. 10(1): six litters require approval. -/
theorem six_litters_need_approval :
    approvalRequired ⟨.breeding, 5, 6, 5⟩ = true := by decide

/-- Art. 10(1): five litters and five bitches or queens do not require approval. -/
theorem five_litters_five_females_no_approval :
    approvalRequired ⟨.breeding, 5, 5, 5⟩ = false := by decide

/-- Art. 10(1): six bitches or queens require approval even with five litters. -/
theorem six_females_need_approval :
    approvalRequired ⟨.breeding, 5, 5, 6⟩ = true := by decide

/-- Art. 5(1): a reduced-regime breeding establishment produces at most two litters per calendar
    year, below the Art. 10(1) litter threshold of more than five litters. -/
theorem smallBreeder_litters_below_approval_threshold {e : Establishment}
    (h : smallBreedingExemption e = true) : e.littersPerCalendarYear ≤ 5 := by
  rw [smallBreedingExemption_iff] at h
  omega

/-- Art. 5(1) and Art. 10(1): a reduced-regime breeding establishment keeping no more than five
    bitches or queens needs no approval. -/
theorem smallBreeder_with_five_females_no_approval {e : Establishment}
    (h : smallBreedingExemption e = true) (hf : e.bitchesOrQueens ≤ 5) :
    approvalRequired e = false := by
  rw [smallBreedingExemption_iff] at h
  rw [approvalRequired_false_iff]
  right
  constructor <;> omega

/-- Art. 5(1) and Art. 10(1): a reduced-regime breeding establishment producing two litters but
    keeping six bitches or queens still needs approval, because Art. 10 is not in the Art. 5(1)
    reduced list. -/
theorem smallBreeder_six_females_still_needs_approval :
    smallBreedingExemption ⟨.breeding, 6, 2, 6⟩ = true ∧
      approvalRequired ⟨.breeding, 6, 2, 6⟩ = true := by decide

/-- Art. 10(1) and 7(2): a selling establishment is never subject to the breeding approval. -/
theorem selling_establishment_no_approval :
    approvalRequired ⟨.selling, 100, 10, 10⟩ = false := by decide

/-! ## Notification, information, competences and visits (Arts. 9, 11, 12, 13) -/

/-- Art. 9(1): minimum information in the notification of an establishment. -/
structure EstablishmentNotification where
  operatorNameAddressContact : Bool
  location : Bool
  establishmentType : Bool
  speciesAndBreeds : Bool
  capacity : Bool
  estimatedLitters : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): the notification is complete with all six items. -/
def EstablishmentNotification.complete (n : EstablishmentNotification) : Bool :=
  n.operatorNameAddressContact && n.location && n.establishmentType &&
    n.speciesAndBreeds && n.capacity && n.estimatedLitters

/-- Art. 9(1)(e): a notification without capacity is incomplete. -/
theorem notification_missing_capacity_incomplete :
    (EstablishmentNotification.mk true true true true false true).complete = false := by decide

/-- Art. 9(1): a complete notification is accepted. -/
theorem notification_complete_example :
    (EstablishmentNotification.mk true true true true true true).complete = true := by decide

/-- Art. 9(2)(b): planned cessation notified at least five working days before the cessation
    date. -/
def cessationNoticeInTime (hol : List Date) (notified cessation : Date) : Bool :=
  decide (workingDaysPeriodEnd hol notified 5 ≤ cessation.toDays)

/-- Art. 9(2)(b): a five-working-day notice is never shorter than five calendar days. -/
theorem cessation_notice_at_least_five_days (hol : List Date) (notified : Date) :
    notified.toDays + 5 ≤ workingDaysPeriodEnd hol notified 5 :=
  days_le_workingDays hol notified 5

/-- Art. 10(3): the public list of approved breeding establishments. -/
structure ApprovalListEntry where
  nameContactWebsite : Bool
  address : Bool
  operatorName : Bool
  speciesAndBreeds : Bool
  approvalNumberAndDate : Bool
  deriving DecidableEq, Repr

/-- Art. 10(3): all five items of the public approval list must be present. -/
def ApprovalListEntry.complete (e : ApprovalListEntry) : Bool :=
  e.nameContactWebsite && e.address && e.operatorName && e.speciesAndBreeds &&
    e.approvalNumberAndDate

/-- Art. 10(3): an entry without the approval number is incomplete. -/
theorem approval_list_missing_number :
    (ApprovalListEntry.mk true true true true false).complete = false := by decide

/-- Art. 11(1) and (2): written information given to the acquirer. -/
structure AcquirerInformation where
  responsibleOwnership : Bool
  feeding : Bool
  care : Bool
  health : Bool
  housing : Bool
  behaviouralNeeds : Bool
  healthHistory : Bool
  vaccinationStatus : Bool
  medicalConditionsAndPredispositions : Bool
  diagnosticTestResults : Bool
  deriving DecidableEq, Repr

/-- Art. 11: all written information items and minimum health history items are present. -/
def AcquirerInformation.complete (i : AcquirerInformation) : Bool :=
  i.responsibleOwnership && i.feeding && i.care && i.health && i.housing &&
    i.behaviouralNeeds && i.healthHistory && i.vaccinationStatus &&
    i.medicalConditionsAndPredispositions && i.diagnosticTestResults

/-- Art. 11(2)(a): written information without the vaccination status is incomplete. -/
theorem acquirer_info_missing_vaccination :
    (AcquirerInformation.mk true true true true true true true false true true).complete = false := by
  decide

/-- Art. 11: complete written information is accepted. -/
theorem acquirer_info_complete_example :
    (AcquirerInformation.mk true true true true true true true true true true).complete = true := by
  decide

/-- Art. 12(1) and (2): the competences and documentation of an animal carer. -/
structure AnimalCarer where
  biologicalAndEthologicalNeeds : Bool
  recognisesSuffering : Bool
  managementAndEquipment : Bool
  knowsObligations : Bool
  documented : Bool
  completedTraining : Bool
  volunteer : Bool
  intern : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1) and (2): the carer has the four competences, documented. -/
def AnimalCarer.competent (c : AnimalCarer) : Bool :=
  c.biologicalAndEthologicalNeeds && c.recognisesSuffering &&
    c.managementAndEquipment && c.knowsObligations && c.documented

/-- Art. 12(3): at least one animal carer other than a volunteer or intern of the establishment
    has completed the Art. 22 training courses. -/
def hasTrainedCarerOtherThanVolunteerOrIntern (carers : List AnimalCarer) : Bool :=
  carers.any (fun c => c.completedTraining && !c.volunteer && !c.intern)

/-- Art. 12(3): a team of only volunteers does not satisfy the training requirement. -/
theorem only_volunteers_no_trained_carer :
    hasTrainedCarerOtherThanVolunteerOrIntern
      [⟨true, true, true, true, true, true, true, false⟩] = false := by decide

/-- Art. 12(3): a trained intern does not count. -/
theorem trained_intern_does_not_count :
    hasTrainedCarerOtherThanVolunteerOrIntern
      [⟨true, true, true, true, true, true, false, true⟩] = false := by decide

/-- Art. 12(3): one trained employee satisfies the requirement. -/
theorem trained_employee_counts :
    hasTrainedCarerOtherThanVolunteerOrIntern
      [⟨true, true, true, true, true, false, false, false⟩,
       ⟨true, true, true, true, true, true, false, false⟩] = true := by decide

/-- Art. 13(1)(a): the initial advisory visit deadline is 31 August 2029 or one year after
    notification of a new establishment, whichever is later. -/
def initialVisitDeadline (notified : Date) : Date :=
  latestDate ⟨2029, 8, 31⟩ (notified.addMonths 12)

/-- Art. 13(1)(a): the initial visit deadline is never before 31 August 2029. -/
theorem initialVisitDeadline_ge_2029 (notified : Date) :
    (⟨2029, 8, 31⟩ : Date).toDays ≤ (initialVisitDeadline notified).toDays :=
  toDays_le_latestDate_left _ _

/-- Art. 13(1)(a): the initial visit deadline is never before one year after notification. -/
theorem initialVisitDeadline_ge_one_year (notified : Date) :
    (notified.addMonths 12).toDays ≤ (initialVisitDeadline notified).toDays :=
  toDays_le_latestDate_right _ _

/-- Art. 13(1)(b): records of the veterinarian's findings and follow-up are kept for at least
    four years from the day of the visit. -/
def art13RecordMonths : Nat := 48

/-- Art. 13(1)(b): the record retention ends four years after the visit. -/
def art13RetentionEnd (visit : Date) : Date := retentionEnd visit art13RecordMonths

/-- Art. 13(1)(b): after four years the record need not be retained. -/
theorem art13_record_not_retained_after_end {visit d : Date}
    (h : (art13RetentionEnd visit).toDays ≤ d.toDays) :
    mustRetain visit art13RecordMonths d = false :=
  mustRetain_false_after h (Nat.le_refl _)

/-- Art. 13(1)(b): four years after a visit on 1 September 2029 is 1 September 2033. -/
theorem art13_retention_example :
    art13RetentionEnd ⟨2029, 9, 1⟩ = ⟨2033, 9, 1⟩ := by decide

/-! ## Breeding strategy and breeding prohibitions (Art. 8) -/

/-- Art. 8(1): a breeding strategy minimises the risk of genotypes detrimental to health and
    welfare. -/
def breedingStrategyOk (minimisesDetrimentalGenotypeRisk : Bool) : Bool :=
  minimisesDetrimentalGenotypeRisk

/-- Art. 8(2): selection for breeding of an animal with an excessive conformational trait is
    allowed only after a veterinarian or independent qualified person has assessed it. -/
def conformationalSelectionAllowed (excessiveTrait assessedByQualifiedPerson : Bool) : Bool :=
  !excessiveTrait || assessedByQualifiedPerson

/-- Art. 8(2): an excessive conformational trait without a prior assessment is prohibited. -/
theorem excessive_trait_unassessed_not_allowed :
    conformationalSelectionAllowed true false = false := by decide

/-- Art. 8(2): an assessed excessive trait may be selected. -/
theorem excessive_trait_assessed_allowed :
    conformationalSelectionAllowed true true = true := by decide

/-- Art. 8(2): an animal without excessive conformational trait needs no assessment. -/
theorem no_excessive_trait_allowed :
    conformationalSelectionAllowed false false = true := by decide

/-- Art. 8(4)(a): the prohibited close-relative pairings. -/
inductive Pairing where
  /-- Parent and offspring. -/
  | parentOffspring
  /-- Siblings. -/
  | siblings
  /-- Half-siblings. -/
  | halfSiblings
  /-- Grandparents and grandchildren. -/
  | grandparents
  /-- Unrelated animals. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 8(4)(a): the four prohibited pairings without approval. -/
def Pairing.prohibited : Pairing → Bool
  | .parentOffspring | .siblings | .halfSiblings | .grandparents => true
  | .unrelated => false

/-- Art. 8(4)(a): the pairing is allowed if not prohibited or if the competent authority has
    approved it to preserve a local breed with a limited genetic pool. -/
def pairingAllowed (p : Pairing) (competentAuthorityApproval : Bool) : Bool :=
  !p.prohibited || competentAuthorityApproval

/-- Art. 8(4)(a): every close-relative pairing is prohibited without approval. -/
theorem close_relative_needs_approval (p : Pairing)
    (h : p.prohibited = true) : pairingAllowed p false = false := by
  simp [pairingAllowed, h]

/-- Art. 8(4)(a): parent and offspring are prohibited without approval. -/
theorem parent_offspring_needs_approval : pairingAllowed .parentOffspring false = false := by
  decide

/-- Art. 8(4)(a): siblings are prohibited without approval. -/
theorem siblings_need_approval : pairingAllowed .siblings false = false := by decide

/-- Art. 8(4)(a): half-siblings are prohibited without approval. -/
theorem half_siblings_need_approval : pairingAllowed .halfSiblings false = false := by decide

/-- Art. 8(4)(a): grandparents and grandchildren are prohibited without approval. -/
theorem grandparents_need_approval : pairingAllowed .grandparents false = false := by decide

/-- Art. 8(4)(a): unrelated animals need no approval. -/
theorem unrelated_needs_no_approval : pairingAllowed .unrelated false = true := by decide

/-- Art. 8(4)(a): a competent authority approval permits a close-relative pairing. -/
theorem close_relative_with_approval : pairingAllowed .parentOffspring true = true := by decide

/-- Art. 8(4)(a): the approval condition is necessary and sufficient. -/
theorem pairingAllowed_iff (p : Pairing) (approval : Bool) :
    pairingAllowed p approval = true ↔ p.prohibited = false ∨ approval = true := by
  cases p <;> cases approval <;> decide

/-- Art. 8(4)(b): breeding for the purpose of producing hybrids is always prohibited. -/
def hybridBreedingAllowed : Bool := false

/-- Art. 8(4)(b): there is no approval route for breeding hybrids. -/
theorem hybrid_breeding_prohibited : hybridBreedingAllowed = false := rfl

/-- Art. 8(4)(b): the ancestry hybrid definition feeds the absolute prohibition. -/
theorem hybrid_generation_four_prohibited :
    isHybridGeneration 4 = true ∧ hybridBreedingAllowed = false := by decide

/-! ## Feeding and watering (Art. 14 and Annex I point 1) -/

/-- Art. 14 and Annex I points 1.1 to 1.4: feeding and watering conditions. -/
structure FeedingConditions where
  cleanFreshWaterAdLibitum : Bool
  feedQuantityQuality : Bool
  feedFreeOfHarmfulSubstances : Bool
  gradualChanges : Bool
  facilitiesClean : Bool
  equalAccess : Bool
  preventsContamination : Bool
  preventsInjury : Bool
  easilyCleaned : Bool
  mealsPerDay : Nat
  young : Bool
  vetAdjusted : Bool
  writtenVetAdvice : Bool
  adviceRecordKept : Bool
  deriving DecidableEq, Repr

/-- Annex I point 1.1: at least two meals per day, and more frequent feeding for puppies and
    kittens (read as at least three meals). -/
def mealsPerDayOk (young : Bool) (meals : Nat) : Bool :=
  if young then decide (3 ≤ meals) else decide (2 ≤ meals)

/-- Art. 14(1) to (4) and Annex I point 1: all feeding conditions are met. -/
def FeedingConditions.compliant (f : FeedingConditions) : Bool :=
  f.cleanFreshWaterAdLibitum && f.feedQuantityQuality && f.feedFreeOfHarmfulSubstances &&
    f.gradualChanges && f.facilitiesClean && f.equalAccess && f.preventsContamination &&
    f.preventsInjury && f.easilyCleaned &&
    ((mealsPerDayOk f.young f.mealsPerDay) ||
      (f.vetAdjusted && f.writtenVetAdvice && f.adviceRecordKept))

/-- Annex I point 1.1: one meal per day for an adult dog fails. -/
theorem one_meal_fails : mealsPerDayOk false 1 = false := by decide

/-- Annex I point 1.1: two meals per day for an adult dog passes. -/
theorem two_meals_adult_ok : mealsPerDayOk false 2 = true := by decide

/-- Annex I point 1.1: two meals per day for a puppy are not more frequent and fail. -/
theorem two_meals_puppy_fails : mealsPerDayOk true 2 = false := by decide

/-- Annex I point 1.1: three meals per day for a puppy pass. -/
theorem three_meals_puppy_ok : mealsPerDayOk true 3 = true := by decide

/-- Art. 14(2)(a): water ad libitum is required. -/
def waterAdLibitumOk (cleanFreshAdLibitum : Bool) : Bool := cleanFreshAdLibitum

/-- Art. 14(2)(a): a watering regime that is not ad libitum does not satisfy the rule. -/
theorem watering_not_ad_libitum_fails : waterAdLibitumOk false = false := by decide

/-- Annex I point 1.4: weaning uses gradual introduction of solid feed over no less than seven
    days and is not completed before the age of six weeks. -/
structure Weaning where
  gradualIntroDays : Nat
  completedAtWeeks : Nat
  deriving DecidableEq, Repr

/-- Annex I point 1.4: the weaning conditions. -/
def Weaning.ok (w : Weaning) : Bool :=
  decide (7 ≤ w.gradualIntroDays) && decide (6 ≤ w.completedAtWeeks)

/-- Annex I point 1.4: a six-day introduction is too short. -/
theorem weaning_six_days_fails : (Weaning.mk 6 7).ok = false := by decide

/-- Annex I point 1.4: a seven-day introduction completed at six weeks is allowed. -/
theorem weaning_seven_days_six_weeks_ok : (Weaning.mk 7 6).ok = true := by decide

/-- Annex I point 1.4: weaning completed at five weeks is too early. -/
theorem weaning_five_weeks_fails : (Weaning.mk 10 5).ok = false := by decide

/-- Annex I point 1.2: colostrum during at least the first two days of life. -/
def colostrumOk (colostrumDays : Nat) : Bool := decide (2 ≤ colostrumDays)

/-- Annex I point 1.2: one day of colostrum is insufficient. -/
theorem one_day_colostrum_fails : colostrumOk 1 = false := by decide

/-- Annex I point 1.2: two days of colostrum pass. -/
theorem two_days_colostrum_ok : colostrumOk 2 = true := by decide

/-! ## Housing (Art. 15 and Annex I point 2) -/

/-- Art. 15(2): building, space, resting place and outdoor protection conditions. -/
structure HousingConditions where
  suitableForTypesAndNumbers : Bool
  properlyConstructedAndMaintained : Bool
  keptClean : Bool
  climateNotHarmful : Bool
  freeMovementAndSpeciesBehaviour : Bool
  restingPlacesAdequate : Bool
  outdoorProtection : Bool
  deriving DecidableEq, Repr

/-- Art. 15(2): all housing conditions are met. -/
def HousingConditions.compliant (h : HousingConditions) : Bool :=
  h.suitableForTypesAndNumbers && h.properlyConstructedAndMaintained && h.keptClean &&
    h.climateNotHarmful && h.freeMovementAndSpeciesBehaviour && h.restingPlacesAdequate &&
    h.outdoorProtection

/-- Art. 15(2): a housing failing resting places is non-compliant. -/
theorem housing_missing_resting_places_fails :
    (HousingConditions.mk true true true true true false true).compliant = false := by decide

/-- Art. 15(2): a fully compliant housing passes. -/
theorem housing_all_conditions_ok :
    (HousingConditions.mk true true true true true true true).compliant = true := by decide

/-- Art. 15(3): the uses for which containers may exceptionally be used. -/
inductive ContainerUse where
  /-- Transportation. -/
  | transport
  /-- Short-term isolation of an individual animal. -/
  | shortTermIsolation
  /-- Participation in shows, exhibitions and competitions. -/
  | shows
  /-- Puppies or kittens with reduced thermoregulation capacity. -/
  | reducedThermoregulation
  /-- Puppies or kittens together with their mothers. -/
  | withMother
  /-- Keeping animals in containers in general. -/
  | generalKeeping
  deriving DecidableEq, Repr

/-- Art. 15(3): the five permitted container uses. -/
def ContainerUse.allowed : ContainerUse → Bool
  | .transport | .shortTermIsolation | .shows | .reducedThermoregulation | .withMother => true
  | .generalKeeping => false

/-- Art. 15(3): a container use is permitted only for a listed use, with stress minimised,
    suffering avoided and the animal able to stand up, turn around and lie down. -/
def containerAllowed (use : ContainerUse) (stressMinimised sufferingAvoided
    ableToStandTurnLie : Bool) : Bool :=
  use.allowed && stressMinimised && sufferingAvoided && ableToStandTurnLie

/-- Art. 15(3): keeping dogs or cats in containers in general is prohibited. -/
theorem general_container_keeping_prohibited :
    containerAllowed .generalKeeping true true true = false := by decide

/-- Art. 15(3): transport is permitted when all safeguards are met. -/
theorem container_transport_ok :
    containerAllowed .transport true true true = true := by decide

/-- Art. 15(3): transport in a container where the animal cannot stand is prohibited. -/
theorem container_transport_cannot_stand_fails :
    containerAllowed .transport true true false = false := by decide

/-- Art. 15(4): dogs older than eight weeks must have daily outdoor access or a walk of at
    least one hour, unless a veterinarian advises otherwise in writing. -/
def dogOutdoorOk (ageWeeks dailyMinutes : Nat) (writtenVetAdvice : Bool) : Bool :=
  decide (ageWeeks ≤ 8) || decide (60 ≤ dailyMinutes) || writtenVetAdvice

/-- Art. 15(4): a dog of exactly eight weeks is not older than eight weeks. -/
theorem dog_eight_weeks_exempt : dogOutdoorOk 8 0 false = true := by decide

/-- Art. 15(4): a nine-week-old dog with 59 minutes and no veterinarian advice fails. -/
theorem dog_nine_weeks_short_fails : dogOutdoorOk 9 59 false = false := by decide

/-- Art. 15(4): a nine-week-old dog with one hour passes. -/
theorem dog_nine_weeks_one_hour_ok : dogOutdoorOk 9 60 false = true := by decide

/-- Art. 15(4): written veterinarian advice permits a deviation. -/
theorem dog_outdoor_vet_advice : dogOutdoorOk 12 0 true = true := by decide

/-- Art. 15(8) and Annex I points 2.2.1 to 2.2.3: at least seven hours of light, at least eight
    hours without artificial lighting and a total within the day. -/
def circadianLightOk (lightHours darkHours : Nat) : Bool :=
  decide (7 ≤ lightHours) && decide (8 ≤ darkHours) && decide (lightHours + darkHours ≤ 24)

/-- Art. 15(8): seven hours of light and eight hours of darkness are compatible. -/
theorem circadian_seven_eight_ok : circadianLightOk 7 8 = true := by decide

/-- Art. 15(8): six hours of light fails. -/
theorem circadian_six_light_fails : circadianLightOk 6 8 = false := by decide

/-- Art. 15(8): seven hours without artificial light fails the eight-hour minimum. -/
theorem circadian_seven_dark_fails : circadianLightOk 7 7 = false := by decide

/-- Art. 15(8): light and dark periods cannot exceed the day. -/
theorem circadian_twentyfive_hours_fails : circadianLightOk 17 8 = false := by decide

/-- Annex I point 2.2.2: artificial light is broad or full spectrum at 80 Hz or more. -/
def artificialLightOk (broadSpectrum : Bool) (hertz : Nat) : Bool :=
  broadSpectrum && decide (80 ≤ hertz)

/-- Annex I point 2.2.2: 79 Hz is insufficient. -/
theorem artificial_light_79hz_fails : artificialLightOk true 79 = false := by decide

/-- Annex I point 2.2.2: 80 Hz broad-spectrum light passes. -/
theorem artificial_light_80hz_ok : artificialLightOk true 80 = true := by decide

/-- Annex I point 2.1(a): 22 to 28 degrees Celsius in whelping areas for the first 10 days. -/
def whelpingTemperatureOk (celsius : Nat) : Bool :=
  decide (22 ≤ celsius) && decide (celsius ≤ 28)

/-- Annex I point 2.1(b): 18 to 27 degrees Celsius in kittening areas for the first 21 days. -/
def kitteningTemperatureOk (celsius : Nat) : Bool :=
  decide (18 ≤ celsius) && decide (celsius ≤ 27)

/-- Annex I point 2.1(a): 21 degrees is too cold for whelping. -/
theorem whelping_21_fails : whelpingTemperatureOk 21 = false := by decide

/-- Annex I point 2.1(a): 22 degrees is acceptable for whelping. -/
theorem whelping_22_ok : whelpingTemperatureOk 22 = true := by decide

/-- Annex I point 2.1(a): 28 degrees is acceptable for whelping. -/
theorem whelping_28_ok : whelpingTemperatureOk 28 = true := by decide

/-- Annex I point 2.1(a): 29 degrees is too hot for whelping. -/
theorem whelping_29_fails : whelpingTemperatureOk 29 = false := by decide

/-- Annex I point 2.1(b): 17 degrees is too cold for kittening. -/
theorem kittening_17_fails : kitteningTemperatureOk 17 = false := by decide

/-- Annex I point 2.1(b): 18 degrees is acceptable for kittening. -/
theorem kittening_18_ok : kitteningTemperatureOk 18 = true := by decide

/-- Annex I point 2.1(b): 27 degrees is acceptable for kittening. -/
theorem kittening_27_ok : kitteningTemperatureOk 27 = true := by decide

/-- Annex I point 2.1(b): 28 degrees is too hot for kittening. -/
theorem kittening_28_fails : kitteningTemperatureOk 28 = false := by decide

/-- Annex I point 2.3.2: wither-height classes for the dog space table. -/
inductive WitherClass where
  | under30
  | from30to39
  | from40to59
  | from60to70
  | over70
  deriving DecidableEq, Repr

/-- Annex I point 2.3.2: the wither-height class of a dog of `cm` centimetres. -/
def WitherClass.ofCm (cm : Nat) : WitherClass :=
  if cm < 30 then .under30
  else if cm < 40 then .from30to39
  else if cm < 60 then .from40to59
  else if cm ≤ 70 then .from60to70
  else .over70

/-- Annex I point 2.3.2: area for one dog, in tenths of a square metre (40 means 4.0). -/
def dogAreaOneTenths : WitherClass → Nat
  | .under30 => 40
  | .from30to39 => 40
  | .from40to59 => 50
  | .from60to70 => 80
  | .over70 => 100

/-- Annex I point 2.3.2: area for each additional dog, in tenths of a square metre (35 means
    3.5). -/
def dogAreaAdditionalTenths : WitherClass → Nat
  | .under30 => 30
  | .from30to39 => 35
  | .from40to59 => 40
  | .from60to70 => 50
  | .over70 => 60

/-- Annex I point 2.3.2: minimum total area for `dogs` dogs of wither height `cm`, in tenths of
    a square metre. -/
def requiredDogAreaTenths (cm dogs : Nat) : Nat :=
  if dogs = 0 then 0
  else dogAreaOneTenths (WitherClass.ofCm cm) +
    (dogs - 1) * dogAreaAdditionalTenths (WitherClass.ofCm cm)

/-- Annex I point 2.3.2: one 25 cm dog requires 4.0 square metres. -/
theorem dog_area_25cm_one : requiredDogAreaTenths 25 1 = 40 := by decide

/-- Annex I point 2.3.2: two 35 cm dogs require 4.0 plus 3.5 square metres. -/
theorem dog_area_35cm_two : requiredDogAreaTenths 35 2 = 75 := by decide

/-- Annex I point 2.3.2: two 50 cm dogs require 5.0 plus 4.0 square metres. -/
theorem dog_area_50cm_two : requiredDogAreaTenths 50 2 = 90 := by decide

/-- Annex I point 2.3.2: three 65 cm dogs require 8.0 plus two times 5.0 square metres. -/
theorem dog_area_65cm_three : requiredDogAreaTenths 65 3 = 180 := by decide

/-- Annex I point 2.3.2: four 75 cm dogs require 10.0 plus three times 6.0 square metres. -/
theorem dog_area_75cm_four : requiredDogAreaTenths 75 4 = 280 := by decide

/-- Annex I point 2.3.2: the class boundaries are 30, 40, 60 and 70 cm. -/
theorem dog_area_boundaries :
    WitherClass.ofCm 29 = .under30 ∧ WitherClass.ofCm 30 = .from30to39 ∧
    WitherClass.ofCm 39 = .from30to39 ∧ WitherClass.ofCm 40 = .from40to59 ∧
    WitherClass.ofCm 59 = .from40to59 ∧ WitherClass.ofCm 60 = .from60to70 ∧
    WitherClass.ofCm 70 = .from60to70 ∧ WitherClass.ofCm 71 = .over70 := by decide

/-- Annex I point 2.3.2: minimum total area is non-decreasing in the number of dogs. -/
theorem requiredDogAreaTenths_succ (cm dogs : Nat) :
    requiredDogAreaTenths cm dogs ≤ requiredDogAreaTenths cm (dogs + 1) := by
  unfold requiredDogAreaTenths
  by_cases h : dogs = 0
  · subst h
    simp
  · have hne : dogs + 1 ≠ 0 := by omega
    have hsub : dogs + 1 - 1 = dogs := by omega
    simp only [h, hne, ite_false]
    rw [hsub]
    have hadd : 0 ≤ dogAreaAdditionalTenths (WitherClass.ofCm cm) := Nat.zero_le _
    have h1 : dogs - 1 ≤ dogs := by omega
    have hmul : (dogs - 1) * dogAreaAdditionalTenths (WitherClass.ofCm cm) ≤
        dogs * dogAreaAdditionalTenths (WitherClass.ofCm cm) := Nat.mul_le_mul_right _ h1
    omega

/-- Annex I point 2.3.2: minimum ground area for cats, in tenths of a square metre: 3.0 for one
    cat and 2.0 for each additional cat. -/
def requiredCatAreaTenths (cats : Nat) : Nat :=
  if cats = 0 then 0 else 30 + (cats - 1) * 20

/-- Annex I point 2.3.2: one cat requires 3.0 square metres. -/
theorem cat_area_one : requiredCatAreaTenths 1 = 30 := rfl

/-- Annex I point 2.3.2: two cats require 3.0 plus 2.0 square metres. -/
theorem cat_area_two : requiredCatAreaTenths 2 = 50 := rfl

/-- Annex I point 2.3.2: three cats require 3.0 plus two times 2.0 square metres. -/
theorem cat_area_three : requiredCatAreaTenths 3 = 70 := rfl

/-- Art. 15(1): shelters are subject to Annex I point 2.2 (lighting), while breeding and
    selling establishments are subject to Annex I point 2. -/
def housingAnnexReference (kind : EstablishmentKind) : Nat :=
  if kind = .shelter then 22 else 2

/-- Art. 15(1): a shelter is referred to point 2.2 of Annex I. -/
theorem shelter_housing_reference : housingAnnexReference .shelter = 22 := rfl

/-- Art. 15(1): a breeding establishment is referred to point 2 of Annex I. -/
theorem breeding_housing_reference : housingAnnexReference .breeding = 2 := rfl

/-- Art. 15(9): the dog roles eligible for the housing exemptions. -/
inductive DogRole where
  | companion
  | livestockGuardian
  | herding
  deriving DecidableEq, Repr

/-- Art. 15(9): paragraphs 2(a) to (c), (f), (g), 6, 7 and 8 do not apply to livestock guardian
    and herding dogs during seasonal transhumance. -/
def housingExemptionApplies (role : DogRole) (seasonalWork : Bool) : Bool :=
  (role != .companion) && seasonalWork

/-- Art. 15(9): a companion dog is never exempt. -/
theorem companion_dog_not_exempt : housingExemptionApplies .companion true = false := by decide

/-- Art. 15(9): a livestock guardian dog during seasonal work is exempt. -/
theorem guardian_dog_exempt : housingExemptionApplies .livestockGuardian true = true := by decide

/-- Art. 15(9): a herding dog during seasonal work is exempt. -/
theorem herding_dog_exempt : housingExemptionApplies .herding true = true := by decide

/-- Art. 15(9): outside seasonal work the exemption does not apply. -/
theorem guardian_dog_off_season_not_exempt :
    housingExemptionApplies .livestockGuardian false = false := by decide

/-! ## Health, breeding ages and litter frequency (Art. 16 and Annex I point 3) -/

/-- Art. 16(1)(a): inspected at least once a day, and more frequently where vulnerable (read as
    at least twice a day). -/
def dailyInspectionOk (inspections : Nat) (vulnerable : Bool) : Bool :=
  if vulnerable then decide (2 ≤ inspections) else decide (1 ≤ inspections)

/-- Art. 16(1)(a): one inspection passes for an adult animal. -/
theorem adult_one_inspection_ok : dailyInspectionOk 1 false = true := by decide

/-- Art. 16(1)(a): no inspection fails. -/
theorem no_inspection_fails : dailyInspectionOk 0 false = false := by decide

/-- Art. 16(1)(a): a vulnerable newborn needs more than one inspection. -/
theorem vulnerable_one_inspection_fails : dailyInspectionOk 1 true = false := by decide

/-- Art. 16(1)(a): two inspections pass for a vulnerable animal. -/
theorem vulnerable_two_inspections_ok : dailyInspectionOk 2 true = true := by decide

/-- Art. 16(1)(c): euthanasia for severe pain or suffering where recovery is not achievable,
    after consulting a veterinarian, uses anaesthesia and analgesia. -/
def euthanasiaAllowed (severePainRecoveryImpossible vetConsulted anaesthesia
    prolongedAnalgesia : Bool) : Bool :=
  !severePainRecoveryImpossible ||
    (vetConsulted && anaesthesia && prolongedAnalgesia)

/-- Art. 16(1)(c): severe irreversible suffering without anaesthesia and analgesia fails. -/
theorem euthanasia_without_analgesia_fails :
    euthanasiaAllowed true true true false = false := by decide

/-- Art. 16(1)(c): with veterinary consultation and anaesthesia and analgesia it passes. -/
theorem euthanasia_with_safeguards_ok :
    euthanasiaAllowed true true true true = true := by decide

/-- Art. 16(1), third subparagraph: emergency life-ending action by a trained competent person
    with a record kept. -/
def emergencyEuthanasiaAllowed (emergency trainedCompetentPerson recordKept : Bool) : Bool :=
  !emergency || (trainedCompetentPerson && recordKept)

/-- Art. 16(1): an emergency action without a trained competent person fails. -/
theorem emergency_untrained_fails :
    emergencyEuthanasiaAllowed true false true = false := by decide

/-- Art. 16(1): an emergency action without a record fails. -/
theorem emergency_no_record_fails :
    emergencyEuthanasiaAllowed true true false = false := by decide

/-- Art. 16(1): an emergency action by a trained competent person with a record passes. -/
theorem emergency_with_safeguards_ok :
    emergencyEuthanasiaAllowed true true true = true := by decide

/-- Annex I point 3.1: female cats are bred only from at least 10 months of age. -/
def queenAgeOk (months : Nat) : Bool := decide (10 ≤ months)

/-- Annex I point 3.1: a queen of 10 months may be bred. -/
theorem queen_ten_months_ok : queenAgeOk 10 = true := by decide

/-- Annex I point 3.1: a queen of nine months may not be bred. -/
theorem queen_nine_months_fails : queenAgeOk 9 = false := by decide

/-- Annex I point 3.2: female dogs are not bred before their second oestrus. -/
def bitchOestrusOk (oestruses : Nat) : Bool := decide (2 ≤ oestruses)

/-- Annex I point 3.2: the first oestrus is not enough. -/
theorem bitch_first_oestrus_fails : bitchOestrusOk 1 = false := by decide

/-- Annex I point 3.2: the second oestrus is enough. -/
theorem bitch_second_oestrus_ok : bitchOestrusOk 2 = true := by decide

/-- Annex I point 3.3: a bitch or queen produces at most three litters within a period of two
    years. -/
def littersInTwoYearsOk (litters : Nat) : Bool := decide (litters ≤ 3)

/-- Annex I point 3.3: three litters in two years are allowed. -/
theorem three_litters_two_years_ok : littersInTwoYearsOk 3 = true := by decide

/-- Annex I point 3.3: four litters in two years are prohibited. -/
theorem four_litters_two_years_fails : littersInTwoYearsOk 4 = false := by decide

/-- Annex I point 3.4: after three litters within two years, a recuperation period of at least
    one year (12 months) is required. -/
def recuperationOk (littersInTwoYears recuperationMonths : Nat) : Bool :=
  decide (littersInTwoYears < 3) || decide (12 ≤ recuperationMonths)

/-- Annex I point 3.4: three litters with only 11 months of recuperation fail. -/
theorem recuperation_eleven_months_fails : recuperationOk 3 11 = false := by decide

/-- Annex I point 3.4: three litters with 12 months of recuperation pass. -/
theorem recuperation_twelve_months_ok : recuperationOk 3 12 = true := by decide

/-- Annex I point 3.4: two litters require no year-long recuperation. -/
theorem recuperation_two_litters_no_rest : recuperationOk 2 0 = true := by decide

/-- Annex I point 3.3 and 3.4: a fourth litter is prohibited even after a year-long rest. -/
theorem fourth_litter_still_banned :
    littersInTwoYearsOk 4 = false ∧ recuperationOk 4 12 = true := by decide

/-- Annex I point 3.5: a bitch or queen that has undergone two caesarean sections is no longer
    used for breeding. -/
def caesareanOk (caesareans : Nat) : Bool := decide (caesareans < 2)

/-- Annex I point 3.5: one caesarean still allows breeding. -/
theorem one_caesarean_ok : caesareanOk 1 = true := by decide

/-- Annex I point 3.5: two caesareans bar breeding. -/
theorem two_caesareans_bar_breeding : caesareanOk 2 = false := by decide

/-- Annex I point 3.6: a bitch aged eight years or more, or a queen aged six years or more,
    needs a written veterinarian confirmation before breeding. -/
def preBreedingExamRequired (species : Species) (ageYears : Nat) : Bool :=
  match species with
  | .dog => decide (8 ≤ ageYears)
  | .cat => decide (6 ≤ ageYears)

/-- Annex I point 3.6: a seven-year-old bitch needs no pre-breeding examination. -/
theorem bitch_seven_years_no_exam : preBreedingExamRequired .dog 7 = false := by decide

/-- Annex I point 3.6: an eight-year-old bitch needs a pre-breeding examination. -/
theorem bitch_eight_years_exam : preBreedingExamRequired .dog 8 = true := by decide

/-- Annex I point 3.6: a five-year-old queen needs no pre-breeding examination. -/
theorem queen_five_years_no_exam : preBreedingExamRequired .cat 5 = false := by decide

/-- Annex I point 3.6: a six-year-old queen needs a pre-breeding examination. -/
theorem queen_six_years_exam : preBreedingExamRequired .cat 6 = true := by decide

/-- Annex I point 3.7: the written confirmation is kept for at least three years. -/
def annexIConfirmationMonths : Nat := 36

/-- Annex I point 3.7: the confirmation retention ends three years after the examination. -/
def confirmationRetentionEnd (exam : Date) : Date :=
  retentionEnd exam annexIConfirmationMonths

/-- Annex I point 3.7: three years after an examination on 1 January 2030 is 1 January 2033. -/
theorem confirmation_retention_example :
    confirmationRetentionEnd ⟨2030, 1, 1⟩ = ⟨2033, 1, 1⟩ := by decide

/-- Art. 16(2)(b): a bitch or queen is bred only if it has reached the minimum age and skeletal
    maturity and has no diagnosed disease or clinical sign affecting pregnancy and welfare. -/
def breedingHealthOk (species : Species) (ageMonths oestruses : Nat) (diseaseFree : Bool) : Bool :=
  diseaseFree &&
    (match species with
     | .dog => bitchOestrusOk oestruses
     | .cat => queenAgeOk ageMonths)

/-- Art. 16(2)(b): a queen under 10 months cannot be bred even if disease-free. -/
theorem underage_queen_not_bred :
    breedingHealthOk .cat 9 0 true = false := by decide

/-- Art. 16(2)(b): a bitch before the second oestrus cannot be bred even if disease-free. -/
theorem first_oestrus_bitch_not_bred :
    breedingHealthOk .dog 24 1 true = false := by decide

/-- Art. 16(2)(b): a disease condition bars breeding even at sufficient age. -/
theorem diseased_queen_not_bred :
    breedingHealthOk .cat 24 0 false = false := by decide

/-- Art. 16(2)(d): lactating queens are not mated or inseminated. -/
def matingAllowed (lactating : Bool) : Bool := !lactating

/-- Art. 16(2)(d): mating a lactating queen is prohibited. -/
theorem lactating_queen_not_mated : matingAllowed true = false := rfl

/-- Art. 16(2)(e): the permitted dispositions of a dog or cat no longer used for reproduction. -/
inductive Disposition where
  | kept
  | sold
  | donated
  | rehomed
  | killed
  | abandoned
  deriving DecidableEq, Repr

/-- Art. 16(2)(e): kept, sold, donated or rehomed are permitted; killing or abandoning are not. -/
def dispositionAllowed : Disposition → Bool
  | .kept | .sold | .donated | .rehomed => true
  | .killed | .abandoned => false

/-- Art. 16(2)(e): a retired animal may be kept or rehomed but not killed. -/
theorem retired_not_killed : dispositionAllowed .killed = false := rfl

/-- Art. 16(2)(e): a retired animal may not be abandoned. -/
theorem retired_not_abandoned : dispositionAllowed .abandoned = false := rfl

/-- Art. 16(2)(e): a retired animal may be donated. -/
theorem retired_donated_allowed : dispositionAllowed .donated = true := rfl

/-! ## Behavioural needs (Art. 17 and Annex I point 4) -/

/-- Art. 17(3): tethering for more than one hour is prohibited, except for medical treatment or
    participation in shows, exhibitions and competitions; Art. 17(4) allows a Member State
    derogation for military, police and customs dogs. -/
def tetheringAllowed (hours : Nat) (medicalTreatment showParticipation
    serviceDogDerogation : Bool) : Bool :=
  decide (hours ≤ 1) || medicalTreatment || showParticipation || serviceDogDerogation

/-- Art. 17(3): tethering for one hour is allowed. -/
theorem tether_one_hour_ok : tetheringAllowed 1 false false false = true := by decide

/-- Art. 17(3): tethering for two hours without an exception is prohibited. -/
theorem tether_two_hours_fails : tetheringAllowed 2 false false false = false := by decide

/-- Art. 17(3): tethering for a show is excepted. -/
theorem tether_show_exception : tetheringAllowed 4 false true false = true := by decide

/-- Art. 17(4): the service-dog derogation permits longer tethering. -/
theorem tether_service_dog_derogation : tetheringAllowed 4 false false true = true := by decide

/-- Art. 17(2): dogs and cats are not kept in areas limiting natural movement, except for the
    five listed handling situations. -/
inductive HandlingException where
  | physicalExamination
  | identification
  | sampleCollectionAndVaccination
  | groomingHygienicOrReproductive
  | medicalTreatment
  deriving DecidableEq, Repr

/-- Art. 17(2): the listed situations permit restricted movement. -/
def movementRestrictionAllowed : HandlingException → Bool
  | .physicalExamination => true
  | .identification => true
  | .sampleCollectionAndVaccination => true
  | .groomingHygienicOrReproductive => true
  | .medicalTreatment => true

/-- Art. 17(2): every listed handling exception is permitted. -/
theorem handling_exception_allowed :
    movementRestrictionAllowed .identification = true ∧
    movementRestrictionAllowed .medicalTreatment = true := by decide

/-- Art. 17(5): conditions allow non-harmful social and species-specific behaviour. -/
def socialBehaviourOk (conditionsAllow : Bool) : Bool := conditionsAllow

/-- Art. 17(5): conditions that do not allow species-specific behaviour fail. -/
theorem social_conditions_fail : socialBehaviourOk false = false := by decide

/-- Annex I point 4.1.1: from three weeks of age dogs and cats are gradually provided with
    daily opportunities for social contact. -/
def socialisationOk (ageWeeks : Nat) (dailyOpportunity : Bool) : Bool :=
  decide (ageWeeks < 3) || dailyOpportunity

/-- Annex I point 4.1.1: a two-week-old puppy needs no daily social contact yet. -/
theorem socialisation_two_weeks_ok : socialisationOk 2 false = true := by decide

/-- Annex I point 4.1.1: at three weeks daily opportunity is required. -/
theorem socialisation_three_weeks_needs_opportunity : socialisationOk 3 false = false := by decide

/-- Annex I point 4.1.1: at three weeks with daily opportunity it passes. -/
theorem socialisation_three_weeks_ok : socialisationOk 3 true = true := by decide

/-- Annex I point 4.1.2: dogs or cats posing a threat or causing undue stress are kept separate. -/
def aggressiveAnimalsSeparationOk (threatOrUndueStress separated : Bool) : Bool :=
  !threatOrUndueStress || separated

/-- Annex I point 4.1.2: aggressive animals not separated fail. -/
theorem aggressive_not_separated_fails : aggressiveAnimalsSeparationOk true false = false := by
  decide

/-- Annex I point 4.1.2: aggressive animals kept separate pass. -/
theorem aggressive_separated_ok : aggressiveAnimalsSeparationOk true true = true := by decide

/-- Art. 17(7): enrichments are provided and accessible to all dogs or cats. -/
def enrichmentsOk (providedAccessibleToAll : Bool) : Bool := providedAccessibleToAll

/-- Art. 17(7): enrichments not accessible to all fail. -/
theorem enrichments_not_accessible_fail : enrichmentsOk false = false := by decide

/-- Annex I point 4.2.1: cats have sufficient scratching posts, hiding places and shelves. -/
def catEnrichmentOk (scratchingPosts hidingPlaces shelvesSufficient : Bool) : Bool :=
  scratchingPosts && hidingPlaces && shelvesSufficient

/-- Annex I point 4.2.1: cats without hiding places fail. -/
theorem cat_enrichment_missing_hiding_fails :
    catEnrichmentOk true false true = false := by decide

/-- Art. 17(6): breeding establishments have a documented socialisation strategy. -/
def documentedSocialisationStrategyOk (documented : Bool) : Bool := documented

/-- Art. 17(6): an undocumented socialisation strategy fails. -/
theorem undocumented_socialisation_fails : documentedSocialisationStrategyOk false = false := by
  decide

/-! ## Painful practices and mutilations (Art. 18) -/

/-- Art. 18(1): a mutilation is permitted only for a medical indication, under anaesthesia and
    prolonged analgesia, performed by a veterinarian. -/
def mutilationAllowed (medicalIndication anaesthesia prolongedAnalgesia vet : Bool) : Bool :=
  medicalIndication && anaesthesia && prolongedAnalgesia && vet

/-- Art. 18(1): ear cropping without a medical indication is prohibited. -/
theorem ear_cropping_no_medical_indication :
    mutilationAllowed false true true true = false := by decide

/-- Art. 18(1): tail docking without prolonged analgesia is prohibited. -/
theorem tail_docking_no_analgesia :
    mutilationAllowed true true false true = false := by decide

/-- Art. 18(1): claw removal without a veterinarian is prohibited. -/
theorem claw_removal_no_vet :
    mutilationAllowed true true true false = false := by decide

/-- Art. 18(1): a medically indicated mutilation with all safeguards is permitted. -/
theorem medical_mutilation_allowed :
    mutilationAllowed true true true true = true := by decide

/-- Art. 4(x) and Art. 18(1): each listed mutilation satisfies the Intervention definition when
    it is non-therapeutic and damaging. -/
theorem ear_cropping_is_mutilation :
    (Intervention.mk false false false true).isMutilation = true := by decide

/-- Art. 18(2): the veterinarian document is retained for three years after transfer. -/
def art18DocumentMonths : Nat := 36

/-- Art. 18(2): the copy retention ends three years after the transfer. -/
def art18RetentionEnd (transfer : Date) : Date := retentionEnd transfer art18DocumentMonths

/-- Art. 18(2): three years after a transfer on 1 March 2030 is 1 March 2033. -/
theorem art18_retention_example :
    art18RetentionEnd ⟨2030, 3, 1⟩ = ⟨2033, 3, 1⟩ := by decide

/-- Art. 18(2): after three years the copy need not be retained. -/
theorem art18_record_not_retained_after_end {transfer d : Date}
    (h : (art18RetentionEnd transfer).toDays ≤ d.toDays) :
    mustRetain transfer art18DocumentMonths d = false :=
  mustRetain_false_after h (Nat.le_refl _)

/-- Art. 18(3): ear cropping by notching or tipping cat ears is allowed only in a
    trap-neuter-return programme for neutered stray cats. -/
def tnrEarTippingAllowed (earTipping trapNeuterReturn neuteredByVet : Bool) : Bool :=
  earTipping && trapNeuterReturn && neuteredByVet

/-- Art. 18(3): ear tipping in a trap-neuter-return programme is permitted. -/
theorem tnr_ear_tipping_allowed : tnrEarTippingAllowed true true true = true := by decide

/-- Art. 18(3): the exception does not cover other mutilations. -/
theorem tnr_does_not_allow_tail_docking :
    tnrEarTippingAllowed false true true = false := by decide

/-- Art. 18(3): outside a trap-neuter-return programme ear tipping fails. -/
theorem ear_tipping_outside_tnr_fails :
    tnrEarTippingAllowed true false true = false := by decide

/-- Art. 18(4): neutering under anaesthesia and prolonged analgesia by a veterinarian, or for
    male cats by a licensed veterinary nurse where the Member State allows it. -/
def neuteringAllowed (anaesthesia prolongedAnalgesia vet maleCat msAllowsNurse nurse : Bool) : Bool :=
  anaesthesia && prolongedAnalgesia &&
    (vet || (maleCat && msAllowsNurse && nurse))

/-- Art. 18(4): neutering without prolonged analgesia is prohibited. -/
theorem neutering_no_analgesia_fails :
    neuteringAllowed true false true true false false = false := by decide

/-- Art. 18(4): a veterinarian may neuter with analgesia and anaesthesia. -/
theorem vet_neutering_ok :
    neuteringAllowed true true true false false false = true := by decide

/-- Art. 18(4): a licensed veterinary nurse may neuter a male cat where the Member State allows
    it. -/
theorem male_cat_veterinary_nurse_ok :
    neuteringAllowed true true false true true true = true := by decide

/-- Art. 18(4): the veterinary nurse option does not extend to female cats. -/
theorem female_cat_veterinary_nurse_fails :
    neuteringAllowed true true false false true true = false := by decide

/-- Art. 18(4): the veterinary nurse option needs the Member State authorisation. -/
theorem nurse_needs_member_state_rule :
    neuteringAllowed true true false true false true = false := by decide

/-- Art. 18(5): the handling practices listed in points (a) to (g). -/
inductive HandlingPractice where
  /-- Tying up body parts. -/
  | tying
  /-- Kicking, hitting, dragging, throwing or squeezing. -/
  | violence
  /-- Applying electric current. -/
  | electricCurrent
  /-- Using a muzzle. -/
  | muzzle
  /-- Using a prong collar. -/
  | prongCollar
  /-- Using a choke collar without a safety stop. -/
  | chokeCollar
  /-- Lifting by limbs, head, ears, tail or hair. -/
  | liftingByExtremities
  /-- Lifting adult dogs or cats by the skin. -/
  | liftingAdultBySkin
  deriving DecidableEq, Repr

/-- Art. 18(5): whether a practice is permitted, given the exceptions in points (a) to (d) and
    the service-dog exemption in the final subparagraph. -/
def HandlingPractice.allowedWith (p : HandlingPractice) (medicalReason safetyReason
    minimumPeriod supervised safetyStop serviceDogExemption : Bool) : Bool :=
  match p with
  | .tying => (medicalReason && minimumPeriod) || serviceDogExemption
  | .violence => serviceDogExemption
  | .electricCurrent => medicalReason || serviceDogExemption
  | .muzzle =>
      ((medicalReason || safetyReason) && minimumPeriod && supervised) || serviceDogExemption
  | .prongCollar => serviceDogExemption
  | .chokeCollar => safetyStop || serviceDogExemption
  | .liftingByExtremities => serviceDogExemption
  | .liftingAdultBySkin => serviceDogExemption

/-- Art. 18(5)(e): prong collars are prohibited absent the service-dog exemption. -/
theorem prong_collar_prohibited :
    HandlingPractice.prongCollar.allowedWith false false false false false false = false := by
  decide

/-- Art. 18(5)(f): a choke collar without a safety stop is prohibited. -/
theorem choke_collar_without_stop_prohibited :
    HandlingPractice.chokeCollar.allowedWith false false false false false false = false := by
  decide

/-- Art. 18(5)(b): kicking or hitting is prohibited absent the service-dog exemption. -/
theorem violence_prohibited :
    HandlingPractice.violence.allowedWith true true true true true false = false := by decide

/-- Art. 18(5)(a): tying up body parts without a medical reason is prohibited. -/
theorem tying_no_medical_reason_prohibited :
    HandlingPractice.tying.allowedWith false false true true true false = false := by decide

/-- Art. 18(5)(a): tying up body parts for a medical reason for the minimum period is allowed. -/
theorem tying_medical_reason_allowed :
    HandlingPractice.tying.allowedWith true false true true true false = true := by decide

/-- Art. 18(5)(d): a muzzle requires a medical or safety reason, minimum period and supervision. -/
theorem muzzle_without_supervision_prohibited :
    HandlingPractice.muzzle.allowedWith false true true false true false = false := by decide

/-- Art. 18(5)(g): lifting a dog by its limbs is prohibited absent the service-dog exemption. -/
theorem lifting_by_limbs_prohibited :
    HandlingPractice.liftingByExtremities.allowedWith false false false false true false = false := by
  decide

/-- Art. 18(5) final subparagraph: a Member State may exempt military, police and customs dogs. -/
theorem service_dog_exemption_allows_prong_collar :
    HandlingPractice.prongCollar.allowedWith false false false false false true = true := by decide

/-! ## Aesthetic shows (Art. 19) -/

/-- Art. 19: a dog or cat with excessive conformational traits or a mutilation altering physical
    characteristics is excluded from aesthetic shows, exhibitions and competitions. -/
def showEligible (excessiveTraits mutilatedAlteration : Bool) : Bool :=
  !excessiveTraits && !mutilatedAlteration

/-- Art. 19: an animal with excessive conformational traits is excluded. -/
theorem excessive_traits_excluded_from_show : showEligible true false = false := by decide

/-- Art. 19: a mutilated animal whose physical characteristics are altered is excluded. -/
theorem mutilated_animal_excluded_from_show : showEligible false true = false := by decide

/-- Art. 19: an animal without either condition may take part. -/
theorem eligible_animal_show : showEligible false false = true := by decide

/-! ## Identification, registration and databases (Arts. 20 and 23, Annex II) -/

/-- Art. 20(2), first subparagraph: dogs and cats born in an establishment are identified within
    three months after birth and in any event before the date of placing on the market. -/
def bornIdentificationDeadline (birth : Date) : Date := birth.addMonths 3

/-- Art. 20(2): identification of an animal born on 1 January 2030 is due by 1 April 2030. -/
theorem born_identification_deadline_example :
    bornIdentificationDeadline ⟨2030, 1, 1⟩ = ⟨2030, 4, 1⟩ := by decide

/-- Art. 20(2): an animal born in an establishment is identified in time where the
    identification is on or before three months after birth and before the placing on the
    market. -/
def bornIdentifiedInTime (birth identified placed : Date) : Bool :=
  decide (identified.toDays ≤ (bornIdentificationDeadline birth).toDays) &&
    decide (identified.toDays < placed.toDays)

/-- Art. 20(2): identification on the three-month deadline but before placing is in time. -/
theorem born_identification_on_deadline_ok :
    bornIdentifiedInTime ⟨2030, 1, 1⟩ ⟨2030, 4, 1⟩ ⟨2030, 4, 2⟩ = true := by decide

/-- Art. 20(2): identification after three months fails even if before placing. -/
theorem born_identification_after_three_months_fails :
    bornIdentifiedInTime ⟨2030, 1, 1⟩ ⟨2030, 4, 2⟩ ⟨2030, 4, 3⟩ = false := by decide

/-- Art. 20(2): identification on the day of placing on the market is too late. -/
theorem born_identification_on_placing_day_fails :
    bornIdentifiedInTime ⟨2030, 1, 1⟩ ⟨2030, 4, 1⟩ ⟨2030, 4, 1⟩ = false := by decide

/-- Art. 20(2), second subparagraph: dogs and cats entering a selling establishment or shelter,
    or placed in a foster home, are identified within 30 days of arrival and before placing on
    the market. -/
def arrivalIdentificationDeadline (arrival : Date) : Date := arrival.addDays 30

/-- Art. 20(2): an arrival on 1 March 2030 gives a 30-day deadline of 31 March 2030. -/
theorem arrival_identification_deadline_example :
    arrivalIdentificationDeadline ⟨2030, 3, 1⟩ = ⟨2030, 3, 31⟩ := by decide

/-- Art. 20(2), second subparagraph: identification within 30 days of arrival and before placing
    on the market. -/
def arrivalIdentifiedInTime (arrival identified placed : Date) : Bool :=
  decide (identified.toDays ≤ (arrivalIdentificationDeadline arrival).toDays) &&
    decide (identified.toDays < placed.toDays)

/-- Art. 20(2): identification on the 30th day after arrival is in time. -/
theorem arrival_identification_day_thirty_ok :
    arrivalIdentifiedInTime ⟨2030, 3, 1⟩ ⟨2030, 3, 31⟩ ⟨2030, 4, 1⟩ = true := by decide

/-- Art. 20(2): identification after 30 days of arrival fails. -/
theorem arrival_identification_after_thirty_days_fails :
    arrivalIdentifiedInTime ⟨2030, 3, 1⟩ ⟨2030, 4, 1⟩ ⟨2030, 4, 2⟩ = false := by decide

/-- Art. 20(2), third subparagraph: pet owners and other non-operators ensure identification at
    the latest when the animal reaches three months of age, or before placing on the market. -/
def petOwnershipIdentifiedInTime (birth identified placed : Date) : Bool :=
  decide (identified.toDays ≤ (birth.addMonths 3).toDays) &&
    decide (identified.toDays < placed.toDays)

/-- Art. 20(2): a pet owner identifying at three months of age is in time. -/
theorem pet_owner_three_months_ok :
    petOwnershipIdentifiedInTime ⟨2030, 1, 1⟩ ⟨2030, 4, 1⟩ ⟨2030, 5, 1⟩ = true := by decide

/-- Art. 20(2): a pet owner identifying after three months fails. -/
theorem pet_owner_late_fails :
    petOwnershipIdentifiedInTime ⟨2030, 1, 1⟩ ⟨2030, 4, 2⟩ ⟨2030, 5, 1⟩ = false := by decide

/-- Art. 20(2), fifth subparagraph: a microchip implanted before 31 August 2028 is deemed
    compliant where it remains readable. -/
def legacyMicrochipCompliant (implantedBefore2028 readable : Bool) : Bool :=
  implantedBefore2028 && readable

/-- Art. 20(2): an unreadable legacy microchip is not compliant. -/
theorem legacy_unreadable_not_compliant :
    legacyMicrochipCompliant true false = false := by decide

/-- Art. 20(2): a readable pre-2028 microchip is compliant. -/
theorem legacy_readable_compliant : legacyMicrochipCompliant true true = true := by decide

/-- Art. 20(3): registration in the national database within two working days after
    identification. -/
def registrationInTime (hol : List Date) (identified registered : Date) : Bool :=
  decide (registered.toDays ≤ workingDaysPeriodEnd hol identified 2)

/-- Art. 20(3): the two-working-day registration deadline is never shorter than two calendar
    days after identification. -/
theorem registration_at_least_two_days (hol : List Date) (identified : Date) :
    identified.toDays + 2 ≤ workingDaysPeriodEnd hol identified 2 :=
  days_le_workingDays hol identified 2

/-- Art. 20(3): identification on Monday 7 January 2030 allows registration on Wednesday
    9 January 2030. -/
theorem registration_second_working_day_ok :
    registrationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 9⟩ = true := by decide

/-- Art. 20(3): registration on Thursday 10 January 2030 is late. -/
theorem registration_third_working_day_fails :
    registrationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 10⟩ = false := by decide

/-- Art. 20(4): the change of ownership or responsibility following an occasional donation by a
    natural person without online advertising is recorded within two weeks (14 days) from the
    transfer. -/
def ownershipChangeInTime (transfer recorded : Date) : Bool :=
  decide (recorded.toDays ≤ transfer.toDays + 14)

/-- Art. 20(4): recording the change 14 days after transfer is in time. -/
theorem ownership_change_two_weeks_ok :
    ownershipChangeInTime ⟨2030, 1, 1⟩ ⟨2030, 1, 15⟩ = true := by decide

/-- Art. 20(4): recording the change 15 days after transfer is late. -/
theorem ownership_change_fifteen_days_fails :
    ownershipChangeInTime ⟨2030, 1, 1⟩ ⟨2030, 1, 16⟩ = false := by decide

/-- Art. 20(6): where a transponder becomes unreadable, a new transponder is injected and the
    registration updated with its number. -/
def unreadableTransponderResolved (newTransponderInjected registrationUpdated : Bool) : Bool :=
  newTransponderInjected && registrationUpdated

/-- Art. 20(6): a new transponder without updating the registration is insufficient. -/
theorem unreadable_new_chip_needs_update :
    unreadableTransponderResolved true false = false := by decide

/-- Annex II: the requirements for transponders. -/
structure Transponder where
  nonRepeatableNonReprogrammable : Bool
  iso3166CountryPrefix : Bool
  iso11784And11785 : Bool
  iso24631_1Evaluation : Bool
  deriving DecidableEq, Repr

/-- Annex II: all transponder requirements are met. -/
def Transponder.compliant (t : Transponder) : Bool :=
  t.nonRepeatableNonReprogrammable && t.iso3166CountryPrefix &&
    t.iso11784And11785 && t.iso24631_1Evaluation

/-- Annex II: a transponder missing ISO 11784 and 11785 compliance fails. -/
theorem transponder_missing_iso_fails :
    (Transponder.mk true true false true).compliant = false := by decide

/-- Annex II: a fully compliant transponder passes. -/
theorem transponder_compliant_example :
    (Transponder.mk true true true true).compliant = true := by decide

/-! ## Online advertising and placing on the market (Art. 21) -/

/-- Art. 21(1): the mandatory warning wording. -/
def onlineWarningText : String :=
  "An animal is not a toy. Getting one is a life-changing decision. It is your duty to ensure the animal's health and welfare and not to abandon it."

/-- Art. 21(1) to (3): the facts about an online advertisement for a dog or cat. -/
structure OnlineAdvertisement where
  isOperator : Bool
  warningPresent : Bool
  warningVisibleAndBold : Bool
  exactOperatorWording : Bool
  proofOfIdentificationAndRegistration : Bool
  species : Bool
  sex : Bool
  dateAndCountryOfBirth : Bool
  breedWhereRelevant : Bool
  onlineAdvertised : Bool
  verificationToken : Bool
  weblink : Bool
  deriving DecidableEq, Repr

/-- Art. 21(1) to (3): an online advertisement complies where the warning is present and
    visible, operators use the exact wording, all required information is supplied and an
    online advertisement includes the verification token and weblink. -/
def OnlineAdvertisement.compliant (a : OnlineAdvertisement) : Bool :=
  a.warningPresent && a.warningVisibleAndBold &&
    (!a.isOperator || a.exactOperatorWording) &&
    a.proofOfIdentificationAndRegistration && a.species && a.sex &&
    a.dateAndCountryOfBirth && a.breedWhereRelevant &&
    (!a.onlineAdvertised || (a.verificationToken && a.weblink))

/-- Art. 21(1): an operator advertisement without the warning fails. -/
theorem operator_ad_without_warning_fails :
    (OnlineAdvertisement.mk true false true true true true true true true true true true).compliant =
      false := by decide

/-- Art. 21(2): a non-operator advertisement may use different wording with the same meaning. -/
theorem non_operator_equivalent_wording_ok :
    (OnlineAdvertisement.mk false true true false true true true true true true true true).compliant =
      true := by decide

/-- Art. 21(1): an operator advertisement with different wording fails. -/
theorem operator_different_wording_fails :
    (OnlineAdvertisement.mk true true true false true true true true true true true true).compliant =
      false := by decide

/-- Art. 21(3): an online advertisement without the verification token fails. -/
theorem ad_without_token_fails :
    (OnlineAdvertisement.mk true true true true true true true true true true false true).compliant =
      false := by decide

/-- Art. 21(3): an online advertisement without the weblink fails. -/
theorem ad_without_weblink_fails :
    (OnlineAdvertisement.mk true true true true true true true true true true true false).compliant =
      false := by decide

/-- Art. 21(3)(b): the information on the animal includes species, sex, date and country of
    birth and breed where relevant. -/
theorem ad_missing_birth_information_fails :
    (OnlineAdvertisement.mk true true true true true true true false true false true true).compliant =
      false := by decide

/-- Art. 21(3): a complete online advertisement passes. -/
theorem ad_complete_ok :
    (OnlineAdvertisement.mk true true true true true true true true true true true true).compliant =
      true := by decide

/-- Art. 21(4): an online platform facilitates compliance and informs acquirers, without a
    general monitoring obligation. -/
structure OnlinePlatform where
  facilitatesCompliance : Bool
  informsAcquirers : Bool
  generalMonitoringObligation : Bool
  deriving DecidableEq, Repr

/-- Art. 21(4): the platform complies where it facilitates compliance, informs acquirers and
    is not subject to a general monitoring obligation. -/
def OnlinePlatform.compliant (p : OnlinePlatform) : Bool :=
  p.facilitatesCompliance && p.informsAcquirers && !p.generalMonitoringObligation

/-- Art. 21(4): a platform design imposing general monitoring fails. -/
theorem platform_general_monitoring_fails :
    (OnlinePlatform.mk true true true).compliant = false := by decide

/-- Art. 21(4): a platform facilitating compliance and informing acquirers passes. -/
theorem platform_compliant_example :
    (OnlinePlatform.mk true true false).compliant = true := by decide

/-- Art. 21(4): only the person placing the animal on the market is responsible for accuracy. -/
def platformResponsibleForAccuracy : Bool := false

/-- Art. 21(4): the platform provider is not responsible for the accuracy of the information. -/
theorem platform_not_responsible_for_accuracy : platformResponsibleForAccuracy = false := rfl

/-- Art. 21(5): the Commission's verification system is publicly available online and free of
    charge. -/
def verificationSystemFree : Bool := true

/-- Art. 21(5): the verification system carries no charge. -/
theorem verification_system_free : verificationSystemFree = true := rfl

/-! ## Training, databases and data protection (Arts. 22 to 25) -/

/-- Art. 22(1): the competent authority ensures courses are available, approves content and
    certifies carers. -/
structure TrainingProvision where
  coursesAvailable : Bool
  contentApproved : Bool
  certification : Bool
  deriving DecidableEq, Repr

/-- Art. 22(1): all three competent authority tasks are performed. -/
def TrainingProvision.compliant (t : TrainingProvision) : Bool :=
  t.coursesAvailable && t.contentApproved && t.certification

/-- Art. 22(1): training without approved content fails. -/
theorem training_content_not_approved_fails :
    (TrainingProvision.mk true false true).compliant = false := by decide

/-- Art. 22(1): all three tasks performed passes. -/
theorem training_compliant_example :
    (TrainingProvision.mk true true true).compliant = true := by decide

/-- Art. 23: the interoperability and index database conditions for national databases. -/
structure NationalDatabase where
  interoperable : Bool
  indexConnected : Bool
  proofFunctionality : Bool
  registryDeclared : Bool
  imsocConnected : Bool
  deriving DecidableEq, Repr

/-- Art. 23(3) and (4): all database conditions are met. -/
def NationalDatabase.compliant (d : NationalDatabase) : Bool :=
  d.interoperable && d.indexConnected && d.proofFunctionality && d.registryDeclared &&
    d.imsocConnected

/-- Art. 23(3): a non-interoperable database fails. -/
theorem database_not_interoperable_fails :
    (NationalDatabase.mk false true true true true).compliant = false := by decide

/-- Art. 23(4): a fully connected database passes. -/
theorem database_compliant_example :
    (NationalDatabase.mk true true true true true).compliant = true := by decide

/-- Art. 23(4): the 31 August 2028 implementing acts precede the 31 August 2029 acts. -/
theorem database_deadlines_order :
    art23ContentDeadline.toDays < art23InteroperabilityDeadline.toDays := by decide

/-- Art. 21(6): the 31 August 2028 implementing acts precede the 31 August 2029 acts. -/
theorem advertisement_deadlines_order :
    art21ProofDeadline.toDays < art21SystemDeadline.toDays := by decide

/-- Art. 24(2): three-yearly electronic report to the Commission. -/
def reportSubmittedInTime (reportIndex : Nat) (submitted : Date) : Bool :=
  decide (submitted.toDays ≤ (art24ReportDue reportIndex).toDays)

/-- Art. 24(2): the first report submitted on 31 August 2032 is in time. -/
theorem first_report_on_deadline_ok :
    reportSubmittedInTime 0 ⟨2032, 8, 31⟩ = true := by decide

/-- Art. 24(2): the first report submitted on 1 September 2032 is late. -/
theorem first_report_late_fails :
    reportSubmittedInTime 0 ⟨2032, 9, 1⟩ = false := by decide

/-- Art. 24(2): the second report submitted on 1 September 2035 is late. -/
theorem second_report_late_fails :
    reportSubmittedInTime 1 ⟨2035, 9, 1⟩ = false := by decide

/-- Art. 25(1): the permitted purposes for processing personal data. -/
inductive DataUse where
  /-- Official controls by Member State competent authorities. -/
  | officialControls
  /-- Commission compliance with Art. 108 of Regulation (EU) 2017/625 and its reporting. -/
  | commissionReporting
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 25(1), third subparagraph: only official controls and Commission reporting are
    permitted. -/
def dataUseAllowed : DataUse → Bool
  | .officialControls | .commissionReporting => true
  | .other => false

/-- Art. 25(1): any other use of personal data is prohibited. -/
theorem other_data_use_prohibited : dataUseAllowed .other = false := rfl

/-- Art. 25(1), second subparagraph: it is prohibited for any person with access to divulge
    personal data. -/
def divulgingPersonalDataAllowed : Bool := false

/-- Art. 25(1): divulging personal data is prohibited. -/
theorem divulging_prohibited : divulgingPersonalDataAllowed = false := rfl

/-- Art. 25(2)(a): personal data collected under Arts. 9 and 10 are retained for 10 years after
    the date of cessation of the activity of the establishment. -/
def art25EstablishmentMonths : Nat := 120

/-- Art. 25(2)(a): the retention end is ten years after cessation. -/
def art25EstablishmentRetentionEnd (cessation : Date) : Date :=
  retentionEnd cessation art25EstablishmentMonths

/-- Art. 25(2)(a): ten years after cessation on 31 August 2034 is 31 August 2044. -/
theorem art25_establishment_retention_example :
    art25EstablishmentRetentionEnd ⟨2034, 8, 31⟩ = ⟨2044, 8, 31⟩ := by decide

/-- Art. 25(2)(b): the token data are retained for 18 months after generation of the token. -/
def art25TokenMonths : Nat := 18

/-- Art. 25(2)(b): the token retention end is 18 months after generation. -/
def art25TokenRetentionEnd (generated : Date) : Date :=
  retentionEnd generated art25TokenMonths

/-- Art. 25(2)(b): 18 months after 1 January 2031 is 1 July 2032. -/
theorem art25_token_retention_example :
    art25TokenRetentionEnd ⟨2031, 1, 1⟩ = ⟨2032, 7, 1⟩ := by decide

/-- Art. 25(2)(c): 25 years after first registration. -/
def art25DatabaseRegistrationMonths : Nat := 300

/-- Art. 25(2)(c): five years after recording the death. -/
def art25DatabaseDeathMonths : Nat := 60

/-- Art. 25(2)(c): the retention end is the later of 25 years after first registration and
    five years after recording the death. -/
def databaseRetentionEnd (firstRegistration deathRecorded : Date) : Date :=
  latestDate (firstRegistration.addMonths art25DatabaseRegistrationMonths)
    (deathRecorded.addMonths art25DatabaseDeathMonths)

/-- Art. 25(2)(c): the database retention lasts at least 25 years after first registration. -/
theorem databaseRetention_ge_registration (firstRegistration deathRecorded : Date) :
    (firstRegistration.addMonths art25DatabaseRegistrationMonths).toDays ≤
      (databaseRetentionEnd firstRegistration deathRecorded).toDays :=
  toDays_le_latestDate_left _ _

/-- Art. 25(2)(c): the database retention lasts at least five years after recording the
    death. -/
theorem databaseRetention_ge_death (firstRegistration deathRecorded : Date) :
    (deathRecorded.addMonths art25DatabaseDeathMonths).toDays ≤
      (databaseRetentionEnd firstRegistration deathRecorded).toDays :=
  toDays_le_latestDate_right _ _

/-- Art. 25(2)(c): a death recorded 24 years after first registration extends retention to five
    years after the death, that is 29 years after registration. -/
theorem databaseRetention_death_extension :
    databaseRetentionEnd ⟨2020, 1, 1⟩ ⟨2043, 1, 1⟩ = ⟨2048, 1, 1⟩ := by decide

/-- Art. 25(2)(d): data collected under Art. 26(4), third subparagraph, are retained for five
    years after the date of pre-notification. -/
def art25PreNotificationMonths : Nat := 60

/-- Art. 25(2)(d): the retention end is five years after pre-notification. -/
def art25PreNotificationRetentionEnd (preNotified : Date) : Date :=
  retentionEnd preNotified art25PreNotificationMonths

/-- Art. 25(2)(d): five years after pre-notification on 1 July 2036 is 1 July 2041. -/
theorem art25_pre_notification_retention_example :
    art25PreNotificationRetentionEnd ⟨2036, 7, 1⟩ = ⟨2041, 7, 1⟩ := by decide

/-- Art. 25(2): the 18-month token retention is shorter than the 10-year establishment
    retention. -/
theorem token_retention_shorter_than_establishment :
    art25TokenMonths < art25EstablishmentMonths := by decide

/-- Art. 25(2): the establishment retention is shorter than the 25-year database retention. -/
theorem establishment_retention_shorter_than_database :
    art25EstablishmentMonths < art25DatabaseRegistrationMonths := by decide

/-! ## Entry into the Union (Art. 26) -/

/-- Art. 26(1) and (2): conditions and official certificate for bringing dogs and cats into the
    Union for placing on the market. -/
structure ImportedAnimal where
  fromListedEstablishment : Bool
  compliesChapterII : Bool
  equivalentRequirements : Bool
  specificAgreement : Bool
  certificateAttests : Bool
  identifiedBeforeEntry : Bool
  identifiedByVeterinarian : Bool
  deriving DecidableEq, Repr

/-- Art. 26(1) and (2): the entry conditions. -/
def ImportedAnimal.entryAllowed (a : ImportedAnimal) : Bool :=
  a.fromListedEstablishment &&
    (a.compliesChapterII || a.equivalentRequirements || a.specificAgreement) &&
    a.certificateAttests && a.identifiedBeforeEntry && a.identifiedByVeterinarian

/-- Art. 26(1)(b): an animal not from a listed third-country establishment cannot enter. -/
theorem import_from_unlisted_fails :
    (ImportedAnimal.mk false true false false true true true).entryAllowed = false := by decide

/-- Art. 26(1)(a): an animal with no welfare compliance route cannot enter. -/
theorem import_no_welfare_route_fails :
    (ImportedAnimal.mk true false false false true true true).entryAllowed = false := by decide

/-- Art. 26(2): an animal without the official certificate attestation cannot enter. -/
theorem import_no_certificate_fails :
    (ImportedAnimal.mk true true false false false true true).entryAllowed = false := by decide

/-- Art. 26(3): an animal not identified before entry cannot enter. -/
theorem import_not_identified_fails :
    (ImportedAnimal.mk true true false false true false true).entryAllowed = false := by decide

/-- Art. 26(1) to (3): a fully compliant imported animal may enter. -/
theorem import_compliant_example :
    (ImportedAnimal.mk true true false false true true true).entryAllowed = true := by decide

/-- Art. 26(4): non-commercial movement is pre-notified at least five working days before the
    animal crosses the Union border, except where it comes directly from a listed third country
    or territory or is registered in a Member State database. -/
def preNotificationRequired (directFromListedThirdCountry registeredInMemberStateDatabase : Bool) :
    Bool :=
  !directFromListedThirdCountry && !registeredInMemberStateDatabase

/-- Art. 26(4): the two exceptions are exhaustive. -/
theorem preNotification_exception_iff (direct registered : Bool) :
    preNotificationRequired direct registered = false ↔
      direct = true ∨ registered = true := by
  cases direct <;> cases registered <;> simp [preNotificationRequired]

/-- Art. 26(4): direct import from a listed third country or territory needs no pre-notification. -/
theorem direct_import_no_pre_notification :
    preNotificationRequired true false = false := by decide

/-- Art. 26(4): registration in a Member State database needs no pre-notification. -/
theorem registered_in_database_no_pre_notification :
    preNotificationRequired false true = false := by decide

/-- Art. 26(4): other non-commercial movements must be pre-notified. -/
theorem other_non_commercial_needs_pre_notification :
    preNotificationRequired false false = true := by decide

/-- Art. 26(4): pre-notification is in time where the fifth working day after notification is
    on or before border crossing. -/
def preNotificationInTime (hol : List Date) (notified crossing : Date) : Bool :=
  decide (notified.toDays ≤ crossing.toDays) &&
    decide (workingDaysPeriodEnd hol notified 5 ≤ crossing.toDays)

/-- Art. 26(4): notification on Monday 7 January 2030 allows crossing on Monday 14 January
    2030. -/
theorem pre_notification_five_working_days_ok :
    preNotificationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 14⟩ = true := by decide

/-- Art. 26(4): crossing on Sunday 13 January 2030 is too early for a notification of 7 January
    2030. -/
theorem pre_notification_four_working_days_fails :
    preNotificationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 13⟩ = false := by decide

/-- Art. 26(3): the operator responsible for the import registers the animals in a national
    database within five working days after they were brought into the Union. -/
def importRegistrationInTime (hol : List Date) (entry registered : Date) : Bool :=
  decide (registered.toDays ≤ workingDaysPeriodEnd hol entry 5)

/-- Art. 26(3): the five-working-day import registration period is never shorter than five
    calendar days. -/
theorem import_registration_at_least_five_days (hol : List Date) (entry : Date) :
    entry.toDays + 5 ≤ workingDaysPeriodEnd hol entry 5 :=
  days_le_workingDays hol entry 5

/-- Art. 26(3): entry on Monday 7 January 2030 allows registration on Monday 14 January 2030. -/
theorem import_registration_on_fifth_working_day_ok :
    importRegistrationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 14⟩ = true := by decide

/-- Art. 26(3): registration on Tuesday 15 January 2030 is late. -/
theorem import_registration_sixth_working_day_fails :
    importRegistrationInTime [] ⟨2030, 1, 7⟩ ⟨2030, 1, 15⟩ = false := by decide

/-- Art. 26(4), second subparagraph: the sixth month since entry expires six months after
    entry. -/
def sixthMonthExpiry (entry : Date) : Date := entry.addMonths 6

/-- Art. 26(4): entry on 1 January 2030 gives a sixth-month expiry of 1 July 2030. -/
theorem sixth_month_expiry_example :
    sixthMonthExpiry ⟨2030, 1, 1⟩ = ⟨2030, 7, 1⟩ := by decide

/-- Art. 26(4), second subparagraph: an animal staying more than six months is registered
    within five working days after expiry of the sixth month since entry. -/
def longStayRegistrationInTime (hol : List Date) (entry registered : Date)
    (staysMoreThanSixMonths : Bool) : Bool :=
  !staysMoreThanSixMonths ||
    decide (registered.toDays ≤ workingDaysPeriodEnd hol (sixthMonthExpiry entry) 5)

/-- Art. 26(4): a stay of more than six months requires registration by the fifth working day
    after 1 July 2030, that is Monday 8 July 2030. -/
theorem long_stay_registration_deadline_ok :
    longStayRegistrationInTime [] ⟨2030, 1, 1⟩ ⟨2030, 7, 8⟩ true = true := by decide

/-- Art. 26(4): registration on Tuesday 9 July 2030 is late for a long stay. -/
theorem long_stay_registration_late_fails :
    longStayRegistrationInTime [] ⟨2030, 1, 1⟩ ⟨2030, 7, 9⟩ true = false := by decide

/-- Art. 26(4): a stay of no more than six months needs no later registration. -/
theorem short_stay_no_registration_required :
    longStayRegistrationInTime [] ⟨2030, 1, 1⟩ ⟨2030, 12, 31⟩ false = true := by decide

/-! ## Annex amendment, delegation and committee (Arts. 27 to 29) -/

/-- Art. 27: the thirteen topics on which delegated acts may amend the Annexes. -/
inductive AnnexTopic where
  | numberAndSufficiencyOfCarers
  | feedingWateringAndWeaning
  | temperatureRanges
  | lightingRequirements
  | ammoniaAndCarbonMonoxideLevels
  | kennelAndCatteryDesigns
  | groupHousing
  | spaceAllowances
  | FrequencyOfPregnancies
  | breedingAges
  | socialisationAndEnrichments
  | transponderRequirements
  | monitoringData
  deriving DecidableEq, Repr

/-- Art. 27: the list of amendment topics. -/
def annexTopics : List AnnexTopic :=
  [.numberAndSufficiencyOfCarers, .feedingWateringAndWeaning, .temperatureRanges,
   .lightingRequirements, .ammoniaAndCarbonMonoxideLevels, .kennelAndCatteryDesigns,
   .groupHousing, .spaceAllowances, .FrequencyOfPregnancies, .breedingAges,
   .socialisationAndEnrichments, .transponderRequirements, .monitoringData]

/-- Art. 27: thirteen topics are listed. -/
theorem annex_topics_length : annexTopics.length = 13 := rfl

/-- Art. 27: an amendment adding requirements needs updated scientific or technical evidence
    and a sufficiently long transition period. -/
structure AnnexAmendment where
  addsRequirement : Bool
  scientificOrTechnicalEvidence : Bool
  sufficientTransitionPeriod : Bool
  deriving DecidableEq, Repr

/-- Art. 27: the conditions for an amendment adding requirements. -/
def AnnexAmendment.allowed (a : AnnexAmendment) : Bool :=
  !a.addsRequirement || (a.scientificOrTechnicalEvidence && a.sufficientTransitionPeriod)

/-- Art. 27: an addition without scientific or technical evidence is not allowed. -/
theorem annex_addition_no_evidence_fails :
    (AnnexAmendment.mk true false true).allowed = false := by decide

/-- Art. 27: an addition without a sufficient transition period is not allowed. -/
theorem annex_addition_no_transition_fails :
    (AnnexAmendment.mk true true false).allowed = false := by decide

/-- Art. 27: an addition supported by evidence and a transition period is allowed. -/
theorem annex_addition_with_evidence_and_transition_ok :
    (AnnexAmendment.mk true true true).allowed = true := by decide

/-- Art. 28(2): delegated acts under Arts. 7(8), 8(3), 13(2) and 27 are conferred from 30 August
    2026. -/
theorem delegation_start_date : delegationStart = ⟨2026, 8, 30⟩ := by
  rw [delegationStart_eq_inForce]
  exact inForce_eq

/-- Art. 29(1): the committee is the Standing Committee on Plants, Animals, Food and Feed, a
    committee within the meaning of Regulation (EU) No 182/2011. -/
def committeeName : String := "Standing Committee on Plants, Animals, Food and Feed"

/-- Art. 29(2): examination procedure, with the basic act providing that no opinion bars
    adoption of the draft implementing act. -/
def committeeContext : Context :=
  { subject := .healthSafety, noOpinionBars := true }

/-- Art. 29(2): where the committee delivers no opinion, the draft implementing act cannot be
    adopted. -/
theorem committee_no_opinion_blocks (b : Ballot)
    (h : examinationOpinion committeeContext.allParticipate b = .noOpinion) :
    (examinationOutcome committeeContext b).rank = 0 :=
  noOpinion_blocks_of_basicAct committeeContext b rfl h

/-- Art. 29(2): a negative opinion also blocks adoption. -/
theorem committee_negative_blocks (b : Ballot)
    (h : examinationOpinion committeeContext.allParticipate b = .negative) :
    examinationOutcome committeeContext b ≠ .mustAdopt ∧
      examinationOutcome committeeContext b ≠ .mayAdopt :=
  negative_blocks committeeContext b h

/-! ## Stricter national rules, reporting, evaluation and penalties (Arts. 30 to 32) -/

/-- Art. 30(1): a stricter national rule must be consistent with the Regulation and must not
    interfere with the proper functioning of the internal market. -/
structure NationalRule where
  stricter : Bool
  inconsistentWithRegulation : Bool
  interferesWithInternalMarket : Bool
  deriving DecidableEq, Repr

/-- Art. 30(1): a stricter national rule is allowed only where it satisfies both provisos. -/
def NationalRule.allowed (r : NationalRule) : Bool :=
  !r.stricter || (!r.inconsistentWithRegulation && !r.interferesWithInternalMarket)

/-- Art. 30(1): a stricter rule inconsistent with the Regulation is not allowed. -/
theorem stricter_inconsistent_not_allowed :
    (NationalRule.mk true true false).allowed = false := by decide

/-- Art. 30(1): a stricter rule interfering with the internal market is not allowed. -/
theorem stricter_internal_market_obstacle_not_allowed :
    (NationalRule.mk true false true).allowed = false := by decide

/-- Art. 30(1): a consistent stricter rule not interfering with the internal market is allowed. -/
theorem stricter_consistent_allowed :
    (NationalRule.mk true false false).allowed = true := by decide

/-- Art. 30(3): a Member State may not prohibit or impede the placing on the market of dogs or
    cats kept in another Member State on the ground that its stricter national rules were not
    met. -/
def crossBorderProhibitionAllowed (groundIsStricterNationalRule : Bool) : Bool :=
  !groundIsStricterNationalRule

/-- Art. 30(3): a stricter national rule never justifies prohibiting market access for animals
    from another Member State. -/
theorem stricter_rule_cannot_bar_other_member_state :
    crossBorderProhibitionAllowed true = false := by decide

/-- Art. 30(2): existing stricter national rules are notified to the Commission by 31 August
    2028. -/
def stricterRulesNotifiedInTime (notified : Date) : Bool :=
  decide (notified.toDays ≤ art30NotificationDeadline.toDays)

/-- Art. 30(2): notification on 31 August 2028 is in time. -/
theorem stricter_rules_on_deadline_ok :
    stricterRulesNotifiedInTime ⟨2028, 8, 31⟩ = true := by decide

/-- Art. 30(2): notification on 1 September 2028 is late. -/
theorem stricter_rules_late_fails :
    stricterRulesNotifiedInTime ⟨2028, 9, 1⟩ = false := by decide

/-- Art. 31(2): the evaluation report must assess the welfare, traceability and illegal trade
    contribution and the impact on operators. -/
structure EvaluationReport where
  welfareTraceabilityAndIllegalTrade : Bool
  operatorAndStakeholderImpact : Bool
  deriving DecidableEq, Repr

/-- Art. 31(2): both mandated assessment areas are covered. -/
def EvaluationReport.complete (e : EvaluationReport) : Bool :=
  e.welfareTraceabilityAndIllegalTrade && e.operatorAndStakeholderImpact

/-- Art. 31(2): an evaluation omitting the operator impact is incomplete. -/
theorem evaluation_missing_impact_incomplete :
    (EvaluationReport.mk true false).complete = false := by decide

/-- Art. 31(2): an evaluation covering both areas is complete. -/
theorem evaluation_complete_example :
    (EvaluationReport.mk true true).complete = true := by decide

/-- Art. 32: effective, proportionate and dissuasive penalties, covering abandonment, with
    notification to the Commission. -/
structure PenaltyRules where
  effective : Bool
  proportionate : Bool
  dissuasive : Bool
  coversAbandonment : Bool
  notifiedToCommission : Bool
  deriving DecidableEq, Repr

/-- Art. 32: the five penalty requirements. -/
def PenaltyRules.compliant (p : PenaltyRules) : Bool :=
  p.effective && p.proportionate && p.dissuasive && p.coversAbandonment &&
    p.notifiedToCommission

/-- Art. 32: penalties that are not dissuasive fail. -/
theorem penalties_not_dissuasive_fail :
    (PenaltyRules.mk true true false true true).compliant = false := by decide

/-- Art. 32: penalties not covering abandonment fail. -/
theorem penalties_missing_abandonment_fail :
    (PenaltyRules.mk true true true false true).compliant = false := by decide

/-- Art. 32: compliant penalty rules with notification pass. -/
theorem penalties_compliant_example :
    (PenaltyRules.mk true true true true true).compliant = true := by decide

/-! ## Entry into force and application (Art. 33) -/

/-- Art. 33: every staged application date of the Regulation. -/
def art33ApplicationDates : List Date :=
  [generalApplication, art16Application, art8_2Application, art21_3_23_1Application,
   art2031Application, art12Application, art10Application, art8_1Application,
   art26_4Application]

/-- Art. 33: the general application is 31 August 2028. -/
theorem general_application_date : generalApplication = ⟨2028, 8, 31⟩ := rfl

/-- Art. 33(a): Art. 16 applies from 31 August 2029. -/
theorem art16_application_date : art16Application = ⟨2029, 8, 31⟩ := rfl

/-- Art. 33(b): Art. 21(3) and Art. 23(1) apply from 31 August 2030. -/
theorem art21_3_23_1_application_date :
    art21_3_23_1Application = ⟨2030, 8, 31⟩ := rfl

/-- Art. 33(c): Art. 8(2) applies from 1 July 2030 and Art. 8(1) from 1 July 2036. -/
theorem art8_application_dates :
    art8_2Application = ⟨2030, 7, 1⟩ ∧ art8_1Application = ⟨2036, 7, 1⟩ := by decide

/-- Art. 33(d): the 2031 group applies from 31 August 2031. -/
theorem art2031_application_date : art2031Application = ⟨2031, 8, 31⟩ := rfl

/-- Art. 33(e): Art. 12(2) and (3) apply from 31 August 2033. -/
theorem art12_application_date : art12Application = ⟨2033, 8, 31⟩ := rfl

/-- Art. 33(f): Art. 10 applies from 31 August 2034. -/
theorem art10_application_date : art10Application = ⟨2034, 8, 31⟩ := rfl

/-- Art. 33(g): Art. 26(4) applies from 31 August 2036. -/
theorem art26_4_application_date : art26_4Application = ⟨2036, 8, 31⟩ := rfl

/-- Art. 33: the first general application follows entry into force by about two years. -/
theorem inForce_before_general_application :
    inForce.toDays < generalApplication.toDays := by decide

/-- Art. 33: the full application timeline is ordered from 2026 to 2040. -/
theorem art33_timeline_ordered :
    inForce.toDays < generalApplication.toDays ∧
    generalApplication.toDays < art16Application.toDays ∧
    art16Application.toDays < art8_2Application.toDays ∧
    art8_2Application.toDays < art21_3_23_1Application.toDays ∧
    art21_3_23_1Application.toDays < art2031Application.toDays ∧
    art2031Application.toDays < art12Application.toDays ∧
    art12Application.toDays < art10Application.toDays ∧
    art10Application.toDays < art8_1Application.toDays ∧
    art8_1Application.toDays < art26_4Application.toDays ∧
    art26_4Application.toDays < art31EvaluationDeadline.toDays := by decide

/-- Art. 33: the list of staged application dates has nine entries. -/
theorem art33ApplicationDates_length : art33ApplicationDates.length = 9 := rfl

/-- Art. 33: the first and last staged dates are in the list. -/
theorem art33ApplicationDates_members :
    generalApplication ∈ art33ApplicationDates ∧ art26_4Application ∈ art33ApplicationDates := by
  decide

end EuLaw.Agriculture.DogsAndCatsWelfare
