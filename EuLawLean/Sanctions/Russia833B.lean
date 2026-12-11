import EuLawLean.Sanctions.Russia833

/-!
# Regulation (EU) No 833/2014: the remaining operative articles

Second part of the model of Council Regulation (EU) No 833/2014 of 31 July 2014 concerning
restrictive measures in view of Russia's actions destabilising the situation in Ukraine
(OJ L 229, 31.7.2014, p. 1), ELI: http://data.europa.eu/eli/reg/2014/833/oj. The first part,
`EuLawLean/Sanctions/Russia833.lean`, models the export and import bans by annex, the oil price
cap, Arts. 2e, 5a to 5g, 5n, 5r, 2f, the duties, Arts. 10 to 13; this file models what it left
out and reuses its definitions (`Service`, `ExportList`, `MirrorCriteria`, `crudeCapOn`,
`authorisationNoticeDeadline`, `divestmentEnd`, `lngLongTermStart`).

## Text used

Consolidated version 02014R0833-20261127 (after Council Regulation (EU) 2026/2632, M44),
retrieved from CELLAR on 11 December 2026. A CELLAR query on 11 December 2026 found no act
amending Regulation 833/2014 adopted after Regulation 2026/2632 (the last ones: 2026/1805 of
16 July 2026, 2026/1848 of 23 July 2026, 2026/2632 of 25 November 2026).

## Status of the articles in the brief (all still in force, none deleted)

Every article listed for this file exists in the current text. Paragraphs deleted by earlier
packages (for example Art. 3a(4) old text, Art. 3i(3b), (3ca), (3cb), 3ea(5) points, 5aa(2),
(2b), (2d), (3)(c), (3)(h), 5k(2a), 5p(2)) are not modelled. Spent but still printed: the
wind-downs of Arts. 3r(6), 3t(3), 3u(3), 5aa(2a) to (2e), 5ac(3) and (7), 5ad(3)(d), (e),
5ah(6), 5k(4), 5m(3), (5)(a); they are modelled with their dates. Not yet applicable:
Art. 3qa(4) to (9) (only from the date of a future Council Regulation, Art. 3qa(10); the review
due by 25 October 2026 has produced no such Regulation by 11 December 2026), Art. 5ae(2a) for
entry 1 of Part D of Annex XLVII (from 25 January 2027).

