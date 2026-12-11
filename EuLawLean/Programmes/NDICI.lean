import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# NDICI-Global Europe: Regulation (EU) 2021/947

Regulation (EU) 2021/947 of the European Parliament and of the Council of 9 June 2021
establishing the Neighbourhood, Development and International Cooperation Instrument - Global
Europe, amending and repealing Decision No 466/2014/EU and repealing Regulation (EU) 2017/1601 and
Council Regulation (EC, Euratom) No 480/2009, OJ L 209, 14.6.2021, p. 1,
ELI <http://data.europa.eu/eli/reg/2021/947/oj>.

Version used: the consolidated text `02021R0947-20260524` retrieved from CELLAR. It includes the
corrigendum OJ L 430, 2.12.2021, p. 42 (Art. 25(2)(c) and Art. 38(8)) and the only amending act
recorded by CELLAR, Regulation (EU) 2026/995 of 29 April 2026 (OJ L, 2026/995, 4.5.2026), which
inserted Art. 30(4), the second subparagraph of Art. 31(8) and the second subparagraph of
Art. 36(1), and deleted Art. 38(6). No later amending act is recorded. No judgment of the Court of
Justice is linked to the act by CELLAR; none is cited. Pending proposals were not checked against
their text; none is modelled.

Amounts are in euro cents (`eur n` is EUR `n`); rates are in basis points or exact percentages
(`100 * a ≥ p * x`).

## Correction to the brief

The brief lists spending targets of "at least 30 % climate, 20 % human development and 10 %
migration". None of these appears in the enacting terms or the annexes of the consolidated text:
the only binding spending target in the articles is the 93 % ODA floor of Art. 3(4). The other
targets, if any, are in the recitals of the OJ text, which the consolidated text does not
reproduce and which were not read in this run; they are not modelled. The only "10 %" in the
articles is the indicative incentive share of the Neighbourhood envelope (Art. 20(1)). The other
figures of the brief (EUR 79 462, 60 388, 6 358, 3 182 and 9 534 million, and the External Action
Guarantee ceiling of EUR 53 449 million) match the text.

## Checked figures and rules

* Art. 1 and Art. 51: the Instrument covers the 2021-2027 MFF; entry into force on the day of
  publication (14 June 2021), application from 1 January 2021.
* Art. 2(11) and (12): sovereign and non-commercial sub-sovereign counterparts versus commercial
  sub-sovereign counterparts.
* Art. 3(4): at least 93 % of expenditure must fulfil the OECD DAC criteria for ODA.
* Art. 4(1) to (5): three pillars; four geographic areas; four thematic programmes; territorial
  scope of each pillar (geographic programmes exclude IPA III candidates and potential candidates
  and overseas countries and territories); thematic fallback cases of Art. 4(5).
  Art. 4(7): delegated act due by 31 December 2021.
* Art. 6(1) to (5): envelope EUR 79 462 000 000; geographic EUR 60 388 000 000 (Neighbourhood at
  least 19 323, Sub-Saharan Africa at least 29 181, Asia and the Pacific 8 489, Americas and the
  Caribbean 3 395 million); thematic EUR 6 358 000 000 (1 362, 1 362, 908, 2 726 million); rapid
  response EUR 3 182 000 000; cushion EUR 9 534 000 000; geographic at least 75 % of the envelope;
  Art. 9 actions up to EUR 270 000 000. All splits add up exactly (`geographic_split`,
  `thematic_split`, `envelope_split`).
* Art. 8(15) and Art. 9(3) and (4): no arms or ammunition; conditions and excluded uses for
  capacity building of military actors.
* Art. 12(1) and (2)(e): programming, except rapid response; the Human Rights and Democracy and
  Civil Society Organisations programmes need no consent of the third country's government.
* Art. 17: the cushion only increases the amounts of Art. 6(2).
* Art. 20: indicatively 10 % of the Neighbourhood envelope as incentive; excluded areas.
* Art. 22(2), (4), (5): cross-border cooperation, up to 5 % of the Neighbourhood envelope
  (indicative), Union co-financing at most 90 %, pre-financing up to 80 % of annual commitments.
* Art. 23(6): exceptional assistance measures, 18 months, two extensions of up to 6 months, at
  most 30 months, no increase of the amount; a second measure of up to 18 months in protracted
  crises.
* Art. 25(2) to (4): thresholds of EUR 5, 10 and 20 million below which no examination procedure
  is needed; technical amendments up to 20 % and EUR 10 million; yearly application for
  multiannual measures; communication within one month.
* Art. 27(3)(b): direct award grants in the most difficult conditions, up to EUR 1 000 000 and
  18 months plus 12.
* Art. 28: eligibility of persons and entities by programme and nationality, the open
  programmes, supplies of any origin (no rule of origin), no nationality rule for staff,
  derogations.
* Art. 29: excluded activities.
* Art. 30(1), (3), (4): carry-over to 31 December of the following year, automatic decommitment
  at the end of the fifth following year, EFSD surplus 2025 to 2027 to EFSD+ provisioning.
* Art. 31(3) to (9): External Action Guarantee ceiling EUR 53 449 000 000 for agreements signed
  2021 to 2027, delegated amendment up to 20 %, provisioning rates 9 % to 50 % (9 % for
  macro-financial assistance and sovereign lending), at most EUR 10 000 000 000 from the budget,
  source of provisioning, EFSD calls above EUR 10 million in 2025 to 2027, transfer of net assets
  on 31 July 2021.
* Art. 35(3): instruments covered by the External Action Guarantee.
* Art. 36: EIB exclusive window for sovereign and non-commercial sub-sovereign counterparts
  (indicative minimum EUR 11 000 000 000, EU guarantee covering 60 % since 2026/995), fallback to
  other counterparts, sub-sovereign operations commercial by default, indicative EUR
  26 725 000 000 for the dedicated windows, unfavourable opinion under Art. 19 of the EIB Statute.
* Art. 37: contributions by Member States, EEA parties, third countries and third parties, form
  of contribution, cap of 50 % of the ceiling for guarantee contributions, order of calls.
* Art. 41(4), Art. 42(2) and (5): annual report by 30 November from 2022, mid-term evaluation by
  31 December 2024, External Action Guarantee evaluation by 31 December 2024 and every three years.
* Art. 44(6): objection period of two months, extendable by two months.
* Art. 49: Decision 466/2014/EU covers EIB operations signed 2014 to 2021.
* Art. 50(1): repeal of Regulations 480/2009 and 2017/1601 from 1 August 2021 and of Decision
  466/2014/EU from 1 January 2022.

## Assumptions

1. Art. 6(2)(a): Asia and the Pacific and the Americas and the Caribbean have fixed amounts and
   the Neighbourhood and Sub-Saharan Africa have floors; the cushion of Art. 6(3) may increase
   any of them. A regional split is compliant when each area receives at least its Art. 6(2)(a)
   figure and the total equals the geographic envelope plus the cushion share. Without cushion
   money only the statutory split complies (`base_split_unique`).
