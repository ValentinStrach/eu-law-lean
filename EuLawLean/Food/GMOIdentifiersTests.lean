import EuLawLean.Food.GMOIdentifiers

/-!
# Tests for Commission Regulation (EC) No 65/2004 (unique identifiers for GMOs)

Realistic cases for Arts. 1 to 7 and the Annex. Apart from the worked example of the Annex
(CED-AB891-6), the identifiers are illustrative strings in the Annex format; they were not
checked against the OECD BioTrack database in this run.
-/

namespace EuLaw.Food.GMOIdentifiersTests

open EuLaw.Time EuLaw.Food EuLaw.Food.GMOIdentifiers

-- Art. 7: in force on publication, 16 January 2004.
#guard inForce == ⟨2004, 1, 16⟩

-- Arts. 5(2) and 6(3): 90 days following entry into force end on Thursday 15 April 2004.
#guard communicationDeadline [] == ⟨2004, 4, 15⟩

-- Annex, point 4: the worked example: C3 + E5 + D4 + A1 + B2 + 8 + 9 + 1 = 33, then 3 + 3 = 6.
#guard valueSum "CEDAB891".toList == 33
#guard verificationDigit "CEDAB891".toList == 6
#guard isValid "CED-AB891-6"
#guard develop "CED" "AB891" == some "CED-AB891-6"

-- Annex, point 4: a wrong verification digit, a missing dash or a lowercase letter is rejected.
#guard !isValid "CED-AB891-5"
#guard !isValid "CEDAB891-6"
#guard !isValid "ced-ab891-6"
#guard !isValid "CED-AB891-X"

-- Annex, point 1: two applicant digits require six event digits, three require five.
#guard isValid ((develop "CE" "AB8912").getD "")
#guard develop "CE" "AB891" == none
#guard develop "CEDA" "AB89" == none
#guard develop "CED" "AB8912" == none

-- Annex, points 5 and 6 (assumption): the slashed zero counts as 0 and differs from the letter O.
def withSlashedZero : String := "ABC-Ø1234-7"
#guard isValid withSlashedZero
#guard verificationDigit "ABCØ1234".toList == 7
#guard verificationDigit "ABCO1234".toList == 4

-- Annex, point 4: the iterated sum and its closed form.
#guard digitalRoot 0 == 0 && digitalRoot 9 == 9 && digitalRoot 18 == 9 && digitalRoot 208 == 1
#guard (List.range 300).all fun n => digitalRoot n == (if n = 0 then 0 else 1 + (n - 1) % 9)

-- Annex, point 4: a single substitution E -> F is caught; A -> J (1 -> 10) and a transposition
-- AB -> BA are not.
#guard !isValid "CFD-AB891-6"
#guard isValid "CED-JB891-6"
#guard isValid "CED-BA891-6"

-- Annex, Section B: micro-organisms and animals use Section A unless another format is endorsed.
#guard sectionAApplies .animal false && !sectionAApplies .animal true && sectionAApplies .plant true

-- Art. 1: a maize line under Directive 2001/18/EC is covered, a medicinal product is not.
def maize : EuLaw.Environment.GMO.Organism :=
  { techniques := [.recombinantNucleicAcid] }
#guard inScope ⟨maize, .dir2001_18, .authorised⟩
#guard inScope ⟨maize, .otherCommunity, .application⟩
#guard !inScope ⟨maize, .reg2309_93, .authorised⟩

-- Art. 2(1): an application listing two GMOs, one without identifier.
def appOk : List ApplicationGMO := [⟨"line 1", some "CED-AB891-6"⟩, ⟨"line 2", some "ABC-Ø1234-7"⟩]
def appMissing : List ApplicationGMO := [⟨"line 1", some "CED-AB891-6"⟩, ⟨"line 2", none⟩]
def appBadCheck : List ApplicationGMO := [⟨"line 1", some "CED-AB891-5"⟩]
#guard applicationComplete appOk
#guard !applicationComplete appMissing && !applicationComplete appBadCheck

-- Annex, point 2: a listed applicant keeps its code; a newcomer cannot take an existing code.
def table : List CodeEntry := [⟨"Cedar Seeds", "CED".toList⟩, ⟨"Abacus Crops", "ABC".toList⟩]
#guard applicantCodeOk table "Cedar Seeds" "CED".toList
#guard !applicantCodeOk table "Cedar Seeds" "CDS".toList
#guard !applicantCodeOk table "Newco" "ABC".toList
#guard applicantCodeOk table "Newco" "NEW".toList
#guard (registerApplicant table "Newco" "NEW".toList).length == 3
#guard registerApplicant table "Cedar Seeds" "CED".toList == table

