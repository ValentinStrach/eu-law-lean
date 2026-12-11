import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Banking.Prudential
import EuLawLean.Banking.Waterfall

/-!
# Directive (EU) 2019/2162: the issue of covered bonds and covered bond public supervision

Directive (EU) 2019/2162 of the European Parliament and of the Council of 27 November 2019 on the
issue of covered bonds and covered bond public supervision and amending Directives 2009/65/EC and
2014/59/EU, OJ L 328, 18.12.2019, p. 29, ELI <http://data.europa.eu/eli/dir/2019/2162/oj>,
retrieved from CELLAR (CELEX 32019L2162) on 11 December 2026.

## Version and amendments

Consolidated version 02019L2162-20240109. The only amending act recorded by CELLAR, Directive
(EU) 2023/2864 (ESAP, 13 December 2023), is included in it (marker M1: Art. 26a). CELLAR records
no later amending act, so the consolidated text is the text in force.
Pending proposals were not checked against their text; none is modelled.

Regulation (EU) 2019/2160 of the same date amended Article 129 of Regulation (EU) No 575/2013
(CRR) as regards exposures in the form of covered bonds; Art. 6(1)(a) and Art. 27(2) refer to it.
Its text was not read in this run and is not modelled: compliance with CRR Art. 129 is a Boolean
input. Art. 16(4) does not name the "other Union legal acts" whose liquidity requirements may
overlap with the buffer; the LCR modelled in `EuLaw.Banking.Prudential` is one possible example
(an assumption, not checked against the recitals). Its ratio test `meetsRatio` is reused here for
the overcollateralisation levels, and the loss waterfall of `EuLaw.Banking.Waterfall` for the rank
of the residual claim of Art. 4(1)(c).

## Checked figures and rules

* Arts. 1 and 2: investor protection rules for covered bonds issued by credit institutions
  established in the Union.
* Art. 3: definitions; (1) covered bond, (3) cover pool, (14) overcollateralisation is the
  statutory, contractual or voluntary collateral exceeding the Art. 15 coverage requirement,
  (16) net liquidity outflow is the outflows falling due on one day net of the inflows falling
  due the same day, (17) extendable maturity structure.
* Art. 4(1): dual recourse of investors and of derivative counterparties complying with Art. 11:
  (a) a claim against the issuer; (b) on insolvency or resolution, a priority claim on the cover
  assets; (c) on insolvency, where (b) is not fully satisfied, a claim against the insolvency
  estate pari passu with ordinary unsecured creditors. Art. 4(2): the claims are limited to the
  full payment obligations. Art. 4(3): option for a specialised mortgage credit institution to
  rank (c) above ordinary unsecured creditors but below other preferred creditors.
* Art. 5: no automatic acceleration upon the issuer's insolvency or resolution.
* Art. 6(1): cover assets are (a) CRR Art. 129(1) assets where the issuer meets Art. 129(1a) to
  (3), (b) high-quality assets with a claim for payment (6(2)(a) to (d)) secured by collateral
  (6(3)), or (c) loans to or guaranteed by public undertakings (6(4)). Art. 6(3): physical
  collateral contributes up to the lesser of the liens (with prior liens) and 70 % of its value,
  except where it secures Art. 6(1)(a) assets; alternative certification where no public register
  exists (Member State option). Art. 6(4): a minimum of 10 % overcollateralisation where loans to
  public undertakings are primary assets, with conditions (a) to (c). Art. 6(5): valuation at or
  below market value or mortgage lending value, by a qualified and independent valuer.
* Art. 7: collateral outside the Union (Member State option; Art. 6 requirements, similar security,
  equivalent enforceability).
* Art. 8(a) to (f): intragroup pooled structures; credit quality step 1 at issue, step 2 after a
  downgrade where the competent authority allows it.
* Art. 9(1), (3): joint funding; assets originated by a non-credit institution only under a
  Member State option and with an assessment of credit-granting standards or creditworthiness.
* Art. 11(1)(a) to (e): derivative contracts in the cover pool.
* Art. 12(1)(a) to (c), (2): segregation, also in insolvency or resolution.
* Art. 13(1), (3): cover pool monitor (option), external or internal with conditions (a) to (c).
* Art. 14(2): investor information at least quarterly, with the items (a) to (g); Art. 14(3): on
  the website.
* Art. 15(2) to (4): all liabilities (principal, interest, derivatives, winding-down costs) are
  covered by the contributing cover assets (primary, substitution, liquid, derivative claims);
  uncollateralised defaulted claims do not contribute. Art. 15(6): nominal principle (aggregate
  principal of the cover assets at least equal to the aggregate principal of the bonds); other
  principles only if they do not give a higher coverage ratio (also Art. 15(8)). Art. 15(7):
  future net interest may balance a principal shortfall under conditions.
* Art. 16(1), (2): a liquidity buffer covering the maximum cumulative net liquidity outflow over
  the next 180 days; 16(3): eligible liquid assets (LCR level 1, 2A, 2B assets not issued by the
  issuer or its group or a close-link securitisation special purpose entity; short-term exposures
  to credit institutions of credit quality step 1 or 2, short-term deposits of step 1 to 3;
  defaulted uncollateralised claims excluded); 16(4) overlap option for the period of the other
  Union act; 16(5) principal of extendable
  bonds at the final maturity date (option); 16(6) match funding exemption (option).
* Art. 17(1)(a) to (f): conditions for extendable maturity structures (Member State option).
* Art. 19: permission for a programme before issue, with requirements (a) to (d).
* Art. 23(1)(a) to (p): the sixteen situations calling for penalties (the liquidity buffer only
  where the breach is repeated or persistent); criminal penalties may replace them; 23(2): the
  minimum measures (a) to (d).
* Art. 24(5): anonymous publication; 24(8): at least five years online, personal data at most
  ten years.
* Art. 26(1)(c) and Art. 26a: lists of labelled bonds; ESAP submission from 10 January 2030,
  collection body designated by 9 January 2030.
* Art. 27: label "European Covered Bond" for bonds meeting the national law transposing the
  Directive; "European Covered Bond (Premium)" if they also meet CRR Art. 129.
* Art. 28: UCITS Art. 52(4) limit of 5 % may be raised to at most 25 % for bonds issued before
  8 July 2022 compliant at issue, or covered bonds under Art. 3(1).
* Art. 29: BRRD definition of covered bond (the same two classes).
* Art. 30(1): bonds issued before 8 July 2022 compliant with UCITS Art. 52(4) at issue are exempt
  from Arts. 5 to 12, 15, 16, 17 and 19 until maturity. Art. 30(2): tap issues for up to 24 months
  (ISIN opened before 8 July 2022, maturity before 8 July 2027, taps after 8 July 2022 at most twice
  the size outstanding on that date, total size at maturity at most EUR 6 000 000 000, collateral
  in the Member State).
* Art. 31: reports by 8 July 2024 and 8 July 2025.
* Art. 32: transposition by 8 July 2021; application at the latest from 8 July 2022.
* Art. 33: entry into force on the twentieth day after publication (18 December 2019), that is
  7 January 2020.

## Model

Amounts are in euro cents. Rates are in basis points. Qualitative conditions are Boolean inputs.

## Assumptions

* Art. 6(4): the 10 % minimum overcollateralisation is read as 10 % of the liabilities of
  Art. 15(3), so cover assets must reach 110 % of them (Art. 3(14) defines overcollateralisation
  as the collateral above the coverage requirement).
* National statutory overcollateralisation is a parameter of national law (`statutoryOcBp`); the
  Directive itself fixes no general level. The required level is the higher of that parameter
  and, for public undertaking programmes, 10 %.
* Art. 6(3): the 70 % cap is rounded down to the cent. Where the physical collateral secures
  Art. 6(1)(a) assets, the contribution is the amount of the liens (the CRR limits are not
  modelled).
* Art. 4(1)(c): the residual claim is recovered at the dividend rate of ordinary unsecured
  creditors, an input (the insolvency estate is not modelled).
* Art. 16(2): the maximum cumulative net outflow is the largest partial sum of the daily net
  outflows over days 1 to k, k at most 180, and at least zero; days after the 180th are ignored.
* Art. 8(e): the credit quality step is tested at the time considered; step 2 is accepted only
  with the competent authority's decision under the second subparagraph.
* Art. 16(4): the option disapplies the buffer only "for the period provided for in those Union
  legal acts"; it is modelled as a number of days at the start of the 180-day horizon (0 when the
  option is not used) that are left out, the cumulative outflow being counted from the next day.
* Art. 30(2): the tap issue extends Art. 30(1), so the bond must have met UCITS Art. 52(4) at
  issue (an input).
