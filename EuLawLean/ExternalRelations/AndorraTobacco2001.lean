import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Council Regulation (EC) No 2302/2001: preferential rate for tobacco products from Andorra

Source: Council Regulation (EC) No 2302/2001 of 15 November 2001 on the detailed rules for
applying Article 12(2) of the Agreement in the form of an Exchange of Letters between the
European Economic Community and the Principality of Andorra, OJ L 310, 28.11.2001, p. 1,
<https://eur-lex.europa.eu/eli/reg/2001/2302/oj>, text of CELEX 32001R2302 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32001R2302>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: the products of Art. 12(2) of the Agreement are eligible for the preferential rate on
  import into Andorra on presentation of the Annex certificate.
* Art. 2(2): a certificate is issued where the products of HS headings 2402 and 2403 are
  manufactured in the Community from raw tobacco in free circulation.
* Art. 3: no drawback of or exemption from customs duties for the raw tobacco used.
* Art. 4: a retroactive certificate may be issued within at most three months from export,
  bearing one of the listed endorsements.
* Art. 5: duplicates, endorsed and taking effect on the original's date.
* Art. 6(1): a certificate is valid four months from issue; Art. 6(2): late certificates may be
  accepted only for exceptional circumstances or products submitted before expiry.
* Art. 7: the preferential rate is requested when the customs debt is incurred, with the
  certificate supporting the declaration.
* Art. 8: the supporting documents (Community status of the raw tobacco, direct evidence of
  the processes) may be in two forms.
* Art. 9: certificates and supporting documents kept at least three years.
* Art. 10: mutual assistance between the customs authorities of the Member States and Andorra
  (recorded).
* Art. 11(5): in case of reasonable doubt, no reply within 10 months, or an insufficient reply,
  the preference is refused.
* Art. 12: penalties for incorrect documents (recorded).
* Art. 13: entry into force on the day following publication.
* Recital 1: the preferential rate is 60 % of the rate applied by Andorra to third countries.

Assumptions and readings:
* The 60 % share is kept in basis points (6000) and applied to a rate as `rate * 60 / 100`,
  rounded down.
* The endorsement lists are modelled by their languages, not by their exact multilingual
  strings (the text spells them in capitals with a leading slash).
* The Annex certificate is an image in the OJ and is not modelled.
-/

namespace EuLaw.ExternalRelations.AndorraTobacco2001

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.OfficialJournal

/-! ## The preferential rate (Art. 1 and recital 1) -/

/-- The share of Andorra's third-country rate, in basis points: 60 % is 6000. -/
def preferenceShareBp : Nat := 6000

/-- The preferential amount on a given Andorra rate, rounded down.
-/
def preferentialAmount (rateCents : Nat) : Nat :=
  rateCents * 60 / 100

/-- The preferential amount never exceeds the full rate.
-/
theorem preference_at_most_rate (rateCents : Nat) : preferentialAmount rateCents ≤ rateCents := by
  have h : rateCents * 60 ≤ rateCents * 100 := Nat.mul_le_mul_left rateCents (by decide)
  calc rateCents * 60 / 100 ≤ rateCents * 100 / 100 := Nat.div_le_div_right h
    _ = rateCents := Nat.mul_div_left rateCents (n := 100) (by decide)

/-- On 100,00 EUR the preference gives 60,00 EUR. -/
theorem preference_example : preferentialAmount 10000 = 6000 := by decide

/-! ## Art. 1 and Art. 2: headings and issue -/

/-- The two HS headings covered, 2402 and 2403. -/
def coveredHeadings : List Nat := [2402, 2403]

theorem coveredHeadings_count : coveredHeadings.length = 2 := rfl

theorem coveredHeadings_distinct : coveredHeadings.eraseDups.length = 2 := by decide

/-- Art. 2(2): the certificate is issued only for products made in the Community from raw
tobacco in free circulation. -/
def mayIssueCertificate (manufacturedInCommunity tobaccoInFreeCirculation : Bool) : Bool :=
  manufacturedInCommunity && tobaccoInFreeCirculation

theorem issue_iff (a b : Bool) :
    mayIssueCertificate a b = true ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> simp [mayIssueCertificate]

