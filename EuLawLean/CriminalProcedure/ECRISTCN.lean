import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU) 2019/816: ECRIS-TCN

Source: Regulation (EU) 2019/816 of the European Parliament and of the Council of 17 April 2019
establishing a centralised system for the identification of Member States holding conviction
information on third-country nationals and stateless persons (ECRIS-TCN) to supplement the
European Criminal Records Information System and amending Regulation (EU) 2018/1726, OJ L 135,
22.5.2019, p. 1, ELI <http://data.europa.eu/eli/reg/2019/816/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32019R0816>). Version used: the consolidated
version `02019R0816-20260612`, which includes Regulation (EU) 2019/818 (interoperability, the
CIR and the ESP), Regulation (EU) 2021/1133 (Europol, VIS and ETIAS consequential amendments),
Regulation (EU) 2021/1151 (ETIAS: Art. 7b, Annex II) and Regulation (EU) 2024/1352 (screening:
Art. 7c and the flag of Art. 5(1)(c) for screening). CELLAR records no amending act dated after
that version. Pending proposals were not checked against their text; none is modelled.

The consolidated text does not reproduce the recitals, so the position of Denmark and Ireland
under Protocols No 21 and No 22 was not read in this run and is not modelled: Member States are
written as ISO codes (`String`). No judgment of the Court of Justice is linked to the act by
CELLAR; none is cited.

## Checked figures and rules

* Art. 2: the Regulation applies to third-country nationals convicted in the Member States, and,
  except for Art. 5(1)(b)(ii), to Union citizens who also hold a third-country nationality.
* Art. 3(1): a conviction is a final decision of a criminal court against a natural person in
  respect of a criminal offence, to the extent that it is entered in the criminal records; 3(7):
  a third-country national is a person who is not a Union citizen, or a stateless person or a
  person whose nationality is unknown.
* Art. 5(1)(a): obligatory alphanumeric data (surname, first names, date and place of birth,
  nationalities, gender, previous names, code of the convicting Member State) unless not known;
  optional data (parents' names) if entered in the criminal record; additional data (identity
  number or identification documents, pseudonyms) if available.
* Art. 5(1)(b): fingerprints collected under national law during criminal proceedings (i) and, as
  a minimum, where the custodial sentence is at least 6 months or the offence is punishable by a
  maximum custodial sentence of at least 12 months (ii).
* Art. 5(1)(c): a flag for a conviction in the previous 25 years for a terrorist offence or in
  the previous 15 years for another offence of the ETIAS Annex punishable by a maximum of at least
  three years.
* Art. 5(1a): what the CIR contains, what it may contain, and that the rest goes to the central
  system. Art. 5(3): facial images if national law allows. Art. 5(4): record created
  automatically where possible and without undue delay after entry in the criminal record.
  Art. 5(5): earlier convictions, fingerprints only if collected in criminal proceedings and
  clearly matched. Art. 5(6): fingerprints collected for other purposes. Art. 5(7): who may
  search and see the flag.
* Art. 6: facial images only to confirm identity until the delegated act of 6(2).
* Art. 7(1): the seven purposes besides criminal proceedings, if provided for by national law,
  and the power to decide that use is not appropriate except for the own record and Art. 10(2)
  of Directive 2011/93/EU; 7(2): other purposes notified, published within 30 days; 7(3): Eurojust,
  Europol and the EPPO only query; 7(7): hit, five permitted uses of the result; 7(8): no hit.
* Arts. 7a, 7b, 7c: VIS designated authorities, the ETIAS Central Unit and the screening
  authorities see only flagged records; 7c: opinion within two days on the territory, three days
  at the external borders, silence meaning no security grounds.
* Art. 8: retention as long as the conviction data are in the criminal record; erasure at the
  latest one month after expiry; flag only removed when only the flagged conviction is erased;
  flag erased automatically on expiry or 25 (terrorism) or 15 years after its creation, whichever
  comes first.
* Art. 9: modification and erasure by the convicting Member State; the procedure where the
  convicting or another Member State doubts accuracy or lawfulness.
* Art. 14: direct access of Eurojust (Art. 17 and Art. 2 of Reg 2018/1727), Europol (points (a) to
  (e) and (h) of Art. 4(1) of Reg 2016/794) and the EPPO (Art. 4 of Reg 2017/1939). Arts. 15 and
  16(b): listed and trained staff.
* Art. 17: requests of third countries and international organisations to Eurojust, for criminal
  proceedings, on the Annex form; disclosure of a Member State only with its consent; otherwise
  "procedure completed" without indication. Art. 18: no other transfer.
* Art. 25(2): forwarding of a data subject request within 10 working days; 25(3) to (5): rectify
  or erase, or reasoned refusal with remedies; 25(7): records erased three years after creation.
* Art. 31(2): six log items; 31(4): logs erased after three years unless needed for monitoring
  procedures already begun.
* Art. 35: start of entry of data, two-month entry period, start of operations decided by the
  Commission, possibly different for alphanumeric and fingerprint data (35(7)). Art. 41(2):
  earlier convictions, alphanumeric data by the end of the entry period, fingerprints within two
  years after the start of operations.
* Art. 37(2): delegation from 11 June 2019. Art. 42: entry into force on the twentieth day after
  publication on 22 May 2019, that is 11 June 2019.

## Assumptions

* Identity matching (Art. 3(14)) is abstracted as equality of an identity key; the matching
  algorithms are in implementing acts (Art. 10).
* The three-year threshold of Art. 5(1)(c) attaches only to "any other criminal offence"; a
  terrorist offence is flagged without threshold. Whether an offence is a terrorist offence or
  is listed in the ETIAS Annex is an input.
* The 25 and 15 years of Art. 5(1)(c) run from the date of the conviction; those of Art. 8(3)
  run from the creation of the flag, as the text says. The two can differ (`flag_gap`).
* Art. 5(1a): an identity number, or identification documents other than travel documents, are
  "remaining ECRIS-TCN data" stored in the central system.
* Art. 5(7): the bodies that may access and search the flag also see it; VIS designated
  authorities and the ETIAS Central Unit access flagged records (Arts. 7a(2), 7b(1)) but are not
  among the bodies that see the flag.