2. Art. 6(4) is checked against the base geographic envelope and the base total; since the
   cushion only adds money, the 75 % floor stays met when cushion money goes to the geographic
   pillar (`geoShare_with_cushion`). Cushion money going to other pillars is not compared with the
   75 % floor because the paragraph names the Art. 6(1) envelope, which does not change.
3. Art. 25(2)(b): "special and support measures as well as action plans adopted in order to
   implement rapid response actions". `exemptNarrow` reads the purpose clause as qualifying all
   three; `exemptWide` reads it as qualifying action plans only. The readings differ
   (`art25_readings_differ`); the narrow reading is the one used by `examinationRequired`.
4. Art. 28(1)(b): the condition "in which it participates" concerns the Russian Federation only
   (singular "it"); Neighbourhood partner countries are eligible without condition.
5. Art. 28(1): a natural person needs only the nationality; a legal person must also be
   effectively established in the same country.
6. Art. 31(4): the ceiling bounds the aggregate amount guaranteed under agreements signed in the
   window. The delegated amendment "by up to 20 %" may go up or down.
7. Art. 31(8), second subparagraph (2026/995): "calls above EUR 10 million" is read per call,
   strictly above EUR 10 000 000.
8. Art. 36(1), second subparagraph: the 60 % cover is applied to the net aggregate amount
   (disbursed and guaranteed, less reimbursed, plus related amounts), given as one input and
   rounded down to the cent.
9. Art. 37: Member States may contribute in guarantees or cash (Art. 37(2) refers to their
   guarantee contributions); EEA parties in either form; other third countries and third parties
   only in cash, after the opinion of the strategic board and the Commission's approval.
10. Entry into force of Regulation 2026/995 was not read in its own text; the consolidation date
    (24 May 2026) equals the twentieth day after its publication (`amend2026_inForce`).

Not modelled: the objectives and principles of Arts. 3(1) to (3), 5, 7, 8 (except para. 15),
the programming criteria of Arts. 10, 11, 13 to 16, 18, 19 and 21, Arts. 24, 26, 32 to 34, 38
to 40, 43, 45 to 48, the qualitative eligibility criteria of Art. 35(1), (2), (4) to (10), and
Annexes II to VI.
-/

namespace EuLaw.Programmes.NDICI

open EuLaw.Time

/-! ## Units and dates (Arts. 1, 4(7), 49, 50, 51) -/

/-- Euro amount in cents. Helper for Art. 6 and the other amounts of the Regulation. -/
def eur (n : Nat) : Nat := n * 100

/-- Art. 51: published in OJ L 209 of 14 June 2021, in force on the day of publication. -/
def entryIntoForce : Date := ⟨2021, 6, 14⟩

/-- Art. 51, second paragraph: the Regulation applies from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Arts. 1 and 6(1): first day of the period of the Instrument. -/
def periodStart : Date := ⟨2021, 1, 1⟩

/-- Arts. 1 and 6(1): last day of the period of the Instrument. -/
def periodEnd : Date := ⟨2027, 12, 31⟩

/-- Arts. 1 and 6(1): whether a date falls in the 2021-2027 period of the Instrument. -/
def inPeriod (d : Date) : Bool := decide (periodStart ≤ d) && decide (d ≤ periodEnd)

/-- Art. 4(7): the delegated act on sub-regional priorities was due by 31 December 2021. -/
def subRegionalDelegatedActDue : Date := ⟨2021, 12, 31⟩

/-- Arts. 30(4), 31(8) and 36(1), Assumption 10: publication of the amending Regulation
    (EU) 2026/995 (OJ L, 4.5.2026). -/
def amend2026Published : Date := ⟨2026, 5, 4⟩

/-- Assumption 10: date of the consolidated version 02021R0947-20260524, which includes
    Regulation 2026/995 (Arts. 30(4), 31(8) and 36(1)). -/
def amend2026InForce : Date := ⟨2026, 5, 24⟩

/-- Assumption 10: the consolidation date of Regulation 2026/995 is the twentieth day after its
    publication (Art. 297(1) TFEU default, `OfficialJournal.entryIntoForce`). -/
theorem amend2026_inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce amend2026Published none = amend2026InForce := by
  decide

/-- Art. 50(1): acts repealed by the Regulation. -/
inductive Repealed where
  /-- Council Regulation (EC, Euratom) No 480/2009 (Guarantee Fund for external actions). -/
  | reg480_2009
  /-- Regulation (EU) 2017/1601 (EFSD). -/
  | reg2017_1601
  /-- Decision No 466/2014/EU (EIB external lending mandate). -/
  | dec466_2014
  deriving DecidableEq, Repr

/-- Art. 50(1): date from which each act is repealed. -/
def repealDate : Repealed → Date
  | .reg480_2009 => ⟨2021, 8, 1⟩
  | .reg2017_1601 => ⟨2021, 8, 1⟩
  | .dec466_2014 => ⟨2022, 1, 1⟩

/-- Art. 49(1): Art. 1(5) of Decision 466/2014/EU as amended, the EU guarantee covers EIB
    financing operations signed from 1 January 2014 to 31 December 2021. -/
def eibMandateCovers (signed : Date) : Bool :=
  decide ((⟨2014, 1, 1⟩ : Date) ≤ signed) && decide (signed ≤ (⟨2021, 12, 31⟩ : Date))

/-- Art. 31(9): net assets of the EFSD Guarantee Fund and the Guarantee Fund for external actions
    are transferred to the common provisioning fund as they stood on 31 July 2021. -/
def netAssetsTransferDate : Date := ⟨2021, 7, 31⟩

/-! ## Structure (Art. 4) -/

/-- Art. 4(1): the three ways of implementing Union funding under the Instrument. -/
inductive Pillar where
  /-- Art. 4(1)(a): geographic programmes. -/
  | geographic
  /-- Art. 4(1)(b): thematic programmes. -/
  | thematic
  /-- Art. 4(1)(c): rapid response actions. -/
  | rapidResponse
  deriving DecidableEq, Repr

/-- Art. 4(2): the four geographic areas. -/
inductive GeoArea where
  /-- Art. 4(2)(a): Neighbourhood (Annex I). -/
  | neighbourhood
  /-- Art. 4(2)(b): Sub-Saharan Africa. -/
  | subSaharanAfrica
  /-- Art. 4(2)(c): Asia and the Pacific. -/
  | asiaPacific
  /-- Art. 4(2)(d): Americas and the Caribbean. -/
  | americasCaribbean
  deriving DecidableEq, Repr

/-- Art. 4(3): the four thematic programmes. -/
inductive Thematic where
  /-- Art. 4(3)(a): Human Rights and Democracy. -/
  | humanRights
  /-- Art. 4(3)(b): Civil Society Organisations. -/
  | civilSociety
  /-- Art. 4(3)(c): Peace, Stability and Conflict Prevention. -/
  | peace
  /-- Art. 4(3)(d): Global Challenges. -/
  | globalChallenges
  deriving DecidableEq, Repr

