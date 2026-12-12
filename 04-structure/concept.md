# SwapSet — provisional concept

A mobile-first application for replacing a planned exercise when the user cannot perform it or cannot access its equipment. The initial Figma demonstration uses Lat Pulldown (Cable), available dumbbells and a bench, and a specific strength limitation. The working web application uses a searchable 30-exercise back and rear-shoulder catalog; this is the initial implementation scope, not the full product vision.

Concept alternatives considered for design: search-first library; guided three-step replacement; full workout editor. The guided flow is the proposed direction because it keeps the original exercise context while collecting only relevant information. This is a design choice, not a user-tested conclusion.

## Core screens (390 × 844)
1. Home — Find a replacement
2. Select exercise — choose an exercise (e.g. Lat Pulldown (Cable))
3. Available equipment — choose available equipment; original Figma scenario displays a specific strength limitation
4. Alternatives — relevant example results and why they match
5. Exercise details — example Single-arm Dumbbell Row, equipment, target and guidance to review suitability
6. Swap confirmed — replacement selected for this session only
7. No matches — edit equipment or return to exercise selection
8. Error state — retry or go back

Rows are examples of alternative back exercises, not identical substitutes for a vertical pull or personalized exercise prescriptions. Exercise information needs source checking before any real-world release.

## AI use
I used ChatGPT to explore concept options and draft the screen plan.
