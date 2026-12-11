import EuLawLean.Time.Calendar

/-!
# Council Regulation (EC) No 338/97 on the protection of species of wild fauna and flora by
  regulating trade therein (the EU implementation of CITES)

Source: consolidated version 01997R0338-20260629 (CELLAR,
<http://publications.europa.eu/resource/celex/01997R0338-20260629>), ELI
<http://data.europa.eu/eli/reg/1997/338/oj>, OJ L 61, 3.3.1997, p. 1. The consolidation includes
all 27 amending acts recorded by CELLAR, the last being Commission Regulation (EU) 2026/1383 of
22 June 2026 (marker M27), which replaced the Annex to reflect amendments to the CITES Appendices.
The Commission Regulations among them replace the Annex; the articles were amended by
Regulations (EC) No 1882/2003 and No 398/2009 (implementing powers) and Regulation (EU) 2019/1010
(reporting), all included.

The species lists of Annexes A to D change several times a year. They are not reproduced: the
module models how a species falls into an Annex (Art. 3) and a handful of illustrative species.

Checked figures and rules:
* Art. 2(m): "primarily commercial purposes" are all purposes whose non-commercial aspects do not
  clearly predominate.
* Art. 2(t): a hybrid follows the more restrictive Annex of its parents; for hybrid plants with an
  Annex A parent, only if that species is annotated to that effect.
* Art. 2(w): worked specimens acquired more than 50 years before the entry into force of the
  Regulation (3 March 1997), so before 3 March 1947.
* Art. 3: Annex A = Appendix I without reservation, plus species threatened and in demand
  (3(1)(b)(i)) or listed for the effective protection of the genus (3(1)(b)(ii)); Annex B =
  Appendix II without reservation (other than Annex A), Appendix I with reservation, the non-CITES
  species of 3(2)(c) and the ecological threats of 3(2)(d); Annex C = Appendix III without
  reservation (other than Annexes A and B), Appendix II with reservation; Annex D = Appendix III
  with reservation and the non-listed species imported in numbers warranting monitoring.
* Art. 4: Annex A and B introduction needs an import permit of the Member State of destination
  presented at the border customs office, with the conditions of 4(1)(a) to (f) and 4(2)(a) to
  (c); Annex C needs an import notification plus a CITES export permit, re-export certificate or
  certificate of origin (4(3)); Annex D an import notification (4(4)); 4(5) lifts some conditions
  for reintroduced and old worked specimens; Commission restrictions under 4(6).
* Art. 5: export permit or re-export certificate for Annexes A, B and C, with the conditions of
  5(2), 5(3) and 5(4); Annex D needs none; relief of 5(6).
* Art. 6: recognition of rejections by other Member States and its exception (6(4)), duty to
  disclose an earlier rejection (6(3)).
* Art. 7: captive-bred Annex A specimens treated as Annex B save where Art. 8 applies (7(1)(a));
  transit (7(2)); dead personal or household effects (7(3)); registered scientific exchanges
  (7(4)).
* Art. 8: the commercial activities prohibited for Annex A (8(1)), exemption by certificate on
  grounds (a) to (h) (8(3)) or general derogation (8(4)), the Annex B extension unless lawful
  acquisition is proved (8(5)), sale of confiscated Annex B to D specimens (8(6)).
* Art. 9: prior authorisation to move a live Annex A specimen from the location in its permit or
  certificate (9(1)), granted only if the accommodation is adequate (9(2)(a)), except urgent
  veterinary treatment (9(3)); the Annex B information duty (9(4)).
* Art. 10: the certificates a management authority may issue.
* Art. 11: Community-wide validity (11(1)); voidness of a document issued on a false premise and
  of documents issued on its basis (11(2)(a)); an import permit based on a copy needs the original
  export document (11(4)).
* Art. 12: checks at designated customs offices (12(1)) or, exceptionally, at another office
  authorised by the management authority (12(4)).
* Art. 13(1) and (2): at least one management authority and one scientific authority with
  separate duties.
* Art. 16: the thirteen infringements of 16(1)(a) to (m); the seizure or return of live Annex B
  and C specimens arriving without a valid document (16(4)).
* Art. 22: entry into force on the date of publication (3 March 1997), application from
  1 June 1997.

Difference from the figures given with the task: Art. 11 of this Regulation sets no validity
period (Art. 11(5) only empowers the Commission to set time limits for issuance). The maximum
periods are in Commission Regulation (EC) No 865/2006 (OJ L 166, 19.6.2006, p. 1), Art. 10(1) to
(3), read on CELLAR in this run in its original text (later amendments of that Regulation not
checked): import permits at most 12 months, export permits and re-export certificates at most six
months, travelling exhibition and personal ownership certificates at most three years; after
expiry they are void (Art. 10(4)). They are modelled separately (`maxValidityMonths`).

Case law (read on CELLAR in this run):
* C-344/08 Rubach, judgment of 16 July 2009, operative part: Art. 8(5) must be interpreted as
  meaning that, in criminal proceedings for an infringement of that provision, any type of
  evidence admissible under national procedural law in similar proceedings is in principle
  admissible to establish that Annex B specimens were lawfully acquired. This is why
  `CommercialFacts.lawfulAcquisitionProved` is a single input with no prescribed form of proof.

Modelled: Arts. 2 (definitions (m), (t), (w)), 3, 4, 5, 6, 7, 8, 9, 10, 11 (paragraphs 1, 2 and
4), 12 (paragraphs 1 and 4), 13 (paragraphs 1 and 2), 16 and 22.

Not modelled: the object (Art. 1), the hybrid plant rule beyond the annotation test, Art. 4(7),
the Commission restrictions themselves (Arts. 4(6), 5(7), 9(6)), national holding bans
(Art. 8(2)), the reporting, monitoring and information duties (Arts. 14, 15 and 20), the
Scientific Review Group, committee and implementing powers (Arts. 17 to 19), the repeal and
transitional rules (Art. 21) and the species lists of the Annex beyond the examples.

Assumptions:
* Qualitative findings (no harmful effect, adequate accommodation, no other factors, acceptable
  purpose, lawful acquisition, careful shipment) are inputs.
* Art. 3 is applied with the priority its wording gives: Annex B (a) excludes species in Annex A,
  Annex C (a) excludes species in Annexes A and B, Annex D (a) covers species not in A to C.
  The criteria of Art. 3(1)(b) and 3(2)(d) apply whatever the CITES listing.
* The flattened text of the Annex does not show which column a species is in. The examples
  rely on what the text itself states: the two vicuna entries name their Annex; Griffith's red
  fox appears after the heading "Annex D". The tiger is listed as "(I)" and taken to be in
  Annex A without reservation. Hermann's tortoise is listed individually as "(II)" while
  "Testudinidae spp. (II)" covers all tortoises except those in Annex A: it is read as Annex A
  under Art. 3(1)(b). The honey badger, "(III Botswana)", is read as Annex C.
* Art. 5(2)(c)(ii): the first indent (no primarily commercial use) applies to species not in
  Appendix I; for species of Art. 3(1)(a) an import permit of the destination State must have
  been issued (the second indent, written for exports to a State party to the Convention).
* Art. 2(w): "more than 50 years before the entry into force" means acquired on a day strictly
  before 3 March 1947.
* Art. 7(1)(a) applies to Arts. 4, 5 and 9, but not to Art. 8 ("save where Article 8 applies").
* Art. 7(3) personal effects and Art. 7(4) scientific exchanges are inputs asserting compliance
  with the conditions specified by the Commission.
* The third paragraph of Art. 22 as printed in the consolidation lists "Articles 12, 13, 14 (3),
  116, 17, 18, 19 and 21(3)"; the original text (CELLAR, 31997R0338, read in this run) reads
  "16", which is modelled.
* Art. 7(1)(a) also applies to Art. 9: a captive-bred live Annex A specimen moves under the
  Annex B rule of Art. 9(4) and needs no Art. 9(1) authorisation.
* Art. 11(1) "without prejudice to stricter measures": a stricter national measure is read as
  making the document ineffective in that Member State (`validInMemberState`).
-/

namespace EuLaw.Environment.WildlifeTrade

open EuLaw.Time

/-! ### Dates (Art. 22) and definitions (Art. 2) -/

/-- Art. 22, first paragraph: entry into force on the date of publication, OJ L 61, 3.3.1997. -/
def entryIntoForce : Date := ⟨1997, 3, 3⟩

/-- Art. 22, second paragraph: the Regulation applies from 1 June 1997. -/
def applicationDate : Date := ⟨1997, 6, 1⟩

/-- Art. 22, third paragraph: provisions applying from entry into force ("16" as in the original
text, printed "116" in the consolidation). -/
def earlyProvisions : List String := ["12", "13", "14(3)", "16", "17", "18", "19", "21(3)"]

/-- Art. 22: the date from which a provision applies. -/
def appliesFrom (provision : String) : Date :=
  if earlyProvisions.contains provision then entryIntoForce else applicationDate

/-- Art. 22: entry into force precedes the date of application. -/
theorem entryIntoForce_before_application : entryIntoForce.key < applicationDate.key := by
  decide

/-- Art. 2(m): purposes are primarily commercial unless the non-commercial aspects clearly
predominate. -/
def primarilyCommercial (nonCommercialClearlyPredominates : Bool) : Bool :=
  !nonCommercialClearlyPredominates

/-- Art. 2(w): the cut-off date, 50 years before entry into force (3 March 1947). -/
def workedCutoff : Date := ⟨entryIntoForce.year - 50, entryIntoForce.month, entryIntoForce.day⟩

/-- Art. 2(w): a worked specimen acquired more than 50 years previously: significantly altered
for jewellery, adornment, art, utility or musical instruments, needing no further work, acquired
before 3 March 1947 to the satisfaction of the management authority. -/
def workedOver50Years (acquired : Date) (significantlyAltered needsNoFurtherWork
    authoritySatisfied : Bool) : Bool :=
  decide (acquired.key < workedCutoff.key) && significantlyAltered && needsNoFurtherWork &&
    authoritySatisfied

/-- Art. 2(w): the cut-off is 3 March 1947. -/
theorem workedCutoff_eq : workedCutoff = ⟨1947, 3, 3⟩ := rfl

/-! ### Annexes and the CITES Appendices (Art. 3) -/

/-- Art. 3: the four Annexes of the Regulation. -/
inductive Annex where
  | A | B | C | D
  deriving DecidableEq, Repr

/-- Art. 2(t), second subparagraph: how restrictive an Annex is (A most, D least). -/
def Annex.rank : Annex → Nat
  | .A => 4
  | .B => 3
  | .C => 2
  | .D => 1

/-- Art. 2(t): the more restrictive of two Annexes. -/
def Annex.moreRestrictive (a b : Annex) : Annex := if b.rank ≤ a.rank then a else b

/-- Art. 3: the Appendices of the Convention (Art. 2(b)). -/
inductive Appendix where
  | I | II | III
  deriving DecidableEq, Repr

/-- Art. 3: the facts that decide in which Annex a species is listed. -/
structure Listing where
  /-- CITES Appendix of the species, if any. -/
  appendix : Option Appendix := none
  /-- The Member States entered a reservation on the CITES listing (Art. 3(1)(a) to 3(4)(b)). -/
  reservation : Bool := false
  /-- Art. 3(1)(b)(i): in demand and threatened with extinction or so rare that any trade
  imperils it. -/
  threatenedAndInDemand : Bool := false
  /-- Art. 3(1)(b)(ii): listing essential for the protection of a genus or species most of whose
  members are in Annex A. -/
  essentialForTaxon : Bool := false
  /-- Art. 3(2)(c)(i): trade levels might not be compatible with survival or ecological role. -/
  tradeIncompatible : Bool := false
  /-- Art. 3(2)(c)(ii): similarity in appearance to species in Annex A or B. -/
  lookAlike : Bool := false
  /-- Art. 3(2)(d): live specimens would be an ecological threat to indigenous species. -/
  ecologicalThreat : Bool := false
  /-- Art. 3(4)(a): imported in such numbers as to warrant monitoring. -/
  warrantsMonitoring : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1): the species qualifies for Annex A. -/
