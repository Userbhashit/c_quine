# C-Quine:Self-Replicating Program

This repository contains a **Quine**—a computer program which takes no input and produces a copy of its own source code as its only output. 

This project explores the concepts of self-replication and the "Fixed-Point Theorem" as discussed in Ken Thompson's seminal paper, *Reflections on Trusting Trust* (https://www.cs.cmu.edu/~rdriley/487/papers/Thompson_1984_ReflectionsonTrustingTrust.pdf).

---

## How it Works

The challenge of a Quine is avoiding an infinite loop. If the program simply tried to print its code, the print statement itself would need to be inside a string, which would need another print statement, and so on.

This implementation uses the **String Template** method:

1.  **The Template:** A string `s` contains the skeleton of the code.
2.  **ASCII Mapping:** Instead of using escape characters (like `\"` or `\n`), which are difficult to manage in a self-referential string, we use decimal ASCII values:
    * **10** for Newlines (`\n`)
    * **34** for Double Quotes (`"`)
3.  **The Mirror:** The `printf` function injects the string template into itself using the `%s` specifier. By balancing the `%c` placeholders with the correct ASCII arguments, it creates a bit-for-bit identical clone of the source file.



---

## Project Structure

* **`quine.c`**: The core self-printing logic.
* **`test.sh`**: A Zsh/Bash script that verifies the output is a 100% match using `diff`.
* **`Makefile`**: Automates the build and test process for a seamless developer workflow.

---

## Getting Started

### Installation & Testing

1. **Clone the repository:**
   ```zsh
   clone the repo
   cd c_quine
   ```
2. **Build and Test:**
   ```zsh 
   make && make test
   ```

