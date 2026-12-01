# Advent of Types (Rocq)

Formal, machine-checked proofs in **Rocq** (formerly known as Coq) for the `@typememetics` [Advent of Types](https://x.com/typememetics/status/2127593050553942284).

**New to Rocq?** Rocq is a programming language and interactive proof assistant. When `dune build` succeeds on a `.v` file, Rocq has mathematically verified every function and proof inside it — no `Admitted` shortcuts, no hidden assumptions, and no partial functions. You do not need any prior Rocq experience to clone this repository, recreate the toolchain, and step through the proofs yourself in VS Code.

---

## Repository Layout

- `theories/` — Rocq `.v` source files (`AdventTypes` library, built with Dune).
  - `theories/Day01.v` — Day 01 solution.
- `scripts/setup.sh` — One-command script to recreate the local `_opam/` toolchain after cloning.
- `advent_types.opam` & `dune-project` — Exact OCaml, Dune, Rocq, and VSRocq dependency specification.
- `_RocqProject` — Tells VS Code / Rocq tools where the `AdventTypes` theories live.
- `.vscode/` — Workspace settings (`./_opam/bin/vsrocqtop` path, Unicode highlight allowances, and extension recommendations).

---

## Getting Started (No Prior Rocq Experience Needed)

### 1. Install Prerequisites

You only need **Git**, **opam** (the OCaml/Rocq package manager), and **VS Code**:

- **macOS (Homebrew):**
  ```bash
  brew install opam
  ```
- **Linux / Windows (WSL2):** Follow the [official opam installation guide](https://opam.ocaml.org/doc/Install.html).

If you have never used `opam` on your machine before, initialize it once:

```bash
opam init
```
*(Accept the defaults when prompted.)*

**Optional (for crisp Unicode math symbols):**
- Install the [JuliaMono](https://juliamono.netlify.app/) font so symbols like `∀`, `→`, `×`, `∘`, and `≅` render cleanly in your editor.

### 2. Clone & Recreate the Local `_opam` Toolchain

Clone the repository and run the setup script from the project root:

```bash
git clone <your-repo-url>
cd types
./scripts/setup.sh
```

What `./scripts/setup.sh` does:
1. Checks that `opam` is installed and initialized.
2. Creates a project-local `_opam/` folder (so it will not touch any other OCaml/Rocq projects on your system).
3. Installs OCaml 5.4, Dune, Rocq 9.1 + Stdlib, and the VSRocq language server (`vsrocqtop`) from `advent_types.opam`.
4. Runs `opam exec -- dune build` to verify all proofs compile cleanly.

*(Manual equivalent if you prefer running the opam command yourself:)*
```bash
opam switch create . --deps-only --with-dev-setup -y
opam exec -- dune build
```

> **Note:** Recreating `_opam/` compiles OCaml and Rocq from source the first time and can take several minutes. Subsequent runs are instant.

### 3. Explore Proofs Interactively in VS Code

1. Open the cloned folder in VS Code (`code .`).
2. When VS Code prompts you to install the recommended extensions (from `.vscode/extensions.json`), click **Install** to get **VSRocq** (`rocq-prover.vsrocq`).
3. Open `theories/Day01.v`. Because `.vscode/settings.json` already sets `"vsrocq.path": "./_opam/bin/vsrocqtop"`, VSRocq automatically uses your local `_opam` switch.
4. Step through a proof line by line:
   - Place your cursor inside a `Lemma` / `Proof.` block and press **Option+Down** (macOS) or **Alt+Down** (Linux/Windows), or run **VsRocq: Step Forward** from the Command Palette (`Cmd+Shift+P` / `Ctrl+Shift+P`).
   - Watch the **Rocq Goals** panel on the right update as each tactic transforms the proof state until `No more goals.` appears.

---

## Building & Checking Proofs from the Terminal

Either prefix commands with `opam exec --`:

```bash
opam exec -- dune build
# or watch mode (re-checks automatically on save):
opam exec -- dune build -w
```

Or activate the local switch once in your current shell session:

```bash
eval $(opam env)
dune build
```

---

## Adding a New Day

1. Add `theories/DayXX.v` (Dune automatically picks up `.v` files in `theories/`).
2. Run `opam exec -- dune build` to verify the new proofs compile cleanly.

---

## Learn Rocq & Official Resources

- **Rocq Official Documentation & Learning Hub:** [rocq-prover.org/docs](https://rocq-prover.org/docs)
- **Installing Rocq (Official Guide):** [rocq-prover.org/docs/installing-rocq](https://rocq-prover.org/docs/installing-rocq)
- **Rocq Reference Manual:** [rocq-prover.org/refman](https://rocq-prover.org/refman)
- **Software Foundations (Recommended Interactive Textbook):** [softwarefoundations.cis.upenn.edu](https://softwarefoundations.cis.upenn.edu/)
- **VSRocq VS Code Extension:** [VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=rocq-prover.vsrocq) · [GitHub (`rocq-prover/vsrocq`)](https://github.com/rocq-prover/vsrocq)
- **opam Documentation:** [opam.ocaml.org/doc/Install.html](https://opam.ocaml.org/doc/Install.html)
- **Dune Documentation:** [dune.readthedocs.io](https://dune.readthedocs.io/)
- **JuliaMono Font:** [juliamono.netlify.app](https://juliamono.netlify.app/)
