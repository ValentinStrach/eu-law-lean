import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EEC, Euratom) No 354/83: opening to the public of the historical archives

Source: Council Regulation (EEC, Euratom) No 354/83 of 1 February 1983, OJ L 43, 15.2.1983,
p. 1, <https://eur-lex.europa.eu/eli/reg/1983/354>, as amended by Council Regulation (EC,
Euratom) No 1700/2003 of 22 September 2003 (OJ L 243, 27.9.2003, p. 1; in force on 17 October
2003, the 20th day after publication) and Council Regulation (EU) 2015/496 of 17 March 2015
(OJ L 79, 25.3.2015, p. 1; in force on 26 March 2015, the day after publication). Text retrieved
from CELLAR on 10 December 2026: the latest consolidated version is 01983R0354-20150326.

## Status (10 December 2026)

* In force (CELLAR: in force, end of validity 9999-12-31). The only amending acts known to
  CELLAR are 1700/2003 and 2015/496; no amendment was adopted in 2024-2026 and no proposal to
  amend it is pending (the last one, COM(2012) 456, became Regulation 2015/496).
* References now to be read as references to later acts: Regulation (EC) No 45/2001 (Art. 2(2),
  Art. 8(11)) was repealed by Regulation (EU) 2018/1725, whose Art. 99 makes references to it
  references to 2018/1725 (Art. 9 on transmissions to recipients, Art. 3(12) "processor");
  Regulation (EU, Euratom) No 966/2012 (Art. 8(10)) was replaced by Regulation 2018/1046,
  itself recast by Regulation (EU, Euratom) 2024/2509. Council Regulation No 3 of 31 July 1958
  (Art. 3) still governs Euratom classified information.
* Regulation 1049/2001 Art. 4(7) gives the same 30-year limit for its exceptions; recital 3 of
  Regulation 1700/2003 explains that the amendment brought this Regulation into line with it
  (only privacy, commercial interests and sensitive documents can survive 30 years).
* No judgment of the Court of Justice interprets the Regulation's operative provisions.

## Modelled

* Art. 1(1): the institutions covered and the 30-year period; Art. 1(2)(b) and Art. 7: only
  documents selected for the historical archives are opened; Art. 1(3): documents already
  public stay public; Art. 1(4): access for any person who agrees to the internal rules;
  Art. 1(5): copies, originals on a special and duly substantiated interest.
* Art. 2(1)-(4): privacy (with Regulation 2018/1725 Art. 9, as in Bavarian Lager, reusing
  `AccessToDocuments.PersonalData`), commercial interests with the prior information of the
  person concerned and the overriding public interest, sensitive documents (Art. 9(3) of
  Regulation 1049/2001: consent of the originator), partial access.
* Art. 3: Euratom classified documents not declassified.
* Art. 5: declassification review by the 25th year, then at least every five years.
* Art. 6: consultation of the institution by a Member State.
* Art. 7: transfer to the historical archives within 15 years.
* Art. 8 and the Annex: deposit at the EUI (mandatory, voluntary for the CJEU and the ECB),
  originals and copies, digital archives, Art. 8(2) microform sets, Art. 8(10) contributions
  proportionate to the establishment plans and their recalculation.

## Assumptions

* Art. 1(1) "after the expiry of a period of 30 years starting from the date of the creation":
  Regulation 1182/71 Art. 3(1) and 3(2)(c) (a Council act, so Art. 1 of 1182/71 applies). The
  period ends at the end of the same date 30 years later (the last day of the month if that date
  does not exist, i.e. 29 February); the document is open from the next day. Art. 3(4) of
  1182/71 (extension to a working day) is not applied: the 30-year period is a waiting period,
  not a time limit for doing an act, and nothing turns on it. Opening in annual batches on
  1 January (`batchOpeningDate`) is an internal practice compared, not imposed.
* Art. 7 "no later than 15 years after their date of creation": the same date 15 years later.
  Art. 5 "not later than the 25th year following the date of the creation": the calendar year
  `creation year + 25`; the review interval "at least every five years" is counted in calendar
  years from the previous review.
