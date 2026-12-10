# eu-law-lean

Formalising European Union law in Lean 4: executable rules, machine-checked theorems about them,
and tooling that checks the EU statute book itself.

## Contents

### Air passenger rights (`EuLawLean/AirPassenger/`)

| File | What it models |
|---|---|
| `Basic.lean` | Shared vocabulary: flights, locations, disruptions, units (km, minutes, euros) |
| `Reg261.lean` | Regulation (EC) No 261/2004: scope (Art. 3), cancellation exemptions (Art. 5(1)(c)), extraordinary circumstances (Art. 5(3)), amounts (Art. 7(1)), and the *Sturgeon* case law (C-402/07, C-432/07) that grants compensation for delays of 3 hours or more |
| `Reg261/Theorems.lean` | Proofs: more delay never gives less compensation, longer flights never get less, compensation is always 0/250/400/600, out-of-scope flights get nothing, extraordinary circumstances never remove denied-boarding compensation, earlier notice never gives more |
| `Reg261/Tests.lean` | Concrete cases checked at build time |
| `Reg2026_2202.lean` | Regulation (EU) 2026/2202 amending 261/2004 (OJ 2 October 2026, applies from 23 October 2027): delay must *exceed* 3 hours, new cancellation rules, non-exhaustive list of extraordinary circumstances (Annex I), optional 50 % reduction of the 600 euro band (Art. 7(2)) |
| `Regime.lean` | Which regulation applies by scheduled departure date, and theorems comparing the two regimes (e.g. a delay of exactly 3 hours: 250 euros before, 0 after) |
| `Reg261/Rerouting.lean`, `Care.lean`, `Downgrading.lean` | Reg 261/2004 Arts. 8, 9, 10: refund or rerouting, care (meals, hotel) by delay and distance, downgrading refunds of 30/50/75 % (price per *Mennens*, C-255/15) |
| `Reg261/Extraordinary.lean` | Art. 5(3) with CJEU case law (Wallentin-Hermann, McDonagh, van der Lans, Pešková, Krüsemann, Moens, Germanwings, LE v TAP, Airhelp, KU v SATA), each with its ECLI. Proved: the defence never removes care or rerouting |
| `Reg2026_2202/` | The same rights as amended by 2026/2202: care every 2 hours of waiting, hotel capped at 3 nights in extraordinary circumstances (Art. 9(6)), self-rerouting with up to 400 % reimbursement (Art. 8(3)), the Annex list of extraordinary circumstances; `Comparison.lean` proves what changes, e.g. the Annex gives the same answer as the case law on every cause the Court has ruled on |

Modelling assumptions are written in each file's docstring. The 2026/2202 text has no transitional
provision; choosing the regime by scheduled departure date is an assumption.

### Time limits (`EuLawLean/Time/`)

| File | What it models |
|---|---|
| `Calendar.lean` | Gregorian dates, weekdays, adding days and months, with proofs of round-trip and monotonicity |
| `Reg1182_71.lean` | Regulation (EEC, Euratom) No 1182/71 on periods, dates and time limits: periods in days, weeks, months and years (Art. 3(1)-(3)), extension to the next working day (Art. 3(4)), at least two working days (Art. 3(5)). Proved: a period never ends on a weekend or public holiday, and a later event never gives an earlier end |

### Consumer law (`EuLawLean/Consumer/`)

| File | What it models |
|---|---|
| `Dir2011_83.lean` | Right of withdrawal under Directive 2011/83/EU (consolidated 27 September 2026): start of the 14-day period by contract type (Art. 9(2)), 30-day option (Art. 9(1a)), 12-month extension when the consumer was not informed (Art. 10), exceptions (Art. 16(a)-(m)), timely withdrawal (Arts. 11(2), 11a(5)). Proved: missing information never shortens the period, and the deadline is always a working day |

### Data protection (`EuLawLean/GDPR/`)

