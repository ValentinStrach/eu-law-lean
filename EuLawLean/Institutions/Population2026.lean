import EuLawLean.Institutions.Voting

/-!
# Population figures for qualified majority voting in the Council

Annex III to the Council's Rules of Procedure (Council Decision 2009/937/EU) gives the population
figures used to check the 65 % population condition (recital 2 of the amending decisions). Under
Art. 11(6) of the Rules of Procedure the Council replaces them with effect from 1 January each
year, using the data available to Eurostat on 30 September of the preceding year.

* Figures applicable in 2026: Council Decision (EU, Euratom) 2025/2427 of 17 November 2025
  amending the Council's Rules of Procedure (OJ L, 2025/2427, 27.11.2025, CELEX 32025D2427),
  applicable from 1 January 2026 (Art. 2); consolidated Rules of Procedure 02009D0937-20260101.
  Total EU-27: 452 162 974; "Threshold (65 %)": 293 905 933.
* Figures applicable from 1 January 2027: Council Decision (EU, Euratom) 2026/2607 of
  23 November 2026 (OJ L, 2026/2607, 24.11.2026, CELEX 32026D2607). Total: 453 849 003;
  threshold: 295 001 852.

Both texts were retrieved from CELLAR on 10 December 2026. The brief's "Council Decision (EU)
2025/xxxx" is Decision (EU, Euratom) 2025/2427.

Rounding of the published threshold: 65 % of 452 162 974 is 293 905 933.1, so the Treaty test
"at least 65 %" needs 293 905 934; the Annex prints 293 905 933 (rounded to the nearest unit).
For 2027, 65 % of 453 849 003 is 295 001 851.95 and the Annex prints 295 001 852, which is also
the exact minimum. This model applies the Treaty test exactly (`100 * yes ≥ 65 * total`).

The indicative percentages of the Annex are not encoded; they follow from the figures.
-/

namespace EuLaw.Institutions

/-- The 27 Member States, in the order of Annex III (decreasing population in 2026). -/
inductive MemberState where
  | germany | france | italy | spain | poland | romania | netherlands | belgium | czechia
  | portugal | sweden | greece | hungary | austria | bulgaria | denmark | finland | slovakia
  | ireland | croatia | lithuania | slovenia | latvia | estonia | cyprus | luxembourg | malta
  deriving DecidableEq, Repr

open MemberState

/-- All Member States, in the order of Annex III for 2026. -/
def allStates : List MemberState :=
  [germany, france, italy, spain, poland, romania, netherlands, belgium, czechia, portugal,
   sweden, greece, hungary, austria, bulgaria, denmark, finland, slovakia, ireland, croatia,
   lithuania, slovenia, latvia, estonia, cyprus, luxembourg, malta]

/-- Population figures applicable from 1 January 2026, Decision (EU, Euratom) 2025/2427. -/
def population2026 : MemberState → Nat
  | germany => 83502300
  | france => 68635943
  | italy => 59635202
  | spain => 49093546
  | poland => 37475594
  | romania => 19036031
  | netherlands => 18191086
  | belgium => 11900123
  | czechia => 10921096
  | portugal => 10749635
  | sweden => 10583000
  | greece => 10409547
  | hungary => 9539502
  | austria => 9180000
  | bulgaria => 6437360
  | denmark => 5985790
  | finland => 5626971
  | slovakia => 5456246
  | ireland => 5440278
  | croatia => 3874350
  | lithuania => 2890664
  | slovenia => 2130850
  | latvia => 1860565
  | estonia => 1369995
  | cyprus => 982966
  | luxembourg => 680084
  | malta => 574250

/-- Population figures applicable from 1 January 2027, Decision (EU, Euratom) 2026/2607 (in that
Annex Portugal now precedes Czechia and Ireland precedes Slovakia). -/
def population2027 : MemberState → Nat
  | germany => 83415684
  | france => 69112309
  | italy => 59762989
  | spain => 49596376
  | poland => 37289701
  | romania => 19041322
  | netherlands => 18277969
  | belgium => 11955308
  | portugal => 11424031
  | czechia => 10931023
  | sweden => 10586000
  | greece => 10366586
  | hungary => 9488428
  | austria => 9197500
  | bulgaria => 6423207
  | denmark => 6016030
  | finland => 5632881
  | ireland => 5511056
  | slovakia => 5441257
  | croatia => 3876002
  | lithuania => 2887592
  | slovenia => 2135107
  | latvia => 1845096
  | estonia => 1360745
  | cyprus => 997361
  | luxembourg => 689189
  | malta => 588254

/-- The ballot of the participating Member States `ms`, with population figures `pop` and votes
`v`. -/
def ballotOf (pop : MemberState → Nat) (ms : List MemberState) (v : MemberState → Vote) : Ballot :=
  ms.map fun s => (pop s, v s)

/-- The ballot of the full Council with the 2026 figures. -/
def ballot2026 (v : MemberState → Vote) : Ballot := ballotOf population2026 allStates v

/-- The ballot of the full Council with the 2027 figures. -/
def ballot2027 (v : MemberState → Vote) : Ballot := ballotOf population2027 allStates v

/-- Votes: the listed States vote against, all others in favour. -/
def againstOnly (l : List MemberState) (s : MemberState) : Vote :=
  if s ∈ l then .against else .inFavour

/-- Union population with the figures `pop`. -/
def unionPop (pop : MemberState → Nat) : Nat := (allStates.map pop).foldl (· + ·) 0

/-- Population of a group of Member States. -/
def groupPop (pop : MemberState → Nat) (l : List MemberState) : Nat := (l.map pop).foldl (· + ·) 0

-- Totals as printed in the Annexes.
#guard allStates.length = 27
#guard unionPop population2026 = 452162974
#guard unionPop population2027 = 453849003
-- 2026: the printed threshold 293 905 933 is just below 65 %; the exact minimum is 293 905 934.
#guard 100 * 293905933 < 65 * unionPop population2026
#guard 100 * 293905934 ≥ 65 * unionPop population2026
-- 2027: the printed threshold 295 001 852 is the exact minimum.
#guard 100 * 295001851 < 65 * unionPop population2027
#guard 100 * 295001852 ≥ 65 * unionPop population2027

end EuLaw.Institutions
