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

Ask these questions one at a time. Wait for each answer before asking the next one.
Keep the person's own words. You will use them in Step 3.
Question 7 tells you whether you can write files. If they say no, follow the last section of this file.

1. What should I call you?
2. What do you want this second brain to help you do? For example remember things, finish projects, study, or plan your week.
3. What do you want to track? For example projects, ideas, books, people, habits, faith notes, or school.
4. What are your top one to three projects right now?
5. Do your thoughts move fast or jump around, for example ADHD? If yes, I will keep the setup extra small and simple.
6. Do you want one daily note each day? Yes or no.
7. Which tools do you use? Which AI app is this, and can it read and write files on your computer?
8. Where should the vault live? If you already downloaded the template, tell me the folder name and where it is, for example Documents. Do not paste anything private.

## Step 2. Create the folders

Create these folders in the vault root. Skip any that already exist.
If the person said yes to question 5, do not add any folders beyond this list.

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

## Step 2b. Copy the starter templates

The Templates setting points at 99-System/templates. The bootstrap script fills that folder with 8 templates. The starter templates live in vault-agent/templates. Copy the ones below into 99-System/templates.

Always copy these two files:

- daily-note.md
- brain-dump.md

Also copy a template when it matches what the person wants to track in question 3:

- book-notes.md for books
- idea-incubator.md for ideas
- meeting-note.md for meetings
- person-note.md for people
- project-kickoff.md for projects
- weekly-review.md for a weekly plan

Do not copy AGENTS.md.template, CLAUDE.md.template, or CODEX.md.template into 99-System/templates. Those files are rules for the vault root. Step 3 uses them.

If the person said yes to question 5, copy only daily-note.md and brain-dump.md.

Skip a file that is already there. Do not overwrite it.

```bash
# Mac or Linux: copy the two templates everyone gets
cp vault-agent/templates/daily-note.md vault-agent/templates/brain-dump.md 99-System/templates/
```

```powershell
# Windows PowerShell: copy the same two templates
Copy-Item vault-agent/templates/daily-note.md, vault-agent/templates/brain-dump.md -Destination 99-System/templates/
```

Copy any matching templates the same way. If you cannot copy files, give each template as a text block and name the folder 99-System/templates and the file name, one at a time.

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

Use the answers to questions 1, 2, 3, and 5. Leave a line blank when that answer is missing. Do not invent a name or a goal.

```markdown
# About Me

- Call me:
- This brain is for:
- I want to track:
- How I like to work:
```

If they said yes to question 5, write that they want the setup kept small. If they said no, write that a normal setup is fine.

### 99-System/companion/PROJECTS.md

Use the answer to question 4. One row per project and one next action. Leave the next action blank if they did not give one.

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

### One note for each named project

If the person named projects in question 4, create one note in 03-Projects for each project. Title the note with their words. Put the goal in their words. Leave the next action blank if they did not give one.

## Step 4. Match the app settings to the answers

Tell the person to check these in Obsidian under Settings. Walk them through one at a time if they want help.

- Files and links: new attachments go to 07-Attachments, new notes land in 00-Inbox
- Core plugins: Daily notes on, Templates on
- Daily notes: folder set to 01-Daily-Notes
- Templates: folder set to 99-System/templates

If the person answered no to daily notes in question 6, tell them they can leave the Daily notes plugin off. The folder can stay. It does no harm.

## Step 5. First note and wrap up

- Ask the person for one thought on their mind right now.
- Save it as a note named First Capture in 00-Inbox, in their own words.
- Print a short summary: folders created, files created, anything you could not do.
- End with one suggestion: open Obsidian tomorrow and capture one more thought.

## If you cannot reach the person's files

Some chat AIs can read this file but cannot touch the person's computer.
In that case:

- Still ask the questions.
- Write each file as a text block the person can save into the right folder.
- Include the templates from Step 2b.
- Name the exact folder and file name for each block, one at a time.
- Keep the same ground rules.
