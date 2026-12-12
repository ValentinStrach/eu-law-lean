import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Environment.GMO
import EuLawLean.Food.GMOTraceability

/-!
# Unique identifiers for GMOs, Commission Regulation (EC) No 65/2004

Commission Regulation (EC) No 65/2004 of 14 January 2004 establishing a system for the
development and assignment of unique identifiers for genetically modified organisms (OJ L 10,
16.1.2004, p. 5), ELI <http://data.europa.eu/eli/reg/2004/65/oj>. Adopted under Art. 8 of
Regulation (EC) No 1830/2003 (`EuLaw.Food.GMOTraceability`), whose Art. 4 makes operators
transmit the unique identifier of each GMO along the chain.

Version used: the original text 32004R0065, retrieved from CELLAR. CELLAR records no amending
act and no corrigendum, so the seven articles and the Annex read are the text in force. No
judgment of the Court of Justice is linked to the act by CELLAR; none is cited. Pending
proposals were not checked against their text; none is modelled.

## Checked figures and rules
* Art. 1(1): GMOs authorised for placing on the market under Directive 2001/18/EC or other
  Community legislation, and applications under such legislation. Art. 1(2): not medicinal
  products for human and veterinary use authorised under Regulation (EEC) No 2309/93, nor
  applications under it.
* Art. 2(1): every application includes a unique identifier for each GMO concerned. Art. 2(2):
  the applicant develops it in the Annex format after consulting the OECD BioTrack product
  database and the Biosafety clearing house to see whether one already exists.
* Art. 3(a) to (c): the consent or authorisation specifies the identifier; the Commission, or
  where appropriate the competent authority that took the final decision, communicates it in
  writing to the Biosafety clearing house as soon as possible; it is recorded in the
  Commission's registers.
* Art. 4(1): identifiers are assigned to all GMOs consented under Directive 90/220/EEC before
  entry into force. Art. 4(2): the consent holder, or where appropriate the competent
  authority, consults BioTrack and the clearing house.
* Art. 5: identifier already developed: within 90 days following entry into force, the consent
  holder (or the competent authority) communicates in writing to the Commission (a) that fact
  and (b) the details; recorded in the registers; communicated to the clearing house.
* Art. 6: no identifier yet: the consent holder (or the competent authority) develops one; the
  consent holder communicates the details in writing within 90 days following entry into force
  to the competent authority granting consent, which immediately transmits them to the
  Commission; recorded; communicated to the clearing house.
* Art. 7: entry into force on the date of publication, 16 January 2004.
* Annex, Section A, point 1: nine alphanumeric digits in total: applicant or consent holder (two
  or three), transformation event (five or six), one final numerical verification digit.
  Point 2: the applicant component is followed by a dash; applicants listed in the BioTrack code
  table keep their code; a new applicant may not use an existing code. Point 3: one designation
  per event, consistent with BioTrack, no duplication; a stacked event gets a novel
  identifier. Point 4: the verification digit is separated by a dash; it is the iterated sum of
  the values of the alphanumeric digits (0 to 9 for digits, 1 to 26 for A to Z) until a single
  digit remains; worked example CED-AB891 gives CED-AB891-6.
* Annex, Section B: Section A applies to micro-organisms and animals unless another format is
  adopted internationally and endorsed at Community level.

## Assumptions
* Annex points 5 and 6 (the forms of digits and letters) are images not in the text retrieved,
  and in point 4 the zero itself is an image ("from [image] to 9"). Letters are read as the
  capitals A to Z only; the zero is accepted written either as `0` or as the slashed zero `Ø`,
  both with value 0, and two identifiers differing only in that spelling are treated as the
  same identifier when checking for duplicates (`sameId`).
* The verification digit is the digital root of the sum: the iterated sum is computed by
  `digitalRoot` and shown equal to the closed form `1 + (n - 1) % 9` (0 only for a zero sum).
* Art. 2(2) and Art. 4(2): the purpose of the consultation is read as an obligation to reuse an
  identifier already developed in the Annex format for that GMO (BioTrack first, then the
  clearing house), and otherwise to propose one not already used in either database.
* "Prior to the entry into force" (Arts. 4 to 6) is read as strictly before 16 January 2004.
* The 90-day periods of Arts. 5(2) and 6(3) are computed under Regulation 1182/71 from the day of
  entry into force (the day itself not counted); the Commission's public holidays are an input.
* "As soon as possible" (Arts. 3(b), 5(4), 6(5)) and "immediately" (Art. 6(3)) are Boolean
  inputs.
* The reference to Regulation 2309/93 in Art. 1(2) is kept as written; its replacement by later
  legislation was not checked in this run.
-/

namespace EuLaw.Food.GMOIdentifiers

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 7: entry into force -/

/-- Art. 7 and the OJ reference: published in OJ L 10 of 16 January 2004. -/
def published : Date := ⟨2004, 1, 16⟩

