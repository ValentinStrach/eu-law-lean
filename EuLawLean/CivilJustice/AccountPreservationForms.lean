import EuLawLean.CivilJustice.AccountPreservation

/-!
# Forms for the European Account Preservation Order (Implementing Regulation 2016/1823)

[OJ L 283, 19.10.2016, pp. 1 to 48](https://eur-lex.europa.eu/eli/reg_impl/2016/1823/oj/eng),
CELEX 32016R1823. CELLAR lists a single consolidation, 02016R1823-20161019, available in French,
Lithuanian and Slovak. The [French consolidation](https://eur-lex.europa.eu/eli/reg_impl/2016/1823/2016-10-19/fra)
and the English OJ text were checked on 12 December 2026. The corrigenda of 11 April 2017
(Lithuanian and Slovak) and 2 June 2022 (French) do not change the English text. CELLAR lists
no amending act. The English article cache uses the OJ text. No proposed changes are applied.

Art. 1(1) to (9) assigns the nine mandatory forms to procedural steps defined by
[Regulation 655/2014](https://eur-lex.europa.eu/eli/reg/2014/655/2025-05-01/eng).
[K.H.K., C-555/18](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:62018CJ0555),
para. 33, confirms the prescribed application form. Annex I, sections 6, 7 and 10.2, distinguish
a known bank from a request for account information. Annex II and Art. 19(4) of Regulation
655/2014 distinguish the version of an issued order for each bank from the version for the
parties. The application date is the same as the entry into force in Art. 2.

Assume an underlying cross-border case within Regulation 655/2014. The court of origin and the
State maintaining the account can coincide when the creditor is domiciled in another Member State.
The procedural steps below assume their stated factual trigger. Form selection does not decide the
merits or procedural admissibility of a remedy. Individual form fields beyond the selected Annex I
and II instructions, language, authentication and the means and timing of transmission are outside
the model.
-/

namespace EuLaw.CivilJustice.AccountPreservationForms

open EuLaw.Time (Date)
open EuLaw.CivilJustice.BrusselsIa (Country)
open EuLaw.CivilJustice.AccountPreservation (Basis Remedy)

/-- Art. 1(1) to (9): the nine standard forms, numbered by annex. -/
inductive Form where
  | annexI | annexII | annexIII | annexIV | annexV | annexVI | annexVII | annexVIII | annexIX
  deriving DecidableEq, Repr

/-- Art. 1 and Regulation 655/2014: acts performed in a preservation proceeding.
    The Art. 10(2) revocation follows failure to prove the initiation of proceedings by the
    applicable deadline, including an extension. Transmission under Art. 36(5) concerns a
    decision requiring implementation abroad (Annex VIII, box 6.3). -/
inductive Step where
  | applyForOrder | issueOrder | revokeForMissingProceedingsProof
  | declarePreservation | requestReleaseOfExcess | acknowledgeTransmission
  | applyForRemedy (remedy : Remedy)
  | transmitRevocationOrModification (remedy : Remedy)
  | appealRemedyDecision (remedy : Remedy)
  /-- Regulation 655/2014, Art. 35(2): where national law permits, the issuing court modifies
      or revokes the order of its own motion because circumstances have changed. -/
  | ownMotionDecision
  /-- Regulation 655/2014, Art. 37: either party appeals a decision under Art. 35(2). -/
  | appealOwnMotionDecision
  /-- Regulation 655/2014, Art. 21: appeal against refusal of the initial order. -/
  | appealRefusalOfOrder
  deriving DecidableEq, Repr

/-- Art. 1(1) to (9), Art. 2 and recitals 2 to 4: the mandatory form for this step, if one is
    prescribed. Apply Regulation 655/2014, Arts. 8(1), 19(1), 10(2), 25(1), 27(2), 29(2),
    36(1), 36(5) and 37 respectively. A request to substitute security (Art. 38) is outside the
    Arts. 33 to 35 procedure; an Art. 21 appeal is distinct from an Art. 37 appeal. -/
def requiredForm (on : Date) (origin enforcement : Country) (step : Step) : Option Form :=
  if !(AccountPreservation.appliesOn on && AccountPreservation.bound origin &&
       AccountPreservation.bound enforcement) then none else
  match step with
  | .applyForOrder => some .annexI
  | .issueOrder => some .annexII
  | .revokeForMissingProceedingsProof =>
    if origin != enforcement then some .annexIII else none
  | .declarePreservation => some .annexIV
  | .requestReleaseOfExcess => some .annexV
  | .acknowledgeTransmission => some .annexVI
  | .applyForRemedy r => if r.appealable then some .annexVII else none
  | .transmitRevocationOrModification r =>
    if r.appealable && r.place == .origin && origin != enforcement then some .annexVIII else none
  | .appealRemedyDecision r => if r.appealable then some .annexIX else none
  | .ownMotionDecision => none
  | .appealOwnMotionDecision => some .annexIX
  | .appealRefusalOfOrder => none

/-- Art. 1(8), Annex VIII and Regulation 655/2014, Art. 36(5): implementation with respect
    to an account in the State of origin does not require the cross-border transmission form. -/
theorem local_implementation_no_transmission_form (d : Date) (s : Country) (r : Remedy) :
    requiredForm d s s (.transmitRevocationOrModification r) = none := by
  simp [requiredForm]

/-- Art. 1(1), Annex I, sections 6 and 7: the creditor can identify the bank (e.g. by IBAN,
    BIC, or name and address), or can only give reasons for locating an account in a State. -/
inductive BankIdentification where
  | identifiable
  | unknown (substantiatedReasonsForAccountInState : Bool)
  deriving DecidableEq, Repr

/-- Art. 1(1), Annex I, sections 6, 7 and 10.2: bank details, a request to obtain them, or
    such a request with the additional justification for a title not yet enforceable. -/
inductive BankSection where
  | bankDetails | informationRequest | informationRequestWithJustification
  deriving DecidableEq, Repr

/-- Art. 1(1), Annex I, sections 6, 7 and 10.2, and Regulation 655/2014, Art. 14(1):
    the section available for this bank or State on a Form I application. An identifiable bank
    suffices even without the account number. For an unknown bank the creditor must substantiate
    its presence in this State and hold a payment title obtained in a participating State.
    Without enforceability the amount must also be substantial and the evidence must establish
    the urgent need, including jeopardised enforcement and substantial financial deterioration. -/
def applicationBankSection (state : Country) (bank : BankIdentification) (basis : Basis)
    (substantialAmount urgentNeedEstablished : Bool) : Option BankSection :=
  if !AccountPreservation.bound state then none else
  match bank, basis with
  | .identifiable, _ => some .bankDetails
  | .unknown reason, .title t =>
    if reason && AccountPreservation.bound t.state &&
       AccountPreservation.accountInfoAvailable basis substantialAmount urgentNeedEstablished then
      if t.enforceable then some .informationRequest else some .informationRequestWithJustification
    else none
  | .unknown _, _ => none

/-- Art. 1(1), Annex I, sections 6 and 7: an identifiable bank and an unknown bank are different
    even for a creditor who has already initiated proceedings but has no title. -/
theorem no_title_unknown_bank (s : Country) (reason large urgent : Bool) :
    applicationBankSection s (.unknown reason) .duringProceedings large urgent = none := by
  simp [applicationBankSection]

/-- Art. 1(2), Annex II: bank identifiers shown in section 5 of Part A of an order and whether
    Part B (including the court's reasoning) accompanies that copy. -/
structure OrderCopy where
  banksInPartA : List String
  includesPartB : Bool
  deriving DecidableEq, Repr

/-- Art. 1(2), Annex II: a separate Part A for each bank, and a common version of Parts A and B
    for the debtor and creditor. Only one Part B is filled in for the order. -/
structure OrderCopies where
  forBanks : List OrderCopy
  forCreditorAndDebtor : OrderCopy
  deriving DecidableEq, Repr

/-- Art. 1(2), Annex II, Part A section 5 and instructions to Parts A and B; Regulation 655/2014,
    Art. 19(1) and (4). Input each affected account's bank identifier, with at least one account.
    Equal identifiers denote the same bank, even when it holds several affected accounts. -/
def issueCopies (firstBank : String) (remainingBanks : List String) : OrderCopies :=
  let banks := (firstBank :: remainingBanks).eraseDups
  { forBanks := banks.map fun bank => ⟨[bank], false⟩
    forCreditorAndDebtor := ⟨banks, true⟩ }

/-- Art. 1(2), Annex II: every copy intended for a bank identifies only that bank in section 5
    and omits Part B. -/
theorem bank_copy_excludes_partB (first : String) (rest : List String) (c : OrderCopy)
    (h : c ∈ (issueCopies first rest).forBanks) :
    ∃ bank, c.banksInPartA = [bank] ∧ c.includesPartB = false := by
  obtain ⟨bank, _, rfl⟩ := List.mem_map.mp h
  exact ⟨bank, rfl, rfl⟩

/-- Art. 1(2), Annex II: every affected bank receives its individual Part A and appears in
    the common Part A for the parties, who also receive Part B. -/
theorem affected_bank_and_parties_receive_copies (first bank : String) (rest : List String)
    (h : bank ∈ first :: rest) :
    ⟨[bank], false⟩ ∈ (issueCopies first rest).forBanks ∧
      bank ∈ (issueCopies first rest).forCreditorAndDebtor.banksInPartA ∧
      (issueCopies first rest).forCreditorAndDebtor.includesPartB = true := by
  have listed := List.mem_eraseDups.mpr h
  exact ⟨List.mem_map.mpr ⟨bank, listed, rfl⟩, listed, rfl⟩

end EuLaw.CivilJustice.AccountPreservationForms
