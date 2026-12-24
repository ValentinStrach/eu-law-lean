import EuLawLean.Customs.EFTASimplification1989

/-! Worked cases for Regulation 2011/89 and the two Joint Committee Decisions No 1/89. -/

namespace EuLaw.Customs.EFTASimplification1989Tests

open EuLaw.Time EuLaw.Customs.EFTASimplification1989

-- Art. 3: published 13 July 1989, in force 14 July 1989.
#guard inForceOn == ⟨1989, 7, 14⟩
-- Arts. 1 to 3: a CT Art. 2(8) rule (1 July 1989) applies in the Community from 14 July 1989.
#guard communityApplication (ctApplication (.art2 8)) == ⟨1989, 7, 14⟩
-- SF Art. 4: the box 8 and box 31 rules only from 1 October 1989.
#guard communityApplication (sfApplication .art2) == ⟨1989, 10, 1⟩
-- CT Art. 6: Art. 4(1) colour marking not deferred, Art. 4(4) box 35 deferred.
#guard ctApplication (.art4 1) == ⟨1989, 7, 1⟩
#guard ctApplication (.art4 4) == ⟨1989, 10, 1⟩
-- CT Art. 6: Art. 2(12) (signature waiver) deferred, Art. 2(9) (Art. 61(3) deleted) not.
#guard ctApplication (.art2 12) == ⟨1989, 10, 1⟩
#guard ctApplication (.art2 9) == ⟨1989, 7, 1⟩

-- Current meaning: Sweden was an EFTA party in 1990 but not in 2026; Norway still is.
#guard stillEftaParty .sweden ⟨1990, 1, 1⟩
#guard !stillEftaParty .sweden ⟨2026, 12, 24⟩
#guard stillEftaParty .norway ⟨2026, 12, 24⟩
#guard !stillEftaParty .austria ⟨1995, 1, 1⟩
#guard stillEftaParty .austria ⟨1994, 12, 31⟩

-- SF Art. 1: copy 3 of an eight-copy set has a continuous yellow margin, copy 8 broken yellow.
#guard eightCopyMargin 3 == some (.continuous, .yellow)
#guard eightCopyMargin 8 == some (.broken, .yellow)
#guard eightCopyMargin 9 == none
-- SF Art. 1(b): combined copy 4/5 is blue.
#guard fourCopyColour 4 == some .blue
-- A 297 mm edge (A4) carries 50 squares of 3 mm separated by 3 mm.
#guard squaresOnEdge 297 == 50

-- SF Art. 2(1): a Swiss exporter declaring for transit to a consignee in Norway must fill box 8.
#guard box8Required .transit false false true
-- Consignee in Japan and the Party allows a blank box: not required.
#guard !box8Required .transit false true true
-- Consignee in Japan but the Party does not allow it: required.
#guard box8Required .transit false true false
-- Export only, the Party does not require box 8.
#guard !box8Required .export false false false

-- SF Art. 2(2): export of containerised goods needing a commodity code.
/-- SF Art. 2(2): an export declaration of containerised goods needing box 33. -/
def exportCtx : Box31Context :=
  { identificationNeeded := true, box33Required := true, specificRules := false,
    containers := true }
/-- SF Art. 2(2): a box 31 with every particular that context requires. -/
def fullBox : Box31 :=
  { packagesOrBulk := true, tradeDescription := true, identifyingParticulars := true,
    preciseForClassification := true, specificRuleParticulars := false,
    containerMarks := true }
#guard box31Complete exportCtx fullBox
-- Container marks missing: incomplete.
#guard !box31Complete exportCtx { fullBox with containerMarks := false }

-- CT Art. 4(4): three types of goods of 1200, 800 and 50 kg.
#guard box35Entries [1200, 800, 50] == [some 2050, none, none]
#guard box35Entries [500] == [some 500]

-- SF Art. 3, CT Art. 5: old forms on 15 June 1991 with stock left, not after 1991.
#guard oldFormUsable ⟨1991, 6, 15⟩ false
#guard !oldFormUsable ⟨1991, 6, 15⟩ true
#guard oldFormUsable ⟨1991, 12, 31⟩ false
#guard !oldFormUsable ⟨1992, 1, 2⟩ false

-- CT Art. 1: no change of office of destination for goods "subject to duty".
#guard !changeOfDestinationPossible .subjectToDuty
#guard !changeOfDestinationPossible .subjectToRestrictions
#guard changeOfDestinationPossible .none

-- Appendix II, Art. 8: an EDP firm with a usable, complete list.
#guard specialListAllowable
  { edpRecords := true, usableByAuthorities := true, requiredParticulars := true,
    descriptiveExportList := false }
-- A paper-based firm using its export descriptive list (Art. 8(2)).
#guard specialListAllowable
  { edpRecords := false, usableByAuthorities := true, requiredParticulars := true,
    descriptiveExportList := true }
-- A paper-based firm with an ordinary list: not allowed.
#guard !specialListAllowable
  { edpRecords := false, usableByAuthorities := true, requiredParticulars := true,
    descriptiveExportList := false }
-- Art. 8a: single-type lists need prior Art. 8 authorisation.
#guard !singleTypeListAllowable true false true

-- Appendix II, Art. 45(3): TR Transfer Note numbers.
#guard validTRNumber "TR12345678"
#guard !validTRNumber "TR1234567"
#guard !validTRNumber "TX12345678"
#guard !validTRNumber "TR1234567A"

-- Appendix II, Art. 61(2): a TR Transfer Note ending in Switzerland, which requires customs.
#guard authenticator true true == .customsOffice
#guard authenticator true false == .railwayAuthority
#guard sheetsToAuthenticate .trTransferNote == [1, 2]
#guard sheetsToAuthenticate .consignmentNote == [2]

-- Appendix II, Art. 84(2): T 2 L authenticated with the export declaration number.
#guard T2LAuthentication.valid
  { officeNameAndStamp := true, officialSignature := true, date := true,
    registrationNumber := false, declarationNumber := true, onApplication := true }
-- Without the official's signature: invalid.
#guard !T2LAuthentication.valid
  { officeNameAndStamp := true, officialSignature := false, date := true,
    registrationNumber := true, declarationNumber := false, onApplication := true }
#guard bisValid true .officeStamp
#guard bisValid true (.byHand true)

-- Appendix II, Art. 92a: EDP-produced T 2 L with the special stamp and an undertaking.
#guard signatureWaiverAllowable true true true
#guard !signatureWaiverAllowable true false true

-- Annex D: an operation with ECU 6 500 at stake is covered by one voucher, ECU 9 000 is not.
#guard voucherCovers 6500
#guard !voucherCovers 9000
#guard guaranteeCountries.length == 18

end EuLaw.Customs.EFTASimplification1989Tests
