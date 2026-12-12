# SwapSet — working web prototype
I developed this mobile-first browser prototype from my eight Figma screens, with AI-assisted implementation. SwapSet helps gym-goers find a suitable alternative when they cannot perform their planned exercise, using the equipment available to them and the original exercise’s target muscles. The initial catalog includes 30 back and rear-shoulder exercises.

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
CSS uses Carbon Black #101010, Graphite #1C1C1C, Off White #F4F4EF, Steel Grey #A3A3A3, Acid Lime #D4FF00, Ice Blue #B9D9EB and Signal Red #FF5252. Mobile viewport follows the 390×844 Figma reference, with scrollable content when needed. Barlow Condensed and Inter load from Google Fonts when reachable; fallback fonts work offline. Artwork is integrated in search, results, equipment and details. The original home and equipment SVGs are included locally. Nineteen exercises are mapped to Open Exercise Art SVGs (CC BY-SA 4.0; see ARTWORK-CREDITS.md); eleven without a suitable named match use equipment icons. Hosted artwork is fetched by the browser if the local copy is missing. To cache the original SVGs locally on Windows, optionally run `powershell -NoProfile -File ./download-artwork.ps1` in the app folder (requires internet and permission to run local scripts). The hosted SVG files are not bundled in the initial package. I use local equipment icons as a fallback if the network fails. I have not independently verified every hosted illustration. The application does not rely on the image server for search or matching. The browser build is an implementation of the screenshot, not a Figma export; the clickable Figma prototype is a separate deliverable.

## Repository

I keep the working application in `SwapSet-app/` within my UX project repository, alongside my research, design and prototype documentation. I use VS Code and Git to manage changes and push updates to GitHub. The application runs locally through Live Server and can also be hosted as a static website.

## AI use

I used ChatGPT to generate the initial HTML, CSS, JavaScript and exercise catalog based on my Figma design and project scope. I integrated the files into my repository and ran the application locally. I included artwork credits and documented the matching logic and limitations.

## Implementation checks

I ran the working application locally through Live Server. Earlier AI-assisted technical checks covered the 30-record catalog, search, equipment selection, ranked results, dynamic exercise details, confirmation, undo, no matches and simulated error recovery. These checks used a browser test environment with the catalog supplied through a mocked fetch, and JavaScript syntax was checked with Node. The revised scope removes the fixed pull-up restriction. I have not completed formal participant usability testing or independently verified the exercise catalog for real-world training use.
