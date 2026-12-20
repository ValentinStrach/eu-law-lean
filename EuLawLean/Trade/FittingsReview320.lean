import EuLawLean.Institutions.OfficialJournal

/-!
# Termination of the fittings anti-dumping review

Council Regulation (EC) No 320/2003 of 18 February 2003 terminating the review of the
anti-dumping measures applicable to imports of threaded malleable cast-iron tube or pipe
fittings originating in Brazil, the Czech Republic, Japan, the People's Republic of China, the
Republic of Korea and Thailand (OJ L 47, 21.2.2003, p. 1), version 32003R0320, never
consolidated.
ELI: https://eur-lex.europa.eu/eli/reg/2003/320/oj

Checked figures and rules:
* Art. 1: the review of the anti-dumping measures on threaded malleable cast-iron fittings
  (CN code ex 7307 19 10, TARIC code 7307 19 10 10) from the six countries is terminated. The
  recitals limit the review to exporting producers whose duty rates rest on the dumping
  methodology at issue in the WTO bed-linen reports and who answered the questionnaire in
  full, under Arts. 8, 9 and 11(3) of Regulation (EC) No 384/96 and Art. 2 of
  Regulation (EC) No 1515/2001.
* Art. 2: entry into force on the day following publication, 22 February 2003 for the OJ of
  21 February 2003.

Assumptions:
* The review scope is a reading of the recitals (points 2 to 4), which the articles do not
  restate.

Not modelled: the CN and TARIC codes, which are identifiers, and the individual duty rates of
the exporting producers.
-/

namespace EuLaw.Trade.FittingsReview320

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-- The six countries concerned by the review (Art. 1). -/
inductive Country where
  | brazil
  | czechRepublic
  | japan
  | china
  | korea
  | thailand
  deriving DecidableEq, Repr

/-- The six countries in the order of Art. 1. -/
def countries : List Country :=
  [.brazil, .czechRepublic, .japan, .china, .korea, .thailand]

/-- Art. 1: six countries.
    -/
theorem six_countries : countries.length = 6 := rfl

/-- Art. 1: all distinct. -/
theorem countries_distinct : countries.eraseDups.length = 6 := by decide

/-- The scope of the review (recitals): a duty rate based on the dumping methodology at issue
    and a full questionnaire reply in time. -/
def inReviewScope (challengedMethodology fullReply : Bool) : Bool :=
  challengedMethodology && fullReply

/-- A producer without a full reply is outside the review. -/
theorem no_scope_without_full_reply (c : Bool) : inReviewScope c false = false := by
  cases c <;> rfl

/-- Both conditions put a producer inside it. -/
theorem scope_with_both : inReviewScope true true = true := rfl

/-- Art. 1: the review is open until it is terminated. -/
def reviewOpen (terminated : Bool) : Bool :=
  !terminated

/-- Art. 1: the review is terminated. -/
theorem review_terminated : reviewOpen true = false := rfl

/-- Art. 2: publication on 21 February 2003 (OJ L 47). -/
def published : Date := ⟨2003, 2, 21⟩

/-- Art. 2: entry into force on the day following publication. -/
def entryDate : Date := entryIntoForce published (some .dayFollowing)

/-- Art. 2: 22 February 2003. -/
theorem entry_eq : entryDate = ⟨2003, 2, 22⟩ := by decide

/-- Art. 2: exactly one day after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 1 :=
  entryIntoForce_offset published .dayFollowing 1 rfl

end EuLaw.Trade.FittingsReview320
