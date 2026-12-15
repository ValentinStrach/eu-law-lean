import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Finance.MarketAbuse

/-!
# Criminal Sanctions for Market Abuse Directive 2014/57/EU (CSMAD)

Directive 2014/57/EU of the European Parliament and of the Council of 16 April 2014 on criminal
sanctions for market abuse (market abuse directive), OJ L 173, 12.6.2014, p. 179,
ELI <http://data.europa.eu/eli/dir/2014/57/oj>.

## Version used

Original text 32014L0057, read on CELLAR on 11 December 2026. CELLAR records no amending act
and no corrigendum, and the act was never consolidated: the original text is the text in force
on 11 December 2026. The Directive refers to Regulation (EU) No 596/2014 (MAR), modelled in
`EuLawLean.Finance.MarketAbuse` as amended by the Listing Act (Regulation (EU) 2024/2809); the
references are read as dynamic (see Assumptions).

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1(2): scope as in MAR Art. 2(1) (regulated market, MTF, OTF, linked instruments such as
  credit default swaps and contracts for difference; auctions of emission allowances);
  Art. 1(3): buy-back programmes and stabilisation under MAR Art. 5, and the public policy
  exemptions of MAR Art. 6(1) to (4), are outside the Directive; Art. 1(4): spot commodity
  contracts (not wholesale energy products), instruments affecting spot contracts and
  benchmarks only for Art. 5; Art. 1(5): on or off a trading venue.
* Art. 2(4): inside information as in MAR Art. 7(1) to (4) (`MarketAbuse.Information.isInside`);
  Art. 2(6) benchmark and Art. 2(7) accepted market practice by reference to MAR.
* Art. 3(1): insider dealing, recommending or inducing are criminal offences at least in serious
  cases and when committed intentionally; Art. 3(2), (4), (5): use by acquisition or disposal,
  by cancelling or amending an order, by a bid in an emission allowance auction; Art. 3(3):
  members of bodies, shareholders, employment or duties, criminal activities, and any other
  person who KNOWS that it is inside information (MAR Art. 8(4): knows or ought to know);
  Art. 3(6): recommending or inducing; Art. 3(7): using a recommendation knowing it is based on
  inside information; Art. 3(8): legitimate behaviour under MAR Art. 9.
* Art. 4(1), (2): unlawful disclosure, except in the normal exercise of an employment,
  profession or duties, including a market sounding complying with MAR Art. 11(1) to (8);
  Art. 4(3): the persons of Art. 3(3); Art. 4(4): onward disclosure of a recommendation known
  to be based on inside information; Art. 4(5): freedom of the press and of expression.
* Art. 5(1), (2)(a) to (d): market manipulation; (a) unless legitimate reasons and conformity
  with an accepted market practice; (c) dissemination only where an advantage or profit is
  derived (MAR Art. 12(1)(c): knew or ought to have known).
* Art. 6(1): inciting, aiding and abetting the offences of Art. 3(2) to (5), Art. 4 and Art. 5;
  Art. 6(2): attempt of the offences of Art. 3(2) to (5) and (7) and Art. 5 (not Art. 4, not
  Art. 3(6)); Art. 6(3): Art. 3(8) applies mutatis mutandis.
* Art. 7(2): a maximum term of imprisonment of at least four years for Arts. 3 and 5;
  Art. 7(3): at least two years for Art. 4; Art. 7(1): effective, proportionate and dissuasive
  criminal penalties for Arts. 3 to 6.
* Art. 8(1): liability of legal persons for offences committed for their benefit by a person
  with a leading position (power of representation, authority to take decisions, authority to
  exercise control); Art. 8(2): lack of supervision or control making the offence possible by
  a person under its authority; Art. 8(3): natural persons remain prosecutable.
* Art. 9: criminal or non-criminal fines are mandatory; (a) to (e) optional sanctions.
* Art. 10(1): jurisdiction on territory (in whole or in part) and over nationals at least where
  the act is an offence where committed; Art. 10(2): further jurisdiction (habitual residence,
  legal person established in the territory), notified to the Commission.
* Art. 11: training of judges, prosecutors, police, judicial staff and competent authorities.
* Art. 12: Commission report by 4 July 2018.
* Art. 13(1): transposition by 3 July 2016 and application from that date, subject to MAR
  (applicable from 3 July 2016, MAR Art. 39(2)).
* Art. 14: entry into force on the twentieth day after publication (12 June 2014), so
  2 July 2014. Art. 15: addressed to the Member States.
* Recitals 29 to 31: the United Kingdom does not take part and is not bound (it left the Union
  on 31 January 2020 in any case); Ireland notified its wish to take part (Protocol No 21);
  Denmark is not bound (Protocol No 22).
* Recitals 11 and 12: examples of serious cases (used as non-binding indicators).

## CJEU case law

* C-229/24 (16 April 2026), operative part read on CELLAR: for information to have been made
  public and thereby to have ceased being inside information under MAR Art. 7(1)(a), public
  disclosure must have taken place as required by MAR Art. 17 and Art. 2(1) of Implementing
  Regulation (EU) 2016/1055. The Directive takes the definition from MAR (Art. 2(4)); the MAR
  field `madePublic` is read in that sense (`no_offence_on_public_information`).
* C-596/16 Di Puma (20 March 2018), operative part read on CELLAR: it interprets Art. 14(1) of
  Directive 2003/6/EC with Art. 50 of the Charter (ne bis in idem after a final criminal
  acquittal), not this Directive; cited only as background to recital 23. Not modelled.

## Not modelled

The national meaning of "serious cases" (recitals 11 and 12 give examples only), the content of
"effective, proportionate and dissuasive" penalties (Art. 7(1), Art. 9), the investigative tools
(recital 18), ne bis in idem (recital 23), Art. 13(2) communication of national provisions. The
qualitative elements of the offences (possession, use, false or misleading signal, deception)
are Boolean inputs.

## Assumptions

* References to MAR are dynamic: Art. 4(2) "market sounding made in compliance with Article
  11(1) to (8)" covers the Art. 11(4) conditions (`MarketAbuse.Sounding.safeHarbour`) and the
  Art. 11(1a) bond negotiations with qualified investors from 4 December 2024.
