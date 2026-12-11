import EuLawLean.InternalMarket.ServicesDirective
import EuLawLean.Institutions.Population2026

/-!
# Directive 77/249/EEC: lawyers' freedom to provide services

Council Directive 77/249/EEC of 22 March 1977 to facilitate the effective exercise by lawyers of
freedom to provide services, OJ L 78, 26.3.1977, p. 17, ELI
<http://data.europa.eu/eli/dir/1977/249/oj>, CELEX 31977L0249. Version used: the consolidated text
01977L0249-20130701, retrieved from CELLAR on 11 December 2026. It includes the titles added by the
Acts of Accession of Greece (1979), Spain and Portugal (1985), Austria, Finland and Sweden (1994)
and of the ten States of 2003, by Directive 2006/100/EC (Bulgaria, Romania) and by Directive
2013/25/EU (Croatia). CELLAR records no amending act after Directive 2013/25/EU, so the
consolidated text is the text in force. No proposal amending the Directive is modelled.

The Directive is one of the matters excluded from Art. 16 of the Services Directive 2006/123/EC by
its Art. 17(4); `services_directive_defers` reuses `ServicesDirective.art17_derogated` for that.
Establishment of lawyers (Directive 98/5/EC) is a separate module.

## Checked figures and rules

* Art. 1(1): the Directive covers the activities of lawyers pursued by way of provision of
  services; Member States may reserve to prescribed categories of lawyers the preparation of
  formal documents for obtaining title to administer estates of deceased persons and the drafting
  of formal documents creating or transferring interests in land.
* Art. 1(2): the designations of 28 States (the 27 Member States and the United Kingdom), as
  listed in the consolidated text, including "Avocat-avoué" for Luxembourg, "Komerčný právnik"
  for Slovakia, "Radca prawny" for Poland and "Prokuratur Legali" for Malta.
* Art. 2: every Member State recognises as a lawyer any person listed in Art. 1(2).
* Art. 3: the lawyer uses his home title, in a language of the home State, with an indication of
  the professional organisation or court by which or before which he is authorised.
* Art. 4(1): representation in legal proceedings or before public authorities is pursued under
  the conditions for established lawyers, except conditions of residence or of registration with
  a professional organisation.
* Art. 4(2): the host rules of professional conduct apply to those activities, without prejudice
  to the obligations in the home State.
* Art. 4(3): the United Kingdom and Irish split between the rules for solicitors and those for
  barristers (and advocates).
* Art. 4(4): other activities stay under the home conditions and rules; host rules bind only if
  capable of being observed by a non-established lawyer and objectively justified.
* Art. 5: for representation in legal proceedings, a Member State may require introduction to the
  presiding judge and the President of the Bar, and work in conjunction with a local lawyer
  practising before the judicial authority (or an avoué or procuratore).
* Art. 6: lawyers in salaried employment may be excluded from representing their employer in legal
  proceedings in so far as established lawyers may not do so.
* Art. 7(1): the host authority may request proof of qualifications; Art. 7(2): it determines the
  consequences of non-compliance with Art. 4 under its own rules, may obtain professional
  information and notifies the home authority of any decision.
* Art. 8: transposition within two years of notification, information of the Commission and
  communication of the main national provisions; Art. 9: addressed to the Member States.

Not modelled: the confidentiality of the exchanges (Art. 7(2), last sentence), the local
lawyer's being answerable to the judicial authority (Art. 5, second indent), the limits of
Art. 56 TFEU on the beneficiaries and the actual date of notification (Art. 8(1)).

## Case law (operative parts read on CELLAR in this run)

* Case 427/85 Commission v Germany, operative part point 1: Germany failed to fulfil its
  obligations by requiring work in conjunction with a German lawyer where German law requires no
  representation by a lawyer, by requiring that the German lawyer be himself the authorised
  representative or defending counsel, by not allowing the visiting lawyer to appear at the oral
  proceedings unless accompanied, by unjustified requirements on proof of the co-involvement of
  the two lawyers, by requiring without exception accompaniment for visits to a person in custody
  and correspondence only through the German lawyer, and by the rule of territorial exclusivity of
  para. 52(2) of the Bundesrechtsanwaltsordnung.
* Case C-294/89 Commission v France, operative part point 1 and paras. 11, 28 and 37: French
  nationals practising as lawyers in another Member State benefit from the Directive in France;
  conjunction may not be required before authorities with no judicial function nor where French
  law does not make the assistance of a lawyer compulsory; the rule of territorial exclusivity
  cannot be applied to lawyers providing services, who may not be required to retain a member of
  the local Bar to plead or carry out the procedural formalities.

