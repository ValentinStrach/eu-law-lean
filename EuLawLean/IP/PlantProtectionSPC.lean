import EuLawLean.Health.SPC
import EuLawLean.Time.Reg1182_71

/-!
# Supplementary protection certificate for plant protection products: Regulation (EC) No 1610/96

Regulation (EC) No 1610/96 of the European Parliament and of the Council of 23 July 1996
concerning the creation of a supplementary protection certificate for plant protection products,
OJ L 198, 8.8.1996, p. 30, ELI <http://data.europa.eu/eli/reg/1996/1610/oj>, CELEX 31996R1610.

Version used: consolidated text `01996R1610-20130701` (22 articles in force: 1 to 19, 19a, 20,
21), retrieved from CELLAR. The amending acts recorded by CELLAR are the Acts of Accession of 2003
(Czechia, Estonia, Cyprus, Latvia, Lithuania, Hungary, Malta, Poland, Slovenia, Slovakia), of 2005
(Bulgaria, Romania) and of 2012 (Croatia). All predate the consolidated version, which already
includes them (Art. 19a(a) to (m), Art. 20(2)); no later amendment is recorded. The consolidated
text does not reproduce the recitals, so no recital is cited here.

Pending proposals were not checked against their text; none is modelled.

The medicinal-product SPC, Regulation (EC) No 469/2009, is modelled in `EuLawLean.Health.SPC`.
This module reuses its duration machinery (`spcMonths`, `protectionMonths`, `Case.spcExpiry`)
and proves that, for the same dates, both regimes give the same duration and the same expiry as
long as the medicinal case has no paediatric extension: Art. 13(1) and (2) of 1610/96 use the same
formula as the duration rule documented in `Health.SPC`, and 1610/96 has no counterpart of the
paediatric extension. Only the documented Art. 13 rule of 469/2009 is compared; no claim is made
about its other articles.

## Checked figures and rules

* Art. 1: definitions; a "product" is the active substance or combination of active substances
  (Art. 1(8)); "active substances" have general or specific action against harmful organisms or
  on plants (Art. 1(3)).
* Art. 2: scope, a product protected by a patent and subject to authorisation under Art. 4 of
  Directive 91/414/EEC (or an equivalent national provision).
* Art. 3(1): four conditions at the date of the application, in the Member State of application:
  (a) basic patent in force, (b) valid authorisation as a plant protection product, (c) no
  earlier certificate for the product, (d) that authorisation is the first one. Art. 3(2): one
  certificate per holder for the same product; holders of different patents with pending
  applications may each get one.
* Arts. 4 and 5: protection limited to the product covered by the authorisations and to uses
  as a plant protection product authorised before expiry, within the limits of the basic patent;
  same rights, limitations and obligations as the patent.
* Art. 6: entitlement of the holder of the basic patent or his successor in title.
* Art. 7(1): application within six months of the authorisation of Art. 3(1)(b); Art. 7(2):
  within six months of the grant of the patent when the authorisation came first.
* Art. 8: content of the application; Art. 8(2): optional application fee.
* Art. 9(1): competent office of the Member State that granted the patent and where the
  authorisation was obtained.
* Art. 10: grant (1), rejection (2), invitation to rectify Art. 8 defects or pay the fee (3),
  rejection if not rectified in time (4), option not to verify Art. 3(1)(c) and (d) (5).
* Art. 12: optional annual fees.
* Art. 13(1): the certificate takes effect at the end of the lawful term of the basic patent for
  the period between the filing of the patent application and the first authorisation in the
  Community, reduced by five years; Art. 13(2): at most five years; Art. 13(3): a provisional
  first authorisation counts only if directly followed by a definitive one for the same product.
* Art. 14: lapse at the end of the term (a), on surrender (b), for an unpaid annual fee (c), and
  "if and as long as" the product may no longer be marketed after withdrawal of the
  authorisations (d).
* Art. 15(1): invalidity if granted contrary to Art. 3, if the patent lapsed early, or if it is
  revoked or limited so that the product is no longer protected.
* Art. 16: publication of lapse under Art. 14(b), (c), (d) and of invalidity (not of lapse at
  the end of the term).
* Art. 17(2): appeal to rectify the duration where the date of the first authorisation in the
  Community given in the application is incorrect.
* Art. 18(2): no opposition procedure.
* Art. 19: transitional certificates for products with a valid basic patent on the date of entry
  into force whose first Community authorisation was obtained after 1 January 1985, applied for
  within six months of entry into force; Art. 20(1): Member States without patentability of plant
  protection products on 1 January 1990 apply the Regulation from 2 January 1998, without Art. 19.
* Art. 19a(f), (k), (m): Hungary and Bulgaria (first authorisation after 1 January 2000) and
  Croatia (after 1 January 2003), application within six months of accession.
* Art. 21: entry into force six months after publication: 8 February 1997.

## Case law (operative parts read on CELLAR in this run)

* C-258/99 BASF (10 May 2001): "product" covers substances including impurities inevitably
  resulting from manufacture; two products differing only in the proportion of active compound to
  impurity are the same product (points 1 to 3).
* C-482/07 AHP Manufacturing (3 September 2009): under Regulation 1768/92 read in the light of the
  second sentence of Art. 3(2) of 1610/96, an earlier certificate granted to the holder of another
  basic patent does not bar a certificate.
* C-229/09 Hogan Lovells (11 November 2010): a provisional authorisation under Art. 8(1) of
  Directive 91/414 is a valid authorisation for Art. 3(1)(b).