* Art. 3(8): the Art. 9 MAR defence applies to every use in Art. 3(2), (4) and (5), as in MAR,
  and is defeated where an illegitimate reason is established (MAR Art. 9(6)).
* Art. 4(5): where the protection of the freedom of the press or of expression requires it,
  the disclosure is not punishable; that assessment is a Boolean input.
* Art. 7(2) and (3) fix floors on the national maximum term of imprisonment, not minimum
  sentences; they are read as applying to the offences of Arts. 3, 4 and 5 themselves, and not
  to inciting, aiding and abetting or attempt under Art. 6, which are covered by Art. 7(1) only.
  Art. 7(2) covers Art. 3(6) and (7) as offences "referred to in Article 3".
* Art. 1(3): the exclusions apply only where the trading complies with MAR Arts. 5 and 6; the
  input lists the exclusions whose conditions are met.
* Minimum harmonisation: the model states what a Member State must criminalise; national law
  may go further (recital 21: recklessness or serious negligence for manipulation).
* Terms of imprisonment are in months (four years = 48, two years = 24).
-/

namespace EuLaw.Finance.MarketAbuseSanctions

open EuLaw.Time

/-! ## Dates (Arts. 12 to 14) -/

/-- Art. 14: publication in the Official Journal, OJ L 173, 12.6.2014, p. 179. -/
def published : Date := ⟨2014, 6, 12⟩

/-- Art. 14: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 14: the Directive entered into force on 2 July 2014. -/
theorem inForce_eq : inForce = ⟨2014, 7, 2⟩ := by decide

/-- Art. 14: the Directive and MAR (published in the same Official Journal) entered into force on
    the same day. -/
theorem inForce_eq_mar : inForce = MarketAbuse.inForce := by decide

/-- Art. 13(1): transposition deadline and date from which the national measures apply. -/
def transposition : Date := ⟨2016, 7, 3⟩

/-- Art. 13(1), second subparagraph: application is tied to MAR, which applies from
    3 July 2016 (MAR Art. 39(2)): both dates coincide. -/
theorem transposition_eq_mar : transposition = MarketAbuse.application := rfl

/-- Art. 12: date by which the Commission reports on the functioning of the Directive. -/
def reportDue : Date := ⟨2018, 7, 4⟩

/-- Arts. 12 to 14: entry into force, then transposition, then the report. -/
theorem dates_ordered : inForce < transposition ∧ transposition < reportDue := by decide

/-- Art. 13(1): the national measures apply on date `d`. -/
def nationalMeasuresApply (d : Date) : Bool := decide (transposition ≤ d)

/-- Art. 13(1): once applicable, the national measures stay applicable. -/
theorem nationalMeasuresApply_mono {a b : Date} (h : a ≤ b)
    (ha : nationalMeasuresApply a = true) : nationalMeasuresApply b = true := by
  simp only [nationalMeasuresApply, decide_eq_true_eq] at ha ⊢
  have h1 : transposition.toDays ≤ a.toDays := ha
  have h2 : a.toDays ≤ b.toDays := h
  show transposition.toDays ≤ b.toDays
  omega

/-! ## Member States bound (Art. 15, recitals 29 to 31) -/

/-- Art. 15 with recitals 30 and 31: the Member States bound by the Directive. Denmark is not
    bound (Protocol No 22); Ireland opted in (Protocol No 21). The United Kingdom (recital 29)
    was not bound and is no longer a Member State. -/
def bound (s : EuLaw.Institutions.MemberState) : Bool := s != .denmark

/-- Recital 31: Denmark is the only Member State not bound. -/
theorem bound_eq_false_iff (s : EuLaw.Institutions.MemberState) :
    bound s = false ↔ s = .denmark := by
  cases s <;> decide

/-- Recitals 30 and 31: 26 of the 27 Member States are bound. -/
theorem bound_count : (EuLaw.Institutions.allStates.filter bound).length = 26 := by decide

/-! ## Scope (Art. 1) -/

/-- Arts. 3 to 5: the three offences. -/
inductive Offence where
  /-- Art. 3: insider dealing, recommending or inducing. -/
  | insiderDealing
  /-- Art. 4: unlawful disclosure of inside information. -/
  | unlawfulDisclosure
  /-- Art. 5: market manipulation. -/
  | manipulation
  deriving DecidableEq, Repr

/-- Art. 1(2) and (4): the MAR prohibition matching each offence (MAR Arts. 14 and 15). -/
def Offence.toMAR : Offence → MarketAbuse.Prohibition
  | .insiderDealing => .insiderDealing
  | .unlawfulDisclosure => .unlawfulDisclosure
  | .manipulation => .manipulation

/-- Art. 1(3): the exclusions from the Directive, each where the conditions of MAR are met. -/
inductive Exclusion where
  /-- Art. 1(3)(a): buy-back programme under MAR Art. 5(1) to (3). -/
  | buyBack
  /-- Art. 1(3)(b): stabilisation under MAR Art. 5(4) and (5). -/
  | stabilisation
  /-- Art. 1(3)(c): monetary, exchange rate or public debt management policy (MAR Art. 6(1),
      (2)), climate policy (Art. 6(3)), Common Agricultural or Fisheries Policy (Art. 6(4)). -/
  | publicPolicy
  deriving DecidableEq, Repr

/-- Art. 1(2) to (5): the offence reaches conduct concerning the subject, on or off a trading
    venue (Art. 1(5)), unless an exclusion of Art. 1(3) applies. The subjects and their reach
    are those of MAR Art. 2(1) and (2), which Art. 1(2) and (4) reproduce. -/
def inScope (o : Offence) (s : MarketAbuse.Subject) (ex : List Exclusion) : Bool :=
  MarketAbuse.covers o.toMAR s && ex.isEmpty

/-- Art. 1(4)(a): spot commodity contracts are reached only by Art. 5. -/
theorem spotCommodity_only_manipulation (o : Offence) (w a : Bool) (ex : List Exclusion)
    (h : inScope o (.spotCommodity w a) ex = true) : o = .manipulation := by
  unfold inScope at h
  rw [Bool.and_eq_true] at h
  have := MarketAbuse.spotCommodity_only_manipulation o.toMAR w a h.1
  cases o
  · simp [Offence.toMAR] at this
  · simp [Offence.toMAR] at this
  · rfl