| File | What it models |
|---|---|
| `Breach.lean` | GDPR (Regulation (EU) 2016/679) personal data breaches: notification to the supervisory authority within 72 hours (Art. 33), computed in hours under Regulation 1182/71 (weekends count, no working-day extension), and communication to data subjects for high-risk breaches with the Art. 34(3) exemptions. Proved: higher risk never reduces obligations, and the Art. 34(3) exemptions never remove the Art. 33 notification |
| `LawfulBasis.lean` | Lawful bases (Art. 6(1)(a)-(f)), withdrawal of consent (Art. 7(3)), child consent with the digital age of consent in all 27 Member States (Art. 8(1)), special categories (Art. 9). Proved: a public authority performing its tasks can never rely on legitimate interests alone, and every national age is between 13 and 16 |
| `Rights.lean` | Rights of the data subject (Arts. 12, 15 to 22): reply within one month of receipt, extendable to three months if notified within the first month (Art. 12(3)), computed under Regulation 1182/71 as in EDPB Guidelines 01/2022; fees and refusals (Art. 12(5)); access, rectification, erasure (Art. 17), restriction, portability, objection, automated decisions. Proved: the deadline never exceeds three months and is a working day, a late extension notice has no effect, an objection to direct marketing always succeeds, portability never applies to legal obligation, public task or legitimate interests |
| `Fines.lean` | Administrative fines (Art. 83): EUR 10 million or 2 %, EUR 20 million or 4 % of worldwide turnover, whichever is higher; public bodies (Art. 83(7)); linked infringements (Art. 83(3)); EDPB Guidelines 04/2022 starting amounts. Proved: the cap is monotone in turnover, the Art. 83(3) total is the cap of the gravest infringement, starting amounts stay within the legal maximum |
| `Transfers.lean` | Chapter V: the 17 adequacy decisions in force on 10 December 2026 (incl. EU-US Data Privacy Framework for certified organisations, UK renewed to 2031, Brazil 2026/179), Art. 46 safeguards with the Schrems II (C-311/18) assessment, Art. 49 derogations, Art. 48. Proved: Art. 49 only without adequacy or safeguards, a transfer to a non-DPF US importer needs Art. 46 or 49 |
| `DPIA.lean` | Impact assessment (Art. 35, WP248 criteria) and prior consultation (Art. 36, 8 + 6 weeks). Proved: each Art. 35(3) case requires a DPIA, the advice deadline is at most 14 weeks |
| `OneStopShop.lean` | Main establishment, lead supervisory authority (Art. 56), cooperation (Art. 60), dispute resolution (Art. 65), urgency (Art. 66), and the procedural Regulation (EU) 2025/2518 for cases after 2 April 2027 |
| `RightsFinesTests.lean`, `TransfersTests.lean` | Concrete cases: an access request of 31 January 2027 (due Monday 1 March, as 28 February is a Sunday), fines for turnovers of EUR 100 million to 10 billion, transfers to Japan, the US, India, DPIAs, a company established in Ireland with users in France |

### Artificial intelligence (`EuLawLean/AIAct/`)

| File | What it models |
|---|---|
| `Classification.lean` | AI Act (Regulation (EU) 2024/1689, as amended by the Digital Omnibus on AI, Regulation (EU) 2026/1744): prohibited practices (Art. 5, incl. the new points (ba) and (bb)), high-risk systems (Art. 6(1)-(3), Annex III areas), transparency duties (Art. 50), general-purpose AI models and the 10^25 FLOPs systemic-risk presumption (Arts. 51-55). Proved: a prohibited practice is always classified prohibited, and profiling in an Annex III area is always high-risk |
| `Timeline.lean` | Application dates (Art. 113) and transitional rules (Art. 111), in both the original and the amended version: high-risk rules move from 2 August 2026 to 2 December 2027 (Annex III) and 2 August 2028 (Annex I). Proved: obligations, once applicable, stay applicable |
| `Tests.lean` | Concrete systems: social scoring, workplace emotion recognition, CV screening, chatbots, medical-device AI, GPAI models |
| `GPAI/Compute.lean` | Training compute after the Commission guidelines on general-purpose AI models (C(2025) 5045, revised C(2025) 7719): 6 x parameters x tokens, the hardware-based N x L x H x U, cumulative compute across phases (what counts and what does not, paras 115 to 119), the indicative 10^23 FLOP general-purpose criterion. Proved: more parameters or tokens never lower the estimate, further training never lowers cumulative compute; 70B on 15T tokens (6.3e24) is below 10^25, 400B on 15T (3.6e25) above |
| `GPAI/SystemicRisk.lean` | Arts. 51 and 52 with the threshold as a parameter (Art. 51(3); 10^25 by default, not amended as of December 2026): presumption, Commission designation and the Annex XIII criteria (10 000 EU business users presume reach), two-week notification computed under Regulation 1182/71, rebuttal, reassessment after six months (Art. 52(5)), and the guidelines' one-third rule for downstream modifiers. Proved for every threshold: lowering it or training more never removes systemic risk |
| `GPAI/Obligations.lean` | Arts. 53 to 56: baseline obligations, open-source exceptions (Arts. 53(2), 54(6)), authorised representative, systemic-risk obligations (Art. 55), codes of practice versus harmonised standards (only standards give a presumption of conformity), legacy models (Art. 111(3)), fines under Art. 101 (3 % or EUR 15 million, whichever is higher, no SME rule). Proved: systemic-risk obligations include the baseline, open source never exempts a systemic-risk model, the fine cap is monotone in turnover |
| `GPAI/Tests.lean` | An open-weight 8B model, a frontier model at 5e25, fine-tunes of a 3e25 base, a non-EU provider, a model placed on the market in June 2025 |

