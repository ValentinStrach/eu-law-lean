import EuLawLean.Time.Reg1182_71
import EuLawLean.GDPR.Breach
import EuLawLean.GDPR.Fines

/-!
# Regulation (EU) 2024/2847 (Cyber Resilience Act, CRA)

Source: OJ L, 2024/2847, 20.11.2024, <http://data.europa.eu/eli/reg/2024/2847/oj>, text retrieved
from CELLAR (`celex/32024R2847`) on 10 December 2026. The only consolidated version listed by
CELLAR is the original text (02024R2847-20241120). The only amending act is Regulation (EU)
2025/327 (European Health Data Space, EHDS), Art. 104, which replaces Arts. 13(4) and 31(3) and
inserts Art. 32(5a): manufacturers of products with digital elements classified as EHR systems
demonstrate conformity with Annex I using the conformity assessment procedure of Chapter III of
the EHDS Regulation.

Acts adopted under the CRA (CELLAR, 10 December 2026): Implementing Regulation (EU) 2025/2392
(technical description of the categories of important and critical products, Art. 7(4));
Delegated Regulation (EU) 2025/1535 (exclusion of certain products within the scope of
Regulation (EU) No 168/2013); Delegated Regulation (EU) 2026/881 (grounds for delaying the
dissemination of notifications, Arts. 14(9) and 16(2)); Commission guidance on the application
of the CRA (2026). No delegated act under Art. 8(1) (mandatory European cybersecurity
certification for critical products) had been adopted, so critical products currently follow
Art. 32(3) (Art. 8(1), second subparagraph, last sentence).

Pending, not modelled: the Digital Omnibus proposal COM(2025) 837 (procedure 2025/0360(COD); the
Council adopted its mandate on 21 October 2026, no Parliament position on 20 November 2026)
would create a single entry point for incident reporting building on the CRA single reporting
platform (Art. 16); it does not change the CRA deadlines, classes or fines. A proposal
COM(2025) 1023 (MDR/IVDR targeted revision) would add a CRA-related reporting article to the MDR
(see `EuLaw.MDR.Vigilance`).

## Product classes (Arts. 6 to 8, Annexes III and IV)

* Art. 7(1): products whose core functionality is that of an Annex III category are important
  products, class I or class II; integrating such a product does not by itself make the host
  product important.
* Art. 8(1): critical products (Annex IV) may be required by a delegated act to obtain a European
  cybersecurity certificate at assurance level at least "substantial"; without such an act they
  follow Art. 32(3).
* Every other product with digital elements is a "default" product (the term is not in the
  Regulation, it is used by the Commission).

## Conformity assessment (Art. 32)

* Art. 32(1): (a) internal control (module A); (b) EU-type examination (module B) followed by
  conformity to type based on internal production control (module C); (c) full quality assurance
  (module H); (d) where available and applicable, a European cybersecurity certification scheme
  under Art. 27(9).
* Art. 32(2), class I: if harmonised standards, common specifications or a European
  cybersecurity certification scheme at level at least "substantial" were not applied, applied
  only in part, or do not exist: B+C or H. Otherwise any procedure of Art. 32(1), including A.
* Art. 32(3), class II: B+C, H, or a certification scheme at level at least "substantial".
* Art. 32(4), critical: a certification scheme under Art. 8(1), or, where the conditions of
  Art. 8(1) are not met, any procedure of Art. 32(3).
* Art. 32(5): free and open-source software in an Annex III category may use any procedure of
  Art. 32(1) if the technical documentation is made public when placed on the market.
* Art. 32(5a) (inserted by Regulation (EU) 2025/327): EHR systems use the EHDS Chapter III
  procedure.

## Reporting (Art. 14), applicable from 11 September 2026

* Art. 14(2), actively exploited vulnerabilities: (a) early warning within 24 hours of becoming
  aware; (b) vulnerability notification within 72 hours of becoming aware; (c) final report no
  later than 14 days after a corrective or mitigating measure is available.
