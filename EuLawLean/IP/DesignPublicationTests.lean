import EuLawLean.IP.DesignPublication

/-!
# Deferred publication of national registered designs under Directive (EU) 2024/2823
-/

namespace EuLaw.IP.Designs.Publication.Tests

open EuLaw.Time

-- Art. 30(1): a furniture company files on 9 December 2027, claiming priority from
-- 31 August 2027. Thirty months from priority ends in February 2030, a 28-day month.
private def chair : Filing := {
  filed := ⟨2027, 12, 9⟩
  priority := some ⟨2027, 8, 31⟩
  endRequestedAtFiling := some ⟨2030, 2, 28⟩
  registered := some ⟨2028, 1, 13⟩ }

#guard latestEnd chair.filed chair.priority == ⟨2030, 2, 28⟩
#guard latestEnd chair.filed none == ⟨2030, 6, 9⟩
#guard chair.deferredUntil == some ⟨2030, 2, 28⟩
#guard { chair with endRequestedAtFiling := some ⟨2030, 3, 1⟩ }.deferredUntil == none
#guard { chair with priority := none, endRequestedAtFiling := some ⟨2030, 3, 1⟩ }.deferredUntil
  == some ⟨2030, 3, 1⟩
#guard { chair with endRequestedAtFiling := some ⟨2029, 3, 19⟩ }.deferredUntil == some ⟨2029, 3, 19⟩

-- Art. 30(1), (2): a request made only after filing creates no paragraph 1 entitlement.
-- Without registration the office has no paragraph 2 or 3 duty for this design yet.
#guard assess { chair with endRequestedAtFiling := none } ⟨2028, 1, 14⟩ (.ordinary false) == .noDefermentEstablished
#guard assess chair ⟨2027, 12, 8⟩ (.ordinary false) == .notYetFiled
#guard assess chair ⟨2028, 1, 12⟩ (.ordinary false) == .notYetRegistered
#guard assess { chair with registered := none } ⟨2030, 3, 1⟩ (.ordinary false) == .notYetRegistered

-- Art. 30(2), (3): the office publishes the fact of deferment while restricting inspection.
-- Access to specified material under a national safeguard does not trigger general release.
#guard assess chair ⟨2028, 1, 13⟩ (.ordinary false) == .mentionRequired .deferred .restricted
#guard assess chair ⟨2028, 1, 13⟩ (.ordinary false) none true
  == .mentionRequired .deferred .underNationalSafeguard

-- Art. 30(4): expiry ends the ordinary embargo. The holder may also request an earlier
-- release date; a request for a later date cannot prolong the selected period.
#guard assess chair ⟨2030, 2, 27⟩ (.ordinary false) == .mentionRequired .deferred .restricted
#guard assess chair ⟨2030, 2, 28⟩ (.ordinary false) == .mentionRequired .publish .allEntriesAndFilePublic
#guard assess chair ⟨2029, 3, 18⟩ (.ordinary false) (some ⟨2029, 3, 19⟩)
  == .mentionRequired .deferred .restricted
#guard assess chair ⟨2029, 3, 19⟩ (.ordinary false) (some ⟨2029, 3, 19⟩)
  == .mentionRequired .publish .allEntriesAndFilePublic
#guard assess chair ⟨2030, 2, 28⟩ (.ordinary false) (some ⟨2030, 3, 15⟩)
  == .mentionRequired .publish .allEntriesAndFilePublic

-- Art. 30(5): a surrender request submitted before publication prevents that publication.
#guard assess chair ⟨2030, 2, 27⟩ (.ordinary true) == .mentionRequired .preventedBySurrender .restricted
#guard assess chair ⟨2030, 2, 28⟩ (.ordinary true) == .mentionRequired .preventedBySurrender .nationalProcedure

-- Art. 30(6): expiry alone cannot trigger publication in a request-only jurisdiction.
-- A fee paid to the office counts only if national law deems its receipt a request.
#guard assess chair ⟨2030, 2, 27⟩ (.onRequest true false) == .mentionRequired .deferred .restricted
#guard assess chair ⟨2030, 2, 28⟩ (.onRequest true false) == .mentionRequired .awaitingHolderRequest .nationalProcedure
#guard assess chair ⟨2030, 2, 28⟩ (.onRequest false true) == .mentionRequired .awaitingHolderRequest .nationalProcedure
#guard assess chair ⟨2030, 2, 28⟩ (.onRequest true true) == .mentionRequired .publish .nationalProcedure
#guard assess chair ⟨2029, 6, 1⟩ (.onRequest false false) (some ⟨2029, 6, 1⟩)
  == .mentionRequired .publish .nationalProcedure

-- Art. 36(1), Art. 38: the default national start is the transposition deadline, even
-- though the Directive entered into force in 2024. Earlier national implementation can apply.
private def earlyChair := { chair with filed := ⟨2027, 12, 8⟩ }
#guard assess earlyChair ⟨2028, 1, 13⟩ (.ordinary false) == .outsideImplementation
#guard assess earlyChair ⟨2028, 1, 13⟩ (.ordinary false) (implementationFrom := ⟨2027, 12, 1⟩)
  == .mentionRequired .deferred .restricted

end EuLaw.IP.Designs.Publication.Tests