* The institutions (Art. 1(1)) are read after the Lisbon Treaty as the Union institutions of
  Art. 13 TEU (including the European Council and the ECB, which recital 10 of 2015/496
  presupposes), the EESC, the CoR and the agencies and bodies set up by the legislator. Bodies
  set up directly by the Treaties outside this list (the EIB) are treated as not covered: the EIB
  deposits its archives under its own convention with the EUI (recital 5 of 2015/496).
* Whether disclosure would undermine privacy or commercial interests, and whether an overriding
  public interest exists, are facts given as inputs per part (Art. 2(1): "all or part of a
  document"). The other exceptions of Regulation 1049/2001 have lapsed after 30 years and are
  ignored even if listed. The Aarhus deemed override (Regulation 1367/2006 Art. 6(1)) is not
  applied to archives.
* Art. 8(10) contributions: share of a depositor = floor(total x plan / sum of plans), in euro;
  the rounding remainder (less than the number of depositors) stays unallocated.

Art. 9 (internal rules, annual information, framework partnership agreement) is modelled as a
checklist (`Art9Compliance`). Not modelled: the EUI's duties of preservation and staff (Art. 8(5) to
(8), (11), (12)) and the criteria of the initial sorting (Art. 7, second sentence).
-/

namespace EuLaw.Institutions.HistoricalArchives

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments

/-! ## Art. 1(1): institutions covered -/

/-- The bodies whose archives may be concerned. -/
inductive Body where
  | parliament | europeanCouncil | council | commission
  /-- Court of Justice of the European Union. -/
  | cjeu
  /-- European Central Bank. -/
  | ecb
  | courtOfAuditors
  /-- European Economic and Social Committee. -/
  | eesc
  /-- Committee of the Regions. -/
  | cor
  /-- An agency or similar body set up by the legislator (e.g. EDPS, EMA, Frontex). -/
  | legislatorBody (name : String)
  /-- A body set up by the Treaties that is not an institution (e.g. the EIB). -/
  | treatyBody (name : String)
  deriving DecidableEq, Repr

/-- Art. 1(1): the "institutions" bound to establish and open historical archives. -/
def Body.covered : Body → Bool
  | .treatyBody _ => false
  | _ => true

/-- Art. 8(1) and (3): the deposit at the EUI. -/
inductive DepositRule where
  | mandatory | voluntary | notApplicable
  deriving DecidableEq, Repr

/-- Art. 8(1): every institution deposits, except the CJEU and the ECB, which may (Art. 8(3)). -/
def Body.deposit : Body → DepositRule
  | .cjeu | .ecb => .voluntary
  | b => if b.covered then .mandatory else .notApplicable

/-- Agencies set up by the legislator are "institutions" for this Regulation, hence must
    deposit at the EUI. -/
theorem agency_must_deposit (n : String) : (Body.legislatorBody n).deposit = .mandatory := rfl

/-- Only the CJEU and the ECB deposit voluntarily. -/
theorem voluntary_iff (b : Body) : b.deposit = .voluntary ↔ b = .cjeu ∨ b = .ecb := by
  cases b <;> simp [Body.deposit, Body.covered]

/-- A body that is covered by the Regulation has some deposit rule. -/
theorem covered_deposit (b : Body) (h : b.covered = true) : b.deposit ≠ .notApplicable := by
  cases b <;> simp_all [Body.deposit, Body.covered]

/-! ## Time limits: Art. 1(1), 5 and 7 -/

/-- Art. 1(1): the day (day number) from which a document created on `created` is open: the day
    after the 30-year period (Reg 1182/71 Art. 3(2)(c)). -/
def openingDay (created : Date) : Nat := (Period.years 30).lastDay created + 1

/-- The same, as a date. -/
def openingDate (created : Date) : Date := Date.ofDays (openingDay created)

/-- The 30-year period has expired on `today`. -/
def periodExpired (created today : Date) : Bool := decide (openingDay created ≤ today.toDays)

/-- Art. 7: last day (day number) for the transfer to the historical archives. -/
def transferDeadline (created : Date) : Nat := (Period.years 15).lastDay created

/-- Art. 5: last calendar year for the first declassification review. -/
def firstReviewYear (created : Date) : Nat := created.year + 25

