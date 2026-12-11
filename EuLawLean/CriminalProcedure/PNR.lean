import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.GDPR.Breach
import EuLawLean.GDPR.LawEnforcement

/-!
# Directive (EU) 2016/681: passenger name record (PNR) data

Source: Directive (EU) 2016/681 of the European Parliament and of the Council of 27 April 2016 on
the use of passenger name record (PNR) data for the prevention, detection, investigation and
prosecution of terrorist offences and serious crime, OJ L 119, 4.5.2016, p. 132, ELI
<http://data.europa.eu/eli/dir/2016/681/oj>, retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32016L0681>). Version used: the original text
`32016L0681`. CELLAR records no amending act and no corrigendum, so no amendment was checked.
Pending proposals were not checked against their text; none is modelled.

Denmark is not bound (Protocol No 22, recital 40). Ireland (and the United Kingdom, no longer a
Member State) notified its wish to take part (Protocol No 21, recital 39).

## Case law

C-817/19 Ligue des droits humains, judgment of the Grand Chamber of 21 June 2022
(CELEX 62019CJ0817), operative part and paragraphs 18, 188 and 194 read on CELLAR in this run:
* point 1: the GDPR applies to processing by air carriers and to processing by public authorities
  also covered by Directive 2004/82 or 2010/65; it does not apply to processing covered only by
  this Directive and carried out by the PIU or the competent authorities (`dataProtectionRegime`).
  Paragraph 18: Directive 2016/680 (Art. 59) repealed and replaced Framework Decision 2008/977/JHA,
  to which Arts. 11, 13 and 15 refer; the LED leg reuses `EuLaw.GDPR.LawEnforcement.regime`.
* point 3: Art. 6 precludes processing for purposes other than those of Art. 1(2) (`Purpose`).
* point 4: Art. 12(3)(b) precludes the PIU itself from being the authority approving disclosure
  after six months (`approvedC817`).
* point 5: Art. 12(1), read with Arts. 7, 8 and 52(1) of the Charter, precludes a general
  five-year retention applicable indiscriminately to all passengers, including those for whom no
  objective material establishing a risk linked, even indirectly, with air travel has been
  revealed (`stageC817`).
* point 7: Art. 2 precludes applying the system to all intra-EU flights in the absence of a
  genuine and present or foreseeable terrorist threat; otherwise the application must be limited
  to flights selected on indications and regularly reviewed; it also precludes a system used for
  improving external border controls and combating illegal immigration (`c817IntraEUCompatible`).
* paragraph 188: the databases of Art. 6(3)(a) are the only ones against which the PIU may
  compare PNR data; paragraph 194: "pre-determined" criteria (Art. 6(3)(b)) preclude self-learning
  artificial intelligence systems (`assessmentLawful`).

## Checked figures and rules

* Art. 1: extra-EU flights; purposes limited to terrorist offences and serious crime (1(2)).
* Art. 2: application to intra-EU flights is an option, by notification to the Commission (2(1)),
  to all or to selected intra-EU flights (2(3)); once notified, all provisions apply as if
  extra-EU (2(2)).
* Art. 3: extra-EU flight (2), intra-EU flight (3), serious crime: Annex II offence punishable by
  a maximum of at least three years (9), depersonalisation by masking (10).
* Art. 4(5): notification of the PIU within one month of its establishment.
* Art. 6: deletion on receipt of data outside Annex I (6(1)); three purposes (6(2)); databases
  or pre-determined criteria (6(3)); criteria non-discriminatory, targeted, proportionate,
  specific, regularly reviewed, never based on the listed characteristics (6(4)); individual
  non-automated review of positive matches (6(5)) before transmission (6(6)).
* Art. 7(3): list of competent authorities notified by 25 May 2017; 7(6): no adverse decision
  only by reason of automated processing, nor on the listed characteristics.
* Art. 8: push method, data already collected, PIUs of departure, landing and stop-over Member
  States (8(1)); API data (8(2)); 24 to 48 hours before scheduled departure and immediately after
  flight closure (8(3)); the second transfer may be limited to updates (8(4)); ad hoc transfers on
  request for a specific and actual threat (8(5)).
* Art. 9(2) and (3): requests between PIUs; masked data only with Art. 12(3) conditions;
  direct requests by competent authorities only in emergencies, with a copy to their own PIU.
* Art. 10(2): Europol requests (case by case, electronic, reasoned, through the national unit,
  strictly necessary, within competence, reasonable grounds).
* Art. 11: transfers to third countries, case by case, conditions (a) to (d), and the exception
  to prior consent (11(2)).
* Art. 12: five years' retention after transfer (12(1)); masking after six months of the
  elements (a) to (f) (12(2)); disclosure of full data after six months only if reasonably
  believed necessary for Art. 6(2)(b) and approved by a judicial authority or another competent
  national authority, with information and ex-post review of the data protection officer
  (12(3)); permanent deletion after five years (12(4)); results kept only as long as necessary,
  negative results until the underlying data are deleted (12(5)).
* Art. 13: deletion of sensitive data (13(4)); records kept five years (13(6)); breach
  communication (13(8)).
* Art. 16(2) and (5): one year after the first adoption of common protocols.
* Art. 18: transposition by 25 May 2018. Art. 19: review by 25 May 2020. Art. 22: entry into
  force on the twentieth day after publication (4 May 2016), that is 24 May 2016, the date also
  used by Art. 21(1).
* Annex I: the 19 data categories. Annex II: the 26 offences.

## Assumptions

* Time limits (Arts. 4(5), 12, 13(6), 16) are counted as under Reg 1182/71, Art. 3(2)(c): a period
  of months or years from the transfer ends on the same date in the last month
  (`Reg1182_71.Period.lastDay`). The extension of Art. 3(4) to the next working day is not applied
  to retention periods, since it would lengthen the retention of unmasked data.
* Art. 3(2): a flight is extra-EU if its route (origin, stop-overs, destination) touches both a
  Member State and a third country; Art. 3(3): intra-EU if every point is in a Member State and
  at least one is a Member State other than the origin. A domestic flight is neither.
