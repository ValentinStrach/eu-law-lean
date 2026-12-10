import EuLawLean.Time.Calendar

/-!
# Electronic publication of the Official Journal: Regulation (EU) No 216/2013

Council Regulation (EU) No 216/2013 of 7 March 2013 on the electronic publication of the
Official Journal of the European Union (OJ L 69, 13.3.2013, p. 1, CELEX 32013R0216), adopted
under Art. 352 TFEU (special legislative procedure, consent of the European Parliament).

## Legal status on 10 December 2026

* In force since 1 July 2013 (Art. 5: "first day of the fourth calendar month following its
  adoption", adoption 7 March 2013; CELLAR `resource_legal_date_entry-into-force` 2013-07-01,
  `resource_legal_in-force` true).
* Amended twice (SPARQL on `cdm:resource_legal_amends_resource_legal`, 10 December 2026):
  * Council Regulation (EU) 2018/2056 of 6 December 2018 (OJ L 329, 27.12.2018, p. 1, CELEX
    32018R2056; proposal COM(2017) 87), in force 16 January 2019: Art. 2(1) replaced, the
    electronic edition bears a qualified electronic signature or a qualified electronic seal
    under Regulation (EU) No 910/2014 (eIDAS) instead of an advanced signature under Directive
    1999/93/EC.
  * Council Regulation (EU) 2024/741 of 20 February 2024 (OJ L, 2024/741, 23.2.2024, CELEX
    32024R0741; proposal COM(2020) 257), in force 14 March 2024: Art. 2(1) replaced again
    (technology-neutral authenticity, integrity and inalterability, documented on EUR-Lex), new
    Art. 2(4) (removal of information by a new version with a notice, original archived), and
    Art. 3 replaced (printed edition in case of disruption, then the electronic edition becomes
    the only authentic one; electronic versions of printed editions published after 1 July 2013
    are the only authentic editions from 14 March 2024).
* The latest consolidated version is 02013R0216-20240314. No later amending act and no pending
  proposal is recorded in CELLAR (only COM(2017) 87 and COM(2020) 257, both adopted). Texts
  retrieved from CELLAR on 10 December 2026.

## Act-by-act publication since 1 October 2023

Since 1 October 2023 the Official Journal is published act by act: each act is its own
authentic electronic edition (one document per issue), the L and C series remain while the
sub-series "L ... I", "C ... I" and "C ... A" are discontinued, and acts are cited by series,
document number and date, the page number being obsolete (e.g. "OJ L, 2023/2131, 11.10.2023";
Publications Office, "The Official Journal act by act"; eucrim news item, 2023). This is an
organisational change made within Regulation 216/2013, whose text did not change for it: each
act-by-act item is an "electronic edition of the Official Journal" under Arts. 1 and 2. It is
modelled by `OJRef` (old and new citation formats) and by `ojIssueWellFormed`.

## Entry into force (Art. 297 TFEU)

Acts enter into force on the date they specify or, failing that, on the twentieth day following
that of their publication (Art. 297(1) third subparagraph and (2) third subparagraph TFEU). The
day of publication does not count (it is "the day following that of" publication that is the
first day), so the twentieth day is `pub.addDays 20`. The publication date is the date of the
issue, but that is only a presumption: if the issue was in fact not available on that date, the
date of actual availability counts (Case 98/78 Racke, EU:C:1979:14, paras 15 to 17; Case C-337/88
SAFA, EU:C:1990:1). An act not published in the Official Journal in the language of a Member
State cannot be enforced against individuals in that State, even if it could be read online
(C-161/06 Skoma-Lux, EU:C:2007:773); an unpublished annex imposing obligations has no binding
force on individuals (C-345/06 Heinrich, EU:C:2009:140). Regulation 216/2013 changes the first
point only: from 1 July 2013 the electronic edition on EUR-Lex is itself the Official Journal.

