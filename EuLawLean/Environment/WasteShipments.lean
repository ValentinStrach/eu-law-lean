import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2024/1157 on shipments of waste

Source: consolidated version 02024R1157-20260730 (CELLAR,
<http://publications.europa.eu/resource/celex/02024R1157-20260730>), ELI
<http://data.europa.eu/eli/reg/2024/1157/oj>, OJ L, 2024/1157, 30.4.2024. The consolidation
includes both amending acts recorded by CELLAR: Commission Delegated Regulation (EU) 2024/3230
(marker M1, Annexes) and Regulation (EU) 2026/1703 of 8 July 2026 (OJ L, 2026/1703, 10.7.2026,
marker M2), which replaced Art. 44(2)(f): the export of waste referred to in Art. 4(3) (mixed
municipal waste) to OECD Decision countries is prohibited, except to Switzerland. No later
amending act is recorded. The Regulation repeals Regulation (EC) No 1013/2006.

The module models the two intra-Union procedures, the consent and information time limits, the
financial guarantee, take-back, the export regime and the transitional dates. Waste is described
by Boolean features (listing, hazardousness, contamination); the Annexes themselves (green,
amber lists, Annex V) are not transcribed.

Checked figures and rules:
* Art. 3(6)(a): notifier order; the waste holder only where the others are unknown or insolvent.
* Art. 4(1) to (3): disposal is prohibited unless consented after prior written notification;
  recovery of Annex IV waste, unclassified waste, mixtures not in Annex IIIA, hazardous waste,
  contaminated green waste, waste with POPs at or above the Annex IV limits of Regulation
  2019/1021, and mixed municipal waste needs notification; disposal of mixed municipal waste is
  prohibited (4(3)).
* Art. 4(4): green-listed waste (Annexes III, IIIB, IIIA mixtures) for recovery is subject to the
  general information requirements of Art. 18 if the quantity exceeds 20 kg.
* Art. 4(5): waste for laboratory analysis or experimental treatment trials, up to 250 kg or a
  larger agreed quantity, is subject to Art. 18 by derogation from 4(1) and (2).
* Art. 5(1): notifiers under 3(6)(a)(ii) to (iv) need a permit or registration.
* Art. 6(5) and 18(14): the contract may be replaced by a declaration between establishments of
  the same legal entity.
* Art. 7(1): the guarantee covers transport, recovery or disposal and storage for 90 days;
  7(3): effective at notification or, if allowed, at the latest at completion of the movement
  document; 7(5) and (6): release on the final certificate or, if agreed, the interim one.
* Art. 8: requests within 10 working days, replies within 10 working days, up to two further
  requests within 7 working days, invalidity decisions within 7 working days, satisfaction by
  other authorities within 3 working days, reasoned explanation after 30 working days.
* Art. 9(1): decision within 30 days of the information under Art. 8(12); tacit consent only of
  the authorities of transit; 9(4): written consent valid at most one year, expiring at the
  earliest date indicated; 9(5): shipment within validity and receipt before its end; 9(6):
  recovery or disposal completed within one year of receipt; 9(7): the seven withdrawal grounds.
* Art. 10(1) to (3): conditions laid down within the 30-day limit.
* Art. 11(1) to (3): the eight conditions for consent to disposal, the small-quantity derogation
  from (a)(ii) and (iii), the four conditions for transit authorities.
* Art. 12(1) to (4): the eleven objection grounds for recovery, transit limited to (c), (f), (g)
  and (h), the exceptions to ground (d), lapse of the notification if not resolved.
* Art. 13(1): the three conditions of a general notification.
* Art. 14: no pre-consent for R13-only facilities; decision within 55 days; approval when the
  information is complete unless refused under 14(7); validity 10 years unless otherwise stated;
  general notifications to pre-consented facilities valid three years (or less); decisions within
  7 working days; Art. 8 periods shortened to 5 and 3 working days; at most 30 days in total.
* Arts. 15(3), (4), 16(5), (6), 18(8), (9): confirmation of receipt within 2 working days;
  certificate within 30 days of completion and at most one year after receipt.
* Art. 16(2) and 18(5): movement document or Annex VII form at least two working days before
  the shipment starts.
* Art. 17(2): reply on an essential change within five working days.
* Art. 18(2), (3), (10): arranger permit, facility permit, contract.
* Art. 20: keeping of documents for at least five years.
* Art. 22(2): take-back within 90 days; 22(3): no take-back of irreversibly mixed waste.
* Art. 24: the five-step cost order and the prior use of the guarantee (24(2)).
* Art. 25(2): take-back order for illegal shipments; 25(3): alternative recovery or disposal,
  in case of export or import only if take-back is impracticable; 25(5): 30 days.
* Art. 27(1): electronic submission and exchange from the general date of application.
* Art. 35(2)(b): shipment via OECD transit countries may start 30 days after the Art. 8(12)
  information.
* Art. 37: export for disposal prohibited, except to EFTA countries that are Basel Parties,
  unless 37(3)(a) to (c); take-back waste excepted (37(4)).
* Art. 38(2)(f), (g), 34(b), 44(6): 60 days for transit authorities outside the Union, dispatch
  decision not earlier than 61 days unless all written consents; 38(3)(e): 42 days.
* Art. 39(1): export for recovery to non-OECD Decision countries of hazardous and certain other
  waste prohibited; 39(1)(d) (plastic B3011) from 21 November 2026; 39(2) take-back excepted;
  39(3) exclusion of a specific waste not displaying hazardous properties.
* Art. 40: non-hazardous waste to non-OECD Decision countries only to countries on the Art. 41
  list, licensed facility, interim operations only if the subsequent ones are in listed
  countries; general information for Basel Annex IX waste other than B3011 unless the country
  asks for notification; notification otherwise; Art. 40 applies from 21 May 2027, 40(3)(b) from
  21 May 2026.
* Art. 41(3), (4), (6): list adopted by 21 November 2026, requests by 21 February 2025, contact by
  21 August 2024, updates at least every two years, views within two months plus two.
* Art. 44(2): exports to OECD Decision countries under Title II, with notification for B3011,
  Annex IIIB, trials, Annex IIIA mixtures with later non-OECD treatment, laboratory samples above
  25 kg; mixed municipal waste only to Switzerland (2026/1703); tacit consent of the destination
  authority (44(2)(g)); confirmation within 3 working days (44(2)(i)); 45(6) prohibitions.
* Art. 45(2): the Commission requests information within 60 days.
* Art. 85: repeal of 1013/2006 from 20 May 2024; it continues to apply until 21 May 2026 (its
  Art. 37 until 21 May 2027, Art. 51 until 31 December 2025, Art. 30 ceasing on 20 May 2024);
  notifications acknowledged before 21 May 2026 stay under it; old consents: recovery by one year
  from 21 May 2026, pre-consented shipments by three years, old pre-consents end five years from
  20 May 2024; Regulation 1418/2007 repealed from 21 May 2027.
* Art. 86: entry into force on 20 May 2024 (twentieth day after publication on 30 April 2024),
  application from 21 May 2026, with the special dates of 86(3).

Differences from the figures given with the task: the date of application is in Art. 86 (not
Art. 84, which is the review clause, due by 31 December 2035), and the repeal is in Art. 85. The
consent time limit of Art. 9(1) is a 30-day decision period for all authorities, not only for
objections; only the authorities of transit can give tacit consent (Art. 9(1), fourth
subparagraph). Pre-consented facilities have a decision limit of seven working days (Art.
14(14)), and the total cannot exceed 30 days (14(16)). Exports of green-listed waste to non-OECD
countries need the Art. 41 list from 21 May 2027 (Art. 86(3)(d)); until then Art. 37 of
Regulation 1013/2006 continues to apply (Art. 85(2)(b)).

Case law: Judgment of 23 October 2025, C-221/24, read in this run, interpreted Art. 24(2) of
Regulation 1013/2006: take-back by the notifier de facto, the notifier de jure and the competent
authority of dispatch apply in that order, alternative recovery or disposal (old point (d)) only
where take-back by the authority (old point (c)) is not applicable, and the authority that takes
the waste back must recover or dispose of it. The Court noted in its reasoning that
Art. 25(2) of this Regulation now states expressly that take-back is "in order to arrange for its
disposal or recovery". This module relies on the judgment only for that order, reflected in
`illegalTakeBackParty` and `alternativeArrangementAllowed`.

Assumptions:
* Time limits in days, months and years are computed with Regulation 1182/71 (`periodEnd`);
  working days with `addWorkingDays` and the holiday list of the authority concerned.
* "At least two working days before the shipment starts" means that adding two working days to
  the day of submission does not pass the day of the start.
* The proviso of Art. 4(4)(b) (composition not impairing environmentally sound recovery) is
  folded into the `contaminated` flag, like 4(2)(e).
* Art. 4(5) derogates from 4(1) and (2), not from the disposal ban of 4(3); a shipment of mixed
  municipal waste for analysis destined for recovery is under Art. 18.
* Green-listed waste of at most 20 kg is outside both procedures (`noRequirement`), though the
  rest of the Regulation (e.g. Arts. 19, 59) still applies.
* Art. 12(1)(f) and (g) literally read "do not have information that the notifier ... has been
  convicted"; as a ground for objection this must mean that the authorities do have such
  information (as in Art. 12(1)(e) of Regulation 1013/2006). The grounds are modelled as
  enumerated labels, so the reading does not change the model.
* The guarantee amount is approved by the authority of dispatch (7(4)); `minimumCover` is the
  sum of the three heads of 7(1), with storage at a daily rate for 90 days, as a floor.
* The `hazardous` flag stands for Annex V, Part 1 hazardous entries and hazardous entries of the
  list of waste (Art. 39(1)(a), (b), (g), (h)); Annex V, Part 2 is a separate flag.
* Between 21 May 2026 and 21 November 2026 exports of plastic waste B3011 to non-OECD Decision
  countries are modelled as `notification` (Art. 40(3)(b)), on top of the continuing Art. 37 of
  Regulation 1013/2006.
* Art. 44(2)(f) is modelled in its wording after Regulation 2026/1703; its earlier wording and
  the entry into force of that amendment were not checked.
* Exports in Art. 85(2)(b) cases and shipments before 21 May 2026 return `none` (governed by
  Regulation 1013/2006, not modelled here).

Not modelled: scope exclusions (Art. 2), imports and transit (Titles V and VI), mixing (Art. 19),
publication (Art. 21), costs of illegal shipments (Art. 26), Title VII enforcement (Arts. 59 to
72), Annex contents. Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Environment.WasteShipments

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_mono le_addWorkingDays)

