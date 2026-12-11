import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.SeaPassengers

/-!
# Regulation (EEC) No 4055/86: freedom to provide maritime transport services

Source: Council Regulation (EEC) No 4055/86 of 22 December 1986 applying the principle of freedom
to provide services to maritime transport between Member States and between Member States and
third countries, OJ L 378, 31.12.1986, p. 1, ELI <http://data.europa.eu/eli/reg/1986/4055/oj>,
CELEX 31986R4055.

Version used: the consolidated version 01986R4055-19901217 retrieved from CELLAR, the latest one.
It includes the only amending act recorded by CELLAR, Council Regulation (EEC) No 3573/90 of
4 December 1990 (German unification), which added the second subparagraph of Art. 4(1) on the
agreements of the former German Democratic Republic. No later amending act is recorded.

Maritime cabotage (carriage within one Member State) is outside this Regulation (Art. 1(4)
requires two different States); it is governed by Regulation (EEC) No 3577/92.

## Checked figures and rules

* Art. 1(1): nationals of Member States established in a Member State other than that of the
  person for whom the services are intended.
* Art. 1(2): nationals of Member States established outside the Community, and shipping companies
  established outside the Community controlled by nationals of a Member State, if their vessels
  are registered in *that* Member State in accordance with its legislation.
* Art. 1(3): Articles 55 to 58 and 62 of the (EEC) Treaty apply; in particular Art. 58 EEC
  assimilates companies formed under the law of a Member State to nationals.
* Art. 1(4): intra-Community shipping (any port of a Member State to any port or off-shore
  installation of another Member State) and third-country traffic (ports of a Member State to
  ports or off-shore installations of a third country), normally provided for remuneration.
* Art. 2: unilateral national restrictions existing before 1 July 1986 phased out at the latest
  by 31 December 1989 (between Member States, Member State flag), 31 December 1991 (Member State
  to third country, Member State flag) and 1 January 1993 (other vessels).
* Art. 3: cargo-sharing in existing bilateral agreements with third countries phased out or
  adjusted under Art. 4.
* Art. 4: Liner Code trades comply with the Code and Regulation (EEC) No 954/79 (para. 1(a));
  other trades adjusted before 1 January 1993 to give fair, free and non-discriminatory access to
  all Community nationals (para. 1(b)); former GDR agreements not later than 1 January 1995;
  immediate notification (para. 2); progress reports every six months, then every year
  (para. 3); difficulties referred to the Council (para. 4).
* Art. 5: cargo-sharing in future agreements prohibited, save exceptional circumstances where
  Community liner shipping companies would otherwise have no effective opportunity to ply for
  trade, then permitted under Art. 6; bulk trades go to the Council under Regulation 4058/86.
* Art. 6: information, Council decision by qualified majority, national action if the Council
  has not decided within six months, fair access and notification.
* Art. 7: the Council may extend the Regulation to third-country nationals established in the
  Community.
* Art. 8: temporary pursuit in the host State under the same conditions as its own
  nationals.
* Art. 9: remaining restrictions applied without distinction on grounds of nationality or
  residence.
* Art. 10: consultation of the Commission before implementing measures, and communication.
* Art. 11: review before 1 January 1995.
* Art. 12: entry into force on the day following publication (31 December 1986), so
  1 January 1987.

## Units

States are coded by `Nat`; fees in euro cents; dates are `EuLaw.Time.Date`.

## Assumptions

1. Art. 1(1): "nationals" include companies assimilated to nationals by Art. 58 EEC, applied by
   Art. 1(3); the Member State of nationality is an input. A recipient established in a third
   country is "other than" the provider's Member State, so the condition is met.
2. Art. 1(2): the registration proviso ("their vessels") qualifies both limbs; "that Member
   State" is the State of nationality (first limb) or of the controlling nationals (second
   limb); it is checked on the register of the vessel used for the service.
3. Art. 1(4): "between" is direction-neutral; the Member State end must be a port, the other end
   may be a port or an off-shore installation (so installation to installation is out).
4. Art. 2: each date is the last day on which the old restriction may still apply; the flag is
   that of the vessels which the reservation excludes. The one-day difference with the
   first-prohibited-day reading only matters for 1 January 1993 and is long spent.