Assumption: an entry-into-force date is a fixed day, not the end of a period, so it is not moved
to the next working day under Art. 3(4) of Regulation 1182/71 (the institutions' practice).
-/

namespace EuLaw.Institutions.OfficialJournal

open EuLaw.Time

/-! ## Key dates -/

/-- Adoption of Regulation 216/2013. -/
def adoption : Date := ⟨2013, 3, 7⟩
/-- Publication of Regulation 216/2013 (OJ L 69, 13.3.2013). -/
def published : Date := ⟨2013, 3, 13⟩
/-- Entry into force of Regulation 216/2013 (Art. 5): from this date the electronic edition is
    authentic. -/
def inForce : Date := ⟨2013, 7, 1⟩
/-- Publication of amending Regulation 2018/2056 (OJ L 329, 27.12.2018). -/
def amend2018Published : Date := ⟨2018, 12, 27⟩
/-- Entry into force of Regulation 2018/2056 (Art. 2: twentieth day following publication). -/
def amend2018InForce : Date := ⟨2019, 1, 16⟩
/-- Publication of amending Regulation 2024/741 (OJ L, 2024/741, 23.2.2024). -/
def amend2024Published : Date := ⟨2024, 2, 23⟩
/-- Entry into force of Regulation 2024/741 (Art. 2), also the date named in the new
    Art. 3(3). -/
def amend2024InForce : Date := ⟨2024, 3, 14⟩
/-- First day of act-by-act publication of the Official Journal. -/
def actByActStart : Date := ⟨2023, 10, 1⟩

/-! ## Entry into force -/

/-- The first day of the `n`th calendar month following the month of `d` (for `n ≥ 1`). -/
def firstDayOfNthMonthFollowing (d : Date) (n : Nat) : Date :=
  let m := d.addMonths n
  ⟨m.year, m.month, 1⟩

/-- Entry-into-force clauses found in EU acts. -/
inductive EntryIntoForceRule where
  /-- "on the twentieth day following that of its publication" (also the Art. 297 TFEU
      default). -/
  | twentiethDay
  /-- "on the day following that of its publication". -/
  | dayFollowing
  /-- "on the date of its publication". -/
  | dayOfPublication
  /-- "on the `n`th day following that of its publication". -/
  | nthDayFollowing (n : Nat)
  /-- "on the first day of the `n`th calendar month following its adoption" (Art. 5 of
      Regulation 216/2013, with `n = 4`). -/
  | firstDayOfMonthAfterAdoption (adopted : Date) (n : Nat)
  /-- A fixed date stated in the act. -/
  | fixed (d : Date)
  deriving DecidableEq, Repr

/-- Days after publication for the publication-relative rules (`none` otherwise). -/
def EntryIntoForceRule.offset : EntryIntoForceRule → Option Nat
  | .twentiethDay => some 20
  | .dayFollowing => some 1
  | .dayOfPublication => some 0
  | .nthDayFollowing n => some n
  | _ => none

/-- Art. 297(1) and (2) TFEU: entry into force on the date specified (`some r`) or, in the
    absence thereof (`none`), on the twentieth day following that of publication. -/
def entryIntoForce (pub : Date) : Option EntryIntoForceRule → Date
  | none => pub.addDays 20
  | some .twentiethDay => pub.addDays 20
  | some .dayFollowing => pub.addDays 1
  | some .dayOfPublication => pub
  | some (.nthDayFollowing n) => pub.addDays n
  | some (.firstDayOfMonthAfterAdoption a n) => firstDayOfNthMonthFollowing a n
  | some (.fixed d) => d

/-- The Treaty default coincides with the usual express clause. -/
theorem default_eq_twentieth (pub : Date) :
    entryIntoForce pub none = entryIntoForce pub (some .twentiethDay) := rfl

/-- The twentieth day following publication is exactly twenty days after the publication day
    (the publication day itself is not counted). -/
theorem twentieth_toDays (pub : Date) :
    (entryIntoForce pub none).toDays = pub.toDays + 20 := by
  simp [entryIntoForce]

/-- For a publication-relative clause, entry into force is the publication day number plus the
    clause's offset. -/
theorem entryIntoForce_offset (pub : Date) (r : EntryIntoForceRule) (k : Nat)
    (hk : r.offset = some k) :
    (entryIntoForce pub (some r)).toDays = pub.toDays + k := by
  cases r <;> simp [EntryIntoForceRule.offset] at hk <;> subst hk <;>
    simp [entryIntoForce]

/-- No publication-relative act enters into force before its publication. -/
theorem pub_le_entryIntoForce (pub : Date) (r : EntryIntoForceRule) (k : Nat)
    (hk : r.offset = some k) : pub ≤ entryIntoForce pub (some r) := by
  show pub.toDays ≤ _
  rw [entryIntoForce_offset pub r k hk]; omega

/-- A later publication never brings forward a publication-relative entry into force (in
    particular, a late actual availability postpones it, Racke). -/
theorem entryIntoForce_mono {p q : Date} (h : p ≤ q)
    (r : EntryIntoForceRule) (k : Nat) (hk : r.offset = some k) :
    entryIntoForce p (some r) ≤ entryIntoForce q (some r) := by
  show (entryIntoForce p (some r)).toDays ≤ (entryIntoForce q (some r)).toDays
  have : p.toDays ≤ q.toDays := h
  rw [entryIntoForce_offset p r k hk, entryIntoForce_offset q r k hk]; omega

/-- The default rule is strictly after publication: an act without a date never enters into
    force on its publication day. -/
theorem pub_lt_default (pub : Date) : pub < entryIntoForce pub none := by
  show pub.toDays < _
  rw [twentieth_toDays]; omega

/-- Racke and SAFA: the date of the issue is presumed to be the publication date, unless the
    issue was actually available only later, in which case that later date counts. -/
def effectivePublication (stated : Date) (actuallyAvailable : Option Date) : Date :=
  match actuallyAvailable with
  | some a => if stated < a then a else stated
  | none => stated

/-- The effective publication date is never earlier than the stated one. -/
theorem stated_le_effective (s : Date) (a : Option Date) : s ≤ effectivePublication s a := by
  show s.toDays ≤ _
  cases a with
  | none => exact Nat.le_refl _
  | some a =>
    simp only [effectivePublication]
    split
    · next h => exact Nat.le_of_lt h
    · exact Nat.le_refl _

/-- Art. 5 of Regulation 216/2013: in force on 1 July 2013, the first day of the fourth calendar
    month following adoption on 7 March 2013. -/
theorem art5_inForce :
    entryIntoForce published (some (.firstDayOfMonthAfterAdoption adoption 4)) = inForce := by
  decide

/-- Art. 2 of Regulation 2018/2056: twentieth day following publication on 27 December 2018. -/
theorem amend2018_inForce : entryIntoForce amend2018Published none = amend2018InForce := by
  decide

/-- Art. 2 of Regulation 2024/741: twentieth day following publication on 23 February 2024
    (2024 is a leap year), which is the date of the consolidated version 02013R0216-20240314. -/
theorem amend2024_inForce : entryIntoForce amend2024Published none = amend2024InForce := by
  decide

/-! ## Authentic edition (Arts. 1 and 3) -/

/-- The two forms of the Official Journal. -/
inductive Edition where
  | electronic
  | printed
  deriving DecidableEq, Repr

/-- An edition (issue, or act-by-act item) of the Official Journal. -/
structure Issue where
  /-- Publication date. -/
  published : Date
  /-- Art. 3(1): an unforeseen and exceptional disruption of the information systems made
      electronic publication impossible, so the edition was published in printed form. -/
  disrupted : Bool := false
  /-- Date on which the corresponding electronic edition was made available on EUR-Lex after
      the systems were restored (Art. 3(2)). -/
  restored : Option Date := none
  deriving DecidableEq, Repr

/-- Which edition is authentic and produces legal effects, as of `asOf`.

* Before 1 July 2013 only the printed edition was authentic (recital 3, Skoma-Lux).
* Art. 1(2): from then on, only the electronic edition, save under Art. 3.
* Original Art. 3(2) (editions published before 14 March 2024): in a disruption only the
  printed edition is authentic; the later electronic version is for information only. New
  Art. 3(3): for printed editions published after 1 July 2013, the electronic edition is the only
  authentic one from 14 March 2024.
* New Art. 3(1) and (2) (editions from 14 March 2024): the printed edition is authentic until the
  electronic edition is made available after restoration; from that moment the electronic
  edition is the only authentic one. -/
def authentic (i : Issue) (asOf : Date) : Edition :=
  if i.published < inForce then .printed
  else if !i.disrupted then .electronic
  else if i.published < amend2024InForce then
    (if inForce < i.published ∧ amend2024InForce ≤ asOf then .electronic else .printed)
  else
    match i.restored with
    | some r => if r ≤ asOf then .electronic else .printed
    | none => .printed

/-- Art. 1(2): an edition published normally from 1 July 2013 is authentic in electronic form,
    at any time. -/
theorem authentic_normal (i : Issue) (h1 : inForce ≤ i.published) (h2 : i.disrupted = false)
    (asOf : Date) : authentic i asOf = .electronic := by
  have : ¬ i.published < inForce := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h1)
  simp [authentic, this, h2]

