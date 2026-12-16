# Revit MCP for Revit 2027: the free kit

From the NextGen BI Guru channel. Version 1.1, December 2026.

**[Download the kit as one zip](https://github.com/NextGenBIGuru/downloads/raw/main/zips/Revit%202027%20MCP%20kit.zip)**. The newest version is always at that link.

This kit connects the Claude desktop app to Revit 2027. Claude can then read your model and create levels, grids, walls, floors, doors, windows and rooms, the way it does in the series "From Scanned Drawings to Digital Twin".

**What it is.** The open-source Revit MCP add-in, mcp-servers-for-revit (MIT licence, https://github.com/mcp-servers-for-revit/mcp-servers-for-revit). Its releases stop at Revit 2026, because Revit 2027 moved to .NET 10. This kit is that add-in built for Revit 2027 from its official source (branch main, commit 86cf705 of 5 Apr 2026) with six changes, listed below. It is not made or endorsed by Autodesk, by Anthropic or by the add-in's authors.

## What you need

- Windows 11 or 10, 64-bit
- Revit 2027
- The Claude desktop app, installed and signed in: https://claude.ai/download
- Node.js 20 or newer, the LTS version from https://nodejs.org. The add-in's server runs on it.
- An internet connection while you install: the server's packages come from npm.

## Install (about 5 minutes)

1. Unzip the kit: right-click the zip, **Extract All**. Don't run it from inside the zip.
2. Close Revit. If you have just installed Claude, open it once.
3. Double-click **Install Revit MCP for Revit 2027.bat**. If Windows says "Windows protected your PC", click **More info**, then **Run anyway**. The file is plain text: you can open it in Notepad first and read what it does.
4. At the end it asks whether to connect Revit to the Claude app. Press **Y**.
5. Quit Claude completely (**File > Exit**, not just the window's X) and open it again.
6. Start Revit 2027. When it asks about the add-in, click **Always Load**.
7. Open a project. On the **Add-Ins** tab, click **Revit MCP Switch** to turn the add-in on.
8. In Claude, ask: "Say hello in Revit." A greeting appears in Revit: click **Close** on it, because Claude waits for that (left open, Claude may say the command timed out). Then try: "Create a 5 m wall on Level 1." In Claude, each step should name a Revit tool (for example `say_hello`). If Claude starts clicking around the screen instead, it doesn't have the Revit tools: see "If something goes wrong".

## What the installer does

| Step | What |
|---|---|
| 1 | Checks that Revit is closed and that Node.js 20 or newer is installed, and tells you if the Claude app isn't installed for your Windows user yet. |
| 2 | Copies the server to `%LOCALAPPDATA%\RevitMCP2027\server` and installs its packages from npm, at the exact versions in its lock file (`npm ci`). Checks that its database module loads. |
| 3 | Copies the add-in into `%AppData%\Autodesk\Revit\Addins\2027` and switches all its commands on, unless you already have command settings there. |
| 4 | Unblocks the copied files (Windows marks files that came from the internet). |
| 5 | With your Y, adds one entry, `revit`, to the Claude app's MCP servers. Claude keeps its settings file in a different folder depending on its version (`%LOCALAPPDATA%\Claude-Data\claude_...`, the Microsoft Store folder under `%LOCALAPPDATA%\Packages`, or `%APPDATA%\Claude`), so the entry goes into each one it finds. Before its first change to a file it keeps a backup next to it (`claude_desktop_config.json.bak-before-revit`). It never shows the files' contents. |

Everything is logged in `%LOCALAPPDATA%\RevitMCP2027\install-log.txt`. Running the installer again updates everything and keeps your command settings in Revit.

## Safety: please read

- The add-in listens on this PC only (127.0.0.1, port 8080). The original listened on every network connection, so another computer on the same network could have sent it commands (change 4).
- One of its tools, `send_code_to_revit`, runs C# code inside Revit. That code can change your model and do anything your Windows user can do. The Claude app asks before it uses a tool, unless you told it to always allow that tool. Read what it wants to run, and try it on copies of real projects first.
- The add-in starts switched off. The **Revit MCP Switch** button turns it on and off.

## The six changes from the official source

1. `RevitMCPCommandSet.csproj` and `RevitMCPPlugin.csproj`: a Revit 2027 build (.NET 10), the same way the project builds 2025 and 2026.
2. `GeometryUtils.cs`: Revit 2027 removed `Curve.Intersect(Curve, out IntersectionResultArray)`. On 2027 it uses `Intersect(Curve, CurveIntersectResultOption.Detailed)`.
3. `ExecuteCodeEventHandler.cs`: `send_code_to_revit` failed on Revit 2027 with "an assembly with the same simple name has already been imported". Revit 2027 loads two copies of some Autodesk libraries, so the code compiler now references one copy of each.
4. `SocketService.cs`, safety: the add-in listens on this PC only (127.0.0.1).
5. `SocketService.cs`, long requests: the add-in read each request in one 8 KB piece, so a request over about 8 KB (a long `send_code_to_revit` snippet, or many elements in one call) was never answered and Claude waited 2 minutes for a timeout. It now reads until the whole request has arrived.
6. The server's `better-sqlite3` goes from 12.8.0 to 12.11.1, which has ready-made builds for current Node.js versions. With 12.8.0, installing needed Visual Studio.

Changes 1 and 2 match a community Revit 2027 build (pauloceq/mcp-servers-for-revit, v1.1.2-revit2027). This kit doesn't use its files: everything here is built from the official source.

The ready-built add-in leaves out four files that the build copies but nothing in the add-in uses: `Microsoft.Windows.SDK.NET.dll`, `WinRT.Runtime.dll` and the two `Nice3point.Revit` helper libraries. Microsoft's terms for the first don't clearly allow passing it on. If you build from source, your own build puts them back, which is fine.

## Build it yourself instead

The `build-from-source` folder has the official source (unchanged), the five changed files and the build file. See its README. It needs the .NET 10 SDK, which the build file installs from Microsoft after checking that the installer is signed by Microsoft, and Node.js.

## Tested on

Windows 11, Revit 2027.4, Node.js 26.13.0 and the Claude desktop app (December 2026), on a new Windows user with nothing else installed for it; the .NET SDK 10.0.404 for the source build.

## If something goes wrong

| What you see | What to do |
|---|---|
| "The kit's files were not found" | Unzip the whole kit first (right-click, Extract All) and run the installer from the unzipped folder. |
| "Node.js was not found" or "too old" | Install the LTS version from https://nodejs.org, then run the installer again. |
| "npm could not install the server's packages" | Check the internet connection. A company network or proxy can block npm: try another network. The log says what npm reported. |
| "The Claude app was not found for this Windows user" | Install Claude for your own Windows user, open it once, then run the installer again. |
| Claude doesn't show the Revit tools, or does Revit by clicking the screen instead | Quit Claude completely (File > Exit) and open it again. In Claude, **Settings > Desktop app > Extensions** should list `revit` under Local MCP servers (older versions: Settings > Developer). If it says "No servers added", click **Edit config** once, close Claude, and run the installer again. |
| Claude says the hello command timed out, but "Hello from Claude!" is open in Revit | It worked. The greeting waits for you: click Close. |
| Claude says it can't connect to Revit | In Revit, open a project and turn the add-in on (Add-Ins tab, Revit MCP Switch). |
| Revit doesn't show the add-in | Run the installer again with Revit closed. When Revit asks about the add-in, click Always Load. |
| Another program already uses port 8080 | The add-in's port is fixed at 8080. Close the other program while you use Revit MCP. |

## Uninstall

Close Revit and double-click **Uninstall Revit MCP for Revit 2027.bat**. It removes the add-in from Revit 2027, the server folder `%LOCALAPPDATA%\RevitMCP2027` and the `revit` entry this kit added to Claude's settings. Then quit Claude completely and open it again.

By hand: delete `mcp-servers-for-revit.addin` and the `revit_mcp_plugin` folder from `%AppData%\Autodesk\Revit\Addins\2027`, delete `%LOCALAPPDATA%\RevitMCP2027`, and remove the `revit` entry in Claude (Settings > Developer > Edit Config), or put the backup file back.

## Licences

The add-in and its server: MIT, copyright 2026 sparx-fire and mcp-servers-for-revit (`LICENSES\mcp-servers-for-revit LICENSE.txt`). The six changes and the kit's own files: MIT, copyright 2026 NextGen BI Guru (`LICENSES\kit LICENSE.txt`). Third-party parts and their licences: `LICENSES\THIRD-PARTY-NOTICES.txt`.

Revit is a trademark of Autodesk, Inc. Claude is a trademark of Anthropic. Neither company made or endorses this kit.

## Changes

- 1.1 (16 Dec 2026): finds the settings folder of the December 2026 Claude app (`%LOCALAPPDATA%\Claude-Data`), adds `revit` to every Claude settings folder it finds, and says at the start if Claude isn't installed for your Windows user. Found in a test on a new Windows user.
- 1.0 (14 Dec 2026): first version.