/-- Art. 1(4)(c): benchmarks are reached only by Art. 5. -/
theorem benchmark_only_manipulation (o : Offence) (ex : List Exclusion)
    (h : inScope o .benchmark ex = true) : o = .manipulation := by
  unfold inScope at h
  rw [Bool.and_eq_true] at h
  have := MarketAbuse.benchmark_only_manipulation o.toMAR h.1
  cases o
  · simp [Offence.toMAR] at this
  · simp [Offence.toMAR] at this
  · rfl

/-- Art. 1(3): an applicable exclusion takes the conduct outside the Directive. -/
theorem excluded_not_inScope (o : Offence) (s : MarketAbuse.Subject) (e : Exclusion)
    (ex : List Exclusion) : inScope o s (e :: ex) = false := by
  simp [inScope]

/-! ## Persons (Art. 3(3), Art. 4(3)) -/

/-- Art. 3(3): a person who possesses inside information. -/
structure Insider where
  /-- Art. 3(3)(a) to (d), or other circumstances (second subparagraph). -/
  source : MarketAbuse.Source
  /-- Art. 3(3), second subparagraph: knows that it is inside information. -/
  knows : Bool
  /-- MAR Art. 8(4) only: ought to know that it is inside information. -/
  oughtToKnow : Bool

/-- Art. 3(3): primary insiders are covered; any other person only if they know that it is
    inside information. -/
def Insider.covered (p : Insider) : Bool :=
  match p.source with
  | .other => p.knows
  | _ => true

/-- Art. 3(3) and MAR Art. 8(4): the same person seen under MAR. -/
def Insider.toMAR (p : Insider) : MarketAbuse.Insider := ⟨p.source, p.knows || p.oughtToKnow⟩

/-- Art. 3(3): every person covered by the Directive is covered by MAR Art. 8(4). -/
theorem covered_toMAR (p : Insider) (h : p.covered = true) : p.toMAR.covered = true := by
  cases p with
  | mk s k o =>
    cases s <;> simp_all [Insider.covered, Insider.toMAR, MarketAbuse.Insider.covered]

/-- Art. 3(3): a secondary insider who only ought to know is covered by MAR, not by the
    Directive. -/
theorem oughtToKnow_not_enough :
    ∃ p : Insider, p.toMAR.covered = true ∧ p.covered = false :=
  ⟨⟨.other, false, true⟩, rfl, rfl⟩

/-! ## Insider dealing (Art. 3) -/

/-- Art. 3(2), (4), (5): how the inside information is used. -/
inductive Use where
  /-- Art. 3(2): acquiring or disposing, for own account or a third party, directly or
      indirectly. -/
  | acquireDispose
  /-- Art. 3(4): cancelling or amending an order placed before the person possessed the
      information. -/
  | cancelAmendOrder
  /-- Art. 3(5): submitting, modifying or withdrawing a bid in an auction under Regulation
      (EU) No 1031/2010. -/
  | auctionBid
  deriving DecidableEq, Repr

/-- Art. 3(2) to (5) and (8): an insider dealing. -/
structure Dealing where
  /-- Art. 3(3): the person. -/
  person : Insider
  /-- Art. 2(4): the information possessed. -/
  info : MarketAbuse.Information
  /-- Art. 3(2), (4), (5): the use made of it, if any. -/
  use : Option Use
  /-- Art. 3(8): the MAR Art. 9 legitimate behaviours invoked. -/
  legitimate : List MarketAbuse.Legitimate
  /-- Art. 3(8) with MAR Art. 9(6): an illegitimate reason is established. -/
  illegitimateReason : Bool

/-- Art. 3(8): the behaviour qualifies as legitimate behaviour under MAR Art. 9. -/
def Dealing.legitimateDefence (x : Dealing) : Bool :=
  x.legitimate.any MarketAbuse.Legitimate.holds && !x.illegitimateReason

/-- Art. 3(2) to (5) and (8): the elements of insider dealing are made out. -/
def Dealing.insiderDealing (x : Dealing) : Bool :=
  x.person.covered && x.info.isInside && x.use.isSome && !x.legitimateDefence

/-- Art. 3 and MAR Art. 8: the same dealing seen under MAR. -/
def Dealing.toMAR (x : Dealing) : MarketAbuse.Dealing :=
  ⟨x.person.toMAR, x.info, x.use.isSome, x.legitimate, x.illegitimateReason⟩

/-- Art. 3 and MAR Art. 14(a): insider dealing under the Directive is insider dealing under
    MAR (the Directive is narrower). -/
theorem insiderDealing_toMAR (x : Dealing) (h : x.insiderDealing = true) :
    x.toMAR.insiderDealing = true := by
  cases x with
  | mk p i u l r =>
    have hc := covered_toMAR p
    simp only [Dealing.insiderDealing, Dealing.legitimateDefence, Dealing.toMAR,
      MarketAbuse.Dealing.insiderDealing] at h ⊢
    revert h hc
    cases p.covered <;> cases p.toMAR.covered <;> cases i.isInside <;> cases u.isSome <;>
      cases l.any MarketAbuse.Legitimate.holds <;> cases r <;> decide

/-- Art. 3(1) and (2) with Art. 2(4) and C-229/24: no insider dealing on information that has
    been made public. -/
theorem no_offence_on_public_information (x : Dealing) (h : x.info.madePublic = true) :
    x.insiderDealing = false := by
  simp [Dealing.insiderDealing, MarketAbuse.isInside_public x.info h]

/-- Art. 3(6): recommending or inducing another person to engage in insider dealing. -/
structure Recommendation where
  /-- Art. 3(3): the person recommending. -/
  person : Insider
  /-- Art. 2(4): the information possessed. -/
  info : MarketAbuse.Information
  /-- Art. 3(6)(a), (b): recommends or induces, on the basis of the information, an
      acquisition, disposal, cancellation or amendment. -/
  recommendsOrInduces : Bool

/-- Art. 3(6): the elements of recommending or inducing are made out. -/
def Recommendation.made (x : Recommendation) : Bool :=
  x.person.covered && x.info.isInside && x.recommendsOrInduces