/-- Once the electronic edition is authentic it stays so: authenticity never reverts to
    print. -/
theorem authentic_electronic_mono (i : Issue) {a b : Date} (hab : a ≤ b)
    (h : authentic i a = .electronic) : authentic i b = .electronic := by
  have hab' : a.toDays ≤ b.toDays := hab
  unfold authentic at *
  by_cases h0 : i.published < inForce
  · simp [h0] at h
  by_cases hd : i.disrupted = true
  · by_cases h2 : i.published < amend2024InForce
    · by_cases h3 : amend2024InForce ≤ a
      · have h4 : amend2024InForce ≤ b := Nat.le_trans h3 hab'
        simp [h0, hd, h2, h3, h4] at h ⊢; exact h
      · simp [h0, hd, h2, h3] at h
    · cases hr : i.restored with
      | none => simp [h0, hd, h2, hr] at h
      | some r =>
        by_cases h3 : r ≤ a
        · have h4 : r ≤ b := Nat.le_trans h3 hab'
          simp [h0, hd, h2, h4]
        · simp [h0, hd, h2, hr, h3] at h
  · simp [h0, hd]

/-- New Art. 3(3): every printed edition published (because of a disruption) after
    1 July 2013 and before 14 March 2024 is authentic only in electronic form from
    14 March 2024. -/