### Medical devices (`EuLawLean/MDR/`)

| File | What it models |
|---|---|
| `Classification.lean` | Medical Device Regulation (EU) 2017/745 (consolidated 9 November 2026), Annex VIII: implementing rules and classification rules 1 to 22, classes I, IIa, IIb, III and the Is/Im/Ir subtypes; the strictest applicable rule wins (Section 3.5). Proved: the class is the maximum over applicable rules, and rules 14, 15, 19 and 22 never lower it. About 35 devices checked against MDCG 2021-24 Rev.1 |
| `Conformity.lean` | Conformity assessment routes by class (Art. 52, Annexes IX to XI), clinical evaluation consultation (Art. 54). Proved: a notified body is fully involved for every class above I |
| `Transition.lean` | Legacy devices (Art. 120 as amended by Regulation 2023/607 and 2024/1860): placing on the market until 31 December 2027 or 2028, conditions, no sell-off date, supply interruption notice (Art. 10a) |
| `PostMarket.lean` | Post-market surveillance (Arts. 83-86): PMS report for class I, PSUR at least every two years for IIa and annually for IIb and III, submission route. Proved: a higher class never has a longer interval |
| `Vigilance.lean` | Serious incident reporting (Art. 87): 2 days for a serious public health threat, 10 days for death or unanticipated serious deterioration, 15 days otherwise, counted per MDCG 2023-3 with Regulation 1182/71; FSCA, trend reporting (Art. 88). Proved: the strictest applicable deadline applies, and a later awareness never gives an earlier deadline |
| `UDI.lean` | UDI carriers on labels (2021/2023/2025 by class) and direct marking of reusable devices two years later (Art. 123(3)(f), (g)), Eudamed registration (Art. 29). Proved: a higher class is never later |
| `PRRC.lean` | Person responsible for regulatory compliance (Art. 15): qualification routes, micro and small enterprises may have one at their disposal |
| `ClinicalInvestigation.lean` | Clinical investigations (Arts. 70-80): validation, immediate start for class I and non-invasive IIa/IIb, 45 (+20) day authorisation, PMCF notification, substantial modifications, end-of-investigation reports |
| `PostMarketTests.lean` | A knee brace, a class III hip incident with a death, a public health threat, UDI on 1 January 2024, a small company PRRC, a class IIb implant investigation |

The targeted revision proposal COM(2025) 1023 (e.g. 30 instead of 15 days for vigilance, PSUR every two years for IIb and III) is not adopted and is not modelled; the file headers describe what it would change.

### Fisheries (`EuLawLean/Fisheries/`)

| File | What it models |
|---|---|
| `LandingObligation.lean` | Common Fisheries Policy (Regulation 1380/2013) Art. 15: landing obligation, exemptions, de minimis up to 5 % (7 and 6 % in the transition), inter-species flexibility up to 9 % of the target quota, year-to-year flexibility of 10 %, undersize catches. Proved: de minimis discards at most 5 % after the transition, banking and borrowing within 10 % |
| `Quotas.lean` | Allocation keys and quota exchanges (Arts. 16-17), and deductions for overfishing under the Control Regulation (1224/2009 as amended by 2023/2842) Art. 105: factors 1.0 to 2.0 by band, extra 1.5 factor, 100-tonne rule. Proved: the deduction is at least the overfishing and monotone in it |
| `Control.lean` | Logbook tolerance margins (Art. 14), point system for serious infringements (Art. 92: suspensions at 18, 36, 54, 72 points, withdrawal at 90), application dates of Regulation 2023/2842 |
| `Tests.lean` | About 80 scenarios: deductions, flexibilities, tolerances, points |

### Tax: administrative cooperation (`EuLawLean/Tax/DAC/`)

| File | What it models |
|---|---|
| `DAC6.lean` | Directive 2011/16/EU (consolidated 1 January 2026) Art. 8ab and Annex IV: the 20 hallmarks, the main benefit test, cross-border arrangements, who files, 30-day deadlines (with and without Regulation 1182/71), and legal professional privilege in three successive regimes: DAC6, after *Orde van Vlaamse Balies* (C-694/20) and *Belgian Association of Tax Lawyers* (C-623/22), and after DAC8. Proved: hallmarks under the main benefit test are never reportable without it, hallmark C.1(a) is reportable on its own |
| `DAC7.lean` | Platform operators (Annex V): excluded sellers (fewer than 30 sales of goods and at most EUR 2 000), reporting by 31 January. Proved: a goods seller is reportable iff at least 30 sales or more than EUR 2 000 |
| `DAC8.lean` | Crypto-asset service providers (Annex VI): reportable assets, retail payments over USD 50 000, exchange deadline |

