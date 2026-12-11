import EuLawLean.Citizenship.Residence
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026

/-!
# Regulation (EU) 2025/1208: security of identity cards and residence documents

Council Regulation (EU) 2025/1208 of 12 June 2025 on strengthening the security of identity
cards of Union citizens and of residence documents issued to Union citizens and their family
members exercising their right of free movement, OJ L, 2025/1208, 20.6.2025,
ELI <http://data.europa.eu/eli/reg/2025/1208/oj>, CELEX 32025R1208. Legal basis: Art. 77(3)
TFEU, special legislative procedure.

## Version used

The original text (32025R1208), read on EUR-Lex on 11 December 2026: "In force", no
consolidated version and no amendment listed. No pending proposal is modelled.

Repeal and continuity. This Regulation takes over the content of Regulation (EU) 2019/1157,
which the Court of Justice annulled in Case C-61/22 while maintaining its effects for a period.
The text itself is silent on this: neither its recitals nor its articles mention Regulation
2019/1157, Case C-61/22 or any repeal, and it has no transitional article. The deadlines it
keeps (3 August 2026 and 3 August 2031, the reference date of 2 August 2021) are stated as its
own rules. Continuity between the two Regulations therefore follows from the judgment, not from
this text, and is not modelled.

## Checked figures and rules

* Art. 2: the five kinds of document covered, by reference to Arts. 4(3), 8, 10, 19 and 20 of
  Directive 2004/38/EC; provisional documents valid six months or less are excluded.
* Art. 3: ID-1 format, MRZ, ICAO Document 9303, points (c), (d), (f) and (g) of the Annex to
  Regulation 1030/2002, title, country code in a blue rectangle with 12 yellow stars, a highly
  secure storage medium with a facial image and two fingerprints, contactless access, separation
  of e-government data. Art. 3(7): children under 12 may be exempted from fingerprinting,
  children under 6 and persons for whom it is physically impossible are exempt.
* Art. 4(1): validity of at least five and at most 10 years; Art. 4(2): less than five years
  for minors and, in exceptional cases, special and limited circumstances; more than 10 years
  for persons aged 70 and above; Art. 4(3): 12 months or less where fingerprinting is
  temporarily physically impossible.
* Art. 5: cards not meeting Art. 3 cease to be valid at expiry or by 3 August 2031, whichever
  is earlier; cards without ICAO part 2 security or a functional MRZ at expiry or by
  3 August 2026; cards of persons aged 70 and above on 2 August 2021 that meet ICAO part 2 and
  have a functional MRZ only at expiry; Art. 5(3): the two kinds of functional MRZ.
* Art. 6: the eight items of minimum information on residence documents of Union citizens, and
  Art. 3(7) where fingerprints are taken.
* Art. 7: the uniform format of Regulation 1030/2002 for residence cards, the titles
  "Residence card" and "Permanent residence card" and the codes "Family Member EU Art 10 DIR
  2004/38/EC" and "Family Member EU Art 20 DIR 2004/38/EC" in data field [10].
* Art. 8: cards not meeting Art. 7 cease to be valid at expiry or by 3 August 2026; those
  without ICAO part 2 security or an ICAO MRZ are invalid; those meeting ICAO part 2 and points
  (c) and (g) of the Annex to Regulation 1030/2002 last until expiry or 3 August 2031.
* Art. 9(1): at least one central authority, one of them named as contact point.
* Art. 10: who may collect biometric identifiers, appearance in person at least once, and
  storage for personalisation no longer than 90 days from issue.
* Art. 11(6), (7): who may access the facial image and the fingerprints, for which purposes,
  consent for private entities, and no retention of fingerprints.
* Arts. 12(1) and 13(1): monitoring programme by 11 July 2026, evaluation by 11 July 2031.
* Art. 14(3): one printing body for identity cards and one for residence cards per Member State,
  possibly the same body, possibly shared between Member States.
* Art. 16: entry into force on the twentieth day following publication (10 July 2025); there is
  no separate date of application.

## Assumptions