## Assumptions

* Art. 1(2): the extracted consolidated text gives the list without its introductory words; the
  list is read, as in C-294/89 paras. 3 and 11, as the designations under which a person must be
  entitled to pursue his professional activities to be a lawyer within the Directive.
* Art. 1(2): the Finnish entry reads "AsianajajaAdvokat" in the extracted text; it is read as the
  two designations "Asianajaja" and "Advokat" (Finnish and Swedish). The Bulgarian entry begins
  with a Latin capital A in the extracted text; it is written here in Cyrillic, "Адвокат". The
  Belgian entry is split into its French and Dutch forms, "Avocat" and "Advocaat"; entries written
  "X/Y" are read as two designations.
* The United Kingdom is still listed in Art. 1(2) and named in Art. 4(3), but it is no longer a
  Member State; `State.isMemberState` is false for it, so its lawyers are not recognised and the
  United Kingdom is never a host. Art. 4(3) is modelled as written and is spent in practice.
* Art. 2: the host must be a Member State other than the one whose title the lawyer uses
  (provision of services). Nationality is not an input: C-294/89 (operative part, first indent,
  para. 11) holds that the host's own nationals practising under a listed title in another
  Member State are covered. The limits of Art. 56 TFEU on the beneficiaries are not modelled.
* Art. 1(1): a reservation made by the host excludes the visiting lawyer from the reserved
  activity (he is not of the prescribed category).
* Art. 4(1): "representation of a client in legal proceedings or before public authorities"
  covers the two representation activities; advice, drafting and other activities fall under
  Art. 4(4). Arts. 5 and 6 cover legal proceedings only.
* Art. 4(4): the topics listed ("especially") are illustrative; the two conditions of the last
  sentence are read as applying to every host rule that binds a lawyer pursuing other activities.
  Whether a rule can be observed and is objectively justified is a Boolean input.
* Art. 5: two readings. `Reading.text` allows any conjunction requirement with a lawyer
  practising before the judicial authority; `Reading.caseLaw` adds the
  limits of 427/85 and C-294/89. The territorial exclusivity rule is treated as a condition of
  Art. 4(1) that the case law excludes. `caseLaw_stricter` proves the case-law reading never more
  permissive, `readings_differ` that the readings differ.
* Art. 3: the language condition is captured by membership of the Art. 1(2) list, whose
  designations are in a language of the home State.
* Art. 8(1): the date of notification of the Directive is not in the text read; it is a
  parameter. The two years are counted with Regulation 1182/71 (Art. 3(2)(c), (4)).
-/

namespace EuLaw.InternalMarket.LawyersServices

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1(2): the States and their designations -/

/-- Art. 1(2): the States whose designations are listed, in the order of the list. The United
    Kingdom is still listed in the consolidated text. -/
inductive State where
  | belgium | denmark | germany | france | ireland | italy | luxembourg | netherlands
  | unitedKingdom | greece | spain | portugal | austria | finland | sweden | czechia | estonia
  | cyprus | latvia | lithuania | hungary | malta | poland | slovenia | slovakia | bulgaria
  | romania | croatia
  deriving DecidableEq, Repr

open State

/-- Art. 1(2): every State listed, in the order of the list. -/
def State.all : List State :=
  [belgium, denmark, germany, france, ireland, italy, luxembourg, netherlands, unitedKingdom,
   greece, spain, portugal, austria, finland, sweden, czechia, estonia, cyprus, latvia, lithuania,
   hungary, malta, poland, slovenia, slovakia, bulgaria, romania, croatia]

/-- Arts. 1(2), 2 and 9: whether the State is a Member State today (see the assumptions on the
    United Kingdom). -/
def State.isMemberState : State → Bool
  | unitedKingdom => false
  | _ => true

/-- Art. 1(2): the designations under which a person is entitled to pursue his professional
    activities as a lawyer in each State, as listed (see the assumptions for split entries). -/