* Art. 7(2): use for a notified purpose is modelled as requiring the notification and national
  law.
* Art. 7c: the two- and three-day periods are counted under Regulation 1182/71 (Art. 3(4) moves
  the end to the next working day); an opinion received after the deadline counts as no opinion.
* The dates decided by the Commission under Art. 35 are parameters (`Timeline`); they were not
  read in this run.
* "Without undue delay" (Arts. 5(4), 9, 25) has no fixed length and is a Boolean input.

Not modelled: Art. 4 (architecture), Arts. 10 to 13 (implementing acts, eu-LISA, Member State and
data-use responsibilities), Art. 19 (security), Arts. 20 to 22 (liability, self-monitoring,
penalties), Art. 23, Arts. 26 to 30 (supervision), Arts. 31a, 31b, 32 to 34, 36, 38 to 40, the
content of the Annex form and of Annex II.
-/

namespace EuLaw.CriminalProcedure.ECRISTCN

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Arts. 35, 37, 41, 42) -/

/-- Art. 42: publication in OJ L 135 of 22 May 2019. -/
def published : Date := ⟨2019, 5, 22⟩

/-- Art. 42: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 37(2): the power to adopt delegated acts under Art. 6(2) runs from 11 June 2019. -/
def delegationFrom : Date := ⟨2019, 6, 11⟩

/-- Art. 42: the Regulation entered into force on 11 June 2019. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2019, 6, 11⟩ := by decide

/-- Art. 37(2) and Art. 42: the delegation runs from the entry into force. -/
theorem delegation_from_entryIntoForce : delegationFrom = entryIntoForce := by decide

/-- Art. 35(7): the Commission may set different dates for alphanumeric and fingerprint data. -/
inductive DataCategory where
  /-- Alphanumeric data (Art. 3(11)). -/
  | alphanumeric
  /-- Fingerprint data (Art. 3(12)). -/
  | fingerprint
  deriving DecidableEq, Repr

/-- Art. 35: the dates decided by the Commission for one category of data. -/
structure Timeline where
  /-- Art. 35(1): date of start of entry of data. -/
  startOfEntry : Date
  /-- Art. 35(4): date of start of operations. -/
  startOfOperations : Date
  deriving DecidableEq, Repr

/-- Art. 35(1)(a) to (c): conditions before the Commission determines the start of entry. -/
structure EntryConditions where
  /-- Art. 35(1)(a): the implementing acts of Art. 10 are adopted. -/
  implementingActsAdopted : Bool
  /-- Art. 35(1)(b): Member States validated and notified their arrangements. -/
  arrangementsNotified : Bool
  /-- Art. 35(1)(c): eu-LISA carried out a comprehensive test with anonymous test data. -/
  comprehensiveTest : Bool
  deriving DecidableEq, Repr

/-- Art. 35(1): the Commission may determine the start of entry only once all three conditions are
    met. -/
def EntryConditions.met (c : EntryConditions) : Bool :=
  c.implementingActsAdopted && c.arrangementsNotified && c.comprehensiveTest

/-- Art. 35(2): the Member States enter the data within two months following the start of
    entry. -/
def entryPeriodEnd (t : Timeline) : Date := t.startOfEntry.addMonths 2

/-- Art. 35(3) and 35(4): the final test follows the entry period, so operations start after it.
    -/
def Timeline.consistent (t : Timeline) : Bool := decide (entryPeriodEnd t ≤ t.startOfOperations)

/-- Art. 35(7): a schedule gives a timeline for each category of data. -/
abbrev Schedule := DataCategory → Timeline

/-- Art. 41(2)(a) with Art. 5(5): for convictions handed down before the start of entry, the
    alphanumeric data are due by the end of the entry period; later convictions have no fixed date
    (Art. 5(4), without undue delay). -/
def alphanumericDue (s : Schedule) (convictionDate : Date) : Option Date :=
  if convictionDate < (s .alphanumeric).startOfEntry then some (entryPeriodEnd (s .alphanumeric))
  else none

/-- Art. 41(2)(b): for convictions handed down before the start of entry, the fingerprint data are
    due within two years after the start of operations. -/
def fingerprintsDue (s : Schedule) (convictionDate : Date) : Option Date :=
  if convictionDate < (s .fingerprint).startOfEntry then
    some ((s .fingerprint).startOfOperations.addMonths 24)
  else none

/-- Art. 41(2): with a single consistent timeline, the alphanumeric deadline for an earlier
    conviction is not later than the fingerprint deadline. -/
theorem historic_alphanumeric_first (t : Timeline) (hc : t.consistent = true)
    (hv : t.startOfOperations.Valid) :
    (entryPeriodEnd t).toDays ≤ (t.startOfOperations.addMonths 24).toDays := by
  have h1 : (entryPeriodEnd t).toDays ≤ t.startOfOperations.toDays := of_decide_eq_true hc
  have h2 := Date.toDays_le_addMonths hv 24
  omega

/-- Art. 7(2): the Commission publishes a notification of other purposes within 30 days of
    receipt. -/
def notificationPublicationDue (receipt : Date) : Date := receipt.addDays 30

/-! ## Scope (Arts. 2 and 3) -/

/-- Arts. 2 and 3(7): the nationality situation of a person. -/
structure Person where
  /-- Art. 3(7): citizen of the Union within the meaning of Art. 20(1) TFEU. -/
  euCitizen : Bool
  /-- Art. 2: holds a nationality of a third country. -/
  thirdCountryNationality : Bool
  /-- Art. 3(7): stateless person. -/
  stateless : Bool
  /-- Art. 3(7): nationality unknown. -/
  nationalityUnknown : Bool
  deriving DecidableEq, Repr

/-- Art. 3(7): third-country national. -/
def Person.isTCN (p : Person) : Bool := !p.euCitizen || p.stateless || p.nationalityUnknown

/-- Art. 2, first paragraph, second sentence: a Union citizen who also holds a third-country
    nationality. -/
def Person.isDualNational (p : Person) : Bool := p.euCitizen && p.thirdCountryNationality

/-- Art. 2: the minimum fingerprint rule of Art. 5(1)(b)(ii) applies to third-country nationals
    but not to dual nationals. -/
def Person.minimumFingerprintRule (p : Person) : Bool := p.isTCN && !p.isDualNational

