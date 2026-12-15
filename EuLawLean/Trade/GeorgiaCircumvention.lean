import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Anti-circumvention mechanism of the EU-Georgia Association Agreement:
Regulation (EU) 2016/401

Source: Regulation (EU) 2016/401 of the European Parliament and of the Council of 9 March
2016 implementing the anti-circumvention mechanism provided for in the Association Agreement
between the European Union and the European Atomic Energy Community and their Member States,
of the one part, and Georgia, of the other part, OJ L 77, 23.3.2016, p. 62, ELI
<http://data.europa.eu/eli/reg/2016/401/oj>, original text (never consolidated), retrieved
from CELLAR.

Checked figures and rules:
* Art. 1: the Regulation implements the anti-circumvention mechanism of the Agreement and
  applies to products originating in Georgia.
* Art. 2(1): when the import volume of one or more categories of products listed in
  Annex II-C to the Agreement reaches, in any given year starting on 1 January, the volume
  indicated there, and unless Georgia has given a sound justification, the Commission
  adopts, on duly justified imperative grounds of urgency, an immediately applicable
  implementing act: it may temporarily suspend the preferential duty or decide that such
  suspension is not appropriate.
* Art. 2(2): the temporary suspension lasts at most six months from the date of publication
  of the decision; it may be lifted before expiry, by the same procedure, if the excess
  imports result from a change in the level of production and export capacity of Georgia.
* Art. 3(1): the Commission is assisted by the Committee for the Common Organisation of
  the Agricultural Markets (Art. 229(1) of Regulation 1308/2013) and, for processed
  agricultural products, by the Committee of Art. 44(1) of Regulation 510/2014.
* Art. 3(2): the urgency procedure: Art. 8 of Regulation 182/2011 in conjunction with its
  Art. 4, for immediately applicable implementing acts.
* Art. 4: an annual report to the European Parliament and the Council, with information on
  the mechanism and a summary of the statistics and the evolution of trade with Georgia;
  the Parliament may invite the Commission within one month of submission; the report is
  made public no later than three months after submission.
* Art. 5: entry into force on the day following publication (OJ of 23 March 2016, so
  24 March 2016).

Assumptions: the average annual import volumes themselves are set in Annex II-C to the
Agreement, not in this Regulation, and are not modelled; the mechanism is modelled on a
reached/not reached trigger. Not modelled: the content of Annex II-C and Title IV of the
Agreement.
-/

namespace EuLaw.Trade.GeorgiaCircumvention

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Art. 1) -/

/-- Art. 1(2): the Regulation applies to products originating in Georgia. -/
inductive Origin where
  | georgia
  | other
  deriving DecidableEq, Repr

/-- Art. 1(2): whether an origin is in scope. -/
def inScope (o : Origin) : Bool := o == .georgia

/-- Art. 1(2): Georgia is in scope. -/
theorem georgia_in_scope : inScope .georgia = true := rfl

/-- Art. 1(2): other origins are out of scope: the mechanism has no other addressee. -/
theorem other_out_of_scope : inScope .other = false := rfl

/-! ## The mechanism (Art. 2) -/

/-- Art. 2(1): the trigger of the urgency act. -/
structure Trigger where
  /-- The imports of a category reach the Annex II-C volume in the year (counted from
      1 January). -/
  volumeReached : Bool
  /-- Georgia has given a sound justification. -/
  soundJustification : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1): the Commission acts on urgency grounds when the volume is reached and no
    sound justification has been received. -/
def urgencyActRequired (t : Trigger) : Bool :=
  t.volumeReached && !t.soundJustification

/-- Art. 2(1): a reached volume without justification triggers the urgency act. -/
theorem trigger_urgency : urgencyActRequired ⟨true, false⟩ = true := rfl

/-- Art. 2(1): a sound justification stops the mechanism. -/
theorem justification_stops : urgencyActRequired ⟨true, true⟩ = false := rfl

/-- Art. 2(1): below the Annex volume there is no urgency ground. -/
theorem no_volume_no_trigger (j : Bool) : urgencyActRequired ⟨false, j⟩ = false := by
  cases j <;> rfl

/-- Art. 2(1): the two outcomes of the implementing act. -/
inductive UrgencyDecision where
  /-- Temporarily suspend the preferential duty. -/
  | suspendPreferential
  /-- Decide that the suspension is not appropriate. -/
  | noSuspension
  deriving DecidableEq, Repr

/-- Art. 2(1): the Commission's choice. -/
def decideUrgency (suspend : Bool) : UrgencyDecision :=
  if suspend then .suspendPreferential else .noSuspension

/-- Art. 2(1): the usual outcome, the suspension. -/
theorem decision_suspend : decideUrgency true = .suspendPreferential := rfl

/-- Art. 2(1): the restraint outcome. -/
theorem decision_restraint : decideUrgency false = .noSuspension := rfl