5. Arts. 3 and 4: "existing" agreements are those concluded before entry into force
   (1 January 1987); later agreements fall under Art. 5. "Before 1 January 1993" makes
   31 December 1992 the last day without adjustment; "not later than 1 January 1995" makes
   1 January 1995 the last day for the GDR agreements (the asymmetry is in the text).
6. Art. 5(1): the exception is available only in liner trades (it refers to liner shipping
   companies); for bulk trades Art. 5(2) leaves action to the Council.
7. Art. 6(3): the six months end on the same date six months later (`Date.addMonths`); national
   action is possible from the next day and only "for the time being": it ends when the Council
   decides, even late.
8. Art. 7: the Council extension is a parameter; this module records no such act. Where
   extended, the Art. 1(1) cross-border condition applies to the extended persons too.
9. Art. 8: "the same conditions" means no stricter ones: the fee may not exceed, and every
   requirement must also be imposed on, the host State's own nationals. Art. 9: a restriction
   complies when its effect does not depend on nationality or residence.
10. Art. 11: "before 1 January 1995" makes 31 December 1994 the last day.

Case law of the Court of Justice on this Regulation is not modelled.
-/

namespace EuLaw.Transport.MaritimeServices

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce EntryIntoForceRule)

/-! ## Art. 1(4): the services covered -/

/-- A State, Member State or third country, identified by a code (Art. 1(4)). -/
inductive Country where
  | member (code : Nat)
  | third (code : Nat)
  deriving DecidableEq, Repr

/-- Art. 1(4): the location of a State, reusing `SeaPassengers.Location`. -/
def Country.location : Country → SeaPassengers.Location
  | .member _ => .memberState
  | .third _ => .thirdCountry

/-- Art. 1(4): one end of a carriage, a port or an off-shore installation of a State. -/
structure Place where
  /-- The State of the port or installation. -/
  country : Country
  /-- An off-shore installation rather than a port. -/
  offshore : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(4): a carriage of passengers or goods. -/
structure Carriage where
  /-- Where it starts. -/
  origin : Place
  /-- Where it ends. -/
  destination : Place
  /-- Carriage by sea. -/
  bySea : Bool := true
  /-- Art. 1(4): normally provided for remuneration. -/
  remunerated : Bool := true
  deriving DecidableEq, Repr

/-- Art. 1(4): the two kinds of trade. -/
inductive Trade where
  /-- Art. 1(4)(a): intra-Community shipping services. -/
  | intraCommunity
  /-- Art. 1(4)(b): third-country traffic. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Helper for Art. 1(4): the trade when `a` is the Member State port end. -/
def oneWay (a b : Place) : Option Trade :=
  match a.country, a.offshore, b.country with
  | .member m, false, .member n => if m = n then none else some .intraCommunity
  | .member _, false, .third _ => some .thirdCountry
  | _, _, _ => none

/-- Art. 1(4): the trade of a carriage, if it is a maritime transport service of the
Regulation (assumption 3: either end may be the Member State port). -/
def classify (c : Carriage) : Option Trade :=
  if c.bySea && c.remunerated then
    match oneWay c.origin c.destination with
    | some t => some t
    | none => oneWay c.destination c.origin
  else none

/-- Art. 1(4): the same carriage in the opposite direction. -/
def Carriage.reverse (c : Carriage) : Carriage :=
  { c with origin := c.destination, destination := c.origin }

/-! ## Art. 1(1) to (3) and Art. 7: the beneficiaries -/

/-- Art. 1(1) and (2): a provider of maritime transport services. -/
structure Provider where
  /-- Member State of which the provider is a national (for a company, under Art. 1(3) and
  Art. 58 EEC); `none` for a third-country national. -/
  nationality : Option Nat
  /-- The State where the provider is established. -/
  establishment : Country
  /-- Art. 1(2): a shipping company. -/
  shippingCompany : Bool := false
  /-- Art. 1(2): the Member State whose nationals control the company, if any. -/
  controlledBy : Option Nat := none
  deriving DecidableEq, Repr