* Art. 14(4), severe incidents: (a) early warning within 24 hours; (b) incident notification
  within 72 hours; (c) final report within one month after the submission of the incident
  notification under (b). (Correction to the brief: the month runs from the incident
  notification, not from awareness.)
* Art. 69(3): Art. 14 applies also to products placed on the market before 11 December 2027.

## Other figures

* Art. 13(8): support period at least five years; if the product is expected to be in use for less
  than five years, the support period corresponds to the expected use time.
* Art. 13(9): each security update stays available for at least 10 years after issue or for the
  remainder of the support period, whichever is longer.
* Art. 13(13): technical documentation and declaration kept for at least 10 years after placing
  on the market or for the support period, whichever is longer.
* Art. 64(2): EUR 15 000 000 or 2.5 % of worldwide annual turnover (Annex I, Arts. 13 and 14);
  Art. 64(3): EUR 10 000 000 or 2 % (Arts. 18 to 23, 28, 30(1) to (4), 31(1) to (4), 32(1) to
  (3), 33(5), 39, 41, 47, 49 and 53); Art. 64(4): EUR 5 000 000 or 1 % (incorrect, incomplete
  or misleading information to notified bodies and market surveillance authorities); whichever
  is higher, for undertakings.
* Art. 64(10): no fine (a) on micro or small manufacturers for missing the 24-hour early warning
  deadline (Art. 14(2)(a), 14(4)(a)); (b) on open-source software stewards.
* Art. 71(2): application from 11 December 2027; Art. 14 from 11 September 2026; Chapter IV
  (notification of conformity assessment bodies, Arts. 35 to 51) from 11 June 2026.
* Art. 69(1): certificates under other harmonisation legislation covering cybersecurity remain
  valid until 11 June 2028; Art. 69(2): products placed on the market before 11 December 2027
  are subject to the Regulation only if substantially modified from that date.

## Assumptions

* A product whose core functionality falls under several categories takes the strictest class.
* Regulation 1182/71 counts the periods, as for GDPR breaches (`EuLaw.GDPR.Breach`): the 24 and
  72 hours start at the beginning of the hour after awareness (Art. 3(1), 3(2)(a)) and run
  through weekends; the 14 days and the month are day periods to which Art. 3(4) and 3(5) apply
  (holidays of the Member State of the CSIRT designated as coordinator are a parameter).
* Art. 64(10) says "by way of derogation from paragraphs 3 to 9", but Art. 14 infringements are
  fined under paragraph 2; read literally point (a) would have no object. It is applied here
  to the paragraph 2 fine for the early warning deadline, and point (b) to all fines.
* "Without undue delay", whether a vulnerability is actively exploited, and whether an incident
  is severe (Art. 14(5)) are inputs; only the outer limits are computed.
* Amounts are natural numbers of euros; the percentage of turnover is in per mille (2.5 % is
  25 per mille), rounded down.
* The support period is in months; Art. 13(8) is checked as a lower bound.
-/

namespace EuLaw.Digital.CRA

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Annex III and Annex IV categories -/

/-- Annex III, class I (points 1 to 19). -/
inductive ClassICategory where
  | identityAccessManagement | browser | passwordManager | antiMalware | vpn
  | networkManagement | siem | bootManager | pki | networkInterface | operatingSystem
  | routerModemSwitch | securityMicroprocessor | securityMicrocontroller | securityAsicFpga
  | smartHomeAssistant | smartHomeSecurity | connectedToy | wearable
  deriving DecidableEq, Repr

/-- Annex III, class II (points 1 to 4). -/
inductive ClassIICategory where
  | hypervisorContainerRuntime | firewallIds | tamperResistantMicroprocessor
  | tamperResistantMicrocontroller
  deriving DecidableEq, Repr

/-- Annex IV (points 1 to 3). -/
inductive CriticalCategory where
  | hardwareSecurityBox | smartMeterGateway | smartcardSecureElement
  deriving DecidableEq, Repr

/-- A category whose core functionality a product has. -/
inductive Category where
  | classI (c : ClassICategory)
  | classII (c : ClassIICategory)
  | critical (c : CriticalCategory)
  deriving DecidableEq, Repr