def Listing.qualifiesA (l : Listing) : Bool :=
  (l.appendix == some .I && !l.reservation) || l.threatenedAndInDemand || l.essentialForTaxon

/-- Art. 3(2)(c): the species is in neither Appendix I nor Appendix II. -/
def Listing.notInAppendixIorII (l : Listing) : Bool :=
  l.appendix != some .I && l.appendix != some .II

/-- Art. 3(2): the species qualifies for Annex B (before the exclusion of Annex A species). -/
def Listing.qualifiesB (l : Listing) : Bool :=
  (l.appendix == some .II && !l.reservation) || (l.appendix == some .I && l.reservation) ||
    (l.notInAppendixIorII && (l.tradeIncompatible || l.lookAlike)) || l.ecologicalThreat

/-- Art. 3(3): the species qualifies for Annex C (before the exclusion of Annex A and B
species). -/
def Listing.qualifiesC (l : Listing) : Bool :=
  (l.appendix == some .III && !l.reservation) || (l.appendix == some .II && l.reservation)

/-- Art. 3(4): the species qualifies for Annex D (before the exclusion of Annex A to C
species). -/
def Listing.qualifiesD (l : Listing) : Bool :=
  (l.appendix == some .III && l.reservation) || l.warrantsMonitoring

/-- Art. 3: the Annex in which the species is listed, if any. -/
def Listing.annex (l : Listing) : Option Annex :=
  if l.qualifiesA then some .A
  else if l.qualifiesB then some .B
  else if l.qualifiesC then some .C
  else if l.qualifiesD then some .D
  else none

