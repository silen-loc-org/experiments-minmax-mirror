# Status: Ship the Factory Skill in the OpenCode Agent Image

- Gate 1 — Product: APPROVED 2026-10-10
- Gate 2 — Architecture: APPROVED 2026-10-10
- Gate 3 — Program Design: APPROVED 2026-10-10
- Gate 4 — Slice plan: APPROVED 2026-10-10

## Slices

- [x] Slice 1 — Wire a minimal `software-factory` skill through the image and verify OpenCode advertises it. Built `minmax-factory-skill:local`; authenticated `GET /api/skill?directory=/workspace` returned the `software-factory` entry.
- [x] Slice 2 — Ship the complete factory workflow, document it, and verify its content remains discoverable after restart. Rebuilt and restarted the container; authenticated `GET /api/skill?directory=/workspace` returned the full 7,708-character playbook both before and after restart. The source matches the local skill definition; existing Git credential tests and `git diff --check` pass.

## Notes for a fresh session

- The request is to include the existing `software-factory` skill in the shipped OpenCode agent image, so users can invoke it there.
- OpenCode skill verification should specify the active project location, for example `/api/skill?directory=/workspace`; a request with no project location can return a different skill set.