theorem art3_3_transition (i : Issue) (h1 : inForce < i.published)
    (h2 : i.published < amend2024InForce) (asOf : Date) (h3 : amend2024InForce ≤ asOf) :
    authentic i asOf = .electronic := by
  have h0 : ¬ i.published < inForce := fun h => Nat.lt_asymm h h1
  unfold authentic
  simp only [h0, ↓reduceIte]
  cases i.disrupted <;> simp [h2, h1, h3]

/-- New Art. 3(2): a disrupted edition published from 14 March 2024 is printed-authentic until
    the electronic edition is made available, and electronic-authentic from that moment. -/
theorem art3_2_restoration (i : Issue) (h1 : amend2024InForce ≤ i.published)
    (hd : i.disrupted = true) (r : Date) (hr : i.restored = some r) (asOf : Date) :
    authentic i asOf = (if r ≤ asOf then .electronic else .printed) := by
  have h0 : ¬ i.published < inForce := by
    intro h
    have : i.published.toDays < inForce.toDays := h
    have : amend2024InForce.toDays ≤ i.published.toDays := h1
    have : inForce.toDays < amend2024InForce.toDays := by decide
    omega
  have h2 : ¬ i.published < amend2024InForce := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h1)
  simp [authentic, h0, hd, h2, hr]

/-- Status of the electronic copy of an edition. -/
inductive CopyStatus where
  /-- The electronic edition is the authentic Official Journal. -/
  | authentic
  /-- Available on EUR-Lex for information only, with a notice to that effect (original
      Art. 3(2) second subparagraph, and pre-2013 online copies, Skoma-Lux). -/
  | informationOnly
  /-- Not (yet) available on EUR-Lex. -/
  | notYetAvailable
  deriving DecidableEq, Repr

/-- Status of the electronic copy of an edition as of `asOf`. Pre-2013 editions are taken to be
    available online for information (EUR-Lex). -/
def electronicCopyStatus (i : Issue) (asOf : Date) : CopyStatus :=
  if authentic i asOf = .electronic then .authentic
  else if i.published < inForce then .informationOnly
  else
    match i.restored with
    | some r => if r ≤ asOf then .informationOnly else .notYetAvailable
    | none => .notYetAvailable

/-! ## Authentication of the electronic edition (Art. 2(1), three successive versions) -/