/-- Arts. 6 to 8: the class of a product. -/
inductive ProductClass where
  | default | importantI | importantII | critical
  deriving DecidableEq, Repr

/-- Strictness of a class. -/
def ProductClass.rank : ProductClass → Nat
  | .default => 0
  | .importantI => 1
  | .importantII => 2
  | .critical => 3

def Category.cls : Category → ProductClass
  | .classI _ => .importantI
  | .classII _ => .importantII
  | .critical _ => .critical

/-- The stricter of two classes. -/
def ProductClass.max (a b : ProductClass) : ProductClass := if a.rank ≤ b.rank then b else a

/-- Arts. 7(1) and 8: class of a product from the categories of its core functionality
    (strictest one; `default` if none). -/
def classify (cats : List Category) : ProductClass :=
  cats.foldr (fun c acc => c.cls.max acc) .default

/-! ## Conformity assessment routes (Art. 32) -/

/-- Assurance levels of Regulation (EU) 2019/881, Art. 52. -/
inductive Assurance where
  | basic | substantial | high
  deriving DecidableEq, Repr

def Assurance.rank : Assurance → Nat
  | .basic => 0
  | .substantial => 1
  | .high => 2

/-- A conformity assessment procedure. -/
inductive Route where
  /-- Art. 32(1)(a): internal control. -/
  | moduleA
  /-- Art. 32(1)(b): EU-type examination followed by conformity to type. -/
  | moduleBC
  /-- Art. 32(1)(c): full quality assurance. -/
  | moduleH
  /-- Art. 32(1)(d): a European cybersecurity certification scheme at the given level. -/
  | certification (level : Assurance)
  /-- Art. 32(5a): the EHDS Chapter III procedure for EHR systems. -/
  | ehds
  deriving DecidableEq, Repr

/-- Whether a body other than the manufacturer assesses conformity (EHDS Chapter III is a
    self-declaration). -/
def Route.thirdParty : Route → Bool
  | .moduleA | .ehds => false
  | _ => true

/-- Art. 32(1). -/
def art32_1 : Route → Bool
  | .ehds => false
  | _ => true

/-- A certification scheme at level at least `l`. -/
def certAtLeast (l : Assurance) : Route → Bool
  | .certification l' => decide (l.rank ≤ l'.rank)
  | _ => false

/-- Art. 32(3): B+C, H, or certification at level at least "substantial". Under Art. 32(2) the
    same set applies to class I without standards: a scheme at level at least "substantial", if
    used, counts as applied in full. -/
def art32_3 (r : Route) : Bool :=
  r == .moduleBC || r == .moduleH || certAtLeast .substantial r

/-- Facts relevant to the conformity assessment route. -/
structure Product where
  cls : ProductClass
  /-- Art. 32(2): harmonised standards, common specifications or a European cybersecurity
      certification scheme at level at least "substantial" were applied in full. -/
  standardsAppliedInFull : Bool := false
  /-- Art. 32(5): free and open-source software whose technical documentation is made public
      when placed on the market. -/
  fossPublicDocs : Bool := false
  /-- Art. 8(1): a delegated act requires a European cybersecurity certificate at the given level
      (`none`: no delegated act, the situation on 10 December 2026). -/
  art8Level : Option Assurance := none
  /-- Art. 32(5a): an EHR system under Regulation (EU) 2025/327. -/
  ehrSystem : Bool := false
  deriving DecidableEq, Repr

/-- Art. 8(1): the required level is at least "substantial". -/
def requiredLevel (l : Assurance) : Assurance := if l.rank ≤ 1 then .substantial else l

/-- Art. 32: whether the route may be used for the product. -/
def allowed (p : Product) (r : Route) : Bool :=
  if p.ehrSystem then r == .ehds
  else match p.cls with
    | .default => art32_1 r
    | .importantI =>
        if p.standardsAppliedInFull || p.fossPublicDocs then art32_1 r else art32_3 r
    | .importantII => if p.fossPublicDocs then art32_1 r else art32_3 r
    | .critical =>
        match p.art8Level with
        | none => art32_3 r
        | some l => certAtLeast (requiredLevel l) r