/-- Internal practice compared: opening in annual batches on 1 January of the year after the
    30th anniversary. -/
def batchOpeningDate (created : Date) : Date := ⟨created.year + 31, 1, 1⟩

/-- Key (yyyymmdd) of a date `n` years later. -/
theorem key_addYears {d : Date} (hd : d.Valid) (n : Nat) :
    (d.addMonths (12 * n)).key =
      (d.year + n) * 10000 + d.month * 100 + min d.day (daysInMonth (d.year + n) d.month) := by
  obtain ⟨_, h2, h3, _, _⟩ := hd
  have hy : (d.year * 12 + (d.month - 1) + 12 * n) / 12 = d.year + n := by omega
  have hm : (d.year * 12 + (d.month - 1) + 12 * n) % 12 + 1 = d.month := by omega
  simp only [Date.addMonths, Date.key, hy, hm]

/-- Comparing `a` and `b` years later by their keys. -/
theorem lastDay_years_lt {d : Date} (hd : d.Valid) {a b : Nat} (h : a < b) :
    (Period.years a).lastDay d < (Period.years b).lastDay d := by
  show (d.addMonths (12 * a)).toDays < (d.addMonths (12 * b)).toDays
  apply Date.toDays_lt_of_key_lt (Date.addMonths_valid hd _) (Date.addMonths_valid hd _)
  rw [key_addYears hd, key_addYears hd]
  have := daysInMonth_le (d.year + a) d.month
  omega

/-- Arts. 7 and 1(1): the transfer to the historical archives (15 years) always takes place
    before the opening (30 years). -/
theorem transfer_before_opening {d : Date} (hd : d.Valid) : transferDeadline d < openingDay d := by
  have := lastDay_years_lt hd (show 15 < 30 by decide)
  unfold transferDeadline openingDay; omega

/-- Art. 5: the first declassification review (25th year) falls strictly before the year in
    which the document is opened (30th anniversary): "in good time" for the 30-year rule. -/
theorem firstReview_before_opening_year {d : Date} (hd : d.Valid) :
    firstReviewYear d < (d.addMonths (12 * 30)).year := by
  obtain ⟨_, h2, h3, _, _⟩ := hd
  simp only [firstReviewYear, Date.addMonths]; omega

/-- Opening in annual batches on 1 January never opens a document before the legal opening day:
    the practice is compatible with Art. 1(1) only as a delay, never as an advance. -/
theorem legal_opening_le_batch {d : Date} (hd : d.Valid) :
    openingDay d ≤ (batchOpeningDate d).toDays := by
  have hv : (batchOpeningDate d).Valid := by
    have := daysInMonth_pos (d.year + 31) 1 (by decide) (by decide)
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp only [batchOpeningDate] <;> omega
  have := Date.toDays_lt_of_key_lt (Date.addMonths_valid hd (12 * 30)) hv (by
    rw [key_addYears hd]
    have := daysInMonth_le (d.year + 30) d.month
    obtain ⟨_, h2, h3, _, _⟩ := hd
    simp only [batchOpeningDate, Date.key]; omega)
  unfold openingDay; exact this

/-- A later document never opens earlier. -/
theorem openingDay_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    openingDay a ≤ openingDay b := by
  have := lastDay_mono ha hb h (.years 30)
  unfold openingDay; omega

/-- Once expired, the period stays expired. -/
theorem periodExpired_mono (c : Date) {t u : Date} (h : t ≤ u)
    (he : periodExpired c t = true) : periodExpired c u = true := by
  have h' : t.toDays ≤ u.toDays := h
  simp only [periodExpired, decide_eq_true_eq] at *; omega

/-- The 30-year period expires in the 30th calendar year after the year of creation (on the same
    date, or on 28 February for a document of 29 February). -/
theorem expiry_year {d : Date} (hd : d.Valid) : (d.addMonths (12 * 30)).year = d.year + 30 := by
  obtain ⟨_, h2, h3, _, _⟩ := hd
  simp only [Date.addMonths]; omega

/-- The opening day comes after the expiry date itself: a document is never open on its 30th
    anniversary. -/