/-- The successive wordings of Art. 2(1). -/
inductive Art2Version where
  /-- 2013: advanced electronic signature based on a qualified certificate and created with a
      secure-signature-creation device (Directive 1999/93/EC); certificates on EUR-Lex. -/
  | original
  /-- 2018/2056: qualified electronic signature or qualified electronic seal (eIDAS);
      certificates on EUR-Lex. -/
  | eidas
  /-- 2024/741: technical conditions ensuring authenticity, integrity and inalterability; the
      system is documented on EUR-Lex and allows easy verification. -/
  | technologyNeutral
  deriving DecidableEq, Repr

/-- The wording applicable to an edition published on `d`. -/
def art2Version (d : Date) : Art2Version :=
  if d < amend2018InForce then .original
  else if d < amend2024InForce then .eidas
  else .technologyNeutral

/-- Means used to authenticate the electronic edition. -/
inductive Means where
  /-- Advanced electronic signature with qualified certificate and secure device
      (Directive 1999/93/EC). -/
  | advancedSignatureQC
  /-- Qualified electronic signature (eIDAS Art. 3(12)). -/
  | qualifiedSignature
  /-- Qualified electronic seal (eIDAS Art. 3(27)): issued to a legal person. -/
  | qualifiedSeal
  /-- Any other technical solution (e.g. hashes anchored in a ledger, or future means). -/
  | otherTechnical
  deriving DecidableEq, Repr

/-- How the electronic edition is authenticated. -/
structure Authentication where
  means : Means
  /-- Qualified certificates and renewals published on EUR-Lex (2013 and 2018 wordings). -/
  certificatesPublished : Bool := true
  /-- The authenticity system is documented on EUR-Lex (2024 wording). -/
  systemDocumented : Bool := true
  /-- Authenticity can be easily verified (2024 wording). -/
  easilyVerifiable : Bool := true
  /-- Authenticity, integrity and inalterability of content are ensured (2024 wording). -/
  integrity : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2(1) in the given wording. Under the original wording a qualified electronic
    signature counts, since it is an advanced signature based on a qualified certificate and
    created by a qualified device, and references to Directive 1999/93/EC are construed as
    references to eIDAS (eIDAS Art. 50(2)); a seal does not, a seal not being a signature
    (recital 3 of Regulation 2018/2056). -/
def satisfiesArt2_1 : Art2Version → Authentication → Bool
  | .original, a =>
      (a.means == .advancedSignatureQC || a.means == .qualifiedSignature) && a.certificatesPublished
  | .eidas, a =>
      (a.means == .qualifiedSignature || a.means == .qualifiedSeal) && a.certificatesPublished
  | .technologyNeutral, a => a.integrity && a.systemDocumented && a.easilyVerifiable

/-- Regulation 2018/2056: a qualified electronic seal did not satisfy Art. 2(1) before
    16 January 2019 and does from then on. -/
theorem seal_allowed_from_2019 :
    satisfiesArt2_1 (art2Version ⟨2019, 1, 15⟩) ⟨.qualifiedSeal, true, true, true, true⟩ = false ∧
    satisfiesArt2_1 (art2Version amend2018InForce) ⟨.qualifiedSeal, true, true, true, true⟩ =
      true := by decide

/-- Regulation 2024/741 (recital 2): from 14 March 2024 Art. 2(1) is technology-neutral; any
    means qualifies if the system ensures integrity and is documented and easily verifiable. -/
theorem technology_neutral (a : Authentication) (d : Date) (hd : amend2024InForce ≤ d) :
    satisfiesArt2_1 (art2Version d) a = (a.integrity && a.systemDocumented && a.easilyVerifiable)
    := by
  have h1 : ¬ d < amend2018InForce := by
    intro h
    have : d.toDays < amend2018InForce.toDays := h
    have : amend2024InForce.toDays ≤ d.toDays := hd
    have : amend2018InForce.toDays < amend2024InForce.toDays := by decide
    omega
  have h2 : ¬ d < amend2024InForce := fun h => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h hd)
  simp [art2Version, h1, h2, satisfiesArt2_1]

/-- Under the 2024 wording, publishing certificates is no longer required as such. -/
theorem certificates_not_required_2024 :
    satisfiesArt2_1 .technologyNeutral ⟨.otherTechnical, false, true, true, true⟩ = true ∧
    satisfiesArt2_1 .eidas ⟨.qualifiedSeal, false, true, true, true⟩ = false := by decide

