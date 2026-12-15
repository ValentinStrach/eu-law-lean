import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Additional customs duties on certain United States products (CDSOA):
Regulation (EU) 2018/196 (codification)

Source: Regulation (EU) 2018/196 of the European Parliament and of the Council of 7 February
2018 on additional customs duties on imports of certain products originating in the United
States of America (codification), OJ L 44, 16.2.2018, p. 1, ELI
<http://data.europa.eu/eli/reg/2018/196/oj>, consolidated version 02018R0196-20250423
(amendments including the delegated regulations resetting the additional duty), retrieved from
CELLAR. The Regulation is the codification of Council Regulation (EC) No 673/2005 against the
United States' Continued Dumping and Subsidy Offset Act ('CDSOA').

Checked figures and rules:
* Art. 1: the suspension of the GATT 1994 tariff concessions for the US products of Annex I.
* Art. 2: the additional ad valorem duty on top of the Union Customs Code duty; in the
  consolidated version used it stands at 0 %.
* Art. 3(1): the level of suspension is adjusted annually to the nullification or impairment,
  equal to 72 % of the CDSOA disbursements paid on imports from the Union in the most recent
  available year, and the effect of the additional duty over one year does not exceed that
  level; increases add products following the Annex II order, decreases withdraw first the
  products added after 1 May 2005 and then follow the Annex I order, and the rate is amended
  when the list cannot adjust the level.
* Art. 3(2): a product added to Annex I is removed from Annex II without changing the order of
  the remaining products.
* Art. 3(4): when the disbursements are USD 30 000 or less, the additional duty is suspended
  and a notice is published in the OJ.
* Art. 4: delegation of power for five years from 20 February 2014, a report nine months
  before the end, tacit extension unless opposed not later than three months before the end of
  a period, revocation at any time put in effect the day after publication, consultation of the
  Member States' designated experts, simultaneous notification to the two institutions, and
  entry into force of a delegated act only without objection within two months of
  notification, a period extended once by two months.
* Art. 5: the urgency procedure: the act enters into force without delay and is repealed
  without delay after an objection under the procedure of Art. 4(6).
* Art. 6: the origin is determined under Regulation (EU) No 952/2013.
* Art. 7: licences issued before 30 April 2005 with an exemption from or reduction of duty,
  and the products of Regulation (EC) No 1186/2009, escape the additional duty.
* Art. 8: Regulation (EC) No 673/2005 is repealed, references to it construed as references to
  this Regulation (correlation table in Annex IV).
* Art. 9: entry into force on the twentieth day following publication (OJ of 16 February 2018,
  so 8 March 2018).

Assumptions:
- The additional duty rate and the level are in USD or its hundredths; the 72 % share is in
  basis points (7200).
- The product lists of Annexes I and II are not modelled as data: they change with every
  delegated act under Art. 3.
-/

namespace EuLaw.Customs.CdsoaDuties

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The additional duty and its level (Arts. 1 to 3) -/

/-- Art. 2: the additional ad valorem duty, in basis points; the consolidated version used
    applies a rate of 0 %. -/
def additionalDutyBp : Nat := 0

/-- Art. 2: the current consolidated rate is zero: the duty is imposed but at 0 %. -/
theorem rate_zero : additionalDutyBp = 0 := rfl

/-- Art. 3(1)(a): the level of suspension is 72 % of the CDSOA disbursements relating to
    anti-dumping and countervailing duties paid on imports from the Union for the most recent
    available year, in basis points. -/
def suspensionShareBp : Nat := 7200

/-- Art. 3(1)(a): the level of suspension for disbursements of a given amount, in the same
    unit. -/
def suspensionLevel (disbursements : Nat) : Nat := disbursements * 72 / 100

/-- Art. 3(1)(b): the annual effect of the additional duty on the selected products does not
    exceed the suspension level. -/
def effectWithinLevel (disbursements effect : Nat) : Bool :=
  decide (effect ≤ suspensionLevel disbursements)

/-- Art. 3(1)(b): an effect equal to the level passes, the text saying "does not exceed". -/
theorem at_level_ok : effectWithinLevel 100 72 = true := by decide

/-- Art. 3(1)(b): one unit more does not. -/
theorem above_level_not : effectWithinLevel 100 73 = false := by decide

/-- Art. 3(4): with disbursements of USD 30 000 or less the additional duty is suspended. -/
def suspensionThresholdUsd : Nat := 30000

/-- Art. 3(4): the duty is suspended at or below the threshold. -/
def dutySuspended (disbursements : Nat) : Bool := decide (disbursements ≤ suspensionThresholdUsd)

/-- Art. 3(4): exactly USD 30 000 suspends, the text saying "or less". -/
theorem at_30000_suspended : dutySuspended 30000 = true := by decide

