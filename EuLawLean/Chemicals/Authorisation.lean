import EuLawLean.Time.Calendar
import EuLawLean.Chemicals.Articles

/-!
# Regulation (EC) No 1907/2006 (REACH): authorisation, Arts. 56 and 58, Annex XIV

Source: consolidated version 02006R1907-20260622 (see `EuLaw.Chemicals.REACH.Registration`).
Annex XIV has 59 entries in that version (the last ones, 55 to 59, added by Regulation (EU)
2022/586, M71); entry 4 (DEHP) was amended by Regulation (EU) 2023/2482 (M76) for medical
devices.

* Art. 56(1): a manufacturer, importer or downstream user does not place an Annex XIV substance
  on the market for a use or use it himself unless (a) the use is authorised (Arts. 60 to 64);
  (b) the use is exempted in Annex XIV (Art. 58(2)); (c) the sunset date has not been reached;
  (d) the sunset date has been reached, he applied 18 months before it (that is, by the latest
  application date) and no decision has yet been taken; or (e) when placing on the market, the
  use is authorised to his immediate downstream user. Art. 56(2): a downstream user may use the
  substance in accordance with an authorisation granted to an actor up his supply chain.
* Art. 58(1)(c): each entry sets (i) the sunset date and (ii) a latest application date at
  least 18 months before it.

The entries below are data from the consolidated text (a selection, with the CMR, PBT, vPvB and
Art. 57(f) properties listed there). The spare-parts derogations of footnotes *1 and *2 of Annex XIV
(entries such as 15 and 16) are not modelled.

Not modelled: the application procedure and opinions (Arts. 60 to 64), review periods,
Art. 66 notification of downstream uses, the authorisation of uses in articles (imported
articles are not covered by authorisation; Art. 69(4) restriction screening).
-/

namespace EuLaw.Chemicals.REACH.Authorisation

open EuLaw.Time EuLaw.Chemicals.REACH.Articles

/-- A set of transitional dates (Art. 58(1)(c)). -/
structure Dates where
  /-- Art. 58(1)(c)(ii). -/
  latestApplication : Date
  /-- Art. 58(1)(c)(i). -/
  sunset : Date
  deriving DecidableEq, Repr

/-- An Annex XIV entry. -/
structure Entry where
  no : Nat
  name : String
  ec : String
  property : List Art57Point
  general : Dates
  /-- Uses with their own dates (derogations in the entry). -/
  specific : List (String × Dates) := []
  deriving Repr

/-- Entry 1: musk xylene, vPvB. -/
def muskXylene : Entry :=
  ⟨1, "5-tert-butyl-2,4,6-trinitro-m-xylene (musk xylene)", "201-329-4", [.e],
    ⟨⟨2013, 2, 21⟩, ⟨2014, 8, 21⟩⟩, []⟩

/-- Entry 2: MDA, carcinogenic 1B. -/
def mda : Entry :=
  ⟨2, "4,4'-Diaminodiphenylmethane (MDA)", "202-974-4", [.a],
    ⟨⟨2013, 2, 21⟩, ⟨2014, 8, 21⟩⟩, []⟩

/-- Entry 4: DEHP, toxic for reproduction 1B and endocrine disruptor (Art. 57(f)), with the
    derogations of points (b) and (c) (point (c), medical devices, added by 2023/2482). -/
def dehp : Entry :=
  ⟨4, "Bis(2-ethylhexyl) phthalate (DEHP)", "204-211-0", [.c, .f],
    ⟨⟨2013, 8, 21⟩, ⟨2015, 2, 21⟩⟩,
    [("food contact materials, immediate packaging of medicinal products, mixtures 0,1 to 0,3 %",
      ⟨⟨2023, 6, 14⟩, ⟨2024, 12, 14⟩⟩),
     ("medical devices (Regulations 2017/745 and 2017/746)", ⟨⟨2029, 1, 1⟩, ⟨2030, 7, 1⟩⟩)]⟩

/-- Entry 15: trichloroethylene, carcinogenic 1B. -/
def trichloroethylene : Entry :=
  ⟨15, "Trichloroethylene", "201-167-4", [.a], ⟨⟨2014, 10, 21⟩, ⟨2016, 4, 21⟩⟩, []⟩

/-- Entry 16: chromium trioxide, carcinogenic 1A and mutagenic 1B. -/
def chromiumTrioxide : Entry :=
  ⟨16, "Chromium trioxide", "215-607-8", [.a, .b], ⟨⟨2016, 3, 21⟩, ⟨2017, 9, 21⟩⟩, []⟩