theorem anniversary_closed (d : Date) : (Period.years 30).lastDay d < openingDay d := by
  unfold openingDay; omega

/-! ## Art. 5: declassification reviews -/

/-- Art. 5: walking through the review years, the year by which the next review is due, or
    `none` if a review came too late. -/
def nextDue (due : Nat) : List Nat → Option Nat
  | [] => some due
  | r :: rs => if r ≤ due then nextDue (r + 5) rs else none

/-- Art. 5: a document still classified in year `now`, created on `created`, with reviews in the
    years `reviews` (in order), has been reviewed as required. -/
def reviewsCompliant (created : Date) (reviews : List Nat) (now : Nat) : Bool :=
  match nextDue (firstReviewYear created) reviews with
  | some d => decide (now ≤ d)
  | none => false

/-- Each review pushes the deadline by at most five years. -/
theorem nextDue_le (due : Nat) (rs : List Nat) (d : Nat) (h : nextDue due rs = some d) :
    d ≤ due + 5 * rs.length := by
  induction rs generalizing due with
  | nil => simp [nextDue] at h; omega
  | cons r rs ih =>
    simp only [nextDue] at h
    split at h
    · have := ih _ h; simp only [List.length_cons]; omega
    · cases h

/-- A document never reviewed is compliant only until the 25th year. -/
theorem never_reviewed (c : Date) (now : Nat) :
    reviewsCompliant c [] now = decide (now ≤ c.year + 25) := rfl

/-- With `k` reviews, a classified document is compliant at most until year 25 + 5k: the review
    duty never lapses. -/
theorem compliant_bound (c : Date) (rs : List Nat) (now : Nat)
    (h : reviewsCompliant c rs now = true) : now ≤ c.year + 25 + 5 * rs.length := by
  unfold reviewsCompliant at h
  split at h
  · rename_i d hd
    have := nextDue_le _ _ _ hd
    simp only [decide_eq_true_eq, firstReviewYear] at *; omega
  · cases h

/-! ## The archived document -/

/-- Art. 9(1) of Regulation 1049/2001 classifications, and Art. 3 (Euratom). -/
inductive Classified where
  /-- Not classified, or declassified. -/
  | none
  /-- Art. 3: classified under Art. 10 of Regulation No 3 of 31 July 1958, not declassified. -/
  | euratom
  /-- Art. 2(4): sensitive document within Art. 9 of Regulation 1049/2001, not declassified. -/
  | sensitive (c : Classification)
  deriving Repr

/-- Art. 2(1): a severable part of a document. -/
structure ArchivePart where
  /-- Exceptions of Regulation 1049/2001 whose interest disclosure would undermine. Only
      `privacy` and `commercialInterests` still count after 30 years. -/
  harms : List Ground := []
  /-- Personal data in this part (Art. 2(2), Regulation 2018/1725 Art. 9). -/
  personalData : Option PersonalData := none
  /-- Art. 2(3): an overriding public interest in disclosure (commercial interests only). -/
  overridingPublicInterest : Bool := false
  deriving Repr

/-- A document of an institution. -/
structure ArchiveDoc where
  created : Date
  /-- Art. 1(2)(b), Art. 7: selected for permanent preservation in the historical archives. -/
  inHistoricalArchives : Bool := true
  /-- Art. 1(3): available to the public before the 30 years expired. -/
  previouslyPublic : Bool := false
  classified : Classified := .none
  /-- Regulation 1049/2001 Art. 9(3), through Art. 2(4): the originator consents. -/
  originatorConsent : Bool := false
  parts : List ArchivePart
  deriving Repr

/-- Art. 2(1)-(3): the ground still bars the part after 30 years. Privacy has no public interest
    test (Regulation 1049/2001 Art. 4(1)(b)); commercial interests yield to an overriding public
    interest (Art. 2(3)); the other exceptions have lapsed. -/
def archiveBars (p : ArchivePart) : Ground → Bool
  | .privacy => true
  | .commercialInterests => !p.overridingPublicInterest
  | _ => false

/-- The grounds to test: the harms found, plus privacy when the personal data may not be
    transmitted under Regulation 2018/1725 Art. 9 (Art. 2(2), Bavarian Lager). -/
