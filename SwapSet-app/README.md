# SwapSet — working web prototype
A mobile-first browser prototype based on the eight Figma screens. SwapSet helps gym-goers find a suitable alternative when they cannot perform their planned exercise, using the equipment available to them and the original exercise’s target muscles. The initial catalog includes 30 back and rear-shoulder exercises.

## Run in VS Code
1. Extract the ZIP and open the SwapSet-app folder in VS Code (File → Open Folder).
2. Install Live Server if necessary. Right-click index.html → Open with Live Server.
3. No npm, account, API key or backend required. Do not double-click the HTML: the browser needs HTTP to load exercises.json.

Alternative: run `python -m http.server 8000` in the folder, then open `http://localhost:8000`.

## Try it
- Find an alternative → Lat Pulldown (Cable) → select Dumbbells and Bench → See alternatives.
- The first three matches are shown; use Show more to see remaining matches if any. Tap a result, confirm it and try Undo change.
- Edit equipment, uncheck Bench: bench-required alternatives disappear. Uncheck everything: No Matches appears.
- Search for `row`, `pulldown`, or `band` to see live exercise filtering.
- More equipment exposes additional supported equipment. All selections are real, and the same details template is reused for every result.
- Error/retry demonstration: add `?demoError=1` to the URL (e.g. `http://127.0.0.1:5500/index.html?demoError=1`). The first match request fails deliberately; Try again succeeds. Real catalog-load failures also use the error screen.

## Matching logic
The JSON holds 30 curated exercise records. The engine excludes the original exercise, exercises without its primary muscle as a target, exercises requiring missing equipment. It ranks the remaining items by shared movement category, primary muscle, additional shared muscles and beginner difficulty. This is a rule-based prototype, not an exhaustive or medically validated exercise recommendation system. A horizontal row may target similar muscles to a vertical pulldown but is not the same movement. Bench means an adjustable bench where required; band equipment assumes a suitable secure anchor. No fixed pull-up restriction is applied. Difficulty contributes to ranking, but the application does not assess individual ability. The app does not track full workouts or accounts; state is temporary and resets when the session is ended or the page is reloaded.

## Design / assets
CSS uses Carbon Black #101010, Graphite #1C1C1C, Off White #F4F4EF, Steel Grey #A3A3A3, Acid Lime #D4FF00, Ice Blue #B9D9EB and Signal Red #FF5252. Mobile viewport follows the 390×844 Figma reference, with scrollable content when needed. Barlow Condensed and Inter load from Google Fonts when reachable; fallback fonts work offline. Artwork is integrated in search, results, equipment and details. The original home and equipment SVGs are included locally. Nineteen exercises are mapped to Open Exercise Art SVGs (CC BY-SA 4.0; see ARTWORK-CREDITS.md); eleven without a suitable named match use equipment icons. Hosted artwork is fetched by the browser if the local copy is missing. To cache the original SVGs locally on Windows, optionally run `powershell -NoProfile -File ./download-artwork.ps1` in the app folder (requires internet and permission to run local scripts). The environment used to build this ZIP could not download or visually verify the hosted SVG files, so they are not bundled; the local equipment icons remain available if the network fails. The application does not rely on the image server for search or matching. The browser build is an implementation of the screenshot, not a Figma export; the clickable Figma prototype is a separate deliverable.

## Repository
Keep existing UX research and case-study files. Copy this folder into your existing repository as `SwapSet-app/` (do not overwrite the project root README). Then from the repository root:

```sh
git add SwapSet-app/
git commit -m "Build working SwapSet web prototype"
git push
```

To publish, enable GitHub Pages from the appropriate branch/root in repo settings, then visit the published `/SwapSet-app/` path. Follow your instructor's separate Figma prototype and user testing requirements.

## AI disclosure draft
ChatGPT was used to generate the initial HTML/CSS/JavaScript and the draft exercise catalog based on the student's Figma screenshot and documented project scope. The student should review the data, test the implementation, and record actual changes and test findings before submission. No user test findings are claimed here.

## Implementation checks
JavaScript syntax checked with Node. Earlier Chromium UI checks passed for the 30-record catalog, live search including empty results, equipment toggles, top-three ranking, expanding results, dynamic details, confirmation, undo, equipment-dependent results, no matches, and simulated error/retry. The sandbox blocked direct HTTP browser navigation, so these checks loaded the actual HTML-equivalent DOM, CSS and JavaScript with a mocked fetch returning the actual JSON catalog. The scope update removes the fixed pull-up exclusion; recheck the revised flow using Live Server before publishing. These are technical checks, not user research or usability test evidence.
