# Build Revit MCP for Revit 2027 from source

For anyone who'd rather build the add-in than use the ready-built one. The result is the same add-in, built on your own PC.

## What's here

| Item | What |
|---|---|
| `source\mcp-servers-for-revit-main.zip` | The official source, unchanged: branch main, commit 86cf705 of 5 Apr 2026, from https://github.com/mcp-servers-for-revit/mcp-servers-for-revit |
| `patch\` | The five changed files (changes 1 to 5 in the kit's README) and `commandRegistry.json`, which switches every command on |
| `scripts\` | The installer signature check and the Claude connection script |
| `Build and install Revit MCP.bat` | Does the whole build and install |

## What you do

1. Close Revit.
2. Double-click **Build and install Revit MCP.bat**.
3. If the .NET 10 SDK is missing, it downloads the 10.0.404 installer from Microsoft (builds.dotnet.microsoft.com) into your Downloads folder, checks that it's signed by Microsoft, then runs it. When Windows asks for permission (publisher Microsoft Corporation), click **Yes**.
4. At the end it asks whether to add Revit to the Claude app. Press **Y**.
5. Quit Claude completely (File > Exit) and open it again, start Revit 2027 and click **Always Load**, then follow steps 7 and 8 of the kit's README.

## What the build file does

| Step | What |
|---|---|
| 1 | Installs the .NET 10 SDK 10.0.404 if it's missing, as above. |
| 2 | Checks Node.js. |
| 3 | Unpacks the source into `build\` and copies the five changed files from `patch\` over it. |
| 4 | Builds the add-in and its command set for Revit 2027 with `dotnet build`. |
| 5 | Builds the MCP server with npm, with `better-sqlite3` 12.11.1 (change 6). |
| 6 | Copies the add-in into `%AppData%\Autodesk\Revit\Addins\2027` and switches its commands on, unless you already have command settings there. |
| Last | With your Y, adds the `revit` entry to the Claude app's MCP servers, pointing at the server in `build\`. It keeps a backup of Claude's settings file and never shows its contents. |

Everything is logged in `build-log.txt` here. The Claude app starts the server from this folder's `build\`, so keep this folder where it is. Running the build file again rebuilds and updates the add-in.

If you used the ready-built installer before, this replaces its add-in, and Claude's `revit` entry then points at this build.
