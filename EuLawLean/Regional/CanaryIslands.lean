import EuLawLean.Time.Reg1182_71

/-!
# Regulation (EEC) No 1911/91: application of Community law to the Canary Islands

Source: Council Regulation (EEC) No 1911/91 of 26 June 1991 on the application of the provisions
of Community law to the Canary Islands, OJ L 171, 29.6.1991, p. 1,
<https://eur-lex.europa.eu/eli/reg/1991/1911>, adopted under the first subparagraph of
Art. 25(4) of the 1985 Act of Accession of Spain and Portugal, as amended by:

* Council Regulation (EEC) No 284/92 of 3 February 1992 (OJ L 31, 7.2.1992, p. 6): Art. 10(2),
  the specific supply arrangements to enter into force no later than 1 July 1992;
* Council Regulation (EC) No 2674/1999 of 13 December 1999 (OJ L 326, 18.12.1999, p. 3): second
  subparagraph of Art. 5(2) and the Annex (suspension of the APIM reduction from 30 December
  1999 to 30 June 2000 for listed products);
* Council Regulation (EC) No 1105/2001 of 30 May 2001 (OJ L 151, 7.6.2001, p. 1, applicable from
  1 January 2001): "31 December 2000" replaced by "31 December 2001" in Art. 5(1), 5(6) and 6(1).

Text retrieved from CELLAR on 10 December 2026; the latest consolidated version is
01991R1911-20010101 (the only consolidations are 19910701, 19920101, 19991218, 20010101).

## Status (10 December 2026)

* CELLAR flags the Regulation in force (no end of validity) and lists no repealing act; no
  amendment since 2001 and no pending proposal. It was never formally repealed.
* It is however largely spent. All its transitional machinery ended by 31 December 2001 at the
  latest: the APIM tax (Art. 5, last date 31.12.2001), the progressive introduction of the
  Common Customs Tariff (Art. 6(1), 31.12.2001), the suspension of CCT for CAP products until the
  supply arrangements (Art. 6(2); Regulation (EEC) No 1601/92, at the latest 1 July 1992),
  the "arbitrio insular, tarifa especial" (Art. 6(4), 31.12.1992 and 31.12.2000), the safeguard
  clause (Art. 11, 31.12.1999) and the programme of options (Art. 9, adopted as Council Decision
  91/314/EEC "Poseican" of 26 June 1991, before the 31.12.1992 deadline).