def titles : State → List String
  | belgium => ["Avocat", "Advocaat"]
  | denmark => ["Advokat"]
  | germany => ["Rechtsanwalt"]
  | france => ["Avocat"]
  | ireland => ["Barrister", "Solicitor"]
  | italy => ["Avvocato"]
  | luxembourg => ["Avocat-avoué"]
  | netherlands => ["Advocaat"]
  | unitedKingdom => ["Advocate", "Barrister", "Solicitor"]
  | greece => ["Δικηγόρος"]
  | spain => ["Abogado"]
  | portugal => ["Advogado"]
  | austria => ["Rechtsanwalt"]
  | finland => ["Asianajaja", "Advokat"]
  | sweden => ["Advokat"]
  | czechia => ["Advokát"]
  | estonia => ["Vandeadvokaat"]
  | cyprus => ["Δικηγόρος"]
  | latvia => ["Zvērināts advokāts"]
  | lithuania => ["Advokatas"]
  | hungary => ["Ügyvéd"]
  | malta => ["Avukat", "Prokuratur Legali"]
  | poland => ["Adwokat", "Radca prawny"]
  | slovenia => ["Odvetnik", "Odvetnica"]
  | slovakia => ["Advokát", "Komerčný právnik"]
  | bulgaria => ["Адвокат"]
  | romania => ["Avocat"]
  | croatia => ["Odvjetnik", "Odvjetnica"]

/-- Art. 1(2): the list names every State of the enumeration. -/
theorem State.mem_all (s : State) : s ∈ State.all := by
  cases s <;> simp [State.all]

/-- Art. 1(2): 28 States are listed, of which 27 are Member States. -/
theorem State.all_counts :
    State.all.length = 28 ∧ (State.all.filter State.isMemberState).length = 27 := by
  decide

/-- Art. 1(2): the title list is complete: every listed State, hence every Member State, has at
    least one designation. -/
theorem titles_nonempty (s : State) : titles s ≠ [] := by
  cases s <;> simp [titles]

/-- Art. 1(2): the place of each Member State of `EuLaw.Institutions.MemberState` in the list. -/
def ofMemberState : EuLaw.Institutions.MemberState → State
  | .germany => germany | .france => france | .italy => italy | .spain => spain
  | .poland => poland | .romania => romania | .netherlands => netherlands
  | .belgium => belgium | .czechia => czechia | .portugal => portugal | .sweden => sweden
  | .greece => greece | .hungary => hungary | .austria => austria | .bulgaria => bulgaria
  | .denmark => denmark | .finland => finland | .slovakia => slovakia | .ireland => ireland
  | .croatia => croatia | .lithuania => lithuania | .slovenia => slovenia | .latvia => latvia
  | .estonia => estonia | .cyprus => cyprus | .luxembourg => luxembourg | .malta => malta

/-- Art. 1(2): the title list is complete for all 27 Member States of the repository's list: each
    is listed, as a Member State, with at least one designation. -/
theorem complete_for_member_states (m : EuLaw.Institutions.MemberState) :
    (ofMemberState m).isMemberState = true ∧ titles (ofMemberState m) ≠ [] := by
  cases m <;> simp [ofMemberState, State.isMemberState, titles]

/-- Art. 1(2): every Member State has at least one designation. -/
theorem memberState_has_title (s : State) (_ : s.isMemberState = true) :
    ∃ t, t ∈ titles s := by
  cases s <;> simp [titles]

/-! ## Arts. 1(2) and 2: who is a lawyer -/

/-- Art. 1(2): a person entitled to pursue his professional activities in the State `home` under
    the designation `title`. `employed`: in the salaried employment of a public or private
    undertaking (Art. 6). Nationality is not an input (Art. 2, C-294/89). -/
structure Lawyer where
  home : State
  title : String
  employed : Bool := false
  deriving DecidableEq, Repr

/-- Art. 1(2): the person is a lawyer within the Directive: his title is listed for a Member
    State. -/
def Lawyer.isListed (l : Lawyer) : Bool :=
  l.home.isMemberState && (titles l.home).contains l.title

/-- Art. 2: the Member State `host` recognises the person as a lawyer for the activities of
    Art. 1(1), when he comes from another Member State. -/
def recognised (host : State) (l : Lawyer) : Bool :=
  host.isMemberState && decide (host ≠ l.home) && l.isListed

/-- Art. 2: recognition depends only on the host, the home State and the title. -/
theorem recognised_iff (host : State) (l : Lawyer) :
    recognised host l = true ↔
      host.isMemberState = true ∧ host ≠ l.home ∧ l.home.isMemberState = true ∧
        l.title ∈ titles l.home := by
  simp [recognised, Lawyer.isListed, and_assoc]

/-! ## Art. 1(1): activities and the reservations -/