/-- Art. 7: entry into force on the date of publication. -/
def inForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .dayOfPublication)

/-- Art. 7: the Regulation entered into force on 16 January 2004. -/
theorem inForce_eq : inForce = ⟨2004, 1, 16⟩ := rfl

/-! ## Annex, Section A, points 4 to 6: characters and their values -/

/-- Annex, Section A, points 4 to 6: numerical value of a character: 0 to 9 for the digits
    (including the slashed zero, see Assumptions), 1 to 26 for the letters A to Z; `none` for
    any other character. -/
def charValue (c : Char) : Option Nat :=
  if '0' ≤ c ∧ c ≤ '9' then some (c.toNat - '0'.toNat)
  else if 'A' ≤ c ∧ c ≤ 'Z' then some (c.toNat - 'A'.toNat + 1)
  else if c = 'Ø' then some 0
  else none

/-- Annex, Section A, point 1: an alphanumeric digit of the identifier. -/
def isAlnum (c : Char) : Bool := (charValue c).isSome

/-- Annex, Section A, points 1 and 4: a numerical digit (the verification digit must be one). -/
def isDigitChar (c : Char) : Bool := decide ('0' ≤ c ∧ c ≤ '9') || c == 'Ø'

/-- Annex, Section A, point 4: value used in the sum (0 for a character without value). -/
def charVal (c : Char) : Nat := (charValue c).getD 0

/-- Annex, Section A, point 4: sum of the values of the alphanumeric digits. -/
def valueSum : List Char → Nat
  | [] => 0
  | c :: cs => charVal c + valueSum cs

/-- Helper for Annex, Section A, point 4: the sum over two blocks of characters. -/
theorem valueSum_append (xs ys : List Char) : valueSum (xs ++ ys) = valueSum xs + valueSum ys := by
  induction xs with
  | nil => simp [valueSum]
  | cons x xs ih => simp only [List.cons_append, valueSum, ih]; omega

/-! ## Annex, Section A, point 4: the iterated digit sum -/

/-- Annex, Section A, point 4: sum of the decimal digits of `n` (`fuel` bounds the recursion). -/
def digitSumAux : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, n => n % 10 + digitSumAux fuel (n / 10)

/-- Annex, Section A, point 4: "adding the remaining digits together": sum of the decimal digits. -/
def digitSum (n : Nat) : Nat := digitSumAux n n

/-- Annex, Section A, point 4: the sum is iterated "until the final sum is a single numerical
    digit" (`fuel` bounds the iteration). -/
def rootAux : Nat → Nat → Nat
  | 0, n => n
  | fuel + 1, n => if n < 10 then n else rootAux fuel (digitSum n)

/-- Annex, Section A, point 4: the single digit reached by iterating the digit sum. -/
def digitalRoot (n : Nat) : Nat := rootAux n n

/-- Helper for Annex, Section A, point 4: the digit sum never exceeds the number. -/
theorem digitSumAux_le : ∀ (f n : Nat), digitSumAux f n ≤ n
  | 0, n => by simp [digitSumAux]
  | f + 1, n => by
    have := digitSumAux_le f (n / 10)
    simp only [digitSumAux]; omega

/-- Helper for Annex, Section A, point 4: the digit sum of a number of two digits or more is
    smaller, so the iteration ends. -/
theorem digitSumAux_lt : ∀ (f n : Nat), 10 ≤ n → digitSumAux f n < n
  | 0, n, h => by simp [digitSumAux]; omega
  | f + 1, n, h => by
    have := digitSumAux_le f (n / 10)
    simp only [digitSumAux]; omega

/-- Helper for Annex, Section A, point 4: casting out nines. -/
theorem digitSumAux_mod : ∀ (f n : Nat), n ≤ f → digitSumAux f n % 9 = n % 9
  | 0, n, h => by simp [digitSumAux]; omega
  | f + 1, n, h => by
    have := digitSumAux_mod f (n / 10) (by omega)
    simp only [digitSumAux]; omega

/-- Helper for Annex, Section A, point 4: a positive number has a positive digit sum. -/
theorem digitSumAux_pos : ∀ (f n : Nat), 1 ≤ n → n ≤ f → 1 ≤ digitSumAux f n
  | 0, n, h1, h2 => by omega
  | f + 1, n, h1, h2 => by
    simp only [digitSumAux]
    by_cases h : 1 ≤ n / 10
    · have := digitSumAux_pos f (n / 10) h (by omega); omega
    · omega

/-- Helper for Annex, Section A, point 4. -/
theorem digitSum_lt (n : Nat) (h : 10 ≤ n) : digitSum n < n := digitSumAux_lt n n h

/-- Helper for Annex, Section A, point 4. -/
theorem digitSum_mod (n : Nat) : digitSum n % 9 = n % 9 := digitSumAux_mod n n (Nat.le_refl n)