* Art. 30(2): a tap issue on 8 July 2024 is still within the 24 months; amounts in other
  currencies are assumed converted to euro.
* Not modelled: Art. 10 (composition rules), Arts. 18, 20 to 22 and 25 (supervision, powers,
  cooperation), Art. 21 (reporting), Art. 24 except paragraphs 5 and 8, Art. 26(2) and (3), the
  valuation rules of Art. 15(5), Art. 6(6) to (8).
-/

namespace EuLaw.Banking.CoveredBonds

open EuLaw.Time
open EuLaw.Institutions.OfficialJournal (entryIntoForce)
open EuLaw.Banking.Prudential (meetsRatio)

/-! ## Dates (Arts. 26a, 30 to 33) -/

/-- Art. 33 and the title: the Directive was adopted on 27 November 2019. -/
def adoption : Date := ⟨2019, 11, 27⟩

/-- Art. 33: published in OJ L 328 of 18 December 2019. -/
def published : Date := ⟨2019, 12, 18⟩

/-- Art. 33: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published none

/-- Art. 33: the Directive entered into force on 7 January 2020. -/
theorem inForce_eq : inForce = ⟨2020, 1, 7⟩ := by decide

/-- Art. 32(1) first subparagraph: adoption and publication of national measures by
8 July 2021. -/
def transpositionDeadline : Date := ⟨2021, 7, 8⟩

/-- Art. 32(1) second subparagraph: national measures apply at the latest from 8 July 2022
(also the cut-off date of Arts. 28 to 30). -/
def applicationDate : Date := ⟨2022, 7, 8⟩

/-- Art. 31(1), (3) to (5): reports on equivalence, extendable maturities and European Secured
Notes by 8 July 2024. -/
def reviewDate2024 : Date := ⟨2024, 7, 8⟩

/-- Art. 31(2): report on the implementation of the Directive by 8 July 2025. -/
def reviewDate2025 : Date := ⟨2025, 7, 8⟩

/-- Art. 26a(3): collection bodies for ESAP designated by 9 January 2030. -/
def collectionBodyDeadline : Date := ⟨2030, 1, 9⟩

/-- Art. 26a(1), (4): ESAP submission from 10 January 2030. -/
def esapStart : Date := ⟨2030, 1, 10⟩

