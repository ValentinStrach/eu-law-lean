import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Digital.OpenInternet

/-!
# Regulation (EU) 2024/1309 on measures to reduce the cost of deploying gigabit electronic communications networks (Gigabit Infrastructure Act)

Source: Regulation (EU) 2024/1309 of the European Parliament and of the Council of 29 April 2024,
amending Regulation (EU) 2015/2120 and repealing Directive 2014/61/EU, OJ L, 2024/1309,
8.5.2024, ELI <http://data.europa.eu/eli/reg/2024/1309/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32024R1309>.

## Version used and amendments checked

Version used: the consolidated text `02024R1309-20240508` retrieved from CELLAR on
11 December 2026. CELLAR records no amending act. The consolidated text incorporates one
corrigendum (C1, OJ L, 24.5.2024), which concerns the date in Art. 18(1): the repeal of
Directive 2014/61/EU takes effect on 12 November 2025. CELLAR links no judgment of the Court of
Justice to the Regulation; none is cited. Pending proposals were not checked against their text;
none is modelled. The BEREC guidelines (Arts. 5(6), 11(6)), the Commission guidance (Art. 3(13))
and the implementing acts under Art. 5a of Regulation 2015/2120 were not read.

## Relation to other modules

* `EuLaw.Time.Reg1182_71.periodEnd` computes the periods in months (Arts. 3(7), 4(5), 7(5),
  7(6), 8(3), 13(1), 13(2)); `EuLaw.Institutions.AccessToDocuments.addWorkingDays` computes
  the periods in working days (Arts. 4(1), 4(3), 6(1), 7(4), 7(5)).
* `EuLaw.Institutions.OfficialJournal.entryIntoForce` gives the entry into force (Art. 19(1)).
* `EuLaw.Digital.OpenInternet` (Regulation 2015/2120) already models the amendments made by
  Art. 17 (points (5) to (7) of Art. 2, Art. 5a(7) to (11), Art. 5b and the new expiry date of
  Art. 10(5)); this module only states the link (`art17_*`).

## Corrections to the brief

* Tacit approval is in Art. 8(1), not Art. 7, and it does NOT apply to rights of way
  (Art. 8(1), second subparagraph). Member States may derogate from it where compensation or
  referral to a court or supervising authority is available (Art. 8(2)); a meeting must then be
  convened no later than two months after the request (Art. 8(3)).
* Art. 9 is about exemptions from permit-granting; in-building infrastructure is Art. 10 (new and
  renovated buildings, fibre-ready label in Art. 10(6), voluntary and only where the Member State
  introduced such a label) and Art. 11 (access to in-building infrastructure).
* Dispute settlement is Art. 13 (bodies in Art. 14). The binding decision is due within four
  months only for access disputes (Art. 13(1)(a)); disputes on information, coordination and
  in-building access (points (b) to (d)) are decided within one month (Art. 13(2)).
* Art. 17 contains no date of 31 December 2028. It moves the expiry of Art. 5a of
  Regulation 2015/2120 (the intra-EU communications caps) to 30 June 2032, imposes equal retail
  prices for domestic and intra-EU communications from 1 January 2029 (provided the technical
  rules on safeguards are adopted; implementing act by 30 June 2028) and allows it voluntarily
  from 1 January 2025. 31 December 2028 is only the last day before that obligation.
* Art. 7(5): four months for permits other than rights of way, from receipt of the complete
  application; extensions are the shortest possible and do not exceed four months (save other
  procedural deadlines). Art. 7(6): rights of way within four months or the national deadline,
  whichever is shorter, except expropriation.
* Application is staggered (Art. 19(3)) and so is the repeal (Art. 18(2)).

## Checked figures and rules

* Art. 1(1) aim; Art. 1(2): Directives 2002/77/EC, (EU) 2018/1972 and (EU) 2022/2555 prevail
  in case of conflict; Art. 1(3) minimum harmonisation; Art. 1(4): no stricter national
  measures for Art. 3(5) first subparagraph points (a) to (e) (not (f)), Art. 3(7) and (10),
  Art. 4(7), Art. 5(2) second subparagraph, Art. 5(5), Art. 6(2), Art. 10(7) and (8): nine
  items.
* Art. 2(1): network operator, (a) electronic communications operator or (b) undertaking
  providing physical infrastructure for (i) gas, electricity (including public lighting),
  heating, water (including wastewater, sewage, drainage) or (ii) transport services.
  Art. 2(2): body governed by public law, three cumulative characteristics, (c) financed for
  the most part, management supervision, or more than half of the board appointed.
  Art. 2(4): physical infrastructure; cables including dark fibre and elements of drinking
  water networks are excluded; point (b) covers non-network buildings and assets owned or
  controlled by public sector bodies.
* Art. 3(1): written request of an operator; fair and reasonable terms, plus non-discriminatory
  for public sector bodies; elements and a time frame specified. Art. 3(3): private commercial
  buildings (Member State option) only if (a) rural or remote, (b) no VHCN of the same type and
  no plan, (c) no suitable infrastructure of network operators or public sector bodies.
  Art. 3(4): pricing factors (a) to (f). Art. 3(5): six refusal grounds (a) to (f). Art. 3(6):
  refusal for active wholesale alternatives only in Member States applying it on 11 May 2024,
  with conditions (a) and (b). Art. 3(7): written specific and detailed reasons no later than
  one month from receipt of the complete request; no reasons for national critical
  infrastructure. Art. 3(9): infrastructure under regulated or State aid access obligations is
  outside paragraphs 1, 4 and 5; Art. 3(10): categories exempted by public sector bodies.
* Art. 4(1): minimum information (a) location and route, (b) type and current use, (c) contact
  point; no later than 10 working days after the request, extendable once by five working days;
  limitation grounds. Art. 4(3): missing information within 10 working days of a request of
  the competent authority. Art. 4(4): municipalities with fewer than 3 500 inhabitants, at most
  twelve months. Art. 4(5): on-site surveys within one month of receipt. Art. 4(7): three
  exceptions.
* Art. 5(2): publicly financed civil works (fully or partially); conditions (a) no unrecoverable
  additional costs, (b) initiator keeps control, (c) request as soon as possible and at least one
  month before the final project goes to the permit authorities. Art. 5(3): Member State option
  for public wholesale-only rural networks. Art. 5(4): unreasonable request where the area was
  subject to a mapping (i), an invitation (ii) or a State aid consultation (iii) and the
  requester did not express its intention; then capacity for future needs must be deployed.
  Art. 5(5): limited-scope and critical infrastructure exemptions. Art. 5(6): BEREC guidelines by
  12 November 2025.
* Art. 6(1): five items (a) to (e); published for works envisaged in the following six months
  and, where a permit is envisaged, not later than two months before the first permit
  application; access within 10 working days, extendable once by five.
* Art. 7(4): rejection within 15 working days of receipt if the applicant did not publish the
  Art. 6(1) information. Art. 7(5): completeness within 20 working days; decision within four
  months of receipt of the complete application; extensions published in advance, at most four
  months, not to obtain information not requested. Art. 7(6): rights of way within four months or
  the national deadline, whichever is shorter, except expropriation. Art. 7(9): permits other
  than rights of way cost no more than administrative costs.
* Art. 8(1) to (3): see the corrections above.
* Art. 9(1): no permit for (a) limited repair and maintenance, (b) limited technical upgrades,
  (c) small-scale works for VHCNs, unless other Union acts require one; Art. 9(3): permits may be
  required for protected infrastructure or for security, defence, safety, environmental or public
  health reasons, or critical infrastructure.
* Art. 10(1), (2): new buildings and major renovations with building permit applications
  submitted after 12 February 2026: fibre-ready in-building infrastructure and fibre wiring;
  multi-dwelling buildings also an access point. Art. 10(3): Directive 2010/31/EU major
  renovations, if not disproportionately costly and technically feasible; multi-dwelling
  buildings undergoing such renovations also an access point. Art. 10(4): standards
  by 12 November 2025 with seven elements (a) to (g). Art. 10(6): voluntary fibre-ready label.
  Art. 10(7), (8): categories exempted.
* Art. 11(1) to (4): roll-out to the access point; access to in-building infrastructure if
  duplication is technically impossible or economically inefficient; fair, reasonable and
  non-discriminatory terms; termination at the premises when no fibre-ready infrastructure.
