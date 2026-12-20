---- MODULE Contract ----
\* sync: 627e0f0875e39f367002b53325beccadc925ba74
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@627e0f0
\* anchor accepted: verification/model.k:5@627e0f0
\* anchor post: verification/model.k:5@627e0f0
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,5,7,9}
Observed == {3,5,7,9}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@627e0f0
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
