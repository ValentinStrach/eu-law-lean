import EuLawLean.Time.Calendar

/-!
# Directive 98/84/EC on the legal protection of services based on, or consisting of, conditional access

Source: OJ L 320, 28.11.1998, p. 54, ELI <http://data.europa.eu/eli/dir/1998/84/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:31998L0084>, text retrieved from
CELLAR on 11 December 2026.

## Legal status at 11 December 2026

* In force, never amended: CELLAR records no amending act and no corrigendum, so the version used
  is the original text `31998L0084`. Arts. 1 to 9 are all in force.
* Art. 8: entry into force on the day of publication, 28 November 1998.
* Art. 6(1): transposition by 28 May 2000. Case C-58/02 Commission v Spain (judgment of
  7 January 2004, operative part 1): Spain failed to fulfil its obligations by not adopting the
  measures necessary to comply with the Directive.
* Art. 7: Commission reports not later than three years after entry into force and every two years
  thereafter.
* Case C-137/12 Commission v Council (judgment of 22 October 2013, operative part 1) annulled
  Council Decision 2011/853/EU on the signing of the Council of Europe Convention on the same
  subject; this does not affect the Directive and is not modelled.
* Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: the objective is to approximate national measures against illicit devices which give
  unauthorised access to protected services.
* Art. 2(a): protected service = television broadcasting (Directive 89/552/EEC), radio
  broadcasting, information society services (Directive 98/34/EC), or the provision of
  conditional access to those services as a service in its own right (four limbs), in every case
  provided against remuneration and on the basis of conditional access (cumulative).
* Art. 2(b): conditional access = a technical measure or arrangement making access in an
  intelligible form conditional upon prior individual authorisation.
* Art. 2(c): conditional access device = equipment or software designed or adapted to give access
  in an intelligible form. Art. 2(e): illicit device = the same, without the authorisation of the
  service provider.
* Art. 2(d): associated service = installation, maintenance or replacement of conditional access
  devices, and commercial communication services relating to them or to protected services.
* Art. 2(f): the field coordinated is any provision relating to the infringing activities of
  Art. 4.
* Art. 3(1): Member States prohibit the Art. 4 activities on their territory and provide the
  Art. 5 sanctions and remedies.
* Art. 3(2): without prejudice to Art. 3(1), Member States may not, for reasons falling within the
  coordinated field, (a) restrict protected or associated services originating in another Member
  State, or (b) restrict the free movement of conditional access devices.
* Art. 4: three points (not four, as the brief says): (a) manufacture, import, distribution, sale,
  rental or possession for commercial purposes of illicit devices; (b) installation, maintenance or
  replacement for commercial purposes of an illicit device; (c) the use of commercial
  communications to promote illicit devices. Use of a device as such is not listed.
* Art. 5(1): sanctions effective, dissuasive and proportionate to the potential impact of the
  infringing activity. Art. 5(2): providers of protected services whose interests are affected by
  an infringing activity carried out on the territory have access to appropriate remedies,
  including damages and an injunction or other preventive measure and, where appropriate, disposal
  outside commercial channels of illicit devices.
* Arts. 6 to 9: transposition by 28 May 2000 with a reference to the Directive and communication
  of the national texts (Art. 6), reports (Art. 7), entry into force (Art. 8), addressees: the
  Member States (Art. 9).

## Case law

Joined Cases C-403/08 and C-429/08 Football Association Premier League and Others (Grand Chamber,
4 October 2011), operative parts read on CELLAR:
* Operative part 1: "illicit device" (Art. 2(e)) does not cover foreign decoding devices (made and
  marketed with the broadcaster's authorisation but used outside the area for which they were
  issued), nor such devices procured or enabled with a false name and address, nor those used in
  breach of a contractual limitation to private use. Para. 64: the definition covers only
  equipment manufactured, manipulated, adapted or readjusted without the provider's authorisation
  before its use. See `foreignDecoder_not_illicit` and `illicit_invariant_use`.