* Art. 12: digital tools of single information points, national entry point (Booleans).
* Art. 13(1): four kinds of disputes, (a), (c) and (d) after one month without agreement;
  Art. 13(2): four months for (a), one month for (b) to (d), extendable only in duly justified
  exceptional circumstances; Art. 13(3): the decision may set terms and price for (a), (c), (d).
* Art. 14(2): legal distinctness and functional independence of the dispute settlement body.
  Art. 15: penalties appropriate, effective, proportionate and dissuasive.
* Art. 16: Commission report by 12 May 2028; indicators by 12 November 2025.
* Art. 17: see `EuLaw.Digital.OpenInternet`; applies from 15 May 2024 (Art. 19(3)(b)).
* Art. 18(1): repeal from 12 November 2025; Art. 18(2)(a): Directive Arts. 4(2), 4(3), 4(4)
  first sentence, 6(1), (2), (3), (5), 7(1), (2) until 12 May 2026; Art. 18(2)(b): Directive
  Art. 8(1) to (4) until 12 February 2026.
* Art. 19(1): entry into force on the third day following publication (11 May 2024); Art. 19(2):
  application from 12 November 2025; Art. 19(3): (a) Arts. 5(6), 11(6) from 11 May 2024,
  (b) Art. 17 from 15 May 2024, (c) Art. 10(1) to (3) from 12 February 2026, (d) Arts. 4(3),
  6(1), 7(2), 7(3), 12(1) to (3) from 12 May 2026.

## Assumptions

* Working days are days other than Saturdays, Sundays and the public holidays `hol`
  (Reg 1182/71 Art. 2(2)); the day of receipt does not count (Art. 3(1)).
* Art. 18(2): "remain in force until" date X means up to and including the day before X, so
  that the Directive provision and the replacing provision of the Regulation (applying from X
  under Art. 19(3)) never overlap and leave no gap (`handover_seamless`).
* Art. 10(1), (2): "after 12 February 2026" is strict: an application filed on that day is
  outside. Art. 10(3) says "By 12 February 2026" but applies from that date (Art. 19(3)(c)); it is
  read as applying to Directive 2010/31/EU major renovations from 12 February 2026, and that
  notion is kept separate from "major renovation works" of Art. 2(9).
* Art. 4(4): the start of the twelve months is not stated; only the length is checked. "Fewer than
  3 500" is strict.
* Arts. 5(2)(c), 6(1): "at least one (two) month(s) before" date X is met when adding one (two)
  calendar months to the request or publication date does not pass X.
* Art. 7(5): an extension of `e` months makes the period one of `4 + e` months from receipt of the
  complete application. The national deadline of Art. 7(6) is a period from the same day; the
  extension of the Art. 7(6) deadline is not modelled.
* Art. 8(1): "deemed to be granted upon expiry of that deadline" means from the day after the
  last day of the period; a decision notified after that day does not undo the tacit grant.
* Art. 13(1)(a), (c), (d): "not reached within one month" allows referral from the day after the
  end of the month; Art. 13(2) periods run from receipt of the dispute settlement request.
* Art. 10(3), second sentence: the access point duty for multi-dwelling buildings is read without
  the cost and feasibility proviso of the first sentence (it is a separate sentence), but subject
  to the exempt categories of Art. 10(7) and (8).
* Art. 3(4)(e) and (f) are read as relevant only to access to infrastructure of operators of
  electronic communications networks ((f) speaks of "the operators' need for a fair return").
* Art. 9(1) is applied to works of kinds (a) to (c) directly; the identification of types by
  the Member State (Art. 9(2)) is not an input.
* `outcome` (Art. 8(1)) takes the extension in months as given; whether it is lawful is checked
  separately by `Extension.lawful` (Art. 7(5)).
* Art. 18(2) keeps the listed Directive provisions in force until the replacing provisions of
  Arts. 4(3), 6(1), 7(2), 7(3) and 10(1) to (3) apply (Art. 19(3)(c), (d)); `handover_seamless`
  is stated for those. The text also keeps Directive Arts. 6(5) and 8(3), (4) in force while
  their counterparts in the correlation table (Arts. 6(2), 10(6) to (8)) already apply from
  12 November 2025: the two overlap for a few months (see the tests).
* Qualitative duties (reasonableness, fair terms, independence, adequacy of resources) are
  Boolean inputs.

Not modelled: Art. 1(3) and 1(5); Art. 2 points (3) and (5) to (12); Art. 3(2) (negotiation on
land, information of the regulatory authority), 3(8), 3(11) to 3(13); Art. 4(2), 4(8); Art. 5(1);
Art. 6(2); Art. 7(1) to (3), 7(7), 7(8), 7(10) to (12); Art. 9(2), 9(4); Art. 10(5); Art. 11(1),
11(5); Art. 13(1) second subparagraph, 13(4), 13(5); Art. 14 except paragraph 2; the correlation
table of the Annex.
-/

namespace EuLaw.Digital.GigabitInfrastructure

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions
open EuLaw.Institutions.AccessToDocuments (addWorkingDays addWorkingDays_add addWorkingDays_mono)

/-! ## Timeline (Arts. 16, 18, 19) -/

/-- Art. 19(1): publication in the Official Journal, OJ L, 2024/1309, 8.5.2024. -/
def published : Date := ⟨2024, 5, 8⟩

/-- Art. 19(1): entry into force on the third day following publication. -/
def entryIntoForce : Date :=
  OfficialJournal.entryIntoForce published (some (.nthDayFollowing 3))

/-- Art. 19(1): the Regulation entered into force on 11 May 2024. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2024, 5, 11⟩ := by decide

/-- Art. 19(2): general date of application. -/
def generalApplication : Date := ⟨2025, 11, 12⟩

/-- Art. 19(2) and (3): date from which paragraph `para` of Art. `art` applies (paragraph 0
    for a whole article). Art. 19(3)(a): Arts. 5(6) and 11(6) from 11 May 2024; (b) Art. 17
    from 15 May 2024; (c) Art. 10(1) to (3) from 12 February 2026; (d) Arts. 4(3), 6(1), 7(2),
    7(3) and 12(1) to (3) from 12 May 2026; otherwise 12 November 2025. -/
def appliesFrom : Nat → Nat → Date
  | 5, 6 | 11, 6 => ⟨2024, 5, 11⟩
  | 17, _ => ⟨2024, 5, 15⟩
  | 10, 1 | 10, 2 | 10, 3 => ⟨2026, 2, 12⟩
  | 4, 3 | 6, 1 | 7, 2 | 7, 3 | 12, 1 | 12, 2 | 12, 3 => ⟨2026, 5, 12⟩
  | _, _ => generalApplication

/-- Art. 19: whether paragraph `para` of Art. `art` applies on `d`. -/
def applies (art para : Nat) (d : Date) : Bool :=
  decide ((appliesFrom art para).toDays ≤ d.toDays)

/-- Art. 19(3)(a): the early provisions apply from the entry into force. -/
theorem early_from_entryIntoForce : appliesFrom 5 6 = entryIntoForce ∧
    appliesFrom 11 6 = entryIntoForce := by decide

/-- Art. 19: no provision applies before the entry into force, and the latest deferred date is
    12 May 2026. -/
theorem appliesFrom_bounds (a p : Nat) :
    entryIntoForce.toDays ≤ (appliesFrom a p).toDays ∧
      (appliesFrom a p).toDays ≤ (⟨2026, 5, 12⟩ : Date).toDays := by
  unfold appliesFrom
  split <;> decide

/-- Art. 5(6), 11(6), 10(4) and 16(2): BEREC guidelines, national standards for in-building
    infrastructure and monitoring indicators are due by 12 November 2025. -/
def guidelinesDue : Date := ⟨2025, 11, 12⟩

/-- Art. 16(1): the Commission report is due by 12 May 2028. -/
def reportDue : Date := ⟨2028, 5, 12⟩

/-- Art. 3(6), last subparagraph: the reference date for the national active-access refusal
    ground (the entry into force). -/
def art3_6ReferenceDate : Date := ⟨2024, 5, 11⟩

/-- Art. 18(1) and (2): groups of provisions of Directive 2014/61/EU that the Regulation
    repeals. -/
