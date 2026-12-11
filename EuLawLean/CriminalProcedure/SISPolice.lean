import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.Breach

/-!
# Regulation (EU) 2018/1862: the Schengen Information System in police and judicial cooperation

Source: Regulation (EU) 2018/1862 of the European Parliament and of the Council of 28 November 2018
on the establishment, operation and use of the Schengen Information System (SIS) in the field of
police cooperation and judicial cooperation in criminal matters, amending and repealing Council
Decision 2007/533/JHA, and repealing Regulation (EC) No 1986/2006 of the European Parliament and
of the Council and Commission Decision 2010/261/EU, OJ L 312, 7.12.2018, p. 56, ELI
<http://data.europa.eu/eli/reg/2018/1862/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32018R1862>).

Version used: the consolidated version `02018R1862-20220801`, which incorporates Regulation (EU)
2019/818 (interoperability), Regulation (EU) 2021/1150 (ETIAS) and Regulation (EU) 2022/1190
(information alerts on third-country nationals entered on a proposal by Europol, Arts. 37a and
37b). CELLAR also records Regulation (EU) 2021/1133 (access from the VIS) as an amending act; it
is not listed in the consolidated version, its text was not read in this run, and nothing it may
insert (for instance an Art. 44(1)(g) or an Art. 50a, both absent from the consolidated text) is
modelled. Pending proposals were not checked against their text; none is modelled.

## Start of operations

Art. 79(2) required the Commission to set the start date by 28 December 2021. The Court of Justice
records, in paragraph 38 of C-326/25 (read in this run), that the repeal of Decision 2007/533/JHA
took effect on 7 March 2023 following Commission Implementing Decision (EU) 2023/201 of
30 January 2023 (OJ 2023 L 27, p. 29). The decision was therefore adopted after the deadline of
Art. 79(2) (`startDecision_after_deadline`). The date from which information alerts may be
entered (Art. 79(7)) is set by another Commission decision that was not read in this run; it is a
parameter.

## Checked figures and rules

* Art. 3(7) and (8): a hit is a confirmed match on which further action is requested; a flag
  suspends the validity of an alert at national level and may be added only to alerts for arrest,
  on missing and vulnerable persons, for discreet, inquiry and specific checks and to information
  alerts.
* Art. 20(3): the 26 data items (a) to (z) of an alert on a person, with the six warnings of
  point (j). Art. 22(1): minimum set (a) surname, (g) date of birth, (k) reason, (n) action, except
  for Art. 40 alerts; Art. 22(2): point (e) only when strictly necessary.
* Art. 21: proportionality, presumed for alerts related to terrorist offences (21(2)).
* Art. 23: one alert per person or object per Member State (23(2)); arrest alerts executed first
  where a person has alerts from several Member States, subject to Art. 25 (23(4)).
* Art. 24: flags for Arts. 26, 32, 36 and 37a alerts on the grounds of national law,
  international obligations or essential national interests; automatic notification of every new
  arrest alert (24(2)).
* Art. 25: request for a flag mandatory after a refusal to execute a European Arrest Warrant on a
  ground for non-execution where the flag has been required (25(1), first subparagraph); optional
  on release during the surrender process (25(1), second subparagraph) and where refusal is
  obvious (25(2)).
* Art. 26: arrest for surrender (European Arrest Warrant) or extradition; unavailability for
  searching during an ongoing operation only if (a) to (c) are met, for at most 48 hours,
  extendable by further periods of 48 hours if operationally necessary (26(4)); objects (a), (b),
  (c), (e), (g), (h), (j) and (k) of Art. 38(2) may be linked (26(5)).
* Art. 30: where an arrest cannot be made because of a flag, or for extradition alerts because an
  investigation is not completed, the action becomes communication of whereabouts.
* Art. 31: the alert with the copy of the warrant has the effect of a European Arrest Warrant
  (31(1)); otherwise it has the force of a request for provisional arrest (31(2)).
* Art. 32(1): five categories (a) to (e), (a) with two grounds; 32(7): notice four months before a
  child reaches majority; 32(8): objects (a), (b), (c), (e), (g), (h) and (k) may be linked.
* Art. 33: consultation for persons under protection ((a), (c), (d), (e)) (33(2)); decisions on
  children immediately and not later than 12 hours after the child was located (33(3)); consent of
  an adult for communication other than between competent authorities (33(4)).
* Art. 34(1): four categories (a) to (d) of persons sought for a judicial procedure; 34(2): objects
  as in Art. 32(8).
* Art. 36: objects (a), (b), (c), (e), (g), (h), (j), (k), (l) and non-cash means of payment
  (36(1)); grounds (a) to (c) of 36(3) and the national-security ground of 36(4).
* Art. 37: items (a) to (i) to collect (37(1)); discreet, inquiry and specific checks (37(3) to
  (5)); specific checks replaced by inquiry checks, and inquiry checks by discreet checks, where
  national law does not authorise them (37(6)).
* Art. 37a: Europol proposes only in the cases of 37a(3) and after both conditions of 37a(4);
  entry at the discretion of the Member State (37a(6)); outcome reported within 12 months of the
  proposal (37a(9)); Europol informs of incorrect or unlawful data not later than two working days
  after the evidence came to its attention (37a(11)); objects as in Art. 26(5) plus non-cash means
  of payment (37a(12)); Europol reports every six months (37a(14)). Art. 37b(1): items (a) to (f).
* Art. 38(2): 18 categories (a) to (r) of objects; trailers only with an unladen weight exceeding
  750 kg. Art. 39: seizure and contact with the issuing Member State.
* Art. 40: unknown wanted persons, dactyloscopic data only, very high degree of probability, no
  other identification possible.
* Art. 42(2): one to ten flat and one to ten rolled fingerprints, up to two palm prints; 42(3): DNA
  profiles only in Art. 32(1)(a) alerts, after a quality check and where other biometrics are not
  available or not suitable.
* Arts. 44 to 49: access by national authorities (44), vehicle registration services
  (45: Art. 38(2)(a), (b), (c), (m), (p)), boat and aircraft services (46: (e), (f), (h), (i)),
  firearms services (47: persons under Arts. 26 and 36, firearms), Europol (48) and Eurojust
  (49: Arts. 26, 32, 34, 38 and 40 only); government services directly, others through an Art. 44
  authority. Art. 48(5)(b): Europol deletes supplementary information one year after the alert;
  48(8): hits on information alerts and on terrorism alerts reported to Europol.
* Art. 53: review periods for alerts on persons: five years (Art. 26, Art. 32(1)(a) and (b)),
  three years (Arts. 34 and 40), one year (Art. 32(1)(c) to (e), Arts. 36 and 37a); shorter
  national periods (53(5)); extension after a recorded individual assessment (53(6)); automatic
  deletion with notice four months in advance (53(7)); 15 calendar days to reply to a SIRENE
  notice (53(9)).
