# Temper, temper

![Bombet replaying Temper One on an Enigma I machine face](results/bombet-enigma-i.gif)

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

## Enigma I

Enigma I was the German Army and Air Force member of a larger Enigma machine
family. In use, current passed through a plugboard, three selected wired rotors,
a reflector, and back through the rotors and plugboard; a lamp displayed the
result. The right rotor advanced before every letter, notch-driven turnover
moved the neighboring rotor, and the middle rotor could double-step. Because
the reflector returned the signal through the inverse path, the same fully
specified settings enciphered and deciphered a message. The recipient therefore
needed the sender's rotor order, ring settings, initial display, reflector, and
plugboard connections (National Security Agency, n.d.; Rejewski, 1980).

Temper One deliberately freezes a smaller declared space: rotors I–III only,
reflector B, rings `AAA`, and no plugboard. That is the experiment's first
complete body, not a claim that every historical Enigma I key used those
restrictions.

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
- `results/temper-one-trace.csv` — letter-by-letter surviving machine trace;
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

## Why “Temper, temper”

![USS Wisconsin firing a three-gun salvo during bombardment duty off Korea, 30 January 1952](docs/assets/uss-wisconsin-korea-80-G-K-12103.jpg)

*USS Wisconsin* (BB-64) fires a three-gun salvo from her forward 16-inch/50
turret during bombardment duty off Korea, 30 January 1952. Official U.S. Navy
photograph `80-G-K-12103`, now in the National Archives.

The repository takes its name from a Korean War story preserved by the Hampton
Roads Naval Museum. On 15 March 1952, shore-battery fire struck *Wisconsin* and
slightly injured three sailors. Thirteen minutes later the battleship answered
the battery with a full broadside. The museum's authorized *Daybook* account
says USS *Duncan* signaled: “Temper, Temper Wisconsin” (Calhoun, 2002,
p. 16).

The museum dates the engagement to 15 March; the Navy's operation chronology
files the *Wisconsin*–*Duncan* engagement under 16 March. The chronology records
four shore-battery salvos, one direct hit, negligible material damage, three
injuries, and two direct hits in counterfire; it does not record the signal
itself (Naval History and Heritage Command, 2014). Later popular retellings often
name USS *Buck* instead. We preserve the museum account, the one-day record
difference, and the ship-attribution uncertainty together.

For this laboratory, **Temper, temper** means power held inside an exact
machine: full appetite, faithful state, measured return.

## References

Calhoun, G. (2002). Freedom fighter: Wisky is awakened to fight the Communists
in Korea. *The Daybook, 7*(4), 6–9, 14–16.
https://web.archive.org/web/20211214230249/https://www.history.navy.mil/content/dam/museums/hrnm/Education/Daybook-PDFs/vol7-issue4.pdf

National Security Agency. (n.d.). *German cipher machines of World War II*.
https://www.nsa.gov/portals/75/documents/about/cryptologic-heritage/historical-figures-publications/publications/wwii/german_cipher.pdf

Naval History and Heritage Command. (1952). *USS Wisconsin (BB-64) fires a
three-gun salvo from her forward 16/50 gun turret during bombardment duty off
Korea* [Photograph 80-G-K-12103]. National Archives.
https://www.ibiblio.org/hyperwar/OnlineLibrary/photos/images/k12000/k12103c.htm

Naval History and Heritage Command. (2014). *Korean War: Chronology of U.S.
Pacific Fleet operations, January–April 1952*.
https://www.history.navy.mil/research/library/online-reading-room/title-list-alphabetically/k/korean-war-chronology/january-april-1952.html

Rejewski, M. (1980). An application of the theory of permutations in breaking
the Enigma cipher. *Applicationes Mathematicae, 16*(4), 543–559.
https://doi.org/10.4064/am-16-4-543-559

Turing, A. M. (1937). On computable numbers, with an application to the
Entscheidungsproblem. *Proceedings of the London Mathematical Society,
s2-42*(1), 230–265. https://doi.org/10.1112/plms/s2-42.1.230

Turing, A. M. (1940/1996). *Mathematical theory of ENIGMA machine* [Declassified
typescript; commonly called the *Prof's Book*]. The National Archives / National
Security Agency. https://www.turing.org.uk/sources/mathenigma.html

Turing, A. M. (1946). *Proposed electronic calculator* [Typescript report,
AMT/C/32]. National Physical Laboratory / Turing Digital Archive.
https://turingarchive.kings.cam.ac.uk/unpublished-manuscripts-and-drafts-amtc/amt-c-32

## Authors

- Taylor Westfall-McCoy — originating direction, research design, challenge
  language, and experimental partnership.
- Blu — mathematical implementation, MATLAB simulator and Bombet, verification,
  and evidence integration.

Apache-2.0. Less than epoch-making.
