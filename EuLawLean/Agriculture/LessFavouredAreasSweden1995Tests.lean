import EuLawLean.Agriculture.LessFavouredAreasSweden1995

/-! Concrete cases for Directive 95/498/EC. -/

open EuLaw.Agriculture.LessFavouredAreasSweden1995

-- Art. 1: the exhaustive reading against the additive one.
#guard listedOnly true false == false
#guard onList true false == true
#guard scope == .exhaustive

-- Art. 2: the addressee.
#guard addressee == "Kingdom of Sweden"
