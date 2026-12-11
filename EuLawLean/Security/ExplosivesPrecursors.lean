import EuLawLean.GDPR.Breach
import EuLawLean.Institutions.AccessToDocuments
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2019/1148: the marketing and use of explosives precursors

Source: Regulation (EU) 2019/1148 of the European Parliament and of the Council of 20 June 2019
on the marketing and use of explosives precursors, amending Regulation (EC) No 1907/2006 and
repealing Regulation (EU) No 98/2013, OJ L 186, 11.7.2019, p. 1,
ELI <https://eur-lex.europa.eu/eli/reg/2019/1148/oj>, text retrieved from CELLAR on 11 December
2026. Version used: the consolidated text 02019R1148-20190711, which incorporates the corrigendum
OJ L 231, 6.9.2019, p. 30 (C1, Annex III). CELLAR records no amending act: no delegated act under
Art. 15 has modified Annex I or Annex II in the version used. No judgment of the Court of Justice
is linked to the act by CELLAR; none is cited.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(1)-(2): scope (Annex I and II substances, mixtures and substances containing them) and
  the seven exclusions, points (a) to (g).
* Art. 3(12): a restricted explosives precursor is an Annex I substance above its column 2 limit
  value. Art. 3(13): a regulated explosives precursor is any Annex I or II substance, excluding
  homogeneous mixtures of more than 5 ingredients in which each listed substance is below
  1 % w/w.
* Annex I, column 2 (limit value) and column 3 (upper limit for licensing): nitric acid 3 % and
  10 %; hydrogen peroxide 12 % and 35 %; sulphuric acid 15 % and 40 %; nitromethane 16 % and
  100 %; ammonium nitrate 16 % w/w of nitrogen in relation to ammonium nitrate (footnote 4: about
  45,7 % ammonium nitrate), no licensing permitted; potassium chlorate, potassium perchlorate,
  sodium chlorate and sodium perchlorate 40 %, no licensing permitted.
* Annex II: hexamine, acetone, potassium nitrate, sodium nitrate, calcium nitrate, calcium
  ammonium nitrate, magnesium powders, magnesium nitrate hexahydrate, aluminium powders; the two
  powders only with a particle size below 200 micrometres (note 2) and as a substance or in
  mixtures with 70 % w/w or more of aluminium or magnesium (note 3).
* Art. 4: free movement of regulated explosives precursors unless this Regulation or another
  Union act provides otherwise.
* Art. 5(1)-(2): restricted explosives precursors may not be made available to, introduced,
  possessed or used by members of the general public; the restriction also covers mixtures of the
  Annex I chlorates and perchlorates whose overall concentration exceeds the limit value.
  Art. 5(3): a Member State may keep or set up a licensing regime up to the column 3 upper limit;
  the licence is issued by the Member State where the precursor is to be acquired, introduced,
  possessed or used.
* Art. 6(2): mandatory refusal on reasonable doubts. Art. 6(3): validity at most three years,
  single or multiple use, the licence lists the precursors. Art. 6(4): fee at most the processing
  cost. Art. 6(5): suspension or revocation. Art. 6(7): recognition of other Member States'
  licences. Art. 6(9): criminal record replies within 10 working days.
* Art. 7(1): information down the supply chain (restriction for restricted, reporting for
  regulated precursors).
* Art. 8(1): verification of identity and licence for each sale to the general public.
  Art. 8(2): verification of professional users and economic operators for each transaction,
  unless already done within one year before and the transaction does not significantly deviate.
  Art. 8(3): refusal and reporting on reasonable doubts. Art. 8(4): retention for 18 months.
* Art. 9(1), (4)-(6): reporting of suspicious transactions by economic operators and online
  marketplaces within 24 hours of considering them suspicious; significant disappearances and
  thefts within 24 hours of detection by economic operators and professional users (regulated
  precursors) and by members of the general public who acquired restricted precursors under a
  licence.
* Art. 14(2)-(3), (7)-(8): national lower limits for Annex I, national limits for Annex II, the
  Commission's decision within 60 days, measures notified before 1 February 2021 under
  Regulation 98/2013 unaffected.
* Art. 15(1)-(2), 16(2), 16(6), 17: delegated acts only modify Annex I limit values or add Annex
  II substances, one per act; delegation for five years from 31 July 2019, tacitly extended;
  objection period of two months, extendable by two; the urgency procedure.
* Art. 18: in Annex XVII to REACH, entry 58, column 2, paragraphs 2 and 3 are deleted.
* Art. 19(1): Member States report by 2 February 2022 and annually. Art. 20(1): monitoring
  programme by 1 August 2020. Art. 21(1): evaluation by 2 February 2026.
* Art. 22: Regulation 98/2013 repealed with effect from 1 February 2021. Art. 23(1)-(2): entry
  into force on the twentieth day following publication (31 July 2019), application from
  1 February 2021. Art. 23(3): licences under Regulation 98/2013 valid until their stated date or
  2 February 2022, whichever is the sooner. Art. 23(5): possession, introduction and use of
  restricted precursors legally acquired before 1 February 2021 allowed until 2 February 2022.

## Assumptions

* Concentrations are in basis points of w/w (10 000 = 100 %). For ammonium nitrate the
  concentration given is the one the Annex uses, the percentage by weight of nitrogen in relation
  to ammonium nitrate.
* "Higher than the limit value" (Art. 3(12)) is strict: a concentration equal to the limit value
  is not restricted. Licensing up to the upper limit is inclusive ("not higher than", Art. 5(3)).
* Art. 5(2): all Annex I chlorates and perchlorates share the 40 % limit, so "exceeds the limit
  value for any of the substances" is read as a sum strictly above 40 %.
* Art. 14(2) lets a Member State lower the column 2 limit or the column 3 upper limit; a national
  value is only applied when it is lower. Art. 14(3): an Annex II substance above a national limit
  is treated as prohibited to the general public, since the Annex fixes no upper limit for
  licensing.
* A whole product is assessed: one Annex I substance above its limit that the Member State does
  not license (or that is above the upper limit) makes the product prohibited to the general
  public; otherwise a licence covering every restricted substance is required.
