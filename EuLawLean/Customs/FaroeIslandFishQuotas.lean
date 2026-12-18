import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Tariff quotas for fish and fishery products from the Faroe Islands:
Council Regulation (EC) No 669/97

Source: Council Regulation (EC) No 669/97 of 14 April 1997 opening and providing for the
administration of Community tariff quotas and ceilings, establishing Community
surveillance for certain fish and fishery products originating in the Faroe Islands,
defining detailed provisions for amending and adapting these measures and repealing
Regulation (EC) No 1983/95, OJ L 101, 18.4.1997, p. 1, ELI
<http://data.europa.eu/eli/reg/1997/669/oj>, consolidated version of 1 September 2008
(`01997R0669-20080901`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: from 1 January to 31 December each year, the duties on the Annex products
  originating in the Faroe Islands are suspended within the quotas.
* Art. 2: managed under Arts. 308a, 308b and 308c of Regulation 2454/93.
* Art. 3: a drawing needs a request for preferential treatment, a movement certificate
  under the origin protocol of Decision 97/126/EC and the acceptance of the declaration,
  in chronological order of acceptance; unused quantities are returned and a request above
  the balance is allocated in proportion.
* Art. 5: implementing measures by the Art. 6(2) procedure, with five forbidden measures.
* Art. 6: the Customs Code Committee; three months of deferral when the opinion disagrees.
* Art. 8: the Commission applies the Regulation in close cooperation with the Member
  States.
* Art. 9: Regulation 1983/95 is repealed (Arts. 4 and 7 are no longer in force).
* Art. 10: entry into force on the day following publication (18 April 1997, so 19 April
  1997), and application from 1 January 1997, so retroactively.

Assumptions: none. Not modelled: the Annex quota table, which keeps the act partial.
-/

namespace EuLaw.Customs.FaroeIslandFishQuotas

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The annual period (Art. 1) -/

/-- The start of the quota year, 1 January. -/
def periodStart (year : Nat) : Date := ⟨year, 1, 1⟩

/-- Its end, 31 December. -/
def periodEnd (year : Nat) : Date := ⟨year, 12, 31⟩

/-- 1997 has 365 days. -/
theorem days_1997 : (periodEnd 1997).toDays - (periodStart 1997).toDays + 1 = 365 := by decide

/-- 2000, a leap year, has 366. -/
theorem days_2000 : (periodEnd 2000).toDays - (periodStart 2000).toDays + 1 = 366 := by decide

/-- A product benefits when it originates in the Faroe Islands. -/
def originating (faroeIslands : Bool) : Bool :=
  faroeIslands

/-- Faroe products do. -/
theorem faroe_covered : originating true = true := rfl

/-- Others do not. -/
theorem other_not : originating false = false := rfl

/-! ## Drawings (Art. 3) -/

/-- A drawing needs a movement certificate and an accepted declaration. -/
def mayDraw (certificate declarationAccepted : Bool) : Bool :=
  certificate && declarationAccepted

/-- With both. -/
theorem may_draw : mayDraw true true = true := rfl

/-- Without the certificate, no. -/
theorem no_certificate (b : Bool) : mayDraw false b = false := rfl

/-- Without the accepted declaration, no. -/
theorem no_declaration (a : Bool) : mayDraw a false = false := by
  cases a <;> rfl

/-- A drawing is granted up to the available balance. -/
def draw (balance requested : Nat) : Nat :=
  min requested balance

/-- Never above the balance. -/
theorem draw_le_balance (b r : Nat) : draw b r ≤ b := Nat.min_le_right r b

/-- Never above the request. -/
theorem draw_le_requested (b r : Nat) : draw b r ≤ r := Nat.min_le_left r b

/-- Within the balance, the full request. -/
theorem draw_full {b r : Nat} (h : r ≤ b) : draw b r = r := by
  unfold draw; exact Nat.min_eq_left h

/-- Above it, the balance. -/
theorem draw_balance {b r : Nat} (h : b ≤ r) : draw b r = b := by
  unfold draw; exact Nat.min_eq_right h

/-! ## Limits of the implementing powers (Art. 5) -/

/-- The forbidden measures of Art. 5(2). -/
def forbiddenMeasures : List String :=
  ["carry-over", "timetable change", "transfer", "new quotas", "import-certificate quotas"]

/-- Five of them. -/
theorem forbidden_count : forbiddenMeasures.length = 5 := rfl

/-- They are distinct. -/
theorem forbidden_distinct : forbiddenMeasures.eraseDups.length = 5 := by decide

/-- Admissible unless forbidden. -/
def mayAdopt (m : String) : Bool :=
  !(decide (m ∈ forbiddenMeasures))

/-- No carry-over. -/
theorem carryOver_forbidden : mayAdopt "carry-over" = false := by decide

/-- No transfer. -/
theorem transfer_forbidden : mayAdopt "transfer" = false := by decide

/-- A technical adaptation is allowed. -/
theorem adaptation_allowed : mayAdopt "technical adaptation" = true := by decide

/-! ## Committee (Art. 6) -/

/-- Art. 6(2): three months of deferral when the opinion disagrees. -/
def deferMonths (inAccordanceWithOpinion : Bool) : Nat :=
  if inAccordanceWithOpinion then 0 else 3

/-- Three months. -/
theorem defer_three : deferMonths false = 3 := rfl

/-- None when it agrees. -/
theorem no_defer : deferMonths true = 0 := rfl

/-! ## Repeal (Art. 9) -/

/-- The two acts of Art. 9. -/
inductive Act where
  | reg1983_95
  | reg669_97

/-- The 1995 Regulation is repealed, this one is in force. -/
def inForce : Act → Bool
  | .reg1983_95 => false
  | .reg669_97 => true

/-- Repealed. -/
theorem old_repealed : inForce .reg1983_95 = false := rfl

/-- In force. -/
theorem new_in_force : inForce .reg669_97 = true := rfl

/-! ## Entry into force (Art. 10) -/

/-- Published on 18 April 1997 (OJ L 101). -/
def publishedOn : Date := ⟨1997, 4, 18⟩

/-- Art. 10: entry on the day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayFollowing)

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 19 April 1997. -/
theorem inForceOn_eq : inForceOn = ⟨1997, 4, 19⟩ := by decide

/-- Art. 10: application from 1 January 1997. -/
def appliesFrom : Date := ⟨1997, 1, 1⟩

/-- The application precedes publication: retroactive effect. -/
theorem retroactive : appliesFrom.toDays < publishedOn.toDays := by decide

/-- By more than 100 days. -/
theorem retroactive_span : 100 < publishedOn.toDays - appliesFrom.toDays := by decide

end EuLaw.Customs.FaroeIslandFishQuotas
