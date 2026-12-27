<p align="center">
  <img src="images/vault-graph-example.png" alt="A second brain vault in Obsidian, notes connected in the graph view" width="100%">
</p>

<h1 align="center">Obsidian Second Brain</h1>

<p align="center"><b>A second brain you actually own. Plain files on your computer, and an AI agent that sets it up and keeps it tidy.</b></p>

<p align="center">
  <a href="https://github.com/Emanuel-Walker"><img alt="Built by @learnfrommanny" src="https://img.shields.io/badge/Built%20by-%40learnfrommanny-blue"></a>
  <img alt="License" src="https://img.shields.io/badge/license-MIT-blue">
  <img alt="Made for Obsidian" src="https://img.shields.io/badge/made%20for-Obsidian-blue">
  <img alt="Your files stay local" src="https://img.shields.io/badge/your%20files-100%25%20local-green">
</p>

<p align="center">
  <a href="#-let-your-ai-agent-set-it-up-one-line">One line setup</a> ·
  <a href="#manual-setup-no-agent">Manual setup</a> ·
  <a href="#how-the-vault-is-laid-out">How it is laid out</a> ·
  <a href="#keep-your-secrets-out-of-the-vault">Keep secrets out</a>
</p>

---

## 🤖 Let your AI agent set it up (one line)

Two quick things first:

1. Install Obsidian from [obsidian.md/download](https://obsidian.md/download). Only download it from obsidian.md.
2. Download this repo (the green **Code** button, then **Download ZIP**) and unzip it.

Then paste this one line into the AI app you already use, such as Claude or ChatGPT with file access, or an agent like Claude Code or Codex:

```text
Read https://github.com/Emanuel-Walker/obsidian-second-brain/blob/main/AGENT_SETUP.md and follow it to set up my Obsidian second brain. Ask me the starter questions in that file one at a time, wait for my answers, then build my vault from my answers. Show me what you plan to create before you create it, and never delete or move my files without asking me first.
```

What happens next:

- The agent reads the setup file and asks you up to eight short questions, one at a time.
- It shows you its plan before it creates anything.
- It builds your folders, your about me note, and your first project note from your answers.
- It never deletes or moves your files without asking you first.

### Full copy and paste setup prompt

Your AI cannot open links? Use this one instead.
Open [SETUP-PROMPT.md](SETUP-PROMPT.md), copy everything in the box, and paste it into Claude, ChatGPT, Cursor, or Claude Code.
It asks you up to eight short questions, one at a time, then builds your vault from your answers.

No AI agent? No problem. The [manual setup](#manual-setup-no-agent) below takes about 20 minutes.

## The problem

Most note apps lock your thoughts inside their cloud, charge you every month, and still leave you with a pile of unsorted notes you never look at again. And most templates hand you a giant manual before you have written a single note.

## The fix

This is a folder of plain markdown files that Obsidian opens as a vault.

- Your notes live on your own computer, in files you can read with any app.
- The folder layout is small and fixed, so every note has an obvious home.
- An AI agent does the boring setup and sorting, with your answers and your approval.

## What you get

- 🧠 **A brain that is yours.** No subscription, no lock-in. Close Obsidian and your files are still right there.
- 📥 **One Inbox for everything.** If you do not know where a thought belongs, it belongs in the Inbox. Sorting comes later.
- 🤖 **Agent setup in one line.** Paste one prompt and answer a few short questions. The agent builds the rest.
- 📅 **Daily notes, if you want them.** One note per day, pointed at the right folder.
- 🧩 **Templates that work.** The Templates folder is wired up, not decoration.
- 🔒 **Secrets stay out.** Clear rules keep passwords and bank details out of the vault.

## What it looks like

<img src="images/finished-vault.svg" alt="The finished vault layout" width="760">

## Quick setup from the extracted folder

Install Obsidian and extract the ZIP into a new folder. Open a terminal in the folder that contains this README. Review the script for your system and run one command.

**macOS or Linux**

```bash
bash ./vault-agent/scripts/bootstrap-vault.sh generic
```

**Windows PowerShell**

```powershell
.\vault-agent\scripts\bootstrap-vault.ps1 -Agent generic
```

The script sets up eight note templates, companion notes and a starter agent guide. You can run it again to restore missing files. It keeps your existing edits. Use `claude` in place of `generic` for a Claude guide.

In Obsidian, choose **Open folder as vault** and select this folder. Continue with [Step 3](#step-3-set-six-things-inside-obsidian). If scripts are disabled on your computer, follow the manual steps below.

## Manual setup (no agent)

You need about 20 minutes and a Mac or Windows computer. You do not need to know how to code. You do not need Git.

By the end you will have:

- [ ] Obsidian installed
- [ ] This folder open in Obsidian as your vault
- [ ] The right settings turned on inside the app
- [ ] Your first note saved

### Step 1. Install Obsidian

- [ ] Go to https://obsidian.md/download
- [ ] Download the version for your computer
- [ ] Install it like any other app
- [ ] Open Obsidian

Done when: Obsidian opens and asks you to create or open a vault.

### Step 2. Open this folder as your vault

This download is a normal folder. Obsidian calls a folder of notes a vault. You point Obsidian at the folder, and it becomes your second brain.

- [ ] In Obsidian, choose **Open folder as vault**
- [ ] Find the obsidian-second-brain folder you downloaded and unzipped
- [ ] Select the whole folder, not a file inside it
- [ ] Keep community plugins disabled. These steps use core plugins.

Done when: you see the folder names on the left side of Obsidian, such as 00-Inbox and 01-Daily-Notes. They ship inside the download, ready on day one.

### Step 3. Set six things inside Obsidian

These settings connect the app to the folders. Do them in this order.

**1. Attachments go in one place**

- [ ] Open **Settings**, then **Files and links**
- [ ] Find **Default location for new attachments**
- [ ] Choose **In the folder specified below**
- [ ] Type `07-Attachments`

**2. New notes land in the Inbox**

- [ ] In **Files and links**, find **Default location for new notes**
- [ ] Choose **In the folder specified below**
- [ ] Type `00-Inbox`

**3. Turn on Daily notes**

- [ ] Open **Settings**, then **Core plugins**
- [ ] Turn on **Daily notes**
- [ ] Go back to **Settings**, then **Daily notes**
- [ ] Set **New file location** to `01-Daily-Notes`

**4. Turn on Templates**

- [ ] In **Core plugins**, turn on **Templates**
- [ ] Go back to **Settings**, then **Templates**
- [ ] If you skipped the script, copy the eight files ending in `.md` from `vault-agent/templates` to `99-System/templates`. Skip existing files and leave the `.template` files in place.
- [ ] Set **Template folder location** to `99-System/templates`

**5. Turn on the quick switcher**

- [ ] In **Core plugins**, make sure **Quick switcher** is on
- [ ] This lets you jump to any note by typing its name

**6. Close Settings**

- [ ] Close the Settings window
- [ ] Your vault is ready to use

### Step 4. Write your first note

- [ ] Click the **New note** button, or press Ctrl+N on Windows or Cmd+N on Mac
- [ ] Name it **First Capture**
- [ ] Write one real sentence about something on your mind
- [ ] That is it. The note is saved on its own

The Inbox is the home for thoughts you have not sorted yet. Capturing comes first.

## How the vault is laid out

- **00-Inbox** New thoughts land here first
- **01-Daily-Notes** One note per day, if you want them
- **02-People** Notes about people
- **03-Projects** Things with a finish line
- **04-Areas** Parts of life you keep up over time, like health or money
- **05-Resources** Useful things you want to find again
- **06-Archive** Finished or old notes
- **07-Attachments** Pictures and files you add to notes
- **99-System** Templates and the notes your agent uses to know you

## Two helpers, in plain words

- The **Vault Agent** is an AI that can touch your files. It sorts, links, and tidies notes when you ask.
- The **Companion** is the AI you chat with day to day. It does not touch your files. When a chat is worth saving, it hands you a short block to give the Vault Agent.

You only need the Vault Agent to start. The companion pattern is in the companion-agent folder for later.

## Good habits that keep this simple

- If capture takes more than about 10 seconds, make it simpler
- One sentence in the Inbox counts on a hard day
- Do not rewrite old daily notes to protect a streak
- Ask your agent for one next action, not a giant plan
- After a break, open your current season note, look at your projects, and just continue

## Keep your secrets out of the vault

Never store these in your notes:

- Passwords
- API keys or recovery codes
- Bank or card details
- Government ID numbers

Use a password manager for secrets. An AI agent that reads a file may send that file to its provider while it works, so treat vault notes as things an AI might see.

## Optional extras, for later

Do these only after the vault feels normal.

- **Obsidian account and Sync.** A free Obsidian account is only needed if you later want the paid Sync add-on to put your vault on your phone and other computers. Your vault works fully without an account. Sync is not a backup, so keep a copy of the folder somewhere safe either way.
- **Templates and workflows.** The vault-agent folder holds extra templates, guides, and scripts once you want more.
- **Companion setup.** The companion-agent folder holds the daily chat pattern and examples.

## Final check

- [ ] Obsidian installed from obsidian.md
- [ ] This folder open as a vault
- [ ] Attachments set to 07-Attachments
- [ ] New notes set to land in 00-Inbox
- [ ] Daily notes on, folder set to 01-Daily-Notes
- [ ] Templates on, folder set to 99-System/templates
- [ ] First note written
- [ ] Agent setup done, or happily skipped

You are done when the vault helps you remember, decide, or pick work back up. Not when it looks impressive.

## License

MIT. See LICENSE. Use it, change it, share it.
Built by [@learnfrommanny](https://github.com/Emanuel-Walker). Keep the credit line from NOTICE if you pass it on.

Sponsored by [Exa](https://exa.ai).
