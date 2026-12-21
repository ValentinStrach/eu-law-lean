import EuLawLean.Time.Calendar
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Fishing opportunities under the Morocco Protocol: Regulation (EU) 2019/440

Source: Council Regulation (EU) 2019/440 of 29 November 2018 on the allocation of fishing
opportunities under the Sustainable Fisheries Partnership Agreement between the European
Union and the Kingdom of Morocco and the Implementation Protocol thereto, OJ L 77,
20.3.2019, p. 1, CELEX 32019R0440, ELI
<https://eur-lex.europa.eu/eli/reg/2019/440/oj>, as amended by Council Regulation (EU)
2021/1750, consolidated text 02019R0440-20210101 retrieved from CELLAR on
20 December 2026.

Checked figures and rules:
* Art. 1: the licence lines are allocated as follows: north seiners under 150 GT,
  Spain 22; north bottom longliners under 40 GT, Spain 25, Portugal 7; longliners of
  40 GT to under 150 GT, Portugal 3; south pole-lines, Spain 10; demersal longliners,
  Spain 7, Portugal 4; trawlers, Spain 5, Italy 0; pole-and-line vessels, Spain 23,
  France 4. Per Member State: Spain 92, Portugal 14, France 4, Italy 0, 110 licences in
  all, with Spain's share proved the majority.
* Art. 1: the industrial pelagic quota is 85 000 t in 2019, 90 000 t in 2020 and
  100 000 t in each of 2021 and 2022, proved strictly increasing; the per-state shares
  are modelled in tenths of a tonne for the three years (twenty-nine lines, the
  2021 list having no United Kingdom line) and each year's
  shares are proved to add up exactly to that year's quota: 850 000, 900 000 and
  1 000 000 tenths. The Netherlands is proved the largest holder in 2021 (32 549.8 t)
  and Spain the smallest (618.8 t).
* Art. 1: the vessels authorised to fish are 10 of at least 3000 GT and under 7765 GT,
  4 of at least 150 GT and under 3000 GT and 4 of under 150 GT, 18 in all.
* Art. 1(2): Regulation (EU) 2017/2403 on the sustainable management of external fishing
  fleets applies (recorded, not modelled; it repealed Regulation 1006/2008).
* Art. 2: entry into force on 21 March 2019, the day after the 20 March 2019
  publication, with application from the date of application of the Implementation
  Protocol (kept as a parameter), proved to make the application retroactive when the
  Protocol applies before publication.

Assumptions:
* Licences, tonnes and vessel numbers are kept in separate tables so the units cannot be
  mixed; the pelagic shares are in tenths of a tonne.
* A Member State can appear in several categories.
* Dates are calendar days; the working-day deadline is a figure, holidays are not modelled.

Not modelled: the Agreement and the Protocol themselves, Regulation 2017/2403 and the
authorisation procedure, the gross-tonnage caps of the licence categories beyond the lines
recorded.
-/

namespace EuLaw.Fisheries.MoroccoAllocation2019

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the licence table -/

/-- One licence line. -/
structure LicenceRow where
  memberState : String
  licences : Nat
  deriving Repr

/-- Art. 1: the eleven licence lines, one per table line of the consolidated text. -/
def licenceRows : List LicenceRow :=
  [⟨"Spain", 22⟩, ⟨"Spain", 25⟩, ⟨"Portugal", 7⟩, ⟨"Portugal", 3⟩, ⟨"Spain", 10⟩,
    ⟨"Spain", 7⟩, ⟨"Portugal", 4⟩, ⟨"Spain", 5⟩, ⟨"Italy", 0⟩, ⟨"Spain", 23⟩,
    ⟨"France", 4⟩]

/-- Art. 1: eleven licence lines.
    -/
theorem licence_count : licenceRows.length = 11 := rfl

/-- The licences for one Member State. -/
def stateLicences (ms : String) : Nat :=
  ((licenceRows.filter (fun r => r.memberState == ms)).map (·.licences)).foldl (· + ·) 0

/-- Art. 1: Spain holds 92 licences.
    -/
theorem spain_licences : stateLicences "Spain" = 92 := by decide

/-- Art. 1: Portugal holds 14 licences.
    -/
theorem portugal_licences : stateLicences "Portugal" = 14 := by decide

/-- Art. 1: France holds 4 licences and Italy none.
    -/
theorem france_italy_licences :
    stateLicences "France" = 4 ∧ stateLicences "Italy" = 0 := by decide

/-- Art. 1: 110 licences in all.
    -/
theorem licence_total :
    stateLicences "Spain" + stateLicences "Portugal" + stateLicences "France" +
      stateLicences "Italy" = 110 := by decide

/-- Art. 1: Spain holds the majority of the licences.
    -/
theorem spain_majority : 110 < 2 * stateLicences "Spain" := by decide

/-! ## Art. 1: the industrial pelagic quota -/

/-- Art. 1: the annual pelagic quota in tonnes (2022 keeps the 2021 figure).
    -/
def annualQuotaTonnes : Nat → Nat
  | 2019 => 85000
  | 2020 => 90000
  | _ => 100000

/-- The same quota in tenths of a tonne.
    -/
def annualQuotaTenths (year : Nat) : Nat := annualQuotaTonnes year * 10

/-- Art. 1: the quota rises from 2019 to 2021.
    -/
theorem quota_increasing :
    annualQuotaTonnes 2019 < annualQuotaTonnes 2020 ∧
      annualQuotaTonnes 2020 < annualQuotaTonnes 2021 := by decide

