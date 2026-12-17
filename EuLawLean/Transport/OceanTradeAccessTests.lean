import EuLawLean.Transport.OceanTradeAccess

/-!
# Regulation (EEC) No 4058/86: tests

Worked cases for `OceanTradeAccess.lean`: cargoes, the UN Code exception, traders, the
four-week deadline, the countermeasure lists and the national measures.
-/

namespace EuLaw.Transport.OceanTradeAccessTests

open EuLaw.Time EuLaw.Transport.OceanTradeAccess

/-! ## Cargoes (Art. 1) -/

#guard cargoes.length == 5
#guard cargoes.contains .offshoreInstallations
#guard procedureApplicable true false
#guard procedureApplicable false true
#guard !procedureApplicable false false

-- The UN Code exception only in Code trades.
#guard covered ⟨.linerCode, false⟩
#guard !covered ⟨.linerCode, true⟩
#guard covered ⟨.linerNonCode, true⟩
#guard covered ⟨.passengers, true⟩

/-! ## Traders (Art. 2) -/

#guard traderKind true == .homeTrader
#guard traderKind false == .crossTrader

/-! ## Four weeks (Art. 3) -/

-- Request on Friday 1 May 2026: 28 days later is Friday 29 May 2026.
#guard commissionDeadline [] ⟨2026, 5, 1⟩ == (⟨2026, 5, 29⟩ : Date).toDays

/-! ## Countermeasures (Art. 4) -/

#guard countermeasures.length == 4
#guard economicCountermeasures.length == 3
#guard countermeasures.contains .diplomatic
#guard !economicCountermeasures.contains .diplomatic

/-! ## Specifications (Art. 5) -/

#guard specifications.length == 7
#guard specifications.contains .duration
#guard specifications.contains .maximumSailings

/-! ## National measures (Art. 6) -/

#guard mayActNationally false 100 60 false
#guard !mayActNationally false 50 60 false
#guard mayActNationally false 50 60 true
#guard !mayActNationally true 100 60 false
#guard !mayActNationally true 100 60 true

/-! ## Consultations (Art. 7) -/

-- Last consultation on Tuesday 1 September 2026: three months later is Tuesday 1 December.
#guard consultationDeadline [] ⟨2026, 9, 1⟩ == (⟨2026, 12, 1⟩ : Date).toDays

/-! ## Other OECD countries (Art. 8) -/

#guard oecdProcedureAvailable true true
#guard !oecdProcedureAvailable true false
#guard !oecdProcedureAvailable false true

/-! ## Entry into force (Art. 9) -/

#guard entryDate == ⟨1987, 7, 1⟩
#guard adoptionDate < entryDate

end EuLaw.Transport.OceanTradeAccessTests
