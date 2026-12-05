# Advent of Code 2026 – Haskell

My solutions to [Advent of Code 2026](https://adventofcode.com/2026), implemented in **Haskell**.

The goal of this project is to solve and document the daily programming puzzles while learning and improving my Haskell skills.

## Project structure

Each puzzle day has its own Haskell module. The project separates puzzle-solving logic, application execution, and unit tests.

```text
advent-of-code-2026/
├── app/
│   └── Main.hs              # Application entry point
├── src/
│   ├── Day01.hs             # Day 1 solutions
│   ├── Day02.hs             # Day 2 solutions
│   └── ...
├── test/
│   └── Spec.hs              # Unit tests
├── inputs/
│   ├── day01.txt            # Puzzle input for day 1
│   ├── day02.txt            # Puzzle input for day 2
│   └── ...
├── advent-of-code-2026.cabal
├── cabal.project
└── README.md
```

## How it works

Each day is implemented as a separate Haskell module in the `src/` directory.

A module contains the functions needed to solve both parts of the puzzle:

- **Part 1** – The solution to the first puzzle.
- **Part 2** – The solution to the second puzzle.

The `app/Main.hs` file serves as the application entry point. It handles reading the puzzle input and executing the corresponding solution.

Unit tests are collected in the `test/` directory. They are used to verify the individual puzzle solutions, including the example inputs provided by Advent of Code.

## Running the application

Run the application using Cabal:

```bash
cabal run advent-of-code-2026
```

## Running the tests

Run the test suite using:

```bash
cabal test
```

## Technologies

- **Language:** Haskell
- **Compiler:** GHC
- **Build tool:** Cabal
- **Editor:** Visual Studio Code

## About Advent of Code

[Advent of Code](https://adventofcode.com/) is an annual series of programming puzzles created by Eric Wastl. Each puzzle consists of two parts and challenges participants to solve problems using programming and logical reasoning.

This repository contains my personal Haskell implementations for the 2026 edition.