/-- Art. 1(1): a national of a Member State established in a Member State other than that of
the person for whom the service is intended (`recipient`, the recipient's State). -/
def art1_1 (p : Provider) (recipient : Country) : Bool :=
  match p.nationality, p.establishment with
  | some _, .member e => recipient != .member e
  | _, _ => false

/-- Art. 1(2): established outside the Community, a national of a Member State or a shipping
company controlled by its nationals, the vessel being registered in that Member State. -/
def art1_2 (p : Provider) (registry : Country) : Bool :=
  match p.establishment with
  | .member _ => false
  | .third _ =>
    (match p.nationality with
      | some m => registry == .member m
      | none => false) ||
    (p.shippingCompany &&
      match p.controlledBy with
      | some m => registry == .member m
      | none => false)

/-- Art. 7: a third-country national established in a Member State, covered only if the Council
has extended the Regulation (`extended`) and on the Art. 1(1) cross-border condition
(assumption 8). -/
def art7 (extended : Bool) (p : Provider) (recipient : Country) : Bool :=
  extended &&
    match p.nationality, p.establishment with
    | none, .member e => recipient != .member e
    | _, _ => false

/-- Arts. 1(1), 1(2) and 7: the provider benefits from the Regulation. -/
def beneficiary (p : Provider) (recipient registry : Country) (extended : Bool := false) : Bool :=
  art1_1 p recipient || art1_2 p registry || art7 extended p recipient

/-- Arts. 1 and 7: a service covered by the Regulation and provided by a beneficiary. -/
def freedomApplies (p : Provider) (c : Carriage) (recipient registry : Country)
    (extended : Bool := false) : Bool :=
  (classify c).isSome && beneficiary p recipient registry extended

/-! ## Art. 2: unilateral national restrictions -/

/-- Art. 2: the flag of the vessels excluded by the reservation. -/
inductive Flag where
  /-- A vessel flying the flag of a Member State. -/
  | memberState
  /-- Any other vessel. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2: a unilateral national restriction reserving goods for the national flag. -/
structure Restriction where
  /-- When the restriction came into existence. -/
  introduced : Date
  /-- The trade affected. -/
  trade : Trade
  /-- The flag of the excluded vessels. -/
  flag : Flag
  deriving DecidableEq, Repr

/-- Art. 2: only restrictions in existence before 1 July 1986 are covered by the derogation. -/
def art2Cutoff : Date := ⟨1986, 7, 1⟩

/-- Art. 2: the phase-out dates (assumption 4: the last day of application). -/
def art2Deadline : Trade → Flag → Date
  | .intraCommunity, .memberState => ⟨1989, 12, 31⟩
  | .thirdCountry, .memberState => ⟨1991, 12, 31⟩
  | _, .other => ⟨1993, 1, 1⟩

/-- Art. 2: the restriction may still be applied on day `d` under the derogation. -/
def art2Permitted (r : Restriction) (d : Date) : Bool :=
  decide (r.introduced < art2Cutoff) && decide (d ≤ art2Deadline r.trade r.flag)

/-! ## Arts. 3 and 4: existing bilateral agreements -/

/-- Art. 4(1)(b): the access to the cargo shares given by an agreement. -/
inductive Access where
  /-- Reserved to the contracting Member State's own nationals or flag. -/
  | ownNationalsOnly
  /-- Fair, free and non-discriminatory access by all Community nationals (Art. 1). -/
  | allCommunityNationals
  deriving DecidableEq, Repr

/-- Arts. 3 and 4: a bilateral agreement of a Member State with a third country. -/
structure Agreement where
  /-- Date of conclusion. -/
  concluded : Date
  /-- Art. 4(1), second subparagraph: concluded by the former German Democratic Republic. -/
  gdr : Bool := false
  /-- It contains a cargo-sharing arrangement. -/
  cargoSharing : Bool
  /-- Art. 3: the arrangement has been phased out. -/
  phasedOut : Bool := false
  /-- Art. 4(1)(a): the trade is governed by the UN Code of Conduct for Liner Conferences. -/
  codeTrade : Bool
  /-- Art. 4(1)(a): it complies with the Code and Regulation (EEC) No 954/79. -/
  compliesWithCode : Bool := false
  /-- Art. 4(1)(b): the access it gives. -/
  access : Access
  deriving DecidableEq, Repr

/-- Art. 12: publication in the Official Journal, 31 December 1986. -/
def published : Date := ⟨1986, 12, 31⟩

/-- Art. 12: entry into force on the day following publication. -/
def inForce : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 3 (assumption 5): an agreement existing at entry into force. -/
def Agreement.existing (a : Agreement) : Bool := decide (a.concluded < inForce)

/-- Art. 4(1): the last day on which a non-Code agreement may remain unadjusted
(assumption 5). -/
def lastUnadjustedDay (gdr : Bool) : Date :=
  if gdr then ⟨1995, 1, 1⟩ else ⟨1992, 12, 31⟩

/-- Arts. 3 and 4(1): an existing agreement is in conformity on day `d`. -/
def art4Conform (a : Agreement) (d : Date) : Bool :=
  !a.cargoSharing || a.phasedOut ||
    if a.codeTrade then a.compliesWithCode
    else a.access == .allCommunityNationals || decide (d ≤ lastUnadjustedDay a.gdr)

/-- Arts. 3 to 5: an agreement with a third country is lawful on day `d`: an existing one under
Art. 4, a future one only without cargo sharing or where Art. 5 permits it (`art5Permitted`, see
`newCargoSharingPermitted`). -/
def agreementLawful (a : Agreement) (art5Permitted : Bool) (d : Date) : Bool :=
  if a.existing then art4Conform a d else !a.cargoSharing || art5Permitted

/-- Art. 4(3): the interval in months until the next progress report, six months initially
and a year subsequently. -/
def reportInterval (initialPhase : Bool) : Nat := if initialPhase then 6 else 12

/-- Art. 4(3): the next progress report after one made on `last`. -/
def nextReport (last : Date) (initialPhase : Bool) : Date :=
  last.addMonths (reportInterval initialPhase)

/-- Art. 4(4): the Council takes appropriate action where an agreement is incompatible with
Art. 4(1)(b) and the Member State so asks. -/
def councilActionArt4 (incompatible memberStateAsks : Bool) : Bool :=
  incompatible && memberStateAsks

/-- Art. 4(2) and Art. 6(5): national action is lawful only if notified immediately to the
Member States and the Commission (consultation under Decision 77/587/EEC). -/
def notifiedAction (notifiedImmediately : Bool) : Bool := notifiedImmediately

/-! ## Arts. 5 and 6: future agreements -/

/-- Art. 6: the procedure started by a Member State's information. -/
structure Art6Procedure where
  /-- Art. 6(1): the date the Member State informed the others and the Commission. -/
  informed : Date
  /-- Art. 6(2): the date of the Council decision, if any. -/
  councilDecision : Option Date := none
  /-- Art. 6(2): the Council decision provides for cargo-sharing arrangements. -/
  councilAllowsCargoSharing : Bool := false
  deriving DecidableEq, Repr

/-- Art. 6(3): the end of the six months for the Council (assumption 7). -/
def councilPeriodEnd (informed : Date) : Date := informed.addMonths 6

/-- Art. 6(3): the Member State may take national action on day `d`. -/
def nationalActionAllowed (p : Art6Procedure) (d : Date) : Bool :=
  decide (councilPeriodEnd p.informed < d) &&
    match p.councilDecision with
    | none => true
    | some c => decide (councilPeriodEnd p.informed < c) && decide (d < c)

/-- Art. 5(1) with Art. 6: a cargo-sharing arrangement in a future agreement is permitted on
day `d`. `liner` is a liner trade (assumption 6); `exceptional` means Community liner companies
would otherwise have no effective opportunity to ply for trade. The national route needs fair
access (Art. 6(4)) and notification (Art. 6(5)). -/
def newCargoSharingPermitted (liner exceptional : Bool) (p : Art6Procedure) (fairAccess notified : Bool)
    (d : Date) : Bool :=
  liner && exceptional &&
    ((match p.councilDecision with
      | some c => decide (c ≤ d) && p.councilAllowsCargoSharing
      | none => false) ||
     (nationalActionAllowed p d && fairAccess && notifiedAction notified))

/-! ## Arts. 8 and 9: non-discrimination -/

/-- Art. 8: a requirement a host State may impose on providers of maritime services. -/
inductive Requirement where
  | registration
  | licence
  | localRepresentative
  | deposit
  | residence
  | nationalFlag
  deriving DecidableEq, Repr

/-- Art. 8: the conditions a host State imposes. -/
structure Conditions where
  /-- Fees, in euro cents. -/
  feeCents : Nat
  /-- The requirements. -/
  requirements : List Requirement
  deriving DecidableEq, Repr

/-- Art. 8 (assumption 9): the conditions imposed on the provider are no stricter than those
the host State imposes on its own nationals. -/
def art8Compliant (imposed own : Conditions) : Bool :=
  decide (imposed.feeCents ≤ own.feeCents) && imposed.requirements.all (· ∈ own.requirements)

/-- Art. 8: the right applies to a beneficiary pursuing the activity temporarily; permanent
presence falls under the Treaty rules on establishment. -/
def art8Applies (isBeneficiary temporary : Bool) : Bool := isBeneficiary && temporary

/-- Art. 9: the profile of a provider within Art. 1(1) and (2). -/
structure Profile where
  /-- Member State of nationality. -/
  nationality : Option Nat
  /-- State of residence or establishment. -/
  residence : Country
  /-- The flag of the vessel used. -/
  vesselFlag : Country
  deriving DecidableEq, Repr

/-- Art. 9 (assumption 9): a remaining restriction is applied without distinction on grounds
of nationality or residence: it may depend on the vessel, not on who provides the service. -/
def Art9Compliant (r : Profile → Conditions) : Prop :=
  ∀ p q : Profile, p.vesselFlag = q.vesselFlag → r p = r q

/-- Art. 9: a check of the same property on a finite list of profiles. -/
def art9Check (r : Profile → Conditions) (ps : List Profile) : Bool :=
  ps.all fun p => ps.all fun q => p.vesselFlag != q.vesselFlag || r p == r q

/-! ## Arts. 10 to 12: implementation, review, entry into force -/

/-- Art. 10: implementing measures need prior consultation of the Commission and must be
communicated to it. -/
def art10Compliant (consultedBefore communicated : Bool) : Bool := consultedBefore && communicated

/-- Art. 11: the review by the Council was due before 1 January 1995 (assumption 10). -/
def reviewDue : Date := ⟨1994, 12, 31⟩

/-- Reference date of this module, 11 December 2026 (used for Arts. 2, 4 and 11). -/
def today : Date := ⟨2026, 12, 11⟩

/-! ## Theorems -/

/-- Art. 12: in force on 1 January 1987. -/
theorem inForce_eq : inForce = ⟨1987, 1, 1⟩ := by decide

/-- Art. 1(4): every covered carriage has a Member State end (`Country.location`). -/
theorem classify_has_member_port (c : Carriage) (h : classify c ≠ none) :
    c.origin.country.location = .memberState ∨ c.destination.country.location = .memberState := by
  revert h
  cases ho : c.origin.country <;> cases hd : c.destination.country <;>
    simp [classify, oneWay, ho, hd, Country.location]

/-- Art. 5: the Art. 4 transition never helps a future agreement with cargo sharing. -/
theorem future_agreement_needs_art5 (a : Agreement) (h : a.existing = false)
    (hc : a.cargoSharing = true) (d : Date) : agreementLawful a false d = false := by
  simp [agreementLawful, h, hc]

/-- Art. 1(4): carriage within one Member State (cabotage) is not covered. -/
theorem cabotage_not_covered (c : Carriage) (m : Nat) (h1 : c.origin.country = .member m)
    (h2 : c.destination.country = .member m) : classify c = none := by
  cases ho : c.origin.offshore <;> cases hd : c.destination.offshore <;>
    simp [classify, oneWay, h1, h2, ho, hd]

/-- Art. 1(4): carriage between third countries is not covered. -/
theorem third_to_third_not_covered (c : Carriage) (a b : Nat) (h1 : c.origin.country = .third a)
    (h2 : c.destination.country = .third b) : classify c = none := by
  simp [classify, oneWay, h1, h2]

/-- Art. 1(4), counterexample: installation to installation is not covered, even between two
Member States (assumption 3). -/
theorem offshore_to_offshore_not_covered (c : Carriage) (h1 : c.origin.offshore = true)
    (h2 : c.destination.offshore = true) : classify c = none := by
  cases ho : c.origin.country <;> cases hd : c.destination.country <;>
    simp [classify, oneWay, h1, h2, ho, hd]

/-- Art. 1(4): a carriage not normally provided for remuneration is not covered. -/
theorem unremunerated_not_covered (c : Carriage) (h : c.remunerated = false) :
    classify c = none := by
  simp [classify, h]

/-- Art. 1(4): a port of one Member State to a port of another is intra-Community shipping. -/
theorem intra_of_ports (c : Carriage) (m n : Nat) (hmn : m ≠ n) (h1 : c.origin = ⟨.member m, false⟩)
    (h2 : c.destination = ⟨.member n, false⟩) (hs : c.bySea = true) (hr : c.remunerated = true) :
    classify c = some .intraCommunity := by
  simp [classify, oneWay, h1, h2, hs, hr, hmn]

/-- Art. 1(1): the vessel register plays no role for providers established in the Community. -/
theorem art1_1_flag_independent (p : Provider) (recipient : Country) (h : art1_1 p recipient = true)
    (registry : Country) (extended : Bool) : beneficiary p recipient registry extended = true := by
  simp [beneficiary, h]

/-- Art. 1(1): the conditions spelled out. -/
theorem art1_1_iff (p : Provider) (recipient : Country) :
    art1_1 p recipient = true ↔
      ∃ m e, p.nationality = some m ∧ p.establishment = .member e ∧ recipient ≠ .member e := by
  unfold art1_1
  cases hn : p.nationality <;> cases he : p.establishment <;> simp

/-- Art. 1(1), counterexample: a provider established in the recipient's own Member State is not
a beneficiary under Art. 1(1). -/
theorem art1_1_same_state (p : Provider) (e : Nat) (h : p.establishment = .member e) :
    art1_1 p (.member e) = false := by
  unfold art1_1
  cases p.nationality <;> simp [h]

/-- Art. 1(2): the vessel must be registered in the Member State of nationality or of the
controlling nationals. -/
theorem art1_2_registry (p : Provider) (registry : Country) (h : art1_2 p registry = true) :
    ∃ m, registry = .member m ∧ (p.nationality = some m ∨ p.controlledBy = some m) := by
  unfold art1_2 at h
  cases he : p.establishment <;> simp [he] at h
  cases hn : p.nationality <;> cases hc : p.controlledBy <;> simp [hn, hc] at h
  · exact ⟨_, h.2, Or.inr rfl⟩
  · exact ⟨_, h, Or.inl rfl⟩
  · rcases h with h | h
    · exact ⟨_, h, Or.inl rfl⟩
    · exact ⟨_, h.2, Or.inr rfl⟩

/-- Art. 1(2), counterexample: a national established outside the Community whose vessel is
registered in another Member State is not covered. -/
theorem art1_2_wrong_registry :
    art1_2 { nationality := some 1, establishment := .third 99 } (.member 2) = false := by decide

/-- Art. 7: without a Council extension, a third-country national is never a beneficiary. -/
theorem third_country_national_excluded (p : Provider) (h : p.nationality = none)
    (hc : p.controlledBy = none) (recipient registry : Country) :
    beneficiary p recipient registry false = false := by
  simp [beneficiary, art1_1, art1_2, art7, h, hc]
  cases p.establishment <;> simp

/-- Art. 7: the extension only adds beneficiaries. -/
theorem beneficiary_mono_extension (p : Provider) (recipient registry : Country)
    (h : beneficiary p recipient registry false = true) :
    beneficiary p recipient registry true = true := by
  simp [beneficiary, art7] at h ⊢
  rcases h with h | h
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr h)