/-- Arts. 1(1), 4 and 5: the activities a lawyer may pursue by way of services. -/
inductive Activity where
  /-- Arts. 4(1) and 5: representation of a client in legal proceedings. -/
  | legalProceedings
  /-- Art. 4(1): representation of a client before public authorities. -/
  | publicAuthorities
  /-- Art. 1(1): formal documents for obtaining title to administer estates of deceased
      persons. -/
  | estateDocuments
  /-- Art. 1(1): formal documents creating or transferring interests in land. -/
  | landDocuments
  /-- Art. 4(4): legal advice and the other activities. -/
  | advice
  deriving DecidableEq, Repr

/-- Art. 4(1): the activity is representation (in legal proceedings or before public
    authorities). -/
def Activity.isRepresentation : Activity → Bool
  | .legalProceedings | .publicAuthorities => true
  | _ => false

/-- Arts. 5 and 6: the activity is representation in legal proceedings. -/
def Activity.isProceedings : Activity → Bool
  | .legalProceedings => true
  | _ => false

/-- Art. 1(1), second sentence: the activities a Member State may reserve to prescribed
    categories of lawyers. -/
def Activity.reservable : Activity → Bool
  | .estateDocuments | .landDocuments => true
  | _ => false

/-- Art. 1(1): the reservations are exactly the two of the second sentence. -/
theorem reservable_iff (a : Activity) :
    a.reservable = true ↔ a = .estateDocuments ∨ a = .landDocuments := by
  cases a <;> simp [Activity.reservable]

/-- Arts. 1(1) and 6: the choices of the host Member State. -/
structure HostLaw where
  /-- Art. 1(1): the activities the host reserves to prescribed categories of lawyers (effective
      only for the two reservable activities). -/
  reserves : Activity → Bool := fun _ => false
  /-- Art. 6: the host excludes salaried lawyers from representing their employer. -/
  excludesEmployed : Bool := false
  /-- Art. 6: lawyers established in the host may represent the undertaking employing them. -/
  establishedEmployedMayRepresent : Bool := true

/-- Art. 6: an exclusion is lawful only in so far as established lawyers may not pursue the
    activity. -/
def HostLaw.art6Lawful (h : HostLaw) : Bool := !h.establishedEmployedMayRepresent

/-- Arts. 1(1), 2 and 6: the lawyer may pursue the activity in the host by way of services.
    `forEmployer`: representation of the undertaking employing him. -/
def mayPursue (host : State) (h : HostLaw) (l : Lawyer) (a : Activity) (forEmployer : Bool) :
    Bool :=
  recognised host l
    && !(a.reservable && h.reserves a)
    && !(a.isProceedings && l.employed && forEmployer && h.excludesEmployed && h.art6Lawful)

/-- Art. 1(1): the reservations are the only ones: outside the two reservable activities, what
    the host reserves has no effect. -/
theorem reservation_only_art1 (host : State) (h : HostLaw) (r : Activity → Bool) (l : Lawyer)
    (a : Activity) (fe : Bool) (ha : a.reservable = false) :
    mayPursue host { h with reserves := r } l a fe = mayPursue host h l a fe := by
  simp [mayPursue, ha, HostLaw.art6Lawful]

/-- Arts. 1(1), 2 and 6: a recognised lawyer may pursue the activity unless it is reserved under
    Art. 1(1) or he is excluded under Art. 6. -/
theorem mayPursue_iff (host : State) (h : HostLaw) (l : Lawyer) (a : Activity) (fe : Bool) :
    mayPursue host h l a fe = true ↔
      recognised host l = true ∧ ¬(a.reservable = true ∧ h.reserves a = true) ∧
        ¬(a.isProceedings = true ∧ l.employed = true ∧ fe = true ∧ h.excludesEmployed = true ∧
          h.art6Lawful = true) := by
  unfold mayPursue
  generalize recognised host l = x1
  generalize a.reservable = x2
  generalize h.reserves a = x3
  generalize a.isProceedings = x4
  generalize l.employed = x5
  generalize h.excludesEmployed = x6
  generalize h.art6Lawful = x7
  cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> cases x5 <;> cases x6 <;> cases x7 <;>
    cases fe <;> decide

/-- Art. 6: if established salaried lawyers may represent their employer, the exclusion has no
    effect. -/
theorem art6_parity (host : State) (h : HostLaw) (l : Lawyer) (a : Activity) (fe : Bool)
    (he : h.establishedEmployedMayRepresent = true) :
    mayPursue host h l a fe = (recognised host l && !(a.reservable && h.reserves a)) := by
  simp only [mayPursue, HostLaw.art6Lawful, he, Bool.not_true, Bool.and_false, Bool.not_false,
    Bool.and_true]