/-! ## Art. 3: no drawback -/

/-- Art. 3(1): drawback is excluded for raw tobacco used under a certificate. -/
def drawbackPermitted (certificateIssued : Bool) : Bool :=
  !certificateIssued

theorem no_drawback_with_certificate : drawbackPermitted true = false := rfl

theorem drawback_outside_certificates : drawbackPermitted false = true := rfl

/-! ## Art. 4: retroactive certificate -/

/-- Art. 4(1): the maximum delay for a retroactive certificate, in months. -/
def retroactiveMaxMonths : Nat := 3

/-- Art. 4(1): the deadline of a retroactive certificate, a Reg 1182/71 period from export.
-/
def retroactiveDeadline (exported : Date) : Nat :=
  periodEnd [] exported (.months retroactiveMaxMonths)

/-- Art. 4(1): the period never ends before three months. -/
theorem retroactive_not_before_three_months (d : Date) :
    (d.addMonths 3).toDays ≤ retroactiveDeadline d := by
  have h := lastDay_le_periodEnd [] d (.months 3)
  simpa [Period.lastDay, retroactiveMaxMonths, retroactiveDeadline] using h

/-- Art. 4(3): the twelve endorsement languages.
-/
def endorsementLanguages : List String :=
  ["ES", "DA", "DE", "EL", "EN", "FR", "IT", "NL", "PT", "FI", "SV", "ET"]

theorem endorsementLanguages_count : endorsementLanguages.length = 12 := rfl

theorem endorsementLanguages_distinct : endorsementLanguages.eraseDups.length = 12 := by decide

/-! ## Art. 5: duplicates -/

/-- Art. 5(2): the nine duplicate endorsement languages.
-/
def duplicateLanguages : List String :=
  ["ES", "DA", "EN", "IT", "NL", "PT", "FI", "SV", "FR"]

theorem duplicateLanguages_count : duplicateLanguages.length = 9 := rfl

theorem duplicateLanguages_distinct : duplicateLanguages.eraseDups.length = 9 := by decide

/-! ## Art. 6: validity -/

/-- Art. 6(1): the validity of the certificate, in months.
-/
def validityMonths : Nat := 4

/-- Art. 6(2): a late certificate is accepted for exceptional circumstances or products
submitted before expiry. -/
def mayAcceptLate (exceptional submittedBeforeExpiry : Bool) : Bool :=
  exceptional || submittedBeforeExpiry

theorem late_accepted_iff (a b : Bool) :
    mayAcceptLate a b = true ↔ a = true ∨ b = true := by
  cases a <;> cases b <;> simp [mayAcceptLate]

theorem late_refused_without_reason : mayAcceptLate false false = false := rfl

/-! ## Art. 9: preservation -/

/-- Art. 9: the minimum preservation period, in years.
-/
def preservationYears : Nat := 3

theorem preservation_positive : 0 < preservationYears := by decide

/-! ## Art. 11(5): subsequent verification -/

/-- Art. 11(5): the reply period, in months, after which the preference is refused.
-/
def verificationReplyMonths : Nat := 10

/-- Art. 11(5): refusal where there is no reply or an insufficient one.
-/
def refusesPreference (noReply insufficientReply : Bool) : Bool :=
  noReply || insufficientReply

theorem no_refusal_with_adequate_reply : refusesPreference false false = false := rfl

theorem refusal_without_reply : refusesPreference true false = true := rfl

/-! ## Art. 13: entry into force -/

/-- Publication date, from the OJ reference ("L 310, 28/11/2001").
-/
def publicationDate : Date := ⟨2001, 11, 28⟩

/-- Art. 13: entry into force on the day following publication.
-/
def entryDate : Date := entryIntoForce publicationDate (some .dayFollowing)

theorem entry_one_day_after : entryDate.toDays = publicationDate.toDays + 1 :=
  entryIntoForce_offset publicationDate .dayFollowing 1 rfl

/-- Adoption date, from the title ("15 November 2001"). -/
def adoptionDate : Date := ⟨2001, 11, 15⟩

theorem entry_after_adoption : adoptionDate.toDays < entryDate.toDays := by decide

end EuLaw.ExternalRelations.AndorraTobacco2001