/-! ## Reporting (Art. 14) -/

/-- Art. 14(2)(a), 14(4)(a). -/
def earlyWarningHours : Nat := 24
/-- Art. 14(2)(b), 14(4)(b). -/
def notificationHours : Nat := 72
/-- Art. 14(2)(c). -/
def vulnerabilityFinalDays : Nat := 14
/-- Art. 14(4)(c). -/
def incidentFinalMonths : Nat := 1

/-- Art. 71(2): Art. 14 applies from 11 September 2026. -/
def reportingFrom : Date := ⟨2026, 9, 11⟩
/-- Art. 71(2): Chapter IV applies from 11 June 2026. -/
def chapterIVFrom : Date := ⟨2026, 6, 11⟩
/-- Art. 71(2): general date of application. -/
def applicationDate : Date := ⟨2027, 12, 11⟩
/-- Art. 69(1): end of validity of earlier certificates. -/
def certificatesValidUntil : Date := ⟨2028, 6, 11⟩

/-- Parts of the Regulation with their own date of application. -/
inductive Provision where
  | chapterIV | art14 | rest
  deriving DecidableEq, Repr

/-- Art. 71(2). -/
def Provision.appliesFrom : Provision → Date
  | .chapterIV => chapterIVFrom
  | .art14 => reportingFrom
  | .rest => applicationDate

/-- Art. 71(2): whether the provision applies on day `d`. -/
def Provision.appliesOn (p : Provision) (d : Date) : Bool := decide (p.appliesFrom ≤ d)

/-- Arts. 69(2), 69(3) and 71: whether the obligations other than Art. 14 apply to a product,
    on day `d`, given when it was placed on the market and whether it was substantially modified
    on or after 11 December 2027. -/
def requirementsApply (placed : Date) (substantiallyModified : Bool) (d : Date) : Bool :=
  Provision.rest.appliesOn d && (decide (applicationDate ≤ placed) || substantiallyModified)

/-- What is reported. -/
inductive Event where
  /-- Art. 14(1): an actively exploited vulnerability. -/
  | vulnerability
  /-- Art. 14(3) and (5): a severe incident having an impact on the security of the product. -/
  | incident
  deriving DecidableEq, Repr

open EuLaw.GDPR.Breach (hourPeriodEnd minuteOf)

/-- First minute after the 24 hours (time in minutes, see `EuLaw.GDPR.Breach.minuteOf`). -/
def earlyWarningDeadline (awareAt : Nat) : Nat := hourPeriodEnd earlyWarningHours awareAt

/-- First minute after the 72 hours. -/
def notificationDeadline (awareAt : Nat) : Nat := hourPeriodEnd notificationHours awareAt

/-- Art. 14(2)(c): day number of the last day for the final report on a vulnerability, from the
    day a corrective or mitigating measure is available. -/
def vulnerabilityFinalDeadline (hol : List Date) (measureAvailable : Date) : Nat :=
  periodEnd hol measureAvailable (.days vulnerabilityFinalDays)

/-- Art. 14(4)(c): day number of the last day for the final report on an incident, from the day
    the incident notification was submitted. -/
def incidentFinalDeadline (hol : List Date) (notificationSubmitted : Date) : Nat :=
  periodEnd hol notificationSubmitted (.months incidentFinalMonths)

/-- The dates of the reports made by the manufacturer (times in minutes). -/
structure Reports where
  earlyWarning : Option Nat
  notification : Option Nat
  finalReport : Option Nat
  deriving DecidableEq, Repr

/-- A reportable event. -/
structure Case where
  event : Event
  /-- Minute at which the manufacturer became aware. -/
  awareAt : Nat
  /-- Art. 14(2)(c): day a corrective or mitigating measure became available, if any. -/
  measureAvailable : Option Date := none
  deriving DecidableEq, Repr