### Tax: VAT (`EuLawLean/Tax/VAT/`)

| File | What it models |
|---|---|
| `Rates.lean` | VAT Directive 2006/112/EC as amended by 2022/542: standard rate at least 15 % (Art. 97), reduced rates and Annex III (Art. 98), zero rates for at most 7 points, transition dates (Arts. 105a, 105b), and the 2026 standard rates of the 27 Member States. Proved: every 2026 rate is at least 15 % |
| `PlaceOfSupply.lean` | Arts. 44, 45, 58 and the EUR 10 000 EU-wide threshold (Art. 59c), distance sales (Art. 33), OSS and IOSS (EUR 150), platform rules (Arts. 14a, 28a) and the VAT in the Digital Age timeline (Directive 2025/516, 2025 to 2035). Proved: below the threshold B2C electronic services are taxed where the supplier is, above it where the customer is, and once crossed it stays crossed for the year |
| `SME.lean` | Small-business exemption (Arts. 284, 288a as amended by 2020/285): national threshold at most EUR 85 000, cross-border exemption up to EUR 100 000 of EU turnover, 10 % tolerance. Proved: nobody above EUR 100 000 is ever exempt |
| `Basic.lean`, `Tests.lean` | Member States and sources; a French e-book seller selling to German consumers, Spanish B2B consulting for an Italian client, a small Austrian business |

### Tax: global minimum tax (`EuLawLean/Tax/Pillar2/`)

| File | What it models |
|---|---|
| `TopUpTax.lean` | Pillar Two, Directive (EU) 2022/2523 (unamended; the OECD side-by-side package of 5 January 2026 applies through Art. 32 and Commission Notice C/2026/253): effective tax rate, top-up tax percentage, substance-based income exclusion with the Art. 48 transitional rates (EU "beginning from 31 December" reading, OECD reading for comparison), qualified domestic top-up tax credit, IIR and UTPR allocation. Exact rational arithmetic, one final rounding. Proved: no top-up tax at an ETR of 15 % or more, top-up tax at most 15 % of income, decreasing in covered taxes and carve-outs, never negative after the domestic tax, UTPR shares sum to 100 % |
| `Scope.lean` | EUR 750 million revenue test (Art. 2), excluded entities, de minimis (Art. 30), initial phase (Art. 49), delayed application (Art. 50), transitional CbCR and side-by-side safe harbours, DAC9 filing deadlines |
| `Tests.lean` | A jurisdiction taxed at 9 % with EUR 100 million profit in 2026 (top-up tax EUR 5 656 800), a jurisdiction at 16 %, IIR at 80 % ownership, a group at EUR 700 million |

### Agriculture: common market organisation (`EuLawLean/Agriculture/CMO/`)

| File | What it models |
|---|---|
| `Intervention.lean` | Public intervention under Regulation 1308/2013 (consolidated 18 August 2026) with the figures of Council Regulation 1370/2013: reference thresholds (e.g. cereals EUR 101.31/t, skimmed milk powder EUR 169.80/100 kg), periods, fixed price versus tender, quantity limits (3 million t wheat, 50 000 t butter, 109 000 t SMP). Proved: no buying-in price ever exceeds the threshold, fixed-price quantities stay within the limit |
| `MarketingStandards.lean` | Annex VII sales descriptions: spreadable fats (proved mutually exclusive), reserved milk names, wine and liqueur wine alcohol limits, and the "alcohol-free" / "reduced alcohol" terms from 19 September 2027 (Regulation 2026/471). The proofs expose a labelling gap: a partially de-alcoholised wine less than 30 % below its category minimum gets no term |
| `Contracts.lean` | Written contracts (Arts. 148, 168), before and after 19 August 2028 (Regulation 2026/1739) |
| `ExceptionalMeasures.lean` | Market disturbance and crisis measures (Arts. 219-222) |
| `Tests.lean` | Concrete intervention offers, spreads, wines and contracts |

### Agriculture: CAP direct payments (`EuLawLean/Agriculture/CAP/`)