/-- Art. 3(1)(a): an Appendix I species without reservation is in Annex A. -/
theorem appendixI_annexA (l : Listing) (h1 : l.appendix = some .I) (h2 : l.reservation = false) :
    l.annex = some .A := by
  simp [Listing.annex, Listing.qualifiesA, h1, h2]

/-- Arts. 3(2)(b), 3(3)(b) and 3(4)(b): a reservation moves a CITES species one Annex down, when
no criterion of the Regulation's own applies. -/
theorem reservation_moves_down (a : Appendix) :
    ({ appendix := some a, reservation := true } : Listing).annex =
      some (match a with | .I => .B | .II => .C | .III => .D) := by
  cases a <;> decide

/-- Art. 3(1)(b), counterexample to "Annex A = Appendix I": a species of Appendix II can be in
Annex A. -/
theorem appendixII_can_be_annexA :
    ∃ l : Listing, l.appendix = some .II ∧ l.annex = some .A :=
  ⟨{ appendix := some .II, threatenedAndInDemand := true }, rfl, by decide⟩

/-- Art. 3: a species without a CITES listing and meeting no criterion is in no Annex. -/
theorem unlisted_none : ({} : Listing).annex = none := by decide

/-- Art. 2(t), second subparagraph: the Annex of a hybrid animal is the more restrictive Annex of
its parents (one parent may be unlisted). -/
def hybridAnnex : Option Annex → Option Annex → Option Annex
  | some a, some b => some (a.moreRestrictive b)
  | some a, none => some a
  | none, b => b

/-- Art. 2(t), last sentence: for a hybrid plant with an Annex A parent, the more restrictive
Annex applies only if that species is annotated to that effect. -/
def plantHybridMoreRestrictiveApplies (p q : Option Annex) (annotated : Bool) : Bool :=
  if p == some .A || q == some .A then annotated else true

/-- Art. 2(t): a hybrid is never less restricted than either listed parent. -/
theorem hybridAnnex_rank_ge_left (a : Annex) (q : Option Annex) :
    ∃ b, hybridAnnex (some a) q = some b ∧ a.rank ≤ b.rank := by
  cases q with
  | none => exact ⟨a, rfl, Nat.le_refl _⟩
  | some b =>
    refine ⟨a.moreRestrictive b, rfl, ?_⟩
    unfold Annex.moreRestrictive
    split <;> omega

/-! ### Illustrative species (Annex) -/

/-- Annex: a few species of the consolidated Annex, used as examples. -/
inductive Species where
  /-- Panthera tigris, "(I)". -/
  | tiger
  /-- Vicugna vicugna, populations of Peru among those "included in Annex B", "(II)". -/
  | vicunaPeru
  /-- Vicugna vicugna, other populations, "(I)", "included in Annex A". -/
  | vicunaOther
  /-- Testudo hermanni, "(II)". -/
  | hermannsTortoise
  /-- Mellivora capensis, "(III Botswana)". -/
  | honeyBadger
  /-- Vulpes vulpes griffithi, "(III India) §1", under the heading Annex D. -/
  | griffithsRedFox
  deriving DecidableEq, Repr

/-- Art. 3 and the Annex: the listing facts of the example species (see Assumptions). -/
def Species.listing : Species → Listing
  | .tiger => { appendix := some .I }
  | .vicunaPeru => { appendix := some .II }
  | .vicunaOther => { appendix := some .I }
  | .hermannsTortoise => { appendix := some .II, threatenedAndInDemand := true }
  | .honeyBadger => { appendix := some .III }
  | .griffithsRedFox => { appendix := some .III, reservation := true }

/-- Annex, note 16: what parts of an Annex D fauna species are covered. -/
inductive SpecimenForm where
  | live | wholeDead | skin | otherPart
  deriving DecidableEq, Repr

/-- Annex, note 16: for Annex D fauna the Regulation covers only live and whole or substantially
whole dead specimens, plus whole skins for taxa annotated §1. -/
def annexDFaunaCovered (form : SpecimenForm) (annotatedSection1 : Bool) : Bool :=
  match form with
  | .live | .wholeDead => true
  | .skin => annotatedSection1
  | .otherPart => false

/-! ### Introduction into the Community (Arts. 4, 7 and 12) -/

/-- Art. 7(1)(a): captive-bred or artificially propagated Annex A specimens are treated as
Annex B specimens (for Arts. 4, 5 and 9; not for Art. 8). -/
def treatedAnnex (a : Annex) (captiveBred : Bool) : Annex :=
  if a == .A && captiveBred then .B else a

/-- Art. 4: the document presented at the border customs office. -/
inductive ImportDoc where
  | permit | notification
  deriving DecidableEq, Repr

/-- Art. 4(1) to (4): import permit for Annexes A and B, import notification for C and D. -/
def Annex.importDoc : Annex → ImportDoc
  | .A | .B => .permit
  | .C | .D => .notification

/-- Art. 4(3): Annex C introduction also needs a CITES export permit, re-export certificate or
certificate of origin; Annex D (4(4)) needs only the notification. Annexes A and B need the
foreign document as a condition of the permit (Art. 4(1)(b)(i), 4(2)(c)). -/
def Annex.needsForeignDocument : Annex → Bool
  | .A | .B | .C => true
  | .D => false

