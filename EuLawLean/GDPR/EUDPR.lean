import EuLawLean.GDPR.Breach
import EuLawLean.GDPR.LawfulBasis
import EuLawLean.GDPR.Rights
import EuLawLean.GDPR.Transfers
import EuLawLean.GDPR.DPIA
import EuLawLean.GDPR.Fines

/-!
# Regulation (EU) 2018/1725 (EUDPR): data protection by the Union institutions and bodies

Regulation (EU) 2018/1725 of the European Parliament and of the Council of 23 October 2018 on
the protection of natural persons with regard to the processing of personal data by the Union
institutions, bodies, offices and agencies and on the free movement of such data, and repealing
Regulation (EC) No 45/2001 and Decision No 1247/2002/EC, OJ L 295, 21.11.2018, p. 39,
ELI <http://data.europa.eu/eli/reg/2018/1725/oj>.

Version used: CELLAR lists a single consolidated version, 02018R1725-20181121, dated the day of
publication (the original text); CELLAR serves no separate text for it, so the original text
32018R1725 was read (retrieved from CELLAR on 11 December 2026). A CELLAR SPARQL query for
acts amending, repealing or correcting 32018R1725 (11 December 2026) returns no amending act, only
three corrigenda, 32018R1725R(01) to (03), whose texts CELLAR did not serve and which were not
read. Regulation (EU) 2022/991 (Europol) inserted Art. 27a into Regulation (EU) 2016/794, by
which "Article 3 and Chapter IX of Regulation (EU) 2018/1725 shall apply to the processing of
personal data by Europol": this is the Art. 98 adaptation that ends the Art. 2(3) exclusion for
Europol. It is an input here (`ScopeFacts.art98Adapted`), not a change to Art. 2(3).

Pending proposal, not modelled: the Digital Omnibus proposal COM(2025) 837 of 19 November 2025
changes the GDPR rules reused here (see `EuLaw.GDPR.Breach`); whether and how it would change
this Regulation was not checked against its text in this run (CELLAR did not serve it). It is not
adopted. `edpsDeadline` is proved equal to `EuLaw.GDPR.Breach.deadline`, so a change to one
without the other would break `edpsDeadline_eq_gdpr`.

## What is modelled

* Scope (Arts. 2, 3(2), 3(10), 99, 101): `regime` sorts a processing operation into the general
  regime (Chapters I to VIII, X to XII), Chapter IX (operational personal data of bodies acting
  under Chapter 4 or 5 of Title V of Part Three TFEU) or outside the Regulation (controllers other
  than Union institutions and bodies, CSDP missions, Europol and EPPO operational data until
  their acts are adapted, processing before the date of application).
* Lawfulness (Arts. 5, 7(3), 8, 10, 11): five bases, without legitimate interests; children's
  consent at 13 for information society services; special categories under Art. 10(2), whose
  points (a) to (j) are those of GDPR Art. 9(2) (`LawfulBasis.Art9Condition` is reused).
* Rights (Arts. 14 to 24): the one-month time limit extendable by two months (Art. 14(3)) is
  word for word GDPR Art. 12(3) and reuses `EuLaw.GDPR.Rights.deadline`; differences proved as
  theorems: no fee (Art. 14(5) allows only refusal), copies always free (Art. 17(3)), objection
  only to processing based on Art. 5(1)(a) (Art. 23(1)), no direct-marketing objection.
  Erasure (Art. 19) and automated decisions (Art. 24) reuse the GDPR types.
* Restrictions (Art. 25): the articles that may be restricted, the objectives, internal rules
  (Art. 25(5)), the research and archiving derogations (Art. 25(3), (4)).
* Controller duties: DPO mandatory for every Union institution or body (Art. 43(1)), term of three
  to five years and dismissal with the EDPS's consent (Art. 44(8)); breach notification to the
  EDPS within 72 hours (Art. 34) and communication to the data subject (Art. 35), which reuse
  `EuLaw.GDPR.Breach`; DPIA (Art. 39) and prior consultation (Art. 40: eight weeks, extendable
  by six), which reuse `EuLaw.GDPR.DPIA`.
* Transfers (Arts. 46 to 50): adequacy decisions under GDPR Art. 45(3) (reusing
  `EuLaw.GDPR.Transfers.adequacyFor`) or Directive 2016/680 Art. 36(3), appropriate safeguards of
  Art. 48 (binding corporate rules, codes and certification only for processors that are not
  Union institutions or bodies), derogations of Art. 50 (no "compelling legitimate interests"
  derogation, unlike GDPR Art. 49(1) second subparagraph).
* EDPS (Arts. 53, 58): term of five years renewable once; corrective powers and which of them can
  be enforced by a fine.
* Remedies and fines (Arts. 63 to 66): complaint deemed rejected after three months
  (Art. 63(3)), unlimited jurisdiction of the Court within the limits of Art. 66 (Art. 64(3)),
  compensation (Art. 65); administrative fines (Art. 66): up to EUR 25 000 per infringement and
  EUR 250 000 per year for Arts. 8, 12, 27 to 35, 39, 40, 43, 44 and 45; up to EUR 50 000 per
  infringement and EUR 500 000 per year for Arts. 4, 5, 7, 10, 14 to 24 and 46 to 50; only where
  the institution fails to comply with an order under Art. 58(2)(d) to (h) or (j); linked
  infringements capped at the gravest (Art. 66(4)).
* Chapter IX (Arts. 70, 72, 76, 78(3), 88(2), 90(4), 92, 94): scope, lawfulness (task under
  Title V and Union law; consent is not a basis), special categories, three months for replies,
  three years for logs, six weeks extendable by a month for prior consultation, 72 hours for
  breaches, transfer grounds.

Amounts are in euro cents.

## Assumptions

* Art. 2(3): whether the act establishing Europol or the EPPO has been adapted under Art. 98 is an
  input. For Europol it is true from the application of Regulation (EU) 2022/991; for the EPPO,
  Regulation (EU) 2017/1939 keeps its own regime.
* Art. 3(2): operational personal data can only be processed by bodies, offices and agencies; the
  flag is ignored for institutions.
* Art. 5(2): the Union-law basis required for points (a) and (b) is an input
  (`Operation.unionLawBasis`).
* Art. 66(2) and (3): the annual caps are read as separate caps per tier, for each Union
  institution or body and calendar year; under that reading the total of one year is at most
  EUR 750 000. The other reading (one overall cap of EUR 500 000) is shown by a counterexample to
  differ (`total_may_exceed_upper_annual`). Fines of a year are imposed in order: each one is
  reduced to the per-infringement cap and to what is left of the annual cap of its tier
  (`imposeYear`).
* Art. 66(4): a set of linked infringements is capped at the per-infringement amount of the
  gravest one (`linkedCap`).
* Art. 63(3) and Art. 78(3): periods in months are counted under Regulation (EEC, Euratom) No
  1182/71 (`periodEnd`), like the GDPR periods of `EuLaw.GDPR.Rights`.
* Art. 90(4): "extended by a month" is read as one month added to the end of the six-week period
  (`periodEnd` from the day six weeks after receipt).
* Art. 50(4): a transfer of the entire register or of entire categories of its data is allowed
  where Union law authorises it (`Transfer.wholeRegisterAuthorised`), unlike GDPR Art. 49(2).
* Art. 39: `dpiaRequired` reuses `EuLaw.GDPR.DPIA.dpiaRequired`, which includes the WP248 rule of
  thumb (two criteria or more) and the controller's own finding of a likely high risk.
* Art. 66(1) to (3): an ignored order about a provision outside the lists of Art. 66(2) and (3)
  (for example Arts. 9 or 11) gives no fine (`tierOf` is `none`).
* Art. 94: `operationalTransferLawful` covers the grounds of Art. 94(1) only; the establishing acts
  may add others (Art. 94(2)).
* Art. 47(1): an adequacy decision is a ground only where the data are transferred "solely to
  allow tasks within the competence of the controller" (`Transfer.solelyForTasks`).