| File | What it models |
|---|---|
| `DirectPayments.lean` | CAP Strategic Plans Regulation 2021/2115 (consolidated 18 August 2026, as amended by 2024/1468 and 2025/2649): optional capping at EUR 100 000 and degressivity above EUR 60 000 with the labour cost deduction (Art. 17), active farmers, minimum requirements, small farmers up to EUR 3 000 from 2026 (Art. 28), redistributive support, young farmers. Proved: the payment never decreases as the gross amount rises, capping bounds, the first EUR 60 000 is never reduced |
| `Conditionality.lean` | GAEC 1 to 9 and SMRs (Annex III) by claim year, exemptions (farms up to 10 ha, small farmers, organic farms, GAEC 7 up to 30 ha), penalties under Regulation 2021/2116 Art. 85 and Delegated Regulation 2022/1172 (3 % negligence, up to 10 % grave, at least 15 % intentional). Proved: exempt farms are never penalised, intentional is never lighter than negligent |
| `Tests.lean` | About 80 checks, e.g. a 120 ha farm with EUR 150 000 of basic income support and EUR 30 000 of labour costs |

### Consumer guarantees (`EuLawLean/Consumer/`)

| File | What it models |
|---|---|
| `Dir2019_771.lean` | Sale of Goods Directive 2019/771 as amended by the Right to Repair Directive 2024/1799: conformity (Arts. 5-8), liability period with Member State options and the 12-month extension after repair (Art. 10, incl. 2a, 5a, 6, for contracts from 31 July 2026), burden of proof (Art. 11), notification (Art. 12), remedies and information duty (Art. 13). Proved: at least 2 years (1 for agreed second-hand), at least 3 years after a repair, no termination without an Art. 13(4) ground or for a minor lack of conformity |
| `Dir2019_770.lean` | Digital Content Directive 2019/770: single and continuous supply (Art. 11), updates (Art. 8(2)), burden of proof (Art. 12), remedies (Art. 14) |
| `GuaranteeTests.lean` | Sourced table of national choices (DE, FR, ES, PT, SE, IE, NL, FI) with lawfulness checks, dated tests for both directives |

### Social security coordination (`EuLawLean/Social/`)

| File | What it models |
|---|---|
| `SocialSecurity.lean` | Regulations 883/2004 and 987/2009 as amended by Regulation 2026/2359 (both versions, chosen by date; the posting and unemployment changes apply from 2 November 2028): applicable legislation (Arts. 11 to 13 and 16, the 25 % indicator of Art. 14(8) of 987/2009, the cross-border telework Framework Agreement), aggregation (Art. 6), pro rata pensions (Art. 52) and the one-year rule (Art. 57), export of unemployment benefits (Art. 64) and frontier workers (Art. 65). Proved: exactly one applicable legislation, postings up to 24 months keep the sending State, pro rata amount never above the theoretical amount |
| `SocialSecurityTests.lean` | French resident working 30/70 for a German employer, telework below 50 %, multiple employers, postings (18, 24, 30 months, 2028 rules), Italy/Spain pro rata pension with a short Austrian period, Belgium/Netherlands and Luxembourg frontier workers |

### Institutions: Council voting (`EuLawLean/Institutions/`)

| File | What it models |
|---|---|
| `Voting.lean` | Council voting rules: qualified majority (Art. 16(4) TEU), Art. 238(1)-(4) TFEU (reinforced qualified majority, partial participation with the blocking minority of 35 % plus one member, simple majority, unanimity with abstentions), Ioannina compromise (Decision 2009/857/EC Art. 4). Proved: adding a vote in favour never turns adoption into rejection |
| `Population2026.lean` | The 27 Member States and the Council population figures for 2026 (Decision 2025/2427) and 2027 (Decision 2026/2607) |
| `Theorems.lean` | The 15-State condition is redundant with 27 members, three States can never block, Germany, France and Italy together cannot block, smallest blocking coalitions, Ioannina triggers |
| `PowerIndices.lean` | Computations: blocking coalitions of four States (2026 vs 2027), Banzhaf and Shapley-Shubik power indices |
| `Tests.lean` | Stylised votes: around the 35 % line, enhanced cooperation with 24 participants, reinforced majority, unanimity, simple majority |

### Digital: cybersecurity and data (`EuLawLean/Digital/`)