* C-210/12 Sumitomo (17 October 2013): an emergency authorisation under Art. 8(4) of Directive
  91/414 is not (point 1); an application lodged before the authorisation is precluded by
  Arts. 3(1)(b) and 7(1) (point 2).
* C-11/13 Bayer CropScience (19 June 2014): a safener may be an active substance and a product
  where it has a toxic, phytotoxic or plant protection action of its own.
* C-492/16 Incyte (20 December 2017): under Art. 18 of 469/2009 read in the light of Art. 17(2)
  of 1610/96, an incorrectly calculated first-authorisation date can be rectified on appeal while
  the certificate has not expired.

## Assumptions

* Durations are counted in calendar months with `Date.addMonths` (as in `Health.SPC`): the basic
  patent runs 240 months from filing; the certificate is in force from the day after the patent
  expiry date up to and including its own expiry date.
* The six months of Art. 7 are computed with Regulation 1182/71 (`periodEnd`, end on a working
  day of the office); under Art. 18(1) national procedural law governs, and may differ.
* Art. 3(1)(a) is read as requiring the patent to be granted on the date of the application, so
  an application before the grant is not timely (C-210/12 point 2 gives the same rule for the
  authorisation).
* Art. 3(1)(c) and Art. 3(2) are read in line with C-482/07 (a judgment on Regulation 1768/92):
  only an earlier certificate held by the same applicant bars a new one.
* Product identity is equality of the lists of active substances (in a canonical order); the
  impurity proportion is ignored (C-258/99).
* Directive 91/414/EEC is the text cited by 1610/96; its later replacement is not modelled. The
  authorisation kinds are those of its Arts. 4, 8(1) and 8(4).
* Accession dates for Art. 19a (1 May 2004, 1 January 2007, 1 July 2013) are not stated in the
  text and are taken as known.
* Qualitative findings (patent in force, scope of the claims, first authorisation, completeness
  of the application, surrender, fee default, withdrawal) are Boolean or date inputs.

Not modelled: Art. 11 (publication of grant), the content of the publications under Arts. 9(2),
11 and 16, the national appeal procedures of Art. 17(1), Art. 18(1), Art. 19a(a) to (e), (g) to
(j) and (l), Art. 20(2).
-/

namespace EuLaw.IP.PlantProtectionSPC

open EuLaw.Time EuLaw.Health

/-! ## Definitions (Art. 1) -/

/-- Art. 1(1)(a) to (e): the purposes of a plant protection product. -/
inductive Purpose where
  /-- Art. 1(1)(a): protect plants or plant products against harmful organisms. -/
  | protectAgainstHarmful
  /-- Art. 1(1)(b): influence the life processes of plants, other than as a nutrient. -/
  | influenceLifeProcesses
  /-- Art. 1(1)(c): preserve plant products. -/
  | preserve
  /-- Art. 1(1)(d): destroy undesirable plants. -/
  | destroyUndesirablePlants
  /-- Art. 1(1)(e): destroy parts of plants, check or prevent undesirable growth. -/
  | checkGrowth
  deriving DecidableEq, Repr

/-- Art. 1(2) and (3): a substance, with its own actions (C-11/13: also for a safener). -/
structure Substance where
  /-- Identifier of the substance. -/
  id : Nat
  /-- Art. 1(3)(a): general or specific action against harmful organisms. -/
  actionAgainstHarmful : Bool
  /-- Art. 1(3)(b): general or specific action on plants, parts of plants or plant products. -/
  actionOnPlants : Bool
  /-- Used as a safener in the product (C-11/13). -/
  safener : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(3): an active substance has general or specific action against harmful organisms or
    on plants. -/
def Substance.isActive (s : Substance) : Bool := s.actionAgainstHarmful || s.actionOnPlants

/-- C-11/13 Bayer CropScience on Art. 1(3) and (8): being a safener neither qualifies nor
    disqualifies a substance; only its own action counts. -/
theorem safener_irrelevant (s : Substance) (b : Bool) :
    ({ s with safener := b } : Substance).isActive = s.isActive := rfl

/-- C-11/13: a safener with a phytotoxic action of its own is an active substance. -/
theorem safener_with_own_action (s : Substance) (h : s.actionOnPlants = true) : s.isActive = true := by
  simp [Substance.isActive, h]

/-- Art. 1(8): a product, the active substance or combination of active substances, with the
    share of impurities in basis points (C-258/99). -/
structure Product where
  /-- Identifiers of the active substances, in a canonical order. -/
  actives : List Nat
  /-- Share of impurities in basis points. -/
  impurityBp : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 1(8) and Art. 3, with C-258/99: two products are the same when their active substances
    are the same, whatever the proportion of impurities. -/
def Product.same (p q : Product) : Bool := p.actives == q.actives

/-- C-258/99 point 2: a different proportion of impurity does not make a new product. -/
theorem same_ignores_impurity (p : Product) (n : Nat) :
    p.same { p with impurityBp := n } = true := by
  simp [Product.same]

/-! ## Scope (Art. 2) -/

/-- Art. 2: a product may be the subject of a certificate if it is protected by a patent in a
    Member State and subject to authorisation as a plant protection product. -/
def inScope (patented authorisationRequired : Bool) : Bool := patented && authorisationRequired

/-! ## Conditions (Art. 3) and entitlement (Art. 6) -/

/-- Art. 3(1)(b) and Art. 13(3): the kind of marketing authorisation under Directive 91/414. -/
inductive AuthKind where
  /-- Art. 4 of Directive 91/414 or an equivalent national provision. -/
  | definitive
  /-- Provisional authorisation, Art. 8(1) of Directive 91/414. -/
  | provisional
  /-- Emergency authorisation, Art. 8(4) of Directive 91/414. -/
  | emergency
  deriving DecidableEq, Repr