* Ages are completed years at the date of application (Arts. 3(7), 4(2)); "minors" in
  Art. 4(2)(a) are persons under 18, the text leaving the age of majority to national law.
* Validity periods are whole months; expiry is `addMonths` from issue (Art. 4).
* A card is valid up to and including its expiry date and ceases to be valid at the start of
  a phase-out date: "by 3 August 2031" means that it is no longer valid on 3 August 2031
  (Arts. 5, 8). A card without an expiry date (some Member States issue such cards to older
  persons under Art. 4(2)(c)) has expiry `none`.
* "Aged 70 and above at 2 August 2021" (Art. 5(2)(b)) is computed from the date of birth with
  `addMonths`, so a person born on 2 August 1951 qualifies.
* Cards "invalid" under Art. 8(2)(a) are never valid on any date from the entry into force of
  this Regulation; the earlier deadline of Regulation 2019/1157 is not in the text.
* Art. 10(3): the 90 days run from the day after issue, so day 90 is the last day of storage.
* Security features, legal requirements, consent and necessity are Boolean inputs.

Not modelled: the subject matter (Art. 1), the national data and security features of
Art. 3(8) to (11) beyond the separation of e-government data, the Single Digital Gateway
(Art. 9(2)), the procedures and dignity safeguards of Art. 10(2), the general data protection
duties, controllers, supervisory authorities and liability (Art. 11(1) to (5)), the content of
the monitoring programme and of the evaluation report (Arts. 12(2), (3), 13(1)(a) to (e),
13(2)), the implementing acts and their secrecy (Art. 14(1), (2)) and the committee
(Art. 15).
-/

namespace EuLaw.Citizenship.IdentityCards

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates (Arts. 5, 8, 12, 13 and 16) -/

/-- Publication in the OJ L series as 2025/1208 on 20 June 2025. -/
def published : Date := ⟨2025, 6, 20⟩

/-- Art. 16: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 16: entry into force on 10 July 2025. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2025, 7, 10⟩ := by decide

/-- Art. 16: the Regulation has no separate date of application; it applies from entry into
    force. -/
def application : Date := entryIntoForce

/-- Arts. 5(2)(a) and 8(1): the earlier phase-out date, 3 August 2026. -/
def phaseOut2026 : Date := ⟨2026, 8, 3⟩

/-- Arts. 5(1) and 8(2)(b): the later phase-out date, 3 August 2031. -/
def phaseOut2031 : Date := ⟨2031, 8, 3⟩

/-- Art. 5(2)(b): the date at which the holder's age of 70 is assessed, 2 August 2021. -/
def ageReferenceDate : Date := ⟨2021, 8, 2⟩

/-- Art. 12(1): the Commission's monitoring programme is due by 11 July 2026. -/
def monitoringProgrammeDue : Date := ⟨2026, 7, 11⟩

/-- Art. 13(1): the Commission's evaluation and report are due by 11 July 2031. -/
def evaluationDue : Date := ⟨2031, 7, 11⟩

/-- Arts. 5, 12, 13 and 16: the monitoring programme is due before the first phase-out date,
    and the evaluation before the last one. -/
theorem dates_in_order :
    entryIntoForce < monitoringProgrammeDue ∧ monitoringProgrammeDue < phaseOut2026 ∧
    phaseOut2026 < evaluationDue ∧ evaluationDue < phaseOut2031 := by decide

/-! ## Scope (Art. 2) -/

/-- Art. 2, first paragraph: the documents covered. -/
inductive DocumentKind where
  /-- Art. 2(a): identity card issued to a Member State's own national (Art. 4(3) of
      Directive 2004/38/EC). -/
  | identityCard
  /-- Art. 2(b): registration certificate of a Union citizen (Art. 8 of the Directive). -/
  | registrationCertificate
  /-- Art. 2(b): document certifying permanent residence of a Union citizen (Art. 19 of the
      Directive). -/
  | permanentResidenceDocument
  /-- Art. 2(c): residence card of a non-national family member (Art. 10 of the Directive). -/
  | residenceCard
  /-- Art. 2(c): permanent residence card of a non-national family member (Art. 20 of the
      Directive). -/
  | permanentResidenceCard
  deriving DecidableEq, Repr