/-- Art. 3(7): use of a recommendation or inducement. -/
structure RecommendationUse where
  /-- Art. 3(6): the recommendation. -/
  recommendation : Recommendation
  /-- Art. 3(7): the recipient uses it. -/
  used : Bool
  /-- Art. 3(7): the recipient knows that it is based on inside information. -/
  knowsBasis : Bool

/-- Art. 3(7): using the recommendation amounts to insider dealing. -/
def RecommendationUse.insiderDealing (x : RecommendationUse) : Bool :=
  x.recommendation.made && x.used && x.knowsBasis

/-! ## Unlawful disclosure (Art. 4) -/

/-- Art. 4(2) to (5): a disclosure of inside information. -/
structure Disclosure where
  /-- Art. 4(3): the persons of Art. 3(3). -/
  person : Insider
  /-- Art. 2(4): the information. -/
  info : MarketAbuse.Information
  /-- Art. 4(2): normal exercise of an employment, a profession or duties. -/
  normalExercise : Bool
  /-- Art. 4(2) with MAR Art. 11(4): a market sounding, if any. -/
  sounding : Option MarketAbuse.Sounding
  /-- Art. 4(2) with MAR Art. 11(1a): bond terms negotiated only with qualified investors. -/
  qualifiedInvestorBond : Bool
  /-- Art. 4(5): the freedom of the press or of expression protects the disclosure. -/
  pressFreedom : Bool

/-- Art. 4(2): the disclosure is made in the normal exercise of an employment, profession or
    duties, including a market sounding complying with MAR Art. 11(1) to (8). -/
def Disclosure.excepted (d : Date) (x : Disclosure) : Bool :=
  let sounding := match x.sounding with
    | some s => s.safeHarbour
    | none => false
  x.normalExercise || sounding || (x.qualifiedInvestorBond && MarketAbuse.listingActApplies d)

/-- Art. 4(2), (3), (5): the elements of unlawful disclosure are made out on date `d`. -/
def Disclosure.unlawful (d : Date) (x : Disclosure) : Bool :=
  x.person.covered && x.info.isInside && !x.excepted d && !x.pressFreedom

/-- Art. 4 and MAR Art. 10: the same disclosure seen under MAR. -/
def Disclosure.toMAR (x : Disclosure) : MarketAbuse.Disclosure :=
  ⟨x.person.toMAR, x.info, x.normalExercise, x.sounding, x.qualifiedInvestorBond⟩

/-- Art. 4 and MAR Art. 14(c): unlawful disclosure under the Directive is unlawful disclosure
    under MAR. -/
theorem unlawful_toMAR (d : Date) (x : Disclosure) (h : x.unlawful d = true) :
    x.toMAR.unlawful d = true := by
  cases x with
  | mk p i n s q f =>
    have hc := covered_toMAR p
    cases s with
    | none =>
      simp only [Disclosure.unlawful, Disclosure.excepted, Disclosure.toMAR,
        MarketAbuse.Disclosure.unlawful] at h ⊢
      revert h hc
      cases p.covered <;> cases p.toMAR.covered <;> cases i.isInside <;> cases n <;>
        cases q <;> cases MarketAbuse.listingActApplies d <;> cases f <;> decide
    | some s =>
      simp only [Disclosure.unlawful, Disclosure.excepted, Disclosure.toMAR,
        MarketAbuse.Disclosure.unlawful] at h ⊢
      revert h hc
      cases p.covered <;> cases p.toMAR.covered <;> cases i.isInside <;> cases n <;>
        cases s.safeHarbour <;> cases q <;> cases MarketAbuse.listingActApplies d <;>
        cases f <;> decide

/-- Art. 4(2) with MAR Art. 11(4): a sounding meeting all conditions is never unlawful
    disclosure. -/
theorem sounding_not_unlawful (d : Date) (x : Disclosure) (s : MarketAbuse.Sounding)
    (hs : x.sounding = some s) (h : s.safeHarbour = true) : x.unlawful d = false := by
  simp [Disclosure.unlawful, Disclosure.excepted, hs, h]

/-- Art. 4(5): a disclosure protected by the freedom of the press is not unlawful. -/
theorem pressFreedom_not_unlawful (d : Date) (x : Disclosure) (h : x.pressFreedom = true) :
    x.unlawful d = false := by
  simp [Disclosure.unlawful, h]

/-- Art. 4(4): onward disclosure of a recommendation or inducement of Art. 3(6). -/
structure OnwardDisclosure where
  /-- Art. 3(6): the recommendation. -/
  recommendation : Recommendation
  /-- Art. 4(4): the recommendation is disclosed onward. -/
  disclosed : Bool
  /-- Art. 4(4): the person disclosing knows it was based on inside information. -/
  knowsBasis : Bool
  /-- Art. 4(5): the freedom of the press or of expression protects the disclosure. -/
  pressFreedom : Bool

/-- Art. 4(4) and (5): the onward disclosure amounts to unlawful disclosure. -/
def OnwardDisclosure.unlawful (x : OnwardDisclosure) : Bool :=
  x.recommendation.made && x.disclosed && x.knowsBasis && !x.pressFreedom

/-! ## Market manipulation (Art. 5) -/

/-- Art. 5(2): the elements of market manipulation, as Boolean inputs. -/
structure Behaviour where
  /-- Art. 5(2)(a)(i), (ii): false or misleading signal, or price secured at an abnormal or
      artificial level. -/
  falseSignalOrArtificialPrice : Bool
  /-- Art. 5(2)(a): legitimate reasons and conformity with an accepted market practice
      (Art. 2(7)). -/
  legitimateAndAcceptedPractice : Bool
  /-- Art. 5(2)(b): affects the price and employs a fictitious device, deception or
      contrivance. -/
  fictitiousDevice : Bool
  /-- Art. 5(2)(c): dissemination of information giving false or misleading signals or
      securing an abnormal or artificial price. -/
  misleadingDissemination : Bool
  /-- Art. 5(2)(c): the disseminators derive an advantage or profit for themselves or another
      person. -/
  derivesAdvantage : Bool
  /-- Art. 5(2)(d): false or misleading information or inputs, or other behaviour which
      manipulates the calculation of a benchmark (Art. 2(6)). -/
  benchmarkManipulation : Bool

