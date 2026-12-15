import EuLawLean.Tax.VATQuickReactionMechanism

/-! Tests for Regulation (EU) No 17/2014 on the Quick Reaction Mechanism form. -/

namespace EuLaw.Tax.VATQuickReactionMechanism

open EuLaw.Time

#guard formFields.length == 4
#guard complete 4 4 == true
#guard complete 4 3 == false
#guard submittedTo "dedicated e-mail address" == true
#guard submittedTo "general address" == false
#guard electronic "e-mail" == true
#guard electronic "paper" == false
#guard notified "measure" == true
#guard qrmArticle == 199

end EuLaw.Tax.VATQuickReactionMechanism