/-! ## Dates (Arts. 85 and 86) -/

/-- Publication in the Official Journal (OJ L, 2024/1157, 30.4.2024), for Art. 86(1). -/
def published : Date := ⟨2024, 4, 30⟩

/-- Art. 86(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := ⟨2024, 5, 20⟩

/-- Art. 86(1): the Official Journal rule gives 20 May 2024 from the publication date. -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Art. 86(2): general date of application, 21 May 2026. -/
def applicationDate : Date := ⟨2026, 5, 21⟩

/-- Art. 86(3)(c): Art. 39(1)(d) (plastic waste B3011) applies from 21 November 2026. -/
def plasticBanDate : Date := ⟨2026, 11, 21⟩

/-- Art. 86(3)(d): Arts. 38(2)(b), 40, 44(2)(a), 46 and 47 apply from 21 May 2027. -/
def nonOECDListDate : Date := ⟨2027, 5, 21⟩

/-- Art. 86(2) and (3): the date from which a provision applies, by label. -/
def appliesFrom : String → Date
  | "83(4)" | "83(5)" | "83(6)" => ⟨2020, 8, 20⟩
  | "2(2)(i)" | "7(10)" | "11(5)" | "14(3)" | "15(6)" | "18(15)" | "27(2)" | "27(5)"
  | "29(3)" | "29(6)" | "31" | "41" | "42" | "43" | "45" | "51(7)" | "61(7)" | "66"
  | "79" | "80" | "81" | "82" | "83(1)" | "83(2)" | "83(3)" => entryIntoForce
  | "39(1)(d)" => plasticBanDate
  | "40(3)(b)" => applicationDate
  | "38(2)(b)" | "40" | "44(2)(a)" | "46" | "47" => nonOECDListDate
  | "73" => ⟨2026, 1, 1⟩
  | _ => applicationDate

/-- Art. 85(1): Regulation (EC) No 1013/2006 is repealed with effect from 20 May 2024. -/
def repeal1013 : Date := entryIntoForce

/-- Art. 85(2): the date until which a provision of Regulation 1013/2006 continues to apply. -/
def old1013AppliesUntil : String → Date
  | "30" => ⟨2024, 5, 20⟩
  | "37" => nonOECDListDate
  | "51" => ⟨2025, 12, 31⟩
  | _ => applicationDate

/-- Art. 85(4): Commission Regulation (EC) No 1418/2007 is repealed with effect from
    21 May 2027. -/
def repeal1418 : Date := nonOECDListDate

/-- Art. 85(5): recovery or disposal under a consent given under Art. 9 of Regulation 1013/2006
    is completed not later than one year from 21 May 2026. -/
def oldConsentCompletionLimit : Date := applicationDate.addMonths 12

/-- Art. 85(6): shipments consented under Art. 14(2) of Regulation 1013/2006 are completed not
    later than three years from 21 May 2026. -/
def oldPreConsentedShipmentLimit : Date := applicationDate.addMonths 36

/-- Art. 85(7): a pre-consent under Art. 14 of Regulation 1013/2006 ceases to be valid not later
    than five years from 20 May 2024. -/
def oldPreConsentExpiry : Date := entryIntoForce.addMonths 60

/-- Art. 85: the Regulation governing a shipment. -/
inductive Regime where
  /-- Regulation (EC) No 1013/2006 (Art. 85(2) and (3)). -/
  | reg1013_2006
  /-- This Regulation. -/
  | reg2024_1157
  deriving DecidableEq, Repr

/-- Art. 85(2) and (3): the Regulation governing a shipment within the Union on day `d`. `ack`
    is the date on which the competent authority of destination acknowledged, under Art. 8 of
    Regulation 1013/2006, a notification submitted under Art. 4 of that Regulation, if any. -/
def intraUnionRegime (ack : Option Date) (d : Date) : Regime :=
  if d < applicationDate then .reg1013_2006
  else match ack with
    | some a => if a < applicationDate then .reg1013_2006 else .reg2024_1157
    | none => .reg2024_1157

/-- Art. 85(2): from 21 May 2026 a shipment without an old acknowledgement is under this
    Regulation. -/
theorem intraUnionRegime_new (d : Date) (h : applicationDate ≤ d) :
    intraUnionRegime none d = .reg2024_1157 := by
  have h1 : ¬ d < applicationDate := fun h' =>
    absurd (show d.toDays < applicationDate.toDays from h') (Nat.not_lt.mpr h)
  unfold intraUnionRegime
  simp only [h1, ↓reduceIte]

/-- Art. 85(3): a notification acknowledged before 21 May 2026 stays under Regulation
    1013/2006 whatever the date of shipment. -/
theorem intraUnionRegime_old_ack (a d : Date) (ha : a < applicationDate) :
    intraUnionRegime (some a) d = .reg1013_2006 := by
  unfold intraUnionRegime
  split <;> simp [ha]

/-! ## Waste and procedures (Arts. 3 and 4) -/

/-- Art. 4 and Annexes III, IIIA, IIIB and IV: how the waste is listed. -/
inductive Listing where
  /-- Annex III (green list). -/
  | annexIII
  /-- Annex IIIB (additional green-listed waste). -/
  | annexIIIB
  /-- A mixture of wastes listed in Annex IIIA. -/
  | annexIIIA
  /-- Annex IV (amber list). -/
  | annexIV
  /-- Not classified under one single entry of Annex III, IIIB or IV, including mixtures not
      listed in Annex IIIA (Art. 4(2)(b) and (c)). -/
  | unclassified
  deriving DecidableEq, Repr

/-- Art. 4: the features of a waste that determine its procedure. -/
structure Waste where
  /-- Annex listing. -/
  listing : Listing
  /-- Hazardous in the list of waste (Art. 4(2)(d)) or in Annex V, Part 1 (Art. 39(1)(a)). -/
  hazardous : Bool
  /-- Contaminated to the extent of Art. 4(2)(e) (and Art. 39(1)(e)). -/
  contaminated : Bool
  /-- POPs at or above an Annex IV limit of Regulation 2019/1021 (Art. 4(2)(f), 39(1)(f)). -/
  pops : Bool
  /-- Mixed municipal waste or derived refuse-derived fuel (Art. 4(3)). -/
  mixedMunicipal : Bool
  /-- Plastic waste classified under entry B3011 (Arts. 39(1)(d), 40(3)(b), 44(2)(c)). -/
  plasticB3011 : Bool
  /-- Listed in Annex IX to the Basel Convention (Art. 40(3)(a)). -/
  baselAnnexIX : Bool
  /-- Quantity in kilograms (Art. 4(4) and (5)). -/
  kg : Nat
  deriving DecidableEq, Repr

/-- Art. 4(4): green-listed waste (Annex III, IIIB or an Annex IIIA mixture) not falling under
    Art. 4(2)(d) to (f) or 4(3). -/
def Waste.isGreen (w : Waste) : Bool :=
  (w.listing == .annexIII || w.listing == .annexIIIB || w.listing == .annexIIIA) &&
    !w.hazardous && !w.contaminated && !w.pops && !w.mixedMunicipal

/-- Art. 4: whether the waste is destined for recovery or disposal. -/
inductive Treatment where
  | recovery
  | disposal
  deriving DecidableEq, Repr

/-- Art. 4: the procedure applying to a shipment. -/
inductive Procedure where
  /-- Not subject to Art. 18 nor to notification (green waste of at most 20 kg). -/
  | noRequirement
  /-- General information requirements (Art. 18). -/
  | generalInformation
  /-- Prior written notification and consent (Arts. 5 to 17). -/
  | notification
  /-- Prohibited. -/
  | prohibited
  deriving DecidableEq, Repr

/-- Helper for Art. 4: procedures ordered by strictness. -/
def Procedure.rank : Procedure → Nat
  | .noRequirement => 0
  | .generalInformation => 1
  | .notification => 2
  | .prohibited => 3

/-- Art. 4(5)(a): the laboratory or trial derogation applies to at most 250 kg or a larger
    quantity agreed case by case. -/
def analysisDerogation (w : Waste) (lab agreed : Bool) : Bool :=
  lab && (decide (w.kg ≤ 250) || agreed)

/-- Art. 4(1) to (5): the procedure for a shipment within the Union. `lab` marks waste for
    laboratory analysis or experimental treatment trials, `agreed` a larger agreed quantity. -/
def intraUnionProcedure (w : Waste) (t : Treatment) (lab agreed : Bool) : Procedure :=
  match t with
  | .disposal =>
    if w.mixedMunicipal then .prohibited
    else if analysisDerogation w lab agreed then .generalInformation
    else .notification
  | .recovery =>
    if analysisDerogation w lab agreed then .generalInformation
    else if !w.isGreen then .notification
    else if 20 < w.kg then .generalInformation
    else .noRequirement

/-- Art. 4(1) and (3): outside the analysis derogation, disposal always needs notification and
    consent, or is prohibited. -/
theorem disposal_needs_consent (w : Waste) (lab agreed : Bool)
    (h : analysisDerogation w lab agreed = false) :
    2 ≤ (intraUnionProcedure w .disposal lab agreed).rank := by
  cases hm : w.mixedMunicipal <;> simp [intraUnionProcedure, hm, h, Procedure.rank]

/-- Art. 4(3): disposal of mixed municipal waste is prohibited, even for analysis. -/
theorem mixedMunicipal_disposal_prohibited (w : Waste) (lab agreed : Bool)
    (h : w.mixedMunicipal = true) : intraUnionProcedure w .disposal lab agreed = .prohibited := by
  simp [intraUnionProcedure, h]

/-- Art. 4(2)(d): hazardous waste for recovery needs notification, outside Art. 4(5). -/
theorem hazardous_recovery_notification (w : Waste) (lab agreed : Bool)
    (hh : w.hazardous = true) (h : analysisDerogation w lab agreed = false) :
    intraUnionProcedure w .recovery lab agreed = .notification := by
  simp [intraUnionProcedure, h, Waste.isGreen, hh]

/-- Art. 4(4): green waste for recovery is under Art. 18 above 20 kg and free of both
    procedures up to 20 kg. -/
theorem green_threshold (w : Waste) (lab agreed : Bool) (hg : w.isGreen = true)
    (h : analysisDerogation w lab agreed = false) :
    intraUnionProcedure w .recovery lab agreed =
      (if 20 < w.kg then .generalInformation else .noRequirement) := by
  simp [intraUnionProcedure, h, hg]

/-- Art. 4: green waste for recovery never needs notification. -/
theorem green_never_notified (w : Waste) (lab agreed : Bool) (hg : w.isGreen = true) :
    (intraUnionProcedure w .recovery lab agreed).rank ≤ 1 := by
  unfold intraUnionProcedure
  cases hd : analysisDerogation w lab agreed
  · by_cases hk : 20 < w.kg <;> simp [hg, hk, Procedure.rank]
  · simp [Procedure.rank]

/-! ## Notifiers and arrangers (Arts. 3(6), 3(7), 5(1), 18(2)) -/

/-- Art. 3(6)(a) and 3(7): the persons who may notify or arrange a shipment, in order. -/
inductive Person where
  | originalProducer
  | newProducer
  | collector
  | dealerOrBroker
  | holder
  deriving DecidableEq, Repr

/-- Art. 5(1), second subparagraph, and 18(2): new producers, collectors, dealers and brokers
    need a permit or registration under Chapter IV of Directive 2008/98/EC. -/
def Person.needsPermit : Person → Bool
  | .newProducer | .collector | .dealerOrBroker => true
  | _ => false

/-- Art. 5(1) and 18(2): whether the person may notify or arrange the shipment. -/
def mayNotify (p : Person) (permitted : Bool) : Bool := !p.needsPermit || permitted

/-- Art. 3(6)(a)(v): the waste holder is the notifier only where the persons in (i) to (iv) are
    all unknown or insolvent; otherwise the first available of them. -/
def designatedNotifier (available : Person → Bool) : Person :=
  ([Person.originalProducer, .newProducer, .collector, .dealerOrBroker].find? available).getD
    .holder

/-! ## Contract and financial guarantee (Arts. 6 and 7) -/

/-- Art. 6(1), (5) and 18(10), (14): a contract is required, or a declaration where both
    establishments are under the control of the same legal entity. -/
def contractRequirementMet (contract sameEntityDeclaration : Bool) : Bool :=
  contract || sameEntityDeclaration

/-- Art. 7(1)(c): storage costs are covered for 90 days. -/
def storageDays : Nat := 90

/-- Art. 7(1): the cost heads of the guarantee, in cents. -/
structure CoverCosts where
  /-- Art. 7(1)(a): transport. -/
  transport : Nat
  /-- Art. 7(1)(b): recovery or disposal, including interim operations. -/
  treatment : Nat
  /-- Art. 7(1)(c): storage, per day. -/
  storagePerDay : Nat
  deriving DecidableEq, Repr

/-- Art. 7(1): the guarantee covers all three heads; the sum is a floor for its amount. -/
def minimumCover (c : CoverCosts) : Nat :=
  c.transport + c.treatment + storageDays * c.storagePerDay

/-- Art. 7(1) and (4): whether an approved amount covers all three heads. -/
def guaranteeSufficient (amount : Nat) (c : CoverCosts) : Bool := decide (minimumCover c ≤ amount)

/-- Art. 7(1): higher costs never lower the required cover. -/
theorem minimumCover_mono (c d : CoverCosts) (h1 : c.transport ≤ d.transport)
    (h2 : c.treatment ≤ d.treatment) (h3 : c.storagePerDay ≤ d.storagePerDay) :
    minimumCover c ≤ minimumCover d := by
  unfold minimumCover storageDays
  have := Nat.mul_le_mul_left 90 h3
  omega

/-- Art. 7(3): the guarantee is effective at notification or, if the approving authority
    allows, at the latest at completion of the movement document (day numbers). -/
def guaranteeTimely (effective notifiedOn movementDocOn : Nat) (laterAllowed : Bool) : Bool :=
  decide (effective ≤ notifiedOn) || (laterAllowed && decide (effective ≤ movementDocOn))

/-- Art. 7(5) and (6): release on the certificate of Art. 16(6) or 15(5), or on the interim
    certificate of Art. 15(4) where the authorities so agree. -/
def guaranteeReleased (finalCertificate interimAgreed interimCertificate : Bool) : Bool :=
  finalCertificate || (interimAgreed && interimCertificate)

/-! ## Information requests (Art. 8) and pre-consented facilities (Art. 14(15)) -/

/-- Art. 8: the steps of the information procedure that carry a working-day limit. -/
inductive InfoStep where
  /-- Art. 8(2): request by the authority of dispatch. -/
  | dispatchRequest
  /-- Art. 8(3): reply of the notifier. -/
  | dispatchReply
  /-- Art. 8(4): further request by the authority of dispatch. -/
  | dispatchFurther
  /-- Art. 8(7): request by the authority of destination or transit. -/
  | otherRequest
  /-- Art. 8(8): reply of the notifier. -/
  | otherReply
  /-- Art. 8(9): further request by the authority of destination or transit. -/
  | otherFurther
  deriving DecidableEq, Repr

/-- Art. 8(2) to (4), (7) to (9) and Art. 14(15): working days for each step; 10 and 7, or 5
    and 3 for a pre-consented facility. -/
def InfoStep.workingDays (preConsented : Bool) : InfoStep → Nat
  | .dispatchRequest | .dispatchReply | .otherRequest | .otherReply =>
    if preConsented then 5 else 10
  | .dispatchFurther | .otherFurther => if preConsented then 3 else 7

/-- Art. 8 and 14(15): the last day (day number) of a step starting on `start`. -/
def InfoStep.deadline (hol : List Date) (start : Date) (preConsented : Bool) (s : InfoStep) :
    Nat :=
  addWorkingDays hol start.toDays (s.workingDays preConsented)

/-- Art. 8(4) and (9): at most two further requests. -/
def maxFurtherRequests : Nat := 2

/-- Art. 8(5), (6) and (10): decisions on validity within seven working days. -/
def validityDecisionWorkingDays : Nat := 7

/-- Art. 8(11): satisfaction of the authorities of destination and transit within three working
    days. -/
def satisfactionWorkingDays : Nat := 3

/-- Art. 8(13): reasoned explanation on request after 30 working days of inaction. -/
def inactionWorkingDays : Nat := 30

/-- Art. 14(15): the shortened periods never exceed the normal ones. -/
theorem preConsent_shorter (s : InfoStep) : s.workingDays true ≤ s.workingDays false := by
  cases s <;> decide

/-- Art. 14(15): a deadline for a pre-consented facility never falls later. -/
theorem preConsent_deadline_le (hol : List Date) (start : Date) (s : InfoStep) :
    s.deadline hol start true ≤ s.deadline hol start false :=
  addWorkingDays_mono hol _ (preConsent_shorter s)

/-! ## Consent (Arts. 9 and 14) -/

/-- Art. 9(1): the competent authorities concerned. -/
inductive Authority where
  | dispatch
  | destination
  | transit
  deriving DecidableEq, Repr

/-- Art. 9(1) and 10(1): the last day (day number) for a decision, 30 days after the notifier
    was informed under Art. 8(12). -/
def decisionDeadline (hol : List Date) (informed : Date) : Nat :=
  periodEnd hol informed (.days 30)

/-- Art. 14(14) and (16): for a pre-consented facility, seven working days, or at most 30 days
    where an authority has decided that more time is needed. -/
def preConsentedDecisionDeadline (hol : List Date) (informed : Date) (moreTime : Bool) : Nat :=
  if moreTime then decisionDeadline hol informed else addWorkingDays hol informed.toDays 7

/-- Art. 9(1): the decision period lasts at least 30 calendar days. -/
theorem decisionDeadline_ge (hol : List Date) (informed : Date) :
    informed.toDays + 30 ≤ decisionDeadline hol informed :=
  days_le_periodEnd hol informed 30

/-- Art. 9(1), fourth subparagraph: tacit consent may be assumed only for an authority of
    transit, once the 30-day limit (`deadline`) has passed without an objection lodged within
    it. -/
def tacitConsent (a : Authority) (objectedOn : Option Nat) (deadline today : Nat) : Bool :=
  a == .transit && decide (deadline < today) &&
    (match objectedOn with
     | none => true
     | some o => decide (deadline < o))

/-- Art. 9(1): the authorities of dispatch and destination never consent tacitly. -/
theorem no_tacit_dispatch_destination (o : Option Nat) (dl t : Nat) :
    tacitConsent .dispatch o dl t = false ∧ tacitConsent .destination o dl t = false := by
  simp [tacitConsent]

/-- Art. 9(1): an objection lodged within the time limit excludes tacit consent. -/
theorem objection_blocks_tacit (o dl t : Nat) (h : o ≤ dl) :
    tacitConsent .transit (some o) dl t = false := by
  simp [tacitConsent]
  omega

/-- Art. 9(4) and 14(12): maximum validity in months, 12, or 36 for a general notification to a
    pre-consented facility. -/
def maxValidityMonths (generalToPreConsented : Bool) : Nat :=
  if generalToPreConsented then 36 else 12

/-- Art. 9(4): a written consent expires on the earliest end date indicated by the authorities
    (day numbers), and at most `maxValidityMonths` after `consented`. -/
def consentExpiry (consented : Date) (indicated : List Nat) (generalToPreConsented : Bool) :
    Nat :=
  indicated.foldr min (consented.addMonths (maxValidityMonths generalToPreConsented)).toDays

/-- Helper for Art. 9(4): a `foldr min` never exceeds its initial value. -/
theorem foldr_min_le_init (l : List Nat) (c : Nat) : l.foldr min c ≤ c := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons x xs ih => exact Nat.le_trans (Nat.min_le_right _ _) ih

/-- Helper for Art. 9(4): a `foldr min` never exceeds any element. -/
theorem foldr_min_le_mem {l : List Nat} {x : Nat} (c : Nat) (h : x ∈ l) : l.foldr min c ≤ x := by
  induction l with
  | nil => cases h
  | cons y ys ih =>
    cases h with
    | head => exact Nat.min_le_left _ _
    | tail _ h' => exact Nat.le_trans (Nat.min_le_right _ _) (ih h')

/-- Art. 9(4): the consent never lasts beyond the maximum validity. -/
theorem consentExpiry_le_max (c : Date) (l : List Nat) (g : Bool) :
    consentExpiry c l g ≤ (c.addMonths (maxValidityMonths g)).toDays :=
  foldr_min_le_init _ _

/-- Art. 9(4): the consent expires no later than any end date indicated by an authority. -/
theorem consentExpiry_le_indicated (c : Date) {l : List Nat} {x : Nat} (g : Bool) (h : x ∈ l) :
    consentExpiry c l g ≤ x :=
  foldr_min_le_mem _ h

/-- Art. 9(5) and 16(2): the facts of a planned shipment (dates as `Date`, expiry as a day
    number). -/
structure ShipmentPlan where
  /-- Written consent of all authorities, or tacit consent of the authorities of transit. -/
  allConsents : Bool
  /-- Day on which the completed movement document was submitted (Art. 16(2)). -/
  movementDocSubmitted : Date
  /-- Start of the shipment. -/
  start : Date
  /-- Receipt by the facility. -/
  receipt : Date
  /-- Last day of validity of the consents (Art. 9(4)). -/
  expiry : Nat
  deriving DecidableEq, Repr

/-- Art. 16(2) and 18(5): the document is submitted at least two working days before the start. -/
def submittedInTime (hol : List Date) (submitted start : Date) : Bool :=
  decide (addWorkingDays hol submitted.toDays 2 ≤ start.toDays)

/-- Art. 9(5): the shipment takes place after Art. 16(2) is met, within the validity, and the
    waste is received before the end of the validity. -/
def mayShip (hol : List Date) (p : ShipmentPlan) : Bool :=
  p.allConsents && submittedInTime hol p.movementDocSubmitted p.start &&
    decide (p.start.toDays ≤ p.receipt.toDays) && decide (p.receipt.toDays ≤ p.expiry)

/-- Art. 9(5): no shipment without all consents. -/
theorem mayShip_needs_consents (hol : List Date) (p : ShipmentPlan) (h : p.allConsents = false) :
    mayShip hol p = false := by
  simp [mayShip, h]

/-- Art. 9(6): recovery or disposal is completed at the latest one year after receipt. -/
def completionDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.years 1)