/-- Art. 2: the article of Directive 2004/38/EC under which the document is issued. -/
def DocumentKind.directiveArticle : DocumentKind → Nat
  | .identityCard => 4
  | .registrationCertificate => 8
  | .permanentResidenceDocument => 19
  | .residenceCard => 10
  | .permanentResidenceCard => 20

/-- The chapter of the Regulation governing the document: II (identity cards, Arts. 3 to 5),
    III (residence documents of Union citizens, Art. 6) or IV (residence cards of family
    members, Arts. 7 and 8). -/
def DocumentKind.chapter : DocumentKind → Nat
  | .identityCard => 2
  | .registrationCertificate | .permanentResidenceDocument => 3
  | .residenceCard | .permanentResidenceCard => 4

/-- Art. 2(c): the holder is a family member who is not a national of a Member State. -/
def DocumentKind.forThirdCountryFamilyMember (k : DocumentKind) : Bool := k.chapter == 4

/-- Art. 2, second paragraph: the Regulation does not apply to identification documents issued
    on a provisional basis with a validity of six months or less. -/
def inScope (provisional : Bool) (validityMonths : Nat) : Bool :=
  !(provisional && decide (validityMonths ≤ 6))

/-- Art. 2, second paragraph: a provisional document valid seven months is covered. -/
theorem provisional_seven_months_in_scope : inScope true 7 = true := rfl

/-! ## Identity cards: format and biometrics (Art. 3) -/

/-- Art. 3: the features of an identity card relevant to its compliance. -/
structure CardFeatures where
  /-- Art. 3(1): produced in ID-1 format. -/
  id1Format : Bool
  /-- Art. 3(1): contains a machine-readable zone. -/
  mrz : Bool
  /-- Art. 3(1), (2): based on ICAO Document 9303, data elements as in its part 5. -/
  icao9303 : Bool
  /-- Art. 3(1): meets points (c), (d), (f) and (g) of the Annex to Regulation 1030/2002. -/
  annexPoints : Bool
  /-- Art. 3(3): title "Identity card" or a well-established national designation, and
      "Identity card" in at least one other official language of the Union. -/
  title : Bool
  /-- Art. 3(4): two-letter country code in negative in a blue rectangle encircled by 12
      yellow stars, on the front side. -/
  countryCodeFlag : Bool
  /-- Art. 3(5), (6): a highly secure, contactless storage medium. -/
  storageMedium : Bool
  /-- Art. 3(5): the facial image is stored. -/
  facialImage : Bool
  /-- Art. 3(5): the number of fingerprints stored. -/
  fingerprints : Nat
  /-- Art. 3(10): e-government or e-business data are stored on the card. -/
  eServicesData : Bool := false
  /-- Art. 3(10): such data are physically or logically separated from the biometric data. -/
  eServicesSeparated : Bool := true
  deriving DecidableEq, Repr

/-- Art. 3(7), first and second subparagraphs: the ages below which a child may be, and must
    be, exempted from fingerprinting. -/
def optionalExemptionAge : Nat := 12

/-- Art. 3(7), second subparagraph: children under 6 are exempt. -/
def mandatoryExemptionAge : Nat := 6

/-- Art. 3(7): fingerprints must be taken from an applicant of age `age`, where
    `exemptsUnder12` says that the Member State uses the option for children under 12 and
    `impossible` that fingerprinting is physically impossible. -/
def fingerprintsRequired (age : Nat) (exemptsUnder12 impossible : Bool) : Bool :=
  !impossible && decide (mandatoryExemptionAge ≤ age) &&
  (decide (optionalExemptionAge ≤ age) || !exemptsUnder12)

/-- Art. 3(7), second subparagraph: no child under 6 gives fingerprints. -/
theorem under_six_exempt (age : Nat) (h : age < 6) (e i : Bool) :
    fingerprintsRequired age e i = false := by
  unfold fingerprintsRequired mandatoryExemptionAge
  simp; omega