def archiveGrounds (p : ArchivePart) : List Ground :=
  p.harms ++ (match p.personalData with
    | some pd => if pd.privacyApplies then [.privacy] else []
    | none => [])

/-- Art. 2: the part is withheld after the 30 years. -/
def archivePartWithheld (p : ArchivePart) : Bool := (archiveGrounds p).any (archiveBars p)

/-- Art. 2(3): the institution must first inform the person whose commercial interests could be
    undermined. -/
def mustInformPersonConcerned (d : ArchiveDoc) : Bool :=
  d.parts.any (fun p => p.harms.contains .commercialInterests)

/-- Outcome of a request for access to archives on a given day. -/
inductive ArchiveOutcome where
  /-- Not (yet) open under this Regulation: an application under Regulation 1049/2001 is the
      route (or the document was not selected for the historical archives). -/
  | viaReg1049
  | fullAccess | partialAccess | refusal
  deriving DecidableEq, Repr

/-- Arts. 1 to 3: access to a document of the historical archives on `today`. -/
def access (d : ArchiveDoc) (today : Date) : ArchiveOutcome :=
  if d.previouslyPublic then .fullAccess
  else if !d.inHistoricalArchives || !periodExpired d.created today then .viaReg1049
  else match d.classified with
    | .euratom => .refusal
    | .sensitive _ => if d.originatorConsent then
        (if d.parts.all (fun p => !archivePartWithheld p) then .fullAccess
         else if d.parts.all archivePartWithheld then .refusal else .partialAccess)
      else .refusal
    | .none =>
      if d.parts.all (fun p => !archivePartWithheld p) then .fullAccess
      else if d.parts.all archivePartWithheld then .refusal else .partialAccess

/-- The parts released after 30 years (Art. 2(1): "all or part of a document"). -/
def releasedParts (d : ArchiveDoc) : List ArchivePart :=
  d.parts.filter (fun p => !archivePartWithheld p)

/-! ## Theorems on access -/

/-- Art. 2(1) and recital 3 of Regulation 1700/2003: after 30 years only privacy and commercial
    interests can bar access. -/
theorem lapsed_ground (p : ArchivePart) (g : Ground) (h : g.survives30Years = false) :
    archiveBars p g = false := by
  cases g <;> simp_all [archiveBars, Ground.survives30Years]

/-- Consistency with Regulation 1049/2001 Art. 4(7): for a document at least 30 years old and
    not sensitive, an exception is still "in time" there exactly when it can continue here. -/
theorem consistent_with_art47 (d : Document) (g : Ground) (hage : 30 ≤ d.ageYears)
    (hs : d.sensitive = none) : inTime d g = g.survives30Years := by
  simp [inTime, Ground.survives30Years, hs]; omega

/-- Privacy has no public interest override (Art. 2(1), 2(2)). -/
theorem privacy_absolute (p : ArchivePart) : archiveBars p .privacy = true := rfl

/-- Art. 2(3): an overriding public interest defeats commercial interests. -/
theorem commercial_yields (p : ArchivePart) (h : p.overridingPublicInterest = true) :
    archiveBars p .commercialInterests = false := by simp [archiveBars, h]

/-- Only the harms that continue after 30 years can withhold a part. -/
theorem withheld_needs_surviving_ground (p : ArchivePart) (h : archivePartWithheld p = true) :
    ∃ g ∈ archiveGrounds p, g.survives30Years = true := by
  obtain ⟨g, hm, hb⟩ := List.any_eq_true.mp h
  refine ⟨g, hm, ?_⟩
  cases g <;> simp_all [archiveBars, Ground.survives30Years]

/-- Art. 1(3): a document already public stays available, whatever its age or classification. -/
theorem previouslyPublic_stays (d : ArchiveDoc) (t : Date) (h : d.previouslyPublic = true) :
    access d t = .fullAccess := by simp [access, h]

/-- Art. 1(1): before the 30 years expire (and unless already public), this Regulation gives no
    access; Regulation 1049/2001 governs. -/
