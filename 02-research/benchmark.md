# SwapSet — Competitor benchmark

## Main task

The original benchmark used a specific example: find and select a replacement for a lat pulldown when the machine is occupied, dumbbells and a bench are available, and the hypothetical user cannot perform an unassisted pull-up. The broader product task is to replace any planned exercise the user cannot perform or access within the supported catalog.

## Method

I explored Hevy on my iPhone on 9 December 2026. Fitbod and JEFIT currently have documentation-based walkthroughs pending hands-on testing. The starting point is an existing workout containing the exercise; account setup is excluded. I counted five taps during my Hevy attempt. Estimated interactions for the other apps are not measured results.

## Comparison

| Criteria | Hevy (standard workout) | Fitbod | JEFIT |
| --- | --- | --- | --- |
| Interactions / outcome | 5 taps reported in the attempt; suitable replacement goal not reached | 1 swipe + 2 taps without filters; extra interactions for filtering | 2 documented taps to open Swap Exercise; remaining steps not verified |
| Exercise replacement | Yes | Yes | Yes; recommended alternatives available with Elite |
| Equipment information | Manual equipment and muscle filters; dumbbell filter tested | Replacement filters include own, same, different or no equipment | Exercise database includes equipment information; swap-specific filters not verified |
| Beginner support | Exercise illustrations and muscle labels; no strength filter visible in the tested replacement screen | Experience-based workout personalization | Exercise instructions and videos; swap-specific strength filter not verified |
| Session-only change | Replacement visible in active workout; persistence not tested | Replacement in the planned workout; persistence for this exact flow not verified | Persistence not verified |

## A. Hevy

### Hands-on walkthrough — 9 December 2026

The test began with Lat Pulldown (Cable) already in an active workout. I counted five taps during the attempt. The screenshots establish the sequence of visible screens, but do not independently establish the exact number of taps or whether all filter confirmation taps were counted.

| Screen | Action or result | Evidence |
| --- | --- | --- |
| Setup (excluded from tap count) | Add Lat Pulldown (Cable) | [Screenshot](img/hevy-setup.png) |
| 01 | Active workout with Lat Pulldown | [Screenshot](img/hevy-01.png) |
| 02 | Open exercise options | [Screenshot](img/hevy-02.png) |
| 03 | Open Replace Exercise; suggestions include biceps and abdominal exercises | [Screenshot](img/hevy-03.png) |
| 04 | Open equipment filter | [Screenshot](img/hevy-04.png) |
| 05 | Apply Dumbbell filter; suggestions still include shoulder and chest exercises | [Screenshot](img/hevy-05.png) |
| 06 | Arnold Press (Dumbbell) appears in the workout after replacement | [Screenshot](img/hevy-06.png) |

**Outcome:** The replacement interaction worked, but the intended back-exercise replacement goal was not reached. Arnold Press targets the shoulders rather than the lats. The muscle filter was still set to All Muscles in screen 05. Combining the Dumbbell and Lats filters was not tested in this attempt; a successful path and its tap count remain unverified.

### What works

- Exercises can be replaced inside an active workout (screens 02 and 06).
- The exercise library offers equipment and muscle filters; the selected Dumbbell filter is visibly indicated (screens 03–05).
- Exercise illustrations and muscle-group labels help identify what each movement targets (screens 03 and 05).

### What fails / friction in this attempt

- The replacement action is hidden in a three-dot menu rather than visible directly on the workout screen (screens 01–02).
- The initial suggested exercises do not automatically match the original exercise's muscle group; the equipment-only filter still suggests unrelated shoulder and chest exercises (screens 03 and 05).
- No dedicated strength-limitation filter is visible in the tested replacement screen, so beginners must judge exercise suitability themselves (screens 03 and 05).

