# Comparison with an independent graph audit of EU law

Date: 10 December 2026. Status of the law and of the CELLAR metadata as of that date.

## Source

On 10 December 2026 the GitHub user **anonyme2704** published *Audit déterministe du droit
européen (CELLAR / EUR-Lex)*, an independent audit of the citation graph of EU law built on the
same open data as this repository (CELLAR SPARQL and CELLAR content negotiation):

- site: <https://anonyme2704.github.io/audit-droit-ue/>
- code and data: <https://github.com/anonyme2704/audit-droit-ue> (`scripts/fetch_eu_opendata.py`,
  `scripts/audit_eu_law.py`, `data/eu_law_audit_summary.json`)

It reports cycles in the citation graph (Tarjan's algorithm), 3 151 citations from acts of
2020 to 2026 to acts flagged not in force, an article-level graph of 11 flagship digital and
financial acts parsed from their French Official Journal text, and **8 anomalies** in those 11
acts. We thank the author for publishing the code and the data, which made this comparison
straightforward. This note checks each of the 8 anomalies by hand against the published texts and
relates the aggregate figures to our own pipeline. It is a comparison of methods, not a critique:
the two projects ask related but different questions.

Classes are those of our other reports: **A** stale reference in an operative provision with no
correspondence rule; **B** stale reference only in a recital, or in a spent or already replaced
provision; **C** false positive (the cited act is in force, or the reference is otherwise sound).
Two anomalies are not cross-references at all; they are classed separately as language-version
errors.

## Summary

| # | Anomaly (as published) | Verdict | Class |
|---|---|---|---|
| 1 | GDPR Art. 45 cites Directive 95/46/EC | Deliberate transitional rule of the repealing act | C |
| 2 | GDPR Art. 46 cites Directive 95/46/EC | Deliberate transitional rule of the repealing act | C |
| 3 | GDPR Art. 97 cites Directive 95/46/EC | Review clause about decisions adopted under 95/46/EC | C |
| 4 | DMA Art. 2 cites NIS1 Directive 2016/1148 | Redirected by Art. 44 and Annex III of NIS2 | C (covered) |
| 5 | NIS2 Art. 3 cites NIS1 Directive 2016/1148 | Deliberate grandfathering rule of the repealing act | C |
| 6 | eIDAS Art. 51 cites Directive 1999/93/EC | Deliberate transitional rule, re-enacted in 2024 | C |
| 7 | Data Act Art. 1: "de de" | **Real**: typo in the French version only | language version |
| 8 | MiCA Art. 55: "de de" | **Real**: typo in the French version only | language version |

- **No new class A or B case.** The six reference anomalies are all sound: five are transitional
  or grandfathering provisions of the very act that repealed the cited directive, and the sixth is
  redirected by a correspondence clause.
- **Two new genuine findings**, both outside the scope of our checker: doubled words in the French
  versions of the Data Act and of MiCA. The English, German, Italian and Spanish versions are
  correct at the same places, and neither typo is corrected by the French corrigenda listed in
  CELLAR.
- **Cross-match.** Anomaly 4 is in our digital-law run, where the checker classifies it as covered
  by Art. 44 of NIS2. Anomalies 1, 2, 3, 5 and 6 are references from a repealing act to the act it
  repeals; our pipeline records such pairs as repeal edges and, by design, never reports them.
  None of the 8 appears among the findings of our reports.

## The 8 anomalies

Links go to EUR-Lex. Texts were read in English and French through CELLAR content negotiation
(original Official Journal versions) and, where they exist, in the latest consolidated version
listed by CELLAR ("cons.").

### 1 to 3. GDPR, Arts. 45, 46 and 97: Directive 95/46/EC

[Regulation (EU) 2016/679](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32016R0679)
(cons. [02016R0679-20160504](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02016R0679-20160504))
repealed Directive 95/46/EC itself (Art. 94(1)), with a correspondence clause in Art. 94(2). The
three provisions flagged deliberately refer to acts adopted under the repealed Directive:

- **Art. 45(9)**: Commission adequacy decisions "adopted on the basis of Article 25(6) of
  Directive 95/46/EC shall remain in force until amended, replaced or repealed".
- **Art. 46(5)**: authorisations granted under Art. 26(2), and Commission decisions adopted under
  Art. 26(4), of Directive 95/46/EC remain valid until amended, replaced or repealed.
- **Art. 97(2)(a)**: the Commission's evaluation covers Chapter V, in particular decisions adopted
  under Art. 45(3) of the GDPR and under Art. 25(6) of Directive 95/46/EC.

These references must name the old Directive: redirecting them to the GDPR (Art. 94(2)) would
make them meaningless. **Class C.**

### 4. Digital Markets Act, Art. 2(13): NIS1 Directive 2016/1148

[Regulation (EU) 2022/1925](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022R1925),
Art. 2, point (13), defines "cloud computing service" as "a cloud computing service as defined in
Article 4, point (19), of Directive (EU) 2016/1148". The wording is unchanged in the only
consolidated version (cons.
[02022R1925-20221012](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02022R1925-20221012)),
and it is the same in English and French: the issue, if any, is not specific to the French
Official Journal.

Directive 2016/1148 was repealed with effect from 18 October 2024 by
[Directive (EU) 2022/2555](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022L2555)
(NIS2), whose **Art. 44** provides that "references to the repealed Directive shall be construed as
references to this Directive and shall be read in accordance with the correlation table set out
in Annex III". Annex III maps Art. 4 of NIS1 to Art. 6 of NIS2, and Art. 6, point (30), of NIS2
defines "cloud computing service". The DMA reference is therefore redirected by law. One nuance:
the NIS2 definition is wider than the NIS1 one (it adds on-demand administration, broad remote
access, and resources distributed across several locations), so the redirection slightly changes
what the DMA definition covers. A drafting update at the next revision of the DMA would make this
explicit, but there is no gap. **Class C (covered by a correspondence clause).** Our digital run
lists this reference under "covered by Art. 44 of 32022L2555".

### 5. NIS2, Art. 3(1)(g): NIS1 Directive 2016/1148

Art. 3(1)(g) of NIS2 lets Member States treat as essential entities those "identified before 16
January 2023 as operators of essential services in accordance with Directive (EU) 2016/1148 or
national law" (unchanged in cons.
[02022L2555-20221227](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02022L2555-20221227)).
This is a grandfathering rule written by the repealing act about its own predecessor. **Class C.**

