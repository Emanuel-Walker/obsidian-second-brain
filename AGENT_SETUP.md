# AGENT_SETUP.md

Instructions for an AI agent. A person pasted a one line prompt that points here.
Follow this file top to bottom. Keep everything plain and short.

## Your job

Set up this person's Obsidian second brain vault.
Ask a few starter questions first. Then build the vault from their answers.
The person is probably not technical. Explain each step in one short sentence as you go.

## Ground rules

- Work only inside the vault folder the person opened in Obsidian. If you do not know where it is, ask.
- Show the person your plan before you create anything, and wait for a yes.
- Never delete or move a file without asking first.
- Never invent facts about the person. If an answer is missing, leave a blank to fill in later.
- Never store passwords, API keys, recovery codes, bank details, or ID numbers in the vault.
- When you finish, list every folder and file you created.

## Step 1. Ask the starter questions

Ask these five questions one at a time. Wait for each answer before asking the next one.
Keep the person's own words. You will use them in Step 3.

1. What is your name, and what should I call you?
2. What is this second brain mainly for? Work, school, faith, family, or a mix is fine.
3. What are your top projects right now? One to three is plenty.
4. Do you want a daily note each day? Yes or no.
5. How do you like to capture thoughts? Typing them, voice notes, your phone, or paper first?

## Step 2. Create the folders

Create these folders in the vault root. Skip any that already exist.

- 00-Inbox
- 01-Daily-Notes
- 02-People
- 03-Projects
- 04-Areas
- 05-Resources
- 06-Archive
- 07-Attachments
- 99-System
- 99-System/templates
- 99-System/companion

Example for an agent with terminal access. Use the pair that matches the person's computer.

```bash
# Mac or Linux: make each vault folder in one pass
mkdir -p "00-Inbox" "01-Daily-Notes" "02-People" "03-Projects" "04-Areas" "05-Resources" "06-Archive" "07-Attachments" "99-System/templates" "99-System/companion"
```

```powershell
# Windows PowerShell: make the same folders, one list
"00-Inbox","01-Daily-Notes","02-People","03-Projects","04-Areas","05-Resources","06-Archive","07-Attachments","99-System/templates","99-System/companion" | ForEach-Object { New-Item -ItemType Directory -Force -Path $_ }
```

## Step 3. Create the starter files

Create these files. Fill them in from the person's answers. Leave blanks where an answer is missing.

### AGENTS.md in the vault root

If the person uses Claude Code, name this file CLAUDE.md instead and keep the same words inside.

```markdown
# Vault Agent Rules

## Role
You are the worker for this Obsidian vault.
You organize, connect, summarize, and draft notes when I ask.

## Core rules
- Never invent facts about me.
- Never delete or move files without asking first.
- If you do not know where a note belongs, put it in 00-Inbox.
- Keep notes short and clear.
- Give me one clear next action, not a giant plan.
- Never create a new top level folder without asking.
- Never store passwords, keys, codes, or bank details in this vault.
- When you finish a task, tell me exactly which files changed.
```

### 99-System/companion/ABOUT-ME.md

Use the answers to questions 1, 2, and 5.

```markdown
# About Me

- Name:
- Call me:
- This brain is mainly for:
- I capture thoughts by:
- Time zone:
```

Leave the time zone blank unless the person told you. Do not guess it.

### 99-System/companion/PROJECTS.md

Use the answer to question 3. One row per project.

```markdown
# Active Projects

| Project | Status | Next action |
|---|---|---|
|  | Active |  |
```

### 03-Projects/Second Brain Setup.md

```markdown
# Second Brain Setup

## Goal
Build a simple second brain I will actually use.

## Status
Setup done by my agent on day one.

## Next actions
- Capture one real note in 00-Inbox
- Open Obsidian tomorrow and add one more
```

## Step 4. Match the app settings to the answers

Tell the person to check these in Obsidian under Settings. Walk them through one at a time if they want help.

- Files and links: new attachments go to 07-Attachments, new notes land in 00-Inbox
- Core plugins: Daily notes on, Templates on
- Daily notes: folder set to 01-Daily-Notes
- Templates: folder set to 99-System/templates

If the person answered no to daily notes in question 4, tell them they can leave the Daily notes plugin off. The folder can stay. It does no harm.

## Step 5. First note and wrap up

- Ask the person for one thought on their mind right now.
- Save it as a note named First Capture in 00-Inbox, in their own words.
- Print a short summary: folders created, files created, anything you could not do.
- End with one suggestion: open Obsidian tomorrow and capture one more thought.

## If you cannot reach the person's files

Some chat AIs can read this file but cannot touch the person's computer.
In that case:

- Still ask the five questions.
- Write each file as a text block the person can save into the right folder.
- Name the exact folder and file name for each block, one at a time.
- Keep the same ground rules.