/-- Art. 3(1): the elements of a conviction. -/
structure Decision where
  /-- Art. 3(1): final decision. -/
  final : Bool
  /-- Art. 3(1): of a criminal court. -/
  criminalCourt : Bool
  /-- Art. 3(1): against a natural person. -/
  naturalPerson : Bool
  /-- Art. 3(1): in respect of a criminal offence. -/
  criminalOffence : Bool
  /-- Art. 3(1): entered in the criminal records of the convicting Member State. -/
  enteredInRecord : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): a decision is a conviction if all five elements are present. -/
def Decision.isConviction (d : Decision) : Bool :=
  d.final && d.criminalCourt && d.naturalPerson && d.criminalOffence && d.enteredInRecord

/-- Arts. 2 and 5(1): a data record must be created for a convicted third-country national or
    dual national. -/
def inScope (p : Person) (d : Decision) : Bool :=
  d.isConviction && (p.isTCN || p.isDualNational)

/-- Art. 2: a Union citizen without any other nationality is outside ECRIS-TCN. -/
theorem union_citizen_only_outside (p : Person) (d : Decision) (h1 : p.euCitizen = true)
    (h2 : p.thirdCountryNationality = false) (h3 : p.stateless = false)
    (h4 : p.nationalityUnknown = false) : inScope p d = false := by
  simp [inScope, Person.isTCN, Person.isDualNational, h1, h2, h3, h4]

/-- Art. 2: dual nationals are within scope but outside the minimum fingerprint rule. -/
theorem dual_no_minimum_rule (p : Person) (h : p.isDualNational = true) :
    p.minimumFingerprintRule = false := by
  simp [Person.minimumFingerprintRule, h]

/-- Art. 3(1): a decision not entered in the criminal records is not a conviction. -/
theorem not_entered_not_conviction (d : Decision) (h : d.enteredInRecord = false) :
    d.isConviction = false := by
  simp [Decision.isConviction, h]

/-! ## Data record (Art. 5) -/

/-- Art. 5(1)(a), (b) and 5(3): the items of a data record. -/
inductive Item where
  /-- Art. 5(1)(a)(i): surname (family name). -/
  | surname
  /-- Art. 5(1)(a)(i): first names (given names). -/
  | firstNames
  /-- Art. 5(1)(a)(i): date of birth. -/
  | dateOfBirth
  /-- Art. 5(1)(a)(i): place of birth (town and country). -/
  | placeOfBirth
  /-- Art. 5(1)(a)(i): nationality or nationalities. -/
  | nationalities
  /-- Art. 5(1)(a)(i): gender. -/
  | gender
  /-- Art. 5(1)(a)(i): previous names, if applicable. -/
  | previousNames
  /-- Art. 5(1)(a)(i): the code of the convicting Member State. -/
  | convictingStateCode
  /-- Art. 5(1)(a)(ii): parents' names. -/
  | parentsNames
  /-- Art. 5(1)(a)(iii): type and number of travel documents and name of the issuing authority. -/
  | travelDocument
  /-- Art. 5(1)(a)(iii): identity number, or other identification documents and their issuing
      authority. -/
  | otherIdentityDocument
  /-- Art. 5(1)(a)(iii): pseudonyms or aliases. -/
  | pseudonyms
  /-- Art. 5(1)(b): fingerprint data. -/
  | fingerprints
  /-- Art. 5(3): facial images. -/
  | facialImage
  deriving DecidableEq, Repr

/-- Art. 5(1)(a): the three levels of alphanumeric information. -/
inductive Level where
  /-- Art. 5(1)(a)(i): obligatory, unless not known to the central authority. -/
  | obligatory
  /-- Art. 5(1)(a)(ii): optional, if entered in the criminal record. -/
  | optional
  /-- Art. 5(1)(a)(iii): additional, if available to the central authority. -/
  | additional
  deriving DecidableEq, Repr

/-- Art. 5(1)(a): the level of each alphanumeric item (`none` for biometric data). -/
def Item.level : Item → Option Level
  | .surname | .firstNames | .dateOfBirth | .placeOfBirth | .nationalities | .gender
  | .previousNames | .convictingStateCode => some .obligatory
  | .parentsNames => some .optional
  | .travelDocument | .otherIdentityDocument | .pseudonyms => some .additional
  | .fingerprints | .facialImage => none

/-- Art. 5(1)(a): what the central authority knows about an alphanumeric item. -/
structure Knowledge where
  /-- Art. 5(1)(a)(i): the information is known to the central authority. -/
  known : Bool
  /-- Art. 5(1)(a)(ii): the information has been entered in the criminal record. -/
  enteredInRecord : Bool
  /-- Art. 5(1)(a)(iii): the information is available to the central authority. -/
  available : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1)(a): whether an alphanumeric item must be included. -/
def mustInclude (i : Item) (k : Knowledge) : Bool :=
  match i.level with
  | some .obligatory => k.known
  | some .optional => k.enteredInRecord
  | some .additional => k.available
  | none => false

/-- Art. 5(1a): where an item is stored. -/
inductive Store where
  /-- Art. 5(1a), first subparagraph: the CIR shall contain it. -/
  | cir
  /-- Art. 5(1a), second subparagraph: the CIR may contain it (otherwise the central system). -/
  | cirOrCentral
  /-- Art. 5(1a), last sentence: the remaining data are stored in the central system. -/
  | centralSystem
  deriving DecidableEq, Repr

/-- Art. 5(1a): storage of each item; the code of the convicting Member State may go to the CIR
    only for a flagged record. -/
def Item.store (flagged : Bool) : Item → Store
  | .surname | .firstNames | .dateOfBirth | .placeOfBirth | .nationalities | .gender
  | .previousNames | .pseudonyms | .travelDocument | .fingerprints => .cir
  | .facialImage => .cirOrCentral
  | .convictingStateCode => if flagged then .cirOrCentral else .centralSystem
  | .parentsNames | .otherIdentityDocument => .centralSystem

/-- Art. 5(1a): parents' names are never in the CIR. -/
theorem parentsNames_central (f : Bool) : Item.parentsNames.store f = .centralSystem := rfl

/-- Art. 5(1a): without a flag, the code of the convicting Member State stays in the central
    system. -/