* Art. 54: ten years for alerts on objects under Arts. 36 and 38; linked object alerts kept only as
  long as the alert on the person (54(3)).
* Art. 55: deletion grounds per category; linked object alerts deleted with the person (55(7)).
* Arts. 12(4), 18(4) and 64(2): logs deleted three years after creation; supplementary information
  deleted at the latest one year after the alert.
* Art. 79: entry into force on the twentieth day after publication (27 December 2018); provisions
  applying from entry into force (79(5)(a)), from 28 December 2019 (79(5)(b)) and from
  28 December 2020 (79(5)(c)); the rest from the start of operations.

## Case law (read on CELLAR in this run)

* C-326/25 (4 June 2026): Art. 39 imposes only the seizure and the contact with the issuing
  Member State; national rules on the surrender of the object to the issuing Member State are
  outside the scope of the Regulation (operative part; paragraph 58). Paragraph 38: start of
  operations on 7 March 2023.
* C-135/25 PPU Kachev (20 May 2025) concerns Directive 2016/343; in paragraph 56 the Court holds
  that "reasonable efforts" to locate an accused person who has travelled to another Member State
  require an Art. 34 alert. This is recorded as a comment only.

## Assumptions

* Review periods are computed with `Date.addMonths` from the day of entry (12 months a year); the
  four-month notice of Art. 53(7) is the date `12n - 4` months after entry, and the notice of
  Art. 32(7) is the date `12a - 4` months after birth, `a` being the national age of majority.
* An extension under Art. 53(6) starts a new review period of the same length from the day of the
  extension decision, which must lie within the current period.
* The "15 calendar days" of Art. 53(9) are counted from the day after receipt without the
  working-day extension of Art. 3(4) of Regulation 1182/71, since the text says "calendar".
* The "12 hours" of Art. 33(3) run from the minute the child was located (strict reading); the
  hour-based reading of Art. 3(1) of Regulation 1182/71 is at most 60 minutes later
  (`childDeadline_le_hourRule`).
* Art. 42(2): each count is at most its maximum and at least one print is present.
* Art. 26(4): the total unavailability is bounded by 48 hours times one plus the number of
  extensions, and any extension needs operational necessity.
* Art. 37(6): where specific checks are not authorised and inquiry checks are not authorised
  either, the specific check falls back to a discreet check.
* Qualitative conditions (necessity, proportionality, risk, reliability) are Boolean inputs.

Not modelled: the technical architecture and operation (Arts. 4 to 11, 13 to 17, 18b, 19), the
evaluation of Europol and Eurojust use (Art. 51), Arts. 50, 50b, 52, the general data processing
and data protection rules (Arts. 56 to 63, 65 to 73), statistics (Art. 74), committee and
delegation rules (Arts. 75, 76) and the amendments and repeal (Arts. 77, 78).
-/

namespace EuLaw.CriminalProcedure.SISPolice

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates (Art. 79) -/

/-- Art. 79(1): publication in OJ L 312 of 7 December 2018. -/
def published : Date := ⟨2018, 12, 7⟩