* Operative part 2: Art. 3(2) does not preclude national legislation preventing the use of
  foreign decoding devices, since it is outside the coordinated field. See
  `fapl_art3_2_not_precluded`.
* Operative part 3 (Treaty law, Art. 56 TFEU, not the Directive): legislation making it unlawful to
  import into, sell and use in a Member State foreign decoding devices giving access to an
  encrypted satellite broadcasting service from another Member State that includes subject-matter
  protected by the law of the first State is precluded, irrespective of a false identity and
  address or of commercial use contrary to a private-use limitation. See `fapl_art56`.
* The question on the meaning of "possession for commercial purposes" (Question 3 in C-403/08) was
  not answered (para. 75): the commercial purpose is an input here.

## Corrections to the brief

* Art. 4 has three points, (a) to (c), not four activities.
* Art. 2(a) has a fourth limb: the provision of conditional access as a service in its own right.

## Assumptions

* Whether "for commercial purposes" in Art. 4(a) qualifies every act listed or only possession is
  ambiguous. Both readings are modelled (`Reading`); the default `allActs` follows recitals 12 to
  14 ("commercial activities which concern illicit devices", "for direct or indirect financial
  gain"). The private possession result holds under both readings.
* Private possession for non-commercial purposes is outside Art. 4; it is not thereby lawful:
  recital 21 leaves national prohibitions of private possession untouched, and such a prohibition
  is outside the coordinated field (`privatePossessionBan_not_precluded`).
* The facts behind each legal qualification (remuneration, prior individual authorisation, design
  or adaptation without authorisation, commercial purpose, appropriateness of disposal, the
  quality of sanctions) are Boolean inputs.
* Whether the reason for a national restriction falls within the coordinated field is an input,
  except for the cases settled by Art. 3(1) and by the FAPL judgment.
* The references of Art. 2(a) to Directives 89/552/EEC and 98/34/EC are kept as categories; their
  successor acts were not checked in this run.
* Recital 22 (national law may require knowledge of the illicit nature) and recital 23 (criminal
  sanctions not required) are modelled as national options that do not affect compliance.
-/

namespace EuLaw.Digital.ConditionalAccess

open EuLaw.Time

/-! ## Timeline (Arts. 6, 7, 8) -/

/-- Art. 8: publication in the Official Journal (OJ L 320, 28.11.1998). -/
def publication : Date := ⟨1998, 11, 28⟩

/-- Art. 8: the Directive enters into force on the day of its publication. -/
def entryIntoForce : Date := publication

/-- Art. 6(1): transposition deadline, 28 May 2000. -/
def transpositionDeadline : Date := ⟨2000, 5, 28⟩

/-- Art. 7: the `n`-th Commission report (from 0) is due not later than three years after entry
into force and every two years thereafter. -/
def reportDeadline (n : Nat) : Date := entryIntoForce.addMonths (36 + 24 * n)

/-- Art. 6(1): national measures are due on the transposition date (deadline met if on or
before it). -/
def transposedInTime (adopted : Date) : Bool := decide (adopted ≤ transpositionDeadline)

/-- Arts. 6 and 8: the transposition deadline falls after entry into force. -/
theorem entryIntoForce_before_transposition : entryIntoForce < transpositionDeadline := by
  decide

/-! ## Protected services (Art. 2(a), (b)) -/

/-- Art. 2(a): the kinds of service listed, plus everything else. -/
inductive Kind where
  /-- Art. 2(a), first indent: television broadcasting (Art. 1(a) of Directive 89/552/EEC). -/
  | television
  /-- Art. 2(a), second indent: radio broadcasting, by wire or over the air, including by
  satellite, of radio programmes intended for reception by the public. -/
  | radio
  /-- Art. 2(a), third indent: information society services (Art. 1(2) of Directive 98/34/EC). -/
  | informationSociety
  /-- Any other service (for instance a free cinema screening or a sale of goods). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(a): the three kinds of service listed in the indents. -/
def Kind.listed : Kind → Bool
  | .other => false
  | _ => true

/-- Art. 2(b): a conditional access arrangement: a technical measure or arrangement under which
access in an intelligible form requires prior individual authorisation. -/
structure AccessArrangement where
  /-- Art. 2(b): a technical measure and/or arrangement controls access. -/
  technicalMeasure : Bool
  /-- Art. 2(b): access in an intelligible form requires prior individual authorisation. -/
  priorIndividualAuthorisation : Bool
  deriving DecidableEq, Repr

/-- Art. 2(b): definition of conditional access. -/
def AccessArrangement.isConditional (a : AccessArrangement) : Bool :=
  a.technicalMeasure && a.priorIndividualAuthorisation

/-- Art. 2(a): a service, described by its kind, by whether it is the provision of conditional
access to such a service as a service in its own right (fourth limb), by remuneration and by its
access arrangement. -/
structure Service where
  /-- Art. 2(a): kind of the underlying service. -/
  kind : Kind
  /-- Art. 2(a), final words: the service is the provision of conditional access to a service of
  that kind, considered as a service in its own right. -/
  accessProvisionOnly : Bool
  /-- Art. 2(a): provided against remuneration. -/
  remunerated : Bool
  /-- Art. 2(b): the access arrangement. -/
  access : AccessArrangement
  deriving DecidableEq, Repr

/-- Art. 2(a): a protected service is a listed service (or the provision of conditional access to
one as a service in its own right), provided against remuneration and on the basis of conditional
access, cumulatively. -/
def Service.isProtected (s : Service) : Bool :=
  s.kind.listed && s.remunerated && s.access.isConditional

/-- Art. 2(a): a free service is never protected, whatever the access arrangement. -/
theorem free_not_protected (s : Service) (h : s.remunerated = false) :
    s.isProtected = false := by
  simp [Service.isProtected, h]

/-- Art. 2(a), (b): a service without prior individual authorisation (for instance free-to-air)
is not protected. -/
theorem noAuthorisation_not_protected (s : Service)
    (h : s.access.priorIndividualAuthorisation = false) : s.isProtected = false := by
  simp [Service.isProtected, AccessArrangement.isConditional, h]

/-- Art. 2(a): the provision of conditional access as a service in its own right is protected
exactly when the underlying listed service would be: the fourth limb does not change the test. -/
theorem accessProvision_same_test (s : Service) :
    ({ s with accessProvisionOnly := true } : Service).isProtected = s.isProtected := rfl

/-! ## Devices (Art. 2(c), (e)) and the FAPL judgment -/

/-- Art. 2(c), (e): a piece of equipment or software, with the facts relevant to its
qualification. The last three fields are the circumstances of Joined Cases C-403/08 and
C-429/08 FAPL, operative part 1, which do not matter. -/
structure Device where
  /-- Art. 2(c): the protected service to which the device gives access. -/
  service : Service
  /-- Art. 2(c): designed or adapted to give access to the service in an intelligible form. -/
  givesIntelligibleAccess : Bool
  /-- Art. 2(e) as read in FAPL para. 64: manufactured, manipulated, adapted or readjusted
  without the authorisation of the service provider, before its use. -/
  madeOrAdaptedWithoutAuthorisation : Bool
  /-- FAPL: used outside the geographical area for which it was issued. -/
  usedOutsideArea : Bool
  /-- FAPL: procured or enabled by the provision of a false name and address. -/
  falseIdentity : Bool
  /-- FAPL: used in breach of a contractual limitation to private use. -/
  breachOfPrivateUseLimit : Bool
  deriving DecidableEq, Repr

/-- Art. 2(c): conditional access device. -/
def Device.isConditionalAccessDevice (d : Device) : Bool :=
  d.service.isProtected && d.givesIntelligibleAccess

/-- Art. 2(e), as interpreted in Joined Cases C-403/08 and C-429/08 FAPL (operative part 1,
para. 64): an illicit device gives access to a protected service and was made or adapted without
the provider's authorisation. -/
def Device.isIllicit (d : Device) : Bool :=
  d.isConditionalAccessDevice && d.madeOrAdaptedWithoutAuthorisation

/-- Art. 2(e) and FAPL operative part 1: a foreign decoding device is made and marketed with the
broadcaster's authorisation, not adapted afterwards, and used outside its area. -/
def Device.isForeignDecoder (d : Device) : Bool :=
  !d.madeOrAdaptedWithoutAuthorisation && d.usedOutsideArea

/-- Art. 2(c), (e): every illicit device is a conditional access device. -/
theorem illicit_isConditionalAccessDevice (d : Device) (h : d.isIllicit = true) :
    d.isConditionalAccessDevice = true := by
  simp only [Device.isIllicit, Bool.and_eq_true] at h
  exact h.1

/-- Art. 2(e), FAPL operative part 1: a foreign decoding device is not an illicit device, even if
procured with a false name and address or used in breach of a private-use limitation. -/
theorem foreignDecoder_not_illicit (d : Device) (h : d.isForeignDecoder = true) :
    d.isIllicit = false := by
  simp only [Device.isForeignDecoder, Bool.and_eq_true, Bool.not_eq_true'] at h
  simp [Device.isIllicit, h.1]

/-- Art. 2(e), FAPL operative part 1: illicitness does not depend on where the device is used,
on a false identity or on a breach of a private-use limitation. -/
theorem illicit_invariant_use (d : Device) (a b c : Bool) :
    ({ d with usedOutsideArea := a, falseIdentity := b, breachOfPrivateUseLimit := c } :
      Device).isIllicit = d.isIllicit := rfl

/-- Art. 2(e), FAPL para. 64: an authorised decoder that is later manipulated or readjusted
without the provider's authorisation (for instance a reprogrammed card) becomes illicit if it
gives access to a protected service. -/
theorem tampered_illicit (d : Device) (h : d.isConditionalAccessDevice = true) :
    ({ d with madeOrAdaptedWithoutAuthorisation := true } : Device).isIllicit = true := by
  simp only [Device.isIllicit, Device.isConditionalAccessDevice] at *
  simp [h]

/-- Art. 2(a), (e): a device giving access to an unprotected (for instance free) service is
never illicit. -/
theorem unprotected_not_illicit (d : Device) (h : d.service.isProtected = false) :
    d.isIllicit = false := by
  simp [Device.isIllicit, Device.isConditionalAccessDevice, h]

/-! ## Associated services (Art. 2(d)) -/

/-- Art. 2(d): associated services. -/
inductive AssociatedService where
  /-- Art. 2(d): installation of conditional access devices. -/
  | installation
  /-- Art. 2(d): maintenance of conditional access devices. -/
  | maintenance
  /-- Art. 2(d): replacement of conditional access devices. -/
  | replacement
  /-- Art. 2(d): commercial communication services in relation to conditional access devices or
  to protected services. -/
  | commercialCommunication
  deriving DecidableEq, Repr

/-! ## Infringing activities (Art. 4) -/

/-- Art. 4: the acts concerning a device. `useOfDevice` (use as such) is not listed in Art. 4. -/
inductive Act where
  /-- Art. 4(a): manufacture. -/
  | manufacture
  /-- Art. 4(a): import. -/
  | importation
  /-- Art. 4(a): distribution. -/
  | distribution
  /-- Art. 4(a): sale. -/
  | sale
  /-- Art. 4(a): rental. -/
  | rental
  /-- Art. 4(a): possession. -/
  | possession
  /-- Art. 4(b): installation. -/
  | installation
  /-- Art. 4(b): maintenance. -/
  | maintenance
  /-- Art. 4(b): replacement. -/
  | replacement
  /-- Art. 4(c): use of commercial communications to promote the device. -/
  | commercialCommunication
  /-- Not listed in Art. 4: use of the device as such (for instance watching). -/
  | useOfDevice
  deriving DecidableEq, Repr

/-- Art. 4: the point of Art. 4 under which an act falls, if any. -/
inductive Point where
  /-- Art. 4(a). -/
  | a
  /-- Art. 4(b). -/
  | b
  /-- Art. 4(c). -/
  | c
  deriving DecidableEq, Repr

/-- Art. 4: point of each act. -/
def Act.point : Act → Option Point
  | .manufacture | .importation | .distribution | .sale | .rental | .possession => some .a
  | .installation | .maintenance | .replacement => some .b
  | .commercialCommunication => some .c
  | .useOfDevice => none

/-- Art. 4(a): the two readings of "for commercial purposes" (see Assumptions). -/
inductive Reading where
  /-- Art. 4(a): "for commercial purposes" qualifies every act listed (default, recitals 12 to
  14). -/
  | allActs
  /-- Art. 4(a): "for commercial purposes" qualifies possession only. -/
  | possessionOnly
  deriving DecidableEq, Repr

/-- Art. 4: an activity concerning a device. -/
structure Activity where
  /-- Art. 4: the act. -/
  act : Act
  /-- Art. 4(a), (b): carried out for commercial purposes. -/
  commercialPurpose : Bool
  /-- Art. 4: the device concerned. -/
  device : Device
  deriving DecidableEq, Repr

/-- Art. 4(a), (b): whether the act also needs a commercial purpose, under a reading. -/
def needsCommercialPurpose (r : Reading) : Act → Bool
  | .possession | .installation | .maintenance | .replacement => true
  | .manufacture | .importation | .distribution | .sale | .rental => r == .allActs
  | .commercialCommunication | .useOfDevice => false

/-- Art. 4: decision procedure for an infringing activity: the device is illicit, the act is
listed in Art. 4 and, where required, carried out for commercial purposes. -/
def infringing (r : Reading) (x : Activity) : Bool :=
  x.device.isIllicit && x.act.point.isSome &&
    (!needsCommercialPurpose r x.act || x.commercialPurpose)

/-- Art. 4 (default reading). -/
def isInfringing (x : Activity) : Bool := infringing .allActs x

/-- Art. 4(a): private possession of an illicit device, not for commercial purposes, is not an
infringing activity, under either reading of "for commercial purposes". -/
theorem privatePossession_not_infringing (r : Reading) (d : Device) :
    infringing r ⟨.possession, false, d⟩ = false := by
  cases r <;> simp [infringing, needsCommercialPurpose]

/-- Art. 4: the use of a device as such is never an infringing activity. -/
theorem use_not_infringing (r : Reading) (cp : Bool) (d : Device) :
    infringing r ⟨.useOfDevice, cp, d⟩ = false := by
  simp [infringing, Act.point]

/-- Art. 4: every infringing activity concerns an illicit device. -/
theorem infringing_illicit (r : Reading) (x : Activity) (h : infringing r x = true) :
    x.device.isIllicit = true := by
  simp only [infringing, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 4 with FAPL operative part 1: no activity concerning a foreign decoding device is an
infringing activity, whatever the act and purpose. -/
theorem foreignDecoder_not_infringing (r : Reading) (x : Activity)
    (h : x.device.isForeignDecoder = true) : infringing r x = false := by
  simp [infringing, foreignDecoder_not_illicit _ h]

/-- Art. 4(a), (b): adding a commercial purpose never removes the infringement (monotonicity). -/
theorem infringing_mono_commercial (r : Reading) (a : Act) (d : Device)
    (h : infringing r ⟨a, false, d⟩ = true) : infringing r ⟨a, true, d⟩ = true := by
  simp_all [infringing]

/-- Art. 4(a): the possession-only reading is broader than the default reading. -/
theorem allActs_le_possessionOnly (x : Activity) (h : infringing .allActs x = true) :
    infringing .possessionOnly x = true := by
  obtain ⟨a, cp, d⟩ := x
  cases a <;> simp_all [infringing, needsCommercialPurpose, Act.point]

/-- Art. 4(a): the two readings differ: non-commercial manufacture of an illicit device
infringes only under the possession-only reading. -/
theorem readings_differ (d : Device) (h : d.isIllicit = true) :
    infringing .allActs ⟨.manufacture, false, d⟩ = false ∧
      infringing .possessionOnly ⟨.manufacture, false, d⟩ = true := by
  simp [infringing, needsCommercialPurpose, Act.point, h]

/-- Art. 4(c): promoting an illicit device through commercial communications infringes whatever
the commercial purpose input. -/
theorem commercialCommunication_infringing (r : Reading) (cp : Bool) (d : Device)
    (h : d.isIllicit = true) : infringing r ⟨.commercialCommunication, cp, d⟩ = true := by
  simp [infringing, needsCommercialPurpose, Act.point, h]

/-- Art. 4: every infringing activity falls under exactly one point of Art. 4. -/
theorem infringing_point (r : Reading) (x : Activity) (h : infringing r x = true) :
    ∃ p, x.act.point = some p := by
  simp only [infringing, Bool.and_eq_true] at h
  exact Option.isSome_iff_exists.mp h.1.2

/-! ## Sanctions and remedies (Art. 5) -/

/-- Art. 5(1): qualities of the national sanctions, with the national options of recitals 22
and 23. -/
structure Sanctions where
  /-- Art. 5(1): effective. -/
  effective : Bool
  /-- Art. 5(1): dissuasive. -/
  dissuasive : Bool
  /-- Art. 5(1): proportionate to the potential impact of the infringing activity. -/
  proportionate : Bool
  /-- Recital 23: criminal sanctions (optional). -/
  criminal : Bool
  /-- Recital 22: national law requires knowledge, or reasonable grounds for knowing, that the
  device was illicit (optional). -/
  requiresKnowledge : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1): the sanctions are effective, dissuasive and proportionate. -/
def Sanctions.compliant (s : Sanctions) : Bool :=
  s.effective && s.dissuasive && s.proportionate

/-- Art. 5(1), recitals 22 and 23: compliance depends neither on criminal sanctions nor on a
knowledge requirement. -/
theorem sanctions_options_irrelevant (s : Sanctions) (c k : Bool) :
    ({ s with criminal := c, requiresKnowledge := k } : Sanctions).compliant = s.compliant := rfl

/-- Art. 5(2): remedies available to affected providers. -/
structure Remedies where
  /-- Art. 5(2): action for damages. -/
  damages : Bool
  /-- Art. 5(2): injunction or other preventive measure. -/
  injunctionOrPreventive : Bool
  /-- Art. 5(2): disposal outside commercial channels of illicit devices. -/
  disposal : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2): the remedies include damages and an injunction or other preventive measure and,
where disposal is appropriate, disposal outside commercial channels. -/
def Remedies.compliant (disposalAppropriate : Bool) (m : Remedies) : Bool :=
  m.damages && m.injunctionOrPreventive && (!disposalAppropriate || m.disposal)

/-- Art. 5(2): standing: a provider of a protected service whose interests are affected by an
infringing activity carried out on the territory of the Member State. -/
def hasStanding (provides : Service) (affected onTerritory : Bool) (x : Activity) : Bool :=
  provides.isProtected && affected && onTerritory && isInfringing x

/-- Art. 5(2): no standing without an infringing activity (for instance against a private
possessor). -/
theorem standing_requires_infringement (s : Service) (a t : Bool) (x : Activity)
    (h : isInfringing x = false) : hasStanding s a t x = false := by
  simp [hasStanding, h]

/-- Art. 5(2): a set of remedies compliant where disposal is appropriate is compliant in every
case (monotonicity). -/
theorem remedies_mono (m : Remedies) (h : m.compliant true = true) (b : Bool) :
    m.compliant b = true := by
  cases b <;> simp_all [Remedies.compliant]

/-! ## Transposition (Arts. 3(1), 6) -/

/-- Art. 3(1): the acts that must be prohibited, by point of Art. 4. -/
def art4Acts : List Act :=
  [.manufacture, .importation, .distribution, .sale, .rental, .possession,
   .installation, .maintenance, .replacement, .commercialCommunication]

/-- Art. 3(1): the list is exactly the acts listed in Art. 4. -/
theorem art4Acts_spec (a : Act) : a ∈ art4Acts ↔ a.point.isSome = true := by
  cases a <;> simp [art4Acts, Act.point]

/-- Arts. 3(1), 5 and 6: national transposing law. -/
structure NationalLaw where
  /-- Art. 3(1): the acts prohibited (for illicit devices, with the commercial purpose of
  Art. 4). -/
  prohibited : List Act
  /-- Art. 5(1): sanctions. -/
  sanctions : Sanctions
  /-- Art. 5(2): remedies. -/
  remedies : Remedies
  /-- Art. 6(1): the measures contain or are accompanied by a reference to the Directive. -/
  referencesDirective : Bool
  /-- Art. 6(1): date of entry into force of the measures, if adopted. -/
  adopted : Option Date
  deriving DecidableEq, Repr

/-- Arts. 3(1), 5 and 6(1): the national law prohibits every Art. 4 act, has compliant
sanctions and remedies (disposal where appropriate), refers to the Directive and was in force by
the transposition deadline. -/
def NationalLaw.transposes (n : NationalLaw) (disposalAppropriate : Bool) : Bool :=
  art4Acts.all (n.prohibited.contains ·) && n.sanctions.compliant &&
    n.remedies.compliant disposalAppropriate && n.referencesDirective &&
    match n.adopted with
    | some d => transposedInTime d
    | none => false

/-- Art. 3(1): a law that omits an Art. 4 act (for instance Art. 4(c) promotion) does not
transpose the Directive. -/
theorem missing_act_not_transposed (n : NationalLaw) (b : Bool) (a : Act) (ha : a ∈ art4Acts)
    (hn : a ∉ n.prohibited) : n.transposes b = false := by
  have : art4Acts.all (n.prohibited.contains ·) = false := by
    rw [List.all_eq_false]
    exact ⟨a, ha, by simpa using hn⟩
  simp only [NationalLaw.transposes, this, Bool.false_and]

/-! ## Internal market (Art. 3(2)) -/

/-- Art. 3(2): what a national measure restricts. -/
inductive Target where
  /-- Art. 3(2)(a): a protected service. -/
  | protectedService
  /-- Art. 3(2)(a): an associated service. -/
  | associatedService (s : AssociatedService)
  /-- Art. 3(2)(b): the free movement of conditional access devices. -/
  | devices
  /-- Art. 3(2): something else (for instance private possession or use as such). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(2): a national restriction. -/
structure Restriction where
  /-- Art. 3(2): what it restricts. -/
  target : Target
  /-- Art. 3(2)(a): the service originates in another Member State. -/
  fromOtherMemberState : Bool
  /-- Art. 3(2), Art. 2(f): the reason relates to the infringing activities of Art. 4. -/
  reasonInCoordinatedField : Bool
  /-- Art. 3(2), "without prejudice to paragraph 1": the measure implements Art. 3(1). -/
  implementsArt3_1 : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): a restriction is precluded if it does not implement Art. 3(1), its reason falls
