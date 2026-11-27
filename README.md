# FIFO Design Verification using SystemVerilog

A **SystemVerilog-based Design Verification project** for verifying a synchronous FIFO using a modular, class-based verification environment.

The project focuses on verifying FIFO **read/write operations, full/empty conditions, error handling, boundary conditions, scoreboard checking, and functional coverage**.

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
- Verification environment
- Testbench top module
- ModelSim/QuestaSim simulation scripts

## FIFO Specifications

| Parameter       | Value                  |
| --------------- | ---------------------- |
| Data Width      | 8 bits                 |
| FIFO Depth      | 32 entries             |
| Pointer Width   | 5 bits                 |
| Clock Period    | 10 ns                  |
| Reset           | Synchronous            |
| Write Interface | `wr_en`, `wdata`       |
| Read Interface  | `rd_en`, `rdata`       |
| Status          | `full`, `empty`        |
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

The waveform demonstrates the FIFO write/read activity, full and empty conditions, error signals, and monitored BFM/interface signals during simulation.
![FIFO Simulation Waveform](photos/Waveform.png)



## Test Scenarios

### Write Tests

| Test          | Purpose                                    |
| ------------- | ------------------------------------------ |
| `1wr`         | Verify a single write                      |
| `Nwr`         | Verify multiple writes                     |
| `FULL`        | Verify FIFO full condition and write error |
| `WR_DISABLE`  | Verify disabled write                      |
| `WR_EX_DEPTH` | Verify writing FIFO depth                  |

### Read Tests

| Test          | Purpose                                    |
| ------------- | ------------------------------------------ |
| `1rd`         | Verify a single read                       |
| `Nrd`         | Verify multiple reads                      |
| `EMPTY`       | Verify FIFO empty condition and read error |
| `RD_DISABLE`  | Verify disabled read                       |
| `RD_EX_DEPTH` | Verify reading FIFO depth                  |
| `NONE`        | Disable read stimulus                      |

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
├── FIFO_top.sv
│
├── list.svh
├── run_fifo.do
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
- ModelSim/QuestaSim automation

## Tools

- **SystemVerilog**
- **Verilog**
- **QuestaSim / ModelSim**
- **Functional Coverage**
- **Object-Oriented Verification**

## What I Learned

Through this project, I gained practical experience in:

- Building a modular SystemVerilog verification environment
- Developing generators, BFMs, monitors, and agents
- Creating a queue-based reference model
- Implementing scoreboard-based checking
- Writing functional and cross coverage
- Verifying FIFO boundary conditions
- Automating simulations using `.do` scripts
- Debugging RTL and testbench behavior using waveforms

## Author

**Kabilan N S**
**B.E-ECE**
**Design Verification Engineer | SystemVerilog | RTL Verification**

## Project Type

**Design Verification | FIFO | SystemVerilog | Functional Coverage | Scoreboard | QuestaSim**

---

*This project demonstrates a class-based SystemVerilog verification environment developed for practical FIFO verification and learning.*