/-- Art. 3(4): USD 30 001 does not. -/
theorem at_30001_not : dutySuspended 30001 = false := by decide

/-- Art. 3(1)(d): the two-step withdrawal order when the level decreases: first the products
    added after 1 May 2005, then the others following the order of Annex I. -/
def withdrawalOrder : List String :=
  ["products added to Annex I after 1 May 2005", "Annex I order"]

/-- Art. 3(1)(d): two withdrawal steps. -/
theorem withdrawal_steps : withdrawalOrder.length = 2 := rfl

/-- Art. 3(1)(d): the recent additions leave the list first. -/
theorem recent_first : withdrawalOrder[0]? = some "products added to Annex I after 1 May 2005" := rfl

/-! ## Delegation of power (Arts. 4 and 5) -/

/-- Art. 4(2): the delegation of power is conferred for a period of five years from
    20 February 2014. -/
def delegationYears : Nat := 5

/-- Art. 4(2): the first conferral day. -/
def delegationFrom : Date := ⟨2014, 2, 20⟩

/-- Art. 4(2): the report comes nine months before the end of the five-year period. -/
def reportBeforeEndMonths : Nat := 9

/-- Art. 4(2): the tacit extension fails only if an institution opposes not later than three
    months before the end of the period. -/
def extensionOppositionMonths : Nat := 3

/-- Art. 4(6): the basic objection period of two months, extendable once by two months. -/
def objectionMonths : Nat := 2

/-- Art. 4(6): the objection period is at most twice the basic one. -/
def objectionMaxMonths : Nat := objectionMonths * 2

/-- Art. 4(6): the extended objection period is four months. -/
theorem objection_max : objectionMaxMonths = 4 := rfl

/-- Art. 4(6): a delegated act enters into force only when the objection period ran out
    without an objection (or both institutions informed the Commission that they will not
    object). -/
def forceAllowed (objectionRaised : Bool) : Bool := !objectionRaised

/-- Art. 4(6): an objection bars entry into force. -/
theorem objection_bars : forceAllowed true = false := by decide

/-- Art. 4(3): a revocation takes effect the day following the publication of the decision,
    without affecting the delegated acts already in force. -/
def revocationEffective (publication : Date) : Date := publication.addDays 1

/-- Art. 4(3): a revocation of 1 June 2018 applies from 2 June 2018. -/
theorem revocation_day : revocationEffective ⟨2018, 6, 1⟩ = ⟨2018, 6, 2⟩ := by decide

/-- Art. 5: the urgency act applies until an objection under Art. 4(6); with an objection the
    commission repeals it without delay. -/
def urgencyForce (objectionRaised : Bool) : Bool := !objectionRaised

/-- Art. 5(1): without objection the urgency act keeps applying. -/
theorem urgency_remains : urgencyForce false = true := rfl

/-- Art. 5(2): an objection stops it. -/
theorem urgency_stopped : urgencyForce true = false := rfl

/-! ## Exemptions and origin (Arts. 6 and 7) -/

/-- Art. 7(1): licences with an exemption from, or a reduction of, duty issued before
    30 April 2005 escape the additional duty. -/
def licenceCutoff : Date := ⟨2005, 4, 30⟩

/-- Art. 7(1): a licence issued before the cutoff is exempt. -/
def licenceExempt (issued : Date) : Bool := decide (issued.toDays < licenceCutoff.toDays)

/-- Art. 7(1): a licence of 29 April 2005 is exempt. -/
theorem licence_before : licenceExempt ⟨2005, 4, 29⟩ = true := by decide

/-- Art. 7(1): a licence of 30 April 2005 is not, the text saying "before". -/
theorem licence_at_cutoff : licenceExempt ⟨2005, 4, 30⟩ = false := by decide

/-! ## Repeal and entry into force (Arts. 8 and 9) -/

/-- Art. 8: Regulation (EC) No 673/2005 is repealed. -/
def repealedAct : String := "673/2005"

/-- Art. 8: a reference to the repealed Regulation is construed as a reference to Regulation
    2018/196, under the correlation table of Annex IV. -/
def construed (s : String) : String :=
  if s == "673/2005" then "2018/196" else s

/-- Art. 8: the repealed Regulation is remapped. -/
theorem construed_repealed : construed "673/2005" = "2018/196" := rfl

/-- Art. 8: any other reference is left alone. -/
theorem construed_other (s : String) (h : s ≠ "673/2005") : construed s = s := by
  unfold construed
  exact ite_eq_right (by simpa using h)

/-- Art. 9: publication in the OJ on 16 February 2018. -/
def published : Date := ⟨2018, 2, 16⟩

/-- Art. 9: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 9: entry into force is exactly 20 days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 9: entry into force on 8 March 2018. -/
theorem entry_eq : entryDate = ⟨2018, 3, 8⟩ := by decide

end EuLaw.Customs.CdsoaDuties
