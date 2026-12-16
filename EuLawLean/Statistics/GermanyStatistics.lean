import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Statistical adaptations for Germany after reunification: Council Directive 90/653/EEC

Source: Council Directive 90/653/EEC of 4 December 1990 laying down amendments for the
purpose of implementing in Germany certain Community Directives relating to statistics,
OJ L 353, 17.12.1990, p. 46, ELI <http://data.europa.eu/eli/dir/1990/653/oj>, original
text (never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): for the regional breakdown of the carriage-of-goods statistics under
  Directives 78/546/EEC, 80/1177/EEC and 80/1119/EEC, the Federal Republic of Germany
  defines the regions of the former German Democratic Republic and communicates them to
  the Commission at the latest on 31 December 1990.
* Art. 1(2): for the rail statistics of Directive 80/1177/EEC, the names of the railway
  administrations are communicated by the same date.
* Art. 2: for the gas and electricity price statistics of Directive 90/377/EEC, Germany
  defines the regions and localities of the former GDR by 1 July 1992 at the latest.
* Art. 3: the Commission is authorised to amend Annex II of the Art. 1(1) Directives,
  Art. 1(2)(a) of Directive 80/1177/EEC and Annexes I and II of Directive 90/377/EEC,
  after consulting the competent committee per Art. 7 of that Directive.
* Art. 4: the Directive is addressed to the Member States.

Assumptions: none. The Directive has no entry-into-force article; under Regulation
1182/71 it would enter into force on the twentieth day after its publication of
17 December 1990, which is not modelled as no article states it.

Three Directives are amended for the transport statistics and one for the energy prices.
-/

namespace EuLaw.Statistics.GermanyStatistics

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Transport statistics (Art. 1) -/

/-- Art. 1(1): the three carriage-of-goods Directives for the regional breakdown. -/
def transportDirectives : List String := ["78/546", "80/1177", "80/1119"]

/-- Art. 1(1): three transport Directives. -/
theorem transport_count : transportDirectives.length = 3 := rfl

/-- Art. 1(1): the deadline for the regions and the railway administrations,
    31 December 1990. -/
def firstDeadline : Date := ⟨1990, 12, 31⟩

/-- Art. 1(1): the German regions to define are those of the former GDR. -/
def formerGdr : String := "former German Democratic Republic"

/-- Art. 1: whether a communication is in time for the 1990 deadline. -/
def communicatedBy (d : Date) : Bool := decide (d.toDays ≤ firstDeadline.toDays)

/-- Art. 1: on 31 December 1990, in time. -/
theorem first_in_time : communicatedBy ⟨1990, 12, 31⟩ = true := by decide

/-- Art. 1: on 1 January 1991, late. -/
theorem first_late : communicatedBy ⟨1991, 1, 1⟩ = false := by decide

/-- Art. 1(2): the two things communicated for rail: the regional breakdown and the names of the railway administrations. -/
def railInformation : List String := ["regions", "railway administrations"]

/-- Art. 1(2): two. -/
theorem rail_count : railInformation.length = 2 := rfl

/-! ## Energy price statistics (Art. 2) -/

/-- Art. 2: the gas and electricity price statistics Directive. -/
def energyDirective : String := "90/377"

/-- Art. 2: the later deadline, 1 July 1992. -/
def secondDeadline : Date := ⟨1992, 7, 1⟩

/-- Art. 2: the energy deadline follows the transport one by more than eighteen
    months. -/
theorem energy_later : 500 < secondDeadline.toDays - firstDeadline.toDays := by decide

/-- Art. 2: the energy regions and localities. -/
def energyItems : List String := ["regions", "localities"]

/-- Art. 2: two items. -/
theorem energy_items_count : energyItems.length = 2 := rfl

/-! ## Commission amendments (Art. 3) -/

/-- Art. 3: the amendable items. -/
def amendableItems : List String :=
  ["Annex II of the transport Directives", "Art. 1(2)(a) of Directive 80/1177",
   "Annexes I and II of Directive 90/377"]

/-- Art. 3: three amendable items. -/
theorem amendable_count : amendableItems.length = 3 := rfl

/-- Art. 3: the energy amendments require consulting the committee of Art. 7 of
    Directive 90/377. -/
def committeeConsultedForEnergy : Bool := true

/-! ## Addressees (Art. 4) -/

/-- Art. 4: the addressees are the Member States. -/
def addressees : String := "Member States"

/-- Art. 4: the obligations, however, concern Germany alone. -/
def obligedState : String := "Federal Republic of Germany"

/-- Art. 4: the addressee class and the obliged State differ, the obligation being German. -/
theorem addressed_but_german : addressees ≠ obligedState := by decide

end EuLaw.Statistics.GermanyStatistics