/-- Art. 79(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 79(2): deadline for the Commission decision setting the start of operations. -/
def startDecisionDeadline : Date := ⟨2021, 12, 28⟩

/-- Art. 79(2): adoption of Implementing Decision (EU) 2023/201 (C-326/25, paragraph 38). -/
def startDecisionAdopted : Date := ⟨2023, 1, 30⟩

/-- Art. 79(2) and (5): start of operations under this Regulation, 7 March 2023 (C-326/25,
    paragraph 38). -/
def startOfOperations : Date := ⟨2023, 3, 7⟩

/-- Art. 79(1): entry into force on 27 December 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 12, 27⟩ := by decide

/-- Art. 79(2): the start decision was adopted after the deadline of 28 December 2021. -/
theorem startDecision_after_deadline : startDecisionDeadline < startDecisionAdopted := by decide

/-- Art. 79(5): the groups of provisions by date of application. -/
inductive Provision where
  /-- Art. 79(5)(a): Arts. 4(4), 5, 8(4), 9(1), 9(5), 12(8), 15(7), 19, 20(4), 20(5), 26(6), 32(9),
      34(3), 36(6), 38(3), 38(4), 42(5), 43(4), 54(5), 62(4), 63(6), 74(7), 74(10), 75, 76,
      77(1) to (5), 79(3) and 79(4). -/
  | fromEntryIntoForce
  /-- Art. 79(5)(b): points (7) and (8) of Art. 77. -/
  | art77Points7And8
  /-- Art. 79(5)(c): point (6) of Art. 77. -/
  | art77Point6
  /-- Art. 79(5), first subparagraph: every other provision. -/
  | rest
  deriving DecidableEq, Repr

/-- Art. 79(5): date from which a group of provisions applies. -/
def Provision.appliesFrom : Provision → Date
  | .fromEntryIntoForce => entryIntoForce
  | .art77Points7And8 => ⟨2019, 12, 28⟩
  | .art77Point6 => ⟨2020, 12, 28⟩
  | .rest => startOfOperations

/-- Art. 79(5): whether a group of provisions applies on day `d`. -/
def applies (p : Provision) (d : Date) : Bool := decide (p.appliesFrom ≤ d)

/-- Art. 79(7): information alerts may be entered from the date set by the Commission decision,
    which is a parameter (`none` while no decision is known). -/
def informationAlertsAvailable (decisionDate : Option Date) (d : Date) : Bool :=
  match decisionDate with
  | none => false
  | some s => decide (s ≤ d) && applies .rest d

/-! ## Alert categories (Chapters VI to XI) -/

/-- Art. 20(1): the alert categories, by the article under which they are entered. -/
inductive Category where
  /-- Art. 26: arrest for surrender or extradition purposes. -/
  | arrest
  /-- Art. 32: missing persons and vulnerable persons to be prevented from travelling. -/
  | missing
  /-- Art. 34: persons sought to assist with a judicial procedure. -/
  | judicialProcedure
  /-- Art. 36: discreet, inquiry or specific checks. -/
  | checks
  /-- Art. 37a: information alerts on third-country nationals in the interest of the Union. -/
  | information
  /-- Art. 38: objects for seizure or use as evidence in criminal proceedings. -/
  | seizure
  /-- Art. 40: unknown wanted persons. -/
  | unknownWanted
  deriving DecidableEq, Repr

/-- Art. 32(1): the categories of missing and vulnerable persons. -/
inductive MissingCategory where
  /-- Art. 32(1)(a)(i): missing, to be placed under protection for their own protection. -/
  | protectionOwn
  /-- Art. 32(1)(a)(ii): missing, to be placed under protection to prevent a threat to public
      order or public security. -/
  | protectionPublicOrder
  /-- Art. 32(1)(b): missing, no need for protection. -/
  | noProtection
  /-- Art. 32(1)(c): child at risk of abduction by a parent, family member or guardian. -/
  | childAbduction
  /-- Art. 32(1)(d): child at risk of trafficking, forced marriage, gender-based violence,
      terrorism or armed conflict. -/
  | childTravel
  /-- Art. 32(1)(e): vulnerable person of age at risk of trafficking or gender-based violence. -/
  | vulnerableAdult
  deriving DecidableEq, Repr

/-- Art. 32(1)(a): the two protection grounds. -/
def MissingCategory.isPointA : MissingCategory → Bool
  | .protectionOwn | .protectionPublicOrder => true
  | _ => false

/-- Art. 32(1)(c) to (e): the categories of persons to be prevented from travelling. -/
def MissingCategory.preventTravel : MissingCategory → Bool
  | .childAbduction | .childTravel | .vulnerableAdult => true
  | _ => false

/-- Art. 33(2): persons to be placed under protection, points (a), (c), (d) and (e). -/
def MissingCategory.needsProtection (c : MissingCategory) : Bool := c != .noProtection

/-- Art. 32(1)(c) and (d) concern children only, Art. 32(1)(e) persons of age only; `none` means
    either. -/
def MissingCategory.childOnly : MissingCategory → Option Bool
  | .childAbduction | .childTravel => some true
  | .vulnerableAdult => some false
  | _ => none

/-- Art. 34(1)(a) to (d): persons sought to assist with a judicial procedure, whose place of
    residence or domicile is to be communicated. -/
inductive JudicialCategory where
  /-- (a) witnesses. -/
  | witness
  /-- (b) persons summoned or sought to be summoned to appear in criminal proceedings to account
      for acts for which they are prosecuted. -/
  | summoned
  /-- (c) persons to be served with a criminal judgment or other documents in such proceedings. -/
  | toBeServed
  /-- (d) persons to be served with a summons to report to serve a custodial penalty. -/
  | summonsToServePenalty
  deriving DecidableEq, Repr

/-- Art. 34(1): the four categories. -/
def judicialCategories : List JudicialCategory :=
  [.witness, .summoned, .toBeServed, .summonsToServePenalty]

/-- Art. 34(1): every Art. 34 alert serves to communicate a place of residence or domicile, which
    is the information requested under Art. 35. -/
def JudicialCategory.purposeIsResidence (_c : JudicialCategory) : Bool := true

/-- Art. 53: an alert on a person, with the Art. 32(1) category where relevant. -/
inductive PersonAlert where
  /-- Art. 26. -/
  | arrest
  /-- Art. 32, with its category under Art. 32(1). -/
  | missing (c : MissingCategory)
  /-- Art. 34. -/
  | judicialProcedure
  /-- Art. 36. -/
  | checks
  /-- Art. 37a. -/
  | information
  /-- Art. 40. -/
  | unknownWanted
  deriving DecidableEq, Repr

/-- Art. 20(1): the category of an alert on a person. -/
def PersonAlert.category : PersonAlert → Category
  | .arrest => .arrest
  | .missing _ => .missing
  | .judicialProcedure => .judicialProcedure
  | .checks => .checks
  | .information => .information
  | .unknownWanted => .unknownWanted

/-! ## Objects (Art. 38(2)) -/

/-- Art. 38(2)(a) to (r), plus the non-cash means of payment of Arts. 36(1) and 37a(12). -/
inductive ObjectKind where
  /-- (a) motor vehicles regardless of the propulsion system. -/
  | motorVehicle
  /-- (b) trailers with an unladen weight exceeding 750 kg. -/
  | trailer
  /-- (c) caravans. -/
  | caravan
  /-- (d) industrial equipment. -/
  | industrialEquipment
  /-- (e) boats. -/
  | boat
  /-- (f) boat engines. -/
  | boatEngine
  /-- (g) containers. -/
  | container
  /-- (h) aircraft. -/
  | aircraft
  /-- (i) aircraft engines. -/
  | aircraftEngine
  /-- (j) firearms. -/
  | firearm
  /-- (k) blank official documents. -/
  | blankDocument
  /-- (l) issued identity documents. -/
  | identityDocument
  /-- (m) vehicle registration certificates and number plates. -/
  | registrationCertificate
  /-- (n) banknotes (registered notes) and false banknotes. -/
  | banknote
  /-- (o) items of information technology. -/
  | itItem
  /-- (p) identifiable component parts of motor vehicles. -/
  | vehiclePart
  /-- (q) identifiable component parts of industrial equipment. -/
  | equipmentPart
  /-- (r) other identifiable objects of high value. -/
  | highValue
  /-- Arts. 36(1) and 37a(12): non-cash means of payment (not an Art. 38(2) category). -/
  | nonCashPayment
  deriving DecidableEq, Repr

/-- Art. 38(2): the 18 categories of objects for seizure or use as evidence. -/
def art38Kinds : List ObjectKind :=
  [.motorVehicle, .trailer, .caravan, .industrialEquipment, .boat, .boatEngine, .container,
   .aircraft, .aircraftEngine, .firearm, .blankDocument, .identityDocument,
   .registrationCertificate, .banknote, .itItem, .vehiclePart, .equipmentPart, .highValue]

/-- Art. 38(2)(b): a trailer is a category of object only if its unladen weight exceeds 750 kg. -/
def trailerEligible (unladenKg : Nat) : Bool := unladenKg > 750

/-- Arts. 32(8) and 34(2): points (a), (b), (c), (e), (g), (h) and (k) of Art. 38(2). -/
def coreLinkable : List ObjectKind :=
  [.motorVehicle, .trailer, .caravan, .boat, .container, .aircraft, .blankDocument]

/-- Arts. 26(5), 32(8), 34(2), 36(1) and (5), 37a(12): object categories that may be linked to
    (or, for Art. 36, entered for checks with) an alert on a person, in order to locate the person
    or for the checks. -/
def linkable : PersonAlert → ObjectKind → Bool
  | .arrest, o => coreLinkable.contains o || o == .firearm
  | .missing _, o => coreLinkable.contains o
  | .judicialProcedure, o => coreLinkable.contains o
  | .checks, o => coreLinkable.contains o || o == .firearm || o == .identityDocument ||
      o == .nonCashPayment
  | .information, o => coreLinkable.contains o || o == .firearm || o == .nonCashPayment
  | .unknownWanted, _ => false

/-- Art. 40: no object may be linked to an alert on an unknown wanted person. -/
theorem unknownWanted_links_nothing (o : ObjectKind) : linkable .unknownWanted o = false := rfl

/-- Arts. 26(5) and 36(1): the objects linkable to any alert are linkable to an alert for
    checks, which has the widest list. -/
theorem linkable_checks_widest (p : PersonAlert) (o : ObjectKind) (h : linkable p o = true) :
    linkable .checks o = true := by
  cases p <;> cases o <;> simp_all [linkable, coreLinkable]

/-- Art. 26(5) and Art. 32(8): firearms may be linked to an arrest alert but not to an alert on a
    missing person. -/
theorem firearm_arrest_not_missing (c : MissingCategory) :
    linkable .arrest .firearm = true ∧ linkable (.missing c) .firearm = false :=
  ⟨rfl, by cases c <;> rfl⟩

/-! ## Data (Arts. 20 and 22) and biometrics (Art. 42) -/

/-- Art. 20(3)(a) to (z): the data an alert on a person may contain. -/
inductive DataItem where
  /-- (a) -/ | surname
  /-- (b) -/ | forename
  /-- (c) -/ | nameAtBirth
  /-- (d) -/ | previousNames
  /-- (e) specific, objective physical characteristics not subject to change. -/
  | physicalCharacteristics
  /-- (f) -/ | placeOfBirth
  /-- (g) -/ | dateOfBirth
  /-- (h) -/ | gender
  /-- (i) -/ | nationalities
  /-- (j) the warnings of points (i) to (vi). -/
  | warnings
  /-- (k) -/ | reason
  /-- (l) -/ | authority
  /-- (m) -/ | decisionReference
  /-- (n) -/ | action
  /-- (o) links under Art. 63. -/
  | links
  /-- (p) -/ | offenceType
  /-- (q) -/ | registrationNumber
  /-- (r) categorisation of the case, only for Art. 32(1) alerts. -/
  | caseType
  /-- (s) -/ | idCategory
  /-- (t) -/ | idCountry
  /-- (u) -/ | idNumber
  /-- (v) -/ | idIssueDate
  /-- (w) photographs and facial images. -/
  | photograph
  /-- (x) DNA profiles under Art. 42(3). -/
  | dnaProfile
  /-- (y) -/ | dactyloscopic
  /-- (z) a copy of the identification documents. -/
  | idCopy
  deriving DecidableEq, Repr

/-- Art. 20(3)(j)(i) to (vi): the warnings. -/
inductive Warning where
  /-- (i) -/ | armed
  /-- (ii) -/ | violent
  /-- (iii) -/ | absconded
  /-- (iv) -/ | suicideRisk
  /-- (v) -/ | publicHealthThreat
  /-- (vi) involvement in an activity under Arts. 3 to 14 of Directive (EU) 2017/541. -/
  | terrorism
  deriving DecidableEq, Repr

/-- Art. 22(1): the minimum data set, points (a), (g), (k) and (n) of Art. 20(3). -/
def minimumData : List DataItem := [.surname, .dateOfBirth, .reason, .action]

/-- Arts. 20, 22 and 40, 42(3): an alert on a person as entered. -/
structure PersonEntry where
  /-- The kind of alert. -/
  alert : PersonAlert
  /-- The data items entered. -/
  data : List DataItem
  /-- Art. 22(2): point (e) data strictly necessary for identification. -/
  physicalStrictlyNecessary : Bool
  /-- Art. 42(3): DNA quality check performed. -/
  dnaQualityChecked : Bool
  /-- Art. 42(3): photographs, facial images or dactyloscopic data not available or not suitable. -/
  otherBiometricsUnsuitable : Bool
  deriving Repr

/-- Arts. 20(3)(r), 22 and 42(3): whether the data of an alert on a person may be entered. An
    Art. 40 alert contains only dactyloscopic data. -/
def PersonEntry.valid (e : PersonEntry) : Bool :=
  match e.alert with
  | .unknownWanted => e.data.contains .dactyloscopic && e.data.all (· == .dactyloscopic)
  | a =>
    minimumData.all e.data.contains &&
    (!e.data.contains .physicalCharacteristics || e.physicalStrictlyNecessary) &&
    (!e.data.contains .caseType || a.category == .missing) &&
    (!e.data.contains .dnaProfile ||
      (match a with
       | .missing c => c.isPointA
       | _ => false) && e.dnaQualityChecked && e.otherBiometricsUnsuitable)

/-- Art. 22(1): an alert other than under Art. 40 lacking the surname cannot be entered. -/
theorem valid_needs_surname (e : PersonEntry) (h : e.alert ≠ .unknownWanted)
    (hv : e.valid = true) : e.data.contains .surname = true := by
  rcases e with ⟨a, data, p, q, r⟩
  cases a <;> simp_all [PersonEntry.valid, minimumData]

/-- Art. 42(3): a DNA profile is never valid in an arrest alert. -/
theorem no_dna_in_arrest (e : PersonEntry) (ha : e.alert = .arrest)
    (hd : e.data.contains .dnaProfile = true) : e.valid = false := by
  rcases e with ⟨a, data, p, q, r⟩
  simp only at ha hd
  subst ha
  simp only [PersonEntry.valid, hd, Bool.not_true, Bool.false_or, Bool.false_and, Bool.and_false]

/-- Art. 42(2): one to ten flat and one to ten rolled fingerprints, up to two palm prints; at least
    one print (assumption). -/
def fingerprintSetValid (flat rolled palms : Nat) : Bool :=
  flat ≤ 10 && rolled ≤ 10 && palms ≤ 2 && flat + rolled + palms ≥ 1

/-! ## Proportionality and compatibility (Arts. 21 and 23) -/

/-- Art. 21: an alert may be entered (or extended) when the case is adequate, relevant and
    important enough, which is presumed for alerts related to terrorist offences (21(2)). -/
def proportionate (terrorismRelated assessedImportantEnough : Bool) : Bool :=
  terrorismRelated || assessedImportantEnough

/-- Art. 23(2): a Member State may enter a new alert on a person or object only if it has none on
    that person or object; for alerts of other Member States, compatibility is checked under
    23(3). -/
def mayEnterNew (ownExisting : Nat) (incompatibleWithOthers : Bool) (agreed : Bool) : Bool :=
  ownExisting == 0 && (!incompatibleWithOthers || agreed)

/-- Art. 23(4), second subparagraph: among the alerts of several Member States on a person, an
    unflagged arrest alert is executed first (subject to Art. 25). -/
def priorityAlert (alerts : List PersonAlert) (arrestFlagged : Bool) : Option PersonAlert :=
  if alerts.contains .arrest && !arrestFlagged then some .arrest else none

/-! ## Flags (Arts. 24 and 25) -/

/-- Arts. 3(8) and 24(1): a flag may be added to alerts under Arts. 26, 32, 36 and 37a only. -/
def flaggable : Category → Bool
  | .arrest | .missing | .checks | .information => true
  | _ => false

/-- Art. 24(1): the grounds for requiring a flag. -/
inductive FlagGround where
  /-- Incompatible with national law. -/
  | nationalLaw
  /-- Incompatible with international obligations. -/
  | internationalObligations
  /-- Incompatible with essential national interests. -/
  | essentialInterests
  deriving DecidableEq, Repr

/-- Art. 24(1): a Member State may require a flag on a flaggable alert on any of the three grounds. -/
def mayRequireFlag (c : Category) (_g : FlagGround) : Bool := flaggable c

/-- Art. 24(2): all Member States are notified automatically of new alerts under Art. 26. -/
def autoNotified (c : Category) : Bool := c == .arrest

/-- Art. 25: events in the execution of a European Arrest Warrant. -/
inductive EAWEvent where
  /-- Art. 25(1), first subparagraph: execution refused on a ground for non-execution. -/
  | refused
  /-- Art. 25(1), second subparagraph: release during the surrender process. -/
  | released
  /-- Art. 25(2): refusal obvious, on a general instruction or in a specific case. -/
  | obviousRefusal
  deriving DecidableEq, Repr

/-- Art. 25(1), first subparagraph: a flag must be requested after a refusal where its addition
    has been required. -/
def mustRequestFlag (e : EAWEvent) (flagRequired : Bool) : Bool := e == .refused && flagRequired

/-- Art. 25: in each of the three events a Member State may request a flag. -/
def mayRequestFlag (_e : EAWEvent) : Bool := true

/-- Art. 25: a mandatory request is always a permitted one. -/
theorem must_implies_may (e : EAWEvent) (r : Bool) (_h : mustRequestFlag e r = true) :
    mayRequestFlag e = true := rfl

/-- Arts. 24 and 34: alerts for a judicial procedure cannot be flagged. -/
theorem judicialProcedure_not_flaggable : flaggable .judicialProcedure = false := rfl

/-! ## Arrest (Arts. 26 to 31) -/

/-- Art. 26(1): purpose of an arrest alert. -/
inductive ArrestPurpose where
  /-- Surrender on the basis of a European Arrest Warrant (or an agreement under 26(2)). -/
  | surrender
  /-- Extradition. -/
  | extradition
  deriving DecidableEq, Repr

/-- Art. 30: the action taken on an arrest alert. -/
inductive ArrestAction where
  /-- Arrest. -/
  | arrest
  /-- Communication of the whereabouts of the person. -/
  | communicateWhereabouts
  deriving DecidableEq, Repr

/-- Art. 30: an arrest is converted into communication of whereabouts where a flag prevents it,
    or, for extradition, where an investigation has not been completed. -/
def arrestAction (p : ArrestPurpose) (flagged investigationCompleted : Bool) : ArrestAction :=
  if flagged then .communicateWhereabouts
  else if p == .extradition && !investigationCompleted then .communicateWhereabouts
  else .arrest

/-- Art. 30: a flagged alert never leads to an arrest. -/
theorem flagged_no_arrest (p : ArrestPurpose) (i : Bool) :
    arrestAction p true i = .communicateWhereabouts := rfl

/-- Art. 31: the legal effect of an arrest alert. -/
inductive LegalEffect where
  /-- Art. 31(1): same effect as a European Arrest Warrant. -/
  | europeanArrestWarrant
  /-- Art. 31(2): request for provisional arrest under Art. 16 of the European Convention on
      Extradition or Art. 15 of the Benelux Treaty. -/
  | provisionalArrestRequest
  /-- Art. 27(1): no copy of the warrant entered, so 31(1) does not apply. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 31: the alert with the copy of the warrant (Art. 27) has the effect of a European Arrest
    Warrant where Framework Decision 2002/584/JHA applies; otherwise the alert with the Art. 29
    data has the force of a request for provisional arrest. -/
def legalEffect (fdApplies warrantCopyEntered : Bool) : LegalEffect :=
  if fdApplies then (if warrantCopyEntered then .europeanArrestWarrant else .none)
  else .provisionalArrestRequest

/-- Art. 26(4): temporary unavailability of an arrest alert for an ongoing operation. -/
structure Unavailability where
  /-- 26(4)(a): the purpose cannot be achieved by other measures. -/
  noOtherMeasures : Bool
  /-- 26(4)(b): prior authorisation by the competent judicial authority. -/
  judicialAuthorisation : Bool
  /-- 26(4)(c): all Member States involved informed. -/
  allInformed : Bool
  /-- Number of further periods of 48 hours. -/
  extensions : Nat
  /-- Extension operationally necessary. -/
  operationallyNecessary : Bool
  /-- Total duration in minutes. -/
  minutes : Nat
  deriving Repr

/-- Art. 26(4): 48 hours in minutes. -/
def unavailabilityPeriod : Nat := 48 * 60

/-- Art. 26(4): whether the unavailability is lawful. -/
def Unavailability.lawful (u : Unavailability) : Bool :=
  u.noOtherMeasures && u.judicialAuthorisation && u.allInformed &&
  u.minutes ≤ unavailabilityPeriod * (u.extensions + 1) &&
  (u.extensions == 0 || u.operationallyNecessary)

/-- Art. 26(4): without an extension, lawful unavailability lasts at most 48 hours. -/
theorem unavailability_max (u : Unavailability) (h : u.lawful = true) (h0 : u.extensions = 0) :
    u.minutes ≤ 2880 := by
  simp only [Unavailability.lawful, Bool.and_eq_true, decide_eq_true_eq] at h
  have := h.1.2
  rw [h0] at this
  simpa [unavailabilityPeriod] using this

/-! ## Missing and vulnerable persons (Arts. 32 and 33) -/

/-- Art. 32(7): CS-SIS notifies the issuing Member State four months before the child reaches the
    age of majority under its national law. -/
def majorityNotice (birth : Date) (majorityAge : Nat) : Date := birth.addMonths (12 * majorityAge - 4)

/-- Art. 33(3): last minute for decisions on a located child, 12 hours after location (strict
    reading). -/
def childDecisionDeadline (locatedAt : Nat) : Nat := locatedAt + 12 * 60

/-- Art. 33(3): the strict deadline is never later than the Regulation 1182/71 reading. -/
theorem childDeadline_le_hourRule (t : Nat) :
    childDecisionDeadline t ≤ GDPR.Breach.hourPeriodEnd 12 t := by
  unfold childDecisionDeadline GDPR.Breach.hourPeriodEnd
  omega

/-- Art. 33(3): the Regulation 1182/71 reading is at most one hour later. -/
theorem hourRule_le_childDeadline (t : Nat) :
    GDPR.Breach.hourPeriodEnd 12 t ≤ childDecisionDeadline t + 60 := by
  unfold childDecisionDeadline GDPR.Breach.hourPeriodEnd
  omega

/-- Art. 33(4): data on a located missing person may be communicated to anyone other than the
    competent authorities only with the consent of a person of age. -/
def mayCommunicate (ofAge consent betweenCompetentAuthorities : Bool) : Bool :=
  betweenCompetentAuthorities || !ofAge || consent

/-- Art. 33(2): immediate consultation is required for persons under protection. -/
def consultationRequired (c : MissingCategory) : Bool := c.needsProtection

/-! ## Checks (Arts. 36 and 37) -/

/-- Art. 36(3) and (4): grounds for an alert on a person for checks. -/
structure ChecksGrounds where
  /-- 36(3)(a): clear indication of intent to commit or committing an offence under Art. 2(1) or
      (2) of Framework Decision 2002/584/JHA. -/
  intendsOrCommits : Bool
  /-- 36(3)(b): information needed for executing a custodial sentence or detention order. -/
  sentenceExecution : Bool
  /-- 36(3)(c): overall assessment, in particular of past offences. -/
  overallAssessment : Bool
  /-- 36(4): request of national-security authorities on a concrete indication. -/
  nationalSecurity : Bool
  deriving Repr

/-- Art. 36(3) and (4): one ground suffices. -/
def ChecksGrounds.allowed (g : ChecksGrounds) : Bool :=
  g.intendsOrCommits || g.sentenceExecution || g.overallAssessment || g.nationalSecurity

/-- Art. 36(4): an alert on the national-security ground must be reported to the other Member
    States. -/
def mustInformOthers (g : ChecksGrounds) : Bool := g.nationalSecurity

/-- Art. 37(3) to (5): the three kinds of checks, from the least to the most intrusive. -/
inductive CheckKind where
  /-- 37(3): discreet collection of information. -/
  | discreet
  /-- 37(4): interview of the person. -/
  | inquiry
  /-- 37(5): search of persons, vehicles, boats, aircraft, containers and objects. -/
  | specific
  deriving DecidableEq, Repr

/-- Helper for Art. 37(6): the rank of a check. -/
def CheckKind.rank : CheckKind → Nat
  | .discreet => 0
  | .inquiry => 1
  | .specific => 2

/-- Art. 37(6): the check carried out where national law of the executing Member State does not
    authorise specific or inquiry checks. -/
def performedCheck (requested : CheckKind) (specificAuthorised inquiryAuthorised : Bool) :
    CheckKind :=
  match requested with
  | .specific => if specificAuthorised then .specific else if inquiryAuthorised then .inquiry
                 else .discreet
  | .inquiry => if inquiryAuthorised then .inquiry else .discreet
  | .discreet => .discreet

/-- Art. 37(6): the check performed is never more intrusive than the check requested. -/
theorem performed_le_requested (r : CheckKind) (s i : Bool) :
    (performedCheck r s i).rank ≤ r.rank := by
  cases r <;> cases s <;> cases i <;> decide

/-- Art. 37(6): with both kinds authorised, the requested check is carried out. -/
theorem performed_eq_requested (r : CheckKind) : performedCheck r true true = r := by
  cases r <;> rfl

/-- Art. 37(1)(a) to (i): the information collected on a hit on an alert for checks. -/
inductive CheckInfo where
  /-- (a) -/ | located
  /-- (b) -/ | placeTimeReason
  /-- (c) -/ | route
  /-- (d) -/ | companions
  /-- (e) identity of the user of a document. -/
  | documentUser
  /-- (f) -/ | objectsUsed
  /-- (g) -/ | objectsCarried
  /-- (h) -/ | circumstances
  /-- (i) information sought under Art. 36(2). -/
  | additional
  deriving DecidableEq, Repr

/-- Art. 37b(1)(a) to (f): the information collected on a hit on an information alert, mapped to
    the Art. 37(1) items they repeat. -/
def informationAlertItems : List CheckInfo :=
  [.located, .placeTimeReason, .route, .companions, .objectsCarried, .circumstances]

/-- Art. 37b(4): an information alert is always executed as a discreet collection. -/
def informationAlertCheck : CheckKind := .discreet

/-! ## Information alerts (Arts. 37a and 37b) -/

/-- Art. 37a(1) to (4): a proposal by Europol. -/
structure EuropolProposal where
  /-- 37a(1): the person is a third-country national. -/
  thirdCountryNational : Bool
  /-- 37a(2): suspected involvement in terrorist offences or Annex I serious crime of Regulation
      (EU) 2016/794. -/
  seriousCrime : Bool
  /-- 37a(3)(a): factual indication of intent to commit or committing. -/
  factualIndication : Bool
  /-- 37a(3)(b): overall assessment, in particular of past offences. -/
  overallAssessment : Bool
  /-- 37a(4)(a): reliability of the source and accuracy confirmed. -/
  reliableAndAccurate : Bool
  /-- 37a(4)(b): a search in SIS disclosed no alert on the person. -/
  noExistingAlert : Bool
  deriving Repr

/-- Art. 37a(3) and (4): Europol may propose only in a case of 37a(3) and after both conditions of
    37a(4). -/
def EuropolProposal.mayPropose (p : EuropolProposal) : Bool :=
  p.thirdCountryNational && p.seriousCrime && (p.factualIndication || p.overallAssessment) &&
  p.reliableAndAccurate && p.noExistingAlert

/-- Art. 37a(6): the alert is entered at the discretion of the Member State, after its own
    verification. -/
def informationAlertEntered (p : EuropolProposal) (memberStateDecides : Bool) : Bool :=
  p.mayPropose && memberStateDecides

/-- Art. 37a(4)(b): no information alert where SIS already holds an alert on the person. -/
theorem no_information_alert_if_existing (p : EuropolProposal) (m : Bool)
    (h : p.noExistingAlert = false) : informationAlertEntered p m = false := by
  simp [informationAlertEntered, EuropolProposal.mayPropose, h]

/-- Art. 37a(9): last day for reporting the outcome of the verification, 12 months after the
    proposal (Regulation 1182/71). -/
def outcomeReportDeadline (hol : List Date) (proposal : Date) : Nat :=
  periodEnd hol proposal (.months 12)

/-- Art. 37a(11): Europol informs the issuing Member State not later than two working days after
    the evidence came to its attention. -/
def europolCorrectionDeadline (hol : List Date) (aware : Date) : Nat := secondWorkingDay hol aware

/-- Art. 37a(11): the deadline falls on a later day than the day of awareness. -/
theorem europolCorrection_after (hol : List Date) (aware : Date) :
    aware.toDays < europolCorrectionDeadline hol aware := by
  unfold europolCorrectionDeadline secondWorkingDay
  have h1 := le_nextWorkingDay hol (aware.toDays + 1)
  have h2 := le_nextWorkingDay hol (nextWorkingDay hol (aware.toDays + 1) + 1)
  omega

/-- Art. 37a(14): Europol reports to the Member States every six months. -/
def europolReportIntervalMonths : Nat := 6

/-- Art. 48(8): hits to report to Europol: every hit on an information alert (48(8)(a)), and hits
    on terrorism alerts unless reporting would jeopardise investigations, safety or essential
    security interests (48(8)(c)). -/
def reportHitToEuropol (c : Category) (terrorismRelated jeopardy : Bool) : Bool :=
  c == .information || (terrorismRelated && !jeopardy)

/-! ## Objects for seizure (Arts. 38 and 39) -/

/-- Art. 39(1) and C-326/25: the action required on a hit on an object alert is seizure and
    contact with the issuing Member State; the surrender of the object to the issuing Member State
    is governed by national law. -/
inductive ObjectAction where
  /-- Art. 39(1): seize the object under national law. -/
  | seize
  /-- Art. 39(1) and (2): contact the issuing Member State through supplementary information. -/
  | contactIssuer
  deriving DecidableEq, Repr

/-- Art. 39(1): the actions the Regulation requires. -/
def objectActions : List ObjectAction := [.seize, .contactIssuer]

/-- C-326/25, operative part: the surrender (repatriation) decision is outside the Regulation. -/
def repatriationGovernedByRegulation : Bool := false

/-! ## Access (Arts. 44 to 49) -/

/-- Arts. 44 to 49: who has access. -/
inductive Accessor where
  /-- Art. 44(1) and (2): national competent authorities. -/
  | nationalAuthority
  /-- Art. 44(3): national judicial authorities. -/
  | judicial
  /-- Art. 45: vehicle registration services. -/
  | vehicleRegistration
  /-- Art. 46: registration services for boats and aircraft. -/
  | boatAircraftRegistration
  /-- Art. 47: firearms registration services. -/
  | firearmsRegistration
  /-- Art. 48: Europol. -/
  | europol
  /-- Art. 49: national members of Eurojust and their assistants. -/
  | eurojust
  deriving DecidableEq, Repr

/-- Arts. 44 to 49: what is searched, an alert on a person or on an object, with its category. -/
inductive Target where
  /-- An alert on a person. -/
  | person (c : Category)
  /-- An alert on an object of kind `k`. -/
  | object (c : Category) (k : ObjectKind)
  deriving DecidableEq, Repr

/-- Arts. 44 to 49: whether an accessor may access and search an alert. -/
def mayAccess : Accessor → Target → Bool
  | .nationalAuthority, _ => true
  | .judicial, _ => true
  | .europol, _ => true
  | .eurojust, .person c => [Category.arrest, .missing, .judicialProcedure, .unknownWanted].contains c
  | .eurojust, .object c _ => c == .seizure
  | .vehicleRegistration, .object .seizure k =>
      [ObjectKind.motorVehicle, .trailer, .caravan, .registrationCertificate, .vehiclePart].contains k
  | .boatAircraftRegistration, .object .seizure k =>
      [ObjectKind.boat, .boatEngine, .aircraft, .aircraftEngine].contains k
  | .firearmsRegistration, .person c => c == .arrest || c == .checks
  | .firearmsRegistration, .object .seizure k => k == .firearm
  | _, _ => false

/-- Arts. 45(2) and (3), 46(2) and (3), 47(3) and (4): government services access directly;
    other services only through an Art. 44 authority. -/
def directAccess (a : Accessor) (governmentService : Bool) : Bool :=
  match a with
  | .vehicleRegistration | .boatAircraftRegistration | .firearmsRegistration => governmentService
  | _ => true

/-- Art. 49(1): Eurojust has no access to alerts for checks or to information alerts. -/
theorem eurojust_no_checks :
    mayAccess .eurojust (.person .checks) = false ∧
    mayAccess .eurojust (.person .information) = false := by decide

/-- Art. 45(1): vehicle registration services see no alert on persons. -/
theorem vehicleRegistration_no_persons (c : Category) :
    mayAccess .vehicleRegistration (.person c) = false := rfl

/-! ## Review periods (Arts. 53 and 54) -/

/-- Art. 53(2) to (4): review period in years of an alert on a person. -/
def PersonAlert.reviewYears : PersonAlert → Nat
  | .arrest => 5
  | .missing c => if c.preventTravel then 1 else 5
  | .judicialProcedure => 3
  | .unknownWanted => 3
  | .checks => 1
  | .information => 1

/-- Art. 53(5): review period in months, shortened by a national period if any. -/
def reviewMonths (p : PersonAlert) (national : Option Nat) : Nat :=
  match national with
  | none => 12 * p.reviewYears
  | some n => min n (12 * p.reviewYears)

/-- Art. 53(5): a national period never lengthens the period of the Regulation. -/
theorem reviewMonths_le (p : PersonAlert) (n : Option Nat) :
    reviewMonths p n ≤ 12 * p.reviewYears := by
  cases n <;> simp [reviewMonths]; omega

/-- Art. 53(2) to (4): every review period lies between one and five years. -/
theorem reviewYears_bounds (p : PersonAlert) : 1 ≤ p.reviewYears ∧ p.reviewYears ≤ 5 := by
  cases p with
  | missing c => cases c <;> decide
  | _ => decide

/-- Art. 53(2) to (4): an arrest alert has the longest and an alert for checks the shortest
    period. -/
theorem review_order :
    PersonAlert.checks.reviewYears < PersonAlert.judicialProcedure.reviewYears ∧
    PersonAlert.judicialProcedure.reviewYears < PersonAlert.arrest.reviewYears := by decide

/-- Art. 53(2) to (5) and (7): the day on which the review period of an alert entered on `entered`
    ends; the alert is deleted automatically after it unless extended. -/
def expiry (entered : Date) (p : PersonAlert) (national : Option Nat) : Date :=
  entered.addMonths (reviewMonths p national)

/-- Art. 53(7): the date of the automatic notice of scheduled deletion, four months before the
    end of the review period (to Europol too for information alerts). -/
def deletionNotice (entered : Date) (p : PersonAlert) (national : Option Nat) : Date :=
  entered.addMonths (reviewMonths p national - 4)

/-- Art. 53(7): Europol also receives the notice of scheduled deletion for information alerts. -/
def noticeToEuropol (p : PersonAlert) : Bool := p == .information

/-- Art. 53(2) to (5): a later entry never gives an earlier expiry. -/
theorem expiry_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) (p : PersonAlert)
    (n : Option Nat) : expiry a p n ≤ expiry b p n :=
  Date.addMonths_mono ha hb h _