* Still meaningful: Art. 1 (Community, now Union, law applies to the Canary Islands, which are
  part of the customs territory), Arts. 2 and 3 (CAP and CFP apply as in mainland Spain, now with
  the outermost-region specific measures of Regulation (EU) No 228/2013 "POSEI"), Art. 4
  (outside the VAT territory: now Art. 6(1)(b) of Directive 2006/112/EC; outside the excise
  territory: now Art. 4(2)(a) of Directive (EU) 2020/262, with Spain's option of Art. 4(4)),
  Art. 6(3) and Art. 7 (common commercial policy with specific tariff measures for sensitive
  products, e.g. the CCT suspensions of Regulation (EU) 2021/2048 and the fishery quotas of
  Regulation (EU) 2020/1785, now adopted under Art. 349 TFEU).
* Since the Treaty of Amsterdam the legal basis for specific measures is Art. 299(2) EC, now
  Art. 349 TFEU, with Art. 355(1) TFEU listing the Canary Islands among the outermost regions.
  No override for tools/crossref/overrides.json is proposed: the act is not entirely spent.

## AIEM tax (successor of the APIM)

The "Arbitrio sobre las Importaciones y Entregas de Mercancías en las islas Canarias" replaced
the APIM in 2002 (Spanish Law 20/1991 as amended; national rates are not modelled). The Council
authorises Spain, by derogation from Arts. 28, 30 and 110 TFEU, to exempt or reduce it for local
products:

* Council Decision 2002/546/EC (from 1.1.2002, until 31.12.2011; extended to 31.12.2013 by
  Decision No 895/2011/EU and to 30.6.2014 by Decision No 1413/2013/EU): differentials of 5, 15
  or 25 % by Annex section, minimum tax on cigarettes up to EUR 6 per 1 000;
* Council Decision No 377/2014/EU (from 1.7.2014 until 31.12.2020): 5, 10, 15 or 25 % by Annex
  section, minimum tax on cigarettes up to EUR 18 per 1 000, report by 30.9.2017;
* Council Decision (EU) 2020/1792 (from 1.1.2021 until 31.12.2027, in force): a single maximum
  differential of 15 %, not above the proven additional costs and not above what is strictly
  necessary (Art. 1(2)); fiscal advantage capped at EUR 150 million per annum except in duly
  justifiable cases (Art. 1(3)); product selection criteria (Art. 2(1): local market share at
  least 5 %, imports at least 10 %, additional costs) and derogation grounds (Art. 2(2)); initial
  list by 1.1.2021 (Art. 3); monitoring report by 30.9.2025 (Art. 4, Annex II, years 2019 to
  2024); Annex I product categories by HS heading.

CELLAR still flags Decision 377/2014 in force although it applied only until 31 December 2020.
As of 10 December 2026 no Council decision or Commission proposal for the period after 2027 was
found (the Spanish monitoring report of 2025 is the basis for a possible renewal).

## Assumptions

* Art. 6(1) "increased by 10 % per year": read as 10 percentage points of the CCT rate per year
  from 50 % in 1995, so 60 % in 1996 up to 100 % in 2000; the extension of the transitional
  period to 31.12.2001 by Regulation 1105/2001 does not change the share, already 100 %.
* Art. 5(2) "reduced by 20 % each year so that the tax will disappear": linear, 20 % of the rate
  set for 1995 each 1 January from 1996, so 0 in 2000; the Annex products keep the 1999 level
  from 30.12.1999 to 30.6.2000 (Regulation 2674/1999). Regulation 1105/2001 extended the outer
  date of the authorisation to 31.12.2001 but set no new rate path, so the model gives 0 in 2001.
* Rates are in basis points (1 bp = 0.01 %), duties and amounts in cents, with floor rounding.
* Art. 5(5): the Commission's two months are a Council-act period under Regulation 1182/71
  (Art. 3(2)(c), 3(4)); silence means deemed approval from the day after the period ends.
* Products are identified by their CN code as a string of digits without spaces; an Annex entry
  covers every code that starts with it.
-/

namespace EuLaw.Regional.CanaryIslands

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Key dates -/

/-- Art. 10(1): entry into force on 1 July 1991. -/
def entryIntoForce : Date := ⟨1991, 7, 1⟩

/-- Art. 10(2) as amended by Regulation 284/92: the specific supply arrangements of Art. 2(2)
    enter into force no later than 1 July 1992 (Regulation (EEC) No 1601/92). -/
def supplyArrangementsDate : Date := ⟨1992, 7, 1⟩

/-- Arts. 5(1), 5(6), 6(1) as amended by Regulation 1105/2001: end of the transitional period. -/
def transitionalEnd : Date := ⟨2001, 12, 31⟩

/-- The original end of the transitional period, before Regulation 1105/2001. -/
def originalTransitionalEnd : Date := ⟨2000, 12, 31⟩

/-- Art. 11: last day on which the Act of Accession safeguard measures may apply. -/
def safeguardEnd : Date := ⟨1999, 12, 31⟩

/-- Art. 9: the programme of options must be given effect before 31 December 1992. -/
def programmeDeadline : Date := ⟨1992, 12, 31⟩

/-- Council Decision 91/314/EEC (Poseican), the Art. 9 programme, took effect on 1 July 1991. -/
def poseicanDate : Date := ⟨1991, 7, 1⟩

/-- The reference date of this formalisation. -/
def today : Date := ⟨2026, 12, 10⟩

/-! ## Status of each provision -/

/-- The operative provisions of the Regulation (paragraph level where it matters). -/
inductive Provision where
  | art1 | art2_1 | art2_2 | art2_3 | art3 | art4_1 | art4_2
  | art5 | art6_1 | art6_2 | art6_3 | art6_4 | art6_5
  | art7 | art8 | art9 | art10_1 | art10_2 | art10_3 | art11
  deriving DecidableEq, Repr

/-- All provisions. -/
def Provision.all : List Provision :=
  [.art1, .art2_1, .art2_2, .art2_3, .art3, .art4_1, .art4_2, .art5, .art6_1, .art6_2, .art6_3,
   .art6_4, .art6_5, .art7, .art8, .art9, .art10_1, .art10_2, .art10_3, .art11]

/-- Last day on which a provision has effect, `none` for the permanent ones.
    * Arts. 5, 6(1), 6(5): transitional period (Art. 6(5) only bites while the Canary duty is
      below the CCT); Art. 8 concerns the change of trade arrangements during that period.
    * Art. 6(2), 10(2): until the supply arrangements, at the latest 30 June 1992.
    * Art. 6(4): the latest date is 31 December 2000 (sensitive products, third countries).
    * Art. 9: deadline 31 December 1992 (met by Decision 91/314/EEC).
    * Art. 11: 31 December 1999. -/
def Provision.lastDay : Provision → Option Date
  | .art5 | .art6_1 | .art6_5 | .art8 => some transitionalEnd
  | .art6_2 | .art10_2 => some ⟨1992, 6, 30⟩
  | .art6_4 => some originalTransitionalEnd
  | .art9 => some programmeDeadline
  | .art11 => some safeguardEnd
  | _ => none

/-- A provision has effect on `d` if `d` is on or after entry into force and not after its last
    day. -/
def Provision.operativeOn (p : Provision) (d : Date) : Bool :=
  decide (entryIntoForce ≤ d) &&
    match p.lastDay with
    | none => true
    | some e => decide (d ≤ e)

/-- The provisions still operative on 10 December 2026. -/
def operativeToday : List Provision := Provision.all.filter (·.operativeOn today)

/-- On 10 December 2026 exactly the permanent provisions remain: Arts. 1, 2, 3, 4, 6(3), 7,
    10(1) and 10(3). Everything else is spent. -/
theorem operativeToday_eq :
    operativeToday = [.art1, .art2_1, .art2_2, .art2_3, .art3, .art4_1, .art4_2, .art6_3, .art7,
      .art10_1, .art10_3] := by decide

/-- Every transitional provision was spent by the end of 2001. -/
theorem transitional_spent_after_2001 (p : Provision) (h : p.lastDay ≠ none) :
    p.operativeOn ⟨2002, 1, 1⟩ = false := by
  cases p <;> simp_all [Provision.lastDay, Provision.operativeOn] <;> decide

/-- Art. 9 was complied with: Poseican took effect before the deadline. -/
theorem poseican_in_time : poseicanDate ≤ programmeDeadline := by decide

/-! ## Content of the permanent provisions (Arts. 1, 2, 3, 7, 8) -/

/-- Art. 1: the provisions for which the Act of Accession provided derogations apply to the
    Canary Islands on the terms of this Regulation; Arts. 2(1), 3 and 7: the common
    agricultural, fisheries and commercial policies apply on the terms laid down for (mainland)
    Spain. -/
inductive Policy where
  | agricultural | fisheries | commercial
  deriving DecidableEq, Repr

/-- Arts. 2(1), 3 and 7: the reference terms of each policy. -/
def Policy.terms : Policy → String
  | .agricultural | .fisheries => "terms laid down for mainland Spain"
  | .commercial => "terms laid down for Spain in the Act of Accession"

/-- Art. 2(1): the CAP applies from the entry into force of the specific supply arrangements of
    Art. 2(2) (Poseican); Art. 3: the CFP from the entry into force of this Regulation. -/
def Policy.appliesFrom : Policy → Date
  | .agricultural => poseicanDate
  | .fisheries | .commercial => entryIntoForce

/-- Art. 2(1), first indent: the supplementary trade mechanism of the Act of Accession does not
    apply to products entering the Canary Islands; second indent: Canary products sent to the
    rest of the Community follow the rules for mainland Spain. -/
def supplementaryTradeMechanismOnEntry : Bool := false

/-- Art. 2(2) and (3), Art. 3, second sentence: the CAP is accompanied by specific supply
    arrangements, and both CAP and CFP take account of the special features of Canary
    production. Art. 7: the commercial policy is without prejudice to the specific measures of
    Arts. 2(2), 6(3) and 10(3). -/
def specificMeasures : Policy → List String
  | .agricultural => ["specific supply arrangements (Art. 2(2))",
      "special features of production (Art. 2(3))"]
  | .fisheries => ["special features of production (Art. 3)"]
  | .commercial => ["Art. 2(2)", "Art. 6(3)", "Art. 10(3)"]

/-- Art. 8: the Commission takes measures against speculative movements or trade deflection
    caused by the change of trade arrangements (operative during the transitional period). -/
def antiDeflectionMeasure (speculativeOrDeflection : Bool) (d : Date) : Bool :=
  speculativeOrDeflection && Provision.art8.operativeOn d

/-- Art. 2(1): the CAP applied once the supply arrangements took effect, after the Regulation
    entered into force. -/
theorem cap_after_entry : entryIntoForce ≤ Policy.agricultural.appliesFrom := by decide

/-! ## Territorial status today (Art. 4, Art. 355(1) TFEU, VAT and excise Directives) -/

/-- Places relevant for moving goods. -/
inductive Place where
  | canaryIslands | mainlandSpain | otherMemberState | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 1 and the integration into the customs territory (now Art. 4 of the Union Customs Code,
    Regulation (EU) No 952/2013): the Canary Islands are in the customs territory. -/
def Place.inCustomsTerritory : Place → Bool
  | .thirdCountry => false
  | _ => true

/-- Art. 4(1), now Art. 6(1)(b) of Directive 2006/112/EC: outside the VAT territory. -/
def Place.inVATTerritory : Place → Bool
  | .canaryIslands | .thirdCountry => false
  | _ => true

/-- Art. 4(2), now Art. 4(2)(a) of Directive (EU) 2020/262: outside the excise territory unless
    Spain declares otherwise under Art. 4(4) (no such declaration has been made). -/
def Place.inExciseTerritory (spainDeclared : Bool := false) : Place → Bool
  | .canaryIslands => spainDeclared
  | .thirdCountry => false
  | _ => true

/-- Customs import: entry from outside the customs territory. -/
def customsImport (src dst : Place) : Bool := !src.inCustomsTerritory && dst.inCustomsTerritory

/-- VAT import (Art. 30 of Directive 2006/112/EC, second paragraph included): entry into the VAT
    territory from outside it, including goods in free circulation from the Canary Islands. -/
def vatImport (src dst : Place) : Bool := !src.inVATTerritory && dst.inVATTerritory

/-- Goods leaving the VAT territory (export exemption, Art. 146 of Directive 2006/112/EC). -/
def vatExport (src dst : Place) : Bool := src.inVATTerritory && !dst.inVATTerritory

/-- Goods sent from the Canary Islands to mainland Spain are a VAT import but no customs import:
    no customs duty, yet VAT is due on importation. -/
theorem canary_to_mainland : vatImport .canaryIslands .mainlandSpain = true ∧
    customsImport .canaryIslands .mainlandSpain = false := by decide

/-- The converse: goods sent to the Canary Islands leave the VAT territory. -/
theorem mainland_to_canary : vatExport .mainlandSpain .canaryIslands = true ∧
    customsImport .mainlandSpain .canaryIslands = false := by decide

/-- A customs import into the Union is always also a VAT import, except into the Canary
    Islands (where the local IGIC and AIEM apply instead). -/
theorem customs_import_vat (dst : Place) (h : customsImport .thirdCountry dst = true) :
    vatImport .thirdCountry dst = true ↔ dst ≠ .canaryIslands := by
  cases dst <;> simp_all [customsImport, vatImport, Place.inCustomsTerritory, Place.inVATTerritory]

/-! ## Art. 6: progressive introduction of the Common Customs Tariff -/

/-- Art. 6(1): percentage of the CCT rate applicable in calendar year `y` during the
    transitional period: 30 % up to 1992, 35 % in 1993, 40 % in 1994, 50 % in 1995, then plus
    10 points a year up to 100 %. -/
def cctShareInYear (y : Nat) : Nat :=
  if y ≤ 1992 then 30
  else if y = 1993 then 35
  else if y = 1994 then 40
  else if y = 1995 then 50
  else min 100 (50 + 10 * (y - 1995))

/-- Art. 6(1), (2): percentage of the CCT rate applicable on `d` to a product; CAP products bear
    no CCT before the supply arrangements (Art. 6(2); the Protocol 2 regime continued), and the
    CCT applies in full after the transitional period. -/
def cctShareOn (cap : Bool) (d : Date) : Nat :=
  if cap && decide (d < supplyArrangementsDate) then 0
  else if transitionalEnd < d then 100
  else cctShareInYear d.year

/-- The duty (in cents) on a good whose full CCT duty is `cctDuty`, floor rounding. -/
def canaryDuty (cap : Bool) (d : Date) (cctDuty : Nat) : Nat := cctDuty * cctShareOn cap d / 100

/-- Art. 6(5): where trade is deflected, the Commission may levy the difference in import duties
    when the goods enter the rest of the customs territory. -/
def deflectionLevy (cap : Bool) (d : Date) (cctDuty : Nat) : Nat :=
  cctDuty - canaryDuty cap d cctDuty

/-- The phasing share is never above 100 %. -/
theorem cctShareInYear_le (y : Nat) : cctShareInYear y ≤ 100 := by
  unfold cctShareInYear; split <;> (try split) <;> (try split) <;> (try split) <;> omega

/-- The phasing share never falls from one year to the next. -/
theorem cctShareInYear_mono {y z : Nat} (h : y ≤ z) : cctShareInYear y ≤ cctShareInYear z := by
  unfold cctShareInYear
  repeat' split
  all_goals omega

/-- The CCT applies in full from 2000 onwards. -/
theorem cctShareInYear_full {y : Nat} (h : 2000 ≤ y) : cctShareInYear y = 100 := by
  unfold cctShareInYear
  repeat' split
  all_goals omega

/-- The Canary duty is never above the CCT duty. -/
theorem canaryDuty_le (cap : Bool) (d : Date) (c : Nat) : canaryDuty cap d c ≤ c := by
  unfold canaryDuty
  have : cctShareOn cap d ≤ 100 := by
    unfold cctShareOn
    split
    · omega
    · split
      · omega
      · exact cctShareInYear_le _
  calc c * cctShareOn cap d / 100 ≤ c * 100 / 100 :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ this)
    _ = c := by omega

