---
name: architect
description: "Sketch types, signatures, and module structure before code, then stay in the loop while implementation fills in. Use for /architect, 'architect this', 'design this', or non-trivial work where jumping to code would lock in the wrong shape."
disable-model-invocation: true
---

# Architect

Before writing code, trace every system the change touches, then sketch two different shapes for it (types, signatures, module boundaries) and pick the one where each piece of state has one owner, each task has one way to do it, and callers need to know least. Redesign instead of patching if workarounds repeat.

Copy-the-last-screen and smallest-diff work may skip this skill with `architect skipped: copy last similar screen`.

Run the **arena** skill only when the user asks for it. When the two sketches stay tied and the choice is expensive to reverse, say so and offer arena instead of running it.