| File | What it models |
|---|---|
| `NIS2.lean` | NIS2 Directive 2022/2555: size test, Annex I/II sectors, scope (Art. 2), essential vs important entities (Art. 3), incident reporting deadlines of 24 h, 72 h and one month (Art. 23(4), with Regulation 1182/71), fine floors (Art. 34), significant incidents under Implementing Regulation 2024/2690. Proved: every entity in scope is essential or important, never both; growing never lowers the class |
| `DORA.lean` | DORA Regulation 2022/2554: major incident classification (Delegated Regulation 2024/1772), reporting time limits (Delegated Regulation 2025/301 Art. 5: 4 h / 24 h initial, 72 h intermediate, one-month final, weekend relief and its exclusions), with counterexamples showing the deadlines are not monotone in awareness time |
| `NIS2DORATests.lean` | About 100 checks: classification paths, size boundaries, deadlines across weekends and holidays, fines, thresholds |
| `CRA.lean` | Cyber Resilience Act, Regulation 2024/2847 as amended by Regulation 2025/327: product classes (Annexes III and IV), conformity routes (Art. 32), reporting in 24 h, 72 h, 14 days and one month (Art. 14), application dates, support period, fines (Art. 64). Proved: a stricter class never gets a route a weaker class could not use |
| `DataAct.lean` | Data Act, Regulation 2023/2854: access (Art. 4), compensation cap (Art. 9), unfair terms (Art. 13), exceptional need (Chapter V), switching of cloud services (Arts. 23-31). Proved: switching charges are zero from 12 January 2027, the transition never exceeds seven months |
| `CRADataTests.lean` | Worked cases for both |

### Digital: markets and services (`EuLawLean/Digital/`)

| File | What it models |
|---|---|
| `DMA.lean` | Digital Markets Act, Regulation 2022/1925: gatekeeper presumptions (Art. 3(2)), averaging of user numbers (Annex), notification, designation (45 working days), compliance and review deadlines, fine caps (Art. 30: 10 %, 20 % for a repeat within 8 years, 1 %), periodic penalties (Art. 31), the 23 designated core platform services of 7 gatekeepers. Proved: the presumption is monotone in every metric, fine caps |
| `DSA.lean` | Digital Services Act, Regulation 2022/2065: the 45 million threshold (Art. 33, adjustment not triggered), publication dates, designation timing, obligations by section with the micro and small enterprise exemptions, supervisory fee cap (0.05 %), fines (6 %, 1 %), periodic penalties, the 28 designated platforms and search engines. Proved: exemptions never apply to very large platforms, obligations never decrease with designation or size |
| `DMADSATests.lean` | Tests with real-world-like data |

### Competition (`EuLawLean/Competition/`)

| File | What it models |
|---|---|
| `MergerThresholds.lean` | EU Merger Regulation 139/2004 Art. 1(2) and 1(3): EU dimension thresholds and the two-thirds rule. Proved: the thresholds are monotone in turnover, but EU dimension is not (a concrete counterexample where every turnover rises and the deal loses EU dimension) |
| `Turnover.lean` | Art. 5: turnover of ordinary undertakings, credit institutions and insurers, group aggregation, joint ventures, staggered transactions within two years |
| `MergerProcedure.lean` | Working days under Implementing Regulation 2023/914 with the 2026-2027 Commission holidays, Phase I and Phase II deadlines (Art. 10: 25/35, 90 to 125 working days), referrals (Art. 4(5), Art. 22 after Illumina/Grail C-611/22 P), simplified procedure |
| `DeMinimisNotice.lean` | De minimis Notice 2014/C 291/01: 10 %, 15 % and 5 % thresholds, two-year tolerance, hardcore restrictions excluded |
| `StateAidDeMinimis.lean` | State aid de minimis Regulations 2023/2831 (EUR 300 000) and 2023/2832 (services of general economic interest, EUR 750 000): rolling three-year window, whole aid lost above the ceiling, no gain from splitting grants |
| `Tests.lean` | Realistic deals, deadlines around Easter and Christmas, de minimis cases |

### Social: driving and working time (`EuLawLean/Social/`)

| File | What it models |
|---|---|
| `DrivingTime.lean` | Regulation 561/2006 as amended by 2020/1054 and 2024/1258: activity logs and a checker for driving limits (Art. 6: 9 h, 10 h twice a week, 56 h, 90 h over two weeks), breaks (Art. 7), daily and weekly rests (Art. 8: reduced, split, multi-manning, 12-day derogation, two reduced rests in international goods transport, compensation, no regular weekly rest in the cab, return home every four weeks) and Art. 12 extensions. Proved: recording driving as other work never creates an infringement |
| `WorkingTime.lean` | Working Time Directive 2003/88/EC with on-call and stand-by time (SIMAP, Jaeger, Matzak): daily and weekly rest, breaks, 48-hour average over reference periods, night work, recording duty (CCOO), paid leave and carry-over (KHS, Neidel, Max-Planck). Proved: less work never creates an infringement of the 48-hour average |
| `WorkTimeTests.lean` | Realistic weeks: two maximum driving weeks in a row exceed 90 hours, split breaks, international rest patterns; hospital on-call, firefighter stand-by, night shifts, leave carry-over |

### Institutions: access to documents (`EuLawLean/Institutions/`)

