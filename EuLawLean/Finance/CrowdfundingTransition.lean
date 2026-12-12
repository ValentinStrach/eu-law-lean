import EuLawLean.Finance.Crowdfunding

/-!
# Commission Delegated Regulation (EU) 2022/1988 on the crowdfunding transition

[Delegated Regulation (EU) 2022/1988](https://eur-lex.europa.eu/eli/reg_del/2022/1988/oj/eng),
OJ L 273, 21 October 2022, p. 3. CELLAR, 12 December 2026: original English text
32022R1988, no consolidated version. Its two articles extend a historical period in
[Regulation (EU) 2020/1503](https://eur-lex.europa.eu/eli/reg/2020/1503/oj/eng), Art. 48(1).
The extension has expired. This module reuses the dates and the earlier-authorisation
cutoff in `Crowdfunding` and separates the original period from the additional year.

Art. 1: the service must already have been provided under applicable national law before
10 November 2021. An existing platform cannot rely on its age for a newly introduced
service. Following the [Commission answer in ESMA Q&A 798](https://www.esma.europa.eu/publications-data/questions-answers/798),
national law can include general private law even without a specific licensing regime.
This is interpretative guidance. The effective national rules and continuity of the
particular service are inputs. The earlier dates in that answer precede the extension.

Art. 2: the act entered into force on 22 October 2022 but applied from 11 November 2022.
Use the inclusive final day of 10 November 2023 as in the parent module. The day of
authorisation itself is excluded. Failure to qualify here says nothing about permission
under an authorisation, other national regimes or servicing existing contracts.
-/

namespace EuLaw.Finance.Crowdfunding.Transition

open EuLaw.Time

/-- Art. 1 and Regulation 2020/1503 Arts. 1, 2 and 48(1): facts for a single service
    of the provider, assessed on the day in question. The starting date concerns this
    service, not incorporation, registration or the date of an authorisation application. -/
structure Service where
  scope : ScopeFacts
  throughPlatform : Bool
  activity : Activity
  firstProvided : Date
  continuingUnderNationalLaw : Bool
  authorisedOn : Option Date
  deriving Repr

/-- Art. 1 with Art. 48(1) of Regulation 2020/1503 and ESMA Q&A 798: the extension
    leaves the conditions relating to the service unchanged. -/
def Service.eligible (s : Service) : Bool :=
  s.scope.applies && isCrowdfundingService s.throughPlatform s.activity &&
    decide (s.firstProvided < applicationDate) && s.continuingUnderNationalLaw

/-- Arts. 1 and 2: legal basis for continuing this service under national law. -/
inductive Period where
  | original | extension
  deriving DecidableEq, Repr

/-- Arts. 1 and 2: which period, if any, supports continuation? The original period
    still governs between entry into force of the delegated act and its application. -/
def Service.basis (s : Service) (d : Date) : Option Period :=
  if !s.eligible || decide (d < applicationDate) then none
  else if d < extensionApplies then
    if mayContinueUnderNationalLaw originalTransitionalEnd s.authorisedOn d then some .original
    else none
  else if transitionalPermitted s.authorisedOn d then some .extension
  else none

/-- Art. 2: the day following publication precedes the first day of application,
    which directly follows the last day of the original period. -/
theorem application_follows_original :
    extensionInForce < extensionApplies ∧
    originalTransitionalEnd.toDays + 1 = extensionApplies.toDays := by decide

/-- Art. 1: there is no extension for a new service even on an established platform. -/
theorem new_service_excluded (s : Service) (d : Date) (h : applicationDate ≤ s.firstProvided) :
    s.basis d = none := by
  have hn : ¬ s.firstProvided < applicationDate := Nat.not_lt_of_ge h
  simp [Service.basis, Service.eligible, hn]

/-- Art. 1 with Art. 48(1) of Regulation 2020/1503: authorisation ends reliance on
    either period, including the day of the grant. -/
theorem grant_ends_transition (s : Service) (a d : Date) (ha : s.authorisedOn = some a)
    (h : a ≤ d) : s.basis d = none := by
  have hn : ¬ d < a := Nat.not_lt_of_ge h
  simp [Service.basis, ha, transitionalPermitted, mayContinueUnderNationalLaw, hn]

/-- Arts. 1 and 2: for an eligible service the extension is decisive exactly on days
    allowed by the extended rule but excluded by the original deadline. -/
theorem extension_iff (s : Service) (d : Date) :
    s.basis d = some .extension ↔
      s.eligible = true ∧ transitionalPermitted s.authorisedOn d = true ∧
        mayContinueUnderNationalLaw originalTransitionalEnd s.authorisedOn d = false := by
  by_cases early : d < extensionApplies
  · rw [extension_seamless s.authorisedOn d early]
    simp [Service.basis, early]
  · have begins : applicationDate ≤ extensionApplies := by decide
    have later : ¬ d < applicationDate :=
      Nat.not_lt_of_ge (Nat.le_trans begins (Nat.le_of_not_gt early))
    have past : ¬ d ≤ originalTransitionalEnd := by
      have bound := application_follows_original.2
      have hd : extensionApplies.toDays ≤ d.toDays := Nat.le_of_not_gt early
      show ¬ d.toDays ≤ originalTransitionalEnd.toDays
      omega
    simp [Service.basis, early, later, mayContinueUnderNationalLaw, past]

end EuLaw.Finance.Crowdfunding.Transition