/-- Art. 4(1) and (2): the facts on which an import permit is assessed. -/
structure ImportFacts where
  /-- Annex in which the species is listed. -/
  annex : Annex
  /-- Live specimen. -/
  live : Bool := false
  /-- Art. 7(1)(a): born and bred in captivity or artificially propagated. -/
  captiveBred : Bool := false
  /-- Species in Annex A under Art. 3(1)(a) (Appendix I). -/
  appendixISpecies : Bool := false
  /-- Introduction from the sea (Art. 2(e)). -/
  fromSea : Bool := false
  /-- Art. 4(1)(a)(i) and 4(2)(a): scientific authority: no harmful effect on conservation
  status or range. -/
  noHarmfulEffect : Bool := false
  /-- Art. 4(1)(a)(ii): purposes of Art. 8(3)(e) to (g) or not detrimental to survival. -/
  acceptablePurpose : Bool := false
  /-- Art. 4(1)(b)(i): documentary evidence of lawful obtaining (the CITES export document). -/
  legalAcquisitionEvidence : Bool := false
  /-- Art. 4(1)(c): the scientific authority is satisfied with the accommodation. -/
  accommodationApproved : Bool := false
  /-- Art. 4(2)(b): the applicant gives documentary evidence of adequate accommodation. -/
  accommodationEvidence : Bool := false
  /-- Art. 4(1)(d): not to be used for primarily commercial purposes (Art. 2(m)). -/
  notPrimarilyCommercial : Bool := false
  /-- Art. 4(1)(e): no other conservation factor militates against issuance. -/
  noOtherFactors : Bool := false
  /-- Art. 4(1)(f): live specimens from the sea prepared and shipped to minimise risk. -/
  shippedCarefully : Bool := false
  /-- Art. 4(6): a Commission restriction bars this introduction. -/
  restricted : Bool := false
  /-- Art. 4(5): reintroduction of lawfully held specimens or worked specimens over 50 years. -/
  reintroducedOrWorked : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(1)(f), applied through 4(2)(c): careful shipment for live specimens from the sea. -/
def ImportFacts.seaShipmentOk (f : ImportFacts) : Bool :=
  !(f.fromSea && f.live) || f.shippedCarefully

/-- Art. 4(1), with the relief of 4(5): the conditions for an Annex A import permit. The
documentary evidence of 4(1)(b)(i) may be missing for Appendix I species (4(1)(b)(ii)); the
original permit is then withheld (`permitWithheld`). -/
def ImportFacts.annexAConditions (f : ImportFacts) : Bool :=
  !f.restricted &&
  (f.reintroducedOrWorked || (f.noHarmfulEffect && f.acceptablePurpose)) &&
  (f.legalAcquisitionEvidence || f.appendixISpecies) &&
  (!f.live || f.accommodationApproved) &&
  (f.reintroducedOrWorked || f.notPrimarilyCommercial) &&
  f.noOtherFactors && f.seaShipmentOk

/-- Art. 4(1)(b)(ii): the original Annex A permit is withheld until the CITES export permit or
re-export certificate is presented. -/
def ImportFacts.permitWithheld (f : ImportFacts) : Bool :=
  f.appendixISpecies && !f.legalAcquisitionEvidence

/-- Art. 4(2), with the relief of 4(5) (which lifts all of 4(2)(a) to (c)): the conditions for
an Annex B import permit. -/
def ImportFacts.annexBConditions (f : ImportFacts) : Bool :=
  !f.restricted &&
  (f.reintroducedOrWorked ||
    (f.noHarmfulEffect && (!f.live || f.accommodationEvidence) && f.legalAcquisitionEvidence &&
      f.noOtherFactors && f.seaShipmentOk))

/-- Arts. 4(1), 4(2) and 7(1)(a): may an import permit be issued for these facts. -/
def ImportFacts.permitIssuable (f : ImportFacts) : Bool :=
  match treatedAnnex f.annex f.captiveBred with
  | .A => f.annexAConditions
  | .B => f.annexBConditions
  | .C | .D => false

/-- Art. 12(1) and (4): a customs office used for the checks. -/
structure CustomsOffice where
  /-- Designated by the Member State under Art. 12(1). -/
  designated : Bool
  /-- Stated to be intended for live specimens (Art. 12(1)). -/
  forLiveSpecimens : Bool := false
  deriving DecidableEq, Repr

/-- Art. 12(1) and (4): checks take place at a designated office or, in exceptional cases, at
another office authorised by the management authority. -/
def CustomsOffice.acceptable (o : CustomsOffice) (exceptionalAuthorisation : Bool) : Bool :=
  o.designated || exceptionalAuthorisation

/-- Arts. 4 and 7: an introduction into the Community as presented at the border. -/
structure Introduction where
  /-- The facts of the specimen and the permit conditions. -/
  facts : ImportFacts
  /-- Art. 7(2): in transit through the Community (Art. 2(v)). -/
  transit : Bool := false
  /-- Art. 7(2)(b): species listed under Art. 3(1) or 3(2)(a) or (b). -/
  citesListedBasis : Bool := false
  /-- Art. 7(2)(b): a valid CITES export or re-export document naming the destination. -/
  transitDocument : Bool := false
  /-- Art. 7(3): dead personal or household effects complying with the Commission rules. -/
  personalEffects : Bool := false
  /-- Art. 7(4): registered non-commercial scientific exchange with the prescribed label. -/
  scientificExchange : Bool := false
  /-- Document presented at the border customs office. -/
  presented : Option ImportDoc := none
  /-- Art. 4(3): CITES export permit, re-export certificate or certificate of origin
  presented (Annex C). -/
  foreignDocument : Bool := false
  /-- The office where the checks take place (Art. 12). -/
  office : CustomsOffice := ⟨true, false⟩
  /-- Art. 12(4): exceptional authorisation for another office. -/
  exceptionalAuthorisation : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 4, 7 and 12: is the introduction lawful. -/
def Introduction.lawful (i : Introduction) : Bool :=
  if i.scientificExchange || i.personalEffects then true
  else if i.transit then !i.citesListedBasis || i.transitDocument
  else
    i.office.acceptable i.exceptionalAuthorisation &&
    match treatedAnnex i.facts.annex i.facts.captiveBred with
    | .A => i.presented == some .permit && i.facts.permitIssuable && !i.facts.permitWithheld
    | .B => i.presented == some .permit && i.facts.permitIssuable
    | .C => i.presented == some .notification && i.foreignDocument
    | .D => i.presented == some .notification

/-- Art. 4: Annexes A and B need a permit, C and D a notification. -/
theorem importDoc_permit_iff (a : Annex) : a.importDoc = .permit ↔ 3 ≤ a.rank := by
  cases a <;> decide