/-- Duty plus deflection levy restore the full CCT duty: Art. 6(5) cannot levy more than the
    difference. -/
theorem duty_add_levy (cap : Bool) (d : Date) (c : Nat) :
    canaryDuty cap d c + deflectionLevy cap d c = c := by
  have := canaryDuty_le cap d c
  unfold deflectionLevy; omega

/-- After the transitional period the Canary duty is the full CCT duty and nothing is left to
    levy under Art. 6(5). -/
theorem no_levy_after_transition (cap : Bool) (d : Date) (c : Nat) (h : transitionalEnd < d) :
    deflectionLevy cap d c = 0 := by
  have hs : cctShareOn cap d = 100 := by
    unfold cctShareOn
    have hd : decide (d < supplyArrangementsDate) = false := by
      simp only [decide_eq_false_iff_not]
      intro h2
      have : transitionalEnd < supplyArrangementsDate :=
        Nat.lt_trans h h2
      exact absurd this (by decide)
    simp [hd, h]
  unfold deflectionLevy canaryDuty; rw [hs]; omega

/-! ## Art. 5: the APIM tax -/

/-- Art. 5(3): minimum APIM rate, 0.1 % (basis points). -/
def apimMinRate : Nat := 10

/-- Art. 5(3): maximum APIM rate, 5 %, or 15 % for manufactured tobacco (CN 2402 10 00 and
    2402 20 00). -/