inductive DirProvision where
  /-- Art. 18(2)(a): Directive Arts. 4(2), 4(3) and 4(4), first sentence (transparency). -/
  | transparency
  /-- Art. 18(2)(a): Directive Art. 6(1), (2), (3) and (5) (planned civil works). -/
  | plannedWorks
  /-- Art. 18(2)(a): Directive Art. 7(1) and (2) (permit information and applications). -/
  | permitInformation
  /-- Art. 18(2)(b): Directive Art. 8(1) to (4) (in-building infrastructure). -/
  | inBuilding
  /-- Art. 18(1): every other provision of the Directive. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 18(1), as corrected (C1), and Art. 18(2): first day on which the Directive provision no
    longer applies. -/
def DirProvision.repealedFrom : DirProvision → Date
  | .transparency | .plannedWorks | .permitInformation => ⟨2026, 5, 12⟩
  | .inBuilding => ⟨2026, 2, 12⟩
  | .other => ⟨2025, 11, 12⟩

/-- Art. 18(2), read with Art. 19(3)(c) and (d): the provision of the Regulation that takes
    over (article, paragraph). -/
def DirProvision.successor : DirProvision → Nat × Nat
  | .transparency => (4, 3)
  | .plannedWorks => (6, 1)
  | .permitInformation => (7, 2)
  | .inBuilding => (10, 1)
  | .other => (1, 1)

/-- Art. 18: whether the Directive provision is still in force on `d` (for `d` after the
    entry into force of the Regulation). -/
def directiveInForce (p : DirProvision) (d : Date) : Bool :=
  decide (d.toDays < p.repealedFrom.toDays)

/-- Art. 18(2) and 19(3): each surviving Directive provision lapses exactly when its successor
    starts to apply. -/
theorem repealedFrom_eq_successor (p : DirProvision) :
    p.repealedFrom = appliesFrom p.successor.1 p.successor.2 := by
  cases p <;> rfl

/-- Helper for Art. 18: `a < b` is the negation of `b ≤ a`. -/
theorem decide_lt_eq_not (a b : Nat) : decide (a < b) = !decide (b ≤ a) := by
  by_cases h : a < b
  · have : ¬ b ≤ a := by omega
    simp [h, this]
  · have : b ≤ a := by omega
    simp [h, this]

/-- Art. 18(2) and 19(3): no gap and no overlap between each surviving Directive provision and
    the deferred provision of the Regulation that replaces it (`DirProvision.successor`). -/
theorem handover_seamless (p : DirProvision) (d : Date) :
    directiveInForce p d = !applies p.successor.1 p.successor.2 d := by
  unfold directiveInForce applies
  rw [← repealedFrom_eq_successor, decide_lt_eq_not]

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1(2): acts that prevail over this Regulation in case of conflict. -/
inductive PrevailingAct where
  /-- Directive 2002/77/EC (competition in electronic communications markets). -/
  | dir2002_77
  /-- Directive (EU) 2018/1972 (European Electronic Communications Code). -/
  | dir2018_1972
  /-- Directive (EU) 2022/2555 (NIS 2). -/
  | dir2022_2555
  deriving DecidableEq, Repr

/-- Art. 1(2): the three Directives that prevail. -/
def prevailingActs : List PrevailingAct := [.dir2002_77, .dir2018_1972, .dir2022_2555]

/-- Art. 1(4): provisions for which Member States may not maintain or introduce stricter or more
    detailed measures (maximum harmonisation). -/
inductive MaxHarmonised where
  /-- Art. 3(5), first subparagraph, points (a) to (e). -/
  | art3_5_aToE
  /-- Art. 3(7). -/
  | art3_7
  /-- Art. 3(10). -/
  | art3_10
  /-- Art. 4(7). -/
  | art4_7
  /-- Art. 5(2), second subparagraph. -/
  | art5_2_second
  /-- Art. 5(5). -/
  | art5_5
  /-- Art. 6(2). -/
  | art6_2
  /-- Art. 10(7). -/
  | art10_7
  /-- Art. 10(8). -/
  | art10_8
  deriving DecidableEq, Repr

/-- Art. 1(4): the full list. -/
def maxHarmonisedList : List MaxHarmonised :=
  [.art3_5_aToE, .art3_7, .art3_10, .art4_7, .art5_2_second, .art5_5, .art6_2, .art10_7,
   .art10_8]

/-- Art. 1(4): nine items. -/
theorem maxHarmonisedList_length : maxHarmonisedList.length = 9 := rfl

/-- Art. 1(4): the list is complete. -/
theorem maxHarmonised_complete (m : MaxHarmonised) : m ∈ maxHarmonisedList := by
  cases m <;> decide

/-- Art. 2(1)(b)(i): utility services of a network operator. -/
inductive UtilityService where
  /-- Gas. -/
  | gas
  /-- Electricity, including public lighting. -/
  | electricity
  /-- Heating. -/
  | heating
  /-- Water, including disposal or treatment of wastewater and sewage, and drainage. -/
  | water
  deriving DecidableEq, Repr

/-- Art. 2(1): activities of an undertaking relevant to the notion of network operator. -/
inductive Activity where
  /-- Art. 2(1)(a): operator within Art. 2, point (29), of Directive (EU) 2018/1972. -/
  | electronicCommunications
  /-- Art. 2(1)(b)(i): physical infrastructure for production, transport or distribution of a
      utility service. -/
  | utility (s : UtilityService)
  /-- Art. 2(1)(b)(ii): physical infrastructure for transport services (railways, roads,
      tunnels, ports, airports). -/
  | transport
  /-- Any other activity. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): whether an undertaking carrying out the activity is a network operator. -/
def Activity.isNetworkOperator : Activity → Bool
  | .other => false
  | _ => true

/-- Art. 2(2): characteristics of a body. -/
structure Body where
  /-- Art. 2(2)(a): established for needs in the general interest, not industrial or
      commercial. -/
  generalInterest : Bool
  /-- Art. 2(2)(b): legal personality. -/
  legalPersonality : Bool
  /-- Art. 2(2)(c): financed in full or for the most part by public authorities or bodies. -/
  mostlyPublicFinanced : Bool
  /-- Art. 2(2)(c): management supervision by those authorities or bodies. -/
  publicSupervision : Bool
  /-- Art. 2(2)(c): members of the administrative, managerial or supervisory board. -/
  boardSize : Nat
  /-- Art. 2(2)(c): board members appointed by public authorities or bodies. -/
  publicAppointees : Nat
  deriving DecidableEq, Repr

/-- Art. 2(2): body governed by public law; point (c) needs one of three links, the board link
    requiring more than half of the members. -/
def Body.governedByPublicLaw (b : Body) : Bool :=
  b.generalInterest && b.legalPersonality &&
    (b.mostlyPublicFinanced || b.publicSupervision || decide (b.boardSize < 2 * b.publicAppointees))

/-- Art. 2(2)(c): exactly half of the board is not enough. -/
theorem half_board_not_enough (b : Body) (h1 : b.mostlyPublicFinanced = false)
    (h2 : b.publicSupervision = false) (h3 : b.boardSize = 2 * b.publicAppointees) :
    b.governedByPublicLaw = false := by
  simp [Body.governedByPublicLaw, h1, h2, h3]

/-- Art. 2(4): kinds of asset. -/
inductive AssetKind where
  /-- Passive network element hosting other elements (pipes, masts, ducts, inspection chambers,
      manholes, cabinets, antenna installations, towers, poles). -/
  | passiveElement
  /-- Buildings, including rooftops, parts of facades and entries. -/
  | building
  /-- Other assets, including street furniture, stops and stations. -/
  | otherAsset
  /-- Cables, including dark fibre (excluded). -/
  | cable
  /-- Active element of a network. -/
  | activeElement
  deriving DecidableEq, Repr

/-- Art. 2(4): an asset. -/
structure Asset where
  /-- Kind of asset. -/
  kind : AssetKind
  /-- Art. 2(4)(a): element of a network. -/
  partOfNetwork : Bool
  /-- Art. 2(4)(b): owned or controlled by public sector bodies. -/
  publicSector : Bool
  /-- Art. 2(4), last sentence: element of a network for water intended for human consumption
      (Directive (EU) 2020/2184). -/
  drinkingWater : Bool
  deriving DecidableEq, Repr

/-- Art. 2(4): physical infrastructure. Point (a): network elements hosting others; point (b):
    non-network buildings and assets owned or controlled by public sector bodies. Cables, dark
    fibre, active elements and drinking water network elements are excluded. -/
def Asset.isPhysicalInfrastructure (a : Asset) : Bool :=
  !a.drinkingWater &&
    match a.kind with
    | .cable | .activeElement => false
    | .passiveElement => a.partOfNetwork
    | .building | .otherAsset => a.partOfNetwork || a.publicSector