Also modelled here, to close the gaps of the first part: Art. 3k(1a), (1b), (5) to (6)
(transit of Annex XXXVII goods and the CN-specific derogations), Art. 3nb (temporary storage
of Russian oil), Art. 3sa (ice-breakers and LNG tankers), Art. 5bc (third-country
crypto-asset providers), Art. 5sa (misappropriated IP rights), Art. 6a and 2d(3) (denials and
consultation), Art. 11(2), (2a), (2b) and 11ca, Art. 12d (pilot services), Art. 12e (customs
release), Art. 12f (exports to third countries listed in Annex XXXIII). Arts. 2c, 2d(1), (2),
(4), 3na, 6, 7, 9, 12a and 12c are procedural (forms, information exchange, data protection,
contact points, the Commission's powers to amend Annexes I and IX) and have no computable
content beyond the two-week notices already modelled.

## Assumptions

* Membership in an annex (vessels, entities, ports, zones, crypto-assets), the CN code of goods
  and the competent authority's determinations ("strictly necessary", "reasonable cause to
  suspect") are inputs.
* "After" a date is strictly after; "as of", "from" a date includes it; "until" a date
  includes it; "before" a date is strictly before.
* Shares are in basis points (2 500 = 25 %), amounts in tonnes or euro cents, times in hours.
* Where a paragraph lists an exception for "paragraph 1" only, it is not extended to other
  paragraphs (Art. 3l(2) does not cover the trailer rule of Art. 3l(1a); Art. 3r(8) covers
  only the related services of Art. 3r(2)); the other reading is stated where it matters.

The annex lists themselves are not modelled.
-/

namespace EuLaw.Sanctions.Russia833B

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Sanctions.Russia833

/-! ## Common building blocks -/

theorem nle {a b : Date} (h : a < b) : ¬ b ≤ a := by
  show ¬ b.toDays ≤ a.toDays
  have : a.toDays < b.toDays := h
  omega

theorem nlt {a b : Date} (h : a ≤ b) : ¬ b < a := by
  show ¬ b.toDays < a.toDays
  have : a.toDays ≤ b.toDays := h
  omega

theorem dlt (a b : Date) : (a < b) = (a.toDays < b.toDays) := rfl
theorem dle (a b : Date) : (a ≤ b) = (a.toDays ≤ b.toDays) := rfl

/-- A wind-down clause: the prohibition does not apply to the execution until `endDate`
    (inclusive) of contracts concluded before `cutoff`, or of ancillary contracts necessary
    for their execution. -/
structure WindDown where
  cutoff : Date
  endDate : Date
  deriving Repr

/-- The contract benefits from the wind-down on the date of execution. -/
def WindDown.covers (w : WindDown) (concluded executed : Date) : Bool :=
  decide (concluded < w.cutoff) && decide (executed ≤ w.endDate)

/-- No wind-down after its end date. -/
theorem WindDown.expired (w : WindDown) {c e : Date} (h : w.endDate < e) :
    w.covers c e = false := by
  simp [WindDown.covers, nle h]

/-- A contract concluded on or after the cutoff never benefits. -/
theorem WindDown.late_contract (w : WindDown) {c e : Date} (h : w.cutoff ≤ c) :
    w.covers c e = false := by
  simp [WindDown.covers, nlt h]

/-- Art. 3r(6): contracts before 25 June 2024, until 26 March 2025. -/
def wd3r : WindDown := ⟨⟨2024, 6, 25⟩, ⟨2025, 3, 26⟩⟩
/-- Art. 3t(3) (crude oil projects): before 25 February 2025, until 26 May 2025. -/
def wd3t : WindDown := ⟨⟨2025, 2, 25⟩, ⟨2025, 5, 26⟩⟩
/-- Art. 3u(3): before 25 June 2024, until 26 July 2024. -/
def wd3u : WindDown := ⟨⟨2024, 6, 25⟩, ⟨2024, 7, 26⟩⟩
/-- Art. 3i(3be): goods of that list, before 24 April 2026, until 25 July 2026. -/
def wd3iApril : WindDown := ⟨⟨2026, 4, 24⟩, ⟨2026, 7, 25⟩⟩
/-- Art. 3i(3bf): CN 7403 19, before 24 April 2026, until 25 January 2027. -/
def wd3iCopper : WindDown := ⟨⟨2026, 4, 24⟩, ⟨2027, 1, 25⟩⟩
/-- Art. 3i(3bg): goods of that list, before 24 July 2026, until 25 October 2026. -/
def wd3iJuly : WindDown := ⟨⟨2026, 7, 24⟩, ⟨2026, 10, 25⟩⟩
/-- Arts. 5ac(3), 5ad(3)(d): entities listed by Regulation 2025/2033, contracts before
    24 October 2025, until 25 April 2026. -/
def wd2025_2033 : WindDown := ⟨⟨2025, 10, 24⟩, ⟨2026, 4, 25⟩⟩
/-- Art. 5ah(6): before 24 October 2025, until 25 January 2026. -/
def wd5ah : WindDown := ⟨⟨2025, 10, 24⟩, ⟨2026, 1, 25⟩⟩
/-- Art. 5k(4): before 9 April 2022, until 10 October 2022. -/
def wd5k : WindDown := ⟨⟨2022, 4, 9⟩, ⟨2022, 10, 10⟩⟩

/-- All wind-downs of this file. -/
def windDowns : List WindDown :=
  [wd3r, wd3t, wd3u, wd3iApril, wd3iCopper, wd3iJuly, wd2025_2033, wd5ah, wd5k]

/-- Every wind-down ends after its contract cutoff. -/
theorem windDowns_ordered : windDowns.all (fun w => decide (w.cutoff < w.endDate)) = true := by
  decide

/-- Art. 3i(3bf): the copper cathode wind-down outlasts the general April 2026 one. -/
theorem copper_outlasts_april : wd3iApril.endDate < wd3iCopper.endDate ∧
    wd3iApril.cutoff = wd3iCopper.cutoff := by decide

/-- Purposes that the transaction bans of Arts. 5aa to 5ah, 5bb and 5h exempt by law (each
    article lists its own subset, see `exemptUnder`). -/
inductive TxPurpose where
  /-- Purchase, import or transport of natural gas, titanium, aluminium, copper, nickel,
      palladium and iron ore into the Union, EEA, Switzerland or the Western Balkans. -/
  | gasMetals
  /-- Purchase, import or transport of oil, unless prohibited under Art. 3m or 3n. -/
  | oil
  /-- Energy projects outside Russia with an Annex XIX entity as minority shareholder. -/
  | foreignEnergyProject
  /-- Electronic communications, data centres, call centres (Art. 5aa(3)(e)). -/
  | telecom
  /-- Pharmaceutical, medical, agricultural and food products, allowed under the Regulation. -/
  | pharmaFood
  /-- Access to proceedings in a Member State, recognition or enforcement there. -/
  | judicial
  /-- Recovery of damages under Art. 11a or 11b, or Art. 11a of Regulation 269/2014. -/
  | damages
  | humanitarian
  /-- Diplomatic and consular representations, international organisations. -/
  | diplomatic
  /-- Repayment of a debt due to a Union national or entity. -/
  | debtToUnion
  | pension
  /-- Payments from or to the Jewish Claims Conference. -/
  | claimsConference
  /-- Made by Member State nationals resident in third countries (Art. 5ac(5)(h)). -/
  | nationalInThirdCountry
  /-- Made by Member State nationals resident in Russia since before 24 February 2022. -/
  | nationalInRussiaSince2022
  | historicalResponsibility
  /-- Dependent on a listed entity providing correspondent banking (Art. 5ac(6)(e)). -/
  | correspondentBanking
  /-- Payment under a loan agreement concluded by a Member State (Art. 5ac(6)(f)). -/
  | memberStateLoan
  /-- Reasonable professional fees for legal services (Art. 5h(1a)(i)). -/
  | legalFees
  /-- State-funded intermediate organisations for foreign cultural policy (Art. 5h(1a)(j)). -/
  | culturalPolicy
  /-- Implementation of authorisations under Art. 6b(5j) of Regulation 269/2014. -/
  | assetFreezeAuthorisation
  | civilNuclear
  /-- Seaborne oil of third-country origin and owner, only loaded in or transiting Russia. -/
  | nonRussianTransitOil
  /-- Coal (CN 2701) of third-country origin and owner, only loaded in or transiting Russia. -/
  | nonRussianCoal
  /-- Refuge, emergency port call, saving life at sea, urgent prevention, natural disasters
      (or an emergency landing, take-off or overflight). -/
  | emergency
  /-- Meetings seeking a solution to the war (Art. 5ae(4)(b)). -/
  | peaceTalks
  /-- Personal travel to and from Russia (Art. 5ae(4)(e)). -/
  | personalTravel
  /-- Slabs and CN 7224 90 via entry 7 of Part A of Annex XLVII (Art. 5ae(3)(h)). -/
  | slabsPort
  | other
  deriving DecidableEq, Repr

/-- The transaction bans with exemptions by purpose. -/
inductive TxBan where
  /-- Art. 5aa(1), Annex XIX state-owned entities (carve-outs for entries 4 and 6 apart). -/
  | annexXIX
  /-- Art. 5ab, Annex XLIII (Russian anti-sanctions claimants). -/
  | annexXLIII
  /-- Art. 5ac(1), connection to SPFS and other Russian messaging systems. -/
  | spfs
  /-- Art. 5ac(2), Annex XLIV users of SPFS outside Russia. -/
  | annexXLIV
  /-- Art. 5ad, Annex XLV third-country banks, crypto and payment providers, enablers. -/
  | annexXLV
  /-- Art. 5ae(1), ports and locks of Parts A and C of Annex XLVII. -/
  | port
  /-- Art. 5ae(2), airports of Part B of Annex XLVII. -/
  | airport
  /-- Art. 5ae(2a), refineries of Part D of Annex XLVII. -/
  | refinery
  /-- Art. 5ag, the Russian Direct Investment Fund. -/
  | rdif
  /-- Art. 5ah(5), special economic zones of Annex LII. -/
  | zone
  /-- Art. 5ai, Annex LIV (beneficiaries of Decree No 302). -/
  | annexLIV
  /-- Art. 5aj, Annex LV (enforcers of Russian judgments). -/
  | annexLV
  /-- Art. 5ba, Annex LIII crypto-assets and digital currencies. -/
  | annexLIII
  /-- Art. 5bb, crypto-asset service providers established in Russia. -/
  | russianCasp
  /-- Art. 5bc, crypto-asset service providers in Annex LVII third countries. -/
  | thirdCountryCasp
  /-- Art. 5h, Annex XIV banks. -/
  | annexXIV
  /-- Art. 5sa, Annex LVI (misappropriation of IP rights). -/
  | annexLVI
  deriving DecidableEq, Repr

open TxPurpose in
/-- The purposes exempt by law under each ban: Arts. 5aa(3)(a), (aa), (b), (e), (f), (g);
    5ab(2); 5ac(5); 5ac(6); 5ad(3)(a) to (c); 5ae(3); 5ae(4); 5ah(5); 5ai(2); 5aj(3);
    5bb(2); 5bc(3) (residents, see `nationalInThirdCountry`); 5h(1a) (point (f) is dated,
    see `annexXIVProhibited`). Arts. 5ae(2a), 5ag, 5ba and 5sa exempt nothing by law. -/
def exemptUnder : TxBan → TxPurpose → Bool
  | .annexXIX, p => p == gasMetals || p == oil || p == foreignEnergyProject || p == telecom
      || p == pharmaFood || p == judicial
  | .annexXLIII, p | .annexLIV, p | .annexLV, p => p == pharmaFood || p == judicial || p == damages
  | .spfs, p => p == gasMetals || p == oil || p == pharmaFood || p == debtToUnion || p == pension
      || p == claimsConference || p == diplomatic || p == nationalInThirdCountry
      || p == historicalResponsibility
  | .annexXLIV, p => p == pharmaFood || p == judicial || p == humanitarian || p == debtToUnion
      || p == correspondentBanking || p == memberStateLoan
  | .annexXLV, p => p == pharmaFood || p == judicial || p == humanitarian
  | .port, p => p == emergency || p == humanitarian || p == gasMetals || p == oil
      || p == pharmaFood || p == nonRussianTransitOil || p == civilNuclear || p == nonRussianCoal
      || p == slabsPort
  | .airport, p => p == humanitarian || p == peaceTalks || p == emergency || p == diplomatic
      || p == personalTravel || p == pharmaFood || p == civilNuclear
  | .zone, p => p == emergency || p == gasMetals || p == oil || p == nonRussianTransitOil
  | .russianCasp, p => p == diplomatic || p == nationalInRussiaSince2022
  | .thirdCountryCasp, p => p == nationalInThirdCountry
  | .annexXIV, p => p == diplomatic || p == nationalInRussiaSince2022 || p == pharmaFood
      || p == judicial || p == humanitarian || p == assetFreezeAuthorisation
      || p == historicalResponsibility || p == legalFees || p == culturalPolicy
  | .refinery, _ | .rdif, _ | .annexLIII, _ | .annexLVI, _ => false

/-- Arts. 5ae(2a), 5ag, 5ba, 5sa: no exemption by law at all. -/
theorem no_exemption (b : TxBan) (hb : b = .refinery ∨ b = .rdif ∨ b = .annexLIII ∨ b = .annexLVI)
    (p : TxPurpose) : exemptUnder b p = false := by
  rcases hb with h | h | h | h <;> subst h <;> rfl

/-- Access to Member State courts is exempt under Arts. 5ab, 5ac(2), 5ad, 5ai, 5aj and 5h, but
    not for the SPFS connection ban of Art. 5ac(1). -/
theorem judicial_not_spfs : exemptUnder .spfs .judicial = false ∧
    exemptUnder .annexXLIV .judicial = true ∧ exemptUnder .annexXLV .judicial = true := by decide

/-- Humanitarian purposes are exempt for the banks of Annexes XIV, XLIV and XLV, but not for the
    Annex XLIII claimants (Art. 5ab(2) has no humanitarian point). -/
theorem humanitarian_not_5ab : exemptUnder .annexXLIII .humanitarian = false ∧
    exemptUnder .annexXIV .humanitarian = true := by decide

/-- The account-closing derogation of Arts. 5ac(8), 5ad(4) and 5h(3). -/
structure FundsWithdrawal where
  /-- The account holder is a national of a Member State, EEA country or Switzerland, or a
      natural person with a residence permit there. -/
  eligibleHolder : Bool
  /-- Date on which the bank was included in the Annex. -/
  includedOn : Date
  /-- Date of application indicated in the Annex for that bank. -/
  applicationDate : Date
  requestedOn : Date
  /-- (a): necessary to terminate operations, contracts or agreements with the bank. -/
  terminates : Bool := true
  /-- (c): funds go to a Union institution, or a third-country institution owned or controlled
      by one. -/
  unionDestination : Bool := true
  grantedOn : Date
  /-- Last day of validity of the authorisation. -/
  validUntil : Date

/-- Arts. 5ac(8), 5ad(4), 5h(3): only for banks included on or after 24 July 2026. -/
def withdrawalInclusionCutoff : Date := ⟨2026, 7, 24⟩

/-- Arts. 5ac(8), 5ad(4), 5h(3): the authorisation may lawfully be granted: request within three
    months of the date of application, validity at most three months. -/
def FundsWithdrawal.authorisable (w : FundsWithdrawal) : Bool :=
  w.eligibleHolder && decide (withdrawalInclusionCutoff ≤ w.includedOn) && w.terminates
    && w.unionDestination && decide (w.requestedOn ≤ w.applicationDate.addMonths 3)
    && decide (w.validUntil ≤ w.grantedOn.addMonths 3)

/-- A bank listed before 24 July 2026 gives rise to no account-closing derogation. -/
theorem withdrawal_old_listing (w : FundsWithdrawal) (h : w.includedOn < withdrawalInclusionCutoff) :
    w.authorisable = false := by
  simp [FundsWithdrawal.authorisable, nle h]

/-! ## Energy sector investment (Art. 3a) -/

/-- Art. 3a(1) energy sector, 3a(2) mining and quarrying sector. -/
inductive Sector3a where
  | energy | mining
  deriving DecidableEq, Repr

/-- Art. 3a(1)(a) to (d), 3a(2)(a) to (d). -/
inductive Activity3a where
  /-- (a) acquire a new or extend an existing participation. -/
  | participation
  /-- (b) new loan or credit, or other financing including equity capital. -/
  | financing
  /-- (c) create a new joint venture. -/
  | jointVenture
  /-- (d) investment services directly related to (a) to (c). -/
  | investmentServices
  deriving DecidableEq, Repr

/-- Art. 3a(3), (3a), (3b): authorisation grounds. -/
inductive Ground3a where
  /-- (3)(a) critical energy supply in the Union, transport of gas and oil into the Union. -/
  | criticalEnergySupply
  /-- (3)(b) the target is owned by an entity incorporated in a Member State. -/
  | unionOwnedTarget
  /-- (3a) deep-water offshore gas project in the Mediterranean. -/
  | mediterraneanGas
  /-- (3b) mining for materials of Annex XXX. -/
  | annexXXXMaterials
  deriving DecidableEq, Repr

/-- An investment in a Russian (or other third-country) entity operating in Russia. -/
structure Investment3a where
  sector : Sector3a
  activity : Activity3a
  /-- Participation or joint venture: new or extended (holding an existing one is not
      caught). -/
  newOrExtended : Bool := true
  ground : Option Ground3a := none
  /-- (3a): an Annex XIX entity became a minority shareholder of the project on this date. -/
  xixMinoritySince : Option Date := none
  /-- (3a): it remains a minority shareholder. -/
  xixStillMinority : Bool := false
  /-- (3a): the project is solely or jointly controlled or operated by a Member State
      company. -/
  msControlled : Bool := false

/-- Art. 3a(3a): before 31 October 2017. -/
def mediterraneanCutoff : Date := ⟨2017, 10, 31⟩

/-- Art. 3a(3), (3a), (3b): the ground fits the investment. -/
def Investment3a.authorisable (i : Investment3a) : Bool :=
  match i.ground with
  | some .criticalEnergySupply | some .unionOwnedTarget => i.sector == .energy
  | some .mediterraneanGas =>
      i.sector == .energy && i.activity == .financing && i.xixStillMinority && i.msControlled
        && (match i.xixMinoritySince with
            | some d => decide (d < mediterraneanCutoff) | none => false)
  | some .annexXXXMaterials => i.sector == .mining
  | none => false

/-- Art. 3a(1), (2): the activity is prohibited (an authorised activity is taken to have been
    authorised on the ground given). -/
def Investment3a.prohibited (i : Investment3a) : Bool :=
  let caught := match i.activity with
    | .participation | .jointVenture => i.newOrExtended
    | _ => true
  caught && !i.authorisable

/-- Art. 3a(1)(a): keeping an existing participation unchanged is not caught. -/
theorem existing_participation_free (i : Investment3a) (ha : i.activity = .participation)
    (hn : i.newOrExtended = false) : i.prohibited = false := by
  simp [Investment3a.prohibited, ha, hn]

/-- Art. 3a(3) derogates from paragraph 1 only: no energy-supply ground for mining. -/
theorem mining_no_energy_ground (i : Investment3a) (hs : i.sector = .mining)
    (hg : i.ground = some .criticalEnergySupply) (hact : i.activity = .financing) :
    i.prohibited = true := by
  simp [Investment3a.prohibited, Investment3a.authorisable, hs, hg, hact]

/-- Art. 3a(3a) covers only financing (point (b) of paragraph 1), never a new participation. -/
theorem mediterranean_only_financing (i : Investment3a) (hg : i.ground = some .mediterraneanGas)
    (ha : i.activity = .participation) (hn : i.newOrExtended = true) : i.prohibited = true := by
  simp [Investment3a.prohibited, Investment3a.authorisable, hg, ha, hn]

/-! ## Aviation (Arts. 3d, 3e) -/

/-- An aircraft movement (landing in, taking off from or overflying the Union). -/
structure Flight where
  /-- Operated by a Russian air carrier, including as marketing carrier. -/
  russianCarrier : Bool := false
  russianRegistered : Bool := false
  /-- Non-Russian-registered but owned, chartered or controlled by a Russian person. -/
  russianControlled : Bool := false
  /-- Non-scheduled, with a Russian person effectively determining time or place. -/
  nonScheduledRussianDetermines : Bool := false
  /-- Art. 3d(1b): an Annex XLVI air carrier, or an entity it owns or controls. -/
  annexXLVI : Bool := false
  /-- Maximum seating capacity. -/
  seats : Nat := 180
  /-- Maximum take-off mass, kg. -/
  mtomKg : Nat := 70000
  /-- Private, non-commercial, non-corporate, within the Union, recreational or private pilot
      training with a Union provider. -/
  privateRecreational : Bool := false
  /-- Art. 3d(2). -/
  emergency : Bool := false
  /-- Art. 3d(3): authorised for humanitarian or other consistent purposes. -/
  authorised : Bool := false
  /-- Art. 3d(3a): unmanned, open category, private recreational, authorised. -/
  unmannedAuthorised : Bool := false

/-- Art. 3d(1), last sentence: at most 4 seats, at most 2 000 kg, private recreational use. -/
def Flight.lightAircraft (f : Flight) : Bool :=
  decide (f.seats ≤ 4) && decide (f.mtomKg ≤ 2000) && f.privateRecreational

/-- Art. 3d(1). -/
def Flight.para1 (f : Flight) : Bool :=
  (f.russianCarrier || f.russianRegistered || f.russianControlled
    || f.nonScheduledRussianDetermines) && !f.lightAircraft

/-- Art. 3d(1), (1b), (2), (3), (3a): the flight is prohibited. The derogation of (3a)
    concerns paragraph 1 only. -/
def Flight.banned (f : Flight) : Bool :=
  (f.para1 || f.annexXLVI) && !f.emergency && !f.authorised
    && !(f.unmannedAuthorised && !f.annexXLVI)

/-- Art. 3e(1): the Network Manager rejects the flight plans of prohibited flights. -/
def flightPlanRejected (f : Flight) : Bool := f.banned

/-- Art. 3d(1): a four-seat 1 200 kg aircraft of a Russian owner flying for leisure in the
    Union is not caught. -/
theorem light_aircraft_free (f : Flight) (h4 : f.seats ≤ 4) (hm : f.mtomKg ≤ 2000)
    (hp : f.privateRecreational = true) (hx : f.annexXLVI = false) : f.banned = false := by
  simp [Flight.banned, Flight.para1, Flight.lightAircraft, h4, hm, hp, hx]

/-- Art. 3d(1b): the light aircraft exception of paragraph 1 does not help an Annex XLVI
    carrier. -/
theorem annexXLVI_no_light_exception (f : Flight) (hx : f.annexXLVI = true)
    (he : f.emergency = false) (ha : f.authorised = false) : f.banned = true := by
  simp [Flight.banned, hx, he, ha]

/-- Art. 3d(2): an emergency landing is never prohibited. -/
theorem emergency_landing_free (f : Flight) (h : f.emergency = true) : f.banned = false := by
  simp [Flight.banned, h]

/-- A timestamp in hours. -/
def stamp (d : Date) (hour : Nat) : Nat := d.toDays * 24 + hour

/-- Art. 3d(5): non-scheduled flights between Russia and the Union are notified at least
    48 hours in advance. -/
def nonScheduledNoticeOk (notified departure : Nat) : Bool := decide (notified + 48 ≤ departure)

/-! ## Ports and vessels (Arts. 3ea, 3eb, 3ec) -/

/-- Art. 3ea(3): what counts as a vessel (except for paragraph 1a). -/
inductive VesselKind where
  /-- (a) a ship within the scope of the international conventions, replicas included. -/
  | ship
  /-- (b) a yacht: length in centimetres, carries cargo, number of passengers. -/
  | yacht (lengthCm : Nat) (cargo : Bool) (passengers : Nat)
  /-- (c) recreational craft or personal watercraft (Directive 2013/53/EU). -/
  | recreational
  /-- Anything else (for example a yacht under 15 metres that is not recreational craft). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3ea(3)(b): 15 metres or more, no cargo, at most 12 passengers. -/
def VesselKind.isVessel : VesselKind → Bool
  | .ship | .recreational => true
  | .yacht l c p => decide (1500 ≤ l) && !c && decide (p ≤ 12)
  | .other => false

/-- Art. 3ea(1). -/
inductive Facility where
  | port | lock
  deriving DecidableEq, Repr

/-- Art. 3ea(5) to (5c): authorisation grounds. -/
inductive Ground3ea where
  /-- (5)(a) gas, oil, metals, Annex XXIV chemical and iron products into the Union. -/
  | energyMetals
  /-- (5)(b) pharmaceutical, medical, agricultural and food products. -/
  | pharmaFood
  /-- (5)(c). -/
  | humanitarian
  /-- (5)(d) nuclear fuel and goods for civil nuclear capabilities. -/
  | nuclear
  /-- (5a) reflagged before 16 April 2022, Russian flag required by contract, renewable energy
      projects. -/
  | renewable
  /-- (5b) bareboat charter. -/
  | bareboat
  /-- (5c) abandoned and sold by force. -/
  | abandoned
  deriving DecidableEq, Repr

/-- A request for access to a port or lock in the Union. -/
structure PortCall where
  kind : VesselKind := .ship
  facility : Facility := .port
  date : Date
  russianFlag : Bool := false
  /-- Art. 3ea(1a): certified by the Russian Maritime Register of Shipping. -/
  rmrsCertified : Bool := false
  /-- Art. 3ea(2): date on which the vessel left the Russian flag or register. -/
  reflaggedOn : Option Date := none
  /-- Art. 3ea(1): access to a lock to leave the Union. -/
  leavingUnion : Bool := false
  /-- Art. 3ea(4): refuge, emergency port call, saving life at sea. -/
  emergency : Bool := false
  ground : Option Ground3ea := none
  /-- (5a)(a). -/
  flagRequiredByContract : Bool := false
  /-- (5a)(b). -/
  renewableProject : Bool := false
  /-- (5b)(a): initial bareboat charter registration date. -/
  bareboatSince : Option Date := none
  /-- (5b)(b): date the Member State flag was resumed. -/
  resumedMsFlagOn : Option Date := none
  /-- (5b)(c): owned, chartered, operated or controlled by a Russian. -/
  russianControlled : Bool := false
  /-- (5c)(a), (b): declared abandoned, forced sale. -/
  abandonedOn : Option Date := none
  forcedSaleOn : Option Date := none
  /-- (5c)(c). -/
  inMemberStateAtSale : Bool := false

/-- Art. 3ea(1), (2): 24 February 2022. -/
def warStart : Date := ⟨2022, 2, 24⟩
/-- Art. 3ea(1): ports after 16 April 2022. -/
def portBanAfter : Date := ⟨2022, 4, 16⟩
/-- Art. 3ea(1): locks after 29 July 2022. -/
def lockBanAfter : Date := ⟨2022, 7, 29⟩
/-- Art. 3ea(1a): after 8 April 2023. -/
def rmrsBanAfter : Date := ⟨2023, 4, 8⟩

/-- `d` is a date strictly before `c`, if present. -/
def optBefore (d : Option Date) (c : Date) : Bool :=
  match d with
  | some x => decide (x < c)
  | none => false

/-- Art. 3ea(2): the vessel is treated as Russian-flagged. -/
def PortCall.treatedRussian (p : PortCall) : Bool :=
  p.russianFlag || (match p.reflaggedOn with | some r => decide (warStart < r) | none => false)

/-- Art. 3ea(1) and (1a): the access falls under a prohibition. -/
def PortCall.para1 (p : PortCall) : Bool :=
  p.kind.isVessel && p.treatedRussian &&
    (match p.facility with
     | .port => decide (portBanAfter < p.date)
     | .lock => decide (lockBanAfter < p.date) && !p.leavingUnion)

def PortCall.para1a (p : PortCall) : Bool :=
  p.rmrsCertified && decide (rmrsBanAfter < p.date) && !(p.facility == .lock && p.leavingUnion)

/-- Art. 3ea(5) to (5c): the authorisation is lawful. The grounds of (5a) to (5c) derogate
    from paragraph 2 only: not for a vessel still flying the Russian flag or certified by the
    Russian Register. -/
def PortCall.authorisable (p : PortCall) : Bool :=
  let para2Only := !p.russianFlag && !p.para1a
  match p.ground with
  | some .energyMetals | some .pharmaFood | some .humanitarian | some .nuclear => true
  | some .renewable => para2Only && optBefore p.reflaggedOn portBanAfter
      && p.flagRequiredByContract && p.renewableProject
  | some .bareboat => para2Only && optBefore p.bareboatSince warStart
      && optBefore p.resumedMsFlagOn ⟨2023, 1, 31⟩ && !p.russianControlled
  | some .abandoned => para2Only && optBefore p.reflaggedOn portBanAfter
      && optBefore p.abandonedOn warStart && optBefore p.forcedSaleOn warStart
      && p.inMemberStateAtSale
  | none => false

/-- Art. 3ea: access is prohibited. -/
def PortCall.prohibited (p : PortCall) : Bool :=
  (p.para1 || p.para1a) && !p.emergency && !p.authorisable

/-- Art. 3ea(3)(b): a 12-metre motor yacht under the Russian flag that is not recreational
    craft and not certified by the Russian Register is outside the port ban. -/
theorem short_yacht_outside (p : PortCall) (hk : p.kind = .yacht 1200 false 6)
    (hr : p.rmrsCertified = false) : p.prohibited = false := by
  simp [PortCall.prohibited, PortCall.para1, PortCall.para1a, VesselKind.isVessel, hk, hr]

/-- Art. 3ea(1): a Russian vessel may always use a lock to leave the Union. -/
theorem leaving_by_lock (p : PortCall) (hf : p.facility = .lock) (hl : p.leavingUnion = true) :
    p.prohibited = false := by
  simp [PortCall.prohibited, PortCall.para1, PortCall.para1a, hf, hl]

/-- Art. 3ea(5b): the bareboat derogation is never available to a vessel still under the
    Russian flag. -/
theorem bareboat_needs_reflag (p : PortCall) (hf : p.russianFlag = true)
    (hg : p.ground = some .bareboat) (hv : p.kind.isVessel = true) (hp : p.facility = .port)
    (hd : portBanAfter < p.date) (he : p.emergency = false) : p.prohibited = true := by
  simp [PortCall.prohibited, PortCall.para1, PortCall.treatedRussian, PortCall.authorisable,
    hf, hg, hv, hp, hd, he]

/-- Art. 3ea(2): a vessel that left the Russian flag on or before 24 February 2022, and is not
    certified by the Russian Register, is not caught. -/
theorem early_reflag_free (p : PortCall) {r : Date} (hf : p.russianFlag = false)
    (hr : p.reflaggedOn = some r) (hle : r ≤ warStart) (hc : p.rmrsCertified = false) :
    p.prohibited = false := by
  simp [PortCall.prohibited, PortCall.para1, PortCall.para1a, PortCall.treatedRussian, hf, hr,
    nlt hle, hc]

/-- Arts. 3eb(1), 3ec(1): as of 24 July 2023. -/
def stsAisStart : Date := ⟨2023, 7, 24⟩

/-- A port call subject to Arts. 3eb and 3ec. -/
structure TankerCall where
  date : Date
  /-- Art. 3eb(1): ship-to-ship transfers on the voyage, reasonable cause to suspect a breach
      of Art. 3m(1), (2) or 3n(1), (4). -/
  stsSuspected : Bool := false
  /-- Art. 3eb(2): a ship-to-ship transfer in the EEZ or within 12 nautical miles. -/
  stsInEez : Bool := false
  /-- Hours of advance notice given of that transfer. -/
  stsNoticeHours : Nat := 0
  /-- Art. 3ec(1): reasonable cause to suspect AIS disabled in breach of SOLAS V/19 2.4. -/
  aisSuspected : Bool := false
  /-- Art. 3ec(1): carrying crude oil or petroleum products subject to Arts. 3m, 3n. -/
  cappedCargo : Bool := false
  /-- Arts. 3eb(3), 3ec(2). -/
  emergency : Bool := false
  /-- Arts. 3eb(4), 3ec(3): authorised for humanitarian purposes. -/
  humanitarianAuthorised : Bool := false

/-- Arts. 3eb, 3ec: access is refused. Assumption: Art. 3eb(2), which has no date of its own,
    applies from the same date as paragraph 1. -/
def TankerCall.refused (t : TankerCall) : Bool :=
  decide (stsAisStart ≤ t.date)
    && (t.stsSuspected || (t.stsInEez && decide (t.stsNoticeHours < 48))
        || (t.aisSuspected && t.cappedCargo))
    && !t.emergency && !t.humanitarianAuthorised

/-- Art. 3eb(2): a transfer notified 48 hours ahead, with no suspicion, does not bar access. -/
theorem sts_notified_ok (t : TankerCall) (hs : t.stsSuspected = false) (hn : 48 ≤ t.stsNoticeHours)
    (ha : t.aisSuspected = false) : t.refused = false := by
  have : ¬ t.stsNoticeHours < 48 := by omega
  simp [TankerCall.refused, hs, this, ha]

/-! ## Imports of Annex XXI goods (Art. 3i) -/

/-- Annex XXI goods with a special rule in Art. 3i. -/
inductive Goods3i where
  /-- Any Annex XXI good without a special rule. -/
  | generic
  /-- CN 2901 10 00 (ethane and other saturated acyclic hydrocarbons) into Hungary, (3bc). -/
  | hydrocarbonHungary
  /-- The CN codes of (3be). -/
  | aprilList
  /-- CN 7403 19 (3bf). -/
  | copper740319
  /-- The CN codes of (3bg). -/
  | julyList
  /-- CN 7601 unwrought aluminium (3ch). -/
  | aluminium7601
  /-- CN 2814 ammonia (3h). -/
  | ammonia2814
  /-- CN 3104 20 potassium chloride (4)(a). -/
  | potash
  /-- CN 3105 20, 3105 60, 3105 90 fertilisers (4)(b). -/
  | fertiliser
  /-- CN 8703 motor vehicles (3ab, 3ac, 3ad). -/
  | car
  deriving DecidableEq, Repr

/-- Art. 3i authorisation grounds. -/
inductive Ground3i where
  /-- (3aa) personal effects of travellers, not for sale. -/
  | personalEffects
  /-- (3ab) a car of a Member State citizen (or family) resident in Russia, personal use. -/
  | citizenCar
  /-- (3c) civil nuclear, medical radioisotopes, radiation monitoring. -/
  | civilNuclear
  /-- (3ce) components of medical devices, in Russia before the ban, CN 8471, 8523, 8536, 9027. -/
  | medicalComponents
  /-- (3e) Budapest metro line 3 cars delivered in 2018. -/
  | budapestMetro
  /-- (3f) Druzhba measuring points, CN 9026, 9027, 9031. -/
  | druzhba
  /-- (3g) UV lamps for drinking water, CN 8539 49. -/
  | uvLamps
  /-- (3i) Sofia metro lines 1, 2 and 4, until 25 April 2031. -/
  | sofiaMetro
  deriving DecidableEq, Repr

/-- An import of Annex XXI goods originating in or exported from Russia. -/
structure Import3i where
  goods : Goods3i := .generic
  date : Date
  concluded : Option Date := none
  tonnes : Nat := 0
  /-- Tonnes already imported under the quota in the current quota period. -/
  quotaUsed : Nat := 0
  /-- (3bc), (3bd): into Hungary for exclusive use there, not sold on. -/
  hungaryExclusive : Bool := false
  /-- (3a): purchase in Russia for diplomatic representations or personal use of Member
      State nationals and their families. -/
  diplomaticOrPersonalPurchase : Bool := false
  /-- (3ac): car with a diplomatic plate for a representation or international organisation. -/
  diplomaticPlate : Bool := false
  ground : Option Ground3i := none
  /-- The CN code fits the derogation invoked (3ce, 3e, 3f, 3g, 3i). -/
  cnFits : Bool := true
  /-- (3ce): physically in Russia before the prohibition. -/
  inRussiaBeforeBan : Bool := false

/-- (3bc): Hungary, 26 January 2026 to 31 December 2026. -/
def hungaryFrom : Date := ⟨2026, 1, 26⟩
def hungaryUntil : Date := ⟨2026, 12, 31⟩
/-- (3ch): 26 February 2026 to 31 December 2026, contracts before 25 February 2025, 50 000 t. -/
def aluminiumFrom : Date := ⟨2026, 2, 26⟩
def aluminiumUntil : Date := ⟨2026, 12, 31⟩
def aluminiumCutoff : Date := ⟨2025, 2, 25⟩
def aluminiumQuota : Nat := 50000
/-- (3h): 688 000 t per year from 24 April, as of 24 April 2026. -/
def ammoniaFrom : Date := ⟨2026, 4, 24⟩
def ammoniaQuota : Nat := 688000
/-- (4): as of 10 July 2022, per year from 10 July. -/
def fertiliserFrom : Date := ⟨2022, 7, 10⟩
def potashQuota : Nat := 837570
def fertiliserQuota : Nat := 1577807
/-- (3i): Sofia metro until 25 April 2031. -/
def sofiaUntil : Date := ⟨2031, 4, 25⟩

/-- The start of the quota year (beginning on day `day` of month `month`) containing `d`. -/
def quotaYearStart (d : Date) (month day : Nat) : Date :=
  if (⟨d.year, month, day⟩ : Date) ≤ d then ⟨d.year, month, day⟩ else ⟨d.year - 1, month, day⟩

/-- The import is within the quota. -/
def Import3i.withinQuota (i : Import3i) (cap : Nat) : Bool := decide (i.quotaUsed + i.tonnes ≤ cap)

/-- Art. 3i exceptions that apply by law. -/
def Import3i.exempt (i : Import3i) : Bool :=
  let wd (w : WindDown) := match i.concluded with
    | some c => w.covers c i.date | none => false
  i.diplomaticOrPersonalPurchase ||
  match i.goods with
  | .hydrocarbonHungary => i.hungaryExclusive && decide (hungaryFrom ≤ i.date)
      && decide (i.date ≤ hungaryUntil)
  | .aprilList => wd wd3iApril
  | .copper740319 => wd wd3iCopper
  | .julyList => wd wd3iJuly
  | .aluminium7601 => optBefore i.concluded aluminiumCutoff && decide (aluminiumFrom ≤ i.date)
      && decide (i.date ≤ aluminiumUntil) && i.withinQuota aluminiumQuota
  | .ammonia2814 => decide (ammoniaFrom ≤ i.date) && i.withinQuota ammoniaQuota
  | .potash => decide (fertiliserFrom ≤ i.date) && i.withinQuota potashQuota
  | .fertiliser => decide (fertiliserFrom ≤ i.date) && i.withinQuota fertiliserQuota
  | .car => i.diplomaticPlate
  | .generic => false

/-- Art. 3i authorisation grounds, with their conditions. -/
def Import3i.authorisable (i : Import3i) : Bool :=
  match i.ground with
  | some .personalEffects | some .civilNuclear => true
  | some .citizenCar => i.goods == .car
  | some .medicalComponents => i.cnFits && i.inRussiaBeforeBan
  | some .budapestMetro | some .druzhba | some .uvLamps => i.cnFits
  | some .sofiaMetro => i.cnFits && decide (i.date ≤ sofiaUntil)
  | none => false

/-- Art. 3i(1), (2): the import is prohibited. -/
def Import3i.prohibited (i : Import3i) : Bool := !i.exempt && !i.authorisable

/-- Art. 3i(3bc): the Hungarian exemption ends with 2026. -/
theorem hungary_ends (i : Import3i) (hg : i.goods = .hydrocarbonHungary) (hd : hungaryUntil < i.date)
    (hp : i.diplomaticOrPersonalPurchase = false) (hn : i.ground = none) :
    i.prohibited = true := by
  simp [Import3i.prohibited, Import3i.exempt, Import3i.authorisable, hg, hp, hn, nle hd]

/-- Art. 3i(4)(a): an import that exceeds the remaining potash quota is not exempt. -/
theorem potash_over_quota (i : Import3i) (hg : i.goods = .potash)
    (hq : potashQuota < i.quotaUsed + i.tonnes) (hp : i.diplomaticOrPersonalPurchase = false) :
    i.exempt = false := by
  have : ¬ i.quotaUsed + i.tonnes ≤ potashQuota := by omega
  simp [Import3i.exempt, Import3i.withinQuota, hg, hp, this]

/-- Art. 3i(3i): the Sofia metro derogation lapses after 25 April 2031. -/
theorem sofia_lapses (i : Import3i) (hg : i.ground = some .sofiaMetro) (hd : sofiaUntil < i.date) :
    i.authorisable = false := by
  simp [Import3i.authorisable, hg, nle hd]

/-- The potash quota year containing 11 December 2026 began on 10 July 2026. -/
theorem potash_year_2026 : quotaYearStart ⟨2026, 12, 11⟩ 7 10 = ⟨2026, 7, 10⟩ := by decide

/-! ## Road transport (Art. 3l) -/

/-- Art. 3l(4)(a) to (e). -/
inductive Ground3l where
  | energyMetals | pharmaFood | humanitarian | diplomatic | culturalLoan
  deriving DecidableEq, Repr

/-- The transport of goods by road within the Union, including in transit. -/
structure RoadTransport where
  date : Date
  /-- Art. 3l(1): the undertaking is established in Russia. -/
  establishedInRussia : Bool := false
  /-- Art. 3l(1a): trailer or semi-trailer registered in Russia. -/
  russianTrailer : Bool := false
  /-- Art. 3l(1c): a Union undertaking, its establishment date and the Russian share. -/
  unionEstablishedOn : Option Date := none
  russianShareBp : Nat := 0
  /-- Art. 3l(2a): the Russian owners are also Member State nationals or hold a residence
      permit in a Member State. -/
  ownersDualOrPermit : Bool := false
  /-- Art. 3l(2)(a), (b). -/
  universalMail : Bool := false
  kaliningradTransit : Bool := false
  authorised : Option Ground3l := none

/-- Art. 3l(1b), (1c): 8 April 2022; Art. 3l(1c): as of 26 July 2024; 25 %. -/
def roadOwnershipCutoff : Date := ⟨2022, 4, 8⟩
def roadOwnedBanFrom : Date := ⟨2024, 7, 26⟩
def roadShareBp : Nat := 2500

/-- Art. 3l(1c), (2a). -/
def RoadTransport.para1c (r : RoadTransport) : Bool :=
  decide (roadOwnedBanFrom ≤ r.date) && decide (roadShareBp ≤ r.russianShareBp)
    && !r.ownersDualOrPermit
    && (match r.unionEstablishedOn with | some e => decide (roadOwnershipCutoff < e) | none => false)

/-- Art. 3l(1), (1a), (1c), (2), (4). The authorisations of paragraph 4 derogate from
    paragraphs 1 and 1a, not from 1c. -/
def RoadTransport.prohibited (r : RoadTransport) : Bool :=
  let p1 := r.establishedInRussia && !r.universalMail && !r.kaliningradTransit
  ((p1 || r.russianTrailer) && r.authorised.isNone) || r.para1c

/-- Art. 3l(1b), first subparagraph: admission of a Union entity owned 25 % or more by
    Russians as road haulier is prohibited (unless Art. 3l(2a)). -/
def admissionProhibited (shareBp : Nat) (ownersDualOrPermit : Bool) : Bool :=
  decide (roadShareBp ≤ shareBp) && !ownersDualOrPermit

/-- Art. 3l(1b), second subparagraph: a haulier established before 8 April 2022 may not raise
    the Russian share unless it stays below 25 %. -/
def capitalChangeProhibited (oldBp newBp : Nat) (ownersDualOrPermit : Bool) : Bool :=
  decide (oldBp < newBp) && decide (roadShareBp ≤ newBp) && !ownersDualOrPermit

/-- Art. 3l(1c): a 24.99 % Russian share is below the threshold. -/
theorem road_below_quarter (r : RoadTransport) (h : r.russianShareBp = 2499) :
    r.para1c = false := by
  simp [RoadTransport.para1c, roadShareBp, h]

/-- Art. 3l(1c): a haulier established on or before 8 April 2022 is not caught by paragraph 1c
    (only by the capital-change rule). -/
theorem road_old_haulier (r : RoadTransport) {e : Date} (he : r.unionEstablishedOn = some e)
    (hle : e ≤ roadOwnershipCutoff) : r.para1c = false := by
  simp [RoadTransport.para1c, he, nlt hle]

/-- Art. 3l(4): an authorisation does not lift paragraph 1c. -/
theorem road_authorisation_not_1c (r : RoadTransport) (h : r.para1c = true) :
    r.prohibited = true := by
  simp [RoadTransport.prohibited, h]

/-! ## Tankers (Arts. 3q, 3qa) and ice-breakers (Art. 3sa) -/

/-- A sale or other transfer of ownership of a tanker (HS ex 8901 20) by a Union person. -/
structure TankerSale where
  /-- To a person in Russia or for use in Russia. -/
  toRussia : Bool
  /-- Art. 3q(2)(a), 3qa(5)(a): documented risk assessment. -/
  riskAssessed : Bool := false
  /-- Art. 3q(2)(b), 3qa(5)(b): policies, controls and procedures. -/
  controls : Bool := false
  /-- Art. 3q(4), 3qa(1): notified immediately to the competent authority. -/
  notified : Bool := false
  /-- Art. 3q(5), 3qa(8): written prohibition of resale to Russia. -/
  noResaleClause : Bool := false
  /-- Art. 3q(6)(i), (ii), 3qa(9)(a), (b): mirroring and pass-on clauses. -/
  mirrorClause : Bool := false
  passOnClause : Bool := false

/-- Art. 3q(1): sale of an oil tanker to Russia is prohibited. -/
def oilTankerSaleProhibited (s : TankerSale) : Bool := s.toRussia

/-- Art. 3q(2) to (6): a sale to a third country is lawful only with due diligence,
    notification and the three contractual clauses. -/
def oilTankerSaleCompliant (s : TankerSale) : Bool :=
  !s.toRussia && s.riskAssessed && s.controls && s.notified && s.noResaleClause
    && s.mirrorClause && s.passOnClause

/-- Art. 3qa(10): the date from which paragraphs 4 to 9 apply, set by a future Council
    Regulation. None on 11 December 2026. -/
def lngTankerBanFrom : Option Date := none

/-- Art. 3qa(3): Council review by 25 October 2026. -/
def lngTankerReviewDue : Date := ⟨2026, 10, 25⟩

/-- Art. 3qa(4): sale of an LNG tanker to Russia is prohibited once paragraphs 4 to 9 apply. -/
def lngTankerSaleProhibited (banFrom : Option Date) (s : TankerSale) (d : Date) : Bool :=
  s.toRussia && (match banFrom with | some b => decide (b ≤ d) | none => false)

/-- Art. 3qa(1), (5) to (9): duties for an LNG tanker sale to a third country (notification
    always; the rest once paragraphs 4 to 9 apply). -/
def lngTankerSaleCompliant (banFrom : Option Date) (s : TankerSale) (d : Date) : Bool :=
  s.notified &&
    (match banFrom with
     | some b => !decide (b ≤ d) || (!s.toRussia && s.riskAssessed && s.controls
          && s.noResaleClause && s.mirrorClause && s.passOnClause)
     | none => true)

/-- On 11 December 2026 Art. 3qa does not prohibit the sale of an LNG tanker to Russia: only
    notification is required. -/
theorem lng_tanker_not_yet (s : TankerSale) (d : Date) :
    lngTankerSaleProhibited lngTankerBanFrom s d = false := by
  simp [lngTankerSaleProhibited, lngTankerBanFrom]

/-- Arts. 3q(7), 3qa(2): the Member State informs the others within two weeks (3q) or one week
    (3qa) of the notification. -/
def tankerNoticeForward (hol : List Date) (lng : Bool) (notifiedOn : Date) : Nat :=
  periodEnd hol notifiedOn (if lng then .weeks 1 else .weeks 2)

/-- Art. 3sa(1). -/
inductive Vessel3sa where
  | icebreaker | lngTanker
  deriving DecidableEq, Repr

/-- Art. 3sa(2): Russian-flagged, Russian Register, or Russian-owned or managed LNG tankers
    from 25 April 2026. -/
def lngTankerServicesFrom : Date := ⟨2026, 4, 25⟩

/-- Art. 3sa(1) to (4): technical assistance, brokering or financing related to the vessel is
    prohibited. `russianLinked`: Russian flag, Russian Register, Russian owner or manager;
    `inRussia`: operating in Russia or for use in Russia. Ice-breakers are covered from the
    entry into force of Regulation 2026/506 (taken as 24 April 2026, an assumption). -/
def services3saProhibited (v : Vessel3sa) (russianLinked inRussia emergency : Bool) (d : Date) :
    Bool :=
  !emergency && (russianLinked || inRussia) &&
    match v with
    | .icebreaker => decide ((⟨2026, 4, 24⟩ : Date) ≤ d)
    | .lngTanker =>
        if russianLinked then decide (lngTankerServicesFrom ≤ d) else decide (lngLongTermStart ≤ d)

/-- Art. 3sa(3): services to a foreign LNG tanker trading with Russia are allowed until the end
    of 2026 and banned from 1 January 2027, the same date as the long-term LNG import ban of
    Art. 3ra(2). -/
theorem lng_tanker_services_2027 :
    services3saProhibited .lngTanker false true false ⟨2026, 12, 31⟩ = false ∧
    services3saProhibited .lngTanker false true false ⟨2027, 1, 1⟩ = true := by decide

/-! ## LNG reloading and isolated terminals (Arts. 3r, 3u); projects (Art. 3t) -/

/-- A reloading service for transshipment of Russian LNG in the Union. -/
structure Reloading where
  concluded : Date
  date : Date
  /-- Paragraph 2 (related services) rather than paragraph 1. -/
  relatedService : Bool := false
  /-- Art. 3r(3): transport to a Member State that confirmed energy supply, authorised. -/
  msSupplyAuthorised : Bool := false
  /-- Art. 3r(9). -/
  bunkering : Bool := false
  /-- Art. 3r(9a): between ports of the same Member State, outermost regions included. -/
  sameMemberState : Bool := false
  /-- Art. 3r(8) (paragraph 2 only): refuge, emergency, urgent prevention, disasters. -/
  emergency : Bool := false

/-- Art. 3r(1), (2), (3), (6), (8), (9), (9a). -/
def Reloading.prohibited (r : Reloading) : Bool :=
  !wd3r.covers r.concluded r.date && !r.bunkering && !r.sameMemberState && !r.msSupplyAuthorised
    && !(r.relatedService && r.emergency)

/-- Art. 3r(8): an emergency does not lift the reloading ban of paragraph 1 itself. -/
theorem reloading_emergency_only_services (r : Reloading) (hr : r.relatedService = false)
    (hw : wd3r.endDate < r.date) (hb : r.bunkering = false) (hs : r.sameMemberState = false)
    (ha : r.msSupplyAuthorised = false) : r.prohibited = true := by
  simp [Reloading.prohibited, WindDown.expired wd3r hw, hr, hb, hs, ha]

/-- Art. 3r(7): unloading reports by 26 July 2024 and every month thereafter. -/
def unloadingReportDue (k : Nat) : Date := (⟨2024, 7, 26⟩ : Date).addMonths k

/-- Art. 3r(5), (10): national rules notified by 26 December 2024; Commission report by
    26 June 2025. -/
def reloadingRulesDue : Date := ⟨2024, 12, 26⟩
def reloadingReportDue : Date := ⟨2025, 6, 26⟩

/-- An import of Russian LNG through a terminal not connected to the interconnected gas
    system (Art. 3u). -/
structure IsolatedLng where
  concluded : Date
  date : Date
  /-- Art. 3u(4). -/
  mainlandToOutermost : Bool := false
  /-- Art. 3u(5): from a connected terminal in another Member State, energy supply,
      authorised. -/
  connectedTerminalAuthorised : Bool := false
  /-- Art. 3u(6): the Member State is not directly connected; first commercial supply of its
      first long-term gas contract; authorised for energy supply. -/
  isolatedStateAuthorised : Bool := false
  firstSupplyOn : Option Date := none

/-- Art. 3u(1) to (6). -/
def IsolatedLng.prohibited (l : IsolatedLng) : Bool :=
  let p6 := l.isolatedStateAuthorised &&
    (match l.firstSupplyOn with | some f => decide ((⟨2025, 7, 20⟩ : Date) < f) | none => false)
  !wd3u.covers l.concluded l.date && !l.mainlandToOutermost && !l.connectedTerminalAuthorised
    && !p6

/-- Art. 3t(1): projects. -/
inductive Project3t where
  | lng | crudeOil
  deriving DecidableEq, Repr

/-- Art. 3t(1) to (4): goods, technology or services for completing the project are
    prohibited; crude oil projects have the wind-down of (3) and the exclusion of (4). -/
def project3tProhibited (p : Project3t) (concluded executed : Date)
    (regularProductionSince : Option Date) : Bool :=
  match p with
  | .lng => true
  | .crudeOil => !wd3t.covers concluded executed
      && !optBefore regularProductionSince ⟨2025, 2, 25⟩

/-- Art. 3t(3): LNG projects never had a wind-down. -/
theorem lng_project_no_wind_down (c e : Date) (r : Option Date) :
    project3tProhibited .lng c e r = true := rfl

/-! ## Shadow fleet (Art. 3s) -/

/-- Art. 3s(1)(a) to (h). -/
inductive Act3s where
  | portAccess | importPurchase | sellCharter | operateCrew | flagRegistration
  | financeInsurance | technicalServices | stsTransfer
  deriving DecidableEq, Repr

/-- Art. 3s(2)(a) to (i): listing criteria. -/
inductive Criterion3s where
  | defenceGoods | shadowOil | energySector | ukraineFoodCulture | annexGoods | circumvention
  | listedOwner | servicesToListed | stsWithListed
  deriving DecidableEq, Repr

/-- An operation concerning a vessel listed in Annex XLII. -/
structure ShadowOp where
  act : Act3s
  /-- The criteria under which the vessel is listed. -/
  listedUnder : List Criterion3s
  /-- Art. 3s(3): refuge, emergency, humanitarian, urgent prevention, disasters, enforcement of
      a Member State judgment or award, investigation. -/
  exception : Bool := false
  /-- Art. 3s(3a): recycling, authorised. -/
  recyclingAuthorised : Bool := false
  /-- Art. 3s(4): island Member State, basic needs, import not otherwise prohibited,
      authorised. -/
  islandAuthorised : Bool := false

/-- Art. 3s(1), (3), (3a), (4). Assumption: the island derogation is available when point (e)
    is among the listing grounds. -/
def ShadowOp.prohibited (o : ShadowOp) : Bool :=
  let recycling := o.recyclingAuthorised && o.act != .stsTransfer
  let island := o.islandAuthorised && o.listedUnder.contains .annexGoods
    && (o.act == .portAccess || o.act == .technicalServices)
  !o.listedUnder.isEmpty && !o.exception && !recycling && !island

/-- Art. 3s(3a): a ship-to-ship transfer with a listed vessel is never covered by the recycling
    derogation. -/
theorem sts_not_recycling (o : ShadowOp) (ha : o.act = .stsTransfer) (hl : o.listedUnder ≠ [])
    (he : o.exception = false) (hi : o.islandAuthorised = false) : o.prohibited = true := by
  have : o.listedUnder.isEmpty = false := by
    cases h : o.listedUnder with
    | nil => exact absurd h hl
    | cons _ _ => rfl
  simp [ShadowOp.prohibited, ha, this, he, hi]

/-- Art. 3s(4): the island derogation does not cover a vessel listed only for shadow oil
    transport. -/
theorem island_needs_e (o : ShadowOp) (hl : o.listedUnder = [.shadowOil])
    (he : o.exception = false) (hr : o.recyclingAuthorised = false) : o.prohibited = true := by
  simp [ShadowOp.prohibited, hl, he, hr]

/-! ## Ukrainian cultural property (Art. 3v) -/

/-- Art. 3v(1) to (3): with reasonable grounds to suspect unlawful removal from Ukraine, trade
    is prohibited unless the goods left Ukraine before 1 March 2014 or are being returned. -/
def culturalTradeProhibited (suspicion : Bool) (exportedFromUkraine : Option Date)
    (returning : Bool) : Bool :=
  suspicion && !optBefore exportedFromUkraine ⟨2014, 3, 1⟩ && !returning

/-! ## Securities and loans (Art. 5) -/

/-- The issuer lists of Art. 5. -/
inductive Issuer5 where
  /-- Art. 5(1), Annex III (and their non-Union subsidiaries, agents). -/
  | annexIII
  /-- Art. 5(2), Annex XII. -/
  | annexXII
  /-- Art. 5(3)(a), Annex V (military). -/
  | annexV
  /-- Art. 5(3)(b), Annex VI (oil). -/
  | annexVI
  /-- Art. 5(4), Annex XIII. -/
  | annexXIII
  deriving DecidableEq, Repr

/-- Art. 5(1): after 1 August 2014, to 12 September 2014, to 12 April 2022. -/
def tranche1After : Date := ⟨2014, 8, 1⟩
def tranche1End : Date := ⟨2014, 9, 12⟩
def tranche2End : Date := ⟨2022, 4, 12⟩

/-- Art. 5(1) to (4): dealing in securities or money-market instruments of the issuer, issued
    on `issued` with a maturity of `maturityDays`, is prohibited. -/
def securitiesProhibited (i : Issuer5) (issued : Date) (maturityDays : Nat) : Bool :=
  let t1 := decide (tranche1After < issued) && decide (issued ≤ tranche1End)
  let t2 := decide (tranche1End < issued) && decide (issued ≤ tranche2End)
  let t3 := decide (tranche2End < issued)
  match i with
  | .annexIII => (t1 && decide (90 < maturityDays)) || (t2 && decide (30 < maturityDays)) || t3
  | .annexV | .annexVI => (t2 && decide (30 < maturityDays)) || t3
  | .annexXII | .annexXIII => t3

/-- A longer maturity never makes a security dealable. -/
theorem securities_mono_maturity (i : Issuer5) (d : Date) {m m' : Nat} (h : m ≤ m')
    (hp : securitiesProhibited i d m = true) : securitiesProhibited i d m' = true := by
  cases i <;> simp only [securitiesProhibited, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_true_eq, dlt, dle] at hp ⊢ <;> omega

/-- Securities issued on or before 1 August 2014 are never caught. -/
theorem securities_pre_2014 (i : Issuer5) {d : Date} (h : d ≤ tranche1After) (m : Nat) :
    securitiesProhibited i d m = false := by
  have h2 : ¬ tranche1End < d := by
    show ¬ tranche1End.toDays < d.toDays
    have : d.toDays ≤ tranche1After.toDays := h
    have : tranche1After.toDays ≤ tranche1End.toDays := by decide
    omega
  have h3 : ¬ tranche2End < d := by
    show ¬ tranche2End.toDays < d.toDays
    have : d.toDays ≤ tranche1After.toDays := h
    have : tranche1After.toDays ≤ tranche2End.toDays := by decide
    omega
  cases i <;> simp [securitiesProhibited, nlt h, h2, h3]

/-- Art. 5(3)(a): a 30-day bill of an Annex V issuer issued in 2020 is not caught; a 31-day
    one is. -/
theorem thirty_day_bill :
    securitiesProhibited .annexV ⟨2020, 6, 1⟩ 30 = false ∧
    securitiesProhibited .annexV ⟨2020, 6, 1⟩ 31 = true := by decide

/-- Art. 5(5): listing and services as of 12 April 2022, admission to trading as of
    29 January 2023, for securities of Russian entities over 50 % publicly owned. -/
def tradingVenueProhibited (admission : Bool) (d : Date) : Bool :=
  if admission then decide ((⟨2023, 1, 29⟩ : Date) ≤ d) else decide (tranche2End ≤ d)

/-- A loan or credit, or a drawdown, under Art. 5(6), (7). -/
structure Loan5 where
  issuer : Issuer5
  date : Date
  maturityDays : Nat
  /-- (6)(a): documented trade finance for non-prohibited trade. -/
  tradeFinance : Bool := false
  /-- (6)(b): emergency solvency or liquidity funding for a Union entity more than 50 % owned
      by an Annex III entity. -/
  emergencyUnionSubsidiary : Bool := false
  /-- (7)(a) to (c): drawdown under a contract concluded before 26 February 2022, terms agreed
      and unmodified, maturity fixed, lawful when concluded. -/
  legacyDrawdown : Bool := false
  notifiedOn : Option Date := none

/-- Art. 5(6)(i), (ii): 12 September 2014 and 26 February 2022. -/
def loanCutoff : Date := ⟨2022, 2, 26⟩

/-- Art. 5(6), (7): notification within three months of the loan or drawdown. -/
def Loan5.notifiedInTime (l : Loan5) : Bool :=
  match l.notifiedOn with
  | some n => decide (n ≤ l.date.addMonths 3)
  | none => false

/-- Art. 5(6), (7). -/
def Loan5.prohibited (l : Loan5) : Bool :=
  let early := decide (tranche1End < l.date) && decide (l.date ≤ loanCutoff)
    && (l.issuer == .annexIII || l.issuer == .annexV || l.issuer == .annexVI)
    && decide (30 < l.maturityDays)
  let late := decide (loanCutoff < l.date)
  let excused := (l.tradeFinance || (l.emergencyUnionSubsidiary && l.issuer == .annexIII)
    || l.legacyDrawdown) && l.notifiedInTime
  (early || late) && !excused

/-- Art. 5(6)(b): emergency funding of a Union subsidiary is excused only for Annex III owners. -/
theorem emergency_funding_annexIII_only (l : Loan5) (hi : l.issuer = .annexXII)
    (hd : loanCutoff < l.date) (ht : l.tradeFinance = false) (hl : l.legacyDrawdown = false) :
    l.prohibited = true := by
  simp [Loan5.prohibited, hi, hd, ht, hl]

/-! ## State-owned entities (Art. 5aa) -/

/-- Parts of Annex XIX. -/
inductive PartXIX where
  | A | B | C
  deriving DecidableEq, Repr

/-- Art. 5aa(2a), (2c), (2e): payments under contracts performed before these dates. -/
def PartXIX.paymentCutoff : PartXIX → Date
  | .A => ⟨2022, 5, 15⟩
  | .B => ⟨2023, 1, 8⟩
  | .C => ⟨2023, 3, 18⟩

/-- A transaction with an Annex XIX entity (or its non-Union subsidiary or agent). -/
structure Tx5aa where
  part : PartXIX
  /-- Entry number in the Part. -/
  entry : Nat
  date : Date
  purpose : TxPurpose := .other
  /-- Reception of a payment under a contract performed on this date. -/
  paymentFor : Option Date := none
  /-- Art. 5aa(2f): a Union entity under public trusteeship or an authorised firewall. -/
  firewall : Bool := false
  /-- Art. 5aa(3)(aa) carve-out: oil of third-country origin and owner only transiting Russia. -/
  nonRussianTransit : Bool := false
  /-- Art. 5aa(3)(d): wind-down of a joint venture concluded on this date. -/
  jointVentureOn : Option Date := none
  /-- Art. 5aa(3)(i): oil price per barrel, US cents. -/
  oilPrice : Option Nat := none
  /-- Art. 5aa(3a): divestment of the listed entity from a Union entity, authorised. -/
  divestmentAuthorised : Bool := false

/-- Art. 5aa(3)(d), (3a): by 31 December 2027; joint ventures concluded before 16 March 2022. -/
def jvCutoff : Date := ⟨2022, 3, 16⟩

/-- Art. 5aa(3), with the carve-outs for entries 4 and 6 of Part A. -/
def Tx5aa.purposeExempt (t : Tx5aa) : Bool :=
  let e4 := t.part == .A && t.entry == 4
  let e6 := t.part == .A && t.entry == 6
  match t.purpose with
  | .gasMetals | .oil => !e6 && (!e4 || t.nonRussianTransit)
  | .foreignEnergyProject => !e6
  | p => exemptUnder .annexXIX p

/-- Art. 5aa(3)(i): entries 4 and 6 of Part A, oil traded at or below the Annex XXVIII cap
    (modelled with the crude oil cap). -/
def Tx5aa.underCap (t : Tx5aa) : Bool :=
  t.part == .A && (t.entry == 4 || t.entry == 6) &&
    (match crudeCapOn t.date, t.oilPrice with
     | some c, some p => decide (p ≤ c)
     | _, _ => false)

/-- Art. 5aa(1) with paragraphs 2a to 3a. -/
def Tx5aa.prohibited (t : Tx5aa) : Bool :=
  let payment := optBefore t.paymentFor t.part.paymentCutoff
  let jv := optBefore t.jointVentureOn jvCutoff && decide (t.date ≤ divestmentEnd)
  let divest := t.divestmentAuthorised && decide (t.date ≤ divestmentEnd)
  !payment && !t.firewall && !t.purposeExempt && !t.underCap && !jv && !divest

/-- Art. 5aa(3), last subparagraph: gas and metals purchases from entry 6 of Part A are not
    exempt. -/
theorem entry6_no_gas_exemption (t : Tx5aa) (hp : t.part = .A) (he : t.entry = 6)
    (hu : t.purpose = .gasMetals) : t.purposeExempt = false := by
  simp [Tx5aa.purposeExempt, hp, he, hu]

/-- Art. 5aa(3)(d): joint venture wind-downs end on 31 December 2027. -/
theorem jv_wind_down_ends (t : Tx5aa) (hd : divestmentEnd < t.date) (hpay : t.paymentFor = none)
    (hf : t.firewall = false) (hp : t.purpose = .other) (ho : t.oilPrice = none) :
    t.prohibited = true := by
  simp [Tx5aa.prohibited, Tx5aa.purposeExempt, Tx5aa.underCap, exemptUnder, optBefore, hpay,
    hf, hp, ho, nle hd]

/-- Art. 5aa(1c) to (1e): grounds for holding a post under paragraph 1b. -/
inductive PostGround where
  /-- (1c)(a) joint venture with a Member State company before 17 December 2022. -/
  | jointVenture
  /-- (1c)(b) established before 17 December 2022, owned or controlled by a Member State
      company. -/
  | unionControlled
  /-- (1d). -/
  | energySupply
  /-- (1e) transit of third-country oil. -/
  | oilTransit
  deriving DecidableEq, Repr

/-- Art. 5aa(1a): posts in Annex XIX entities as from 22 October 2022 (no derogation);
    Art. 5aa(1b): posts in Russian state-linked entities as from 16 January 2023, with the
    derogations of (1c) to (1e). -/
def governingPostProhibited (annexXIX stateLinked : Bool) (d : Date)
    (authorisedOn : Option PostGround) : Bool :=
  if annexXIX then decide ((⟨2022, 10, 22⟩ : Date) ≤ d)
  else stateLinked && decide ((⟨2023, 1, 16⟩ : Date) ≤ d) && authorisedOn.isNone

/-- Art. 5aa(1c) to (1e) derogate from paragraph 1b only: no post in an Annex XIX entity. -/
theorem annexXIX_post_no_derogation (s : Bool) (g : PostGround) :
    governingPostProhibited true s ⟨2026, 12, 11⟩ (some g) = true := rfl

/-! ## Listed counterparties (Arts. 5ab, 5ac, 5ad, 5ag, 5ai, 5aj, 5ba, 5bb, 5bc, 5h, 5sa) -/

/-- A transaction with a counterparty under one of the transaction bans. -/
structure ListedTx where
  ban : TxBan
  date : Date
  purpose : TxPurpose := .other
  /-- The counterparty is covered (listed, owned or acting on behalf, as the article says). -/
  covered : Bool := true

/-- The basic rule: covered and not exempt by purpose. Dated exceptions and derogations are
    added by each article's own function. -/
def ListedTx.basicProhibited (t : ListedTx) : Bool := t.covered && !exemptUnder t.ban t.purpose

/-- Art. 5aj(1), (2): lawyers and members of the judiciary are never listed in Annex LV. -/
def annexLVListable (enforcesJudgment lawyerOrJudge : Bool) : Bool :=
  enforcesJudgment && !lawyerOrJudge

/-- Art. 5ac(1): SPFS as from 25 June 2024; any Russian messaging system (SBP, Mir) as from
    25 January 2026. -/
def spfsFrom : Date := ⟨2024, 6, 25⟩
def russianSystemsFrom : Date := ⟨2026, 1, 25⟩

/-- Art. 5ac(1), (5): a Union entity operating outside Russia connects to the system. -/
def connectionProhibited (spfs : Bool) (d : Date) (p : TxPurpose) : Bool :=
  decide ((if spfs then spfsFrom else russianSystemsFrom) ≤ d) && !exemptUnder .spfs p

/-- Art. 5ac(7) to (9): derogations for transactions with Annex XLIV entities. -/
inductive Ground5ac where
  /-- (7)(a) entry 1: repayment of guaranteed export credits. -/
  | exportCredit
  /-- (7)(b) entry 1: divestment covered by export credit guarantees, by 26 August 2025. -/
  | exportCreditDivestment
  /-- (7)(c) entry 1: contracts before 25 February 2025, until 26 August 2025 or expiry. -/
  | legacyContract (concluded : Date) (expiry : Option Date)
  /-- (8) withdrawal of funds. -/
  | withdrawal (w : FundsWithdrawal)
  /-- (9) entry 4: put option exercised before 28 February 2022. -/
  | putOption (exercised : Date)

/-- A transaction with an Annex XIV, XLIV or XLV entity. -/
structure BankTx where
  date : Date
  purpose : TxPurpose := .other
  /-- Entry number in the Annex. -/
  entry : Nat := 0
  /-- Date of application for that entity in the Annex (Art. 5h(2)). -/
  appliesFrom : Date := ⟨2022, 3, 12⟩
  /-- Listed by Regulation 2025/2033 (Arts. 5ac(3), 5ad(3)(d), (e)). -/
  by2025_2033 : Bool := false
  concluded : Option Date := none
  /-- Reception of a payment under a contract performed on this date. -/
  paymentFor : Option Date := none
  /-- Listed by 24 October 2025 (Art. 5ac(4)). -/
  listedBy24Oct2025 : Bool := false
  ground : Option Ground5ac := none
  /-- Art. 5h(1b): divestment, authorised. -/
  divestmentAuthorised : Bool := false
  /-- Art. 5h(1c): Bank Zenit, payment for CN 3402 90 goods, authorised. -/
  zenit3402 : Bool := false
  /-- Art. 5h(1c)(b): Bank Zenit, contract expiry. -/
  zenitLegacy : Bool := false
  expiry : Option Date := none

/-- The earlier of a fixed end date and an optional expiry date. -/
def endOrExpiry (e : Date) (expiry : Option Date) (d : Date) : Bool :=
  decide (d ≤ e) && (match expiry with | some x => decide (d ≤ x) | none => true)

/-- Art. 5ac(7) to (9): the derogation fits. -/
def Ground5ac.fits (g : Ground5ac) (t : BankTx) : Bool :=
  match g with
  | .exportCredit => t.entry == 1
  | .exportCreditDivestment => t.entry == 1 && decide (t.date ≤ ⟨2025, 8, 26⟩)
  | .legacyContract c x => t.entry == 1 && decide (c < ⟨2025, 2, 25⟩)
      && endOrExpiry ⟨2025, 8, 26⟩ x t.date
  | .withdrawal w => w.authorisable
  | .putOption e => t.entry == 4 && decide (e < ⟨2022, 2, 28⟩)

/-- Art. 5ac(2) to (4), (6) to (9). -/
def annexXLIVProhibited (t : BankTx) : Bool :=
  let wd := t.by2025_2033 && (match t.concluded with
    | some c => wd2025_2033.covers c t.date | none => false)
  let pay := t.listedBy24Oct2025 && optBefore t.paymentFor ⟨2026, 4, 25⟩
  let der := match t.ground with | some g => g.fits t | none => false
  !exemptUnder .annexXLIV t.purpose && !wd && !pay && !der

/-- Art. 5ad(3)(d), (e), (4). -/
def annexXLVProhibited (t : BankTx) : Bool :=
  let wd := t.by2025_2033 && (match t.concluded with
    | some c => wd2025_2033.covers c t.date | none => false)
  let pay := t.by2025_2033 && optBefore t.paymentFor ⟨2025, 10, 24⟩
  let der := match t.ground with | some (.withdrawal w) => w.authorisable | _ => false
  !exemptUnder .annexXLV t.purpose && !wd && !pay && !der

/-- Art. 5h(1), (1a), (1b), (1c), (2), (3): from the date given for the bank in Annex XIV. -/
def annexXIVProhibited (t : BankTx) : Bool :=
  let pay := optBefore t.paymentFor ⟨2026, 4, 24⟩
  let zen := t.zenit3402 || (t.zenitLegacy && optBefore t.concluded ⟨2025, 1, 1⟩
    && endOrExpiry ⟨2028, 1, 1⟩ t.expiry t.date)
  let der := match t.ground with | some (.withdrawal w) => w.authorisable | _ => false
  decide (t.appliesFrom ≤ t.date) && !exemptUnder .annexXIV t.purpose && !pay
    && !t.divestmentAuthorised && !zen && !der

/-- Art. 5ad(2a), (2)(b): a crypto or payment provider is covered as a mirror or successor of a
    Part A or B entity if it meets two of the five criteria (the same criteria as Art. 2f(1a),
    see `MirrorCriteria`). -/
def mirrorCovered (caspOrPayment : Bool) (m : MirrorCriteria) : Bool :=
  caspOrPayment && m.isMirror

/-- Art. 5ad(2b), (2)(c): an equivalent enabling service meets all three criteria. -/
def enablingCovered (notBankOrCasp russianCustomersCrossBorder noExclusion : Bool) : Bool :=
  notBankOrCasp && russianCustomersCrossBorder && noExclusion

/-- Art. 5ad(2b): failing one criterion (here, the service excludes prohibited transactions)
    takes it out. -/
theorem enabling_needs_all : enablingCovered true true false = false := rfl

/-- Art. 5ag(3): divestment from Russia until 31 December 2026. -/
def rdifDivestmentEnd : Date := ⟨2026, 12, 31⟩

/-- Art. 5ag(1) to (3). -/
def rdifProhibited (covered pharmaAuthorised divestmentAuthorised : Bool) (d : Date) : Bool :=
  covered && !pharmaAuthorised && !(divestmentAuthorised && decide (d ≤ rdifDivestmentEnd))

/-- Art. 5ag(3): divestment authorisations stop with 2026, a year before Arts. 11(4), 12b. -/
theorem rdif_divestment_ends :
    rdifProhibited true false true ⟨2027, 1, 1⟩ = true ∧ rdifDivestmentEnd < divestmentEnd := by
  decide

/-- Art. 5bb(4): as of 24 May 2026. -/
def russianCaspFrom : Date := ⟨2026, 5, 24⟩

/-- Art. 5bb(1) to (4). -/
def russianCaspProhibited (t : ListedTx) (divestmentAuthorised : Bool) : Bool :=
  t.ban == .russianCasp && decide (russianCaspFrom ≤ t.date) && t.basicProhibited
    && !divestmentAuthorised

/-- Art. 5ba: any transaction involving an Annex LIII crypto-asset or digital currency. -/
def annexLIIIProhibited (involvesListedAsset : Bool) : Bool := involvesListedAsset

/-- Art. 5bc(3): a Member State national resident in the Annex LVII country since before the
    date given in the Annex is exempt. -/
def thirdCountryCaspProhibited (resident : Bool) (residentSince annexDate : Date) : Bool :=
  !(resident && decide (residentSince < annexDate))

/-- Art. 5sa(2), (3): right holders inform the authority of use of their Russian subsidiaries'
    IP rights without consent; the Member State informs the Commission. -/
def ipMisuseReportRequired (ownsRussianSubsidiary useWithoutConsent : Bool) : Bool :=
  ownsRussianSubsidiary && useWithoutConsent

/-! ## Ports, airports, refineries (Art. 5ae), Nord Stream (Art. 5af), zones (Art. 5ah) -/

/-- Infrastructure of Annex XLVII. -/
inductive Infra where
  /-- Parts A and C: ports and locks (in Russia or third countries), with entry number. -/
  | port (entry : Nat)
  /-- Part B: airports in Russia. -/
  | airport
  /-- Part D: refineries, with entry number. -/
  | refinery (entry : Nat)
  deriving DecidableEq, Repr

/-- Art. 5ae(2b): entry 1 of Part D from 25 January 2027. -/
def refineryEntry1From : Date := ⟨2027, 1, 25⟩

/-- Art. 5ae(1) to (4). The slab exemption of (3)(h) is for entry 7 of Part A only. -/
def infraProhibited (i : Infra) (p : TxPurpose) (d : Date) : Bool :=
  match i with
  | .port e => !(exemptUnder .port p && (p != .slabsPort || e == 7))
  | .airport => !exemptUnder .airport p
  | .refinery e => e != 1 || decide (refineryEntry1From ≤ d)

/-- Art. 5ae(2a): no exemption for refineries, not even humanitarian. -/
theorem refinery_no_exemption (p : TxPurpose) (d : Date) :
    infraProhibited (.refinery 2) p d = true := rfl

/-- Art. 5ae(2b): entry 1 of Part D is not yet applicable on 11 December 2026. -/
theorem refinery_entry1_later : infraProhibited (.refinery 1) .other ⟨2026, 12, 11⟩ = false ∧
    infraProhibited (.refinery 1) .other ⟨2027, 1, 25⟩ = true := by decide

/-- Arts. 5ae(5), 5af(4): operators report an exempt transaction within two weeks of its
    conclusion; the Member State forwards within two weeks of receipt. -/
def exemptTxReportDeadline (hol : List Date) (concluded : Date) : Nat :=
  periodEnd hol concluded (.weeks 2)

/-- Art. 5af(3)(a) to (e). -/
inductive Ground5af where
  | windDown | compensation
  /-- (c) payments under contracts entered into before 20 July 2025. -/
  | legacyPayments (contract : Date)
  | proceedings | maintenance
  deriving DecidableEq, Repr

/-- A transaction concerning Nord Stream or Nord Stream 2. -/
structure NordStreamTx where
  /-- Art. 5af(2): urgent prevention, maritime shipping, environment, disasters. -/
  emergency : Bool := false
  ground : Option Ground5af := none
  /-- Art. 5af(3), second subparagraph: draft provided to the Commission. -/
  draftSentOn : Option Date := none
  authorisedOn : Option Date := none

/-- Art. 5af(3): the authorisation is lawful if the ground fits and a draft was provided to the
    Commission before it was issued. Assumption: the text imposes no standstill; the
    Commission's 30 days run from receipt of the draft. -/
def NordStreamTx.authorised (t : NordStreamTx) : Bool :=
  let groundOk := match t.ground with
    | some (.legacyPayments c) => decide (c < ⟨2025, 7, 20⟩)
    | some _ => true
    | none => false
  groundOk && (match t.draftSentOn, t.authorisedOn with
    | some s, some a => decide (s ≤ a)
    | _, _ => false)

/-- Art. 5af(1). -/
def NordStreamTx.prohibited (t : NordStreamTx) : Bool := !t.emergency && !t.authorised

/-- Art. 5af(3): the Commission may give an opinion within 30 days of receipt of the draft. -/
def nordStreamOpinionDeadline (received : Date) : Date := received.addDays 30

/-- Art. 5af(3): without a prior draft to the Commission, an authorisation is unlawful. -/
theorem nord_stream_needs_draft (t : NordStreamTx) (h : t.draftSentOn = none)
    (he : t.emergency = false) : t.prohibited = true := by
  simp [NordStreamTx.prohibited, NordStreamTx.authorised, h, he]

/-- Annex LII: Parts A and B of the zones list. -/
inductive ZonePart where
  | A | B
  deriving DecidableEq, Repr

/-- Art. 5ah(1) to (3). -/
inductive Act5ah where
  | newParticipation | newJointVenture | newContract
  | keepParticipation | keepJointVenture | keepContract
  | financing | investmentServices
  deriving DecidableEq, Repr

/-- Art. 5ah(2): as of 25 January 2026. -/
def zoneKeepBanFrom : Date := ⟨2026, 1, 25⟩

/-- Art. 5ah(1) to (7). `concluded` is the date of an earlier contract (paragraph 6),
    `exemptPurpose` paragraph 5, `authorised` paragraph 7. -/
def zoneProhibited (part : ZonePart) (a : Act5ah) (d : Date) (concluded : Option Date)
    (p : TxPurpose) (authorised : Bool) : Bool :=
  let keep := a == .keepParticipation || a == .keepJointVenture || a == .keepContract
  let base := if keep then part == .A && decide (zoneKeepBanFrom ≤ d) else true
  let wd := !keep && (match concluded with | some c => wd5ah.covers c d | none => false)
  base && !wd && !exemptUnder .zone p && !authorised

/-- Art. 5ah(2): keeping an existing joint venture in a Part B zone is not prohibited. -/
theorem part_b_keep_ok (d : Date) (c : Option Date) (p : TxPurpose) :
    zoneProhibited .B .keepJointVenture d c p false = false := by
  simp [zoneProhibited]

/-- Art. 5ah(2): keeping one in a Part A zone is prohibited since 25 January 2026. -/
theorem part_a_keep_banned : zoneProhibited .A .keepJointVenture ⟨2026, 12, 11⟩ none .other false
    = true := by decide

/-! ## Banknotes, ratings, procurement, programmes, trusts (Arts. 5i to 5m) -/

/-- Art. 5i(2)(a) to (c). -/
inductive BanknotePurpose where
  | travellerPersonal | diplomatic | fundedCivilSociety | other
  deriving DecidableEq, Repr

/-- Art. 5i(1), (2): euro (and other Member State currency) banknotes to Russia. -/
def banknotesProhibited (p : BanknotePurpose) : Bool := p == .other

/-- Art. 5j: credit rating services as of the entry into force, subscription services as of
    15 April 2022; Art. 5j(3) exempts Member State nationals and residence permit holders. -/
def creditRatingProhibited (subscription russianLinked exempt : Bool) (d : Date) : Bool :=
  russianLinked && !exempt && (!subscription || decide ((⟨2022, 4, 15⟩ : Date) ≤ d))

/-- Art. 5k(2)(a) to (e). -/
inductive Ground5k where
  | civilNuclear | space | soleSupplier | diplomatic | energyMetals
  deriving DecidableEq, Repr

/-- A public or concession contract within the scope of the procurement Directives. -/
structure Tender where
  /-- Art. 5k(1)(a), (c): Russian national, resident or entity, or acting on its behalf. -/
  contractorRussian : Bool := false
  /-- Art. 5k(1)(b): Russian ownership of the contractor, basis points. -/
  contractorRussianBp : Nat := 0
  /-- Shares of the contract value, basis points, of Russian subcontractors, suppliers or
      entities whose capacities are relied on. -/
  russianSubShares : List Nat := []
  concluded : Date
  executed : Date
  ground : Option Ground5k := none

/-- Art. 5k(1): subcontractors above 10 % of the contract value. -/
def subThresholdBp : Nat := 1000

/-- Art. 5k(1), (2), (4). -/
def Tender.prohibited (t : Tender) : Bool :=
  (t.contractorRussian || decide (5000 < t.contractorRussianBp)
    || t.russianSubShares.any (fun s => decide (subThresholdBp < s)))
    && !wd5k.covers t.concluded t.executed && t.ground.isNone

/-- Art. 5k(1): a Russian supplier at exactly 10 % of the value does not taint the contract. -/
theorem sub_at_ten_percent (t : Tender) (hc : t.contractorRussian = false)
    (hb : t.contractorRussianBp = 0) (hs : t.russianSubShares = [1000]) : t.prohibited = false := by
  simp [Tender.prohibited, hc, hb, hs, subThresholdBp]

/-- Art. 5l(2)(a) to (j). -/
inductive Purpose5l where
  | humanitarian | phytosanitary | spaceIter | civilNuclear | mobility | climate
  | diplomatic | chambersCulture | civilSociety | historical | other
  deriving DecidableEq, Repr

/-- Art. 5l(1), (2): support under Union, Euratom or national programmes to Russian entities
    (or entities over 50 % owned by them) is prohibited except for the purposes of (2).
    Climate programmes exclude research and innovation support (point (f)). -/
def programmeSupportProhibited (russian : Bool) (p : Purpose5l) (researchInnovation : Bool) :
    Bool :=
  russian && (p == .other || (p == .climate && researchInnovation))

/-- Art. 5m(5), (6). -/
inductive Ground5m where
  /-- (5)(a): completion by 5 September 2022 of termination operations begun before
      11 May 2022 (paragraph 2 only). -/
  | termination (initiated : Date)
  /-- (5)(b): no funds made available to the covered persons (paragraph 2 only). -/
  | noFunds
  /-- (6)(a) to (c): humanitarian, civil society, pensions, insurance, charities, sports,
      minors (paragraphs 1 and 2). -/
  | purpose
  deriving DecidableEq, Repr

/-- A trust service under Art. 5m. -/
structure TrustService where
  date : Date
  /-- Paragraph 2 (trustee, nominee) rather than paragraph 1 (registration, address,
      management). -/
  trustee : Bool
  /-- Trustor or beneficiary covered by paragraph 1(a) to (e). -/
  russian : Bool := true
  /-- Art. 5m(4): trustor or beneficiary a Member State, EEA or Swiss national or permit
      holder. -/
  exemptPerson : Bool := false
  /-- Art. 5m(3): termination by 5 July 2022 of a contract concluded on this date. -/
  terminating : Option Date := none
  ground : Option Ground5m := none

/-- Art. 5m(2), (3): 5 July 2022; 9 April 2022. -/
def trustDeadline : Date := ⟨2022, 7, 5⟩

/-- Art. 5m(1) to (6). -/
def TrustService.prohibited (s : TrustService) : Bool :=
  let started := !s.trustee || decide (trustDeadline ≤ s.date)
  let term := optBefore s.terminating ⟨2022, 4, 9⟩ && decide (s.date ≤ trustDeadline)
  let der := match s.ground with
    | some (.termination i) => s.trustee && decide (i < ⟨2022, 5, 11⟩)
        && decide (s.date ≤ ⟨2022, 9, 5⟩)
    | some .noFunds => s.trustee
    | some .purpose => true
    | none => false
  s.russian && !s.exemptPerson && started && !term && !der

/-- Art. 5m(5)(b): the "no funds" derogation is not available for paragraph 1 services. -/
theorem no_funds_only_trustee (s : TrustService) (ht : s.trustee = false)
    (hg : s.ground = some .noFunds) (hr : s.russian = true) (he : s.exemptPerson = false)
    (hn : s.terminating = none) : s.prohibited = true := by
  simp [TrustService.prohibited, ht, hg, hr, he, hn, optBefore]

/-- Art. 5m(7): the Member State informs the Commission (only) within two weeks. -/
def trustAuthorisationNotice (hol : List Date) (granted : Date) : Nat :=
  periodEnd hol granted (.weeks 2)

/-! ## Critical infrastructure, gas storage, CPC (Arts. 5o, 5p, 5q) -/

/-- Art. 5o: posts in governing bodies of critical infrastructure as of 27 March 2023, for
    Russian nationals or residents, unless Member State, EEA or Swiss nationals. -/
def criticalPostProhibited (russianNational residentInRussia eeaSwissNational : Bool)
    (d : Date) : Bool :=
  decide ((⟨2023, 3, 27⟩ : Date) ≤ d) && (russianNational || residentInRussia)
    && !eeaSwissNational

/-- Art. 5o(2), contrasted with Art. 5j(3): a Russian national with an EU residence permit is
    still barred from critical infrastructure boards (there is no permit exemption), although
    he may obtain a credit rating. -/
theorem permit_holder_board_vs_rating :
    criticalPostProhibited true false false ⟨2026, 12, 11⟩ = true ∧
    creditRatingProhibited false true true ⟨2026, 12, 11⟩ = false := by decide

/-- Art. 5p(1), (3): gas storage capacity (not LNG storage) to Russian persons, entities more
    than 50 % owned by them, or their agents, unless authorised for critical energy supply. -/
def gasStorageProhibited (russian : Bool) (ownershipBp : Nat) (lngFacility energyAuthorised : Bool) :
    Bool :=
  (russian || decide (5000 < ownershipBp)) && !lngFacility && !energyAuthorised

/-- Art. 5q(1): the export lists the CPC derogation covers (Arts. 2, 2a, 3, 3f, 3k). -/
def cpcList : ExportList → Bool
  | .dualUse | .annexVII | .software | .maritime | .industrial => true
  | _ => false

/-- Art. 5q(1)(a) to (d), (4): the CPC goods derogation. -/
def cpcGoodsAuthorisable (l : ExportList) (kazakhOil necessary sameType commensurate
    unionProvider endUserCertificate : Bool) : Bool :=
  cpcList l && kazakhOil && necessary && sameType && commensurate && unionProvider
    && endUserCertificate

/-- Art. 5q(2): auditing, engineering, legal advisory, technical testing and analysis (points
    (a) to (c) of Art. 5n(1)); not advertising or IT consultancy. -/
def cpcService : Service → Bool
  | .legal | .accounting | .engineering => true
  | _ => false

/-- Art. 5q(2), (4). -/
def cpcServicesAuthorisable (s : Service) (kazakhOil necessary unionProvider reports : Bool) :
    Bool :=
  cpcService s && kazakhOil && necessary && unionProvider && reports

/-- Art. 5q(1): no CPC derogation for firearms or military goods. -/
theorem cpc_no_military : cpcGoodsAuthorisable .military true true true true true true = false :=
  rfl

/-! ## IP offices, donations, reinsurance, diplomats (Arts. 5s, 5t, 5u, 5v, 5w) -/

/-- An applicant before an IP office. -/
structure Applicant where
  russianNational : Bool := false
  residentInRussia : Bool := false
  establishedInRussia : Bool := false
  /-- Art. 5s(5): Member State, EEA or Swiss national, or permit holder. -/
  exempt : Bool := false

/-- Art. 5s(1), (5). -/
def Applicant.covered (a : Applicant) : Bool :=
  (a.russianNational || a.residentInRussia || a.establishedInRussia) && !a.exempt

/-- Art. 5s(1)(a): a new application is refused if any applicant, even jointly with
    non-Russians, is covered. -/
def ipApplicationRefused (as : List Applicant) : Bool := as.any Applicant.covered

/-- Art. 5s(1)(a): adding co-applicants never cures a refusal. -/
theorem joint_filing_no_cure (as bs : List Applicant) (h : ipApplicationRefused as = true) :
    ipApplicationRefused (as ++ bs) = true := by
  simp [ipApplicationRefused] at *
  obtain ⟨a, ha, hc⟩ := h
  exact Or.inl ⟨a, ha, hc⟩

/-- Art. 5t(2): the recipients covered. -/
inductive Recipient5t where
  | europeanParty | nationalParty | ngo | media | research | researcher
  /-- EuXFEL, FAIR, ESRF (research institutions, with a derogation of their own). -/
  | facility
  | other
  deriving DecidableEq, Repr

/-- Art. 5t(1) to (3a): donations or support from the Russian Government, state-owned Russian
    entities, their non-Union subsidiaries or agents. Derogation (3): NGOs and media, no
    interference with democratic processes; (3a): the three facilities, under international
    agreements with Russia. -/
def donationProhibited (r : Recipient5t) (fromRussianState authorised noInterference
    intlAgreement : Bool) : Bool :=
  let der := match r with
    | .ngo | .media => authorised && noInterference
    | .facility => authorised && intlAgreement
    | _ => false
  fromRussianState && r != .other && !der

/-- Art. 5t(3): political parties cannot be authorised. -/
theorem party_no_derogation (a n i : Bool) : donationProhibited .nationalParty true a n i = true :=
  rfl

/-- Art. 5u: risk transfer for insurance of vessels or aircraft operated by Russia is
    prohibited during the five years following their sale or lease. -/
def reinsuranceProhibited (saleOrLease d : Date) : Bool :=
  decide (saleOrLease < d) && decide (d ≤ saleOrLease.addMonths 60)

/-- The last working day strictly before day `n` (searching at most `fuel` days back). -/
def prevWorkingDay (hol : List Date) : Nat → Nat → Nat
  | 0, n => n
  | f + 1, n => if isWorkingDay hol n then n else prevWorkingDay hol f (n - 1)

/-- The last working day before day `n`. -/
def lastWorkingDayBefore (hol : List Date) (n : Nat) : Nat := prevWorkingDay hol 30 (n - 1)

/-- A journey of a Russian diplomat under Art. 5v. -/
structure TravelNotice where
  /-- Public holidays of each Member State concerned by the travel. -/
  calendars : List (List Date) := [[]]
  entryDay : Date
  entryHour : Nat
  notifiedDay : Date
  notifiedHour : Nat
  /-- Art. 5v(2). -/
  minorOrOutsideHousehold : Bool := false
  /-- Art. 5v(3): travel to the Member State that issued the permit or visa. -/
  toIssuingState : Bool := false

/-- Art. 5v(6): from 25 January 2026. -/
def diplomatNoticeFrom : Date := ⟨2026, 1, 25⟩

/-- Art. 5v(1) to (3), (6). -/
def TravelNotice.required (t : TravelNotice) : Bool :=
  decide (diplomatNoticeFrom ≤ t.entryDay) && !t.minorOrOutsideHousehold && !t.toIssuingState

/-- Art. 5v(1): notified no later than the last working day before entry in each Member State
    concerned (the earliest applies), and in any case 24 hours before entry. -/
def TravelNotice.inTime (t : TravelNotice) : Bool :=
  t.calendars.all (fun hol => decide (t.notifiedDay.toDays ≤ lastWorkingDayBefore hol t.entryDay.toDays))
    && decide (stamp t.notifiedDay t.notifiedHour + 24 ≤ stamp t.entryDay t.entryHour)

/-- Art. 5v(1): a timely notice is always at least 24 hours ahead. -/
theorem notice_24h (t : TravelNotice) (h : t.inTime = true) :
    stamp t.notifiedDay t.notifiedHour + 24 ≤ stamp t.entryDay t.entryHour := by
  simp [TravelNotice.inTime] at h
  exact h.2

/-- Art. 5w(3): a Member State informs the Council at least 5 days before its national
    authorisation requirement enters into force; Art. 5w(4): from 25 January 2026. -/
def nationalMeasureNoticeOk (informed entryIntoForce : Date) : Bool :=
  decide (informed.toDays + 5 ≤ entryIntoForce.toDays)
    && decide (diplomatNoticeFrom ≤ entryIntoForce)

/-- Art. 5w(2)(b), (d), (e): the national requirement cannot apply to minors or non-household
    family, international obligations (organisations, UN, OSCE, Lateran pact, privileges) or
    conferences of the EU, UN, Council of Europe, OSCE, OECD or NATO. -/
def nationalRequirementApplies (minorOrNonHousehold intlObligation conference : Bool) : Bool :=
  !minorOrNonHousehold && !intlObligation && !conference

/-! ## No claims and recovery of damages (Arts. 11(2) to (2b), 11a to 11f) -/

/-- Art. 11(2): the claimant bears the burden of proving that satisfying the claim is not
    prohibited; without that proof enforcement fails, whatever the facts. -/
def claimEnforced (provedNotProhibited : Bool) : Bool := provedNotProhibited

/-- A decision given outside the Member States. -/
inductive ForeignDecision where
  /-- Art. 11(2a), (2b): ISDS decisions invoked by persons of Art. 11(1)(a) to (c). -/
  | isdsByRussian
  /-- Art. 11c(1): Russian decisions under Art. 248.1 or 248.2 of the Arbitration Procedure
      Code or other Russian law holding a Union person liable over an affected contract. -/
  | russianAgainstUnionPerson
  /-- Art. 11c(2): Russian criminal assistance or sanctions for breach of such a decision. -/
  | russianCriminal
  /-- Anything else (ordinary rules of recognition apply). -/
  | other
  deriving DecidableEq, Repr

/-- Arts. 11(2a), (2b), 11c: no recognition, effect or enforcement in a Member State. -/
def recognitionBarred (d : ForeignDecision) : Bool := d != .other

/-- A damages claim before a Member State court under Arts. 11a or 11b. -/
structure DamagesClaim where
  /-- The claimant is a person of Art. 13(c) or (d) (Member State national or Union entity). -/
  unionClaimant : Bool := true
  /-- The claimant has effective access to remedies in the relevant jurisdiction. -/
  effectiveRemedy : Bool := false
  /-- The contract or transaction was affected by the measures. -/
  affected : Bool := true

/-- The role of the defendant. -/
inductive Defendant where
  /-- Art. 11a(1): an Art. 11(1)(a) to (d) person who lodged the claim abroad, or its owner. -/
  | claimantAbroad
  /-- Art. 11a(2), 11b(1a): a person seeking or cooperating in enforcement in a third country
      other than Russia, or its owner. -/
  | enforcer
  /-- Art. 11b(1): beneficiary of, or responsible for, a Decree No 302 decision. -/
  | decreeBeneficiary
  | lawyer
  | judge
  /-- Art. 11a(2): a Union person against whom the judgment was given. -/
  | unionDebtor
  deriving DecidableEq, Repr

/-- Arts. 11a and 11b: damages are recoverable from the defendant. `inRussia` is the place of
    the enforcement proceedings for an enforcer; `illegalUnderIntlLaw`: the Decree No 302
    decision is illegal under customary international law or a bilateral investment treaty. -/
def damagesRecoverable (c : DamagesClaim) (d : Defendant) (inRussia illegalUnderIntlLaw : Bool) :
    Bool :=
  c.unionClaimant && !c.effectiveRemedy &&
    match d with
    | .claimantAbroad => c.affected
    | .enforcer => !inRussia
    | .decreeBeneficiary => illegalUnderIntlLaw
    | .lawyer | .judge | .unionDebtor => false

/-- Arts. 11a(2), 11b(1a): lawyers and judges are never liable. -/
theorem lawyers_immune (c : DamagesClaim) (i l : Bool) :
    damagesRecoverable c .lawyer i l = false ∧ damagesRecoverable c .judge i l = false := by
  simp [damagesRecoverable]

/-- Arts. 11a, 11b: with effective remedies abroad nothing is recoverable. -/
theorem remedy_abroad_bars (c : DamagesClaim) (h : c.effectiveRemedy = true) (d : Defendant)
    (i l : Bool) : damagesRecoverable c d i l = false := by
  simp [damagesRecoverable, h]

/-- Art. 11b(2): Member States are not liable for judgments under Art. 11b(1) and do not comply
    with decisions holding them liable. -/
def memberStateLiableFor11b : Bool := false

/-- Art. 11ca(1): an anti-suit order is available against a person of Art. 11(1)(a) to (c)
    who sued a Union person in Russia over an affected contract, in breach of an exclusive
    jurisdiction or arbitration clause, abusively under Art. 248.1 or 248.2, or in frustration
    of the measures. -/
def antiSuitAvailable (russianProceedings affected breachOrAbuseOrFrustration : Bool) : Bool :=
  russianProceedings && affected && breachOrAbuseOrFrustration

/-- Art. 11ca(2): the penalty for breach of the order, proportionate to the potential loss and
    paid to the applicant; taken here as at most the potential loss. -/
def antiSuitPenaltyOk (penaltyCents potentialLossCents : Nat) : Bool :=
  decide (penaltyCents ≤ potentialLossCents)

/-- Art. 11d: a Member State court may hear a claim under Arts. 11a, 11b, 11ca or 11e only if
    no other court of a Member State has jurisdiction and the case has a sufficient
    connection. -/
def forumNecessitatis (otherMsCourt sufficientConnection : Bool) : Bool :=
  !otherMsCourt && sufficientConnection

/-- Art. 11e: a Member State (or the Union) recovers its ISDS damages from persons of
    Art. 11(1)(a) to (c) that initiated, intervened, participated or seek enforcement, or from
    their owners. -/
def isdsRecoverable (covered involved : Bool) : Bool := covered && involved

/-- Art. 11f: Member States raise every available objection to recognition of ISDS awards
    against them related to the measures. -/
def mustObject (isdsAwardRelated : Bool) : Bool := isdsAwardRelated

/-! ## Paks II (Art. 12h) -/

/-- Art. 12h: civil nuclear activities for Paks II are outside the prohibitions if notified
    within two weeks of their start. -/
def paksExempt (hol : List Date) (civilNuclear : Bool) (started : Date) (notified : Option Date) :
    Bool :=
  civilNuclear &&
    (match notified with
     | some n => decide (n.toDays ≤ periodEnd hol started (.weeks 2))
     | none => false)

/-- Art. 12h: an unnotified activity is not exempt. -/
theorem paks_needs_notice (hol : List Date) (c : Bool) (s : Date) : paksExempt hol c s none = false := by
  simp [paksExempt]

/-! ## Gaps of the first part: Arts. 3k, 3nb, 6a, 12d, 12e, 12f -/

/-- Art. 3k(5) to (5j): authorisation grounds for Annex XXIII goods and Annex XXXVII transit. -/
inductive Ground3k where
  /-- (5)(a) medical, pharmaceutical or humanitarian; (b) lease areas; (c) civil nuclear. -/
  | medicalHumanitarian | leaseArea | civilNuclear
  /-- (5a) personal household use in Russia (listed CN codes). -/
  | household
  /-- (5aa) production of food for human consumption in Russia. -/
  | foodProduction
  /-- (5b) titanium goods for the aeronautic industry. -/
  | titanium
  /-- (5c) transit of Annex XXXVII goods for the purposes of (5) and (5b). -/
  | transitPurpose
  /-- (5d) maintenance or repair of medical devices. -/
  | medicalDevices
  /-- (5e) Sakhalin-2, goods in the Union as of 25 June 2024. -/
  | sakhalin
  /-- (5f) re-export of goods imported under Art. 3i(3f) (Druzhba). -/
  | druzhba
  /-- (5g) civilian telecoms not publicly owned. -/
  | telecom
  /-- (5h) packaging of food, beverages and pharmaceuticals. -/
  | packaging
  /-- (5i) CN 3402 90, contracts before 1 January 2025, until 1 January 2028 or expiry. -/
  | legacy3402
  /-- (5j) transit of CN 3403 19 80 from Hungary to Azerbaijan. -/
  | hungaryAzerbaijan
  deriving DecidableEq, Repr

/-- Art. 3k(6): the grounds for which reasonable grounds of military end-use bar the
    authorisation ((5), (5a), (5aa), (5b), (5c), (5d)). -/
def Ground3k.militaryBar : Ground3k → Bool
  | .medicalHumanitarian | .leaseArea | .civilNuclear | .household | .foodProduction
  | .titanium | .transitPurpose | .medicalDevices => true
  | _ => false

/-- Art. 3k(1a), (5c), (5j): grounds that concern the transit ban (the others concern the
    export ban of (1), (1b), (2)). -/
def Ground3k.forTransit : Ground3k → Bool
  | .transitPurpose | .hungaryAzerbaijan => true
  | _ => false

/-- Art. 3k: the authorisation may lawfully be granted. -/
def ground3kAuthorisable (g : Ground3k) (transit militaryEndUseRisk : Bool)
    (concluded : Option Date) (expiry : Option Date) (d : Date) : Bool :=
  g.forTransit == transit && !(g.militaryBar && militaryEndUseRisk)
    && (g != .legacy3402 || (optBefore concluded ⟨2025, 1, 1⟩ && endOrExpiry ⟨2028, 1, 1⟩ expiry d))

/-- Art. 3k(1a), (4a): the transit of Annex XXXVII goods via Russia is prohibited unless exempt
    (non-military emergencies, para. 4a) or authorised. -/
def annexXXXVIITransitProhibited (emergencyNonMilitary : Bool) (g : Option Ground3k) (risk : Bool)
    (d : Date) : Bool :=
  !emergencyNonMilitary &&
    !(match g with | some g => ground3kAuthorisable g true risk none none d | none => false)

/-- Art. 3k(6): food production goods cannot be authorised with a military end-use risk, but
    the packaging ground of (5h) is outside paragraph 6. -/
theorem military_bar_selective (d : Date) :
    ground3kAuthorisable .foodProduction false true none none d = false ∧
    ground3kAuthorisable .packaging false true none none d = true := by
  constructor <;> rfl

/-- Art. 3nb(1) to (5): temporary storage or free-zone placement of Russian crude oil or
    petroleum products in the Union. -/
def oilStorageProhibited (d : Date) (inUnionOn25Feb2025 pipelineMemberState
    nonRussianOriginAndOwner seizedAuthorised : Bool) : Bool :=
  !(inUnionOn25Feb2025 && decide (d ≤ ⟨2025, 5, 26⟩)) && !pipelineMemberState
    && !nonRussianOriginAndOwner && !seizedAuthorised

/-- Arts. 2d(3), 6a(2): before authorising a transaction essentially identical to one denied
    by another Member State (denial still valid), the Member State consults it; if it then
    grants, it informs the others and the Commission. -/
def grantLawfulAfterDenial (identicalDenialValid consulted informed : Bool) : Bool :=
  !identicalDenialValid || (consulted && informed)

/-- Art. 6a(1): denials are notified within two weeks. -/
def denialNoticeDeadline (hol : List Date) (denied : Date) : Nat :=
  periodEnd hol denied (.weeks 2)

/-- Art. 12d: pilot services necessary for maritime safety are outside every prohibition. -/
def pilotServiceExempt (maritimeSafety : Bool) : Bool := maritimeSafety

/-- Art. 12e: goods physically in the Union may be released if presented to customs before the
    later of entry into force and applicability of the import ban, unless circumvention is
    suspected; re-export to Russia is never authorised. -/
def customsReleaseAllowed (presented banStart : Date) (circumventionSuspected toRussia : Bool) :
    Bool :=
  decide (presented < banStart) && !circumventionSuspected && !toRussia

/-- Art. 12f(1), (4), (5): exports of Annex XXXIII goods to the third country specified there
    are prohibited, with the same exemptions and derogations as for Russia. -/
def annexXXXIIIProhibited (listedForCountry exemptForRussia authorisableForRussia
    authorised : Bool) : Bool :=
  listedForCountry && !exemptForRussia && !(authorisableForRussia && authorised)

/-- Art. 12f(4): an export exempt for Russia is exempt for the listed third country. -/
theorem annexXXXIII_mirror (a b : Bool) : annexXXXIIIProhibited true true a b = false := by
  simp [annexXXXIIIProhibited]

end EuLaw.Sanctions.Russia833B