* Art. 12(2)(c) and (e): payment information and general remarks are masked only when they
  contain directly identifying information (a Boolean input); the other elements, (a), (b), (d)
  and (f), are always masked. Annex I item 17 (number and other names of travellers) falls under
  point (a). Item 19 (historical changes) is not listed in Art. 12(2) and is therefore not masked
  as such; this is a literal reading.
* Art. 12(3) governs disclosure of the full data, not their retention: after six months the full
  record is kept but its identifying elements are invisible, and are visible again only for an
  approved disclosure. The approval conditions of Art. 12(3)(b)(ii) (informing the data
  protection officer and ex-post review) are read as conditions of a valid approval.
* "Reasonably believed necessary", "genuine and present or foreseeable threat", "objective
  material", "specific and actual threat" and the other open standards are Boolean inputs.
* Art. 11(2): the prior consent concerns data obtained from another Member State
  (Art. 13(2) of Framework Decision 2008/977/JHA, as the text refers to it; not read).
* C-817/19 point 7 also concerns transport by other means and tour operators; only flights are
  modelled. Point 5 is modelled as: after six months, data are kept (masked) only for passengers
  for whom objective material establishing a risk has been revealed.

Not modelled: Arts. 5, 14, 15, 17, 20 and 21 (no computable content beyond Boolean duties), the
contents of the common protocols of Art. 16(3), and the national laws.
-/

namespace EuLaw.CriminalProcedure.PNR

open EuLaw.Time

/-! ## Dates (Arts. 7(3), 18, 19, 22) -/

/-- Art. 22: publication in OJ L 119 of 4 May 2016. -/
def published : Date := ⟨2016, 5, 4⟩

/-- Art. 22: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 7(3): notification of the list of competent authorities by 25 May 2017. -/
def competentAuthoritiesListDue : Date := ⟨2017, 5, 25⟩

/-- Art. 18(1): transposition by 25 May 2018. -/
def transpositionDeadline : Date := ⟨2018, 5, 25⟩

/-- Art. 19(1): Commission review by 25 May 2020. -/
def reviewDue : Date := ⟨2020, 5, 25⟩

/-- Art. 4(5): last day to notify the Commission of the PIU, one month after its
    establishment. -/
def piuNotificationDue (established : Date) : Date :=
  Date.ofDays (Reg1182_71.Period.lastDay established (.months 1))

/-- Art. 16(2) and (5): one year after the first adoption of the common protocols, transfers must
    use them and Member States must be able to use them. -/
def protocolsMandatoryFrom (adopted : Date) : Date :=
  Date.ofDays (Reg1182_71.Period.lastDay adopted (.years 1))

/-- Art. 22 and Art. 21(1): the Directive entered into force on 24 May 2016. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2016, 5, 24⟩ := by decide

/-- Arts. 7(3), 18, 19 and 22: the dates are in order. -/
theorem dates_ordered :
    entryIntoForce < competentAuthoritiesListDue ∧ competentAuthoritiesListDue < transpositionDeadline
      ∧ transpositionDeadline < reviewDue := by decide

/-! ## Territories and flights (Art. 3(2) and (3)) -/

/-- Art. 3(2) and (3): a point of a route, in a Member State (by ISO code) or in a third
    country. -/
inductive Territory where
  /-- Art. 3(2): the territory of a Member State. -/
  | member (code : String)
  /-- Art. 3(2): a third country. -/
  | third
  deriving DecidableEq, Repr

/-- Art. 3(2): the point is in a Member State. -/
def Territory.isMember : Territory → Bool
  | .member _ => true
  | .third => false

/-- Art. 3(2): the point is in a third country. -/
def Territory.isThird : Territory → Bool
  | .member _ => false
  | .third => true

/-- Recital 40 and Protocol No 22: Denmark is not bound; every other Member State is. -/
def bound (code : String) : Bool := code != "DK"

/-- Art. 3(2) and (3): a flight by an air carrier, with its planned stop-overs. -/
structure Flight where
  /-- Art. 3(2): the point of departure. -/
  origin : Territory
  /-- Art. 3(2): the planned stop-overs. -/
  stops : List Territory := []
  /-- Art. 3(2): the planned destination. -/
  destination : Territory
  deriving Repr

/-- Art. 3(2): every point of the route, in order. -/
def Flight.route (f : Flight) : List Territory := f.origin :: (f.stops ++ [f.destination])

/-- Art. 3(2): extra-EU flight, from a third country to a Member State or the reverse, stop-overs
    included. -/
def Flight.extraEU (f : Flight) : Bool := f.route.any Territory.isMember && f.route.any Territory.isThird

/-- Art. 3(3): intra-EU flight, from a Member State to one or more other Member States, without a
    stop-over in a third country. -/
def Flight.intraEU (f : Flight) : Bool :=
  f.route.all Territory.isMember && f.route.any (fun t => t != f.origin)

/-- Helper for Art. 3(2) and (3): a route entirely in Member States touches no third country. -/
theorem all_member_no_third (l : List Territory) (h : l.all Territory.isMember = true) :
    l.any Territory.isThird = false := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [List.all_cons, Bool.and_eq_true] at h
    simp only [List.any_cons, ih h.2]
    cases a <;> simp_all [Territory.isMember, Territory.isThird]

/-- Art. 3(2) and (3): no flight is both extra-EU and intra-EU. -/
theorem not_extra_and_intra (f : Flight) : ¬ (f.extraEU = true ∧ f.intraEU = true) := by
  intro ⟨h1, h2⟩
  simp only [Flight.extraEU, Flight.intraEU, Bool.and_eq_true] at h1 h2
  rw [all_member_no_third _ h2.1] at h1
  exact Bool.false_ne_true h1.2

/-! ## Scope (Arts. 1 and 2) -/

/-- Art. 2: the choice of a Member State on intra-EU flights. -/
inductive IntraEUChoice where
  /-- Art. 1(1): no notification; only extra-EU flights. -/
  | none
  /-- Art. 2(1) and (2): notification for all intra-EU flights. -/
  | all
  /-- Art. 2(3): notification for selected intra-EU flights only. -/
  | selected
  deriving DecidableEq, Repr