/-- Art. 2(4): dark fibre is never physical infrastructure. -/
theorem cable_excluded (a : Asset) (h : a.kind = .cable) : a.isPhysicalInfrastructure = false := by
  simp [Asset.isPhysicalInfrastructure, h]

/-! ## Access to existing physical infrastructure (Art. 3) -/

/-- Art. 3(1): who owns or controls the infrastructure. -/
inductive Holder where
  /-- A network operator (Art. 2(1)). -/
  | networkOperator
  /-- A public sector body (Art. 2(3)). -/
  | publicSectorBody
  /-- Any other owner (Art. 3(3) for private commercial buildings). -/
  | privateOwner
  deriving DecidableEq, Repr

/-- Art. 3(1): terms under which access must be granted. -/
inductive Term where
  /-- Fair. -/
  | fair
  /-- Reasonable. -/
  | reasonable
  /-- Non-discriminatory (public sector bodies only). -/
  | nonDiscriminatory
  deriving DecidableEq, Repr

/-- Art. 3(1): required terms, including price; public sector bodies also non-discriminatory. -/
def requiredTerms : Holder → List Term
  | .publicSectorBody => [.fair, .reasonable, .nonDiscriminatory]
  | _ => [.fair, .reasonable]

/-- Art. 3(1): an access request. -/
structure AccessRequest where
  /-- Made by an operator. -/
  byOperator : Bool
  /-- In writing. -/
  written : Bool
  /-- Specifies the elements of the physical infrastructure. -/
  specifiesElements : Bool
  /-- Specifies a time frame. -/
  specifiesTimeFrame : Bool
  /-- With a view to deploying elements of VHCNs or associated facilities. -/
  forVHCN : Bool
  /-- Reasonable. -/
  reasonable : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1): the request meets the formal and substantive requirements. -/
def AccessRequest.valid (r : AccessRequest) : Bool :=
  r.byOperator && r.written && r.specifiesElements && r.specifiesTimeFrame && r.forVHCN &&
    r.reasonable

/-- Art. 3(1), (9), (10): the infrastructure concerned. -/
structure Infrastructure where
  /-- Who owns or controls it. -/
  holder : Holder
  /-- Art. 3(9): already subject to access obligations under Directive (EU) 2018/1972 or Union
      State aid rules. -/
  regulatedAccess : Bool
  /-- Art. 3(10): category exempted by a public sector body (architectural, historical,
      religious, environmental value, public security, defence, safety, health). -/
  exemptedCategory : Bool
  /-- Art. 3(7): national critical infrastructure as defined in national law. -/
  nationalCritical : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1), (9), (10): whether the access duty of paragraphs 1, 4 and 5 applies. -/
def accessDutyApplies (i : Infrastructure) : Bool :=
  i.holder != .privateOwner && !i.regulatedAccess &&
    !(i.holder == .publicSectorBody && i.exemptedCategory)

/-- Art. 3(10): only public sector bodies may exempt categories; a network operator's
    infrastructure stays subject to the duty. -/
theorem exemption_only_public (i : Infrastructure) (h1 : i.holder = .networkOperator)
    (h2 : i.regulatedAccess = false) : accessDutyApplies i = true := by
  simp [accessDutyApplies, h1, h2]

/-- Art. 3(3): the Member State option for private commercial buildings. -/
structure PrivateBuildingCase where
  /-- Member State made use of the option. -/
  optionExercised : Bool
  /-- Art. 3(3)(a): rural or remote area as defined by the Member State. -/
  ruralOrRemote : Bool
  /-- Art. 3(3)(b): a VHCN of the same type (fixed or mobile) is available or planned. -/
  sameTypeVHCN : Bool
  /-- Art. 3(3)(c): suitable infrastructure of network operators or public sector bodies. -/
  suitableInfrastructure : Bool
  /-- Art. 3(3), second subparagraph: exempt category (security, defence, safety, health). -/
  exemptCategory : Bool
  /-- The building is owned or controlled by a network operator. -/
  ownedByNetworkOperator : Bool
  deriving DecidableEq, Repr

/-- Art. 3(3): owners of private commercial buildings must meet reasonable requests only if the
    Member State exercised the option and conditions (a) to (c) are all met. -/
def privateBuildingDuty (c : PrivateBuildingCase) : Bool :=
  c.optionExercised && !c.ownedByNetworkOperator && c.ruralOrRemote && !c.sameTypeVHCN &&
    !c.suitableInfrastructure && !c.exemptCategory

/-- Art. 3(4): factors for fair and reasonable terms, including prices. -/
inductive PricingFactor where
  /-- (a) existing contracts and commercial terms. -/
  | existingContracts
  /-- (b) fair opportunity to recover costs. -/
  | costRecovery
  /-- (c) additional maintenance and adaptation costs. -/
  | maintenanceCosts
  /-- (d) impact on the access provider's business plan. -/
  | businessPlan
  /-- (e) for operators' infrastructure: guidance under paragraph 13, points (i) to (vi). -/
  | operatorGuidance
  /-- (f) different business models of operators, in particular wholesale tower companies. -/
  | businessModels
  deriving DecidableEq, Repr

/-- Art. 3(4): factors to take into account "where relevant"; points (e) and (f) concern only
    access to infrastructure of (electronic communications) operators. -/
def pricingFactors (operatorInfrastructure : Bool) : List PricingFactor :=
  [.existingContracts, .costRecovery, .maintenanceCosts, .businessPlan] ++
    (if operatorInfrastructure then [.operatorGuidance, .businessModels] else [])

/-- Art. 3(5) and (6): grounds for refusing access. -/
inductive RefusalGround where
  /-- Art. 3(5)(a): not technically suitable. -/
  | notSuitable
  /-- Art. 3(5)(b): lack of space, including demonstrated future needs. -/
  | lackOfSpace
  /-- Art. 3(5)(c): safety, national security and public health. -/
  | safetySecurityHealth
  /-- Art. 3(5)(d): integrity and security of any network. -/
  | networkIntegrity
  /-- Art. 3(5)(e): risk of serious interference with other services. -/
  | interference
  /-- Art. 3(5)(f): viable alternative passive wholesale physical access. -/
  | passiveWholesale
  /-- Art. 3(6): viable alternative open wholesale active access (national option). -/
  | activeWholesale
  deriving DecidableEq, Repr

/-- Art. 1(4): the ground is in Art. 3(5), points (a) to (e), where national gold-plating is
    excluded. -/
def RefusalGround.maxHarmonised : RefusalGround → Bool
  | .passiveWholesale | .activeWholesale => false
  | _ => true

/-- Art. 3(6): conditions of the national active-access refusal ground. -/
structure ActiveAccessOption where
  /-- The Member State provides for the ground. -/
  provided : Bool
  /-- Last subparagraph: such or an equivalent refusal possibility applied on 11 May 2024. -/
  appliedOnReferenceDate : Bool
  /-- (a) offered under fair and reasonable terms, including price. -/
  fairTerms : Bool
  /-- (b) same coverage area and no other fibre network serving it. -/
  sameAreaNoOtherFibre : Bool
  deriving DecidableEq, Repr

/-- Art. 3(5) and (6): whether a ground may be relied on. -/
def groundAvailable (opt : ActiveAccessOption) : RefusalGround → Bool
  | .activeWholesale =>
    opt.provided && opt.appliedOnReferenceDate && opt.fairTerms && opt.sameAreaNoOtherFibre
  | _ => true

/-- Art. 3(6), last subparagraph: without a refusal possibility applied on 11 May 2024 the
    active-access ground is unavailable. -/
theorem activeWholesale_needs_legacy (opt : ActiveAccessOption)
    (h : opt.appliedOnReferenceDate = false) : groundAvailable opt .activeWholesale = false := by
  simp [groundAvailable, h]

/-- Art. 3(7): last day for communicating the reasons for a refusal (one month from receipt of
    the complete request, Reg 1182/71). -/
def refusalDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 3(5) to (7): a refusal. -/
structure Refusal where
  /-- Grounds relied on. -/
  grounds : List RefusalGround
  /-- Communicated in writing. -/
  written : Bool
  /-- Specific and detailed reasons given. -/
  detailedReasons : Bool
  /-- Date of communication to the access seeker. -/
  communicatedOn : Date
  deriving DecidableEq, Repr

