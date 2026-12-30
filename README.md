# gemini-flow-media

An Antigravity skill that routes image generation, video generation, and
video understanding to Google Flow, Gemini Web, or the local Gemini Desktop
app — spending your Google AI Pro/Ultra subscription credits instead of
per-call API billing. No Gemini API key required.

## What it does

- **Image generation / editing** via Google Flow (flow.google) or Gemini Web
- **Video generation** via Google Flow, driven through the built-in browser
  subagent using the normal web UI
- **Video understanding / analysis** via Gemini Web or Gemini Desktop
- **Gemini Desktop launcher** (`scripts/open-gemini-desktop.ps1`): copies
  your prompt to the clipboard and starts the local app
  (`%LOCALAPPDATA%\Google\Gemini\Gemini.exe`), with a `-CheckOnly` mode that
  reports installation status as JSON
- Verifies downloaded results exist and are non-empty before reporting
  success

## Routing

| Task | Route |
| --- | --- |
| Image generation / editing | Google Flow or Gemini Web |
| Video generation | Google Flow |
| Video understanding | Gemini Web or Gemini Desktop |

Reference files are staged in `browser_sandbox/uploads` before being
attached in the Flow UI.

## Install

Copy this folder into your Antigravity skills directory:

```powershell
Copy-Item -Recurse .\gemini-flow-media "$env:USERPROFILE\.antigravity\skills\gemini-flow-media"
```

Then invoke the `gemini-flow-media` skill from Antigravity when you want to
generate or analyze media.

## Requirements

- Google AI Pro or Ultra subscription (Flow/Gemini credits)
- Windows (for the Gemini Desktop launcher script)
- Antigravity with browser subagent support (for Flow automation)
- Gemini Desktop app installed (optional, only for the desktop route)

## Safety

- Login, 2FA, and CAPTCHA are never bypassed: the skill pauses and waits
  for you to complete them manually.
- No cookie/token harvesting and no undocumented API calls — everything
  goes through the normal web/desktop UI.
- Avoid high-frequency bulk automation that could trigger account risk
  controls.

## License

MIT