/-- Arts. 1 and 7, non-vacuity: a German shipowner established in Germany carrying goods for a
Dutch shipper from Rotterdam to Hamburg enjoys the freedom. -/
theorem nonvacuity :
    freedomApplies { nationality := some 276, establishment := .member 276 }
      { origin := ⟨.member 528, false⟩, destination := ⟨.member 276, false⟩ }
      (.member 528) (.member 276) = true := by decide

/-- Art. 2: the phase-out dates are in order. -/
theorem art2_deadlines_ordered :
    art2Deadline .intraCommunity .memberState < art2Deadline .thirdCountry .memberState ∧
      art2Deadline .thirdCountry .memberState < art2Deadline .intraCommunity .other ∧
      art2Deadline .intraCommunity .other = art2Deadline .thirdCountry .other := by decide

/-- Helper for Art. 2: every phase-out date is at the latest 1 January 1993. -/
theorem art2Deadline_le (t : Trade) (f : Flag) :
    (art2Deadline t f).toDays ≤ (⟨1993, 1, 1⟩ : Date).toDays := by
  cases t <;> cases f <;> decide

/-- Art. 2: a restriction introduced on or after 1 July 1986 is never covered. -/
theorem art2_new_restriction (r : Restriction) (h : art2Cutoff ≤ r.introduced) (d : Date) :
    art2Permitted r d = false := by
  have : ¬ r.introduced < art2Cutoff := fun hc => by
    have h1 : r.introduced.toDays < art2Cutoff.toDays := hc
    have h2 : art2Cutoff.toDays ≤ r.introduced.toDays := h
    omega
  simp [art2Permitted, this]

