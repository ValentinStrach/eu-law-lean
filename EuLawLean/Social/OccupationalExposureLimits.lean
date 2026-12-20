import EuLawLean.Institutions.OfficialJournal

/-!
# Indicative occupational exposure limit values

Commission Directive 2000/39/EC of 8 June 2000 establishing a first list of indicative
occupational exposure limit values in implementation of Council Directive 98/24/EC on the
protection of the health and safety of workers from the risks related to chemical agents at
work (OJ L 142, 16.6.2000, p. 47), consolidated 02000L0039-20210520 with Directives 2006/15/EC,
2009/161/EU, (EU) 2017/164 and (EU) 2019/1831.
ELI: https://eur-lex.europa.eu/eli/dir/2000/39/oj

Checked figures and rules:
* Art. 1: Community indicative occupational exposure limit values are established for the
  chemical agents of the Annex; the Annex gives, per agent, an eight-hour limit in mg/m3 and in
  ppm, a short-term limit where one is set, and a skin notation. The transcribed rows are
  Diethylether 308 mg/m3 (100 ppm), short-term 616 (200); Acetone 1 210 (500), no short-term;
  Chloroform 10 (2), short-term none, skin; Phosgene 0,08 (0,02), short-term 0,4 (0,1);
  1,1,1-Trichloroethane 555 (100), short-term 1 110 (200); 1,2,4-Trichlorobenzene 15,1 (2),
  short-term 37,8 (5), skin.
* Art. 2: Member States establish national occupational exposure limit values for the Annex
  agents, taking the Community values into account.
* Art. 3(1): transposition by 31 December 2001 at the latest, with a reference to the
  Directive; Art. 3(2): the national provisions are communicated to the Commission.
* Art. 4: Directive 96/94/EC is repealed with effect from the Art. 3(1) date.
* Art. 5: entry into force on the twentieth day following the OJ publication of 16 June 2000,
  that is 6 July 2000.

Assumptions:
* The limit values are kept in hundredths of mg/m3 and of ppm so that the decimal commas of
  the OJ (0,08; 4,8; 15,1) are exact natural numbers.

Not modelled: the Annex rows other than the six transcribed, and Art. 6 (addressees), which
has no operative content.
-/

namespace EuLaw.Social.OccupationalExposureLimits

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Arts. 1 and 2: the Annex agents and their limits -/

/-- One Annex row: the eight-hour and short-term limits in hundredths of mg/m3 and of ppm, and
    the skin notation. -/
structure LimitValues where
  eightHourMgCenti : Nat
  eightHourPpmCenti : Nat
  shortTermMgCenti : Option Nat
  shortTermPpmCenti : Option Nat
  skin : Bool
  deriving DecidableEq, Repr

/-- The six agents transcribed from the Annex. -/
inductive Agent where
  | diethylEther
  | acetone
  | chloroform
  | phosgene
  | trichloroethane
  | trichlorobenzene
  deriving DecidableEq, Repr

/-- The Annex values of the transcribed agents, in hundredths (Art. 1). -/
def limit : Agent → LimitValues
  | .diethylEther => ⟨30800, 10000, some 61600, some 20000, false⟩
  | .acetone => ⟨121000, 50000, none, none, false⟩
  | .chloroform => ⟨1000, 200, none, none, true⟩
  | .phosgene => ⟨8, 2, some 40, some 10, false⟩
  | .trichloroethane => ⟨55500, 10000, some 111000, some 20000, false⟩
  | .trichlorobenzene => ⟨1510, 200, some 3780, some 500, true⟩

/-- The transcribed agents. -/
def agents : List Agent :=
  [.diethylEther, .acetone, .chloroform, .phosgene, .trichloroethane, .trichlorobenzene]

/-- Art. 1: six agents transcribed. -/
theorem agent_count : agents.length = 6 := rfl

/-- Art. 1: an agent is listed when it is one of the Annex agents. -/
def listed (a : Agent) : Bool := agents.elem a

/-- Art. 1: every transcribed agent is listed in the Annex. -/
theorem all_listed (a : Agent) : listed a = true := by
  cases a <;> decide

/-- Art. 1: the short-term value of phosgene is five times its eight-hour value, in both
    units. -/
theorem phosgene_short_term :
    (limit .phosgene).shortTermMgCenti = some 40 ∧
      (limit .phosgene).shortTermPpmCenti = some 10 := ⟨rfl, rfl⟩

/-- Art. 1: acetone has no short-term limit. -/
theorem acetone_no_short_term :
    (limit .acetone).shortTermMgCenti = none ∧
      (limit .acetone).shortTermPpmCenti = none := ⟨rfl, rfl⟩

/-- Art. 1: only chloroform and 1,2,4-trichlorobenzene carry the skin notation among the
    transcribed rows. -/
def skinAgents : List Agent := agents.filter (fun a => (limit a).skin)

/-- Art. 1: two of the six transcribed agents are marked skin. -/
theorem skin_count : skinAgents.length = 2 := by decide

/-- Art. 2: a Member State covers every Annex agent with a national value. -/
def coversAll (national : List Agent) : Bool := agents.all (fun a => national.elem a)

/-- Art. 2: a full national list covers the Annex. -/
theorem full_coverage : coversAll agents = true := by decide

/-- Art. 2: a national list that omits chloroform does not cover the Annex. -/
theorem missing_chloroform :
    coversAll [.diethylEther, .acetone, .phosgene] = false := by decide

/-! ## Arts. 3 to 5: transposition, repeal and entry into force -/

/-- Art. 5: publication on 16 June 2000 (OJ L 142). -/
def published : Date := ⟨2000, 6, 16⟩

/-- Art. 5: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 5: 6 July 2000. -/
theorem entry_eq : entryDate = ⟨2000, 7, 6⟩ := by decide

/-- Art. 5: exactly twenty days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 3(1): transposition by 31 December 2001. -/
def transpositionDeadline : Date := ⟨2001, 12, 31⟩

/-- Art. 3(1): the transposition deadline comes after entry into force. -/
theorem deadline_after_entry : entryDate.toDays < transpositionDeadline.toDays := by decide

/-- Art. 4: Directive 96/94/EC is in force until the Art. 3(1) date. -/
def oldDirectiveInForce (d : Date) : Bool := decide (d.toDays < transpositionDeadline.toDays)

/-- Art. 4: the day before the deadline, Directive 96/94/EC still applies. -/
theorem old_in_force_before : oldDirectiveInForce ⟨2001, 12, 30⟩ = true := by decide

/-- Art. 4: on the deadline it is repealed. -/
theorem old_repealed_on_deadline : oldDirectiveInForce ⟨2001, 12, 31⟩ = false := by decide

end EuLaw.Social.OccupationalExposureLimits
