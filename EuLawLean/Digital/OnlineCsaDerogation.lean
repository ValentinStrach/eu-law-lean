import EuLawLean.Time.Calendar

/-!
# Temporary derogation for combating online child sexual abuse: Regulation (EU) 2026/1881

Source: Regulation (EU) 2026/1881 of the European Parliament and of the Council of 24 July
2026 on a temporary derogation from certain provisions of Directive 2002/58/EC as regards the
use of technologies by providers of number-independent interpersonal communications services
for the processing of personal and other data for the purpose of combating online child sexual
abuse, OJ L, 28.7.2026, 2026/1881, ELI <http://data.europa.eu/eli/reg/2026/1881/oj>, version
32026R1881 (no consolidated version), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: temporary and strictly limited derogating rules, with the sole objective of
  detecting and reporting online child sexual abuse and removing the material, on
  number-independent interpersonal communications services.
* Art. 2: 'online child sexual abuse' covers the child sexual abuse material of Art. 2(c) and
  (e) of Directive 2011/93/EU and the solicitation of children of its Art. 6.
* Art. 3(1): Arts. 5(1) and 6(1) of Directive 2002/58/EC do not apply to the confidentiality
  of the concerned communications under the seven conditions (a) to (g), including: processing
  strictly necessary for the specific technology; text-scanners that detect patterns but
  cannot deduce the substance of the communications; a prior data protection impact assessment
  (Art. 35 GDPR) and prior consultation (Art. 36 GDPR); for new technology (not used before
  31 July 2026) and solicitation technology, compliance reporting following the written advice
  of the supervisory authority; reliability with errors rectified without delay; key
  indicators and objective risk factors for solicitation detection; and the seven provider
  duties of point (g).
* Art. 4: the Commission requests EDPB guidelines by 1 September 2026.
* Art. 5: effective judicial remedy under Art. 79 GDPR and Art. 15(2) of Directive 2002/58.
* Art. 6: the supervisory authorities monitor under Chapter VI GDPR.
* Art. 7: providers name their reporting organisations by 1 September 2026; the Commission
  publishes the list by 1 October 2026.
* Art. 8: Member States publish statistics by 1 August 2027 and annually.
* Art. 9: the Commission implementation report is due by 1 February 2028.
* Art. 10: the Commission is assisted by a committee under Regulation 182/2011.
* Art. 11: entry into force on the third day following publication (OJ of 28 July 2026, so
  31 July 2026), and the Regulation applies until 3 April 2028.

Assumptions:
- Dates bound the latest days; "used before 31 July 2026" reads as strictly before the
  application day, equal to entry into force.

Not covered: the exact content of the seven report elements of Art. 3(1)(g)(vii) (listed),
which are modelled as data.
-/

namespace EuLaw.Digital.OnlineCsaDerogation

open EuLaw.Time

/-! ## Purpose and definitions (Arts. 1 and 2) -/

/-- Art. 1: the three sole purposes of the authorised processing. -/
inductive Purpose where
  | detection
  | reporting
  | removal
  deriving DecidableEq, Repr

/-- Art. 1: the three purposes. -/
def purposes : List Purpose := [.detection, .reporting, .removal]

/-- Art. 1: three purposes. -/
theorem purpose_count : purposes.length = 3 := rfl

/-- Art. 2(4): online child sexual abuse covers material and solicitation of children. -/
def isOnlineCSA (material solicitation : Bool) : Bool := material || solicitation

/-- Art. 2(4): material is online child sexual abuse. -/
theorem material_csa : isOnlineCSA true false = true := by decide

/-- Art. 2(4): solicitation is online child sexual abuse. -/
theorem solicitation_csa : isOnlineCSA false true = true := by decide

/-- Art. 2(4): anything else is not. -/
theorem other_not_csa : isOnlineCSA false false = false := by decide

/-! ## The conditions of the derogation (Art. 3) -/

/-- Art. 3(1)(b): a text scanner may detect patterns pointing to possible online child sexual
    abuse but may not deduce the substance of the content of the communications. -/
def scannerOk (deducesSubstance : Bool) : Bool := !deducesSubstance

/-- Art. 3(1)(b): a substance-deducing scanner is barred. -/
theorem substance_barred : scannerOk true = false := rfl

/-- Art. 3(1)(b): a pattern-only scanner is allowed. -/
theorem pattern_ok : scannerOk false = true := rfl

/-- Art. 3(1)(a) to (g): seven conditions on the processing, from strict necessity (a) to the
    provider duties (g). -/
def conditions : List String :=
  ["strict necessity for the specific technology", "no substance deduction",
    "prior DPIA and prior consultation", "compliance report for new technologies",
    "reliability and rectification of errors", "key indicators for solicitation",
    "the seven provider duties"]

/-- Art. 3(1): seven conditions. -/
theorem condition_count : conditions.length = 7 := rfl

/-- Art. 3(1)(g): the seven provider duties, (i) to (vii). -/
def providerDuties : List String :=
  ["internal procedures against abuse and unauthorised access",
    "human oversight and intervention", "human confirmation before reporting",
    "redress and complaint procedures", "information of users about the derogation",
    "information of users on removal and redress", "annual processing report"]

/-- Art. 3(1)(g): seven provider duties. -/
theorem duty_count : providerDuties.length = 7 := rfl