Source for additional context: [Workout tracking](https://www.hevyapp.com/features/track-workouts/). Screenshots above are from my actual app walkthrough, not promotional reference images.

## B. Fitbod

### Documented flow

1. Swipe left on the planned exercise in the workout tab.
2. Tap Replace.
3. Optionally open the filter menu and choose an equipment category.
4. Select a replacement.

The unfiltered path is estimated at one swipe and two taps; applying an equipment filter adds interactions. The guide does not establish an exact count for the complete scenario.

### What works

- The exercise can be replaced without building a new workout.
- Replacement lists can be ranked and narrowed using equipment criteria.
- Recommendations can account for the user's experience and gym equipment preferences.

### Potential friction / limitations

- A swipe gesture can be less discoverable than a labeled button.
- Equipment matching does not by itself establish that an exercise is manageable for a specific beginner.
- The documented workflow is part of a broader workout-planning system, which may be unnecessary for a one-off substitution.

Sources: [Editing workouts](https://help.fitbod.me/hc/en-us/articles/360006335593-Editing-Workouts-in-Fitbod), [Recommendation criteria](https://help.fitbod.me/hc/en-us/articles/43489509474455-How-does-Fitbod-choose-which-exercises-to-give-me).

![Published Fitbod replacement interface](../01-idea/img/01-fitbod.png)

## C. JEFIT

### Documented flow

1. Open the three-dot menu on the exercise screen.
2. Select Swap Exercise.
3. Review the replacement options and choose an alternative (selection and confirmation screens still need verification).

Two taps are explicitly supported for reaching the swap action. The full tap count is unknown.

### What works

- Exercise substitution is integrated with the workout screen.
- The swap action has a clear text label once its menu is open.
- Exercise videos and instructions provide useful information about unfamiliar movements.

### Potential friction / limitations

- The action is hidden in the overflow menu.
- Recommended alternatives require Elite according to the official FAQ.
- The sources do not establish whether the swap screen combines immediately available equipment with a specific strength limitation.

Sources: [Exercise screen guide and screenshots](https://www.jefit.com/blog/upcoming-enhancements-revamped-workout-tab-and-improved-exercise-screens), [Official FAQ](https://www.jefit.com/support/faq).

![Published JEFIT swap menu](../01-idea/img/03-jefit.png)

## Review evidence

Public App Store comments identify possible usability concerns. The individual star ratings were not available in the retrieved text, so these excerpts are not yet verified as 1–2-star reviews.

| App | Short verbatim excerpt | Review source |
| --- | --- | --- |
| Fitbod | “once the work out is started you are not allowed to navigate the rest of the very limited app” | [App Store, Great alternative to expensive personal trainer, 9 Dec 2024](https://apps.apple.com/us/app/fitbod-workout-gym-planner/id1041517543?see-all=reviews) |
| JEFIT | “More and more pop up prompts are added each time” | [App Store, Core functionality is there but always disappointed, 26 Oct 2020](https://apps.apple.com/us/app/jefit-workout-plan-gym-tracker/id449810000?see-all=reviews) |

Older reviews may describe previous versions. Two verified 1–2-star excerpts per competitor remain to be collected: [Hevy](https://apps.apple.com/us/app/hevy-workout-tracker-gym-log/id1458862350?see-all=reviews), [Fitbod](https://apps.apple.com/us/app/fitbod-workout-gym-planner/id1041517543?see-all=reviews), [JEFIT](https://apps.apple.com/us/app/jefit-workout-plan-gym-tracker/id449810000?see-all=reviews).

## Patterns to reuse

- A clearly labeled replacement action.
- Equipment filters and recognizable exercise thumbnails.
- A distinction between a temporary change and a permanent change.
- Exercise details that are available before confirming a selection.

## Gaps to investigate

The competitors already support exercise replacement, and some personalize recommendations using experience level and equipment. A potential opportunity for SwapSet is a shorter, standalone workflow retaining the original muscle target while filtering by equipment that is available at this moment and explaining movement differences. None of the reviewed sources demonstrates that exact workflow, but this is not proof that competitors lack it. Interviews and direct testing are needed to determine whether the difference is meaningful.

## AI use
I used ChatGPT to research public product documentation, organize the comparison and draft the English analysis. I tested Hevy myself and captured the screenshots. Fitbod and JEFIT were reviewed through documentation rather than tested directly.

## Additional review evidence
See [public review notes](public-review-notes.md) for two public excerpts per competitor. Star ratings are not verified.
