# Prompt pack: AI Quantity Takeoff Test with Claude

These are the prompts from the video, in the order they appear on screen. Every round used Claude Desktop (Claude Fable 5.2, effort Medium) in a new chat that could see only two folders: `drawings` and `takeoffs`.

**Before you start**
- Pick a round folder (see README.md). Give your AI tool access to that round's `drawings` and `takeoffs` folders only. **Never the `answer-key` folder**: the test only means something if the AI can't see the answers.
- In the prompts below, replace `<round folder>` with the full path of the round you're testing, for example `C:\NextGenBIGuru\AI Quantity Takeoff Test with Claude\Round 2 - scanned tender set`. In the video it was `C:\NextGenBIGuru\AI Takeoff Test`.
- The `takeoffs` folders already hold Claude's takeoffs from the video (`takeoff_v1.csv` and `takeoff_v2.csv`). Move them somewhere else first if you want an empty folder, or ask your tool for a new file name, such as `takeoff_mytool.csv`.

| # | Used in | Prompt |
|---|---|---|
| 1 | Rounds 1, 2 and 3 (the plain request) | In `<round folder>\drawings` there's the drawing set for a small two-storey clinic. Do a quantity takeoff: count the doors and windows of each type on each floor, and work out the net area of every room. Save it as takeoff_v1.csv in `<round folder>\takeoffs` with these columns: Category (Door, Window or Room), Floor (Ground or First), Item (the type mark like D1 or W2, or the room number like G.05), Unit (No. or m2), Quantity, Note. One row per type per floor, and one row per room. |
| 2a | Rounds 1 and 2 (the estimator's checklist) | Now do it again, the way an estimator would. Read all three sheets first, including the general notes and the notes on the schedule. Count every door and window symbol on the plans, not just the tags, and check what any TYP. note covers. Check whether a door type is one leaf or a set of two. Split any room that isn't a rectangle into rectangles. Show your working for each room area, then save it as takeoff_v2.csv in the same folder and format. |
| 2b | Round 3 (the checklist for an old, marked-up set) | Now do it again, the way an estimator would. Read every sheet first, the right way up: the drawing register, the general notes, the revision notes and clouds, any hand mark-ups, and the schedules. Use the current revision and include the mark-ups the notes tell you to. Count every door and window symbol on the plans, and take each type from the schedule or the elevations. Where a room has no dimensions, work them out from the other dimensions or scale them from the scale bar. Follow the notes on what net area excludes, and split any room that isn't a rectangle. Show your working for each room area, then save it as takeoff_v2.csv in the same folder and format. |
| 3 | Not needed in the video (an extra) | The scorecard says these items are still wrong. Without guessing new numbers, explain what you think you misread on the drawings for each one: [paste the wrong rows from the scorecard table] |

Prompt 2a says "all three sheets" because it was written for round 1. Round 2 has six sheets: in the video, Claude noticed and read all six. Use 2b for round 2 if you prefer.

Prompt 3 is for when a takeoff still has wrong items: in the scorecard table, right-click the wrong rows, Copy, Copy selection, and paste them under the prompt. It asks the AI to explain its misreading without guessing new numbers, which tells you more than a second guess would.

Your AI's answers will not match the video word for word. Treat any AI takeoff like a junior estimator's first pass: check it before it goes anywhere near a price.
