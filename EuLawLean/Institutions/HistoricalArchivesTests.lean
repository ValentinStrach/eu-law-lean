import EuLawLean.Institutions.HistoricalArchives

/-!
# Tests: Regulation (EEC, Euratom) No 354/83, historical archives

Facts (harms, overriding public interest, consent) are inputs, as a file would present them.
Establishment-plan figures in the contribution tests are illustrative, not the official ones.
-/

namespace EuLaw.Institutions.HistoricalArchives.Tests

open EuLaw.Time EuLaw.Institutions.AccessToDocuments EuLaw.Institutions.HistoricalArchives

/-! ## Entry into force of the amending acts (matches the CELLAR consolidated versions) -/

-- 1700/2003: published 27.9.2003, 20th day following: 17 October 2003 (01983R0354-20031017).
#guard reg1700EntryIntoForce == ⟨2003, 10, 17⟩
-- 2015/496: published 25.3.2015, day following: 26 March 2015 (01983R0354-20150326).
#guard reg2015_496EntryIntoForce == ⟨2015, 3, 26⟩

/-! ## Art. 1(1): the 30-year rule -/

-- A Council note of 15 March 1996 opens on 16 March 2026.
#guard openingDate ⟨1996, 3, 15⟩ == ⟨2026, 3, 16⟩
-- A Commission memo of 15 December 1996 is not yet open on 10 December 2026 ...
#guard !periodExpired ⟨1996, 12, 15⟩ ⟨2026, 12, 10⟩
-- ... nor on its 30th anniversary, but it is the day after.
#guard !periodExpired ⟨1996, 12, 15⟩ ⟨2026, 12, 15⟩
#guard periodExpired ⟨1996, 12, 15⟩ ⟨2026, 12, 16⟩
-- 29 February 1996: no 29 February in 2026, the period ends on 28 February (1182/71 Art. 3(2)(c)).
#guard openingDate ⟨1996, 2, 29⟩ == ⟨2026, 3, 1⟩
-- Annual-batch practice: a document of 30 June 1995 is legally open from 1 July 2025, but in a
-- batch only on 1 January 2026.
#guard openingDate ⟨1995, 6, 30⟩ == ⟨2025, 7, 1⟩
#guard batchOpeningDate ⟨1995, 6, 30⟩ == ⟨2026, 1, 1⟩

/-! ## Art. 7: transfer to the historical archives within 15 years -/

#guard Date.ofDays (transferDeadline ⟨2011, 6, 1⟩) == ⟨2026, 6, 1⟩
#guard transferDeadline ⟨2011, 6, 1⟩ < openingDay ⟨2011, 6, 1⟩

/-! ## Art. 5: declassification reviews -/

-- A SECRET UE document of 2001: first review by 2026, then at least every 5 years.
#guard firstReviewYear ⟨2001, 4, 2⟩ == 2026
#guard reviewsCompliant ⟨2001, 4, 2⟩ [] 2026
#guard !reviewsCompliant ⟨2001, 4, 2⟩ [] 2027
#guard reviewsCompliant ⟨2001, 4, 2⟩ [2026] 2031
#guard !reviewsCompliant ⟨2001, 4, 2⟩ [2026] 2032
-- An early review (2020) moves the next one forward to 2025.
#guard !reviewsCompliant ⟨2001, 4, 2⟩ [2020, 2026] 2026
#guard reviewsCompliant ⟨2001, 4, 2⟩ [2020, 2025] 2030
-- A first review in 2027 is too late, whatever follows.
#guard !reviewsCompliant ⟨2001, 4, 2⟩ [2027, 2030] 2030

/-! ## Art. 8: deposit at the EUI -/

#guard Body.commission.deposit == .mandatory
#guard (Body.legislatorBody "EDPS").deposit == .mandatory
#guard Body.cjeu.deposit == .voluntary
#guard Body.ecb.deposit == .voluntary
#guard (Body.treatyBody "EIB").deposit == .notApplicable

