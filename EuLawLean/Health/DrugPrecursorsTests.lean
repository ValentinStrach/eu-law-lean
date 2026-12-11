import EuLawLean.Health.DrugPrecursors

/-!
# Tests: drug precursors, Regulation (EC) No 273/2004

Illustrative products and operators; quantities in millilitres (acetic anhydride) or grams.
-/

namespace EuLaw.Health.DrugPrecursors.Tests

open EuLaw.Time EuLaw.Health.DrugPrecursors

-- Annex I: 53 entries, 41 in Category 1
#guard annexI.length = 53
#guard annexICategory1.length = 41
#guard annexICategory2.length = 6
#guard annexICategory3.length = 6

-- Annex II thresholds: acetic anhydride 100 l, red phosphorus 0,1 kg
#guard Cat2Substance.aceticAnhydride.threshold = 100000
#guard Cat2Substance.aceticAnhydride.byVolume
#guard Cat2Substance.redPhosphorus.threshold = 100
#guard Cat2Substance.piperidine.threshold = 500

-- Art. 2(a): pure ephedrine hydrochloride sold to a pharmaceutical manufacturer
def ephedrineHcl : Product := ⟨[(ephedrine, .salt false)], false, false, false⟩
#guard ephedrineHcl.scheduledOn ⟨2026, 12, 1⟩
#guard ephedrineHcl.categoryOn ⟨2026, 12, 1⟩ = some .cat1

-- Art. 2(a), C-627/13: a cold remedy with pseudoephedrine authorised as a medicinal product
def coldRemedy : Product := ⟨[(pseudoephedrine, .salt false)], true, true, true⟩
#guard !coldRemedy.scheduledOn ⟨2026, 12, 1⟩
#guard coldRemedy.categoryOn ⟨2026, 12, 1⟩ = none

-- Art. 2(a): a lacquer thinner with toluene from which it is easily recovered
#guard (annexICategory3.getD 2 acetone).name = "Toluene"
def thinner : Product := ⟨[(annexICategory3.getD 2 acetone, .base)], true, true, false⟩
#guard thinner.categoryOn ⟨2026, 12, 1⟩ = some .cat3

-- Art. 2(a): a mixture compounded so that acetone cannot be extracted economically
def compounded : Product := ⟨[(acetone, .base)], true, false, false⟩
#guard !compounded.scheduledOn ⟨2026, 12, 1⟩

-- Annex I: cathine is excluded, other stereoisomers of norephedrine are scheduled
#guard !(Product.mk [(norephedrine, .stereoisomer true)] false false false).scheduledOn ⟨2026, 1, 1⟩
#guard (Product.mk [(norephedrine, .stereoisomer false)] false false false).scheduledOn ⟨2026, 1, 1⟩

-- Annex I footnote: the methyl ester of BMK glycidic acid is scheduled, an unlisted ester is not
#guard (Product.mk [(bmkGlycidicAcid, .ester .methyl)] false false false).scheduledOn ⟨2026, 1, 1⟩
#guard !(Product.mk [(bmkGlycidicAcid, .ester .other)] false false false).scheduledOn ⟨2026, 1, 1⟩
#guard !(Product.mk [(ephedrine, .ester .methyl)] false false false).scheduledOn ⟨2026, 1, 1⟩

-- Annex I, Category 3: sodium chloride (a salt of hydrochloric acid) is not scheduled
#guard !(Product.mk [(hydrochloricAcid, .salt false)] false false false).scheduledOn ⟨2026, 1, 1⟩

-- Delegated Regulation 2026/314: P2NP is scheduled from 18 September 2026
def p2np : Product := ⟨[(phenyl2Nitropropene, .base)], false, false, false⟩
#guard !p2np.scheduledOn ⟨2026, 9, 17⟩
#guard p2np.scheduledOn ⟨2026, 9, 18⟩
#guard p2np.categoryOn ⟨2026, 9, 18⟩ = some .cat1

-- A mixture of a Category 1 and a Category 3 substance is governed by Category 1
def mixed : Product := ⟨[(acetone, .base), (ephedrine, .base)], true, true, false⟩
#guard mixed.categoryOn ⟨2026, 1, 1⟩ = some .cat1

-- Annex I, 2026/314: P2NP needs a licence only from 18 September 2026
#guard requirementFor phenyl2Nitropropene .operator 1 ⟨2026, 9, 17⟩ = .none
#guard requirementFor phenyl2Nitropropene .operator 1 ⟨2026, 9, 18⟩ = .licence

-- Art. 18: Arts. 9, 14 and 15 in force from publication
#guard articleInForceOn "15" ⟨2004, 2, 18⟩
#guard !articleInForceOn "3" ⟨2004, 2, 18⟩

-- Art. 3(2): Category 1 requires a licence even for one gram
#guard requirementFor ephedrine .operator 1 ⟨2026, 1, 1⟩ = .licence
#guard requirementFor ephedrine .user 1 ⟨2026, 1, 1⟩ = .licence

-- Arts. 3(6) and 6: a distributor of acetic anhydride, 80 l a year (exempt), 150 l (registered)
#guard requirementFor aceticAnhydride .operator 80000 ⟨2026, 1, 1⟩ = .none
#guard requirementFor aceticAnhydride .operator 100000 ⟨2026, 1, 1⟩ = .none
#guard requirementFor aceticAnhydride .operator 150000 ⟨2026, 1, 1⟩ = .registration