/-- Art. 2: from 2 January 1993 no unilateral restriction may be applied. -/
theorem art2_spent (r : Restriction) (d : Date) (h : (⟨1993, 1, 2⟩ : Date) ≤ d) :
    art2Permitted r d = false := by
  have h1 := art2Deadline_le r.trade r.flag
  have h2 : (⟨1993, 1, 1⟩ : Date).toDays + 1 = (⟨1993, 1, 2⟩ : Date).toDays := by decide
  have h3 : (⟨1993, 1, 2⟩ : Date).toDays ≤ d.toDays := h
  have : ¬ d ≤ art2Deadline r.trade r.flag := fun hc => by
    have h4 : d.toDays ≤ (art2Deadline r.trade r.flag).toDays := hc
    omega
  simp [art2Permitted, this]

/-- Art. 2: the derogation shrinks over time. -/
theorem art2_mono (r : Restriction) (d d' : Date) (hd : d' ≤ d) (h : art2Permitted r d = true) :
    art2Permitted r d' = true := by
  simp [art2Permitted] at h ⊢
  refine ⟨h.1, ?_⟩
  have h1 : d.toDays ≤ (art2Deadline r.trade r.flag).toDays := h.2
  have h2 : d'.toDays ≤ d.toDays := hd
  show d'.toDays ≤ (art2Deadline r.trade r.flag).toDays
  omega

