import EuLawLean.Time.Calendar

/-!
# Controls on road and inland waterway transport from third countries:
Council Regulation (EEC) No 3912/92

Source: Council Regulation (EEC) No 3912/92 of 17 December 1992 on controls carried out
within the Community in the field of road and inland waterway transport in respect of
means of transport registered or put into circulation in a third country, OJ L 395,
31.12.1992, p. 6, ELI <http://data.europa.eu/eli/reg/1992/3912/oj>, original text (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1(1): the Regulation applies to controls under an international agreement and to
  those of Regulation 4060/89, performed within the Community on road and inland waterway
  transport by means of transport registered or put into circulation in a third country.
* Art. 1(2): the rights and obligations of a Member State to control a means of transport
  entering from a third country are unaffected.
* Art. 2: a control is any check, inspection, verification or formality at the frontiers
  which halts or hampers the free movement of the vehicles or vessels.
* Art. 3: the controls are no longer performed as border controls at the internal
  frontiers but as part of the controls normally carried out throughout the territory.
* Art. 4: Regulation 1468/81 applies mutatis mutandis, and the Member States cooperate
  between themselves.
* Art. 5: entry into force on 1 January 1993, one day after the publication of
  31 December 1992.

Assumptions: none. Not modelled: the underlying international agreements and Regulation
4060/89.
-/

namespace EuLaw.Transport.RoadWaterwayControls1992

open EuLaw.Time

/-! ## Scope (Art. 1) -/

/-- A control falls within the Regulation when it comes from an international agreement or
    from Regulation 4060/89 and concerns a third-country means of transport. -/
def inScope (internationalAgreement communityRegulation thirdCountryRegistered : Bool) : Bool :=
  (internationalAgreement || communityRegulation) && thirdCountryRegistered

/-- With a third-country means and one of the two sources. -/
theorem in_scope_example : inScope true false true = true := rfl

/-- Without the third-country registration, no. -/
theorem not_third_country (a b : Bool) : inScope a b false = false := by
  cases a <;> cases b <;> rfl

/-- Controls on entry from a third country remain possible (Art. 1(2)). -/
def mayControlOnEntry (fromThirdCountry : Bool) : Bool :=
  fromThirdCountry

/-- On entry, yes. -/
theorem on_entry : mayControlOnEntry true = true := rfl

/-- Otherwise the rights of Art. 1(2) are not those at issue. -/
theorem otherwise : mayControlOnEntry false = false := rfl

/-! ## What a control is (Art. 2) -/

/-- A control halts or hampers the free movement of vehicles or vessels. -/
def isControl (haltsOrHampers : Bool) : Bool :=
  haltsOrHampers

/-- It is a control when it hampers. -/
theorem control_yes : isControl true = true := rfl

/-- A measure that does not is not a control. -/
theorem control_no : isControl false = false := rfl

/-- The operations a control may consist of. -/
def controlOperations : List String :=
  ["check", "inspection", "verification", "formality"]

/-- Four of them. -/
theorem operations_count : controlOperations.length = 4 := rfl

/-! ## Relocation of the controls (Art. 3) -/

/-- Where the controls are performed. -/
inductive Location where
  | internalFrontier
  | throughoutTerritory
  deriving DecidableEq, Repr

/-- Art. 3: the controls are not border controls at internal frontiers but part of the
    controls normally carried out throughout the territory. -/
def controlLocation (isBorderControl : Bool) : Location :=
  if isBorderControl then .internalFrontier else .throughoutTerritory

/-- Border controls are the frontier case. -/
theorem border_location : controlLocation true = .internalFrontier := rfl

/-- The controls of this Regulation are carried out in the territory. -/
theorem territory_location : controlLocation false = .throughoutTerritory := rfl

/-- Art. 3 states them in the second form. -/
theorem controls_not_border : controlLocation false ≠ .internalFrontier := by decide

/-! ## Cooperation (Art. 4) -/

/-- The duties of Art. 4: the mutual assistance rules apply and the authorities cooperate. -/
def cooperationDuties : List String :=
  ["mutual assistance rules of Regulation 1468/81",
   "cooperation between the competent authorities"]

/-- Two duties. -/
theorem duties_count : cooperationDuties.length = 2 := rfl

/-- Both are needed for the implementation.
    -/
def implemented (mutualAssistance cooperation : Bool) : Bool :=
  mutualAssistance && cooperation

/-- With both. -/
theorem implemented_all : implemented true true = true := rfl

/-- Without cooperation, no. -/
theorem no_cooperation (a : Bool) : implemented a false = false := by
  cases a <;> rfl

/-! ## Entry into force (Art. 5) -/

/-- Published on 31 December 1992 (OJ L 395). -/
def publishedOn : Date := ⟨1992, 12, 31⟩

/-- Art. 5: in force on 1 January 1993. -/
def inForceOn : Date := ⟨1993, 1, 1⟩

/-- Exactly the day after publication. -/
theorem next_day : publishedOn.addDays 1 = inForceOn := by decide

/-- And after it. -/
theorem after_publication : publishedOn.toDays < inForceOn.toDays := by decide

/-- The Regulation was adopted on 17 December 1992, before its publication. -/
theorem adopted_before : (⟨1992, 12, 17⟩ : Date).toDays < publishedOn.toDays := by decide

end EuLaw.Transport.RoadWaterwayControls1992