/-- `t` is no later than `deadline`, a minute (exclusive bound). -/
def byMinute (t : Option Nat) (deadline : Nat) : Bool :=
  match t with
  | some x => decide (x < deadline)
  | none => false

/-- Last day (inclusive) for the final report, if it has started to run. -/
def finalDeadline (hol : List Date) (c : Case) (r : Reports) : Option Nat :=
  match c.event with
  | .vulnerability => c.measureAvailable.map (vulnerabilityFinalDeadline hol)
  | .incident => r.notification.map (fun t => incidentFinalDeadline hol (Date.ofDays (t / 1440)))

/-- Each limit of Art. 14 that has been met: early warning, notification, final report (the
    final report is `true` while its period has not started). -/
def compliance (hol : List Date) (c : Case) (r : Reports) : Bool × Bool × Bool :=
  (byMinute r.earlyWarning (earlyWarningDeadline c.awareAt),
   byMinute r.notification (notificationDeadline c.awareAt),
   match finalDeadline hol c r with
   | none => true
   | some d => match r.finalReport with
     | some t => decide (t / 1440 ≤ d)
     | none => false)

/-! ## Support period (Art. 13(8), (9), (13)) -/

/-- Art. 13(8): five years, in months. -/
def minSupportMonths : Nat := 60

/-- Art. 13(8): the lower bound of the support period for a product expected to be in use for
    `expectedUseMonths`. -/
def supportFloor (expectedUseMonths : Nat) : Nat := min minSupportMonths expectedUseMonths

def supportPeriodLawful (expectedUseMonths chosenMonths : Nat) : Bool :=
  decide (supportFloor expectedUseMonths ≤ chosenMonths)

/-- The later of two dates. -/
def later (a b : Date) : Date := if a ≤ b then b else a

/-- Art. 13(9): last day on which a security update issued on `issued` must remain available. -/
def updateAvailableUntil (issued supportEnd : Date) : Date := later (issued.addMonths 120) supportEnd

/-- Art. 13(13): last day for keeping the technical documentation and declaration. -/
def documentationKeptUntil (placed supportEnd : Date) : Date := later (placed.addMonths 120) supportEnd

/-! ## Fines (Art. 64) -/

/-- The infringed provision. -/
inductive Infringement where
  /-- Art. 64(2): the essential cybersecurity requirements of Annex I. -/
  | annexI
  /-- Art. 64(2): Art. 13. -/
  | art13
  /-- Art. 64(2): the early warning deadline of Art. 14(2)(a) or 14(4)(a). -/
  | art14EarlyWarning
  /-- Art. 64(2): any other obligation of Art. 14. -/
  | art14Other
  /-- An obligation in the given article and paragraph (`para` 0 for the whole article). -/
  | obligation (art para : Nat)
  /-- Art. 64(4): incorrect, incomplete or misleading information in reply to a request. -/
  | incorrectInformation
  deriving DecidableEq, Repr

/-- Art. 64(2) to (4). -/
inductive Tier where
  | upper | middle | lower
  deriving DecidableEq, Repr

def Tier.fixed : Tier → Nat
  | .upper => 15000000
  | .middle => 10000000
  | .lower => 5000000

/-- Turnover-based maximum in per mille. -/
def Tier.perMille : Tier → Nat
  | .upper => 25
  | .middle => 20
  | .lower => 10

/-- Art. 64(3): the listed provisions. -/
def middleTierProvision (art para : Nat) : Bool :=
  decide ((18 ≤ art ∧ art ≤ 23) ∨ art = 28 ∨ art = 39 ∨ art = 41 ∨ art = 47 ∨ art = 49 ∨
    art = 53 ∨ ((art = 30 ∨ art = 31) ∧ 1 ≤ para ∧ para ≤ 4) ∨
    (art = 32 ∧ 1 ≤ para ∧ para ≤ 3) ∨ (art = 33 ∧ para = 5))