### 6. eIDAS, Art. 51: Directive 1999/93/EC

Art. 51 of [Regulation (EU) No 910/2014](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32014R0910)
("Transitional measures") governs signature creation devices and certificates issued under
Directive 1999/93/EC, which eIDAS repealed (Art. 50, with a correspondence clause in Art. 50(2)).
Art. 51 was amended by Regulation (EU) 2024/1183, and the latest consolidated version (cons.
[02014R0910-20241018](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02014R0910-20241018))
still reads "Secure signature creation devices of which the conformity has been determined in
accordance with Article 3(4) of Directive 1999/93/EC shall continue to be considered ...": the
legislator kept the reference on purpose in 2024. **Class C.**

### 7. Data Act, Art. 1(1)(d): "changement de de service"

[Regulation (EU) 2023/2854](https://eur-lex.europa.eu/legal-content/FR/TXT/?uri=CELEX:32023R2854),
French version, Art. 1(1)(d): "la facilitation du changement de de service de traitement de
données". **Confirmed** in the French Official Journal text served by CELLAR. The English ("facilitating
switching between data processing services"), German, Italian and Spanish versions are correct.
The only French corrigendum served by CELLAR,
[32023R2854R(01)](https://eur-lex.europa.eu/legal-content/FR/TXT/?uri=CELEX:32023R2854R(01))
(OJ L 2024/90790, 9.12.2024), corrects the numbering in Art. 48 only. The consolidated version
02023R2854-20231222 listed by CELLAR dates from the original publication. A typo in one language
version, with no effect on meaning; it is outside the scope of our checker. **New, genuine.**

### 8. MiCA, Art. 55, third paragraph: "ou de de la date d'admission"

[Regulation (EU) 2023/1114](https://eur-lex.europa.eu/legal-content/FR/TXT/?uri=CELEX:32023R1114),
French version, Art. 55, third paragraph (derogation from Art. 47(3) on the redemption plan):
"dans les six mois à compter de la date de l'offre au public ou de de la date d'admission à la
négociation". **Confirmed** in the original French text and still present in the latest
consolidated version (cons.
[02023R1114-20240109](https://eur-lex.europa.eu/legal-content/FR/TXT/?uri=CELEX:02023R1114-20240109)).
The English ("within six months of the date of the offer to the public or admission to trading"),
German, Italian and Spanish versions are correct. The only French corrigendum served by CELLAR,
[32023R1114R(03)](https://eur-lex.europa.eu/legal-content/FR/TXT/?uri=CELEX:32023R1114R(03))
(OJ L 2024/90275, 2.5.2024), corrects Arts. 45, 81, 92 and 111 among others, but not Art. 55.
Same assessment as anomaly 7. **New, genuine.**

## Why the reference anomalies are false positives

The audit looks for three hard-coded repealed directives (95/46/EC, 2016/1148, 1999/93/EC) in the
French text of each article and discards a match only when words such as "abrogé" or "modifié"
occur nearby. Five of the six matches are in the act that repealed the cited directive, where a
reference to the predecessor is usually intentional (transitional or grandfathering rules). Our
pipeline takes the repeal relation from CELLAR instead (a pair "A repeals B" is not a citation to
check), and follows repeal chains to correspondence clauses, which removes both kinds of false
positive. Conversely, the audit's article-level parsing looks at text our pipeline does not read
(it reads only repealing acts, for clauses, and the citing provisions of candidates), which is how
it found the two typos.

## The aggregate figures

**3 151 citations to acts not in force.** The audit's SPARQL query counts distinct pairs (citing
act, cited act) where the citing act is a regulation or directive of 2020 to 2026 flagged in force,
the cited act is a regulation or directive flagged not in force, the edge is `cdm:work_cites_work`,
and the citing act neither repeals nor amends the cited one. Applying the same filter to the cache
of our preliminary run over all EU legislation in force (`tools/crossref/all.py`, data of 10
December 2026) gives exactly **3 151** pairs, which we then classified with our checker:

| Status in our checker | Pairs |
|---|---|
| Covered by a correspondence clause on the repeal chain | 614 |
| Cited act replaced, no clause found | 1 493 |
| of which: clause check incomplete (repealing act's text not fetched in the bulk run) | 1 292 |
| Cited act with no successor recorded in CELLAR (expired or lapsed acts, e.g. the steel safeguard Implementing Regulation (EU) 2019/159) | 1 041 |
| Cited act annulled or declared invalid (reviewed override) | 3 |

So about a fifth of the 3 151 are already redirected by law, and the clause check is unfinished
for a large part of the rest. The figure also counts citations anywhere in the document (CELLAR
citation edges do not distinguish recitals and legal bases from operative provisions), and a cited
act "not in force" is often one that simply expired. The most cited targets illustrate this: the
first, the Financial Regulation (EU, Euratom) 2018/1046 (210 pairs), is entirely covered by Art.
279 of its recast 2024/2509. The 3 151 pairs are therefore an upper bound on candidates, not a
count of defects; we have not classified them beyond the table above. The set does contain cases
that our reports classify as genuine (class A): Art. 34(1) of the EMFAF Regulation (EU) 2021/1139
(cites Regulation (EC) No 1406/2002) and Art. 3(14) of the CAP Strategic Plans Regulation (EU)
2021/2115 (cites Regulation (EU) No 702/2014), as well as our class B cases in the Digital Services
Act (2021/1232) and in Regulation (EU) 2024/1183 (2019/1157).

**Cycles.** Our pipeline does not look for cycles. Mutual citation is expected between acts adopted
together as a package (the largest strongly connected component reported by the audit is the 2024
Pact on Migration and Asylum, and others are the 2014 financial markets package and the 2019
electricity market package), and mutual cross-references between articles of the same act are
ordinary drafting. A cycle is not a defect by itself; neither the audit nor we identify a cycle
that would make a rule indeterminate.

## How to reproduce

```bash
# texts of the anomalies (repeat with Accept-Language: eng, deu, ita, spa)
curl -sL -H 'Accept: application/xhtml+xml' -H 'Accept-Language: fra' \
  http://publications.europa.eu/resource/celex/32023R1114
# consolidated versions and corrigenda of an act
#   SELECT ?c WHERE { ?w cdm:resource_legal_id_celex ?c .
#     FILTER(STRSTARTS(STR(?c), "32023R1114R") || STRSTARTS(STR(?c), "02023R1114")) }
tools/crossref/report.sh digital   # anomaly 4 appears under "covered by Art. 44 of 32022L2555"
python3 -I tools/crossref/all.py   # the cache behind the 3 151 cross-check
```

The 3 151 pairs are the `cdm:work_cites_work` rows of the cached file
`tools/crossref/data/all/sparql/edges-3202-*.json.gz` whose source matches `^3202[0-6][RL]\d+$`
and target `^3(19|20)\d\d[RL]\d+$`, with no amending edge between them; their statuses are taken
from `tools/crossref/data/all/summary.json` (a pair absent from its `uncovered` list is covered).