/-- An electronic edition and its publication features (Art. 2). -/
structure ElectronicEdition where
  auth : Authentication
  /-- Art. 2(2): displays its publication date. -/
  showsPublicationDate : Bool := true
  /-- Art. 2(3): made available to the public on EUR-Lex. -/
  onEurLex : Bool := true
  /-- Art. 2(3): in a non-obsolete format. -/
  nonObsoleteFormat : Bool := true
  /-- Art. 2(3): for an unlimited period. -/
  unlimitedPeriod : Bool := true
  /-- Art. 2(3): consultation free of charge. -/
  freeOfCharge : Bool := true
  deriving DecidableEq, Repr

/-- Compliance of an electronic edition published on `d` with Art. 2(1) to (3). -/
def art2Compliant (d : Date) (e : ElectronicEdition) : Bool :=
  satisfiesArt2_1 (art2Version d) e.auth && e.showsPublicationDate && e.onEurLex &&
    e.nonObsoleteFormat && e.unlimitedPeriod && e.freeOfCharge

/-- Art. 2(3): a paywalled edition never complies, whatever its authentication. -/
theorem paywall_not_compliant (d : Date) (e : ElectronicEdition) (h : e.freeOfCharge = false) :
    art2Compliant d e = false := by
  simp [art2Compliant, h]

/-! ## Removal of information (Art. 2(4), from 14 March 2024) -/

/-- The versions of an electronic edition: the original (archived by the Publications Office
    for an unlimited period) and the version made available to the public. -/
structure History where
  original : List String
  current : List String
  /-- A notice that information was removed accompanies the current version. -/
  notice : Bool := false
  deriving DecidableEq, Repr

/-- A freshly published edition. -/
def History.fresh (content : List String) : History := ⟨content, content, false⟩

/-- Grounds for removal under Art. 2(4). -/
inductive RemovalGround where
  /-- A decision of the Court of Justice of the European Union. -/
  | courtDecision
  /-- Protection of personal data under Union law, in particular Regulation 2018/1725. -/
  | personalData
  /-- Any other reason (not a ground: the Official Journal is inalterable). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(4): on a valid ground, a new version without the removed items, with a notice; the
    original is kept unchanged. Otherwise the edition is inalterable (Art. 2(1)). -/
def History.remove (h : History) (g : RemovalGround) (items : List String) : History :=
  if g = .other then h
  else { h with current := h.current.filter (fun x => !items.contains x), notice := true }

/-- The archived original is never changed by a removal. -/
theorem remove_keeps_original (h : History) (g : RemovalGround) (items : List String) :
    (h.remove g items).original = h.original := by
  unfold History.remove; split <;> rfl

/-- A removal on a valid ground always comes with a notice and the removed items are gone. -/
theorem remove_effect (h : History) (g : RemovalGround) (hg : g ≠ .other) (items : List String)
    (x : String) (hx : x ∈ items) :
    (h.remove g items).notice = true ∧ x ∉ (h.remove g items).current := by
  simp [History.remove, hg, hx]

/-- The current version always stays a sub-list of the archived original. -/
theorem remove_sublist (h : History) (hs : h.current.Sublist h.original) (g : RemovalGround)
    (items : List String) : (h.remove g items).current.Sublist (h.remove g items).original := by
  unfold History.remove; split
  · exact hs
  · exact List.filter_sublist.trans hs

/-- Art. 2(4) last sentence: the original may be disclosed only in accordance with Union law
    (access to documents, data protection), modelled by the `lawful` flag. -/
def History.discloseOriginal (h : History) (lawful : Bool) : Option (List String) :=
  if lawful then some h.original else none

/-! ## Publications Office (Art. 4) -/

/-- Art. 4(1): responsibilities of the Publications Office for the electronic edition. -/
inductive Responsibility where
  /-- (a) publishing it and guaranteeing its authenticity. -/
  | publishAndGuarantee
  /-- (b) implementing, managing, maintaining and upgrading the information system. -/
  | operateSystem
  /-- (c) technical facilities ensuring accessibility for all users. -/
  | accessibility
  /-- (d) internal security and access rules. -/
  | securityRules
  /-- (e) preserving and archiving the electronic files. -/
  | archiving
  deriving DecidableEq, Repr

