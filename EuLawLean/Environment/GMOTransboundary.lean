import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EC) No 1946/2003 on transboundary movements of genetically modified organisms

Source: Regulation (EC) No 1946/2003 of the European Parliament and of the Council of
15 July 2003, original text 32003R1946 (CELLAR,
<http://publications.europa.eu/resource/celex/32003R1946>), ELI
<http://data.europa.eu/eli/reg/2003/1946/oj>, OJ L 287, 5.11.2003, p. 1. CELLAR records no
amending act and no corrigendum, so the original text is the text in force. The Regulation
implements the Cartagena Protocol on Biosafety (the Protocol) for the Community. CELLAR links no
judgment of the Court of Justice to the act; none is cited.

Checked figures and rules:
* Art. 1: objectives (notification and information system, coherent implementation of the
  Protocol, precautionary principle); not operative, recorded only in this docstring.
* Art. 2(1): the Regulation applies to transboundary movements of all GMOs that may have adverse
  effects on biodiversity, taking into account risks to human health; Art. 2(2): pharmaceuticals
  for humans addressed by other relevant international agreements or organisations are excluded.
* Art. 3(2): a GMO within the meaning of Directive 2001/18/EC, excluding organisms obtained
  through the techniques listed in Annex IB to that Directive; Art. 3(14): a transboundary
  movement is intentional or unintentional, between Parties or non-Parties, excluding
  intentional movements between Parties within the Community.
* Art. 4: before the first intentional transboundary movement of a GMO intended for deliberate
  release, the exporter ensures written notification to the competent authority of the Party or
  non-Party of import, with at least the 15 items of Annex I.
* Art. 5(1): failure to acknowledge or decide is not consent; no first intentional movement
  without prior written express consent. Art. 5(2): no decision within 270 days from receipt of
  the notification (days spent waiting for additional information not counted) obliges the
  exporter to send a written reminder with a 60-day deadline from receipt of the reminder, with
  copies to the Secretariat, the Member State of export and the Commission. Art. 5(3): the
  procedures of Arts. 9 and 10 of the Protocol must have been followed. Art. 5(4): paragraphs 1
  to 3 do not apply to simplified procedures and agreements under Arts. 13 and 14 of the
  Protocol.
* Art. 6: records kept for at least five years, copies to the Member State of export and the
  Commission.
* Art. 7: review may be requested on a change in circumstances or new information; no response
  within 90 days obliges a written reminder.
* Art. 8: Section 1 does not apply to GMOs declared not likely to have adverse effects by the
  COP-MOP (8(1)), to GMOs for direct use as food or feed or for processing (8(2)), or where the
  Party of import exempted such imports in advance through the BCH and adequate measures apply
  (8(3)).
* Art. 9: the Commission or the deciding Member State informs the BCH of final decisions on a
  GMO that may be moved for direct use as food or feed or for processing within 15 days of
  adoption, with at least the 11 items of Annex II; Part B deliberate release decisions are
  excluded under the second subparagraph of 9(1).
* Art. 10: the exporter respects import decisions (10(1)); first exports to a developing country
  or economy in transition that declared under Art. 11(6) of the Protocol wait for that procedure
  (10(2)); silence is neither consent nor refusal, and export needs Community authorisation or
  the express agreement of the third country (10(3)).
* Art. 11: Section 1 does not apply to contained use undertaken in accordance with the standards
  of the Party or non-Party of import.
* Art. 12: accompanying documentation by intended use (12(1) to (4)); the unique identification
  code is not required for mixtures for direct use as food or feed or for processing (12(2),
  second subparagraph).
* Art. 13: transit notification to Parties that regulate transit and informed the BCH.
* Art. 14: prevention; on an occurrence likely to cause significant adverse effects, informing
  the public, the Commission, all other Member States, affected States, the BCH and, where
  appropriate, international organisations, and consulting affected States, without delay, with
  the 5 items of Annex III.
* Art. 15(1)(e): Member State decisions on contained use in risk class 3 or 4 of GMOs likely to
  be moved, on Part B releases and on imports are reported within 15 days of adoption.
* Art. 16(3): four items may never be kept confidential.
* Art. 17(2): one focal point and one or more competent authorities per Member State.
* Art. 18: penalties effective, proportionate and dissuasive, notified by 5 November 2004.
* Art. 19(1): Member State reports at least every three years, unless otherwise determined under
  Art. 33 of the Protocol.
* Art. 20: entry into force on the 20th day following publication (5 November 2003), so
  25 November 2003; application from the later of that date and the Protocol's entry into force.

Differences from the figures given with the task: the Regulation contains no 90-day period for
acknowledging receipt of a notification (Art. 5(1) only says that failure to acknowledge is not
consent; the Protocol was not read in this run). The only 90-day period of the Regulation is
Art. 7(2), for responding to a request to review a decision. The 270-day figure is not a decision period imposed on the Party
of import but the trigger for the exporter's reminder (Art. 5(2)). Art. 14 sets no numeric
period ("without delay").

Assumptions:
* Day counts for the third-country periods of Arts. 5(2) and 7(2) start on the day of receipt
  (not counted) and run in calendar days (`Period.lastDay` of Regulation 1182/71), without the
  working-day extension of Art. 3(4) of that Regulation, since the holidays of the Party of
  import are not EU holidays.
* The 90 days of Art. 7(2) run from the receipt of the review request (the text does not say).
* The five years of Art. 6 run from receipt of the decision of the Party of import, the last
  record kept (the text sets no starting point).
* The 15 days of Arts. 9(1) and 15(1)(e) bind the Commission or a Member State and are computed
  under Regulation 1182/71 with the holidays of the institution concerned.
* Art. 4 and Section 1 apply only to GMOs intended for deliberate release (the wording of
  Art. 4); a contained-use movement outside the standards of the importer is therefore not
  brought within Art. 4 by Art. 11(1) read a contrario.
* Art. 5(4) disapplies paragraphs 1 to 3 of Art. 5 but not Art. 4: the notification is still
  required under a simplified procedure or agreement.
* A consent with conditions counts as express consent under Art. 5(1).
* In Art. 9(1), second subparagraph, "without a subsequent decision" qualifies the intended food,
  feed or processing use: a Part B decision is excluded unless the GMO is intended for that use
  in a third country without a further decision.
* Art. 12(4)(c): the names and addresses of the importer and exporter are required only "as
  appropriate", modelled as an input.

Qualitative duties (appropriate measures, effective penalties, the content of reports) are
Boolean inputs. Not modelled: Art. 1 (objectives), Art. 5(5) (facilitation by the Commission
and Member States), Art. 9(3) and (4) (requests and focal points without BCH access), Art. 15
other than 15(1)(e), Art. 16(1), (2) and (4), Art. 17(1) and (3), Art. 19(2).

Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Environment.GMOTransboundary

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 20: dates -/

/-- Art. 20(1): the Regulation was published in OJ L 287 of 5 November 2003. -/
def published : Date := ⟨2003, 11, 5⟩

/-- Art. 20(1): entry into force on the 20th day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 20(1): the 20th day following 5 November 2003 is 25 November 2003. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2003, 11, 25⟩ := by decide

/-- Art. 20(2): application from the entry into force of the Protocol (Art. 37(1) of the
    Protocol) or of this Regulation, whichever is later. The Protocol's date is an input. -/
def applicationDate (protocolInForce : Date) : Date :=
  if entryIntoForce ≤ protocolInForce then protocolInForce else entryIntoForce

/-- Art. 20(2): the Regulation never applies before its own entry into force. -/
theorem entryIntoForce_le_application (p : Date) : entryIntoForce ≤ applicationDate p := by
  unfold applicationDate
  split
  · assumption
  · show entryIntoForce.toDays ≤ entryIntoForce.toDays
    omega

/-- Art. 20(2): nor before the Protocol's entry into force. -/
theorem protocol_le_application (p : Date) : p ≤ applicationDate p := by
  unfold applicationDate
  split
  · show p.toDays ≤ p.toDays
    omega
  · next h =>
    show p.toDays ≤ entryIntoForce.toDays
    have : ¬ entryIntoForce.toDays ≤ p.toDays := h
    omega

/-! ## Arts. 2 and 3: scope and definitions -/

/-- Arts. 2 and 3(2): the facts about an organism that decide whether the Regulation applies. -/
structure Organism where
  /-- Art. 3(2), referring to Art. 2(2) of Directive 2001/18/EC: genetic material altered in a
      way that does not occur naturally by mating or natural recombination. -/
  geneticallyModified : Bool
  /-- Art. 3(2): obtained only through techniques listed in Annex IB to Directive 2001/18/EC. -/
  annexIBTechniqueOnly : Bool
  /-- Art. 2(1): may have adverse effects on the conservation and sustainable use of biological
      diversity, also taking into account risks to human health. -/
  mayHaveAdverseEffects : Bool
  /-- Art. 2(2): a pharmaceutical for humans. -/
  humanPharmaceutical : Bool
  /-- Art. 2(2): addressed by other relevant international agreements or organisations. -/
  addressedElsewhere : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): a GMO, excluding organisms obtained through Annex IB techniques. -/
