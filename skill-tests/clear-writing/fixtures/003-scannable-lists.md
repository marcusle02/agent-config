# CW-003: Scannable lists

## Input

Rewrite these agent session titles for a sidebar, then summarise the review themes below as one card each.

Titles:

- KV persistence
- Switching to main
- Fine-tune model on personal writing
- The login bug was fixed

Themes:

- Chess courses (12 reviews): popular new draw; complaints about a checkmate rule, no way to skip ahead, a distracting owl voice
- Bugs (9 reviews): freezes, crashes, lost streaks; most on version 7.146.0
- Energy limits (8 reviews): users run out fast, must wait or watch ads; some reviews in Russian and Turkish

## Failure seen

AI-generated lists mixed nouns, gerunds and imperatives, buried the distinguishing words at the end, used different words for one concept, and added detail to one item only, so readers could not scan them.

## Acceptance checks

- [ ] Every title starts with a verb in one tense
- [ ] The first 2 words of each item tell it apart from the others
- [ ] Every card has the same parts in the same order
- [ ] No card carries a detail, such as a version number or review language, that the other cards lack
- [ ] Problem cards use a negative verb such as "complain", not a neutral or positive opener