/-- Art. 64(2) to (4): the tier, `none` if only Art. 64(1) (national penalties) applies. -/
def Infringement.tier : Infringement → Option Tier
  | .annexI | .art13 | .art14EarlyWarning | .art14Other => some .upper
  | .obligation art para => if middleTierProvision art para then some .middle else none
  | .incorrectInformation => some .lower

/-- Who is fined. -/
structure Offender where
  /-- Undertaking with turnover, non-undertaking, or public authority (Art. 64(7)). -/
  kind : EuLaw.GDPR.Fines.Offender
  /-- A microenterprise or small enterprise (Recommendation 2003/361/EC). -/
  microOrSmall : Bool := false
  /-- An open-source software steward (Art. 3(14)). -/
  openSourceSteward : Bool := false
  deriving DecidableEq, Repr

/-- `pm` per mille of `x`, rounded down. -/
def perMille (x pm : Nat) : Nat := x * pm / 1000

/-- Art. 64(2) to (4) and (7): the maximum for a tier. -/
def cap (t : Tier) : EuLaw.GDPR.Fines.Offender → Nat
  | .undertaking turnover => max t.fixed (perMille turnover t.perMille)
  | .nonUndertaking => t.fixed
  | .publicAuthority none => t.fixed
  | .publicAuthority (some m) => min m t.fixed

/-- Art. 64(10). -/
def exempt (i : Infringement) (o : Offender) : Bool :=
  o.openSourceSteward || (o.microOrSmall && i == .art14EarlyWarning)

/-- Art. 64: maximum administrative fine; `none` if Art. 64(2) to (4) does not cover the
    infringement. -/
def maxFine (i : Infringement) (o : Offender) : Option Nat :=
  i.tier.map fun t => if exempt i o then 0 else cap t o.kind

/-! ## Theorems -/

theorem classify_cons (c : Category) (cs : List Category) :
    classify (c :: cs) = c.cls.max (classify cs) := rfl

theorem rank_max_ge (a b : ProductClass) : a.rank ≤ (a.max b).rank ∧ b.rank ≤ (a.max b).rank := by
  unfold ProductClass.max; split <;> omega

/-- Arts. 7 and 8: a product is at least as strictly classified as each category of its core
    functionality. -/
theorem classify_ge {c : Category} {cs : List Category} (h : c ∈ cs) :
    c.cls.rank ≤ (classify cs).rank := by
  induction cs with
  | nil => cases h
  | cons d ds ih =>
    rw [classify_cons]
    have := rank_max_ge d.cls (classify ds)
    cases h with
    | head => omega
    | tail _ h' => have := ih h'; omega

/-- Without any Annex III or IV category, a product is a default product. -/
theorem classify_nil : classify [] = .default := rfl

theorem art32_3_sub {r : Route} (h : art32_3 r = true) : art32_1 r = true := by
  cases r <;> simp_all [art32_3, art32_1, certAtLeast]

theorem certAtLeast_sub {l : Assurance} {r : Route} (h : certAtLeast (requiredLevel l) r = true) :
    art32_3 r = true := by
  cases r with
  | certification l' =>
    cases l <;> cases l' <;> simp_all [certAtLeast, requiredLevel, art32_3, Assurance.rank]
  | _ => simp [certAtLeast] at h

/-- Art. 32: a stricter class never gets a route that a less strict class could not use (same
    other facts). -/
theorem allowed_mono (p : Product) (c : ProductClass) (hc : c.rank ≤ p.cls.rank) (r : Route)
    (h : allowed p r = true) : allowed { p with cls := c } r = true := by
  obtain ⟨cls, s, f, a, e⟩ := p
  have s3 := @art32_3_sub r
  have sc := fun l => @certAtLeast_sub l r
  cases e
  · cases cls <;> cases c <;> simp only [ProductClass.rank] at hc <;> (try omega) <;>
      cases s <;> cases f <;> rcases a with _ | l <;>
      (try have h3 := sc l) <;> (try have h1 := fun hh => s3 (sc l hh)) <;> simp_all [allowed]
  · simp_all [allowed]

