import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Commission Delegated Regulation (EU) 2019/1666: monitoring of consignments

Source: Commission Delegated Regulation (EU) 2019/1666 of 24 June 2019 supplementing
Regulation (EU) 2017/625 as regards conditions for monitoring the transport and arrival of
consignments of certain goods from the border control post of arrival to the establishment at
the place of destination in the Union, OJ L 255, 4.10.2019, p. 1,
<https://eur-lex.europa.eu/eli/reg_del/2019/1666/oj>, text of CELEX 32019R1666 retrieved from
CELLAR (<http://publications.europa.eu/resource/celex/32019R1666>) on 18 December 2026. The act
was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: scope, consignments of the goods referred to in Art. 47(1)(b) of Regulation 2017/625,
  intended for placing on the market in the Union, whose transport from the border control post
  to the establishment at the place of destination must be monitored.
* Art. 2(1): the border control post authorises transport only if the outcome of its official
  controls is favourable.
* Art. 2(2): the authorised consignment is sealed, transported without being unloaded or split,
  and directly to the establishment indicated in the Common Health Entry Document (CHED).
* Art. 2(3): the border control post notifies the place of destination through IMSOC
  immediately upon authorisation.
* Art. 3(1): the operator of the place of destination informs the competent authority within one
  day of arrival.
* Art. 3(2): that authority informs the border control post through IMSOC by completing Part III
  of the CHED.
* Art. 3(3): official controls at the establishment check the entry records (recorded).
* Art. 3(4): without that notification within 15 days of the authorisation, further
  investigations determine the consignment's actual location.
* Art. 3(5): if the consignment did not arrive, enforcement action against the responsible
  operator is taken under Arts. 138 and 139 of Regulation 2017/625.
* Art. 4: entry into force on the twentieth day following publication, OJ of 4 October 2019, so
  24 October 2019, and application from 14 December 2019, the date on which Directive 97/78/EC
  was repealed (recital 7).

Assumptions and readings:
* The one-day and fifteen-day deadlines are periods under Regulation (EEC, Euratom) No 1182/71,
  modelled with `periodEnd`: the day of the event does not count and a period never ends on a
  non-working day.
* The consignment conditions of Art. 2(2) are modelled as three independent requirements,
  each proved necessary.
* The categories of goods, the CHED format and the enforcement measures of Regulation 2017/625
  are not modelled.
-/

namespace EuLaw.Customs.ConsignmentMonitoring

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: scope -/

/-- Art. 1: a consignment is covered when it is a good of Art. 47(1)(b), intended for placing
on the market, and its transport must be monitored. -/
def inScope (isArticle47Good placingOnMarket monitoringRequired : Bool) : Bool :=
  isArticle47Good && placingOnMarket && monitoringRequired

/-- Art. 1: all three conditions are necessary and together sufficient. -/
theorem inScope_iff (a b c : Bool) :
    inScope a b c = true ↔ a = true ∧ b = true ∧ c = true := by
  cases a <;> cases b <;> cases c <;> simp [inScope]

theorem no_scope_without_monitoring : inScope true true false = false := rfl

/-! ## Art. 2: transport -/

/-- Art. 2(1): transport may be authorised only with a favourable outcome of the official
controls at the border control post of arrival. -/
def mayAuthoriseTransport (outcomeFavourable : Bool) : Bool := outcomeFavourable

theorem authorisation_needs_favourable_outcome :
    mayAuthoriseTransport false = false := rfl

theorem authorisation_with_favourable_outcome :
    mayAuthoriseTransport true = true := rfl

/-- Art. 2(2): the conditions on the authorised consignment. -/
structure TransportConditions where
  /-- Art. 2(2)(a): sealed by the competent authority. -/
  sealed : Bool
  /-- Art. 2(2)(b): transported without being unloaded or split. -/
  notUnloadedOrSplit : Bool
  /-- Art. 2(2)(c): transported directly to the establishment in the CHED. -/
  directToDestination : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2): all three conditions together. -/