/-- Art. 5(2): the elements of market manipulation are made out. -/
def Behaviour.manipulation (b : Behaviour) : Bool :=
  (b.falseSignalOrArtificialPrice && !b.legitimateAndAcceptedPractice) || b.fictitiousDevice ||
    (b.misleadingDissemination && b.derivesAdvantage) || b.benchmarkManipulation

/-- Art. 5 and MAR Art. 12(1): the behaviour seen under MAR, given whether the disseminator knew
    or ought to have known that the information was false or misleading. The MAR safe harbour
    is off, since Art. 1(3) takes buy-backs and stabilisation outside the Directive. -/
def Behaviour.toMAR (b : Behaviour) (knew : Bool) : MarketAbuse.Behaviour :=
  ⟨b.falseSignalOrArtificialPrice, b.legitimateAndAcceptedPractice, b.fictitiousDevice,
    b.misleadingDissemination && knew, b.benchmarkManipulation, false⟩

/-- Art. 5 and MAR Arts. 12 and 15: where the disseminator knew the information was false,
    manipulation under the Directive is an infringement of MAR. -/
theorem manipulation_toMAR (b : Behaviour) (h : b.manipulation = true) :
    (b.toMAR true).infringesArt15 = true := by
  cases b with
  | mk s l f m a k =>
    revert h
    cases s <;> cases l <;> cases f <;> cases m <;> cases a <;> cases k <;> decide

/-- Art. 5(2)(c): dissemination without an advantage or profit is market manipulation under MAR
    but not under the Directive. -/
theorem dissemination_needs_advantage :
    ∃ b : Behaviour, (b.toMAR true).manipulation = true ∧ b.manipulation = false :=
  ⟨⟨false, false, false, true, false, false⟩, rfl, rfl⟩

/-- Art. 5(2)(a): an accepted market practice excuses only the signal limb, not a fictitious
    device. -/
theorem accepted_practice_not_device (b : Behaviour) (h : b.fictitiousDevice = true) :
    b.manipulation = true := by
  simp [Behaviour.manipulation, h]

/-! ## The conduct and the duty to criminalise (Arts. 3(1), 4(1), 5(1)) -/

/-- Arts. 3 to 5: the limbs of the offences, in the order of the Directive. -/
inductive Limb where
  /-- Art. 3(2) to (5). -/
  | dealing
  /-- Art. 3(6). -/
  | recommending
  /-- Art. 3(7). -/
  | usingRecommendation
  /-- Art. 4(2). -/
  | disclosure
  /-- Art. 4(4). -/
  | onwardDisclosure
  /-- Art. 5(2). -/
  | manipulation
  deriving DecidableEq, Repr

/-- Arts. 3 to 5: the offence to which each limb belongs. -/
def Limb.offence : Limb → Offence
  | .dealing | .recommending | .usingRecommendation => .insiderDealing
  | .disclosure | .onwardDisclosure => .unlawfulDisclosure
  | .manipulation => .manipulation

/-- Arts. 3 to 5: a conduct of one of the limbs. -/
inductive Conduct where
  /-- Art. 3(2) to (5). -/
  | deal (x : Dealing)
  /-- Art. 3(6). -/
  | recommend (x : Recommendation)
  /-- Art. 3(7). -/
  | useRecommendation (x : RecommendationUse)
  /-- Art. 4(2). -/
  | disclose (x : Disclosure)
  /-- Art. 4(4). -/
  | discloseOnward (x : OnwardDisclosure)
  /-- Art. 5(2). -/
  | manipulate (b : Behaviour)

/-- Arts. 3 to 5: the limb of a conduct. -/
def Conduct.limb : Conduct → Limb
  | .deal _ => .dealing
  | .recommend _ => .recommending
  | .useRecommendation _ => .usingRecommendation
  | .disclose _ => .disclosure
  | .discloseOnward _ => .onwardDisclosure
  | .manipulate _ => .manipulation

/-- Arts. 3 to 5: the elements of the conduct are made out on date `d`. -/
def Conduct.elements (d : Date) : Conduct → Bool
  | .deal x => x.insiderDealing
  | .recommend x => x.made
  | .useRecommendation x => x.insiderDealing
  | .disclose x => x.unlawful d
  | .discloseOnward x => x.unlawful
  | .manipulate b => b.manipulation

/-- Arts. 3(1), 4(1), 5(1): a Member State must make the conduct a criminal offence when its
    elements are made out, the case is serious and the conduct is intentional, provided the
    conduct is within the scope of Art. 1. Member States may go further (recital 21). -/
def mustCriminalise (d : Date) (c : Conduct) (inScope serious intentional : Bool) : Bool :=
  inScope && c.elements d && serious && intentional

/-- Arts. 3(1), 4(1), 5(1): no duty to criminalise conduct that is not intentional. -/
theorem not_required_unintentional (d : Date) (c : Conduct) (sc s : Bool) :
    mustCriminalise d c sc s false = false := by
  simp [mustCriminalise]

/-- Arts. 3(1), 4(1), 5(1): no duty to criminalise a case that is not serious. -/
theorem not_required_not_serious (d : Date) (c : Conduct) (sc i : Bool) :
    mustCriminalise d c sc false i = false := by
  simp [mustCriminalise]

/-- Arts. 3(1), 4(1), 5(1): the duty requires the elements of the conduct. -/
theorem elements_of_mustCriminalise (d : Date) (c : Conduct) (sc s i : Bool)
    (h : mustCriminalise d c sc s i = true) : c.elements d = true := by
  simp only [mustCriminalise, Bool.and_eq_true] at h
  exact h.1.1.2

/-- Recitals 11 and 12: circumstances given as examples of serious cases. -/
structure Gravity where
  /-- Recitals 11 and 12: high impact on the integrity of the market. -/
  highMarketImpact : Bool
  /-- Recitals 11 and 12: high actual or potential profit derived or loss avoided. -/
  highProfit : Bool
  /-- Recitals 11 and 12: high level of damage caused to the market. -/
  highDamage : Bool
  /-- Recital 11: high overall value of the financial instruments traded. -/
  highValueTraded : Bool
  /-- Recital 12: high alteration of the value of the instrument or spot commodity contract. -/
  highAlteration : Bool
  /-- Recital 12: high amount of funds originally used. -/
  highFunds : Bool
  /-- Recital 12: committed by a person employed or working in the financial sector or in a
      supervisory or regulatory authority. -/
  financialSectorPerson : Bool
  /-- Recital 11: committed within the framework of a criminal organisation. -/
  criminalOrganisation : Bool
  /-- Recital 11: the person has committed such an offence before. -/
  repeatOffender : Bool