def apimMaxRate (tobacco : Bool) : Nat := if tobacco then 1500 else 500

/-- Art. 5(3): CN codes of manufactured tobacco with the higher ceiling. -/
def isApimTobacco (cn : String) : Bool := cn.startsWith "24021000" || cn.startsWith "24022000"

/-- Art. 5(3): a rate (bp) is within the permitted band. -/
def apimRateAllowed (tobacco : Bool) (bp : Nat) : Bool :=
  apimMinRate ≤ bp && bp ≤ apimMaxRate tobacco

/-- Art. 5(3): a rate may never be increased by more than 15 % of the initial rate. -/
def apimIncreaseAllowed (initial new : Nat) : Bool := 100 * new ≤ 115 * initial

/-- Art. 5(2): percentage of the 1995 rate applicable in year `y`: 100 % up to 1995, then 20
    points less each year, 0 from 2000. -/
def apimFactor (y : Nat) : Nat := if y ≤ 1995 then 100 else 100 - 20 * (y - 1995)

/-- Annex (Regulation 2674/1999): products whose APIM reduction is suspended from 30.12.1999 to
    30.6.2000, as CN prefixes, and the codes excluded from them. -/
def apimSuspensionAnnex : List String :=
  -- Miscellaneous foodstuffs
  ["040310", "04070090", "070190", "0702", "0703", "0803", "090121", "09019090", "1101", "1601",
   "1602", "17049071", "1806", "19019099", "1902", "19041010", "19051000", "190520", "190530",
   "190540", "190590", "20021090", "20029091", "20079110", "20079939", "20089961", "20089968",
   "2101", "2103", "2105", "21069098", "2309",
  -- Tobacco
   "24021000", "240220",
  -- Chemicals
   "28043000", "28044000", "28510030", "3208", "3209", "3213", "3401", "3402", "38099100",
  -- Paper
   "4808", "481810", "481820", "481830", "481840", "4819", "4821", "48235910", "4909", "4910",
   "4911", "56012210", "56012299",
  -- Textiles
   "611231", "611241", "6213", "6302", "6303",
  -- Metalworking industries I
   "7308", "730900", "7317", "7325", "7604", "7608", "7610", "94060031",
  -- Other manufactured goods
   "39231000", "39232100", "39233010", "39241000", "401210", "4418", "4601", "4602", "6802",
   "7010", "85445910", "9401", "9403", "9404"]

