#import "lib.typ": entry

#let lp-solver = [
  #entry(
    [LP Problem Solver using Analog Circuitry],
    date: link("https://jackjust.com/eng")[jackjust.com/eng],
  )
  - Engineered an analog circuit to solve linear programming problems 7,000x faster than conventional digital methods.
  - Applied analog methods to optimize complex problems alongside a seven-person research team.
  - Developed during USC's Summer High School Intensive in Next-Generation Engineering Research Internship.
]

#let digits = [
  #entry([Software Engineering Intern,], org: [Digits], date: [May 2026 – Aug 2026])
  - Implemented a company top-10 priority (Closed Periods v2) end-to-end on the Ledger team, owning architectural planning, backend services, and frontend integration alongside 2 interns and 6 full-time engineers.
  - Extended Kotlin/Java view-generation pipelines with new schema tables to freeze transaction attributes in closed accounting periods, shipped to 13.3K+ organizations and 7.4K+ active users to block imported and ML-classified edits.
  - Designed and built a closed-period review-queue system using Go microservices, GraphQL/Protobuf endpoints, and Google Spanner on Kubernetes, fulfilling a contractual requirement for a top-20 accounting firm's deal with Digits.
  - Shipped 90+ peer-reviewed PRs across three codebases (Kotlin, Go, React/Apollo) with 90% test coverage targets via CircleCI; monitored production deploys with Google Cloud Console logging, error reporting, and Dataflow metrics.
]

#let ta = [
  #entry([Software Engineering Teaching Assistant,], org: [Boston University], date: [Aug 2025 – Dec 2025])
  - Collaborated with 5 other TAs to create C/C++ labs for 100+ students, teaching software practices including object-oriented design, testing, design patterns, and collaborative Git workflows.
  - Developed C/C++ homework assignments and implemented CI/CD tests with GoogleTest, integrating them into a GitHub-based autograder pipeline; received faculty commendation for initiative in curriculum development.
]

#let ride-club(ui: true) = [
  #entry([President & Electrical Lead, Terrier Ride Engineering Club,], org: [Boston University], date: [Sep 2024 – Present])
  - Led a 20-person team across mechanical, electrical, and design subteams to build a functional model theme park ride, placing 5th of 23 as a first-year team at the Ride Engineering Competition
  - Deployed a Python pipeline which validated an ASTM F3598 compliant risk assessment and renders it to a formatted PDF; deployed as a Slack bot for teamates to use & publish on demand.
  - Designed and implemented a Raspberry Pi ride control system with a state machine and event-driven architecture, integrating a UART PID motor controller for precise motion control and embedded safety logic.
  #if ui [- Developed a Flask-based UI displayed on a touchscreen, enabling drivers to monitor system faults in real time.]
  - Designed the ride’s electrical system in KiCad, including a redundant hard-wired E-Stop, with schematics for power distribution, wiring, and controller interfaces used in design reviews and troubleshooting
]

#let trec-virtcommisioningvariant() = [
  #entry([President & Electrical Lead, Terrier Ride Engineering Club,], org: [Boston University], date: [Sep 2024 – Present])
  - Led a 20-person team across mechanical, electrical, and design subteams to build a functional and ASTM F2291 compliant model theme park ride, placing 5th of 23 as a first-year team at the Ride Engineering Competition.