/-- Recitals 11 and 12 (not binding, examples only): the circumstances point to a serious case
    of the offence. -/
def Gravity.indicatesSerious (g : Gravity) : Offence → Bool
  | .manipulation =>
      g.highMarketImpact || g.highProfit || g.highDamage || g.highAlteration || g.highFunds ||
        g.financialSectorPerson
  | _ =>
      g.highMarketImpact || g.highProfit || g.highDamage || g.highValueTraded ||
        g.criminalOrganisation || g.repeatOffender

/-- Recitals 11 and 12: employment in the financial sector is an example of seriousness for
    manipulation only. -/
theorem financialSector_manipulation_only :
    ∃ g : Gravity, g.indicatesSerious .manipulation = true ∧
      g.indicatesSerious .insiderDealing = false :=
  ⟨⟨false, false, false, false, false, false, true, false, false⟩, rfl, rfl⟩

/-! ## Inciting, aiding and abetting, attempt (Art. 6) -/

/-- Arts. 3 to 6: the form of participation. -/
inductive Participation where
  /-- Arts. 3 to 5: commission of the offence. -/
  | principal
  /-- Art. 6(1): inciting, aiding and abetting. -/
  | incitingAidingAbetting
  /-- Art. 6(2): attempt. -/
  | attempt
  deriving DecidableEq, Repr

/-- Arts. 3 to 6: the participation in the limb must be punishable as a criminal offence. -/
def punishable : Participation → Limb → Bool
  | .principal, _ => true
  | .incitingAidingAbetting, .dealing => true
  | .incitingAidingAbetting, .disclosure => true
  | .incitingAidingAbetting, .onwardDisclosure => true
  | .incitingAidingAbetting, .manipulation => true
  | .attempt, .dealing => true
  | .attempt, .usingRecommendation => true
  | .attempt, .manipulation => true
  | _, _ => false

/-- Art. 6(2): no duty to punish an attempted unlawful disclosure. -/
theorem attempt_not_disclosure (l : Limb) (h : l.offence = .unlawfulDisclosure) :
    punishable .attempt l = false := by
  cases l <;> simp_all [Limb.offence, punishable]

/-- Art. 6(1) and (2): using a recommendation (Art. 3(7)) is covered by attempt but not by
    inciting, aiding and abetting. -/
theorem usingRecommendation_asymmetry :
    punishable .attempt .usingRecommendation = true ∧
      punishable .incitingAidingAbetting .usingRecommendation = false := ⟨rfl, rfl⟩

/-- Art. 6(1) and (2): recommending or inducing (Art. 3(6)) is reached by neither. -/
theorem recommending_not_ancillary (p : Participation) (h : p ≠ .principal) :
    punishable p .recommending = false := by
  cases p <;> simp_all [punishable]

/-- Art. 6(1) and (2): manipulation and dealing are reached by every form of participation. -/
theorem core_limbs_all_forms (p : Participation) :
    punishable p .dealing = true ∧ punishable p .manipulation = true := by
  cases p <;> decide

/-! ## Penalties for natural persons (Art. 7) -/

/-- Art. 7(2) and (3): floor on the national maximum term of imprisonment, in months: four
    years for Arts. 3 and 5, two years for Art. 4. -/
def floorMonths : Offence → Nat
  | .insiderDealing => 48
  | .unlawfulDisclosure => 24
  | .manipulation => 48

/-- Art. 7(1) to (3): the floor applicable to a form of participation, if any. Art. 6
    offences are governed only by Art. 7(1). -/
def minMaxImprisonment : Participation → Offence → Option Nat
  | .principal, o => some (floorMonths o)
  | _, _ => none

/-- Art. 7(2) and (3): a national maximum term (in months) complies with the floor. -/
def compliesArt7 (p : Participation) (o : Offence) (nationalMax : Nat) : Bool :=
  match minMaxImprisonment p o with
  | some f => decide (f ≤ nationalMax)
  | none => true

/-- Art. 7(2) and (3): the Art. 4 floor is strictly below the Arts. 3 and 5 floors. -/
theorem floor_order :
    floorMonths .unlawfulDisclosure < floorMonths .insiderDealing ∧
      floorMonths .unlawfulDisclosure < floorMonths .manipulation ∧
      floorMonths .insiderDealing = floorMonths .manipulation := by decide

/-- Art. 7(3): the Art. 4 floor is the lowest of the three. -/
theorem floor_disclosure_le (o : Offence) :
    floorMonths .unlawfulDisclosure ≤ floorMonths o := by
  cases o <;> decide

/-- Art. 7(2) and (3): compliance is monotone in the national maximum. -/
theorem compliesArt7_mono (p : Participation) (o : Offence) {m m' : Nat} (hm : m ≤ m')
    (h : compliesArt7 p o m = true) : compliesArt7 p o m' = true := by
  cases p <;> simp only [compliesArt7, minMaxImprisonment] at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-- Art. 7(2) and (3): a maximum meeting the Art. 3 (or Art. 5) floor meets the Art. 4 floor. -/