theorem code_central_unless_flagged : Item.convictingStateCode.store false = .centralSystem := rfl

/-- Art. 5(1)(b)(ii): the minimum criteria, a custodial sentence of at least 6 months or an
    offence punishable by a maximum custodial sentence of at least 12 months. -/
def minimumCriteria (sentenceMonths maxPenaltyMonths : Nat) : Bool :=
  decide (6 ≤ sentenceMonths) || decide (12 ≤ maxPenaltyMonths)

/-- Art. 5(1)(b): the record must include fingerprints if they were collected under national law
    during criminal proceedings (i), or, for persons covered by point (ii) (Art. 2), if the minimum
    criteria are met; Art. 5(6) allows the use of fingerprints collected for other purposes. -/
def fingerprintsRequired (minimumRule collectedInProceedings : Bool)
    (sentenceMonths maxPenaltyMonths : Nat) : Bool :=
  collectedInProceedings || (minimumRule && minimumCriteria sentenceMonths maxPenaltyMonths)

/-- Art. 5(5): for convictions before the start of entry, fingerprints are included only if
    collected during criminal proceedings under national law and clearly matched. -/
def historicFingerprintsIncluded (collectedInProceedings clearlyMatched : Bool) : Bool :=
  collectedInProceedings && clearlyMatched

/-- Art. 5(1)(b)(ii): a longer sentence or a higher maximum penalty never removes the duty. -/
theorem fingerprints_mono (m c : Bool) {s s' p p' : Nat} (hs : s ≤ s') (hp : p ≤ p')
    (h : fingerprintsRequired m c s p = true) : fingerprintsRequired m c s' p' = true := by
  cases m <;> cases c <;> simp_all [fingerprintsRequired, minimumCriteria] <;> omega

/-- Art. 5(1)(b)(ii) with Art. 2: for a dual national, only fingerprints collected in criminal
    proceedings are required, whatever the sentence. -/
theorem dual_fingerprints (p : Person) (h : p.isDualNational = true) (c : Bool) (s m : Nat) :
    fingerprintsRequired p.minimumFingerprintRule c s m = c := by
  simp [fingerprintsRequired, dual_no_minimum_rule p h]

/-- Art. 5(3): facial images may be included only if the law of the convicting Member State
    allows their collection and storage. -/
def facialImageAllowed (nationalLawAllows : Bool) : Bool := nationalLawAllows

/-- Art. 5(4): the record is created after the conviction is entered in the criminal records and
    without undue delay (an input). -/
def creationTimely (enteredInRecord created : Date) (withoutUndueDelay : Bool) : Bool :=
  decide (enteredInRecord ≤ created) && withoutUndueDelay

/-! ## The flag (Arts. 5(1)(c), 5(7), 8(3)) -/

/-- Art. 5(1)(c): category of the offence. -/
inductive OffenceKind where
  /-- A terrorist offence. -/
  | terrorist
  /-- Another criminal offence listed in the Annex to Regulation (EU) 2018/1240 (ETIAS). -/
  | etiasListed
  /-- Any other offence. -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 5(1)(c) and 8(3): 25 years for terrorist offences, 15 years for other listed offences.
    -/
def flagYears : OffenceKind → Nat
  | .terrorist => 25
  | _ => 15

/-- Art. 5(1)(c): the facts of one conviction relevant to the flag. -/
structure FlagFacts where
  /-- Art. 5(1)(c): category of the offence. -/
  offence : OffenceKind
  /-- Art. 5(1)(c): maximum custodial sentence or detention order under national law, in months.
      -/
  maxPenaltyMonths : Nat
  /-- Art. 5(1)(c): date of the conviction. -/
  convictionDate : Date
  deriving DecidableEq, Repr

/-- Art. 5(1)(c): the offence qualifies for a flag (terrorist offence, or listed offence punishable
    by a maximum of at least three years). -/
def flagEligible (f : FlagFacts) : Bool :=
  match f.offence with
  | .terrorist => true
  | .etiasListed => decide (36 ≤ f.maxPenaltyMonths)
  | .other => false

/-- Art. 5(1)(c): the end of the window, 25 or 15 years after `start`. -/
def windowEnd (start : Date) (k : OffenceKind) : Date := start.addMonths (12 * flagYears k)

/-- Art. 5(1)(c): at date `d`, the person has been convicted in the previous 25 or 15 years of a
    qualifying offence. -/
def flaggedAt (f : FlagFacts) (d : Date) : Bool :=
  flagEligible f && decide (f.convictionDate ≤ d) && decide (d < windowEnd f.convictionDate f.offence)

/-- Art. 8(3): the flag is erased automatically at the earlier of the expiry of the retention
    period (`none` while the conviction remains in the criminal record) and 25 or 15 years after the
    creation of the flag. -/
def flagErasure (created : Date) (k : OffenceKind) (retentionExpiry : Option Date) : Date :=
  match retentionExpiry with
  | some e => if e < windowEnd created k then e else windowEnd created k
  | none => windowEnd created k

/-- Art. 8(3): the flag never survives 25 or 15 years after its creation. -/
theorem flagErasure_le_cap (created : Date) (k : OffenceKind) (r : Option Date) :
    (flagErasure created k r).toDays ≤ (windowEnd created k).toDays := by
  cases r with
  | none => exact Nat.le_refl _
  | some e =>
    show (if e < windowEnd created k then e else windowEnd created k).toDays ≤ _
    by_cases h : e < windowEnd created k
    · have h' : e.toDays < (windowEnd created k).toDays := h
      simp only [h, ↓reduceIte]; omega
    · simp only [h, ↓reduceIte]; exact Nat.le_refl _

/-- Art. 8(3): the flag never survives the retention period. -/
theorem flagErasure_le_expiry (created : Date) (k : OffenceKind) (e : Date) :
    (flagErasure created k (some e)).toDays ≤ e.toDays := by
  show (if e < windowEnd created k then e else windowEnd created k).toDays ≤ _
  by_cases h : e < windowEnd created k
  · simp only [h, ↓reduceIte]; exact Nat.le_refl _
  · have h' : ¬ e.toDays < (windowEnd created k).toDays := h
    simp only [h, ↓reduceIte]; omega