def Organism.isGMO (o : Organism) : Bool :=
  o.geneticallyModified && !o.annexIBTechniqueOnly

/-- Art. 2(2): the exclusion of pharmaceuticals for humans addressed elsewhere. -/
def Organism.pharmaExcluded (o : Organism) : Bool :=
  o.humanPharmaceutical && o.addressedElsewhere

/-- Art. 2(1) and (2): the organism falls within the scope of the Regulation. -/
def Organism.inScope (o : Organism) : Bool :=
  o.isGMO && o.mayHaveAdverseEffects && !o.pharmaExcluded

/-- Art. 2(2): an excluded human pharmaceutical is outside the scope. -/
theorem pharma_out_of_scope (o : Organism) (h : o.pharmaExcluded = true) :
    o.inScope = false := by
  simp [Organism.inScope, h]

/-- Art. 3(2): an organism obtained only by Annex IB techniques is not a GMO, so out of scope. -/
theorem annexIB_out_of_scope (o : Organism) (h : o.annexIBTechniqueOnly = true) :
    o.inScope = false := by
  simp [Organism.inScope, Organism.isGMO, h]

/-- Art. 2(2), counterexample to a blanket exclusion: a human pharmaceutical that no other
    international agreement or organisation addresses stays within the scope. -/
theorem pharma_not_addressed_in_scope :
    ({ geneticallyModified := true, annexIBTechniqueOnly := false,
       mayHaveAdverseEffects := true, humanPharmaceutical := true,
       addressedElsewhere := false } : Organism).inScope = true := by decide