def TransportConditions.met (c : TransportConditions) : Bool :=
  c.sealed && c.notUnloadedOrSplit && c.directToDestination

/-- Art. 2(2): the conditions are met exactly when all three hold. -/
theorem met_iff (c : TransportConditions) :
    c.met = true ↔
      c.sealed = true ∧ c.notUnloadedOrSplit = true ∧ c.directToDestination = true := by
  cases c with
  | mk s u d => cases s <;> cases u <;> cases d <;> simp [TransportConditions.met]

theorem unsealed_fails : (⟨false, true, true⟩ : TransportConditions).met = false := rfl

theorem unloaded_fails : (⟨true, false, true⟩ : TransportConditions).met = false := rfl

theorem indirect_fails : (⟨true, true, false⟩ : TransportConditions).met = false := rfl

/-- Art. 2(3): the border control post informs the place of destination through IMSOC
immediately upon authorisation. -/
def notifiesOnAuthorisation (authorised : Bool) : Bool := authorised

theorem no_notification_without_authorisation : notifiesOnAuthorisation false = false := rfl

/-! ## Art. 3: arrival -/

/-- Art. 3(1): the operator reports the arrival within one day, a Reg 1182/71 period. -/
def arrivalReportDeadline (arrival : Date) : Nat :=
  periodEnd [] arrival (.days 1)

/-- Art. 3(1): the deadline is never before one day after the arrival. -/
theorem arrival_report_not_before_one_day (arrival : Date) :
    arrival.toDays + 1 ≤ arrivalReportDeadline arrival :=
  days_le_periodEnd [] arrival 1

/-- Art. 3(2): the state of Part III of the CHED. -/
structure Ched where
  /-- Art. 3(2): Part III completed by the authority of the place of destination. -/
  partIIICompleted : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): the border control post is informed exactly through Part III of the CHED. -/
def Ched.arrivalNotified (c : Ched) : Bool := c.partIIICompleted

/-- Art. 3(2): notification and the completion of Part III are the same fact. -/
theorem notified_iff_partIII (c : Ched) :
    c.arrivalNotified = true ↔ c.partIIICompleted = true := by
  cases c with
  | mk p => cases p <;> simp [Ched.arrivalNotified]

/-- Art. 3(4): the deadline for the notification, 15 days from the authorisation, a Reg 1182/71
period. -/
def investigationDeadline (authorised : Date) : Nat :=
  periodEnd [] authorised (.days 15)

/-- Art. 3(4): the investigation trigger is never before fifteen days after the authorisation.
-/
theorem investigation_not_before_fifteen_days (authorised : Date) :
    authorised.toDays + 15 ≤ investigationDeadline authorised :=
  days_le_periodEnd [] authorised 15

/-- Art. 3(5): enforcement action is due when the consignment did not arrive at the place of
destination after the investigations. -/
def enforcementDue (arrivedAfterInvestigations : Bool) : Bool :=
  !arrivedAfterInvestigations

theorem no_enforcement_when_arrived : enforcementDue true = false := rfl

theorem enforcement_when_not_arrived : enforcementDue false = true := rfl

/-! ## Art. 4: entry into force and application -/

/-- Publication date, from the OJ header ("L 255/1", 4 October 2019). -/
def publicationDate : Date := ⟨2019, 10, 4⟩

/-- Art. 4: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce publicationDate (some .twentiethDay)

/-- Art. 4: application from 14 December 2019. -/
def applicationDate : Date := ⟨2019, 12, 14⟩

/-- Art. 4: entry into force is 20 days after publication. -/
theorem entry_twentieth_day : entryDate.toDays = publicationDate.toDays + 20 :=
  entryIntoForce_offset publicationDate .twentiethDay 20 rfl

/-- Art. 4: entry into force precedes the date of application. -/
theorem entry_before_application : entryDate.toDays < applicationDate.toDays := by
  decide

end EuLaw.Customs.ConsignmentMonitoring
