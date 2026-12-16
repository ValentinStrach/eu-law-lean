import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Designated establishments and legal representatives for e-evidence: Directive (EU) 2023/1544

Source: Directive (EU) 2023/1544 of the European Parliament and of the Council of 12 July 2023
laying down harmonised rules on the designation of designated establishments and the
appointment of legal representatives for the purpose of gathering electronic evidence in
criminal proceedings, OJ L 191, 28.7.2023, p. 181, CELEX 32023L1544, ELI
<https://eur-lex.europa.eu/eli/dir/2023/1544/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32023L1544).

Checked figures and rules:
* Art. 1: the rules on designated establishments and legal representatives of service
  providers offering services in the Union, for decisions and orders gathering electronic
  evidence under Regulation 2023/1543, Directive 2014/41/EU and the 2000 Convention, and
  under national law; no additional national obligations (4); not for providers established
  and offering services exclusively in a single Member State (5).
* Art. 2: service provider (electronic communications, domain name and IP numbering,
  information society services enabling communication or storing data), offering services in
  a Member State (using the service and a substantial connection: establishment, significant
  number of users or targeting), establishment, designated establishment and legal
  representative.
* Art. 3: Member States ensure that providers offering services in the Union designate at
  least one addressee: (a) providers established in the Union with legal personality
  designate a designated establishment, (b) providers not established appoint a legal
  representative in a participating Member State, and (c) providers established in a
  non-participating Member State appoint a legal representative in a participating one; the
  addressee is established or resides where the provider offers services and can be subject
  to enforcement procedures; the provider gives powers and resources; the addressee and the
  provider may be jointly and severally liable.
* Art. 4: the notification to the central authority, with the languages (one of them an
  official language of the Member State where the addressee is established), the territorial
  scope for several addressees, and the public information on the European Judicial Network
  page.
* Art. 5: penalties effective, proportionate and dissuasive, notified by 18 February 2026,
  with annual information on non-compliant providers.
* Art. 6: central authorities designated and coordinated.
* Art. 7: transposition by 18 February 2026.
* Art. 8: an evaluation by 18 August 2029.
* Art. 9: entry into force on the twentieth day following publication (OJ of 28 July 2023, so
  17 August 2023).
* Art. 10: addressed to the Member States.

Assumptions:
* The provider situations are an enumeration, the conditions Booleans.
* Dates are calendar days.

Not modelled: the details of the cooperating authorities and of the notification register.
-/

namespace EuLaw.CivilJustice.EEvidenceRepresentation

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 3: the addressee per provider situation -/

/-- Art. 3(1): the situations of a provider offering services in the Union. -/
inductive ProviderSituation where
  /-- (a) established in the Union with legal personality. -/
  | establishedInUnion
  /-- (b) not established in the Union. -/
  | notEstablished
  /-- (c) established in a non-participating Member State. -/
  | establishedInNonParticipating
  deriving DecidableEq, Repr

/-- Art. 3(1): the kind of addressee. -/
inductive AddresseeKind where
  | designatedEstablishment
  | legalRepresentative
  deriving DecidableEq, Repr

/-- Art. 3(1): an establishment for a Union-established provider, a representative otherwise.
    -/
def addresseeFor : ProviderSituation → AddresseeKind
  | .establishedInUnion => .designatedEstablishment
  | .notEstablished => .legalRepresentative
  | .establishedInNonParticipating => .legalRepresentative

/-- Art. 3(1)(a): the Union-established provider designates an establishment. -/
theorem union_provider_establishment :
    addresseeFor .establishedInUnion = .designatedEstablishment := rfl

/-- Art. 3(1)(b): the non-established provider appoints a representative. -/
theorem non_established_representative :
    addresseeFor .notEstablished = .legalRepresentative := rfl

/-- Art. 3(1)(c): the provider established in a non-participating State too. -/
theorem non_participating_representative :
    addresseeFor .establishedInNonParticipating = .legalRepresentative := rfl

/-- Art. 3(2): the addressee is established where the provider offers services and can be
    subject to enforcement. -/
def addresseeValid (establishedWhereServices subjectToEnforcement : Bool) : Bool :=
  establishedWhereServices && subjectToEnforcement