| File | What it models |
|---|---|
| `AccessToDocuments.lean` | Regulation 1049/2001 (never amended; the 2008 recast proposal was withdrawn in 2025): beneficiaries, absolute and relative exceptions with overriding public interest, emissions rule of the Aarhus Regulation (Art. 6(1)), Turco, Bavarian Lager, IFAW, partial access, 30-year limit, sensitive documents, general presumptions of confidentiality, time limits in working days (Arts. 7, 8), silence as refusal. Proved: absolute exceptions never yield to the public interest, partial access always releases at least as much, each stage takes 15 to 30 working days |
| `AccessToDocumentsTests.lean` | Realistic requests (legal opinions, lobby minutes, emissions data, Member State letters, old and classified documents) and deadlines with Commission holidays |

### Institutions: comitology (`EuLawLean/Institutions/`)

| File | What it models |
|---|---|
| `Comitology.lean` | Comitology Regulation 182/2011 (never amended; the 2017 reform proposal was withdrawn in 2025): advisory procedure, examination procedure with weighted qualified majority for and against (reusing `Voting.lean`), "no opinion" rules (Art. 5(4), 5(5)), appeal committee, exceptional and immediately applicable acts, scrutiny, time limits. Proved: no adoption after a negative opinion without the appeal committee, "no opinion" is exactly the gap between a qualified majority for and against, outcomes are monotone in the votes |
| `ComitologyTests.lean` | The 2023 glyphosate appeal committee vote (press-reported breakdown, 2026 populations) and what the withdrawn proposal would have changed, stylised votes, time limits |

### Competition: antitrust (`EuLawLean/Competition/`)

| File | What it models |
|---|---|
| `Antitrust.lean` | Regulation 1/2003 (revision not yet proposed): legal exception system for Arts. 101 and 102 TFEU, burden of proof, relationship with national law (Art. 3), Commission decisions and commitments (Arts. 7 to 10), cooperation in the competition network (Art. 11) |
| `Fines.lean` | Fine caps of 10 % and 1 % (Art. 23), liability of associations, periodic penalties (Art. 24), limitation with interruption, suspension and the absolute limit (Art. 25), the 2006 Fining Guidelines, leniency bands and settlement. Proved: the final fine never exceeds the cap, an earlier leniency applicant never gets a smaller reduction, interruptions never shorten the limitation period |
| `AntitrustTests.lean` | Stylised cases with invented figures: a trucks-like cartel with immunity, leniency and settlement, an association, limitation scenarios |

### Coverage (`COVERAGE.md`)

What remains to formalise: all 1,997 basic regulations and directives of the Parliament and Council or of the Council in force on 10 December 2026 (plus 7,580 Commission acts counted separately), grouped by chapter of the Directory of EU legislation in force, with a status per act (22 formalised, 15 partial; acts whose cross-references were only checked count as to do) and the 30 most cited acts still to do. Generated by `python3 -I tools/coverage/coverage.py`.

### Environment: nature protection (`EuLawLean/Environment/`)

| File | What it models |
|---|---|
| `Natura2000.lean` | Habitats Directive 92/43/EEC: Natura 2000 sites, screening and appropriate assessment (Art. 6(3); Waddenzee, People Over Wind, Briels), derogation for imperative reasons with the stricter rules for priority sites (Art. 6(4)), presumption for renewable energy plants (Directive 2018/2001 Art. 16f). Proved: a project with an adverse effect on site integrity can only be authorised through Art. 6(4) |
| `Species.lean` | Annex listings by population, dated, for the wolf (before and after Directive 2025/1237), brown bear, lynx, Iberian lynx, otter, beaver, golden jackal and pine marten; strict protection (Art. 12), management (Art. 14; ASCEL, C-629/23), derogations (Art. 16; Tapiola, C-601/22), reporting |
| `Birds.lean` | Birds Directive 2009/147/EC: Annex I and special protection areas (Art. 4), general protection (Art. 5), derogations (Art. 9) |
| `Tests.lean` | Wind farm near a special protection area, road through a priority habitat, wolf culls before and after the 2025 amendment, Tapiola, Tyrol, Estonian wolves, bear removal |

### Chemicals: REACH (`EuLawLean/Chemicals/`)