/-- Art. 6: the exclusion concerns legal proceedings only. -/
theorem art6_only_proceedings (host : State) (h : HostLaw) (l : Lawyer) (a : Activity)
    (fe : Bool) (ha : a.isProceedings = false) :
    mayPursue host h l a fe = (recognised host l && !(a.reservable && h.reserves a)) := by
  simp only [mayPursue, ha, Bool.false_and, Bool.not_false, Bool.and_true]

/-! ## Art. 3: the title used -/

/-- Art. 3: how the lawyer presents himself in the host. `authority`: the professional
    organisation by which he is authorised, or the court before which he is entitled to practise,
    in his home State. -/
structure TitleUse where
  title : String
  authority : Option String
  deriving DecidableEq, Repr

/-- Art. 3: he uses a designation of his home State with an indication of the organisation or
    court. -/
def TitleUse.compliant (l : Lawyer) (u : TitleUse) : Bool :=
  (titles l.home).contains u.title && u.authority.isSome

/-! ## Art. 4(1) and Art. 5: conditions and requirements in the host -/

/-- Art. 5 (see the assumptions): the text alone, or the text with the limits laid down in 427/85
    and C-294/89. -/
inductive Reading where
  | text
  | caseLaw
  deriving DecidableEq, Repr

/-- Art. 4(1): a condition laid down for lawyers established in the host Member State. -/
inductive Condition where
  /-- Art. 4(1): residence in the host Member State. -/
  | residence
  /-- Art. 4(1): registration with a professional organisation in the host Member State. -/
  | registration
  /-- 427/85 (operative part, last indent) and C-294/89 (para. 28): pleading before a court is
      reserved to lawyers admitted to it (territorial exclusivity). -/
  | territorialExclusivity
  /-- Art. 4(1): any other condition for established lawyers, numbered. -/
  | other (id : Nat)
  deriving DecidableEq, Repr

/-- Art. 4(1): the condition is excepted for a lawyer providing services. -/
def Condition.excluded (rd : Reading) : Condition → Bool
  | .residence | .registration => true
  | .territorialExclusivity => match rd with
    | .text => false
    | .caseLaw => true
  | .other _ => false

/-- Art. 4(1): of the conditions `cs` for established lawyers, those that apply to a lawyer
    providing representation services. -/
def applicableConditions (rd : Reading) (cs : List Condition) : List Condition :=
  cs.filter (fun c => !c.excluded rd)

/-- Art. 4(1): a host condition binds exactly when it is not excepted. -/
theorem mem_applicable (rd : Reading) (cs : List Condition) (c : Condition) :
    c ∈ applicableConditions rd cs ↔ c ∈ cs ∧ c.excluded rd = false := by
  simp [applicableConditions, List.mem_filter]

/-- Art. 4(1): no condition of residence or registration ever applies, whatever the host lays
    down. -/
theorem no_residence_or_registration (rd : Reading) (cs : List Condition) :
    Condition.residence ∉ applicableConditions rd cs ∧
      Condition.registration ∉ applicableConditions rd cs := by
  simp [applicableConditions, List.mem_filter, Condition.excluded]

/-- Art. 4(1), counterexample to "a visiting lawyer escapes the host conditions": any other
    condition for established lawyers binds him. -/
theorem other_condition_binds (rd : Reading) (cs : List Condition) (n : Nat)
    (h : Condition.other n ∈ cs) : Condition.other n ∈ applicableConditions rd cs := by
  simp [applicableConditions, List.mem_filter, Condition.excluded, h]

/-- Art. 5, second indent: the content of a requirement to work in conjunction with a local
    lawyer. The defaults describe a requirement within the case law. -/
structure Conjunction where
  /-- Art. 5, second indent: the local lawyer practises before the judicial authority in question
      (or is an avoué or procuratore practising before it). -/
  localPractisesBefore : Bool := true
  /-- 427/85 (first indent) and C-294/89 (second indent): national law makes representation by a
      lawyer compulsory in the proceedings. -/
  representationCompulsory : Bool := true
  /-- 427/85, second indent: the local lawyer must himself be the authorised representative or
      defending counsel. -/
  localMustBeRepresentative : Bool := false
  /-- 427/85, third indent: the visiting lawyer may appear at the oral proceedings only if
      accompanied by the local lawyer. -/
  accompaniedAtHearing : Bool := false
  /-- 427/85, fourth indent: unjustified requirements on proof of the co-involvement. -/
  unjustifiedProof : Bool := false
  /-- 427/85, fifth indent: accompaniment for custody visits and correspondence only through the
      local lawyer, without any exception. -/
  absoluteCustodyRule : Bool := false
  /-- C-294/89, third indent and para. 37: the visiting lawyer must retain a local lawyer to plead
      or carry out the procedural formalities. -/
  localMustPleadOrAct : Bool := false
  deriving DecidableEq, Repr