/-- Arts. 3(15) and 3(16): a State or regional economic integration organisation, Party to the
    Protocol or not, inside the Community or not. -/
structure Territory where
  /-- Identifier of the territory. -/
  id : Nat
  /-- Art. 3(15): Party to the Protocol (otherwise a non-Party, Art. 3(16)). -/
  party : Bool
  /-- Whether the territory is a Member State within the Community. -/
  inCommunity : Bool
  deriving DecidableEq, Repr

/-- Art. 3(14): a movement of a GMO from one territory to another. -/
structure Movement where
  /-- Territory of origin. -/
  origin : Territory
  /-- Territory of destination. -/
  destination : Territory
  /-- Art. 3(14): intentional or unintentional. -/
  intentional : Bool
  deriving DecidableEq, Repr

/-- Art. 3(14): a transboundary movement, excluding intentional movements between Parties
    within the Community. -/
def Movement.isTransboundary (m : Movement) : Bool :=
  m.origin.id != m.destination.id &&
    !(m.intentional && m.origin.inCommunity && m.origin.party &&
      m.destination.inCommunity && m.destination.party)

/-- Art. 3(14): an intentional movement between two Member States that are Parties is not a
    transboundary movement. -/
theorem intraEU_intentional_excluded (m : Movement) (hi : m.intentional = true)
    (h1 : m.origin.inCommunity = true) (h2 : m.origin.party = true)
    (h3 : m.destination.inCommunity = true) (h4 : m.destination.party = true) :
    m.isTransboundary = false := by
  simp [Movement.isTransboundary, hi, h1, h2, h3, h4]

/-- Art. 3(14): the exclusion covers intentional movements only; an unintentional movement
    between two different Member States is a transboundary movement. -/
theorem intraEU_unintentional_included (m : Movement) (hi : m.intentional = false)
    (hd : m.origin.id ≠ m.destination.id) : m.isTransboundary = true := by
  simp [Movement.isTransboundary, hi, hd]

/-! ## Chapter II, Section 1: GMOs intended for deliberate release (Arts. 4 to 8) -/

/-- Arts. 4, 8, 11 and 12: the use for which the GMO is exported. -/
inductive IntendedUse where
  /-- Art. 4 and Art. 12(4): deliberate release into the environment. -/
  | deliberateRelease
  /-- Arts. 8(2), 9, 10 and 12(2): direct use as food or feed, or for processing. -/
  | foodFeedProcessing
  /-- Arts. 11 and 12(3): contained use (Art. 3(5)). -/
  | containedUse
  /-- Art. 12(4): any other GMO to which the Regulation applies. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 4, 5(4), 8 and 11: an intentional export of a GMO to a Party or non-Party of import. -/
structure Export where
  /-- The organism exported. -/
  gmo : Organism
  /-- Its intended use. -/
  use : IntendedUse
  /-- Art. 4: the first intentional transboundary movement of this GMO to this importer. -/
  first : Bool
  /-- Whether the country of import is a Party (Art. 3(15)) rather than a non-Party. -/
  importerIsParty : Bool
  /-- Art. 8(1): a COP-MOP decision identifies the GMO as not likely to have adverse effects. -/
  copMopNotLikelyAdverse : Bool
  /-- Art. 8(3): the Party of import exempted such imports in advance through the BCH. -/
  exemptedInAdvance : Bool
  /-- Art. 8(3): adequate measures ensure a safe intentional movement. -/
  adequateMeasures : Bool
  /-- Art. 5(4): covered by a simplified procedure or an agreement under Arts. 13 and 14 of
      the Protocol. -/
  simplifiedOrAgreement : Bool
  deriving DecidableEq, Repr

/-- Art. 8(3): the advance exemption by the Party of import with adequate measures. -/
def Export.art8_3Exempt (e : Export) : Bool :=
  e.importerIsParty && e.exemptedInAdvance && e.adequateMeasures

/-- Arts. 4, 8 and 11: Section 1 (the advance informed agreement) governs the export. -/
def Export.section1Applies (e : Export) : Bool :=
  e.gmo.inScope && e.use == .deliberateRelease && !e.copMopNotLikelyAdverse && !e.art8_3Exempt

/-- Art. 4: a written notification is required before this movement. -/
def Export.notificationRequired (e : Export) : Bool :=
  e.section1Applies && e.first

/-- Art. 8(2): Section 1 never applies to GMOs for direct use as food or feed or for
    processing. -/