/-- Art. 5(1)(c): an offence outside the terrorist and ETIAS categories is never flagged. -/
theorem other_never_flagged (f : FlagFacts) (h : f.offence = .other) (d : Date) :
    flaggedAt f d = false := by
  simp [flaggedAt, flagEligible, h]

/-- Art. 5(1)(c): a listed offence punishable by less than three years is never flagged. -/
theorem below_three_years_not_flagged (f : FlagFacts) (h : f.offence = .etiasListed)
    (hp : f.maxPenaltyMonths < 36) (d : Date) : flaggedAt f d = false := by
  have : ¬ 36 ≤ f.maxPenaltyMonths := by omega
  simp [flaggedAt, flagEligible, h, this]

/-- Arts. 5(1)(c) and 8(3), a counterexample: a flag created three years after a 2020 conviction
    for a listed offence is still in the system in 2036, although the conviction is then outside
    the 15-year window of Art. 5(1)(c), because Art. 8(3) counts from the creation of the flag. -/
theorem flag_gap :
    flaggedAt ⟨.etiasListed, 48, ⟨2020, 3, 1⟩⟩ ⟨2036, 1, 1⟩ = false ∧
    ⟨2036, 1, 1⟩ < flagErasure ⟨2023, 3, 1⟩ .etiasListed none := by decide

/-- Art. 5(7) and Arts. 7, 7a to 7c, 14: who uses ECRIS-TCN. -/
inductive Accessor where
  /-- The central authority of the convicting Member State that created the record. -/
  | convictingCentralAuthority
  /-- The central authority of another Member State. -/
  | otherCentralAuthority
  /-- Eurojust (Art. 14(1)). -/
  | eurojust
  /-- Europol (Art. 14(2)). -/
  | europol
  /-- The EPPO (Art. 14(3)). -/
  | eppo
  /-- The VIS Central System (Arts. 5(7)(a), 7a(1)). -/
  | visCentralSystem
  /-- The VIS designated authorities (Art. 7a(2)). -/
  | visDesignatedAuthority
  /-- The ETIAS Central System (Arts. 5(7)(b), 7b(3)). -/
  | etiasCentralSystem
  /-- The ETIAS Central Unit (Art. 7b(1)). -/
  | etiasCentralUnit
  /-- The screening authorities of Regulation (EU) 2024/1356 (Arts. 5(7)(c), 7c). -/
  | screeningAuthority
  deriving DecidableEq, Repr

/-- Art. 5(7), first subparagraph: the flag is accessible and searchable only by the VIS Central
    System, the ETIAS Central System and the screening authorities. -/
def flagSearchable : Accessor → Bool
  | .visCentralSystem | .etiasCentralSystem | .screeningAuthority => true
  | _ => false

/-- Art. 5(7), second subparagraph: besides the bodies of the first subparagraph, the flag is
    visible only to the central authority that created the flagged record. -/
def flagVisible (a : Accessor) : Bool := flagSearchable a || a == .convictingCentralAuthority

/-- Arts. 7a(2), 7b(1), 7c and 5(7): the VIS, ETIAS and screening bodies reach only flagged
    records. -/
def Accessor.flaggedOnly : Accessor → Bool
  | .visCentralSystem | .visDesignatedAuthority | .etiasCentralSystem | .etiasCentralUnit
  | .screeningAuthority => true
  | _ => false

/-- Arts. 7, 7a to 7c and 14: whether a record with the given flag status is reachable. -/
def recordAccessible (a : Accessor) (flagged : Bool) : Bool := !a.flaggedOnly || flagged

/-- Art. 5(7): neither another Member State's central authority nor Eurojust, Europol or the EPPO
    sees the flag. -/
theorem flag_hidden :
    flagVisible .otherCentralAuthority = false ∧ flagVisible .eurojust = false ∧
    flagVisible .europol = false ∧ flagVisible .eppo = false ∧
    flagVisible .visDesignatedAuthority = false ∧ flagVisible .etiasCentralUnit = false := by
  decide

/-- Arts. 7a(2), 7b(1) and 7c: an unflagged record is never reachable by the migration and
    screening bodies. -/
theorem unflagged_hidden (a : Accessor) (h : a.flaggedOnly = true) :
    recordAccessible a false = false := by
  simp [recordAccessible, h]

/-! ## Use and searches (Arts. 6, 7, 14, 17) -/

/-- Art. 7(1) and (2): purposes for which criminal records information is requested. -/
inductive Purpose where
  /-- Art. 7(1): criminal proceedings against the person. -/
  | criminalProceedings
  /-- Art. 7(1), first indent: checking the person's own criminal record at his or her request. -/
  | ownRecord
  /-- Art. 7(1), second indent: security clearance. -/
  | securityClearance
  /-- Art. 7(1), third indent: obtaining a licence or permit. -/
  | licenceOrPermit
  /-- Art. 7(1), fourth indent: employment vetting. -/
  | employmentVetting
  /-- Art. 7(1), fifth indent: vetting for voluntary activities with children or vulnerable
      persons. -/
  | volunteerVetting
  /-- Art. 7(1), sixth indent: visa, acquisition of citizenship and migration procedures, asylum
      included. -/
  | migration
  /-- Art. 7(1), seventh indent: public contracts and public examinations. -/
  | publicContracts
  /-- Art. 7(2): another purpose; `notified` records the notification to the Commission. -/
  | other (notified : Bool)
  deriving DecidableEq, Repr

/-- Art. 7(1): the seven listed purposes other than criminal proceedings. -/
def Purpose.listed : Purpose → Bool
  | .ownRecord | .securityClearance | .licenceOrPermit | .employmentVetting
  | .volunteerVetting | .migration | .publicContracts => true
  | _ => false

/-- Art. 7(1): a request for criminal records information on a third-country national. -/
structure Request where
  /-- Art. 7(1) and (2): purpose of the request. -/
  purpose : Purpose
  /-- Art. 7(1) and (2): the purpose is provided for under national law. -/
  nationalLaw : Bool
  /-- Art. 7(1), second subparagraph: request under Art. 10(2) of Directive 2011/93/EU. -/
  dir2011_93 : Bool
  /-- Art. 7(1), second subparagraph: the requesting authority decided that use is not
      appropriate. -/
  decidedNotAppropriate : Bool
  deriving DecidableEq, Repr