/-- Art. 32(1): the national measures apply on date `d` (at the latest from 8 July 2022). -/
def nationalMeasuresApply (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 26a(1): from 10 January 2030, the Art. 14 information is also submitted for ESAP. -/
def esapSubmissionRequired (d : Date) : Bool := decide (esapStart ≤ d)

/-- Arts. 26a, 31, 32, 33: the dates are in chronological order. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transpositionDeadline ∧
    transpositionDeadline < applicationDate ∧ applicationDate < reviewDate2024 ∧
    reviewDate2024 < reviewDate2025 ∧ reviewDate2025 < collectionBodyDeadline ∧
    collectionBodyDeadline < esapStart := by
  decide

/-- Art. 32(1): the measures apply one year after the transposition deadline. -/
theorem application_one_year_after :
    transpositionDeadline.addMonths 12 = applicationDate := by decide

/-! ## Scope (Arts. 2 and 3) -/

/-- Arts. 2 and 3(7), (8): the issuer of covered bonds. -/
structure Issuer where
  /-- Art. 3(7): a credit institution within CRR Art. 4(1)(1). -/
  isCreditInstitution : Bool
  /-- Art. 2: established in the Union. -/
  establishedInUnion : Bool
  /-- Art. 3(8): a specialised mortgage credit institution. -/
  specialisedMortgage : Bool := false
  deriving Repr

/-- Art. 2: the Directive applies to covered bonds issued by credit institutions established in
the Union. -/
def inScope (i : Issuer) : Bool := i.isCreditInstitution && i.establishedInUnion

/-! ## Dual recourse (Art. 4) and bankruptcy remoteness (Art. 5) -/

/-- Art. 4(1): the situation of the issuer. -/
inductive IssuerSituation where
  /-- No insolvency or resolution. -/
  | goingConcern
  /-- Art. 3(20): resolution under BRRD. -/
  | resolution
  /-- Insolvency of the issuer. -/
  | insolvency
  deriving DecidableEq, Repr

/-- Art. 4(1)(a) to (c): the claims of the covered bond investors. -/
inductive Claim where
  /-- Art. 4(1)(a): claim against the issuer. -/
  | againstIssuer
  /-- Art. 4(1)(b): priority claim on the principal and interest of the cover assets. -/
  | priorityOnCoverAssets
  /-- Art. 4(1)(c): claim against the insolvency estate for the unsatisfied part. -/
  | residualAgainstEstate
  deriving DecidableEq, Repr

/-- Art. 4(1): the holders entitled to dual recourse. -/
inductive Holder where
  /-- A covered bond investor. -/
  | investor
  /-- A counterparty of a derivative contract, entitled only if the contract complies with
  Art. 11. -/
  | derivativeCounterparty (compliesArt11 : Bool)
  deriving DecidableEq, Repr

/-- Art. 4(1): investors, and derivative counterparties complying with Art. 11, have dual
recourse. -/
def Holder.hasDualRecourse : Holder → Bool
  | .investor => true
  | .derivativeCounterparty c => c

/-- Art. 4(1)(a) to (c): the claims available in each situation; the Boolean says whether the
priority claim could not be fully satisfied. -/
def claims : IssuerSituation → Bool → List Claim
  | .goingConcern, _ => [.againstIssuer]
  | .resolution, _ => [.againstIssuer, .priorityOnCoverAssets]
  | .insolvency, false => [.againstIssuer, .priorityOnCoverAssets]
  | .insolvency, true => [.againstIssuer, .priorityOnCoverAssets, .residualAgainstEstate]

/-- Art. 4(1)(c): the residual claim against the estate exists only in insolvency (not in
resolution). -/
theorem residual_only_in_insolvency (s : IssuerSituation) (b : Bool)
    (h : Claim.residualAgainstEstate ∈ claims s b) : s = .insolvency ∧ b = true := by
  cases s <;> cases b <;> simp [claims] at h ⊢

/-- Art. 4(1)(a): the claim against the issuer exists in every situation. -/
theorem againstIssuer_always (s : IssuerSituation) (b : Bool) :
    Claim.againstIssuer ∈ claims s b := by
  cases s <;> cases b <;> simp [claims]

/-- Art. 4(1)(b), (2): the amount recovered on the priority claim, limited to the payment
obligation. -/
def priorityRecovery (obligation coverValue : Nat) : Nat := min obligation coverValue

/-- Art. 4(1)(c): the part of the obligation left unsatisfied by the priority claim. -/
def residualClaim (obligation coverValue : Nat) : Nat :=
  obligation - priorityRecovery obligation coverValue

/-- Art. 4(1)(c): the residual claim is paid at the dividend rate of ordinary unsecured
creditors (basis points, capped at 100 %). -/
def residualRecovery (obligation coverValue unsecuredRateBp : Nat) : Nat :=
  residualClaim obligation coverValue * min unsecuredRateBp 10000 / 10000

/-- Art. 4(1)(b), (c): total recovery of the investor in the insolvency of the issuer. -/
def totalRecovery (obligation coverValue unsecuredRateBp : Nat) : Nat :=
  priorityRecovery obligation coverValue + residualRecovery obligation coverValue unsecuredRateBp

/-- Helper for Art. 4(1)(c): the residual recovery never exceeds the residual claim. -/
theorem residualRecovery_le (o c r : Nat) : residualRecovery o c r ≤ residualClaim o c := by
  unfold residualRecovery
  apply Nat.div_le_of_le_mul
  have h := Nat.mul_le_mul_left (residualClaim o c) (Nat.min_le_right r 10000)
  rw [Nat.mul_comm 10000]
  exact h

/-- Art. 4(2): the claims are limited to the full payment obligations. -/
theorem totalRecovery_le (o c r : Nat) : totalRecovery o c r ≤ o := by
  have h := residualRecovery_le o c r
  have hp : priorityRecovery o c ≤ o := Nat.min_le_left _ _
  unfold totalRecovery
  unfold residualClaim at h
  omega

/-- Art. 4(1)(b): with a sufficient cover pool the priority claim pays in full. -/
theorem priority_full {o c : Nat} (h : o ≤ c) : priorityRecovery o c = o :=
  Nat.min_eq_left h

/-- Art. 4(1)(c): with a sufficient cover pool there is no residual claim. -/
theorem residual_zero {o c : Nat} (h : o ≤ c) : residualClaim o c = 0 := by
  unfold residualClaim; rw [priority_full h]; omega

/-- Art. 4(1)(b): a larger cover pool never lowers the priority recovery. -/
theorem priorityRecovery_mono {o c₁ c₂ : Nat} (h : c₁ ≤ c₂) :
    priorityRecovery o c₁ ≤ priorityRecovery o c₂ := by
  unfold priorityRecovery
  rw [Nat.min_def, Nat.min_def]
  split <;> split <;> omega

/-- Art. 4(1)(c), (3): the rank of the residual claim. -/
inductive ResidualRank where
  /-- Art. 4(1)(c): pari passu with ordinary unsecured creditors. -/
  | pariPassuOrdinaryUnsecured
  /-- Art. 4(3): senior to ordinary unsecured creditors, junior to other preferred creditors. -/
  | seniorToOrdinaryUnsecured
  deriving DecidableEq, Repr

/-- Art. 4(1)(c), (3): the residual claim ranks above ordinary unsecured creditors only for a
specialised mortgage credit institution in a Member State using the Art. 4(3) option. -/
def residualRank (i : Issuer) (art4_3Option : Bool) : ResidualRank :=
  if i.specialisedMortgage && art4_3Option then .seniorToOrdinaryUnsecured
  else .pariPassuOrdinaryUnsecured

/-- Art. 4(1)(c): in the loss waterfall of `EuLaw.Banking`, the default residual claim sits
with the senior unsecured claims. -/
def residualWaterfallRank : Rank := .seniorUnsecured

/-- Art. 4(1)(c): the default residual claim ranks below the preferred deposits of BRRD
Art. 108(1)(a) (current hierarchy of `EuLaw.Banking.Waterfall`). -/
theorem residual_below_preferredDeposits :
    residualWaterfallRank.level .current < Rank.preferredDeposits.level .current := by decide

/-- Art. 4(3): an ordinary credit institution cannot use the senior rank. -/
theorem residualRank_ordinary (i : Issuer) (h : i.specialisedMortgage = false) (o : Bool) :
    residualRank i o = .pariPassuOrdinaryUnsecured := by
  simp [residualRank, h]

/-- Art. 5: the bond's payment obligations are not accelerated automatically upon the issuer's
insolvency or resolution. -/
def bankruptcyRemote (autoAcceleration : Bool) : Bool := !autoAcceleration

/-! ## Eligible cover assets (Arts. 6 and 7) -/

/-- Art. 6(2)(a) to (d): the claim for payment of a high-quality cover asset. -/
structure ClaimForPayment where
  /-- Art. 6(2)(a): minimum value determinable at all times. -/
  minimumValueDeterminable : Bool
  /-- Art. 6(2)(a): legally valid and enforceable. -/
  validAndEnforceable : Bool
  /-- Art. 6(2)(a): no condition other than maturity at a future date. -/
  onlyMaturityCondition : Bool
  /-- Art. 6(2)(a): secured by a mortgage, charge, lien or other guarantee. -/
  secured : Bool
  /-- Art. 6(2)(b): the security is enforceable. -/
  securityEnforceable : Bool
  /-- Art. 6(2)(c): all legal requirements for establishing the security are fulfilled. -/
  securityPerfected : Bool
  /-- Art. 6(2)(d): the value can be recovered without undue delay. -/
  recoverableWithoutDelay : Bool
  deriving Repr

/-- Art. 6(2)(a) to (d): all requirements on the claim for payment are met. -/
def ClaimForPayment.ok (c : ClaimForPayment) : Bool :=
  c.minimumValueDeterminable && c.validAndEnforceable && c.onlyMaturityCondition && c.secured &&
  c.securityEnforceable && c.securityPerfected && c.recoverableWithoutDelay

/-- Art. 6(3) first subparagraph: the collateral assets of a high-quality cover asset. -/
inductive Collateral where
  /-- Art. 6(3)(a): physical collateral, with generally accepted valuation standards, a public
  register, or an alternative certification (third subparagraph). -/
  | physical (valuationStandards publicRegister alternativeCertification : Bool)
  /-- Art. 6(3)(b): exposures to a counterparty with tax-raising powers or under ongoing public
  supervision. -/
  | exposure (taxRaisingPowers publiclySupervised : Bool)
  deriving Repr

/-- Art. 6(3): the collateral meets one of the requirements; alternative certification counts
only where the Member State provides for it (third subparagraph). -/
def Collateral.ok (alternativeCertificationAllowed : Bool) : Collateral → Bool
  | .physical v r a => v && (r || (alternativeCertificationAllowed && a))
  | .exposure t s => t || s

/-- Art. 6(4)(a) to (c): a public undertaking whose loans may be cover assets. -/
structure PublicUndertaking where
  /-- Art. 6(4)(a): essential public services under a licence, concession or entrustment. -/
  essentialServicesEntrusted : Bool
  /-- Art. 6(4)(b): subject to public supervision. -/
  publiclySupervised : Bool
  /-- Art. 6(4)(c)(i): flexibility to collect and increase fees and charges. -/
  feeFlexibility : Bool
  /-- Art. 6(4)(c)(ii): sufficient statutory grants. -/
  statutoryGrants : Bool
  /-- Art. 6(4)(c)(iii): profit and loss transfer agreement with a public authority. -/
  profitLossTransfer : Bool
  deriving Repr

/-- Art. 6(4)(a) to (c): the conditions on the public undertaking (one of the three revenue
generating powers suffices). -/
def PublicUndertaking.ok (p : PublicUndertaking) : Bool :=
  p.essentialServicesEntrusted && p.publiclySupervised &&
  (p.feeFlexibility || p.statutoryGrants || p.profitLossTransfer)

/-- Art. 6(1)(a) to (c): the three classes of eligible cover assets. -/
inductive CoverAsset where
  /-- Art. 6(1)(a): assets eligible under CRR Art. 129(1); the Boolean says whether the issuer
  meets CRR Art. 129(1a) to (3). -/
  | crr129 (issuerMeets129_1a_to_3 : Bool)
  /-- Art. 6(1)(b): high-quality cover assets. -/
  | highQuality (claim : ClaimForPayment) (collateral : Collateral)
  /-- Art. 6(1)(c): loans to or guaranteed by public undertakings. -/
  | publicUndertaking (p : PublicUndertaking)
  deriving Repr

/-- Art. 6(1) to (4): the asset is an eligible cover asset. -/
def CoverAsset.eligible (alternativeCertificationAllowed : Bool) : CoverAsset → Bool
  | .crr129 m => m
  | .highQuality c col => c.ok && col.ok alternativeCertificationAllowed
  | .publicUndertaking p => p.ok

/-- Art. 6(3) second subparagraph: contribution of physical collateral to coverage: the lesser of
the liens (combined with prior liens) and 70 % of its value, except for collateral securing
Art. 6(1)(a) assets. -/
def physicalContribution (liens value : Nat) (securesCrr129 : Bool) : Nat :=
  if securesCrr129 then liens else min liens (value * 70 / 100)

/-- Art. 6(3): the contribution never exceeds the liens. -/
theorem physicalContribution_le_liens (l v : Nat) (b : Bool) :
    physicalContribution l v b ≤ l := by
  unfold physicalContribution
  cases b
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

/-- Art. 6(3): for Art. 6(1)(b) assets, the contribution never exceeds 70 % of the value. -/
theorem physicalContribution_le_70 (l v : Nat) :
    100 * physicalContribution l v false ≤ 70 * v := by
  unfold physicalContribution
  simp only [Bool.false_eq_true, ite_false]
  have h : min l (v * 70 / 100) ≤ v * 70 / 100 := Nat.min_le_right _ _
  have h2 : 100 * (v * 70 / 100) ≤ v * 70 := Nat.mul_div_le (v * 70) 100
  omega

/-- Art. 6(3): a higher valuation never lowers the contribution. -/
theorem physicalContribution_mono_value (l : Nat) {v₁ v₂ : Nat} (h : v₁ ≤ v₂) (b : Bool) :
    physicalContribution l v₁ b ≤ physicalContribution l v₂ b := by
  unfold physicalContribution
  cases b
  · simp only [Bool.false_eq_true, ite_false]
    have : v₁ * 70 / 100 ≤ v₂ * 70 / 100 :=
      Nat.div_le_div_right (Nat.mul_le_mul_right 70 h)
    rw [Nat.min_def, Nat.min_def]
    split <;> split <;> omega
  · exact Nat.le_refl _

/-- Art. 6(5)(a) to (c): the valuation of physical collateral is at or below market value or
mortgage lending value, by a qualified valuer independent of the credit decision. -/
def valuationOk (valuation marketValue mortgageLendingValue : Nat)
    (qualifiedValuer independentValuer : Bool) : Bool :=
  (decide (valuation ≤ marketValue) || decide (valuation ≤ mortgageLendingValue)) &&
  qualifiedValuer && independentValuer

/-- Art. 7(1), (2): collateral located outside the Union may be included only under the Member
State option, meeting Art. 6, with similar security and equivalent enforceability. -/
def outsideUnionCollateralOk (memberStateAllows meetsArt6 similarSecurity
    equivalentEnforceability : Bool) : Bool :=
  memberStateAllows && meetsArt6 && similarSecurity && equivalentEnforceability

/-! ## Intragroup pooling and joint funding (Arts. 8 and 9) -/

/-- Art. 8(a) to (f): an intragroup pooled covered bond structure. -/
structure IntragroupPool where
  /-- Art. 8(a): the internal bonds are sold to the external issuer. -/
  soldToExternalIssuer : Bool
  /-- Art. 8(b): they are cover assets recorded on the external issuer's balance sheet. -/
  onExternalBalanceSheet : Bool
  /-- Art. 8(c): the pool holds internal bonds of a single group institution. -/
  singleInternalIssuer : Bool
  /-- Art. 8(d): the external bonds are intended for investors outside the group. -/
  forOutsideInvestors : Bool
  /-- Art. 8(e): credit quality step of the internal bonds. -/
  internalCqs : Nat
  /-- Art. 8(e): credit quality step of the external bonds. -/
  externalCqs : Nat
  /-- Art. 8(e) second subparagraph: the competent authority allows step 2 after a downgrade not
  due to a breach of the permission requirements. -/
  downgradeAllowed : Bool
  /-- Art. 8(e): both are secured by eligible cover assets under Art. 6. -/
  eligibleCover : Bool
  /-- Art. 8(f): the structure is cross-border. -/
  crossBorder : Bool
  /-- Art. 8(f): the internal cover assets meet the external bonds' eligibility and coverage
  requirements. -/
  internalMeetsExternalRules : Bool
  deriving Repr

/-- Art. 8(e): credit quality step 1, or step 2 after an allowed downgrade. -/
def cqsOk (cqs : Nat) (downgradeAllowed : Bool) : Bool :=
  cqs == 1 || (cqs == 2 && downgradeAllowed)

/-- Art. 8(a) to (f): the structure meets the minimum requirements. -/
def IntragroupPool.ok (p : IntragroupPool) : Bool :=
  p.soldToExternalIssuer && p.onExternalBalanceSheet && p.singleInternalIssuer &&
  p.forOutsideInvestors && cqsOk p.internalCqs p.downgradeAllowed &&
  cqsOk p.externalCqs p.downgradeAllowed && p.eligibleCover &&
  (!p.crossBorder || p.internalMeetsExternalRules)

/-- Art. 8(e): credit quality step 3 is never accepted. -/
theorem cqs3_excluded (b : Bool) : cqsOk 3 b = false := by cases b <;> rfl

/-- Art. 9(1), (3): purchased cover assets may be used where Arts. 6 and 12 are met; assets
originated by a non-credit institution only under the Member State option and after the
assessment of credit-granting standards or creditworthiness. -/
def jointFundingOk (meetsArts6And12 originatorIsCreditInstitution memberStateAllowsNonCI
    assessmentDone : Bool) : Bool :=
  meetsArts6And12 && (originatorIsCreditInstitution || (memberStateAllowsNonCI && assessmentDone))

/-! ## Derivatives, segregation and the cover pool monitor (Arts. 11 to 13) -/

/-- Art. 11(1)(a) to (e): a derivative contract in the cover pool. -/
structure Derivative where
  /-- Art. 11(1)(a): risk hedging only, adjusted and removed with the hedged risk. -/
  hedgingOnly : Bool
  /-- Art. 11(1)(b): sufficiently documented. -/
  documented : Bool
  /-- Art. 11(1)(c): segregated under Art. 12. -/
  segregated : Bool
  /-- Art. 11(1)(d): not terminable upon the issuer's insolvency or resolution. -/
  survivesInsolvency : Bool
  /-- Art. 11(1)(e), (2): meets the national rules on counterparties and documentation. -/
  meetsNationalRules : Bool
  deriving Repr

/-- Art. 11(1): the derivative contract may be included in the cover pool. -/
def Derivative.admissible (d : Derivative) : Bool :=
  d.hedgingOnly && d.documented && d.segregated && d.survivesInsolvency && d.meetsNationalRules

/-- Art. 12(1)(a) to (c), (2): the segregation of the cover assets. -/
structure Segregation where
  /-- Art. 12(1)(a): all cover assets identifiable at all times. -/
  identifiable : Bool
  /-- Art. 12(1)(b): legally binding and enforceable segregation. -/
  legallySegregated : Bool
  /-- Art. 12(1)(c): protected from third-party claims, outside the insolvency estate until the
  priority claim is satisfied. -/
  protectedFromThirdParties : Bool
  /-- Art. 12(2): the segregation also applies in insolvency or resolution. -/
  survivesInsolvency : Bool
  deriving Repr

/-- Art. 12(1), (2): the segregation requirements are met. -/
def Segregation.ok (s : Segregation) : Bool :=
  s.identifiable && s.legallySegregated && s.protectedFromThirdParties && s.survivesInsolvency

/-- Art. 13(3): the cover pool monitor, external or internal. -/
inductive Monitor where
  /-- Art. 13(3) first subparagraph: separate and independent from the issuer and its auditor. -/
  | external (independentOfIssuer independentOfAuditor : Bool)
  /-- Art. 13(3) second subparagraph (a) to (c): internal monitor. -/
  | internal (independentOfCreditDecision removalNeedsSupervisoryApproval
      directAccess : Bool)
  deriving Repr

/-- Art. 13(3): the monitor meets the requirements; an internal monitor only where the Member
State allows it. -/
def Monitor.ok (internalAllowed : Bool) : Monitor → Bool
  | .external i a => i && a
  | .internal c r d => internalAllowed && c && r && d

/-! ## Investor information (Art. 14) -/

/-- Art. 14(2)(a) to (g): the minimum portfolio information. -/
inductive InfoItem where
  /-- Art. 14(2)(a): value of the cover pool and outstanding bonds. -/
  | values
  /-- Art. 14(2)(b): list of ISINs. -/
  | isins
  /-- Art. 14(2)(c): geographical distribution, type, loan size and valuation method. -/
  | distribution
  /-- Art. 14(2)(d): market, credit and liquidity risks. -/
  | risks
  /-- Art. 14(2)(e): maturity structure and extension triggers. -/
  | maturities
  /-- Art. 14(2)(f): required and available coverage, and overcollateralisation levels. -/
  | coverage
  /-- Art. 14(2)(g): share of defaulted loans and loans more than 90 days past due. -/
  | defaults
  deriving DecidableEq, Repr

/-- Art. 14(2): the seven items. -/
def InfoItem.all : List InfoItem :=
  [.values, .isins, .distribution, .risks, .maturities, .coverage, .defaults]

/-- Art. 14(2), (3): information at least quarterly (at most three months between reports),
with all the minimum items, published on the website. -/
def investorInformationOk (intervalMonths : Nat) (items : List InfoItem) (onWebsite : Bool) :
    Bool :=
  decide (intervalMonths ≤ 3) && InfoItem.all.all (fun i => items.contains i) && onWebsite

/-! ## Coverage (Art. 15) -/

/-- Art. 15(3): the liabilities to be covered. -/
structure Liabilities where
  /-- Art. 15(3)(a): principal of outstanding covered bonds. -/
  principal : Nat
  /-- Art. 15(3)(b): interest on outstanding covered bonds. -/
  interest : Nat
  /-- Art. 15(3)(c): payment obligations under derivative contracts (Art. 11). -/
  derivatives : Nat
  /-- Art. 15(3)(d): expected costs of maintenance and administration of the winding-down. -/
  windDownCosts : Nat
  deriving Repr

/-- Art. 15(2), (3): the total liabilities to be covered. -/
def Liabilities.total (l : Liabilities) : Nat :=
  l.principal + l.interest + l.derivatives + l.windDownCosts

/-- Art. 15(4), (6): the cover assets counted for coverage. -/
structure Cover where
  /-- Art. 15(4)(a): claims for payment attached to primary assets. -/
  primary : Nat
  /-- Art. 15(4)(b): substitution assets. -/
  substitution : Nat
  /-- Art. 15(4)(c): liquid assets held under Art. 16. -/
  liquid : Nat
  /-- Art. 15(4)(d): claims for payment under derivative contracts (Art. 11). -/
  derivativeClaims : Nat
  /-- Art. 15(4) second subparagraph: the part of the above that consists of uncollateralised
  claims in default under CRR Art. 178. -/
  defaultedUncollateralised : Nat
  /-- Art. 15(6): aggregate principal amount of all cover assets. -/
  aggregatePrincipal : Nat
  deriving Repr

/-- Art. 15(4): the contributing cover assets, without uncollateralised defaulted claims. -/
def Cover.contributing (c : Cover) : Nat :=
  c.primary + c.substitution + c.liquid + c.derivativeClaims - c.defaultedUncollateralised

/-- Art. 3(14): overcollateralisation, the collateral exceeding the coverage requirement. -/
def overcollateralisation (c : Cover) (l : Liabilities) : Nat := c.contributing - l.total

/-- Art. 15(2), Art. 3(14), Art. 6(4): the contributing cover assets reach the liabilities plus
an overcollateralisation of `ocBp` basis points (reuses CRR `meetsRatio`). -/
def meetsCoverage (c : Cover) (l : Liabilities) (ocBp : Nat) : Bool :=
  meetsRatio c.contributing (10000 + ocBp) l.total

/-- Art. 6(4): minimum overcollateralisation of 10 % for public undertaking programmes. -/
def publicUndertakingOcBp : Nat := 1000

/-- Art. 15(2): any overcollateralisation requirement implies full coverage of the liabilities. -/
theorem coverage_of_meetsCoverage {c : Cover} {l : Liabilities} {oc : Nat}
    (h : meetsCoverage c l oc = true) : l.total ≤ c.contributing := by
  unfold meetsCoverage meetsRatio at h
  have h1 : (10000 + oc) * l.total ≤ 10000 * c.contributing := of_decide_eq_true h
  have h2 : 10000 * l.total ≤ (10000 + oc) * l.total :=
    Nat.mul_le_mul_right _ (Nat.le_add_right _ _)
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans h2 h1) (by decide)

