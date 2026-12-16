# Temper One result

## Frozen public packet

```text
model:       Enigma I
rotors:      I, II, III; order unknown
reflector:   B
rings:       AAA
plugboard:   none
start:       unknown
crib:        TEMPER at offset 0
hypotheses:  105,456
```

Ciphertext:

```text
NLPNFVGFIVFYFWXVPZOQHYAUEHZRZERAKSWMANPABKIR
```

## Bombet return

```text
elapsed:     0.768625833 s
survivors:   1
hypothesis:  36,135
rotors:      II–III–I
start:       BLU
plaintext:   TEMPERTEMPERKNOWEXACTLYHOWNARROWTHEPULSESARE
```

Exact re-encryption:

```text
NLPNFVGFIVFYFWXVPZOQHYAUEHZRZERAKSWMANPABKIR
```

The complete ledger contains one header and 105,456 hypothesis rows. A zero
`firstMismatch` marks the sole survivor; all other rows record the first crib
position that contradicted the hypothesis.

The MATLAB animation `results/bombet-temper-one.gif` replays only the verified
surviving state and letter trace; it does not rerun or rescore the search.
`results/bombet-enigma-i.gif` presents the same verified trace on an Enigma I
machine-face drawing. Both animations display the measured total search time,
hypothesis count, and sole-survivor count; they do not invent per-frame timing.
The Enigma I animation begins with a deterministic ledger-count replay before
revealing the survivor and running the verified machine trace. The count-up is
an ordered visual replay; `0.769 s` is the separately measured total.

## Artifact hashes

Hashes are recorded in `MANIFEST.sha256` after the public verifier passes.