/-- Annex I: the sixteen countries and territories of the Neighbourhood area (Art. 4(2)). -/
inductive AnnexI where
  | algeria | armenia | azerbaijan | belarus | egypt | georgia | israel | jordan | lebanon
  | libya | moldova | morocco | palestine | syria | tunisia | ukraine
  deriving DecidableEq, Repr

/-- Annex I: list of the countries and territories of the Neighbourhood area. -/
def annexI : List AnnexI :=
  [.algeria, .armenia, .azerbaijan, .belarus, .egypt, .georgia, .israel, .jordan, .lebanon,
   .libya, .moldova, .morocco, .palestine, .syria, .tunisia, .ukraine]

/-- Annex I lists sixteen countries and territories. -/
theorem annexI_length : annexI.length = 16 := by decide

/-- Annex I: the list is complete for the inductive type. -/
theorem annexI_complete (c : AnnexI) : c ∈ annexI := by cases c <;> decide

/-- Art. 4(2) to (4): kinds of territory for the territorial scope of each pillar. -/
inductive Territory where
  /-- A country or territory listed in Annex I. -/
  | neighbourhood (c : AnnexI)
  /-- A candidate or potential candidate under the IPA III Regulation. -/
  | ipaCandidate
  /-- An overseas country or territory. -/
  | oct
  /-- Any other third country. -/
  | otherThirdCountry
  deriving DecidableEq, Repr

/-- Art. 4(2) second subparagraph, Art. 4(3) second subparagraph, Art. 4(4) second
    subparagraph: which territories each pillar may cover. Geographic programmes cover all third
    countries except IPA III candidates and potential candidates and overseas countries and
    territories; thematic programmes and rapid response actions cover all third countries and
    overseas countries and territories. -/
def mayCover : Pillar → Territory → Bool
  | .geographic, .ipaCandidate => false
  | .geographic, .oct => false
  | .geographic, _ => true
  | _, _ => true

/-- Art. 4(2) fourth subparagraph: geographic programmes in the Neighbourhood area may cover
    any country or territory listed in Annex I. -/
def neighbourhoodMayCover : Territory → Bool
  | .neighbourhood _ => true
  | _ => false

/-- Art. 4(5): cases where a thematic action may be undertaken outside its global or
    trans-regional role. -/
structure ThematicFallback where
  /-- Art. 4(5)(a): there is no geographic programme. -/
  noGeographicProgramme : Bool
  /-- Art. 4(5)(b): the geographic programme has been suspended. -/
  suspended : Bool
  /-- Art. 4(5)(c): no agreement on the action with the partner country. -/
  noAgreement : Bool
  /-- Art. 4(5)(d): the action cannot be adequately addressed by geographic programmes. -/
  notAdequate : Bool
  deriving DecidableEq, Repr

/-- Art. 4(5) second subparagraph: any of the four cases allows a thematic action. -/
def ThematicFallback.allows (f : ThematicFallback) : Bool :=
  f.noGeographicProgramme || f.suspended || f.noAgreement || f.notAdequate

/-- Art. 12(1): cooperation is programmed, except for rapid response actions. -/
def programmed : Pillar → Bool
  | .rapidResponse => false
  | _ => true

/-- Art. 12(2)(e): the Human Rights and Democracy and Civil Society Organisations programmes
    give assistance independently of the consent of the third country's authorities. -/
def needsGovernmentConsent : Thematic → Bool
  | .humanRights => false
  | .civilSociety => false
  | _ => true

/-! ## Budget (Arts. 6 and 17) -/

/-- Art. 6(1): financial envelope 2021-2027, EUR 79 462 000 000 in current prices. -/
def envelope : Nat := eur 79462000000

/-- Art. 6(2)(a): geographic programmes, EUR 60 388 000 000. -/
def geographic : Nat := eur 60388000000

/-- Art. 6(2)(a): amount per geographic area; a floor ("at least") for the Neighbourhood and
    Sub-Saharan Africa, a fixed figure for the other two areas. -/
def regionMin : GeoArea → Nat
  | .neighbourhood => eur 19323000000
  | .subSaharanAfrica => eur 29181000000
  | .asiaPacific => eur 8489000000
  | .americasCaribbean => eur 3395000000

/-- Art. 6(2)(a): only the Neighbourhood and Sub-Saharan Africa amounts are floors. -/
def regionIsFloor : GeoArea → Bool
  | .neighbourhood => true
  | .subSaharanAfrica => true
  | _ => false

/-- Art. 6(2)(b): thematic programmes, EUR 6 358 000 000. -/
def thematic : Nat := eur 6358000000

/-- Art. 6(2)(b): amount per thematic programme. -/
def thematicAmount : Thematic → Nat
  | .humanRights => eur 1362000000
  | .civilSociety => eur 1362000000
  | .peace => eur 908000000
  | .globalChallenges => eur 2726000000

/-- Art. 6(2)(c): rapid response actions, EUR 3 182 000 000. -/
def rapidResponse : Nat := eur 3182000000

/-- Art. 6(3): emerging challenges and priorities cushion, EUR 9 534 000 000. -/
def cushion : Nat := eur 9534000000

/-- Art. 6(2): amount per pillar before any use of the cushion. -/
def pillarAmount : Pillar → Nat
  | .geographic => geographic
  | .thematic => thematic
  | .rapidResponse => rapidResponse

/-- Art. 6(5): default ceiling for actions under Art. 9, EUR 270 000 000 (amendable by
    delegated act). -/
def art9Ceiling : Nat := eur 270000000

/-- Art. 6(2)(a): the four regional amounts add up to the geographic envelope. -/
theorem geographic_split :
    regionMin .neighbourhood + regionMin .subSaharanAfrica + regionMin .asiaPacific
      + regionMin .americasCaribbean = geographic := by decide

/-- Art. 6(2)(b): the four thematic amounts add up to the thematic envelope. -/
theorem thematic_split :
    thematicAmount .humanRights + thematicAmount .civilSociety + thematicAmount .peace
      + thematicAmount .globalChallenges = thematic := by decide

/-- Arts. 6(1) to (3): the three pillars plus the cushion make up the envelope exactly. -/
theorem envelope_split : geographic + thematic + rapidResponse + cushion = envelope := by decide

/-- Art. 6(4): whether a geographic amount is at least 75 % of a total. -/
def geoShareMet (geo total : Nat) : Bool := decide (75 * total ≤ 100 * geo)

/-- Art. 6(4): the geographic envelope is at least 75 % of the envelope (about 76 %). -/
theorem geoShare_base : geoShareMet geographic envelope = true := by decide

/-- Art. 6(4), Art. 17 and Assumption 2: cushion money added to the geographic pillar keeps the
    75 % floor met. -/
theorem geoShare_with_cushion (extra : Nat) :
    geoShareMet (geographic + extra) envelope = true := by
  simp only [geoShareMet, geographic, envelope, eur]
  apply decide_eq_true
  omega

/-- Art. 6(4): the floor is not trivial; without the Asia and Americas amounts the geographic
    pillar would fall below 75 % (counterexample). -/