/-- Art. 1: 2021 and 2022 share the same quota.
    -/
theorem quota_2021_2022 : annualQuotaTonnes 2021 = annualQuotaTonnes 2022 := rfl

/-- One share line of the pelagic quota, in tenths of a tonne. -/
structure ShareRow where
  year : Nat
  memberState : String
  tenths : Nat
  deriving Repr

/-- Art. 1: the thirty share lines for the three years, in tenths of a tonne. -/
def shareRows : List ShareRow :=
  [⟨2019, "Germany", 68712⟩, ⟨2019, "Lithuania", 219863⟩, ⟨2019, "Latvia", 123675⟩,
    ⟨2019, "Netherlands", 261024⟩, ⟨2019, "Ireland", 30993⟩, ⟨2019, "Poland", 48078⟩,
    ⟨2019, "United Kingdom", 48078⟩, ⟨2019, "Spain", 4962⟩, ⟨2019, "Portugal", 16522⟩,
    ⟨2019, "France", 28093⟩,
    ⟨2020, "Germany", 72754⟩, ⟨2020, "Lithuania", 232796⟩, ⟨2020, "Latvia", 130950⟩,
    ⟨2020, "Netherlands", 276379⟩, ⟨2020, "Ireland", 32816⟩, ⟨2020, "Poland", 50906⟩,
    ⟨2020, "United Kingdom", 50906⟩, ⟨2020, "Spain", 5254⟩, ⟨2020, "Portugal", 17494⟩,
    ⟨2020, "France", 29745⟩,
    ⟨2021, "Germany", 85684⟩, ⟨2021, "Lithuania", 274170⟩, ⟨2021, "Latvia", 154223⟩,
    ⟨2021, "Netherlands", 325498⟩, ⟨2021, "Ireland", 38649⟩, ⟨2021, "Poland", 59954⟩,
    ⟨2021, "Spain", 6188⟩, ⟨2021, "Portugal", 20603⟩, ⟨2021, "France", 35031⟩]

/-- Art. 1: twenty-nine share lines.
    -/
theorem share_count : shareRows.length = 29 := rfl

/-- The shares of one year.
    -/
def sharesFor (year : Nat) : Nat :=
  ((shareRows.filter (fun r => r.year == year)).map (·.tenths)).foldl (· + ·) 0

/-- Art. 1: the 2019 shares add up exactly to the 85 000 t quota.
    -/
theorem shares_2019 : sharesFor 2019 = annualQuotaTenths 2019 := by decide

/-- Art. 1: the 2020 shares add up exactly to the 90 000 t quota.
    -/
theorem shares_2020 : sharesFor 2020 = annualQuotaTenths 2020 := by decide

/-- Art. 1: the 2021 shares add up exactly to the 100 000 t quota.
    -/
theorem shares_2021 : sharesFor 2021 = annualQuotaTenths 2021 := by decide

/-- Art. 1: the Netherlands holds the largest 2021 share, 32 549.8 t.
    -/
theorem netherlands_largest_2021 :
    ((shareRows.filter (fun r => r.year == 2021)).map (·.tenths)).foldl max 0
      = 325498 := by decide

/-- Art. 1: Spain holds the smallest 2021 share, 618.8 t.
    -/
theorem spain_smallest_2021 :
    ((shareRows.filter (fun r => r.year == 2021)).all (fun r => 6188 ≤ r.tenths))
      = true := by decide

/-! ## Art. 1: the vessel distribution -/

/-- Art. 1: vessels of at least 3000 GT and under 7765 GT.
    -/
def largeVessels : Nat := 10

/-- Art. 1: vessels of at least 150 GT and under 3000 GT.
    -/
def mediumVessels : Nat := 4

/-- Art. 1: vessels of under 150 GT.
    -/
def smallVessels : Nat := 4

/-- Art. 1: eighteen vessels authorised in all.
    -/
theorem vessel_total : largeVessels + mediumVessels + smallVessels = 18 := by decide

/-- Art. 1: the large vessels are the majority of the authorised fleet.
    -/
theorem large_majority : largeVessels + mediumVessels + smallVessels < 2 * largeVessels := by
  decide

/-! ## Art. 2: entry into force and application -/

/-- Publication in the Official Journal (OJ L 77, 20.3.2019, p. 1).
    -/
def published : Date := ⟨2019, 3, 20⟩

/-- Art. 2: entry into force the day following publication.
    -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- Art. 2: one day after publication.
    -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 1 :=
  entryIntoForce_offset d .dayFollowing 1 rfl

/-- Art. 2: the Regulation entered into force on 21 March 2019.
    -/
theorem entered : entryOn published = ⟨2019, 3, 21⟩ := by decide

/-- Art. 2: application from the date of application of the Implementation Protocol,
    kept as a parameter. -/
def appliesFrom (protocolDate : Date) : Date := protocolDate

/-- Art. 2: the application date is the Protocol's date itself.
    -/
theorem appliesFrom_eq (protocolDate : Date) : appliesFrom protocolDate = protocolDate := rfl

/-- Art. 2: a Protocol applying before publication makes the application retroactive. -/
theorem retroactive (protocolDate : Date) (h : protocolDate.toDays < published.toDays) :
    appliesFrom protocolDate < entryOn published := by
  unfold appliesFrom
  have h1 : published.toDays < (entryOn published).toDays := by
    rw [entryOn_offset]
    omega
  exact Nat.lt_trans h h1

end EuLaw.Fisheries.MoroccoAllocation2019
