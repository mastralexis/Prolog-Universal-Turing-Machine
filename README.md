# Prolog Universal Turing Machine

## A Universal Turing Machine (UTM) implemented in Prolog

This project was developed as an assignment for the "Αρχές Γλωσσών Προγραμματισμού" (EP 50) course at Harokopio University, Department of Informatics and Telematics. The goal of the project is to practically demonstrate that Prolog is Turing complete by building a machine capable of simulating any other Turing machine.

## Theoretical Background

A Turing Machine is formally described as a 7-tuple: M = (Q, Γ, b, Σ, δ, q0, F).
This implementation models these components using Prolog's logical paradigms:

* **States (Q) & Alphabet (Γ, Σ):** Represented directly as Prolog atoms (e.g., `q0`, `q1`, `0`, `1`, `b`).
* **Transition Function (δ):** Encoded as a series of facts using the `rule/6` predicate.
* **Infinite Tape:** Modeled dynamically using three components: a reversed list for the left side of the tape, the current head symbol, and a standard list for the right side of the tape.

## Features

The repository includes the UTM engine and two sample machines used to verify its correctness:

1. **Bit Flipper:** Inverts binary sequences (0s to 1s and vice versa).
2. **Binary Incrementer:** Adds 1 to a binary number.

## Prerequisites

To run this simulation, you need a Prolog interpreter. [SWI-Prolog](https://www.swi-prolog.org/).

## How to Run

1. Clone the repository and navigate to the source directory:

   ```bash
   cd src
   ```

2. Load the Prolog script:

    ```bash
    swipl main.pl
    ```

3. Run the built-in demonstration:

    ```bash
    demo.
    ```