/-- Arts. 1(1) and 2: the Directive applies to the flight. `isSelected` says whether the flight
    is among those selected under Art. 2(3). -/
def covered (choice : IntraEUChoice) (isSelected : Bool) (f : Flight) : Bool :=
  f.extraEU || (f.intraEU && match choice with
    | .none => false
    | .all => true
    | .selected => isSelected)

/-- Art. 1(1): extra-EU flights are always covered, whatever the Member State chooses. -/
theorem extraEU_always_covered (c : IntraEUChoice) (s : Bool) (f : Flight)
    (h : f.extraEU = true) : covered c s f = true := by
  simp [covered, h]

/-- Art. 2(1): without a notification, an intra-EU flight is not covered. -/
theorem intraEU_needs_notification (s : Bool) (f : Flight) (h : f.intraEU = true) :
    covered .none s f = false := by
  have hx : f.extraEU = false := by
    cases hx : f.extraEU
    · rfl
    · exact absurd ⟨hx, h⟩ (not_extra_and_intra f)
  simp [covered, hx]

/-- Arts. 1(1) and 2: a flight that is neither extra-EU nor intra-EU (a domestic flight) is never
    covered. -/
theorem neither_not_covered (c : IntraEUChoice) (s : Bool) (f : Flight)
    (h1 : f.extraEU = false) (h2 : f.intraEU = false) : covered c s f = false := by
  simp [covered, h1, h2]

/-- Art. 2(3): coverage under a full notification includes coverage under a selection. -/
theorem selected_le_all (s : Bool) (f : Flight) (h : covered .selected s f = true) :
    covered .all s f = true := by
  simp only [covered, Bool.or_eq_true, Bool.and_eq_true] at h ⊢
  rcases h with h | ⟨h, _⟩
  · exact Or.inl h
  · exact Or.inr ⟨h, by simp⟩

/-- C-817/19, point 7: the facts deciding whether an intra-EU PNR system is compatible with
    Art. 2 read with Art. 3(2) TEU, Art. 67(2) TFEU and Art. 45 of the Charter. -/
structure IntraEUSystem where
  /-- Art. 2: the Member State's choice. -/
  choice : IntraEUChoice
  /-- C-817/19, point 7: a genuine and present or foreseeable terrorist threat. -/
  genuineThreat : Bool := false
  /-- C-817/19, point 7: indications justifying the selected routes, travel patterns or
      airports. -/
  selectionOnIndications : Bool := false
  /-- C-817/19, point 7: the selection is regularly reviewed. -/
  regularlyReviewed : Bool := false
  /-- C-817/19, point 7, second indent: the system also serves external border control or the
      fight against illegal immigration. -/
  borderControlPurpose : Bool := false
  deriving Repr

/-- C-817/19, point 7: the intra-EU system is compatible with Art. 2 as interpreted. -/
def c817IntraEUCompatible (s : IntraEUSystem) : Bool :=
  !s.borderControlPurpose && match s.choice with
    | .none => true
    | .all => s.genuineThreat
    | .selected => s.selectionOnIndications && s.regularlyReviewed

/-- C-817/19, point 7: applying the Directive to all intra-EU flights requires a genuine and
    present or foreseeable terrorist threat. -/
theorem all_needs_threat (s : IntraEUSystem) (hc : s.choice = .all)
    (h : c817IntraEUCompatible s = true) : s.genuineThreat = true := by
  simp only [c817IntraEUCompatible, hc, Bool.and_eq_true] at h
  exact h.2

/-- C-817/19, point 7, second indent: a system used for border control is never compatible. -/
theorem borderControl_incompatible (s : IntraEUSystem) (h : s.borderControlPurpose = true) :
    c817IntraEUCompatible s = false := by
  simp [c817IntraEUCompatible, h]

/-! ## Recipients of the push (Art. 8(1)) -/

/-- Helper for Art. 8(1): the Member State code of a point, if any. -/
def Territory.memberCode : Territory → Option String
  | .member c => some c
  | .third => none

/-- Art. 8(1): the Member States whose PIUs receive the PNR data of the flight. For an extra-EU
    flight, every bound Member State of departure, landing or stop-over; for an intra-EU flight,
    only those that collect intra-EU data (`collectsIntra`, Art. 2). -/
def recipients (collectsIntra : String → Bool) (f : Flight) : List String :=
  let ms := f.route.filterMap Territory.memberCode
  if f.extraEU then ms.filter bound
  else if f.intraEU then ms.filter (fun c => bound c && collectsIntra c)
  else []

/-- Art. 8(1), second sentence: for a code-shared flight, the operating carrier transfers the
    data of all passengers. -/
def obligedCarrier (operating : String) (_marketing : List String) : String := operating

/-- Art. 8(1) and recital 40: Denmark's PIU never receives data under this Directive. -/
theorem denmark_never_recipient (ci : String → Bool) (f : Flight) : "DK" ∉ recipients ci f := by
  unfold recipients
  split
  · simp [List.mem_filter, bound]
  · split
    · simp [List.mem_filter, bound]
    · simp

/-! ## Annex I: PNR data -/

