#!/usr/bin/env bash
set -e
[ -f _config.yml ] || { echo "Run this from the repo root"; exit 1; }
sed -i -E 's|^first_name:.*|first_name: Dhyanam|; s|^middle_name:.*|middle_name:|; s|^last_name:.*|last_name: Shah|; s|^url:.*|url: https://dhyanamshah.github.io|; s|^baseurl:.*|baseurl:|' _config.yml

# remove demo content, hide unused pages
rm -f _projects/*.md _news/*.md _posts/*.md _pages/about_einstein.md
for p in blog publications repositories teaching profiles dropdown plugins books news; do
  [ -f _pages/$p.md ] && sed -i 's/^nav: true/nav: false/' _pages/$p.md
done
sed -i 's|^cv_pdf:.*|cv_pdf: /assets/pdf/Dhyanam_Shah_Resume.pdf|; s|^description:.*|description:|' _pages/cv.md
sed -i 's|^description:.*|description: Things I have built.|' _pages/projects.md

cat > _pages/about.md <<'X'
---
layout: about
title: about
permalink: /
subtitle: Electrical Engineering at Arizona State University

profile:
  align: right
  image: prof_pic.jpg
  image_circular: false

selected_papers: false
social: true
announcements:
  enabled: false
latest_posts:
  enabled: false
---

I'm an Electrical Engineering student at Arizona State University (class of 2030),
aiming for a career in semiconductors. I like building hardware from first principles.

Right now I'm working on a simulated LLM decode accelerator and on the electrical
power system for PyroSat, a 3U CubeSat concept at the Sun Devil Satellite Laboratory.
X

cat > _data/socials.yml <<'X'
cv_pdf: /assets/pdf/Dhyanam_Shah_Resume.pdf
email: dshah207@asu.edu
github_username: dhyanamshah
linkedin_username: dhyanamshah
X

project() { printf -- '---\nlayout: page\ntitle: %s\ndescription: %s\nimportance: %s\ncategory: work\n---\n\n' "$2" "$3" "$4" > _projects/$1.md; cat >> _projects/$1.md; }

project llm-accelerator "LLM Inference Accelerator" "Bandwidth-bound LLM decoding in SystemVerilog (simulation)" 1 <<'X'
An LLM decode accelerator for a 376K-parameter transformer, built to study memory-bandwidth limits. Simulation only.

- 32-lane INT4×INT8 MAC engine, credit-based prefetching reader and streaming-softmax attention unit
- MXINT4 weights and a quantized KV cache
- Bit-exact against an integer golden model across 294 token-steps in 21 configurations
- DDR4, LPDDR3 and HBM2 co-simulated with DRAMsim3
X

project risk-ranking "Risk Ranking Processor" "Hardware that prioritizes collision risks for autonomous systems" 2 <<'X'
A context-aware architecture that ranks collision risks using kinematics, spatial and temporal context, and sensor reliability, instead of proximity alone.

- Gaussian CDF probability estimates with sensor-disagreement penalties
- 8-lane Verilog pipelines, fixed-point arithmetic, streaming Top-K and AXI Stream
- Bit-exact across 2,180 simulation frames and 10,002 objects
- 260 to 56 clock cycles for 256 objects (4.64× simulated speedup)
X

project robo-weeder "Robo-weeder" "Vision-based weed-removing robot" 3 <<'X'
An autonomous robot that detects and removes weeds in real time, to reduce reliance on herbicides.

- Computer vision pipeline to tell weeds from crops in varying field conditions
- Servo-actuated gripper for extraction with minimal crop disturbance
X

cat > _data/cv.yml <<'X'
cv:
  name: Dhyanam Shah
  label: Electrical Engineering Student
  email: dshah207@asu.edu
  location: Phoenix, Arizona
  social_networks:
    - network: GitHub
      username: dhyanamshah
    - network: LinkedIn
      username: dhyanamshah
  sections:
    Education:
      - institution: Arizona State University
        location: Tempe, AZ
        area: Electrical and Electronics Engineering
        studyType: BSE
        start_date: 2026
        end_date: 2030
    Experience:
      - company: Sun Devil Satellite Laboratory
        position: Electrical Subsystem Engineer
        location: Phoenix, AZ
        start_date: 2026-09
        end_date: present
        highlights:
          - Designing the Electrical Power System architecture for PyroSat, a 3U CubeSat wildfire-monitoring concept.
          - Working on solar and battery sizing, power budgets and power distribution PCB design.
      - company: Team D.MechatronicX
        position: Competitive Robotics Engineer
        location: Mumbai, India
        start_date: 2024-12
        end_date: 2026-02
        highlights:
          - Built gripper mechanisms and sensor-based line-following navigation.
          - Integrated Arduino/ESP32 with motor drivers and sensors.
    Skills:
      - name: Languages
        keywords: [SystemVerilog, C, C++, Python, OpenCV]
      - name: Hardware
        keywords: [Architecture, Digital Logic, Embedded Systems, Microcontrollers]
      - name: Tools
        keywords: [KiCad, Logisim, Git, Arduino, ESP32]
X

mkdir -p assets/pdf
git add -A
git commit -qm "Add my portfolio content"
git push
echo "Done. Watch the Actions tab."