/-- Art. 4(1)(d): an Annex A permit (no Art. 4(5) relief) needs a non-commercial purpose. -/
theorem annexA_needs_noncommercial (f : ImportFacts) (h : f.annexAConditions = true)
    (hr : f.reintroducedOrWorked = false) : f.notPrimarilyCommercial = true := by
  simp only [ImportFacts.annexAConditions, hr, Bool.false_or, Bool.and_eq_true] at h
  exact h.1.1.2

/-- Art. 4(2): an Annex B permit may be issued for a commercial import. -/
theorem annexB_commercial_possible :
    ∃ f : ImportFacts, f.annexBConditions = true ∧ f.notPrimarilyCommercial = false :=
  ⟨{ annex := .B, noHarmfulEffect := true, legalAcquisitionEvidence := true,
     noOtherFactors := true }, by decide, rfl⟩

/-- Art. 4(1) and (2): Annex A conditions imply Annex B conditions once the documentary evidence
of lawful obtaining and of the accommodation is also available. -/
theorem annexA_stricter (f : ImportFacts) (h : f.annexAConditions = true)
    (he : f.legalAcquisitionEvidence = true) (ha : f.live = true → f.accommodationEvidence = true) :
    f.annexBConditions = true := by
  cases f with
  | mk annex live cb a1 sea harm purp ev appr evid nc other ship restr relief =>
  simp only [ImportFacts.annexAConditions, ImportFacts.annexBConditions,
    ImportFacts.seaShipmentOk] at *
  cases relief <;> cases live <;> simp_all

/-- Art. 4(1)(b)(ii), counterexample to "Annex A conditions include Annex B conditions": an
Appendix I species may get an Annex A permit (withheld) without the export document that an
Annex B permit always needs. -/
theorem annexA_not_superset :
    ∃ f : ImportFacts, f.annexAConditions = true ∧ f.annexBConditions = false ∧ f.permitWithheld :=
  ⟨{ annex := .A, appendixISpecies := true, noHarmfulEffect := true, acceptablePurpose := true,
     notPrimarilyCommercial := true, noOtherFactors := true }, by decide, by decide, rfl⟩

/-- Art. 7(1)(a): a captive-bred Annex A specimen is imported under the Annex B conditions. -/
theorem captiveBred_import_as_B (f : ImportFacts) (h1 : f.annex = .A) (h2 : f.captiveBred = true) :
    f.permitIssuable = f.annexBConditions := by
  simp [ImportFacts.permitIssuable, treatedAnnex, h1, h2]

/-- Art. 4(4): an Annex D introduction needs only the notification at an acceptable office. -/
theorem annexD_notification_suffices (f : ImportFacts) (h : f.annex = .D) :
    ({ facts := f, presented := some .notification } : Introduction).lawful = true := by
  simp [Introduction.lawful, treatedAnnex, h, CustomsOffice.acceptable]

/-- Art. 4(1): non-vacuity: a lawful introduction of a live Annex A specimen. -/
theorem annexA_import_witness :
    ∃ i : Introduction, i.facts.annex = .A ∧ i.facts.live = true ∧ i.lawful = true :=
  ⟨{ facts := { annex := .A, live := true, noHarmfulEffect := true, acceptablePurpose := true,
                legalAcquisitionEvidence := true, accommodationApproved := true,
                notPrimarilyCommercial := true, noOtherFactors := true },
     presented := some .permit }, rfl, rfl, by decide⟩

/-! ### Export and re-export (Arts. 5 and 7) -/

/-- Art. 5: the facts on which an export permit or re-export certificate is assessed. -/
structure ExportFacts where
  /-- Annex in which the species is listed. -/
  annex : Annex
  /-- Re-export (Art. 2(n)) rather than export. -/
  reExport : Bool := false
  /-- Live specimen. -/
  live : Bool := false
  /-- Art. 7(1)(a): born and bred in captivity or artificially propagated. -/
  captiveBred : Bool := false
  /-- Species of Art. 3(1)(a) (Appendix I). -/
  appendixISpecies : Bool := false
  /-- Art. 5(2)(a): written advice of no harmful effect. -/
  noHarmfulEffect : Bool := false
  /-- Art. 5(2)(b): documentary evidence of lawful obtaining. -/
  legalAcquisition : Bool := false
  /-- Art. 5(2)(c)(i): live specimens prepared and shipped to minimise risk. -/
  shippedCarefully : Bool := false
  /-- Art. 5(2)(c)(ii), first indent: no primarily commercial use. -/
  notPrimarilyCommercial : Bool := false
  /-- Art. 5(2)(c)(ii), second indent: an import permit of the destination has been issued. -/
  importPermitIssued : Bool := false
  /-- Art. 5(2)(d): no other conservation factor militates against issuance. -/
  noOtherFactors : Bool := false
  /-- Art. 5(3)(a) to (d): evidence of lawful introduction or earlier lawful presence. -/
  reExportEvidence : Bool := false
  /-- Art. 5(6): worked specimens over 50 years, or dead specimens acquired before the rules
  applied. -/
  oldSpecimen : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5(2)(c)(i). -/
def ExportFacts.shipmentOk (f : ExportFacts) : Bool := !f.live || f.shippedCarefully

/-- Art. 5(2)(c)(ii) with the relief of 5(6). -/
def ExportFacts.purposeOk (f : ExportFacts) : Bool :=
  f.oldSpecimen || (if f.appendixISpecies then f.importPermitIssued else f.notPrimarilyCommercial)

/-- Art. 5(2)(a) with the relief of 5(6). -/
def ExportFacts.harmOk (f : ExportFacts) : Bool := f.oldSpecimen || f.noHarmfulEffect

/-- Art. 5: no document is needed for Annex D (Art. 5 covers Annexes A, B and C only). -/
def Annex.needsExportDocument : Annex → Bool
  | .A | .B | .C => true
  | .D => false

/-- Arts. 5(2) to 5(4) and 7(1)(a): may the export permit or re-export certificate be issued. -/
def ExportFacts.documentIssuable (f : ExportFacts) : Bool :=
  match treatedAnnex f.annex f.captiveBred with
  | .A =>
    if f.reExport then f.shipmentOk && f.purposeOk && f.noOtherFactors && f.reExportEvidence
    else f.harmOk && f.legalAcquisition && f.shipmentOk && f.purposeOk && f.noOtherFactors
  | .B | .C =>
    if f.reExport then f.shipmentOk && f.noOtherFactors && f.reExportEvidence
    else f.harmOk && f.legalAcquisition && f.shipmentOk && f.noOtherFactors
  | .D => true

