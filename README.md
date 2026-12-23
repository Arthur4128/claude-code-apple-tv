# 🍿 claude-code-apple-tv — make your Apple TV smarter with Claude Code

> **Early version.** Nobody has confirmed it on a real Apple TV yet. See [what has been tested](#-what-has-been-tested).

Hold the Siri button, ask anything, and hear **Claude Code** answer through your TV. A small app listens and speaks. Claude Code, running on your computer, does the thinking.

```
You ──► Siri Remote ──► this app on Apple TV ──► your computer ──► Claude Code
```

---

## ✨ What makes it different

### Your Apple TV is the ears and the mouth. Claude Code is the brain.

| | Who | What it does |
|---|---|---|
| 👂 **Ears** | The Siri Remote and the app | Hear what you say |
| 🧠 **Brain** | **Claude Code** on your computer | Understands, thinks, searches and gets things done |
| 👄 **Mouth** | The app on your Apple TV | Speaks the answer |

Siri does what it knows. **Claude Code does what Siri can't.**

Open the app and ask for something Siri on Apple TV cannot do:

> **You:** "Check how much space is left on my computer."
> **Claude Code:** runs the check on your computer.
> **Apple TV:** "You have about 200 gigabytes left."

It can do anything you put on its **[list of actions](TECHNICAL.md#let-it-do-things)**: open an app, turn on a light through your smart home system, run a script. You decide what is on the list. Nothing else can run, and important actions need a spoken "yes".

**One limit:** Siri does not hand over by itself when it gets stuck, because Apple does not let other programs see what you asked Siri. You ask inside the app.

---

## 💡 Not a programmer? This is for you

You set this up **by talking to Claude Code**. You don't need to know how to program or remember any commands.

1. Install [Claude Code](https://code.claude.com/docs/en/setup).
2. [Download this project](https://github.com/Arthur4128/claude-code-apple-tv/archive/refs/heads/main.zip), unzip it and open the folder in Claude Code.
3. Ask, in these words:

   > *"Help me set up Claude Code on my Apple TV from scratch, step by step. Guide me and run the commands for me."*

Everything Claude Code needs to know is in [`CLAUDE.md`](CLAUDE.md), which it reads by itself. The steps below show you the way, and also work if you prefer to do it by hand. 🙂

---

## ✅ What you need

| What | Where | Cost |
|---|---|---|
| A **Claude Code** account | [claude.com](https://claude.com/pricing) | Paid plan or API credit (see below) |
| A **computer that stays on** (Windows, Mac or Linux) | — | — |
| **Node.js** 20.6 or later | [nodejs.org](https://nodejs.org) | Free |
| An **Apple TV** with tvOS 17 or later | — | — |
| A **Mac** with **Xcode**, to install the app | [Mac App Store](https://apps.apple.com/app/xcode/id497799835) | Free |
| An **Apple Account** | [account.apple.com](https://account.apple.com) | Free, but see [Costs](#-costs) |

---

## ⚠️ The one required cost: Claude Code

Claude Code [does not work with the free Claude plan](https://code.claude.com/docs/en/setup). You need a paid plan, such as Pro or Max, or a Console account with API credit. If you already use Claude Code, you have this.

> Without it, your Apple TV will say that Claude Code is signed out, even if everything else is right.

---

## 🚀 Step by step (7 steps)

> Remember: you can ask Claude Code to do these with you.

1. **Install Claude Code and sign in.** On the computer that will stay on:

   Windows (PowerShell):
   ```powershell
   irm https://claude.ai/install.ps1 | iex
   ```
   Mac or Linux:
   ```sh
   curl -fsSL https://claude.ai/install.sh | bash
   ```
   Open a **new** terminal, run `claude` and sign in through the browser. Then check that it answers:
   ```sh
   claude -p "Say hello"
   ```

2. **Get this project.** Install [Node.js](https://nodejs.org), then [download the project](https://github.com/Arthur4128/claude-code-apple-tv/archive/refs/heads/main.zip) and unzip it.

3. **Start the server.** This is the small program that connects your Apple TV to Claude Code. In a terminal inside the project's `server` folder:
   ```sh
   npm run setup
   npm start
   ```
   The first command creates `server/.env` with your **home token**, the password your device will use. Leave the window open: closing it stops the server.

4. **Ask the first question on the computer.** Open <http://127.0.0.1:8787>, enter the token from `server/.env` and ask something. Don't go on until you get an answer.

   To open that file, use a second terminal in the same folder and run `notepad .env` on Windows or `open -e .env` on a Mac.

5. **Let your home network reach it.**
   - In `server/.env`, change `HOST=127.0.0.1` to `HOST=0.0.0.0`. Press **Ctrl + C** in the server window and run `npm start` again.
   - If the computer asks about the firewall, allow **private** networks only.
   - Find the computer's address: `ipconfig` on Windows (the *IPv4* line), `ipconfig getifaddr en0` on a Mac, `hostname -I` on Linux. It looks like `192.168.1.20`.
   - On your phone, on the same Wi-Fi, open `http://192.168.1.20:8787` with your own address. You should see the same page.
   - Turn off automatic sleep on the computer.

6. **Put the app on the Apple TV.** On the Mac, in this folder (this uses [Homebrew](https://brew.sh)):

   ```sh
   brew install xcodegen
   xcodegen
   open ClaudeAtHome.xcodeproj
   ```

   In Xcode:
   - Select the **ClaudeAtHome** target, open **Signing & Capabilities** and choose your team.
   - Change the bundle identifier to something of your own.
   - Pair the Apple TV under **Window > Devices and Simulators**, select it at the top and press **Run**.
   - On the TV, enter the address from step 5 and your home token. Allow access to the local network if asked.

7. **Try it** 🎉 Highlight the question field, [hold the Siri button](https://support.apple.com/guide/tv/activate-siri-search-or-dictation-atvb16053d68/tvos), ask, and release. Press **Done** if the keyboard stays open.

> 🔒 **Never open port 8787 to the internet**, and never share your home token.

---

## 🗣️ Everyday use

- Open the app, hold the Siri button on the question field and speak. You can ask follow-ups.
- Say **"continue"** if it says it is still working on the answer.
- **New conversation** starts over. **Server settings** changes the address or token.

> You need to open the app first. Siri on Apple TV does not pass questions to Claude Code, and Apple does not let other apps listen through the remote. Dictation into a text field is allowed, so that is what this app uses.

It answers questions and searches the web from the start. Two more abilities are off until you turn them on: [doing things from your list](TECHNICAL.md#let-it-do-things) and [working on files in one folder](TECHNICAL.md#let-it-work-on-files). Ask Claude Code to help you set them up.

If it asks you to confirm an action, answer **"yes"** or **"no"**.

---

## 💰 Costs

- **Claude Code:** each question counts towards your plan's usage limits, or is billed if you use API credit.
- **This project:** free. It needs no server rental or cloud account.
- **Apple:** with a free Apple Account, the app must be installed again from Xcode about every week. A paid Apple Developer membership avoids that.

---

## 🧪 What has been tested

| Part | Result |
|---|---|
| Server | ✅ Automated tests, with a stand-in for Claude Code |
| Actions: running, confirming, refusing | ✅ Automated tests, with a stand-in for Claude Code |
| A real answer from Claude Code | ❌ Not tested yet |
| App compiles for the tvOS Simulator | ✅ Built on a Mac by GitHub |
| App on a real Apple TV | ❌ Not tested yet |

**You can help.** Does dictation reach the app on your Apple TV? Does it speak the answer? Please [open an issue](https://github.com/Arthur4128/claude-code-apple-tv/issues) with the model, software version and what happened. "It didn't work" is just as useful. Never include your home token.

---

## 🧠 Technical details and pitfalls (for Claude Code, not for you)

The exact commands, the architecture and the **setup pitfalls** are in [`CLAUDE.md`](CLAUDE.md). Claude Code reads it automatically, so you don't have to.

## 📚 Full technical reference

Permissions, privacy, file access, slow answers and the API are in [TECHNICAL.md](TECHNICAL.md).

## 🏠 Other devices

[HomePod](https://github.com/Arthur4128/claude-code-homepod) · [Samsung TV and fridge](https://github.com/Arthur4128/claude-code-samsung)

## ✍️ Credits

Made by [Arthur4128](https://github.com/Arthur4128) with Claude Code. The idea and the way this repository is organised were inspired by [alexa-claude](https://github.com/anagsoares/alexa-claude), by Ana G. Soares, which brings Claude to Alexa. The code here is new.

## License

MIT, see [LICENSE.md](LICENSE.md). This is an unofficial community project. It is not affiliated with or endorsed by Anthropic, Apple, Samsung or Amazon, and their names and trademarks belong to them.