/-- Art. 2(2): the suspension lasts at most six months from the publication of the
    decision. -/
def suspensionDeadline (publication : Date) : Date := publication.addMonths 6

/-- Art. 2(2): a decision published on 15 January 2020 suspends until 15 July 2020. -/
theorem deadline_example : suspensionDeadline ⟨2020, 1, 15⟩ = ⟨2020, 7, 15⟩ := by decide

/-- Art. 2(2): whether a day is inside the suspension period. -/
def withinSuspension (publication d : Date) : Bool :=
  decide (d.toDays ≤ (suspensionDeadline publication).toDays)

/-- Art. 2(2): six months after publication is still within. -/
theorem six_months_within : withinSuspension ⟨2020, 1, 15⟩ ⟨2020, 7, 15⟩ = true := by decide

/-- Art. 2(2): the day after the six months is outside. -/
theorem past_six_months : withinSuspension ⟨2020, 1, 15⟩ ⟨2020, 7, 16⟩ = false := by decide

/-- Art. 2(2): the suspension may be lifted before expiry when the excess imports result
    from a change in Georgia's production and export capacity. -/
def liftAllowed (capacityChange : Bool) : Bool := capacityChange

/-- Art. 2(2): with the capacity change shown, lifting is allowed. -/
theorem lift_on_capacity_change : liftAllowed true = true := rfl

/-- Art. 2(2): without it, the suspension runs to the six months. -/
theorem no_lift_without_change : liftAllowed false = false := rfl

/-! ## Committees (Art. 3) -/

/-- Art. 3(1): the two assisting committees. -/
inductive Committee where
  /-- The Committee for the Common Organisation of the Agricultural Markets,
      Art. 229(1) of Regulation 1308/2013. -/
  | cmo
  /-- The Committee on horizontal questions concerning trade in processed agricultural
      products, Art. 44(1) of Regulation 510/2014. -/
  | processedProducts
  deriving DecidableEq, Repr

/-- Art. 3(1): the two committees. -/
def committees : List Committee := [.cmo, .processedProducts]

/-- Art. 3(1): two committees. -/
theorem committee_count : committees.length = 2 := rfl

/-- Art. 3(2): the urgency procedure uses Article 8 of Regulation 182/2011 in conjunction
    with its Article 4. -/
def urgencyArticles : List String := ["8", "4"]

/-- Art. 3(2): two articles of Regulation 182/2011. -/
theorem urgency_articles_count : urgencyArticles.length = 2 := rfl

/-! ## Report (Art. 4) -/

/-- Art. 4(4): the European Parliament may invite the Commission within one month of
    submission. -/
def epInviteInTime (submission invite : Date) : Bool :=
  decide (invite.toDays ≤ (submission.addMonths 1).toDays)

/-- Art. 4(4): an invitation one month after submission is in time. -/
theorem invite_at_month : epInviteInTime ⟨2020, 3, 10⟩ ⟨2020, 4, 10⟩ = true := by decide

/-- Art. 4(4): an invitation the day after that month is late. -/
theorem invite_late : epInviteInTime ⟨2020, 3, 10⟩ ⟨2020, 4, 11⟩ = false := by decide

/-- Art. 4(5): the report is made public no later than three months after submission. -/
def publicInTime (submission publication : Date) : Bool :=
  decide (publication.toDays ≤ (submission.addMonths 3).toDays)

/-- Art. 4(5): three months after submission is in time. -/
theorem public_at_three_months :
    publicInTime ⟨2020, 3, 10⟩ ⟨2020, 6, 10⟩ = true := by decide

/-- Art. 4(5): later than three months is late. -/
theorem public_late : publicInTime ⟨2020, 3, 10⟩ ⟨2020, 6, 11⟩ = false := by decide

/-- Art. 4(4) and (5): the Parliament's one month is shorter than the three months for
    publication. -/
theorem invite_before_public :
    ((⟨2020, 3, 10⟩ : Date).addMonths 1).toDays <
      ((⟨2020, 3, 10⟩ : Date).addMonths 3).toDays := by decide

/-- Art. 4(3): the report's content on trade: a summary of the statistics and the
    evolution of trade with Georgia. -/
def reportContents : List String := ["application of the mechanism", "statistics summary",
                                     "trade evolution"]

/-- Art. 4(2), (3) and (4): the mandatory report contents are three. -/
theorem report_contents_count : reportContents.length = 3 := rfl

/-! ## Entry into force (Art. 5) -/

/-- Art. 5: publication in the Official Journal on 23 March 2016. -/
def published : Date := ⟨2016, 3, 23⟩

/-- Art. 5: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 5: entry into force is one day after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .dayFollowing 1 rfl

/-- Art. 5: the Regulation entered into force on 24 March 2016. -/
theorem entry_eq : entryDate = ⟨2016, 3, 24⟩ := by decide

end EuLaw.Trade.GeorgiaCircumvention
