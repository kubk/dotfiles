---
name: visual-tuner
description: Automatically add live visual-tuning controls, then commit accepted values and remove the temporary panel.
---

# Visual Tuner

Use when the user wants to tune or compare something visually on a page. Add a small floating panel that changes the page live.

- Add controls only for what the user asked to vary: variants to switch between get a variant picker, a value to tune gets a number field (step 1 for pixels). Nothing extra.
- The panel is throwaway: write it the quickest way that works, with no dev-only gating or polish.
- When the user names a choice or sends a screenshot of it, make it permanent and delete the panel and its code without asking.
