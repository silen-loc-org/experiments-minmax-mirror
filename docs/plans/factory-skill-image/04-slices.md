# Slices: Ship the Factory Skill in the OpenCode Agent Image

1. **Tracer bullet:** add a minimal `software-factory` skill asset, bake it into the image, register its source at startup, and prove the running OpenCode image advertises it through authenticated `GET /api/skill`.
2. Replace the placeholder with the complete factory playbook, document the shipped skill, then rebuild/restart and verify its full instructions are exposed by the API.