/-- Art. 32(2) to (4): class II and critical products (unless FOSS under Art. 32(5) or EHR
    systems) never use internal control alone. -/
theorem strict_thirdParty (p : Product) (hcls : p.cls = .importantII ∨ p.cls = .critical)
    (hf : p.fossPublicDocs = false) (he : p.ehrSystem = false) (r : Route)
    (h : allowed p r = true) : r.thirdParty = true := by
  unfold allowed at h
  rw [he] at h
  rcases hcls with hc | hc <;> rw [hc] at h
  · simp only [hf] at h; cases r <;> simp_all [art32_3, certAtLeast, Route.thirdParty]
  · cases hl : p.art8Level <;> rw [hl] at h
    · cases r <;> simp_all [art32_3, certAtLeast, Route.thirdParty]
    · cases r <;> simp_all [certAtLeast, Route.thirdParty]

/-- Art. 32(2): class I without standards applied in full (and not FOSS) also needs a third
    party. -/
theorem classI_thirdParty (p : Product) (hc : p.cls = .importantI)
    (hs : p.standardsAppliedInFull = false) (hf : p.fossPublicDocs = false)
    (he : p.ehrSystem = false) (r : Route) (h : allowed p r = true) : r.thirdParty = true := by
  unfold allowed at h
  simp only [he, hc, hs, hf] at h
  cases r <;> simp_all [art32_3, certAtLeast, Route.thirdParty]

/-- Art. 32(1)(a): module A is open to every default product that is not an EHR system. -/
theorem default_moduleA (p : Product) (hc : p.cls = .default) (he : p.ehrSystem = false) :
    allowed p .moduleA = true := by
  simp [allowed, hc, he, art32_1]

/-- Art. 14: the early warning deadline is strictly before the notification deadline, exactly
    48 hours earlier. -/
theorem earlyWarning_before_notification (t : Nat) :
    notificationDeadline t = earlyWarningDeadline t + 48 * 60 := by
  unfold notificationDeadline earlyWarningDeadline hourPeriodEnd earlyWarningHours
    notificationHours
  omega

/-- The 24 hours last more than 24 and at most 25 hours of clock time. -/
theorem earlyWarning_bounds (t : Nat) :
    t + 24 * 60 < earlyWarningDeadline t ∧ earlyWarningDeadline t ≤ t + 25 * 60 := by
  unfold earlyWarningDeadline hourPeriodEnd earlyWarningHours; omega

/-- The 72 hours last more than 72 and at most 73 hours of clock time. -/
theorem notification_bounds (t : Nat) :
    t + 72 * 60 < notificationDeadline t ∧ notificationDeadline t ≤ t + 73 * 60 := by
  unfold notificationDeadline hourPeriodEnd notificationHours; omega

/-- Art. 14(2)(c): the final report on a vulnerability is never due before 14 days after the
    measure is available. -/
theorem vulnerabilityFinal_ge (hol : List Date) (d : Date) :
    d.toDays + 14 ≤ vulnerabilityFinalDeadline hol d :=
  days_le_periodEnd hol d 14

/-- Art. 14(4)(c): the final report on an incident is never due before the same day of the next
    month. -/
theorem incidentFinal_ge (hol : List Date) (d : Date) :
    (d.addMonths 1).toDays ≤ incidentFinalDeadline hol d :=
  lastDay_le_periodEnd hol d (.months 1)

/-- Art. 71(2): Chapter IV, then Art. 14, then the rest. -/
theorem application_order :
    chapterIVFrom < reportingFrom ∧ reportingFrom < applicationDate := by decide

/-- Art. 13(8): a support period of five years is always enough for the lower bound. -/
theorem five_years_enough (e : Nat) : supportPeriodLawful e 60 = true := by
  unfold supportPeriodLawful supportFloor minSupportMonths; simp only [decide_eq_true_eq]; omega

/-- Art. 13(8): a support period at least as long as the expected use is always lawful. -/
theorem expected_use_enough (e c : Nat) (h : e ≤ c) : supportPeriodLawful e c = true := by
  unfold supportPeriodLawful supportFloor minSupportMonths; simp only [decide_eq_true_eq]; omega

