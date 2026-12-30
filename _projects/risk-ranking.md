---
layout: page
title: Risk Ranking Processor
description: Hardware that prioritizes collision risks for autonomous systems
importance: 2
category: work
---

A context-aware architecture that ranks collision risks using kinematics, spatial and temporal context, and sensor reliability, instead of proximity alone.

- Gaussian CDF probability estimates with sensor-disagreement penalties
- 8-lane Verilog pipelines, fixed-point arithmetic, streaming Top-K and AXI Stream
- Bit-exact across 2,180 simulation frames and 10,002 objects
- 260 to 56 clock cycles for 256 objects (4.64× simulated speedup)