/-- Art. 5 as read in 427/85 and C-294/89: the requirement stays within the limits laid down. -/
def Conjunction.withinCaseLaw (c : Conjunction) : Bool :=
  c.representationCompulsory && !c.localMustBeRepresentative && !c.accompaniedAtHearing
    && !c.unjustifiedProof && !c.absoluteCustodyRule && !c.localMustPleadOrAct

/-- Arts. 3, 4(1), 5 and 7(1): a requirement the host imposes on a lawyer providing services. -/
inductive Requirement where
  /-- Art. 5, first indent: introduction to the presiding judge and, where appropriate, to the
      President of the relevant Bar. -/
  | introduction
  /-- Art. 5, second indent: work in conjunction with a local lawyer. -/
  | conjunction (c : Conjunction)
  /-- Art. 7(1): proof of his qualifications as a lawyer. -/
  | proofOfQualifications
  /-- Art. 3: use of the host title instead of the home title. -/
  | hostTitle
  /-- Art. 4(1): a condition laid down for established lawyers. -/
  | condition (c : Condition)
  deriving DecidableEq, Repr

/-- Arts. 3, 4(1), 4(4), 5 and 7(1): the host may impose the requirement for the activity. -/
def requirementAllowed (rd : Reading) (a : Activity) : Requirement → Bool
  | .introduction => a.isProceedings
  | .conjunction c =>
    a.isProceedings && c.localPractisesBefore && (match rd with
      | .text => true
      | .caseLaw => c.withinCaseLaw)
  | .proofOfQualifications => true
  | .hostTitle => false
  | .condition c => a.isRepresentation && !c.excluded rd

/-- Art. 4(1): residence and registration may never be required. -/
theorem no_residence_or_registration_requirement (rd : Reading) (a : Activity) :
    requirementAllowed rd a (.condition .residence) = false ∧
      requirementAllowed rd a (.condition .registration) = false := by
  simp [requirementAllowed, Condition.excluded]

/-- Art. 5 and C-294/89 (second indent): conjunction may not be required for representation
    before public authorities, nor for other activities. -/
theorem conjunction_only_proceedings (rd : Reading) (a : Activity) (c : Conjunction)
    (ha : a ≠ .legalProceedings) : requirementAllowed rd a (.conjunction c) = false := by
  cases a <;> simp_all [requirementAllowed, Activity.isProceedings]

/-- 427/85 (first indent) and C-294/89 (second indent): conjunction may not be required where
    representation by a lawyer is not compulsory. -/
theorem conjunction_needs_compulsory (a : Activity) (c : Conjunction)
    (hc : c.representationCompulsory = false) :
    requirementAllowed .caseLaw a (.conjunction c) = false := by
  simp [requirementAllowed, Conjunction.withinCaseLaw, hc]

/-- Art. 5: the case-law reading is never more permissive than the text. -/
theorem caseLaw_stricter (a : Activity) (r : Requirement)
    (h : requirementAllowed .caseLaw a r = true) : requirementAllowed .text a r = true := by
  cases r with
  | condition c => cases c <;> simp_all [requirementAllowed, Condition.excluded]
  | conjunction c => simp_all [requirementAllowed]
  | introduction => simp_all [requirementAllowed]
  | proofOfQualifications => simp_all [requirementAllowed]
  | hostTitle => simp_all [requirementAllowed]

/-- Art. 5, counterexample: the facts of 427/85 (conjunction required although German law
    requires no representation by a lawyer) are allowed by the text alone but not by the case
    law. -/
theorem readings_differ :
    requirementAllowed .text .legalProceedings
        (.conjunction { representationCompulsory := false }) = true ∧
      requirementAllowed .caseLaw .legalProceedings
        (.conjunction { representationCompulsory := false }) = false := by
  decide

/-- Art. 7(1): proof of qualifications may always be requested. -/
theorem proof_always_allowed (rd : Reading) (a : Activity) :
    requirementAllowed rd a .proofOfQualifications = true := rfl