/-- Art. 3(5), (7): from the age of 12, fingerprints are always taken unless physically
    impossible, whatever the national choice. -/
theorem from_twelve_required (age : Nat) (h : 12 ≤ age) (e : Bool) :
    fingerprintsRequired age e false = true := by
  unfold fingerprintsRequired mandatoryExemptionAge optionalExemptionAge
  cases e <;> simp <;> omega

/-- Art. 3(1) to (5), (7) and (10): the card meets the requirements of Art. 3 for a holder who
    must give fingerprints (`fpRequired`) or not. -/
def CardFeatures.meetsArt3 (c : CardFeatures) (fpRequired : Bool) : Bool :=
  c.id1Format && c.mrz && c.icao9303 && c.annexPoints && c.title && c.countryCodeFlag &&
  c.storageMedium && c.facialImage &&
  (if fpRequired then c.fingerprints == 2 else true) &&
  (!c.eServicesData || c.eServicesSeparated)

/-! ## Identity cards: validity (Art. 4) -/

/-- Art. 4(1): minimum validity, five years, in months. -/
def minValidityMonths : Nat := 60

/-- Art. 4(1): maximum validity, 10 years, in months. -/
def maxValidityMonths : Nat := 120

/-- Art. 4(3): maximum validity where fingerprinting is temporarily impossible, in months. -/
def tempValidityMonths : Nat := 12

/-- Art. 4(2)(c): the age from which a validity above 10 years is allowed. -/
def olderPersonAge : Nat := 70

/-- Art. 4(2)(a): the age of majority (assumption, national law). -/
def majorityAge : Nat := 18

/-- The facts of an issue relevant to Art. 4. -/
structure Issue where
  /-- Art. 4(2)(a), (c): the applicant's age in completed years. -/
  age : Nat
  /-- Art. 4(2)(b): an exceptional case of special and limited circumstances, the validity
      being limited in compliance with Union and national law. -/
  special : Bool := false
  /-- Art. 4(3): fingerprinting of any finger is temporarily physically impossible. -/
  temporarilyNoFingerprints : Bool := false
  /-- Art. 4: the validity given to the card, in months. -/
  months : Nat
  deriving DecidableEq, Repr

/-- Art. 4: the validity of the card is lawful. -/
def Issue.validityLawful (i : Issue) : Bool :=
  decide (0 < i.months) &&
  if i.temporarilyNoFingerprints then decide (i.months ≤ tempValidityMonths)
  else
    (decide (minValidityMonths ≤ i.months) || decide (i.age < majorityAge) || i.special) &&
    (decide (i.months ≤ maxValidityMonths) || decide (olderPersonAge ≤ i.age))

/-- Art. 4: the expiry date of a card issued on `issue`. -/
def Issue.expiry (i : Issue) (issue : Date) : Date := issue.addMonths i.months

/-- Art. 4(1): for an adult under 70 in no special situation, the validity is lawful exactly
    when it is between five and 10 years. -/
theorem standard_validity (i : Issue) (h1 : 18 ≤ i.age) (h2 : i.age < 70)
    (hs : i.special = false) (ht : i.temporarilyNoFingerprints = false) :
    i.validityLawful = true ↔ 60 ≤ i.months ∧ i.months ≤ 120 := by
  unfold Issue.validityLawful minValidityMonths maxValidityMonths majorityAge olderPersonAge
  simp [hs, ht]
  omega

/-- Art. 4(3): a card issued while fingerprinting is temporarily impossible never exceeds
    12 months, even for a person aged 70 or more. -/
theorem temporary_le_twelve (i : Issue) (ht : i.temporarilyNoFingerprints = true)
    (h : i.validityLawful = true) : i.months ≤ 12 := by
  unfold Issue.validityLawful tempValidityMonths at h
  simp [ht] at h; omega

