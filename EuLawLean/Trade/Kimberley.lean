import EuLawLean.Customs.Nomenclature
import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Sanctions.Russia833

/-!
# Council Regulation (EC) No 2368/2002: the Kimberley Process certification scheme

ELI: http://data.europa.eu/eli/reg/2002/2368/oj (OJ L 358, 31.12.2002, p. 28).

Version used: consolidated text 02002R2368-20250617, which includes 47 amending acts, the
last being Commission Regulation (EU) 2025/1108 (marker M47, OJ L of 28.5.2025, Annex II). The
operative articles were last reworded by Council Regulation (EC) No 254/2003 (M1: Art. 2(c),
Art. 20, Art. 29(3)) and by Regulation (EU) No 257/2014 of the Parliament and of the Council
(M36: Arts. 1, 3, 4(1), 8(1), 11, 12(1), 18, 19, 21, 22); the Commission acts only replace the
Annexes. No amending act recorded by CELLAR is dated after the consolidated version. CELLAR
also links Commission Regulation (EC) No 1269/2008 (a prohibition of fishing for saithe), which
does not amend this Regulation.

## Checked figures and rules

* Art. 1: Union system of certification and import and export controls; the Union and
  Greenland form one entity without internal borders for the scheme.
* Art. 2(c): a participant is listed in Annex II. Art. 2(d): a certificate is issued and
  validated by a participant's competent authority. Art. 2(f), (g): Community authorities are
  listed in Annex III; Community certificates follow Annex IV.