/-- Art. 4(1): the former GDR agreements had two more years. -/
theorem gdr_later : lastUnadjustedDay false < lastUnadjustedDay true := by decide

/-- Helper for Art. 4(1): both last days are at the latest 1 January 1995. -/
theorem lastUnadjustedDay_le (g : Bool) :
    (lastUnadjustedDay g).toDays ≤ (⟨1995, 1, 1⟩ : Date).toDays := by
  cases g <;> decide

/-- Arts. 3 and 4: from 2 January 1995 an agreement with cargo sharing in a non-Code trade
conforms only if phased out or open to all Community nationals. -/
theorem art4_spent (a : Agreement) (d : Date) (h : (⟨1995, 1, 2⟩ : Date) ≤ d)
    (hc : a.codeTrade = false) :
    art4Conform a d = (!a.cargoSharing || a.phasedOut || a.access == .allCommunityNationals) := by
  have h1 := lastUnadjustedDay_le a.gdr
  have h2 : (⟨1995, 1, 1⟩ : Date).toDays + 1 = (⟨1995, 1, 2⟩ : Date).toDays := by decide
  have h3 : (⟨1995, 1, 2⟩ : Date).toDays ≤ d.toDays := h
  have : ¬ d ≤ lastUnadjustedDay a.gdr := fun hc => by
    have h4 : d.toDays ≤ (lastUnadjustedDay a.gdr).toDays := hc
    omega
  simp [art4Conform, hc, this]