/-- Art. 3(5) to (7): the refusal is lawful (ground available, in writing, within one month,
    reasons unless national critical infrastructure). -/
def refusalLawful (hol : List Date) (opt : ActiveAccessOption) (i : Infrastructure)
    (receipt : Date) (r : Refusal) : Bool :=
  !r.grounds.isEmpty && r.grounds.all (groundAvailable opt) && r.written &&
    decide (r.communicatedOn.toDays ≤ refusalDeadline hol receipt) &&
    (r.detailedReasons || i.nationalCritical)

/-- Art. 3(7): a lawful refusal is communicated within the month. -/
theorem refusalLawful_inTime {hol opt i receipt r} (h : refusalLawful hol opt i receipt r = true) :
    r.communicatedOn.toDays ≤ refusalDeadline hol receipt := by
  unfold refusalLawful at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- Art. 3(5): a refusal without any ground is unlawful. -/
theorem refusal_needs_ground (hol : List Date) (opt : ActiveAccessOption) (i : Infrastructure)
    (receipt : Date) (r : Refusal) (h : r.grounds = []) :
    refusalLawful hol opt i receipt r = false := by
  simp [refusalLawful, h]

/-- Art. 3(7): a later receipt never brings the deadline forward. -/
theorem refusalDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : refusalDeadline hol a ≤ refusalDeadline hol b :=
  periodEnd_mono ha hb h hol _

/-! ## Transparency (Arts. 4 and 6) -/

/-- Art. 4(1), first subparagraph: minimum information on existing infrastructure. -/
inductive MinInfo where
  /-- (a) georeferenced location and route. -/
  | locationAndRoute
  /-- (b) type and current use. -/
  | typeAndUse
  /-- (c) a contact point. -/
  | contactPoint
  deriving DecidableEq, Repr

/-- Art. 4(1): the three items. -/
def minInfo : List MinInfo := [.locationAndRoute, .typeAndUse, .contactPoint]

/-- Arts. 4(1), 4(3) and 6(1): last day for making information available, 10 working days
    after the request, or 15 if extended once by five working days. -/
def infoDeadline (hol : List Date) (request : Date) (extended : Bool) : Nat :=
  addWorkingDays hol request.toDays (if extended then 10 + 5 else 10)

/-- Arts. 4(1) and 6(1): the extension adds exactly five working days to the normal deadline. -/
theorem infoDeadline_extension (hol : List Date) (request : Date) :
    infoDeadline hol request true = addWorkingDays hol (infoDeadline hol request false) 5 := by
  show addWorkingDays hol request.toDays (10 + 5) =
    addWorkingDays hol (addWorkingDays hol request.toDays 10) 5
  exact addWorkingDays_add hol _ 10 5

/-- Arts. 4(1) and 6(1): the extension never shortens the deadline. -/
theorem infoDeadline_le_extended (hol : List Date) (request : Date) :
    infoDeadline hol request false ≤ infoDeadline hol request true := by
  simp only [infoDeadline]
  exact addWorkingDays_mono hol _ (by decide)

/-- Art. 4(1), fourth subparagraph, and Art. 6(1), third subparagraph: grounds for limiting or
    refusing access to minimum information. -/
inductive InfoLimitGround where
  /-- Security of certain public buildings (Art. 4(1) only). -/
  | publicBuildingSecurity
  /-- Security and integrity of networks. -/
  | networkSecurity
  /-- National security. -/
  | nationalSecurity
  /-- Security of (national) critical infrastructure. -/
  | criticalInfrastructure
  /-- Public health or safety. -/
  | healthOrSafety
  /-- Confidentiality or operating and business secrets. -/
  | confidentiality
  deriving DecidableEq, Repr

/-- Art. 4(1) and Art. 6(1): whether the ground is available; Art. 6(1) does not list the
    security of public buildings. -/
def infoLimitAvailable (plannedWorks : Bool) : InfoLimitGround → Bool
  | .publicBuildingSecurity => !plannedWorks
  | _ => true

/-- Art. 4(4): transitional exemption for small municipalities: fewer than 3 500 inhabitants and
    no longer than twelve months. -/
def smallMunicipalityExemption (inhabitants months : Nat) : Bool :=
  decide (inhabitants < 3500) && decide (months ≤ 12)

/-- Art. 4(5): last day for granting an on-site survey (one month from receipt). -/
def surveyDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 4(7): exceptions to Art. 4(1), (3) and (5). -/
structure TransparencyException where
  /-- (a) not technically suitable for VHCNs. -/
  notSuitable : Bool
  /-- (b) disproportionate, after cost-benefit analysis and consultation. -/
  disproportionate : Bool
  /-- (c) not subject to access obligations under Art. 3(10). -/
  art3_10Exempt : Bool
  /-- Art. 4(6): national critical infrastructure identified by the Member State. -/
  nationalCritical : Bool
  deriving DecidableEq, Repr

/-- Art. 4(6) and (7): whether paragraphs 1, 3 and 5 apply. -/
def transparencyApplies (e : TransparencyException) : Bool :=
  !(e.notSuitable || e.disproportionate || e.art3_10Exempt || e.nationalCritical)

/-- Art. 6(1), first subparagraph: minimum information on planned civil works. -/
inductive PlannedWorksInfo where
  /-- (a) georeferenced location and type of works. -/
  | locationAndType
  /-- (b) elements of physical infrastructure involved. -/
  | elements
  /-- (c) estimated start date and duration. -/
  | startAndDuration
  /-- (d) estimated date of submission of the final project for permits. -/
  | permitSubmission
  /-- (e) a contact point. -/
  | contactPoint
  deriving DecidableEq, Repr

/-- Art. 6(1): the five items. -/
def plannedWorksInfo : List PlannedWorksInfo :=
  [.locationAndType, .elements, .startAndDuration, .permitSubmission, .contactPoint]

/-- Art. 6(1), second subparagraph: publication is due for works envisaged in the following six
    months. -/
def publicationDue (today worksStart : Date) : Bool :=
  decide (worksStart.toDays ≤ (today.addMonths 6).toDays)

/-- Art. 6(1), second subparagraph: where a permit is envisaged, publication not later than two
    months before the first permit application. -/
def publishedInTime (publication : Date) (firstPermitApplication : Option Date) : Bool :=
  match firstPermitApplication with
  | none => true
  | some f => decide ((publication.addMonths 2).toDays ≤ f.toDays)

/-! ## Coordination of civil works (Art. 5) -/

/-- Art. 5(4)(a): procedures to which the area was subject. -/
inductive AreaProcedure where
  /-- (i) geographical survey under Art. 22(1) of Directive (EU) 2018/1972. -/
  | forecast
  /-- (ii) invitation under Art. 22(3) of Directive (EU) 2018/1972. -/
  | invitation
  /-- (iii) public consultation under Union State aid rules. -/
  | stateAidConsultation
  deriving DecidableEq, Repr

/-- Art. 5(2) to (5): a request to coordinate civil works. -/
structure CoordinationRequest where
  /-- The civil works are fully or partially financed by public means. -/
  publiclyFinanced : Bool
  /-- Written and reasonable, with a view to deploying VHCNs. -/
  writtenReasonable : Bool
  /-- Art. 5(2)(a): coordination entails unrecoverable additional costs. -/
  unrecoverableCosts : Bool
  /-- Art. 5(2)(b): the initiator remains in control of the coordination. -/
  initiatorInControl : Bool
  /-- Art. 5(2)(c): submitted as soon as possible. -/
  asSoonAsPossible : Bool
  /-- Date of the request. -/
  submittedOn : Date
  /-- Art. 5(2)(c): date of submission of the final project, where a permit is necessary. -/
  finalProject : Option Date
  /-- Art. 5(4): requester and requested party both provide public electronic communications
      networks. -/
  betweenEcnProviders : Bool
  /-- Art. 5(4)(a): procedures to which the area was subject. -/
  areaProcedures : List AreaProcedure
  /-- Art. 5(4)(b): the requester expressed its intention to deploy in the latest procedure. -/
  intentionExpressed : Bool
  /-- Art. 5(3): the Member State option for public wholesale-only rural networks applies. -/
  publicWholesaleRural : Bool
  /-- Art. 5(5): works exempted (limited scope or national critical infrastructure). -/
  exemptedWorks : Bool
  deriving DecidableEq, Repr