Not modelled: Arts. 1, 4 (principles, other than as fined provisions), 6 (compatible purposes),
9 (transmissions within the Union), 12, 13, 15, 16, 18, 20, 21, 26 to 33, 36 to 38, 41, 42, 45,
49, 51 to 57, 59 to 62, 67 to 69, 71, 73 to 75, 77, 79 to 87, 89, 91, 93, 95 to 98, 100 except
where cited.
-/

namespace EuLaw.GDPR.EUDPR

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.GDPR.LawfulBasis (Art9Condition MemberState digitalConsentAge)

/-! ## Scope (Arts. 2, 3, 99 and 101) -/

/-- Art. 3(10): the Union institutions, bodies, offices and agencies, with the bodies named in
    Arts. 2(3) and 101(2), and controllers outside the Regulation (Art. 3(9)). -/
inductive Entity where
  /-- A Union institution (Art. 13(1) TEU). -/
  | institution
  /-- Any other Union body, office or agency (Art. 3(10)). -/
  | body
  /-- Europol: operational data excluded by Art. 2(3) until its act is adapted under Art. 98. -/
  | europol
  /-- The European Public Prosecutor's Office: same (Art. 2(3)). -/
  | eppo
  /-- Eurojust: the Regulation applies to it from 12 December 2019 (Art. 101(2)). -/
  | eurojust
  /-- A controller other than a Union institution or body (Art. 3(9)): GDPR or Directive
      2016/680 applies instead (Art. 2(1)). -/
  | notUnion
  deriving DecidableEq, Repr

/-- Art. 101(1): publication in the Official Journal (OJ L 295, 21.11.2018). -/
def publication : Date := ⟨2018, 11, 21⟩

/-- Art. 101(1): entry into force on the twentieth day following publication; Art. 99: the
    repeal of Regulation (EC) No 45/2001 takes effect the same day. -/
def entryIntoForce : Date := publication.addDays 20

/-- Arts. 101(1) and (2): the date from which the Regulation applies to an entity. -/
def applicationDate : Entity → Date
  | .eurojust => ⟨2019, 12, 12⟩
  | _ => entryIntoForce

/-- The facts that decide the scope (Arts. 2 and 3(2)). -/
structure ScopeFacts where
  entity : Entity
  /-- Day of the processing. -/
  date : Date
  /-- Art. 3(2): operational personal data, processed in activities under Chapter 4 or 5 of
      Title V of Part Three TFEU. -/
  operational : Bool := false
  /-- Art. 2(3): the act establishing Europol or the EPPO has been adapted under Art. 98. -/
  art98Adapted : Bool := false
  /-- Art. 2(4): processing by a mission under Arts. 42(1), 43 and 44 TEU. -/
  csdpMission : Bool := false
  /-- Art. 2(5): automated processing, or a filing system. -/
  automatedOrFiling : Bool := true
  deriving DecidableEq, Repr

/-- Art. 2: which part of the Regulation governs the processing. -/
inductive Regime where
  /-- The Regulation does not apply. -/
  | outside
  /-- Art. 2(1): the Regulation, Chapter IX apart. -/
  | general
  /-- Art. 2(2): only Art. 3 and Chapter IX. -/
  | chapterIX
  deriving DecidableEq, Repr

/-- Art. 2(2) and (3): operational data of Europol or the EPPO stay outside until adaptation. -/
def ScopeFacts.excludedOperational (s : ScopeFacts) : Bool :=
  (s.entity == .europol || s.entity == .eppo) && !s.art98Adapted

/-- Arts. 2, 99 and 101: the regime of a processing operation. -/
def regime (s : ScopeFacts) : Regime :=
  if s.entity == .notUnion || s.csdpMission || !s.automatedOrFiling ||
      decide (s.date < applicationDate s.entity) then .outside
  else if s.operational && s.entity != .institution then
    if s.excludedOperational then .outside else .chapterIX
  else .general

/-- Art. 2(1): controllers other than Union institutions and bodies are outside. -/
theorem notUnion_outside (s : ScopeFacts) (h : s.entity = .notUnion) : regime s = .outside := by
  simp [regime, h]

/-- Art. 3(2): an institution never falls under Chapter IX. -/
theorem institution_not_chapterIX (s : ScopeFacts) (h : s.entity = .institution) :
    regime s ≠ .chapterIX := by
  unfold regime
  split
  · simp
  · split
    · simp_all
    · simp

/-- Art. 2(3): operational data of Europol and the EPPO are outside until adaptation. -/
theorem unadapted_outside (s : ScopeFacts) (he : s.entity = .europol ∨ s.entity = .eppo)
    (ha : s.art98Adapted = false) (ho : s.operational = true) : regime s = .outside := by
  unfold regime
  split
  · rfl
  · rcases he with he | he <;> simp [ho, he, ha, ScopeFacts.excludedOperational]

/-- Art. 2(2): Chapter IX applies only to operational data. -/
theorem chapterIX_operational (s : ScopeFacts) (h : regime s = .chapterIX) :
    s.operational = true := by
  unfold regime at h
  split at h
  · cases h
  · split at h
    · simp_all
    · cases h

/-- Art. 101(1): the Regulation entered into force on 11 December 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 12, 11⟩ := by decide

/-! ## Lawfulness (Arts. 5, 7, 8, 10 and 11) -/

/-- Art. 5(1): the lawful bases. There is no legitimate-interests basis. -/
inductive Basis where
  /-- (a) task in the public interest or exercise of official authority of the institution. -/
  | a_publicTask
  /-- (b) legal obligation of the controller. -/
  | b_legalObligation
  /-- (c) contract with the data subject, or steps at his or her request before a contract. -/
  | c_contract
  /-- (d) consent for one or more specific purposes. -/
  | d_consent
  /-- (e) vital interests of the data subject or of another natural person. -/
  | e_vitalInterests
  deriving DecidableEq, Repr

/-- Art. 5(1): all the bases. -/
def Basis.all : List Basis :=
  [.a_publicTask, .b_legalObligation, .c_contract, .d_consent, .e_vitalInterests]

/-- Helper for Art. 5(1): `Basis.all` is complete. -/
theorem Basis.mem_all (b : Basis) : b ∈ Basis.all := by cases b <;> decide

/-- Art. 5(1): the matching basis of GDPR Art. 6(1). -/
def Basis.toGDPR : Basis → LawfulBasis.Basis
  | .a_publicTask => .e_publicTask
  | .b_legalObligation => .c_legalObligation
  | .c_contract => .b_contract
  | .d_consent => .a_consent
  | .e_vitalInterests => .d_vitalInterests

/-- Art. 5(1) against GDPR Art. 6(1)(f): no EUDPR basis is legitimate interests. -/
theorem toGDPR_ne_legitimateInterests (b : Basis) :
    b.toGDPR ≠ .f_legitimateInterests := by
  cases b <;> decide

/-- Art. 5(1): the EUDPR bases are exactly the GDPR bases other than legitimate interests. -/
theorem toGDPR_surjective_except_f (g : LawfulBasis.Basis) (h : g ≠ .f_legitimateInterests) :
    ∃ b : Basis, b.toGDPR = g := by
  cases g with
  | a_consent => exact ⟨.d_consent, rfl⟩
  | b_contract => exact ⟨.c_contract, rfl⟩
  | c_legalObligation => exact ⟨.b_legalObligation, rfl⟩
  | d_vitalInterests => exact ⟨.e_vitalInterests, rfl⟩
  | e_publicTask => exact ⟨.a_publicTask, rfl⟩
  | f_legitimateInterests => exact absurd rfl h

/-- Art. 8(1): the age from which a child's own consent suffices for information society
    services offered directly to the child. -/
def childConsentAge : Nat := 13

/-- Arts. 5, 8, 10 and 11: a processing operation by a Union institution or body (general
    regime). -/