/-- Arts. 2, 4 and 11: every transitional date had passed by 11 December 2026. -/
theorem deadlines_passed :
    (∀ r : Restriction, art2Permitted r today = false) ∧
      lastUnadjustedDay true < today ∧ reviewDue < today := by
  refine ⟨fun r => art2_spent r today (by decide), by decide, by decide⟩

/-- Art. 6(3): no national action before the six months have run out. -/
theorem no_national_action_within_six_months (p : Art6Procedure) (d : Date)
    (h : d ≤ councilPeriodEnd p.informed) : nationalActionAllowed p d = false := by
  have : ¬ councilPeriodEnd p.informed < d := fun hc => by
    have h1 : (councilPeriodEnd p.informed).toDays < d.toDays := hc
    have h2 : d.toDays ≤ (councilPeriodEnd p.informed).toDays := h
    omega
  simp [nationalActionAllowed, this]

/-- Art. 6(3): if the Council decided within six months, the Member State may never act alone. -/
theorem council_in_time_excludes (p : Art6Procedure) (c : Date) (hc : p.councilDecision = some c)
    (h : c ≤ councilPeriodEnd p.informed) (d : Date) : nationalActionAllowed p d = false := by
  have : ¬ councilPeriodEnd p.informed < c := fun hc' => by
    have h1 : (councilPeriodEnd p.informed).toDays < c.toDays := hc'
    have h2 : c.toDays ≤ (councilPeriodEnd p.informed).toDays := h
    omega
  simp [nationalActionAllowed, hc, this]

