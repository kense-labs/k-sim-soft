---- MODULE Contract ----
\* sync: 6a455a65b2944d24e8adc6bd893b5a057e78e199
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@6a455a6
\* anchor accepted: verification/model.k:5@6a455a6
\* anchor post: verification/model.k:5@6a455a6
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6}
Observed == {3,4,5,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@6a455a6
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