structure Operation where
  /-- When the processing takes place (any unit). -/
  time : Nat
  /-- Arts. 5(1)(d) and 7: consent recorded for the purpose, if any (GDPR type reused). -/
  consent : Option LawfulBasis.Consent := none
  /-- Facts of Art. 5(1)(a), (b), (c) and (e) that hold. -/
  grounds : List Basis := []
  /-- Art. 5(2): the basis of points (a) and (b) is laid down in Union law. -/
  unionLawBasis : Bool := true
  /-- Art. 8(1): an information society service offered directly to a child of this age. -/
  childAge : Option Nat := none
  /-- Art. 10(1): special categories of personal data. -/
  specialCategory : Bool := false
  /-- Art. 10(2)(b) to (j): conditions that hold. -/
  art10Grounds : List Art9Condition := []
  /-- Art. 10(2)(a): Union law provides that the prohibition may not be lifted by consent. -/
  consentCannotLift : Bool := false
  /-- Art. 11: data relating to criminal convictions and offences. -/
  criminalData : Bool := false
  /-- Art. 11: under control of official authority, or authorised by Union law with safeguards. -/
  art11Authorised : Bool := false
  /-- A legitimate interest of the controller, however strong: irrelevant under Art. 5(1). -/
  legitimateInterest : Bool := false
  deriving Repr

/-- Art. 8(1): the consent covers the child: 13 or older, or parental consent. -/
def childOk (o : Operation) (c : LawfulBasis.Consent) : Bool :=
  match o.childAge with
  | none => true
  | some a => decide (childConsentAge ≤ a) || c.parental

/-- Art. 5(1)(d) with Arts. 7(3) and 8(1): consent is valid at the time of processing. -/
def consentValid (o : Operation) : Bool :=
  match o.consent with
  | none => false
  | some c => c.inEffect o.time && childOk o c

/-- Art. 5(1) and (2): whether a basis applies. -/
def basisHolds (o : Operation) : Basis → Bool
  | .d_consent => consentValid o
  | .a_publicTask => o.grounds.contains .a_publicTask && o.unionLawBasis
  | .b_legalObligation => o.grounds.contains .b_legalObligation && o.unionLawBasis
  | b => o.grounds.contains b

/-- Art. 10(2): whether a condition applies; point (a) needs valid explicit consent. -/
def art10Holds (o : Operation) : Art9Condition → Bool
  | .a_explicitConsent =>
      !o.consentCannotLift && consentValid o && (o.consent.map (·.explicit)).getD false
  | c => o.art10Grounds.contains c

/-- Arts. 5, 10 and 11: the processing is lawful. -/
def lawful (o : Operation) : Bool :=
  Basis.all.any (basisHolds o) &&
    (!o.specialCategory || Art9Condition.all.any (art10Holds o)) &&
    (!o.criminalData || o.art11Authorised)

/-- Art. 5(1): lawful processing has a basis of Art. 5(1). -/
theorem lawful_has_basis (o : Operation) (h : lawful o = true) :
    ∃ b, basisHolds o b = true := by
  simp only [lawful, Bool.and_eq_true, List.any_eq_true] at h
  obtain ⟨⟨⟨b, _, hb⟩, _⟩, _⟩ := h
  exact ⟨b, hb⟩

/-- Art. 5(1): a legitimate interest of the controller never makes processing lawful, nor
    unlawful: lawfulness does not depend on it (contrast GDPR Art. 6(1)(f)). -/
theorem legitimateInterest_irrelevant (o : Operation) (x : Bool) :
    lawful { o with legitimateInterest := x } = lawful o := rfl

/-- Art. 5(1) against GDPR Art. 6(1)(f): with nothing but a legitimate interest the processing is
    unlawful under the EUDPR, while the same facts make it lawful under the GDPR for a controller
    that is not a public authority acting in its tasks. -/
theorem legitimate_interest_contrast :
    lawful { time := 0, legitimateInterest := true } = false ∧
      LawfulBasis.lawful { time := 0, grounds := [.f_legitimateInterests] } = true := by
  decide

/-- Art. 10(1): special categories need an Art. 10(2) condition. -/
theorem special_needs_art10 (o : Operation) (hs : o.specialCategory = true)
    (h : lawful o = true) : ∃ c, art10Holds o c = true := by
  simp only [lawful, hs, Bool.and_eq_true, List.any_eq_true, Bool.not_true, Bool.false_or] at h
  obtain ⟨⟨_, ⟨c, _, hc⟩⟩, _⟩ := h
  exact ⟨c, hc⟩

/-- Art. 8(1) against GDPR Art. 8(1): the EUDPR age, 13, is never above a national age. -/
theorem childConsentAge_le_national (ms : MemberState) :
    childConsentAge ≤ digitalConsentAge ms := (LawfulBasis.digitalConsentAge_bounds ms).1

/-- Art. 8(1): a child old enough to consent alone under any national GDPR rule is old enough
    under the EUDPR. -/
theorem child_ok_of_national (o : Operation) (c : LawfulBasis.Consent) (ms : MemberState)
    (a : Nat) (ha : o.childAge = some a) (h : digitalConsentAge ms ≤ a) : childOk o c = true := by
  have := childConsentAge_le_national ms
  simp [childOk, ha]
  omega

/-- Art. 8(1): below 13, consent needs the holder of parental responsibility. -/
theorem under_thirteen_needs_parent (o : Operation) (c : LawfulBasis.Consent) (a : Nat)
    (ha : o.childAge = some a) (hlt : a < 13) (hp : c.parental = false) : childOk o c = false := by
  simp only [childOk, ha, hp, Bool.or_false]
  exact decide_eq_false (by unfold childConsentAge; omega)

/-- Art. 7(3): processing after withdrawal of consent has no consent basis. -/
theorem withdrawn_no_consent (o : Operation) (c : LawfulBasis.Consent) (w : Nat)
    (hc : o.consent = some c) (hw : c.withdrawnAt = some w) (ht : w ≤ o.time) :
    basisHolds o .d_consent = false := by
  simp [basisHolds, consentValid, hc, LawfulBasis.Consent.inEffect, hw]
  omega

/-! ## Rights of the data subject (Arts. 14 to 24) -/

/-- Arts. 17 to 24: the rights to which Art. 14(2) to (5) apply. -/
inductive Right where
  | access            -- Art. 17
  | rectification     -- Art. 18
  | erasure           -- Art. 19
  | restriction       -- Art. 20
  | notification      -- Art. 21
  | portability       -- Art. 22
  | objection         -- Art. 23
  | automatedDecision -- Art. 24
  deriving DecidableEq, Repr

/-- Arts. 17 to 24: the article of each right. -/
def Right.article : Right → Nat
  | .access => 17 | .rectification => 18 | .erasure => 19 | .restriction => 20
  | .notification => 21 | .portability => 22 | .objection => 23 | .automatedDecision => 24

/-- Arts. 17 to 24 against GDPR Arts. 15 to 22: the matching GDPR right (GDPR Art. 19, the
    counterpart of Art. 21, is not a right of `EuLaw.GDPR.Rights.Right`). -/
def Right.toGDPR : Right → Option Rights.Right
  | .access => some .access
  | .rectification => some .rectification
  | .erasure => some .erasure
  | .restriction => some .restriction
  | .notification => none
  | .portability => some .portability
  | .objection => some .objection
  | .automatedDecision => some .automatedDecision

/-- Art. 14(3) and (4): the time limit is that of GDPR Art. 12(3) and (4), word for word: one
    month from receipt, extendable by two further months if necessary and notified within the
    first month (`EuLaw.GDPR.Rights.deadline`, under Regulation 1182/71). -/
def responseDeadline (hol : List Date) (r : Rights.Request) : Nat := Rights.deadline hol r

/-- Art. 14(3): the reply is never due later than three months from receipt. -/
theorem responseDeadline_le_three_months (hol : List Date) (r : Rights.Request)
    (hr : r.receipt.Valid) : responseDeadline hol r ≤ periodEnd hol r.receipt (.months 3) :=
  Rights.deadline_le_three_months hol r hr

