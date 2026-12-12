import EuLawLean.Health.TobaccoAdvertising

/-!
# Tests: Tobacco Advertising Directive 2003/33/EC

Illustrative advertisements, publications, online services and sponsored events.
-/

namespace EuLaw.Health.TobaccoAdvertising.Tests

open EuLaw.Time EuLaw.Health.TobaccoAdvertising
open EuLaw.InternalMarket.TechnicalRegulations (ServiceFeatures)

-- Art. 11: published 20 June 2003, in force 10 July 2003
#guard inForce == ⟨2003, 7, 10⟩
-- Art. 10(1) and Art. 6: transposition and report dates
#guard transpositionDeadline == ⟨2005, 7, 31⟩
#guard reportDeadline == ⟨2008, 6, 20⟩

-- Art. 1(1): press, radio, online and sponsorship are covered; television and billboards are not
#guard Medium.press.inScope && Medium.radio.inScope && Medium.informationSociety.inScope
#guard !Medium.television.inScope && !Medium.outdoor.inScope && !Medium.cinema.inScope

-- Art. 2(a): cigars, snuff and snus are tobacco products; a nicotine-only liquid is not
#guard (fromCategory .cigar).isTobaccoProduct
#guard (fromCategory .nasal).isTobaccoProduct
#guard (fromCategory .oral).isTobaccoProduct
#guard !(Product.mk false (some .smoked)).isTobaccoProduct
-- Art. 2(a): a smokeless novel product's use is not inferred from the category
#guard !(fromCategory (.novel false)).isTobaccoProduct
#guard (Product.mk true (some .sucked)).isTobaccoProduct

-- Art. 2(b): a cigarette brand advertisement is advertising; a non-commercial health campaign is not
def brandAd : Communication := ⟨true, fromCategory .cigarette, true⟩
def healthCampaign : Communication := ⟨false, fromCategory .cigarette, false⟩
def eLiquidAd : Communication := ⟨true, ⟨false, some .smoked⟩, true⟩
#guard brandAd.isAdvertising
#guard !healthCampaign.isAdvertising
#guard !eLiquidAd.isAdvertising

-- Art. 3(1): a national daily newspaper may not carry the advertisement
def dailyNewspaper : Publication := ⟨true, false, false, false, true⟩
#guard printAdProhibited brandAd dailyNewspaper
-- Art. 3(1), C-380/03 para 149: a local weekly is not exempt
def localWeekly : Publication := ⟨true, false, false, false, true⟩
#guard printAdProhibited brandAd localWeekly
-- Art. 3(1): a tobacconists' trade magazine may carry it
def tradeMagazine : Publication := ⟨true, false, false, true, true⟩
#guard !printAdProhibited brandAd tradeMagazine
-- Art. 3(1): a US magazine printed and published there, not aimed at the Union, may carry it
def usMagazine : Publication := ⟨true, true, true, false, false⟩
#guard !printAdProhibited brandAd usMagazine
-- Art. 3(1): the same magazine principally intended for the Union market may not
def usMagazineForEU : Publication := ⟨true, true, true, false, true⟩
#guard printAdProhibited brandAd usMagazineForEU
-- Art. 3(1): printed in a third country but published in a Member State: not exempt
def printedAbroad : Publication := ⟨true, true, false, false, false⟩
#guard printAdProhibited brandAd printedAbroad
-- Art. 3(1), C-380/03 para 84: a poster or leaflet is not a press-type publication
def leaflet : Publication := ⟨false, false, false, false, true⟩
#guard !printAdProhibited brandAd leaflet