/-- Art. 7(1), second subparagraph: the requesting authority may decide that use is not
    appropriate, except for the own record and requests under Art. 10(2) of Directive 2011/93/EU. -/
def Request.mayDecline (r : Request) : Bool := r.purpose != .ownRecord && !r.dir2011_93

/-- Art. 7(1): the central authority shall use ECRIS-TCN. -/
def useRequired (r : Request) : Bool :=
  (r.purpose == .criminalProceedings || (r.purpose.listed && r.nationalLaw)) &&
    !(r.decidedNotAppropriate && r.mayDecline)

/-- Art. 7(1) and (2): the central authority may use ECRIS-TCN. -/
def useAllowed (r : Request) : Bool :=
  useRequired r || r.purpose == .other true && r.nationalLaw

/-- Art. 7(1), second subparagraph: a request for one's own record cannot be declined. -/
theorem ownRecord_not_declinable (r : Request) (hp : r.purpose = .ownRecord)
    (hn : r.nationalLaw = true) : useRequired r = true := by
  cases r with
  | mk p n d x =>
    simp only at hp hn
    subst hp hn
    cases d <;> cases x <;> rfl

/-- Art. 7(1): criminal proceedings require no national-law basis. -/
theorem criminal_proceedings_required (d : Bool) :
    useRequired ⟨.criminalProceedings, false, d, false⟩ = true := by
  cases d <;> rfl

/-- Art. 7(2): an unnotified other purpose does not allow use. -/
theorem unnotified_other_not_allowed (n d x : Bool) :
    useAllowed ⟨.other false, n, d, x⟩ = false := by
  cases n <;> cases d <;> cases x <;> rfl

/-- Arts. 7(3) and 9(1): operations on ECRIS-TCN data. -/
inductive Operation where
  /-- Art. 5: entering data. -/
  | enter
  /-- Art. 9: rectifying (modifying) data. -/
  | rectify
  /-- Arts. 8 and 9: erasing data. -/
  | erase
  /-- Art. 7: querying. -/
  | query
  deriving DecidableEq, Repr

/-- Arts. 5, 7(3) and 9(1): only the convicting Member State enters, rectifies or erases its
    data; the others only query. -/
def mayPerform (a : Accessor) (op : Operation) : Bool :=
  op == .query || a == .convictingCentralAuthority

/-- Art. 7(3): Eurojust, Europol and the EPPO never enter, rectify or erase data. -/
theorem agencies_query_only (a : Accessor) (op : Operation)
    (ha : a = .eurojust ∨ a = .europol ∨ a = .eppo) (hop : op ≠ .query) :
    mayPerform a op = false := by
  rcases ha with rfl | rfl | rfl <;> revert hop <;> cases op <;> decide

/-- Art. 6 and Art. 7(6): uses of facial images. -/
inductive FacialUse where
  /-- Art. 6(1): confirming the identity of a person found by an alphanumeric or fingerprint
      search. -/
  | confirmIdentity
  /-- Art. 6(2) and 7(6): identifying a person by a facial image search. -/
  | identify
  deriving DecidableEq, Repr

/-- Art. 6: facial images identify persons only once the delegated act of Art. 6(2) is in force.
    -/
def facialUseAllowed (delegatedActInForce : Bool) : FacialUse → Bool
  | .confirmIdentity => true
  | .identify => delegatedActInForce

/-- Art. 7(7): a data record as seen by the search. -/
structure DataRecord where
  /-- Art. 5(1)(a)(i): code of the convicting Member State. -/
  convictingState : String
  /-- Art. 5(2) and 7(7): reference number. -/
  reference : String
  /-- Art. 3(10): identity information, abstracted as a key. -/
  identity : String
  /-- Art. 5(1)(c): flag. -/
  flagged : Bool
  deriving DecidableEq, Repr

/-- Art. 7(7) and (8): the outcome of a search. -/
inductive Outcome where
  /-- Art. 7(7): hit, with the Member States holding information and the reference numbers. -/
  | hit (states : List (String × String))
  /-- Art. 7(8): no hit. -/
  | noHit
  deriving DecidableEq, Repr

/-- Art. 3(14): the matches of a query, as pairs of Member State and reference number. -/
def hits (db : List DataRecord) (q : String) : List (String × String) :=
  (db.filter (fun r => r.identity == q)).map (fun r => (r.convictingState, r.reference))

/-- Art. 7(7) and (8): the central system answers automatically with a hit or a no-hit. -/
def search (db : List DataRecord) (q : String) : Outcome :=
  if hits db q = [] then .noHit else .hit (hits db q)

/-- Arts. 7a to 7c: a search by a given accessor reaches only the records it may access. -/
def searchAs (a : Accessor) (db : List DataRecord) (q : String) : Outcome :=
  search (db.filter fun r => recordAccessible a r.flagged) q

/-- Art. 7(7): every Member State returned holds a matching record. -/
theorem hits_sound (db : List DataRecord) (q s ref : String) (h : (s, ref) ∈ hits db q) :
    ∃ r ∈ db, r.identity = q ∧ r.convictingState = s := by
  simp only [hits, List.mem_map, List.mem_filter, beq_iff_eq, Prod.mk.injEq] at h
  obtain ⟨r, ⟨hr, hq⟩, hs, _⟩ := h
  exact ⟨r, hr, hq, hs⟩

/-- Art. 7(8): a no-hit means that no record matches. -/
theorem noHit_sound (db : List DataRecord) (q : String) (h : search db q = .noHit) :
    ∀ r ∈ db, r.identity ≠ q := by
  intro r hr hq
  have hmem : (r.convictingState, r.reference) ∈ hits db q := by
    simp only [hits, List.mem_map, List.mem_filter, beq_iff_eq]
    exact ⟨r, ⟨hr, hq⟩, rfl⟩
  by_cases hm : hits db q = []
  · rw [hm] at hmem; simp at hmem
  · simp [search, hm] at h

/-- Arts. 7a(2), 7b(1) and 7c: every Member State returned to a VIS, ETIAS or screening body
    holds a matching flagged record. -/