/-- Art. 15(3), 16(5), 18(8) and 44(2)(i): confirmation of receipt within two working days, or
    three for exports to OECD Decision countries. -/
def confirmationDeadline (hol : List Date) (receipt : Date) (oecdExport : Bool) : Nat :=
  addWorkingDays hol receipt.toDays (if oecdExport then 3 else 2)

/-- Art. 15(4), 16(6) and 18(9): the certificate is due 30 days after completion and in any case
    one year after receipt, whichever comes first. -/
def certificateDeadline (hol : List Date) (receipt completion : Date) : Nat :=
  min (periodEnd hol completion (.days 30)) (periodEnd hol receipt (.years 1))

/-- Art. 16(6): the certificate is never due later than one year after receipt. -/
theorem certificate_within_year (hol : List Date) (r c : Date) :
    certificateDeadline hol r c ≤ completionDeadline hol r :=
  Nat.min_le_right _ _

/-- Art. 17(2): the authorities tell the notifier within five working days whether an essential
    change needs a new notification. -/
def changeReplyDeadline (hol : List Date) (informed : Date) : Nat :=
  addWorkingDays hol informed.toDays 5

/-- Art. 17(1) to (3): a new notification is required after an essential change unless all
    authorities consider it unnecessary, and always where new authorities are involved. -/