within the coordinated field and it restricts services originating in another Member State
(point (a)) or the free movement of conditional access devices (point (b)). -/
def precludedByArt3_2 (m : Restriction) : Bool :=
  !m.implementsArt3_1 && m.reasonInCoordinatedField &&
    match m.target with
    | .protectedService | .associatedService _ => m.fromOtherMemberState
    | .devices => true
    | .other => false

/-- Art. 3(2), "without prejudice to paragraph 1": the prohibitions required by Art. 3(1) are
never precluded. -/
theorem art3_1_not_precluded (m : Restriction) (h : m.implementsArt3_1 = true) :
    precludedByArt3_2 m = false := by
  simp [precludedByArt3_2, h]

/-- Art. 3(2): a restriction for reasons outside the coordinated field is not precluded by the
Directive (Treaty rules may still apply). -/
theorem outsideField_not_precluded (m : Restriction) (h : m.reasonInCoordinatedField = false) :
    precludedByArt3_2 m = false := by
  simp [precludedByArt3_2, h]

/-- Art. 3(2)(a): a restriction of a domestic service is not caught by point (a). -/
theorem domestic_service_not_precluded (m : Restriction) (h : m.fromOtherMemberState = false)
    (ht : m.target = .protectedService) : precludedByArt3_2 m = false := by
  simp [precludedByArt3_2, h, ht]

