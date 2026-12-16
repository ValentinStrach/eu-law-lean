import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Qualifications of the ECHA Board of Appeal members: Regulation (EC) No 1238/2007

Source: Commission Regulation (EC) No 1238/2007 of 23 October 2007 laying down rules on the
qualifications of the members of the Board of Appeal of the European Chemicals Agency,
OJ L 280, 24.10.2007, p. 10, CELEX 32007R1238, ELI
<https://eur-lex.europa.eu/eli/reg/2007/1238/oj>, retrieved from CELLAR on 16 December 2026
(never consolidated; the CELEX text carries version 32007R1238). Adopted under REACH,
Regulation (EC) No 1907/2006 (Art. 93 of which lists the provisions on the Board of Appeal).

Checked figures and rules:
* Art. 1(1): the Board of Appeal consists of technically and legally qualified members, and
  the Chairman is legally qualified.
* Art. 1(2): the technically qualified members and their alternates hold a university degree
  or an equivalent qualification and have substantial professional experience in hazard
  assessment, exposure assessment or risk management as regards human health or environment
  risks of chemical substances, or in related fields.
* Art. 1(3): the legally qualified members and their alternates are graduates in law and have
  recognised experience in Community law.
* Art. 2: entry into force on the day of publication in the Official Journal (24 October
  2007).

Assumptions:
* The "equivalent qualification" of Art. 1(2) is folded into the university degree condition
  (one Bool), and "substantial" professional experience is a non-empty list of the named
  fields: the length of experience is not in the text.
* The related fields of Art. 1(2) are not modelled: `Field.other` stands for any field other
  than the three named ones and is not treated as qualifying.
* The Board members and their alternates have the same qualifications (Art. 1(2) and (3)
  mention both together), so alternates are not modelled separately.
* A member chairs the Board or not (`chairman`), and a legal member is a law graduate with
  Community law experience: "recognised" is folded into that condition.

Not modelled: the procedure of appointment, the terms of office and the Board's procedure
(Commission Regulation (EC) No 771/2008), and the appeal procedure of REACH.
-/

namespace EuLaw.Chemicals.BoardOfAppeal

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Qualifications and fields of experience (Art. 1) -/

/-- Art. 1(1): the two kinds of qualified member. -/
inductive Qualification where
  | technical
  | legal
  deriving DecidableEq, Repr

/-- Art. 1(2): the fields of experience that qualify, and any other field. -/
inductive Field where
  | hazardAssessment
  | exposureAssessment
  | riskManagement
  /-- Any other field (a related field the text allows, or an unrelated one), not modelled
      as qualifying. -/
  | other
  deriving DecidableEq, Repr

/-- A member or alternate of the Board of Appeal. -/
structure Member where
  qualification : Qualification
  /-- Art. 1(2): university degree or equivalent qualification. -/
  universityDegree : Bool := false
  /-- Art. 1(2): professional experience, by field. -/
  experience : List Field := []
  /-- Art. 1(3): graduate in law. -/
  lawGraduate : Bool := false
  /-- Art. 1(3): recognised experience in Community law. -/
  communityLawExperience : Bool := false
  /-- Chairs the Board (Art. 1(1)). -/
  chairman : Bool := false
  deriving Repr

/-- Art. 1(2): experience qualifies when it is in one of the named fields (a related field
    is not modelled, see the assumptions). -/
def experienceQualifies (m : Member) : Bool :=
  m.experience.any (fun f => f != .other)

/-- Art. 1(2): a technically qualified member has a university degree and substantial
    experience in the relevant fields. -/
def technicallyQualified (m : Member) : Bool :=
  m.universityDegree && experienceQualifies m

/-- Art. 1(3): a legally qualified member is a law graduate with Community law experience. -/
def legallyQualified (m : Member) : Bool :=
  m.lawGraduate && m.communityLawExperience

/-- Art. 1(1) to (3): qualification according to the kind of member. -/
def qualified (m : Member) : Bool :=
  match m.qualification with
  | .technical => technicallyQualified m
  | .legal => legallyQualified m

/-- Art. 1(1): eligible as a member, and the Chairman legally qualified. -/
def boardEligible (m : Member) : Bool :=
  qualified m && (!m.chairman || m.qualification == .legal)

/-- Art. 1(1): the Board consists of technically AND legally qualified members, so both
    kinds must be present. -/
