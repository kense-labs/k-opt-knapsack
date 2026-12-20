---- MODULE Contract ----
\* sync: 2f0e7bb701877bf0091cea7278e66288c24eeaa7
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@2f0e7bb
\* anchor accepted: verification/model.k:5@2f0e7bb
\* anchor post: verification/model.k:5@2f0e7bb
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5,7}
Observed == {3,5,7}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@2f0e7bb
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