-- Art. 3(6): a user holding 50 l, then 150 l, of acetic anhydride, before and after 1 July 2015
#guard requirementFor aceticAnhydride .user 50000 ⟨2015, 6, 30⟩ = .none
#guard requirementFor aceticAnhydride .user 150000 ⟨2015, 6, 30⟩ = .none
#guard requirementFor aceticAnhydride .user 150000 ⟨2015, 7, 1⟩ = .registration

-- Arts. 3(6) and 6: red phosphorus, 50 g exempt, 200 g not
#guard requirementFor redPhosphorus .operator 50 ⟨2026, 1, 1⟩ = .none
#guard requirementFor redPhosphorus .operator 200 ⟨2026, 1, 1⟩ = .registration

-- Art. 3(6): a user of potassium permanganate (2B) needs no registration
#guard requirementFor potassiumPermanganate .user 500000 ⟨2026, 1, 1⟩ = .none
#guard requirementFor potassiumPermanganate .operator 500000 ⟨2026, 1, 1⟩ = .registration

-- Art. 3: acetone is free of licence and registration
#guard requirementFor acetone .operator 10000000 ⟨2026, 1, 1⟩ = .none

-- Arts. 3(3) and 3(6a): supplies to customers
def licensedLab : Customer := ⟨true, false, true⟩
def unlicensedLab : Customer := ⟨false, true, true⟩
def registeredNoDecl : Customer := ⟨false, true, false⟩
#guard maySupply .cat1 false licensedLab
#guard !maySupply .cat1 true unlicensedLab
#guard maySupply .cat2A false unlicensedLab
#guard !maySupply .cat2A false registeredNoDecl
#guard maySupply .cat2A true registeredNoDecl
#guard maySupply .cat3 false ⟨false, false, false⟩

-- Art. 3(2), (6): special licences
#guard specialEligible .pharmacy false
#guard !specialEligible .publicAuthority false
#guard !specialEligible .other true

-- Art. 3(5): five-year licence without periodic proof is unlawful, three years is lawful
#guard !licenceTermsLawful false ⟨some 60, none⟩
#guard licenceTermsLawful false ⟨some 36, none⟩
#guard licenceTermsLawful false ⟨none, some 24⟩
#guard licenceTermsLawful true ⟨none, none⟩

-- Arts. 3(4) and 3(6c)
#guard !mayGrant true
#guard feeLawful 15000 20000
#guard !feeLawful 25000 20000

-- Art. 4(2): a regular customer for potassium permanganate qualifies for a yearly declaration
def regularCustomer : MultipleDeclaration := ⟨12, 4, false, true⟩
#guard multipleDeclarationAllowed .cat2B regularCustomer
#guard !multipleDeclarationAllowed .cat2B ⟨13, 4, false, true⟩
#guard !multipleDeclarationAllowed .cat2B ⟨12, 2, false, true⟩
#guard !multipleDeclarationAllowed .cat1 regularCustomer

-- Art. 4(1): one declaration per substance, headed notepaper for a company
#guard (Declaration.mk ["Ephedrine"] true true true).valid
#guard !(Declaration.mk ["Ephedrine", "Pseudoephedrine"] true true true).valid
#guard !(Declaration.mk ["Ephedrine"] true true false).valid

-- Arts. 3 to 8: obligations of a supplier
#guard supplyObligations .cat1 false false = ⟨true, false, true, true, true, true, true, true⟩
#guard supplyObligations .cat2A false false = ⟨false, true, true, true, false, true, true, true⟩
#guard supplyObligations .cat2A true false = ⟨false, false, false, false, false, false, true, true⟩
#guard supplyObligations .cat1 false true = ⟨true, false, true, true, true, false, true, true⟩
#guard supplyObligations .cat3 false false = ⟨false, false, false, false, false, false, false, true⟩

-- Art. 5(2), (3): documentation of a mixture without its composition is incomplete
#guard (Document.mk true true false false true true).complete
#guard !(Document.mk true true false true true true).complete

-- Art. 5(5): a transaction of 15 March 2026 is documented until 31 December 2029
#guard retainUntil ⟨2026, 3, 15⟩ = ⟨2029, 12, 31⟩
#guard !mayDiscard ⟨2026, 3, 15⟩ ⟨2029, 12, 31⟩
#guard mayDiscard ⟨2026, 3, 15⟩ ⟨2030, 1, 1⟩
#guard !mayDiscard ⟨2026, 12, 31⟩ ⟨2029, 12, 31⟩

-- Art. 5(6)
#guard reproductionAcceptable true true true true
#guard !reproductionAcceptable true true true false

-- Arts. 7 and 8
#guard labellingCompliant .cat3 false false
#guard !labellingCompliant .cat2B false true
#guard mustNotify true true
#guard !mayDisclosePersonalData .other

-- Art. 2(d), C-806/21
#guard isOperator true false
#guard !isOperator true true

-- Art. 15a(5): notified on 9 February 2026, no extension
#guard objectionPeriodEnd ⟨2026, 2, 9⟩ false = ⟨2026, 4, 9⟩
#guard delegatedActMayEnterIntoForce ⟨2026, 2, 9⟩ ⟨2026, 4, 10⟩ false false false
#guard !delegatedActMayEnterIntoForce ⟨2026, 2, 9⟩ ⟨2026, 4, 9⟩ false false false
#guard !delegatedActMayEnterIntoForce ⟨2026, 2, 9⟩ ⟨2026, 5, 10⟩ true false false

-- Art. 18
#guard inForceOn ⟨2005, 8, 18⟩
#guard !inForceOn ⟨2005, 8, 17⟩

end EuLaw.Health.DrugPrecursors.Tests