/-- Annex I: the 19 categories of PNR data, as far as collected by air carriers. -/
inductive PnrItem where
  /-- Annex I, 1: PNR record locator. -/
  | recordLocator
  /-- Annex I, 2: date of reservation or issue of ticket. -/
  | reservationDate
  /-- Annex I, 3: dates of intended travel. -/
  | travelDates
  /-- Annex I, 4: names. -/
  | names
  /-- Annex I, 5: address and contact information (telephone, e-mail). -/
  | address
  /-- Annex I, 6: all forms of payment information, including billing address. -/
  | payment
  /-- Annex I, 7: complete travel itinerary. -/
  | itinerary
  /-- Annex I, 8: frequent flyer information. -/
  | frequentFlyer
  /-- Annex I, 9: travel agency or travel agent. -/
  | travelAgency
  /-- Annex I, 10: travel status, including confirmations, check-in, no-show or go-show. -/
  | travelStatus
  /-- Annex I, 11: split or divided PNR information. -/
  | splitPnr
  /-- Annex I, 12: general remarks, including information on unaccompanied minors under 18. -/
  | generalRemarks
  /-- Annex I, 13: ticketing field information. -/
  | ticketing
  /-- Annex I, 14: seat number and other seat information. -/
  | seat
  /-- Annex I, 15: code share information. -/
  | codeShare
  /-- Annex I, 16: all baggage information. -/
  | baggage
  /-- Annex I, 17: number and other names of travellers on the PNR. -/
  | travellersOnPnr
  /-- Annex I, 18: any advance passenger information (API) data collected. -/
  | api
  /-- Annex I, 19: all historical changes to items 1 to 18. -/
  | history
  deriving DecidableEq, Repr

/-- Annex I: the categories in the order of the Annex. -/
def annexI : List PnrItem :=
  [.recordLocator, .reservationDate, .travelDates, .names, .address, .payment, .itinerary,
   .frequentFlyer, .travelAgency, .travelStatus, .splitPnr, .generalRemarks, .ticketing, .seat,
   .codeShare, .baggage, .travellersOnPnr, .api, .history]

/-- Annex I: 19 categories. -/
theorem annexI_length : annexI.length = 19 := rfl

/-- Annex I: every category is listed. -/
theorem mem_annexI (i : PnrItem) : i ∈ annexI := by cases i <;> decide

/-- A data element received by the PIU (Arts. 6(1), 12(2) and 13(4)). -/
structure Element where
  /-- Art. 6(1): the Annex I category, or `none` for data outside Annex I. -/
  item : Option PnrItem
  /-- Art. 12(2)(c) and (e): the element could serve to identify a person directly. -/
  directlyIdentifying : Bool := false
  /-- Art. 13(4): the element reveals race or ethnic origin, political opinions, religion or
      philosophical beliefs, trade union membership, health, sexual life or orientation. -/
  revealsSensitive : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 6(1) and 13(4): the PIU must delete the element immediately on receipt. -/
def deleteOnReceipt (e : Element) : Bool := e.item.isNone || e.revealsSensitive

/-- Arts. 6(1) and 13(4): an element kept after receipt is an Annex I item. -/
theorem kept_in_annexI (e : Element) (h : deleteOnReceipt e = false) :
    ∃ i, e.item = some i := by
  cases hi : e.item with
  | none => simp [deleteOnReceipt, hi] at h
  | some i => exact ⟨i, rfl⟩

/-- Art. 12(2): the element is masked once six months have expired. Points (a) (items 4 and 17),
    (b) (item 5), (d) (item 8) and (f) (item 18) always; points (c) (item 6) and (e) (item 12)
    only where directly identifying. -/
def masked : PnrItem → Bool → Bool
  | .names, _ => true
  | .travellersOnPnr, _ => true
  | .address, _ => true
  | .payment, ident => ident
  | .frequentFlyer, _ => true
  | .generalRemarks, ident => ident
  | .api, _ => true
  | _, _ => false

/-- Art. 12(2): the record locator, dates, itinerary, seat and baggage are never masked. -/
theorem itinerary_not_masked (ident : Bool) :
    masked .itinerary ident = false ∧ masked .recordLocator ident = false
      ∧ masked .seat ident = false ∧ masked .baggage ident = false := by
  simp [masked]

/-- Art. 3(10) and 12(2): masking is monotone in identifiability. -/
theorem masked_mono (i : PnrItem) (h : masked i false = true) : masked i true = true := by
  cases i <;> simp_all [masked]

/-! ## Annex II and Art. 3(8) and (9): offences -/

/-- Annex II: the 26 offences that can be serious crime. -/
inductive Offence where
  /-- Annex II, 1. -/
  | criminalOrganisation
  /-- Annex II, 2. -/
  | traffickingInHumanBeings
  /-- Annex II, 3. -/
  | childSexualExploitation
  /-- Annex II, 4. -/
  | drugTrafficking
  /-- Annex II, 5. -/
  | weaponsTrafficking
  /-- Annex II, 6. -/
  | corruption
  /-- Annex II, 7: including fraud against the financial interests of the Union. -/
  | fraud
  /-- Annex II, 8: including counterfeiting of the euro. -/
  | launderingAndCounterfeitingCurrency
  /-- Annex II, 9. -/
  | cybercrime
  /-- Annex II, 10: including trafficking in endangered species. -/
  | environmentalCrime
  /-- Annex II, 11. -/
  | facilitationOfUnauthorisedEntry
  /-- Annex II, 12. -/
  | murderGrievousBodilyInjury
  /-- Annex II, 13. -/
  | organTrade
  /-- Annex II, 14. -/
  | kidnappingHostageTaking
  /-- Annex II, 15. -/
  | organisedArmedRobbery
  /-- Annex II, 16. -/
  | culturalGoodsTrafficking
  /-- Annex II, 17. -/
  | counterfeitingProducts
  /-- Annex II, 18. -/
  | forgeryOfDocuments
  /-- Annex II, 19. -/
  | hormonalSubstances
  /-- Annex II, 20. -/
  | nuclearMaterials
  /-- Annex II, 21. -/
  | rape
  /-- Annex II, 22. -/
  | iccCrimes
  /-- Annex II, 23. -/
  | seizureOfAircraftShips
  /-- Annex II, 24. -/
  | sabotage
  /-- Annex II, 25. -/
  | stolenVehicles
  /-- Annex II, 26. -/
  | industrialEspionage
  deriving DecidableEq, Repr