/-- Art. 4(2)(c): a person aged 70 or more may receive a card valid 20 years. -/
theorem older_twenty_years (age : Nat) (h : 70 ≤ age) :
    ({ age := age, months := 240 } : Issue).validityLawful = true := by
  unfold Issue.validityLawful minValidityMonths olderPersonAge
  simp; omega

/-! ## Validity on a date, and phase-out (Arts. 5 and 8) -/

/-- Arts. 5 and 8: the end of validity imposed on a card besides its own expiry. -/
inductive Cutoff where
  /-- The card remains valid until its expiry. -/
  | atExpiry
  /-- The card ceases to be valid at expiry or on this date, whichever is earlier. -/
  | ceasesOn (d : Date)
  /-- Art. 8(2)(a): the card is invalid. -/
  | invalid
  deriving DecidableEq, Repr

/-- Arts. 5 and 8: a card with expiry `expiry` (`none` for no expiry date) and cut-off `c` is
    valid on `d`. -/
def validOn (expiry : Option Date) (c : Cutoff) (d : Date) : Bool :=
  expiry.all (fun e => decide (d ≤ e)) &&
  match c with
  | .atExpiry => true
  | .ceasesOn x => decide (d < x)
  | .invalid => false

/-- Arts. 5 and 8: a card with a cut-off date is never valid on or after that date. -/
theorem not_validOn_after_cutoff (e : Option Date) (x d : Date) (h : x ≤ d) :
    validOn e (.ceasesOn x) d = false := by
  have : ¬ d < x := fun h' => absurd (Nat.lt_of_lt_of_le h' h) (Nat.lt_irrefl _)
  cases e <;> simp [validOn, this]

/-- Art. 5(3): the machine-readable zone of an existing identity card. -/
inductive Mrz where
  /-- Art. 5(3)(a): compliant with ICAO Document 9303. -/
  | icao
  /-- Art. 5(3)(b): another zone whose reading rules the issuing Member State notified. -/
  | notified
  /-- Another zone, not notified. -/
  | otherUnnotified
  /-- No machine-readable zone. -/
  | absent
  deriving DecidableEq, Repr

/-- Art. 5(3): the zone is a functional MRZ. -/
def Mrz.functional : Mrz → Bool
  | .icao | .notified => true
  | .otherUnnotified | .absent => false

/-- An identity card already in circulation, for Art. 5. -/
structure ExistingCard where
  /-- Art. 5(1): the card meets the requirements of Art. 3. -/
  meetsArt3 : Bool
  /-- Art. 5(2): the card meets the minimum security standards of part 2 of ICAO 9303. -/
  icaoPart2 : Bool
  /-- Art. 5(3): its machine-readable zone. -/
  mrz : Mrz
  /-- Art. 5(2)(b): the holder's date of birth. -/
  holderBirth : Date
  /-- The card's own expiry date, `none` if it has none. -/
  expiry : Option Date
  deriving DecidableEq, Repr

/-- Art. 5(2)(b): the holder was aged 70 or above on 2 August 2021. -/
def seventyAtReference (birth : Date) : Bool :=
  decide (birth.addMonths (olderPersonAge * 12) ≤ ageReferenceDate)

/-- Art. 5: the cut-off applying to an existing identity card. -/
def ExistingCard.cutoff (c : ExistingCard) : Cutoff :=
  if c.meetsArt3 then .atExpiry
  else if !c.icaoPart2 || !c.mrz.functional then .ceasesOn phaseOut2026
  else if seventyAtReference c.holderBirth then .atExpiry
  else .ceasesOn phaseOut2031

/-- Art. 5: the card is valid on `d`. -/
def ExistingCard.validOn (c : ExistingCard) (d : Date) : Bool :=
  IdentityCards.validOn c.expiry c.cutoff d

/-- Art. 5(2)(a): without a functional MRZ, a non-compliant card ceases by 3 August 2026, even
    for a holder aged 70 or more on 2 August 2021. -/
theorem no_mrz_2026 (c : ExistingCard) (h3 : c.meetsArt3 = false)
    (hm : c.mrz.functional = false) : c.cutoff = .ceasesOn phaseOut2026 := by
  simp [ExistingCard.cutoff, h3, hm]