def boardHasBoth (members : List Member) : Bool :=
  members.any (fun m => m.qualification == .technical) &&
    members.any (fun m => m.qualification == .legal)

/-! ## Theorems -/

/-- Art. 1(2): a technically qualified member is exactly one with a degree and qualifying
    experience. -/
theorem technical_iff (m : Member) :
    technicallyQualified m = true ↔ m.universityDegree = true ∧ experienceQualifies m = true := by
  simp [technicallyQualified]

/-- Art. 1(3): a legally qualified member is exactly a law graduate with Community law
    experience. -/
theorem legal_iff (m : Member) :
    legallyQualified m = true ↔ m.lawGraduate = true ∧ m.communityLawExperience = true := by
  simp [legallyQualified]

/-- Art. 1(2): the degree is necessary. -/
theorem technical_needs_degree (m : Member) (h : technicallyQualified m = true) :
    m.universityDegree = true :=
  (technical_iff m).mp h |>.1

/-- Art. 1(2): experience in the relevant fields is necessary. -/
theorem technical_needs_experience (m : Member) (h : technicallyQualified m = true) :
    experienceQualifies m = true :=
  (technical_iff m).mp h |>.2

/-- Art. 1(3): the law degree is necessary. -/
theorem legal_needs_law_degree (m : Member) (h : legallyQualified m = true) :
    m.lawGraduate = true :=
  (legal_iff m).mp h |>.1

/-- Art. 1(3): Community law experience is necessary. -/
theorem legal_needs_community_law (m : Member) (h : legallyQualified m = true) :
    m.communityLawExperience = true :=
  (legal_iff m).mp h |>.2

/-- Art. 1(2): without any experience a member is not technically qualified, whatever her
    degree. -/
theorem no_experience_not_technical (m : Member) :
    technicallyQualified { m with experience := [] } = false := by
  cases m.universityDegree <;> simp [technicallyQualified, experienceQualifies]

/-- Art. 1(2): experience only in a field other than the named ones does not qualify. -/
theorem other_field_not_qualifying :
    experienceQualifies { qualification := .technical, experience := [.other] } = false :=
  rfl

/-- Art. 1(2): experience in risk management qualifies. -/
theorem risk_management_qualifies :
    experienceQualifies { qualification := .technical, experience := [.riskManagement] } = true :=
  rfl

/-- Art. 1(1): a technically qualified member who chairs the Board is not eligible: the
    Chairman is legally qualified. -/
theorem technical_chairman_not_eligible :
    boardEligible ⟨.technical, true, [.hazardAssessment], false, false, true⟩ = false := rfl

/-- Art. 1(1): a legally qualified chairman is eligible. -/
theorem legal_chairman_eligible :
    boardEligible ⟨.legal, false, [], true, true, true⟩ = true := rfl

/-- Art. 1(1): a non-chairing technically qualified member is eligible. -/
theorem technical_member_eligible :
    boardEligible ⟨.technical, true, [.exposureAssessment], false, false, false⟩ = true := rfl

/-- Art. 1(3): a law graduate without Community law experience is not eligible. -/
theorem legal_without_community_law_not_eligible :
    boardEligible ⟨.legal, false, [], true, false, false⟩ = false := rfl

/-- Art. 1(1): a Board of legal members only does not meet the requirement of technically
    AND legally qualified members. -/
theorem board_legal_only_incomplete :
    boardHasBoth [⟨.legal, false, [], true, true, false⟩] = false := rfl

/-- Art. 1(1): a Board with one member of each kind meets it. -/
theorem board_both_kinds :
    boardHasBoth [⟨.technical, true, [.riskManagement], false, false, false⟩,
      ⟨.legal, false, [], true, true, false⟩] = true := rfl

/-! ## Entry into force (Art. 2) -/

/-- Publication in the Official Journal (OJ L 280, 24.10.2007, p. 10). -/
def published : Date := ⟨2007, 10, 24⟩

/-- Art. 2: entry into force on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 2: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 2: the Regulation entered into force on 24 October 2007. -/
theorem inForce_day : entryOn published = published := entry_eq published

/-- Art. 2 is not the Treaty default: entry on publication differs from the twentieth day
    after publication. -/
theorem not_twentieth_day :
    (entryOn published).toDays ≠ (entryIntoForce published none).toDays := by decide

end EuLaw.Chemicals.BoardOfAppeal