-- Art. 2(2): BioTrack already has an identifier for the event: it is reused.
def biotrack : List DbEntry := [⟨"event AB891 in maize", "CED-AB891-6"⟩]
def bch : List DbEntry := [⟨"event X in rape", "ABC-Ø1234-7"⟩]
#guard identifierToUse biotrack bch "event AB891 in maize" "CED-ZZ999-1" == some "CED-AB891-6"
#guard identifierToUse biotrack bch "event X in rape" "CED-ZZ999-1" == some "ABC-Ø1234-7"
-- A new event: a correct proposal is accepted; a duplicate or ill-formed one is not.
#guard (develop "CED" "ZZ999").isSome
#guard identifierToUse biotrack bch "new event" ((develop "CED" "ZZ999").getD "") == develop "CED" "ZZ999"
#guard identifierToUse biotrack bch "new event" "ABC-Ø1234-7" == none
#guard identifierToUse biotrack bch "new event" "CED-ZZ999-0" == none
-- The same identifier written with a plain zero is still a duplicate (see Assumptions).
#guard isValid "ABC-01234-7" && usedIn bch "ABC-01234-7"
#guard identifierToUse biotrack bch "new event" "ABC-01234-7" == none

-- Annex, point 3: the stack of two events needs its own identifier.
#guard !stackedNovel "CED-AB891-6" ["CED-AB891-6", "ABC-Ø1234-7"] biotrack bch
#guard stackedNovel ((develop "CED" "AB8XS").getD "") ["CED-AB891-6", "ABC-Ø1234-7"] biotrack bch

-- Art. 3: the Commission communicates to the clearing house; the competent authority only if it
-- took the final decision.
def grantA : Grant := ⟨some "CED-AB891-6", some .commission, true, true⟩
def grantB : Grant := ⟨some "CED-AB891-6", some .competentAuthority, true, true⟩
def grantC : Grant := ⟨none, some .commission, true, true⟩
#guard grantCompliant false grantA && grantCompliant true grantB && !grantCompliant false grantB
#guard !grantCompliant true grantC

-- Arts. 4 to 6: a 1998 consent under Directive 90/220/EEC with and without an identifier.
def consentWith : Consent := ⟨.dir90_220, ⟨1998, 4, 22⟩, true⟩
def consentWithout : Consent := ⟨.dir90_220, ⟨1998, 4, 22⟩, false⟩
def consentNew : Consent := ⟨.dir2001_18, ⟨2004, 4, 19⟩, false⟩
#guard route consentWith == some .art5 && route consentWithout == some .art6
#guard route consentNew == none

-- Art. 4(2): the route follows from the consultation of the databases.
#guard routeAfterConsultation consentWithout biotrack bch "event AB891 in maize" == some .art5
#guard routeAfterConsultation consentWith biotrack bch "new event" == some .art6

-- Art. 5(2): the consent holder writes to the Commission on 14 April 2004 (in time) or
-- 16 April 2004 (late).
def m5 : Communication := ⟨.consentHolder, .commission, ⟨2004, 4, 14⟩, true, true, "CED-AB891-6"⟩
def m5late : Communication := { m5 with sent := ⟨2004, 4, 16⟩ }
#guard art5CommunicationOk [] false m5 && !art5CommunicationOk [] false m5late
#guard chapterIIICompliant [] consentWith m5 false false true (some .commission) true

-- Art. 6(3): the consent holder writes to the competent authority, which forwards immediately.
def m6 : Communication := ⟨.consentHolder, .competentAuthority, ⟨2004, 4, 15⟩, true, false, "ABC-Ø1234-7"⟩
#guard art6CommunicationOk [] m6 true && !art6CommunicationOk [] m6 false
#guard !art6CommunicationOk [] { m6 with recipient := .commission } true
#guard chapterIIICompliant [] consentWithout m6 false true true (some .commission) true
#guard !chapterIIICompliant [] consentWithout m5 false true true (some .commission) true

-- Link with Regulation 1830/2003: identifiers transmitted and registered are in the format.
def info : GMOTraceability.Art4Info := ⟨true, true, ["CED-AB891-6", "ABC-Ø1234-7"], false⟩
#guard art4InfoIdentifiersValid info
#guard !art4InfoIdentifiersValid { info with identifiers := ["CED-AB891"] }
#guard registerIdentifiersValid [⟨"CED-AB891-6", true, true, true⟩]

end EuLaw.Food.GMOIdentifiersTests