- Developed ride control software in Python on a Raspberry Pi: an 8-state machine executing JSON-defined motion profiles on a motor controller over UART, with 15+ fault codes in 3 severity tiers that automatically latch an E-Stop.
- Built a Python fault-injection simulator that emulates the control computer to validate safety controller responses to 6 failure modes and the reset path before hardware integration; mocked hardware for off-ride testing with 97 automated tests in CI.
- Built a CRC-checked UART heartbeat link to the ride’s safety PLC, so either side halts the ride on communication loss, limit-switch mismatch, or speed limit violations.
- Built a Flask operator interface on a touchscreen kiosk that displays ride state and faults in real time.
- Designed the ride’s electrical system in KiCad, including a redundant hard-wired E-Stop, with schematics for power distribution, wiring, and controller interfaces used in design reviews.
]
// Firmware-focused TREC variant: leads with the safety controller and PCBs.
#let trec-firmware() = [
  #entry([President & Electrical Lead, Terrier Ride Engineering Club,], org: [Boston University], date: [Sep 2024 – Present])
  - Led a 20-person team to build a functional, ASTM F2291 compliant model theme park ride; placed 5th of 23 as a first-year team and won the East Division Visionary Award at the Ride Engineering Competition 2026.
  - Wrote C++ firmware for an Arduino Nano safety controller that cross-checks the ride computer over a CRC-checked UART heartbeat, latching a hard-wired E-Stop on comms loss, limit-switch mismatch, or overspeed.
  - Designed custom PCBs in KiCad (fabricated via JLCPCB): an I2C relay driver board built around an MCP23017 GPIO expander, a power distribution board, and sensor nodes, plus a redundant hard-wired E-Stop circuit.
  - Built ride control software on a Raspberry Pi 5: an 8-state machine executing JSON-defined motion profiles on a PID motor controller over UART, with 15+ fault codes in 3 severity tiers that automatically latch an E-Stop.
  - Validated safety responses to 6 failure modes with a fault-injection simulator and mocked hardware before integration, backed by 97 automated tests in CI.
]

#let digits-short = [
  #entry([Software Engineering Intern,], org: [Digits], date: [May 2026 – Aug 2026])
  - Implemented a company top-10 priority (Closed Periods v2) end-to-end on the Ledger team, owning architectural planning, backend services, and frontend integration alongside 2 interns and 6 full-time engineers.
  - Shipped 90+ peer-reviewed PRs across three codebases (Kotlin, Go, React/Apollo) with 90% test coverage targets via CircleCI; monitored production deploys with Google Cloud Console logging, error reporting, and Dataflow metrics.
]

#let stm32-sensor = [
  #entry([STM32 CAN Sensor Aggregation Firmware])
  - Wrote bare-metal C firmware for an STM32F303K8 (Cortex-M4) aggregating GPS, IMU, and CAN data over UART.
  - Configured hardware CAN filters for an Orion BMS2 (standard IDs) and a DTI HV 500 motor controller (extended IDs), forwarding raw frames instead of decoding on-chip so device configurations can change without reflashing.
  - Built a test mode generating correlated mock vehicle data (battery, motor temperature, RPM) for off-vehicle testing, using integer-only math for newlib-nano.
]

#let c-systems = [
  #entry([Systems Programming in C (Coursework)])
  - Built a userspace threading library in C with setjmp/longjmp-based context switching.
  - Implemented a file system in C on top of a 32 MB virtual disk file.
]

#let motorsport = [
  #entry([Software Deputy, Terrier Motorsport (Formula Hybrid-Electric),], org: [Boston University], date: [Sep 2024 – Present])
  - Developed a robust software package in Python to manage the backend of a Linux-based Dash Display System, integrating SPI, I2C, and CAN devices using SMBus2 & CANTools into a unified system for seamless data transfer.
  - Optimized data collection speed by 100x using multithreaded, non-blocking I/O, enabling real time performance monitoring while simultaneously recording telemetry for long term issue diagnosis.
  - Created error-handling protocols to sustain system uptime, ensuring constant operation under abnormal conditions.
]

#let shine = [
  #entry([SHINE Research Intern,], org: [University of Southern California], date: [Jun 2023 – Jul 2023])
  - Engineered an analog circuit to solve linear programming problems 7,000x faster than conventional digital methods.
  - Researched experimental analog circuitry applied to drone systems to enable rapid, real-time updates for object avoidance algorithms surpassing the capabilities of digital systems, and enhancing drone safety.
  - Explored applications of analog circuitry in high-performance environments with PhD mentors.
]

#let lighting = [
  #entry([Audio Visual Lighting Technician,], org: [Saddleback Church – Lake Forest, CA], date: [Dec 2022 – Aug 2025 (Seasonal)])
  - Programmed a GrandMA3 lighting console to design an engaging, concert-style atmosphere for a 2000+ cap venue.
  - Trained and managed a team of 11 volunteers, fostering independence and self-sufficiency.
  - Maintained and engineered a robust network to ensure reliable control of 50+ moving lighting fixtures.
]
