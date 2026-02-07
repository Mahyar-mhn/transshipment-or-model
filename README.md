# Transshipment OR Model

Operations Research project that models and solves a **transshipment / supply-chain network optimization** problem using a mix of **Python (Jupyter)** and **MiniZinc**. The repository includes notebooks for analysis + experiments, MiniZinc models (`.mzn`) with data files (`.dzn`), input maps (`.csv`), and exported results (`.txt`).

---

## What's Inside

- **Jupyter notebooks** for step-by-step modeling, data preparation, and result inspection:
  - `Main.ipynb`
  - `Part1.ipynb`
  - `Part2.ipynb`
  - `test.ipynb`
- **MiniZinc models + data** (core optimization formulation and variants):
  - `supply_chain_final2.mzn`
  - `supply_chain_final2_bonus.mzn`
  - `supply_chain_bonus.dzn`
  - `supply_chain_final2.dzn`
- **Input data** (network/map definitions):
  - `map.csv`, `map1.csv`, `map2.csv`, `map3.csv`, `map4.csv`
- **Outputs / results**:
  - `results.txt`, `part1_results.txt`
- **Report & documentation**:
  - `OR_Project_Fall2025.pdf`
  - `OR_Project_documentation.pdf`
- **Dependencies**:
  - `requirements.txt`
  - `minizinc-0.10.0.tar.gz` (included bundle)

---

## Quick Start

### 1) Clone the Repository
```bash
git clone https://github.com/Mahyar-mhn/transshipment-or-model.git
cd transshipment-or-model
```

### 2) Python Environment (Recommended)
```bash
python -m venv .venv
# macOS/Linux
source .venv/bin/activate
# Windows
.venv\Scripts\activate

pip install -r requirements.txt
```

### 3) Run the Notebooks

Start Jupyter and open the notebooks in this suggested order:

1. `Part1.ipynb`
2. `Part2.ipynb`
3. `Main.ipynb`
```bash
jupyter notebook
```

---

## Solving with MiniZinc

If you have MiniZinc installed, you can run the model directly from the command line.

### Base Model
```bash
minizinc supply_chain_final2.mzn supply_chain_final2.dzn
```

### Bonus / Extension Model
```bash
minizinc supply_chain_final2_bonus.mzn supply_chain_bonus.dzn
```

> **Tip:** Results are also provided in `results.txt` / `part1_results.txt` for reference.

---

## Project Structure
```
.
├─ DOC/                               # Supporting materials (if any)
├─ Main.ipynb
├─ Part1.ipynb
├─ Part2.ipynb
├─ test.ipynb
├─ supply_chain_final2.mzn
├─ supply_chain_final2_bonus.mzn
├─ supply_chain_final2.dzn
├─ supply_chain_bonus.dzn
├─ map.csv
├─ map1.csv
├─ map2.csv
├─ map3.csv
├─ map4.csv
├─ results.txt
├─ part1_results.txt
├─ OR_Project_Fall2025.pdf
├─ OR_Project_documentation.pdf
├─ requirements.txt
└─ minizinc-0.10.0.tar.gz
```

---

## Reproducibility

To reproduce the full workflow:

1. Install Python dependencies (`requirements.txt`).
2. Run the notebooks to regenerate preprocessing, figures, and intermediate outputs (if any).
3. Run the MiniZinc model(s) with the provided `.dzn` data files to regenerate solutions.
4. Compare outputs with `results.txt` / `part1_results.txt`.

---

## Notes

* This project is primarily **Jupyter Notebook** with a small **MiniZinc** component.
* For full problem description, assumptions, and discussion of results, see:
  * `OR_Project_Fall2025.pdf`
  * `OR_Project_documentation.pdf`

---

## Contributing

Contributions are welcome:

* Open an issue for bugs / questions
* Submit a PR for improvements (cleanups, better documentation, new scenarios, etc.)

---

## License

No license file is currently included in the repository. If you plan to reuse or share this work publicly, consider adding a license (e.g., MIT, Apache-2.0, GPL-3.0) to clarify usage rights.

---

## Contact

**Mahyar Mohammadian**  
GitHub: [@Mahyar-mhn](https://github.com/Mahyar-mhn)
