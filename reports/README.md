# Reports

Public reports produced with the tooling in this repository. Each report states the date of the
data it relies on and how to reproduce it.

| Date | Report | Summary |
|---|---|---|
| December 2026 | [Dangling references in EU digital law](2026-12-digital-law-dangling-references.md) | Manual check of the 20 references from in-force EU digital-law acts to acts no longer in force with no correspondence clause: 2 genuine stale references in operative provisions (Cybersecurity Act Arts. 24(2) and 32; E-Commerce Directive Art. 4(2)), 6 in recitals or spent provisions, 12 false positives (11 caused by CELLAR flagging the SME Recommendation 2003/361/EC as not in force). With the metadata overrides added later, the checker reports 9 uncovered references (2 A, 6 B, 1 C). |
| December 2026 | [Dangling references in EU consumer law](2026-12-consumer-law-dangling-references.md) | 14 consumer-law acts, 35 references to acts no longer in force, 6 uncovered: no genuine stale reference in force, 5 in recitals or already replaced by amendment (including the references of the Package Travel and Omnibus Directives to the discontinued ODR platform, stale from July 2025 to January 2026), 1 false positive. Also documents spurious "implicit repeal" relations and missing annex citations in CELLAR. |
| December 2026 | [Dangling references in EU passenger rights law](2026-12-transport-dangling-references.md) | 9 passenger-rights and carrier-liability acts, 20 references to acts no longer in force, 3 uncovered: no genuine stale reference, 1 in a recital (Regulation 1177/2010 citing a competition regulation repealed before its adoption), 2 false positives (including Regulation 785/2004 still naming the 1999 comitology Decision, redirected by Art. 13 of Regulation 182/2011). |
