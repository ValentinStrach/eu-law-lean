import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Morocco Protocol: Regulation (EU) No 1270/2013

Source: Council Regulation (EU) No 1270/2013 of 15 November 2013 on the allocation of
fishing opportunities under the Protocol between the European Union and the Kingdom of
Morocco setting out the fishing opportunities and financial contribution provided for in
the Fisheries Partnership Agreement between the European Union and the Kingdom of Morocco,
OJ L 328, 7.12.2013, p. 40, CELEX 32013R1270, ELI
<https://eur-lex.europa.eu/eli/reg/2013/1270/oj>, retrieved from CELLAR on
20 December 2026 (never consolidated; the CELEX text carries version 32013R1270).

Checked figures and rules:
* Art. 1: the licence lines are allocated as follows: small-scale seiners under 100 GT in
  the north, Spain 20; bottom longliners under 40 GT in the north, Spain 25, Portugal 7;
  bottom longliners of 40 GT to under 150 GT, Portugal 3; rod and pole under 80 GT in the
  south, Spain 10; demersal bottom longliners, Spain 7, Portugal 4; demersal trawlers,
  Spain 5, Italy 0; pole-and-line vessels, Spain 23, France 4. Per Member State: Spain 90,
  Portugal 14, France 4, Italy 0, 108 in all, with Spain's share proved the majority.
* Art. 1: the industrial pelagic quota is 80 000 tonnes per year, Germany 6467 t,
  Lithuania 20693 t, Latvia 11640 t, Netherlands 24567 t, Ireland 2917 t, Poland 4525 t,
  United Kingdom 4525 t, Spain 467 t, Portugal 1555 t, France 2644 t, proved to add up to
  exactly the 80 000 t, with the Netherlands the largest.
* Art. 1: the monthly ceiling is 10 000 t for the whole fleet, 15 000 t from August to
  October, proved to exceed the ordinary ceiling; the annual quota proved lower than twelve
  ordinary monthly ceilings.
* Art. 1: the vessels authorised to fish are 10 of more than 3000 GT, 3 of between 150
  and 3000 GT and 5 of less than 150 GT, 18 in all.
* Art. 1(2): Regulation (EC) No 1006/2008 on fishing authorisations applies (recorded,
  not modelled).
* Art. 1(3): where applications do not cover the opportunities, other Member States may
  apply under Art. 10 of Regulation 1006/2008.
* Art. 1(4): the deadline to confirm non-utilisation is ten working days from the day the
  Commission informs the Member States, modelled as two full working weeks, from a Monday
  proved to span fourteen calendar days.
* Art. 2: entry into force on 8 December 2013, the day after the 7 December 2013
  publication, with application from the entry into force of the Protocol (not stated in
  the Regulation, so kept as a parameter), proved to make the application retroactive when
  the Protocol entered into force before publication.

Assumptions:
* Licences, tonnes and vessel numbers are kept in separate tables so the units cannot be
  mixed.
* A Member State can appear in several categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 1006/2008 and the
authorisation procedure, the tonnage and gear conditions per category beyond their names.
-/

namespace EuLaw.Fisheries.MoroccoAllocation2013

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the licence table -/

/-- The seven licence categories of Art. 1(1). -/
inductive LicenceCategory where
  | northSeiners
  | northBottomLonglinersUnder40
  | northBottomLonglinersOver40
  | southRodAndPole
  | demersalLongliners
  | demersalTrawlers
  | poleAndLine
  deriving DecidableEq, Repr

/-- One licence line. -/
structure LicenceRow where
  category : LicenceCategory
  memberState : String
  licences : Nat
  deriving Repr