/-- Annex II: the offences in the order of the Annex. -/
def annexII : List Offence :=
  [.criminalOrganisation, .traffickingInHumanBeings, .childSexualExploitation, .drugTrafficking,
   .weaponsTrafficking, .corruption, .fraud, .launderingAndCounterfeitingCurrency, .cybercrime,
   .environmentalCrime, .facilitationOfUnauthorisedEntry, .murderGrievousBodilyInjury, .organTrade,
   .kidnappingHostageTaking, .organisedArmedRobbery, .culturalGoodsTrafficking,
   .counterfeitingProducts, .forgeryOfDocuments, .hormonalSubstances, .nuclearMaterials, .rape,
   .iccCrimes, .seizureOfAircraftShips, .sabotage, .stolenVehicles, .industrialEspionage]

/-- Annex II: 26 offences. -/
theorem annexII_length : annexII.length = 26 := rfl

/-- Annex II: every offence is listed. -/
theorem mem_annexII (o : Offence) : o ∈ annexII := by cases o <;> decide

/-- Art. 3(9): a minimum of three years (36 months) for the maximum custodial sentence. -/
def seriousThresholdMonths : Nat := 36

/-- Art. 3(9): serious crime is an Annex II offence (`none` for any other offence) punishable
    under national law by a maximum custodial sentence or detention order of at least three
    years. -/
def seriousCrime (o : Option Offence) (maxMonths : Nat) : Bool :=
  o.isSome && decide (seriousThresholdMonths ≤ maxMonths)

/-- Arts. 1(2) and 3(8): the offence is in scope: a terrorist offence under Arts. 1 to 4 of
    Framework Decision 2002/475/JHA (`terrorist`, an input) or serious crime. -/
def inScope (terrorist : Bool) (o : Option Offence) (maxMonths : Nat) : Bool :=
  terrorist || seriousCrime o maxMonths