/-- Art. 5(2) and (4): whatever satisfies the Annex A export conditions satisfies the Annex B
ones; Annex A is the strictest export regime. -/
theorem annexA_export_strictest (f : ExportFacts) (h1 : f.annex = .A) (h2 : f.captiveBred = false)
    (h : f.documentIssuable = true) : ({ f with annex := .B }).documentIssuable = true := by
  simp only [ExportFacts.documentIssuable, treatedAnnex, h1, h2] at h
  simp only [ExportFacts.documentIssuable, treatedAnnex, ExportFacts.shipmentOk,
    ExportFacts.harmOk] at h ⊢
  cases hr : f.reExport <;> simp_all

/-- Art. 5: Annex D specimens leave the Community without an export document. -/
theorem annexD_export_free (f : ExportFacts) (h : f.annex = .D) : f.documentIssuable = true := by
  simp [ExportFacts.documentIssuable, treatedAnnex, h]

/-- Art. 5(2)(c)(ii), counterexample to "Annex B commercial exports are barred": the
non-commercial condition binds only Annex A. -/
theorem annexB_commercial_export :
    ∃ f : ExportFacts, f.annex = .B ∧ f.notPrimarilyCommercial = false ∧
      f.documentIssuable = true :=
  ⟨{ annex := .B, noHarmfulEffect := true, legalAcquisition := true, noOtherFactors := true },
    rfl, rfl, by decide⟩

/-! ### Rejections (Art. 6) -/

/-- Art. 6: an earlier rejection of an application for the same specimens. -/
structure PriorRejection where
  /-- Art. 6(4)(a): the rejection is based on the provisions of the Regulation. -/
  basedOnRegulation : Bool
  /-- Art. 6(4)(b): circumstances have significantly changed. -/
  circumstancesChanged : Bool := false
  /-- Art. 6(4)(b): new evidence supporting the application. -/
  newEvidence : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(4)(a) and (b): the other Member States must recognise the rejection. -/
def PriorRejection.mustRecognise (r : PriorRejection) : Bool :=
  r.basedOnRegulation && !(r.circumstancesChanged || r.newEvidence)

/-- Art. 6(4)(b): issuing despite the rejection must be reported to the Commission with
reasons. -/
def PriorRejection.reportIfIssued (r : PriorRejection) : Bool :=
  r.basedOnRegulation && (r.circumstancesChanged || r.newEvidence)

/-- Art. 6(4): an authority may not issue against a recognised rejection, and every lawful
issuance after a rejection based on the Regulation is reported. -/
theorem rejection_exclusive (r : PriorRejection) (h : r.basedOnRegulation = true) :
    r.mustRecognise = !r.reportIfIssued := by
  simp [PriorRejection.mustRecognise, PriorRejection.reportIfIssued, h]

/-! ### Commercial activities (Art. 8) -/

/-- Art. 8(1), with Art. 2(p) (hire, barter and exchange are sale): the activities in question. -/
inductive Activity where
  | purchase | offerToPurchase | acquisitionForCommercialPurposes
  | displayForCommercialPurposes | useForCommercialGain | sale | hire | barter | exchange
  | keepingForSale | offeringForSale | transportingForSale
  /-- Any other use, such as private keeping or a gift. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 8(1) and Art. 2(p): the activity is one the prohibition covers. -/
def Activity.prohibitedKind : Activity → Bool
  | .other => false
  | _ => true

/-- Art. 8(3)(a) to (h): grounds for an exemption certificate. -/
inductive ExemptionGround where
  /-- (a) acquired or introduced before the CITES or Annex A rules applied. -/
  | a_preConvention
  /-- (b) worked specimens acquired more than 50 years previously. -/
  | b_worked
  /-- (c) lawfully introduced and used for non-detrimental purposes. -/
  | c_introducedNonDetrimental
  /-- (d) captive-born and bred animals, artificially propagated plants. -/
  | d_captiveBred
  /-- (e) advancement of science or essential biomedical purposes. -/
  | e_science
  /-- (f) breeding or propagation with conservation benefits. -/
  | f_breeding
  /-- (g) research or education aimed at conservation. -/
  | g_research
  /-- (h) taken lawfully from the wild in a Member State. -/
  | h_memberStateWild
  deriving DecidableEq, Repr

/-- Art. 8(3): an application for an exemption certificate. -/
structure CertificateApplication where
  /-- The ground relied on. -/
  ground : Option ExemptionGround
  /-- The facts of the ground are established. -/
  groundEstablished : Bool
  /-- The management authority, deciding case by case, grants it. -/
  authorityGrants : Bool
  deriving DecidableEq, Repr

/-- Art. 8(3): the certificate may be issued only on an established ground. -/
def CertificateApplication.mayIssue (c : CertificateApplication) : Bool :=
  c.ground.isSome && c.groundEstablished

/-- Art. 8(3): the certificate is issued (case by case: a ground is necessary, not sufficient). -/
def CertificateApplication.issued (c : CertificateApplication) : Bool :=
  c.mayIssue && c.authorityGrants

/-- Art. 8(3): no certificate without a ground. -/
theorem certificate_needs_ground (c : CertificateApplication) (h : c.issued = true) :
    c.ground.isSome = true := by
  simp only [CertificateApplication.issued, CertificateApplication.mayIssue,
    Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 8(3), counterexample: an established ground does not oblige the authority to issue. -/
theorem ground_not_sufficient :
    ∃ c : CertificateApplication, c.mayIssue = true ∧ c.issued = false :=
  ⟨⟨some .d_captiveBred, true, false⟩, rfl, rfl⟩

/-- Art. 8: the facts of a commercial activity in a specimen. -/
structure CommercialFacts where
  /-- Annex of the species. -/
  annex : Annex
  /-- The activity. -/
  activity : Activity
  /-- Art. 7(1)(a) does not apply where Art. 8 applies: kept only to show it changes nothing. -/
  captiveBred : Bool := false
  /-- Art. 8(3): an exemption certificate issued for the specimen. -/
  certificate : Bool := false
  /-- Art. 8(4): a general derogation adopted by the Commission covers the case. -/
  generalDerogation : Bool := false
  /-- Art. 8(5): lawful acquisition (and introduction) proved to the competent authority; any
  evidence admissible under national procedure counts (C-344/08 Rubach). -/
  lawfulAcquisitionProved : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1), (3), (4) and (5): is the activity lawful under Art. 8. -/