/-- Art. 3(1)(b): whether an authorisation of that kind is a valid authorisation for a
    certificate (C-229/09: provisional, yes; C-210/12 point 1: emergency, no). -/
def AuthKind.qualifies : AuthKind → Bool
  | .definitive => true
  | .provisional => true
  | .emergency => false

/-- Facts of an application for a certificate (Arts. 3, 6, 7). -/
structure Application where
  /-- Identifier of the applicant (Art. 3(2), Art. 6). -/
  applicant : Nat
  /-- The product (Art. 1(8)). -/
  product : Product
  /-- Date of the application (Art. 3(1), Art. 7). -/
  applicationDate : Date
  /-- Art. 3(1)(a): the product is protected by a basic patent in force. -/
  patentInForce : Bool
  /-- Date of grant of the basic patent (Art. 7(2)). -/
  patentGrant : Date
  /-- Art. 6: the applicant is the holder of the basic patent or his successor in title. -/
  applicantIsHolder : Bool
  /-- Art. 3(1)(b): kind of the authorisation relied on. -/
  authKind : AuthKind
  /-- Art. 3(1)(b), Art. 7(1): date of that authorisation in the Member State of application. -/
  authDate : Date
  /-- Art. 3(1)(d): it is the first authorisation of the product as a plant protection product. -/
  firstAuthorisation : Bool
  /-- Art. 3(1)(c) and (2): holders of certificates already granted for the same product. -/
  priorHolders : List Nat := []
  deriving Repr

/-- Art. 3(1)(a): basic patent in force at the date of the application. -/
def condA (a : Application) : Bool := a.patentInForce

/-- Art. 3(1)(b): a valid authorisation granted at the date of the application (C-229/09,
    C-210/12 points 1 and 2). -/
def condB (a : Application) : Bool := a.authKind.qualifies && decide (a.authDate ≤ a.applicationDate)

/-- Art. 3(1)(c) and Art. 3(2) read with C-482/07: no certificate already held by the applicant
    for the product. -/
def condC (a : Application) : Bool := !a.priorHolders.contains a.applicant

/-- Art. 3(1)(d): the authorisation is the first one as a plant protection product. -/
def condD (a : Application) : Bool := a.firstAuthorisation

/-- Art. 3(1): all four conditions. -/
def art3 (a : Application) : Bool := condA a && condB a && condC a && condD a

/-- C-210/12 point 2: an application lodged before the authorisation fails Art. 3(1)(b). -/
theorem early_application_fails (a : Application) (h : a.applicationDate < a.authDate) :
    condB a = false := by
  have h' : a.applicationDate.toDays < a.authDate.toDays := h
  have : ¬ (a.authDate ≤ a.applicationDate) := fun h2 => by
    have h3 : a.authDate.toDays ≤ a.applicationDate.toDays := h2
    omega
  simp [condB, this]

/-- C-210/12 point 1: an emergency authorisation never satisfies Art. 3(1)(b). -/
theorem emergency_fails (a : Application) (h : a.authKind = .emergency) : condB a = false := by
  simp [condB, h, AuthKind.qualifies]

/-- Art. 3(2), first sentence: a holder who already has a certificate for the product cannot get
    another one, whatever patent he relies on. -/
theorem one_per_holder (a : Application) (h : a.priorHolders.contains a.applicant = true) :
    art3 a = false := by
  simp only [art3, condC, h, Bool.not_true, Bool.and_false, Bool.false_and]

/-! ## Application deadline (Art. 7) -/

/-- The later of two valid dates is valid (helper for Art. 7). -/
theorem later_valid {a b : Date} (ha : a.Valid) (hb : b.Valid) : (Date.later a b).Valid := by
  unfold Date.later; split <;> assumption

/-- Art. 7(1) and (2): the event from which the six months run, the authorisation or, if the
    patent was granted later, the grant of the patent. -/
def deadlineEvent (a : Application) : Date := Date.later a.authDate a.patentGrant

/-- Art. 7: day number of the last day for lodging the application (six months, computed under
    Regulation 1182/71). -/
def applicationDeadline (hol : List Date) (a : Application) : Nat :=
  Reg1182_71.periodEnd hol (deadlineEvent a) (.months 6)

/-- Art. 7 with C-210/12 point 2 and Art. 3(1)(a): the application is lodged after both the
    authorisation and the grant of the patent, and within the six months. -/
def timely (hol : List Date) (a : Application) : Bool :=
  decide (a.authDate ≤ a.applicationDate) && decide (a.patentGrant ≤ a.applicationDate) &&
    decide (a.applicationDate.toDays ≤ applicationDeadline hol a)

/-- Art. 7: the deadline never falls before its triggering event. -/
theorem event_le_deadline (hol : List Date) (a : Application) (ha : a.authDate.Valid)
    (hp : a.patentGrant.Valid) : (deadlineEvent a).toDays ≤ applicationDeadline hol a := by
  unfold applicationDeadline deadlineEvent
  have h1 := Date.toDays_le_addMonths (later_valid ha hp) 6
  have h2 := Reg1182_71.lastDay_le_periodEnd hol (Date.later a.authDate a.patentGrant) (.months 6)
  simp only [Reg1182_71.Period.lastDay] at h2
  omega

