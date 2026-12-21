import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Mauritania Protocol extension: Regulation (EU) 2019/1919

Source: Council Regulation (EU) 2019/1919 of 8 November 2019 on the allocation of the
fishing opportunities under the Protocol setting out the fishing opportunities and
financial contribution provided for in the Fisheries Partnership Agreement between the
European Community and the Islamic Republic of Mauritania, OJ L 297I, 18.11.2019, p. 5,
CELEX 32019R1919, ELI <https://eur-lex.europa.eu/eli/reg/2019/1919/oj>, as amended by
Council Regulation (EU) 2021/1239, consolidated text 02019R1919-20210101 retrieved from
CELLAR on 20 December 2026.

Checked figures and rules:
* Art. 1: the opportunities are allocated in eight categories:
  (1) crustaceans other than spiny lobster and crab (maximum 25 vessels): Spain 4150 t,
  Italy 600 t, Portugal 250 t, total 5000 t;
  (2) black hake (non-freezer) trawlers and bottom longliners (maximum 6 vessels):
  Spain 6000 t;
  (3) other demersal vessels (maximum 6 vessels): Spain 3000 t;
  (4) tuna seiners (12 500 t reference tonnage): Spain 17 annual licences, France 8;
  (5) pole-and-line tuna vessels and surface longliners (7 500 t reference tonnage):
  Spain 14 annual licences, France 1;
  (6) pelagic freezer trawlers (maximum 19 vessels), as amended by Regulation 2021/1239:
  Germany 13 038.4 t, France 2714.6 t, Latvia 55 966.6 t, Lithuania 59 837.6 t,
  Netherlands 64 976.1 t, Poland 27 106.6 t, Ireland 8860.1 t, proved in tenths of a
  tonne to total 2 325 000 tenths, that is the 232 500 t of the Protocol; the quarterly
  licences Germany 4, France 2, Latvia 20, Lithuania 22, Netherlands 16, Poland 8,
  Ireland 2, total 74;
  (7) non-freezer pelagic vessels: Ireland 15 000 t;
  (2a) black hake freezer trawlers (maximum 6 vessels): Spain black hake 3500 t,
  squid 1450 t, cuttlefish 600 t, total 5550 t.
* Art. 1(2): the ten-working-day deadline of Art. 47(2) of Regulation (EU) 2017/2403,
  modelled as two full working weeks, from a Monday proved to span fourteen calendar days.
* Art. 2: entry into force on 19 November 2019, the day after the 18 November 2019
  publication, with application from the provisional application of the Exchange of
  Letters (kept as a parameter), proved to make the application retroactive when it
  precedes publication.

Assumptions:
* Tonnages are in tonnes (tenths where the text uses decimals) and licences in whole
  licences, kept in separate tables so the units cannot be mixed.
* A Member State can appear in several categories.
* Dates are calendar days.

Not modelled: the Agreement and the Protocol themselves, Regulation 2017/2403 and the
authorisation procedure, the transfers between categories 6 and 7.
-/

namespace EuLaw.Fisheries.MauritaniaAllocation2019

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the categories -/

/-- The eight allocation categories of Art. 1(1). -/
inductive Category where
  | crustaceans
  | blackHake
  | demersal
  | tunaSeiners
  | poleAndLine
  | pelagicFreezer
  | nonFreezerPelagic
  | blackHakeFreezer
  deriving DecidableEq, Repr

/-- Art. 1(1): the stated maximum number of vessels for the categories that carry one. -/
def maxVessels : Category → Nat
  | .crustaceans => 25
  | .blackHake => 6
  | .demersal => 6
  | .pelagicFreezer => 19
  | .blackHakeFreezer => 6
  | _ => 0

/-- Art. 1(1)(a): the crustacean cap is 25 vessels.
    -/
theorem crustaceans_cap : maxVessels .crustaceans = 25 := rfl

/-- Art. 1(1)(f): the pelagic freezer cap is 19 vessels.
    -/
theorem pelagic_cap : maxVessels .pelagicFreezer = 19 := rfl

/-- Art. 1(1): the reference tonnages of the two tuna categories.
    -/