/-! ## Art. 4(2) to (4): rules of professional conduct -/

/-- Art. 4(2), (3): the host rules of professional conduct that apply. -/
inductive Code where
  /-- Art. 4(2): the rules of the host Member State. -/
  | host
  /-- Art. 4(3): the rules applicable to solicitors in the United Kingdom or Ireland. -/
  | solicitors
  /-- Art. 4(3): the rules applicable to barristers (and advocates) in the United Kingdom or
      Ireland. -/
  | barristers
  deriving DecidableEq, Repr

/-- Art. 4(3): the host code for representation activities. `reservedToBarristers`: in the United
    Kingdom, the activity is reserved for barristers and advocates; `oralInCourt`: in Ireland, the
    rule governs the oral presentation of a case in court. -/
def representationCode (host : State) (l : Lawyer) (reservedToBarristers oralInCourt : Bool) :
    Code :=
  match host with
  | .unitedKingdom =>
    if l.home = .ireland ∧ l.title = "Barrister" then .barristers
    else if reservedToBarristers then .barristers else .solicitors
  | .ireland =>
    if l.home = .unitedKingdom ∧ (l.title = "Barrister" ∨ l.title = "Advocate") then .barristers
    else if oralInCourt then .barristers else .solicitors
  | _ => .host

/-- Art. 4(2) to (4): the rules a lawyer providing services observes. -/
structure ConductRegime where
  /-- Arts. 4(2), (3): the host rules of professional conduct apply in full, with this code. -/
  hostCode : Option Code
  /-- Art. 4(2): his obligations in the home State remain; Art. 4(4): the home conditions and
      rules of professional conduct apply. -/
  homeRules : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2) to (4): the regime for the activity. -/
def regime (host : State) (l : Lawyer) (a : Activity) (reservedToBarristers oralInCourt : Bool) :
    ConductRegime :=
  if a.isRepresentation then ⟨some (representationCode host l reservedToBarristers oralInCourt), true⟩
  else ⟨none, true⟩

/-- Art. 4(2), (4): the home obligations are never displaced. -/
theorem home_rules_always (host : State) (l : Lawyer) (a : Activity) (rb oc : Bool) :
    (regime host l a rb oc).homeRules = true := by
  unfold regime; split <;> rfl

/-- Art. 4(3): barristers from Ireland are always under the rules for barristers and advocates
    in the United Kingdom. -/
theorem irish_barrister_in_uk (rb oc : Bool) :
    representationCode .unitedKingdom ⟨.ireland, "Barrister", false⟩ rb oc = .barristers := by
  simp [representationCode]

/-- Art. 4(3): a host other than the United Kingdom and Ireland applies its own rules. -/
theorem other_host_code (host : State) (l : Lawyer) (rb oc : Bool) (h1 : host ≠ .unitedKingdom)
    (h2 : host ≠ .ireland) : representationCode host l rb oc = .host := by
  cases host <;> simp_all [representationCode]

/-- Art. 4(4): the topics the text lists for host rules (the list is illustrative). -/
inductive RuleTopic where
  | incompatibility
  | professionalSecrecy
  | relationsWithLawyers
  | conflictingInterests
  | publicity
  | other
  deriving DecidableEq, Repr

/-- Art. 4(4): a rule governing the profession in the host Member State. -/
structure HostRule where
  topic : RuleTopic
  /-- Art. 4(4): it can be observed by a lawyer not established in the host. -/
  observable : Bool
  /-- Art. 4(4): its observance is objectively justified to ensure the proper exercise of a
      lawyer's activities, the standing of the profession and respect for incompatibility. -/
  justified : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2), (4): the host rule binds the lawyer providing services for the activity. -/
def hostRuleBinds (a : Activity) (r : HostRule) : Bool :=
  a.isRepresentation || (r.observable && r.justified)

/-- Art. 4(4): outside representation, a host rule binds exactly when it can be observed and is
    objectively justified, whatever its topic. -/
theorem art4_4_iff (a : Activity) (r : HostRule) (ha : a.isRepresentation = false) :
    hostRuleBinds a r = true ↔ r.observable = true ∧ r.justified = true := by
  simp [hostRuleBinds, ha]

/-! ## Art. 7: proof of status and disciplinary matters -/