/-- Art. 14(5): for a manifestly unfounded or excessive request the controller may refuse to act;
    unlike GDPR Art. 12(5)(a), it may not charge a fee. -/
def allowedResponses (r : Rights.Request) : List Rights.Response :=
  if r.manifestlyUnfoundedOrExcessive then [.act, .refuse] else [.act]

/-- Art. 14(5) against GDPR Art. 12(5): never a fee under the EUDPR, while the GDPR allows one
    for excessive requests. -/
theorem no_fee (r : Rights.Request) : Rights.Response.actForFee ∉ allowedResponses r := by
  unfold allowedResponses; split <;> simp

/-- Art. 14(5) against GDPR Art. 12(5): the contrast on an excessive request. -/
theorem fee_contrast (r : Rights.Request) (h : r.manifestlyUnfoundedOrExcessive = true) :
    Rights.Response.actForFee ∈ Rights.allowedResponses r ∧
      Rights.Response.actForFee ∉ allowedResponses r := by
  refine ⟨?_, no_fee r⟩
  simp [Rights.allowedResponses, h]

/-- Art. 17(3): the controller provides "a copy" with no provision for a fee for further copies
    (contrast GDPR Art. 15(3)); Art. 14(5): the information and actions are free of charge. -/
def copyMayBeCharged (_r : Rights.Request) (_n : Nat) : Bool := false

/-- Art. 17(3) against GDPR Art. 15(3): the third copy may be charged under the GDPR, never under
    the EUDPR. -/
theorem copy_contrast (r : Rights.Request) :
    Rights.copyMayBeCharged r 3 = true ∧ copyMayBeCharged r 3 = false := by
  simp [Rights.copyMayBeCharged, copyMayBeCharged]

/-- Art. 19(1) and (3): erasure is due if a ground applies and no exception does. The grounds
    (a) to (f) and exceptions (a) to (e) are those of GDPR Art. 17, with Art. 23(1) for ground
    (c); the GDPR types are reused. -/
def erasureDue (gs : List Rights.ErasureGround) (es : List Rights.ErasureException) : Bool :=
  Rights.erasureDue gs es

/-- The facts relevant to Art. 22 (portability). -/
structure PortabilityCase where
  /-- The Art. 5(1) basis. -/
  basis : Basis
  /-- Art. 22(1)(a): explicit consent under Art. 10(2)(a). -/
  art10Consent : Bool := false
  /-- Art. 22(1)(b): automated processing. -/
  automated : Bool
  /-- Art. 22(1): data provided by the data subject. -/
  providedBySubject : Bool := true
  deriving DecidableEq, Repr

/-- Art. 22(1) and (3): the right to data portability applies. -/
def portabilityApplies (c : PortabilityCase) : Bool :=
  (c.basis == .d_consent || c.basis == .c_contract || c.art10Consent) && c.automated &&
    c.providedBySubject && c.basis != .a_publicTask

/-- Art. 22(3): never for processing for a task in the public interest. -/
theorem portability_not_publicTask (c : PortabilityCase) (h : c.basis = .a_publicTask) :
    portabilityApplies c = false := by
  simp [portabilityApplies, h]

/-- Art. 23: the kinds of objection. There is no direct-marketing objection (Union institutions
    may not use directories for direct marketing, Art. 38(2)). -/
inductive ObjectionKind where
  /-- Art. 23(1): grounds relating to the data subject's particular situation. -/
  | particularSituation
  /-- Art. 23(4): processing for research or statistics. -/
  | research
  deriving DecidableEq, Repr

/-- An objection under Art. 23. -/
structure Objection where
  kind : ObjectionKind
  /-- The Art. 5(1) basis of the processing objected to. -/
  basis : Basis
  /-- Art. 23(1): compelling legitimate grounds overriding the data subject's interests. -/
  compellingGrounds : Bool := false
  /-- Art. 23(1): establishment, exercise or defence of legal claims. -/
  legalClaims : Bool := false
  /-- Art. 23(4): task carried out for reasons of public interest. -/
  publicInterestTask : Bool := false
  deriving DecidableEq, Repr

/-- Art. 23(1) and (4): the controller must stop the processing. -/
def objectionSucceeds (o : Objection) : Bool :=
  match o.kind with
  | .particularSituation => o.basis == .a_publicTask && !o.compellingGrounds && !o.legalClaims
  | .research => !o.publicInterestTask

/-- Art. 23(1): an objection on grounds of the particular situation needs processing based on
    Art. 5(1)(a). -/
theorem objection_needs_publicTask (o : Objection) (hk : o.kind = .particularSituation)
    (h : objectionSucceeds o = true) : o.basis = .a_publicTask := by
  simp [objectionSucceeds, hk] at h
  exact h.1.1

/-- Art. 24(1) to (4): automated decisions follow GDPR Art. 22, with Union law in point (b) of
    Art. 24(2) and Art. 10(2)(a) or (g) for special categories; the GDPR model is reused. -/
def decisionPermitted (d : Rights.Decision) : Bool := Rights.decisionPermitted d

/-! ## Restrictions (Art. 25) -/

/-- Art. 25(1)(a) to (i): the objectives a restriction may safeguard. -/
inductive Objective where
  | a_nationalSecurity | b_criminalOffences | c_generalPublicInterest | d_internalSecurity
  | e_judicialIndependence | f_ethicsBreaches | g_monitoringFunction | h_protectionOfOthers
  | i_civilClaims
  deriving DecidableEq, Repr

/-- Art. 25(1) and (5): the instrument laying down the restriction. -/
inductive Instrument where
  /-- A legal act adopted on the basis of the Treaties. -/
  | legalAct
  /-- Internal rules of the institution, in matters relating to its operation; Art. 25(5): of
      general application, adopted at the highest level of management and published in the
      Official Journal. -/
  | internalRule (highestLevelAndPublished : Bool)
  deriving DecidableEq, Repr

/-- Art. 25(1): the provisions that may be restricted: Arts. 14 to 22, 35 and 36, and Art. 4 in
    so far as it corresponds to them. -/
def restrictable (n : Nat) : Bool := n == 4 || (14 ≤ n && n ≤ 22) || n == 35 || n == 36

/-- A restriction under Art. 25(1). -/
structure Restriction where
  instrument : Instrument
  /-- The articles restricted. -/
  articles : List Nat
  objectives : List Objective
  /-- Art. 25(1): respects the essence of the fundamental rights and freedoms. -/
  respectsEssence : Bool
  /-- Art. 25(1): necessary and proportionate in a democratic society. -/
  necessaryAndProportionate : Bool
  /-- Art. 25(2): the specific provisions, where relevant. -/
  specificProvisions : Bool := true
  deriving DecidableEq, Repr

/-- Art. 25(5): the instrument is valid. -/
def Instrument.valid : Instrument → Bool
  | .legalAct => true
  | .internalRule ok => ok

/-- Art. 25(1), (2) and (5): the restriction is valid. -/
def restrictionValid (r : Restriction) : Bool :=
  r.instrument.valid && !r.objectives.isEmpty && r.respectsEssence &&
    r.necessaryAndProportionate && r.specificProvisions && r.articles.all restrictable

/-- Art. 25(3) and (4): the purposes for which Union law may provide derogations. -/
inductive DerogationPurpose where
  /-- Art. 25(3): scientific or historical research or statistics. -/
  | research
  /-- Art. 25(4): archiving in the public interest. -/
  | archiving
  deriving DecidableEq, Repr

/-- Art. 25(3): Arts. 17, 18, 20 and 23; Art. 25(4): Arts. 17, 18, 20, 21, 22 and 23. -/
def derogable : DerogationPurpose → Nat → Bool
  | .research, n => n == 17 || n == 18 || n == 20 || n == 23
  | .archiving, n => n == 17 || n == 18 || n == 20 || n == 21 || n == 22 || n == 23

