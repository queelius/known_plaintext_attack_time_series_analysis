# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This repository contains theoretical and simulation work for time series analysis of confidentiality measures in encrypted search systems, specifically focusing on known-plaintext attacks. The project combines C++ simulation code with R analysis scripts to model adversary behavior and forecast confidentiality degradation over time.

## Commands

### Build Everything
```bash
make              # Compile the paper
make simulation   # Build C++ simulator
make clean        # Remove LaTeX intermediate files
```

### Building C++ Simulation
```bash
cd src/cpp
g++ -std=c++11 -O2 Source.cpp -o simulator
./simulator > ../../data/output.dat
```

### Running R Analysis
Requires R with packages: `fpp2`, `forecast`, `TSA`, `tseries`.
```bash
cd src/R
Rscript experiment.R
```

### Building the Paper
```bash
make paper
# or manually:
cd paper && pdflatex paper.tex && bibtex paper && pdflatex paper.tex && pdflatex paper.tex
```

## Directory Structure

```
├── Makefile           # Build automation
├── src/
│   ├── cpp/           # C++ simulation code
│   │   ├── Source.cpp
│   │   ├── known_plaintext_attack.h
│   │   ├── zipf_distribution.h
│   │   └── ...
│   └── R/             # R analysis scripts
│       ├── experiment.R
│       └── ...
├── paper/             # Paper sources and outputs
│   ├── paper.tex      # Main LaTeX source
│   ├── refs.bib       # Bibliography
│   ├── paper.pdf      # Compiled PDF
│   ├── figures/       # All figures including Tstar.pdf
│   └── html/          # HTML version
├── data/              # Simulation data files
│   ├── acc2.gz
│   └── pi_*.dat.gz
└── docs/              # Documentation
    ├── academic_review.md
    └── proj_notes.txt
```

## Architecture

### C++ Simulation (src/cpp/)
The simulation models a known-plaintext attack where an adversary observes encrypted search queries and attempts to recover plaintext by frequency analysis.

- **Attack Models**: `known_plaintext_attack.h` (core frequency-matching attack), `marginal_known_plaintext_attack.h`, `zipf_known_plaintext_attack.h`
- **Distribution Models**: `zipf_distribution.h` (Zipf's law for word frequencies), `finite_discrete_distribution.h`, `discrete_distribution.h`
- **Utilities**: `entropy.h` (entropy calculations with Kahan-Babuška-Neumaier summation), `data_smoother.h`
- **Entry Point**: `Source.cpp` - outputs `proportion_guessed` (adversary accuracy) and `gain` over time

### R Analysis Pipeline (src/R/)
- **experiment.R**: Main analysis - fits ARIMA(p,d,q) models to log-transformed accuracy data, compares models via AIC, performs residual diagnostics, generates forecasts

### Data Flow
1. C++ simulation generates time series of adversary accuracy over millions of observations
2. Data stored in `data/` as compressed files (acc2.gz, pi_*.dat.gz)
3. R scripts fit ARIMA models, forecast future confidentiality

## Key Concepts

- **Confidentiality Measure**: Proportion of plaintext the adversary can correctly guess at time t
- **Attack Model**: Adversary matches observed cipher frequencies to known plaintext distribution (Zipf's law)
- **Information Gain**: `gain = n × (log₂N - H(X))` quantifies adversary advantage per observation
- **Analysis Goal**: Forecast when confidentiality falls below threshold → inform password rotation policy
