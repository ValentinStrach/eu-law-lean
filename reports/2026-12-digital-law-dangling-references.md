# Dangling references in EU digital law: a manual check of 20 machine findings

Date: 10 December 2026. Status of the law and of the CELLAR metadata as of that date.

## Summary

The cross-reference checker in this repository (`EuLawLean/CrossRef/`, `tools/crossref/`) reads the
citation graph of 20 in-force EU digital-law acts from the Publications Office and reports every
reference to an act that is no longer in force. Of the 70 such references, 50 are redirected by a
correspondence clause ("references to the repealed Directive shall be construed as references to
this Regulation") or are spent amending provisions. The remaining **20** have no such clause on the
repeal chain. We checked each of them by hand against the published texts.

| Class | Meaning | Count |
|---|---|---|
| A | Stale reference in an operative provision, no correspondence rule | **2** |
| B | Stale reference only in a recital, or in a spent transitional provision | **6** |
| C | False positive: the cited act is in fact in force, or the reference is otherwise sound | **12** |

Eleven of the twelve false positives have one cause: CELLAR flags Commission Recommendation
2003/361/EC (the EU definition of SMEs) as not in force, although it has not been repealed and is
still cited by new legislation every month. The twelfth is the 2000 Charter of Fundamental Rights,
cited by name in a recital and now read as the Charter given legal force by Art. 6(1) TEU.

The two genuine cases (class A):

1. **Cybersecurity Act, Arts. 24(2) and 32** (Regulation (EU) 2019/881) tie ENISA's programming
   document and financial rules to Commission Delegated Regulation (EU) No 1271/2013. That
   Delegated Regulation had already been repealed, with effect from 1 January 2019, by Delegated
   Regulation (EU) 2019/715, before the Cybersecurity Act was adopted on 17 April 2019. 2019/715
   has no clause redirecting references, and the 2025 consolidated text still names 1271/2013.
   In practice ENISA applies 2019/715.
2. **E-Commerce Directive, Art. 4(2)** (Directive 2000/31/EC) carves out authorisation schemes
   "covered by Directive 97/13/EC". Directive 97/13/EC was repealed in July 2003 by the Framework
   Directive 2002/21/EC, which has no correspondence clause; the EECC's clause (Art. 125) covers
   references to 2002/21 but not to 97/13. The provision survived the 2022 amendment of the
   Directive by the Digital Services Act and still reads this way in the 2024 consolidated text.

A notable class B case: **recital 10 of the Digital Services Act** cites Regulation (EU) 2021/1232,
the interim derogation from the ePrivacy Directive for detecting child sexual abuse material.
That regulation expired on 3 April 2026; its successor, Regulation (EU) 2026/1881, is a new
stand-alone act whose recital 12 states that 2021/1232 "has expired", and it contains no
correspondence clause. Similarly, recital 37 of Regulation (EU) 2024/1183 (European Digital
Identity) cites Regulation (EU) 2019/1157 on identity cards, which the Court of Justice had
declared invalid three weeks before 2024/1183 was adopted.

None of these cases creates a legal gap that a court could not close by interpretation: the
successor acts are obvious. They are drafting and maintenance defects, worth reporting because
they sit in operative provisions of a flagship act (A) and because the same tooling flags them
automatically.

## Update: effect of the metadata overrides

After this report was written, the metadata errors listed under "Metadata issues" were corrected in
the pipeline by reviewed overrides (`tools/crossref/overrides.json`, each with a reason and a source
URL): Recommendation 2003/361/EC is treated as in force; Directives 2008/48/EC and 85/374/EEC as
repealed by Directives (EU) 2023/2225 and (EU) 2024/2853; Directive 98/43/EC as annulled in
C-376/98; Regulation (EU) 2019/1157 as declared invalid in C-61/22 and replaced by Regulation (EU)
2025/1208. The tables below describe the run without overrides. With them,
`tools/crossref/report.sh digital` gives:

| | Without overrides | With overrides |
|---|---|---|
| Acts in the dataset | 240 | 242 (adds 2023/2225 and 2025/1208) |
| Correspondence clauses | 42 | 44 (adds Art. 47 of 2023/2225 and Art. 21 of 2024/2853) |
| References to acts no longer in force | 70 | 62 |
| Not covered | 20 | 9 |
| Covered or spent amendments | 50 | 53 |

- The 11 references to Recommendation 2003/361/EC (findings 5 to 15, class C) disappear.
- Three references that were false negatives are now found and classified as covered: E-Commerce
  Directive and AI Act to Directive 85/374/EEC (Art. 21 of 2024/2853), AI Act to Directive
  2008/48/EC (Art. 47 of 2023/2225).
- Findings 3 and 20 are now reported as "annulled or declared invalid by the Court of Justice"
  (C-376/98, no replacing act; C-61/22, replaced by 2025/1208) instead of "no successor recorded".
- Finding 1 now shows the end of the repeal chain, Directive (EU) 2023/2225; it stays uncovered
  because Directive 2008/48/EC has no clause for references to 87/102/EEC.

The 9 remaining findings are findings 1 to 4 and 16 to 20 above: class A **2**, class B **6**,
class C **1** (the Charter). The class A and B cases and their assessment are unchanged.

## Method

**Data source.** All data comes from the Publications Office of the European Union:

- the CELLAR SPARQL endpoint (`https://publications.europa.eu/webapi/rdf/sparql`), for CELEX
  numbers, English titles, the in-force flag (`cdm:resource_legal_in-force`), end-of-validity
  dates, and the citation, amendment and repeal edges (`cdm:work_cites_work`,
  `cdm:resource_legal_amends_resource_legal`, `cdm:resource_legal_repeals_resource_legal`,
  `cdm:resource_legal_implicitly_repeals_resource_legal`);
- CELLAR content negotiation (`http://publications.europa.eu/resource/celex/<CELEX>`), for the
  English XHTML of every repealing act, which is scanned for correspondence clauses.

**Pipeline.** `tools/crossref/fetch.py` starts from 20 seed acts (GDPR, ePrivacy, DSA, DMA, AI Act,
Data Act, NIS2, eIDAS and its 2024 amendment, E-Commerce, DGA, Cybersecurity Act, Law Enforcement
Directive, Regulation 2018/1725, EECC, Open Data Directive, P2B Regulation, Cyber Resilience Act,
plus the repealed Data Protection and NIS Directives). It collects their outgoing edges (240 acts,
458 edges), loads metadata for every target and every repealer along repeal chains, extracts 42
correspondence clauses from the repealing acts, and generates `EuLawLean/CrossRef/Data.lean`
(now `EuLawLean/CrossRef/Data/Digital.lean`).
Raw responses are cached in `tools/crossref/data/` so the run is reproducible offline.

**Checker and soundness.** `EuLawLean/CrossRef/Basic.lean` defines the checker in Lean 4 and proves:

- `danglingReferences_sound`: every reported reference is a non-repeal edge of the dataset whose
  source is flagged in force and whose target is flagged not in force;
- `findings_citations`: the classified findings are exactly the dangling references, in order;
- `covered_sound`: every clause cited for a "covered" finding is in the dataset and covers an act
  of the target's repeal chain, and lies in an act of that chain.

`consistent` (checked by `#guard` in `Report.lean` at build time) verifies that the dataset is
well formed: unique CELEX numbers, every endpoint known, repealed acts not in force, acyclic repeal
chains, and clauses covering only acts repealed by the act containing them.

These theorems guarantee that the report is faithful to the metadata. They say nothing about
whether the metadata is right, or about where in the citing act the citation sits. That is what the
manual check below adds.

**Manual check.** For each of the 20 findings we (1) located the citation in the English text of
the citing act fetched from CELLAR, and for the operative cases in the latest consolidated version
(EUR-Lex consolidated texts omit recitals, which are never amended); (2) established the real
status of the cited act from its own text, the repealing or replacing act, Court of Justice
judgments and EUR-Lex; (3) looked for a correspondence rule in the repealing act and in the next
link of the chain.

## The 20 findings

Links go to EUR-Lex. "Cons." means the latest consolidated version listed by CELLAR.

| # | Citing act and provision | Cited act | Real status of the cited act | Class |
|---|---|---|---|---|
| 1 | [Dir. 2000/31/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32000L0031) (E-Commerce), recital 11 | Dir. 87/102/EEC (consumer credit) | Repealed by [Dir. 2008/48/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32008L0048) Art. 29 from 12 May 2010, no correspondence clause; 2008/48 itself repealed from 20 Nov 2026 by [Dir. (EU) 2023/2225](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32023L2225) Art. 47 (which does have a clause). Recital lists the consumer acquis of 2000. | B |
| 2 | Dir. 2000/31/EC, **Art. 4(2)** (unchanged in [cons. 17.2.2024](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02000L0031-20240217)) | [Dir. 97/13/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31997L0013) (telecom licences) | Repealed by [Dir. 2002/21/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32002L0021) Art. 26 from 25 July 2003, no correspondence clause. The EECC clause (Art. 125 of [Dir. (EU) 2018/1972](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32018L1972)) covers 2002/19-22, not 97/13. Quote: "Paragraph 1 shall be without prejudice to authorisation schemes ... which are covered by Directive 97/13/EC". | **A** |
| 3 | Dir. 2000/31/EC, recitals 11 and 29 | Dir. 98/43/EC (tobacco advertising) | Annulled by the Court of Justice, [C-376/98](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:61998CJ0376) Germany v Parliament and Council, 5 Oct 2000. No successor by repeal (later covered by Dir. 2003/33/EC). | B |
| 4 | [Dir. 2002/58/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32002L0058) (ePrivacy), recital 2 | Charter of Fundamental Rights, 2000 version (OJ C 364) | Recital names "the Charter of fundamental rights of the European Union" without an OJ reference. The Charter "as adapted at Strasbourg, on 12 December 2007" has Treaty value under Art. 6(1) TEU; the name is the same and the recital reads naturally as the current Charter. CELLAR models this as a repeal of 32000X1218(01) by 12007P/TXT without clause. | C |
| 5 | [Reg. (EU) 2016/679](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32016R0679) (GDPR), recital 13 | [Rec. 2003/361/EC](https://eur-lex.europa.eu/legal-content/EN/ALL/?uri=CELEX:32003H0361) (SME definition) | In force; see "Metadata issues" below. | C |
| 6 | [Dir. (EU) 2018/1972](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32018L1972) (EECC), recital 68 | Rec. 2003/361/EC | In force. | C |
| 7 | [Reg. (EU) 2019/881](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32019R0881) (Cybersecurity Act), recital 3 | Rec. 2003/361/EC | In force. | C |
| 8 | [Reg. (EU) 2019/1150](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32019R1150) (P2B), Arts. 11(5), 12(7), recitals 38, 41 | Rec. 2003/361/EC | In force. | C |
| 9 | [Dir. (EU) 2022/2555](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555) (NIS2), Arts. 2(1), 3(1), recitals 7, 16 | Rec. 2003/361/EC | In force. Here the reference determines the scope of the Directive. | C |
| 10 | [Reg. (EU) 2022/868](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022R0868) (DGA), recital 2 | Rec. 2003/361/EC | In force. | C |
| 11 | [Reg. (EU) 2022/2065](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022R2065) (DSA), Arts. 15(2), 19, 29, recitals 49, 57 | Rec. 2003/361/EC | In force. | C |
| 12 | [Reg. (EU) 2023/2854](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32023R2854) (Data Act), Arts. 2, 7(1), recitals 3, 40, 41 | Rec. 2003/361/EC | In force. | C |
| 13 | [Reg. (EU) 2024/1183](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R1183) (EU Digital Identity), inserting Arts. 5f(2) and 45(1a) into eIDAS ([cons. 18.10.2024](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02014R0910-20241018)) | Rec. 2003/361/EC | In force. | C |
| 14 | [Reg. (EU) 2024/1689](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R1689) (AI Act), Arts. 34(2), 63(1), recital 143 | Rec. 2003/361/EC | In force. | C |
| 15 | [Reg. (EU) 2024/2847](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R2847) (Cyber Resilience Act), Art. 3, recitals 4, 5, 12 | Rec. 2003/361/EC | In force. | C |
| 16 | Dir. (EU) 2018/1972 (EECC), recitals 72 and 73 | Dec. 2002/622/EC (Radio Spectrum Policy Group) | Repealed by the [Commission Decision of 11 June 2019](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32019D0612(01)) setting up the RSPG anew, no correspondence clause. The group continues; the operative articles of the EECC (e.g. Arts. 3(1), 4(3), 28(2)) name "the RSPG" without citing the decision. | B |
| 17 | [Reg. (EU) 2018/1725](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32018R1725), Art. 100(1) (transitional measures) | Dec. 2014/886/EU (appointment of the EDPS and Assistant Supervisor) | Expired with the terms of office it governed (end of validity 5 Dec 2019). Art. 100(1) only states that the decision and "the current terms of office" are not affected: an operative but spent transitional rule. | B |
| 18 | Reg. (EU) 2019/881 (Cybersecurity Act), **Arts. 24(2) and 32** (unchanged in [cons. 4.2.2025](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02019R0881-20250204)) | Del. Reg. (EU) No 1271/2013 (framework financial regulation for EU bodies) | Repealed with effect from 1 Jan 2019 by [Del. Reg. (EU) 2019/715](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32019R0715) Art. 113 (Art. 32 of 1271/2013 survived until 31 Dec 2019); no correspondence clause. Quote (Art. 32): the financial rules "shall not depart from Delegated Regulation (EU) No 1271/2013 unless such a departure is specifically required". | **A** |
| 19 | Reg. (EU) 2022/2065 (DSA), recital 10 | Reg. (EU) 2021/1232 (interim CSAM derogation) | Expired 3 April 2026 (as extended by Reg. (EU) 2024/1307). Replaced from 31 July 2026 by the stand-alone [Reg. (EU) 2026/1881](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32026R1881), recital 12 of which records that 2021/1232 "has expired"; no correspondence clause. | B |
| 20 | Reg. (EU) 2024/1183, recital 37 | Reg. (EU) 2019/1157 (security of ID cards) | Declared invalid by the Court of Justice (preliminary ruling) in [C-61/22](https://curia.europa.eu/juris/liste.jsf?num=C-61/22) (21 March 2024, wrong legal basis), effects maintained until a new act; replaced by [Council Reg. (EU) 2025/1208](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32025R1208), in force 10 July 2025, which does not mention 2019/1157 and has no correspondence clause. 2024/1183 was adopted on 11 April 2024, after the judgment. | B |

### Notes on the two class A cases

**Cybersecurity Act and Delegated Regulation 1271/2013.** Timeline: Delegated Regulation 2019/715
was adopted on 18 December 2018, applied retroactively from 1 January 2019, and was published on
10 May 2019 (OJ L 122). The Cybersecurity Act was adopted on 17 April 2019 and published on 7 June
2019 (OJ L 151). The legislator was therefore referring to an act already repealed, whose
replacement was not yet published. Art. 24(2) refers specifically to "Article 32 of Commission
Delegated Regulation (EU) No 1271/2013"; that article (single programming document) survived until
31 December 2019, and its counterpart is Art. 32 of 2019/715 from 1 January 2020. Regulation
(EU) 2025/37 amended the Cybersecurity Act in 2025 without touching these references. ENISA's own
financial rules (Management Board Decision MB/2019/8) are adopted "in conformity with" 2019/715,
so the agency reads the reference as dynamic. The defect is therefore textual, not practical.

**E-Commerce Directive and Directive 97/13/EC.** The exception in Art. 4(2) protects telecom
authorisation regimes from the ban on prior authorisation of information society services. The
subject matter of 97/13/EC passed to the Authorisation Directive 2002/20/EC and then to the EECC
(general authorisation, Art. 12), but the formal repeal was made by the Framework Directive
2002/21/EC (Art. 26), which, unlike the EECC, contains no clause redirecting references. The
reference has been stale for more than 23 years. The Digital Services Act amended the E-Commerce
Directive (deleting Arts. 12 to 15) in 2022 and left Art. 4(2) as it was.

## Metadata issues found in CELLAR

1. **Recommendation 2003/361/EC flagged not in force.** CELLAR returns
   `resource_legal_in-force = "0"` for 32003H0361, with no end-of-validity date and no repealing
   act. The EUR-Lex notice lists no repeal or replacement; the only "replacement" relation runs the
   other way (2003/361 replaced Recommendation 96/280/EC from 1 January 2005). The recommendation
   is plainly still applied: CELLAR itself records 26 acts dated 2025 or 2026 that cite it,
   including Regulation (EU) 2026/2648 and Directive (EU) 2026/2649 (pharmaceutical package,
   25 November 2026) and Commission Recommendation (EU) 2026/720 on innovative enterprises. The
   flag is inconsistent with the act's own record and accounts for 11 of the 20 findings.
2. **Stale in-force flags after scheduled repeals.** Directive 2008/48/EC (repealed from 20 November
   2026 by Directive (EU) 2023/2225) and Directive 85/374/EEC (repealed from 9 December 2026 by
   Directive (EU) 2024/2853) are still flagged in force on 10 December 2026, while CELLAR also
   gives them end-of-validity dates of 19 November and 8 December 2026 (alongside a second value
   of 31 December 9999). The checker trusts the flag, so references to these two directives are
   currently not reported at all (a false negative). Both repealing acts contain correspondence
   clauses, so these references would be classified as covered.
3. **Annulments are not linked.** Regulation (EU) 2019/1157 has an end of validity of 9 July 2025
   but no relation to the judgment in C-61/22 or to its replacement, Regulation (EU) 2025/1208.
   Directive 98/43/EC, annulled on 5 October 2000, carries an end-of-validity date of 30 July 1998
   (before the judgment) and no relation to the judgment.
4. **The Charter.** The 2000 proclamation (32000X1218(01)) is modelled as repealed by the 2007
   Charter (12007P/TXT). This is defensible, but a citation of "the Charter" by name then looks
   dangling.
5. **Recommendations without status.** Three recommendations reached by the crawl (32017H1584,
   32019H0534, 32021H0946) and one communication (32023C0123(01)) have no in-force flag at all;
   the pipeline drops them with their edges.

## Limitations

- **Citation edges come from the act as adopted.** CELLAR records `cites` edges for the original
  act, including recitals and footnotes. It does not say where in the act the citation sits, and it
  does not drop edges when a later amendment removes the citation. Every finding therefore needs the
  manual location step above. For amending acts (e.g. 2024/1183) the citation lives in the amended
  act (eIDAS).
- **The in-force flag is trusted as is.** Errors in it produce false positives (item 1 above) and
  false negatives (item 2). The checker does not use end-of-validity dates, which are themselves
  inconsistent (several values per act). The known errors are now corrected by reviewed overrides
  (see "Update" above); unknown ones still pass through.
- **Coverage.** Only the 20 seed acts are sources; references made by delegated and implementing
  acts, or by acts outside the digital field, are not checked. References in the text that CELLAR
  did not record as `cites` edges are invisible to the checker.
- **Correspondence clauses are found by a text pattern** ("References to ... shall be construed as
  references to ..."), searched only in the repealing act. Correlation tables without such a
  sentence, horizontal clauses in other acts, and replacements that are not formal repeals
  (annulment followed by a new act, expiry followed by a new temporary act) are not recognised.
  In this sample, none of the 20 was missed for that reason: we checked the repealing or replacing
  act of every class A and B case for a clause and found none.
- **Legal assessment.** A stale reference is not a legal void: courts read references to repealed
  acts as references to their successors when the intention is clear. The classes above describe
  drafting quality, not enforceability.

## How to reproduce

```bash
lake build                                  # builds the checker, the data and the proofs
tools/crossref/report.sh digital            # prints the findings (62, 9 not covered, with overrides)
python3 -I tools/crossref/fetch.py digital  # regenerates Data/Digital.lean from the cache
python3 -I tools/crossref/fetch.py --refresh digital   # re-queries CELLAR (results may change)
```

To check a citation by hand, fetch the English text of an act from CELLAR:

```bash
curl -sL -H 'Accept: application/xhtml+xml, text/html;q=0.9' -H 'Accept-Language: eng' \
  http://publications.europa.eu/resource/celex/32019R0881
```

Consolidated versions use CELEX numbers starting with `0` (e.g. `02019R0881-20250204`). The
in-force flag of a work can be read from the SPARQL endpoint with:

```sparql
PREFIX cdm: <http://publications.europa.eu/ontology/cdm#>
SELECT ?if ?eov WHERE {
  ?w cdm:resource_legal_id_celex "32003H0361"^^<http://www.w3.org/2001/XMLSchema#string> .
  OPTIONAL { ?w cdm:resource_legal_in-force ?if }
  OPTIONAL { ?w cdm:resource_legal_date_end-of-validity ?eov } }
```

Cache date of the data behind this report: 10 December 2026.