theorem foodFeed_outside_section1 (e : Export) (h : e.use = .foodFeedProcessing) :
    e.section1Applies = false := by
  simp [Export.section1Applies, h]

/-- Art. 4: its wording reaches only GMOs intended for deliberate release, so a contained-use
    export needs no notification; Art. 11(1) confirms this for movements under the importer's
    standards. -/
theorem containedUse_outside_section1 (e : Export) (h : e.use = .containedUse) :
    e.section1Applies = false := by
  simp [Export.section1Applies, h]

/-- Art. 8(1): a GMO cleared by the COP-MOP needs no notification. -/
theorem copMop_no_notification (e : Export) (h : e.copMopNotLikelyAdverse = true) :
    e.notificationRequired = false := by
  simp [Export.notificationRequired, Export.section1Applies, h]

/-- Art. 4: only the first intentional movement is notified. -/
theorem later_movement_no_notification (e : Export) (h : e.first = false) :
    e.notificationRequired = false := by
  simp [Export.notificationRequired, h]

/-- Art. 5(1): the decision communicated by the Party or non-Party of import. -/
inductive Decision where
  /-- Prior written express consent, with or without conditions. -/
  | consent
  /-- Prohibition of the import. -/
  | refusal
  /-- Request for additional relevant information (Art. 5(2), second sentence). -/
  | moreInformation
  deriving DecidableEq, Repr

/-- Arts. 4 and 5: the state of the procedure with the country of import. -/
structure AIAStatus where
  /-- Art. 4: the written notification was made. -/
  notified : Bool
  /-- Art. 4 and Annex I: it contains at least the Annex I information. -/
  notificationComplete : Bool
  /-- Art. 5(1): receipt acknowledged. -/
  acknowledged : Bool
  /-- Art. 5(1): the decision communicated, if any. -/
  decision : Option Decision
  /-- Art. 5(3): the procedures of Arts. 9 and 10 of the Protocol (or equivalent) were
      followed. -/
  procedureFollowed : Bool
  deriving DecidableEq, Repr

/-- Arts. 4 and 5(1) to (4): whether Section 1 allows the export to proceed. -/
def section1Permits (e : Export) (s : AIAStatus) : Bool :=
  if e.notificationRequired then
    s.notified && s.notificationComplete &&
      (e.simplifiedOrAgreement || (s.decision == some .consent && s.procedureFollowed))
  else true

/-- Art. 5(1): neither silence nor a mere acknowledgement of receipt is consent. -/
theorem silence_not_consent (e : Export) (s : AIAStatus) (hr : e.notificationRequired = true)
    (hs : e.simplifiedOrAgreement = false) (hd : s.decision = none) :
    section1Permits e s = false := by
  simp [section1Permits, hr, hs, hd]

/-- Art. 5(1): a refusal bars the first movement. -/
theorem refusal_bars (e : Export) (s : AIAStatus) (hr : e.notificationRequired = true)
    (hs : e.simplifiedOrAgreement = false) (hd : s.decision = some .refusal) :
    section1Permits e s = false := by
  simp [section1Permits, hr, hs, hd]

/-- Art. 4, with the reading of Art. 5(4) in the Assumptions: even under a simplified procedure
    the first movement needs the notification. -/
theorem notification_always_needed (e : Export) (s : AIAStatus)
    (hr : e.notificationRequired = true) (hn : s.notified = false) :
    section1Permits e s = false := by
  simp [section1Permits, hr, hn]

/-- Art. 5(1) and (3): with notification, express consent and the procedure followed, the
    first movement may proceed. -/
theorem consent_permits (e : Export) (s : AIAStatus) (h1 : s.notified = true)
    (h2 : s.notificationComplete = true) (h3 : s.decision = some .consent)
    (h4 : s.procedureFollowed = true) : section1Permits e s = true := by
  unfold section1Permits
  split <;> simp [h1, h2, h3, h4]

/-- Art. 5(2): the last day of the 270 days from receipt of the notification, extended by the
    days spent waiting for additional relevant information. -/
def decisionPeriodLastDay (receipt : Date) (waitingDays : Nat) : Nat :=
  Period.lastDay receipt (.days (270 + waitingDays))

/-- Art. 5(2): the exporter must send the written reminder (only for a Party of import that
    has communicated no decision once the 270 days have run). -/
def reminderDue (e : Export) (receipt : Date) (waitingDays : Nat) (decided : Bool)
    (today : Date) : Bool :=
  e.notificationRequired && e.importerIsParty && !e.simplifiedOrAgreement && !decided &&
    decide (decisionPeriodLastDay receipt waitingDays < today.toDays)

/-- Art. 5(2): the reminder sets a deadline of 60 days from its receipt. -/
def reminderResponseLastDay (reminderReceipt : Date) : Nat :=
  Period.lastDay reminderReceipt (.days 60)