/-- Art. 25: the right not to be subject to an automated decision (Art. 24) can be neither
    restricted nor derogated from (contrast GDPR Art. 23(1), which covers GDPR Art. 22). -/
theorem art24_never_restricted :
    restrictable 24 = false ∧ ∀ p, derogable p 24 = false := by
  refine ⟨rfl, ?_⟩
  intro p; cases p <;> rfl

/-- Art. 25(1): a restriction touching Art. 24 is invalid. -/
theorem restriction_with_24_invalid (r : Restriction) (h : 24 ∈ r.articles) :
    restrictionValid r = false := by
  have : r.articles.all restrictable = false := by
    rw [List.all_eq_false]
    exact ⟨24, h, by decide⟩
  simp [restrictionValid, this]

/-- Art. 25(1): the right to object (Art. 23) can only be derogated from for research or
    archiving, never restricted under Art. 25(1). -/
theorem objection_only_derogable : restrictable 23 = false ∧ derogable .research 23 = true := by
  decide

/-- Art. 25(1): the communication to the data subject (Art. 35) can be restricted, the
    notification to the EDPS (Art. 34) cannot. -/
theorem breach_restrictions : restrictable 35 = true ∧ restrictable 34 = false := by decide

/-! ## Data protection officer (Arts. 43 and 44) -/

/-- Art. 43(1): each Union institution or body designates a data protection officer. -/
def dpoRequired (e : Entity) : Bool := e != .notUnion

/-- Art. 43(1): every Union institution or body needs a DPO, whatever its size or activity. -/
theorem dpo_always_required (e : Entity) (h : e ≠ .notUnion) : dpoRequired e = true := by
  simp [dpoRequired, h]

/-- Art. 44(8): the term of office is three to five years (renewable). -/
def dpoTermValid (years : Nat) : Bool := 3 ≤ years && years ≤ 5

/-- Art. 44(8): a dismissal of the DPO. -/
structure DpoDismissal where
  /-- The DPO no longer fulfils the conditions for the performance of the duties. -/
  noLongerFulfilsConditions : Bool
  /-- The European Data Protection Supervisor consents. -/
  edpsConsent : Bool
  deriving DecidableEq, Repr

/-- Art. 44(8): the dismissal is lawful only on that ground and with the EDPS's consent. -/
def DpoDismissal.lawful (d : DpoDismissal) : Bool := d.noLongerFulfilsConditions && d.edpsConsent

/-! ## Personal data breaches (Arts. 34 and 35) -/

/-- Art. 34(1): the first minute after the 72 hours from awareness, counted under Regulation
    1182/71 (the hour of awareness does not count). -/
def edpsDeadline (b : Breach.Breach) : Nat := (b.awareAt / 60 + 1 + 72) * 60

/-- Art. 34(1) against GDPR Art. 33(1): the EDPS deadline equals the GDPR deadline. -/
theorem edpsDeadline_eq_gdpr (b : Breach.Breach) : edpsDeadline b = Breach.deadline b := rfl

/-- Art. 34(1): a notification within 72 hours of clock time is always in time. -/
theorem within_72_onTime (b : Breach.Breach) (t : Nat) (h : t ≤ b.awareAt + 72 * 60) :
    t < edpsDeadline b := by
  unfold edpsDeadline; omega

/-- Arts. 34 and 35: what the controller must do. -/
structure Obligations where
  /-- Art. 34(1), (2), (6) and Art. 35: the obligations of GDPR Arts. 33 and 34, word for word
      with the EDPS in place of the supervisory authority. -/
  core : Breach.Obligations
  /-- Art. 34(5): inform the data protection officer (no GDPR counterpart). -/
  informDPO : Bool
  deriving DecidableEq, Repr

/-- Arts. 34 and 35: the obligations arising from a breach. -/
def obligations (b : Breach.Breach) : Obligations :=
  { core := Breach.obligations b, informDPO := true }

/-- Art. 34(1): a breach unlikely to result in a risk needs no notification to the EDPS, but is
    documented (Art. 34(6)) and reported to the DPO (Art. 34(5)). -/
theorem unlikely_breach (b : Breach.Breach) (h : b.risk = .unlikely) :
    (obligations b).core.notifyAuthority = false ∧ (obligations b).core.document = true ∧
      (obligations b).informDPO = true := by
  simp [obligations, Breach.obligations, h]

/-- Art. 34(1): a high-risk breach is always notified to the EDPS. -/
theorem highRisk_notified (b : Breach.Breach) (h : b.risk = .highRisk) :
    (obligations b).core.notifyAuthority = true := Breach.highRisk_notifies b h

/-! ## DPIA and prior consultation (Arts. 39 and 40) -/

/-- Art. 39(1), (3), (4), (5) and (10): a DPIA is required. The cases of Art. 39(3) are those of
    GDPR Art. 35(3) (with Arts. 10 and 11 for point (b)); the lists are the EDPS's
    (Art. 39(4), (5)); Art. 39(10) is `art35_10`, and "unless that legal act provides otherwise"
    is `art35_10MemberStateRequires`. The GDPR model is reused. -/
def dpiaRequired (edpsLists : DPIA.Lists) (p : DPIA.Processing) : Bool :=
  DPIA.dpiaRequired edpsLists p

/-- Art. 40(2): the EDPS gives written advice within eight weeks of receipt, extendable by six
    weeks if notified within one month, with suspension pending information; the same rule as
    GDPR Art. 36(2), so `EuLaw.GDPR.DPIA.adviceDeadline` is reused. -/
def adviceDeadline (hol : List Date) (c : DPIA.Consultation) : Nat := DPIA.adviceDeadline hol c

/-- Art. 40(2): the advice is never due after fourteen weeks from the (suspended) start. -/
theorem adviceDeadline_le_fourteen_weeks (hol : List Date) (c : DPIA.Consultation) :
    adviceDeadline hol c ≤ periodEnd hol c.start (.weeks 14) :=
  DPIA.adviceDeadline_le_fourteen_weeks hol c

/-! ## Transfers (Chapter V, Arts. 46 to 50) -/

/-- Art. 48(2) and (3): whether a safeguard of `EuLaw.GDPR.Transfers.Safeguard` is available to a
    Union institution or body. Binding corporate rules, codes of conduct and certification only
    where the processor is not a Union institution or body (Art. 48(2)(d)); point (c) standard
    clauses are those of the EDPS approved by the Commission; ad hoc clauses and administrative
    arrangements need the EDPS's authorisation (Art. 48(3)). -/
def safeguardAvailable (processorIsUnionBody : Bool) : Transfers.Safeguard → Bool
  | .publicBodiesInstrument | .commissionSCCs | .authoritySCCs => true
  | .bindingCorporateRules approved => !processorIsUnionBody && approved
  | .codeOfConduct | .certification => !processorIsUnionBody
  | .adHocClauses authorised | .administrativeArrangement authorised => authorised

/-- A transfer to a third country or international organisation (Art. 46). -/
structure Transfer where
  destination : Transfers.Destination
  importer : Transfers.Importer := {}
  date : Date
  /-- Art. 47(1): an adequacy decision under Art. 36(3) of Directive (EU) 2016/680. -/
  ledAdequacy : Bool := false
  /-- Art. 47(1): solely to allow tasks within the competence of the controller. -/
  solelyForTasks : Bool := true
  /-- Art. 48: safeguards put in place. -/
  safeguards : List Transfers.Safeguard := []
  /-- Art. 48(2)(d): the processor is a Union institution or body. -/
  processorIsUnionBody : Bool := true
  /-- Art. 48(1): enforceable data subject rights and effective legal remedies are available. -/
  rightsAndRemedies : Bool := false
  /-- Art. 50(1)(a) to (g): derogations whose facts are present (GDPR type reused). -/
  derogations : List Transfers.Derogation := []
  /-- Art. 50(2): activities in the exercise of public powers. -/
  publicPowers : Bool := false
  /-- Art. 50(4): Union law authorises the transfer of the entire register or of entire
      categories of its data. -/
  wholeRegisterAuthorised : Bool := false
  deriving Repr

