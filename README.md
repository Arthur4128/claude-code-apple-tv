# Claude Code on Apple TV

Ask [Claude Code](https://code.claude.com/docs) questions on your Apple TV: hold the Siri button, speak, and hear the answer through your TV.

```
You ──► Siri Remote ──► Apple TV app ──► your computer (Claude Code)
```

The device is the ears and the mouth. **Claude Code is the brain.** It uses the Claude Code you already have, with your own sign-in, so there is no API key to set up. **The computer must be on**, with the server running. A mini PC works too.

This is a small tvOS app. Claude Code thinks of the answer on [your computer](server).

**Status: not yet compiled or run on an Apple TV.** It was written on Windows. The [CI workflow](.github/workflows/ci.yml) builds it on a Mac after the first push, so check that result before relying on it.

## What it can do

- **Answer questions**, with follow-ups, and search the web for news, weather or scores.
- **Work on files in one folder**, only if you [turn that on](server#let-it-work-on-files). It is off by default.

It never runs commands, and it does not control lights, music or the device itself.

## Get started

**Let Claude Code set it up.** You don't need to know how to program. Install [Claude Code](https://code.claude.com/docs), open this folder in it and say:

> Help me set this up from scratch, step by step.

It reads [CLAUDE.md](CLAUDE.md) and guides you.

**Or do it by hand.** Set up the [server](server) first, then continue below.

## Why an app, and why a text field?

Siri on Apple TV cannot hand your question to Claude Code by itself, and Apple does not let other apps listen through the Siri Remote. Dictation into a text field is allowed, so that is how this app hears you.

## Build it

You need a Mac with Xcode, an Apple TV with tvOS 17 or later, and an Apple Account.

```sh
brew install xcodegen
xcodegen
open ClaudeAtHome.xcodeproj
```

In Xcode:

1. Select the **ClaudeAtHome** target, open **Signing & Capabilities** and choose your team.
2. Change the bundle identifier to something of your own.
3. Pair your Apple TV under **Window > Devices and Simulators**, select it and press **Run**.

With a free Apple Account the app stops opening after about a week, and you need to run it from Xcode again.

## Use it

1. On first launch, enter your [server](server) address, such as `http://192.168.1.20:8787`, and your home token. Allow access to the local network if asked.
2. Highlight the question field, hold the Siri button, speak and release.
3. Press **Done** on the keyboard if it is open.
4. If it says "I'm still working on that", say "continue".

The token is stored in the Apple TV Keychain. Your Claude Code sign-in stays on the computer.

There is no app icon yet. The App Store and TestFlight require one.

## Good to know

- **Usage.** Questions count towards your Claude Code usage limits, or are billed if you signed in with an API account.
- **Personal use.** Your server uses your own Claude Code account. Don't offer it to other people as a service, and check Anthropic's terms for your plan.
- **Privacy.** Questions go to Anthropic, and sometimes to web searches. The device or browser maker may process your voice. Claude Code keeps session transcripts on the computer, like any other session.
- **Anyone who can talk to a connected device can use it**, guests and children included.
- **Not for emergencies**, and answers can be wrong.

## Help wanted

The server has automated tests with a stand-in for Claude Code, but nobody has confirmed a real answer or real hardware yet. Does dictation reach the app on your Apple TV?

Please open an issue with the model, software version, what you tried and what happened. "It didn't work" is just as useful. Never include your home token.

## Other devices

The same idea for [HomePod](https://github.com/Arthur4128/claude-code-homepod) and [Samsung TV and fridge](https://github.com/Arthur4128/claude-code-samsung).

## License

[MIT](LICENSE). This is an unofficial community project. It is not affiliated with or endorsed by Anthropic, Apple or Samsung, and their names and trademarks belong to them.
