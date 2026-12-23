#!/usr/bin/env bash
for l in bug documentation duplicate enhancement "help wanted" invalid question wontfix accessibility; do
  gh label delete "$l" --yes
done
gh label create "type: bug" -c d73a4a -d "Something is wrong" -f
gh label create "type: feature" -c a2eeef -d "New capability" -f
gh label create "type: experiment" -c 5319e7 -d "May never merge; record the result" -f
gh label create "type: docs" -c 0075ca -d "README, reports, docs site" -f
gh label create "type: debt" -c fbca04 -d "Cleanup we chose to postpone" -f
gh label create "type: chore" -c cfd3d7 -d "CI, dependencies, housekeeping" -f
for a in data models eval serve agents; do gh label create "area: $a" -c bfd4f2 -f; done
gh label create "priority: high" -c b60205 -f
gh label create "status: blocked" -c 000000 -d "Waiting on something outside the issue" -f
