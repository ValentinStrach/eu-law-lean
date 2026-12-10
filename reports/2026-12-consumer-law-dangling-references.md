# Dangling references in EU consumer law: a manual check of 6 machine findings

Date: 10 December 2026. Status of the law and of the CELLAR metadata as of that date.

## Summary

The cross-reference checker in this repository (`EuLawLean/CrossRef/`, `tools/crossref/`) reads the
citation graph of 14 EU consumer-law acts from the Publications Office and reports every reference
from an act in force to an act that is no longer in force. Of the 35 such references, 29 are
redirected by a correspondence clause ("references to the repealed Directive shall be construed as
references to this Directive") or are spent amending provisions. The remaining **6** have no such
clause on the repeal chain. We checked each of them by hand against the published texts.

| Class | Meaning | Count |
|---|---|---|
| A | Stale reference in an operative provision currently in force, no correspondence rule | **0** |
| B | Stale reference only in a recital, in a spent provision, or in an operative provision already replaced by an amendment in force | **5** |
| C | False positive: the cited act is in fact in force, or the reference is otherwise sound | **1** |

No finding is a genuine stale reference in the operative text now in force. The most interesting
case is the **European Online Dispute Resolution (ODR) platform**. Regulation (EU) No 524/2013 was
repealed with effect from 20 July 2025 by Regulation (EU) 2024/3228, and the platform was shut
down. Two operative provisions still referred to it: Art. 7(2)(g) of the Package Travel Directive
(EU) 2015/2302 (information to travellers on "the online dispute resolution platform pursuant to
Regulation (EU) No 524/2013") and Art. 5(b) of the Omnibus Directive (EU) 2019/2161 (complaints
"through the online dispute resolution platform established under Regulation (EU) No 524/2013").
Recital 8 of 2024/3228 acknowledged this and announced "a separate legal act". That act,
Directive (EU) 2025/2647, replaced both points (Arts. 2 and 3) and entered into force on
19 January 2026. The EU texts were therefore stale for six months (20 July 2025 to 18 January 2026).
Member States have to apply the transposing measures only from 20 September 2028 (Art. 5(1) of
2025/2647), so national rules transposing the old Art. 7(2)(g) may still mention the defunct
platform until then.

A related case is invisible to the checker: point 44 of Annex I to the Representative Actions
Directive (EU) 2020/1828 lists Regulation 524/2013. CELLAR records no citation edges for that annex
(see "Metadata issues"). The point was deleted by Art. 4 of 2025/2647, in force on the same date.

## Method

Same method as the [digital-law report](2026-12-digital-law-dangling-references.md#method): data
from the CELLAR SPARQL endpoint and CELLAR content negotiation, generated Lean dataset
(`EuLawLean/CrossRef/Data/Consumer.lean`), checker and soundness theorems in
`EuLawLean/CrossRef/Basic.lean`, consistency checks at build time in
`EuLawLean/CrossRef/Report/Consumer.lean`, and manual check of every uncovered finding.

**Source acts (14).** Consumer Rights Directive 2011/83/EU, Digital Content Directive (EU)
2019/770, Sale of Goods Directive (EU) 2019/771, Unfair Commercial Practices Directive 2005/29/EC,
Unfair Contract Terms Directive 93/13/EEC, Price Indication Directive 98/6/EC, Consumer Credit
Directive (EU) 2023/2225, Product Liability Directive (EU) 2024/2853, Omnibus Directive (EU)
2019/2161, CPC Regulation (EU) 2017/2394, Representative Actions Directive (EU) 2020/1828, Package
Travel Directive (EU) 2015/2302, the repealed Distance Marketing of Financial Services Directive
2002/65/EC, and Directive (EU) 2023/2673 which repealed it (from 19 June 2026) and moved its rules
into 2011/83/EU. The crawl reaches 123 acts and 197 edges; 19 correspondence clauses were found.

**Metadata corrections.** The reviewed overrides of `tools/crossref/overrides.json` apply to every
domain. Two of them matter here: Directive 2008/48/EC (repealed by 2023/2225 from 20 November 2026)
and Directive 85/374/EEC (repealed by 2024/2853 from 9 December 2026) are treated as no longer in
force although CELLAR still flags them in force. The reference of 2011/83/EU to 2008/48/EC is
therefore found, and classified as covered by Art. 47 of 2023/2225.

**Clause pattern.** The pattern now also recognises the wording "Any reference to the repealed
Directive shall be construed as a reference to this Directive" (Art. 114 of the Payment Services
Directive (EU) 2015/2366). Without it, the reference of recital 54 of 2011/83/EU to Directive
2007/64/EC would have been reported as uncovered. The change does not alter the digital-law results.

**Manual check.** For each finding we located the citation in the English text of the citing act
(CELLAR), checked the latest consolidated version and the EUR-Lex notice of the citing act for
amendments, established the status of the cited act, and looked for a correspondence rule.

## The 6 findings

Links go to EUR-Lex.

| # | Citing act and provision | Cited act | Real status of the cited act | Class |
|---|---|---|---|---|
| 1 | [Dir. 93/13/EEC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31993L0013) (unfair terms), eighth recital (footnote 4) | Council Resolution of 19 May 1981 on a second consumer protection and information programme (OJ C 133, 3.6.1981) | Policy programme for 1981 to 1986 (CELLAR end of validity 31 Dec 1986), not repealed and not replaced by any act. The recital records that the two programmes "underlined the importance" of protection against unfair terms: a historical statement. | B |
| 2 | [Dir. 98/6/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31998L0006) (price indication), recital 3 | Same Resolution of 19 May 1981 | As above. The recital cites the 1975 and 1981 programmes as the origin of the common principles on price indication. | B |
| 3 | [Dir. 2005/29/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32005L0029) (unfair commercial practices), recital 25 | Charter of Fundamental Rights, 2000 version (OJ C 364) | Recital names "the Charter of Fundamental Rights of the European Union" without an OJ reference and reads naturally as the Charter that has Treaty value under Art. 6(1) TEU. CELLAR models the 2000 proclamation as repealed by 12007P/TXT without clause. Same case as finding 4 of the digital report. | C |
| 4 | [Dir. 2011/83/EU](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32011L0083) (consumer rights), recital 67 | Interinstitutional Agreement on better law-making of 16 December 2003 (OJ C 321, 31.12.2003) | Replaced by the [Interinstitutional Agreement of 13 April 2016](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32016Q0512(01)) on Better Law-Making, whose final provisions state that it "replaces" the 2003 agreement; no correspondence clause. The recital ("point 34", correlation tables) was accurate when the Directive was adopted in 2011. | B |
| 5 | [Dir. (EU) 2015/2302](https://eur-lex.europa.eu/legal-content/EN/ALL/?uri=CELEX:32015L2302) (package travel), **Art. 7(2)(g)** | [Reg. (EU) No 524/2013](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32013R0524) (consumer ODR) | Repealed with effect from 20 July 2025 by [Reg. (EU) 2024/3228](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R3228) Art. 1, platform discontinued (Art. 2), no correspondence clause (none is possible). Art. 7(2)(g) was replaced by Art. 2 of [Dir. (EU) 2025/2647](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32025L2647), in force 19 January 2026 (EUR-Lex notice: "Replacement article 7 paragraph 2 point (g)" from 19/01/2026), and replaced again by [Dir. (EU) 2026/1024](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32026L1024) (package travel revision, from 28/05/2026 per the notice). National application of the new wordings: 20 September 2028 and 29 March 2029. Stale in the EU text from 20 July 2025 to 18 January 2026. | B |
| 6 | [Dir. (EU) 2019/2161](https://eur-lex.europa.eu/legal-content/EN/ALL/?uri=CELEX:32019L2161) (Omnibus), **Art. 5(b)** and recital 25 | Reg. (EU) No 524/2013 | As above. Art. 5(b) (an obligation of the Commission concerning the online entry point of the single digital gateway) was replaced by Art. 3 of Dir. (EU) 2025/2647, from 19 January 2026 per the EUR-Lex notice; the new point (b) refers only to the European Consumer Centres Network. Recital 25 (definition of online marketplace "in a similar manner as in" 524/2013) is unchanged, as recitals are never amended. | B |

### Notes on the ODR cases

Regulation 2024/3228 deleted the reference to the ODR platform from the annex of the CPC
Regulation 2017/2394 and from Annex III of the single digital gateway Regulation 2018/1724, both
on its entry into force in January 2025, but it could not amend the three directives in the same act: recital 8 states
that 2015/2302, 2019/2161 and 2020/1828 "also contain references to Regulation (EU) No 524/2013" and
that "it is intended that those Directives be amended by a separate legal act". Directive 2025/2647
(16 December 2025, OJ 30 December 2025) did so. The checker still flags these references because
CELLAR citation edges reflect the acts as adopted (see Limitations of the digital report).

Two points of the timeline deserve care:

- **EU text versus national law.** The amended wording has been part of the Directives since
  19 January 2026, but Member States must apply their transposing measures only from 20 September
  2028. Until then, national law transposing Art. 7(2)(g) of the Package Travel Directive may still
  require organisers to inform travellers about a platform that no longer exists. The original point
  reads "where applicable", so the information duty about the platform has in practice no object.
- **Consolidated versions.** EUR-Lex publishes the consolidated texts that include these amendments
  under the dates 20 September 2028 (2019/2161) and 29 March 2029 (2015/2302, which also includes
  the package travel revision 2026/1024), while the notices date the replacements to 19 January
  2026. A reader of the consolidated version marked as current will still see the ODR wording.

## Metadata issues found in CELLAR

1. **Stale in-force flags after scheduled repeals** (already known from the digital report):
   Directive 2008/48/EC and Directive 85/374/EEC are still flagged in force after their repeal on
   20 November and 9 December 2026. Corrected by overrides.
2. **"Implicit repeals" of acts that merely amended a repealed act.** CELLAR records Regulation
   2017/2394 as implicitly repealing Directive 2015/2302, Directive 2013/11/EU and Regulation
   524/2013, and Directive 2023/2673 as implicitly repealing Directive 2005/29/EC and the Payment
   Services Directive 2015/2366 (with an end-of-validity date of 18 June 2026 next to 31 December
   9999). Similarly 2023/2225 "implicitly repeals" the alignment Regulation 2019/1243, which amended Art. 19 of 2008/48/EC among many other acts. In each case the
   "repealed" act had amended the act that was actually repealed (2006/2004, 2002/65/EC or
   2008/48/EC), and only that amending provision lapsed; the EUR-Lex notice of 2015/2302 shows this
   as "Partial repeal, article 27 point 1". The in-force flags of these acts are correct, so the
   checker is not affected, but a tool that reads the repeal relation without its subdivision would
   be.
3. **No citation edges for annexes.** CELLAR records only 5 outgoing citations for the
   Representative Actions Directive 2020/1828, whose Annex I lists 66 acts, several of them since
   repealed (e.g. Directive 1999/44/EC, Regulation 1371/2007, Regulation 524/2013). References made
   in annexes are therefore invisible to the checker (a false negative; see point 44 above).
4. **Consolidation dates and notice dates disagree** for Directive 2025/2647 (see the notes above).

## Limitations

The limitations of the [digital-law report](2026-12-digital-law-dangling-references.md#limitations)
apply. In addition: references in annexes are largely missing from CELLAR (item 3 above), and the
findings only cover references from the 14 source acts, not from the many sectoral acts listed in
Annex I to 2020/1828.

## How to reproduce

```bash
lake build                                       # builds the checker, the data and the proofs
tools/crossref/report.sh consumer                # prints the 35 findings (6 not covered)
python3 -I tools/crossref/fetch.py consumer      # regenerates Data/Consumer.lean from the cache
```

Cache date of the data behind this report: 10 December 2026.