theorem before_opening (d : ArchiveDoc) (t : Date) (hp : d.previouslyPublic = false)
    (h : periodExpired d.created t = false) : access d t = .viaReg1049 := by
  simp [access, hp, h]

/-- Art. 3: a Euratom classified document that was not declassified is never accessible
    (unless it was already public). -/
theorem euratom_closed (d : ArchiveDoc) (t : Date) (hp : d.previouslyPublic = false)
    (hc : d.classified = .euratom) : access d t ≠ .fullAccess ∧ access d t ≠ .partialAccess := by
  unfold access; simp [hp, hc]; split <;> simp

/-- Art. 2(4) and Regulation 1049/2001 Art. 9(3): a sensitive document is refused without the
    originator's consent. -/
theorem sensitive_without_consent (d : ArchiveDoc) (t : Date) (hp : d.previouslyPublic = false)
    (hh : d.inHistoricalArchives = true) (he : periodExpired d.created t = true) (c : Classification)
    (hc : d.classified = .sensitive c) (hn : d.originatorConsent = false) :
    access d t = .refusal := by
  simp [access, hp, hh, he, hc, hn]

/-- After 30 years, an unclassified document with no surviving harm is fully open. -/
theorem open_after_30 (d : ArchiveDoc) (t : Date) (hh : d.inHistoricalArchives = true)
    (he : periodExpired d.created t = true) (hc : d.classified = .none)
    (hp : ∀ p ∈ d.parts, ∀ g ∈ archiveGrounds p, g.survives30Years = false) :
    access d t = .fullAccess := by
  have hall : d.parts.all (fun p => !archivePartWithheld p) = true := by
    simp only [List.all_eq_true, Bool.not_eq_true']
    intro p hm
    cases hw : archivePartWithheld p
    · rfl
    · obtain ⟨g, hg, hs⟩ := withheld_needs_surviving_ground p hw
      rw [hp p hm g hg] at hs; cases hs
  unfold access; split <;> simp_all

/-- Art. 2(1): a refusal of the whole document requires every part to be withheld (or Art. 3,
    or a sensitive document without consent). -/
theorem refusal_cases (d : ArchiveDoc) (t : Date) (h : access d t = .refusal) :
    d.classified matches .euratom ∨ (d.classified matches .sensitive _ ∧ d.originatorConsent = false)
      ∨ d.parts.all archivePartWithheld = true := by
  unfold access at h
  split at h
  · cases h
  split at h
  · cases h
  split at h <;> rename_i hc
  · left; simp [hc]
  · split at h
    · split at h
      · cases h
      split at h
      · right; right; assumption
      · cases h
    · right; left; simp_all
  · split at h
    · cases h
    split at h
    · right; right; assumption
    · cases h

/-- Art. 2(3): a document that may harm commercial interests triggers prior information. -/
theorem commercial_triggers_information (d : ArchiveDoc) (p : ArchivePart) (hm : p ∈ d.parts)
    (h : p.harms.contains .commercialInterests = true) : mustInformPersonConcerned d = true :=
  List.any_eq_true.mpr ⟨p, hm, h⟩

/-! ## Art. 1(4) and 1(5): who has access and in what form -/

/-- Art. 1(4): after 30 years, access is given to any person who applies and agrees to the
    internal rules: no citizenship or residence condition. -/
def mayConsult (agreesToRules : Bool) : Bool := agreesToRules

/-- Contrast with Regulation 1049/2001 Art. 2(1): an applicant with no right there (third-country
    national resident outside the Union) may still consult the opened archives. -/
theorem wider_than_1049 :
    ∃ a : Applicant, a.hasRight = false ∧ mayConsult true = true :=
  ⟨⟨false, false⟩, rfl, rfl⟩

/-- Art. 1(5): form of access. -/
inductive Form where
  | copy | originalsMayBeReleased
  deriving DecidableEq, Repr

/-- Art. 1(5): copies, unless a special and duly substantiated interest is shown. -/
def form (specialInterest : Bool) : Form :=
  if specialInterest then .originalsMayBeReleased else .copy

/-! ## Art. 6 and Art. 8(2): Member States -/

/-- Art. 6: a Member State holding institution documents covered by Art. 2 or 3 must consult the
    institution before releasing them after the 30 years. -/
def memberStateMustConsult (afterThirtyYears coveredByArt2or3 : Bool) : Bool :=
  afterThirtyYears && coveredByArt2or3

/-- Art. 8(2): microform sets are supplied on request to a Member State other than the seat
    state, or an institution not seated in the same Member State. -/
def mustSupplyMicroforms (requested sameState : Bool) : Bool := requested && !sameState

/-! ## Art. 8 and the Annex: deposit at the EUI -/

/-- A document opened to the public and to be deposited. -/
structure DepositItem where
  digital : Bool
  /-- Art. 8(1) second subparagraph: original excluded for legal or administrative reasons. -/
  originalExcluded : Bool := false
  deriving DecidableEq, Repr

/-- What the EUI receives. -/
structure Deposited where
  original : Bool
  copy : Bool
  /-- Annex point 1 second subparagraph: permanent access to digital archives. -/
  permanentAccess : Bool
  /-- The depositing institution remains responsible for permanent preservation. -/
  preservedByInstitution : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1) and Annex point 1. -/
