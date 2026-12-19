# SKIBIDI Academy: The Confusing Campus Portal & Navigation Maze (Brainrot Edition)

A deliberately terrible campus portal built as a ragebait / worst-UI contest entry: swapped labels, decoy buttons, meme sounds, screen-flipping chaos, and a Dead by Daylight-style skill check on every main action, all in one HTML file.

## Run it

**Easiest (Windows):**

```powershell
powershell -ExecutionPolicy Bypass -File .\server.ps1
```

Then open <http://localhost:8080/>.

**Any OS:** run `python -m http.server 8080` in this folder and open <http://localhost:8080/>.

**GitHub Pages:** push the repo, then Settings > Pages > Deploy from branch > `main` / root.

> Open it through `localhost` or Pages, not by double-clicking the file. YouTube audio (click sound, meme clip) does not play from `file://`.

## Files

| File | Purpose |
| --- | --- |
| `index.html` | The whole site (inline CSS and JS, no dependencies) |
| `server.ps1` | Tiny PowerShell static server with HTTP Range support |
| `harry-potter.mp3` | Optional. Add your own file here for the background theme. If it is missing, a synthesized version plays instead |

## Intro skill check (page open)

When the site opens, a full-screen skill check covers the portal once: a circular gauge, a needle that keeps rotating, and a small glowing white success zone on the track, on a dark background with red and white glow.

- Press **SPACE** or click/tap anywhere when the needle is inside the white zone. **Esc** or **Skip** closes it.
- Each miss widens the zone and slows the needle, so it is always beatable.
- It shows once per page open. Tab changes and **Reset Portal** do not bring it back.
- Sound is synthesized (no files). **Sound: on/off** mutes it. Browsers keep audio locked until the first click or key press, so the very first warning sting is silent; everything after your first input has sound.
- While it is open the portal's click sound and theme music stay off. The theme starts on your first click after it closes, as before.
- Tune it in the `CFG` object at the top of the `scx-js` script near the end of `index.html` (zone size, needle speed, warning delay). Set `enabled:false` to remove it, or `oncePerSession:true` to show it only on the first open of a browser session.
- It is separate from the Hall Ticket skill check below, which works as before.

## How it works

- Tabs show the page you are **leaving**; Back goes forward, Home goes backward.
- Shiny glowing buttons are decoys. Plain underlined links are real.
- Every main action triggers a skill check (needle 500 to 840 deg/s, arc 20 to 10 deg). Click or press SPACE in the arc. Real actions widen the arc after repeated failures, so the Hall Ticket is always reachable.
- Reset Portal is always available in the header.
- Tune everything in the `CONFIG` object at the top of the script.

## Notes

Contest and entertainment project. All names, roll numbers, and timetables are fictional.

## Brainrot edition extras

- Neon goofy theme, scrolling meme ticker, emoji rain, cursor trail and an Aura counter
- Wandering Italian-brainrot characters you can click for aura
- Drawn cat memes (huh cat, crying cat, sus cat, sigma cat, scream cat, banana cat) that fly around the screen
- Skill check appears **once**: on your first Hall Ticket download. After you beat it, it never comes back (even after Reset Portal)
- Tabs go where they say, Back and Home work normally, and the Timetable and Notices tabs have real downloads (CSV and TXT)
- Fake Windows error popups: draggable, every button spawns more, the X dodges your mouse. Bottom-right buttons: **Close errors**, **Close cats** (each cat also has its own ✕) and **Chill mode**, which hides all the chaos for a clean demo
- Easter eggs: type skibidi, sigma, ohio or rizz in the search box

## Put it on GitHub Pages

1. Create a new repo on GitHub and upload everything inside this folder (so `index.html` is at the repo root).
2. Settings > Pages > Deploy from branch > `main` / root > Save.
3. Open the link GitHub gives you after a minute.

## Why this exists

This is an entry for a "worst UI" / ragebait design contest. The joke is that a normal job (download your exam Hall Ticket) is buried under swapped navigation, decoy buttons, ads, popups, a skill-check minigame and a rigged captcha. It is intentionally frustrating but always finishable.

**The goal:** reach the Hall Ticket tab and download it. Path: open the **Hall Ticket** tab > press **Download Hall Ticket** > beat the one-time skill check (the arc gets wider after every fail) > pick the 3 Monday tiles and tick "I'm not a robot" > Verify > Confirm > wait for the countdown > **Okay, load my Hall Ticket** > the file downloads and confetti drops.

> Heads up: after 2+ failed skill checks the portal roasts you with 18+ taunts (mild swearing). To keep it clean, delete the `ROAST18` list entries in `index.html` and use the default message.

> On phones (screen narrower than 700px) the portal starts in Chill mode so floating cats and popups never cover the buttons. Tap the Chill mode button to turn the chaos on.

## Skill check and Reset Portal

- The skill check shows on your first Hall Ticket download. Revisiting tabs or clicking the tab again does **not** bring it back.
- **Reset Portal** resets everything: the skill check returns, the "is this ragebait?" cat flashes full-screen and the cursor goes aggressively shaky for a couple of seconds.

## Ragebait cursor

The whole interface uses the red ragebait cursor (yellow when hovering clickable things). It shakes aggressively when you touch a decoy or ad, fail a skill check, press Reset Portal, and in random bursts every 20-30 seconds. Chill mode and touch screens turn the shaking off.
