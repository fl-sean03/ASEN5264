# ASEN5264 - Decision Making under Uncertainty

## Student Info
- **Email**: sean.florez@colorado.edu

## Directory Structure
```
/home/sf2/School/ASEN5264/
├── CU-DMU-Materials/          # Course materials repo (git)
│   ├── hw/                    # Homework assignments
│   │   ├── 1-Probabilistic-Models/
│   │   ├── 2-Markov-Decision-Processes/
│   │   ├── 2025-3-Advanced-MDPs/
│   │   ├── 2025-4-Tabular-Reinforcement-Learning/
│   │   ├── 2025-5-Deep-Reinforcement-Learning/
│   │   └── 2025-6-POMDPs/
│   ├── lecture-notes/         # PDF lecture notes
│   └── notebooks/             # Julia Pluto notebooks
├── DMUStudent.jl/             # Student Julia package repo (git)
├── HW1/                       # Completed HW1
└── HW2/                       # Current homework
```

## Setup
- **Language**: Julia 1.10+ (managed via juliaup)
- **Main Package**: `DMUStudent.jl` - contains homework modules (HW1, HW2, etc.)
- **Update before each HW**: `pkg> update` to get latest DMUStudent

## Workflow
1. Pull latest from both repos before starting a new HW
2. Create `HW<n>/` directory with:
   - Symlink to assignment PDF
   - Copy of starter code as `hw<n>_code.jl`
3. Use `HW<n>.evaluate(result, "sean.florez@colorado.edu")` to generate `results.json`
4. Submit: PDF + results.json + code listing to Gradescope

## Key Julia Commands
```julia
using DMUStudent.HW2
using POMDPs: states, actions
using POMDPTools: ordered_states, render

# Get transition matrices and reward vectors
T = transition_matrices(m)  # Dict{Action => Matrix}
R = reward_vectors(m)       # Dict{Action => Vector}

# Evaluate and submit
HW2.evaluate(V, "sean.florez@colorado.edu")
```