def newNotificationRequired (essential allWaive newAuthorities : Bool) : Bool :=
  essential && (newAuthorities || !allWaive)

/-- Art. 9(7): grounds on which consent shall be withdrawn. -/
inductive WithdrawalGround where
  | notifierRequest
  /-- (a) -/
  | compositionNotAsNotified
  /-- (b) -/
  | conditionsNotRespected
  /-- (c) -/
  | notPerPermit
  /-- (d) -/
  | notPerDocuments
  /-- (e) -/
  | guaranteeTerminated
  /-- (f) -/
  | contractTerminated
  deriving DecidableEq, Repr

/-- Art. 9(7): every ground obliges the authority to withdraw ("shall withdraw"). -/
def WithdrawalGround.mandatory (_ : WithdrawalGround) : Bool := true

/-! ## Disposal conditions (Art. 11) -/

/-- Art. 11(1) and (2): the facts relevant to consent to a shipment for disposal. -/
structure DisposalCase where
  /-- (a)(i): not recoverable feasibly and viably, or disposal legally required. -/
  notRecoverable : Bool
  /-- (a)(ii): no feasible and viable disposal in the country of generation. -/
  noDomesticDisposal : Bool
  /-- (a)(iii): waste hierarchy, proximity, self-sufficiency, sound management. -/
  hierarchyRespected : Bool
  /-- (b): no information of a conviction in the last five years. -/
  noConviction : Bool
  /-- (c): no information of repeated failures under Arts. 15 and 16 in five years. -/
  noRepeatedFailures : Bool
  /-- (d): no Basel import prohibition by the Member State of destination. -/
  noBaselBan : Bool
  /-- (e): national legislation respected. -/
  nationalLawRespected : Bool
  /-- (f): international conventions respected. -/
  conventionsRespected : Bool
  /-- (g): binding standards and, for Directive 2010/75 facilities, BAT. -/
  standardsRespected : Bool
  /-- (h): not mixed municipal waste. -/
  notMixedMunicipal : Bool
  /-- Art. 11(2): small annual quantity making a new domestic facility not viable. -/
  smallQuantity : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1) to (3): whether an authority may consent to a shipment for disposal. -/