/-- Art. 53(6): an extension decision. -/
structure Extension where
  /-- Day of the decision. -/
  decidedOn : Date
  /-- A comprehensive individual assessment was carried out and recorded. -/
  assessmentRecorded : Bool
  /-- The extension is necessary and proportionate. -/
  necessaryAndProportionate : Bool
  /-- The extension was communicated to CS-SIS. -/
  communicated : Bool
  deriving Repr

/-- Art. 53(6): the extension is valid if decided within the current review period after a
    recorded assessment, and necessary and proportionate. -/
def Extension.valid (e : Extension) (currentExpiry : Date) : Bool :=
  decide (e.decidedOn ≤ currentExpiry) && e.assessmentRecorded && e.necessaryAndProportionate

/-- Art. 53(6): the new end of the review period after an extension (assumption: a new period of
    the same length from the decision). -/
def extendedExpiry (e : Extension) (p : PersonAlert) (national : Option Nat) : Date :=
  expiry e.decidedOn p national

/-- Art. 53(7): whether an alert is deleted automatically on day `today`. -/
def deletedAutomatically (currentExpiry today : Date) (extensionCommunicated : Bool) : Bool :=
  decide (currentExpiry < today) && !extensionCommunicated

/-- Art. 53(9): last day for the authority to reply to a SIRENE notice, 15 calendar days after
    receipt. -/