/-- Art. 47(1): an adequacy decision under GDPR Art. 45(3) (the list of
    `EuLaw.GDPR.Transfers.adequacyDecisions`) or Directive 2016/680 Art. 36(3) covers the
    transfer. -/
def adequate (t : Transfer) : Bool :=
  ((Transfers.adequacyFor t.destination t.importer t.date).isSome || t.ledAdequacy) &&
    t.solelyForTasks

/-- Art. 48(1): an available safeguard, and rights and remedies. -/
def safeguarded (t : Transfer) : Bool :=
  t.safeguards.any (safeguardAvailable t.processorIsUnionBody) && t.rightsAndRemedies

/-- Art. 50(1), (3) and (4): the conditions attached to each point. As under GDPR Art. 49(1), (2)
    and (4), except that the entire register may be transferred where Union law authorises it
    (Art. 50(4)). -/
def derogationConditionsMet (t : Transfer) : Transfers.Derogation → Bool
  | .publicRegister entire => !entire || t.wholeRegisterAuthorised
  | d => d.conditionsMet

/-- Art. 50(1) to (4): the derogation's conditions are met, and points (a) to (c) are not used in
    the exercise of public powers (Art. 50(2)). -/
def derogationApplies (t : Transfer) (d : Transfers.Derogation) : Bool :=
  derogationConditionsMet t d && !(t.publicPowers && d.privateOnly)

/-- Art. 50(1): only in the absence of adequacy and of appropriate safeguards. -/
def art50Available (t : Transfer) : Bool :=
  !adequate t && !safeguarded t && t.derogations.any (derogationApplies t)

/-- Arts. 46 to 50: the transfer complies with Chapter V. -/
def transferLawful (t : Transfer) : Bool := adequate t || safeguarded t || art50Available t

/-- Art. 50: without adequacy, safeguards or a derogation of Art. 50(1)(a) to (g), a transfer is
    unlawful: there is no "compelling legitimate interests" derogation as in GDPR Art. 49(1)
    second subparagraph. -/
theorem no_ground_unlawful (t : Transfer) (ha : adequate t = false) (hs : safeguarded t = false)
    (hd : t.derogations = []) : transferLawful t = false := by
  simp [transferLawful, art50Available, ha, hs, hd]

/-- Art. 50(2): explicit consent is no derogation in the exercise of public powers. -/
theorem publicPowers_no_consent (t : Transfer) (h : t.publicPowers = true) (b : Bool) :
    derogationApplies t (.explicitConsent b) = false := by
  simp [derogationApplies, h, Transfers.Derogation.privateOnly]

/-- Art. 50(4) against GDPR Art. 49(2): a transfer of the entire register authorised by Union law
    qualifies under the EUDPR, never under the GDPR. -/
theorem whole_register_contrast (t : Transfer) (h : t.wholeRegisterAuthorised = true) :
    derogationConditionsMet t (.publicRegister true) = true ∧
      Transfers.Derogation.conditionsMet (.publicRegister true) = false := by
  simp [derogationConditionsMet, h, Transfers.Derogation.conditionsMet]

/-- Art. 48(2)(d): binding corporate rules are no safeguard where the processor is a Union
    institution or body. -/
theorem bcr_not_for_union_processor (b : Bool) :
    safeguardAvailable true (.bindingCorporateRules b) = false := by
  simp [safeguardAvailable]

/-! ## EDPS (Arts. 53 and 58) -/

/-- Art. 53(1): the EDPS is appointed for five years. -/
def edpsTermYears : Nat := 5

/-- Art. 53(3): the term is renewable once, so at most two terms. -/
def edpsMaxTerms : Nat := 2

/-- Art. 53(1) and (3): at most ten years in office. -/
theorem edps_max_years : edpsTermYears * edpsMaxTerms = 10 := rfl

/-- Art. 58(2)(a) to (j): the corrective powers of the EDPS. -/
inductive CorrectivePower where
  | a_warning | b_reprimand | c_referral | d_orderToComplyWithRequest | e_orderCompliance
  | f_orderCommunicateBreach | g_limitationOrBan | h_orderRectificationErasure | i_fine
  | j_suspendDataFlows
  deriving DecidableEq, Repr

/-- Art. 58(2)(i) and Art. 66(1): non-compliance with an order under points (d) to (h) and (j)
    may be fined. -/
def CorrectivePower.fineEnforceable : CorrectivePower → Bool
  | .d_orderToComplyWithRequest | .e_orderCompliance | .f_orderCommunicateBreach
  | .g_limitationOrBan | .h_orderRectificationErasure | .j_suspendDataFlows => true
  | _ => false

/-- Art. 66(1): warnings, reprimands and referrals are never enforced by a fine. -/
theorem warning_reprimand_not_fineable :
    CorrectivePower.a_warning.fineEnforceable = false ∧
      CorrectivePower.b_reprimand.fineEnforceable = false ∧
        CorrectivePower.c_referral.fineEnforceable = false := by decide

/-! ## Remedies (Arts. 63 to 65) -/

/-- A complaint lodged with the EDPS (Art. 63(1)). -/
structure Complaint where
  lodged : Date
  /-- Art. 63(3): the day the EDPS handled it or informed the complainant, if any. -/
  informedOn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 63(3): last day of the three months (Regulation 1182/71). -/
def complaintDeadline (hol : List Date) (c : Complaint) : Nat := periodEnd hol c.lodged (.months 3)

/-- Art. 63(3): on `today`, the EDPS is deemed to have adopted a negative decision, which can be
    challenged before the Court of Justice (Art. 64(2)). -/
def deemedNegative (hol : List Date) (c : Complaint) (today : Date) : Bool :=
  decide (complaintDeadline hol c < today.toDays) &&
    match c.informedOn with
    | none => true
    | some d => decide (complaintDeadline hol c < d.toDays)

/-- Art. 63(3): a complainant informed within the three months never faces a deemed negative
    decision. -/
theorem informed_in_time_not_deemed (hol : List Date) (c : Complaint) (d today : Date)
    (hi : c.informedOn = some d) (hd : d.toDays ≤ complaintDeadline hol c) :
    deemedNegative hol c today = false := by
  simp [deemedNegative, hi]
  omega

/-- Art. 65: compensation from the institution for material or non-material damage caused by an
    infringement. -/
def compensationDue (infringement materialDamage nonMaterialDamage : Bool) : Bool :=
  infringement && (materialDamage || nonMaterialDamage)

/-! ## Administrative fines (Art. 66) -/

/-- Art. 66(2) and (3): the two tiers. -/
inductive Tier where
  /-- Art. 66(2). -/
  | lower
  /-- Art. 66(3). -/
  | upper
  deriving DecidableEq, Repr

/-- Art. 66(2) and (3): the tier of an infringement of the given article. -/
def tierOf (n : Nat) : Option Tier :=
  if n = 8 ∨ n = 12 ∨ (27 ≤ n ∧ n ≤ 35) ∨ n = 39 ∨ n = 40 ∨ n = 43 ∨ n = 44 ∨ n = 45 then
    some .lower
  else if n = 4 ∨ n = 5 ∨ n = 7 ∨ n = 10 ∨ (14 ≤ n ∧ n ≤ 24) ∨ (46 ≤ n ∧ n ≤ 50) then
    some .upper
  else none

/-- Art. 66(2) and (3): the cap per infringement, in cents (EUR 25 000 and EUR 50 000). -/
def Tier.perInfringement : Tier → Nat
  | .lower => 2500000
  | .upper => 5000000

/-- Art. 66(2) and (3): the cap per year, in cents (EUR 250 000 and EUR 500 000). -/
def Tier.annual : Tier → Nat
  | .lower => 25000000
  | .upper => 50000000