/-- Helper for Annex, Section A, point 4. -/
theorem digitSum_pos (n : Nat) (h : 1 ≤ n) : 1 ≤ digitSum n :=
  digitSumAux_pos n n h (Nat.le_refl n)

/-- Helper for Annex, Section A, point 4: enough iterations give a single digit. -/
theorem rootAux_lt : ∀ (f n : Nat), n ≤ f + 9 → rootAux f n < 10
  | 0, n, h => by simp only [rootAux]; omega
  | f + 1, n, h => by
    simp only [rootAux]
    split
    · assumption
    · have := digitSum_lt n (by omega)
      exact rootAux_lt f _ (by omega)

/-- Helper for Annex, Section A, point 4: the iteration keeps the remainder modulo 9. -/
theorem rootAux_mod : ∀ (f n : Nat), rootAux f n % 9 = n % 9
  | 0, n => rfl
  | f + 1, n => by
    simp only [rootAux]
    split
    · rfl
    · rw [rootAux_mod f]; exact digitSum_mod n

/-- Helper for Annex, Section A, point 4: the iteration keeps a positive sum positive. -/
theorem rootAux_pos : ∀ (f n : Nat), 1 ≤ n → 1 ≤ rootAux f n
  | 0, n, h => by simp only [rootAux]; exact h
  | f + 1, n, h => by
    simp only [rootAux]
    split
    · exact h
    · exact rootAux_pos f _ (digitSum_pos n h)

/-- Annex, Section A, point 4: the verification digit is a single numerical digit. -/
theorem digitalRoot_lt (n : Nat) : digitalRoot n < 10 := rootAux_lt n n (by omega)

/-- Annex, Section A, point 4: the iterated sum keeps the remainder modulo 9. -/
theorem digitalRoot_mod (n : Nat) : digitalRoot n % 9 = n % 9 := rootAux_mod n n

/-- Annex, Section A, point 4: closed form of the iterated sum (the digital root). -/
theorem digitalRoot_eq (n : Nat) :
    digitalRoot n = if n = 0 then 0 else 1 + (n - 1) % 9 := by
  have h1 := digitalRoot_lt n
  have h2 := digitalRoot_mod n
  have h3 : 1 ≤ n → 1 ≤ digitalRoot n := fun h => rootAux_pos n n h
  have h4 : n = 0 → digitalRoot n = 0 := by intro h; subst h; rfl
  split <;> omega

/-! ## Annex, Section A, points 1 to 4: the identifier -/

/-- Annex, Section A, point 4: the verification digit of the alphanumeric digits. -/
def verificationDigit (cs : List Char) : Nat := digitalRoot (valueSum cs)

/-- Annex, Section A, point 1: the three components of a unique identifier. -/
structure UniqueId where
  /-- Annex, Section A, point 2: applicant or consent holder component. -/
  applicant : List Char
  /-- Annex, Section A, point 3: transformation event component. -/
  event : List Char
  /-- Annex, Section A, point 4: verification digit. -/
  check : Nat
  deriving DecidableEq, Repr

/-- Annex, Section A, points 1 to 4: the identifier has the prescribed format: two or three
    alphanumeric digits for the applicant, five or six for the event (eight in all), and the
    correct verification digit. -/
def UniqueId.wellFormed (u : UniqueId) : Bool :=
  (u.applicant.length == 2 || u.applicant.length == 3) &&
    u.applicant.length + u.event.length == 8 &&
    u.applicant.all isAlnum && u.event.all isAlnum &&
    u.check == verificationDigit (u.applicant ++ u.event)

