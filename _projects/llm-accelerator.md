---
layout: page
title: LLM Inference Accelerator
description: Bandwidth-bound LLM decoding in SystemVerilog (simulation)
importance: 1
category: work
---

An LLM decode accelerator for a 376K-parameter transformer, built to study memory-bandwidth limits. Simulation only.

- 32-lane INT4×INT8 MAC engine, credit-based prefetching reader and streaming-softmax attention unit
- MXINT4 weights and a quantized KV cache
- Bit-exact against an integer golden model across 294 token-steps in 21 configurations
- DDR4, LPDDR3 and HBM2 co-simulated with DRAMsim3