-- Art. 3(2): a news website for the general public may not carry it
def newsSite : OnlineService := ⟨{}, ⟨false, false, true⟩⟩
#guard issAdProhibited brandAd newsSite
-- Art. 3(2): a members-only portal for tobacco retailers may
def tradePortal : OnlineService := ⟨{}, ⟨true, false, true⟩⟩
#guard !issAdProhibited brandAd tradePortal
-- Art. 3(2): a third-country site not principally aimed at the Union may
def foreignSite : OnlineService := ⟨{}, ⟨false, true, false⟩⟩
#guard !issAdProhibited brandAd foreignSite
-- Art. 2(d): a linear stream not on individual request is not an information society service
def linearStream : OnlineService := ⟨{ individualRequest := false }, ⟨false, false, true⟩⟩
#guard !issAdProhibited brandAd linearStream

-- Art. 4(1): radio advertising is prohibited, even aimed at the trade
#guard radioAdProhibited brandAd
#guard !radioAdProhibited healthCampaign
-- Art. 4(2): a cigarette manufacturer sponsoring a radio show
def showContribution : Contribution := ⟨.activity, fromCategory .cigarette, true⟩
#guard radioSponsorshipProhibited ⟨showContribution, true⟩
-- Art. 4(2): a supermarket chain (principal activity not tobacco) is outside Art. 4(2)
#guard !radioSponsorshipProhibited ⟨showContribution, false⟩

-- Art. 5(1): a Formula One race in one Member State broadcast worldwide has cross-border effects
def grandPrix : Event := ⟨1, true⟩
def sponsorRace : Contribution := ⟨.event, fromCategory .cigarette, true⟩
#guard eventSponsorshipProhibited sponsorRace grandPrix
-- Art. 5(1): a cycling tour through three Member States
#guard eventSponsorshipProhibited sponsorRace ⟨3, false⟩
-- Art. 5(1): a village fair with no cross-border effect is outside Art. 5
def villageFair : Event := ⟨1, false⟩
#guard !eventSponsorshipProhibited sponsorRace villageFair
-- Art. 5(1): sponsoring an individual athlete is outside Art. 5
#guard !eventSponsorshipProhibited ⟨.individual, fromCategory .cigarette, true⟩ grandPrix

-- Art. 5(2): free cigarettes handed out at the sponsored race
def handout : FreeDistribution := ⟨fromCategory .cigarette, true, true⟩
#guard freeDistributionProhibited handout grandPrix
#guard !freeDistributionProhibited handout villageFair

-- Arts. 1, 3 to 5: the combined classifier
#guard prohibited (.printAd brandAd dailyNewspaper)
#guard !prohibited (.otherMedium .outdoor brandAd)
#guard !prohibited (.otherMedium .television brandAd)

-- Art. 6: a report submitted on 20 June 2008 is in time; one on 1 July 2008 is late
#guard reportInTime ⟨⟨2008, 6, 20⟩⟩
#guard !reportInTime ⟨⟨2008, 7, 1⟩⟩

-- Art. 7: penalties notified on 29 July 2005
def goodPenalties : Penalties := ⟨true, true, true, some ⟨2005, 7, 29⟩, true⟩
#guard penaltiesCompliant goodPenalties
#guard !penaltiesCompliant { goodPenalties with notifiedOn := some ⟨2005, 8, 1⟩ }
#guard !penaltiesCompliant { goodPenalties with legitimateInterestAction := false }

-- Art. 8, C-380/03 para 73: a ban on importing a trade magazine with tobacco ads breaches Art. 8
#guard restrictionBreachesArt8 true brandAd tradeMagazine
#guard !restrictionBreachesArt8 true brandAd dailyNewspaper

-- Art. 9: references to Directive 98/43/EC
#guard construe .dir98_43 == .dir2003_33
#guard construe .other == .other

-- Art. 10(1): transposition on 31 July 2005 in time, on 1 August 2005 late
def onTime : Transposition := ⟨⟨2005, 7, 31⟩, true, true⟩
#guard transpositionCompliant onTime
#guard !transpositionCompliant { onTime with inForceOn := ⟨2005, 8, 1⟩ }
#guard !transpositionCompliant { onTime with referencesDirective := false }

-- Art. 12
#guard addressees == [.memberStates]

end EuLaw.Health.TobaccoAdvertising.Tests