def mayConsentToDisposal (a : Authority) (c : DisposalCase) : Bool :=
  match a with
  | .transit =>
    c.noConviction && c.noRepeatedFailures && c.nationalLawRespected && c.conventionsRespected
  | _ =>
    c.notRecoverable && (c.smallQuantity || (c.noDomesticDisposal && c.hierarchyRespected)) &&
      c.noConviction && c.noRepeatedFailures && c.noBaselBan && c.nationalLawRespected &&
      c.conventionsRespected && c.standardsRespected && c.notMixedMunicipal

/-- Art. 11(3): the conditions for transit authorities are a subset of the others. -/
theorem disposal_transit_weaker (a : Authority) (c : DisposalCase)
    (h : mayConsentToDisposal a c = true) : mayConsentToDisposal .transit c = true := by
  cases a <;> simp_all [mayConsentToDisposal]

/-- Art. 11(1)(h): no consent of dispatch or destination to disposal of mixed municipal waste. -/
theorem disposal_mixedMunicipal (a : Authority) (c : DisposalCase) (ha : a ≠ .transit)
    (h : c.notMixedMunicipal = false) : mayConsentToDisposal a c = false := by
  cases a <;> simp_all [mayConsentToDisposal]

/-- Art. 11(2): the small-quantity derogation does not lift condition (a)(i). -/
theorem smallQuantity_keeps_a_i (c : DisposalCase) (h : c.notRecoverable = false) :
    mayConsentToDisposal .dispatch c = false := by
  simp [mayConsentToDisposal, h]

