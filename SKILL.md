---
name: gemini-flow-media
description: Route image generation, video generation, and video understanding to Google Flow (flow.google), Gemini Web, or the local Gemini Desktop app, using a Google AI Pro/Ultra subscription instead of per-call API billing. Use when the user asks to generate or edit images, generate videos, or analyze/understand video content with Gemini or Flow.
---

# Gemini Flow Media

Route media tasks to the Google surface that fits best, spending the user's
Google AI Pro/Ultra subscription credits rather than API billing:

| Task | Route |
| --- | --- |
| Image generation / editing | Google Flow (flow.google) or Gemini Web |
| Video generation | Google Flow (flow.google) |
| Video understanding / analysis | Gemini Web or Gemini Desktop |

## Google Flow (flow.google)

- Drive Flow with the built-in browser subagent, operating the normal web UI.
- Generation consumes AI Pro/Ultra subscription credits, not API billing —
  no Gemini API key is needed.
- If login, 2FA, or a CAPTCHA appears, pause and wait for the user to
  complete it manually. Never bypass login, 2FA, or CAPTCHA, and never
  harvest cookies or call undocumented endpoints.
- Stage reference files (images/videos to edit or extend) in
  `browser_sandbox/uploads` before attaching them in the UI.
- After downloading a generated result, verify the file exists and is
  non-empty before reporting success.

## Gemini Web

- Use Gemini Web for image generation/editing and video understanding when
  Flow is unnecessary or unavailable.
- Same login rule: pause for the user on login/2FA/CAPTCHA; never bypass.

## Gemini Desktop (local, Windows)

- The desktop app is installed at
  `%LOCALAPPDATA%\Google\Gemini\Gemini.exe`.
- Launch it with the bundled script:

  ```powershell
  ./scripts/open-gemini-desktop.ps1 -Prompt "your prompt here"
  ```

  The script copies the prompt to the clipboard and starts the app, so the
  user can paste and send. Use `-CheckOnly` to probe installation without
  launching; it prints a JSON status object.
- If the executable is missing, the script errors and exits with code 1 —
  report that Gemini Desktop is not installed instead of guessing a path.

## Safety rules

- Never bypass login, 2FA, or CAPTCHA on any surface; pause and hand over
  to the user.
- Never extract cookies, tokens, or session data, and never call
  undocumented/private APIs.
- Avoid high-frequency bulk automation that could trigger account risk
  controls; batch requests and confirm before large runs.
- Verify every downloaded file exists and is non-empty before claiming
  the task is done.