* Art. 2(i): rough diamonds are unworked or simply sawn, cleaved or bruted diamonds of HS
  7102 10, 7102 21 and 7102 31 (the brief's three codes are right).
* Art. 3: import into the Union or Greenland is prohibited unless (a) a certificate validated by
  the competent authority of a participant accompanies the diamonds, (b) they are in
  tamper-resistant containers whose export seals are not broken and (c) the certificate clearly
  identifies the consignment. Art. 3 does not itself mention Union verification or
  non-participants: the verification is in Arts. 4-5, and the ban on imports from
  non-participants follows from Art. 3(a) read with Art. 2(c)-(d) (theorem
  `nonParticipant_import_prohibited`).
* Art. 4(1)-(2): verification by a Community authority in the Member State of import or of
  destination; if the Member State of import has none, in that of destination; if neither has
  one, in another Member State; containers destined for Greenland, in any Member State with an
  authority. Art. 4(3): customs transit may be granted to get there. Art. 4(5): open each
  container, or select on a risk analysis.
* Art. 5(1)(a): confirmation within 10 working days of submission of the certificate;
  Art. 5(1)(b): otherwise detention; Art. 5(2): release after remedial measures where the failure
  is not knowing or intentional or results from another authority's action; Art. 5(3): the
  Commission and the participant are informed within one month.
* Art. 7: import may be allowed for diamonds exported 5 working days or less before
  1 February 2003 (the date of Art. 29(3)).
* Art. 10(2): originals of import certificates kept for at least three years.
* Art. 11: export from the Union or Greenland is prohibited unless (a) a Community certificate
  issued and validated by a Community authority accompanies the diamonds and (b) they are in
  tamper-resistant containers sealed under Art. 12.
* Art. 12(1): issue requires (a) conclusive evidence of (i) lawful import under Art. 3 or (ii)
  extraction in Greenland, where not previously exported to a participant other than the Union,
  (b) correct information, (c) destination in the territory of a participant and (d) transport
  in a tamper-resistant container. Art. 12(2)-(3): validation after verification of the content
  (each container or risk analysis) and sealing. Art. 12(4): the exporter keeps the copy for at
  least three years. Art. 12(5): the Community certificate is valid for export for no more than
  two months from issue; otherwise it is returned.
* Art. 13: a signed declaration of a member of an Annex V organisation may be accepted as
  conclusive evidence of lawful import.
* Art. 14: detention, release after remedy and one-month information, as in Art. 5, for exports.
* Art. 15(2): authenticated copies and the exporter's information kept for at least three years.
* Art. 17: listing of trade organisations in Annex V; the members' undertakings in Art. 17(2)(a)
  include keeping invoices for at least three years ((viii)) and an independent audit ((ix));
  Art. 17(9): the Commission acts as Community authority where the Member State has designated
  none; Art. 17(10): compliance with another participant's rules abroad.
* Art. 18 (not Art. 19 as in the brief): Arts. 4, 11, 12 and 14 do not apply to diamonds entering
  solely for transit to a participant outside the Union and Greenland, if neither the container
  nor the certificate is tampered with at entry or exit and the certificate attests the transit.
* Art. 19(4): fees may not exceed the costs incurred; no levies or similar duties.
* Art. 21(1): the Union, including Greenland, is a participant.
* Art. 24: due diligence of service providers and a ban on knowing and intentional
  circumvention. Art. 26: compliance does not discharge other obligations.
* Art. 27: national sanctions, effective, proportionate, dissuasive and capable of depriving
  infringers of any economic benefit.
* Art. 28: territorial and personal scope. Art. 29(1): entry into force on publication
  (31.12.2002); Art. 29(3): Arts. 3, 4, 5, 10 to 15 and 18 apply from 1 February 2003.
* Annex II: 63 headings in the version used (the European Union, Hong Kong and Macao as separate
  headings, Taiwan as a separate customs territory, the United Kingdom with a Northern Ireland
  footnote, the Russian Federation and Belarus still listed). Annex III: Community authorities
  in Belgium, Czechia, Germany, Ireland, Italy, Portugal and Romania. Annex V: four Antwerp
  organisations.

Record keeping is in Arts. 10(2), 12(4), 15(2) and 17(2)(a)(viii) (not Art. 13), and the
organisations of Art. 17 are trade organisations listed in Annex V, not registered traders.

## Assumptions

* Art. 3(a): the certificate's validity date is not an Art. 3 condition and is not modelled for
  imports (Annex I only requires a "date of expiry" on certificates).
* Art. 4(1): where both Member States have an authority, either may verify; where only one has,
  that one; the importer's choice is an input.
* Art. 5(2), 14(2): "may" is modelled as the most favourable lawful outcome; whether the failure
  was knowing or intentional, and whether the remedy was taken, are inputs.
* Art. 7: "exported 5 working days or less before" 1 February 2003 means that the date is no
  later than the fifth working day after the export date.
* Art. 12(2)-(3): under a risk analysis, a container not selected counts as verified.
* Art. 12(5): the two-month validity is a period under Regulation 1182/71, so it is extended to
  the next working day where it ends on a Saturday, Sunday or holiday (Art. 3(4) of 1182/71).
* Three-year retention runs from receipt or issue of the document.
* Art. 13: the authority's acceptance of the declaration is an input.
* Art. 17(9): a Member State "has designated" an authority for Art. 17 if it has one in Annex III.
* Art. 18: Art. 3 is not in the list of disapplied articles and is kept for transit shipments;
  this literal reading may be questioned, since Art. 2(j) defines import as physical entry.
* Art. 27: "capable of preventing ... any economic benefit" is modelled as a sanction at least
  equal to the benefit.

Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Trade.Kimberley

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (MemberState)

/-! ## Rough diamonds (Art. 2(i)) -/

/-- Art. 2(i): the HS subheadings of rough diamonds, 7102 10, 7102 21 and 7102 31. -/
def roughSubheadings : List Nat := [710210, 710221, 710231]

/-- Art. 2(i): an eight-digit CN code is a rough diamond code if its six-digit HS subheading is
    one of `roughSubheadings` (reusing `EuLaw.Customs.Nomenclature.hs6`). -/
def isRough (code : Nat) : Bool :=
  roughSubheadings.contains (EuLaw.Customs.Nomenclature.hs6 code)

/-- Art. 2(i): CN 7102 31 00 is covered. -/
theorem rough_7102_31 : isRough (EuLaw.Customs.Nomenclature.cn 7102 31 0) = true := by decide

/-- Art. 2(i): CN 7102 39 00 (worked non-industrial diamonds) is outside the Regulation. -/
theorem worked_7102_39_not_rough :
    isRough (EuLaw.Customs.Nomenclature.cn 7102 39 0) = false := by decide

/-! ## Participants (Art. 2(c), Annex II) -/

/-- Annex II: the headings of the list of participants, in the order of the Annex. -/
inductive Participant where
  | angola | armenia | australia | bangladesh | belarus | botswana | brazil | cambodia
  | cameroon | canada | centralAfricanRepublic | china | hongKong | macao | drCongo
  | congo | coteDIvoire | eswatini | europeanUnion | gabon | ghana | guinea | guyana | india
  | indonesia | israel | japan | kazakhstan | korea | kyrgyzstan | laos | lebanon | lesotho
  | liberia | malaysia | mali | mauritius | mexico | mozambique | namibia | newZealand
  | norway | panama | qatar | russia | sierraLeone | singapore | southAfrica | sriLanka
  | switzerland | taiwan | tanzania | thailand | togo | turkiye | ukraine | uae
  | unitedKingdom | usa | uzbekistan | venezuela | vietnam | zimbabwe
  deriving DecidableEq, Repr

open Participant in
/-- Annex II, as replaced last by Regulation 2025/1108. -/
def annexII : List Participant :=
  [angola, armenia, australia, bangladesh, belarus, botswana, brazil, cambodia, cameroon,
   canada, centralAfricanRepublic, china, hongKong, macao, drCongo, congo, coteDIvoire,
   eswatini, europeanUnion, gabon, ghana, guinea, guyana, india, indonesia, israel, japan,
   kazakhstan, korea, kyrgyzstan, laos, lebanon, lesotho, liberia, malaysia, mali, mauritius,
   mexico, mozambique, namibia, newZealand, norway, panama, qatar, russia, sierraLeone,
   singapore, southAfrica, sriLanka, switzerland, taiwan, tanzania, thailand, togo, turkiye,
   ukraine, uae, unitedKingdom, usa, uzbekistan, venezuela, vietnam, zimbabwe]

/-- Annex II: 63 headings. -/
theorem annexII_length : annexII.length = 63 := by decide

/-- Art. 21(1): the Union, including Greenland, is a participant. -/
theorem union_is_participant : Participant.europeanUnion ∈ annexII := by decide

/-- Art. 2(c)-(e): a country or territory, either listed in Annex II or not. -/
inductive Country where
  | listed (p : Participant)
  | notListed (name : String)
  deriving DecidableEq, Repr

/-- Art. 2(c): only Annex II entries are participants. -/
def Country.isParticipant : Country → Bool
  | .listed _ => true
  | .notListed _ => false

/-! ## Community authorities (Art. 2(f), Art. 19, Annex III) -/

open EuLaw.Institutions.MemberState in
/-- Annex III: the Member States with a Community authority. -/
def annexIII : List MemberState := [belgium, czechia, germany, ireland, italy, portugal, romania]

/-- Art. 2(f), Art. 19(1), (3): whether a Member State has a Community authority in Annex III. -/
def hasAuthority (m : MemberState) : Bool := annexIII.contains m

/-- Annex III: Belgium has a Community authority (Antwerp). Helper for Art. 4. -/
theorem belgium_hasAuthority : hasAuthority .belgium = true := by decide

/-- Annex III: France has no Community authority. Helper for Art. 4(2). -/
theorem france_noAuthority : hasAuthority .france = false := by decide

/-! ## Import (Art. 3) -/

/-- Art. 2(d), Art. 3(a), (c): the certificate accompanying an import. -/
structure Certificate where
  /-- Art. 3(a): the country whose competent authority validated the certificate. -/
  validatedBy : Country
  /-- Art. 3(c): the certificate clearly identifies the consignment. -/
  identifiesConsignment : Bool
  deriving DecidableEq, Repr

/-- Art. 3: a shipment presented for import into the Union or Greenland. -/
structure ImportShipment where
  /-- Art. 2(i): the eight-digit CN code. -/
  code : Nat
  /-- Art. 3(a): the accompanying certificate, if any. -/
  certificate : Option Certificate
  /-- Art. 3(b): tamper-resistant containers. -/
  tamperResistant : Bool
  /-- Art. 3(b): the seals applied at export by the participant are not broken. -/
  sealsUnbroken : Bool
  deriving DecidableEq, Repr

/-- Art. 3(a)-(c): all three conditions are fulfilled. -/
def art3Conditions (s : ImportShipment) : Bool :=
  match s.certificate with
  | none => false
  | some c =>
    c.validatedBy.isParticipant && s.tamperResistant && s.sealsUnbroken && c.identifiesConsignment

/-- Art. 3: the import of rough diamonds is prohibited unless the conditions are fulfilled. -/
def importProhibited (s : ImportShipment) : Bool := isRough s.code && !art3Conditions s

/-- Art. 3(a) with Art. 2(c)-(d): a certificate validated by a non-participant never allows
    import, so imports from non-participants are prohibited. -/
theorem nonParticipant_import_prohibited (s : ImportShipment) (c : Certificate) (n : String)
    (hr : isRough s.code = true) (hc : s.certificate = some c)
    (hv : c.validatedBy = .notListed n) : importProhibited s = true := by
  simp [importProhibited, art3Conditions, hr, hc, hv, Country.isParticipant]

/-- Art. 3(a): rough diamonds without certificate are prohibited. -/
theorem no_certificate_prohibited (s : ImportShipment) (hr : isRough s.code = true)
    (hc : s.certificate = none) : importProhibited s = true := by
  simp [importProhibited, art3Conditions, hr, hc]

/-- Art. 3(b): a broken seal is enough to prohibit the import. -/
theorem broken_seal_prohibited (s : ImportShipment) (hr : isRough s.code = true)
    (hs : s.sealsUnbroken = false) : importProhibited s = true := by
  unfold importProhibited art3Conditions
  cases s.certificate <;> simp [hr, hs]

/-- Art. 2(i), Art. 3: goods outside the three HS codes are not caught. -/
theorem nonRough_not_prohibited (s : ImportShipment) (hr : isRough s.code = false) :
    importProhibited s = false := by
  simp [importProhibited, hr]

/-! ## Verification by a Community authority (Arts. 4-5) -/

/-- Art. 4(1)-(2): `v` may verify a shipment imported into `imported` and destined for
    `destination` (`none` for Greenland). -/
def admissibleVerifier (imported : MemberState) (destination : Option MemberState)
    (v : MemberState) : Bool :=
  hasAuthority v &&
    match destination with
    | none => true
    | some d =>
      if hasAuthority imported || hasAuthority d then (v == imported || v == d) else true

/-- Art. 2(f), Art. 4: only a Community authority listed in Annex III verifies. -/
theorem admissible_hasAuthority {i v : MemberState} {d : Option MemberState}
    (h : admissibleVerifier i d v = true) : hasAuthority v = true := by
  unfold admissibleVerifier at h
  simp only [Bool.and_eq_true] at h
  exact h.1

/-- Art. 4(1)-(2): there is always a Member State where the shipment can be verified. -/
theorem verifier_exists (i : MemberState) (d : Option MemberState) :
    ∃ v, admissibleVerifier i d v = true := by
  cases d with
  | none => exact ⟨.belgium, by simp [admissibleVerifier, belgium_hasAuthority]⟩
  | some d =>
    by_cases hi : hasAuthority i = true
    · exact ⟨i, by simp [admissibleVerifier, hi]⟩
    · by_cases hd : hasAuthority d = true
      · exact ⟨d, by simp [admissibleVerifier, hd]⟩
      · refine ⟨.belgium, ?_⟩
        simp only [Bool.not_eq_true] at hi hd
        simp [admissibleVerifier, hi, hd, belgium_hasAuthority]

/-- Art. 4(1): where the Member State of import has an authority, only it or the Member State of
    destination verifies. -/
theorem verifier_import_or_destination {i d v : MemberState} (hi : hasAuthority i = true)
    (h : admissibleVerifier i (some d) v = true) : v = i ∨ v = d := by
  unfold admissibleVerifier at h
  rw [hi] at h
  simp at h
  exact h.2

/-- Art. 4(5), Art. 12(3): the verification method notified under Art. 19(5). -/
inductive VerificationMethod where
  /-- Art. 4(5)(a), 12(3)(a): every container. -/
  | eachContainer
  /-- Art. 4(5)(b), 12(3)(b): containers selected on a risk analysis. -/
  | riskAnalysis
  deriving DecidableEq, Repr

/-- Art. 4(5), Art. 12(3): whether the content of a container must be checked. -/
def mustCheck (m : VerificationMethod) (selected : Bool) : Bool :=
  match m with
  | .eachContainer => true
  | .riskAnalysis => selected

/-- Art. 4(5)(a): under the first method every container is opened. -/
theorem eachContainer_checked (sel : Bool) : mustCheck .eachContainer sel = true := rfl

/-- Arts. 5 and 14: the result of the verification. -/
inductive Outcome where
  /-- Art. 5(1)(a): confirmation on the original certificate (Art. 14: issue and validation). -/
  | confirmed
  /-- Art. 5(1)(b), 14(1): detention of the shipment. -/
  | detained
  /-- Art. 5(2), 14(2): release after remedial measures. -/
  | releasedAfterRemedy
  deriving DecidableEq, Repr

/-- Art. 5(1)-(2) (and Art. 14(1)-(2)): `excusable` means the failure was neither knowing nor
    intentional, or results from another authority acting in its proper duties. -/
def outcome (conditionsMet excusable remedied : Bool) : Outcome :=
  if conditionsMet then .confirmed
  else if excusable && remedied then .releasedAfterRemedy
  else .detained

/-- Art. 5(1)(b), 5(2): a knowing or intentional failure always leads to detention. -/
theorem knowing_failure_detained (r : Bool) : outcome false false r = .detained := by
  simp [outcome]

/-- Art. 5(2): no release without remedial measures. -/
theorem no_release_without_remedy (e : Bool) : outcome false e false = .detained := by
  simp [outcome]

/-- Art. 5(1)(a): the last day for confirmation, 10 working days after submission (reusing
    `addWorkingDays` of the Reg 1049/2001 module, holidays of the Community authority). -/
def confirmationDeadline (hol : List Date) (submission : Date) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol submission.toDays 10

/-- Art. 5(1)(a): the 10 working days take at least 10 calendar days, and at most two weeks
    when there is no holiday. -/
theorem confirmationDeadline_ge (hol : List Date) (s : Date) :
    s.toDays + 10 ≤ confirmationDeadline hol s :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol s.toDays 10

/-- Art. 5(3), 14(3): the Commission and the participant are informed within one month
    (Reg 1182/71 Art. 3). -/
def informDeadline (hol : List Date) (finding : Date) : Nat :=
  periodEnd hol finding (.months 1)

/-- Art. 5(3): the month is never shorter than the calendar month. -/
theorem informDeadline_ge (hol : List Date) (f : Date) :
    (f.addMonths 1).toDays ≤ informDeadline hol f :=
  lastDay_le_periodEnd hol f (.months 1)

/-! ## Transitional imports (Arts. 6-7, 29) -/

/-- Art. 29(1): publication in OJ L 358 of 31 December 2002. -/
def published : Date := ⟨2002, 12, 31⟩

/-- Art. 29(1): entry into force on the day of publication (reusing `entryIntoForce`). -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 29(1): in force on 31 December 2002. -/
theorem inForce_eq : inForce = ⟨2002, 12, 31⟩ := rfl

/-- Art. 29(3) (as replaced by Reg 254/2003): Arts. 3, 4, 5, 10 to 15 and 18 apply from
    1 February 2003. -/
def applicationDate : Date := ⟨2003, 2, 1⟩

/-- Art. 29: entry into force precedes application of the import and export regimes. -/
theorem inForce_before_application : inForce < applicationDate := by decide

/-- Art. 7: import allowed where the diamonds were destined for the Union and exported 5
    working days or less before 1 February 2003. -/
def art7Eligible (hol : List Date) (exported : Date) (destinedForUnion : Bool) : Bool :=
  destinedForUnion && decide (exported.toDays < applicationDate.toDays) &&
    decide (applicationDate.toDays ≤
      EuLaw.Institutions.AccessToDocuments.addWorkingDays hol exported.toDays 5)

/-- Art. 7: a later export (still before 1 February 2003) stays eligible. -/
theorem art7_mono (hol : List Date) {a b : Date} (hab : a.toDays ≤ b.toDays)
    (h : art7Eligible hol a true = true) (hb : b.toDays < applicationDate.toDays) :
    art7Eligible hol b true = true := by
  simp only [art7Eligible, Bool.true_and, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨hb, ?_⟩
  have := EuLaw.Institutions.AccessToDocuments.addWorkingDays_mono_start hol hab 5
  omega

/-! ## Reports and record keeping (Arts. 10, 12(4), 15, 17(2)(a)(viii)) -/

/-- Art. 10(1), 15(1): the particulars of the monthly reports to the Commission. -/
inductive ReportField where
  | certificateNumber | authorities | issueAndValidationDate | expiryDate | provenance
  | origin | hsCodes | caratWeight | value | verifyingAuthority | verificationDate
  deriving DecidableEq, Repr

open ReportField in
/-- Art. 10(1)(a)-(k): the import report. -/
def art10Fields : List ReportField :=
  [certificateNumber, authorities, issueAndValidationDate, expiryDate, provenance, origin,
   hsCodes, caratWeight, value, verifyingAuthority, verificationDate]

open ReportField in
/-- Art. 15(1)(a)-(h): the export report ((h) groups carat weight and value). -/
def art15Fields : List ReportField :=
  [certificateNumber, authorities, issueAndValidationDate, expiryDate, provenance, origin,
   hsCodes, caratWeight, value]

/-- Art. 10(1), 15(1): the export report is the import report without the verification
    particulars. -/
theorem art15_sub_art10 : art15Fields.all (art10Fields.contains ·) = true := by decide

/-- Arts. 10(2), 12(4), 15(2), 17(2)(a)(viii): the records the Regulation requires to be kept. -/
inductive RetainedRecord where
  /-- Art. 10(2): originals of import certificates, by the Community authority. -/
  | importCertificates
  /-- Art. 12(4): the authenticated copy of the Community certificate, by the exporter. -/
  | exporterCopy
  /-- Art. 15(2): copies and justifying information, by the Community authority. -/
  | exportFiles
  /-- Art. 17(2)(a)(viii): invoices, by members of Annex V organisations. -/
  | tradeInvoices
  deriving DecidableEq, Repr

/-- Arts. 10(2), 12(4), 15(2), 17(2)(a)(viii): "at least three years". -/
def minRetentionYears : RetainedRecord → Nat
  | .importCertificates | .exporterCopy | .exportFiles | .tradeInvoices => 3

/-- Arts. 10(2), 12(4), 15(2), 17(2)(a)(viii): every record is kept for the same minimum. -/
theorem retention_uniform (r : RetainedRecord) : minRetentionYears r = 3 := by
  cases r <;> rfl

/-- Arts. 10(2), 12(4), 15(2), 17(2)(a)(viii): a record dated `start` may be destroyed on
    `on` only once the minimum period has run. -/
def mayDestroy (r : RetainedRecord) (start on : Date) : Bool :=
  decide ((start.addMonths (12 * minRetentionYears r)).toDays ≤ on.toDays)

/-- Arts. 10(2), 12(4), 15(2): once destruction is allowed it stays allowed. -/
theorem mayDestroy_mono (r : RetainedRecord) (s : Date) {a b : Date}
    (hab : a.toDays ≤ b.toDays) (h : mayDestroy r s a = true) : mayDestroy r s b = true := by
  simp only [mayDestroy, decide_eq_true_eq] at h ⊢
  omega

/-! ## Export (Arts. 11-14) -/

/-- Annex V: the diamond organisations implementing the system of warranties (Arts. 13, 17). -/
def annexV : List String :=
  ["Antwerpsche Diamantkring CV", "Beurs voor Diamanthandel CV",
   "Diamantclub van Antwerpen CV", "Vrije Diamanthandel NV"]

/-- Art. 12(1): a request for a Community certificate. -/
structure ExportRequest where
  /-- Art. 2(i): the CN code. -/
  code : Nat
  /-- Art. 12(1)(a)(i): conclusive evidence of lawful import under Art. 3. -/
  lawfullyImported : Bool
  /-- Art. 12(1)(a)(ii): mined or extracted in Greenland. -/
  minedInGreenland : Bool
  /-- Art. 12(1)(a)(ii): previously exported to a participant other than the Union. -/
  exportedBeyondUnion : Bool
  /-- Art. 13: signed declaration of a member of an Annex V organisation, accepted by the
      Community authority. -/
  annexVDeclarationAccepted : Bool
  /-- Art. 12(1)(b): the other information on the certificate is correct. -/
  infoCorrect : Bool
  /-- Art. 12(1)(c): the territory of destination. -/
  destination : Country
  /-- Art. 12(1)(d): transport in a tamper-resistant container. -/
  tamperResistant : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1)(a), Art. 13: conclusive evidence of lawful provenance. -/
def provenanceEvidence (r : ExportRequest) : Bool :=
  r.lawfullyImported || (r.minedInGreenland && !r.exportedBeyondUnion) ||
    r.annexVDeclarationAccepted

/-- Art. 12(1)(a)-(d): the Community authority may issue a Community certificate. -/
def mayIssue (r : ExportRequest) : Bool :=
  provenanceEvidence r && r.infoCorrect && r.destination.isParticipant && r.tamperResistant

/-- Art. 12(1)(c): no Community certificate for a destination outside Annex II. -/
theorem no_certificate_to_nonParticipant (r : ExportRequest) (n : String)
    (h : r.destination = .notListed n) : mayIssue r = false := by
  simp [mayIssue, h, Country.isParticipant]

/-- Art. 12(1)(a)(ii): Greenland diamonds once exported outside the Union need other evidence. -/
theorem greenland_reexport_needs_evidence (r : ExportRequest) (h1 : r.lawfullyImported = false)
    (h2 : r.exportedBeyondUnion = true) (h3 : r.annexVDeclarationAccepted = false) :
    mayIssue r = false := by
  simp [mayIssue, provenanceEvidence, h1, h2, h3]

/-- Art. 12(2)-(3): validation after verification (where the method requires it) and sealing
    on the responsibility of the authority. -/
def mayValidate (m : VerificationMethod) (selected contentMatches sealed : Bool) : Bool :=
  (!mustCheck m selected || contentMatches) && sealed

/-- Art. 12(2): never validated without sealing. -/
theorem no_validation_unsealed (m : VerificationMethod) (s c : Bool) :
    mayValidate m s c false = false := by
  simp [mayValidate]

/-- Art. 12(5): the last day of validity for export, two months from issue (Reg 1182/71). -/
def validityEnd (hol : List Date) (issue : Date) : Nat := periodEnd hol issue (.months 2)

/-- Art. 12(5): the Community certificate is valid for export on `d`. -/
def validForExport (hol : List Date) (issue d : Date) : Bool :=
  decide (issue.toDays ≤ d.toDays) && decide (d.toDays ≤ validityEnd hol issue)

/-- Art. 12(5): every day within two calendar months of issue is covered. -/
theorem valid_within_two_months (hol : List Date) (issue d : Date)
    (h1 : issue.toDays ≤ d.toDays) (h2 : d.toDays ≤ (issue.addMonths 2).toDays) :
    validForExport hol issue d = true := by
  have := lastDay_le_periodEnd hol issue (.months 2)
  simp only [Period.lastDay] at this
  simp only [validForExport, validityEnd, Bool.and_eq_true]
  exact ⟨decide_eq_true h1, decide_eq_true (Nat.le_trans h2 this)⟩

/-- Art. 11: an export shipment leaving the Union or Greenland. -/
structure ExportShipment where
  /-- Art. 2(i): the CN code. -/
  code : Nat
  /-- Art. 11(a): issue date of the Community certificate issued and validated by a Community
      authority, if any. -/
  certificateIssued : Option Date
  /-- Art. 11(b): tamper-resistant containers sealed under Art. 12(2). -/
  sealedUnderArt12 : Bool
  /-- The date of export. -/
  exportedOn : Date
  deriving DecidableEq, Repr

/-- Art. 11 with Art. 12(5): the export is prohibited unless a valid Community certificate
    accompanies the sealed containers. -/
def exportProhibited (hol : List Date) (s : ExportShipment) : Bool :=
  isRough s.code &&
    !(match s.certificateIssued with
      | none => false
      | some i => validForExport hol i s.exportedOn && s.sealedUnderArt12)

/-- Art. 11(a): no export of rough diamonds without a Community certificate. -/
theorem export_needs_certificate (hol : List Date) (s : ExportShipment)
    (hr : isRough s.code = true) (hc : s.certificateIssued = none) :
    exportProhibited hol s = true := by
  simp [exportProhibited, hr, hc]

/-- Art. 12(5): an expired certificate does not cover the export. -/
theorem expired_certificate_prohibited (hol : List Date) (s : ExportShipment) (i : Date)
    (hr : isRough s.code = true) (hc : s.certificateIssued = some i)
    (he : validityEnd hol i < s.exportedOn.toDays) : exportProhibited hol s = true := by
  have : validForExport hol i s.exportedOn = false := by
    simp only [validForExport, Bool.and_eq_false_iff, decide_eq_false_iff_not]
    right; omega
  simp [exportProhibited, hr, hc, this]

/-! ## Industry self-regulation (Art. 17) -/

/-- Art. 17(2): an application for listing in Annex V. -/
structure Organisation where
  /-- Art. 17(2)(a)(i)-(ii): sales only from legitimate sources with a written warranty on
      each invoice identifying seller, buyer, VAT number, quantity, value and delivery date. -/
  warrantyInvoices : Bool
  /-- Art. 17(2)(a)(iii)-(vi): no purchases from suspect, non-participant, condemned or
      advisory-notice sources, and no knowing trade in conflict diamonds. -/
  sourcingUndertakings : Bool
  /-- Art. 17(2)(a)(vii): employees informed. -/
  staffInformed : Bool
  /-- Art. 17(2)(a)(viii): invoices kept for at least three years. -/
  invoicesKeptYears : Nat
  /-- Art. 17(2)(a)(ix): annual independent audit of the records. -/
  independentAudit : Bool
  /-- Art. 17(2)(b)(i)-(iii): expulsion, publicity and notification, information of members. -/
  disciplinaryRules : Bool
  /-- Art. 17(2)(c): full list of members dealing in rough diamonds. -/
  memberList : Bool
  deriving DecidableEq, Repr

/-- Art. 17(2), (4): the organisation fulfils the requirements for listing in Annex V. -/
def eligibleForListing (o : Organisation) : Bool :=
  o.warrantyInvoices && o.sourcingUndertakings && o.staffInformed &&
    decide (3 ≤ o.invoicesKeptYears) && o.independentAudit && o.disciplinaryRules &&
    o.memberList

/-- Art. 17(2)(a)(viii): two years of invoices are not enough. -/
theorem short_retention_not_listed (o : Organisation) (h : o.invoicesKeptYears < 3) :
    eligibleForListing o = false := by
  have : decide (3 ≤ o.invoicesKeptYears) = false := decide_eq_false (by omega)
  simp [eligibleForListing, this]

/-- Art. 17(9): the authority supervising an organisation or member. -/
inductive Supervisor where
  | communityAuthority (m : MemberState)
  | commission
  deriving DecidableEq, Repr

/-- Art. 17(9): the Commission acts as Community authority where the Member State of
    establishment has designated none. -/
def supervisor (m : MemberState) : Supervisor :=
  if hasAuthority m then .communityAuthority m else .commission

/-- Art. 17(9): an organisation established in France is supervised by the Commission. -/
theorem france_supervised_by_commission : supervisor .france = .commission := by decide

/-- Art. 17(10): a member acting in another participant complies if it follows that
    participant's rules. -/
def memberCompliant (compliesArt17 actsInOtherParticipant compliesLocalRules : Bool) : Bool :=
  compliesArt17 || (actsInOtherParticipant && compliesLocalRules)

/-! ## Transit (Art. 18) -/

/-- Art. 18: a shipment entering the Union or Greenland. -/
structure TransitShipment where
  /-- Art. 18: entry solely for transit. -/
  solelyTransit : Bool
  /-- Art. 18: the final destination. -/
  finalDestination : Country
  /-- Art. 18: the original container is not tampered with at entry or exit. -/
  containerIntact : Bool
  /-- Art. 18: the original certificate is not tampered with at entry or exit. -/
  certificateIntact : Bool
  /-- Art. 18: the certificate clearly attests the transit purpose. -/
  transitAttested : Bool
  deriving DecidableEq, Repr

/-- Art. 18: the conditions of the transit exception (destination: a participant outside the
    Union and Greenland). -/
def transitException (t : TransitShipment) : Bool :=
  t.solelyTransit && t.finalDestination.isParticipant &&
    t.finalDestination != .listed .europeanUnion && t.containerIntact &&
    t.certificateIntact && t.transitAttested

/-- Arts. 3, 4, 11, 12, 14: the provisions at stake for shipments in transit. -/
inductive Provision where
  | art3 | art4 | art11 | art12 | art14
  deriving DecidableEq, Repr

/-- Art. 18: whether a provision applies to a shipment. -/
def provisionApplies (t : TransitShipment) : Provision → Bool
  | .art3 => true
  | .art4 | .art11 | .art12 | .art14 => !transitException t

/-- Art. 18: Art. 3 is not in the list of disapplied provisions. -/
theorem art3_applies_in_transit (t : TransitShipment) : provisionApplies t .art3 = true := rfl

/-- Art. 18: a qualifying transit needs no Community certificate under Art. 11. -/
theorem transit_no_export_certificate (t : TransitShipment) (h : transitException t = true) :
    provisionApplies t .art11 = false := by
  simp [provisionApplies, h]

/-- Art. 18: transit to a non-participant never qualifies. -/
theorem transit_to_nonParticipant (t : TransitShipment) (n : String)
    (h : t.finalDestination = .notListed n) : transitException t = false := by
  simp [transitException, h, Country.isParticipant]

/-! ## General provisions (Arts. 19, 24, 26, 27, 28) -/

/-- Art. 19(4): fees in cents may not exceed the cost of the operation; no levies. -/
def feeLawful (feeCents costCents levyCents : Nat) : Bool :=
  decide (feeCents ≤ costCents) && levyCents == 0

/-- Art. 19(4): a lawful fee is bounded by the cost. -/
theorem fee_le_cost {f c l : Nat} (h : feeLawful f c l = true) : f ≤ c := by
  simp only [feeLawful, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1

/-- Art. 24(2): prohibited circumvention requires knowing and intentional participation in an
    activity whose object or effect is circumvention. -/
def circumvention (knowingly intentionally objectOrEffect : Bool) : Bool :=
  knowingly && intentionally && objectOrEffect

/-- Art. 26 with Regulation (EU) No 833/2014, Art. 3p: the separate ban on diamonds of Russian
    origin, from `Russia833.diamondStart`, as modelled in `EuLaw.Sanctions.Russia833`. -/
def russianOriginBanned (origin : Country) (d : Date) : Bool :=
  origin == .listed .russia && decide (EuLaw.Sanctions.Russia833.diamondStart ≤ d)

/-- Art. 26: compliance with Art. 3 is not enough. The Russian Federation is still a
    participant in Annex II, so a certificate it validates satisfies Art. 3(a), while the
    Russia sanctions bar the import. -/
theorem art3_not_sufficient :
    Participant.russia ∈ annexII ∧
    art3Conditions ⟨EuLaw.Customs.Nomenclature.cn 7102 31 0,
      some ⟨.listed .russia, true⟩, true, true⟩ = true ∧
    russianOriginBanned (.listed .russia) ⟨2025, 6, 1⟩ = true := by decide

/-- Art. 27: a sanction capable of depriving the infringer of the economic benefit (amounts in
    cents). -/
def removesBenefit (sanctionCents benefitCents : Nat) : Bool := decide (benefitCents ≤ sanctionCents)

/-- Art. 28: the links that bring a situation within the Regulation. -/
inductive Link where
  /-- Art. 28(a): Union territory including its airspace. -/
  | unionTerritory
  /-- Art. 28(a): aircraft or vessel under the jurisdiction of a Member State. -/
  | memberStateCraft
  /-- Art. 28(b): a national of a Member State. -/
  | memberStateNational
  /-- Art. 28(b): a legal person incorporated or constituted under Member State law. -/
  | memberStateEntity
  /-- None of the above. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 28: the Regulation applies. -/
def inScope : Link → Bool
  | .none => false
  | _ => true

end EuLaw.Trade.Kimberley