/-! ## Objections to recovery (Art. 12) -/

/-- Art. 12(1): the grounds of objection to a shipment for recovery, points (a) to (k). -/
inductive ObjectionGround where
  /-- (a) -/
  | wasteFrameworkDirective
  /-- (b) -/
  | wastePlans
  /-- (c) -/
  | nationalLaw
  /-- (d) -/
  | dispatchRecoveryStandards
  /-- (e) -/
  | networkProtection
  /-- (f) -/
  | conviction
  /-- (g) -/
  | repeatedFailures
  /-- (h) -/
  | conventions
  /-- (i) -/
  | uneconomicRecovery
  /-- (j) -/
  | disguisedDisposal
  /-- (k) -/
  | standardsOrBAT
  deriving DecidableEq, Repr

/-- Art. 12(1): all eleven grounds. -/
def allGrounds : List ObjectionGround :=
  [.wasteFrameworkDirective, .wastePlans, .nationalLaw, .dispatchRecoveryStandards,
   .networkProtection, .conviction, .repeatedFailures, .conventions, .uneconomicRecovery,
   .disguisedDisposal, .standardsOrBAT]

/-- Art. 12(1) and (2): which grounds an authority may invoke; transit only (c), (f), (g), (h). -/
def mayObject : Authority → ObjectionGround → Bool
  | .transit, .nationalLaw | .transit, .conviction | .transit, .repeatedFailures
  | .transit, .conventions => true
  | .transit, _ => false
  | _, _ => true

/-- Art. 12(2): the authorities of transit have exactly four grounds. -/
theorem transit_grounds :
    (allGrounds.filter (mayObject .transit)).length = 4 ∧ allGrounds.length = 11 := by
  decide

/-- Art. 12(5): objections on grounds (d) and (e) are reported to the Commission. -/
def ObjectionGround.reported : ObjectionGround → Bool
  | .dispatchRecoveryStandards | .networkProtection => true
  | _ => false

/-- Art. 12(1)(d)(i) to (iii): ground (d) is unavailable where corresponding Union legislation
    is implemented at least as stringently, where the conditions at destination are equivalent,
    or where the national legislation was not notified under Directive 2015/1535 when required. -/
def groundDAvailable (unionRulesImplemented equivalentConditions notNotifiedTRIS : Bool) : Bool :=
  !(unionRulesImplemented || equivalentConditions || notNotifiedTRIS)

/-- Art. 12(1)(e): ground (e) concerns only recovery other than recycling and preparing for
    re-use. -/
def groundEAvailable (recyclingOrReuse : Bool) : Bool := !recyclingOrReuse

/-- Art. 12(4): the notification ceases to be valid if the problems are not resolved within the
    30-day limit. -/
def notificationLapses (objected resolvedInTime : Bool) : Bool := objected && !resolvedInTime

/-- Art. 13(1): a general notification requires similar waste, the same consignee and facility,
    the same transit countries, routing and starting location. -/
def generalNotificationAllowed (similar sameConsigneeAndFacility sameRouting : Bool) : Bool :=
  similar && sameConsigneeAndFacility && sameRouting

/-! ## Pre-consented recovery facilities (Art. 14) -/

/-- Art. 14(1): facilities carrying out only R13 may not request pre-consent. -/
def preConsentEligible (onlyR13 : Bool) : Bool := !onlyR13

/-- Art. 14(5): decision within 55 days of receipt of a complete request. -/
def preConsentDecisionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 55)

/-- Art. 14(6) and (7): with all the information, the authority approves, unless it refuses
    because it is not satisfied as to the waste hierarchy or BAT. -/
def preConsentApproved (complete satisfied refuses : Bool) : Bool :=
  complete && (satisfied || !refuses)

/-- Art. 14(6): a complete request with which the authority is satisfied must be approved. -/
theorem preConsent_mandatory (r : Bool) : preConsentApproved true true r = true := by
  cases r <;> rfl

/-- Art. 14(9): pre-consent valid 10 years (120 months) unless the decision states otherwise. -/
def preConsentValidUntil (issued : Date) (statedMonths : Option Nat) : Date :=
  issued.addMonths (statedMonths.getD 120)

/-! ## Retention and take-back (Arts. 20, 22, 24, 25) -/

/-- Art. 20(1) to (3): documents kept for at least five years from the certificate or from
    completion of take-back. -/
def retentionUntil (from_ : Date) : Date := from_.addMonths 60