/-- The exceptions in the Annex: 1806 except 1806 20 95; 3402 except 3402 11 00, 3402 12 00,
    3402 13 00; 7309 00 except 7309 00 90. -/
def apimSuspensionExceptions : List String :=
  ["18062095", "34021100", "34021200", "34021300", "73090090"]

/-- Whether a CN code is covered by the Annex. -/
def inApimAnnex (cn : String) : Bool :=
  apimSuspensionAnnex.any (cn.startsWith ·) && !apimSuspensionExceptions.any (cn.startsWith ·)

/-- Art. 5(1), (2): APIM rate (bp) applicable on `d` to a product whose 1995 rate is `base`.
    No APIM after the transitional period, none on CAP products before the supply arrangements,
    and the Annex products keep the 1999 level from 30.12.1999 to 30.6.2000. -/
def apimRateOn (cap annex : Bool) (base : Nat) (d : Date) : Nat :=
  if transitionalEnd < d then 0
  else if cap && decide (d < supplyArrangementsDate) then 0
  else if annex && decide (⟨1999, 12, 30⟩ ≤ d) && decide (d ≤ (⟨2000, 6, 30⟩ : Date)) then
    base * apimFactor 1999 / 100
  else base * apimFactor d.year / 100

/-- The factor never exceeds 100 %. -/
theorem apimFactor_le (y : Nat) : apimFactor y ≤ 100 := by unfold apimFactor; split <;> omega

/-- The factor never rises from one year to the next. -/
theorem apimFactor_antitone {y z : Nat} (h : y ≤ z) : apimFactor z ≤ apimFactor y := by
  unfold apimFactor; split <;> split <;> omega

/-- Art. 5(2): the tax disappears from 2000 (outside the Annex suspension). -/
theorem apimFactor_zero {y : Nat} (h : 2000 ≤ y) : apimFactor y = 0 := by
  unfold apimFactor; split <;> omega