/-- Art. 5(2)(c): at least one month before the final project goes to the permit authorities. -/
def CoordinationRequest.timely (r : CoordinationRequest) : Bool :=
  r.asSoonAsPossible &&
    match r.finalProject with
    | none => true
    | some f => decide ((r.submittedOn.addMonths 1).toDays ≤ f.toDays)

/-- Art. 5(4): the request may be deemed unreasonable. -/
def CoordinationRequest.unreasonableArt5_4 (r : CoordinationRequest) : Bool :=
  r.betweenEcnProviders && !r.areaProcedures.isEmpty && !r.intentionExpressed

/-- Art. 5(2) to (5): the request must be met. -/
def mustCoordinate (r : CoordinationRequest) : Bool :=
  r.publiclyFinanced && r.writtenReasonable && !r.exemptedWorks && !r.unrecoverableCosts &&
    r.initiatorInControl && r.timely && !r.unreasonableArt5_4 && !r.publicWholesaleRural

/-- Art. 5(4), second subparagraph: a refusal under Art. 5(4) triggers the duty to deploy
    infrastructure with capacity for future reasonable third-party needs. -/
def capacityDuty (r : CoordinationRequest) (refused : Bool) : Bool :=
  refused && r.unreasonableArt5_4

/-- Art. 5(2): privately financed works carry no duty to coordinate. -/
theorem private_works_no_duty (r : CoordinationRequest) (h : r.publiclyFinanced = false) :
    mustCoordinate r = false := by
  simp [mustCoordinate, h]

/-- Art. 5(4): a requester that expressed its intention cannot be refused on that basis. -/
theorem intention_protects (r : CoordinationRequest) (h : r.intentionExpressed = true) :
    r.unreasonableArt5_4 = false := by
  simp [CoordinationRequest.unreasonableArt5_4, h]

/-! ## Permits (Arts. 7 to 9) -/

/-- Art. 7(4): last day for rejecting an application of an operator that did not publish the
    Art. 6(1) information (15 working days of receipt). -/
def earlyRejectionDeadline (hol : List Date) (receipt : Date) : Nat :=
  addWorkingDays hol receipt.toDays 15

/-- Art. 7(4): the early rejection is allowed. -/
def earlyRejectionAllowed (hol : List Date) (receipt rejection : Date) (art6Published : Bool) :
    Bool :=
  !art6Published && decide (rejection.toDays ≤ earlyRejectionDeadline hol receipt)

/-- Art. 7(5), second subparagraph: last day for determining completeness (20 working days). -/
def completenessDeadline (hol : List Date) (receipt : Date) : Nat :=
  addWorkingDays hol receipt.toDays 20

/-- Art. 7(4) and (5): the early rejection window ends before the completeness window. -/
theorem earlyRejection_le_completeness (hol : List Date) (receipt : Date) :
    earlyRejectionDeadline hol receipt ≤ completenessDeadline hol receipt :=
  addWorkingDays_mono hol _ (by decide)

/-- Art. 7(5), first and fifth subparagraphs: last day for the decision on a permit other than
    a right of way, four months from receipt of the complete application plus an extension of
    `ext` months. -/
def permitDeadline (hol : List Date) (complete : Date) (ext : Nat) : Nat :=
  periodEnd hol complete (.months (4 + ext))

/-- Art. 7(5), fourth to sixth subparagraphs: an extension is lawful. -/
structure Extension where
  /-- Length in months. -/
  months : Nat
  /-- Grounds set out and published in advance via a single information point. -/
  groundsPublished : Bool
  /-- Exceptional and duly substantiated case. -/
  exceptional : Bool
  /-- Longer extension required by other specific procedural deadlines (appeals). -/
  otherDeadlines : Bool
  /-- Requested to obtain information the authority failed to request. -/
  forUnrequestedInfo : Bool
  deriving DecidableEq, Repr

/-- Art. 7(5): lawfulness of an extension (no more than four months save other deadlines). -/
def Extension.lawful (e : Extension) : Bool :=
  e.months == 0 ||
    (e.groundsPublished && e.exceptional && !e.forUnrequestedInfo &&
      (decide (e.months ≤ 4) || e.otherDeadlines))

/-- Art. 7(5): a lawful extension without other procedural deadlines is at most four months. -/
theorem extension_le_four (e : Extension) (h : e.lawful = true) (h2 : e.otherDeadlines = false) :
    e.months ≤ 4 := by
  simp [Extension.lawful, h2] at h
  omega

/-- Art. 7(6): last day for granting rights of way: four months or the national period,
    whichever is shorter; no deadline in case of expropriation. -/
def rightOfWayDeadline (hol : List Date) (complete : Date) (national : Option Period)
    (expropriation : Bool) : Option Nat :=
  if expropriation then none
  else
    match national with
    | none => some (permitDeadline hol complete 0)
    | some p => some (min (permitDeadline hol complete 0) (periodEnd hol complete p))

/-- Art. 7(6): a national period can shorten, never lengthen, the four months. -/
theorem rightOfWayDeadline_le {hol : List Date} {complete : Date} {national : Option Period}
    {x : Nat} (h : rightOfWayDeadline hol complete national false = some x) :
    x ≤ permitDeadline hol complete 0 := by
  unfold rightOfWayDeadline at h
  cases national with
  | none => simp at h; omega
  | some p => simp at h; omega

/-- Art. 7(9): fees for permits other than rights of way do not exceed administrative costs. -/
def feeLawful (rightOfWay : Bool) (fee adminCost : Nat) : Bool :=
  rightOfWay || decide (fee ≤ adminCost)

/-- Art. 8(1): state of a permit application. -/
inductive PermitOutcome where
  /-- Expressly granted. -/
  | granted
  /-- Expressly refused (Art. 7(5), last subparagraph: duly substantiated). -/
  | refused
  /-- Deemed granted on expiry of the deadline (Art. 8(1)). -/
  | deemedGranted
  /-- No decision yet. -/
  | pending
  deriving DecidableEq, Repr

/-- Art. 7(5) and 8(1): outcome of an express decision taken by `asOf` (`none` if none yet). -/
def decisionOutcome : Option Bool → PermitOutcome
  | some true => .granted
  | some false => .refused
  | none => .pending

/-- Helper for Art. 8(1): an express decision is never a deemed grant. -/
theorem decisionOutcome_ne (o : Option Bool) : decisionOutcome o ≠ .deemedGranted := by
  cases o with
  | none => decide
  | some b => cases b <;> decide

/-- Art. 8: a permit procedure. -/
structure PermitCase where
  /-- The procedure concerns rights of way. -/
  rightOfWay : Bool
  /-- The Member State derogated under Art. 8(2). -/
  derogation : Bool
  /-- Express decision: date and whether granted. -/
  decision : Option (Date × Bool)
  deriving DecidableEq, Repr

/-- Art. 8(1), second subparagraph, and 8(2): tacit approval applies. -/
def PermitCase.tacitApplies (c : PermitCase) : Bool := !c.rightOfWay && !c.derogation

/-- Art. 8(1): outcome on `asOf`. Without a decision on or before the last day of the Art. 7(5)
    period, the permit is deemed granted from the following day, unless the procedure concerns
    rights of way or the Member State derogated. -/
def outcome (hol : List Date) (complete : Date) (ext : Nat) (c : PermitCase) (asOf : Date) :
    PermitOutcome :=
  let dl := permitDeadline hol complete ext
  let inTime : Bool := match c.decision with
    | some (d, _) => decide (d.toDays ≤ dl)
    | none => false
  let decided : Option Bool := match c.decision with
    | some (d, g) => if d.toDays ≤ asOf.toDays then some g else none
    | none => none
  if !inTime && c.tacitApplies && decide (dl < asOf.toDays) then .deemedGranted
  else decisionOutcome decided

/-- Art. 8(1), second subparagraph: rights of way are never deemed granted. -/
theorem rightOfWay_never_deemed (hol : List Date) (complete : Date) (ext : Nat) (c : PermitCase)
    (asOf : Date) (h : c.rightOfWay = true) : outcome hol complete ext c asOf ≠ .deemedGranted := by
  simp only [outcome, PermitCase.tacitApplies, h, Bool.not_true, Bool.false_and,
    Bool.and_false, Bool.false_eq_true, ite_false]
  exact decisionOutcome_ne _