theorem searchAs_flagged (a : Accessor) (ha : a.flaggedOnly = true) (db : List DataRecord)
    (q s ref : String) (h : (s, ref) ∈ hits (db.filter fun r => recordAccessible a r.flagged) q) :
    ∃ r ∈ db, r.identity = q ∧ r.convictingState = s ∧ r.flagged = true := by
  obtain ⟨r, hr, hq, hs⟩ := hits_sound _ q s ref h
  rw [List.mem_filter] at hr
  refine ⟨r, hr.1, hq, hs, ?_⟩
  cases hf : r.flagged with
  | true => rfl
  | false => simp [recordAccessible, hf, ha] at hr

/-- Art. 7(7): uses of the result of a search. -/
inductive ResultUse where
  /-- Art. 7(7)(a): request under Art. 6 of Framework Decision 2009/315/JHA. -/
  | frameworkDecisionRequest
  /-- Art. 7(7)(b): request under Art. 17(3). -/
  | eurojustConsentRequest
  /-- Art. 7(7)(c): the VIS objective. -/
  | vis
  /-- Art. 7(7)(d): the ETIAS objective. -/
  | etias
  /-- Art. 7(7)(e): the screening security check. -/
  | screening
  /-- Any other use. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 7(7): the result is used only for the five listed purposes. -/
def ResultUse.lawful : ResultUse → Bool
  | .other => false
  | _ => true

/-- Art. 14: the purpose for which an Union body accesses ECRIS-TCN. -/
inductive AgencyPurpose where
  /-- Art. 14(1): Eurojust, implementation of Art. 17. -/
  | eurojustArt17
  /-- Art. 14(1): Eurojust, tasks under Art. 2 of Regulation (EU) 2018/1727. -/
  | eurojustTasks
  /-- Art. 14(2): Europol, a point of Art. 4(1) of Regulation (EU) 2016/794 (as a letter). -/
  | europolTask (point : Char)
  /-- Art. 14(3): the EPPO, tasks under Art. 4 of Regulation (EU) 2017/1939. -/
  | eppoTasks
  deriving DecidableEq, Repr

/-- Art. 14: direct access for the listed purposes; for Europol only points (a) to (e) and (h)
    of Art. 4(1) of Regulation (EU) 2016/794. -/
def agencyAccess (a : Accessor) (p : AgencyPurpose) : Bool :=
  match a, p with
  | .eurojust, .eurojustArt17 | .eurojust, .eurojustTasks | .eppo, .eppoTasks => true
  | .europol, .europolTask c => c ∈ ['a', 'b', 'c', 'd', 'e', 'h']
  | _, _ => false

/-- Arts. 15 and 16(b): agency staff process data only if on the list of authorised staff and
    trained beforehand. -/
def staffMayProcess (onList trained : Bool) : Bool := onList && trained

/-- Art. 17(1): a request from a third country or international organisation is made to Eurojust
    for criminal proceedings on the Annex form. -/
def art17Admissible (forCriminalProceedings standardForm : Bool) : Bool :=
  forCriminalProceedings && standardForm

/-- Art. 17(3) and (4): Eurojust's answer to a third country or international organisation. -/
inductive Art17Reply where
  /-- Art. 17(3): names of the Member States that consented. -/
  | stateNames (states : List String)
  /-- Art. 17(4): the procedure is completed, without any indication. -/
  | procedureCompleted
  deriving DecidableEq, Repr

/-- Art. 17(3) and (4): Eurojust names only the Member States with a hit that consent. -/
def art17Reply (hitStates : List String) (consents : String → Bool) : Art17Reply :=
  if hitStates.filter consents = [] then .procedureCompleted
  else .stateNames (hitStates.filter consents)

/-- Art. 17(3): only Member States that hold information and consent are named. -/
theorem art17_named_consented (hs : List String) (c : String → Bool) (l : List String)
    (h : art17Reply hs c = .stateNames l) : ∀ s ∈ l, s ∈ hs ∧ c s = true := by
  intro s hsl
  unfold art17Reply at h
  split at h
  · cases h
  · cases h; exact List.mem_filter.mp hsl

/-- Art. 17(4): a hit without consent cannot be told apart from no hit. -/
theorem art17_no_consent_like_no_hit (hs : List String) :
    art17Reply hs (fun _ => false) = art17Reply [] (fun _ => false) := by
  simp [art17Reply]

/-- Art. 18: information from ECRIS-TCN goes to a third country, an international organisation
    or a private party only through Art. 17(3). -/
def thirdPartyDisclosureAllowed (underArt17_3 : Bool) : Bool := underArt17_3

/-! ## Opinion after a screening hit (Art. 7c) -/

/-- Art. 7c, third paragraph: place of the screening. -/
inductive ScreeningPlace where
  /-- Screening on the territory of the Member State. -/
  | territory
  /-- Screening at the external borders. -/
  | externalBorder
  deriving DecidableEq, Repr

/-- Art. 7c: two days on the territory, three days at the external borders. -/
def opinionDays : ScreeningPlace → Nat
  | .territory => 2
  | .externalBorder => 3

/-- Art. 7c with Regulation 1182/71: the day at whose end the opinion is due. -/
def opinionDeadline (hol : List Date) (hit : Date) (pl : ScreeningPlace) : Nat :=
  periodEnd hol hit (.days (opinionDays pl))

/-- Art. 7c: whether there are security grounds to be taken into account, given the opinion
    (date of receipt and whether it finds a threat), if any. -/
def securityGrounds (hol : List Date) (hit : Date) (pl : ScreeningPlace)
    (opinion : Option (Date × Bool)) : Bool :=
  match opinion with
  | none => false
  | some (received, threat) => threat && decide (received.toDays ≤ opinionDeadline hol hit pl)

/-- Art. 7c: without an opinion, there are no security grounds to be taken into account. -/
theorem silence_no_grounds (hol : List Date) (hit : Date) (pl : ScreeningPlace) :
    securityGrounds hol hit pl none = false := rfl

/-- Art. 7c: a late opinion counts as no opinion. -/
theorem late_no_grounds (hol : List Date) (hit received : Date) (pl : ScreeningPlace) (t : Bool)
    (h : opinionDeadline hol hit pl < received.toDays) :
    securityGrounds hol hit pl (some (received, t)) = false := by
  have : ¬ received.toDays ≤ opinionDeadline hol hit pl := by omega
  simp [securityGrounds, this]

