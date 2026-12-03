# FIFO Design Verification using SystemVerilog

A **SystemVerilog-based Design Verification project** for verifying a synchronous FIFO using a modular, class-based verification environment.

The project focuses on verifying FIFO **read/write operations, full/empty conditions, error handling, boundary conditions, scoreboard checking, functional coverage, and SystemVerilog Assertions (SVA)**.

## Project Overview

This project includes:

- FIFO RTL design
- SystemVerilog transaction class
- Write and read generators
- Write and read BFMs
- Write and read monitors
- Write and read agents
- Scoreboard with reference model
- Functional coverage
- SystemVerilog Assertions
- Verification environment
- Testbench top module
- ModelSim/QuestaSim simulation scripts

## FIFO Specifications

| Parameter       | Value |
| --------------- | ----- |
| Data Width      | 8 bits |
| FIFO Depth      | 32 entries |
| Pointer Width   | 5 bits |
| Clock Period    | 10 ns |
| Reset           | Synchronous |
| Write Interface | `wr_en`, `wdata` |
| Read Interface  | `rd_en`, `rdata` |
| Status          | `full`, `empty` |
| Error Signals   | `wr_error`, `rd_error` |

## Verification Architecture

```text
                       FIFO TOP
                          |
                    +-----+-----+
                    |   FIFO    |
                    |    DUT    |
                    +-----+-----+
                      |       |
                Write IF     Read IF
                      |       |
               +------+-------+------+
               |                     |
         Write Agent            Read Agent
               |                     |
       +-------+------+      +-------+------+
       |              |      |              |
    Generator       Monitor Generator      Monitor
       |              |      |              |
      BFM          Coverage    BFM         Coverage
       |              |      |              |
       +--------------+------+--------------+
                      |
                 Scoreboard
                      |
               Reference Model
                      |
                  PASS/FAIL
```

## Verification Components

### Transaction

`FIFO_tx.sv`

Defines the FIFO transaction object containing write/read stimulus and DUT response information.

### Write Agent

The write agent contains:

- Write Generator
- Write BFM
- Write Monitor
- Write Coverage

Supported write scenarios:

- `1wr`
- `Nwr`
- `FULL`
- `WR_DISABLE`
- `WR_EX_DEPTH`

### Read Agent

The read agent contains:

- Read Generator
- Read BFM
- Read Monitor
- Read Coverage

Supported read scenarios:

- `1rd`
- `Nrd`
- `EMPTY`
- `RD_DISABLE`
- `RD_EX_DEPTH`
- `NONE`

### Scoreboard

`FIFO_sbd.sv`

The scoreboard uses a queue-based reference model to verify FIFO data integrity.

It checks:

- Successful writes
- Successful reads
- Read data correctness
- Write operation when FIFO is full
- Read operation when FIFO is empty
- FIFO full/empty status
- Remaining reference-model entries

---

# SystemVerilog Assertions (SVA)

The project includes a dedicated assertion module:

`FIFO_assert.sv`

The SVA module is used to verify important FIFO protocol, status, and error conditions independently from the scoreboard and functional coverage.

## Assertions Implemented

### 1. Reset Assertion

After reset, the FIFO must become empty, must not be full, and both error signals must be cleared.

```systemverilog
property reset;
    @(posedge clk) (rst==1) |=> 
        (full==0 && empty==1 && wr_error==0 && rd_error==0);
endproperty

RESET: assert property(reset);
```

**Checks:**

- `full == 0`
- `empty == 1`
- `wr_error == 0`
- `rd_error == 0`

---

### 2. Write When FIFO Is Full

A write operation attempted while the FIFO is full must generate a write error.

```systemverilog
property no_wr_full;
    @(posedge clk) disable iff(rst)
        (wr_en && full) |-> wr_error;
endproperty

NO_WR_FULL: assert property(no_wr_full);
```

**Condition verified:**

```text
wr_en && full  →  wr_error
```

