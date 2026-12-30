---
layout: post
title: Why nearest is not the same as most dangerous
date: 2026-12-30
---

An autonomous system tracking many objects has to decide which ones matter first.
Sorting by distance is simple, but it ignores how things move, the context around
them and how far the sensors can be trusted.

My Risk Ranking Processor scores each object using those factors, with a Gaussian CDF
probability estimate and a penalty when sensors disagree. I built it as 8 parallel
Verilog pipelines with fixed-point arithmetic and streaming Top-K ranking.

In simulation, latency for 256 objects went from 260 to 56 clock cycles, with
bit-exact agreement across 2,180 frames. It has not been measured on hardware.