* Art. 6(3): "shall not exceed three years" is read as an expiry date at most on the same date
  three years after issue (Regulation 1182/71, Art. 3(2)(c), through `Date.addMonths`).
* Art. 8(2): a prior verification on date v covers transactions up to and including the same
  date one year later. Art. 8(4): retention up to the same date 18 months later.
* Art. 9: the 24 hours are counted under Regulation 1182/71 Art. 3(1)-(2)(a), the hour of the
  event not counting (`GDPR.Breach.hourPeriodEnd`). Whether a transaction is suspicious and
  whether a loss is significant are inputs; the indicators of Art. 9(1)(a)-(e) are listed but not
  exhaustive.
* Art. 16(2): the report "nine months before the end" and the objection "three months before
  the end" are computed by calendar months, a missing day giving the last day of the month.
* Art. 19(1): "subsequently on an annual basis" is read as 2 February of each following year.
* Art. 23(3), (5): "until 2 February 2022" is inclusive.
* Qualitative duties (Art. 6(1) factors, Art. 7(2)-(3), Art. 8(3) consistency, Art. 9(2)
  procedures) are Boolean inputs.

Not modelled: Art. 5(4)-(5) (notification of licensing regimes and the Commission's list),
Art. 6(6) and (8) (appeals, licence format), the recording of the amount on the licence
(Art. 8(1)), Art. 8(5) and the detection procedures of Art. 9(2), Art. 9(3) (national contact
points), Art. 10(1) and (3) (training and exchanges), Art. 11 (inspection authorities), Art. 12
(guidelines), Art. 13 (penalties), Art. 14(1) and (4)-(6) (national measures on unlisted
substances, notification and awareness), the CN codes of the Annexes and the forms of Annexes III
and IV.
-/

namespace EuLaw.Security.ExplosivesPrecursors

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.GDPR.Breach (hourPeriodEnd minuteOf)
open EuLaw.Institutions.AccessToDocuments (addWorkingDays)
open EuLaw.Institutions.OfficialJournal (entryIntoForce)

/-! ## Annex I: restricted explosives precursors -/

/-- Annex I, column 1: the nine substances subject to the restriction of Art. 5. -/
inductive AnnexI where
  | nitricAcid
  | hydrogenPeroxide
  | sulphuricAcid
  | nitromethane
  | ammoniumNitrate
  | potassiumChlorate
  | potassiumPerchlorate
  | sodiumChlorate
  | sodiumPerchlorate
  deriving DecidableEq, Repr

/-- Annex I: every substance, in the order of the table. -/
def AnnexI.all : List AnnexI :=
  [.nitricAcid, .hydrogenPeroxide, .sulphuricAcid, .nitromethane, .ammoniumNitrate,
   .potassiumChlorate, .potassiumPerchlorate, .sodiumChlorate, .sodiumPerchlorate]

/-- Annex I, column 1: the CAS registry number. -/
def AnnexI.cas : AnnexI → String
  | .nitricAcid => "7697-37-2"
  | .hydrogenPeroxide => "7722-84-1"
  | .sulphuricAcid => "7664-93-9"
  | .nitromethane => "75-52-5"
  | .ammoniumNitrate => "6484-52-2"
  | .potassiumChlorate => "3811-04-9"
  | .potassiumPerchlorate => "7778-74-7"
  | .sodiumChlorate => "7775-09-9"
  | .sodiumPerchlorate => "7601-89-0"

/-- Annex I, column 2: the limit value in basis points of w/w (for ammonium nitrate, of nitrogen
    in relation to ammonium nitrate, footnote 4). -/
def AnnexI.limitValue : AnnexI → Nat
  | .nitricAcid => 300
  | .hydrogenPeroxide => 1200
  | .sulphuricAcid => 1500
  | .nitromethane => 1600
  | .ammoniumNitrate => 1600
  | .potassiumChlorate => 4000
  | .potassiumPerchlorate => 4000
  | .sodiumChlorate => 4000
  | .sodiumPerchlorate => 4000

/-- Annex I, column 3: the upper limit value for licensing under Art. 5(3); `none` where the
    Annex says "No licensing permitted". -/
def AnnexI.upperLimit : AnnexI → Option Nat
  | .nitricAcid => some 1000
  | .hydrogenPeroxide => some 3500
  | .sulphuricAcid => some 4000
  | .nitromethane => some 10000
  | _ => none

/-- Art. 5(2): the chlorates and perchlorates listed in Annex I. -/
def AnnexI.isChlorate : AnnexI → Bool
  | .potassiumChlorate | .potassiumPerchlorate | .sodiumChlorate | .sodiumPerchlorate => true
  | _ => false

/-- Helper for Annex I: every substance is in `AnnexI.all`. -/
theorem AnnexI.mem_all (s : AnnexI) : s ∈ AnnexI.all := by
  cases s <;> simp [AnnexI.all]

/-- Helper for Art. 3(12) and (13): every Annex I limit value is at least 3 %, above the 1 % of
    Art. 3(13). -/
theorem AnnexI.limitValue_ge (s : AnnexI) : 300 ≤ s.limitValue := by
  cases s <;> decide

/-- Annex I: where licensing is permitted, the upper limit (column 3) is above the limit value
    (column 2). -/
theorem AnnexI.limit_lt_upper (s : AnnexI) (u : Nat) (h : s.upperLimit = some u) :
    s.limitValue < u := by
  cases s <;> simp [AnnexI.upperLimit] at h <;> subst h <;> decide

/-- Art. 5(2): the 40 % limit shared by the four chlorates and perchlorates. -/
def chlorateLimit : Nat := 4000

/-- Annex I: all four chlorates and perchlorates have the limit value `chlorateLimit`, and none
    may be licensed. -/
theorem chlorates_limit (s : AnnexI) (h : s.isChlorate = true) :
    s.limitValue = chlorateLimit ∧ s.upperLimit = none := by
  cases s <;> simp_all [AnnexI.isChlorate, AnnexI.limitValue, AnnexI.upperLimit, chlorateLimit]

/-- Annex I: the five substances for which no licensing is permitted. -/
theorem no_licensing_list :
    AnnexI.all.filter (fun s => s.upperLimit.isNone) =
      [.ammoniumNitrate, .potassiumChlorate, .potassiumPerchlorate, .sodiumChlorate,
       .sodiumPerchlorate] := by
  decide

/-! ## Annex II: reportable explosives precursors -/

/-- Annex II, column 1: the nine reportable substances. -/
inductive AnnexII where
  | hexamine
  | acetone
  | potassiumNitrate
  | sodiumNitrate
  | calciumNitrate
  | calciumAmmoniumNitrate
  | magnesiumPowders
  | magnesiumNitrateHexahydrate
  | aluminiumPowders
  deriving DecidableEq, Repr

/-- Annex II: every substance, in the order of the table. -/
def AnnexII.all : List AnnexII :=
  [.hexamine, .acetone, .potassiumNitrate, .sodiumNitrate, .calciumNitrate,
   .calciumAmmoniumNitrate, .magnesiumPowders, .magnesiumNitrateHexahydrate, .aluminiumPowders]

/-- Annex II, column 1: the CAS registry number. -/
def AnnexII.cas : AnnexII → String
  | .hexamine => "100-97-0"
  | .acetone => "67-64-1"
  | .potassiumNitrate => "7757-79-1"
  | .sodiumNitrate => "7631-99-4"
  | .calciumNitrate => "10124-37-5"
  | .calciumAmmoniumNitrate => "15245-12-2"
  | .magnesiumPowders => "7439-95-4"
  | .magnesiumNitrateHexahydrate => "13446-18-9"
  | .aluminiumPowders => "7429-90-5"

/-- Annex II, notes (2) and (3): the two metal powders. -/
def AnnexII.isPowder : AnnexII → Bool
  | .magnesiumPowders | .aluminiumPowders => true
  | _ => false

/-- Annex II, note (2): particle size below 200 micrometres. -/
def powderMaxParticleMicrons : Nat := 200

/-- Annex II, note (3): 70 % w/w or more of aluminium or magnesium. -/
def powderMinContent : Nat := 7000

/-! ## Products, scope and definitions (Arts. 2 and 3) -/

/-- Art. 2(2): the exclusions from scope, points (a) to (g). -/
inductive Exclusion where
  /-- Art. 2(2)(a): articles within the meaning of Art. 3(3) of REACH. -/
  | reachArticle
  /-- Art. 2(2)(b): pyrotechnic articles of Directive 2013/29/EU. -/
  | pyrotechnicArticle
  /-- Art. 2(2)(c): pyrotechnic articles for non-commercial use by armed forces, law enforcement
      or fire services. -/
  | pyrotechnicForServices
  /-- Art. 2(2)(d): pyrotechnic equipment of Directive 2014/90/EU (marine equipment). -/
  | marineEquipment
  /-- Art. 2(2)(e): pyrotechnic articles for the aerospace industry. -/
  | aerospace
  /-- Art. 2(2)(f): percussion caps intended for toys. -/
  | toyPercussionCaps
  /-- Art. 2(2)(g): medicinal products legitimately made available on prescription. -/
  | prescribedMedicine
  deriving DecidableEq, Repr

/-- Art. 2(1): a substance or mixture, described by its concentrations (basis points of w/w) of
    the Annex I and Annex II substances. -/
structure Product where
  /-- Annex I concentrations. -/
  annexI : AnnexI → Nat := fun _ => 0
  /-- Annex II concentrations (for the powders: content of aluminium or magnesium). -/
  annexII : AnnexII → Nat := fun _ => 0
  /-- Annex II note (2): the metal powder has a particle size below 200 micrometres. -/
  fineParticles : Bool := false
  /-- Art. 3(13): the mixture is homogeneous. -/
  homogeneous : Bool := false
  /-- Art. 3(13): number of ingredients. -/
  ingredients : Nat := 1
  /-- Art. 2(2): an exclusion from scope, if any. -/
  exclusion : Option Exclusion := none

/-- Art. 2(1), Annex I: the product contains the Annex I substance `s`. -/
def Product.listedI (p : Product) (s : AnnexI) : Bool := decide (p.annexI s > 0)

/-- Art. 2(1), Annex II with notes (2) and (3): the product contains the Annex II substance `s`
    in a listed form. -/
def Product.listedII (p : Product) (s : AnnexII) : Bool :=
  decide (p.annexII s > 0) && (!s.isPowder || (p.fineParticles && decide (p.annexII s ≥ powderMinContent)))

/-- Art. 2(1): the product contains a substance listed in Annex I or II. -/
def Product.containsListed (p : Product) : Bool :=
  AnnexI.all.any p.listedI || AnnexII.all.any p.listedII

/-- Art. 2: the Regulation applies (a listed substance, no exclusion under Art. 2(2)). -/
def Product.inScope (p : Product) : Bool := p.exclusion.isNone && p.containsListed

/-- Art. 3(13): homogeneous mixture of more than 5 ingredients in which each listed substance is
    below 1 % w/w. -/
def Product.lowConcentrationMixture (p : Product) : Bool :=
  p.homogeneous && (decide (p.ingredients > 5) &&
    (AnnexI.all.all (fun s => decide (p.annexI s < 100)) &&
      AnnexII.all.all (fun s => !p.listedII s || decide (p.annexII s < 100))))

/-- Art. 3(13): regulated explosives precursor. -/
def Product.regulated (p : Product) : Bool :=
  p.exclusion.isNone && (p.containsListed && !p.lowConcentrationMixture)

/-- Art. 3(12): restricted explosives precursor (an Annex I substance above its column 2 limit
    value), within the scope of Art. 2. -/
def Product.restricted (p : Product) : Bool :=
  p.exclusion.isNone && AnnexI.all.any (fun s => decide (p.annexI s > s.limitValue))

/-- Art. 5(2): overall concentration of the Annex I chlorates and perchlorates. -/
def Product.chlorateSum (p : Product) : Nat :=
  p.annexI .potassiumChlorate + p.annexI .potassiumPerchlorate + p.annexI .sodiumChlorate +
    p.annexI .sodiumPerchlorate

/-- Art. 5(2): a chlorate or perchlorate mixture above the limit value overall. -/
def Product.chlorateMixture (p : Product) : Bool := decide (p.chlorateSum > chlorateLimit)

/-- Arts. 3(12) and 3(13): every restricted explosives precursor is a regulated explosives
    precursor. -/
theorem restricted_regulated (p : Product) (h : p.restricted = true) : p.regulated = true := by
  simp only [Product.restricted, Bool.and_eq_true, List.any_eq_true, decide_eq_true_eq] at h
  obtain ⟨hx, s, hs, hc⟩ := h
  have h3 := AnnexI.limitValue_ge s
  have hlow : p.lowConcentrationMixture = false := by
    cases hm : p.lowConcentrationMixture with
    | false => rfl
    | true =>
      simp only [Product.lowConcentrationMixture, Bool.and_eq_true, List.all_eq_true,
        decide_eq_true_eq] at hm
      have := hm.2.2.1 s hs
      omega
  have hc2 : p.containsListed = true := by
    simp only [Product.containsListed, Bool.or_eq_true, List.any_eq_true]
    exact Or.inl ⟨s, hs, by simp only [Product.listedI, decide_eq_true_eq]; omega⟩
  simp [Product.regulated, hx, hc2, hlow]

/-- Art. 2(2): an excluded product is never a regulated explosives precursor. -/
theorem excluded_not_regulated (p : Product) (e : Exclusion) (h : p.exclusion = some e) :
    p.regulated = false := by
  simp [Product.regulated, h]

/-! ## National regime (Arts. 5(3), 6(7) and 14) -/

/-- Arts. 5(3), 6(7) and 14(2)-(3): the choices of one Member State. -/
structure Regime where
  /-- The Member State (country code). -/
  ms : String := "MS"
  /-- Art. 5(3)-(4): the restricted precursors for which it maintains a licensing regime. -/
  licensing : AnnexI → Bool := fun _ => false
  /-- Art. 6(7): the Member States whose licences it recognises. -/
  recognises : String → Bool := fun _ => false
  /-- Art. 14(2): a national lower limit value for column 2. -/
  nationalLimitI : AnnexI → Option Nat := fun _ => none
  /-- Art. 14(2): a national lower upper limit value for column 3. -/
  nationalUpperI : AnnexI → Option Nat := fun _ => none
  /-- Art. 14(3): a national limit value for an Annex II substance. -/
  nationalLimitII : AnnexII → Option Nat := fun _ => none

/-- Arts. 3(12) and 14(2): the limit value applied in the Member State (a national value only
    applies when lower). -/
def Regime.limitI (r : Regime) (s : AnnexI) : Nat :=
  match r.nationalLimitI s with
  | some l => min l s.limitValue
  | none => s.limitValue

/-- Arts. 5(3) and 14(2): the upper limit for licensing applied in the Member State. -/
def Regime.upperI (r : Regime) (s : AnnexI) : Option Nat :=
  match s.upperLimit with
  | none => none
  | some u =>
    match r.nationalUpperI s with
    | none => some u
    | some n => some (min n u)

/-- Art. 5(3): the Member State licenses `s` and the product is not above the upper limit. -/
def Regime.licensable (r : Regime) (p : Product) (s : AnnexI) : Bool :=
  r.licensing s &&
    match r.upperI s with
    | some u => decide (p.annexI s ≤ u)
    | none => false

/-- Arts. 5(1) and 14(2): the Annex I substances above the limit applied in the Member State. -/
def Regime.restrictedFor (r : Regime) (p : Product) : List AnnexI :=
  AnnexI.all.filter (fun s => decide (p.annexI s > r.limitI s))

/-- Art. 14(3): an Annex II substance above a national limit value. -/
def Regime.annexIIRestricted (r : Regime) (p : Product) : Bool :=
  AnnexII.all.any (fun s =>
    match r.nationalLimitII s with
    | some l => decide (p.annexII s > l)
    | none => false)

/-- Art. 14(2): a national limit never exceeds the Annex I limit value. -/
theorem limitI_le (r : Regime) (s : AnnexI) : r.limitI s ≤ s.limitValue := by
  unfold Regime.limitI
  split
  · exact Nat.min_le_right _ _
  · exact Nat.le_refl _

/-- Art. 5(3): no licence can be issued for a substance for which Annex I permits no licensing. -/
theorem not_licensable_of_none (r : Regime) (p : Product) (s : AnnexI)
    (h : s.upperLimit = none) : r.licensable p s = false := by
  simp [Regime.licensable, Regime.upperI, h]

/-- Arts. 5(3) and 14(2): a licensable concentration never exceeds Annex I column 3. -/
theorem licensable_le_upper (r : Regime) (p : Product) (s : AnnexI)
    (h : r.licensable p s = true) : ∃ u, s.upperLimit = some u ∧ p.annexI s ≤ u := by
  unfold Regime.licensable Regime.upperI at h
  cases hs : s.upperLimit with
  | none => simp [hs] at h
  | some u =>
    cases hn : r.nationalUpperI s with
    | none =>
      simp only [hs, hn, Bool.and_eq_true, decide_eq_true_eq] at h
      exact ⟨u, rfl, h.2⟩
    | some n =>
      simp only [hs, hn, Bool.and_eq_true, decide_eq_true_eq] at h
      exact ⟨u, rfl, Nat.le_trans h.2 (Nat.min_le_right n u)⟩

/-! ## Making available to the general public (Art. 5) -/

/-- Art. 5: the position of a member of the general public as regards a product. -/
inductive PublicAccess where
  /-- No restriction under Art. 5 (reporting under Art. 9 may still apply). -/
  | allowed
  /-- Art. 5(3): allowed only under a licence covering the listed substances. -/
  | licenceRequired (substances : List AnnexI)
  /-- Art. 5(1)-(2): not to be made available to, introduced, possessed or used by the general
      public. -/
  | prohibited
  deriving DecidableEq, Repr

/-- Art. 5(1)-(3), with Art. 14(2)-(3): the access of a member of the general public to a product
    in the Member State with regime `r`. -/
def publicAccess (r : Regime) (p : Product) : PublicAccess :=
  if p.exclusion.isSome then .allowed
  else if p.chlorateMixture || r.annexIIRestricted p then .prohibited
  else if (r.restrictedFor p).isEmpty then .allowed
  else if (r.restrictedFor p).all (r.licensable p) then .licenceRequired (r.restrictedFor p)
  else .prohibited

/-- Art. 5(3): a licence is only ever required for a non-empty list of substances that the
    Member State licenses at the product's concentration. -/
theorem licenceRequired_spec (r : Regime) (p : Product) (subs : List AnnexI)
    (h : publicAccess r p = .licenceRequired subs) :
    subs ≠ [] ∧ ∀ s ∈ subs, r.licensable p s = true := by
  unfold publicAccess at h
  by_cases h1 : p.exclusion.isSome = true
  · simp [h1] at h
  · by_cases h2 : (p.chlorateMixture || r.annexIIRestricted p) = true
    · simp [h1, h2] at h
    · by_cases h3 : (r.restrictedFor p).isEmpty = true
      · simp [h1, h2, h3] at h
      · by_cases h4 : (r.restrictedFor p).all (r.licensable p) = true
        · simp only [h1, h2, h3, h4, ite_false, ite_true, Bool.false_eq_true,
            PublicAccess.licenceRequired.injEq] at h
          subst h
          refine ⟨fun hn => h3 (by rw [hn]; rfl), List.all_eq_true.mp h4⟩
        · simp [h1, h2, h3, h4] at h

/-- Art. 5(1) and Annex I: a product above the limit value of a substance for which no licensing
    is permitted (ammonium nitrate, chlorates, perchlorates) is prohibited to the general
    public, whatever the national regime. -/
theorem prohibited_of_no_licensing (r : Regime) (p : Product) (s : AnnexI)
    (hx : p.exclusion = none) (hs : s.upperLimit = none) (hc : p.annexI s > s.limitValue) :
    publicAccess r p = .prohibited := by
  have hmem : s ∈ r.restrictedFor p := by
    simp only [Regime.restrictedFor, List.mem_filter, decide_eq_true_eq]
    exact ⟨AnnexI.mem_all s, by have := limitI_le r s; omega⟩
  have hne : (r.restrictedFor p).isEmpty = false := by
    cases h' : r.restrictedFor p with
    | nil => rw [h'] at hmem; simp at hmem
    | cons _ _ => rfl
  have hall : (r.restrictedFor p).all (r.licensable p) = false := by
    cases h2 : (r.restrictedFor p).all (r.licensable p) with
    | false => rfl
    | true =>
      have := List.all_eq_true.mp h2 s hmem
      rw [not_licensable_of_none r p s hs] at this
      exact absurd this (by decide)
  unfold publicAccess
  by_cases hc2 : (p.chlorateMixture || r.annexIIRestricted p) = true
  · simp [hx, hc2]
  · simp [hx, hc2, hne, hall]

/-- Art. 5(3): a Member State without any licensing regime never admits a licence: every
    restricted precursor is prohibited to its general public. -/
theorem no_regime_no_licence (r : Regime) (p : Product) (subs : List AnnexI)
    (hr : ∀ s, r.licensing s = false) : publicAccess r p ≠ .licenceRequired subs := by
  intro h
  obtain ⟨hne, hall⟩ := licenceRequired_spec r p subs h
  cases subs with
  | nil => exact hne rfl
  | cons s _ =>
    have := hall s (List.mem_cons_self ..)
    simp [Regime.licensable, hr s] at this

/-- Art. 2(2): excluded products are never restricted by Art. 5. -/
theorem excluded_allowed (r : Regime) (p : Product) (e : Exclusion)
    (h : p.exclusion = some e) : publicAccess r p = .allowed := by
  simp [publicAccess, h]

/-! ## Licences (Arts. 5(3), 6 and 23(3)) -/

/-- Art. 6(3): a licence issued to a member of the general public. -/
structure Licence where
  /-- Art. 5(3): the issuing Member State. -/
  issuer : String
  /-- Date of issue. -/
  issued : Date
  /-- Art. 6(3): designated expiry date. -/
  expires : Date
  /-- Art. 6(3): the restricted precursors in respect of which it is issued. -/
  substances : List AnnexI
  /-- Art. 6(3): single-use licence already used. -/
  exhausted : Bool := false
  /-- Art. 6(5): suspended or revoked. -/
  withdrawn : Bool := false

/-- Art. 6(3): the validity does not exceed three years. -/
def Licence.lawfulValidity (l : Licence) : Bool :=
  decide (l.expires.toDays ≤ (l.issued.addMonths 36).toDays)

/-- Art. 6(3), (5): the licence may be used on date `d`. -/
def Licence.validAt (l : Licence) (d : Date) : Bool :=
  decide (l.issued.toDays ≤ d.toDays) && decide (d.toDays ≤ l.expires.toDays) && !l.exhausted &&
    !l.withdrawn

/-- Arts. 5(3) and 6(7): the licence was issued by the Member State concerned or is recognised
    by it. -/
def Licence.acceptedIn (l : Licence) (r : Regime) : Bool :=
  l.issuer == r.ms || r.recognises l.issuer

/-- Art. 6(3): a lawful licence is never usable more than three years after issue. -/
theorem validAt_within_three_years (l : Licence) (d : Date) (h1 : l.lawfulValidity = true)
    (h2 : l.validAt d = true) : d.toDays ≤ (l.issued.addMonths 36).toDays := by
  simp only [Licence.lawfulValidity, Licence.validAt, Bool.and_eq_true, decide_eq_true_eq,
    Bool.not_eq_true'] at h1 h2
  omega

/-- Art. 6(1)-(2): an application for a licence, with the circumstances to take into account. -/
structure Application where
  /-- Art. 6(1)(a): demonstrable need and legitimacy of the intended use. -/
  demonstrableNeed : Bool
  /-- Art. 6(1)(b): lower concentrations or alternatives are available. -/
  alternativesAvailable : Bool
  /-- Art. 6(1)(c): relevant previous criminal convictions anywhere in the Union. -/
  relevantConvictions : Bool
  /-- Art. 6(1)(d): proposed storage is secure. -/
  secureStorage : Bool
  /-- Art. 6(2): reasonable grounds for doubting the legitimacy of the use or the intention. -/
  reasonableDoubt : Bool

/-- Art. 6(2): the competent authority must refuse. -/
def Application.mustRefuse (a : Application) : Bool := a.reasonableDoubt

/-- Arts. 5(3) and 6(1)-(2): a licence may be issued for `subs` at the concentration of `p`: the
    Member State licenses each substance up to the upper limit and there is no mandatory refusal.
    The weighing of Art. 6(1) remains with the authority. -/
def mayIssue (r : Regime) (p : Product) (subs : List AnnexI) (a : Application) : Bool :=
  !a.mustRefuse && !subs.isEmpty && subs.all (r.licensable p)

/-- Art. 6(4): the fee (in cents) does not exceed the cost of processing. -/
def feeLawful (fee cost : Nat) : Bool := decide (fee ≤ cost)

/-- Art. 6(9): the end of the 10 working days for the reply of the central authority under
    Framework Decision 2009/315/JHA, counted from the day the request was received. -/
def criminalRecordReplyDue (hol : List Date) (received : Date) : Nat :=
  addWorkingDays hol received.toDays 10

/-- Art. 23(3): end of validity of a licence issued under Regulation 98/2013. -/
def oldLicenceEnd (stated : Date) : Date :=
  if stated.toDays ≤ (⟨2022, 2, 2⟩ : Date).toDays then stated else ⟨2022, 2, 2⟩

/-- Art. 23(3): an old licence never runs beyond 2 February 2022. -/
theorem oldLicenceEnd_le (stated : Date) :
    (oldLicenceEnd stated).toDays ≤ (⟨2022, 2, 2⟩ : Date).toDays := by
  unfold oldLicenceEnd
  split <;> omega

/-! ## Sale to the general public (Arts. 5 and 8(1)) -/

/-- Arts. 5 and 8(1): making a product available to a member of the general public on date `d`
    is lawful: no restriction, or a licence accepted in the Member State, valid on that date and
    covering every restricted substance, with proof of identity verified. -/
def saleToPublicLawful (r : Regime) (p : Product) (lic : Option Licence)
    (identityVerified : Bool) (d : Date) : Bool :=
  match publicAccess r p with
  | .allowed => true
  | .prohibited => false
  | .licenceRequired subs =>
    match lic with
    | none => false
    | some l =>
      identityVerified && l.acceptedIn r && l.validAt d && subs.all (fun s => l.substances.contains s)

/-- Art. 5(1)-(2): a prohibited product can never be lawfully sold to the general public. -/
theorem prohibited_never_sold (r : Regime) (p : Product) (lic : Option Licence) (b : Bool)
    (d : Date) (h : publicAccess r p = .prohibited) : saleToPublicLawful r p lic b d = false := by
  simp [saleToPublicLawful, h]

/-- Arts. 5(3) and 8(1): without a licence, a product requiring one cannot be sold. -/
theorem no_licence_no_sale (r : Regime) (p : Product) (b : Bool) (d : Date) (subs : List AnnexI)
    (h : publicAccess r p = .licenceRequired subs) : saleToPublicLawful r p none b d = false := by
  simp [saleToPublicLawful, h]

/-- Art. 8(1): without verification of proof of identity, no licensed sale. -/
theorem identity_required (r : Regime) (p : Product) (l : Licence) (d : Date)
    (subs : List AnnexI) (h : publicAccess r p = .licenceRequired subs) :
    saleToPublicLawful r p (some l) false d = false := by
  simp [saleToPublicLawful, h]

/-- Art. 23(5): possession, introduction or use by a member of the general public of a
    restricted precursor legally acquired on `acquired`, on date `d`, under the transitional
    rule. -/
def transitionalPossession (acquired d : Date) : Bool :=
  decide (acquired.toDays < (⟨2021, 2, 1⟩ : Date).toDays) &&
    decide (d.toDays ≤ (⟨2022, 2, 2⟩ : Date).toDays)

/-! ## Supply chain and professional customers (Arts. 7 and 8(2)-(4)) -/

/-- Art. 7(1): the information an economic operator gives to another economic operator. -/
inductive Notice where
  /-- Art. 7(1) first subparagraph: the restriction of Art. 5(1) and (3). -/
  | restriction
  /-- Art. 7(1) second subparagraph: the reporting obligations of Art. 9. -/
  | reporting
  deriving DecidableEq, Repr

/-- Art. 7(1): the notices due when supplying `p` to another economic operator. -/
def supplyChainNotices (p : Product) : List Notice :=
  (if p.restricted then [.restriction] else []) ++ (if p.regulated then [.reporting] else [])

/-- Art. 7(1): a restricted precursor carries both notices. -/
theorem restricted_notices (p : Product) (h : p.restricted = true) :
    supplyChainNotices p = [.restriction, .reporting] := by
  simp [supplyChainNotices, h, restricted_regulated p h]

/-- Art. 8(2): a new verification is required for this transaction (`last`: date of the last
    verification of that customer; `deviates`: significant deviation from previous
    transactions). -/
def verificationRequired (last : Option Date) (tx : Date) (deviates : Bool) : Bool :=
  match last with
  | none => true
  | some v => deviates || !decide (tx.toDays ≤ (v.addMonths 12).toDays)

/-- Art. 8(2)(a)-(c): the information requested from a professional user or economic
    operator. -/
structure CustomerStatement where
  /-- Art. 8(2)(a): proof of identity of the representative. -/
  identity : Bool
  /-- Art. 8(2)(b): trade, business or profession, company name, address and VAT or
      registration number. -/
  business : Bool
  /-- Art. 8(2)(c): the intended use. -/
  intendedUse : Bool

/-- Art. 8(2): the information is complete. -/
def CustomerStatement.complete (c : CustomerStatement) : Bool :=
  c.identity && c.business && c.intendedUse

/-- Art. 8(2)-(3): an economic operator may sell a restricted precursor to a professional user or
    another economic operator: verification done where required, and no reasonable doubt on the
    use (the operator may refuse and must report otherwise). -/
def professionalSaleCleared (required : Bool) (c : CustomerStatement)
    (useConsistent reasonableDoubt : Bool) : Bool :=
  (!required || c.complete) && useConsistent && !reasonableDoubt

/-- Art. 8(3): reasonable doubts trigger a report under Art. 9. -/
def mustReportUnderArt8 (reasonableDoubt : Bool) : Bool := reasonableDoubt

/-- Art. 8(4): last day on which the verification records must be retained (18 months from the
    transaction). -/
def retentionEnd (tx : Date) : Date := tx.addMonths 18

/-- Art. 8(2): a first transaction always requires verification. -/
theorem first_transaction_verified (tx : Date) (dev : Bool) :
    verificationRequired none tx dev = true := rfl

/-- Art. 8(2): a significant deviation always requires a new verification. -/
theorem deviation_verified (v tx : Date) : verificationRequired (some v) tx true = true := by
  simp [verificationRequired]

/-! ## Reporting (Art. 9) -/

/-- Art. 9: who may be bound to report. -/
inductive Reporter where
  | economicOperator
  | onlineMarketplace
  | professionalUser
  | generalPublic
  deriving DecidableEq, Repr

/-- Art. 9: what is reported. -/
inductive Incident where
  /-- Art. 9(1), (4): a suspicious transaction or attempted transaction. -/
  | suspiciousTransaction
  /-- Art. 9(5)-(6): a significant disappearance or theft. -/
  | significantLoss
  deriving DecidableEq, Repr

/-- Art. 9(1)(a)-(e): the indicators of a suspicious transaction (not exhaustive). -/
structure Indicators where
  /-- Art. 9(1)(a). -/
  unclearUse : Bool := false
  /-- Art. 9(1)(b). -/
  unfamiliarOrImplausible : Bool := false
  /-- Art. 9(1)(c). -/
  uncommonQuantities : Bool := false
  /-- Art. 9(1)(d). -/
  refusesIdentity : Bool := false
  /-- Art. 9(1)(e). -/
  unusualPayment : Bool := false

/-- Art. 9(1): at least one indicator is present. -/
def Indicators.any (i : Indicators) : Bool :=
  i.unclearUse || i.unfamiliarOrImplausible || i.uncommonQuantities || i.refusesIdentity ||
    i.unusualPayment

/-- Art. 9(1), (4)-(6): `who` must report an `inc` concerning `p` (`licensed`: the member of
    the general public acquired it under Art. 5(3)). -/
def mustReport (who : Reporter) (inc : Incident) (p : Product) (licensed : Bool) : Bool :=
  match inc, who with
  | .suspiciousTransaction, .economicOperator => p.regulated
  | .suspiciousTransaction, .onlineMarketplace => p.regulated
  | .suspiciousTransaction, _ => false
  | .significantLoss, .economicOperator => p.regulated
  | .significantLoss, .professionalUser => p.regulated
  | .significantLoss, .generalPublic => licensed && p.restricted
  | .significantLoss, .onlineMarketplace => false

/-- Art. 9(4)-(6): first minute after the 24 hours from the minute `t` when the transaction was
    considered suspicious or the loss was detected. -/
def reportDeadline (t : Nat) : Nat := hourPeriodEnd 24 t

/-- Art. 9(4)-(6): a report at minute `sent` is in time. -/
def reportOnTime (t sent : Nat) : Bool := decide (sent < reportDeadline t)

/-- Art. 9(4)-(6): the reporter always has at least the full 24 hours. -/
theorem reportDeadline_gt (t : Nat) : t + 24 * 60 < reportDeadline t := by
  unfold reportDeadline hourPeriodEnd; omega

/-- Art. 9(4)-(6) with Regulation 1182/71 Art. 3(1): at most 25 hours. -/
theorem reportDeadline_le (t : Nat) : reportDeadline t ≤ t + 25 * 60 := by
  unfold reportDeadline hourPeriodEnd; omega

/-- Art. 9(4)-(6): a later event never gives an earlier deadline. -/
theorem reportDeadline_mono {a b : Nat} (h : a ≤ b) : reportDeadline a ≤ reportDeadline b := by
  unfold reportDeadline hourPeriodEnd
  have : a / 60 ≤ b / 60 := Nat.div_le_div_right h
  omega

/-- Arts. 3(12)-(13) and 9(1): an economic operator must report a suspicious transaction in any
    restricted precursor. -/
theorem restricted_reportable (p : Product) (h : p.restricted = true) :
    mustReport .economicOperator .suspiciousTransaction p false = true := by
  simp [mustReport, restricted_regulated p h]

/-- Art. 9(6): a member of the general public without a licence is not bound by Art. 9. -/
theorem public_unlicensed_no_duty (p : Product) (inc : Incident) :
    mustReport .generalPublic inc p false = false := by
  cases inc <;> rfl

/-! ## Free movement and national measures (Arts. 4 and 14) -/

/-- Art. 4: the legal basis invoked for a national restriction on a regulated precursor on
    grounds of preventing the illicit manufacture of explosives. -/
inductive NationalBasis where
  /-- Art. 5(3): a licensing regime. -/
  | licensing
  /-- Art. 14: a safeguard measure. -/
  | safeguard
  /-- Another legal act of the Union. -/
  | otherUnionAct
  /-- No basis in Union law. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 4: the restriction is compatible with free movement only with a basis in this
    Regulation or another Union act. -/
def art4Compatible : NationalBasis → Bool
  | .none => false
  | _ => true

/-- Art. 14(7): the last day for the Commission's decision that a national measure is not
    justified (60 days from receipt, Regulation 1182/71). -/
def commissionDecisionDue (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 60)

/-- Art. 14(7): the Commission always has at least 60 days. -/
theorem commissionDecisionDue_ge (hol : List Date) (received : Date) :
    received.toDays + 60 ≤ commissionDecisionDue hol received :=
  days_le_periodEnd hol received 60

/-- Art. 14(8): national measures notified before 1 February 2021 under Art. 13 of Regulation
    98/2013 are unaffected by Art. 14. -/
def safeguardGrandfathered (notified : Date) : Bool :=
  decide (notified.toDays < (⟨2021, 2, 1⟩ : Date).toDays)

/-! ## Delegated acts (Arts. 15 to 17) -/

/-- Art. 15(1): kinds of amendment to the Annexes. -/
inductive Amendment where
  /-- Art. 15(1)(a): modifying an Annex I limit value. -/
  | modifyLimitI (s : AnnexI) (newLimit : Nat)
  /-- Art. 15(1)(b): adding a substance to Annex II. -/
  | addToAnnexII (name : String)
  /-- Adding a substance to Annex I (legislative procedure only). -/
  | addToAnnexI (name : String)
  /-- Removing a substance from Annex II (legislative procedure only). -/
  | removeFromAnnexII (s : AnnexII)
  deriving DecidableEq, Repr

/-- Art. 15(1)-(2): a delegated act may contain exactly one permitted amendment. -/
def delegatedActPermitted : List Amendment → Bool
  | [.modifyLimitI _ _] => true
  | [.addToAnnexII _] => true
  | _ => false

/-- Art. 16(2): the delegation starts on 31 July 2019. -/
def delegationStart : Date := ⟨2019, 7, 31⟩

/-- Art. 16(2): end of the `k`-th five-year period (0 for the first), tacitly extended. -/
def delegationEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 16(2): the Commission's report is due nine months before the end of the period. -/
def delegationReportDue (k : Nat) : Date := delegationStart.addMonths (60 * k + 51)

/-- Art. 16(2): last day for opposition to the extension, three months before the end. -/
def delegationOppositionDue (k : Nat) : Date := delegationStart.addMonths (60 * k + 57)

/-- Art. 16(6): end of the objection period (two months from notification, extended by two
    months at the initiative of the Parliament or the Council). -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (if extended then 4 else 2)

/-- Arts. 16(6) and 17(1)-(2): the delegated act is in force: under the urgency procedure at once
    and while no objection is expressed; otherwise only without objection and after the period
    has expired or both institutions have said they will not object. -/
def delegatedActInForce (urgency objection periodExpired bothNoObjection : Bool) : Bool :=
  if urgency then !objection else !objection && (periodExpired || bothNoObjection)

/-- Arts. 16(6) and 17(2): an objection always prevents or ends application. -/
theorem objection_blocks (u e b : Bool) : delegatedActInForce u true e b = false := by
  cases u <;> rfl

/-! ## REACH, reporting, monitoring, evaluation, repeal and dates (Arts. 18 to 23) -/

/-- Art. 18: the paragraphs of column 2 of entry 58 (ammonium nitrate) of Annex XVII to
    Regulation 1907/2006 that are deleted. -/
def reachEntry58Deleted : List Nat := [2, 3]

/-- Art. 19(1): the Member States' `n`-th report (0 for the first) to the Commission. -/
def memberStateReportDue (n : Nat) : Date := ⟨2022 + n, 2, 2⟩

/-- Art. 20(1): the monitoring programme is due. -/
def monitoringProgrammeDue : Date := ⟨2020, 8, 1⟩

/-- Art. 21(1): the Commission's evaluation is due. -/
def evaluationDue : Date := ⟨2026, 2, 2⟩

/-- Art. 23(1): publication in the Official Journal (OJ L 186, 11.7.2019), the starting point of
    the twenty days. -/
def published : Date := ⟨2019, 7, 11⟩

/-- Art. 23(2): date of application; Art. 22(1): date of repeal of Regulation 98/2013. -/
def applicationDate : Date := ⟨2021, 2, 1⟩

/-- Art. 23(1): entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 23(1): the Regulation entered into force on 31 July 2019, the start of the delegation of
    Art. 16(2). -/
theorem inForce_eq : inForce = ⟨2019, 7, 31⟩ ∧ inForce = delegationStart := by decide

/-- Arts. 22 and 23(2), (4): the regulation governing a situation (or a renewal application) on
    date `d`. -/
inductive Governing where
  | reg98_2013
  | reg2019_1148
  deriving DecidableEq, Repr

/-- Arts. 22(1) and 23(2), (4): Regulation 98/2013 before 1 February 2021, this Regulation from
    that date. -/
def governing (d : Date) : Governing :=
  if d.toDays < applicationDate.toDays then .reg98_2013 else .reg2019_1148

/-- Art. 10(2): at least one awareness-raising action a year. -/
def awarenessCompliant (actionsInYear : Nat) : Bool := decide (actionsInYear ≥ 1)

/-- Arts. 16(2), 20(1), 21(1), 23(1)-(3) and (5): the dates are in order (publication, entry
    into force, monitoring programme, application, end of the transitional period, evaluation),
    and so are the report, the opposition deadline and the end of the first delegation period. -/
theorem dates_in_order :
    published.toDays < inForce.toDays ∧ inForce.toDays < monitoringProgrammeDue.toDays ∧
      monitoringProgrammeDue.toDays < applicationDate.toDays ∧
      applicationDate.toDays < (⟨2022, 2, 2⟩ : Date).toDays ∧
      (⟨2022, 2, 2⟩ : Date).toDays < evaluationDue.toDays ∧
      (delegationReportDue 0).toDays < (delegationOppositionDue 0).toDays ∧
      (delegationOppositionDue 0).toDays < (delegationEnd 0).toDays := by
  decide

/-! ## Witnesses -/

/-- Art. 5(3): non-vacuity witness, a 30 % hydrogen peroxide solution in a Member State that
    licenses hydrogen peroxide. -/
def peroxide30 : Product := { annexI := fun | .hydrogenPeroxide => 3000 | _ => 0 }

/-- Art. 5(3): a Member State licensing hydrogen peroxide and nitromethane. -/
def licensingState : Regime :=
  { ms := "IE", licensing := fun | .hydrogenPeroxide | .nitromethane => true | _ => false }

/-- Art. 5(3): non-vacuity witness, the licensing branch is reachable. -/
theorem licence_branch_reachable :
    publicAccess licensingState peroxide30 = .licenceRequired [.hydrogenPeroxide] := by decide

/-- Art. 5(2): counterexample, a mixture of 25 % sodium chlorate and 20 % potassium perchlorate
    is not above any single Annex I limit (Art. 3(12)) yet is prohibited to the general public. -/
def chlorateWeedkiller : Product :=
  { annexI := fun | .sodiumChlorate => 2500 | .potassiumPerchlorate => 2000 | _ => 0 }

/-- Art. 5(2): the restriction reaches beyond Art. 3(12). -/
theorem chlorate_counterexample :
    chlorateWeedkiller.restricted = false ∧ publicAccess {} chlorateWeedkiller = .prohibited := by
  decide

end EuLaw.Security.ExplosivesPrecursors