/-- Art. 66(2) and (3): the annual cap is ten times the cap per infringement. -/
theorem annual_ten_times (t : Tier) : t.annual = 10 * t.perInfringement := by cases t <;> rfl

/-- Art. 66 against GDPR Art. 83(4) and (5): the GDPR static maximum (in euros) is 400 times the
    EUDPR cap per infringement (in cents, so 4 times in these units). -/
theorem gdpr_fixed_400_times :
    Fines.Tier.fixed .lower * 100 = 400 * Tier.perInfringement .lower ∧
      Fines.Tier.fixed .upper * 100 = 400 * Tier.perInfringement .upper := by decide

/-- Art. 66(1): an infringement by a Union institution or body, in the year considered. -/
structure Infringement where
  /-- The article infringed. -/
  article : Nat
  /-- Art. 66(1): the institution failed to comply with an EDPS order under Art. 58(2)(d) to (h)
      or (j). -/
  orderNotComplied : Bool
  /-- The amount the EDPS would set under the criteria of Art. 66(1)(a) to (h), in cents. -/
  proposed : Nat
  deriving DecidableEq, Repr

/-- Art. 66(1) to (3): the tier, if the infringement can be fined at all. -/
def Infringement.fineable (i : Infringement) : Option Tier :=
  if i.orderNotComplied then tierOf i.article else none

/-- Helper for Art. 66(2) and (3): the amount actually imposed, within the cap per infringement
    and what is left of the annual cap. -/
def step (proposed per remaining : Nat) : Nat := min proposed (min per remaining)

/-- Art. 66(2) and (3), cumulation over a year: the fines imposed in order on one institution,
    each tagged with its tier; `rl` and `ru` are what is left of the annual caps. -/
def imposeYear (rl ru : Nat) : List Infringement → List (Option Tier × Nat)
  | [] => []
  | i :: is =>
    match i.fineable with
    | none => (none, 0) :: imposeYear rl ru is
    | some .lower =>
      let x := step i.proposed Tier.lower.perInfringement rl
      (some .lower, x) :: imposeYear (rl - x) ru is
    | some .upper =>
      let x := step i.proposed Tier.upper.perInfringement ru
      (some .upper, x) :: imposeYear rl (ru - x) is

/-- Art. 66(2) and (3): the fines of a calendar year, starting from the full annual caps. -/
def finesInYear (infs : List Infringement) : List (Option Tier × Nat) :=
  imposeYear Tier.lower.annual Tier.upper.annual infs

/-- Art. 66: the total imposed in a tier. -/
def tierTotal (t : Tier) : List (Option Tier × Nat) → Nat
  | [] => 0
  | (o, x) :: fs => (if o = some t then x else 0) + tierTotal t fs

/-- Art. 66: the total imposed. -/
def total : List (Option Tier × Nat) → Nat
  | [] => 0
  | (_, x) :: fs => x + total fs

/-- Helper for Art. 66(2) and (3): the amount imposed never exceeds what is left. -/
theorem step_le_remaining (a p r : Nat) : step a p r ≤ r :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)

/-- Helper for Art. 66(2) and (3): the amount imposed never exceeds the cap per infringement. -/
theorem step_le_per (a p r : Nat) : step a p r ≤ p :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

/-- Art. 66(2): the lower-tier fines never exceed what is left of the annual cap. -/
theorem tierTotal_lower_le (l : List Infringement) :
    ∀ rl ru, tierTotal .lower (imposeYear rl ru l) ≤ rl := by
  induction l with
  | nil => intro rl ru; simp [imposeYear, tierTotal]
  | cons i is ih =>
    intro rl ru
    unfold imposeYear
    cases i.fineable with
    | none => simpa [tierTotal] using ih rl ru
    | some t =>
      cases t with
      | lower =>
        have h1 := step_le_remaining i.proposed Tier.lower.perInfringement rl
        have h2 := ih (rl - step i.proposed Tier.lower.perInfringement rl) ru
        simp only [tierTotal, ↓reduceIte]
        omega
      | upper =>
        have h2 := ih rl (ru - step i.proposed Tier.upper.perInfringement ru)
        simpa [tierTotal] using h2

/-- Art. 66(3): the upper-tier fines never exceed what is left of the annual cap. -/
theorem tierTotal_upper_le (l : List Infringement) :
    ∀ rl ru, tierTotal .upper (imposeYear rl ru l) ≤ ru := by
  induction l with
  | nil => intro rl ru; simp [imposeYear, tierTotal]
  | cons i is ih =>
    intro rl ru
    unfold imposeYear
    cases i.fineable with
    | none => simpa [tierTotal] using ih rl ru
    | some t =>
      cases t with
      | lower =>
        have h2 := ih (rl - step i.proposed Tier.lower.perInfringement rl) ru
        simpa [tierTotal] using h2
      | upper =>
        have h1 := step_le_remaining i.proposed Tier.upper.perInfringement ru
        have h2 := ih rl (ru - step i.proposed Tier.upper.perInfringement ru)
        simp only [tierTotal, ↓reduceIte]
        omega

/-- Art. 66(2) and (3): in a year, the fines of each tier never exceed its annual cap
    (EUR 250 000 and EUR 500 000), however many infringements there are. -/
theorem finesInYear_within_annual (l : List Infringement) :
    tierTotal .lower (finesInYear l) ≤ Tier.lower.annual ∧
      tierTotal .upper (finesInYear l) ≤ Tier.upper.annual :=
  ⟨tierTotal_lower_le l _ _, tierTotal_upper_le l _ _⟩