/-- Art. 8(1): silence beyond the deadline yields a deemed grant (non-vacuity). -/
theorem deemed_of_silence (hol : List Date) (complete : Date) (ext : Nat) (c : PermitCase)
    (asOf : Date) (h1 : c.rightOfWay = false) (h2 : c.derogation = false) (h3 : c.decision = none)
    (h4 : permitDeadline hol complete ext < asOf.toDays) :
    outcome hol complete ext c asOf = .deemedGranted := by
  simp [outcome, PermitCase.tacitApplies, h1, h2, h3, h4]

/-- Art. 8(2): a derogation requires compensation (a) or referral to a court or supervising
    authority (b). -/
def derogationLawful (compensation courtReferral : Bool) : Bool := compensation || courtReferral

/-- Art. 8(3): last day for convening the facilitation meeting (two months after the request). -/
def meetingDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 2)

/-- Art. 9(1): categories of civil works exempt from permits. -/
inductive WorksKind where
  /-- (a) repair and maintenance works limited in scope. -/
  | repairMaintenance
  /-- (b) limited technical upgrades with limited impact. -/
  | limitedUpgrade
  /-- (c) small-scale civil works for VHCNs. -/
  | smallScale
  /-- Other civil works. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9: civil works. -/
structure Works where
  /-- Category. -/
  kind : WorksKind
  /-- A permit is required by other Union legal acts. -/
  otherUnionAct : Bool
  /-- Art. 9(3)(a): protected infrastructure (architectural, historical, religious or
      environmental value, or otherwise protected by national law). -/
  protectedSite : Bool
  /-- Art. 9(3)(b): public security, defence, safety, environmental or public health reasons,
      or security of critical infrastructure. -/
  securityReasons : Bool
  /-- The competent authority requires a permit under Art. 9(3). -/
  authorityRequires : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1) and (3): whether a permit-granting procedure applies. -/
def permitNeeded (w : Works) : Bool :=
  w.kind == .other || w.otherUnionAct ||
    (w.authorityRequires && (w.protectedSite || w.securityReasons))

/-- Art. 9(3): an authority cannot require a permit for exempt works without a listed reason. -/
theorem exempt_without_reason (w : Works) (h1 : w.kind ≠ .other) (h2 : w.otherUnionAct = false)
    (h3 : w.protectedSite = false) (h4 : w.securityReasons = false) : permitNeeded w = false := by
  cases hk : w.kind <;> simp_all [permitNeeded]

/-! ## In-building infrastructure (Arts. 10 and 11) -/

/-- Art. 10(1) and (2): cut-off date for building permit applications. -/
def art10Cutoff : Date := ⟨2026, 2, 12⟩

/-- Art. 10(4): elements of national standards or technical specifications. -/
inductive StandardElement where
  /-- (a) building access point and fibre interface specifications. -/
  | accessPoint
  /-- (b) cable specifications. -/
  | cable
  /-- (c) socket specifications. -/
  | socket
  /-- (d) conduits or micro-ducts. -/
  | conduits
  /-- (e) prevention of interference with electrical cabling. -/
  | interference
  /-- (f) minimum bend radius. -/
  | bendRadius
  /-- (g) cabling installation. -/
  | installation
  deriving DecidableEq, Repr

/-- Art. 10(4): the seven elements. -/
def standardElements : List StandardElement :=
  [.accessPoint, .cable, .socket, .conduits, .interference, .bendRadius, .installation]

/-- Art. 10: a building. -/
structure Building where
  /-- Newly constructed, or undergoing major renovation works within Art. 2(9). -/
  newOrMajorWorks : Bool
  /-- Date of the building permit application. -/
  permitApplication : Option Date
  /-- Multi-dwelling building. -/
  multiDwelling : Bool
  /-- Art. 10(3): undergoing major renovation within Art. 2, point (10), of Directive
      2010/31/EU, on this date. -/
  epbdRenovation : Option Date
  /-- Art. 10(3): equipment would disproportionately increase the renovation costs. -/
  disproportionateCost : Bool
  /-- Art. 10(3): equipment is technically feasible. -/
  technicallyFeasible : Bool
  /-- Art. 10(7) and (8): category exempted by the Member State. -/
  exemptCategory : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1): duty to equip with fibre-ready in-building infrastructure and fibre wiring for
    permit applications submitted after 12 February 2026. -/
def fibreDuty (b : Building) : Bool :=
  !b.exemptCategory && b.newOrMajorWorks &&
    match b.permitApplication with
    | none => false
    | some d => decide (art10Cutoff.toDays < d.toDays)

/-- Art. 10(3), read with Art. 19(3)(c) and Art. 10(7), (8): the building undergoes a Directive
    2010/31/EU major renovation on or after 12 February 2026 and is not in an exempt category. -/
def epbdInScope (b : Building) : Bool :=
  !b.exemptCategory &&
    match b.epbdRenovation with
    | none => false
    | some d => applies 10 3 d

/-- Art. 10(3), first sentence: fibre-ready infrastructure and fibre wiring for Directive
    2010/31/EU major renovations, if not disproportionate and technically feasible. -/
def renovationDuty (b : Building) : Bool :=
  epbdInScope b && !b.disproportionateCost && b.technicallyFeasible

/-- Art. 10(2) and Art. 10(3), second sentence: multi-dwelling buildings within Art. 10(1), or
    undergoing a Directive 2010/31/EU major renovation, need an access point. -/
def accessPointDuty (b : Building) : Bool :=
  b.multiDwelling && (fibreDuty b || epbdInScope b)

/-- Art. 10(6): eligibility for the voluntary fibre-ready label. -/
def labelEligible (labelIntroduced equipped requested : Bool) : Bool :=
  labelIntroduced && equipped && requested

/-- Art. 10(2) and (3): an access point is only required for buildings within Art. 10(1) or
    Directive 2010/31/EU major renovations. -/
theorem accessPoint_scope (b : Building) (h : accessPointDuty b = true) :
    fibreDuty b = true ∨ epbdInScope b = true := by
  simp [accessPointDuty] at h
  exact h.2

/-- Art. 10(7), (8): exempt categories carry no duty. -/
theorem exempt_no_fibreDuty (b : Building) (h : b.exemptCategory = true) : fibreDuty b = false := by
  simp [fibreDuty, h]

/-- Art. 11: rights of a provider of public electronic communications networks. -/
structure InBuildingCase where
  /-- Art. 11(2): duplication technically impossible or economically inefficient. -/
  duplicationInefficient : Bool
  /-- Art. 11(4): fibre-ready in-building infrastructure is available. -/
  fibreReadyAvailable : Bool
  /-- Art. 11(4): agreement of the owner and/or the subscriber. -/
  ownerOrSubscriberAgrees : Bool
  /-- Art. 11(4): impact on private property of third parties minimised. -/
  minimisesImpact : Bool
  deriving DecidableEq, Repr

/-- Art. 11(2): right to access existing in-building physical infrastructure. -/
def inBuildingAccessRight (c : InBuildingCase) : Bool := c.duplicationInefficient

/-- Art. 11(4): right to terminate the network at the subscriber's premises. -/
def terminationRight (c : InBuildingCase) : Bool :=
  !c.fibreReadyAvailable && c.ownerOrSubscriberAgrees && c.minimisesImpact

/-- Art. 11(3): terms owed by holders of a right to use the access point and in-building
    infrastructure (fair, reasonable and non-discriminatory). -/
def inBuildingTerms : List Term := [.fair, .reasonable, .nonDiscriminatory]

/-! ## Single information points, competent bodies and penalties (Arts. 12, 14, 15) -/

/-- Art. 12(1) and (3): digital tools enabling online exercise of all rights and a single
    national digital entry point (from 12 May 2026, Art. 19(3)(d)). -/
def sipCompliant (d : Date) (digitalTools nationalEntryPoint : Bool) : Bool :=
  !applies 12 1 d || (digitalTools && nationalEntryPoint)

/-- Art. 14(2): the national dispute settlement body is legally distinct and functionally
    independent, and takes no instructions. -/
def bodyIndependent (legallyDistinct functionallyIndependent noInstructions : Bool) : Bool :=
  legallyDistinct && functionallyIndependent && noInstructions

/-- Art. 15: penalties are appropriate, effective, proportionate and dissuasive. -/
def penaltiesAdequate (appropriate effective proportionate dissuasive : Bool) : Bool :=
  appropriate && effective && proportionate && dissuasive

/-! ## Dispute settlement (Art. 13) -/

