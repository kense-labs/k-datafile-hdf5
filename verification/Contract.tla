---- MODULE Contract ----
\* sync: 8f69bba2d9b25263f47047b5e2c380cab694f32f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8f69bba
\* anchor accepted: verification/model.k:5@8f69bba
\* anchor post: verification/model.k:5@8f69bba
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,8}
Observed == {4,8}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8f69bba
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