def sireneReplyLastDay (receipt : Date) : Nat := receipt.toDays + 15

/-- Art. 53(9): the SIRENE Bureau ensures deletion if no reply arrived within the 15 days. -/
def sireneMustDelete (receipt today : Date) (replied : Bool) : Bool :=
  !replied && decide (sireneReplyLastDay receipt < today.toDays)

/-- Art. 54(2): review period in months of an alert on an object under Art. 36 or 38 (ten years). -/
def objectReviewMonths : Nat := 120

/-- Art. 54(2) and (3): end of the review period of an alert on an object; an object linked to an
    alert on a person under Arts. 26, 32, 34, 36 or 37a follows the alert on the person. -/
def objectExpiry (entered : Date) (linkedPersonExpiry : Option Date) : Date :=
  match linkedPersonExpiry with
  | some e => e
  | none => entered.addMonths objectReviewMonths

/-- Art. 54(3): a linked object alert is kept exactly as long as the alert on the person. -/
theorem linked_object_follows (entered e : Date) : objectExpiry entered (some e) = e := rfl

/-- Arts. 53 and 54: an unlinked object alert is reviewed after a longer period than any alert on
    a person. -/
theorem object_period_longest (p : PersonAlert) (n : Option Nat) :
    reviewMonths p n < objectReviewMonths := by
  have h1 := reviewMonths_le p n
  have h2 := (reviewYears_bounds p).2
  unfold objectReviewMonths
  omega