theorem geoShare_not_trivial :
    geoShareMet (geographic - regionMin .asiaPacific - regionMin .americasCaribbean) envelope
      = false := by decide

/-- Art. 6(2)(a), Art. 6(3) and Assumption 1: a regional split of the geographic money `total`
    complies if it adds up to `total` and each area gets at least its Art. 6(2)(a) figure. -/
def regionalOk (s : GeoArea → Nat) (total : Nat) : Bool :=
  decide (s .neighbourhood + s .subSaharanAfrica + s .asiaPacific + s .americasCaribbean = total)
    && decide (regionMin .neighbourhood ≤ s .neighbourhood)
    && decide (regionMin .subSaharanAfrica ≤ s .subSaharanAfrica)
    && decide (regionMin .asiaPacific ≤ s .asiaPacific)
    && decide (regionMin .americasCaribbean ≤ s .americasCaribbean)

/-- Art. 6(2)(a) and Assumption 1: without cushion money, the only compliant split is the
    statutory one, so the "at least" of the Neighbourhood and Sub-Saharan Africa bites only when
    the cushion of Art. 6(3) is used. -/
theorem base_split_unique (s : GeoArea → Nat) (h : regionalOk s geographic = true) :
    s .neighbourhood = regionMin .neighbourhood ∧ s .subSaharanAfrica = regionMin .subSaharanAfrica
      ∧ s .asiaPacific = regionMin .asiaPacific
      ∧ s .americasCaribbean = regionMin .americasCaribbean := by
  simp only [regionalOk, Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
  have e1 := of_decide_eq_true h1
  have e2 := of_decide_eq_true h2
  have e3 := of_decide_eq_true h3
  have e4 := of_decide_eq_true h4
  have e5 := of_decide_eq_true h5
  simp only [regionMin, geographic, eur] at *
  omega

/-- Art. 6(2)(a): the statutory split is compliant (non-vacuity). -/
theorem statutory_split_ok : regionalOk regionMin geographic = true := by decide

/-- Arts. 6(3) and 17: a use of the cushion, as increases of the three pillar amounts. -/
structure CushionUse where
  /-- Increase of the geographic programmes (Art. 6(2)(a)). -/
  toGeographic : Nat
  /-- Increase of the thematic programmes (Art. 6(2)(b)). -/
  toThematic : Nat
  /-- Increase of the rapid response actions (Art. 6(2)(c)). -/
  toRapidResponse : Nat
  deriving DecidableEq, Repr

/-- Art. 6(3): the cushion uses stay within EUR 9 534 000 000. -/
def CushionUse.valid (u : CushionUse) : Bool :=
  decide (u.toGeographic + u.toThematic + u.toRapidResponse ≤ cushion)

/-- Arts. 6(3) and 17: amount of a pillar after the cushion increases. -/
def CushionUse.amount (u : CushionUse) : Pillar → Nat
  | .geographic => geographic + u.toGeographic
  | .thematic => thematic + u.toThematic
  | .rapidResponse => rapidResponse + u.toRapidResponse

/-- Art. 6(3): a valid cushion use never takes the three pillars above the envelope. -/
theorem cushion_within_envelope (u : CushionUse) (h : u.valid = true) :
    u.amount .geographic + u.amount .thematic + u.amount .rapidResponse ≤ envelope := by
  simp only [CushionUse.valid] at h
  have h' := of_decide_eq_true h
  simp only [cushion, eur] at h'
  simp only [CushionUse.amount, geographic, thematic, rapidResponse, envelope, eur]
  omega

/-- Art. 6(3): the cushion only increases the amounts of Art. 6(2). -/
theorem cushion_increases (u : CushionUse) (p : Pillar) : pillarAmount p ≤ u.amount p := by
  cases p <;> simp [pillarAmount, CushionUse.amount]

/-- Art. 6(5): actions under Art. 9 stay within the ceiling (default EUR 270 000 000). -/
def art9WithinCeiling (spent : Nat) (ceiling : Nat := art9Ceiling) : Bool :=
  decide (spent ≤ ceiling)

/-! ## Spending targets (Arts. 3(4), 20, 22) -/

/-- Art. 3(4): at least 93 % of the expenditure fulfils the ODA criteria of the OECD DAC. -/
def odaTargetMet (odaEligible total : Nat) : Bool := decide (93 * total ≤ 100 * odaEligible)

/-- Art. 3(4): the ODA target is monotone in the ODA-eligible expenditure. -/
theorem odaTarget_mono {a b total : Nat} (hab : a ≤ b) (h : odaTargetMet a total = true) :
    odaTargetMet b total = true := by
  simp only [odaTargetMet, decide_eq_true_eq] at *
  omega

/-- Art. 20(1): indicative incentive amount, 10 % of the Neighbourhood amount of
    Art. 6(2)(a), first indent (EUR 1 932 300 000 on the floor figure). -/
def incentiveIndicative (neighbourhoodAmount : Nat := regionMin .neighbourhood) : Nat :=
  neighbourhoodAmount / 10

/-- Art. 20(2): areas to which the incentive-based approach does not apply. -/
inductive IncentiveExempt where
  | civilSociety | conflictPrevention | peopleToPeople | humanRights | crisisRelated
  deriving DecidableEq, Repr

/-- Art. 22(2): indicative maximum for cross-border cooperation, 5 % of the Neighbourhood
    amount (EUR 966 150 000 on the floor figure). -/
def cbcIndicativeMax (neighbourhoodAmount : Nat := regionMin .neighbourhood) : Nat :=
  neighbourhoodAmount * 5 / 100

/-- Art. 22(4): the Union co-financing rate of a cross-border cooperation programme is at most
    90 % of its eligible expenditure. -/
def cbcCofinancingOk (union eligible : Nat) : Bool := decide (100 * union ≤ 90 * eligible)

/-- Art. 22(5): the yearly pre-financing of a cross-border cooperation programme may reach 80 %
    of the annual commitments, at the managing authority's request. -/
def cbcPrefinancingOk (prefinancing annualCommitments : Nat) : Bool :=
  decide (100 * prefinancing ≤ 80 * annualCommitments)

/-! ## Military capacity building and excluded activities (Arts. 8(15), 9, 29) -/

/-- Art. 9(2) and (4): purposes for which assistance to military actors is used. -/
inductive MilitaryUse where
  /-- Art. 9(2): capacity building for development and security for development. -/
  | development
  /-- Art. 9(4)(a): recurrent military expenditure. -/
  | recurrentExpenditure
  /-- Art. 9(4)(b) and Art. 8(15): arms, ammunition and equipment to deliver lethal force. -/
  | lethal
  /-- Art. 9(4)(c): training for the fighting capacity of the armed forces. -/
  | combatTraining
  deriving DecidableEq, Repr

/-- Art. 9(3): the facts on which assistance to military actors depends. -/
structure MilitaryCase where
  /-- Art. 9(3)(a): non-military actors cannot adequately meet the requirements. -/
  nonMilitaryInsufficient : Bool
  /-- Art. 9(3)(a): a threat to functioning State institutions or to human rights. -/
  threat : Bool
  /-- Art. 9(3)(a): State institutions cannot cope with that threat. -/
  stateCannotCope : Bool
  /-- Art. 9(3)(b): consensus with the partner country that military actors are key. -/
  consensus : Bool
  /-- Art. 9(2) and (4): the use of the assistance. -/
  use : MilitaryUse
  deriving DecidableEq, Repr

/-- Art. 9(3) and (4): assistance is allowed only under both conditions of Art. 9(3) and only
    for development purposes. -/
def MilitaryCase.allowed (m : MilitaryCase) : Bool :=
  m.nonMilitaryInsufficient && m.threat && m.stateCannotCope && m.consensus
    && m.use == .development

/-- Arts. 8(15) and 9(4)(b): the procurement of arms or lethal equipment is never financed. -/
theorem no_lethal (m : MilitaryCase) (h : m.use = .lethal) : m.allowed = false := by
  simp [MilitaryCase.allowed, h]

/-- Art. 29: the facts that exclude an action. -/
structure ExclusionCheck where
  /-- Art. 29(a): the action may result in a violation of human rights. -/
  humanRightsRisk : Bool
  /-- Art. 29(b): incompatible with the recipient's NDC under the Paris Agreement. -/
  ndcIncompatible : Bool
  /-- Art. 29(b): promotes investment in fossil fuels. -/
  fossilFuels : Bool
  /-- Art. 29(b): significant adverse effects on the environment or climate. -/
  significantAdverse : Bool
  /-- Art. 29(b): strictly necessary to achieve the objectives of the Instrument. -/
  strictlyNecessary : Bool
  /-- Art. 29(b): accompanied by measures to avoid, prevent, reduce or offset the effects. -/
  mitigated : Bool
  deriving DecidableEq, Repr

/-- Art. 29: the action is excluded. The exception "strictly necessary and mitigated" applies
    to point (b) only, never to the human rights ground of point (a). -/
def ExclusionCheck.excluded (e : ExclusionCheck) : Bool :=
  e.humanRightsRisk
    || ((e.ndcIncompatible || e.fossilFuels || e.significantAdverse)
        && !(e.strictlyNecessary && e.mitigated))

/-- Art. 29(a): a human rights risk excludes the action whatever the necessity. -/
theorem humanRights_always_excludes (e : ExclusionCheck) (h : e.humanRightsRisk = true) :
    e.excluded = true := by simp [ExclusionCheck.excluded, h]

/-! ## Exceptional assistance measures and adoption procedure (Arts. 23(6), 25) -/

/-- Art. 23(6): an exceptional assistance measure with up to two extensions (0 for none). -/
structure ExceptionalMeasure where
  /-- Initial duration in months. -/
  initialMonths : Nat
  /-- First extension in months (0 if none). -/
  ext1 : Nat
  /-- Second extension in months (0 if none). -/
  ext2 : Nat
  /-- Objective and unforeseen obstacles to implementation. -/
  obstacles : Bool
  /-- The financial amount of the measure is increased. -/
  amountIncreased : Bool
  deriving DecidableEq, Repr

/-- Art. 23(6) second subparagraph: up to 18 months, extended twice by up to six months, only
    in the event of objective and unforeseen obstacles and without increasing the amount. -/
def ExceptionalMeasure.valid (m : ExceptionalMeasure) : Bool :=
  decide (m.initialMonths ≤ 18) && decide (m.ext1 ≤ 6) && decide (m.ext2 ≤ 6)
    && (decide (m.ext1 + m.ext2 = 0) || (m.obstacles && !m.amountIncreased))

/-- Art. 23(6): total duration of the measure in months. -/
def ExceptionalMeasure.totalMonths (m : ExceptionalMeasure) : Nat :=
  m.initialMonths + m.ext1 + m.ext2

/-- Art. 23(6): end date of the measure, counted in months from its start. -/
def ExceptionalMeasure.endDate (m : ExceptionalMeasure) (start : Date) : Date :=
  start.addMonths m.totalMonths

/-- Art. 23(6): a valid measure lasts at most 30 months. -/
theorem exceptional_le_30 (m : ExceptionalMeasure) (h : m.valid = true) :
    m.totalMonths ≤ 30 := by
  simp only [ExceptionalMeasure.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [ExceptionalMeasure.totalMonths]
  omega

/-- Art. 23(6): an extension with an increased amount is not valid. -/
theorem extension_no_increase (m : ExceptionalMeasure) (hx : 0 < m.ext1)
    (hi : m.amountIncreased = true) : m.valid = false := by
  have : decide (m.ext1 + m.ext2 = 0) = false := by simp; omega
  simp only [ExceptionalMeasure.valid, this, hi, Bool.false_or, Bool.not_true, Bool.and_false]

/-- Art. 23(6) third subparagraph: in protracted crisis and conflict, a second exceptional
    measure of up to 18 months. -/
def secondMeasureOk (protracted : Bool) (months : Nat) : Bool := protracted && decide (months ≤ 18)

/-- Art. 25(2): kinds of action plans and measures. -/
inductive MeasureKind where
  /-- Art. 23(3): individual measure. -/
  | individual
  /-- Art. 23(4): special measure. -/
  | special
  /-- Art. 24(2): support measure. -/
  | support
  /-- Art. 23(1): annual or multiannual action plan. -/
  | actionPlan
  /-- Art. 23(6): exceptional assistance measure. -/
  | exceptional
  deriving DecidableEq, Repr

/-- Art. 25(2)(a): threshold for individual measures, EUR 5 000 000. -/
def individualThreshold : Nat := eur 5000000

/-- Art. 25(2)(b): threshold for special and support measures and action plans for rapid
    response, EUR 10 000 000. -/
def rapidThreshold : Nat := eur 10000000

/-- Art. 25(2)(c) as corrected: threshold for exceptional assistance measures, EUR 20 000 000. -/
def exceptionalThreshold : Nat := eur 20000000

/-- Art. 25(2)(a) to (c), Assumption 3, narrow reading: the purpose clause "adopted in order to
    implement rapid response actions" qualifies special and support measures and action plans.
    `yearly` is the Union funding per year (Art. 25(2) second subparagraph). -/
def exemptNarrow (k : MeasureKind) (rapid : Bool) (yearly : Nat) : Bool :=
  match k with
  | .individual => decide (yearly ≤ individualThreshold)
  | .special | .support | .actionPlan => rapid && decide (yearly ≤ rapidThreshold)
  | .exceptional => decide (yearly ≤ exceptionalThreshold)

/-- Art. 25(2)(b), Assumption 3, wide reading: the purpose clause qualifies action plans only. -/
def exemptWide (k : MeasureKind) (rapid : Bool) (yearly : Nat) : Bool :=
  match k with
  | .individual => decide (yearly ≤ individualThreshold)
  | .special | .support => decide (yearly ≤ rapidThreshold)
  | .actionPlan => rapid && decide (yearly ≤ rapidThreshold)
  | .exceptional => decide (yearly ≤ exceptionalThreshold)

/-- Art. 25(1) and (2): whether the examination procedure of Art. 45(2) is required. -/
def examinationRequired (k : MeasureKind) (rapid : Bool) (yearly : Nat) : Bool :=
  !exemptNarrow k rapid yearly

/-- Assumption 3: the two readings of Art. 25(2)(b) differ for a special measure that does not
    implement a rapid response action. -/
theorem art25_readings_differ :
    exemptNarrow .special false (eur 1000000) ≠ exemptWide .special false (eur 1000000) := by
  decide

/-- Art. 25(2): the narrow reading never exempts more than the wide one. -/
theorem narrow_le_wide (k : MeasureKind) (r : Bool) (y : Nat)
    (h : exemptNarrow k r y = true) : exemptWide k r y = true := by
  cases k <;> cases r <;> simp_all [exemptNarrow, exemptWide]

/-- Art. 25(2): the examination procedure is monotone in the yearly amount. -/
theorem examination_mono (k : MeasureKind) (r : Bool) {a b : Nat} (hab : a ≤ b)
    (h : examinationRequired k r a = true) : examinationRequired k r b = true := by
  cases k <;> cases r <;>
    simp only [examinationRequired, exemptNarrow,
      decide_eq_false_iff_not, Bool.false_and, Bool.true_and, Nat.not_le, Bool.not_eq_eq_eq_not,
      Bool.not_true, Bool.not_false] at * <;>
    first | rfl | omega | (rcases h with h | h <;> simp_all <;> omega)

/-- Art. 25(2)(d)(iv): a technical amendment increasing or reducing the budget by not more than
    20 % of the initial budget and not more than EUR 10 000 000, without substantially affecting
    the objectives, needs no examination procedure. -/
def technicalAmendmentExempt (initial change : Nat) (substantial : Bool) : Bool :=
  !substantial && decide (100 * change ≤ 20 * initial) && decide (change ≤ eur 10000000)

/-- Art. 25(2) third subparagraph: measures adopted without the examination procedure (other
    than exceptional assistance measures) are communicated within one month of adoption. -/
def communicationDeadline (adopted : Date) : Date := adopted.addMonths 1

/-- Art. 27(3)(b): direct award grants in the most difficult conditions: at most
    EUR 1 000 000 and 18 months, extendable by 12 months for objective and unforeseen obstacles. -/
def difficultConditionsGrantOk (amount months extension : Nat) (obstacles : Bool) : Bool :=
  decide (amount ≤ eur 1000000) && decide (months ≤ 18) && decide (extension ≤ 12)
    && (decide (extension = 0) || obstacles)

/-! ## Eligibility (Art. 28) -/

/-- Art. 28(1) and (2): the funding source of the procedure. -/
inductive Funding where
  /-- A geographic programme (Art. 4(2)). -/
  | geographic (a : GeoArea)
  /-- A thematic programme (Art. 4(3)). -/
  | thematic (t : Thematic)
  /-- A rapid response action (Art. 4(4)). -/
  | rapidResponse
  deriving DecidableEq, Repr

/-- Art. 28(2): procedures under the Human Rights and Democracy and Peace, Stability and
    Conflict Prevention programmes and rapid response actions are open without limitations. -/
def openWithoutLimitations : Funding → Bool
  | .thematic .humanRights => true
  | .thematic .peace => true
  | .rapidResponse => true
  | _ => false

/-- Art. 28(1): the facts about a country that matter for eligibility. -/
structure Country where
  /-- Art. 28(1)(a): Member State, IPA III beneficiary or EEA contracting party. -/
  memberIpaEea : Bool := false
  /-- Art. 28(1)(b): Neighbourhood partner country (Annex I). -/
  neighbourhood : Bool := false
  /-- Art. 28(1)(b): the Russian Federation. -/
  russia : Bool := false
  /-- Art. 28(1)(c) and (d): on the OECD DAC list of ODA recipients. -/
  odaRecipient : Bool := false
  /-- Art. 28(1)(c) and (d): member of the G-20. -/
  g20 : Bool := false
  /-- Art. 28(1)(c): overseas country or territory. -/
  oct : Bool := false
  /-- Art. 28(1)(f): OECD member. -/
  oecd : Bool := false
  /-- Art. 28(1)(e): reciprocal access established by the Commission. -/
  reciprocalAccess : Bool := false
  deriving DecidableEq, Repr

/-- Art. 28: the facts about the procedure. -/
structure Procedure where
  /-- Art. 28(1) and (2): funding source. -/
  funding : Funding
  /-- Art. 28(1)(b): an Annex I programme in which the Russian Federation participates. -/
  russiaParticipates : Bool := false
  /-- Art. 28(1)(d): the country participates in the action. -/
  countryParticipates : Bool := false
  /-- Art. 28(1)(f): the contract is implemented in an LDC or a highly indebted poor country. -/
  inLdcOrHipc : Bool := false
  /-- Art. 28(8): the country is covered by the multi-country action. -/
  coveredByAction : Bool := false
  /-- Art. 28(7): the applicant is eligible under another Union programme co-financing the
      action. -/
  eligibleUnderOtherProgramme : Bool := false
  /-- Art. 28(10): urgency, unavailability of services or another substantiated case. -/
  derogation : Bool := false
  /-- Art. 28(9) and (2): a restriction required by the nature of the action excludes the
      applicant. -/
  restricted : Bool := false
  deriving DecidableEq, Repr

/-- Art. 28(1): the applicant. -/
structure Applicant where
  /-- Art. 28(1): international organisation. -/
  internationalOrganisation : Bool := false
  /-- Country of nationality. -/
  nationality : Country
  /-- Legal person (as opposed to a natural person). -/
  legalPerson : Bool := true
  /-- Art. 28(1), Assumption 5: effectively established in the country of nationality. -/
  established : Bool := true
  deriving DecidableEq, Repr

/-- Art. 28(1)(a) to (f): whether the country of nationality qualifies, Assumption 4 for
    point (b). -/
def countryQualifies (p : Procedure) (c : Country) : Bool :=
  c.memberIpaEea
    || c.neighbourhood
    || (c.russia && p.russiaParticipates)
    || ((c.odaRecipient && !c.g20) || c.oct)
    || p.countryParticipates
    || c.reciprocalAccess
    || (c.oecd && p.inLdcOrHipc)

/-- Art. 28(1), (2), (7), (8), (9), (10): eligibility of an applicant. -/
def eligible (p : Procedure) (a : Applicant) : Bool :=
  !p.restricted &&
    (openWithoutLimitations p.funding
      || a.internationalOrganisation
      || ((countryQualifies p a.nationality || p.coveredByAction)
          && (!a.legalPerson || a.established))
      || p.eligibleUnderOtherProgramme
      || p.derogation)

/-- Art. 28(2): in an open programme every applicant not restricted under Art. 28(9) is
    eligible. -/
theorem open_eligible (p : Procedure) (a : Applicant) (ho : openWithoutLimitations p.funding = true)
    (hr : p.restricted = false) : eligible p a = true := by
  simp [eligible, ho, hr]

/-- Art. 28(10): the derogation makes any applicant not restricted eligible. -/
theorem derogation_eligible (p : Procedure) (a : Applicant) (hd : p.derogation = true)
    (hr : p.restricted = false) : eligible p a = true := by
  simp [eligible, hd, hr]

/-- Art. 28(1): a legal person from a Member State that is not established there is not
    eligible under a geographic programme without another ground (the establishment condition
    has effect). -/
theorem establishment_needed :
    eligible { funding := .geographic .subSaharanAfrica }
      { nationality := { memberIpaEea := true }, established := false } = false := by decide

/-- Art. 28(3): supplies and materials financed under the Instrument may originate from any
    country; the Instrument has no rule of origin. -/
def supplyOriginEligible (_origin : Country) : Bool := true

/-- Art. 28(4): the eligibility rules create no nationality restriction for the natural persons
    employed or contracted by an eligible contractor. -/
def staffNationalityEligible (_nationality : Country) : Bool := true

/-- Art. 28(12): under the Human Rights and Democracy programme, an entity that is not a legal
    entity within Art. 2(6) is eligible when necessary for the areas of intervention. -/
def nonLegalEntityEligible (f : Funding) (necessary : Bool) : Bool :=
  f == .thematic .humanRights && necessary

/-! ## Carry-over and decommitment (Art. 30) -/

/-- Art. 30(1): unused appropriations of year `y` are carried over until 31 December of the
    following year. -/
def carryOverUntil (y : Nat) : Date := ⟨y + 1, 12, 31⟩

/-- Art. 30(3): automatic decommitment of unused amounts by 31 December of the fifth year
    following the budgetary commitment. -/
def decommitmentDate (commitmentYear : Nat) : Date := ⟨commitmentYear + 5, 12, 31⟩

/-- Art. 30(4) second subparagraph (2026/995): EFSD provisioning surpluses reported in 2025,
    2026 and 2027 go to the provisioning of the EFSD+ guarantee. -/
def efsdSurplusToEfsdPlus (reportYear : Nat) : Bool := decide (2025 ≤ reportYear ∧ reportYear ≤ 2027)

/-! ## External Action Guarantee (Arts. 31, 35(3)) -/

/-- Art. 31(4): maximum amount of the External Action Guarantee, EUR 53 449 000 000. -/
def guaranteeCeiling : Nat := eur 53449000000

/-- Art. 31(4): guarantee agreements must be signed between these dates. -/
def guaranteeWindow : Date × Date := (⟨2021, 1, 1⟩, ⟨2027, 12, 31⟩)

/-- Art. 31(4) and Assumption 6: a new guarantee of `amount` under an agreement signed on
    `signed` fits when the agreement is signed in the window and the aggregate stays within the
    ceiling (default the Art. 31(4) figure). -/
def mayGuarantee (signed : Date) (already amount : Nat) (ceiling : Nat := guaranteeCeiling) :
    Bool :=
  decide (guaranteeWindow.1 ≤ signed) && decide (signed ≤ guaranteeWindow.2)
    && decide (already + amount ≤ ceiling)

/-- Art. 31(4) second subparagraph and Assumption 6: a delegated act may move the ceiling by
    up to 20 % in either direction. -/
def delegatedCeilingOk (newCeiling : Nat) : Bool :=
  decide (100 * newCeiling ≤ 120 * guaranteeCeiling) && decide (80 * guaranteeCeiling ≤ 100 * newCeiling)

/-- Art. 31(4): the highest ceiling a delegated act may set, EUR 64 138 800 000. -/
theorem delegated_max :
    delegatedCeilingOk (eur 64138800000) = true ∧ delegatedCeilingOk (eur 64138800000 + 1) = false := by
  decide

/-- Art. 31(5): types of guaranteed operation for the provisioning rate. -/
inductive GuaranteedOp where
  /-- Art. 31(5) third subparagraph: Union macro-financial assistance. -/
  | macroFinancial
  /-- Art. 31(5) third subparagraph: budgetary guarantees covering sovereign risks of lending. -/
  | sovereignLending
  /-- Any other operation. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 31(5): provisioning rate in basis points, between 9 % and 50 %; exactly 9 % for
    macro-financial assistance and sovereign lending. -/
def provisioningRateOk : GuaranteedOp → Nat → Bool
  | .macroFinancial, bp => bp == 900
  | .sovereignLending, bp => bp == 900
  | .other, bp => decide (900 ≤ bp ∧ bp ≤ 5000)

/-- Art. 31(5): provisioning for `amount` guaranteed at `bp`, rounded down to the cent. -/
def provisioning (amount bp : Nat) : Nat := amount * bp / 10000

/-- Art. 31(5) second subparagraph: at most EUR 10 000 000 000 from the Union budget for the
    provisioning (amendable by delegated act). -/
def provisioningCap : Nat := eur 10000000000

/-- Art. 31(5): every allowed rate is between 9 % and 50 %. -/
theorem rate_bounds (op : GuaranteedOp) (bp : Nat) (h : provisioningRateOk op bp = true) :
    900 ≤ bp ∧ bp ≤ 5000 := by
  cases op <;> simp [provisioningRateOk] at h <;> omega

/-- Art. 31(5): the full ceiling provisioned at 9 % (EUR 4 810 410 000) fits within the budget
    cap. -/
theorem full_ceiling_at_9 : provisioning guaranteeCeiling 900 ≤ provisioningCap := by decide

/-- Art. 31(5): the full ceiling provisioned at 50 % would exceed the budget cap
    (counterexample: the cap binds the mix of operations). -/
theorem full_ceiling_at_50 : provisioningCap < provisioning guaranteeCeiling 5000 := by decide

/-- Art. 31(7): beneficiary of a guaranteed operation, for the source of its provisioning. -/
inductive GuaranteeBeneficiary where
  /-- A partner country in the geographic areas of Art. 4(2). -/
  | partnerCountry
  /-- A beneficiary listed in the relevant Annex to the IPA III Regulation. -/
  | ipaBeneficiary
  /-- A third country receiving a loan under Art. 10(2) of Regulation (Euratom) 2021/948. -/
  | euratomLoan
  deriving DecidableEq, Repr

/-- Art. 31(7): source of the provisioning. -/
inductive ProvisioningSource where
  /-- The geographic programmes of Art. 6(2)(a). -/
  | geographicEnvelope
  /-- The IPA III Regulation. -/
  | ipaIII
  /-- Regulation (Euratom) 2021/948. -/
  | euratom
  deriving DecidableEq, Repr

/-- Art. 31(7): who finances the provisioning of the External Action Guarantee. -/
def provisioningSource : GuaranteeBeneficiary → ProvisioningSource
  | .partnerCountry => .geographicEnvelope
  | .ipaBeneficiary => .ipaIII
  | .euratomLoan => .euratom

/-- Art. 31(8) second subparagraph (2026/995), Assumption 7: EFSD+ provisioning resources cover
    calls on the EFSD guarantee above EUR 10 million in 2025, 2026 and 2027. -/
def efsdCallCoveredByEfsdPlus (year call : Nat) : Bool :=
  decide (2025 ≤ year ∧ year ≤ 2027) && decide (eur 10000000 < call)

/-- Art. 35(3): instruments whose risks the External Action Guarantee covers. -/
inductive Instrument where
  | loan | guarantee | counterGuarantee | capitalMarket | otherFunding
  deriving DecidableEq, Repr

/-! ## Role of the EIB (Art. 36) -/

/-- Art. 2(11) and (12): kinds of counterpart. -/
inductive Counterpart where
  /-- Art. 2(11): a State. -/
  | sovereign
  /-- Art. 2(11): a public entity fully backed by an explicit State guarantee. -/
  | nonCommercialSubSovereign
  /-- Art. 2(12): a public entity without State guarantee, able to borrow at its own risk. -/
  | commercialSubSovereign
  /-- A private sector counterpart. -/
  | privateSector
  deriving DecidableEq, Repr

/-- Art. 36(5) first subparagraph: a sub-sovereign operation is commercial unless the EIB duly
    justifies otherwise and the Commission confirms. -/
def classifySubSovereign (justifiedByEib confirmedByCommission : Bool) : Counterpart :=
  if justifiedByEib && confirmedByCommission then .nonCommercialSubSovereign
  else .commercialSubSovereign

/-- Art. 36(1): the exclusive dedicated window covers sovereign and non-commercial
    sub-sovereign counterparts. -/
def inExclusiveWindow : Counterpart → Bool
  | .sovereign => true
  | .nonCommercialSubSovereign => true
  | _ => false

/-- Art. 36(1): who implements an operation; in the exclusive window the EIB, unless it cannot
    or decides not to, in which case other eligible counterparts. -/
inductive Implementer where
  | eibExclusive | otherCounterparts | openCompetition
  deriving DecidableEq, Repr

/-- Art. 36(1) and (2): the implementer of an operation with counterpart `c`. -/
def implementer (c : Counterpart) (eibDeclines : Bool) : Implementer :=
  if inExclusiveWindow c then (if eibDeclines then .otherCounterparts else .eibExclusive)
  else .openCompetition

/-- Art. 36(1): indicative minimum for the exclusive window, EUR 11 000 000 000. -/
def eibExclusiveMin : Nat := eur 11000000000

/-- Art. 36(3): indicative amount for the EIB dedicated windows, EUR 26 725 000 000. -/
def eibWindows : Nat := eur 26725000000

/-- Art. 36(1) second subparagraph (2026/995), Assumption 8: the EU guarantee covers 60 % of the
    net aggregate amount under the exclusive window. -/
def eibExclusiveCover (netAggregate : Nat) : Nat := netAggregate * 60 / 100

/-- Art. 36(6): an EIB operation in these windows is not covered when the Commission gives an
    unfavourable opinion under Art. 19 of the EIB Statute. -/
def eibOperationCovered (unfavourableOpinion : Bool) : Bool := !unfavourableOpinion

/-- Arts. 31(4) and 36(1), (3): the indicative EIB amounts are consistent with the ceiling. -/
theorem eib_amounts_ordered :
    eibExclusiveMin ≤ eibWindows ∧ eibWindows ≤ guaranteeCeiling := by decide

/-- Art. 36(5): without justification and confirmation, a sub-sovereign counterpart falls
    outside the exclusive window. -/
theorem subSovereign_default (j : Bool) :
    inExclusiveWindow (classifySubSovereign j false) = false := by
  cases j <;> rfl

/-! ## Contributions (Art. 37) -/

/-- Art. 37(1): kinds of contributor. -/
inductive Contributor where
  | memberState | eeaParty | thirdCountry | otherThirdParty
  deriving DecidableEq, Repr

/-- Art. 37(1): form of a contribution. -/
inductive ContributionForm where
  | guarantee | cash
  deriving DecidableEq, Repr

/-- Art. 37(1) and Assumption 9: which forms each contributor may use. -/
def formAllowed : Contributor → ContributionForm → Bool
  | .memberState, _ => true
  | .eeaParty, _ => true
  | _, .cash => true
  | _, .guarantee => false

/-- Art. 37(1) third subparagraph: contributions of third countries other than EEA parties and
    of other third parties need the opinion of the strategic board and the Commission's
    approval. -/
def needsBoardAndApproval : Contributor → Bool
  | .thirdCountry => true
  | .otherThirdParty => true
  | _ => false

/-- Art. 37(2) first subparagraph: guarantee contributions are at most 50 % of the Art. 31(4)
    amount. -/
def guaranteeContributionsOk (total : Nat) (ceiling : Nat := guaranteeCeiling) : Bool :=
  decide (100 * total ≤ 50 * ceiling)

/-- Art. 37(2) second subparagraph: guarantee contributions of Member States and EEA parties are
    called only once the budget funding and the cash contributions are used up. -/
def guaranteeContributionsCallable (budgetAndCashLeft : Nat) : Bool := budgetAndCashLeft == 0

/-- Art. 37(2): the cap on guarantee contributions is EUR 26 724 500 000. -/
theorem contribution_cap :
    guaranteeContributionsOk (eur 26724500000) = true
      ∧ guaranteeContributionsOk (eur 26724500000 + 1) = false := by decide

/-! ## Reporting, evaluation and delegated acts (Arts. 41, 42, 44) -/

/-- Art. 41(4): the annual report for year `y` is due by 30 November, from 2022. -/
def annualReportDue (y : Nat) : Option Date :=
  if 2022 ≤ y then some ⟨y, 11, 30⟩ else none

/-- Art. 42(2): mid-term evaluation by 31 December 2024. -/
def midTermEvaluationDue : Date := ⟨2024, 12, 31⟩

/-- Art. 42(5): the External Action Guarantee is evaluated by 31 December 2024 and every three
    years thereafter. -/
def isGuaranteeEvaluationYear (y : Nat) : Bool := decide (2024 ≤ y) && (y - 2024) % 3 == 0

/-- Art. 42(5): the `k`-th External Action Guarantee evaluation is due by 31 December of
    2024 + 3k. -/
def guaranteeEvaluationDue (k : Nat) : Date := ⟨2024 + 3 * k, 12, 31⟩

/-- Art. 42(5): every due date falls in an evaluation year. -/
theorem guaranteeEvaluation_years (k : Nat) :
    isGuaranteeEvaluationYear (guaranteeEvaluationDue k).year = true := by
  simp [isGuaranteeEvaluationYear, guaranteeEvaluationDue]

/-- Art. 44(6): end of the objection period, two months after notification, extended by two
    months at the initiative of the European Parliament or the Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Art. 44(6): the objection period ends on or after the notification. -/
theorem notified_le_objectionEnd {d : Date} (hd : d.Valid) (extended : Bool) :
    d ≤ objectionPeriodEnd d extended :=
  Date.toDays_le_addMonths hd _

end EuLaw.Programmes.NDICI