/-- Helper for Art. 66: the total is the sum of the two tiers (unfined entries count zero). -/
theorem total_eq (fs : List (Option Tier × Nat)) (h : ∀ f ∈ fs, f.1 = none → f.2 = 0) :
    total fs = tierTotal .lower fs + tierTotal .upper fs := by
  induction fs with
  | nil => rfl
  | cons f fs ih =>
    obtain ⟨o, x⟩ := f
    have ih' := ih (fun g hg => h g (List.mem_cons_of_mem _ hg))
    have hx := h (o, x) (List.mem_cons_self ..)
    cases o with
    | none => simp_all [total, tierTotal]
    | some t => cases t <;> simp [total, tierTotal, ih'] <;> omega

/-- Helper for Art. 66(1): entries without a tier are zero. -/
theorem imposeYear_none_zero (l : List Infringement) :
    ∀ rl ru, ∀ f ∈ imposeYear rl ru l, f.1 = none → f.2 = 0 := by
  induction l with
  | nil => intro rl ru f hf; simp [imposeYear] at hf
  | cons i is ih =>
    intro rl ru f hf hn
    unfold imposeYear at hf
    cases hi : i.fineable with
    | none =>
      rw [hi] at hf
      rcases List.mem_cons.mp hf with h | h
      · subst h; rfl
      · exact ih rl ru f h hn
    | some t =>
      rw [hi] at hf
      cases t with
      | lower =>
        rcases List.mem_cons.mp hf with h | h
        · subst h; simp at hn
        · exact ih _ ru f h hn
      | upper =>
        rcases List.mem_cons.mp hf with h | h
        · subst h; simp at hn
        · exact ih rl _ f h hn

/-- Art. 66(2) and (3): the total fines of a year never exceed EUR 750 000. -/
theorem finesInYear_total_le (l : List Infringement) : total (finesInYear l) ≤ 75000000 := by
  have h := finesInYear_within_annual l
  have hc : Tier.lower.annual + Tier.upper.annual = 75000000 := rfl
  unfold finesInYear at h ⊢
  rw [total_eq _ (imposeYear_none_zero l _ _)]
  omega

/-- Art. 66(2) and (3), non-vacuity witness: ten lower-tier and ten upper-tier infringements,
    each proposed at its cap, reach both annual caps, EUR 750 000 in all. Under the other reading
    of a single annual cap of EUR 500 000 that year would be over the cap. -/
theorem total_may_exceed_upper_annual :
    total (finesInYear (List.replicate 10 ⟨34, true, 2500000⟩ ++
      List.replicate 10 ⟨5, true, 5000000⟩)) = 75000000 ∧ Tier.upper.annual < 75000000 := by
  decide

/-- Art. 66(2) and (3): each fine is within the cap per infringement of its tier. -/
theorem imposeYear_le_per (l : List Infringement) :
    ∀ rl ru, ∀ f ∈ imposeYear rl ru l, f.2 ≤ Tier.upper.perInfringement ∧
      (f.1 = some .lower → f.2 ≤ Tier.lower.perInfringement) := by
  induction l with
  | nil => intro rl ru f hf; simp [imposeYear] at hf
  | cons i is ih =>
    intro rl ru f hf
    unfold imposeYear at hf
    cases hi : i.fineable with
    | none =>
      rw [hi] at hf
      rcases List.mem_cons.mp hf with h | h
      · subst h; simp [Tier.perInfringement]
      · exact ih rl ru f h
    | some t =>
      rw [hi] at hf
      cases t with
      | lower =>
        rcases List.mem_cons.mp hf with h | h
        · subst h
          have := step_le_per i.proposed Tier.lower.perInfringement rl
          simp only [Tier.perInfringement] at this ⊢
          exact ⟨by omega, fun _ => this⟩
        · exact ih _ ru f h
      | upper =>
        rcases List.mem_cons.mp hf with h | h
        · subst h
          have := step_le_per i.proposed Tier.upper.perInfringement ru
          exact ⟨this, fun h => by simp at h⟩
        · exact ih rl _ f h

/-- Art. 66(1): without a failure to comply with an EDPS order, no fine. -/
theorem no_order_no_fine (i : Infringement) (h : i.orderNotComplied = false) :
    i.fineable = none := by
  simp [Infringement.fineable, h]

/-- Art. 66(4): the cap for several infringements in the same or linked processing operations:
    the cap per infringement of the gravest one. -/
def linkedCap (articles : List Nat) : Nat :=
  articles.foldr (fun n acc => max ((tierOf n).elim 0 Tier.perInfringement) acc) 0

/-- Art. 66(4): linked infringements never cost more than EUR 50 000 together. -/
theorem linkedCap_le (articles : List Nat) : linkedCap articles ≤ 5000000 := by
  induction articles with
  | nil => simp [linkedCap]
  | cons n ns ih =>
    simp only [linkedCap, List.foldr_cons] at ih ⊢
    apply Nat.max_le.mpr
    refine ⟨?_, ih⟩
    cases tierOf n with
    | none => simp
    | some t => cases t <;> simp [Tier.perInfringement]

/-- Art. 64(3): the Court of Justice may cancel, reduce or increase a fine, within the limits of
    Art. 66. -/
def courtMayFix (t : Tier) (amount : Nat) : Bool := decide (amount ≤ t.perInfringement)

/-! ## Chapter IX: operational personal data (Arts. 70 to 95) -/

/-- An operational processing operation (Art. 70). -/
structure OperationalProcessing where
  /-- Art. 72(1): necessary for a task under Chapter 4 or 5 of Title V of Part Three TFEU. -/
  necessaryForTask : Bool
  /-- Art. 72(1): based on Union law. -/
  basedOnUnionLaw : Bool
  /-- Consent of the data subject, if given: not a basis under Art. 72(1). -/
  consent : Bool := false
  /-- Art. 76(1): special categories of operational personal data. -/
  specialCategory : Bool := false
  /-- Art. 76(1): strictly necessary for operational purposes, within the mandate, with
      appropriate safeguards. -/
  strictlyNecessaryWithSafeguards : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 72(1) and 76(1): the operational processing is lawful. -/
def operationalLawful (p : OperationalProcessing) : Bool :=
  p.necessaryForTask && p.basedOnUnionLaw &&
    (!p.specialCategory || p.strictlyNecessaryWithSafeguards)

/-- Art. 72(1): consent can never replace a task based on Union law. -/
theorem operational_consent_irrelevant (p : OperationalProcessing) (b : Bool) :
    operationalLawful { p with consent := b } = operationalLawful p := rfl

/-- Art. 72(1): without a Union-law basis, operational processing is unlawful even with
    consent. -/
theorem operational_needs_union_law (p : OperationalProcessing) (h : p.basedOnUnionLaw = false) :
    operationalLawful p = false := by
  simp [operationalLawful, h]

/-- Art. 78(3): the controller replies in writing within three months of receipt, with no
    extension. -/
def operationalRightsDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 3)

/-- Art. 78(3) against Art. 14(3): the general deadline, even extended, is never later than the
    Chapter IX deadline. -/
theorem general_le_operational (hol : List Date) (r : Rights.Request) (hr : r.receipt.Valid) :
    responseDeadline hol r ≤ operationalRightsDeadline hol r.receipt :=
  responseDeadline_le_three_months hol r hr

/-- Art. 88(2): logs are deleted after three years, unless required for ongoing control. -/
def logDeletionDate (created : Date) : Date := created.addMonths 36

/-- A prior consultation under Art. 90. -/
structure OperationalConsultation where
  received : Date
  /-- Art. 90(4): the day the EDPS informed the controller of an extension, if any. -/
  extensionNotifiedOn : Option Date := none
  deriving DecidableEq, Repr

/-- Art. 90(4): the extension is notified within one month of receipt. -/
def OperationalConsultation.extended (hol : List Date) (c : OperationalConsultation) : Bool :=
  match c.extensionNotifiedOn with
  | some d => decide (d.toDays ≤ periodEnd hol c.received (.months 1))
  | none => false

/-- Art. 90(4): six weeks, or six weeks and a month with the extension (no suspension clause,
    unlike Art. 40(2)). -/
def operationalAdviceDeadline (hol : List Date) (c : OperationalConsultation) : Nat :=
  if c.extended hol then periodEnd hol (c.received.addDays 42) (.months 1)
  else periodEnd hol c.received (.weeks 6)

/-- Art. 90(4) against Art. 40(2): without extension, the Chapter IX advice is due no later than
    the end of the eight weeks of Art. 40(2), counted from the same receipt. -/
theorem operational_base_le_eight_weeks (hol : List Date) (received : Date) :
    operationalAdviceDeadline hol { received } ≤ periodEnd hol received (.weeks 8) := by
  simp only [operationalAdviceDeadline, OperationalConsultation.extended, Bool.false_eq_true,
    ↓reduceIte]
  exact DPIA.periodEnd_weeks_mono hol received (by decide) (by decide)

/-- Art. 92(1): breaches of operational data are notified to the EDPS within the same 72 hours as
    under Art. 34(1). -/
def operationalBreachDeadline (b : Breach.Breach) : Nat := edpsDeadline b

/-- Art. 92(1) against GDPR Art. 33(1): the same deadline. -/
theorem operationalBreachDeadline_eq_gdpr (b : Breach.Breach) :
    operationalBreachDeadline b = Breach.deadline b := rfl

/-- Art. 94(1): grounds for transferring operational data to a third-country authority or an
    international organisation. -/
structure OperationalTransfer where
  /-- Art. 94(1): necessary for the performance of the controller's tasks. -/
  necessary : Bool
  /-- Art. 94(1)(a): adequacy decision under Art. 36(3) of Directive (EU) 2016/680. -/
  ledAdequacy : Bool := false
  /-- Art. 94(1)(b): international agreement under Art. 218 TFEU with adequate safeguards. -/
  internationalAgreement : Bool := false
  /-- Art. 94(1)(c): cooperation agreement concluded before the date of application of the
      establishing act. -/
  priorCooperationAgreement : Bool := false
  deriving DecidableEq, Repr

/-- Art. 94(1): the transfer is lawful. -/
def operationalTransferLawful (t : OperationalTransfer) : Bool :=
  t.necessary && (t.ledAdequacy || t.internationalAgreement || t.priorCooperationAgreement)

end EuLaw.GDPR.EUDPR