/-! ## Deletion (Art. 55) and related deadlines -/

/-- Art. 55: events that may end an alert. -/
inductive DeletionEvent where
  /-- 55(1): surrender or extradition. -/
  | surrendered
  /-- 55(1): revocation of the judicial decision. -/
  | judicialDecisionRevoked
  /-- 55(1) to (6): expiry under Art. 53. -/
  | expired
  /-- 55(2) to (6): decision of the competent authority of the issuing Member State. -/
  | issuingDecision
  /-- 55(2)(a)(i): case of a child resolved (located, repatriated, care decided). -/
  | caseResolved
  /-- 55(2)(b)(i): whereabouts of an adult ascertained. -/
  | whereaboutsAscertained
  /-- 55(2)(c)(i), (d)(i): placement under protection. -/
  | placedUnderProtection
  /-- 55(3)(a): whereabouts communicated to the issuing Member State. -/
  | whereaboutsCommunicated
  /-- 55(5)(a): seizure (or equivalent, or another procedure) after the follow-up exchange. -/
  | seized
  /-- 55(6)(a): identification of the person. -/
  | identified
  deriving DecidableEq, Repr

/-- Art. 55(1) to (6): whether an event is a deletion ground for an alert of category `c`; for
    Art. 32 alerts, `m` gives the Art. 32(1) category and `child` the age of the person. -/
