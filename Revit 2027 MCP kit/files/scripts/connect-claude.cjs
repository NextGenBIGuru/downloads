// Revit MCP for Revit 2027 kit: adds or removes the Revit MCP server in the Claude app's settings, as "revit".
//   node connect-claude.cjs add <path to server\build\index.js> [log file]
//   node connect-claude.cjs remove [log file]
//   node connect-claude.cjs check [log file]   (exit 0 if the Claude app is found for this Windows user, 3 if not)
// It never prints the settings file's contents (they can hold other servers' passwords).
// Before its first change it keeps a backup next to the file: claude_desktop_config.json.bak-before-revit
'use strict';
const fs = require('fs');
const path = require('path');

let args = process.argv.slice(2);
let mode = 'add';
if (args[0] === 'add' || args[0] === 'remove' || args[0] === 'check') mode = args.shift();
const serverJs = mode === 'add' ? args[0] : null;
const logFile = mode === 'add' ? args[1] : args[0];

function say(line) {
  console.log('      ' + line);
  if (logFile) {
    try { fs.appendFileSync(logFile, line + '\r\n'); } catch (e) { /* logging is optional */ }
  }
}

if (mode === 'add' && (!serverJs || !fs.existsSync(serverJs))) {
  say('Revit MCP server not found: ' + serverJs);
  process.exit(2);
}

// Claude's settings folder depends on how and when Claude was installed, so every one found is used:
//   the desktop app since late 2026:   %LOCALAPPDATA%\Claude-Data\claude_<id>
//   the Microsoft Store (MSIX) install: %LOCALAPPDATA%\Packages\Claude_<id>\LocalCache\Roaming\Claude
//   the classic install:               %APPDATA%\Claude
const folders = [];
function addMatching(parent, pattern, sub) {
  try {
    for (const dir of fs.readdirSync(parent)) {
      if (pattern.test(dir)) {
        const p = sub ? path.join(parent, dir, sub) : path.join(parent, dir);
        if (fs.existsSync(p) && fs.statSync(p).isDirectory()) folders.push(p);
      }
    }
  } catch (e) { /* that parent folder does not exist */ }
}
const local = process.env.LOCALAPPDATA || '';
addMatching(path.join(local, 'Claude-Data'), /^claude_/i, null);
addMatching(path.join(local, 'Packages'), /^Claude_/i, path.join('LocalCache', 'Roaming', 'Claude'));
const classic = path.join(process.env.APPDATA || '', 'Claude');
if (fs.existsSync(classic)) folders.push(classic);

if (mode === 'check') {
  say(folders.length ? 'Claude app: found' : 'Claude app: not found for this Windows user');
  process.exit(folders.length ? 0 : 3);
}

if (!folders.length) {
  if (mode === 'remove') { say('No Claude settings file found, so there was nothing to remove.'); process.exit(0); }
  say('The Claude app was not found for this Windows user. Install Claude, open it once, then run this again.');
  process.exit(3);
}
let files = folders.map(f => path.join(f, 'claude_desktop_config.json'));
if (mode === 'remove') {
  files = files.filter(f => fs.existsSync(f));
  if (!files.length) { say('No Claude settings file found, so there was nothing to remove.'); process.exit(0); }
} else {
  // Add to every Claude folder found, starting a settings file where there is none yet: we can't tell which
  // folder the installed version of Claude reads, and the others are harmless.
  for (const f of files) {
    if (!fs.existsSync(f)) {
      fs.writeFileSync(f, '{}\n', 'utf8');
      say('Started a new Claude settings file: ' + f);
    }
  }
}

let changed = 0;
for (const cfg of files) {
  let raw = fs.readFileSync(cfg, 'utf8');
  if (raw.charCodeAt(0) === 0xFEFF) raw = raw.slice(1);
  let settings;
  try {
    settings = raw.trim() ? JSON.parse(raw) : {};
  } catch (e) {
    say('Skipped, not valid JSON (left unchanged): ' + cfg);
    continue;
  }
  if (!settings || typeof settings !== 'object' || Array.isArray(settings)) {
    say('Skipped, unexpected format (left unchanged): ' + cfg);
    continue;
  }
  if (!settings.mcpServers || typeof settings.mcpServers !== 'object') settings.mcpServers = {};
  const had = Object.prototype.hasOwnProperty.call(settings.mcpServers, 'revit');

  if (mode === 'remove') {
    const entry = had ? settings.mcpServers.revit : null;
    const ours = entry && Array.isArray(entry.args) && entry.args.some(a => /RevitMCP2027|mcp-servers-for-revit-main/i.test(String(a)));
    if (!ours) { say((had ? 'Left alone, the "revit" entry is not this kit\'s: ' : 'No "revit" entry in ') + cfg); continue; }
    delete settings.mcpServers.revit;
  } else {
    settings.mcpServers.revit = { command: process.execPath, args: [serverJs] };
  }

  const backup = cfg + '.bak-before-revit';
  if (!fs.existsSync(backup)) fs.copyFileSync(cfg, backup);
  fs.writeFileSync(cfg, JSON.stringify(settings, null, 2) + '\n', 'utf8');
  changed++;
  say((mode === 'remove' ? 'Removed' : had ? 'Updated' : 'Added') + ' "revit" in ' + cfg);
  say('MCP servers listed there now: ' + (Object.keys(settings.mcpServers).join(', ') || 'none'));
}
process.exit(changed || mode === 'remove' ? 0 : 4);