/-- Annex, Section A, point 1: nine alphanumeric digits in total. -/
theorem wellFormed_nine (u : UniqueId) (h : u.wellFormed = true) :
    u.applicant.length + u.event.length + 1 = 9 := by
  simp only [UniqueId.wellFormed, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
  omega

/-- Annex, Section A, point 1: the event component has five or six alphanumeric digits. -/
theorem wellFormed_event (u : UniqueId) (h : u.wellFormed = true) :
    u.event.length = 5 ∨ u.event.length = 6 := by
  simp only [UniqueId.wellFormed, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
  omega

/-- Annex, Section A, point 1: the verification digit is a single numerical digit. -/
theorem wellFormed_check (u : UniqueId) (h : u.wellFormed = true) : u.check < 10 := by
  simp only [UniqueId.wellFormed, Bool.and_eq_true, beq_iff_eq] at h
  rw [h.2]; exact digitalRoot_lt _

/-- Annex, Section A, point 4: the verification digit adds no information: two well-formed
    identifiers with the same applicant and event components are equal. -/
theorem wellFormed_check_determined (u v : UniqueId) (hu : u.wellFormed = true)
    (hv : v.wellFormed = true) (ha : u.applicant = v.applicant) (he : u.event = v.event) :
    u = v := by
  obtain ⟨a, e, c⟩ := u
  obtain ⟨a', e', c'⟩ := v
  simp only [UniqueId.wellFormed, Bool.and_eq_true, beq_iff_eq] at hu hv
  simp only at ha he
  subst ha; subst he
  rw [hu.2, hv.2]

/-- Annex, Section A, point 4: a substituted digit whose value differs modulo 9 is detected
    (`s` is the sum of the other digits). -/
theorem substitution_detected (s a b : Nat) (h : a % 9 ≠ b % 9) :
    digitalRoot (s + a) ≠ digitalRoot (s + b) := by
  intro heq
  have h1 := digitalRoot_mod (s + a)
  have h2 := digitalRoot_mod (s + b)
  rw [heq] at h1
  omega

/-- Annex, Section A, point 4: counterexample: substituting a digit by one whose value is 9
    more (A for J, 1 for J, B for K...) is not detected. -/
theorem substitution_nine_undetected (s a : Nat) (h : 1 ≤ s + a) :
    digitalRoot (s + a) = digitalRoot (s + (a + 9)) := by
  rw [digitalRoot_eq, digitalRoot_eq]
  split <;> split <;> omega

/-- Annex, Section A, point 4: counterexample: transposing two adjacent digits is never
    detected, since the sum ignores order. -/
theorem transposition_undetected (pre post : List Char) (x y : Char) :
    verificationDigit (pre ++ x :: y :: post) = verificationDigit (pre ++ y :: x :: post) := by
  unfold verificationDigit
  rw [valueSum_append, valueSum_append]
  simp only [valueSum]
  rw [Nat.add_left_comm (charVal x) (charVal y)]

/-- Annex, Section A, point 4: the character written for a verification digit. -/
def digitChar (n : Nat) : Char := Char.ofNat ('0'.toNat + n)

/-- Annex, Section A, points 2 and 4: the identifier as written, components separated by dashes. -/
def UniqueId.render (u : UniqueId) : String :=
  String.ofList (u.applicant ++ '-' :: u.event ++ ['-', digitChar u.check])

/-- Annex, Section A, points 1, 2 and 4: reading a written identifier (three dash-separated
    components, the last a single numerical digit). -/
def parse (s : String) : Option UniqueId :=
  match s.splitOn "-" with
  | [a, e, d] =>
    match d.toList with
    | [c] => if isDigitChar c then some ⟨a.toList, e.toList, charVal c⟩ else none
    | _ => none
  | _ => none

/-- Annex, Section A: a written identifier is valid. -/
def isValid (s : String) : Bool :=
  match parse s with
  | some u => u.wellFormed
  | none => false

/-- Annex, Section A, points 2 to 4: develop the identifier from the applicant and event
    components, adding the verification digit; `none` if a component is not in the format. -/
def develop (applicant event : String) : Option String :=
  let u : UniqueId :=
    ⟨applicant.toList, event.toList, verificationDigit (applicant.toList ++ event.toList)⟩
  if u.wellFormed then some u.render else none

/-- Annex, Section A, point 4: the worked example CED-AB891, as components. -/
def cedExample : UniqueId := ⟨['C', 'E', 'D'], ['A', 'B', '8', '9', '1'], 6⟩

/-- Annex, Section A, point 4: non-vacuity: the worked example CED-AB891-6 is well formed. -/
theorem cedExample_wellFormed : cedExample.wellFormed = true := by decide

/-- Annex, Section A, point 4: the verification digit of CED-AB891 is 6. -/
theorem cedExample_check :
    verificationDigit (cedExample.applicant ++ cedExample.event) = 6 := by decide

/-! ## Annex, Section B: micro-organisms and animals -/

/-- Annex, introduction: plants (Section A), micro-organisms and animals (Section B). -/
inductive OrganismKind where
  | plant
  | microOrganism
  | animal
  deriving DecidableEq, Repr

/-- Annex, Section B: the Section A format applies, for micro-organisms and animals unless
    another format is adopted internationally and endorsed at Community level. -/
def sectionAApplies (k : OrganismKind) (otherFormatEndorsed : Bool) : Bool :=
  match k with
  | .plant => true
  | _ => !otherFormatEndorsed

/-- Annex, Section B: plants always use the Section A format. -/
theorem plants_sectionA (e : Bool) : sectionAApplies .plant e = true := rfl

/-- Annex, Section B: without an endorsed international format, Section A applies to all. -/
theorem sectionA_default (k : OrganismKind) : sectionAApplies k false = true := by
  cases k <;> rfl

/-! ## Art. 1: scope -/

/-- Art. 1 and Art. 4(1): the legal basis of the consent, authorisation or application. -/
inductive Basis where
  /-- Art. 1(1): Directive 2001/18/EC. -/
  | dir2001_18
  /-- Art. 1(1): other Community legislation. -/
  | otherCommunity
  /-- Art. 1(2): medicinal products under Regulation (EEC) No 2309/93. -/
  | reg2309_93
  /-- Art. 4(1): consents under Directive 90/220/EEC. -/
  | dir90_220
  deriving DecidableEq, Repr

/-- Art. 1(1): an authorisation granted, or an application pending. -/
inductive Stage where
  | authorised
  | application
  deriving DecidableEq, Repr

/-- Art. 1: a GMO, with the legislation and stage of its placing on the market. -/
structure Subject where
  /-- Art. 1(1): the organism (GMO within Art. 2(2) of Directive 2001/18/EC). -/
  organism : EuLaw.Environment.GMO.Organism
  /-- Art. 1: the legislation concerned. -/
  basis : Basis
  /-- Art. 1(1): authorised or applied for. -/
  stage : Stage

/-- Art. 1 and Art. 4(1): the Regulation applies: a GMO under Directive 2001/18/EC, other
    Community legislation or (Chapter III) Directive 90/220/EEC, not a medicinal product under
    Regulation 2309/93. -/
def inScope (s : Subject) : Bool :=
  s.organism.inScope && s.basis != .reg2309_93

/-- Art. 1(2): medicinal products authorised under Regulation 2309/93, and applications under
    it, are excluded. -/
theorem medicinal_excluded (s : Subject) (h : s.basis = .reg2309_93) : inScope s = false := by
  simp [inScope, h]

/-- Art. 1(1): applications are covered as authorisations are. -/
theorem stage_irrelevant (s : Subject) (st : Stage) : inScope { s with stage := st } = inScope s :=
  rfl

/-! ## Art. 2(1) and Annex, point 2: applications and the applicant code table -/

/-- Art. 2(1): a GMO in an application, with the identifier given (if any). -/
structure ApplicationGMO where
  /-- Art. 2(1): the GMO concerned. -/
  name : String
  /-- Art. 2(1): the unique identifier included in the application. -/
  identifier : Option String
  deriving DecidableEq, Repr

/-- Art. 2(1): the application includes a valid unique identifier for each GMO concerned. -/
def applicationComplete (gmos : List ApplicationGMO) : Bool :=
  gmos.all fun g => match g.identifier with
    | some i => isValid i
    | none => false

/-- Art. 2(1): an application omitting the identifier of one GMO is incomplete. -/
theorem missing_identifier_incomplete (gmos : List ApplicationGMO) (g : ApplicationGMO)
    (hg : g ∈ gmos) (h : g.identifier = none) : applicationComplete gmos = false := by
  unfold applicationComplete
  rw [Bool.eq_false_iff]
  intro hall
  rw [List.all_eq_true] at hall
  have := hall g hg
  rw [h] at this
  exact Bool.false_ne_true this

/-- Annex, Section A, point 2: an entry of the applicant code table of the OECD BioTrack
    database. -/
structure CodeEntry where
  /-- Annex, point 2: the applicant or consent holder. -/
  holder : String
  /-- Annex, point 2: its two or three alphanumeric digits. -/
  code : List Char
  deriving DecidableEq, Repr

/-- Annex, Section A, point 2: the code already assigned to a holder in the table. -/
def codeFor (table : List CodeEntry) (holder : String) : Option (List Char) :=
  (table.find? fun e => e.holder == holder).map (·.code)

/-- Annex, Section A, point 2: the applicant component is acceptable: a listed applicant keeps
    its code; a new applicant may not use an existing code. -/
def applicantCodeOk (table : List CodeEntry) (holder : String) (code : List Char) : Bool :=
  match codeFor table holder with
  | some c => code == c
  | none => !(table.any fun e => e.code == code)

/-- Annex, Section A, point 2: the national authorities add a new applicant's code to the
    table. -/
def registerApplicant (table : List CodeEntry) (holder : String) (code : List Char) :
    List CodeEntry :=
  match codeFor table holder with
  | some _ => table
  | none => table ++ [⟨holder, code⟩]

/-- Annex, Section A, point 2: a listed applicant must keep its code. -/
theorem listed_keeps_code (table : List CodeEntry) (holder : String) (c code : List Char)
    (h : codeFor table holder = some c) (ok : applicantCodeOk table holder code = true) :
    code = c := by
  simp only [applicantCodeOk, h, beq_iff_eq] at ok
  exact ok

/-- Annex, Section A, point 2: a new applicant's code differs from every code in the table. -/
theorem new_code_fresh (table : List CodeEntry) (holder : String) (code : List Char)
    (h : codeFor table holder = none) (ok : applicantCodeOk table holder code = true) :
    ∀ e ∈ table, e.code ≠ code := by
  intro e he heq
  simp only [applicantCodeOk, h, Bool.not_eq_true', List.any_eq_false, beq_iff_eq] at ok
  exact ok e he heq

/-! ## Art. 2(2), Art. 4(2) and Annex, point 3: consultation of BioTrack and the clearing house -/

/-- Art. 2(2): an entry in the OECD BioTrack product database or the Biosafety clearing house. -/
structure DbEntry where
  /-- Annex, point 3: the GMO (transformation event in its organism). -/
  gmo : String
  /-- The unique identifier recorded for it. -/
  identifier : String
  deriving DecidableEq, Repr

/-- Art. 2(2): an identifier already developed in the Annex format for that GMO in a database. -/
def lookup (db : List DbEntry) (gmo : String) : Option String :=
  (db.find? fun e => e.gmo == gmo && isValid e.identifier).map (·.identifier)

/-- Arts. 2(2) and 4(2): result of consulting BioTrack, then the clearing house. -/
def existingIdentifier (biotrack bch : List DbEntry) (gmo : String) : Option String :=
  match lookup biotrack gmo with
  | some i => some i
  | none => lookup bch gmo

/-- Annex, points 4 to 5 (see Assumptions): the identifier with every slashed zero written `0`. -/
def normalise (s : String) : String := s.map fun c => if c = 'Ø' then '0' else c

/-- Annex, point 3 (see Assumptions): two written identifiers are the same identifier. -/
def sameId (a b : String) : Bool := normalise a == normalise b

/-- Annex, point 3: the identifier is already used in a database (no duplication). -/
def usedIn (db : List DbEntry) (i : String) : Bool := db.any fun e => sameId e.identifier i

/-- Art. 2(2), Annex point 3 (see Assumptions): the identifier to use: the existing one if any,
    otherwise the applicant's proposal if it is in the format and not already used. -/
def identifierToUse (biotrack bch : List DbEntry) (gmo proposal : String) : Option String :=
  match existingIdentifier biotrack bch gmo with
  | some i => some i
  | none =>
    if isValid proposal && !usedIn biotrack proposal && !usedIn bch proposal then some proposal
    else none

/-- Helper for Art. 2(2): an identifier found in a database is in the Annex format. -/
theorem lookup_valid (db : List DbEntry) (gmo i : String) (h : lookup db gmo = some i) :
    isValid i = true := by
  unfold lookup at h
  cases hf : db.find? (fun e => e.gmo == gmo && isValid e.identifier) with
  | none => rw [hf] at h; simp at h
  | some e =>
    rw [hf] at h
    simp only [Option.map_some, Option.some.injEq] at h
    have := List.find?_some hf
    simp only [Bool.and_eq_true] at this
    rw [← h]; exact this.2

/-- Art. 2(2): an identifier already developed for the GMO is reused. -/
theorem existing_reused (biotrack bch : List DbEntry) (gmo proposal i : String)
    (h : existingIdentifier biotrack bch gmo = some i) :
    identifierToUse biotrack bch gmo proposal = some i := by
  simp [identifierToUse, h]

/-- Art. 2(2) and Annex, point 1: the identifier to use is always in the Annex format. -/
theorem identifierToUse_valid (biotrack bch : List DbEntry) (gmo proposal i : String)
    (h : identifierToUse biotrack bch gmo proposal = some i) : isValid i = true := by
  unfold identifierToUse at h
  unfold existingIdentifier at h
  cases h1 : lookup biotrack gmo with
  | some j => rw [h1] at h; simp only [Option.some.injEq] at h; rw [← h]; exact lookup_valid _ _ _ h1
  | none =>
    rw [h1] at h
    cases h2 : lookup bch gmo with
    | some j => rw [h2] at h; simp only [Option.some.injEq] at h; rw [← h]; exact lookup_valid _ _ _ h2
    | none =>
      rw [h2] at h
      simp only at h
      split at h
      · rename_i hc
        simp only [Option.some.injEq] at h
        simp only [Bool.and_eq_true] at hc
        rw [← h]; exact hc.1.1
      · simp at h

/-- Annex, point 3: a new identifier does not duplicate one in either database. -/
theorem new_identifier_not_duplicated (biotrack bch : List DbEntry) (gmo proposal : String)
    (hn : existingIdentifier biotrack bch gmo = none)
    (h : identifierToUse biotrack bch gmo proposal = some proposal) :
    usedIn biotrack proposal = false ∧ usedIn bch proposal = false := by
  simp only [identifierToUse, hn] at h
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true, Bool.not_eq_true'] at hc
    exact ⟨hc.1.2, hc.2⟩
  · simp at h

/-- Annex, point 3: a stacked-gene GMO gets a novel identifier, different from those of its
    single events and from any identifier in the databases. -/
def stackedNovel (stack : String) (singleEvents : List String) (biotrack bch : List DbEntry) :
    Bool :=
  isValid stack && !singleEvents.any (sameId · stack) && !usedIn biotrack stack &&
    !usedIn bch stack

/-! ## Art. 3: consent or authorisation granted -/

/-- Arts. 3 to 6: the actors. -/
inductive Actor where
  | applicant
  | consentHolder
  | competentAuthority
  | commission
  | biosafetyClearingHouse
  deriving DecidableEq, Repr

/-- Arts. 3(b), 5(4), 6(5): who communicates the identifier to the Biosafety clearing house:
    the Commission, or where appropriate the competent authority that took the final decision. -/
def mayCommunicateToBCH (finalDecisionByCA : Bool) : Actor → Bool
  | .commission => true
  | .competentAuthority => finalDecisionByCA
  | _ => false

/-- Art. 3: what happens when consent or authorisation is granted. -/
structure Grant where
  /-- Art. 3(a): the identifier specified in the consent or authorisation. -/
  specifiedIdentifier : Option String
  /-- Art. 3(b): who communicated it to the clearing house, if anyone. -/
  communicatedBy : Option Actor
  /-- Art. 3(b): in writing and as soon as possible (Boolean input). -/
  writtenAndPrompt : Bool
  /-- Art. 3(c): recorded in the relevant registers of the Commission. -/
  recorded : Bool
  deriving DecidableEq, Repr

/-- Art. 3(a) to (c): the grant complies. -/
def grantCompliant (finalDecisionByCA : Bool) (g : Grant) : Bool :=
  (match g.specifiedIdentifier with
    | some i => isValid i
    | none => false) &&
  (match g.communicatedBy with
    | some a => mayCommunicateToBCH finalDecisionByCA a
    | none => false) &&
  g.writtenAndPrompt && g.recorded

/-- Art. 3(b): a consent holder communicating to the clearing house does not discharge the duty. -/
theorem consentHolder_not_bch (g : Grant) (b : Bool) (h : g.communicatedBy = some .consentHolder) :
    grantCompliant b g = false := by
  simp [grantCompliant, h, mayCommunicateToBCH]

/-! ## Arts. 4 to 6: consents granted before entry into force -/

/-- Art. 4(1): a consent granted before entry into force. -/
structure Consent where
  /-- Art. 4(1): the legislation under which consent was granted. -/
  basis : Basis
  /-- Art. 4(1): date of the consent. -/
  granted : Date
  /-- Arts. 5(1) and 6(1): an identifier in the Annex format had been developed. -/
  identifierDeveloped : Bool
  deriving DecidableEq, Repr

/-- Art. 4(1): Chapter III applies: consent under Directive 90/220/EEC before 16 January 2004. -/
def chapterIII (c : Consent) : Bool := c.basis == .dir90_220 && decide (c.granted < inForce)

/-- Arts. 5(1) and 6(1): the two routes. -/
inductive Route where
  /-- Art. 5: identifier already developed. -/
  | art5
  /-- Art. 6: identifier still to be developed. -/
  | art6
  deriving DecidableEq, Repr

/-- Arts. 5(1) and 6(1): the route for a Chapter III consent. -/
def route (c : Consent) : Option Route :=
  if chapterIII c then some (if c.identifierDeveloped then .art5 else .art6) else none

/-- Arts. 5(1) and 6(1): every Chapter III consent follows exactly one route. -/
theorem route_some (c : Consent) (h : chapterIII c = true) :
    route c = some .art5 ∨ route c = some .art6 := by
  unfold route
  cases c.identifierDeveloped <;> simp [h]

/-- Art. 4(2), Arts. 5(1) and 6(1): the route as found by consulting BioTrack and the clearing
    house for the GMO. -/
def routeAfterConsultation (c : Consent) (biotrack bch : List DbEntry) (gmo : String) :
    Option Route :=
  route { c with identifierDeveloped := (existingIdentifier biotrack bch gmo).isSome }

/-- Arts. 4(2) and 5(1): an identifier found by the consultation leads to the Art. 5 route. -/
theorem consultation_found_art5 (c : Consent) (biotrack bch : List DbEntry) (gmo i : String)
    (hc : chapterIII c = true) (h : existingIdentifier biotrack bch gmo = some i) :
    routeAfterConsultation c biotrack bch gmo = some .art5 := by
  have hc' : chapterIII { c with identifierDeveloped := true } = true := hc
  unfold routeAfterConsultation route
  simp [hc', h]

/-- Arts. 4(2) and 6(1): nothing found leads to the Art. 6 route (develop an identifier). -/
theorem consultation_none_art6 (c : Consent) (biotrack bch : List DbEntry) (gmo : String)
    (hc : chapterIII c = true) (h : existingIdentifier biotrack bch gmo = none) :
    routeAfterConsultation c biotrack bch gmo = some .art6 := by
  have hc' : chapterIII { c with identifierDeveloped := false } = true := hc
  unfold routeAfterConsultation route
  simp [hc', h]

/-- Arts. 5(2) and 6(3): last day of the 90 days following entry into force, under
    Regulation 1182/71 (`hol`: the Commission's public holidays). -/
def communicationDeadline (hol : List Date) : Date := periodEndDate hol inForce (.days 90)

/-- Arts. 5(2) and 6(3): the deadline falls at least 90 days after entry into force. -/
theorem deadline_after (hol : List Date) :
    inForce.toDays + 90 ≤ (communicationDeadline hol).toDays := by
  unfold communicationDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact days_le_periodEnd hol inForce 90

/-- Arts. 5(2) and 6(3): a written communication of the identifier. -/
structure Communication where
  /-- Who sent it. -/
  sender : Actor
  /-- To whom. -/
  recipient : Actor
  /-- Date sent. -/
  sent : Date
  /-- In writing. -/
  written : Bool
  /-- Art. 5(2)(a): states that the identifier was already developed in the Annex format. -/
  statesDeveloped : Bool
  /-- Arts. 5(2)(b) and 6(3): the details of the identifier. -/
  identifier : String
  deriving DecidableEq, Repr

/-- Art. 5(2): the consent holder, or where appropriate the competent authority, informs the
    Commission in writing within 90 days of the fact and the details of the identifier. -/
def art5CommunicationOk (hol : List Date) (caWhereAppropriate : Bool) (m : Communication) : Bool :=
  (m.sender == .consentHolder || (caWhereAppropriate && m.sender == .competentAuthority)) &&
    m.recipient == .commission && m.written && m.statesDeveloped && isValid m.identifier &&
    decide (m.sent ≤ communicationDeadline hol)

/-- Art. 6(3): the consent holder informs the competent authority that granted consent in
    writing within 90 days; the authority transmits immediately to the Commission. -/
def art6CommunicationOk (hol : List Date) (m : Communication) (transmittedImmediately : Bool) :
    Bool :=
  m.sender == .consentHolder && m.recipient == .competentAuthority && m.written &&
    isValid m.identifier && decide (m.sent ≤ communicationDeadline hol) && transmittedImmediately

/-- Art. 6(3): unlike Art. 5(2), only the consent holder communicates, and to the competent
    authority, not to the Commission. -/
theorem art6_not_to_commission (hol : List Date) (m : Communication) (t : Bool)
    (h : m.recipient = .commission) : art6CommunicationOk hol m t = false := by
  simp [art6CommunicationOk, h]

/-- Art. 5(2): a communication after the 90 days is late. -/
theorem art5_late (hol : List Date) (b : Bool) (m : Communication)
    (h : (communicationDeadline hol).toDays < m.sent.toDays) :
    art5CommunicationOk hol b m = false := by
  have : ¬ (m.sent ≤ communicationDeadline hol) := fun hle => by
    have : m.sent.toDays ≤ (communicationDeadline hol).toDays := hle
    omega
  simp [art5CommunicationOk, this]

/-- Arts. 5(3), (4) and 6(4), (5): recorded in the Commission's registers and communicated to
    the clearing house (in writing, as soon as possible: Boolean input). -/
def followUpOk (finalDecisionByCA : Bool) (recorded : Bool) (bchBy : Option Actor)
    (writtenAndPrompt : Bool) : Bool :=
  recorded && writtenAndPrompt &&
    match bchBy with
    | some a => mayCommunicateToBCH finalDecisionByCA a
    | none => false

/-- Arts. 4 to 6: the whole Chapter III procedure for a consent is complete. -/
def chapterIIICompliant (hol : List Date) (c : Consent) (m : Communication) (caWhereAppropriate
    transmittedImmediately recorded : Bool) (bchBy : Option Actor) (writtenAndPrompt : Bool) :
    Bool :=
  match route c with
  | some .art5 => art5CommunicationOk hol caWhereAppropriate m &&
      followUpOk caWhereAppropriate recorded bchBy writtenAndPrompt
  | some .art6 => art6CommunicationOk hol m transmittedImmediately &&
      followUpOk caWhereAppropriate recorded bchBy writtenAndPrompt
  | none => true

/-! ## Link with Regulation 1830/2003 -/

/-- Art. 4(1)(b) and Art. 8 of Regulation 1830/2003: the identifiers transmitted along the
    chain are in the format of this Regulation's Annex. -/
def art4InfoIdentifiersValid (i : GMOTraceability.Art4Info) : Bool := i.identifiers.all isValid

/-- Art. 3(c) here and Art. 9(3) of Regulation 1830/2003: every identifier in the register is
    in the Annex format. -/
def registerIdentifiersValid (reg : List GMOTraceability.RegisterEntry) : Bool :=
  reg.all fun e => isValid e.identifier

/-- Art. 3(a) here and Arts. 7(2), 19(2) of Regulation 1829/2003: an identifier entered with a
    GM food or feed authorisation is in the Annex format. -/
def gmAuthorisationIdValid (a : GMFoodFeed.Authorisation) : Bool :=
  match a.uniqueId with
  | some i => isValid i
  | none => true

end EuLaw.Food.GMOIdentifiers
