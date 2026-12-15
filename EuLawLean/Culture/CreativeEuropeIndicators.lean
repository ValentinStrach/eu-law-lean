import EuLawLean.Institutions.OfficialJournal

/-!
# Additional performance indicators of Creative Europe: Delegated Regulation (EU) 2019/1974

Source: Commission Delegated Regulation (EU) 2019/1974 of 17 May 2019 supplementing Regulation
(EU) No 1295/2013 by establishing additional qualitative and quantitative performance indicators,
OJ L 308, 29.11.2019, p. 1, ELI <http://data.europa.eu/eli/reg_del/2019/1974/oj>, original text
32019R1974 (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): four additional indicators for the general objectives, the number of jobs, the
  leveraged financial contribution, the number of people accessing works, and the number and
  share of audiovisual companies with an improved market position.
* Art. 1(2): five additional indicators for the specific objectives, transnational partnerships,
  transnational cultural activities, participants with improved competences (including the
  proportion of women), qualitative evidence of success stories, and the list of awards and
  nominations.
* Art. 1(3): further indicators, including the number of admissions and the share of admissions
  for films from other Member States.
* Art. 2: entry into force on the twentieth day following publication.

Assumptions: the indicator definitions are data; the ones read are represented, without
asserting completeness of the Annex-like lists.
-/

namespace EuLaw.Culture.CreativeEuropeIndicators

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Indicators by group (Art. 1) -/

/-- Art. 1(1): the indicators for the general objectives, as read. -/
def generalIndicators : List String :=
  ["jobs generated", "financial contribution leveraged", "people accessing works",
   "audiovisual companies with improved market position"]

/-- Art. 1(1): four indicators are read for the general objectives. -/
theorem general_count : generalIndicators.length = 4 := rfl

/-- Art. 1(2): the indicators for the specific objectives, as read. -/
def specificIndicators : List String :=
  ["transnational partnerships", "transnational cultural activities",
   "participants with improved competences", "qualitative evidence of success stories",
   "awards and nominations"]

/-- Art. 1(2): five indicators are read. -/
theorem specific_count : specificIndicators.length = 5 := rfl

/-- Art. 1(3): the admissions indicators read. -/
def admissionsIndicators : List String :=
  ["admissions for films from other Member States",
   "share of admissions for films from other Member States"]

/-- Art. 1(3): two indicators are read. -/
theorem admissions_count : admissionsIndicators.length = 2 := rfl

/-- The indicators read in total. -/
def allRead : List String :=
  generalIndicators ++ specificIndicators ++ admissionsIndicators

/-- Eleven indicators are read. -/
theorem all_count : allRead.length = 11 := rfl

/-! ## Kinds of indicator -/

/-- The indicators are quantitative or qualitative. -/
inductive Kind where
  /-- A measured number. -/
  | quantitative
  /-- A qualitative evidence. -/
  | qualitative
  deriving DecidableEq, Repr

/-- Art. 1: the kind of the two examples of the text. -/
def kindOf : String → Kind
  | "jobs generated" => .quantitative
  | "qualitative evidence of success stories" => .qualitative
  | _ => .quantitative

/-- A number of jobs is quantitative. -/
theorem jobs_quantitative : kindOf "jobs generated" = .quantitative := rfl

/-- Success stories are qualitative. -/
theorem stories_qualitative : kindOf "qualitative evidence of success stories" = .qualitative :=
  rfl

/-- The two kinds differ, so the distinction is meaningful. -/
theorem kinds_differ : kindOf "jobs generated" ≠ kindOf "qualitative evidence of success stories" := by
  unfold kindOf
  decide

/-! ## Shares and proportions -/

/-- A share, in basis points, of a part of a whole. -/
def shareBp (part whole : Nat) : Nat :=
  part * 10000 / whole

/-- Half of the whole is 5000 basis points. -/
theorem half_share : shareBp 5 10 = 5000 := by decide

/-- The whole is 10000 basis points. -/
theorem whole_share : shareBp 10 10 = 10000 := by decide

/-- A proportion of women is valid when the women do not exceed the participants. -/
def womenShareValid (women participants : Nat) : Bool :=
  decide (women ≤ participants)

/-- All women among all participants is valid. -/
theorem all_women : womenShareValid 10 10 = true := by decide

/-- More women than participants is not. -/
theorem too_many_women : womenShareValid 11 10 = false := by decide

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 2: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Culture.CreativeEuropeIndicators