/-- Art. 3(2)(b): a restriction of the movement of devices for reasons in the coordinated field
is precluded even if the devices come from the same Member State (non-vacuity witness). -/
theorem devices_precluded :
    precludedByArt3_2 ⟨.devices, false, true, false⟩ = true := rfl

/-- Art. 3(2), Art. 2(f) and FAPL paras. 71 to 73: a national measure concerning devices that are
not illicit relates to no infringing activity, so its reason is outside the coordinated field. -/
def deviceMeasure (target : Target) (fromOther : Bool) (d : Device) : Restriction :=
  ⟨target, fromOther, d.isIllicit, false⟩

/-- Art. 3(2), FAPL operative part 2: national legislation preventing the use of foreign
decoding devices, including those procured with a false identity or used in breach of a
private-use limitation, is not precluded by Art. 3(2). -/
theorem fapl_art3_2_not_precluded (t : Target) (fromOther : Bool) (d : Device)
    (h : d.isForeignDecoder = true) : precludedByArt3_2 (deviceMeasure t fromOther d) = false := by
  simp [deviceMeasure, precludedByArt3_2, foreignDecoder_not_illicit _ h]

/-- Art. 3(2), recital 21: a national ban on the private possession of illicit devices is
outside Art. 4 and therefore outside the coordinated field; it is not precluded. -/
def privatePossessionBan : Restriction := ⟨.other, false, false, false⟩