/-- Art. 5(2): the reminder is never due before the 271st day after receipt. -/
theorem reminder_not_early (e : Export) (r : Date) (w : Nat) (d : Bool) (t : Date)
    (h : reminderDue e r w d t = true) : r.toDays + 270 < t.toDays := by
  unfold reminderDue at h
  have h' := ((Bool.and_eq_true _ _).mp h).2
  have h'' : decisionPeriodLastDay r w < t.toDays := of_decide_eq_true h'
  simp only [decisionPeriodLastDay, Period.lastDay] at h''
  omega

/-- Art. 5(2): waiting time only postpones the reminder. -/
theorem decisionPeriod_mono (r : Date) {a b : Nat} (h : a ≤ b) :
    decisionPeriodLastDay r a ≤ decisionPeriodLastDay r b := by
  simp only [decisionPeriodLastDay, Period.lastDay]
  omega

/-- Art. 5(2): the addressees of the reminder (to the competent authority, with copies). -/
inductive ReminderAddressee where
  /-- The competent authority of the Party of import. -/
  | competentAuthorityOfImport
  /-- Copy to the Secretariat. -/
  | secretariat
  /-- Copy to the Member State of export. -/
  | memberStateOfExport
  /-- Copy to the Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 5(2): the reminder goes to these four addressees. -/
def reminderAddressees : List ReminderAddressee :=
  [.competentAuthorityOfImport, .secretariat, .memberStateOfExport, .commission]

/-- Art. 6: last day of the minimum five-year retention, counted (Assumptions) from receipt of
    the decision of the country of import. -/
def recordRetentionEnd (decisionReceived : Date) : Date :=
  decisionReceived.addMonths 60

/-- Art. 7(1): grounds on which the exporter may ask for a review. -/
def mayRequestReview (changeInCircumstances newInformation : Bool) : Bool :=
  changeInCircumstances || newInformation

/-- Art. 7(2): last day of the 90 days for a response to a review request (from its receipt). -/
def reviewResponseLastDay (requestReceipt : Date) : Nat :=
  Period.lastDay requestReceipt (.days 90)

/-- Art. 7(2): the exporter must send a written reminder. -/
def reviewReminderDue (requestReceipt : Date) (responded : Bool) (today : Date) : Bool :=
  !responded && decide (reviewResponseLastDay requestReceipt < today.toDays)

/-! ## Chapter II, Section 2: food, feed and processing (Arts. 9 and 10) -/

/-- Art. 9(1): a final decision within the Community or a Member State on the use of a GMO. -/
structure UseDecision where
  /-- Date of adoption. -/
  adopted : Date
  /-- Taken by the Commission on behalf of the Community (otherwise by a Member State). -/
  byCommission : Bool
  /-- The decision is final. -/
  final : Bool
  /-- The GMO may be subject to transboundary movements for direct use as food or feed or for
      processing. -/
  mayMoveForFoodFeed : Bool
  /-- Art. 9(1), second subparagraph: a decision on deliberate release under Part B of
      Directive 2001/18/EC. -/
  partBRelease : Bool
  /-- Art. 9(1), second subparagraph: the GMO is intended for direct use as food or feed or
      for processing in a third country without a subsequent decision. -/
  foodFeedAbroadWithoutFurtherDecision : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): the decision must be reported to the BCH. -/
def UseDecision.reportable (d : UseDecision) : Bool :=
  d.final && d.mayMoveForFoodFeed && !(d.partBRelease && !d.foodFeedAbroadWithoutFurtherDecision)

/-- Art. 9(1): last day (day number) for sending the information to the BCH: 15 days of the
    adoption, computed under Regulation 1182/71 with the given holidays. -/
def bchLastDay (hol : List Date) (d : UseDecision) : Nat :=
  periodEnd hol d.adopted (.days 15)

/-- Art. 9(1): the BCH deadline is never earlier than 15 days after adoption. -/
theorem bchLastDay_ge (hol : List Date) (d : UseDecision) :
    d.adopted.toDays + 15 ≤ bchLastDay hol d :=
  days_le_periodEnd hol d.adopted 15

/-- Art. 9(1), second subparagraph: a Part B trial decision for a GMO not destined for food,
    feed or processing abroad is not reported. -/
theorem partB_trial_not_reportable (d : UseDecision) (h1 : d.partBRelease = true)
    (h2 : d.foodFeedAbroadWithoutFurtherDecision = false) : d.reportable = false := by
  simp [UseDecision.reportable, h1, h2]

/-- Art. 10: an export of a GMO for direct use as food or feed or for processing. -/
structure FoodFeedExport where
  /-- Art. 10(1): the export respects the import decision of the country of import. -/
  respectsImportDecision : Bool
  /-- Art. 10(2): the first export of the GMO to that country. -/
  first : Bool
  /-- Art. 10(2): the country is a developing country or has an economy in transition. -/
  developingOrTransition : Bool
  /-- Art. 10(2): it declared through the BCH that it will decide before import (Art. 11(6) of
      the Protocol). -/
  declaredPriorDecision : Bool
  /-- Art. 10(2): the Art. 11(6) procedure has been followed. -/
  art11_6Followed : Bool
  /-- Art. 10(3): the GMO is authorised within the Community. -/
  authorisedInCommunity : Bool
  /-- Art. 10(3): the competent authority of the third country expressly agreed to the import
      (Art. 12 of Regulation 178/2002). -/
  expressAgreement : Bool
  deriving DecidableEq, Repr