/-- The APIM rate never exceeds the 1995 rate. -/
theorem apimRateOn_le (cap annex : Bool) (base : Nat) (d : Date) :
    apimRateOn cap annex base d ≤ base := by
  have key : ∀ y, base * apimFactor y / 100 ≤ base := fun y =>
    calc base * apimFactor y / 100 ≤ base * 100 / 100 :=
          Nat.div_le_div_right (Nat.mul_le_mul_left _ (apimFactor_le y))
      _ = base := by omega
  unfold apimRateOn
  repeat' split
  all_goals first | omega | exact key _

/-- No APIM may be levied after 31 December 2001. -/
theorem apim_none_after (cap annex : Bool) (base : Nat) (d : Date) (h : transitionalEnd < d) :
    apimRateOn cap annex base d = 0 := by
  simp [apimRateOn, h]

/-- Both limits of Art. 5(3) are needed: a 15 % increase of a rate at the 5 % ceiling is
    within the increase limit but outside the band. -/
theorem increase_limit_not_enough :
    apimIncreaseAllowed 500 575 = true ∧ apimRateAllowed false 575 = false := by decide

/-! ### Art. 5(4)-(6): exemptions for local products -/

/-- Art. 5(4), (6): exemptions for local products may run until 31.12.1995, or, if maintained
    after the 1995 examination, until 31.12.2001 (31.12.2000 before Regulation 1105/2001). -/
def exemptionPermitted (maintained : Bool) (d : Date) : Bool :=
  decide (entryIntoForce ≤ d) &&
    (decide (d ≤ (⟨1995, 12, 31⟩ : Date)) || (maintained && decide (d ≤ transitionalEnd)))

/-- Art. 5(5): the Commission has two months from notification; silence means approval. The
    period ends under Regulation 1182/71 (with public holidays `hol`); the day after it, the
    arrangement is deemed approved. -/
def deemedApprovalDay (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months 2) + 1

/-- The deemed approval never comes before two calendar months have run. -/
theorem deemedApproval_after_two_months (hol : List Date) (n : Date) :
    (n.addMonths 2).toDays < deemedApprovalDay hol n := by
  have := lastDay_le_periodEnd hol n (.months 2)
  simp [Period.lastDay] at this
  unfold deemedApprovalDay; omega

/-! ## Art. 6(4): "arbitrio insular, tarifa especial" -/

/-- Origin of goods for Art. 6(4). -/
inductive Origin where
  | community | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 6(4): on Community goods until 31.12.1992, or for sensitive products authorised by the
    Council until 31.12.2000; on third-country goods phased out from 1.1.1996 and eliminated by
    31.12.2000. -/
def tarifaEspecialPermitted (o : Origin) (sensitiveAuthorised : Bool) (d : Date) : Bool :=
  decide (entryIntoForce ≤ d) &&
    match o with
    | .community =>
        decide (d ≤ (⟨1992, 12, 31⟩ : Date)) ||
          (sensitiveAuthorised && decide (d ≤ originalTransitionalEnd))
    | .thirdCountry => decide (d ≤ originalTransitionalEnd)

/-- Art. 6(4) did not benefit from the 2001 extension: the charge was gone in 2001. -/
theorem tarifaEspecial_gone_2001 (o : Origin) (s : Bool) :
    tarifaEspecialPermitted o s ⟨2001, 1, 1⟩ = false := by
  cases o <;> cases s <;> decide

/-! ## Art. 11: safeguard -/

/-- Art. 11: safeguard measures under Art. 379 of the Act of Accession until 31.12.1999. -/
def safeguardAvailable (d : Date) : Bool := decide (entryIntoForce ≤ d) && decide (d ≤ safeguardEnd)

/-! ## AIEM: Council Decisions 2002/546/EC, 377/2014/EU and (EU) 2020/1792 -/

/-- The successive authorisations of AIEM exemptions and reductions. -/
inductive AiemDecision where
  | d2002_546 | d2014_377 | d2020_1792
  deriving DecidableEq, Repr

/-- First day of application (Art. 3 of 2002/546, Art. 3 of 377/2014, Art. 5 of 2020/1792). -/
def AiemDecision.start : AiemDecision → Date
  | .d2002_546 => ⟨2002, 1, 1⟩
  | .d2014_377 => ⟨2014, 7, 1⟩
  | .d2020_1792 => ⟨2021, 1, 1⟩

/-- Last day of the authorisation (Art. 1(1); for 2002/546 as extended by Decisions 895/2011
    and 1413/2013). -/
def AiemDecision.finish : AiemDecision → Date
  | .d2002_546 => ⟨2014, 6, 30⟩
  | .d2014_377 => ⟨2020, 12, 31⟩
  | .d2020_1792 => ⟨2027, 12, 31⟩

/-- Day numbers of the boundaries, for arithmetic. -/
def b2002 : Nat := (⟨2002, 1, 1⟩ : Date).toDays
def b2014 : Nat := (⟨2014, 7, 1⟩ : Date).toDays
def b2021 : Nat := (⟨2021, 1, 1⟩ : Date).toDays
def b2028 : Nat := (⟨2028, 1, 1⟩ : Date).toDays