def deposit (i : DepositItem) : Deposited :=
  if i.digital then ⟨false, false, true, true⟩
  else if i.originalExcluded then ⟨false, true, false, false⟩
  else ⟨true, true, false, false⟩

/-- Art. 8(9): every deposited item can be made available from the EUI (original, copy or
    access). -/
theorem eui_can_make_available (i : DepositItem) :
    (deposit i).original || (deposit i).copy || (deposit i).permanentAccess := by
  unfold deposit; split
  · rfl
  · split <;> rfl

/-- Art. 8(1) and Annex point 1: a non-digital original deposited always comes with a copy. -/
theorem original_with_copy (i : DepositItem) (h : (deposit i).original = true) :
    (deposit i).copy = true := by
  cases i with
  | mk dg ex => cases dg <;> cases ex <;> simp_all [deposit]

/-- Only documents opened to the public may be deposited (Art. 8(1)); with Art. 1(1) this means
    deposit only after the 30 years (or once already public). -/
def mayDeposit (d : ArchiveDoc) (today : Date) : Bool :=
  d.inHistoricalArchives && (d.previouslyPublic || periodExpired d.created today)

/-- Annex point 2: deposits are made in annual instalments: the year of the instalment of a
    document opened on `openedOn`. -/
def instalmentYear (openedOn : Date) : Nat := openedOn.year

/-! ## Art. 8(10): contributions to the management costs -/

/-- Art. 8(10): a depositor's contribution, proportionate to its establishment plan (number of
    posts); floor rounding in euro. -/
def contribution (total : Nat) (plans : List Nat) (plan : Nat) : Nat :=
  total * plan / plans.sum

/-- All contributions. -/
def contributions (total : Nat) (plans : List Nat) : List Nat :=
  plans.map (contribution total plans)

theorem div_add_div_le (a b c : Nat) : a / c + b / c ≤ (a + b) / c := by
  rcases Nat.eq_zero_or_pos c with h | h
  · subst h; simp
  · apply (Nat.le_div_iff_mul_le h).mpr
    rw [Nat.add_mul]
    have := Nat.div_mul_le_self a c
    have := Nat.div_mul_le_self b c
    omega

theorem sum_map_div_le (xs : List Nat) (k c : Nat) :
    (xs.map (fun x => k * x / c)).sum ≤ k * xs.sum / c := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have := div_add_div_le (k * x) (k * xs.sum) c
    rw [Nat.mul_add]; omega

/-- The contributions never exceed the total to be financed. -/
theorem contributions_le_total (total : Nat) (plans : List Nat) :
    (contributions total plans).sum ≤ total := by
  have := sum_map_div_le plans total plans.sum
  unfold contributions contribution
  rcases Nat.eq_zero_or_pos plans.sum with h | h
  · have hz : ∀ x, total * x / plans.sum = 0 := by simp [h]
    have h0 : ∀ l : List Nat, (l.map (fun _ => (0 : Nat))).sum = 0 := by
      intro l; induction l <;> simp_all
    simp [hz, h0]
  · calc _ ≤ total * plans.sum / plans.sum := this
      _ = total := Nat.mul_div_cancel _ h

