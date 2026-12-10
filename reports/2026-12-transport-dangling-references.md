# Dangling references in EU passenger rights law: a manual check of 3 machine findings

Date: 10 December 2026. Status of the law and of the CELLAR metadata as of that date.

## Summary

The cross-reference checker in this repository (`EuLawLean/CrossRef/`, `tools/crossref/`) reads the
citation graph of 9 EU acts on passenger rights and carrier liability from the Publications Office
and reports every reference from an act in force to an act that is no longer in force. Of the 20
such references, 17 are redirected by a correspondence clause or are spent amending provisions.
The remaining **3** have no such clause on the repeal chain. We checked each of them by hand against
the published texts.

| Class | Meaning | Count |
|---|---|---|
| A | Stale reference in an operative provision currently in force, no correspondence rule | **0** |
| B | Stale reference only in a recital, in a spent provision, or in an operative provision already replaced by an amendment in force | **1** |
| C | False positive: the cited act is in fact in force, or the reference is otherwise sound | **2** |

No finding is a genuine stale reference. Two observations are still worth noting:

- **Regulation (EC) No 785/2004** (insurance requirements for air carriers), Art. 9(2), still
  reads "Articles 5 and 7 of Decision 1999/468/EC shall apply" in its latest consolidated version
  (30 July 2020), fifteen years after that comitology Decision was repealed by Regulation (EU)
  No 182/2011. The reference is legally sound because Art. 13(1)(c) and (e) of Regulation 182/2011
  convert it into the examination procedure and the scrutiny rules of the new regime, but the text
  was never aligned (Regulation (EU) 2019/1243 deleted Art. 9(3), on the regulatory procedure with
  scrutiny, and left Art. 9(2) as it was).
- **Regulation (EU) No 1177/2010** (sea and inland waterway passengers), recital 3, cites Council
  Regulation (EEC) No 4056/86 on maritime competition rules as an act the Regulation does not
  affect. That Regulation had been repealed by Regulation (EC) No 1419/2006, with its last
  transitional provisions ending on 18 October 2008, two years before 1177/2010 was adopted on
  24 November 2010.

## Method

Same method as the [digital-law report](2026-12-digital-law-dangling-references.md#method): data
from the CELLAR SPARQL endpoint and CELLAR content negotiation, generated Lean dataset
(`EuLawLean/CrossRef/Data/Transport.lean`), checker and soundness theorems in
`EuLawLean/CrossRef/Basic.lean`, consistency checks at build time in
`EuLawLean/CrossRef/Report/Transport.lean`, reviewed metadata corrections in
`tools/crossref/overrides.json` (none of which affects this domain), and manual check of every
uncovered finding.

**Source acts (9).** Air passenger rights Regulation (EC) No 261/2004 and its amending Regulation
(EU) 2026/2202; rail passenger rights Regulation (EU) 2021/782 (recast) and the Regulation (EC)
No 1371/2007 it repealed; Regulation (EU) No 1177/2010 (sea and inland waterway); Regulation (EU)
No 181/2011 (bus and coach); Regulation (EC) No 1107/2006 (air passengers with reduced mobility);
Council Regulation (EC) No 2027/97 (air carrier liability in the event of accidents); Regulation
(EC) No 785/2004 (insurance requirements for air carriers). The crawl reaches 61 acts and 66 edges;
8 correspondence clauses were found.

## The 3 findings

Links go to EUR-Lex.

| # | Citing act and provision | Cited act | Real status of the cited act | Class |
|---|---|---|---|---|
| 1 | [Reg. (EC) No 785/2004](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32004R0785) (air carrier insurance), Art. 9(2) (unchanged in [cons. 30.7.2020](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02004R0785-20200730)) and recital 21 | [Dec. 1999/468/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31999D0468) (comitology) | Repealed from 1 March 2011 by [Reg. (EU) No 182/2011](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32011R0182) Art. 12, which has no "shall be construed" clause; but Art. 13(1) provides that where an existing basic act "makes reference to Article 5 of Decision 1999/468/EC, the examination procedure referred to in Article 5 of this Regulation shall apply" (point (c)) and that references to Arts. 7 and 8 become references to Arts. 10 and 11 (point (e)). A horizontal correspondence rule that the text pattern does not detect. | C |
| 2 | [Reg. (EC) No 1107/2006](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32006R1107) (reduced mobility), recital 20 | Charter of Fundamental Rights, 2000 version (OJ C 364) | Recital names "the Charter of Fundamental Rights of the European Union" without an OJ reference and reads naturally as the Charter that has Treaty value under Art. 6(1) TEU. Same case as finding 4 of the digital report. | C |
| 3 | [Reg. (EU) No 1177/2010](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32010R1177) (sea and inland waterway), recital 3 | [Reg. (EEC) No 4056/86](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31986R4056) (competition rules for maritime transport) | Repealed by [Reg. (EC) No 1419/2006](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32006R1419) Art. 1 (in force 18 October 2006), with the liner-conference provisions kept for a transitional period of two years from 18 October 2006; no correspondence clause (the procedural rules had moved to Reg. (EC) No 1/2003). The recital says the notion of "Union carrier" is "without affecting" 4056/86 and Reg. (EEC) No 3577/92 (maritime cabotage, still in force). Stale when adopted, harmless in a recital. | B |

## Covered references

Most of the 17 covered references are to acts with well-drafted repeal clauses: Directive
90/314/EEC on package travel (Art. 29 of Directive (EU) 2015/2302), Regulations (EEC) No 2407/92
and 2408/92 on air carrier licensing and market access (Art. 27 of Regulation (EC) No 1008/2008),
Directive 95/46/EC (Art. 94(2) GDPR), Regulation (EC) No 1371/2007 (Art. 40 of Regulation (EU)
2021/782), and two spent amendments of the CPC Regulation (EC) No 2006/2004.

## Metadata issues found in CELLAR

None specific to this domain. The flags of all cited acts were consistent with the published texts.
The rail Regulation 1371/2007 is correctly flagged not in force since its repeal on 7 June 2023.

## Limitations

The limitations of the [digital-law report](2026-12-digital-law-dangling-references.md#limitations)
apply. CELLAR records few citation edges for these acts (66 for 9 acts), and none for references
introduced by later amendments (e.g. the 2026/2202 amendment of 261/2004 as consolidated), so the
check is only as complete as that graph. Horizontal correspondence rules such as Art. 13 of
Regulation 182/2011 are not recognised automatically.

## How to reproduce

```bash
lake build                                        # builds the checker, the data and the proofs
tools/crossref/report.sh transport                # prints the 20 findings (3 not covered)
python3 -I tools/crossref/fetch.py transport      # regenerates Data/Transport.lean from the cache
```

Cache date of the data behind this report: 10 December 2026.
