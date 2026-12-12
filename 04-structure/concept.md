# SwapSet — Application concept

I designed SwapSet as a mobile-first application for replacing a planned exercise when the user cannot perform it or access its equipment. In my initial Figma prototype, I used Lat Pulldown (Cable), available dumbbells and a bench, and a specific strength limitation as an example. My working web application uses a searchable catalog of 30 back and rear-shoulder exercises for this first version.

I considered three approaches: a search-first library, a guided three-step replacement and a full workout editor. I chose the guided flow because it keeps the original exercise context while collecting only relevant information. I made this design decision before formal user testing.

## Core screens (390 × 844)
1. Home — Find a replacement
2. Select exercise — choose an exercise (e.g. Lat Pulldown (Cable))
3. Available equipment — choose available equipment; original Figma scenario displays a specific strength limitation
4. Alternatives — relevant example results and why they match
5. Exercise details — example Single-arm Dumbbell Row, equipment, target and guidance to review suitability
6. Swap confirmed — replacement selected for this session only
7. No matches — edit equipment or return to exercise selection
8. Error state — retry or go back

Rows are examples of alternative back exercises, not identical substitutes for a vertical pull or personalized exercise prescriptions. I would need to verify the exercise information further before releasing the application for real-world use.

## AI use
I used ChatGPT to explore concept options and draft the screen plan.