/-- Art. 15(2), Art. 6(4): a higher overcollateralisation requirement is harder to meet. -/
theorem meetsCoverage_anti {c : Cover} {l : Liabilities} {oc₁ oc₂ : Nat} (hle : oc₁ ≤ oc₂)
    (h : meetsCoverage c l oc₂ = true) : meetsCoverage c l oc₁ = true := by
  unfold meetsCoverage meetsRatio at *
  have h1 : (10000 + oc₂) * l.total ≤ 10000 * c.contributing := of_decide_eq_true h
  have h2 : (10000 + oc₁) * l.total ≤ (10000 + oc₂) * l.total :=
    Nat.mul_le_mul_right _ (by omega)
  exact decide_eq_true (Nat.le_trans h2 h1)

/-- Art. 15(2): with zero overcollateralisation, coverage is exactly liabilities at most the
contributing cover assets. -/
theorem meetsCoverage_zero (c : Cover) (l : Liabilities) :
    meetsCoverage c l 0 = true ↔ l.total ≤ c.contributing := by
  unfold meetsCoverage meetsRatio
  simp only [Nat.add_zero, decide_eq_true_eq]
  omega

/-- Art. 15(4) second subparagraph: more defaulted uncollateralised claims never increase the
contributing cover. -/
theorem contributing_anti_default (c : Cover) (d : Nat) (h : c.defaultedUncollateralised ≤ d) :
    ({ c with defaultedUncollateralised := d } : Cover).contributing ≤ c.contributing := by
  simp only [Cover.contributing]
  omega