/-- Art. 10: the export is allowed. -/
def FoodFeedExport.allowed (f : FoodFeedExport) : Bool :=
  f.respectsImportDecision &&
    !(f.first && f.developingOrTransition && f.declaredPriorDecision && !f.art11_6Followed) &&
    (f.authorisedInCommunity || f.expressAgreement)

/-- Art. 10(3): a GMO neither authorised in the Community nor expressly accepted abroad cannot
    be exported, whatever the silence of the country of import. -/
theorem unauthorised_not_exported (f : FoodFeedExport) (h1 : f.authorisedInCommunity = false)
    (h2 : f.expressAgreement = false) : f.allowed = false := by
  simp [FoodFeedExport.allowed, h1, h2]

/-- Art. 10(2): the Art. 11(6) wait binds only first exports. -/
theorem art10_2_first_only (f : FoodFeedExport) (h : f.first = false) :
    f.allowed = (f.respectsImportDecision && (f.authorisedInCommunity || f.expressAgreement)) := by
  simp [FoodFeedExport.allowed, h]

/-- Art. 10(3): monotone in Community authorisation. -/
theorem allowed_mono_authorisation (f : FoodFeedExport) (h : f.allowed = true) :
    ({ f with authorisedInCommunity := true }).allowed = true := by
  simp only [FoodFeedExport.allowed, Bool.and_eq_true, Bool.or_eq_true] at h ⊢
  simp_all

/-! ## Chapter II, Section 4: identification and transit (Arts. 12 and 13) -/

/-- Art. 12: the items stated in the accompanying document. -/
inductive DocItem where
  /-- Art. 12(1)(a): it contains or consists of GMOs. -/
  | containsGMOs
  /-- Art. 12(1)(b): the unique identification codes, if they exist. -/
  | uniqueIdentifier
  /-- Art. 12(2)(a): intended for direct use as food or feed or for processing, not for
      deliberate release. -/
  | foodFeedNotForRelease
  /-- Arts. 12(2)(b), 12(3)(b), 12(4)(c): contact point for further information. -/
  | contactPoint
  /-- Arts. 12(3)(a), 12(4)(b): requirements for safe handling, storage, transport and use. -/
  | safeHandling
  /-- Art. 12(3)(b): name and address of the consignee. -/
  | consignee
  /-- Art. 12(4)(a): identity and relevant traits and characteristics. -/
  | identityAndTraits
  /-- Art. 12(4)(c): name and address of the importer and exporter. -/
  | importerExporter
  /-- Art. 12(4)(d): declaration of conformity with the Protocol requirements. -/
  | protocolConformity
  deriving DecidableEq, Repr

/-- Art. 12: the consignment facts that decide the documentation. -/
structure Consignment where
  /-- Intended use. -/
  use : IntendedUse
  /-- Art. 12(1)(b): unique identification codes exist. -/
  codesExist : Bool
  /-- Art. 12(2), second subparagraph: a mixture of GMOs for food, feed or processing only. -/
  mixture : Bool
  /-- Art. 12(4)(c): naming the importer and exporter is appropriate. -/
  namesAppropriate : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1) to (4): the items that the accompanying document must state. -/
def requiredItems (c : Consignment) : List DocItem :=
  let idCode := c.codesExist && !(c.use == .foodFeedProcessing && c.mixture)
  let base := [DocItem.containsGMOs] ++ (if idCode then [.uniqueIdentifier] else [])
  match c.use with
  | .foodFeedProcessing => base ++ [.foodFeedNotForRelease, .contactPoint]
  | .containedUse => base ++ [.safeHandling, .contactPoint, .consignee]
  | .deliberateRelease | .other =>
      base ++ [.identityAndTraits, .safeHandling, .contactPoint] ++
        (if c.namesAppropriate then [.importerExporter] else []) ++ [.protocolConformity]

/-- Art. 12: the document is complete. -/
def documentationComplete (c : Consignment) (provided : List DocItem) : Bool :=
  (requiredItems c).all (fun i => provided.contains i)

/-- Art. 12(1)(a): every document states that the consignment contains GMOs. -/
theorem containsGMOs_required (c : Consignment) : DocItem.containsGMOs ∈ requiredItems c := by
  unfold requiredItems
  cases c.use <;> simp

/-- Art. 12(2), second subparagraph: no unique identifier for food or feed mixtures. -/
theorem mixture_no_identifier (c : Consignment) (h1 : c.use = .foodFeedProcessing)
    (h2 : c.mixture = true) : DocItem.uniqueIdentifier ∉ requiredItems c := by
  simp [requiredItems, h1, h2]

/-- Art. 12(1)(b): the identifier is required for a deliberate release GMO with codes. -/
theorem release_identifier (c : Consignment) (h1 : c.use = .deliberateRelease)
    (h2 : c.codesExist = true) : DocItem.uniqueIdentifier ∈ requiredItems c := by
  simp [requiredItems, h1, h2]