def CommercialFacts.lawful (c : CommercialFacts) : Bool :=
  !c.activity.prohibitedKind ||
    match c.annex with
    | .A => c.certificate || c.generalDerogation
    | .B => c.lawfulAcquisitionProved
    | .C | .D => true

/-- Art. 8(1) and (3): commercial use of an Annex A specimen is prohibited unless exempted by a
certificate or a general derogation. -/
theorem annexA_commercial_prohibited_unless_exempt (c : CommercialFacts) (h1 : c.annex = .A)
    (h2 : c.activity.prohibitedKind = true) :
    c.lawful = true ↔ (c.certificate = true ∨ c.generalDerogation = true) := by
  simp [CommercialFacts.lawful, h1, h2]

/-- Arts. 7(1)(a) and 8: captive breeding alone does not lift the Annex A prohibition. -/
theorem captiveBred_still_prohibited (act : Activity) (h : act.prohibitedKind = true) :
    ({ annex := .A, activity := act, captiveBred := true } : CommercialFacts).lawful = false := by
  simp [CommercialFacts.lawful, h]

/-- Art. 8(5) (C-344/08 Rubach): an Annex B activity is lawful exactly when lawful acquisition
is proved. -/
theorem annexB_needs_proof (c : CommercialFacts) (h1 : c.annex = .B)
    (h2 : c.activity.prohibitedKind = true) : c.lawful = c.lawfulAcquisitionProved := by
  simp [CommercialFacts.lawful, h1, h2]

/-- Art. 8(1): an activity outside the list (a gift, private keeping) is not caught. -/
theorem other_activity_lawful (a : Annex) :
    ({ annex := a, activity := .other } : CommercialFacts).lawful = true := rfl

/-- Art. 8: Annex C and D specimens are not subject to the prohibition. -/
theorem annexCD_free (c : CommercialFacts) (h : c.annex = .C ∨ c.annex = .D) :
    c.lawful = true := by
  rcases h with h | h <;> simp [CommercialFacts.lawful, h]

/-- Art. 8(6): the authority may sell a confiscated specimen of Annexes B to D, not back to the
person from whom it was confiscated or a party to the offence. -/
def confiscatedSaleAllowed (a : Annex) (buyerIsOffender : Bool) : Bool :=
  a != .A && !buyerIsOffender

/-! ### Movement of live specimens (Art. 9) -/

/-- Art. 9: a movement of a specimen within the Community. -/
structure Movement where
  /-- Annex of the species. -/
  annex : Annex
  /-- Live specimen. -/
  live : Bool
  /-- Art. 7(1)(a): captive-bred, so treated as Annex B. -/
  captiveBred : Bool := false
  /-- Art. 9(1): moved from the location indicated in the import permit or a certificate. -/
  fromIndicatedLocation : Bool := true
  /-- Art. 9(3): urgent veterinary treatment with direct return. -/
  urgentVeterinary : Bool := false
  deriving DecidableEq, Repr

/-- Art. 9(1) and (3): prior authorisation is needed. -/
def Movement.needsAuthorisation (m : Movement) : Bool :=
  treatedAnnex m.annex m.captiveBred == .A && m.live && m.fromIndicatedLocation &&
    !m.urgentVeterinary

/-- Art. 9(2)(a): authorisation only when the scientific authority (of the destination Member
State for a cross-border move) is satisfied with the accommodation. -/
def authorisationGrantable (accommodationAdequate : Bool) : Bool := accommodationAdequate

/-- Art. 9(4): for a live Annex B specimen, the holder must inform the recipient of the care
required before relinquishing it. -/
def Movement.recipientInformationDuty (m : Movement) : Bool :=
  treatedAnnex m.annex m.captiveBred == .B && m.live

/-- Art. 9(3): urgent veterinary treatment never needs authorisation. -/
theorem vet_no_authorisation (m : Movement) (h : m.urgentVeterinary = true) :
    m.needsAuthorisation = false := by
  simp [Movement.needsAuthorisation, h]

/-! ### Certificates (Art. 10) and validity of documents (Art. 11) -/

/-- Art. 10: the purposes for which a management authority may issue a certificate. -/
inductive CertificatePurpose where
  /-- Art. 5(2)(b): taken from the wild lawfully, for export from another Member State. -/
  | art5_2b
  /-- Art. 5(3): re-export. -/
  | art5_3
  /-- Art. 5(4): re-export of Annex B and C specimens. -/
  | art5_4
  /-- Art. 8(3): exemption from the commercial prohibitions. -/
  | art8_3
  /-- Art. 9(2)(b): movement of live Annex A specimens. -/
  | art9_2b
  deriving DecidableEq, Repr

/-- Art. 10: a certificate may be issued on an application with all supporting documents when
all conditions are met. -/
def certificateMayIssue (_purpose : CertificatePurpose) (documentsComplete conditionsMet : Bool) :
    Bool :=
  documentsComplete && conditionsMet

/-- Art. 11(1): a document of a Member State is valid throughout the Community unless a stricter
national measure applies. -/
def validInMemberState (stricterNationalMeasure : Bool) : Bool := !stricterNationalMeasure

/-- Art. 11(2)(a): along a chain of documents, each issued on the basis of the previous one
(input: issued on a false premise), a document is void if it or any earlier one is. -/
def voidChain : List Bool → List Bool
  | [] => []
  | b :: rest => b :: (voidChain rest).map (fun v => v || b)

/-- Art. 11(2)(a): once a document is void, every document issued on its basis is void. -/
theorem voidChain_head (b : Bool) (rest : List Bool) (h : b = true) :
    ∀ v ∈ voidChain (b :: rest), v = true := by
  intro v hv
  simp only [voidChain, List.mem_cons, List.mem_map] at hv
  rcases hv with hv | ⟨w, _, hw⟩
  · rw [hv, h]
  · rw [← hw, h, Bool.or_true]

/-- Art. 11(4): an import permit issued on a copy of the export document is valid for
introduction only with the original valid export permit or re-export certificate. -/
def importPermitUsable (basedOnCopy originalAccompanies originalValid : Bool) : Bool :=
  !basedOnCopy || (originalAccompanies && originalValid)

