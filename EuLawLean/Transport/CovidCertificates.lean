import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Temporary COVID-19 measures on certificates, licences and authorisations:
Regulation (EU) 2020/698

Source: Regulation (EU) 2020/698 of the European Parliament and of the Council of
25 May 2020 laying down specific and temporary measures in view of the COVID-19 outbreak
concerning the renewal or extension of certain certificates, licences and authorisations,
OJ L 165, 27.5.2020, p. 10, ELI <http://data.europa.eu/eli/reg/2020/698/oj>, original
text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the temporary measures on the renewal and extension of certain certificates,
  licences and authorisations.
* Art. 2 to Art. 17: one article per instrument concerned, sixteen of them: bus and lorry
  driver training (2003/59), driving licences (2006/126), tachographs (165/2014),
  roadworthiness tests (2014/45), road transport undertakings (1071/2009), road haulage
  and passenger transport licences (1072/2009, 1073/2009), railway safety (2016/798,
  2004/49), train drivers (2007/59), railway licensing (2012/34, with Art. 13 on financial
  fitness), boatmasters (96/50), inland navigation vessels (2016/1629), ship and port
  security (725/2004, 2005/65).
* The common mechanism: the time limits expiring between 1 March 2020 and 31 August 2020
  are extended by six months, but not beyond a final date, 31 December 2020 for the
  railway instruments and 30 November 2020 for the port-security ones.
* Art. 18: entry into force on the day following publication (OJ of 27 May 2020, so
  28 May 2020).

Assumptions: none. Not modelled: the exceptions particular to each instrument.
-/

namespace EuLaw.Transport.CovidCertificates

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The sixteen instruments (Arts. 2 to 17) -/

/-- Art. 2 to Art. 17: the sixteen instrument articles with their instrument. -/
def instrumentArticles : List (String × String) :=
  [("Art. 2", "2003/59"), ("Art. 3", "2006/126"), ("Art. 4", "165/2014"),
   ("Art. 5", "2014/45"), ("Art. 6", "1071/2009"), ("Art. 7", "1072/2009"),
   ("Art. 8", "1073/2009"), ("Art. 9", "2016/798"), ("Art. 10", "2004/49"),
   ("Art. 11", "2007/59"), ("Art. 12", "2012/34"), ("Art. 13", "2012/34 (financial fitness)"),
   ("Art. 14", "96/50"), ("Art. 15", "2016/1629"), ("Art. 16", "725/2004"),
   ("Art. 17", "2005/65")]

/-- Sixteen instrument articles.
    Art. 13 concerns licences under Directive 2012/34 without a new instrument.
    -/
theorem instrument_count : instrumentArticles.length = 16 := rfl

/-- The two articles on Directive 2012/34: the licensing one. -/
theorem licensing_entry :
    instrumentArticles[10]? = some ("Art. 12", "2012/34") := by decide

/-- And the financial-fitness one. -/
theorem financial_fitness_entry :
    instrumentArticles[11]? = some ("Art. 13", "2012/34 (financial fitness)") := by decide

/-! ## The window and the extension -/

/-- The extension window, 1 March 2020 to 31 August 2020. -/
def windowStart : Date := ⟨2020, 3, 1⟩

/-- The window's end. -/
def windowEnd : Date := ⟨2020, 8, 31⟩

/-- Whether a date is inside the window, both ends included. -/
def inWindow (d : Date) : Bool :=
  decide (windowStart.toDays ≤ d.toDays) && decide (d.toDays ≤ windowEnd.toDays)

/-- The day before the window is outside. -/
theorem before_window : inWindow ⟨2020, 2, 29⟩ = false := by decide

/-- The first day is inside (a leap year, 29 February existing). -/
theorem window_first : inWindow ⟨2020, 3, 1⟩ = true := by decide

/-- The last day is inside. -/
theorem window_last : inWindow ⟨2020, 8, 31⟩ = true := by decide

/-- The day after is outside. -/
theorem after_window : inWindow ⟨2020, 9, 1⟩ = false := by decide

/-- The six-month extension. -/
def extended (expiry : Date) : Date := expiry.addMonths 6

/-- The extension with a cap: the extended date, or the cap when it is earlier. -/
def extendedCapped (expiry cap : Date) : Date :=
  let e := extended expiry
  if e.toDays ≤ cap.toDays then e else cap

/-- An expiry early in the window extends by six months: 1 March 2020 becomes
    1 September 2020, under the 31 December 2020 cap. -/
theorem early_extension :
    extendedCapped ⟨2020, 3, 1⟩ ⟨2020, 12, 31⟩ = ⟨2020, 9, 1⟩ := by decide

/-- An expiry at the window's end reaches the cap: 31 August 2020 would give
    28 February 2021, but the 31 December 2020 cap applies. -/
theorem capped_extension :
    extendedCapped ⟨2020, 8, 31⟩ ⟨2020, 12, 31⟩ = ⟨2020, 12, 31⟩ := by decide

/-- With the 30 November 2020 cap, the same expiry is cut earlier. -/
theorem earlier_cap :
    extendedCapped ⟨2020, 8, 31⟩ ⟨2020, 11, 30⟩ = ⟨2020, 11, 30⟩ := by decide

/-- The six-month extension of 1 March 2020 is 1 September 2020. -/
theorem extension_example : extended ⟨2020, 3, 1⟩ = ⟨2020, 9, 1⟩ := by decide

/-- The extension of a mid-window date, 15 May 2020, is 15 November 2020. -/
theorem mid_extension : extended ⟨2020, 5, 15⟩ = ⟨2020, 11, 15⟩ := by decide

/-- The two caps in the Regulation: 31 December 2020 for the railway instruments,
    30 November 2020 for the port-security ones. -/
def caps : List (String × Date) :=
  [("railway instruments", ⟨2020, 12, 31⟩), ("port-security", ⟨2020, 11, 30⟩)]

/-- Two caps, the port-security one earlier. -/
theorem caps_ordered :
    caps.length = 2 ∧ (⟨2020, 11, 30⟩ : Date).toDays < (⟨2020, 12, 31⟩ : Date).toDays := by
  decide

/-! ## Entry into force (Art. 18) -/

/-- Art. 18: publication in the Official Journal on 27 May 2020. -/
def published : Date := ⟨2020, 5, 27⟩

/-- Art. 18: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 18: the Regulation entered into force on 28 May 2020. -/
theorem entry_eq : entryDate = ⟨2020, 5, 28⟩ := by decide

end EuLaw.Transport.CovidCertificates