/-- The authorisation applicable on day number `n`. -/
def aiemRegimeOnDay (n : Nat) : Option AiemDecision :=
  if n < b2002 then none
  else if n < b2014 then some .d2002_546
  else if n < b2021 then some .d2014_377
  else if n < b2028 then some .d2020_1792
  else none

/-- The authorisation applicable on a date. -/
def aiemRegimeOn (d : Date) : Option AiemDecision := aiemRegimeOnDay d.toDays

/-- The boundaries match the dates of the Decisions: each regime starts the day after the
    previous one ends. -/
theorem boundaries_consistent :
    b2014 = AiemDecision.d2002_546.finish.toDays + 1 ∧
    b2021 = AiemDecision.d2014_377.finish.toDays + 1 ∧
    b2028 = AiemDecision.d2020_1792.finish.toDays + 1 ∧
    b2002 = AiemDecision.d2002_546.start.toDays ∧
    b2014 = AiemDecision.d2014_377.start.toDays ∧
    b2021 = AiemDecision.d2020_1792.start.toDays := by decide

/-- No gap: from 1 January 2002 to 31 December 2027 every day is covered by an authorisation. -/
theorem aiem_continuous (n : Nat) (h1 : b2002 ≤ n) (h2 : n < b2028) :
    (aiemRegimeOnDay n).isSome = true := by
  unfold aiemRegimeOnDay
  repeat' split
  all_goals first | rfl | omega

/-- After 2027, absent a new Council decision, Spain may no longer differentiate the AIEM. -/
theorem aiem_none_after_2027 (n : Nat) (h : b2028 ≤ n) : aiemRegimeOnDay n = none := by
  have : b2002 ≤ b2014 ∧ b2014 ≤ b2021 ∧ b2021 ≤ b2028 := by decide
  unfold aiemRegimeOnDay
  repeat' split
  all_goals first | rfl | omega

/-- Annex sections of the earlier Decisions (2002/546: A, B, C; 377/2014: A, B, C, D). -/
inductive AnnexSection where
  | a | b | c | d
  deriving DecidableEq, Repr

/-- Art. 1(2): maximum difference (percentage points) between the AIEM on other products and on
    local products. 2020/1792 has a single ceiling of 15 % whatever the category. -/
def maxDifferential : AiemDecision → AnnexSection → Option Nat
  | .d2002_546, .a => some 5
  | .d2002_546, .b => some 15
  | .d2002_546, .c => some 25
  | .d2002_546, .d => none
  | .d2014_377, .a => some 5
  | .d2014_377, .b => some 10
  | .d2014_377, .c => some 15
  | .d2014_377, .d => some 25
  | .d2020_1792, _ => some 15

/-- Art. 1(2)(c) of 2002/546 and 1(2)(d) of 377/2014: ceiling of the minimum tax on cigarettes,
    in cents per 1 000 cigarettes; 2020/1792 sets no figure (recital 16 only allows a minimum
    tax for specific products). -/
def cigaretteMinTaxCeiling : AiemDecision → Option Nat
  | .d2002_546 => some 600
  | .d2014_377 => some 1800
  | .d2020_1792 => none

/-- The 2020 single ceiling (15 %) is below the highest earlier ceilings (25 % for Section C of
    2002/546 and Section D of 377/2014), but above the 5 % of their Section A: the single
    ceiling is not a uniform tightening. -/
theorem ceiling_2020_vs_earlier :
    (∀ s m, maxDifferential .d2020_1792 s = some m → m = 15) ∧
    maxDifferential .d2002_546 .c = some 25 ∧ maxDifferential .d2014_377 .d = some 25 ∧
    maxDifferential .d2014_377 .a = some 5 ∧ maxDifferential .d2002_546 .a = some 5 := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  intro s m h; cases s <;> simp [maxDifferential] at h <;> omega

/-- No earlier section ceiling exceeds 25 %. -/
theorem earlier_ceilings_le (dec : AiemDecision) (s : AnnexSection) (m : Nat)
    (h : maxDifferential dec s = some m) : m ≤ 25 := by
  cases dec <;> cases s <;> simp [maxDifferential] at h <;> omega

/-- Annex I of Decision 2020/1792: product categories and their HS headings (four digits). -/
def annexI2020 : List (String × List Nat) :=
  [("Agriculture, livestock farming, forestry and fisheries",
     [203, 204, 207, 407, 603, 701, 703, 706, 708, 810]),
   ("Mining and quarrying", [2516, 6801, 6802, 6810]),
   ("Building materials", [2523, 3816, 3824, 6809, 7006, 7007, 7008, 7009, 7010]),
   ("Chemicals", [2804, 2807, 2811, 2828, 2853, 3102, 3105, 3208, 3209, 3212, 3213, 3214, 3304,
     3401, 3402, 3406, 3814, 3917, 3920, 3923, 3925, 4012]),
   ("Metal-working industries", [7308, 7309, 7604, 7608, 7610, 8415, 8424, 8907, 9403, 9404,
     9406]),
   ("Food and beverage industry", [210, 305, 403, 406, 901, 1101, 1102, 1601, 1602, 1702, 1704,
     1806, 1901, 1902, 1904, 1905, 2002, 2005, 2006, 2007, 2008, 2009, 2103, 2105, 2106, 2201,
     2202, 2203, 2204, 2208, 2309]),
   ("Tobacco", [2402]),
   ("Textiles, leather and footwear", [6109, 6112]),
   ("Paper", [4808, 4811, 4818, 4819, 4821, 4823]),
   ("Graphic arts", [4909, 4910, 4911])]