/-- The five responsibilities of Art. 4(1). -/
def responsibilities : List Responsibility :=
  [.publishAndGuarantee, .operateSystem, .accessibility, .securityRules, .archiving]

/-- The list is exhaustive and has five entries. -/
theorem responsibilities_complete (r : Responsibility) : r ∈ responsibilities := by
  cases r <;> decide

/-! ## Languages and enforceability (Art. 1(1), Reg 1/1958, Skoma-Lux) -/

/-- The 24 official languages of the institutions (Regulation No 1, as last amended for Croatian
    in 2013; Irish without derogation since 1 January 2022). -/
inductive Language where
  | bg | cs | da | de | el | en | es | et | fi | fr | ga | hr | hu | it | lt | lv | mt | nl
  | pl | pt | ro | sk | sl | sv
  deriving DecidableEq, Repr

/-- All official languages. -/
def officialLanguages : List Language :=
  [.bg, .cs, .da, .de, .el, .en, .es, .et, .fi, .fr, .ga, .hr, .hu, .it, .lt, .lv, .mt, .nl,
   .pl, .pt, .ro, .sk, .sl, .sv]

/-- There are 24 official languages, and the list is exhaustive. -/
theorem officialLanguages_length : officialLanguages.length = 24 ∧
    ∀ l : Language, l ∈ officialLanguages := by
  refine ⟨rfl, fun l => ?_⟩; cases l <;> decide

/-- How a text was made available. -/
inductive Medium where
  /-- In the Official Journal (printed before 1 July 2013, the authentic edition after). -/
  | officialJournal
  /-- Online only, outside the Official Journal (e.g. a EUR-Lex copy before 1 July 2013). -/
  | onlineOnly
  /-- Not made available at all (e.g. an unpublished annex, Heinrich). -/
  | unpublished
  deriving DecidableEq, Repr

/-- The medium of a text put online on EUR-Lex on date `d`: from 1 July 2013 the EUR-Lex
    electronic edition is the Official Journal (Art. 1(2)); before, it was not (Skoma-Lux). -/
def eurLexMedium (d : Date) : Medium :=
  if inForce ≤ d then .officialJournal else .onlineOnly

/-- Skoma-Lux and Heinrich: an obligation may be enforced against an individual only if the act
    was published in the Official Journal in the official language concerned. -/
def enforceableAgainstIndividuals (m : Medium) (publishedIn : List Language) (l : Language) :
    Bool :=
  m == .officialJournal && publishedIn.contains l

/-- Skoma-Lux: Czech text online on EUR-Lex in 2004, before Regulation 216/2013, is not
    enforceable; the same online publication from 1 July 2013 would be. -/
theorem skomaLux :
    enforceableAgainstIndividuals (eurLexMedium ⟨2004, 5, 1⟩) [.cs] .cs = false ∧
    enforceableAgainstIndividuals (eurLexMedium ⟨2013, 7, 1⟩) [.cs] .cs = true := by decide

/-- Online availability never cures a missing language version. -/
theorem language_required (m : Medium) (ls : List Language) (l : Language)
    (h : l ∉ ls) : enforceableAgainstIndividuals m ls l = false := by
  simp [enforceableAgainstIndividuals, h]

/-! ## References to the Official Journal: issue-based and act-by-act -/

/-- The series of the Official Journal. -/
inductive Series where
  | L
  | C
  deriving DecidableEq, Repr

/-- Sub-series, all discontinued on 1 October 2023 except `main`. -/
inductive SubSeries where
  | main
  /-- "L ... I" and "C ... I" (urgent publication). -/
  | I
  /-- "C ... A" (e.g. competition notices and vacancies). -/
  | A
  deriving DecidableEq, Repr

/-- A reference to the Official Journal. -/
inductive OJRef where
  /-- Before 1 October 2023: series, issue number, date and page, e.g. "OJ L 69, 13.3.2013,
      p. 1". -/
  | issue (series : Series) (sub : SubSeries) (number : Nat) (date : Date) (page : Nat)
  /-- From 1 October 2023: series, document number (year and number) and date, e.g.
      "OJ L, 2024/741, 23.2.2024" or "OJ C, C/2025/5423, 6.10.2025"; for numbered acts in the L
      series the document number is the act's own number. -/
  | act (series : Series) (year number : Nat) (date : Date)
  deriving DecidableEq, Repr

