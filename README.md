# RTL Design Portfolio | SystemVerilog
 
## Overview
 
A collection of SystemVerilog-based RTL design projects covering digital microarchitecture, arithmetic datapaths, memory architectures, finite state machines (FSMs), counters, and control logic.
 
The repository demonstrates practical RTL design concepts through modular hardware implementations, parameterized architectures, and simulation-based functional verification.
 
Projects range from fundamental sequential and combinational building blocks to memory subsystems and FSM-based controllers.
 
## Technical Focus Areas
 
- SystemVerilog RTL Design
- Digital Logic and Microarchitecture
- Combinational and Sequential Circuit Design
- Parameterized RTL Development
- Arithmetic and Logical Datapaths
- Finite State Machines (FSMs)
- Memory Architecture and Modeling
- Synchronous FIFO Design
- Gray-Code Encoding
- Clock Domain Crossing (CDC) Fundamentals
- Register Transfer Logic
- Control Path and Datapath Design
- Functional Verification and Debugging
 
## RTL Design Projects
 
### 1. Arithmetic Logic Unit (ALU)
 
An 8-bit ALU supporting nine arithmetic, logical, shift, and comparison operations.
 
**Features:**
- Addition and subtraction
- Logical left and right shifts
- Arithmetic right shift
- Bitwise AND, OR, and XOR
- Equality comparison
- Package-defined opcode enumeration
- Combinational datapath implementation
 
**Concepts:** ALU Architecture, Opcode Decoding, Arithmetic Datapaths, Combinational Logic.
 
### 2. Single-Port RAM
 
Parameterized memory architecture supporting asynchronous read and synchronous write operations.
 
**Features:**
- Configurable address and data widths
- Bidirectional data interface
- Tri-state output control
- Memory enable and write control
- Combinational read logic
- Clock-driven write operations
 
**Concepts:** Memory Modeling, Bidirectional Interfaces, Tri-State Control, Parameterized RTL.
 
### 3. Dual-Port RAM
 
Parameterized dual-port memory architecture supporting independent access through two ports.
 
**Features:**
- Independent Port A and Port B addressing
- Concurrent memory access
- Synchronous read/write operations
- Configurable memory depth and width
- Shared memory array
- Dual-port transaction control
 
**Concepts:** Dual-Port Memory Architecture, Concurrent Access, Memory Timing, Sequential RTL.
 
### 4. Synchronous FIFO
 
Parameterized synchronous FIFO architecture for buffering data within a single clock domain.
 
**Features:**
- Read and write pointer management
- FIFO occupancy tracking
- Full and empty flag generation
- Configurable memory organization
- Circular buffering
- Read/write flow control
 
**Concepts:** FIFO Architecture, Circular Buffers, Pointer Management, Occupancy Tracking.
 
### 5. N-Bit Gray Code Counter
 
Parameterized Gray-code counter using binary-to-Gray conversion.
 
**Features:**
- Configurable counter width
- Sequential binary counting
- XOR-based Gray-code encoding
- Single-bit transitions between consecutive counts
- Asynchronous reset
 
**Concepts:** Gray-Code Encoding, Binary Counters, CDC Fundamentals, Asynchronous FIFO Pointer Encoding.
 
### 6. N-Bit Up/Down Counter
 
Parameterized bidirectional counter supporting configurable counting limits.
 
**Features:**
- Increment and decrement operations
- Configurable maximum count
- Dynamic direction selection
- Automatic rollover and underflow
- Asynchronous reset
 
**Concepts:** Sequential Logic, Counter Architecture, Terminal Count Detection, Control Logic.
 
### 7. Elevator Controller FSM
 
Three-floor elevator controller implemented using SystemVerilog FSM architecture.
 
**Features:**
- Ground, First, and Second Floor states
- Floor request processing
- Intermediate-floor transitions
- Door control logic
- Package-defined enumerated states
- Sequential and combinational FSM implementation
 
**Concepts:** FSM Design, Mealy-Style Control Logic, State Transitions, SystemVerilog Enumerations.
 
### 8. Traffic Light Controller
 
FSM-based traffic signal controller using counter-driven state transitions.
 
**Features:**
- Red, Yellow, and Green states
- Counter-based signal timing
- Sequential state transitions
- Asynchronous reset
- Package-based state representation
 
**Concepts:** FSM Control, Counter-Based Timing, Sequential Logic, Behavioral Modeling.
 
### 9. Vending Machine Controller
 
SystemVerilog vending machine controller demonstrating product selection, payment validation, and refund calculation.
 
**Features:**
- Product selection using enumerated types
- FSM states for Idle, Dispense, and Reject
- Structured product pricing information
- Automatic function-based price lookup
- Payment comparison and refund calculation
 
**Concepts:** FSM Modeling, SystemVerilog Structures, Enumerations, Automatic Functions, Transaction Logic.
 
## SystemVerilog Concepts Demonstrated
 
### RTL Microarchitecture
- Combinational and sequential datapaths
- Arithmetic and logical operations
- Control signal generation
- Register-based storage
- Parameterized RTL modules
- Modular hardware architecture
 
### Memory Design
- Single-port and dual-port RAM
- Memory array modeling
- Synchronous and asynchronous memory access
- Read/write control
- Bidirectional bus interfaces
- Memory address decoding
 
### FIFO and CDC Fundamentals
- FIFO pointer management
- Full and empty detection
- Occupancy counter logic
- Binary-to-Gray conversion
- Gray-code pointer generation concepts
- Metastability-aware design principles
 
### FSM and Control Logic
- Moore and Mealy FSM concepts
- State encoding
- State transition logic
- Counter-controlled sequencing
- Control-path implementation
- SystemVerilog enumerated data types
 
### SystemVerilog Language Features
- always_ff
- always_comb
- typedef enum
- typedef struct
- Packages and imports
- Parameterized modules
- Automatic functions
- Packed and unpacked arrays
- Nonblocking assignments
- Procedural loops
- Continuous assignments
 
## Functional Verification
 
The repository includes SystemVerilog testbenches for exercising RTL functionality through directed simulation.
 
### Verification Techniques
- Clock and reset stimulus generation
- Directed functional testing
- Parameterized DUT instantiation
- Read/write transaction testing
- FSM state transition monitoring
- Arithmetic operation testing
- Boundary-condition stimulus
- Waveform-based debugging
- Hierarchical signal observation
- Simulation logging using $monitor and $display
 
### Simulation Environment
- HDL: SystemVerilog
- Simulator: ModelSim
- Verification Approach: Directed Functional Simulation
 
## Repository Organization
 
RTLDesign-SystemVerilog/
├── ALU_Opcode/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Single_Port_RAM/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Dual_Port_RAM/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Synchronous_FIFO/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Gray_Code_Counter/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── UpDown_Counter/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Elevator_Controller_FSM/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Traffic_Light_Controller/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
├── Vending_Machine_FSM/
│   ├── rtl/
│   ├── tb/
│   └── README.md
│
└── README.md
 
## Design and Verification Status
 
The repository contains RTL implementations and directed simulation testbenches.
 
Current testbenches primarily use stimulus generation, signal monitoring, and waveform inspection.
 
Several designs are being refined to improve:
- Functional correctness
- Boundary-condition handling
- Parameterization
- Synthesis compatibility
- Automated verification
 
Comprehensive regression testing, synthesis results, and timing closure are not claimed