/-- Arts. 5(1) and 5(2): every non-compliant card of a holder under 70 on 2 August 2021 is no
    longer valid from 3 August 2031. -/
theorem none_after_2031 (c : ExistingCard) (h3 : c.meetsArt3 = false)
    (h70 : seventyAtReference c.holderBirth = false) (d : Date) (hd : phaseOut2031 ≤ d) :
    c.validOn d = false := by
  have h26 : phaseOut2026 ≤ d := Nat.le_trans (by decide) hd
  unfold ExistingCard.validOn ExistingCard.cutoff
  simp only [h3, h70, Bool.false_eq_true, ↓reduceIte]
  split
  · exact not_validOn_after_cutoff _ _ _ h26
  · exact not_validOn_after_cutoff _ _ _ hd

/-! ## Residence documents of Union citizens (Art. 6) -/

/-- Art. 6, first paragraph: the information shown on a residence document of a Union
    citizen. -/
structure ResidenceDocument where
  /-- Art. 6(a): the title in the national language(s) and one other official language. -/
  title : Bool
  /-- Art. 6(b): a clear reference to issue under Directive 2004/38/EC. -/
  directiveReference : Bool
  /-- Art. 6(c): the document number. -/
  number : Bool
  /-- Art. 6(d): surname and forename(s) of the holder. -/
  name : Bool
  /-- Art. 6(e): date of birth of the holder. -/
  dateOfBirth : Bool
  /-- Art. 6(f): the information required by Arts. 8 and 19 of the Directive. -/
  directiveInformation : Bool
  /-- Art. 6(g): the issuing authority. -/
  issuingAuthority : Bool
  /-- Art. 6(h): the country code in a blue rectangle with twelve yellow stars, front side. -/
  countryCodeFlag : Bool
  deriving DecidableEq, Repr

/-- Art. 6, first paragraph: all the minimum information is indicated. -/
def ResidenceDocument.complete (r : ResidenceDocument) : Bool :=
  r.title && r.directiveReference && r.number && r.name && r.dateOfBirth &&
  r.directiveInformation && r.issuingAuthority && r.countryCodeFlag

/-- Art. 6, second paragraph: fingerprints are taken for a residence document only where the
    Member State decides to take them, and then subject to the exemptions of Art. 3(7). -/
def residenceFingerprintsRequired (stateTakes : Bool) (age : Nat)
    (exemptsUnder12 impossible : Bool) : Bool :=
  stateTakes && fingerprintsRequired age exemptsUnder12 impossible

/-! ## Residence cards of family members (Arts. 7 and 8) -/

/-- Art. 7(2): the title a residence card of a family member must bear. -/
def requiredTitle : DocumentKind → Option String
  | .residenceCard => some "Residence card"
  | .permanentResidenceCard => some "Permanent residence card"
  | _ => none

/-- Art. 7(2): the standardised code in data field [10]. -/
def requiredCode : DocumentKind → Option String
  | .residenceCard => some "Family Member EU Art 10 DIR 2004/38/EC"
  | .permanentResidenceCard => some "Family Member EU Art 20 DIR 2004/38/EC"
  | _ => none

/-- Art. 7(1), (2): a card of kind `k` in the uniform format of Regulation 1030/2002 bearing
    `title` and `code` complies with Art. 7. -/
def meetsArt7 (k : DocumentKind) (uniformFormat : Bool) (title code : String) : Bool :=
  uniformFormat && requiredTitle k == some title && requiredCode k == some code

/-- A residence card of a family member already in circulation, for Art. 8. -/
structure ExistingResidenceCard where
  /-- Art. 8(1): the card meets the requirements of Art. 7. -/
  meetsArt7 : Bool
  /-- Art. 8(2): the card meets the minimum security standards of part 2 of ICAO 9303. -/
  icaoPart2 : Bool
  /-- Art. 8(2)(a): it has a functional MRZ compliant with ICAO 9303. -/
  icaoMrz : Bool
  /-- Art. 8(2)(b): it meets points (c) and (g) of the Annex to Regulation 1030/2002. -/
  annexCG : Bool
  /-- The card's own expiry date. -/
  expiry : Option Date
  deriving DecidableEq, Repr