/-- Publication date of a reference. -/
def OJRef.date : OJRef → Date
  | .issue _ _ _ d _ => d
  | .act _ _ _ d => d

/-- A reference uses the format in force on its date: issue-based before 1 October 2023 (pages
    start at 1), act-by-act from that date. -/
def OJRef.wellFormed : OJRef → Bool
  | .issue _ _ _ d p => decide (d < actByActStart) && 1 ≤ p
  | .act _ _ _ d => decide (actByActStart ≤ d)

/-- Whether the reference identifies a single act (always true act by act). -/
def OJRef.isActByAct : OJRef → Bool
  | .issue .. => false
  | .act .. => true

/-- The format is determined by the date: a well-formed reference is act-by-act exactly when
    it is dated from 1 October 2023. -/
theorem wellFormed_format (r : OJRef) (h : r.wellFormed = true) :
    r.isActByAct = true ↔ actByActStart ≤ r.date := by
  cases r with
  | issue s sub n d p =>
    simp only [OJRef.wellFormed, Bool.and_eq_true, decide_eq_true_eq] at h
    simp only [OJRef.isActByAct, OJRef.date]
    constructor
    · intro h'; cases h'
    · intro h'
      exact absurd (Nat.lt_of_lt_of_le h.1 h') (Nat.lt_irrefl _)
  | act s y n d =>
    simp only [OJRef.wellFormed, decide_eq_true_eq] at h
    simp [OJRef.isActByAct, OJRef.date, h]

/-- Date in Official Journal style, "13.3.2013". -/
def fmtDate (d : Date) : String := s!"{d.day}.{d.month}.{d.year}"

private def seriesStr : Series → String
  | .L => "L"
  | .C => "C"

private def subStr : SubSeries → String
  | .main => ""
  | .I => " I"
  | .A => " A"

/-- The citation of a reference. -/
def OJRef.cite : OJRef → String
  | .issue s sub n d p => s!"OJ {seriesStr s} {n}{subStr sub}, {fmtDate d}, p. {p}"
  | .act .L y n d => s!"OJ L, {y}/{n}, {fmtDate d}"
  | .act .C y n d => s!"OJ C, C/{y}/{n}, {fmtDate d}"

/-- Kinds of act for the European Legislation Identifier. -/
inductive ActType where
  | reg
  | dir
  | dec
  deriving DecidableEq, Repr

/-- ELI of a numbered act, e.g. "http://data.europa.eu/eli/reg/2024/741/oj". -/
def eli (t : ActType) (y n : Nat) : String :=
  let ts := match t with | .reg => "reg" | .dir => "dir" | .dec => "dec"
  s!"http://data.europa.eu/eli/{ts}/{y}/{n}/oj"

/-- An issue of the Official Journal: its date and the documents it contains. Since
    1 October 2023 each issue contains exactly one document. -/
structure OJIssue where
  date : Date
  documents : List String
  deriving DecidableEq, Repr

/-- Well-formedness of an issue: non-empty, and a single document from 1 October 2023. -/
def ojIssueWellFormed (i : OJIssue) : Bool :=
  !i.documents.isEmpty && (decide (i.date < actByActStart) || i.documents.length == 1)

/-- Act by act, each document carries its own publication date, so the entry into force of each
    act is computed from its own item: two documents in one well-formed post-2023 issue are the
    same document. -/
theorem actByAct_single (i : OJIssue) (h : ojIssueWellFormed i = true)
    (hd : actByActStart ≤ i.date) : i.documents.length = 1 := by
  simp only [ojIssueWellFormed, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq,
    beq_iff_eq] at h
  rcases h.2 with h2 | h2
  · exact absurd (Nat.lt_of_lt_of_le h2 hd) (Nat.lt_irrefl _)
  · exact h2

/-- Entry into force of the act behind a reference (Art. 297 TFEU), from the effective
    publication date (Racke). -/
def OJRef.entryIntoForce (r : OJRef) (rule : Option EntryIntoForceRule)
    (actuallyAvailable : Option Date := none) : Date :=
  OfficialJournal.entryIntoForce (effectivePublication r.date actuallyAvailable) rule

end EuLaw.Institutions.OfficialJournal