/-- Art. 22(2), 25(5) and 25(8): take-back within 90 days (shipment not completed as intended),
    30 days (illegal shipment), or another agreed period, after the authority becomes aware. -/
def takeBackDeadline (hol : List Date) (aware : Date) (illegal : Bool) (agreed : Option Nat) :
    Nat :=
  periodEnd hol aware (.days (agreed.getD (if illegal then 30 else 90)))

/-- Art. 22(3), second subparagraph: no take-back of waste irreversibly mixed before an authority
    became aware. -/
def takeBackRequired (alternativeAgreed irreversiblyMixed : Bool) : Bool :=
  !alternativeAgreed && !irreversiblyMixed

/-- Art. 25(2): who takes back the waste of an illegal shipment imputable to the notifier. -/
inductive TakeBackParty where
  /-- (a): the notifier (or a person deemed under 25(6) or (7)). -/
  | notifier
  /-- (b): a person deemed to be the notifier under Art. 3(6), where none was submitted. -/
  | deemedNotifier
  /-- (c): the competent authority of dispatch. -/
  | authorityOfDispatch
  deriving DecidableEq, Repr

/-- Art. 25(2): the notifier if a notification was submitted; otherwise the person deemed to be
    the notifier; if impracticable, the authority of dispatch (C-221/24 on the old Art. 24(2)). -/
def illegalTakeBackParty (notified notifierPracticable deemedPracticable : Bool) : TakeBackParty :=
  if notified then (if notifierPracticable then .notifier else .authorityOfDispatch)
  else if deemedPracticable then .deemedNotifier else .authorityOfDispatch

/-- Art. 25(2)(c): the authority of dispatch is the last resort. -/
theorem authority_last_resort (n : Bool) :
    illegalTakeBackParty n false false = .authorityOfDispatch := by
  cases n <;> rfl

/-- Art. 25(3): alternative recovery or disposal needs the agreement of all; for an export or
    import, only where take-back is impracticable. -/
def alternativeArrangementAllowed (allAgree exportOrImport takeBackPracticable : Bool) : Bool :=
  allAgree && (!exportOrImport || !takeBackPracticable)

/-- Art. 25(3): for an export with practicable take-back, no alternative arrangement. -/
theorem export_takeBack_first (a : Bool) : alternativeArrangementAllowed a true true = false := by
  cases a <;> rfl

/-- Art. 24(1): the order in which take-back costs are charged. -/
inductive CostBearer where
  /-- (a) -/
  | initialNotifier
  /-- (b): deemed under Art. 22(11) or (12). -/
  | deemedNotifier
  /-- (c) -/
  | otherPersons
  /-- (d) -/
  | authorityOfDispatch
  /-- (e) -/
  | asAgreed
  deriving DecidableEq, Repr

/-- Art. 24(1): the first practicable bearer; "as otherwise agreed" as last resort. -/
def costBearer (practicable : CostBearer → Bool) : CostBearer :=
  ([CostBearer.initialNotifier, .deemedNotifier, .otherPersons, .authorityOfDispatch].find?
    practicable).getD .asAgreed

/-- Art. 24(2): costs left after using the guarantee, before charging anyone else than the
    initial notifier (cents). -/
def costsAfterGuarantee (costs cover : Nat) : Nat := costs - cover

/-- Art. 24(2): the guarantee never increases the costs charged to others. -/
theorem costsAfterGuarantee_le (costs cover : Nat) : costsAfterGuarantee costs cover ≤ costs :=
  Nat.sub_le _ _

/-- Art. 24(1)(a): a practicable initial notifier always bears the costs. -/
theorem initialNotifier_first (p : CostBearer → Bool) (h : p .initialNotifier = true) :
    costBearer p = .initialNotifier := by
  simp [costBearer, List.find?, h]

/-! ## Electronic exchange (Art. 27) -/

/-- Art. 27(1) and 86(2): information and documents are submitted and exchanged electronically
    from 21 May 2026. -/
def electronicExchangeRequired (d : Date) : Bool := decide (applicationDate ≤ d)

/-! ## Transit outside the Union and exports (Arts. 34 to 45) -/

/-- Art. 35(2)(b): with transit through OECD Decision countries, the shipment may start 30 days
    after the notifier was informed under Art. 8(12). -/
def oecdTransitEarliestStart (informed : Date) : Nat := informed.toDays + 30

/-- Art. 34(b), 38(2)(f) and 44(6)(a): 60 days for a Basel transit authority outside the Union
    from its acknowledgement of receipt. -/
def outsideTransitDays : Nat := 60

/-- Art. 38(2)(g) and 44(6)(b): the authority of dispatch decides not earlier than 61 days after
    the acknowledgement, unless it has the written consent of the others. -/
def dispatchMayDecide (ack today : Date) (allWritten : Bool) : Bool :=
  allWritten || decide (ack.toDays + 61 ≤ today.toDays)

/-- Art. 38(3)(e): 42 days after exit without information on receipt, the authority of dispatch
    informs the authority of destination. -/
def exitFollowUpDay (exit : Date) : Nat := exit.toDays + 42

/-- Art. 37, 39, 40 and 44: the country of destination of an export. -/
structure Country where
  /-- The OECD Decision applies to it. -/
  oecdDecision : Bool
  /-- EFTA country. -/
  efta : Bool
  /-- Party to the Basel Convention. -/
  baselParty : Bool
  /-- Switzerland (Art. 44(2)(f)). -/
  switzerland : Bool
  deriving DecidableEq, Repr

/-- Arts. 37 to 45: the facts of an export other than the waste and the country. -/
structure ExportContext where
  /-- Art. 37(3)(a), 39(1)(j): the country prohibits the import. -/
  importProhibited : Bool
  /-- Art. 37(3)(b): the conditions of Art. 11(1) are fulfilled. -/
  art11Fulfilled : Bool
  /-- Art. 37(3)(c), 39(1)(k): reason to believe the waste will not be soundly managed. -/
  esmDoubt : Bool
  /-- Art. 39(1)(c): listed in Annex V, Part 2. -/
  annexVPart2 : Bool
  /-- Art. 39(1)(i): notified as hazardous by the country of destination. -/
  notifiedHazardous : Bool
  /-- Art. 39(3): specific waste excluded from the prohibition by the Member State. -/
  excluded39_3 : Bool
  /-- Art. 40(2): the country and the waste are on the Art. 41 list. -/
  onArt41List : Bool
  /-- Art. 40(2)(a): facility licensed for that recovery. -/
  licensedFacility : Bool
  /-- Art. 40(2)(b): interim operation with a subsequent operation outside listed countries. -/
  interimOutsideList : Bool
  /-- Art. 40(3)(a): the country asked for notification of Basel Annex IX waste. -/
  countryRequiresNotification : Bool
  /-- Art. 44(2)(b): Annex IIIA mixture for an interim operation with a later operation in a
      non-OECD Decision country. -/
  interimThenNonOECD : Bool
  /-- Art. 44(2)(h) and 45(6): a delegated act prohibits the export to that country. -/
  prohibited45_6 : Bool
  /-- Art. 4(5), 44(2)(d): experimental treatment trial. -/
  trial : Bool
  /-- Art. 4(5), 44(2)(e): laboratory analysis. -/
  lab : Bool
  /-- Art. 37(4), 39(2): waste subject to a take-back obligation under Art. 22 or 25. -/
  takeBack : Bool
  deriving DecidableEq, Repr