/-- Art. 7(1): the deadline is never before the authorisation. -/
theorem auth_le_deadline (hol : List Date) (a : Application) (ha : a.authDate.Valid)
    (hp : a.patentGrant.Valid) : a.authDate.toDays ≤ applicationDeadline hol a := by
  have h1 := event_le_deadline hol a ha hp
  have h2 : a.authDate.toDays ≤ (deadlineEvent a).toDays := Date.le_later_left _ _
  omega

/-- Art. 7(2): the deadline is never before the grant of the patent. -/
theorem grant_le_deadline (hol : List Date) (a : Application) (ha : a.authDate.Valid)
    (hp : a.patentGrant.Valid) : a.patentGrant.toDays ≤ applicationDeadline hol a := by
  have h1 := event_le_deadline hol a ha hp
  have h2 : a.patentGrant.toDays ≤ (deadlineEvent a).toDays := Date.le_later_right _ _
  omega

/-- Art. 7: an application lodged on the day of the triggering event is timely, so the window is
    never empty (non-vacuity). -/
theorem timely_on_event (hol : List Date) (a : Application) (ha : a.authDate.Valid)
    (hp : a.patentGrant.Valid) (h : a.applicationDate = deadlineEvent a) : timely hol a = true := by
  have h1 := event_le_deadline hol a ha hp
  have h2 : a.authDate.toDays ≤ (deadlineEvent a).toDays := Date.le_later_left _ _
  have h3 : a.patentGrant.toDays ≤ (deadlineEvent a).toDays := Date.le_later_right _ _
  rw [← h] at h1 h2 h3
  have e2 : a.authDate ≤ a.applicationDate := h2
  have e3 : a.patentGrant ≤ a.applicationDate := h3
  simp [timely, e2, e3, h1]

/-- Art. 7(2): when the authorisation precedes the grant of the patent, the six months run from
    the grant. -/
theorem event_is_grant (a : Application) (h : a.authDate ≤ a.patentGrant) :
    deadlineEvent a = a.patentGrant := by
  simp [deadlineEvent, Date.later, h]

/-- Art. 7(1): otherwise they run from the authorisation. -/
theorem event_is_auth (a : Application) (h : a.patentGrant < a.authDate) :
    deadlineEvent a = a.authDate := by
  have h' : a.patentGrant.toDays < a.authDate.toDays := h
  have : ¬ (a.authDate ≤ a.patentGrant) := fun h2 => by
    have h3 : a.authDate.toDays ≤ a.patentGrant.toDays := h2
    omega
  simp [deadlineEvent, Date.later, this]

/-! ## Lodging, examination and grant (Arts. 8 to 10) -/

/-- Arts. 8 to 10: the procedural facts of the examination. -/
structure Examination where
  /-- Art. 9(1): lodged with the competent office. -/
  competentOffice : Bool := true
  /-- Art. 8(1): the application has the required content. -/
  contentComplete : Bool := true
  /-- Art. 8(2): the application fee, if any, is paid. -/
  feePaid : Bool := true
  /-- Art. 10(3) and (4): an irregularity was rectified within the stated time. -/
  rectifiedInTime : Bool := false
  /-- Art. 10(5): the Member State verifies the conditions of Art. 3(1)(c) and (d). -/
  verifiesCD : Bool := true
  deriving Repr

/-- Art. 10: the outcome of the application. -/
inductive Decision where
  /-- Art. 10(1): grant of the certificate. -/
  | grant
  /-- Art. 10(2) or (4): rejection. -/
  | reject
  deriving DecidableEq, Repr

/-- Art. 10(1), (2) and (5): the conditions the office checks (Arts. 3, 6, 7, 9(1)); under
    Art. 10(5) it may skip Art. 3(1)(c) and (d). -/
def checked (hol : List Date) (a : Application) (e : Examination) : Bool :=
  condA a && condB a && (!e.verifiesCD || (condC a && condD a)) && a.applicantIsHolder &&
    timely hol a && e.competentOffice

/-- Art. 10(3): the office must invite the applicant to rectify an Art. 8 irregularity or pay
    the fee. -/
def mustInvite (e : Examination) : Bool := !(e.contentComplete && e.feePaid)

/-- Art. 10(1) to (4): grant or rejection. -/
def decision (hol : List Date) (a : Application) (e : Examination) : Decision :=
  if checked hol a e && (!mustInvite e || e.rectifiedInTime) then .grant else .reject

/-- Art. 10(3) and (4): an Art. 8 irregularity rectified in time does not prevent the grant. -/
theorem rectified_granted (hol : List Date) (a : Application) (e : Examination)
    (hc : checked hol a e = true) (hr : e.rectifiedInTime = true) : decision hol a e = .grant := by
  simp [decision, hc, hr]

/-- Art. 10(4): an irregularity not rectified in time leads to rejection. -/
theorem unrectified_rejected (hol : List Date) (a : Application) (e : Examination)
    (hm : mustInvite e = true) (hr : e.rectifiedInTime = false) : decision hol a e = .reject := by
  simp [decision, hm, hr]