-- Paper file: original and copy; original kept back for legal reasons: copy only; digital
-- archive: permanent access for the EUI, preserved by the institution.
#guard deposit { digital := false } == ⟨true, true, false, false⟩
#guard deposit { digital := false, originalExcluded := true } == ⟨false, true, false, false⟩
#guard deposit { digital := true } == ⟨false, false, true, true⟩

-- Art. 8(2): microform sets to Member States not hosting the institution.
#guard mustSupplyMicroforms true false
#guard !mustSupplyMicroforms true true
-- Art. 6: consultation by a Member State releasing a document covered by Art. 2 or 3.
#guard memberStateMustConsult true true
#guard !memberStateMustConsult false true

/-! ## Arts. 1 to 3: access decisions on 10 December 2026 -/

def today : Date := ⟨2026, 12, 10⟩

-- Personal data in a staff file, no necessity shown (Regulation 2018/1725 Art. 9).
def noNecessity : PersonalData :=
  { necessityEstablished := false, prejudiceRisk := true, proportionate := false }
-- A researcher showing necessity, no risk for the data subject.
def researcher : PersonalData :=
  { necessityEstablished := true, prejudiceRisk := false, proportionate := false }

-- A 1994 Commission file on monetary policy: the economic policy exception has lapsed,
-- the staff annex is withheld: partial access.
def emuFile : ArchiveDoc :=
  { created := ⟨1994, 5, 2⟩,
    parts := [{ harms := [.economicPolicy, .internationalRelations] },
              { personalData := some noNecessity }] }
#guard access emuFile today == .partialAccess
#guard (releasedParts emuFile).length == 1
-- With a researcher establishing necessity, the whole file opens.
#guard access { emuFile with parts := [{ harms := [.economicPolicy] },
                                       { personalData := some researcher }] } today == .fullAccess

-- 1990 State aid file with a company's trade secrets: withheld after consultation of the
-- company (Art. 2(3)), unless an overriding public interest.
def aidFile : ArchiveDoc :=
  { created := ⟨1990, 1, 10⟩, parts := [{ harms := [.commercialInterests] }] }
#guard mustInformPersonConcerned aidFile
#guard access aidFile today == .refusal
#guard access { aidFile with parts := [{ harms := [.commercialInterests],
                                         overridingPublicInterest := true }] } today == .fullAccess

-- Art. 3: a Euratom-classified 1975 document, never declassified.
#guard access { created := ⟨1975, 1, 1⟩, classified := .euratom, parts := [{}] } today == .refusal
-- Art. 2(4): a SECRET UE document of 1980: refused without consent, open with it.
#guard access { created := ⟨1980, 1, 1⟩, classified := .sensitive .secret, parts := [{}] } today
  == .refusal
#guard access { created := ⟨1980, 1, 1⟩, classified := .sensitive .secret,
                originatorConsent := true, parts := [{}] } today == .fullAccess

-- A 2000 document is not yet open under this Regulation: apply for access under 1049/2001.
#guard access { created := ⟨2000, 1, 1⟩, parts := [{ harms := [.defence] }] } today == .viaReg1049
-- Art. 1(3): a 2020 press release stays public.
#guard access { created := ⟨2020, 1, 1⟩, previouslyPublic := true, parts := [{}] } today
  == .fullAccess
-- Art. 1(2)(b), Art. 7: a document eliminated at the initial sorting is not opened.
#guard access { created := ⟨1980, 1, 1⟩, inHistoricalArchives := false, parts := [{}] } today
  == .viaReg1049

/-! ## Art. 8(10): contributions -/

-- Illustrative: EUR 1 000 000 among three depositors with plans of 30 000, 7 000 and 3 000 posts.
#guard contributions 1000000 [30000, 7000, 3000] == [750000, 175000, 75000]
-- Rounding: shares sum to at most the total.
#guard contributions 1000 [1, 1, 1] == [333, 333, 333]
#guard (contributions 1000 [1, 1, 1]).sum ≤ 1000
-- Recalculation: a new depositor, or five years.
#guard recalculationDue true 1
#guard recalculationDue false 5
#guard !recalculationDue false 4

end EuLaw.Institutions.HistoricalArchives.Tests