/-- Art. 1: the eleven licence lines. -/
def licenceRows : List LicenceRow :=
  [⟨.northSeiners, "Spain", 20⟩,
    ⟨.northBottomLonglinersUnder40, "Spain", 25⟩,
    ⟨.northBottomLonglinersUnder40, "Portugal", 7⟩,
    ⟨.northBottomLonglinersOver40, "Portugal", 3⟩,
    ⟨.southRodAndPole, "Spain", 10⟩,
    ⟨.demersalLongliners, "Spain", 7⟩,
    ⟨.demersalLongliners, "Portugal", 4⟩,
    ⟨.demersalTrawlers, "Spain", 5⟩,
    ⟨.demersalTrawlers, "Italy", 0⟩,
    ⟨.poleAndLine, "Spain", 23⟩,
    ⟨.poleAndLine, "France", 4⟩]

/-- Art. 1: eleven licence lines.
    -/
theorem licence_count : licenceRows.length = 11 := rfl

/-- The licences for a category. -/
def licencesFor (cat : LicenceCategory) : Nat :=
  ((licenceRows.filter (fun r => r.category == cat)).map (·.licences)).foldl (· + ·) 0

/-- Art. 1: the north seiner line is 20 licences.
    -/
theorem northSeiners_licences : licencesFor .northSeiners = 20 := by decide

/-- Art. 1: the north longliner lines under 40 GT total 32 (25 + 7).
    -/
theorem under40_licences : licencesFor .northBottomLonglinersUnder40 = 32 := by decide

/-- Art. 1: the demersal longliner lines total 11 (7 + 4).
    -/
theorem demersalLongliners_licences : licencesFor .demersalLongliners = 11 := by decide

/-- Art. 1: the pole-and-line lines total 27 (23 + 4).
    -/
theorem poleAndLine_licences : licencesFor .poleAndLine = 27 := by decide

/-- The total licences for one Member State. -/
def stateLicences (ms : String) : Nat :=
  ((licenceRows.filter (fun r => r.memberState == ms)).map (·.licences)).foldl (· + ·) 0

/-- Art. 1: Spain holds 90 licences.
    -/
theorem spain_licences : stateLicences "Spain" = 90 := by decide

/-- Art. 1: Portugal holds 14 licences.
    -/
theorem portugal_licences : stateLicences "Portugal" = 14 := by decide

/-- Art. 1: France holds 4 licences and Italy none.
    -/
theorem france_italy_licences :
    stateLicences "France" = 4 ∧ stateLicences "Italy" = 0 := by decide

/-- Art. 1: 108 licences in all.
    -/
theorem licence_total :
    stateLicences "Spain" + stateLicences "Portugal" + stateLicences "France" +
      stateLicences "Italy" = 108 := by decide

/-- Art. 1: Spain holds the majority of the licences.
    -/
theorem spain_majority : 108 < 2 * stateLicences "Spain" := by decide

/-- Art. 1: Italy holds no trawler licence while Spain holds five.
    -/
theorem trawlers_split :
    ((licenceRows.filter (fun r => r.category == .demersalTrawlers && r.memberState == "Italy"))
      |>.map (·.licences)).foldl (· + ·) 0 = 0 ∧
    ((licenceRows.filter (fun r => r.category == .demersalTrawlers && r.memberState == "Spain"))
      |>.map (·.licences)).foldl (· + ·) 0 = 5 := by
  decide

/-! ## Art. 1: the pelagic tonnage -/

/-- One tonnage line of the industrial pelagic quota. -/
structure TonnageRow where
  memberState : String
  tonnes : Nat
  deriving Repr

/-- Art. 1: the ten tonnage lines of the 80 000 tonne quota. -/
def tonnageRows : List TonnageRow :=
  [⟨"Germany", 6467⟩, ⟨"Lithuania", 20693⟩, ⟨"Latvia", 11640⟩, ⟨"Netherlands", 24567⟩,
    ⟨"Ireland", 2917⟩, ⟨"Poland", 4525⟩, ⟨"United Kingdom", 4525⟩, ⟨"Spain", 467⟩,
    ⟨"Portugal", 1555⟩, ⟨"France", 2644⟩]

/-- Art. 1: the annual quota, 80 000 tonnes.
    -/
def annualQuota : Nat := 80000

/-- Art. 1: the tonnage lines add up to exactly the annual quota.
    -/
