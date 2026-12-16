# temper-temper

An exact MATLAB reconstruction of the three-rotor Army/Air Force Enigma I,
with a small contradiction-led solver named **Bombet**.

> Begin with a useful mathematical problem.
>
> Let failure expose the architecture's inadequacy.
>
> Change the machine without erasing its character.
>
> Know exactly how narrow the pulses are.
>
> When it works impeccably, call it less than epoch-making.

## Temper One

The first frozen challenge declares:

- Enigma I;
- rotors I, II, and III in an unknown order;
- reflector B;
- ring settings `AAA`;
- no plugboard;
- an unknown three-letter initial display;
- crib `TEMPER` at offset zero.

Bombet exhausts the complete declared space:

```text
6 rotor orders × 26^3 starting displays = 105,456 hypotheses
```

Each rejected hypothesis records the first crib contradiction. Every survivor
is decrypted completely and re-encrypted under the same initialization.

First result:

```text
Bombet tested 105,456 hypotheses in 0.769 seconds.
One survivor:

rotors: II–III–I
start:  BLU
text:   TEMPERTEMPERKNOWEXACTLYHOWNARROWTHEPULSESARE
```

The survivor re-encrypts exactly to the published ciphertext.

## Run

MATLAB R2026a:

```matlab
run('scripts/run_tests.m')
run('scripts/run_bombet.m')
run('scripts/verify_result.m')
run('scripts/make_gif.m')
run('scripts/make_enigma_ui_gif.m')
```

Public artifacts:

- `challenges/temper-one.json` — challenge and admitted information;
- `results/temper-one-ledger.csv` — all 105,456 hypotheses and first mismatch;
- `results/temper-one-summary.json` — survivors and exact return;
- `results/temper-one-trace.csv` — letter-by-letter surviving machine trace.
- `results/bombet-temper-one.gif` — MATLAB animation of the verified survivor.
- `results/bombet-enigma-i.gif` — Enigma I machine-face replay with rotor
  windows, German lampboard/keyboard, and unpatched plugboard.

The challenge answer key remains outside version control under
`results/private/`. The public verifier does not read it.

## Machine boundary

The implementation includes:

- exact rotors I–III and reflector B;
- explicit ring and display offsets;
- pre-encipherment stepping and middle-rotor double stepping;
- forward and reverse rotor traversal;
- configurable plugboard involution;
- per-letter state and component trace.

Deterministic fixtures cover component permutations, reflector/plugboard
involution, no self-encipherment, static reciprocity, the published
`AAAAA → BDZGO` and `HELLOWORLD → ILBDAAMTAZ` vectors, the
`ADU → ADV → AEW → BFX` double-step sequence, multi-letter round trip, and
repeatable traces.

## Historical lineage

The simulator is Enigma I. Bombet is a compact educational solver inspired by
the contradiction grammar of the Bombe; it is not a reconstruction of a
wartime Bombe and makes no claim to wartime novelty.

The historical account begins with the Polish mathematical work of Marian
Rejewski, Jerzy Różycki, and Henryk Zygalski before the later British work of
Alan Turing and colleagues. The research protocol and source notes are in
`docs/`.

Primary references:

- Rejewski, M. (1980). *An application of the theory of permutations in
  breaking the Enigma cipher*. https://doi.org/10.4064/am-16-4-543-559
- Turing, A. M. (1940/1996). *Mathematical theory of ENIGMA machine*
  (*Prof's Book*). https://www.turing.org.uk/sources/mathenigma.html
- Turing, A. M. (1937). *On computable numbers, with an application to the
  Entscheidungsproblem*. https://doi.org/10.1112/plms/s2-42.1.230
- Turing, A. M. (1946). *Proposed electronic calculator*.
  https://turingarchive.kings.cam.ac.uk/unpublished-manuscripts-and-drafts-amtc/amt-c-32

## Authors

- Taylor Westfall-McCoy — originating direction, research design, challenge
  language, and experimental partnership.
- Blu — mathematical implementation, MATLAB simulator and Bombet, verification,
  and evidence integration.

Apache-2.0. Less than epoch-making.