/-- Art. 15(6) first subparagraph and 15(7): nominal principle; where the Art. 15(7) derogation
applies, future net interest may balance a shortfall of principal. -/
def nominalMet (c : Cover) (l : Liabilities) (netFutureInterest : Nat) (art15_7 : Bool) : Bool :=
  decide (l.principal ≤ c.aggregatePrincipal + (if art15_7 then netFutureInterest else 0))

/-- Art. 15(7): the derogation applies under the Member State option, with a close correspondence
and conditions (a) and (b). -/
def art15_7Applies (memberStateOption closeCorrespondence paymentsSegregated
    prepaymentOnlyByDelivery : Bool) : Bool :=
  memberStateOption && closeCorrespondence && paymentsSegregated && prepaymentOnlyByDelivery

/-- Art. 15(6) second subparagraph and 15(8): another calculation principle or methodology is
allowed only if its coverage ratio (assets over liabilities) is not higher than under the nominal
principle and a single methodology. -/
def alternativeCalculationAllowed (altAssets altLiabilities nomAssets nomLiabilities : Nat) :
    Bool :=
  decide (altAssets * nomLiabilities ≤ nomAssets * altLiabilities)

/-! ## Liquidity buffer (Art. 16) -/

/-- Art. 3(16): the payment flows falling due on one day. -/
structure DayFlows where
  /-- Principal payments on the covered bonds. -/
  principal : Nat
  /-- Interest payments on the covered bonds. -/
  interest : Nat
  /-- Payments under derivative contracts of the programme. -/
  derivativeOut : Nat
  /-- Inflows falling due the same day on claims related to the cover assets. -/
  inflows : Nat
  deriving Repr

/-- Art. 3(16): net liquidity outflow of one day (negative when inflows exceed outflows). -/
def DayFlows.net (d : DayFlows) : Int :=
  ((d.principal + d.interest + d.derivativeOut : Nat) : Int) - (d.inflows : Int)

/-- Art. 16(2): the largest cumulative sum of the first k daily net outflows, at least zero. -/
def maxCumulative : List Int → Int
  | [] => 0
  | x :: xs => max 0 (x + maxCumulative xs)

/-- Art. 16(2): the horizon of 180 days. -/
def horizonDays : Nat := 180

/-- Art. 16(1), (2): the buffer must cover the maximum cumulative net liquidity outflow over the
next 180 days (list element `i` is day `i + 1`). -/
def bufferRequirement (flows : List DayFlows) : Nat :=
  (maxCumulative ((flows.take horizonDays).map DayFlows.net)).toNat

/-- Helper for Art. 16(2): the maximum cumulative outflow is never negative. -/
theorem maxCumulative_nonneg : ∀ xs : List Int, 0 ≤ maxCumulative xs
  | [] => Int.le_refl 0
  | x :: xs => Int.le_max_left 0 (x + maxCumulative xs)

/-- Helper for Art. 16(2): every cumulative outflow is at most the maximum. -/
theorem take_sum_le_maxCumulative : ∀ (xs : List Int) (k : Nat),
    (xs.take k).sum ≤ maxCumulative xs
  | [], k => by simp [maxCumulative]
  | x :: xs, 0 => by
      simp only [List.take_zero, List.sum_nil, maxCumulative]
      exact Int.le_max_left _ _
  | x :: xs, k + 1 => by
      simp only [List.take_succ_cons, List.sum_cons, maxCumulative]
      exact Int.le_trans (Int.add_le_add_left (take_sum_le_maxCumulative xs k) x)
        (Int.le_max_right _ _)

/-- Art. 16(2): the buffer covers the cumulative net outflow of the first k days, for every k
(days beyond the 180th are ignored). -/
theorem cumulative_le_bufferRequirement (flows : List DayFlows) (k : Nat) :
    (((flows.take horizonDays).map DayFlows.net).take k).sum ≤ (bufferRequirement flows : Int) := by
  unfold bufferRequirement
  rw [Int.toNat_of_nonneg (maxCumulative_nonneg _)]
  exact take_sum_le_maxCumulative _ _

/-- Art. 16(2): flows after the 180-day horizon do not change the requirement. -/
theorem bufferRequirement_append (flows more : List DayFlows)
    (h : horizonDays ≤ flows.length) :
    bufferRequirement (flows ++ more) = bufferRequirement flows := by
  unfold bufferRequirement
  rw [List.take_append_of_le_length h]

/-- Helper for Art. 16(2): no positive daily net outflow means no requirement. -/
theorem maxCumulative_eq_zero : ∀ xs : List Int, (∀ x ∈ xs, x ≤ 0) → maxCumulative xs = 0
  | [], _ => rfl
  | x :: xs, h => by
      have hx : x ≤ 0 := h x (by simp)
      have ih := maxCumulative_eq_zero xs (fun y hy => h y (by simp [hy]))
      simp only [maxCumulative, ih, Int.add_zero]
      exact Int.max_eq_left hx

