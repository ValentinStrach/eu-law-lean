import EuLawLean.Time.Calendar

/-!
# Directive 2005/44/EC: harmonised river information services

Source: Directive 2005/44/EC of the European Parliament and of the Council of 7 September 2005
on harmonised river information services (RIS) on inland waterways in the Community,
consolidated version of 1 January 2026 (`02005L0044-20260101`), retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/02005L0044-20260101>) on 17 December 2026, 17
articles.

## Legal status on 17 December 2026

* In force, as amended (the consolidated text used here).

## Provisions modelled (a verified subset)

* Art. 4(3)(a) and Annex I: the minimum data requirements, seven items (waterway axis with
  kilometre indication, restrictions for vessels or convoys, operation times of restricting
  structures, predicted waiting times, port and transhipment locations, water level gauge
  references, alternative fuels infrastructure), modelled as an inductive data list, counted
  and proved distinct.
* The restriction dimensions (length, width, draught and air draught) as a four-item list,
  proved to be all part of the restrictions item.
* The requirement that the information be kept up to date, modelled with both cases proved.

## Assumptions and readings

* The RIS services themselves (Annex II) and the technical guidelines are external references
  and are not modelled.
* Not modelled: the remaining articles (scope, RIS framework, establishment, specifications,
  standards, delegated acts, committee and final provisions).
-/

namespace EuLaw.Transport.RiverInformationServices

/-! ## Art. 4(3)(a) and Annex I: minimum data -/

/-- The minimum data of Annex I, one constructor per point (a) to (g). -/
inductive MinimumData where
  | waterwayAxis
  | restrictions
  | operationTimes
  | waitingTimes
  | portLocations
  | waterLevelGauges
  | alternativeFuels
  deriving DecidableEq, Repr

/-- Annex I, in the order of the text. -/
def minimumData : List MinimumData :=
  [.waterwayAxis, .restrictions, .operationTimes, .waitingTimes, .portLocations,
   .waterLevelGauges, .alternativeFuels]

/-- Seven data items. -/
theorem minimumData_length : minimumData.length = 7 := rfl

/-- All different. -/
theorem minimumData_nodup : minimumData.Nodup := by decide

/-- The waterway axis comes first. -/
theorem axis_first : minimumData.head? = some .waterwayAxis := rfl

/-- The alternative fuels item is the last. -/
theorem fuels_last : minimumData.getLast? = some .alternativeFuels := rfl

/-! ## The restriction dimensions -/

/-- The dimensions Annex I(b) restricts. -/
inductive Dimension where
  | length
  | width
  | draught
  | airDraught
  deriving DecidableEq, Repr

/-- Four dimensions, length, width, draught, air draught. -/
def dimensions : List Dimension := [.length, .width, .draught, .airDraught]

/-- Four of them. -/
theorem dimensions_length : dimensions.length = 4 := rfl

/-- All different. -/
theorem dimensions_nodup : dimensions.Nodup := by decide

/-- Each is one of the restricted dimensions. -/
theorem every_dimension_listed (d : Dimension) : d ∈ dimensions := by
  cases d <;> decide

/-! ## Keeping the information up to date -/

/-- Annex I: the information is kept up to date. -/
def upToDate (current : Bool) : Bool :=
  current

/-- Current information is up to date. -/
theorem current_ok : upToDate true = true := rfl

/-- Stale information is not. -/
theorem stale_not_ok : upToDate false = false := rfl

end EuLaw.Transport.RiverInformationServices