def referenceTonnage : Category → Nat
  | .tunaSeiners => 12500
  | .poleAndLine => 7500
  | _ => 0

/-- Art. 1(1)(d): the tuna seiner reference tonnage is 12 500 t.
    -/
theorem seiners_reference : referenceTonnage .tunaSeiners = 12500 := rfl

/-- Art. 1(1)(e): the pole-and-line reference tonnage is 7500 t.
    -/
theorem pole_reference : referenceTonnage .poleAndLine = 7500 := rfl

/-- Art. 1(1): the seiner reference tonnage exceeds the pole-and-line one.
    -/
theorem reference_ordered :
    referenceTonnage .poleAndLine < referenceTonnage .tunaSeiners := by decide

/-- Art. 1(1): the two reference tonnages total 20 000 t.
    -/
theorem reference_total :
    referenceTonnage .tunaSeiners + referenceTonnage .poleAndLine = 20000 := by decide

/-! ## Art. 1: the tonnage table -/

/-- One tonnage line, in tonnes except for the pelagic category, kept in tenths.
    -/
structure TonnageRow where
  category : Category
  memberState : String
  amount : Nat
  deriving Repr

/-- Art. 1: the tonnage lines (the pelagic ones in tenths of a tonne). -/
def tonnageRows : List TonnageRow :=
  [⟨.crustaceans, "Spain", 4150⟩, ⟨.crustaceans, "Italy", 600⟩,
    ⟨.crustaceans, "Portugal", 250⟩, ⟨.blackHake, "Spain", 6000⟩,
    ⟨.demersal, "Spain", 3000⟩,
    ⟨.pelagicFreezer, "Germany", 130384⟩, ⟨.pelagicFreezer, "France", 27146⟩,
    ⟨.pelagicFreezer, "Latvia", 559666⟩, ⟨.pelagicFreezer, "Lithuania", 598376⟩,
    ⟨.pelagicFreezer, "Netherlands", 649761⟩, ⟨.pelagicFreezer, "Poland", 271066⟩,
    ⟨.pelagicFreezer, "Ireland", 88601⟩,
    ⟨.nonFreezerPelagic, "Ireland", 15000⟩,
    ⟨.blackHakeFreezer, "Spain", 3500⟩, ⟨.blackHakeFreezer, "Spain", 1450⟩,
    ⟨.blackHakeFreezer, "Spain", 600⟩]

/-- The amount for a category.
    -/
def tonnageFor (cat : Category) : Nat :=
  ((tonnageRows.filter (fun r => r.category == cat)).map (·.amount)).foldl (· + ·) 0

/-- Art. 1(1)(a): the crustacean lines total 5000 t (4150 + 600 + 250).
    -/
theorem crustaceans_total : tonnageFor .crustaceans = 5000 := by decide

/-- Art. 1(1)(b): the black hake line is 6000 t.
    -/
theorem blackHake_total : tonnageFor .blackHake = 6000 := by decide

/-- Art. 1(1)(c): the demersal line is 3000 t.
    -/
theorem demersal_total : tonnageFor .demersal = 3000 := by decide

/-- Art. 1(1)(g): the non-freezer pelagic line is 15 000 t.
    -/
theorem nonFreezerPelagic_total : tonnageFor .nonFreezerPelagic = 15000 := by decide

/-- Art. 1(1)(h): the freezer hake, squid and cuttlefish lines total 5550 t.
    -/
theorem blackHakeFreezer_total : tonnageFor .blackHakeFreezer = 5550 := by decide

/-- Art. 1(1)(f): the pelagic freezer lines total 2 325 000 tenths of a tonne, that is
    the 232 500 t of the Protocol.
    -/
theorem pelagicFreezer_tenths : tonnageFor .pelagicFreezer = 2325000 := by decide

/-- Art. 1(1)(f): the tenths are 232 500 tonnes.
    -/
theorem pelagicFreezer_tonnes : tonnageFor .pelagicFreezer / 10 = 232500 := by decide

/-- Art. 1(1)(a): Spain holds 83 % of the crustacean tonnage (4150 of 5000).
    -/