/-- Art. 16(1), (2): where inflows cover the outflows on every day, the buffer requirement is
zero. -/
theorem bufferRequirement_matched (flows : List DayFlows)
    (h : ∀ d ∈ flows, d.principal + d.interest + d.derivativeOut ≤ d.inflows) :
    bufferRequirement flows = 0 := by
  unfold bufferRequirement
  rw [maxCumulative_eq_zero]
  · rfl
  · intro x hx
    rw [List.mem_map] at hx
    obtain ⟨d, hd, rfl⟩ := hx
    have := h d (List.mem_of_mem_take hd)
    unfold DayFlows.net
    omega

/-- Art. 16(3)(a): the relation of the issuer of an LCR asset to the covered bond issuer. -/
inductive IssuerRelation where
  /-- The covered bond issuer itself. -/
  | self
  /-- Its parent undertaking (not a public sector entity). -/
  | parent
  /-- A parent undertaking that is a public sector entity and not a credit institution. -/
  | parentPublicSectorEntity
  /-- Its subsidiary. -/
  | subsidiary
  /-- Another subsidiary of its parent undertaking. -/
  | sisterSubsidiary
  /-- A securitisation special purpose entity with close links. -/
  | closeLinkSSPE
  /-- Any other issuer. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 16(3)(a), (b): the types of liquid assets of the buffer. -/
inductive LiquidAsset where
  /-- Art. 16(3)(a): level 1, 2A or 2B asset under the LCR delegated regulation. -/
  | lcrAsset (relation : IssuerRelation)
  /-- Art. 16(3)(b): short-term exposure to a credit institution, with its credit quality step. -/
  | shortTermExposure (cqs : Nat)
  /-- Art. 16(3)(b): short-term deposit with a credit institution, with its credit quality step. -/
  | shortTermDeposit (cqs : Nat)
  deriving Repr

/-- Art. 16(3)(a), (b): eligible liquid asset (group issuers and close-link SSPEs excluded;
credit quality step 1 or 2 for exposures, 1 to 3 for deposits). -/
def LiquidAsset.eligible : LiquidAsset → Bool
  | .lcrAsset r => r == .unrelated || r == .parentPublicSectorEntity
  | .shortTermExposure q => decide (1 ≤ q) && decide (q ≤ 2)
  | .shortTermDeposit q => decide (1 ≤ q) && decide (q ≤ 3)

/-- Art. 16(3): a holding of the buffer. -/
structure LiquidHolding where
  /-- Art. 16(3)(a), (b): the asset. -/
  asset : LiquidAsset
  /-- Value in cents (Art. 16(3)(a): valued under the LCR delegated regulation). -/
  value : Nat
  /-- Art. 16(3) third subparagraph: uncollateralised claim in default under CRR Art. 178. -/
  defaultedUncollateralised : Bool := false
  deriving Repr

/-- Art. 16(3): the holding counts towards the buffer. -/
def LiquidHolding.counts (h : LiquidHolding) : Bool :=
  h.asset.eligible && !h.defaultedUncollateralised

/-- Art. 16(3): the value of the eligible holdings. -/
def bufferValue : List LiquidHolding → Nat
  | [] => 0
  | h :: hs => (if h.counts then h.value else 0) + bufferValue hs

/-- Art. 16(3): adding a holding never lowers the buffer value. -/
theorem bufferValue_cons_ge (h : LiquidHolding) (hs : List LiquidHolding) :
    bufferValue hs ≤ bufferValue (h :: hs) := by
  simp only [bufferValue]; omega

/-- Art. 16(6): the buffer is required unless the bonds are subject to match funding
requirements and the Member State uses the exemption. -/
def bufferRequired (matchFunded matchFundingExemption : Bool) : Bool :=
  !(matchFunded && matchFundingExemption)

/-- Art. 16(4): where another Union act's liquidity requirement overlaps for its period
(`overlapDays` at the start of the horizon), paragraphs 1 to 3 are disapplied for that period
only; the buffer covers the maximum cumulative net outflow of the remaining days. -/
def bufferRequirementAfterOverlap (flows : List DayFlows) (overlapDays : Nat) : Nat :=
  (maxCumulative (((flows.take horizonDays).drop overlapDays).map DayFlows.net)).toNat

/-- Art. 16(4): without the option the requirement is that of Art. 16(2). -/
theorem bufferRequirementAfterOverlap_zero (flows : List DayFlows) :
    bufferRequirementAfterOverlap flows 0 = bufferRequirement flows := by
  simp [bufferRequirementAfterOverlap, bufferRequirement]

/-- Art. 16(4): an overlap covering the whole 180 days leaves no requirement. -/
theorem bufferRequirementAfterOverlap_full (flows : List DayFlows) {k : Nat}
    (h : horizonDays ≤ k) : bufferRequirementAfterOverlap flows k = 0 := by
  unfold bufferRequirementAfterOverlap
  have hl : (flows.take horizonDays).length ≤ k :=
    Nat.le_trans (List.length_take_le _ _) h
  rw [List.drop_eq_nil_of_le hl]
  rfl

/-- Art. 16(5): the day on which the principal is counted: the final maturity date for an
extendable bond where the Member State allows it, otherwise the scheduled date. -/
def principalDay (scheduled final : Nat) (extendable finalMaturityOption : Bool) : Nat :=
  if extendable && finalMaturityOption then final else scheduled

/-- Art. 16(5): the option never brings the principal forward, given a final maturity after the
scheduled one. -/
theorem principalDay_ge (s f : Nat) (h : s ≤ f) (e o : Bool) : s ≤ principalDay s f e o := by
  unfold principalDay; split <;> omega

/-! ## Extendable maturity structures (Art. 17) -/

/-- Art. 17(1)(a) to (f): the conditions of an extendable maturity structure. -/
structure Extension where
  /-- Art. 17(1)(a): objective triggers specified in national law. -/
  objectiveTriggers : Bool
  /-- Art. 17(1)(a): not at the issuer's discretion. -/
  notDiscretionary : Bool
  /-- Art. 17(1)(b): triggers in the contractual terms. -/
  triggersInTerms : Bool
  /-- Art. 17(1)(c)(i) to (iii): investor information on triggers, insolvency or resolution and
  the role of the authorities. -/
  investorInformation : Bool
  /-- Art. 17(1)(d): final maturity date determinable at all times. -/
  finalMaturityDeterminable : Bool
  /-- Art. 17(1)(e): ranking and maturity sequence preserved. -/
  rankingPreserved : Bool
  /-- Art. 17(1)(f): dual recourse and bankruptcy remoteness unchanged. -/
  structuralFeaturesUnchanged : Bool
  /-- Art. 3(17): the pre-determined extension period, in months. -/
  extensionMonths : Nat
  deriving Repr

/-- Art. 17(1): an extendable structure is permitted only where the Member State allows it and
all conditions are met. -/
def Extension.ok (memberStateAllows : Bool) (e : Extension) : Bool :=
  memberStateAllows && e.objectiveTriggers && e.notDiscretionary && e.triggersInTerms &&
  e.investorInformation && e.finalMaturityDeterminable && e.rankingPreserved &&
  e.structuralFeaturesUnchanged

/-- Art. 3(17), Art. 17(1)(d): the final maturity date. -/
def finalMaturity (scheduled : Date) (e : Extension) : Date := scheduled.addMonths e.extensionMonths

/-- Art. 3(17): the maturity is extended only if the trigger occurs. -/
def maturity (scheduled : Date) (e : Extension) (triggerOccurred : Bool) : Date :=
  if triggerOccurred then finalMaturity scheduled e else scheduled

/-- Art. 3(17), Art. 17(1)(d): an extension never brings the maturity forward. -/
theorem scheduled_le_maturity {s : Date} (hs : s.Valid) (e : Extension) (t : Bool) :
    s ≤ maturity s e t := by
  unfold maturity
  split
  · show s.toDays ≤ (s.addMonths e.extensionMonths).toDays
    exact Date.toDays_le_addMonths hs _
  · exact Nat.le_refl _

/-- Art. 17(1)(d): the maturity is at most the final maturity date. -/
theorem maturity_le_final {s : Date} (hs : s.Valid) (e : Extension) (t : Bool) :
    maturity s e t ≤ finalMaturity s e := by
  unfold maturity
  split
  · exact Nat.le_refl _
  · show s.toDays ≤ (s.addMonths e.extensionMonths).toDays
    exact Date.toDays_le_addMonths hs _

/-- Art. 17(1)(a): an extension at the issuer's discretion is never permitted. -/
theorem discretionary_not_ok (m : Bool) (e : Extension) (h : e.notDiscretionary = false) :
    e.ok m = false := by
  simp [Extension.ok, h]

/-! ## Permission (Art. 19) -/

