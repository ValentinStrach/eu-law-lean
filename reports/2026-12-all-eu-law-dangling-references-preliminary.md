# Dangling references in all EU legislation in force: a preliminary bulk check

**Preliminary.** Date: 10 December 2026. Status of the law and of the CELLAR metadata as of that
date. This report extends the per-domain checks ([digital](2026-12-digital-law-dangling-references.md),
[consumer](2026-12-consumer-law-dangling-references.md),
[transport](2026-12-transport-dangling-references.md),
[agriculture](2026-12-agriculture-dangling-references.md)) to every regulation, directive and
decision that CELLAR flags in force. The pipeline is automatic up to the last step; only a
stratified sample of 33 of its output was checked by hand. Only the nine hand-verified class A
cases listed below may be stated as errors. Every other count is a machine count or an estimate.

**Update of 11 December 2026.** A recheck by mischasigtermans ([issue #185](https://github.com/ValentinStrach/eu-law-lean/issues/185), data at checkablelaw/vlrs, `runs/eu`, CC0) found 60 references marked `replacedWithoutClause` whose repealing act does contain a correspondence clause, worded in ways the clause pattern misses or in acts the fetch cap had left unread. The clauses were read one by one in the repealing acts: 29 are now in `tools/crossref/clauses.json`, which `all.py` reads with the clauses it finds itself. Left out are Art. 4 of Directive 2004/41/EC ("as the context demands", 10 rows), Art. 13 of Regulation 182/2011 (comitology, already set aside by the horizontal rule, 4 rows) and Art. 36 of Directive 96/23/EC for Directive 71/118/EEC (1 row). 49 of the 60 rows are now covered. The rerun also fetched every repealing act on the candidate chains (none left unread under the cap, 32 texts unavailable) and drops the successor of 9 acts that CELLAR records on a repeal cycle (for example 1922/2001 and 2579/2001, each recorded as repealing the other), so the counts moved: 12 014 references covered by clauses (was 11 415), 9 362 candidates after triage (was 9 165), 1 337 located in operative text (was 486; more citing acts were read to place the citation), all held by the generated `Data/All.lean`. The summary, sample and estimates below are those of the 10 December run and were not redone.

## Summary

| Stage | Count |
|---|---|
| Acts in scope: CELEX sector 3, types R, L, D, flagged in force | 35 106 |
| References from them to sector 3 acts no longer in force (dangling) | 27 820 |
| ... spent amending provisions (CELLAR `amends` edges) | 2 595 |
| ... repeal chain ends at the citing act | 97 |
| ... covered by correspondence clauses on the whole repeal chain | 11 415 |
| **Not covered (checker output)** | **13 713** |
| Automatic triage: citing act is an amending, repealing, derogating or extending act | 2 184 |
| Automatic triage: cited act is not a regulation, directive or decision | 886 |
| Automatic triage: clause check incomplete (repealer text not fetched or unavailable) | 940 |
| Automatic triage: covered by a horizontal rule (comitology, Regulation 182/2011) | 279 |
| Automatic triage: citing act partly repealed (CELLAR records an explicit repeal of it) | 255 |
| Automatic triage: act with a reviewed override in `overrides.json` | 4 |
| **Candidates after triage** | **9 165** (from 5 095 citing acts) |
| Citation located in the citing act (533 citing acts read, about 10 %) | 1 050 |
| ... in operative text (enacting terms or annexes) | **486** |
| ... only in citations, recitals or footnotes | 489 |
| ... number not found in the text | 65 |
| ... text without a recognisable enacting formula | 10 |
| Operative candidates checked by hand (stratified random sample) | 33 |
| ... class A: stale reference in an operative provision in force, no correspondence rule | **9** |
| ... class B: recital, spent or already amended provision, obsolete citing act | 14 |
| ... class C: false positive or sound (deliberate) reference | 10 |

**Estimated precision of the pipeline.** Weighted by stratum, about **34 %** of the operative
candidates are class A (95 % interval roughly 15 % to 52 %; unweighted 9 of 33, 27 %). About
**78 %** are genuine stale references of some kind (class A or B), and about 22 % are false
positives or deliberate references to repealed acts (class C). The automatic pipeline is
therefore a good *finder* of stale text, but a poor *judge* of whether a stale reference
matters: most stale references sit in provisions that are spent, already rewritten by an
amendment, or in acts that are obsolete although still flagged in force.

**Order of magnitude.** Extrapolating the share of operative locations (46 % of the located
candidates) and the class A share to all 9 165 candidates suggests that EU law in force contains
somewhere around a thousand stale references in operative provisions (order of magnitude only:
the located candidates come from a random sample of citing acts, not of references, and the
interval of the precision estimate is wide). This figure must not be quoted as a finding.

### Hand-verified class A cases

Each was checked against the latest consolidated text listed by CELLAR (or the original act when
it was never amended) and the text of every act on the repeal chain. They are the only results
of this report that may be stated publicly as errors.

1. **Regulation (EU) No 229/2013** (smaller Aegean islands), **Art. 15(2)(d) and Art. 22(1)**:
   the support programme must list "the aid constituting direct payments in accordance with
   Article 2(d)" of Council Regulation (EC) No 73/2009, and the Commission is assisted by "the
   Management Committee for Direct Payments established under Article 141 of Regulation (EC)
   No 73/2009". 73/2009 was repealed by Regulation (EU) No 1307/2013 (with a correspondence
   clause), itself repealed from 1 January 2023 by Art. 154(2) of Regulation (EU) 2021/2115,
   without one (Art. 154(3) only concerns references made in 2021/2115 itself). The Regulation
   has never been amended (EUR-Lex notice, checked 10 December 2026; the 2018 proposal
   COM(2018) 394 that would have amended it was adopted as Regulation (EU) 2021/2117 without
   that amendment). Sources: [32013R0229](https://eur-lex.europa.eu/legal-content/EN/ALL/?uri=CELEX:32013R0229),
   [32021R2115](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32021R2115).
2. **European Labour Authority Regulation (EU) 2019/1149, Arts. 24(1), 25(9) and 29** tie the
   programming document, building projects and financial rules of the Authority to Commission
   Delegated Regulation (EU) No 1271/2013, which Delegated Regulation (EU) 2019/715 had repealed
   with effect from 1 January 2019, before 2019/1149 was adopted (20 June 2019). 2019/715 has no
   correspondence clause. Never amended (EUR-Lex notice). Same defect as the Cybersecurity Act
   case of the digital report. Sources:
   [32019R1149](https://eur-lex.europa.eu/legal-content/EN/ALL/?uri=CELEX:32019R1149),
   [32019R0715](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32019R0715).
3. **Commission Regulation (EU) No 142/2011** (animal by-products), **Art. 25(2)(e)(i) and
   Annexes XIV and XV**: third countries "listed in Part 1 of Annex II to Regulation (EU)
   No 206/2010". 206/2010 was repealed by Delegated Regulation (EU) 2020/692 (from 21 April 2021),
   which has no correspondence clause (the lists are now in Implementing Regulation (EU)
   2021/404). Still so in the consolidated version of 29 October 2025. Sources:
   [02011R0142-20251029](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02011R0142-20251029),
   [32020R0692](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32020R0692).
4. **Directive 2002/32/EC** (undesirable substances in animal feed), **Art. 1**: applies without
   prejudice to Directives 76/895/EEC, 86/362/EEC, 86/363/EEC and 90/642/EEC on pesticide
   residues, all repealed by Regulation (EC) No 396/2005 without a correspondence
   clause. Still so in the consolidated version of 28 November 2019. Sources:
   [02002L0032-20191128](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02002L0032-20191128),
   [32005R0396](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32005R0396).
5. **Council Directive 98/24/EC** (chemical agents at work), **Art. 1(5)**: applies without
   prejudice to Directives 94/55/EC (road) and 96/49/EC (rail) on the transport of dangerous
   goods, both repealed from 30 June 2009 by Directive 2008/68/EC, which has no
   correspondence clause. Still so in the consolidated version of 8 April 2024. Sources:
   [01998L0024-20240408](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:01998L0024-20240408),
   [32008L0068](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32008L0068).
6. **Council Regulation (EC) No 2100/94** (Community plant variety rights), **Art. 14(3), fourth
   indent**: "small farmers" are defined, for the species "to which Council Regulation (EEC)
   No 1765/92 ... applies", by reference to that arable crops support system. 1765/92 was
   repealed by Regulation (EC) No 1251/1999 without a correspondence clause; the arable crops
   regime has since disappeared from the CAP. Still so in the consolidated version of 31 January
   2008, the latest. Sources:
   [01994R2100-20080131](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:01994R2100-20080131),
   [31999R1251](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31999R1251).
7. **Commission Implementing Regulation (EU) No 409/2013** (SESAR common projects), **Art. 14(1)
   and (2)**: incentives and "other revenue" under Commission Regulation (EC) No 1794/2006
   (air navigation charging scheme), repealed from 1 January 2015 by Implementing Regulation (EU)
   No 391/2013, itself repealed by Implementing Regulation (EU) 2019/317; neither has a
   correspondence clause. Still so in the consolidated version of 22 February 2021, after the
   amendment by Implementing Regulation (EU) 2021/116. Sources:
   [02013R0409-20210222](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02013R0409-20210222),
   [32013R0391](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32013R0391).
8. **Commission Regulation (EU) No 578/2010** (export refunds for non-Annex I goods), **Art. 21(2)
   and Annex II**: refunds for cereals used for spirit drinks "referred to in Article 2 of
   Regulation (EC) No 1670/2006", repealed by Delegated Regulation (EU) 2023/2835 without a
   correspondence clause. EUR-Lex flags 578/2010 in force (consolidated version of 15 July 2013),
   although its basic act, Council Regulation (EC) No 1216/2009, was repealed by Regulation (EU)
   No 510/2014. The weakest case: the provision belongs to a dormant regime. Sources:
   [32010R0578](https://eur-lex.europa.eu/legal-content/EN/ALL/?uri=CELEX:32010R0578),
   [32023R2835](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32023R2835).
9. **CAP Strategic Plans Regulation (EU) 2021/2115, Art. 3, point (14)**, to the expired block
   exemption Regulation (EU) No 702/2014: already reported as case 6 of the
   [agriculture report](2026-12-agriculture-dangling-references.md), found again independently.

## Method

**Why not the per-domain pipeline.** `tools/crossref/fetch.py` crawls the outgoing edges of each
seed act and generates a Lean dataset that the kernel checks. For 35 106 acts that would mean
tens of thousands of requests and a Lean file of a few hundred thousand entries. Instead
`tools/crossref/all.py`:

1. **Bulk SPARQL.** Five queries against the CELLAR endpoint fetch (a) the in-force acts of the
   scope and their end-of-validity dates, (b) the repeal relations of those acts, (c) every
   `cites` or `amends` edge from an in-force act of the scope to a sector 3 act flagged *not* in
   force (only those edges can be dangling, so the rest of the graph, several hundred thousand
   edges, is never downloaded), plus the incoming edges of the acts that `overrides.json` takes
   out of force, and (d) every explicit or implicit repeal of a sector 3 act flagged not in
   force, with the flag of the repealer (enough to follow every repeal chain). The endpoint
   refuses to sort more than 10 000 rows, so each query is split by decade of the CELEX number
   and the total is checked against a `COUNT` of the whole query. Titles are fetched only for
   the acts that reach the triage. Requests are sequential with a one-second pause; every
   response is cached under `tools/crossref/data/all/`.
2. **Same semantics in Python.** The classification mirrors `EuLaw.CrossRef.statusOf`
   (`Basic.lean`) line by line: spent amendment, annulment (override), empty chain (no
   successor), chain ending at the citing act, clauses for every link and an in-force end
   (covered), otherwise replaced without clause. The successor of a repealed act is chosen as in
   `fetch.py`, and the reviewed overrides of `overrides.json` apply.
3. **Correspondence clauses.** The texts of the repealing acts on the chains of the references
   that need a clause were fetched, most used first, up to a cap of 1 000 new texts (1 115 texts
   with the domain caches; 1 136 of the 2 251 repealers, each on few chains, were not fetched).
   The extractor (now shared with `fetch.py`) accepts wider sentence openings ("The references made to
   the repealed Directive", "All references", "With regard to the Member States bound by this
   Regulation, references to ..."), found while checking the sample (the Schengen Borders Code
   reference to the EASO Regulation 439/2010 is covered by Art. 73 of Regulation (EU) 2021/2303,
   which the narrower pattern missed), and with one exclusion: "References made in this
   Regulation to ... shall be understood as ..." governs only the act's own references (e.g.
   Art. 154(3) of 2021/2115) and is not a correspondence clause.
4. **Automatic triage** of the uncovered references, in this order: citing act recorded by CELLAR
   as explicitly repealed in part; citing act past its end of validity (none in practice: every
   such act also carries the date 31 December 9999); citing act whose title says it is an
   amending, repealing, derogating, extending or correcting act (its references live in the acts
   it amended, or are spent); cited act outside types R, L, D and F (recommendations,
   interinstitutional agreements, guidelines, budgets, EEA acts: 886 references, mostly in
   recitals, set aside as out of scope); horizontal rules (references to the comitology Decision
   1999/468/EC, handled by Arts. 12 and 13 of Regulation (EU) No 182/2011; the transport report
   classified such a reference C); acts with a reviewed override; and references whose repeal
   chain contains a repealer whose text was not scanned.
5. **Location.** For a random sample of citing acts (400 new texts, 533 citing acts with the
   cached ones), the English text of the act as adopted was split at the enacting formula ("HAVE
   ADOPTED THIS REGULATION", "HAS DECIDED") and the number of the cited act searched with the
   numbering conventions of its type (before 2015: 1234/2007 or 1612/68 for regulations, 2007/64
   or 95/46 for directives and decisions; from 2015: 2016/679). A hit after the formula and
   outside footnotes is "operative".
6. **Lean.** `EuLawLean/CrossRef/Data/All.lean` (generated) holds the 486 operative candidates
   and a random sample of 150 other dangling references, with the acts of their repeal chains
   (1 108 acts) and the 66 correspondence clauses they use, and the status Python computed for
   each. `EuLawLean/CrossRef/Report/All.lean` checks at build time that the dataset is well
   formed, that every citation is dangling, that the Lean checker computes, citation by
   citation, the status computed by Python (636 citations), and that no operative candidate is
   covered; `candidates_sound` instantiates the generic soundness theorem
   `Domain.findings_sound`. The bulk computation itself is not checked by the kernel: the
   agreement on the sample is the evidence that the two implementations coincide.

**Manual check.** The 486 operative candidates were split into six strata (Parliament and
Council, Council, Commission acts; no successor recorded or replaced without clause) and a random
sample drawn in each, at most one reference per citing act: 36 references, of which 3 dropped out
of the operative set when the clause extractor, the amending-act test and the footnote test were
corrected (one covered by the EASO clause, one amending act whose title has a double space, one
footnote citing a recital), leaving 33. For each, as in the domain reports, we located the
citation in the latest consolidated version (CELLAR consolidated CELEX `0...-YYYYMMDD`), or in the
original act when it was never amended, established the status of the cited act and of each act
on its repeal chain, and searched the repealing acts for a correspondence rule.

## The 33 sampled operative candidates

Stratum sizes (operative candidates): Parliament and Council 154 replaced without clause, 26 no
successor; Council 58 and 14; Commission 188 and 46. Acts are named by CELEX number; all links
resolve on EUR-Lex as `https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:<number>`.

| # | Citing act, provision | Cited act | Assessment | Class |
|---|---|---|---|---|
| 1 | 32013R0229 Arts. 15(2)(d), 22(1) | 32009R0073 | Case 1 above | A |
| 2 | 32016R0792 (HICP), instruction for the implementing acts "when first adopting" them | 31998R2646 | Spent: the instruction was executed by Implementing Regulation (EU) 2020/1148 | B |
| 3 | 32017R1129 (Prospectus) | 32001L0034 | Deliberate: listing particulars approved in the past under 2001/34 | C |
| 4 | 32011R0142 Art. 25(2)(e)(i), Annexes XIV, XV | 32010R0206 | Case 3 above | A |
| 5 | 32021R0694 (Digital Europe) | 32014R0283 | Transitional: actions initiated under 283/2014 | C |
| 6 | 32019R1149 Arts. 24, 25, 29 | 32013R1271 | Case 2 above | A |
| 7 | 32002L0032 Art. 1 | 31990L0642 | Case 4 above | A |
| 8 | 32021R2115 Art. 3(14) | 32014R0702 | Case 9 above (agriculture report) | A |
| 9 | 32021R0947 (NDICI) | 32014R0235 | Transitional: expenditure for the transition from the 2014-2020 instruments | C |
| 10 | 32018R1725 | 32014D0886 | Transitional: terms of office of the EDPS appointed in 2014 not affected | C |
| 11 | 31994R2100 Art. 14(3) | 31992R1765 | Case 6 above | A |
| 12 | 32019R2234 | 32017R1601 | Deliberate: operations guaranteed under the EFSD, which continue | C |
| 13 | 32004R0139 (Merger Regulation) Art. 21(1) | 31987R3975 | Spent: disapplies a regulation repealed by Regulation (EC) No 411/2004 (air transport brought under 1/2003, also listed) | B |
| 14 | 31986R0812 | 31979R3017 | Spent accession transitional measure | B |
| 15 | 31983R3421 Arts. 1, 2 | 31982R1766 | Citing act implements the 1978 EEC-China trade agreement, replaced by the 1985 trade and economic cooperation agreement; obsolete although flagged in force | B |
| 16 | 31998L0024 Art. 1(5) | 31996L0049 | Case 5 above | A |
| 17 | 32008R1355 Art. 2 | 32008R0642 | Sound: definitive collection of provisional duties | C |
| 18 | 31998D0638 | 31998R0656 | Transitional rule on implementing measures, spent | C |
| 19 | 31976D0771 | 31976D0324 | Spent loan conditions of 1976 | B |
| 20 | 32002L0057 Art. 2 (original) | 31989D0540 | Sentence removed by an amendment (consolidated version of 24 December 2024) | B |
| 21 | 32008R0555 Arts. 12(3), 16 (original) | 32006R1857 | Provisions deleted by Delegated Regulation (EU) 2016/1149 | B |
| 22 | 32019R0574 Art. 1 | 32014R0668 | GI registration act: spent once the name was registered | B |
| 23 | 32023R0979 Art. 1 | 32014R0668 | As 22 | B |
| 24 | 32016R0323 Art. 3(2), Annex I (original) | 32009R0684 | Replaced by amendment (consolidated version of 12 February 2026) | B |
| 25 | 32013R0409 Art. 14 | 32006R1794 | Case 7 above | A |
| 26 | 32022R1849 Art. 1 | 32014R0668 | As 22 | B |
| 27 | 32001R1326 | 32000D0372 | Spent transitional TSE measure (end of validity 31 August 2003 recorded next to 9999) | B |
| 28 | 32010R0578 Art. 21(2), Annex II | 32006R1670 | Case 8 above | A |
| 29 | 32008R0555 Art. 33 (original) | 31993R0558 | Provision deleted by Delegated Regulation (EU) 2016/1149 | B |
| 30 | 32017R0941 | 32013R1238 | Deliberate: invoices issued under the withdrawn undertaking | C |
| 31 | 32016R0223 | 32009R1294 | Deliberate: refund of duties imposed by expired measures | C |
| 32 | 32018R1236 | 32015R0082 | Spent: terminates an anti-circumvention investigation | C |
| 33 | 31999D0831 | 31991L0173 | Spent: approval of national provisions under Art. 95 EC in 1999 | B |

Class C here includes deliberate references to a repealed act (transitional provisions,
grandfathered operations, collection of provisional duties): the reference is correct as
written. Class B includes acts that are spent as a whole (registration acts, decisions with a
one-off effect) and provisions already deleted or rewritten by amendment.

## Metadata issues found in CELLAR

1. **Missing repeal relation.** Council Regulation (EC) No 1251/1999 (arable crops) has no
   repealer in CELLAR, although Art. 153(3) of Regulation (EC) No 1782/2003 repealed it (with a
   correspondence clause in Art. 153(5)). Repeal chains through it stop early.
2. **Obsolete acts still flagged in force.** Council Regulation (EEC) No 3421/83 (sample 15) and
   Commission Regulation (EC) No 1326/2001 (sample 27, which also carries an end of validity of
   31 August 2003 next to 31 December 9999 and an implicit repeal by Regulation (EC)
   No 1234/2003) are flagged in force. Only 4 of the 35 106 in-force acts have end-of-validity
   dates that are all in the past; most acts with a past date also carry 31 December 9999, so
   the date cannot be used to detect stale flags.
3. **Acts whose provisions were largely deleted** (e.g. Regulation (EC) No 555/2008, gutted by
   Delegated Regulation (EU) 2016/1149) keep their original citation edges, so the original text
   generates references that the consolidated text no longer contains (samples 21 and 29).
4. **No English XHTML by content negotiation** for six repealing acts (among them REACH,
   Regulation (EC) No 1907/2006, and the 2007 Charter, 12007P/TXT): the request returns 404.
   References whose chains go through them are set aside as "clause check incomplete".

No entry was added to `tools/crossref/overrides.json`: none of these is a confirmed error in an
in-force flag of the kind the overrides correct.

## Limitations

The limitations of the [digital-law report](2026-12-digital-law-dangling-references.md#limitations)
apply (edges recorded on the act as adopted, in-force flag trusted, clauses found by a text
pattern). In addition:

- **Recall is not estimated.** Each triage step sets references aside to keep precision; none of
  them proves the reference harmless. In particular the 2 184 references from amending acts, the
  255 from partly repealed acts and the 940 with an incomplete clause check were not examined,
  and the 1 136 repealing acts not fetched may hide both clauses and further candidates.
- **Location covers about 10 % of the citing acts** (533 of 5 095), chosen at random by citing
  act, and uses the act as adopted. Recitals, footnotes and enacting terms are told apart by
  position and by a footnote pattern; the sample shows that 7 of the 33 "operative" hits are in
  provisions since deleted or rewritten, which only the consolidated text reveals.
- **Precision is estimated on 33 references.** The interval is wide (about 15 % to 52 % for
  class A). The class boundary between A and B is a legal judgment (spent provision, dormant
  regime), made conservatively: when in doubt, B.
- **Clause extractor of `fetch.py`.** The wider openings and the exclusion of "references made in
  this Regulation" were first applied in `all.py` only; `fetch.py` now has the same extractor and
  the four domain datasets were regenerated with it. Only the agriculture dataset changed, by one
  spurious clause (an annex footnote of Regulation (EU) 2019/6) that alters no finding; see the
  agriculture report.
- **Live data.** CELLAR changes daily (new acts in force appeared while the queries ran). The
  cache under `tools/crossref/data/all/` fixes the data behind this report.

## How to reproduce

```bash
lake build                                            # checks Data/All.lean against the checker
python3 -I tools/crossref/all.py --repealers=0 --citing=0   # recomputes everything from the cache
python3 -I tools/crossref/all.py                      # fetches up to 1 500 new repealer texts and 400 new citing texts
```

The first full run took 43 minutes (a 6-minute metadata pass, then 37 minutes and 1 552 HTTP
requests for the texts); a rerun from the cache takes about 3 minutes. Outputs:
`tools/crossref/data/all/summary.json` (stage counts and every uncovered reference with its
triage and location), `tools/crossref/data/all/candidates.tsv` (the 486 operative candidates) and
`EuLawLean/CrossRef/Data/All.lean`. Cache date of the data behind this report: 10 December 2026.
