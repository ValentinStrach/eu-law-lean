import EuLawLean.Time.Calendar

/-!
# Application of an EEC-Israel Cooperation Council Decision: Regulation (EEC) No 3627/83

Source: Council Regulation (EEC) No 3627/83 of 19 December 1983 on the application of Decision
No 1/83 of the EEC-Israel Cooperation Council amending Article 30 of Protocol 3 to the Agreement
between the European Economic Community and the State of Israel, OJ L 360, 23.12.1983, p. 7, ELI
<http://data.europa.eu/eli/reg/1983/3627/oj>, original text 31983R3627 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: Decision No 1/83 of the Cooperation Council, attached to the Regulation, applies in the
  Community.
* Art. 2: entry into force on 1 January 1984.
* The Decision amends Art. 30 of Protocol 3, which bans any drawback or remission of customs
  duties on non-originating products used in the manufacture of originating products from
  1 January 1984, unless the Cooperation Council decides otherwise; the Second Additional
  Protocol of 1981 extends by two years the dismantling of tariffs, which is the reason given.

Assumptions: the drawback rules are that of the attached Decision; only the dates and the
postponement are modelled. The partner is Israel, as for the other origin-Decision Regulations
of the family already modelled (Tunisia, Lebanon, Iceland, Norway, Switzerland).
-/

namespace EuLaw.Trade.IsraelOriginDecision

open EuLaw.Time

/-! ## Application of the Decision (Art. 1) -/

/-- Art. 1: the Decision is numbered 1/83. -/
def decisionNumber : String := "1/83"

/-- Art. 1: the Decision applies only with its attached text. -/
def applies (attached : Bool) : Bool := attached

/-- Art. 1: with the text attached, it applies. -/
theorem applies_with_text : applies true = true := rfl

/-- Art. 1: without it, it does not. -/
theorem not_applies_without_text : applies false = false := rfl

/-- Art. 1: the amended article is Art. 30 of Protocol 3. -/
def amendedArticle : Nat := 30

/-- Art. 1: the article is 30. -/
theorem article_30 : amendedArticle = 30 := rfl

/-! ## The drawback rule and its postponement -/

/-- Art. 30 of Protocol 3: the prohibition of drawback starts on 1 January 1984. -/
def drawbackStart : Date := ⟨1984, 1, 1⟩

/-- Art. 2: entry into force on 1 January 1984, the same day. -/
def entryDate : Date := ⟨1984, 1, 1⟩

/-- The entry into force coincides with the start of the drawback prohibition. -/
theorem entry_eq_drawback : entryDate = drawbackStart := rfl

/-- The Second Additional Protocol extends the tariff dismantling by two years. -/
def extensionYears : Nat := 2

/-- The postponed start, in years. -/
def postponedStart : Nat := 1984 + extensionYears

/-- The postponed start is 1986. -/
theorem postponed_1986 : postponedStart = 1986 := rfl

/-- The postponement is later than the original start. -/
theorem later : 1984 < postponedStart := by decide

/-- With the postponement, drawback is still possible on a date of 1985. -/
def drawbackPossible (d : Date) : Bool := decide (d.toDays < (⟨1986, 1, 1⟩ : Date).toDays)

/-- In 1985, drawback is possible. -/
theorem in_1985 : drawbackPossible ⟨1985, 6, 1⟩ = true := by decide

/-- From 1986, it is not. -/
theorem from_1986 : drawbackPossible ⟨1986, 1, 1⟩ = false := by decide

/-! ## Entry into force (Art. 2) -/

/-- Art. 2: the Regulation is in force from 1 January 1984. -/
def inForce (d : Date) : Bool := decide (entryDate.toDays ≤ d.toDays)

/-- Art. 2: in force on 1 January 1984. -/
theorem in_force_on_entry : inForce ⟨1984, 1, 1⟩ = true := by decide

/-- Art. 2: not on 31 December 1983. -/
theorem not_before : inForce ⟨1983, 12, 31⟩ = false := by decide

/-- Art. 2: the OJ of 23 December 1983 precedes the entry date. -/
theorem oj_before : (⟨1983, 12, 23⟩ : Date).toDays < entryDate.toDays := by decide

end EuLaw.Trade.IsraelOriginDecision