/-- Art. 7(2): a case of non-compliance with the obligations of Art. 4 in force in the host. -/
structure Disciplinary where
  /-- Art. 7(2): the lawyer has not complied with an Art. 4 obligation. -/
  nonCompliance : Bool
  /-- Art. 7(2): the host authority has taken a decision. -/
  decisionTaken : Bool
  /-- Art. 7(2): it has notified the competent authority of the home State. -/
  homeNotified : Bool
  deriving DecidableEq, Repr

/-- Art. 7(2): the host authority may obtain professional information when there is
    non-compliance. -/
def Disciplinary.mayObtainInformation (d : Disciplinary) : Bool := d.nonCompliance

/-- Art. 7(2): the authority that determines the consequences is the host's. -/
def Disciplinary.competent (host _home : State) : State := host

/-- Art. 7(2): every decision taken is notified to the home authority. -/
def Disciplinary.compliant (d : Disciplinary) : Bool := !d.decisionTaken || d.homeNotified

/-- Art. 7(2): a decision without notification breaches the Directive. -/
theorem decision_needs_notice (d : Disciplinary) (h1 : d.decisionTaken = true)
    (h2 : d.homeNotified = false) : d.compliant = false := by
  simp [Disciplinary.compliant, h1, h2]

/-! ## Arts. 8 and 9: transposition and addressees -/

/-- Art. 8(1): last day for the measures, two years from notification `notified`, counted with
    Regulation 1182/71. -/
def transpositionDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.years 2)

/-- Art. 8: a Member State's transposition. -/
structure Transposition where
  /-- Art. 8(1): day number of the entry into force of the national measures. -/
  inForce : Nat
  /-- Art. 8(1): the Commission was informed forthwith. -/
  commissionInformed : Bool
  /-- Art. 8(2): the main provisions were communicated to the Commission. -/
  mainProvisionsCommunicated : Bool
  deriving DecidableEq, Repr

/-- Art. 8: timely transposition with both communications. -/
def Transposition.compliant (hol : List Date) (notified : Date) (t : Transposition) : Bool :=
  decide (t.inForce ≤ transpositionDeadline hol notified) && t.commissionInformed
    && t.mainProvisionsCommunicated

/-- Art. 8(1): the deadline is never before the day two years after notification. -/
theorem two_years_le_deadline (hol : List Date) (d : Date) :
    (d.addMonths 24).toDays ≤ transpositionDeadline hol d :=
  lastDay_le_periodEnd hol d (.years 2)

/-- Art. 8(1): the deadline is not before the notification. -/
theorem notified_le_deadline (hol : List Date) {d : Date} (hd : d.Valid) :
    d.toDays ≤ transpositionDeadline hol d :=
  Nat.le_trans (Date.toDays_le_addMonths hd (12 * 2)) (lastDay_le_periodEnd hol d (.years 2))

/-- Art. 8(1): a later notification never gives an earlier deadline. -/
theorem deadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b) :
    transpositionDeadline hol a ≤ transpositionDeadline hol b :=
  periodEnd_mono ha hb h hol _

/-- Art. 9: the Directive is addressed to the Member States. -/
def addressedTo (s : State) : Bool := s.isMemberState

/-! ## Link with the Services Directive -/

/-- Art. 17(4) of Directive 2006/123/EC: the free provision of services clause of its Art. 16
    does not apply to matters covered by this Directive. -/
theorem services_directive_defers (rd : ServicesDirective.Art16Reading)
    (r : ServicesDirective.Requirement) :
    ServicesDirective.serviceVerdict rd (some .lawyers) r = .notCaught :=
  ServicesDirective.art17_derogated rd .lawyers r

/-! ## Witnesses -/

/-- Arts. 2, 4(1) and 5, non-vacuity witness: a German Rechtsanwalt is recognised in France, may
    represent a client there, and may be required to work in conjunction where representation is
    compulsory, but not to reside or register. -/
theorem witness :
    let l : Lawyer := ⟨.germany, "Rechtsanwalt", false⟩
    recognised .france l = true ∧ mayPursue .france {} l .legalProceedings false = true ∧
      requirementAllowed .caseLaw .legalProceedings (.conjunction {}) = true ∧
      requirementAllowed .caseLaw .legalProceedings (.condition .residence) = false := by
  decide

/-- Art. 1(2), counterexample: the United Kingdom is listed, but its solicitors are no longer
    recognised (see the assumptions). -/
theorem uk_listed_not_recognised :
    "Solicitor" ∈ titles .unitedKingdom ∧
      recognised .ireland ⟨.unitedKingdom, "Solicitor", false⟩ = false := by
  decide

end EuLaw.InternalMarket.LawyersServices