/-- Art. 8: the cut-off applying to an existing residence card. -/
def ExistingResidenceCard.cutoff (c : ExistingResidenceCard) : Cutoff :=
  if c.meetsArt7 then .atExpiry
  else if !c.icaoPart2 || !c.icaoMrz then .invalid
  else if c.annexCG then .ceasesOn phaseOut2031
  else .ceasesOn phaseOut2026

/-- Art. 8: the residence card is valid on `d`. -/
def ExistingResidenceCard.validOn (c : ExistingResidenceCard) (d : Date) : Bool :=
  IdentityCards.validOn c.expiry c.cutoff d

/-- Art. 11(1) of Directive 2004/38/EC applied with Art. 8: the expiry of a residence card issued
    on `issue` (five years, or the envisaged residence if shorter). -/
def directiveExpiry (issue : Date) (envisagedEnd : Option Date) : Option Date :=
  some (Residence.residenceCardExpiry issue envisagedEnd)

/-- Art. 8(2)(a): a card without ICAO part 2 security is never valid, whatever its expiry. -/
theorem no_icao_invalid (c : ExistingResidenceCard) (h7 : c.meetsArt7 = false)
    (h : c.icaoPart2 = false) (d : Date) : c.validOn d = false := by
  cases c; cases e : ‹Option Date› <;>
    simp_all [ExistingResidenceCard.validOn, ExistingResidenceCard.cutoff, validOn]

/-! ## Collection and storage of biometrics (Art. 10) -/

/-- Art. 3(5): the two kinds of biometric identifiers. -/
inductive Biometric where
  /-- The facial image. -/
  | facialImage
  /-- The fingerprints. -/
  | fingerprints
  deriving DecidableEq, Repr

/-- Art. 10(1): who collects the identifiers. -/
inductive Collector where
  /-- Qualified and duly authorised staff of the issuing authority. -/
  | authorityStaff
  /-- Qualified and duly authorised staff designated by the issuing authority. -/
  | designatedStaff
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10(1), first subparagraph: the collector may collect identifier `b`; fingerprints only
    by the authority's own staff, except for applications to diplomatic and consular
    authorities. -/
def collectorAllowed (b : Biometric) (c : Collector) (consular : Bool) : Bool :=
  match c with
  | .authorityStaff => true
  | .designatedStaff => b == .facialImage || consular
  | .other => false

/-- Art. 10(1): collection is lawful, the applicant having appeared in person at least once in
    the issuance process. -/
def collectionLawful (b : Biometric) (c : Collector) (consular appearedInPerson : Bool) :
    Bool :=
  collectorAllowed b c consular && appearedInPerson

/-- Art. 10(3): the last day on which identifiers stored for personalisation may be kept. -/
def storageLimit (issue : Date) : Date := issue.addDays 90

/-- Art. 10(3): keeping the identifiers on `d` is lawful, unless Union or national law requires
    their retention. -/
def storageLawful (issue d : Date) (retentionRequiredByLaw : Bool) : Bool :=
  retentionRequiredByLaw || decide (d ≤ storageLimit issue)

/-! ## Access to the stored biometrics (Art. 11(6) and (7)) -/

/-- Art. 11(6): who seeks access. -/
inductive Accessor where
  /-- A competent national authority. -/
  | nationalAuthority
  /-- A Union agency. -/
  | unionAgency
  /-- A private entity. -/
  | privateEntity
  deriving DecidableEq, Repr

/-- Art. 11(6), first subparagraph: the purpose of access. -/
inductive Purpose where
  /-- Point (a): verifying the authenticity of the document. -/
  | authenticity
  /-- Point (b): verifying the holder's identity where production of the document is required
      by law. -/
  | identity
  /-- Any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- The circumstances of an access to the storage medium. -/