/-- Arts. 3 and 10: where the office verifies everything, a grant implies Art. 3. -/
theorem grant_implies_art3 (hol : List Date) (a : Application) (e : Examination)
    (hv : e.verifiesCD = true) (hg : decision hol a e = .grant) : art3 a = true := by
  unfold decision at hg
  split at hg
  · rename_i h
    simp only [checked, hv, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true'] at h
    simp only [art3, Bool.and_eq_true]
    obtain ⟨⟨⟨⟨⟨⟨hA, hB⟩, hCD⟩, _⟩, _⟩, _⟩, _⟩ := h
    rcases hCD with hCD | hCD
    · cases hCD
    · exact ⟨⟨⟨hA, hB⟩, hCD.1⟩, hCD.2⟩
  · cases hg

/-- Art. 10(5) with Art. 15(1)(a): a certificate granted although Art. 3 fails can only come
    from a Member State that does not verify Art. 3(1)(c) and (d). -/
theorem grant_without_art3 (hol : List Date) (a : Application) (e : Examination)
    (hg : decision hol a e = .grant) (h3 : art3 a = false) : e.verifiesCD = false := by
  cases hv : e.verifiesCD
  · rfl
  · have := grant_implies_art3 hol a e hv hg
    rw [h3] at this
    cases this

/-! ## Duration (Art. 13), reusing the medicinal-product SPC -/

/-- Art. 13(1) and (2) in months: the gap between the filing of the basic patent and the first
    authorisation in the Community, reduced by five years (none if not positive), at most five
    years. -/
def durationMonths (gap : Nat) : Nat :=
  if gap ≤ 60 then 0 else if gap - 60 ≤ 60 then gap - 60 else 60

/-- Art. 13(1) and (2): the formula of 1610/96 coincides with the medicinal `spcMonths` of
    `Health.SPC` for every gap. -/
theorem durationMonths_eq_medicinal (gap : Nat) : durationMonths gap = SPC.spcMonths gap := by
  unfold durationMonths SPC.spcMonths
  split
  · omega
  · split <;> omega

/-- Art. 13(1): months of protection from the filing of the basic patent, patent (240 months)
    plus certificate. -/
def totalMonths (gap : Nat) : Nat := 240 + durationMonths gap

/-- Art. 13: the total coincides with the medicinal protection without paediatric extension. -/
theorem totalMonths_eq_medicinal (gap : Nat) : totalMonths gap = SPC.protectionMonths gap 0 := by
  rw [SPC.protectionMonths_no_paed, totalMonths, durationMonths_eq_medicinal]

/-- Art. 13(2): the certificate lasts at most five years. -/
theorem durationMonths_le (gap : Nat) : durationMonths gap ≤ 60 := by
  unfold durationMonths; split
  · omega
  · split <;> omega

/-- Art. 13(1) and (2): patent and certificate together never run beyond fifteen years from the
    first authorisation in the Community, unless the patent alone runs longer. -/
theorem fifteen_years (gap : Nat) : totalMonths gap ≤ max 240 (gap + 180) := by
  unfold totalMonths durationMonths; split
  · omega
  · split <;> omega

/-- Art. 13(2): never beyond twenty-five years from the filing. -/
theorem twentyfive_years (gap : Nat) : totalMonths gap ≤ 300 := by
  have := durationMonths_le gap
  unfold totalMonths; omega

/-- Counterexample to Art. 13(1) and (2) read alone: the bound of fifteen years from the
    authorisation does not hold without the `max`, because the patent itself may run longer (an authorisation one year after filing). -/
theorem fifteen_years_needs_patent : ¬ ∀ gap, totalMonths gap ≤ gap + 180 := by
  intro h
  have := h 12
  simp [totalMonths, durationMonths] at this

/-- Art. 13(1): a later first authorisation never shortens the protection (monotonicity). -/
theorem totalMonths_mono {g₁ g₂ : Nat} (h : g₁ ≤ g₂) : totalMonths g₁ ≤ totalMonths g₂ := by
  rw [totalMonths_eq_medicinal, totalMonths_eq_medicinal]
  exact SPC.protectionMonths_mono h 0

/-- No paediatric extension in 1610/96: for the same dates, a medicinal SPC with the paediatric
    extension of Art. 36 of Regulation 1901/2006 runs exactly six months longer. -/
theorem medicinal_paediatric_longer (gap : Nat) (h : 60 ≤ gap) :
    totalMonths gap + 6 = SPC.protectionMonths gap 6 := by
  rw [totalMonths_eq_medicinal]
  exact (SPC.paed_adds_six gap h).symm

/-- Art. 13(3): the first authorisation in the Community relevant for the duration. -/
structure FirstAuth where
  /-- Date of the first authorisation in the Community. -/
  date : Date
  /-- It was a provisional authorisation. -/
  provisional : Bool := false
  /-- Art. 13(3): directly followed by a definitive authorisation for the same product. -/
  directlyFollowed : Bool := false
  /-- Date of the definitive authorisation used when the provisional one does not count. -/
  definitiveDate : Date := date
  deriving Repr

/-- Art. 13(3): the date taken into account; a provisional first authorisation counts only if
    directly followed by a definitive one. -/
def FirstAuth.effective (f : FirstAuth) : Date :=
  if f.provisional && !f.directlyFollowed then f.definitiveDate else f.date

/-- Art. 13(3): a provisional authorisation directly followed by a definitive one counts. -/
theorem provisional_followed_counts (f : FirstAuth) (h : f.directlyFollowed = true) :
    f.effective = f.date := by
  simp [FirstAuth.effective, h]

/-- Art. 13(3): otherwise the definitive authorisation counts. -/
theorem provisional_not_followed (f : FirstAuth) (hp : f.provisional = true)
    (h : f.directlyFollowed = false) : f.effective = f.definitiveDate := by
  simp [FirstAuth.effective, hp, h]

/-- The dates relevant for the duration (Art. 13). -/
structure Term where
  /-- Filing date of the application for the basic patent (Art. 13(1)). -/
  filing : Date
  /-- First authorisation in the Community (Art. 13(1) and (3)). -/
  firstAuth : FirstAuth
  deriving Repr

/-- Art. 13(1): the basic patent ends 240 months after filing; the certificate takes effect then. -/
def Term.patentExpiry (t : Term) : Date := t.filing.addMonths 240

/-- Art. 13(1) and (2) in dates: the earlier of fifteen years after the first authorisation and
    twenty-five years after the filing. -/
def Term.endDate (t : Term) : Date :=
  Date.earlier (t.firstAuth.effective.addMonths 180) (t.filing.addMonths 300)

/-- Art. 13: expiry of the certificate, `none` if its duration is not positive. -/
def Term.expiry (t : Term) : Option Date :=
  if t.patentExpiry < t.endDate then some t.endDate else none

/-- Art. 13: the same dates as a medicinal SPC case (Regulation 469/2009), without paediatric
    extension (none exists for plant protection products). -/
def Term.toMedicinal (t : Term) : SPC.Case := { filing := t.filing, firstMA := t.firstAuth.effective }

/-- Helper for Art. 13: the medicinal case built from a plant protection term has no paediatric
    months. -/
theorem toMedicinal_paed (t : Term) : t.toMedicinal.paedMonths = 0 := rfl

/-- Art. 13: for the same dates, the plant protection certificate and the medicinal SPC (without
    paediatric extension) expire on the same day. -/
theorem expiry_eq_medicinal (t : Term) : t.expiry = t.toMedicinal.spcExpiry := by
  unfold Term.expiry Term.endDate Term.patentExpiry SPC.Case.spcExpiry SPC.Case.candidate
    SPC.Case.patentExpiry
  rw [toMedicinal_paed]
  rfl

/-- Art. 13(1) and (2): the certificate never runs beyond fifteen years from the first
    authorisation in the Community (reusing `spcExpiry_le_fifteen` of `Health.SPC`). -/
theorem expiry_le_fifteen (t : Term) (e : Date) (h : t.expiry = some e) :
    e ≤ t.firstAuth.effective.addMonths 180 := by
  rw [expiry_eq_medicinal] at h
  have := SPC.spcExpiry_le_fifteen _ e h
  rw [toMedicinal_paed] at this
  exact this

/-- Art. 13(2): never beyond five years after the patent, twenty-five years after filing. -/
theorem expiry_le_five (t : Term) (e : Date) (h : t.expiry = some e) :
    e ≤ t.filing.addMonths 300 := by
  rw [expiry_eq_medicinal] at h
  have := SPC.spcExpiry_le_five _ e h
  rw [toMedicinal_paed] at this
  exact this

/-- Art. 13(1): the certificate expires after the patent. -/
theorem patent_lt_expiry (t : Term) (e : Date) (h : t.expiry = some e) : t.patentExpiry < e := by
  unfold Term.expiry at h
  split at h
  · cases h; assumption
  · cases h

/-- Helper for Art. 13: day number of the earlier of two dates. -/
theorem earlier_toDays (a b : Date) : (Date.earlier a b).toDays = min a.toDays b.toDays := by
  unfold Date.earlier
  split
  · rename_i h
    have : a.toDays ≤ b.toDays := h
    omega
  · rename_i h
    have : ¬ a.toDays ≤ b.toDays := h
    omega

/-- Art. 13(1) and (3): a later effective first authorisation never brings the end date
    forward, so disregarding a provisional authorisation can only lengthen the certificate. -/
theorem endDate_mono (filing : Date) {f₁ f₂ : FirstAuth} (h1 : f₁.effective.Valid)
    (h2 : f₂.effective.Valid) (h : f₁.effective ≤ f₂.effective) :
    (Term.mk filing f₁).endDate ≤ (Term.mk filing f₂).endDate := by
  have hm := Date.addMonths_mono h1 h2 h 180
  have hm' : (f₁.effective.addMonths 180).toDays ≤ (f₂.effective.addMonths 180).toDays := hm
  show (Term.mk filing f₁).endDate.toDays ≤ (Term.mk filing f₂).endDate.toDays
  simp only [Term.endDate, earlier_toDays]
  omega

/-! ## Protection (Arts. 4 and 5) -/

/-- Art. 4: a use of a product. -/
structure Use where
  /-- The product used. -/
  product : Product
  /-- Used as a plant protection product. -/
  asPlantProtection : Bool
  /-- Date on which that use was authorised, if it was. -/
  authorisedOn : Option Date
  /-- Within the limits of the protection conferred by the basic patent. -/
  withinPatent : Bool
  deriving Repr

/-- Art. 4: the certificate covers the authorised product and uses as a plant protection
    product authorised before its expiry, within the limits of the basic patent. -/
def covers (certProduct : Product) (expiry : Date) (u : Use) : Bool :=
  u.withinPatent && certProduct.same u.product && u.asPlantProtection &&
    (match u.authorisedOn with
     | some d => decide (d ≤ expiry)
     | none => false)

/-- Art. 5: the certificate confers the rights of the patent, subject to Art. 4; an act infringes
    it if it is covered and would infringe the patent. -/
def infringes (certProduct : Product) (expiry : Date) (u : Use) (patentInfringed : Bool) : Bool :=
  covers certProduct expiry u && patentInfringed

/-- Art. 4: the certificate never reaches beyond the basic patent. -/
theorem covers_within_patent (p : Product) (e : Date) (u : Use) (h : covers p e u = true) :
    u.withinPatent = true := by
  simp only [covers, Bool.and_eq_true] at h
  exact h.1.1.1

/-- Art. 5: same limitations as the patent; no infringement of the certificate without one of
    the patent. -/
theorem infringes_needs_patent (p : Product) (e : Date) (u : Use) :
    infringes p e u false = false := by
  simp [infringes]

/-- Art. 4: a use other than as a plant protection product is not covered. -/
theorem other_use_not_covered (p : Product) (e : Date) (u : Use) (h : u.asPlantProtection = false) :
    covers p e u = false := by
  simp [covers, h]

/-! ## Lapse (Art. 14), invalidity (Art. 15), publication (Art. 16) -/

/-- Art. 14(b) to (d) and Art. 12: events after the grant. -/
structure Events where
  /-- Art. 14(b): date of surrender, if any. -/
  surrendered : Option Date := none
  /-- Art. 12: the Member State requires annual fees. -/
  annualFees : Bool := true
  /-- Art. 14(c): date from which an annual fee is unpaid, if any. -/
  feeDefault : Option Date := none
  /-- Art. 14(d): periods `[from, to)` during which the product may not be marketed after
      withdrawal of the authorisations. -/
  offMarket : List (Date × Date) := []
  deriving Repr

/-- Helper for Art. 14: an optional event happened on or before `d`. -/
def happenedBy (o : Option Date) (d : Date) : Bool :=
  match o with
  | some x => decide (x ≤ d)
  | none => false

/-- Art. 14(d): the product may not be marketed on `d`. -/
def offMarketOn (ev : Events) (d : Date) : Bool :=
  ev.offMarket.any fun p => decide (p.1 ≤ d) && decide (d < p.2)

/-- Art. 14: grounds of lapse. -/
inductive LapseGround where
  /-- Art. 14(a): end of the period of Art. 13. -/
  | endOfTerm
  /-- Art. 14(b): surrender. -/
  | surrender
  /-- Art. 14(c): annual fee not paid in time. -/
  | unpaidFee
  /-- Art. 14(d): withdrawal of the authorisations, "if and as long as". -/
  | marketingBarred
  deriving DecidableEq, Repr

/-- Art. 14: the ground of lapse applying on `d` to a certificate expiring on `e`, if any. -/
def lapseGround (e : Date) (ev : Events) (d : Date) : Option LapseGround :=
  if e < d then some .endOfTerm
  else if happenedBy ev.surrendered d then some .surrender
  else if ev.annualFees && happenedBy ev.feeDefault d then some .unpaidFee
  else if offMarketOn ev d then some .marketingBarred
  else none

/-- Art. 14(d) is suspensive ("if and as long as"); the other grounds are final. -/
def LapseGround.final : LapseGround → Bool
  | .marketingBarred => false
  | _ => true

/-- Art. 16: lapse is published under Art. 14(b), (c) and (d), not at the end of the term. -/
def LapseGround.published : LapseGround → Bool
  | .endOfTerm => false
  | _ => true

/-- Arts. 13 and 14: the certificate is in force on `d`: after the patent expiry, up to its own
    expiry, and not lapsed. -/
def inForceOn (t : Term) (ev : Events) (d : Date) : Bool :=
  match t.expiry with
  | none => false
  | some e => decide (t.patentExpiry < d) && (lapseGround e ev d).isNone

/-- Art. 13(1): the certificate is never in force while the patent runs. -/
theorem not_in_force_before (t : Term) (ev : Events) (d : Date) (h : d ≤ t.patentExpiry) :
    inForceOn t ev d = false := by
  unfold inForceOn
  split
  · rfl
  · have : ¬ (t.patentExpiry < d) := fun h2 => by
      have a : d.toDays ≤ t.patentExpiry.toDays := h
      have b : t.patentExpiry.toDays < d.toDays := h2
      omega
    simp [this]

/-- Arts. 13 and 14(a): a certificate in force on `d` is within fifteen years of the first
    authorisation in the Community. -/
theorem in_force_le_fifteen (t : Term) (ev : Events) (d : Date) (h : inForceOn t ev d = true) :
    d ≤ t.firstAuth.effective.addMonths 180 := by
  unfold inForceOn at h
  split at h
  · cases h
  · rename_i e he
    have hb := expiry_le_fifteen t e he
    have hb' : e.toDays ≤ (t.firstAuth.effective.addMonths 180).toDays := hb
    simp only [Bool.and_eq_true, Option.isNone_iff_eq_none] at h
    have hl := h.2
    unfold lapseGround at hl
    split at hl
    · cases hl
    · rename_i hn
      have : ¬ e.toDays < d.toDays := hn
      show d.toDays ≤ _
      omega

/-- Art. 14(b): a surrendered certificate is never again in force. -/
theorem surrender_final (t : Term) (ev : Events) (s d : Date) (hs : ev.surrendered = some s)
    (h : s ≤ d) : inForceOn t ev d = false := by
  unfold inForceOn
  split
  · rfl
  · unfold lapseGround
    have : happenedBy ev.surrendered d = true := by simp [happenedBy, hs, h]
    split <;> simp_all

/-- Art. 14(c) with Art. 12: without annual fees, a fee default is irrelevant. -/
theorem no_fees_no_lapse (e : Date) (ev : Events) (d : Date) (h : ev.annualFees = false) :
    lapseGround e ev d ≠ some .unpaidFee := by
  unfold lapseGround
  split
  · simp
  · split
    · simp
    · simp only [h, Bool.false_and]
      split <;> simp_all

/-- Art. 15(1): the facts relevant to invalidity. -/
structure InvalidityFacts where
  /-- Art. 15(1)(a): granted contrary to Art. 3. -/
  contraryToArt3 : Bool := false
  /-- Art. 15(1)(b): the basic patent lapsed before its lawful term. -/
  patentLapsedEarly : Bool := false
  /-- Art. 15(1)(c): the patent is revoked or limited so that the product is no longer
      protected, or such grounds exist after its expiry. -/
  patentRevokedOrLimited : Bool := false
  deriving Repr

/-- Art. 15(1): the certificate is invalid on any of the three grounds. -/
def invalid (f : InvalidityFacts) : Bool :=
  f.contraryToArt3 || f.patentLapsedEarly || f.patentRevokedOrLimited

/-- Arts. 10(5) and 15(1)(a): a certificate granted without checking Art. 3(1)(c) and (d) that
    fails Art. 3 is invalid. -/
theorem unverified_grant_invalid (hol : List Date) (a : Application) (e : Examination)
    (hg : decision hol a e = .grant) (h3 : art3 a = false) :
    e.verifiesCD = false ∧ invalid { contraryToArt3 := !art3 a } = true := by
  refine ⟨grant_without_art3 hol a e hg h3, ?_⟩
  simp [invalid, h3]

/-! ## Appeals (Art. 17) and procedure (Art. 18) -/

/-- Art. 17(2), as applied in C-492/16: an appeal to rectify the duration lies where the date of
    the first authorisation in the Community was incorrect, while the certificate has not
    expired. -/
def rectificationAvailable (dateIncorrect : Bool) (expiry asOf : Date) : Bool :=
  dateIncorrect && decide (asOf ≤ expiry)

/-- Art. 17(2): the rectified term recomputes the expiry from the correct date. -/
def rectify (t : Term) (correct : FirstAuth) : Term := { t with firstAuth := correct }

/-- Art. 17(2) with Art. 13: the rectified expiry is the one the correct date gives. -/
theorem rectify_expiry (t : Term) (f : FirstAuth) :
    (rectify t f).expiry = (Term.mk t.filing f).expiry := rfl

/-- Art. 18(2): the procedure for opposition to the grant of a certificate is excluded. -/
def oppositionAvailable : Bool := false

/-! ## Transitional provisions and entry into force (Arts. 19 to 21) -/

/-- Publication in the Official Journal, OJ L 198, 8.8.1996 (Art. 21). -/
def published : Date := ⟨1996, 8, 8⟩

/-- Art. 21: entry into force six months after publication. -/
def entryIntoForce : Date := published.addMonths 6

/-- Art. 21: the Regulation entered into force on 8 February 1997. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨1997, 2, 8⟩ := rfl

/-- Art. 20(1): Member States whose law did not provide for the patentability of plant
    protection products on 1 January 1990 apply the Regulation from 2 January 1998. -/
def applicationStart (noPatentability1990 : Bool) : Date :=
  if noPatentability1990 then ⟨1998, 1, 2⟩ else entryIntoForce

/-- Art. 19(2): transitional applications within six months of entry into force. -/
def transitionalDeadline : Date := entryIntoForce.addMonths 6

/-- Art. 19(2): the transitional deadline was 8 August 1997. -/
theorem transitionalDeadline_eq : transitionalDeadline = ⟨1997, 8, 8⟩ := rfl

/-- Art. 19(1) and (2), Art. 20(1): a transitional certificate for a product with a valid basic
    patent on the date of entry into force, first authorised in the Community after
    1 January 1985, applied for within six months; not in the Member States of Art. 20(1). -/
def transitionalEligible (patentValidAtEntry : Bool) (firstAuth application : Date)
    (noPatentability1990 : Bool) : Bool :=
  patentValidAtEntry && decide ((⟨1985, 1, 1⟩ : Date) < firstAuth) &&
    decide (application ≤ transitionalDeadline) && !noPatentability1990

/-- Art. 20(1): Art. 19 does not apply in the Member States without patentability in 1990. -/
theorem art19_excluded (p : Bool) (f a : Date) : transitionalEligible p f a true = false := by
  simp [transitionalEligible]

/-- Art. 19a: acceding Member States modelled (points (f), (k), (m)). -/
inductive AccessionState where
  /-- Art. 19a(f). -/
  | HU
  /-- Art. 19a(k). -/
  | BG
  /-- Art. 19a(m). -/
  | HR
  deriving DecidableEq, Repr

/-- Art. 19a: date of accession (assumption: 1 May 2004, 1 January 2007, 1 July 2013). -/
def accession : AccessionState → Date
  | .HU => ⟨2004, 5, 1⟩
  | .BG => ⟨2007, 1, 1⟩
  | .HR => ⟨2013, 7, 1⟩

/-- Art. 19a(f), (k), (m): the first authorisation must be after this date. -/
def authCutoff : AccessionState → Date
  | .HU => ⟨2000, 1, 1⟩
  | .BG => ⟨2000, 1, 1⟩
  | .HR => ⟨2003, 1, 1⟩

/-- Art. 19a(f), (k), (m): certificate for a product with a valid basic patent first authorised
    after the cut-off date, applied for within six months of accession. -/
def accessionEligible (s : AccessionState) (patentValid : Bool) (firstAuth application : Date) :
    Bool :=
  patentValid && decide (authCutoff s < firstAuth) &&
    decide (application ≤ (accession s).addMonths 6)

/-- Art. 19a(m): Croatian applications were possible until 1 January 2014. -/
theorem croatia_deadline : (accession .HR).addMonths 6 = ⟨2014, 1, 1⟩ := rfl

/-- Non-vacuity: a realistic certificate exists; with more than ten years between filing and
    authorisation, the five-year cap of Art. 13(2) applies. -/
theorem witness :
    let t : Term := { filing := ⟨2010, 3, 15⟩, firstAuth := { date := ⟨2020, 6, 1⟩ } }
    t.expiry = some ⟨2035, 3, 15⟩ := by
  decide

end EuLaw.IP.PlantProtectionSPC