/-- Art. 7c: the deadline is never shorter than the two or three days. -/
theorem opinionDeadline_ge (hol : List Date) (hit : Date) (pl : ScreeningPlace) :
    hit.toDays + opinionDays pl ≤ opinionDeadline hol hit pl :=
  lastDay_le_periodEnd hol hit (.days (opinionDays pl))

/-! ## Retention, modification and erasure (Arts. 8 and 9) -/

/-- Art. 8(2): what happens to a record when convictions are erased from the criminal record. -/
inductive ErasureAction where
  /-- Art. 8(1): the record is kept. -/
  | keep
  /-- Art. 8(2), second sentence: only the flag is removed. -/
  | removeFlag
  /-- Art. 8(2), first sentence: the whole record is erased, with fingerprints, facial images and
      flags. -/
  | eraseRecord
  deriving DecidableEq, Repr

/-- Art. 8(1) and (2): the record lives as long as conviction data are in the criminal record;
    the flag goes when the flagged convictions are erased but others remain. -/
def erasureAction (anyConvictionStored hasFlag flaggedConvictionStored : Bool) : ErasureAction :=
  if !anyConvictionStored then .eraseRecord
  else if hasFlag && !flaggedConvictionStored then .removeFlag
  else .keep

/-- Art. 8(2): erasure no later than one month after expiry of the retention period. -/
def erasureDeadline (expiry : Date) : Date := expiry.addMonths 1

/-- Art. 8(1): a record is never erased while a conviction remains in the criminal record. -/
theorem kept_while_stored (f s : Bool) : erasureAction true f s ≠ .eraseRecord := by
  cases f <;> cases s <;> decide

/-- Art. 8(2): once no conviction is stored, the whole record goes. -/
theorem erased_when_none (f s : Bool) : erasureAction false f s = .eraseRecord := rfl

/-- Art. 8(2): the erasure deadline is not before expiry. -/
theorem erasureDeadline_after (e : Date) (h : e.Valid) :
    e.toDays ≤ (erasureDeadline e).toDays :=
  Date.toDays_le_addMonths h 1

/-- Art. 9(3) and (4): steps of the accuracy and lawfulness procedure. -/
inductive Step where
  /-- Art. 9(4), first subparagraph: another Member State contacts the convicting Member State. -/
  | contactConvictingState
  /-- Art. 9(3)(a) and 9(4)(a): immediately launch a check. -/
  | launchCheck
  /-- Art. 9(3)(b) and 9(4)(b): rectify or erase without undue delay. -/
  | rectifyOrErase
  /-- Art. 9(4)(c): inform the other Member State of the action or of the reasons for none. -/
  | informOtherState
  deriving DecidableEq, Repr

/-- Art. 9(3) and (4): the steps, depending on who has the doubt and whether the check confirms
    it. -/
def art9Steps (doubtByConvictingState confirmed : Bool) : List Step :=
  (if doubtByConvictingState then [] else [.contactConvictingState]) ++ [.launchCheck] ++
    (if confirmed then [.rectifyOrErase] else []) ++
    (if doubtByConvictingState then [] else [.informOtherState])

/-- Art. 9(4)(c): the other Member State is always informed, even if nothing is changed. -/
theorem art9_inform (c : Bool) : .informOtherState ∈ art9Steps false c := by
  cases c <;> decide

/-! ## Data protection (Arts. 25 and 31) -/

open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays addWorkingDays_isWorking)

/-- Art. 25(2): a request received by another Member State is forwarded within 10 working days.
    -/
def forwardingDeadline (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 10

/-- Art. 25(2): the forwarding deadline is at least 10 days after receipt. -/
theorem forwardingDeadline_ge (hol : List Date) (received : Date) :
    received.toDays + 10 ≤ forwardingDeadline hol received :=
  le_addWorkingDays hol _ 10

/-- Art. 25(2): the forwarding deadline falls on a working day. -/
theorem forwardingDeadline_working (hol : List Date) (received : Date) :
    isWorkingDay hol (forwardingDeadline hol received) = true :=
  addWorkingDays_isWorking hol _ 9

/-- Art. 25(3) to (5): outcome of a request for rectification or erasure. -/
inductive Art25Outcome where
  /-- Art. 25(3): rectify or erase under Art. 9 and confirm in writing. -/
  | rectifyOrErase
  /-- Art. 25(4) and (5): reasoned decision in writing, with information on remedies. -/
  | reasonedRefusal
  deriving DecidableEq, Repr

/-- Art. 25(3) and (4): the convicting Member State rectifies or erases inaccurate or unlawfully
    processed data, and otherwise adopts a reasoned decision. -/
def art25Outcome (inaccurateOrUnlawful : Bool) : Art25Outcome :=
  if inaccurateOrUnlawful then .rectifyOrErase else .reasonedRefusal

/-- Art. 25(7): records of forwarded requests are erased three years after their creation. -/
def requestRecordErasure (created : Date) : Date := created.addMonths 36

/-- Art. 31(2): the content of a log. -/
structure LogEntry where
  /-- Art. 31(2)(a): purpose of the request. -/
  purpose : Bool
  /-- Art. 31(2)(b): data transmitted. -/
  dataTransmitted : Bool
  /-- Art. 31(2)(c): national file reference. -/
  nationalFileReference : Bool
  /-- Art. 31(2)(d): date and exact time. -/
  dateAndTime : Bool
  /-- Art. 31(2)(e): data used for a query. -/
  queryData : Bool
  /-- Art. 31(2)(f): identifying mark of the official. -/
  officialMark : Bool
  deriving DecidableEq, Repr

/-- Art. 31(2): a log shows all six items. -/
def LogEntry.complete (l : LogEntry) : Bool :=
  l.purpose && l.dataTransmitted && l.nationalFileReference && l.dateAndTime && l.queryData &&
    l.officialMark

/-- Art. 31(4): logs are erased after three years, unless required for monitoring procedures
    already begun (`none`). -/
def logErasure (created : Date) (monitoringBegun : Bool) : Option Date :=
  if monitoringBegun then none else some (created.addMonths 36)

end EuLaw.CriminalProcedure.ECRISTCN