/-- Art. 6(3): without a Council decision, national action once allowed stays allowed. -/
theorem national_action_mono (p : Art6Procedure) (hc : p.councilDecision = none) (d d' : Date)
    (hd : d ≤ d') (h : nationalActionAllowed p d = true) : nationalActionAllowed p d' = true := by
  simp [nationalActionAllowed, hc] at h ⊢
  have h1 : (councilPeriodEnd p.informed).toDays < d.toDays := h
  have h2 : d.toDays ≤ d'.toDays := hd
  show (councilPeriodEnd p.informed).toDays < d'.toDays
  omega

/-- Art. 5(1): without exceptional circumstances, no cargo sharing in a future agreement. -/
theorem no_cargo_sharing_without_exception (liner : Bool) (p : Art6Procedure)
    (fairAccess notified : Bool) (d : Date) :
    newCargoSharingPermitted liner false p fairAccess notified d = false := by
  simp [newCargoSharingPermitted]

/-- Art. 5 (assumption 6): never in bulk trades by way of the Art. 5(1) exception. -/
theorem no_cargo_sharing_in_bulk (exceptional : Bool) (p : Art6Procedure)
    (fairAccess notified : Bool) (d : Date) :
    newCargoSharingPermitted false exceptional p fairAccess notified d = false := by
  simp [newCargoSharingPermitted]

/-- Art. 6(4): national action without fair access to all Community nationals does not permit a
cargo-sharing arrangement, absent a Council decision. -/
theorem national_route_needs_fair_access (liner exceptional : Bool) (p : Art6Procedure)
    (hc : p.councilDecision = none) (notified : Bool) (d : Date) :
    newCargoSharingPermitted liner exceptional p false notified d = false := by
  simp [newCargoSharingPermitted, hc]

/-- Art. 8: the host State's own conditions always comply. -/
theorem art8_refl (c : Conditions) : art8Compliant c c = true := by
  simp [art8Compliant]

/-- Art. 8: compliance is transitive. -/
theorem art8_trans (a b c : Conditions) (h1 : art8Compliant a b = true)
    (h2 : art8Compliant b c = true) : art8Compliant a c = true := by
  simp [art8Compliant] at h1 h2 ⊢
  exact ⟨Nat.le_trans h1.1 h2.1, fun x hx => h2.2 x (h1.2 x hx)⟩

/-- Art. 8: a higher fee than for nationals is never compliant. -/
theorem art8_higher_fee (a own : Conditions) (h : own.feeCents < a.feeCents) :
    art8Compliant a own = false := by
  have : ¬ a.feeCents ≤ own.feeCents := by omega
  simp [art8Compliant, this]

/-- Art. 8, counterexample: a residence requirement not imposed on nationals is not compliant,
even with an equal fee. -/
theorem art8_residence :
    art8Compliant ⟨1000, [.registration, .residence]⟩ ⟨1000, [.registration]⟩ = false := by decide

/-- Art. 9: a restriction depending only on the vessel complies. -/
theorem art9_vessel_based (f : Country → Conditions) : Art9Compliant (fun p => f p.vesselFlag) := by
  intro p q h
  simp [h]

/-- Art. 9, counterexample: a fee higher for non-residents does not comply. -/
theorem art9_residence_fee :
    ¬ Art9Compliant (fun p => if p.residence = .member 1 then ⟨0, []⟩ else ⟨500, []⟩) := by
  intro h
  have := h ⟨none, .member 1, .member 1⟩ ⟨none, .member 2, .member 1⟩ rfl
  simp at this

/-- Art. 9: a compliant restriction passes the finite check. -/
theorem art9Check_of_compliant (r : Profile → Conditions) (h : Art9Compliant r)
    (ps : List Profile) : art9Check r ps = true := by
  simp only [art9Check, List.all_eq_true]
  intro p _ q _
  by_cases hf : p.vesselFlag = q.vesselFlag
  · simp [h p q hf]
  · simp [hf]

end EuLaw.Transport.MaritimeServices