/-- Whether an HS heading falls within Annex I. -/
def inAnnexI (hs4 : Nat) : Bool := annexI2020.any (fun c => c.2.contains hs4)

/-- The category of an HS heading, if any. -/
def annexICategory (hs4 : Nat) : Option String := (annexI2020.find? (·.2.contains hs4)).map (·.1)

/-- Art. 2(2): grounds allowing a derogation from the market share thresholds. -/
inductive DerogationGround where
  | labourIntensive | strategic | periodicalFluctuations | disadvantagedArea | healthCrisis
  deriving DecidableEq, Repr

/-- A locally produced product considered for the AIEM list. Shares in basis points of the local
    market (10 000 = 100 %); tax rates in basis points. -/
structure AiemProduct where
  hs4 : Nat
  localShare : Nat
  importShare : Nat
  additionalCosts : Bool
  derogation : Option DerogationGround := none
  deriving Repr

/-- Art. 2(1)(a), (b): the market share thresholds, 5 % local production and 10 % imports. -/
def AiemProduct.meetsShares (p : AiemProduct) : Bool := 500 ≤ p.localShare && 1000 ≤ p.importShare

/-- Arts. 1(1) and 2: the product may be listed if its heading is in Annex I, additional costs
    exist (Art. 2(1)(c), never derogable) and either the market share thresholds are met or a
    derogation ground of Art. 2(2) applies. -/
def AiemProduct.eligible (p : AiemProduct) : Bool :=
  inAnnexI p.hs4 && p.additionalCosts && (p.meetsShares || p.derogation.isSome)

/-- Art. 1(2): a differential (external rate minus internal rate, bp) is lawful if it does not
    exceed 15 % nor the proven additional costs (expressed as a rate in bp). -/
def differentialLawful (external internal provenCosts : Nat) : Bool :=
  internal ≤ external && external - internal ≤ 1500 && external - internal ≤ provenCosts

/-- Art. 1(3): annual cap of the fiscal advantage, EUR 150 million, in cents. -/
def annualCapCents : Nat := 150_000_000 * 100

/-- Art. 1(3): the total advantage for a year respects the cap unless duly justified. -/
def withinAnnualCap (advantageCents : Nat) (dulyJustified : Bool) : Bool :=
  advantageCents ≤ annualCapCents || dulyJustified

/-- Art. 3: initial list communicated by 1 January 2021; Art. 4: monitoring report by
    30 September 2025. -/
def initialListDeadline : Date := ⟨2021, 1, 1⟩
def monitoringReportDeadline : Date := ⟨2025, 9, 30⟩

/-- Annex II: the monitoring report tables cover 2019 to 2024. -/
def monitoringYears : List Nat := [2019, 2020, 2021, 2022, 2023, 2024]

/-- A heading outside Annex I is never eligible, whatever the shares or grounds. -/
theorem not_annex_not_eligible (p : AiemProduct) (h : inAnnexI p.hs4 = false) :
    p.eligible = false := by simp [AiemProduct.eligible, h]

/-- Without additional costs a product is never eligible: Art. 2(2) derogates only from the
    market share thresholds. -/
theorem no_costs_not_eligible (p : AiemProduct) (h : p.additionalCosts = false) :
    p.eligible = false := by simp [AiemProduct.eligible, h]

/-- A derogation ground makes the market shares irrelevant. -/
theorem derogation_suffices (p : AiemProduct) (hA : inAnnexI p.hs4 = true)
    (hC : p.additionalCosts = true) (g : DerogationGround) (hg : p.derogation = some g) :
    p.eligible = true := by simp [AiemProduct.eligible, hA, hC, hg]

/-- A lawful differential is never above 15 percentage points. -/
theorem differential_le (e i c : Nat) (h : differentialLawful e i c = true) : e - i ≤ 1500 := by
  simp [differentialLawful] at h; omega

/-- A lawful differential never exceeds the proven additional costs. -/
theorem differential_le_costs (e i c : Nat) (h : differentialLawful e i c = true) :
    e - i ≤ c := by
  simp [differentialLawful] at h; omega

/-- The monitoring report was due during the authorisation, more than two years before it ends. -/
theorem report_before_end : monitoringReportDeadline < AiemDecision.d2020_1792.finish ∧
    AiemDecision.d2020_1792.start ≤ monitoringReportDeadline := by decide

end EuLaw.Regional.CanaryIslands