/-- Art. 3(2), recital 21: the private possession ban is not precluded. -/
theorem privatePossessionBan_not_precluded : precludedByArt3_2 privatePossessionBan = false :=
  rfl

/-! ## Art. 56 TFEU (FAPL operative part 3, Treaty law) -/

/-- FAPL operative part 3 (Art. 56 TFEU, not the Directive): national legislation on foreign
decoding devices. -/
structure ForeignDecoderLegislation where
  /-- Makes it unlawful to import into, sell and use in the State foreign decoding devices
  (the three together, as in the ruling). -/
  bansImportSaleAndUse : Bool
  /-- The devices give access to an encrypted satellite broadcasting service from another Member
  State. -/
  serviceFromOtherMemberState : Bool
  /-- The service includes subject-matter protected by the law of the first State. -/
  protectedSubjectMatter : Bool
  /-- The device was procured or enabled with a false identity and address. -/
  falseIdentity : Bool
  /-- The device is used for commercial purposes although restricted to private use. -/
  commercialUseDespitePrivateLimit : Bool
  deriving DecidableEq, Repr

/-- FAPL operative part 3: Art. 56 TFEU precludes such legislation. Only the configuration of
the ruling is decided; `false` means "not decided by this ruling", not "compatible". -/
def art56Precludes (l : ForeignDecoderLegislation) : Bool :=
  l.bansImportSaleAndUse && l.serviceFromOtherMemberState && l.protectedSubjectMatter

/-- FAPL operative part 3 (Art. 56 TFEU): the conclusion is affected neither by a false identity and address
nor by commercial use contrary to a private-use limitation. -/
theorem fapl_art56 (l : ForeignDecoderLegislation) (b c : Bool) :
    art56Precludes { l with falseIdentity := b, commercialUseDespitePrivateLimit := c } =
      art56Precludes l := rfl

/-! ## Scope and addressees (Arts. 1, 9) -/

/-- Art. 1: the Directive approximates measures against illicit devices giving unauthorised
access to protected services; Art. 9: it is addressed to the Member States. An activity concerns
the Directive's objective only if its device is illicit. -/
def withinObjective (x : Activity) : Bool := x.device.isIllicit

/-- Arts. 1 and 4: every infringing activity is within the objective of Art. 1. -/
theorem infringing_withinObjective (r : Reading) (x : Activity) (h : infringing r x = true) :
    withinObjective x = true := infringing_illicit r x h

end EuLaw.Digital.ConditionalAccess