/-- Art. 3(2): both conditions are needed. -/
theorem addressee_needs_enforcement : addresseeValid true false = false := rfl

/-- Art. 3(5): the provider and the addressee may be jointly and severally liable, so the
    pair is liable unless both complied. -/
def liable (providerComplied addresseeComplied : Bool) : Bool :=
  !(providerComplied && addresseeComplied)

/-- Art. 3(5): both complying means no liability. -/
theorem no_liability_when_both : liable true true = false := rfl

/-- Art. 3(5): the addressee complying does not shield a non-complying provider. -/
theorem provider_liable : liable false true = true := rfl

/-- Art. 3(5): nor does the provider complying shield a non-complying addressee. -/
theorem addressee_liable : liable true false = true := rfl

/-- Art. 3(4): the provider gives the addressee the necessary powers and resources. -/
def resourced (powers resources : Bool) : Bool := powers && resources

/-! ## Art. 1: obligations not added -/

/-- Art. 1(4): Member States add no obligations beyond the Directive. -/
def noAdditionalObligation (additional : Bool) : Bool := !additional

/-- Art. 1(4): an additional obligation is not allowed. -/
theorem additional_not_allowed : noAdditionalObligation true = false := rfl

/-- Art. 1(5): providers established and offering services in a single Member State only are
    excluded. -/
def covered (singleMemberStateOnly : Bool) : Bool := !singleMemberStateOnly

/-- Art. 1(5): such a provider is not covered. -/
theorem single_state_not_covered : covered true = false := rfl

/-! ## Art. 4: notification, languages and register -/

/-- Art. 4(2): the notified languages include one official language of the Member State
    where the addressee is established. -/
def languagesValid (includesHostLanguage : Bool) : Bool := includesHostLanguage

/-- Art. 4(2): otherwise, the notification is invalid. -/
theorem host_language_required : languagesValid false = false := rfl

/-- Art. 4(4): the information is public on the European Judicial Network page. -/
def registerPublic (isPublic : Bool) : Bool := isPublic

/-! ## Art. 5: penalties -/

/-- Art. 5: the three principles of the penalties. -/
def penaltyPrinciples (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

/-- Art. 5: all three are necessary. -/
theorem penalties_need_all (e p d : Bool) (h : penaltyPrinciples e p d = true) :
    e = true ∧ p = true ∧ d = true := by
  have h' := h
  simp only [penaltyPrinciples, Bool.and_eq_true] at h'
  exact ⟨h'.1.1, h'.1.2, h'.2⟩

/-! ## Art. 6: central authorities -/

/-- Art. 6(1): at least one central authority is designated. -/
def authorityDesignated (n : Nat) : Bool := decide (0 < n)

/-- Art. 6(1): none fails. -/
theorem no_authority : authorityDesignated 0 = false := rfl

/-! ## Arts. 7 to 9: dates -/

/-- Art. 7(1): the transposition date. -/
def transposition : Date := ⟨2026, 2, 18⟩

/-- Art. 5: the penalties are notified on the same date. -/
theorem penalty_notification_same_day : transposition.toDays = (⟨2026, 2, 18⟩ : Date).toDays :=
  rfl

/-- Art. 8: the evaluation date. -/
def evaluation : Date := ⟨2029, 8, 19⟩

/-- Art. 8: the evaluation comes after transposition. -/
theorem evaluation_later : transposition.toDays < evaluation.toDays := by decide

/-- Publication in the Official Journal (OJ L 191, 28.7.2023, p. 181). -/
def published : Date := ⟨2023, 7, 28⟩

/-- Art. 9: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 9: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 9: entry into force on 17 August 2023. -/
theorem inForce_day : inForce.toDays = (⟨2023, 8, 17⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 7 and 9: entry into force precedes the transposition deadline. -/
theorem entry_before_transposition : inForce.toDays < transposition.toDays := by
  rw [inForce_offset]
  decide

/-! ## Art. 10: addressees -/

/-- Art. 10: addressed to the Member States. -/
def addressed (isMemberState : Bool) : Bool := isMemberState

end EuLaw.CivilJustice.EEvidenceRepresentation