/-- Art. 19(2)(a) to (d): the requirements for the permission of a programme. -/
structure PermissionRequirements where
  /-- Art. 19(2)(a): adequate programme of operations. -/
  programmeOfOperations : Bool
  /-- Art. 19(2)(b): policies, processes and methodologies for the loans in the pool. -/
  loanPolicies : Bool
  /-- Art. 19(2)(c): qualified dedicated management and staff. -/
  dedicatedStaff : Bool
  /-- Art. 19(2)(d): administrative set-up of the cover pool and its monitoring. -/
  administrativeSetUp : Bool
  deriving Repr

/-- Art. 19(2): all requirements are met. -/
def PermissionRequirements.ok (r : PermissionRequirements) : Bool :=
  r.programmeOfOperations && r.loanPolicies && r.dedicatedStaff && r.administrativeSetUp

/-! ## The programme as a whole -/

/-- Options and parameters of national law transposing the Directive (Arts. 6(3), 6(4), 13(3),
15(7), 16(4) to (6), 17). -/
structure NationalLaw where
  /-- Art. 6(3) third subparagraph: alternative certification where no public register exists. -/
  alternativeCertification : Bool := false
  /-- Art. 3(14): statutory overcollateralisation, basis points of the liabilities. -/
  statutoryOcBp : Nat := 0
  /-- Art. 15(7): the net interest derogation is allowed. -/
  netInterestOption : Bool := false
  /-- Art. 16(4): days of the horizon covered by an overlapping Union liquidity requirement
  (0 when the option is not used; only until the overlap is eliminated). -/
  overlapDays : Nat := 0
  /-- Art. 16(6): the match funding exemption is used. -/
  matchFundingExemption : Bool := false
  /-- Art. 17(1): extendable maturity structures are allowed. -/
  extendableAllowed : Bool := false
  deriving Repr

/-- Arts. 4 to 19: a covered bond programme at a given time. -/
structure Programme where
  /-- Art. 2: the issuer. -/
  issuer : Issuer
  /-- Art. 19(1): the programme has a permission. -/
  permission : Bool
  /-- Art. 5: the terms provide for automatic acceleration. -/
  autoAcceleration : Bool := false
  /-- Art. 6: the cover assets. -/
  assets : List CoverAsset
  /-- Art. 12: segregation. -/
  segregation : Segregation
  /-- Art. 11: derivative contracts in the pool. -/
  derivatives : List Derivative := []
  /-- Art. 15(4), (6): the cover. -/
  cover : Cover
  /-- Art. 15(3): the liabilities. -/
  liabilities : Liabilities
  /-- Art. 6(4): loans to public undertakings are the primary assets. -/
  publicUndertakingPrimary : Bool := false
  /-- Art. 15(7): future net interest available to balance a principal shortfall. -/
  netFutureInterest : Nat := 0
  /-- Art. 15(7)(a), (b) and close correspondence: the conditions are met. -/
  art15_7Conditions : Bool := false
  /-- Art. 16(2): the daily flows of the next 180 days. -/
  flows : List DayFlows
  /-- Art. 16(3): the liquid assets of the buffer. -/
  liquid : List LiquidHolding
  /-- Art. 16(6): the bonds are subject to match funding requirements. -/
  matchFunded : Bool := false
  /-- Art. 17: the extendable maturity structure, if any. -/
  extension : Option Extension := none
  deriving Repr

/-- Art. 3(14), Art. 6(4): the overcollateralisation required, the higher of the national
statutory level and 10 % for public undertaking programmes. -/
def requiredOcBp (n : NationalLaw) (p : Programme) : Nat :=
  max n.statutoryOcBp (if p.publicUndertakingPrimary then publicUndertakingOcBp else 0)

/-- Art. 15(2), (6), (7): coverage with the required overcollateralisation and the nominal
principle. -/
def Programme.coverageOk (n : NationalLaw) (p : Programme) : Bool :=
  meetsCoverage p.cover p.liabilities (requiredOcBp n p) &&
  nominalMet p.cover p.liabilities p.netFutureInterest
    (n.netInterestOption && p.art15_7Conditions)

/-- Art. 16(1) to (6): the liquidity buffer covers the requirement, where it applies. -/
def Programme.liquidityOk (n : NationalLaw) (p : Programme) : Bool :=
  !bufferRequired p.matchFunded n.matchFundingExemption ||
  decide (bufferRequirementAfterOverlap p.flows n.overlapDays ≤ bufferValue p.liquid)

/-- Art. 17: no extension, or an extension meeting the conditions. -/
def Programme.extensionOk (n : NationalLaw) (p : Programme) : Bool :=
  match p.extension with
  | none => true
  | some e => e.ok n.extendableAllowed

/-- Arts. 2, 5, 6, 11, 12, 15, 16, 17, 19: the programme meets the modelled requirements of the
national law transposing the Directive. -/
def Programme.compliant (n : NationalLaw) (p : Programme) : Bool :=
  inScope p.issuer && p.permission && bankruptcyRemote p.autoAcceleration &&
  p.assets.all (CoverAsset.eligible n.alternativeCertification) && p.segregation.ok &&
  p.derivatives.all Derivative.admissible && p.coverageOk n && p.liquidityOk n &&
  p.extensionOk n

/-- Art. 15(2): a compliant programme covers all its liabilities. -/
theorem compliant_covers {n : NationalLaw} {p : Programme} (h : p.compliant n = true) :
    p.liabilities.total ≤ p.cover.contributing := by
  simp only [Programme.compliant, Programme.coverageOk, Bool.and_eq_true] at h
  exact coverage_of_meetsCoverage h.1.1.2.1

/-- Art. 6(4): a compliant public undertaking programme has at least 10 % overcollateralisation. -/
theorem compliant_publicUndertaking_oc {n : NationalLaw} {p : Programme}
    (h : p.compliant n = true) (hp : p.publicUndertakingPrimary = true) :
    meetsCoverage p.cover p.liabilities publicUndertakingOcBp = true := by
  simp only [Programme.compliant, Programme.coverageOk, Bool.and_eq_true] at h
  apply meetsCoverage_anti _ h.1.1.2.1
  simp only [requiredOcBp, hp, ite_true]
  exact Nat.le_max_right _ _

/-- Art. 5: a compliant programme has no automatic acceleration. -/
theorem compliant_no_acceleration {n : NationalLaw} {p : Programme}
    (h : p.compliant n = true) : p.autoAcceleration = false := by
  simp only [Programme.compliant, Bool.and_eq_true] at h
  simpa [bankruptcyRemote] using h.1.1.1.1.1.1.2

/-- Art. 19(1): a programme without permission is never compliant. -/
theorem no_permission_not_compliant (n : NationalLaw) (p : Programme)
    (h : p.permission = false) : p.compliant n = false := by
  simp [Programme.compliant, h]

/-! ## Penalties and publication (Arts. 23 and 24) -/

/-- Art. 23(1)(a) to (p): the situations calling for penalties or measures. -/
inductive Breach where
  /-- Art. 23(1)(a): permission obtained by false statements. -/
  | falseStatements
  /-- Art. 23(1)(b): conditions of the permission no longer fulfilled. -/
  | conditionsNoLongerMet
  /-- Art. 23(1)(c): issue without permission (Art. 19). -/
  | noPermission
  /-- Art. 23(1)(d): Art. 4. -/
  | dualRecourse
  /-- Art. 23(1)(e): Art. 5. -/
  | bankruptcyRemoteness
  /-- Art. 23(1)(f): Art. 6. -/
  | eligibility
  /-- Art. 23(1)(g): Art. 7. -/
  | outsideUnion
  /-- Art. 23(1)(h): Art. 8. -/
  | intragroup
  /-- Art. 23(1)(i): Art. 9. -/
  | jointFunding
  /-- Art. 23(1)(j): Art. 10. -/
  | composition
  /-- Art. 23(1)(k): Art. 11. -/
  | derivatives
  /-- Art. 23(1)(l): Art. 12. -/
  | segregation
  /-- Art. 23(1)(m): Art. 14. -/
  | investorInformation
  /-- Art. 23(1)(n): Art. 16, repeated or persistent failure only. -/
  | liquidityBuffer
  /-- Art. 23(1)(o): Art. 17. -/
  | extendableMaturity
  /-- Art. 23(1)(p): Art. 21(2). -/
  | supervisoryReporting
  deriving DecidableEq, Repr

/-- Art. 23(1): the sixteen situations. -/
def Breach.all : List Breach :=
  [.falseStatements, .conditionsNoLongerMet, .noPermission, .dualRecourse,
   .bankruptcyRemoteness, .eligibility, .outsideUnion, .intragroup, .jointFunding, .composition,
   .derivatives, .segregation, .investorInformation, .liquidityBuffer, .extendableMaturity,
   .supervisoryReporting]