/-- Art. 13: transit must be notified to a Party that regulates transit and informed the BCH. -/
def transitNotificationRequired (party regulatesTransit informedBCH : Bool) : Bool :=
  party && regulatesTransit && informedBCH

/-! ## Chapter III: unintentional transboundary movements (Art. 14) -/

/-- Art. 14(2): an occurrence under the jurisdiction of a Member State. -/
structure Occurrence where
  /-- Under the jurisdiction of the Member State. -/
  underJurisdiction : Bool
  /-- It results in a release of GMOs. -/
  release : Bool
  /-- The release leads, or may lead, to an unintentional transboundary movement. -/
  mayLeadToMovement : Bool
  /-- That movement is likely to have significant adverse effects on biodiversity, taking into
      account risks to human health. -/
  likelySignificantEffects : Bool
  deriving DecidableEq, Repr

/-- Art. 14(2): the occurrence triggers the information and consultation duties. -/
def Occurrence.triggers (o : Occurrence) : Bool :=
  o.underJurisdiction && o.release && o.mayLeadToMovement && o.likelySignificantEffects

/-- Art. 14(2)(a) and (b): who must be informed or consulted. -/
inductive Recipient where
  /-- The public (appropriate measures to inform it). -/
  | thePublic
  /-- The Commission, without delay. -/
  | commission
  /-- All other Member States, without delay. -/
  | otherMemberStates
  /-- Affected or potentially affected States, informed and consulted without delay. -/
  | affectedStates
  /-- The Biosafety Clearing-House, without delay. -/
  | bch
  /-- Relevant international organisations, where appropriate. -/
  | internationalOrganisations
  deriving DecidableEq, Repr

/-- Art. 14(2)(a): the recipients of the information. -/
def recipients (o : Occurrence) (organisationsAppropriate : Bool) : List Recipient :=
  if o.triggers then
    [.thePublic, .commission, .otherMemberStates, .affectedStates, .bch] ++
      (if organisationsAppropriate then [.internationalOrganisations] else [])
  else []

/-- Art. 14(2): a release with no likely significant effects triggers no duty under 14(2)
    (the general prevention duty of 14(1) remains). -/
theorem no_significant_effects_no_duty (o : Occurrence) (h : o.likelySignificantEffects = false)
    (b : Bool) : recipients o b = [] := by
  simp [recipients, Occurrence.triggers, h]

/-- Art. 14(2)(a): when triggered, the BCH is always informed. -/
theorem bch_informed (o : Occurrence) (h : o.triggers = true) (b : Bool) :
    Recipient.bch ∈ recipients o b := by
  simp [recipients, h]

/-! ## Annexes I to III -/

/-- Annex I: the information required in notifications under Art. 4, points (a) to (o). -/
inductive AnnexI where
  | a_exporter | b_importer | c_identity | d_dates | e_recipient | f_centresOfOrigin
  | g_donor | h_modification | i_intendedUse | j_quantity | k_riskAssessment
  | l_safeHandling | m_regulatoryStatus | n_otherNotifications | o_declaration
  deriving DecidableEq, Repr

/-- Annex I: all 15 points. -/
def annexI : List AnnexI :=
  [.a_exporter, .b_importer, .c_identity, .d_dates, .e_recipient, .f_centresOfOrigin, .g_donor,
   .h_modification, .i_intendedUse, .j_quantity, .k_riskAssessment, .l_safeHandling,
   .m_regulatoryStatus, .n_otherNotifications, .o_declaration]

/-- Annex I: points (d) (dates) and (f) (centres of origin) are required only "if known". -/
def annexIRequired (datesKnown centresKnown : Bool) : List AnnexI :=
  annexI.filter fun i =>
    (i != .d_dates || datesKnown) && (i != .f_centresOfOrigin || centresKnown)

/-- Art. 4 and Annex I: the notification contains at least the required information. -/
def notificationComplete (datesKnown centresKnown : Bool) (provided : List AnnexI) : Bool :=
  (annexIRequired datesKnown centresKnown).all (fun i => provided.contains i)

/-- Annex I has 15 points. -/
theorem annexI_length : annexI.length = 15 := rfl

/-- Annex II: the information required under Art. 9, points (a) to (k). -/
inductive AnnexII where
  | a_applicant | b_authority | c_identity | d_modification | e_uniqueId | f_recipient
  | g_centresOfOrigin | h_donor | i_approvedUses | j_riskAssessment | k_safeHandling
  deriving DecidableEq, Repr

/-- Annex II: all 11 points. -/
def annexII : List AnnexII :=
  [.a_applicant, .b_authority, .c_identity, .d_modification, .e_uniqueId, .f_recipient,
   .g_centresOfOrigin, .h_donor, .i_approvedUses, .j_riskAssessment, .k_safeHandling]

/-- Annex II has 11 points. -/
theorem annexII_length : annexII.length = 11 := rfl

/-- Annex III: the information required under Art. 14, points (a) to (e). -/
inductive AnnexIII where
  | a_quantitiesTraits | b_circumstances | c_adverseEffects | d_other | e_contactPoint
  deriving DecidableEq, Repr