/-- Proportionality: a larger establishment plan never pays less. -/
theorem contribution_mono (total : Nat) (plans : List Nat) {a b : Nat} (h : a ≤ b) :
    contribution total plans a ≤ contribution total plans b :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- Art. 8(10) second subparagraph: recalculation is due when a new institution starts to
    deposit, or five years after the last calculation. -/
def recalculationDue (newDepositor : Bool) (yearsSinceLast : Nat) : Bool :=
  newDepositor || decide (5 ≤ yearsSinceLast)

/-- No contribution goes more than five years without recalculation. -/
theorem recalculation_at_five (b : Bool) : recalculationDue b 5 = true := by
  simp [recalculationDue]

/-! ## Amendments: entry into force -/

/-- Regulation 1700/2003 (OJ L 243, 27.9.2003), Art. 2: 20th day following publication. -/
def reg1700EntryIntoForce : Date := (⟨2003, 9, 27⟩ : Date).addDays 20

/-- Regulation 2015/496 (OJ L 79, 25.3.2015), Art. 2: day following publication. -/
def reg2015_496EntryIntoForce : Date := (⟨2015, 3, 25⟩ : Date).addDays 1

/-! ## Art. 9: internal rules, annual information, partnership with the EUI -/

/-- Art. 9(1): what the internal rules of an institution contain and provide. -/
structure InternalRules where
  /-- Rules for preservation and opening to the public of the historical archives. -/
  preservationAndOpening : Bool
  /-- Rules on the protection of personal data in them. -/
  personalData : Bool
  /-- Archives made available by electronic means, digitised and born-digital, and
      consultation on the internet facilitated, wherever possible. -/
  electronicAccess : Bool
  /-- Documents available in forms meeting special needs (Braille, large text, recordings)
      are conserved. -/
  specialNeedsForms : Bool

/-- Art. 9 as it applies to one institution in a year. -/
structure Art9Compliance where
  /-- Art. 9(1): internal rules adopted, if any. -/
  rules : Option InternalRules
  /-- Electronic access is possible for this institution ("wherever possible"). -/
  electronicPossible : Bool
  /-- Art. 9(2): information on historical archiving activities published this year. -/
  publishedAnnually : Bool

/-- Art. 9(1) and (2). -/
def Art9Compliance.ok (c : Art9Compliance) : Bool :=
  (match c.rules with
    | none => false
    | some r => r.preservationAndOpening && r.personalData &&
        (!c.electronicPossible || r.electronicAccess) && r.specialNeedsForms) &&
    c.publishedAnnually

/-- Art. 9(1): an institution without internal rules is never compliant. -/
theorem art9_needs_rules (b : Bool) (p : Bool) : (Art9Compliance.ok ⟨none, b, p⟩) = false := by
  simp [Art9Compliance.ok]

/-- Art. 9(1) "wherever possible": where electronic access is not possible, its absence is not a
    breach. -/
theorem art9_electronic_only_where_possible :
    Art9Compliance.ok ⟨some ⟨true, true, false, true⟩, false, true⟩ = true := by decide

/-- Art. 9(3): the framework partnership agreement the Commission concludes with the EUI on
    behalf of the depositing institutions: the points it must cover. -/
structure FrameworkAgreement where
  concludedByCommission : Bool
  onBehalfOfDepositors : Bool
  rolesAndResponsibilities : Bool
  deposit : Bool
  preservation : Bool
  access : Bool
  publicConsultation : Bool

/-- Art. 9(3). -/
def FrameworkAgreement.ok (f : FrameworkAgreement) : Bool :=
  f.concludedByCommission && f.onBehalfOfDepositors && f.rolesAndResponsibilities &&
    f.deposit && f.preservation && f.access && f.publicConsultation

/-- Art. 9(3): an agreement silent on public consultation does not meet Art. 9(3). -/
theorem framework_needs_consultation (f : FrameworkAgreement) (h : f.publicConsultation = false) :
    f.ok = false := by
  simp [FrameworkAgreement.ok, h]

end EuLaw.Institutions.HistoricalArchives