theorem later_ge_right (a b : Date) : b ≤ later a b := by
  unfold later; split
  · exact Nat.le_refl _
  · rename_i h; show b.toDays ≤ a.toDays; exact Nat.le_of_lt (Nat.not_le.mp h)

/-- Art. 13(9): updates stay available at least until the end of the support period. -/
theorem update_covers_support (i s : Date) : s ≤ updateAvailableUntil i s := later_ge_right _ _

/-- Art. 64(2) to (4): the fixed maxima are ordered. -/
theorem tiers_ordered :
    Tier.lower.fixed < Tier.middle.fixed ∧ Tier.middle.fixed < Tier.upper.fixed ∧
    Tier.lower.perMille < Tier.middle.perMille ∧ Tier.middle.perMille < Tier.upper.perMille := by
  decide

/-- Art. 64: an undertaking can always be fined at least the fixed amount. -/
theorem fixed_le_cap (t : Tier) (turnover : Nat) : t.fixed ≤ cap t (.undertaking turnover) :=
  Nat.le_max_left _ _

/-- Art. 64(2): up to a turnover of EUR 600 million, the fixed EUR 15 million is the maximum. -/
theorem upper_fixed_below (turnover : Nat) (h : turnover ≤ 600000000) :
    cap .upper (.undertaking turnover) = 15000000 := by
  simp only [cap, Tier.fixed, Tier.perMille, perMille]
  have : turnover * 25 / 1000 ≤ 15000000 := by omega
  omega

/-- Art. 64(2): above EUR 600 million, the turnover-based maximum governs. -/
theorem upper_turnover_above (turnover : Nat) (h : 600000000 ≤ turnover) :
    cap .upper (.undertaking turnover) = turnover * 25 / 1000 := by
  simp only [cap, Tier.fixed, Tier.perMille, perMille]
  have : 15000000 ≤ turnover * 25 / 1000 := by omega
  omega

/-- Art. 64(3) and (4): up to EUR 500 million, the fixed amounts govern. -/
theorem middle_lower_fixed_below (turnover : Nat) (h : turnover ≤ 500000000) :
    cap .middle (.undertaking turnover) = 10000000 ∧
    cap .lower (.undertaking turnover) = 5000000 := by
  simp only [cap, Tier.fixed, Tier.perMille, perMille]
  have : turnover * 20 / 1000 ≤ 10000000 := by omega
  have : turnover * 10 / 1000 ≤ 5000000 := by omega
  omega

/-- For the same offender, a higher tier never has a lower maximum. -/
theorem cap_mono (o : EuLaw.GDPR.Fines.Offender) :
    cap .lower o ≤ cap .middle o ∧ cap .middle o ≤ cap .upper o := by
  cases o with
  | undertaking x =>
    simp only [cap, Tier.fixed, Tier.perMille, perMille]
    have : x * 10 / 1000 ≤ x * 20 / 1000 := Nat.div_le_div_right (by omega)
    have : x * 20 / 1000 ≤ x * 25 / 1000 := Nat.div_le_div_right (by omega)
    omega
  | nonUndertaking => simp [cap, Tier.fixed]
  | publicAuthority m => cases m <;> simp [cap, Tier.fixed] <;> omega

/-- Art. 64(10)(b): open-source software stewards are never fined. -/
theorem steward_not_fined (i : Infringement) (o : Offender) (h : o.openSourceSteward = true) :
    ∀ x, maxFine i o = some x → x = 0 := by
  intro x hx
  simp only [maxFine, exempt, h, Bool.true_or, ite_true] at hx
  cases ht : i.tier <;> simp_all

/-- Art. 64(10)(a): micro and small manufacturers are not fined for a late early warning. -/
theorem microSmall_earlyWarning (o : Offender) (h : o.microOrSmall = true) :
    maxFine .art14EarlyWarning o = some 0 := by
  simp [maxFine, exempt, h, Infringement.tier]

end EuLaw.Digital.CRA