| File | What it models |
|---|---|
| `Registration.lean` | REACH Regulation 1907/2006 (consolidated 22 June 2026; the planned revision was dropped in April 2026): one-tonne registration duty, tonnage bands and Annex VII to X information requirements, chemical safety report from 10 tonnes, phase-in deadlines, no data no market. Proved: duties are monotone in tonnage and requirements are cumulative across bands |
| `Articles.lean` | Substances of very high concern (Art. 57), candidate list, communication in articles above 0.1 % (Art. 33, per component after C-106/14 O5A), notification (Art. 7(2)) |
| `Authorisation.lean` | Annex XIV entries with sunset and application dates, permission to use (Art. 56(1)) |
| `Restrictions.lean` | Annex XVII entries 51 and 52 (phthalates), 63 (lead), 78 (microplastics, as amended in 2026), 82 (PFAS in firefighting foams) |
| `Tests.lean` | Illustrative cases with real substances |

### Banking resolution (`EuLawLean/Banking/`)

| File | What it models |
|---|---|
| `Waterfall.lean` | Creditor hierarchy (BRRD Arts. 48 and 108, before and after the 2026 crisis management reform, Directive 2026/806), loss waterfall, covered deposits excluded, pro rata within a class, no creditor worse off. Proved: losses are conserved and a junior class is fully used before a senior one takes any loss |
| `Resolution.lean` | Single Resolution Mechanism Regulation 806/2014 as amended by Directive 2024/1174 and Regulation 2026/808 (from 11 May 2028): conditions for resolution (Art. 18), failing or likely to fail, public interest test before and after the reform, resolution tools (Art. 22) |
| `Funding.lean` | Fund only after 8 % bail-in and at most 5 % of total liabilities and own funds (Art. 27(7)), deposit guarantee scheme bridge after the reform, MREL calibration and floors, Single Resolution Fund target and contribution caps |
| `Tests.lean` | Stylised resolutions with an invented balance sheet: a sale like Banco Popular, an open-bank bail-in with compensation, the Fund blocked or capped, a mid-size bank with the deposit guarantee bridge |

### Cross-reference checker (`EuLawLean/CrossRef/`, `tools/crossref/`)

Finds references in acts in force that point to acts no longer in force, and classifies them:
covered by a correspondence clause (e.g. GDPR Art. 94(2), NIS2 Art. 44), harmless, annulled or
declared invalid by the Court of Justice, or not covered. Four domains, each a list of source acts
(`DOMAINS` in `tools/crossref/fetch.py`):

| Domain | Source acts | Acts reached | Citation edges | Findings | Not covered |
|---|---|---|---|---|---|
| `digital` (EU digital law) | 20 | 242 | 458 | 62 | 9 |
| `consumer` (EU consumer law) | 14 | 123 | 197 | 35 | 6 |
| `transport` (passenger rights) | 9 | 61 | 66 | 20 | 3 |
| `agriculture` (CAP, food chain, fisheries) | 20 | 582 | 820 | 106 | 20 |

- `tools/crossref/fetch.py` pulls metadata from the Publications Office CELLAR SPARQL endpoint and
  act texts via CELLAR content negotiation, caches them in `tools/crossref/data/`, applies the
  reviewed corrections of `tools/crossref/overrides.json`, and generates
  `EuLawLean/CrossRef/Data/<Domain>.lean`.
- `tools/crossref/overrides.json` corrects known CELLAR errors (in-force flags, repeals not yet
  reflected in the flag, annulments by the Court of Justice). Each entry has a reason and a source
  URL. The script also prints acts flagged in force although CELLAR records an explicit repeal of
  them, as candidates for review (most are partial repeals).
- `EuLawLean/CrossRef/Basic.lean` defines the checker and the `Domain` structure and proves their
  soundness (the theorems are generic, so they hold for every domain).
- `EuLawLean/CrossRef/Report.lean` formats a report; `EuLawLean/CrossRef/Report/<Domain>.lean`
  checks each dataset at build time (`#guard`) and prints its findings.

```bash
python3 -I tools/crossref/fetch.py [digital|consumer|transport|agriculture]   # re-extract (default: all; --refresh bypasses the cache)
tools/crossref/report.sh [digital|consumer|transport|agriculture]             # print a report (default: digital)
```

Manual checks of the uncovered findings against the published texts (index:
[`reports/README.md`](reports/README.md)):
[digital law](reports/2026-12-digital-law-dangling-references.md),
[consumer law](reports/2026-12-consumer-law-dangling-references.md),
[passenger rights](reports/2026-12-transport-dangling-references.md).

Known limitations: CELLAR citation edges reflect acts as adopted, not consolidated texts, and
largely omit annexes; in-force flags can be wrong (known errors are corrected by overrides);
correspondence clauses are detected by text pattern, so horizontal rules such as Art. 13 of
Regulation 182/2011 are missed.

## Build

Requires [elan](https://github.com/leanprover/elan). No Mathlib dependency.

```bash
lake build
```

## License

Apache License 2.0, see `LICENSE`.