This verifies that an invalid write operation is correctly detected when the FIFO has no available space.

---

### 3. Read When FIFO Is Empty

A read operation attempted while the FIFO is empty must generate a read error.

```systemverilog
property no_rd_empty;
    @(posedge clk) disable iff(rst)
        (rd_en && empty) |-> rd_error;
endproperty

NO_RD_EMPTY: assert property(no_rd_empty);
```

**Condition verified:**

```text
rd_en && empty  →  rd_error
```

This verifies that an invalid read operation is correctly detected when no data is available.

---

### 4. FIFO Cannot Be Full and Empty at the Same Time

The FIFO must never indicate both `full` and `empty` simultaneously.

```systemverilog
property hfull_no_hempty;
    @(posedge clk) disable iff(rst)
        !(full && empty);
endproperty

HFULL_NO_HEMPTY: assert property(hfull_no_hempty);
```

**Condition verified:**

```text
!(full && empty)
```

This assertion checks for an illegal FIFO status condition.

---

### 5. FIFO State After Reset Release

When reset is released, the FIFO must be empty and not full.

```systemverilog
property empty_nfull;
    @(posedge clk) $fell(rst) |-> 
        (empty && !full);
endproperty

EMPTY_NFULL: assert property(empty_nfull);
```

**Condition verified:**

```text
Reset released → empty = 1 and full = 0
```

This ensures that the FIFO starts from a valid initial state after reset.

---

## Assertion Summary

| Assertion | Condition | Expected Result |
| --------- | --------- | --------------- |
| `RESET` | Reset active | `empty=1`, `full=0`, errors=0 |
| `NO_WR_FULL` | `wr_en && full` | `wr_error=1` |
| `NO_RD_EMPTY` | `rd_en && empty` | `rd_error=1` |
| `HFULL_NO_HEMPTY` | FIFO status | `full` and `empty` cannot both be 1 |
| `EMPTY_NFULL` | Reset released | `empty=1`, `full=0` |

## SVA Operators Used

### `|->`

Overlapped implication.

The consequent is checked in the **same clock cycle** as the antecedent.

Example:

```systemverilog
(wr_en && full) |-> wr_error;
```

### `|=>`

Non-overlapped implication.

The consequent is checked in the **next clock cycle**.

Example:

```systemverilog
(rst==1) |=> (full==0 && empty==1);
```

### `$fell()`

Detects a transition from `1` to `0`.

```systemverilog
$fell(rst)
```

This is used to detect reset release.

### `disable iff`

Disables an assertion while the specified reset condition is active.

```systemverilog
disable iff(rst)
```

This prevents normal FIFO operation assertions from being evaluated during reset.

## Functional Coverage

The project includes functional coverage for both write and read operations.

### Write Coverage

Coverage includes:

- `wr_en`
- `full`
- `wr_error`
- `FULL × WR_ERROR`

### Read Coverage

Coverage includes:

- `rd_en`
- `empty`
- `rd_error`
- `EMPTY × RD_ERROR`

### Coverage Report

The final Questa coverage report shows **100% coverage** for the reported coverage categories in the screenshot.

![Final Questa Coverage Report](photos/Final_Coverage.png)

- Covergroups
- Statements
- Branches
- FEC Expressions
- FEC Conditions
- Toggles
- Assertions

## Simulation

This project uses **QuestaSim / ModelSim** for RTL and verification-environment simulation.

### Run Normal Simulation

```tcl
do run_fifo.do
```

### Run Coverage Simulation

```tcl
do run_fifo_cov.do
```

The simulation scripts compile the RTL and SystemVerilog verification environment, start the testbench, run the simulation, and collect coverage where configured.

### Waveform

The waveform demonstrates the FIFO write/read activity, full and empty conditions, error signals, monitored BFM/interface signals, and assertion-related behavior during simulation.

![FIFO Simulation Waveform](photos/Waveform.png)

## Test Scenarios

### Write Tests

