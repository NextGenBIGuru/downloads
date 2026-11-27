# AI Quantity Takeoff Test with Claude

Three drawing sets of the same small two-storey clinic, each harder than the last, with the true quantities for each and a Power BI scorecard that marks any AI takeoff against them. Test Claude, another AI tool or your own prompt on the same drawings the video used.

**[Download everything as one zip](https://github.com/NextGenBIGuru/downloads/raw/main/zips/AI%20Quantity%20Takeoff%20Test%20with%20Claude.zip)**

All drawings and data here are made up for teaching. "Harbour Day Clinic" is not a real project, and there is no client or company data.

## What's inside

| Item | What it is |
|---|---|
| `Round 1 - clean PDF/` | 3 sheets as a digital (vector) PDF: ground and first floor plans, door and window types. 42 quantities: 16 door and window counts, 26 room areas |
| `Round 2 - scanned tender set/` | 6 sheets, Revision C, as a scan (images only): door types only in the schedule, window types only on the elevations, a revised plan against older elevations, a WC core "as ground floor". 47 quantities |
| `Round 3 - old project/` | Round 2 made worse: a yellowed colour scan with one sheet upside down, furniture, unnumbered internal doors, rooms with no dimensions, and the client's handwritten red-lines. 47 quantities |
| `scorecard/Takeoff Scorecard.pbip` | The Power BI scorecard from the video. Open it in Power BI Desktop |
| `prompt-pack.md` | The prompts from the video, in the order used |

Each round folder has three folders:

- `drawings/`: the drawing set the AI reads (one PDF).
- `answer-key/`: the true quantities. `answer_key.csv` is what the scorecard reads; `answer_key.json` adds every room's exact area and the scoring rules. **Never give your AI tool this folder.**
- `takeoffs/`: Claude's two takeoffs from the video, `takeoff_v1.csv` (prompt 1) and `takeoff_v2.csv` (prompt 2). Both scored 100% in every round.

## How the scorecard marks a takeoff

- A door or window count is right only if it's exact. A type the takeoff leaves out counts as 0.
- A room area is right if it's within 2% of the true net internal area. A room the takeoff leaves out is "Missing".
- Every CSV in `takeoffs` whose name starts with `takeoff` is one run, named after the last underscore: `takeoff_v1.csv` is run "v1", `takeoff_mytool.csv` is run "mytool". Pick the run in the "Takeoff run" filter at the top right.

A takeoff needs the same columns as the answer key: Category (Door, Window or Room), Floor (Ground or First), Item (the type mark like D1 or W2, or the room number like G.05), Unit (No. or m2), Quantity and Note. Prompt 1 in the prompt pack asks for exactly that.

## Before you open it

1. Unzip into `C:\NextGenBIGuru\`, so the rounds sit in `C:\NextGenBIGuru\AI Quantity Takeoff Test with Claude\`.
2. Open `scorecard\Takeoff Scorecard.pbip` in Power BI Desktop and click Refresh. It shows round 1.
3. To score another round, or a folder somewhere else: Transform data, then Manage parameters, and set **DataFolder** to that round's folder, for example `C:\NextGenBIGuru\AI Quantity Takeoff Test with Claude\Round 3 - old project` (no backslash at the end). Then Close & Apply, and Refresh.

## Test your own AI takeoff

1. Give your AI tool one round's `drawings` and `takeoffs` folders, and nothing else.
2. Paste prompt 1 from the prompt pack, with your round folder in it, and ask for a new file name such as `takeoff_mytool.csv`.
3. In Power BI, Refresh and pick your run. The table lists the wrong items first; the bar chart compares every run in the folder.

A perfect score here doesn't make a tool ready for real tender sets: these are three synthetic sets of one small building, made so that everything needed is on the sheets. Real projects have hundreds of sheets, and nobody hands you an answer key.

Free to use for learning and in your own work. Please don't re-upload or sell these files.