theorem spain_crustaceans_pct : 4150 * 100 = 83 * tonnageFor .crustaceans := by decide

/-- Art. 1(1)(f): the Netherlands holds the largest pelagic freezer share.
    -/
theorem netherlands_largest :
    ((tonnageRows.filter (fun r => r.category == .pelagicFreezer)).map (·.amount)).foldl max 0
      = 649761 := by decide

/-! ## Art. 1: the licence tables -/

/-- One annual licence line. -/
structure LicenceRow where
  category : Category
  memberState : String
  licences : Nat
  deriving Repr

/-- Art. 1: the annual licence lines (categories 4 and 5). -/
def licenceRows : List LicenceRow :=
  [⟨.tunaSeiners, "Spain", 17⟩, ⟨.tunaSeiners, "France", 8⟩,
    ⟨.poleAndLine, "Spain", 14⟩, ⟨.poleAndLine, "France", 1⟩]

/-- The annual licences for a category. -/
def licencesFor (cat : Category) : Nat :=
  ((licenceRows.filter (fun r => r.category == cat)).map (·.licences)).foldl (· + ·) 0

/-- Art. 1(1)(d): the tuna seiner licences total 25 (17 + 8).
    -/
theorem seiners_licences : licencesFor .tunaSeiners = 25 := by decide

/-- Art. 1(1)(e): the pole-and-line and longliner licences total 15 (14 + 1).
    -/
theorem poleAndLine_licences : licencesFor .poleAndLine = 15 := by decide

/-- One quarterly licence line. -/
structure QuarterlyRow where
  memberState : String
  quarters : Nat
  deriving Repr

/-- Art. 1(1)(f): the quarterly licences held by Member States.
    -/
def quarterlyRows : List QuarterlyRow :=
  [⟨"Germany", 4⟩, ⟨"France", 2⟩, ⟨"Latvia", 20⟩, ⟨"Lithuania", 22⟩,
    ⟨"Netherlands", 16⟩, ⟨"Poland", 8⟩, ⟨"Ireland", 2⟩]

/-- Art. 1(1)(f): the quarterly licences total 74.
    -/
theorem quarterly_total : (quarterlyRows.map (·.quarters)).foldl (· + ·) 0 = 74 := by decide

/-- Art. 1(1)(f): Lithuania holds the most quarterly licences (22).
    -/
theorem quarterly_max : (quarterlyRows.map (·.quarters)).foldl max 0 = 22 := by decide

/-! ## Art. 1(2): the deadline -/

/-- Art. 1(2): the deadline of Art. 47(2) of Regulation 2017/2403, in working days.
    -/
def confirmationDeadlineWorkingDays : Nat := 10

/-- Art. 1(2): ten working days are two full working weeks.
    -/
theorem deadline_two_weeks : confirmationDeadlineWorkingDays = 2 * 5 := by decide

/-- Art. 1(2): the deadline of ten working days, from a Monday: fourteen calendar days.
    -/
theorem deadline_span :
    addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 = (⟨2000, 1, 17⟩ : Date).toDays := by
  decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 297I, 18.11.2019, p. 5).
    -/
def published : Date := ⟨2019, 11, 18⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 19 November 2019.
    -/
theorem entered : entryOn published = ⟨2019, 11, 19⟩ := by decide

/-- Art. 2: application from the provisional application of the Exchange of Letters,
    kept as a parameter. -/
def appliesFrom (exchangeDate : Date) : Date := exchangeDate

/-- Art. 2: the application date is the Exchange's date itself.
    -/
theorem appliesFrom_eq (exchangeDate : Date) : appliesFrom exchangeDate = exchangeDate := rfl

/-- Art. 2: an Exchange applied before publication makes the application retroactive. -/
theorem retroactive (exchangeDate : Date) (h : exchangeDate.toDays < published.toDays) :
    appliesFrom exchangeDate < entryOn published := by
  unfold appliesFrom
  have h1 : published.toDays < (entryOn published).toDays := by
    rw [entryOn_offset]
    omega
  exact Nat.lt_trans h h1

end EuLaw.Fisheries.MauritaniaAllocation2019