structure Access where
  /-- Art. 11(6), (7)(c): who accesses. -/
  accessor : Accessor
  /-- Art. 11(6), (7)(a): why. -/
  purpose : Purpose
  /-- Art. 11(6), (7)(c): by duly authorised staff. -/
  authorisedStaff : Bool
  /-- Art. 11(6), (7)(b): in compliance with Union data protection law. -/
  dataProtection : Bool
  /-- Art. 11(6)(b), (7)(d): production of the document is required by Union or national law. -/
  productionRequiredByLaw : Bool
  /-- Art. 11(6), second subparagraph: the holder consents. -/
  consent : Bool := false
  /-- Art. 11(6), second subparagraph: access without consent is strictly necessary and
      provided for by Union or national law. -/
  necessaryWithoutConsent : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(6)(a), (b): the purpose is a permitted one. -/
def Access.purposeOk (a : Access) : Bool :=
  match a.purpose with
  | .authenticity => true
  | .identity => a.productionRequiredByLaw
  | .other => false

/-- Art. 11(6): access to the facial image is lawful. -/
def Access.facialLawful (a : Access) : Bool :=
  a.authorisedStaff && a.dataProtection && a.purposeOk &&
  (a.accessor != .privateEntity || a.consent || a.necessaryWithoutConsent)

/-- Art. 11(7): access to the fingerprints is lawful. -/
def Access.fingerprintsLawful (a : Access) : Bool :=
  a.purposeOk && a.dataProtection && a.authorisedStaff && a.accessor != .privateEntity &&
  a.productionRequiredByLaw

/-- Art. 11(7)(c): private entities never access the fingerprints. -/
theorem private_no_fingerprints (a : Access) (h : a.accessor = .privateEntity) :
    a.fingerprintsLawful = false := by
  simp [Access.fingerprintsLawful, h]

/-- Art. 11(6), (7): any lawful access to the fingerprints is also a lawful access to the
    facial image. -/
theorem fingerprints_stricter (a : Access) (h : a.fingerprintsLawful = true) :
    a.facialLawful = true := by
  simp_all [Access.fingerprintsLawful, Access.facialLawful]

/-- Art. 11(6), third subparagraph, and (7), second subparagraph: the accessed identifier may
    be retained; fingerprints never, the facial image only where further processing is
    necessary and provided for by law. -/
def retentionAllowed (b : Biometric) (necessaryAndProvidedByLaw : Bool) : Bool :=
  match b with
  | .facialImage => necessaryAndProvidedByLaw
  | .fingerprints => false

/-! ## Contact points and printing bodies (Arts. 9(1) and 14(3)) -/

/-- Art. 9(1): a Member State's designation of central authorities. -/
structure ContactDesignation where
  /-- The number of central authorities designated. -/
  authorities : Nat
  /-- Which of them is the contact point, counted from 0, if one is named. -/
  contactPoint : Option Nat
  deriving DecidableEq, Repr

/-- Art. 9(1): at least one central authority, one of them named as contact point. With a
    single authority it is the contact point. -/
def ContactDesignation.compliant (c : ContactDesignation) : Bool :=
  decide (1 ≤ c.authorities) &&
  (c.authorities == 1 || c.contactPoint.any (fun i => decide (i < c.authorities)))

/-- Art. 14(3): a printing body and the Member States for which it prints identity cards and
    residence cards of family members. -/
structure PrintingBody where
  /-- Its name. -/
  name : String
  /-- Member States for which it prints identity cards. -/
  idCards : List MemberState
  /-- Member States for which it prints residence cards of family members. -/
  residenceCards : List MemberState
  deriving Repr

/-- Art. 14(3): Member State `s` has designated exactly one body for identity cards and exactly
    one for residence cards; the same body may do both (second subparagraph) and a body may
    serve several Member States (third subparagraph). -/
def printingDesignated (bodies : List PrintingBody) (s : MemberState) : Bool :=
  (bodies.filter (fun b => b.idCards.contains s)).length == 1 &&
  (bodies.filter (fun b => b.residenceCards.contains s)).length == 1

end EuLaw.Citizenship.IdentityCards
