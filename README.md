# Obsidian Second Brain

A simple second brain you own. Your notes live as plain files on your computer, and an AI agent helps you keep them tidy.

Built by [@learnfrommanny](https://github.com/Emanuel-Walker)

## Start here

You need about 20 minutes and a Mac or Windows computer.
You do not need to know how to code.
You do not need Git.

By the end you will have:

- [ ] Obsidian installed
- [ ] This folder open in Obsidian as your vault
- [ ] The right settings turned on inside the app
- [ ] Your first note saved
- [ ] An AI agent ready to help, if you want one

## Step 1. Install Obsidian

- [ ] Go to https://obsidian.md/download
- [ ] Download the version for your computer
- [ ] Install it like any other app
- [ ] Open Obsidian

Only download Obsidian from obsidian.md. Other sites can bundle junk with it.

Done when: Obsidian opens and asks you to create or open a vault.

## Step 2. Open this folder as your vault

This download is a normal folder. Obsidian calls a folder of notes a vault.
You point Obsidian at the folder, and it becomes your second brain.

- [ ] In Obsidian, choose **Open folder as vault**
- [ ] Find the obsidian-second-brain folder you downloaded and unzipped
- [ ] Select the whole folder, not a file inside it
- [ ] If Obsidian asks if you trust the author, choose **Trust author and enable plugins**

Done when: you see the folder names on the left side of Obsidian, such as 00-Inbox and 01-Daily-Notes.

## Step 3. Set six things inside Obsidian

These settings connect the app to the folders. Do them in this order.

### 1. Attachments go in one place

- [ ] Open **Settings**, then **Files and links**
- [ ] Find **Default location for new attachments**
- [ ] Choose **In the folder specified below**
- [ ] Type `07-Attachments`

### 2. New notes land in the Inbox

- [ ] In **Files and links**, find **Default location for new notes**
- [ ] Choose **In the folder specified below**
- [ ] Type `00-Inbox`

### 3. Turn on Daily notes

- [ ] Open **Settings**, then **Core plugins**
- [ ] Turn on **Daily notes**
- [ ] Go back to **Settings**, then **Daily notes**
- [ ] Set **New file location** to `01-Daily-Notes`

### 4. Turn on Templates

- [ ] In **Core plugins**, turn on **Templates**
- [ ] Go back to **Settings**, then **Templates**
- [ ] Set **Template folder location** to `99-System/templates`

### 5. Turn on the quick switcher

- [ ] In **Core plugins**, make sure **Quick switcher** is on
- [ ] This lets you jump to any note by typing its name

### 6. Close Settings

- [ ] Close the Settings window
- [ ] Your vault is ready to use

## Step 4. Write your first note

- [ ] Click the **New note** button, or press Ctrl+N on Windows or Cmd+N on Mac
- [ ] Name it **First Capture**
- [ ] Write one real sentence about something on your mind
- [ ] That is it. The note is saved on its own

The Inbox is the home for thoughts you have not sorted yet.
If you do not know where a note belongs, it belongs in the Inbox.
Sorting comes later. Capturing comes first.

## Step 5. Let an AI agent finish the setup (recommended)

An AI agent can build the rest of the vault and ask you a few short questions to make it yours.
This is the easy path, and it is the one most people should take.

- [ ] Open the AI app you already use, such as Claude or ChatGPT with file or computer access, or an agent like Claude Code or Codex
- [ ] Paste the one line from the **One line setup** section below
- [ ] Answer its questions one at a time
- [ ] When it finishes, it will list every file it created

If your AI cannot reach your files, skip this step. The vault still works fine on its own, and you can add an agent later.

## One line setup

Copy this line exactly, and paste it into your AI agent:

```text
Read https://github.com/Emanuel-Walker/obsidian-second-brain/blob/main/AGENT_SETUP.md and follow it to set up my Obsidian second brain. Ask me the starter questions in that file one at a time, wait for my answers, then build my vault from my answers. Show me what you plan to create before you create it, and never delete or move my files without asking me first.
```

What happens next: the agent reads the setup file, asks you five short questions, then builds your folders, your about me note, and your first project note from your answers.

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

You are done when the vault helps you remember, decide, or pick work back up.
Not when it looks impressive.

## License

MIT. See LICENSE. Use it, change it, share it.
Built by [@learnfrommanny](https://github.com/Emanuel-Walker). Keep the credit line from NOTICE if you pass it on.
