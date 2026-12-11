import EuLawLean.Company.IASRegulation

/-!
# Regulation (EC) No 1606/2002: tests

Fictitious companies run through `EuLaw.Company.IASRegulation`: a listed parent, a debt-only
issuer and a company listed in New York under Arts. 4 and 9, non-listed groups under the
Art. 5 options, a third-country issuer, and the adoption of standards under Arts. 3 and 6.
The Member State options are assumptions of the tests, not the law of a particular Member
State.
-/

namespace EuLaw.Company.IASRegulationTests

open EuLaw.Time EuLaw.Company.IASRegulation

-- Dates (Arts. 3(3), 4, 9, 10 and 11)
#guard entryIntoForceDate == ⟨2002, 9, 14⟩
#guard existingStandardsDeadline == ⟨2002, 12, 31⟩
#guard mandatoryStart == ⟨2005, 1, 1⟩
#guard deferredStart == ⟨2007, 1, 1⟩
#guard reviewDeadline == ⟨2007, 7, 1⟩

-- Companies (Arts. 4 and 9)
def listedSA : Company := ⟨true, .equity, false, none⟩
def bondIssuer : Company := ⟨true, .debtOnly, false, none⟩
def nyseListedAG : Company := ⟨true, .equity, true, some ⟨2000, 1, 1⟩⟩
def lateUSGaapNV : Company := ⟨true, .equity, true, some ⟨2003, 1, 1⟩⟩
def familyGroup : Company := ⟨true, .none, false, none⟩
def onlyNasdaq : Company := ⟨true, .none, true, some ⟨1998, 1, 1⟩⟩
def swissIssuer : Company := ⟨false, .equity, false, none⟩

-- Member State options (Arts. 5 and 9)
def strict : MSOptions := MSOptions.minimal
def liberal : MSOptions := ⟨true, true, .permit, .permit, .permit⟩
def demanding : MSOptions := ⟨false, false, .require, .require, .none⟩

-- Art. 4: listed parent, before and after 2005
#guard regime strict listedSA .consolidated ⟨2004, 1, 1⟩ == .nationalOnly
#guard regime liberal listedSA .consolidated ⟨2004, 7, 1⟩ == .mayIAS
#guard regime strict listedSA .consolidated ⟨2005, 1, 1⟩ == .mustIAS
#guard regime liberal listedSA .consolidated ⟨2026, 4, 1⟩ == .mustIAS
-- A financial year starting in 2004 and ending in 2005 is not caught (start date counts).
#guard regime strict listedSA .consolidated ⟨2004, 12, 31⟩ == .nationalOnly

-- Art. 9(a): debt-only issuer, deferral used or not
#guard regime liberal bondIssuer .consolidated ⟨2005, 1, 1⟩ == .mayIAS
#guard regime strict bondIssuer .consolidated ⟨2005, 1, 1⟩ == .mustIAS
#guard regime liberal bondIssuer .consolidated ⟨2007, 1, 1⟩ == .mustIAS

-- Art. 9(b): US GAAP since before publication, or only since 2003
#guard nyseListedAG.art9b == true
#guard lateUSGaapNV.art9b == false
#guard regime liberal nyseListedAG .consolidated ⟨2006, 4, 1⟩ == .mayIAS
#guard regime liberal lateUSGaapNV .consolidated ⟨2006, 4, 1⟩ == .mustIAS
#guard regime liberal nyseListedAG .consolidated ⟨2007, 4, 1⟩ == .mustIAS

-- Art. 5(a): annual accounts of listed companies
#guard regime strict listedSA .annual ⟨2026, 1, 1⟩ == .nationalOnly
#guard regime liberal listedSA .annual ⟨2026, 1, 1⟩ == .mayIAS
#guard regime demanding listedSA .annual ⟨2026, 1, 1⟩ == .mustIAS

-- Art. 5(b): non-listed groups, and a company listed only outside the Union
#guard regime strict familyGroup .consolidated ⟨2026, 1, 1⟩ == .nationalOnly
#guard regime liberal familyGroup .consolidated ⟨2026, 1, 1⟩ == .mayIAS
#guard regime demanding familyGroup .consolidated ⟨2026, 1, 1⟩ == .mustIAS
#guard regime demanding familyGroup .annual ⟨2026, 1, 1⟩ == .nationalOnly
#guard regime strict onlyNasdaq .consolidated ⟨2026, 1, 1⟩ == .nationalOnly

-- Art. 4: a third-country issuer listed in the Union is outside the Regulation
#guard regime demanding swissIssuer .consolidated ⟨2026, 1, 1⟩ == .outOfScope

-- Frameworks
#guard permitted (regime strict listedSA .consolidated ⟨2026, 1, 1⟩) .nationalGAAP == false
#guard permitted (regime liberal familyGroup .consolidated ⟨2026, 1, 1⟩) .nationalGAAP == true
#guard permitted (regime liberal familyGroup .consolidated ⟨2026, 1, 1⟩) .adoptedIAS == true

-- Art. 8: notification of Art. 5 measures
#guard mustNotify strict == false
#guard mustNotify demanding == true
#guard mustNotify { strict with deferDebtOnly := true } == false

-- Link with Directive 2013/34/EU, Art. 23(1) and (2)
#guard EuLaw.Company.Accounting.consolidationExempt true .small (isPIE listedSA) == false
#guard EuLaw.Company.Accounting.consolidationExempt true .small (isPIE familyGroup) == true

-- Arts. 3 and 6: adoption of a standard
def ifrs17 : Standard :=
  ⟨"IFRS 17", .ifrs, true, true, true, true, true, true, true⟩
def contested : Standard :=
  { ifrs17 with name := "Hypothetical IFRS", publicGood := false }
def cleanScrutiny : Scrutiny := ⟨true, ⟨2021, 9, 1⟩, none⟩
def lateOpposition : Scrutiny := ⟨true, ⟨2021, 9, 1⟩, some ⟨2021, 12, 15⟩⟩
def timelyOpposition : Scrutiny := ⟨true, ⟨2021, 9, 1⟩, some ⟨2021, 11, 30⟩⟩
def endorse (s : Scrutiny) : Endorsement := ⟨s, true, true⟩
#guard cleanScrutiny.deadline == ⟨2021, 12, 1⟩
#guard adopted ifrs17 (endorse cleanScrutiny) == true
#guard adopted ifrs17 (endorse lateOpposition) == true
#guard adopted ifrs17 (endorse timelyOpposition) == false
#guard adopted contested (endorse cleanScrutiny) == false
#guard adopted ifrs17 { endorse cleanScrutiny with publishedInFull := false } == false
#guard compliesWithAdoptedIAS [(ifrs17, endorse cleanScrutiny)] == true
#guard compliesWithAdoptedIAS [(ifrs17, endorse cleanScrutiny), (contested, endorse cleanScrutiny)] == false

-- Art. 7(2)
#guard mustReportNonAdoption false == true

end EuLaw.Company.IASRegulationTests