| Test | Purpose |
| ------------- | ------------------------------------------ |
| `1wr` | Verify a single write |
| `Nwr` | Verify multiple writes |
| `FULL` | Verify FIFO full condition and write error |
| `WR_DISABLE` | Verify disabled write |
| `WR_EX_DEPTH` | Verify writing FIFO depth |

### Read Tests

| Test | Purpose |
| ------------- | ------------------------------------------ |
| `1rd` | Verify a single read |
| `Nrd` | Verify multiple reads |
| `EMPTY` | Verify FIFO empty condition and read error |
| `RD_DISABLE` | Verify disabled read |
| `RD_EX_DEPTH` | Verify reading FIFO depth |
| `NONE` | Disable read stimulus |

## Project Structure

```text
FIFO_Verification/
│
├── FIFO_code.v
│
├── FIFO_tx.sv
├── FIFO_comm.sv
│
├── FIFO_wr_gen.sv
├── FIFO_wr_bfm.sv
├── FIFO_wr_IF.sv
├── FIFO_wr_mon.sv
├── FIFO_wr_cov.sv
├── FIFO_wr_agent.sv
│
├── FIFO_rd_gen.sv
├── FIFO_rd_bfm.sv
├── FIFO_rd_IF.sv
├── FIFO_rd_mon.sv
├── FIFO_rd_cov.sv
├── FIFO_rd_agent.sv
│
├── FIFO_sbd.sv
├── FIFO_env.sv
├── FIFO_assert.sv
├── FIFO_top.sv
│
├── list.svh
└── run_fifo_cov.do
```

## Verification Flow

```text
Test Configuration
      |
      v
  Generator
      |
      v
  Transaction
      |
      v
    BFM
      |
      v
    FIFO
      |
      v
   Monitor
      |
      +----------+
      |          |
      v          v
  Coverage   Scoreboard
                 |
                 v
         Reference Model
                 |
                 v
             PASS/FAIL
```

## Assertion Verification Flow

```text
              FIFO DUT
                 |
       +---------+---------+
       |                   |
       v                   v
   Scoreboard          SVA Module
       |                   |
       |             +-----+-----+
       |             |     |     |
       |             v     v     v
       |           Reset  Error  Status
       |                   |
       +---------+---------+
                 |
                 v
            PASS / FAIL
```

## Key Verification Features

- SystemVerilog OOP
- Class-based verification
- Transaction-based stimulus
- Generator/BFM/Monitor architecture
- Separate read and write agents
- Virtual interfaces
- Clocking blocks
- Mailbox-based communication
- Functional coverage
- Cross coverage
- Queue-based reference model
- Scoreboard data checking
- Boundary-condition testing
- Full/empty condition verification
- SystemVerilog Assertions
- Reset verification
- Error-condition verification
- ModelSim/QuestaSim automation

## Tools

- **SystemVerilog**
- **Verilog**
- **QuestaSim / ModelSim**
- **Functional Coverage**
- **SystemVerilog Assertions**
- **Object-Oriented Verification**

## What I Learned

Through this project, I gained practical experience in:

- Building a modular SystemVerilog verification environment
- Developing generators, BFMs, monitors, and agents
- Creating a queue-based reference model
- Implementing scoreboard-based checking
- Writing functional and cross coverage
- Writing SystemVerilog Assertions for protocol and boundary checking
- Verifying FIFO reset behavior
- Verifying FIFO full/empty error conditions
- Verifying FIFO boundary conditions
- Automating simulations using `.do` scripts
- Debugging RTL and testbench behavior using waveforms
- Collecting and analyzing functional and assertion coverage

## Author

**Kabilan N S**  
**B.E-ECE**  
**Design Verification Engineer | SystemVerilog | RTL Verification**

## Project Type

**Design Verification | FIFO | SystemVerilog | Functional Coverage | SVA | Scoreboard | QuestaSim**

---

*This project demonstrates a class-based SystemVerilog verification environment developed for practical FIFO verification, assertion-based verification, functional coverage, and learning.*