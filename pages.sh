#!/usr/bin/env bash
set -e
[ -f _config.yml ] || { echo "Run this from the repo root"; exit 1; }
sed -i 's|runs-on: ubuntu-latest|runs-on: ubuntu-24.04|' .github/workflows/deploy.yml
python3 - <<'PY'
import re
s=open('_config.yml').read()
# drop the demo external blog feeds
s=re.sub(r'^external_sources:\n(?:(?:[ \t#].*)?\n)+','',s,flags=re.M)
for k,v in {'blog_name':'Dhyanam Shah','blog_description':'notes on hardware I am building','display_tags':'[]','display_categories':'[]'}.items():
    s=re.sub(rf'^{k}:.*$',f'{k}: {v}',s,flags=re.M)
s=re.sub(r'(^scholar:\n\s+last_name:).*\n(\s+first_name:).*$',r'\1 [Shah]\n\2 [Dhyanam, D.]',s,flags=re.M)
open('_config.yml','w').write(s)
PY
page() { # file nav nav_order
  sed -i "s/^nav: .*/nav: $2/; s/^nav_order: .*/nav_order: $3/" _pages/$1.md; }
page blog true 1; page publications true 2; page projects true 3
page repositories false 1; page cv false 2
sed -i 's|^description:.*|description: Research writing.|' _pages/publications.md
sed -i 's|^description:.*|description: My code.|' _pages/repositories.md

cat > _pages/dropdown.md <<'X'
---
layout: page
title: more
nav: true
nav_order: 4
dropdown: true
children:
  - title: repositories
    permalink: /repositories/
  - title: cv
    permalink: /cv/
---
X

printf 'github_users:\n  - dhyanamshah\n\nrepo_description_lines_max: 2\n\ngithub_repos: []\n' > _data/repositories.yml

cat > _bibliography/papers.bib <<'X'
---
---

@unpublished{shah2026rrp,
  title  = {A Deterministic Streaming Hardware Kernel for Context-Aware Hazard Ranking of Tracked Objects},
  author = {Shah, Dhyanam},
  year   = {2026},
  note   = {Unpublished manuscript, not peer reviewed}
}
X

cat > _posts/2026-12-30-ranking-hazards.md <<'X'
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
X

git add -A
git commit -qm "Set up blog, publications, repositories and menus"
git push
echo "Done. Watch Deploy site in Actions."