/-- Art. 39(1)(a) to (c), (e) to (i), with the exclusion of 39(3). -/
def exportHazardous (w : Waste) (x : ExportContext) : Bool :=
  (w.hazardous && !x.excluded39_3) || w.mixedMunicipal || x.annexVPart2 || w.contaminated ||
    w.pops || x.notifiedHazardous

/-- Arts. 37 to 44 and 85(2): the procedure for an export on day `d`; `none` where Regulation
    1013/2006 still governs (before 21 May 2026, and for non-hazardous waste to non-OECD Decision
    countries until 21 May 2027). -/
def exportProcedure (w : Waste) (t : Treatment) (c : Country) (x : ExportContext) (d : Date) :
    Option Procedure :=
  if d < applicationDate then none
  else if x.takeBack then some .notification
  else match t with
  | .disposal =>
    if c.efta && c.baselParty && !x.importProhibited && x.art11Fulfilled && !x.esmDoubt then
      some .notification
    else some .prohibited
  | .recovery =>
    if c.oecdDecision then
      if x.prohibited45_6 then some .prohibited
      else if w.mixedMunicipal then
        (if c.switzerland then some .notification else some .prohibited)
      else if x.lab then
        (if w.kg ≤ 25 then some .generalInformation else some .notification)
      else if w.plasticB3011 || w.listing == .annexIIIB || x.trial ||
          (w.listing == .annexIIIA && x.interimThenNonOECD) then some .notification
      else some (intraUnionProcedure w .recovery false false)
    else
      if exportHazardous w x || x.importProhibited || x.esmDoubt then some .prohibited
      else if w.plasticB3011 then
        (if d < plasticBanDate then some .notification else some .prohibited)
      else if d < nonOECDListDate then none
      else if x.onArt41List && x.licensedFacility && !x.interimOutsideList then
        (if w.baselAnnexIX && !x.countryRequiresNotification then some .generalInformation
         else some .notification)
      else some .prohibited

/-- Helper for Arts. 37 to 44: a day on or after a date is not before it. -/
theorem not_lt_of_le' {a d : Date} (h : a ≤ d) : ¬ d < a := fun h' =>
  absurd (show d.toDays < a.toDays from h') (Nat.not_lt.mpr h)

/-- Art. 37(1): export for disposal outside EFTA is prohibited. -/
theorem export_disposal_prohibited (w : Waste) (c : Country) (x : ExportContext) (d : Date)
    (hd : applicationDate ≤ d) (hc : c.efta = false) (hx : x.takeBack = false) :
    exportProcedure w .disposal c x d = some .prohibited := by
  unfold exportProcedure
  simp only [(not_lt_of_le' hd), ↓reduceIte]
  simp [hc, hx]

/-- Art. 39(1)(a), (b): export of hazardous waste for recovery to a non-OECD Decision country is
    prohibited. -/
theorem export_hazardous_nonOECD (w : Waste) (c : Country) (x : ExportContext) (d : Date)
    (hd : applicationDate ≤ d) (hc : c.oecdDecision = false) (hx : x.takeBack = false)
    (hh : w.hazardous = true) (he : x.excluded39_3 = false) :
    exportProcedure w .recovery c x d = some .prohibited := by
  unfold exportProcedure
  simp only [(not_lt_of_le' hd), ↓reduceIte]
  simp [hc, hx, exportHazardous, hh, he]

/-- Art. 40(1) and (2): from 21 May 2027 non-hazardous waste goes to a non-OECD Decision country
    only if that country and waste are on the Art. 41 list. -/
theorem export_green_needs_list (w : Waste) (c : Country) (x : ExportContext) (d : Date)
    (hd : nonOECDListDate ≤ d) (hc : c.oecdDecision = false) (hx : x.takeBack = false)
    (hl : x.onArt41List = false) :
    exportProcedure w .recovery c x d = some .prohibited := by
  have h1 : applicationDate ≤ d := Nat.le_trans (by decide) hd
  have h2 : plasticBanDate ≤ d := Nat.le_trans (by decide) hd
  unfold exportProcedure
  simp only [(not_lt_of_le' h1), ↓reduceIte]
  simp only [hx, hc, hl]
  by_cases hz : exportHazardous w x || x.importProhibited || x.esmDoubt
  · simp [hz]
  · simp only [hz]
    by_cases hp : w.plasticB3011 = true
    · simp [hp, not_lt_of_le' h2]
    · simp [hp, not_lt_of_le' hd]

/-- Art. 44(2)(f), as replaced by Regulation 2026/1703: mixed municipal waste goes to an OECD
    Decision country only if it is Switzerland. -/
theorem export_mixedMunicipal_oecd (w : Waste) (c : Country) (x : ExportContext) (d : Date)
    (hd : applicationDate ≤ d) (hc : c.oecdDecision = true) (hx : x.takeBack = false)
    (h45 : x.prohibited45_6 = false) (hm : w.mixedMunicipal = true) :
    exportProcedure w .recovery c x d =
      (if c.switzerland then some .notification else some .prohibited) := by
  unfold exportProcedure
  simp only [(not_lt_of_le' hd), ↓reduceIte]
  simp [hc, hx, h45, hm]

/-- Art. 37(4) and 39(2): take-back waste is never caught by the export prohibitions. -/
theorem takeBack_not_prohibited (w : Waste) (t : Treatment) (c : Country) (x : ExportContext)
    (d : Date) (hd : applicationDate ≤ d) (hx : x.takeBack = true) :
    exportProcedure w t c x d = some .notification := by
  unfold exportProcedure
  simp only [(not_lt_of_le' hd), ↓reduceIte]
  simp [hx]

/-- Art. 41(3): the list of countries is adopted by 21 November 2026. -/
def listAdoptionDeadline : Date := ⟨2026, 11, 21⟩

/-- Art. 41(3): requests for the first list are submitted by 21 February 2025. -/
def listRequestDeadline : Date := ⟨2025, 2, 21⟩

/-- Art. 41(3): the Commission contacts the countries by 21 August 2024. -/
def listContactDeadline : Date := ⟨2024, 8, 21⟩

/-- Art. 41(4): the list is updated at least every two years. -/
def listUpdateMonths : Nat := 24

/-- Art. 41(6): the country's views are due within two months, extendable by two months on a
    reasoned request. -/
def viewsDeadline (invitation : Date) (extended : Bool) : Date :=
  invitation.addMonths (if extended then 4 else 2)

/-- Art. 41(7): the country is removed if it does not reply in time or the evidence is
    insufficient. -/
def removeFromList (repliedInTime evidenceSufficient : Bool) : Bool :=
  !(repliedInTime && evidenceSufficient)

/-- Art. 45(2): the country concerned provides information within 60 days of the Commission's
    request. -/
def monitoringReplyDays : Nat := 60

end EuLaw.Environment.WasteShipments