theorem tonnage_exhausts_quota :
    (tonnageRows.map (·.tonnes)).foldl (· + ·) 0 = annualQuota := by decide

/-- Art. 1: the Netherlands hold the largest tonnage.
    -/
theorem netherlands_largest : (tonnageRows.map (·.tonnes)).foldl max 0 = 24567 := by decide

/-- The ordinary monthly ceiling, 10 000 tonnes.
    -/
def monthlyCeiling : Nat := 10000

/-- Art. 1: the August to October ceiling, 15 000 tonnes.
    -/
def monthlyCeilingAugustOctober : Nat := 15000

/-- Art. 1: the August to October ceiling exceeds the ordinary one.
    -/
theorem august_october_higher :
    monthlyCeiling < monthlyCeilingAugustOctober := by decide

/-- Art. 1: the annual quota is lower than twelve ordinary monthly ceilings, so the
    monthly ceiling alone does not exhaust it. -/
theorem quota_below_twelve_months : annualQuota < 12 * monthlyCeiling := by decide

/-- Art. 1: three months at the higher ceiling leave nine at the ordinary one. -/
theorem months_split : 3 + 9 = 12 := by decide

/-! ## Art. 1: the vessel distribution -/

/-- Art. 1: vessels of more than 3000 GT authorised.
    -/
def largeVessels : Nat := 10

/-- Art. 1: vessels of between 150 and 3000 GT authorised.
    -/
def mediumVessels : Nat := 3

/-- Art. 1: vessels of less than 150 GT authorised.
    -/
def smallVessels : Nat := 5

/-- Art. 1: eighteen vessels authorised in all.
    -/
theorem vessel_total : largeVessels + mediumVessels + smallVessels = 18 := by decide

/-- Art. 1: the large vessels outnumber the medium and small ones together.
    -/
theorem large_exceed_others : mediumVessels + smallVessels < largeVessels := by decide

/-! ## Art. 1(4): the confirmation deadline -/

/-- Art. 1(4): the deadline to confirm non-utilisation, in working days from the
    Commission's information. -/
def confirmationDeadlineWorkingDays : Nat := 10

/-- Art. 1(4): ten working days are two full working weeks.
    -/
theorem deadline_two_weeks : confirmationDeadlineWorkingDays = 2 * 5 := by decide

/-- Art. 1(4): the deadline of ten working days, from a Monday: fourteen calendar days.
    -/
theorem deadline_span :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 = (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-- Art. 1(3): other Member States may apply where the opportunities are not covered.
    -/
def otherMemberStateMayApply (covered : Bool) : Bool := !covered

/-- Art. 1(3): under-applied opportunities open the fallback.
    -/
theorem uncovered_allows : otherMemberStateMayApply false = true := rfl

/-- Art. 1(3): fully covered opportunities do not.
    -/
theorem covered_blocks : otherMemberStateMayApply true = false := rfl

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 328, 7.12.2013, p. 40).
    -/
def published : Date := ⟨2013, 12, 7⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 8 December 2013.
    -/
theorem entered : entryOn published = ⟨2013, 12, 8⟩ := by decide

/-- Art. 2: application from the entry into force of the Protocol, kept as a parameter.
    -/
def appliesFrom (protocolEntry : Date) : Date := protocolEntry

/-- Art. 2: the application date is the Protocol's entry date itself.
    -/
theorem appliesFrom_eq (protocolEntry : Date) : appliesFrom protocolEntry = protocolEntry := rfl

/-- Art. 2: a Protocol in force before publication makes the application retroactive. -/
theorem retroactive (protocolEntry : Date) (h : protocolEntry.toDays < published.toDays) :
    appliesFrom protocolEntry < entryOn published := by
  unfold appliesFrom
  have h1 : published.toDays < (entryOn published).toDays := by
    rw [entryOn_offset]
    omega
  exact Nat.lt_trans h h1

end EuLaw.Fisheries.MoroccoAllocation2013