/-- Art. 3(9): seriousness is monotone in the maximum sentence. -/
theorem seriousCrime_mono (o : Option Offence) {a b : Nat} (hab : a ≤ b)
    (h : seriousCrime o a = true) : seriousCrime o b = true := by
  simp only [seriousCrime, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨h.1, Nat.le_trans h.2 hab⟩

/-- Art. 3(9): an offence outside Annex II is never serious crime, whatever the sentence. -/
theorem unlisted_not_serious (m : Nat) : seriousCrime none m = false := rfl

/-! ## Art. 6: purposes and assessment -/

/-- Arts. 1(2) and 6(2): the purposes of processing, and others. -/
inductive Purpose where
  /-- Art. 6(2)(a): assessment of passengers before arrival or departure. -/
  | advanceAssessment
  /-- Art. 6(2)(b): reply to a duly reasoned request of a competent authority. -/
  | caseRequest
  /-- Art. 6(2)(c): analysis to update or create assessment criteria. -/
  | criteriaUpdate
  /-- C-817/19, point 7, second indent: improving external border controls. -/
  | borderControl
  /-- C-817/19, point 7, second indent: combating illegal immigration. -/
  | illegalImmigration
  /-- C-817/19, point 3: any other purpose. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 6(2), read as exhaustive by C-817/19, point 3: the PIU may process for these purposes
    only. -/
def Purpose.permitted : Purpose → Bool
  | .advanceAssessment | .caseRequest | .criteriaUpdate => true
  | _ => false

/-- C-817/19, points 3 and 7: border control and illegal immigration are not permitted
    purposes. -/
theorem migration_not_permitted :
    Purpose.borderControl.permitted = false ∧ Purpose.illegalImmigration.permitted = false :=
  ⟨rfl, rfl⟩

/-- Art. 6(3): the two methods of advance assessment. -/
inductive Method where
  /-- Art. 6(3)(a): comparison against databases. -/
  | databases
  /-- Art. 6(3)(b): processing against pre-determined criteria. -/
  | criteria
  deriving DecidableEq, Repr

/-- Art. 6(3) and (4): an advance assessment. -/
structure Assessment where
  /-- Art. 6(3): the method used. -/
  method : Method
  /-- Art. 6(3)(a) and C-817/19, paragraph 188: only databases relevant for terrorist offences
      and serious crime, such as those on persons or objects sought or under alert. -/
  art63aDatabase : Bool := false
  /-- Art. 6(4): criteria targeted, proportionate and specific. -/
  targetedProportionateSpecific : Bool := false
  /-- Art. 6(4): applied in a non-discriminatory manner. -/
  nonDiscriminatory : Bool := false
  /-- Art. 6(4): set and regularly reviewed with the competent authorities. -/
  regularlyReviewed : Bool := false
  /-- Art. 6(4), last sentence: based on race, religion or another listed characteristic. -/
  basedOnSensitive : Bool := false
  /-- C-817/19, paragraph 194: a self-learning system that can change the criteria without human
      intervention or review. -/
  selfLearning : Bool := false
  deriving Repr

/-- Art. 6(3) and (4), with C-817/19, paragraphs 188 and 194: the assessment is lawful. -/
def assessmentLawful (a : Assessment) : Bool :=
  match a.method with
  | .databases => a.art63aDatabase
  | .criteria => a.targetedProportionateSpecific && a.nonDiscriminatory && a.regularlyReviewed
      && !a.basedOnSensitive && !a.selfLearning

/-- Art. 6(4): criteria based on a listed characteristic are never lawful. -/
theorem sensitive_criteria_unlawful (a : Assessment) (hm : a.method = .criteria)
    (h : a.basedOnSensitive = true) : assessmentLawful a = false := by
  simp [assessmentLawful, hm, h]

/-- C-817/19, paragraph 194: self-learning criteria are never lawful. -/
theorem selfLearning_unlawful (a : Assessment) (hm : a.method = .criteria)
    (h : a.selfLearning = true) : assessmentLawful a = false := by
  simp [assessmentLawful, hm, h]

/-- Art. 6(5) and (6): a positive match. -/
structure PositiveMatch where
  /-- Art. 6(5): the match results from automated processing. -/
  automated : Bool := true
  /-- Art. 6(5): individual review by non-automated means has taken place. -/
  individuallyReviewed : Bool := false
  deriving Repr

/-- Art. 6(6): the PIU may transmit the data to the competent authorities, case by case, and
    after individual review if the match is automated. -/
def mayTransmit (m : PositiveMatch) : Bool := !m.automated || m.individuallyReviewed

/-- Art. 6(5) and (6): an automated match is never transmitted without human review. -/
theorem automated_needs_review (m : PositiveMatch) (ha : m.automated = true)
    (h : mayTransmit m = true) : m.individuallyReviewed = true := by
  simpa [mayTransmit, ha] using h

/-- Art. 7(6): a decision with adverse legal effect is permitted only if not taken solely by
    reason of automated processing and not on a listed characteristic. -/
def adverseDecisionPermitted (solelyAutomated basedOnSensitive : Bool) : Bool :=
  !solelyAutomated && !basedOnSensitive

/-! ## Art. 8: transfers by air carriers -/

/-- Art. 8(3) and (5): a push by the air carrier, with its timing. -/
inductive Push where
  /-- Art. 8(3)(a): the advance push, given in minutes before the scheduled departure time. -/
  | advance (minutesBefore : Nat)
  /-- Art. 8(3)(b): immediately after flight closure. -/
  | closure
  /-- Art. 8(5): at another time, on request of a PIU; the Boolean says whether there is a
      specific and actual threat. -/
  | onRequest (specificActualThreat : Bool)
  deriving DecidableEq, Repr

/-- Art. 8(3)(a): 24 hours, in minutes. -/
def windowStart : Nat := 24 * 60

/-- Art. 8(3)(a): 48 hours, in minutes. -/
def windowEnd : Nat := 48 * 60

/-- Art. 8(3) and (5): the push is made at a permitted time. -/
def Push.timely : Push → Bool
  | .advance m => decide (windowStart ≤ m ∧ m ≤ windowEnd)
  | .closure => true
  | .onRequest t => t

/-- Art. 8(3)(a): the advance push is timely exactly between 24 and 48 hours before departure. -/
theorem advance_timely_iff (m : Nat) :
    (Push.advance m).timely = true ↔ 24 * 60 ≤ m ∧ m ≤ 48 * 60 := by
  unfold Push.timely windowStart windowEnd
  exact decide_eq_true_iff

/-- Art. 8(3): the carrier made both mandatory pushes, an advance push in the window and a
    push at flight closure (which may be limited to updates, Art. 8(4)). -/
def art8Compliant (pushes : List Push) : Bool :=
  pushes.any (fun p => match p with | .advance m => (Push.advance m).timely | _ => false)
    && pushes.contains .closure

/-- Art. 8(3): one push alone never suffices. -/
theorem single_push_insufficient (p : Push) : art8Compliant [p] = false := by
  cases p <;> simp [art8Compliant]

/-- Art. 8(5): an ad hoc push without a specific and actual threat is not permitted. -/
theorem onRequest_needs_threat : (Push.onRequest false).timely = false := rfl

/-! ## Art. 12: retention, masking and deletion -/

/-- Art. 12(2): the last day of the six months after the transfer (Reg 1182/71, Art. 3(2)(c)). -/
def sixMonthsEnd (transfer : Date) : Nat := Reg1182_71.Period.lastDay transfer (.months 6)

/-- Art. 12(1) and (4): the last day of the five years after the transfer. -/
def fiveYearsEnd (transfer : Date) : Nat := Reg1182_71.Period.lastDay transfer (.years 5)

/-- Art. 12: the state of the data on a day after their transfer. -/
inductive Stage where
  /-- Art. 12(1): retained in full. -/
  | full
  /-- Art. 12(2): retained, depersonalised by masking. -/
  | masked
  /-- Art. 12(4): deleted permanently. -/
  | deleted
  deriving DecidableEq, Repr

/-- Art. 12(1), (2) and (4), on the text: full for six months, masked until five years, then
    deleted. `day` is on or after the transfer. -/
def stage (transfer day : Date) : Stage :=
  if day.toDays ≤ sixMonthsEnd transfer then .full
  else if day.toDays ≤ fiveYearsEnd transfer then .masked
  else .deleted

/-- Helper for Art. 12(1) and (2): for a valid transfer date, the six months end before the five
    years. -/
theorem sixMonthsEnd_lt_fiveYearsEnd (t : Date) (ht : t.Valid) :
    sixMonthsEnd t < fiveYearsEnd t := by
  show (t.addMonths 6).toDays < (t.addMonths 60).toDays
  apply Date.toDays_lt_of_key_lt (Date.addMonths_valid ht 6) (Date.addMonths_valid ht 60)
  have hd := daysInMonth_le ((t.year * 12 + (t.month - 1) + 6) / 12)
    ((t.year * 12 + (t.month - 1) + 6) % 12 + 1)
  have hm := Nat.min_le_right t.day (daysInMonth ((t.year * 12 + (t.month - 1) + 6) / 12)
    ((t.year * 12 + (t.month - 1) + 6) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  omega

/-- Art. 12(2): after six months the data are never in full form. -/
theorem stage_after_six (t d : Date) (h : sixMonthsEnd t < d.toDays) :
    stage t d = .masked ∨ stage t d = .deleted := by
  unfold stage
  split
  · omega
  · split
    · exact Or.inl rfl
    · exact Or.inr rfl

/-- Art. 12(4): after five years the data are deleted. -/
theorem deleted_after_five (t d : Date) (ht : t.Valid) (h : fiveYearsEnd t < d.toDays) :
    stage t d = .deleted := by
  have := sixMonthsEnd_lt_fiveYearsEnd t ht
  unfold stage
  split
  · omega
  · split
    · omega
    · rfl

/-- Art. 12(1) and (2): within six months the data are in full. -/
theorem full_within_six (t d : Date) (h : d.toDays ≤ sixMonthsEnd t) : stage t d = .full := by
  simp [stage, h]

/-- Art. 12(3)(b): the authority approving disclosure of full data after six months. -/
inductive Approver where
  /-- No approval. -/
  | none
  /-- Art. 12(3)(b)(i): a judicial authority. -/
  | judicial
  /-- Art. 12(3)(b)(ii): another competent national authority; `isPIU` says whether it is the
      PIU itself (C-817/19, point 4). -/
  | otherAuthority (isPIU dpoInformed expostReview : Bool)
  deriving DecidableEq, Repr

/-- Art. 12(3): a request for disclosure of the full PNR data after six months. -/
structure Disclosure where
  /-- Art. 12(3)(a): reasonably believed necessary for the purposes of Art. 6(2)(b). -/
  necessaryForCaseRequest : Bool
  /-- Art. 12(3)(b): the approving authority. -/
  approver : Approver
  deriving DecidableEq, Repr

/-- Art. 12(3), on the text: the disclosure is permitted. -/
def approvedText (r : Disclosure) : Bool :=
  r.necessaryForCaseRequest && match r.approver with
    | .none => false
    | .judicial => true
    | .otherAuthority _ dpo review => dpo && review

/-- Art. 12(3)(b) as interpreted by C-817/19, point 4: the PIU cannot approve its own
    disclosure. -/
def approvedC817 (r : Disclosure) : Bool :=
  approvedText r && match r.approver with
    | .otherAuthority true _ _ => false
    | _ => true

/-- C-817/19, point 4: approval under the judgment implies approval under the text. -/
theorem approvedC817_text (r : Disclosure) (h : approvedC817 r = true) : approvedText r = true := by
  simp only [approvedC817, Bool.and_eq_true] at h
  exact h.1

/-- C-817/19, point 4: an approval by the PIU itself is never valid. -/
theorem piu_cannot_approve (n dpo rev : Bool) :
    approvedC817 ⟨n, .otherAuthority true dpo rev⟩ = false := by
  simp [approvedC817]

/-- Art. 12: an element of category `i` (with identifiability `ident`) is visible to a user of
    the PIU on `day`, given an optional Art. 12(3) disclosure approval checked by `approve`. -/
def visible (approve : Disclosure → Bool) (transfer day : Date) (i : PnrItem) (ident : Bool)
    (r : Option Disclosure) : Bool :=
  match stage transfer day with
  | .full => true
  | .masked => !masked i ident || r.any approve
  | .deleted => false

/-- Art. 12(2) and (3): after six months, an element covered by Art. 12(2) is visible (unmasked)
    only through a disclosure approved under Art. 12(3). -/
theorem unmasked_after_six_needs_approval (approve : Disclosure → Bool) (t d : Date)
    (i : PnrItem) (ident : Bool) (r : Option Disclosure) (h6 : sixMonthsEnd t < d.toDays)
    (hm : masked i ident = true) (hv : visible approve t d i ident r = true) :
    r.any approve = true := by
  unfold visible at hv
  rcases stage_after_six t d h6 with hs | hs <;> rw [hs] at hv
  · simpa [hm] using hv
  · cases hv

/-- Art. 12(2) and (3): without a disclosure request, masked elements are invisible after six
    months. -/
theorem no_request_invisible (approve : Disclosure → Bool) (t d : Date) (i : PnrItem)
    (ident : Bool) (h6 : sixMonthsEnd t < d.toDays) (hm : masked i ident = true) :
    visible approve t d i ident none = false := by
  cases hv : visible approve t d i ident none
  · rfl
  · have := unmasked_after_six_needs_approval approve t d i ident none h6 hm hv
    cases this

/-- Art. 12(4): after five years nothing is visible, even with an approval. -/
theorem nothing_after_five (approve : Disclosure → Bool) (t d : Date) (ht : t.Valid)
    (h : fiveYearsEnd t < d.toDays) (i : PnrItem) (ident : Bool) (r : Option Disclosure) :
    visible approve t d i ident r = false := by
  simp [visible, deleted_after_five t d ht h]

/-- C-817/19, point 5: the state of the data of a passenger on a day, where after six months the
    data are kept (masked) only if objective material establishing a risk linked to air travel has
    been revealed (`objectiveRisk`). -/
def stageC817 (transfer day : Date) (objectiveRisk : Bool) : Stage :=
  if day.toDays ≤ sixMonthsEnd transfer then .full
  else if objectiveRisk && decide (day.toDays ≤ fiveYearsEnd transfer) then .masked
  else .deleted

/-- C-817/19, point 5: without objective material, the data are deleted after six months. -/
theorem c817_no_risk_deleted (t d : Date) (h : sixMonthsEnd t < d.toDays) :
    stageC817 t d false = .deleted := by
  simp only [stageC817, Bool.false_and]
  split
  · omega
  · rfl

/-- C-817/19, point 5: the judgment never extends retention beyond the text. -/
theorem c817_within_text (t d : Date) (risk : Bool) (h : stageC817 t d risk ≠ .deleted) :
    stage t d ≠ .deleted := by
  unfold stageC817 at h
  unfold stage
  split
  · simp
  · split at h
    · omega
    · split at h
      · next hc =>
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
        simp [hc.2]
      · exact absurd rfl h

/-- C-817/19, point 5: with objective material, the stage is that of the text. -/
theorem c817_risk_eq_text (t d : Date) : stageC817 t d true = stage t d := by
  unfold stageC817 stage
  split
  · rfl
  · simp only [Bool.true_and, decide_eq_true_eq]

/-- Art. 12(5): a result of advance assessment found negative after individual review may be
    kept until the underlying data are deleted; a positive result only as long as necessary to
    inform the competent authorities and other PIUs (`stillNeeded`). -/
def resultMayBeKept (negativeAfterReview stillNeeded : Bool) (transfer day : Date) : Bool :=
  if negativeAfterReview then stage transfer day != .deleted else stillNeeded

/-- Art. 13(6): the last day for keeping the records of processing operations, five years. -/
def recordsKeptUntil (logged : Date) : Nat := Reg1182_71.Period.lastDay logged (.years 5)

/-! ## Arts. 9, 10 and 11: exchanges -/

/-- Art. 9(2) and (3): a request to the PIU of another Member State. -/
structure PiuRequest where
  /-- Art. 9(2): the request is duly reasoned. -/
  reasoned : Bool
  /-- Art. 9(2): the data requested have been masked under Art. 12(2). -/
  dataMasked : Bool := false
  /-- Art. 9(2), last sentence: the disclosure conditions of Art. 12(3). -/
  disclosure : Option Disclosure := none
  /-- Art. 9(3): the request comes directly from a competent authority. -/
  directFromCompetentAuthority : Bool := false
  /-- Art. 9(3): a case of emergency. -/
  emergency : Bool := false
  /-- Art. 9(3): a copy was sent to the requesting Member State's PIU. -/
  copyToOwnPiu : Bool := false
  deriving Repr

/-- Art. 9(2) and (3): the requested PIU must provide the data. -/
def mustProvide (r : PiuRequest) : Bool :=
  r.reasoned && (!r.dataMasked || r.disclosure.any approvedText)
    && (!r.directFromCompetentAuthority || (r.emergency && r.copyToOwnPiu))

/-- Art. 9(2): masked data are provided only under Art. 12(3). -/
theorem masked_request_needs_approval (r : PiuRequest) (hm : r.dataMasked = true)
    (h : mustProvide r = true) : r.disclosure.any approvedText = true := by
  simp only [mustProvide, hm, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  exact h.1.2

/-- Art. 10(2): a request by Europol. -/
structure EuropolRequest where
  /-- Art. 10(2): case by case, electronic, duly reasoned and through the national unit. -/
  formal : Bool
  /-- Art. 10(2): strictly necessary to support Member State action on a specific offence. -/
  strictlyNecessary : Bool
  /-- Art. 10(2): the offence is within Europol's competence. -/
  withinCompetence : Bool
  /-- Art. 10(2): reasonable grounds that the data will substantially contribute. -/
  reasonableGrounds : Bool
  deriving Repr

/-- Art. 10(2): Europol may submit the request. -/
def europolRequestValid (r : EuropolRequest) : Bool :=
  r.formal && r.strictlyNecessary && r.withinCompetence && r.reasonableGrounds

/-- Art. 11: a transfer to a third country. -/
structure ThirdCountryTransfer where
  /-- Art. 11(1): case by case. -/
  caseByCase : Bool
  /-- Art. 11(1)(a): the conditions of Art. 13 of Framework Decision 2008/977/JHA, other than
      prior consent. -/
  fdConditions : Bool
  /-- Art. 11(1)(b): necessary for the purposes of Art. 1(2). -/
  necessary : Bool
  /-- Art. 11(1)(c): the third country agrees to onward transfer only with express
      authorisation. -/
  onwardUndertaking : Bool
  /-- Art. 11(1)(d): the conditions of Art. 9(2) are met. -/
  art92Conditions : Bool
  /-- Art. 11(2): the data were obtained from another Member State. -/
  fromOtherMemberState : Bool := false
  /-- Art. 11(2): that Member State gave prior consent. -/
  priorConsent : Bool := false
  /-- Art. 11(2)(a): essential to respond to a specific and actual threat. -/
  essential : Bool := false
  /-- Art. 11(2)(b): prior consent cannot be obtained in good time. -/
  consentNotInTime : Bool := false
  deriving Repr

/-- Art. 11(1) and (2): the transfer is permitted. -/
def thirdCountryPermitted (t : ThirdCountryTransfer) : Bool :=
  t.caseByCase && t.fdConditions && t.necessary && t.onwardUndertaking && t.art92Conditions
    && (!t.fromOtherMemberState || t.priorConsent || (t.essential && t.consentNotInTime))

/-- Art. 11(2): without consent, both exceptional conditions are required. -/
theorem no_consent_needs_exception (t : ThirdCountryTransfer) (ho : t.fromOtherMemberState = true)
    (hc : t.priorConsent = false) (h : thirdCountryPermitted t = true) :
    t.essential = true ∧ t.consentNotInTime = true := by
  simp only [thirdCountryPermitted, ho, hc, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  exact h.2

/-! ## Data protection regime (Art. 13 and C-817/19, point 1) -/

/-- C-817/19, point 1: who processes the PNR data. -/
inductive Actor where
  /-- Art. 8: the air carrier. -/
  | airCarrier
  /-- Art. 4: the PIU. -/
  | piu
  /-- Art. 7: a competent authority. -/
  | competentAuthority
  deriving DecidableEq, Repr

/-- C-817/19, point 1: the scope facts of a PIU or competent authority acting for the purposes of
    Art. 1(2), as input to `EuLaw.GDPR.LawEnforcement.regime`. -/
def authorityScope : EuLaw.GDPR.LawEnforcement.ScopeFacts :=
  { publicAuthority := true, purpose := .prevention }

/-- C-817/19, point 1: the GDPR applies to air carriers and to processing also covered by
    Directive 2004/82 or 2010/65 (`alsoApiOrShips`); processing by the PIU or competent
    authorities covered only by this Directive falls outside the GDPR, under Directive 2016/680
    (via `EuLaw.GDPR.LawEnforcement.regime`). -/
def dataProtectionRegime (a : Actor) (alsoApiOrShips : Bool) : EuLaw.GDPR.LawEnforcement.Regime :=
  match a with
  | .airCarrier => .gdpr
  | _ => if alsoApiOrShips then .gdpr else EuLaw.GDPR.LawEnforcement.regime authorityScope

/-- C-817/19, point 1: PIU processing covered only by this Directive is not under the GDPR. -/
theorem piu_not_gdpr : dataProtectionRegime .piu false = .led := by decide

/-- C-817/19, point 1: air carriers are always under the GDPR. -/
theorem carrier_gdpr (b : Bool) : dataProtectionRegime .airCarrier b = .gdpr := rfl

/-- Art. 13(8): the PIU communicates a breach to the data subject and the supervisory authority
    where it is likely to result in a high risk (reusing the GDPR risk levels) or to affect the
    privacy of the data subject adversely. -/
def breachCommunicated (r : EuLaw.GDPR.Breach.RiskLevel) (adverseToPrivacy : Bool) : Bool :=
  r == .highRisk || adverseToPrivacy

end EuLaw.CriminalProcedure.PNR