/-- Art. 11 read with Commission Regulation 865/2006, Art. 10: the last day of validity of a
document issued on `issued` and valid for `months` (the period is set by the issuing authority
within the maximum of `maxValidityMonths`). -/
def validUntil (issued : Date) (months : Nat) : Date := issued.addMonths months

/-- Art. 11 read with Commission Regulation 865/2006, Art. 10(4): a document is valid on day `d` if issued on or before `d` and `d` is not after the
end of validity. -/
def validOn (issued : Date) (months : Nat) (d : Date) : Bool :=
  decide (issued ≤ d) && decide (d ≤ validUntil issued months)

/-- Art. 11: validity bounds: the end of validity is never before the issue date, and any day on
which the document is valid lies between the two. -/
theorem validity_bounds {issued : Date} (hv : issued.Valid) (months : Nat) (d : Date)
    (h : validOn issued months d = true) :
    issued.toDays ≤ d.toDays ∧ d.toDays ≤ (validUntil issued months).toDays ∧
      issued.toDays ≤ (validUntil issued months).toDays := by
  simp only [validOn, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1, h.2, Date.toDays_le_addMonths hv months⟩

/-- Art. 11, documents of Commission Regulation 865/2006, Art. 10 (not of this Regulation). -/
inductive DocumentKind where
  | importPermit | exportPermit | reExportCertificate | travellingExhibition | personalOwnership
  deriving DecidableEq, Repr

/-- Commission Regulation 865/2006, Art. 10(1) to (3), original text: maximum validity in months
(12, 6, 6, 36, 36). -/
def maxValidityMonths : DocumentKind → Nat
  | .importPermit => 12
  | .exportPermit | .reExportCertificate => 6
  | .travellingExhibition | .personalOwnership => 36

/-- Commission Regulation 865/2006, Art. 10(1) to (3): a period of validity within the maximum. -/
def validityPeriodLawful (k : DocumentKind) (months : Nat) : Bool :=
  decide (months ≤ maxValidityMonths k)

/-- Commission Regulation 865/2006, Art. 10(1) and (2): import permits may run twice as long as
export permits and re-export certificates. -/
theorem import_validity_double_export :
    maxValidityMonths .importPermit = 2 * maxValidityMonths .exportPermit ∧
      maxValidityMonths .reExportCertificate = maxValidityMonths .exportPermit := ⟨rfl, rfl⟩

/-- Commission Regulation 865/2006, Art. 10(1) to (3): validity periods are bounded by three
years for every document. -/
theorem validity_le_three_years (k : DocumentKind) (m : Nat) (h : validityPeriodLawful k m = true) :
    m ≤ 36 := by
  simp only [validityPeriodLawful, decide_eq_true_eq] at h
  cases k <;> simp only [maxValidityMonths] at h <;> omega

/-! ### Authorities (Art. 13) -/

/-- Art. 13(1)(a) and (2): a Member State's designations. -/
structure Authorities where
  /-- Number of management authorities. -/
  management : Nat
  /-- Number of scientific authorities. -/
  scientific : Nat
  /-- Scientific duties separate from those of the management authorities. -/
  separateDuties : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1)(a) and (2): at least one of each, with separate duties. -/
def Authorities.compliant (a : Authorities) : Bool :=
  decide (1 ≤ a.management) && decide (1 ≤ a.scientific) && a.separateDuties

/-! ### Sanctions (Art. 16) -/

/-- Art. 16(1)(a) to (m): infringements the Member States must sanction. -/
inductive Infringement where
  /-- (a) introduction, export or re-export without a valid permit or certificate. -/
  | a_noPermit
  /-- (b) failure to comply with the stipulations of a permit or certificate. -/
  | b_stipulations
  /-- (c) false declaration to obtain a permit or certificate. -/
  | c_falseDeclaration
  /-- (d) use of a false or invalid document to obtain a document. -/
  | d_useFalseDocument
  /-- (e) no or false import notification. -/
  | e_noNotification
  /-- (f) live specimens not properly prepared for shipment. -/
  | f_shipment
  /-- (g) use of Annex A specimens beyond the import authorisation. -/
  | g_annexAUse
  /-- (h) trade in artificially propagated plants contrary to Art. 7(1)(b). -/
  | h_plants
  /-- (i) shipment, including transit, without the appropriate document. -/
  | i_shipmentWithoutDocument
  /-- (j) commercial activities contrary to Art. 8. -/
  | j_art8
  /-- (k) use of a document for another specimen. -/
  | k_otherSpecimen
  /-- (l) falsification or alteration of a document. -/
  | l_falsification
  /-- (m) failure to disclose an earlier rejection (Art. 6(3)). -/
  | m_rejectionNotDisclosed
  deriving DecidableEq, Repr

/-- Art. 16(1)(a) and (e): the infringement for an introduction without the document its Annex
requires. -/
def missingImportDocument (a : Annex) : Infringement :=
  match a.importDoc with
  | .permit => .a_noPermit
  | .notification => .e_noNotification

/-- Art. 16(1)(j): an activity unlawful under Art. 8 is an infringement. -/
def art8Infringement (c : CommercialFacts) : Option Infringement :=
  if c.lawful then none else some .j_art8

/-- Art. 16(1)(m) and Art. 6(3): concealing an earlier rejection is an infringement. -/
def rejectionDisclosure (earlierRejection disclosed : Bool) : Option Infringement :=
  if earlierRejection && !disclosed then some .m_rejectionNotDisclosed else none

/-- Art. 16(4): outcome at the border for a live Annex B or C specimen without a valid
document. -/
inductive BorderOutcome where
  /-- Seizure, with possible confiscation. -/
  | seize
  /-- Refusal of the shipment and return to the place of departure at the carrier's charge. -/
  | refuseAndReturn
  deriving DecidableEq, Repr

/-- Art. 16(4): the specimen must be seized; if the consignee refuses to acknowledge it, the
authorities may instead refuse the shipment and require the carrier to return it. -/
def art16_4 (a : Annex) (live validDocument consigneeRefuses authorityRefuses : Bool) :
    Option BorderOutcome :=
  if (a == .B || a == .C) && live && !validDocument then
    if consigneeRefuses && authorityRefuses then some .refuseAndReturn else some .seize
  else none

/-- Art. 16(1)(j): every Art. 8 breach is a sanctionable infringement. -/
theorem art8_breach_sanctioned (c : CommercialFacts) (h : c.lawful = false) :
    art8Infringement c = some .j_art8 := by
  simp [art8Infringement, h]

end EuLaw.Environment.WildlifeTrade
