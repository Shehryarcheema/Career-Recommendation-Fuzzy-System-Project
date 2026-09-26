# Career Recommendation Fuzzy Inference System

A Type-1 Mamdani fuzzy inference system (FIS), implemented in MATLAB, that
maps four self-assessed aptitude scores — programming, mathematics,
creativity, and research — to a career recommendation among **Software
Development**, **Data Science**, and **AI**.

Academic coursework demonstrating applied fuzzy logic: system design,
membership-function engineering, rule-base construction, and defuzzification
analysis under uncertainty.

## Highlights

- **Mamdani Type-1 FIS** (`mamfis`) built entirely in MATLAB code —
  interpretable end-to-end, from fuzzification to defuzzified crisp output.
- **4 inputs → 1 output**: Programming, Mathematics, Creativity, Research
  (each 0–10) produce a career score on a 0–100 scale.
- **10-rule rule base** capturing expert-style trade-offs between analytical
  and creative aptitudes.
- **Five defuzzification methods compared** — centroid, bisector, MOM, SOM,
  and LOM — on the same input to show how the choice affects the
  recommendation score.
- Rich visualization suite: membership-function plots, rule viewer,
  input–output **surface plots**, and a bar-chart comparison of
  defuzzification results.

## System design

### Inputs

Each input is scored on [0, 10] with three overlapping **trapezoidal**
membership functions:

| Input | low | medium | high |
| --- | --- | --- | --- |
| Programming | [0 0 3 5] | [3 5 7 9] | [7 9 10 10] |
| Mathematics | [0 0 3 5] | [3 5 7 9] | [7 9 10 10] |
| Creativity | [0 0 3 5] | [3 5 7 9] | [7 9 10 10] |
| Research | [0 0 3 5] | [3 5 7 9] | [7 9 10 10] |

### Output

The output variable `Career` on [0, 100] has three career terms with
overlapping regions, so mixed aptitude profiles yield blended scores:

| Term | Shape | Parameters |
| --- | --- | --- |
| SoftwareDev | triangular | [0 0 40] |
| DataScience | trapezoidal | [30 40 60 70] |
| AI | triangular | [60 100 100] |

### Rule base

All 10 rules use AND conjunction with unit weight (read row-wise: Programming,
Mathematics, Creativity, Research → Career):

| # | Programming | Mathematics | Creativity | Research | → Career |
| --- | --- | --- | --- | --- | --- |
| 1 | high | high | medium | high | AI |
| 2 | high | medium | high | medium | DataScience |
| 3 | medium | high | medium | high | AI |
| 4 | high | low | medium | low | SoftwareDev |
| 5 | medium | medium | medium | medium | DataScience |
| 6 | low | low | low | low | SoftwareDev |
| 7 | low | medium | high | low | DataScience |
| 8 | high | high | high | high | AI |
| 9 | medium | high | high | medium | DataScience |
| 10 | high | medium | medium | high | AI |

The logic is deliberately human-readable: strong research + analytical
strength pushes toward AI; balanced profiles land on Data Science; low
analytical scores with practical programming lean toward Software
Development.

## Repository contents

```
├── P2952028_SHEHRYAR.m       # complete FIS implementation (design → rules → analysis)
├── P2952028- SHEHRYAR.pdf    # accompanying project report
└── README.md
```

## Getting started

**Requirements:** MATLAB with the Fuzzy Logic Toolbox
(`mamfis`, `addMF`, `addRule`, `evalfis`, `gensurf`).

Run the script top to bottom:

```matlab
P2952028_SHEHRYAR
```

It will:

1. Build the FIS and print the full rule base to the console.
2. Plot input/output membership functions in a tiled figure.
3. Evaluate a sample input `[Programming=8, Mathematics=9, Creativity=6,
   Research=9]` and chart the resulting career score.
4. Compare the five defuzzification methods (centroid, bisector, MOM, SOM,
   LOM) for that input.
5. Render surface plots showing how Programming × Mathematics and
   Programming × Creativity drive the output.
6. Launch the interactive **Fuzzy Logic Designer** for hands-on exploration
   of rules and defuzzification.

## Author

**SHEHRYAR** — MSc Artificial Intelligence, De Montfort University.