/-- Art. 3(1)(g)(iii): material not previously identified as online child sexual abuse is not
    reported without prior human confirmation. -/
def reportOk (previouslyIdentified : Bool) (humanConfirmed : Bool) : Bool :=
  previouslyIdentified || humanConfirmed

/-- Art. 3(1)(g)(iii): a previously identified case can be reported directly. -/
theorem identified_report : reportOk true false = true := by decide

/-- Art. 3(1)(g)(iii): an unidentified case needs human confirmation. -/
theorem unidentified_needs_human : reportOk false false = false := by decide

/-- Art. 3(1)(d): a technology is new when it was not used by any provider for services to
    users in the Union before 31 July 2026. -/
def newTechnologyCutoff : Date := ⟨2026, 7, 31⟩

/-- Art. 3(1)(d): a technology first used at or after the cutoff is new. -/
def isNewTechnology (firstUsed : Date) : Bool :=
  decide (newTechnologyCutoff.toDays ≤ firstUsed.toDays)

/-- Art. 3(1)(d): a technology used since 30 July 2026 is existing, not new. -/
theorem existing_before : isNewTechnology ⟨2026, 7, 30⟩ = false := by decide

/-- Art. 3(1)(d): first use on the cutoff day counts as new, the text saying "before". -/
theorem new_at_cutoff : isNewTechnology ⟨2026, 7, 31⟩ = true := by decide

/-! ## Dates (Arts. 4, 7, 8, 9 and 11) -/

/-- Art. 4: the Commission requests EDPB guidelines by 1 September 2026. -/
def edpbRequestBy : Date := ⟨2026, 9, 1⟩

/-- Art. 7(1): providers communicate their organisations' names by 1 September 2026. -/
def providerListBy : Date := ⟨2026, 9, 1⟩

/-- Art. 7(2): the Commission makes the public list available by 1 October 2026. -/
def publicListBy : Date := ⟨2026, 10, 1⟩

/-- Art. 4 and Art. 7: the EDPB request and the providers' names share the deadline. -/
theorem same_start : edpbRequestBy = providerListBy := rfl

/-- Art. 7: the public list follows the providers' communication. -/
theorem list_ordered : providerListBy.toDays < publicListBy.toDays := by decide

/-- Art. 8(1): the first Member State statistics are due by 1 August 2027, annually
    thereafter. -/
def statisticsFirstBy : Date := ⟨2027, 8, 1⟩

/-- Art. 9(1): the Commission implementation report is due by 1 February 2028. -/
def implementationReportBy : Date := ⟨2028, 2, 1⟩

/-- Art. 11: the Regulation applies until 3 April 2028. -/
def applicationEnd : Date := ⟨2028, 4, 3⟩

/-- Arts. 8, 9 and 11: the statistics land before the implementation report, which lands
    before the end of application. -/
theorem report_dates_ordered :
    statisticsFirstBy.toDays < implementationReportBy.toDays ∧
      implementationReportBy.toDays < applicationEnd.toDays := by
  decide

/-- Art. 3(1)(g)(vii): the providers' first annual processing report is due by 1 February
    2027, then by 31 January every year. -/
def providerReportRecurrent (year : Nat) : Date := ⟨year, 1, 31⟩

/-- Art. 3(1)(g)(vii): the first report date. -/
def providerReportFirst : Date := ⟨2027, 2, 1⟩

/-- Art. 3(1)(g)(vii): from 2028 the recurrence is 31 January. -/
theorem recurrence_2028 : providerReportRecurrent 2028 = ⟨2028, 1, 31⟩ := rfl

/-- Art. 3(1)(g)(vii): the last recurrence lands before the end of application. -/
theorem last_within :
    (providerReportRecurrent 2028).toDays < applicationEnd.toDays := by decide

/-! ## Entry into force and application (Art. 11) -/

/-- Art. 11: publication in the OJ on 28 July 2026. -/
def published : Date := ⟨2026, 7, 28⟩

/-- Art. 11: entry into force on the third day following publication. -/
def entryDate : Date := published.addDays 3

/-- Art. 11: entry into force on 31 July 2026. -/
theorem entry_eq : entryDate = ⟨2026, 7, 31⟩ := by decide

/-- Art. 11: the new-technology cutoff is the application day. -/
theorem cutoff_is_entry : newTechnologyCutoff = entryDate := by decide

/-- Art. 11: the Regulation applies from entry into force to 3 April 2028. -/
def appliesOn (d : Date) : Bool :=
  decide (entryDate.toDays ≤ d.toDays && d.toDays ≤ applicationEnd.toDays)

/-- Art. 11: entry into force is the first day of application. -/
theorem applies_at_entry : appliesOn ⟨2026, 7, 31⟩ = true := by decide

/-- Art. 11: 30 July 2026 is before application. -/
theorem not_before : appliesOn ⟨2026, 7, 30⟩ = false := by decide

/-- Art. 11: 3 April 2028 is covered, the text saying "until". -/
theorem applies_at_end : appliesOn ⟨2028, 4, 3⟩ = true := by decide

/-- Art. 11: the next day the Regulation no longer applies. -/
theorem not_after : appliesOn ⟨2028, 4, 4⟩ = false := by decide

end EuLaw.Digital.OnlineCsaDerogation