/-- Art. 13(1): kinds of disputes. -/
inductive DisputeKind where
  /-- (a) access to existing infrastructure (Art. 3). -/
  | access
  /-- (b) information rights (Arts. 4 and 6). -/
  | information
  /-- (c) coordination of civil works (Art. 5(2)). -/
  | coordination
  /-- (d) access to in-building infrastructure (Art. 11(2), (3)). -/
  | inBuilding
  deriving DecidableEq, Repr

/-- Art. 13(2): months for the binding decision: four for (a), one for (b) to (d). -/
def DisputeKind.decisionMonths : DisputeKind → Nat
  | .access => 4
  | _ => 1

/-- Art. 13(2): last day for the binding decision, from receipt of the dispute settlement
    request. -/
def disputeDeadline (hol : List Date) (receipt : Date) (k : DisputeKind) : Nat :=
  periodEnd hol receipt (.months k.decisionMonths)

/-- Art. 13(2), second subparagraph: the decision is timely (extension only in duly justified
    exceptional circumstances). -/
def decisionTimely (hol : List Date) (receipt decided : Date) (k : DisputeKind)
    (exceptional : Bool) : Bool :=
  decide (decided.toDays ≤ disputeDeadline hol receipt k) || exceptional

/-- Art. 13(1): the dispute may be referred on `asOf`; for (a), (c) and (d) after a refusal (a
    only) or one month from receipt of the request without agreement. -/
def referralOpen (hol : List Date) (k : DisputeKind) (request asOf : Date) (refused agreed : Bool) :
    Bool :=
  let monthOver := decide (periodEnd hol request (.months 1) < asOf.toDays)
  match k with
  | .access => refused || (!agreed && monthOver)
  | .information => true
  | .coordination | .inBuilding => !agreed && monthOver

/-- Art. 13(3): the decision may set terms and conditions, including price, for (a), (c), (d). -/
def mayFixTerms : DisputeKind → Bool
  | .information => false
  | _ => true

/-- Art. 13(2): only access disputes get four months. -/
theorem decisionMonths_four_iff (k : DisputeKind) : k.decisionMonths = 4 ↔ k = .access := by
  cases k <;> decide

/-- Art. 13(1)(a): a refusal opens the procedure at once. -/
theorem refusal_opens (hol : List Date) (request asOf : Date) (agreed : Bool) :
    referralOpen hol .access request asOf true agreed = true := by
  simp [referralOpen]

/-- Art. 13(1)(c): an agreement closes the coordination route. -/
theorem agreement_closes (hol : List Date) (request asOf : Date) (refused : Bool) :
    referralOpen hol .coordination request asOf refused true = false := by
  simp [referralOpen]

/-! ## Amendments to Regulation 2015/2120 (Art. 17) -/

/-- Art. 19(3)(b): Art. 17 applies from 15 May 2024. -/
theorem art17_appliesFrom : appliesFrom 17 0 = ⟨2024, 5, 15⟩ := rfl

/-- Art. 17(4): Art. 10(5) of Regulation 2015/2120 now ends the caps of Art. 5a on
    30 June 2032. -/
theorem art17_expiry : OpenInternet.art5aExpiry = ⟨2032, 6, 30⟩ := rfl

/-- Art. 17(2): equal pricing obligatory from 1 January 2029, voluntary from 1 January 2025. -/
theorem art17_equalPricing : OpenInternet.equalPricingFrom = ⟨2029, 1, 1⟩ ∧
    OpenInternet.voluntaryEqualPricingFrom = ⟨2025, 1, 1⟩ := ⟨rfl, rfl⟩

/-- Art. 17: the caps of Art. 5a do not end on 31 December 2028; they still apply in 2029. -/
theorem art17_caps_after_2028 : OpenInternet.art5aInForce ⟨2028, 12, 31⟩ = true ∧
    OpenInternet.art5aInForce ⟨2029, 1, 1⟩ = true := by decide

/-! ## Wave completion: Arts. 1, 2, 11, 12, 14 to 17 -/

/-- Art. 1(1): the two means of the Regulation. -/
inductive Means where
  | jointUseOfExisting | efficientNewDeployment
  deriving DecidableEq, Repr

/-- Art. 1(3): stricter national measures are allowed only if they serve one of the two means
    and the provision is not maximum-harmonised under Art. 1(4). -/
def stricterNationalAllowed (servesMeans maxHarmonisedProvision : Bool) : Bool :=
  servesMeans && !maxHarmonisedProvision

/-- Art. 1(5): national security and essential State functions are unaffected. -/
def nationalSecurityUnaffected : Bool := true

/-- Art. 2(3): a public sector body is a State, regional or local authority, a body governed by
    public law, or an association of them. -/
def isPublicSectorBody (authority bodyUnderPublicLaw associationOfThem : Bool) : Bool :=
  authority || bodyUnderPublicLaw || associationOfThem

/-- Art. 2(5): civil works fulfil an economic or technical function and entail a physical
    infrastructure element. -/
def isCivilWorks (functionOnItsOwn entailsInfrastructure : Bool) : Bool := functionOnItsOwn && entailsInfrastructure

/-- Art. 2(6): in-building physical infrastructure connects the building access point with the
    network termination point. -/
def isInBuildingInfrastructure (atEndUserLocation hostsAccessNetwork : Bool) : Bool :=
  atEndUserLocation && hostsAccessNetwork

/-- Art. 11(1): roll-out up to the access point at the provider's own cost. -/
def rollOutRightCostBearer : String := "the provider"

/-- Art. 11(2): access to in-building infrastructure where duplication is technically impossible
    or economically inefficient. -/
def inBuildingAccessJustified (technicallyImpossible economicallyInefficient : Bool) : Bool :=
  technicallyImpossible || economicallyInefficient

/-- Art. 11(4): termination at the subscriber's premises needs no fibre-ready infrastructure,
    the owner's or subscriber's agreement and minimal impact on third parties. -/
def terminationAtPremises (fibreReadyAvailable agreement minimisesImpact : Bool) : Bool :=
  !fibreReadyAvailable && agreement && minimisesImpact

/-- Art. 11(6): BEREC guidelines on in-building access terms by 12 November 2025. -/
def berecInBuildingGuidelines : Date := ⟨2025, 11, 12⟩

/-- Art. 12(1)-(3): digital tools for all rights and obligations and a single national digital
    entry point. -/
def art12Ok (digitalToolsForAll singleEntryPoint adequateResources : Bool) : Bool :=
  digitalToolsForAll && singleEntryPoint && adequateResources

/-- Art. 14(2): only competent appeal bodies may suspend or overturn dispute decisions. -/
def maySuspendDecision (isAppealBody : Bool) : Bool := isAppealBody

/-- Art. 14(3) and (5): fees may cover the costs of dispute settlement and of single
    information points. -/
def feesMayCoverCosts : Bool := true

/-- Art. 14(9): competent bodies are notified before designation or modification takes effect. -/
def notifiedInTime (notification effect : Date) : Bool := decide (notification.toDays < effect.toDays)

/-- Art. 14(10): appeal to a fully independent body, Art. 31 of Directive 2018/1972 mutatis
    mutandis, court action unaffected. -/
def appealBasis : String := "Directive (EU) 2018/1972, Art. 31"

/-- Art. 15: penalties appropriate, effective, proportionate and dissuasive, also for breaches
    of binding decisions of the competent bodies. -/
def art15Covers : List String := ["the Regulation", "binding decisions of the Art. 14 bodies"]

/-- Art. 16(1): report by 12 May 2028; Art. 16(2) monitoring indicators by 12 November 2025
    through the Communications Committee. -/
def art16Report : Date := ⟨2028, 5, 12⟩
def art16Indicators : Date := ⟨2025, 11, 12⟩

theorem indicators_before_report : art16Indicators.toDays < art16Report.toDays := by decide

/-- Art. 17: the 2015/2120 amendments: equal retail prices for domestic and intra-EU
    communications from 1 January 2029 (subject to safeguard rules), voluntary compliance from
    1 January 2025, review by 30 June 2027, technical rules by 30 June 2028. -/
def art17Dates : List (String × Date) :=
  [("voluntary equal pricing", ⟨2025, 1, 1⟩), ("review", ⟨2027, 6, 30⟩),
   ("technical safeguard rules", ⟨2028, 6, 30⟩), ("mandatory equal pricing", ⟨2029, 1, 1⟩)]

end EuLaw.Digital.GigabitInfrastructure
