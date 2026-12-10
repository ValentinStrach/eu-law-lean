# Dangling references in EU agriculture and fisheries law: a manual check of 20 machine findings

Date: 10 December 2026. Status of the law and of the CELLAR metadata as of that date.

## Summary

The cross-reference checker in this repository (`EuLawLean/CrossRef/`, `tools/crossref/`) reads the
citation graph of 20 EU acts on agriculture and fisheries from the Publications Office and reports
every reference from an act in force to an act that is no longer in force. Of the 106 such
references, 86 are redirected by a correspondence clause or are spent amending provisions. The
remaining **20** have no such clause on the repeal chain. We checked each of them by hand against
the published texts.

| Class | Meaning | Count |
|---|---|---|
| A | Stale reference in an operative provision currently in force, no correspondence rule | **6** |
| B | Stale reference only in a recital, in a spent provision, or in an operative provision already replaced by an amendment in force | **7** |
| C | False positive: the cited act is in fact in force, or the reference is otherwise sound | **7** |

Agriculture and fisheries is the first domain checked with this tooling where stale references
survive in the operative text of flagship acts. The six class A cases, in decreasing order of
practical weight:

1. **Organic Regulation (EU) 2018/848, Art. 3, point (15)** defines "agricultural area" as
   "agricultural area as defined in point (e) of Article 4(1) of Regulation (EU) No 1307/2013".
   Regulation 1307/2013 (direct payments) was repealed with effect from 1 January 2023 by Art. 154(2)
   of the CAP Strategic Plans Regulation (EU) 2021/2115, without a correspondence clause, and the new
   CAP no longer has a single EU-level definition: Art. 4(1) of 2021/2115 leaves the definition of
   "agricultural area" to the Member States' CAP Strategic Plans, within the framework of Art. 4(3)
   (arable land, permanent crops and permanent grassland). A definition of the organic
   regulation therefore points to a repealed definition with no single successor. The latest
   consolidated version (25 March 2025) is unchanged.
2. **CMO Regulation (EU) No 1308/2013, Art. 189(1)(a) and (b)** allows imports of raw hemp and of
   hemp seed for sowing only if they meet the conditions of, or the THC level "fixed in accordance
   with", Art. 32(6) and Art. 35(3) of Regulation 1307/2013. Art. 32(6) of 1307/2013 set the THC
   limit at 0.2 %; the CAP now uses 0.3 % (Art. 4(4) of 2021/2115). The CMO Regulation was amended
   by Regulation (EU) 2021/2117, which even inserted a new Art. 90a(2) referring to "the products
   specified in Article 189(1), points (a) and (b)", and again in 2024 and 2026 (consolidated version
   of 18 August 2026), without updating the reference.