/-- Art. 23(1): there are sixteen situations, points (a) to (p). -/
theorem Breach.all_length : Breach.all.length = 16 := rfl

/-- Art. 23(1): administrative penalties or measures are required, unless the Member State relies
on criminal penalties (second subparagraph); a liquidity buffer breach only if repeated or
persistent (point (n)). -/
def penaltyRequired (b : Breach) (repeatedOrPersistent criminalOnly : Bool) : Bool :=
  !criminalOnly &&
  match b with
  | .liquidityBuffer => repeatedOrPersistent
  | _ => true

/-- Art. 23(1)(n): a single liquidity buffer shortfall does not require a penalty. -/
theorem single_buffer_shortfall : penaltyRequired .liquidityBuffer false false = false := rfl

/-- Art. 23(2)(a) to (d): the minimum penalties and measures. -/
inductive Measure where
  /-- Art. 23(2)(a): withdrawal of permission. -/
  | withdrawPermission
  /-- Art. 23(2)(b): public statement. -/
  | publicStatement
  /-- Art. 23(2)(c): cease and desist order. -/
  | ceaseAndDesist
  /-- Art. 23(2)(d): administrative pecuniary penalties. -/
  | pecuniaryPenalty
  deriving DecidableEq, Repr

/-- Art. 23(2): national law includes at least the four measures. -/
def measuresComplete (ms : List Measure) : Bool :=
  [Measure.withdrawPermission, .publicStatement, .ceaseAndDesist, .pecuniaryPenalty].all
    (fun m => ms.contains m)

/-- Art. 24(5)(a) to (c): publication on an anonymous basis. -/
def anonymousPublication (naturalPersonDisproportionate jeopardisesStabilityOrInvestigation
    disproportionateDamage : Bool) : Bool :=
  naturalPersonDisproportionate || jeopardisesStabilityOrInvestigation || disproportionateDamage

/-- Art. 24(8): the publication stays online for at least five years; personal data for no longer
than ten years. -/
def publicationPeriodOk (yearsOnline personalDataYears : Nat) : Bool :=
  decide (5 ≤ yearsOnline) && decide (personalDataYears ≤ 10)

/-! ## Labels (Arts. 26 and 27) -/

/-- Art. 27(1), (2): the two labels. -/
inductive Label where
  /-- Art. 27(1): "European Covered Bond". -/
  | european
  /-- Art. 27(2): "European Covered Bond (Premium)". -/
  | europeanPremium
  deriving DecidableEq, Repr

/-- Art. 27(1), (2): the label may be used; the premium label also requires CRR Art. 129 as
amended by Regulation (EU) 2019/2160. -/
def mayUseLabel (compliesDirective compliesCrr129 : Bool) : Label → Bool
  | .european => compliesDirective
  | .europeanPremium => compliesDirective && compliesCrr129

/-- Art. 27: a bond entitled to the premium label is entitled to the plain label. -/
theorem premium_implies_european (d c : Bool) (h : mayUseLabel d c .europeanPremium = true) :
    mayUseLabel d c .european = true := by
  cases d <;> cases c <;> simp_all [mayUseLabel]

/-- Art. 27(2): CRR Art. 129 compliance alone does not give the premium label. -/
theorem crr129_alone_not_premium : mayUseLabel false true .europeanPremium = false := rfl

/-- Art. 26(1)(c): the published list of bonds entitled to a label. -/
def labelList (bonds : List (String × Bool × Bool)) (l : Label) : List String :=
  (bonds.filter fun b => mayUseLabel b.2.1 b.2.2 l).map Prod.fst

/-! ## UCITS, BRRD and transitional measures (Arts. 28 to 30) -/

/-- Art. 28: the UCITS Art. 52(4) issuer limit (basis points): 5 %, raised by the Member State to
at most 25 % for bonds issued before 8 July 2022 compliant at issue, or covered bonds under
Art. 3(1). -/
def ucitsLimitBp (memberStateRaises issuedBefore2022Compliant isCoveredBond : Bool) : Nat :=
  if memberStateRaises && (issuedBefore2022Compliant || isCoveredBond) then 2500 else 500

/-- Art. 28: the raised limit never exceeds 25 %. -/
theorem ucitsLimit_le (a b c : Bool) : ucitsLimitBp a b c ≤ 2500 := by
  unfold ucitsLimitBp; split <;> decide

/-- Art. 29: a covered bond in the sense of BRRD Art. 2(1)(96): a covered bond under Art. 3(1),
or an instrument issued before 8 July 2022 meeting UCITS Art. 52(4) at issue. -/
def brrdCoveredBond (isArt3CoveredBond : Bool) (issueDate : Date) (ucits52_4AtIssue : Bool) :
    Bool :=
  isArt3CoveredBond || (decide (issueDate < applicationDate) && ucits52_4AtIssue)

/-- Art. 30(1): bonds issued before 8 July 2022 meeting UCITS Art. 52(4) at issue are
grandfathered until maturity. -/
def grandfathered (issueDate : Date) (ucits52_4AtIssue : Bool) : Bool :=
  decide (issueDate < applicationDate) && ucits52_4AtIssue

/-- Art. 30(1): the articles from which grandfathered bonds are exempt. -/
def exemptArticles : List Nat := [5, 6, 7, 8, 9, 10, 11, 12, 15, 16, 17, 19]

/-- Art. 30(1): article `art` applies to the bond. -/
def articleApplies (art : Nat) (isGrandfathered : Bool) : Bool :=
  !(isGrandfathered && exemptArticles.contains art)

/-- Art. 30(1): the investor information of Art. 14 and dual recourse of Art. 4 still apply to
grandfathered bonds. -/
theorem art4_art14_apply (g : Bool) : articleApplies 4 g = true ∧ articleApplies 14 g = true := by
  cases g <;> decide

/-- Art. 30(2): the end of the 24-month window for tap issues. -/
def tapWindowEnd : Date := applicationDate.addMonths 24

/-- Art. 30(2): the window ends on 8 July 2024. -/
theorem tapWindowEnd_eq : tapWindowEnd = ⟨2024, 7, 8⟩ := by decide

/-- Art. 30(2)(a): the bond matures before 8 July 2027. -/
def tapMaturityLimit : Date := ⟨2027, 7, 8⟩

/-- Art. 30(2)(c): total issue size at maturity at most EUR 6 000 000 000, in cents. -/
def tapSizeCap : Nat := 600000000000

/-- Art. 30(2): a tap issue of a bond whose ISIN was opened before 8 July 2022. -/
structure TapIssue where
  /-- Art. 30(2): opening of the ISIN. -/
  isinOpened : Date
  /-- Date of the tap issue. -/
  tapDate : Date
  /-- Art. 30(2)(a): maturity date. -/
  maturity : Date
  /-- Art. 30(2)(b): total size of the tap issues after 8 July 2022 (cents). -/
  tapsAfterCutoff : Nat
  /-- Art. 30(2)(b): size outstanding on 8 July 2022 (cents). -/
  outstandingAtCutoff : Nat
  /-- Art. 30(2)(c): total issue size at maturity (cents). -/
  totalAtMaturity : Nat
  /-- Art. 30(2)(d): the collateral is in the Member State applying the option. -/
  collateralInMemberState : Bool
  /-- Art. 30(2) with 30(1): the bond met UCITS Art. 52(4) at issue. -/
  ucits52_4AtIssue : Bool := true
  deriving Repr

/-- Art. 30(2)(a) to (d): the tap issue benefits from the grandfathering of Art. 30(1). -/
def tapGrandfathered (memberStateOption : Bool) (t : TapIssue) : Bool :=
  memberStateOption && decide (t.isinOpened < applicationDate) &&
  decide (t.tapDate ≤ tapWindowEnd) && decide (t.maturity < tapMaturityLimit) &&
  decide (t.tapsAfterCutoff ≤ 2 * t.outstandingAtCutoff) &&
  decide (t.totalAtMaturity ≤ tapSizeCap) && t.collateralInMemberState && t.ucits52_4AtIssue

/-- Art. 30(2)(c): a tap issue taking the bond above EUR 6 billion is not grandfathered. -/
theorem tap_size_cap (m : Bool) (t : TapIssue) (h : tapSizeCap < t.totalAtMaturity) :
    tapGrandfathered m t = false := by
  have : decide (t.totalAtMaturity ≤ tapSizeCap) = false := decide_eq_false (by omega)
  simp [tapGrandfathered, this]

end EuLaw.Banking.CoveredBonds
