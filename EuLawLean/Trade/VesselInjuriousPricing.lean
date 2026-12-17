import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2016/1035: injurious pricing of vessels

Source: Regulation (EU) 2016/1035 of the European Parliament and of the Council of 8 June 2016 on
protection against injurious pricing of vessels (codification), OJ L 176, 30.6.2016, p. 1, ELI
<http://data.europa.eu/eli/reg/2016/1035/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32016R1035>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (codification of Regulation 385/96, repealed by
  Art. 17). Art. 18: entry into force on 20 July 2016, the twentieth day after publication,
  with application from the entry into force of the Shipbuilding Agreement and a grandfathering
  of vessels contracted for earlier.

## Provisions modelled

* Art. 5: the six-month complaint window from the delivery of the vessel, proved on its last
  day, one day later and on the delivery day; the 45-day deadline to inform the complainant, a
  Regulation 1182/71 period proved never shorter than 45 days.
* Art. 6: at least 30 days to reply to a questionnaire, proved under Regulation 1182/71; the
  one-year investigation deadline and, for constructed value, the later of one year after
  initiation and one year after delivery of the like vessel, proved never before the plain one.
* Art. 9(2): the countermeasure decision entering into force 30 days after publication, the
  four-year coverage of contracts and the four-year coverage per vessel after delivery, both
  proved to be four years and computed on an example.
* Art. 18: entry into force on 20 July 2016, the twentieth day after the OJ of 30 June 2016.

## Assumptions and readings

* The "later of two dates" rule is a local `latest` function, with its both branches proved.
* Not modelled: normal value and injury margins (Arts. 2 to 4), the charge amounts (Art. 7),
  undertakings (Art. 8), the committee (Art. 10), verification and non-cooperation (Arts. 11,
  12), confidentiality, disclosure and the report (Arts. 13 to 15), final provisions (Art. 16)
  and the repeal (Art. 17).
-/

namespace EuLaw.Trade.VesselInjuriousPricing

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- The later of two dates. -/
def latest (a b : Date) : Date :=
  if a ≤ b then b else a

/-- The result is never before the first argument. -/
theorem le_latest_left (a b : Date) : a ≤ latest a b := by
  unfold latest
  by_cases h : a ≤ b
  · rw [ite_eq_left h]
    exact h
  · rw [ite_eq_right h]
    exact Nat.le_refl _

/-- The result is never before the second argument. -/
theorem le_latest_right (a b : Date) : b ≤ latest a b := by
  unfold latest
  by_cases h : a ≤ b
  · rw [ite_eq_left h]
    exact Nat.le_refl _
  · rw [ite_eq_right h]
    exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-! ## Art. 5: complaint window and information deadline -/

/-- Art. 5: a complaint is filed no later than six months after delivery. -/
def complaintWindowMonths : Nat := 6

/-- Art. 5: a complaint on a date is in time if it comes within the window. -/
def complaintInTime (delivery complaint : Date) : Bool :=
  decide (complaint ≤ delivery.addMonths complaintWindowMonths)

/-- The day of delivery is in time. -/
theorem delivery_day : complaintInTime ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = true := by decide

/-- Six months after delivery is still in time. -/
theorem last_day : complaintInTime ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = true := by decide

/-- One day later is out of time. -/
theorem one_day_late : complaintInTime ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ = false := by decide

/-- Art. 5: the complainant is informed within 45 days of the lodgement (a Regulation 1182/71
    period). -/
def informationDeadline (hol : List Date) (lodged : Date) : Nat :=
  Reg1182_71.periodEnd hol lodged (.days 45)

/-- The deadline never falls before 45 days after the lodgement. -/
theorem forty_five_days : ∀ (hol : List Date) (d : Date),
    d.toDays + 45 ≤ informationDeadline hol d :=
  fun hol d => Reg1182_71.days_le_periodEnd hol d 45

/-! ## Art. 6: reply and investigation deadlines -/

/-- Art. 6: at least 30 days to reply to a questionnaire. -/
def minimumReplyDays : Nat := 30

/-- A 30-day period under Regulation 1182/71 never ends before 30 days. -/
theorem reply_not_shorter (hol : List Date) (sent : Date) :
    sent.toDays + minimumReplyDays ≤ Reg1182_71.periodEnd hol sent (.days minimumReplyDays) :=
  Reg1182_71.days_le_periodEnd hol sent minimumReplyDays

/-- Art. 6: the investigation is concluded within one year of initiation. -/
def investigationEnd (initiation : Date) : Date :=
  initiation.addMonths 12

/-- Art. 6: for constructed value, one year after initiation OR after delivery of the like
    vessel, whichever is later. -/
def constructedValueEnd (initiation likeVesselDelivery : Date) : Date :=
  latest (initiation.addMonths 12) (likeVesselDelivery.addMonths 12)

/-- The constructed-value deadline is never before the plain one. -/
theorem plain_le_constructed (i d : Date) : investigationEnd i ≤ constructedValueEnd i d := by
  unfold constructedValueEnd investigationEnd
  exact le_latest_left _ _

/-- And never before a year after the like vessel's delivery either. -/
theorem delivery_le_constructed (i d : Date) :
    d.addMonths 12 ≤ constructedValueEnd i d := by
  unfold constructedValueEnd
  exact le_latest_right _ _

/-! ## Art. 9: the countermeasure -/

/-- Art. 9(2): the decision imposing countermeasures enters into force 30 days after its
    publication. -/
def countermeasureEntryDays : Nat := 30

/-- Art. 9(2): the countermeasure covers all vessels contracted for during four years from that
    entry into force. -/
def contractCoverageMonths : Nat := 48

/-- Art. 9(2): each vessel is subject to it for four years after its delivery. -/
def vesselCoverageMonths : Nat := 48

/-- Both periods are four years. -/
theorem both_four_years : contractCoverageMonths = vesselCoverageMonths := rfl

/-- A decision published on 1 January 2026 enters into force on the 31st. -/
theorem entry_example : (⟨2026, 1, 1⟩ : Date).addDays countermeasureEntryDays = ⟨2026, 1, 31⟩ := by
  decide

/-- Contracts are covered until 31 January 2030. -/
theorem coverage_end_example :
    (⟨2026, 1, 31⟩ : Date).addMonths contractCoverageMonths = ⟨2030, 1, 31⟩ := by decide

/-- A vessel delivered on 15 March 2027 stays covered until 15 March 2031. -/
theorem vessel_end_example :
    (⟨2027, 3, 15⟩ : Date).addMonths vesselCoverageMonths = ⟨2031, 3, 15⟩ := by decide

/-! ## Art. 18: entry into force -/

/-- OJ L 176 of 30 June 2016. -/
def publication : Date := ⟨2016, 6, 30⟩

/-- Art. 18: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .twentiethDay)

/-- The offset lemma for the twentieth day. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- The Regulation entered into force on 20 July 2016. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2016, 7, 20⟩ := by decide

end EuLaw.Trade.VesselInjuriousPricing
