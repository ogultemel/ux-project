# Wireframe plan

Figma page: 03 Wireframes. Frame size: 390 × 844. Start with grayscale blocks and text. Use a single main action per screen and keep navigation consistent.

| Frame | Content | Main action | Destination |
| --- | --- | --- | --- |
| 01 Home | SwapSet, short description, one main button | Find a replacement | 02 |
| 02 Select exercise | Search field, back exercise list, Lat Pulldown (Cable) | Select Lat Pulldown | 03 |
| 03 Available equipment | Original exercise, Dumbbells and Bench checkboxes, No unassisted pull-ups setting | Find alternatives | 04 |
| 04 Alternatives | Original exercise, equipment summary, example back exercise cards with match reasons | Open Single-arm Dumbbell Row | 05 |
| 05 Exercise details | Illustration placeholder, equipment, target muscles, difference from original movement | Use this exercise | 06 |
| 06 Swap confirmed | Success icon, original and replacement, For this workout only | Done | 01 |
| 07 No matches | No matching exercises, change equipment prompt | Edit equipment | 03 |
| 08 Error state | Could not load alternatives | Try again | 04 |

The wireframes show the original back-training example rather than every possible exercise. The working web application uses dynamic lists and a reusable details screen. Use a separate prototype path or variant to demonstrate no matches and error states. The prototype presents example alternatives rather than personalized exercise prescriptions. A dumbbell row is a horizontal pull, not an identical replacement for a lat pulldown.

## AI use
I used ChatGPT to draft the screen content and navigation plan.

## Figma wireframe overview
![Eight wireframes](img/wireframes-overview.png)