/-- Annex III: all 5 points. -/
def annexIII : List AnnexIII :=
  [.a_quantitiesTraits, .b_circumstances, .c_adverseEffects, .d_other, .e_contactPoint]

/-- Annex III has 5 points. -/
theorem annexIII_length : annexIII.length = 5 := rfl

/-! ## Chapter IV: common provisions (Arts. 15 to 19) -/

/-- Art. 15(1)(e): kinds of final decisions of a Member State. -/
inductive MSDecisionKind where
  /-- Contained use, with the risk class (1 to 4) and whether the GMO is likely to be subject
      to transboundary movements. -/
  | containedUse (riskClass : Nat) (likelyMoved : Bool)
  /-- Deliberate release under Part B of Directive 2001/18/EC. -/
  | partBRelease
  /-- Import into the Community. -/
  | importIntoCommunity
  /-- Any other decision on use within the Member State. -/
  | otherUse
  deriving DecidableEq, Repr

/-- Art. 15(1)(e): the decision is among those the list names expressly ("including"). -/
def MSDecisionKind.listed : MSDecisionKind → Bool
  | .containedUse c m => (c == 3 || c == 4) && m
  | .partBRelease => true
  | .importIntoCommunity => true
  | .otherUse => false

/-- Art. 15(1)(e): last day for informing the BCH and the Commission, 15 days of adoption. -/
def art15LastDay (hol : List Date) (adopted : Date) : Nat :=
  periodEnd hol adopted (.days 15)

/-- Art. 15(1)(e): contained use in risk class 1 or 2 is not among the listed decisions. -/
theorem lowRisk_contained_not_listed (m : Bool) :
    (MSDecisionKind.containedUse 2 m).listed = false := by
  cases m <;> rfl

/-- Art. 16(3): information items under Arts. 4, 9 or 12. -/
inductive InfoItem where
  /-- Art. 16(3)(a). -/
  | namesAndAddresses
  /-- Art. 16(3)(b). -/
  | generalDescription
  /-- Art. 16(3)(c). -/
  | riskAssessmentSummary
  /-- Art. 16(3)(d). -/
  | emergencyResponse
  /-- Any other information, which the exporter may ask to keep confidential (Art. 16(2)). -/
  | otherInformation
  deriving DecidableEq, Repr

/-- Art. 16(2) and (3): whether the item may be treated as confidential. -/
def InfoItem.mayBeConfidential : InfoItem → Bool
  | .otherInformation => true
  | _ => false

/-- Art. 17(2): a Member State designates one focal point and one or more competent
    authorities; with several authorities, it states their responsibilities (Art. 17(3)). -/
def designationValid (focalPoints authorities : Nat) (responsibilitiesStated : Bool) : Bool :=
  focalPoints == 1 && authorities ≥ 1 && (authorities == 1 || responsibilitiesStated)

/-- Art. 18: Member States notify their penalty rules by 5 November 2004. -/
def penaltyNotificationDeadline : Date := ⟨2004, 11, 5⟩

/-- Art. 18: the penalty rules meet the Regulation (Boolean inputs for the qualitative tests). -/
def penaltiesCompliant (effective proportionate dissuasive : Bool) (notifiedOn : Date) : Bool :=
  effective && proportionate && dissuasive && decide (notifiedOn ≤ penaltyNotificationDeadline)

/-- Art. 18: the deadline is one year after publication. -/
theorem penaltyDeadline_one_year : published.addMonths 12 = penaltyNotificationDeadline := by
  decide

/-- Art. 19(1): the maximum interval between reports, in months: three years unless otherwise
    determined under Art. 33 of the Protocol. -/
def reportIntervalMonths (otherwise : Option Nat) : Nat :=
  otherwise.getD 36

/-- Art. 19(1): the next report is due by this date. -/
def nextReportDue (lastReport : Date) (otherwise : Option Nat) : Date :=
  lastReport.addMonths (reportIntervalMonths otherwise)

/-- Art. 19(1): by default, three years. -/
theorem default_three_years : reportIntervalMonths none = 36 := rfl

/-! ## Non-vacuity -/

/-- Arts. 4 and 5: non-vacuity fixture, a first export of GM seed for deliberate release to a
    Party. -/
def seedExport : Export :=
  { gmo := { geneticallyModified := true, annexIBTechniqueOnly := false,
             mayHaveAdverseEffects := true, humanPharmaceutical := false,
             addressedElsewhere := false },
    use := .deliberateRelease, first := true, importerIsParty := true,
    copMopNotLikelyAdverse := false, exemptedInAdvance := false, adequateMeasures := false,
    simplifiedOrAgreement := false }

/-- Arts. 4 and 5: non-vacuity: the seed export needs a notification, and silence bars it. -/
theorem seedExport_needs_consent :
    seedExport.notificationRequired = true ∧
    section1Permits seedExport ⟨true, true, true, none, true⟩ = false ∧
    section1Permits seedExport ⟨true, true, true, some .consent, true⟩ = true := by
  decide

end EuLaw.Environment.GMOTransboundary