3. **CMO Regulation (EU) No 1308/2013, Art. 181(1)** (entry price system for fruit and vegetables)
   still computes the customs value "in accordance with" the Community Customs Code and Commission
   Regulation (EEC) No 2454/93. The reference to the Code is redirected to the Union Customs Code by
   correspondence clauses; Regulation 2454/93 was repealed from 1 May 2016 by Implementing Regulation
   (EU) 2016/481, a bare repealing act with no correspondence clause (its successors, Delegated
   Regulation (EU) 2015/2446 and Implementing Regulation (EU) 2015/2447, contain a table of
   correspondence only for authorisations). Two footnotes to Annex I ("see Articles 291 to 300 of
   Regulation (EEC) No 2454/93") have the same problem.
4. **EMFAF Regulation (EU) 2021/1139, Art. 34(1)** ties support for coast guard cooperation to
   "Article 2b of Regulation (EC) No 1406/2002". Regulation 1406/2002 (EMSA) was repealed by
   Art. 41 of Regulation (EU) 2025/2434, in force since 18 January 2026, which has no correspondence
   clause; European cooperation on coast guard functions is now in Art. 12 of 2025/2434. The EMFAF
   has never been amended (EUR-Lex notice, checked 10 December 2026).
5. **Fisheries Control Regulation (EC) No 1224/2009, Art. 38(1)(c)**, in the version applicable
   until 9 January 2028, requires Member States to keep fleet capacity within the levels established
   in accordance with Commission Regulation (EC) No 1438/2003. That Regulation was codified by
   Regulation (EU) No 1013/2010 (whose Art. 15 has a correspondence clause), but 1013/2010 was itself
   repealed with effect from 1 January 2014 by Implementing Regulation (EU) 2017/1756, without a
   clause, because capacity ceilings are now in Annex II to Regulation (EU) No 1380/2013. The
   fisheries control reform (EU) 2023/2842 replaces Art. 38 with a reference to Art. 22 of 1380/2013,
   but only from 10 January 2028 (Art. 7(7) of 2023/2842).
6. **CAP Strategic Plans Regulation (EU) 2021/2115, Art. 3, point (14)** defines "support rate" for
   financial instruments by reference to the gross grant equivalent "as defined in Article 2,
   point (20), of Commission Regulation (EU) No 702/2014". That block exemption regulation expired
   on 31 December 2022 (and on 31 December 2025 for aid under Regulation 1305/2013); it was replaced
   by Commission Regulation (EU) 2022/2472, whose Art. 2, point (30), contains the same definition.
   The mildest case: the definition reads the same in the successor act.

None of these cases creates a gap that a court could not close by interpretation: in each case the
successor provision is identifiable. Cases 1 and 2 are the most consequential, because the
successor is not a simple renumbering (a national definition instead of an EU one; a different THC
limit). They are drafting and maintenance defects in acts that have each been amended several times
since the cited act disappeared.

## Method

Same method as the [digital-law report](2026-12-digital-law-dangling-references.md#method): data
from the CELLAR SPARQL endpoint and CELLAR content negotiation, generated Lean dataset
(`EuLawLean/CrossRef/Data/Agriculture.lean`), checker and soundness theorems in
`EuLawLean/CrossRef/Basic.lean`, consistency checks at build time in
`EuLawLean/CrossRef/Report/Agriculture.lean` (`#guard wellFormed domain`), reviewed metadata
corrections in `tools/crossref/overrides.json` (none of which affects this domain), and manual check
of every uncovered finding.

**Source acts (20).** CAP: Strategic Plans Regulation (EU) 2021/2115, horizontal Regulation (EU)
2021/2116, CMO Regulation (EU) No 1308/2013, the 2021 reform Regulation (EU) 2021/2117, the
simplification Regulations (EU) 2024/1468 and (EU) 2025/2649 (the 2025 CAP simplification package,
19 December 2025). Food chain: organic production (EU) 2018/848, geographical indications and quality
schemes (EU) 2024/1143 (which repealed Regulation (EU) No 1151/2012), plant health (EU) 2016/2031,
official controls (EU) 2017/625, animal health law (EU) 2016/429, deforestation-free products (EU)
2023/1115, unfair trading practices Directive (EU) 2019/633. Fisheries: common fisheries policy (EU)
No 1380/2013, control system (EC) No 1224/2009 and its reform (EU) 2023/2842, technical measures
(EU) 2019/1241, EMFAF (EU) 2021/1139, IUU fishing (EC) No 1005/2008, fishing authorisations (EU)
2017/2403. The crawl reaches 582 acts and 820 edges; 54 correspondence clauses were found.

**Clause pattern.** The pattern now also recognises the wordings "References to the repealed acts",
"References to those repealed acts" and "References to the acts repealed in accordance with
paragraphs 1 and 2". They are used by Art. 53(2) of Regulation (EU) No 1169/2011 (food information),
Art. 146(2) of the Official Controls Regulation 2017/625, Art. 270(2) of the Animal Health Law
2016/429, Art. 47(2) of Implementing Regulation (EU) 2019/1715 (IMSOC) and Art. 109(3) of the Plant
Health Regulation 2016/2031. Without them the checker reported 36 uncovered references instead of
20; the 16 references they cover were checked against those clauses by hand. The change does not
alter the digital, consumer or transport datasets (regenerated and compared byte for byte).

**Extractor shared with the bulk run.** `fetch.py` now uses the clause extractor of `all.py`: it
also accepts sentences opening with "The references", "All references", "Citations and references"
or "With regard to ..., references", and it rejects "References made in this Regulation to ..."
(internal references, e.g. Art. 154(3) of 2021/2115, which the narrower pattern never reached
because the sentence opens with "The references"). Regenerating the four domains changes only this
dataset, by one clause (53 to 54): a footnote to Annex II of the Veterinary Medicinal Products
Regulation (EU) 2019/6 ("All references to Articles or to 'this Directive' in this Annex ... are to
be understood as references to Directive 2001/82/EC"), attributed to Art. 160(2) because the
extractor does not stop at annex headings. It is not a correspondence clause (it points to the
repealed Directive, not away from it), but it changes no status: the references to Directive
2001/82/EC are covered by Art. 149 of 2019/6 in any case. The 106 findings, the 20 uncovered ones
and the classification below are unchanged.

**Manual check.** For each finding we located the citation in the English text of the citing act
(CELLAR), checked the latest consolidated version and the list of amending acts recorded in CELLAR
(and the EUR-Lex notice where useful), established the status of the cited act, and looked for a
correspondence rule, including correlation tables, transitional provisions and Art. 13 of
Regulation (EU) No 182/2011 for comitology references.

## The 20 findings

Links go to EUR-Lex. "Cons." is the consolidated version checked.

| # | Citing act and provision | Cited act | Real status of the cited act | Class |
|---|---|---|---|---|
| 1 | [Reg. (EC) No 1224/2009](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32009R1224) (fisheries control), recital 46; original Art. 119 | [Dec. 1999/468/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31999D0468) (comitology) | Repealed by Reg. (EU) No 182/2011. Art. 119 was replaced by [Reg. (EU) 2023/2842](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32023R2842) and now refers to Art. 5 of 182/2011 ([cons. 10.1.2026](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02009R1224-20260110)); only the recital remains. Art. 13 of 182/2011 would redirect it anyway. | B |
| 2 | Reg. (EC) No 1224/2009, recital 28; original Art. 69(3) | [Reg. (EC) No 2508/2000](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32000R2508) (operational programmes of fishery producer organisations) | Repealed by Implementing Reg. (EU) No 1420/2013 without clause. Art. 69 was deleted with Chapter III of Title V by 2023/2842 (from 10 January 2026); only the recital remains. | B |
| 3 | Reg. (EC) No 1224/2009, recital 28; original Art. 58(5)(g) | [Reg. (EC) No 2065/2001](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32001R2065) (consumer information on fishery products) | Repealed by Implementing Reg. (EU) No 1420/2013 without clause. Art. 58(5)(g) was replaced by [Reg. (EU) No 1379/2013](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32013R1379) (reference to its Art. 35), and Art. 58 again by 2023/2842; only the recital remains. | B |
| 4 | Reg. (EC) No 1224/2009, **Art. 38(1)(c)** ([cons. 10.1.2026](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02009R1224-20260110)) | [Reg. (EC) No 1438/2003](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32003R1438) (fleet policy implementing rules) | Codified and repealed by [Reg. (EU) No 1013/2010](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32010R1013) (Art. 15: correspondence clause), itself repealed from 1 January 2014 by [Impl. Reg. (EU) 2017/1756](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32017R1756) without clause (its recital 3: the rules "are superseded" by those of Reg. 1380/2013). Art. 38 is replaced by point (36) of Art. 1 of 2023/2842 only from 10 January 2028 (Art. 7(7)). | A |
| 5 | [Reg. (EU) No 1308/2013](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32013R1308) (CMO), **Art. 181(1)** and two footnotes to Annex I ([cons. 18.8.2026](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02013R1308-20260818)) | [Reg. (EEC) No 2454/93](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31993R2454) (Customs Code implementing provisions) | Repealed from 1 May 2016 by [Impl. Reg. (EU) 2016/481](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32016R0481), which has no correspondence clause; Art. 345(3) of [Impl. Reg. (EU) 2015/2447](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32015R2447) reads references to 2454/93 through its Annex 90 only for existing authorisations. | A |
| 6 | Reg. (EU) No 1308/2013, Art. 107(1) | [Reg. (EC) No 753/2002](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32002R0753) (wine labelling) | Repealed by Reg. (EC) No 607/2009, itself repealed by Delegated Reg. (EU) 2019/33. Art. 107(1), headed "Existing protected wine names", protects automatically the names listed under the old acts: the reference identifies a closed historical set and has to name the repealed act. Sound. | C |
| 7 | Reg. (EU) No 1308/2013, recitals 51 and 183 | [Reg. (EC) No 73/2009](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32009R0073) (direct payments 2009) | Repealed by Reg. (EU) No 1307/2013, itself repealed by 2021/2115 without clause. Cited only in recitals explaining the hops and nuts measures. | B |
| 8 | Reg. (EU) No 1308/2013, recital 196; original Art. 226 | [Interinstitutional Agreement of 2 December 2013](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32013Q1220(01)) on budgetary discipline | Replaced by the Interinstitutional Agreement of 16 December 2020; no clause. Art. 226 (crisis reserve) was deleted by point (69) of Art. 1 of [Reg. (EU) 2021/2117](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32021R2117) from 1 January 2023; only the recital remains. | B |
| 9 | Reg. (EU) No 1308/2013, **Art. 189(1)(a) and (b)** ([cons. 18.8.2026](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02013R1308-20260818)) | [Reg. (EU) No 1307/2013](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32013R1307) (direct payments) | Repealed from 1 January 2023 by Art. 154(2) of [Reg. (EU) 2021/2115](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32021R2115), which keeps it only for claim years before 2023 and has no correspondence clause (Art. 154(3) governs only references "made in this Regulation"). THC limit 0.2 % in Art. 32(6) of 1307/2013, 0.3 % in Art. 4(4) of 2021/2115. | A |
| 10 | [Reg. (EU) No 1380/2013](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32013R1380) (CFP), recital 48 | [Dec. 2005/629/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32005D0629) (STECF) | Replaced by the [Commission Decision of 25 February 2016](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32016D0226(01)) setting up the STECF; no clause. The operative articles name the STECF without citing the Decision. | B |
| 11 | [Reg. (EU) 2016/429](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32016R0429) (animal health law), recital 6 | [Reg. (EU) No 652/2014](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32014R0652) (food chain expenditure) | Repealed from 1 January 2021 by [Reg. (EU) 2021/690](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32021R0690) (Single Market Programme), Art. 23, without clause. Recital only. | B |
| 12 | [Reg. (EU) 2018/848](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32018R0848) (organic production), **Art. 3, point (15)** ([cons. 25.3.2025](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02018R0848-20250325)); also recital 4 | Reg. (EU) No 1307/2013 | As in finding 9. The definition of "agricultural area" in Art. 4(1)(e) of 1307/2013 has no single EU-level successor: Art. 4(1) of 2021/2115 requires Member States to provide it in their CAP Strategic Plans, within the framework of Art. 4(3). | A |
| 13 | [Reg. (EU) 2021/1139](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32021R1139) (EMFAF), **Art. 34(1)** | [Reg. (EC) No 1406/2002](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32002R1406) (EMSA) | Repealed by Art. 41 of [Reg. (EU) 2025/2434](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32025R2434), in force 18 January 2026; no correspondence clause (Art. 41 is a bare repeal). Coast guard cooperation is now Art. 12 of 2025/2434. The EMFAF has no consolidated version: it was never amended. | A |
| 14 | Reg. (EU) 2021/2115, Art. 4(3)(a) and (4)(c), Art. 155(1) | [Reg. (EC) No 1257/1999](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31999R1257) (rural development 2000-2006) | Repealed by Reg. (EC) No 1698/2005 (Art. 93: clause), itself repealed by Reg. 1305/2013 (no clause in 2021/2115 for 1305/2013). The provisions deliberately cover set-aside and afforestation commitments entered into under the old acts, listed next to the current ones. Sound. | C |
| 15 | Reg. (EU) 2021/2115, Art. 4(3)(a) and (4)(c), Art. 155(1) and (2) | [Reg. (EC) No 1698/2005](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32005R1698) (rural development 2007-2013) | Repealed by Reg. (EU) No 1305/2013. Same deliberate legacy-commitment references as finding 14. Sound. | C |
| 16 | Reg. (EU) 2021/2115, Art. 79(4) | [Reg. (EU) No 1291/2013](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32013R1291) (Horizon 2020) | Repealed by Reg. (EU) 2021/695 (Horizon Europe). Art. 79(4) exempts operations that "have received" a Seal of Excellence under Horizon 2020 or under Horizon Europe: a deliberate reference to past certifications. Sound. | C |
| 17 | Reg. (EU) 2021/2115, **Art. 3, point (14)** ([cons. 18.8.2026](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02021R2115-20260818)) | [Comm. Reg. (EU) No 702/2014](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32014R0702) (agricultural block exemption) | Expired 31 December 2022, with continued application until 31 December 2025 for aid under Reg. 1305/2013 ([Comm. Reg. (EU) 2022/2472](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022R2472), Art. 51). 2022/2472 "will replace" it but has no correspondence clause; its Art. 2, point (30), defines gross grant equivalent in the same words. | A |
| 18 | [Reg. (EU) 2023/2842](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32023R2842) (fisheries control reform), Art. 1, point (41) (new Art. 41 of 1224/2009, verification of tonnage, citing class certificates) | Recorded by CELLAR as Council Reg. (EC) No 15/2009 (anti-dumping duties on PET film from India) | Metadata error: the text cites [Directive 2009/15/EC](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32009L0015) on ship inspection and survey organisations (CELEX 32009L0015, in force), which CELLAR resolved to 32009R0015. The act cited is in force. | C |
| 19 | [Reg. (EU) 2024/1468](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32024R1468) (CAP simplification), Art. 1 (new text of Art. 4(3)(a) of 2021/2115) | Reg. (EC) No 1257/1999 | Amending provision that rewrites the definition of "arable land" in 2021/2115, keeping the deliberate legacy-commitment references of finding 14. Sound (and spent once in force; CELLAR records it as a citation, not an amendment). | C |
| 20 | Reg. (EU) 2024/1468, Art. 1 | Reg. (EC) No 1698/2005 | As finding 19. | C |

## Covered references

Of the 86 covered references, 21 are spent amending provisions (10 of them in Regulation 1224/2009,
which amended the multiannual fish stock plans of 2004 to 2008) and one is a reference of 2021/2115 to Regulation
73/2009 whose repeal chain ends at 2021/2115 itself. The other 64 are redirected by correspondence
clauses, most often Art. 146(2) of the Official Controls Regulation 2017/625 (8 references of the
Animal Health Law to the veterinary checks directives and to Regulation 882/2004), Art. 99 of
Regulation 2018/1725 and Art. 94(2) GDPR (data protection), Art. 47(2) of Implementing Regulation
2019/1715 (the TRACES decisions), Art. 279 of the Financial Regulation 2024/2509, Art. 95 of
Regulation 2024/1143 (quality schemes Regulation 1151/2012) and Art. 48(1) of the CFP Regulation
1380/2013.

## Metadata issues found in CELLAR

1. **Wrong citation target.** Regulation (EU) 2023/2842 is recorded as citing Council Regulation (EC)
   No 15/2009 (32009R0015, anti-dumping duties on PET film) instead of Directive 2009/15/EC
   (32009L0015, ship inspection organisations). This is an edge error, not a status error, so
   `overrides.json` (which corrects the status of acts) cannot express it; the finding stays in the
   machine output and is classified C here.
2. **Spurious repeal relation.** CELLAR records Regulation (EU) 2019/473 (European Fisheries Control
   Agency) as repealing Regulation (EC) No 1224/2009. 2019/473 repeals only Regulation (EC)
   No 768/2005; 1224/2009 appears in its Annex I as one of the amendments of the repealed Regulation.
   No effect on the results, because 1224/2009 is correctly flagged in force.
3. **Repealed acts still flagged in force.** Regulation (EU) No 1305/2013 (rural development),
   repealed from 1 January 2023 by Art. 154(1) of 2021/2115, is flagged in force with no end of
   validity. Its Art. 32 and Annex III still apply to the designation of areas facing natural
   constraints, so the flag is defensible and we did not override it. The same holds for Regulation
   (EU) No 1306/2013 (repealed by 2021/2116, several articles continue to apply) and Council
   Regulation (EC) No 834/2007 (repealed by 2018/848, continues to apply to pending third-country
   applications). See the limitations for the consequence.
4. **No successor recorded** for Commission Regulation (EU) No 702/2014, replaced on expiry by
   Commission Regulation (EU) 2022/2472 (Art. 51(1) of the latter). Expiry is not a repeal, so the
   dataset is not wrong; the checker reports "no successor recorded".
5. **Spurious amendment relation.** CELLAR records Regulation (EU) 2025/2005 (InvestEU) as amending
   the EMFAF Regulation 2021/1139; it only cites it in a definition inserted into Regulation (EU)
   2021/523. The EUR-Lex notice of 2021/1139 lists no amending act. No effect on the results.

No new entry was added to `tools/crossref/overrides.json`: none of these issues is a confirmed error
in the in-force flag of an act.

## Limitations

The limitations of the [digital-law report](2026-12-digital-law-dangling-references.md#limitations)
apply, plus the following.

- **Partially repealed acts are not checked.** Because CELLAR flags Regulations 1305/2013, 1306/2013
  and 834/2007 as in force (item 3 above), references to them are not reported. CELLAR records
  citations of 1305/2013 by five source acts (1308/2013, 2018/848, 2024/1143, 2024/1468, 2025/2649),
  and 2021/2115 has no correspondence clause for it. Some of those references are in operative
  provisions (for instance Arts. 10 and 22 and Annex II of the Organic Regulation 2018/848, which
  refer to rural development measures under 1305/2013). We did not classify them; they are
  candidates of the same kind as findings 9 and 12. References to 1306/2013 and 834/2007 would be
  covered by Art. 104(2) of 2021/2116 and Art. 56 of 2018/848 respectively.
- **Generic clauses can be attributed too widely.** A clause such as "References to the repealed
  Regulation" is attributed to every act CELLAR records as repealed by the act containing it. In this
  domain, the covered reference of Art. 107(1) of 1308/2013 to Regulation 1493/1999 runs through
  Regulation 479/2008, which CELLAR records as last repealed by Regulation (EU) No 1144/2014; the
  clause of Art. 28 of 1144/2014 concerns Regulation 3/2008 only. The outcome is still right (the
  reference is the same deliberate grandfathering reference as finding 6), but the stated path is
  not.
- **Annexes and references added by amendments.** As in the other domains, CELLAR records citations
  of the original acts. References introduced by later amendments, or only in annexes, are found
  only when CELLAR records them (the Annex I footnotes of finding 5 were found by hand while checking
  Art. 181).
- **Classification of transitional references.** References that deliberately name a repealed act
  to identify legacy commitments, names or certifications (findings 6, 14 to 16, 19, 20) are
  classified C. A stricter reading could put some of them in B; none could be A.

## How to reproduce

```bash
lake build                                        # builds the checker, the data and the proofs
tools/crossref/report.sh agriculture              # prints the 106 findings (20 not covered)
python3 -I tools/crossref/fetch.py agriculture    # regenerates Data/Agriculture.lean from the cache
```

Cache date of the data behind this report: 10 December 2026.
