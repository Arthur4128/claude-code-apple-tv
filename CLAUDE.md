# claude-code-apple-tv

Lets people talk to **Claude Code** through an Apple TV. The device is the ears and the mouth. Claude Code, running on the person's computer, is the brain.

## 👋 For the Claude Code helping with the setup

Whoever opened this project is **probably not a programmer**. So:

- **Go one step at a time**, in the person's language and without jargon. Wait for each step to work before the next.
- **Run the safe commands yourself.** The person does the sign-ins, and runs `npm start` in their own terminal so it stays open.
- **Ask first** before you install software, change firewall or sleep settings, or change anything outside this folder.
- **Know the pitfalls** below before you start, so the person doesn't fall into them.
- **Follow the 7 steps in [`README.md`](README.md)**, in order. Start by asking which Apple TV model they have, which computer they use and which Claude plan they have.
- **Never** print the home token or read `server/.env`. Tell the person where to find it.
- **Be honest.** This is an early version. Don't say something works until the person has seen it work.

## Stack

- **Node.js 20.6+**, with no packages to install (`server/`).
- **Claude Code**, started once per question with `claude -p`.
- **tvOS app** in SwiftUI (`Sources/`). The Xcode project is generated from `project.yml` by XcodeGen.

## Architecture

```
You ──► Siri Remote ──► this app on Apple TV ──► your computer ──► Claude Code
```

1. The device sends the question to `POST /ask`, with the home token.
2. The server starts Claude Code with restricted permissions and passes the question to it.
3. If the answer takes more than 22 seconds, the device hears "I'm still working on that" and gets the answer with "continue".
4. Follow-up questions resume the same Claude Code session.

## Files

```
README.md                the 7 steps
TECHNICAL.md             permissions, privacy, API
Sources/, project.yml    the tvOS app
server/src/brain.js      starts Claude Code and sets what it may do
server/src/home.js       conversations, confirmations and spoken errors
server/src/actions.js    checks and runs the actions on the person's list
server/actions.example.json   sample actions
server/src/app.js        web server and token check
server/web/index.html    the page for asking from a browser
server/test/             automated tests
```

## Doing things, not only answering

This is the main reason to use the project: the device's own assistant does what it knows, and Claude Code does what it can't. It works through `server/actions.json`, described in `TECHNICAL.md`.

Once a normal question works on the device, offer to set it up:

1. Ask what the person wishes the device could do.
2. Find a program or address that does it on their computer, and test the command with them.
3. Write it in `server/actions.json`, with fixed `choices`. Keep the confirmation on unless it is harmless for any visitor.
4. The person restarts the server and tries it out loud.

Say clearly that the assistant never hands over by itself.

## Pitfalls

### 1. The desktop app's sign-in may not cover the `claude` command
The person has to run `claude` in a terminal and sign in there. Always check with `claude -p "Say hello"`.

### 2. The free Claude plan does not include Claude Code
Find out which plan the person has before installing anything.

### 3. "I can't find Claude Code"
The server starts a program called `claude`. Open a new terminal after installing. If it still fails, set `CLAUDE_PATH` in `server/.env` to the full path, usually `C:\Users\<name>\.local\bin\claude.exe` on Windows or `~/.local/bin/claude` written in full on Mac and Linux. On Windows it must be the `.exe`: the `claude.cmd` that npm installs will not start.

### 4. PowerShell can block `npm`
PowerShell can block `npm` with an error about running scripts. Use `npm.cmd run setup` and `npm.cmd start`.

### 5. `server/.env` is hidden on Macs
Use `open -e .env` inside `server`.

### 6. Works on the computer but not on the device?
Check, in this order: `HOST=0.0.0.0`, server restarted, same Wi-Fi (not a guest network), firewall, and the address, which can change unless it is reserved in the router.

### 7. A sleeping computer cannot answer
Turn off automatic sleep.

### 8. The app can only be installed from a Mac with Xcode
If the person has no Mac, say so before they start.

### 9. `ClaudeAtHome.xcodeproj` is not in the repository
Run `xcodegen` to create it, and again after changing `project.yml`.

### 10. The bundle identifier must be changed
The bundle identifier must be changed, or signing fails.

### 11. With a free Apple Account the app stops opening after about a week
Press Run in Xcode again.

### 12. Plain `http://` is allowed only for home addresses
Plain `http://` is allowed only for home addresses (10.x, 172.16–31.x and 192.168.x). Another address needs `https://`.

### 13. Dictation can be turned off
Dictation can be turned off on the Apple TV, under Settings > General > Dictation.

### 14. There is no app icon
There is no app icon, which the App Store and TestFlight require.

## Useful commands

```sh
cd server
npm run setup              # creates .env, never replaces it
npm start                  # starts the server
npm test                   # tests, without using Claude Code or its limits
claude -p "Say hello"      # is Claude Code installed and signed in?
curl http://127.0.0.1:8787/health   # is the server running?
```

## What the errors mean

| The device says | What to do |
|---|---|
| Nothing, or it cannot connect | See pitfall 6 |
| "not allowed to use the server" | The token on the device differs from `HOME_TOKEN` |
| "I can't find Claude Code" | See pitfall 3 |
| "Claude Code is signed out" | The person runs `claude` in a terminal and signs in |
| "I can't do that one" | The action or choice is not in `server/actions.json` |
| "I tried, but that didn't work" | Run the action's command in a terminal to see the error |
| "reached a usage limit" | Wait for the limit to reset |

## How to talk to it

Open the app, hold the Siri button on the question field and speak.

## A limit you cannot get around

Apps cannot listen through the Siri Remote. Dictation into a text field is the only way in.

## Rules

- Never commit `.env` or a token.
- Never open the server's port to the internet.
- Never add an action the person did not ask for, or one that deletes, buys, sends messages or unlocks doors. Never let an action run free text or a shell command built from speech.
- Leave `WORK_FOLDER` off unless the person asks for it. If they do, explain the risk in `TECHNICAL.md` first.
- Do not loosen the permissions in `server/src/brain.js`, and never turn on files and web together.
- Run `npm test` after every change in `server`. Errors must keep an `answer`, because the device has to say something.
- Never log questions or answers.