def deletionGround (c : Category) (m : MissingCategory) (child : Bool) : DeletionEvent → Bool
  | .expired => true
  | .surrendered | .judicialDecisionRevoked => c == .arrest
  | .issuingDecision => c != .arrest
  | .caseResolved => c == .missing && child && !(m == .childTravel)
  | .whereaboutsAscertained => c == .missing && !child && m == .noProtection
  | .placedUnderProtection =>
      c == .missing && (m == .childTravel || m == .vulnerableAdult || (!child && m.isPointA))
  | .whereaboutsCommunicated => c == .judicialProcedure
  | .seized => c == .seizure
  | .identified => c == .unknownWanted

/-- Art. 55(1): an arrest alert is not deleted by a mere decision of the issuing authority; it
    ends with surrender, revocation of the judicial decision or expiry. -/
theorem arrest_not_by_decision (m : MissingCategory) (ch : Bool) :
    deletionGround .arrest m ch .issuingDecision = false := rfl

/-- Arts. 53(7) and 55: expiry ends every alert. -/
theorem expiry_always (c : Category) (m : MissingCategory) (ch : Bool) :
    deletionGround c m ch .expired = true := rfl

/-- Art. 55(7): a linked object alert is deleted when the alert on the person is deleted. -/
def linkedObjectDeleted (personDeleted : Bool) (linked : Bool) (ownGround : Bool) : Bool :=
  (linked && personDeleted) || ownGround

/-- Arts. 48(5)(b) and 64(2): last day for deleting supplementary information containing personal
    data, one year after the related alert was deleted. -/
def supplementaryDeletionLastDay (alertDeleted : Date) : Nat := (Period.years 1).lastDay alertDeleted

/-- Arts. 12(4) and 18(4): last day for keeping logs, three years after their creation, or after
    the deletion of the alert for logs including its history (unless 12(5) or 18(5) applies). -/
def logLastDay (start : Date) : Nat := (Period.years 3).lastDay start

/-- Arts. 48(5)(b) and 64(2): the last day for deleting supplementary information is not before
    the deletion of the alert. -/
theorem supplementary_after_deletion (d : Date) (hd : d.Valid) :
    d.toDays ≤ supplementaryDeletionLastDay d := by
  unfold supplementaryDeletionLastDay Period.lastDay
  exact Date.toDays_le_addMonths hd _

end EuLaw.CriminalProcedure.SISPolice