theorem compliesArt7_disclosure_of (o : Offence) (m : Nat)
    (h : compliesArt7 .principal o m = true) :
    compliesArt7 .principal .unlawfulDisclosure m = true := by
  have := floor_disclosure_le o
  simp only [compliesArt7, minMaxImprisonment, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 7(2) and (3): three years complies for Art. 4 but not for Art. 3. -/
theorem three_years_counterexample :
    compliesArt7 .principal .unlawfulDisclosure 36 = true ∧
      compliesArt7 .principal .insiderDealing 36 = false := by decide

/-- Art. 7(1): an attempt or an aiding and abetting has no figure; any maximum meets
    Art. 7(2) and (3). -/
theorem ancillary_no_floor (p : Participation) (h : p ≠ .principal) (o : Offence) (m : Nat) :
    compliesArt7 p o m = true := by
  cases p <;> simp_all [compliesArt7, minMaxImprisonment]

/-- Art. 7: the national maximum terms (in months) for the three offences. -/
structure NationalPenalties where
  /-- Art. 7(2): insider dealing. -/
  insiderDealing : Nat
  /-- Art. 7(3): unlawful disclosure. -/
  unlawfulDisclosure : Nat
  /-- Art. 7(2): market manipulation. -/
  manipulation : Nat

/-- Art. 7: the national maximum for an offence. -/
def NationalPenalties.max (n : NationalPenalties) : Offence → Nat
  | .insiderDealing => n.insiderDealing
  | .unlawfulDisclosure => n.unlawfulDisclosure
  | .manipulation => n.manipulation

/-- Art. 7(2) and (3): the national law meets all three floors. -/
def NationalPenalties.complies (n : NationalPenalties) : Bool :=
  compliesArt7 .principal .insiderDealing n.insiderDealing &&
    compliesArt7 .principal .unlawfulDisclosure n.unlawfulDisclosure &&
    compliesArt7 .principal .manipulation n.manipulation

/-- Art. 7(2) and (3): a single maximum of at least four years for all offences complies. -/
theorem uniform_complies (m : Nat) (h : 48 ≤ m) : (NationalPenalties.mk m m m).complies = true := by
  simp only [NationalPenalties.complies, compliesArt7, minMaxImprisonment, floorMonths,
    Bool.and_eq_true, decide_eq_true_eq]
  omega

/-! ## Legal persons (Arts. 8 and 9) -/

/-- Art. 8(1)(a) to (c): the bases of a leading position within the legal person. -/
structure LeadingPosition where
  /-- Art. 8(1)(a): power of representation. -/
  representation : Bool
  /-- Art. 8(1)(b): authority to take decisions on behalf of the legal person. -/
  decisions : Bool
  /-- Art. 8(1)(c): authority to exercise control within the legal person. -/
  control : Bool

/-- Art. 8(1): the person has a leading position. -/
def LeadingPosition.leading (p : LeadingPosition) : Bool :=
  p.representation || p.decisions || p.control

/-- Art. 8(1) and (2): the facts relevant to the liability of a legal person. -/
structure Attribution where
  /-- Art. 8(1): an offence of Arts. 3 to 6 has been committed. -/
  offenceCommitted : Bool
  /-- Art. 8(1), (2): committed for the benefit of the legal person. -/
  forBenefit : Bool
  /-- Art. 8(1): the position of the perpetrator, acting individually or as part of an organ. -/
  perpetrator : LeadingPosition
  /-- Art. 8(2): the perpetrator is a person under the authority of the legal person. -/
  underAuthority : Bool
  /-- Art. 8(2): the position of the person whose supervision or control was lacking. -/
  supervisor : LeadingPosition
  /-- Art. 8(2): the lack of supervision or control made the offence possible. -/
  lackOfSupervision : Bool

/-- Art. 8(1): offence by a person in a leading position. -/
def Attribution.art8_1 (a : Attribution) : Bool :=
  a.offenceCommitted && a.forBenefit && a.perpetrator.leading

/-- Art. 8(2): offence by a subordinate made possible by a lack of supervision or control. -/
def Attribution.art8_2 (a : Attribution) : Bool :=
  a.offenceCommitted && a.forBenefit && a.underAuthority && a.lackOfSupervision &&
    a.supervisor.leading

/-- Art. 8(1) and (2): the legal person can be held liable. -/
def Attribution.liable (a : Attribution) : Bool := a.art8_1 || a.art8_2

/-- Art. 8(1) and (2): no liability without a benefit for the legal person. -/
theorem not_liable_without_benefit (a : Attribution) (h : a.forBenefit = false) :
    a.liable = false := by
  simp [Attribution.liable, Attribution.art8_1, Attribution.art8_2, h]

/-- Art. 8(1) and (2): no liability without an offence of Arts. 3 to 6. -/
theorem liable_offence (a : Attribution) (h : a.liable = true) : a.offenceCommitted = true := by
  cases ho : a.offenceCommitted
  · simp [Attribution.liable, Attribution.art8_1, Attribution.art8_2, ho] at h
  · rfl

/-- Art. 8(1) and (2): no liability where nobody involved has a leading position. -/
theorem not_liable_without_leader (a : Attribution) (h1 : a.perpetrator.leading = false)
    (h2 : a.supervisor.leading = false) : a.liable = false := by
  simp [Attribution.liable, Attribution.art8_1, Attribution.art8_2, h1, h2]

/-- Art. 8(3): role of a natural person in the offence. -/
inductive Role where
  /-- Art. 8(3): perpetrator. -/
  | perpetrator
  /-- Art. 8(3): inciter. -/
  | inciter
  /-- Art. 8(3): accessory. -/
  | accessory
  /-- Not involved. -/
  | uninvolved
  deriving DecidableEq, Repr

/-- Art. 8(3): criminal proceedings against a natural person remain possible, whatever the
    liability of the legal person. -/
def naturalPersonProsecutable (r : Role) (_legalPersonLiable : Bool) : Bool := r != .uninvolved

/-- Art. 8(3): the liability of the legal person does not exclude proceedings against natural
    persons. -/
theorem art8_3_not_excluded (r : Role) :
    naturalPersonProsecutable r true = naturalPersonProsecutable r false := rfl

/-- Art. 9: the sanctions for legal persons. -/
inductive Sanction where
  /-- Art. 9: criminal or non-criminal fine (mandatory). -/
  | fine
  /-- Art. 9(a): exclusion from entitlement to public benefits or aid. -/
  | exclusionFromAid
  /-- Art. 9(b): temporary or permanent disqualification from commercial activities. -/
  | disqualification
  /-- Art. 9(c): placing under judicial supervision. -/
  | judicialSupervision
  /-- Art. 9(d): judicial winding-up. -/
  | windingUp
  /-- Art. 9(e): temporary or permanent closure of establishments used for the offence. -/
  | closure
  deriving DecidableEq, Repr

/-- Art. 9: the sanction is mandatory (only fines). -/
def Sanction.mandatory (s : Sanction) : Bool := s == .fine

/-- Art. 9: the national catalogue of sanctions includes fines. -/
def compliesArt9 (catalogue : List Sanction) : Bool := catalogue.contains .fine

/-- Art. 9: adding an optional sanction keeps a compliant catalogue compliant. -/
theorem compliesArt9_cons (s : Sanction) (l : List Sanction) (h : compliesArt9 l = true) :
    compliesArt9 (s :: l) = true := by
  simp only [compliesArt9, List.contains_cons, Bool.or_eq_true] at h ⊢
  exact Or.inr h

/-- Art. 9: winding-up without fines does not comply; fines alone do. -/
theorem fine_required :
    compliesArt9 [.windingUp, .closure] = false ∧ compliesArt9 [.fine] = true := by decide

/-! ## Jurisdiction (Art. 10) -/

/-- Art. 10: the connections between an offence and a Member State. -/
structure Connection where
  /-- Art. 10(1)(a): committed in whole or in part within the territory. -/
  territory : Bool
  /-- Art. 10(1)(b): committed by a national. -/
  national : Bool
  /-- Art. 10(1)(b): the act is an offence where it was committed. -/
  offenceWhereCommitted : Bool
  /-- Art. 10(2)(a): the offender is a habitual resident. -/
  habitualResident : Bool
  /-- Art. 10(2)(b): committed for the benefit of a legal person established in the
      territory. -/
  beneficiaryEstablished : Bool

/-- Art. 10(1): the Member State must establish jurisdiction. -/
def Connection.mandatory (c : Connection) : Bool :=
  c.territory || (c.national && c.offenceWhereCommitted)

/-- Art. 10(1)(b) and (2): the Member State may establish jurisdiction (over nationals without
    double criminality, or on a ground of Art. 10(2), informing the Commission). -/
def Connection.optional (c : Connection) : Bool :=
  !c.mandatory && (c.national || c.habitualResident || c.beneficiaryEstablished)

/-- Art. 10(2): further jurisdiction on a ground of Art. 10(2) is notified to the Commission. -/
def Connection.informCommission (c : Connection) : Bool :=
  !c.mandatory && (c.habitualResident || c.beneficiaryEstablished)

/-- Art. 10(1)(a): an offence committed in part in the territory always founds jurisdiction. -/
theorem territory_mandatory (c : Connection) (h : c.territory = true) : c.mandatory = true := by
  simp [Connection.mandatory, h]

/-- Art. 10(1) and (2): mandatory and optional jurisdiction are exclusive. -/
theorem mandatory_optional_exclusive (c : Connection) :
    !(c.mandatory && c.optional) = true := by
  cases h : c.mandatory <;> simp [Connection.optional, h]

/-- Art. 10(1)(b): a national acting abroad where the act is not an offence: jurisdiction is
    optional, not mandatory. -/
theorem national_without_double_criminality :
    (Connection.mk false true false false false).mandatory = false ∧
      (Connection.mk false true false false false).optional = true := ⟨rfl, rfl⟩

/-! ## Training (Art. 11) -/

/-- Art. 11: those whose training the Member States request. -/
inductive TrainingAudience where
  /-- Art. 11: judges. -/
  | judges
  /-- Art. 11: prosecutors. -/
  | prosecutors
  /-- Art. 11: police. -/
  | police
  /-- Art. 11: judicial staff. -/
  | judicialStaff
  /-- Art. 11: competent authorities' staff involved in criminal proceedings. -/
  | competentAuthorityStaff
  deriving DecidableEq, Repr

/-- Art. 11: the audiences of the training. -/
def trainingAudiences : List TrainingAudience :=
  [.judges, .prosecutors, .police, .judicialStaff, .competentAuthorityStaff]

/-- Art. 11: every audience is listed. -/
theorem trainingAudiences_complete (a : TrainingAudience) : a ∈ trainingAudiences := by
  cases a <;> decide

/-! ## Non-vacuity -/

/-- Arts. 3(1) and 7(2): a serious, intentional insider dealing by a board member on
    undisclosed information must be criminalised and carries a floor of 48 months. -/
theorem nonvacuous :
    ∃ x : Dealing, mustCriminalise transposition (.deal x) true true true = true ∧
      minMaxImprisonment .principal (Conduct.deal x).limb.offence = some 48 :=
  ⟨⟨⟨.memberOfBodies, true, true⟩, ⟨.general, true, true, false, false, true, true, false, false⟩,
    some .acquireDispose, [], false⟩, by decide, rfl⟩

/-! ## Definitions (Art. 2) -/

/-- Art. 2(1) to (14): every definition is taken by reference to another act: the source act
    and the provision it points to. -/
def definitionSource : List (String × String × String) :=
  [("financial instrument", "Directive 2014/65/EU", "Art. 4(1)(15)"),
   ("spot commodity contract", "Regulation (EU) No 596/2014", "Art. 3(1)(15)"),
   ("buy-back programme", "Directive 2012/30/EU", "Arts. 21 to 27"),
   ("inside information", "Regulation (EU) No 596/2014", "Art. 7(1) to (4)"),
   ("emission allowance", "Directive 2014/65/EU", "Annex I, Section C, point (11)"),
   ("benchmark", "Regulation (EU) No 596/2014", "Art. 3(1)(29)"),
   ("accepted market practice", "Regulation (EU) No 596/2014", "Art. 13"),
   ("stabilisation", "Regulation (EU) No 596/2014", "Art. 3(2)(d)"),
   ("regulated market", "Directive 2014/65/EU", "Art. 4(1)(21)"),
   ("multilateral trading facility", "Directive 2014/65/EU", "Art. 4(1)(22)"),
   ("organised trading facility", "Directive 2014/65/EU", "Art. 4(1)(23)"),
   ("trading venue", "Directive 2014/65/EU", "Art. 4(1)(24)"),
   ("wholesale energy product", "Regulation (EU) No 1227/2011", "Art. 2(4)"),
   ("issuer", "Regulation (EU) No 596/2014", "Art. 3(1)(21)")]

/-- Art. 2: fourteen definitions. -/
theorem fourteen_definitions : definitionSource.length = 14 := rfl

/-- Art. 11: a request to trainers, not an obligation imposed on them. -/
def trainingIsRequest : Bool := true

end EuLaw.Finance.MarketAbuseSanctions