/-- Entry 51: UV-328, PBT and vPvB. -/
def uv328 : Entry :=
  ⟨51, "2-(2H-benzotriazol-2-yl)-4,6-ditertpentylphenol (UV-328)", "247-384-8", [.d, .e],
    ⟨⟨2022, 5, 27⟩, ⟨2023, 11, 27⟩⟩, []⟩

/-- Entry 55: tetraethyllead, toxic for reproduction 1A. -/
def tetraethyllead : Entry :=
  ⟨55, "Tetraethyllead", "201-075-4", [.c], ⟨⟨2023, 11, 1⟩, ⟨2025, 5, 1⟩⟩, []⟩

/-- Entry 58: DOTE, toxic for reproduction 1B. -/
def dote : Entry :=
  ⟨58, "DOTE", "239-622-4", [.c], ⟨⟨2023, 11, 1⟩, ⟨2025, 5, 1⟩⟩, []⟩

/-- The entries modelled. -/
def entries : List Entry :=
  [muskXylene, mda, dehp, trichloroethylene, chromiumTrioxide, uv328, tetraethyllead, dote]

/-- The dates applying to a use (a named derogation, or the general dates). -/
def Entry.datesFor (e : Entry) (use : Option String) : Dates :=
  match use with
  | none => e.general
  | some u => match e.specific.find? (·.1 == u) with
    | some (_, d) => d
    | none => e.general

/-- Art. 58(1)(c)(ii): the latest application date is at least 18 months before the sunset
    date. -/
def Dates.wellFormed (d : Dates) : Bool := decide (d.latestApplication.addMonths 18 ≤ d.sunset)

/-- The facts of Art. 56(1) for one actor and use. -/
structure Case where
  dates : Dates
  date : Date
  /-- Art. 56(1)(a), or Art. 56(2) (authorisation up the supply chain). -/
  authorised : Bool := false
  /-- Art. 56(1)(e): authorisation granted to the immediate downstream user (placing on the
      market only). -/
  authorisedDownstream : Bool := false
  placingOnMarket : Bool := false
  /-- Art. 56(1)(b). -/
  exempted : Bool := false
  /-- Date of the application for authorisation, if any. -/
  application : Option Date := none
  /-- A decision on the application has been taken. -/
  decided : Bool := false

/-- Art. 56(1)(d): an application made by the latest application date, not yet decided. -/
def pendingTimelyApplication (c : Case) : Bool :=
  match c.application with
  | some a => decide (a ≤ c.dates.latestApplication) && !c.decided
  | none => false

/-- Art. 56(1): the use or placing on the market is permitted. -/
def permitted (c : Case) : Bool :=
  c.authorised || c.exempted || decide (c.date < c.dates.sunset) ||
    pendingTimelyApplication c || (c.placingOnMarket && c.authorisedDownstream)

/-! ## Theorems -/

/-- Art. 56(1)(c): before the sunset date every use is permitted. -/
theorem permitted_before_sunset (c : Case) (h : c.date < c.dates.sunset) :
    permitted c = true := by
  simp [permitted, h]

/-- Art. 56(1)(d): a timely application keeps the use lawful after the sunset date until the
    decision. -/
theorem permitted_while_pending (c : Case) {a : Date} (ha : c.application = some a)
    (hle : a ≤ c.dates.latestApplication) (hd : c.decided = false) : permitted c = true := by
  simp [permitted, pendingTimelyApplication, ha, hle, hd]

/-- Art. 56(1): from the sunset date, without authorisation, exemption, timely pending
    application or downstream authorisation, the use is prohibited. -/
theorem prohibited_after_sunset (c : Case) (hs : c.dates.sunset ≤ c.date)
    (ha : c.authorised = false) (he : c.exempted = false)
    (hp : pendingTimelyApplication c = false)
    (hdown : (c.placingOnMarket && c.authorisedDownstream) = false) : permitted c = false := by
  have : ¬ c.date < c.dates.sunset := by
    show ¬ c.date.toDays < c.dates.sunset.toDays
    have : c.dates.sunset.toDays ≤ c.date.toDays := hs
    omega
  simp [permitted, ha, he, hp, hdown, this]

/-- Art. 58(1)(c)(ii): every set of dates in the entries modelled respects the 18-month gap. -/
theorem entries_wellFormed :
    entries.all (fun e => e.general.wellFormed && e.specific.all (·.2.wellFormed)) = true := by
  decide

/-- The entries modelled all concern substances meeting Art. 57 (Art. 58(1)(b)). -/
theorem entries_have_property : entries.all (fun e => !e.property.isEmpty) = true := by decide

end EuLaw.Chemicals.REACH.Authorisation
