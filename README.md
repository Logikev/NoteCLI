# NoteCLI

**Project memory in plain Markdown for developers, consultants, and technical teams.**

NoteCLI is a local-first command-line note app for keeping project knowledge beside your work. It is built for architecture decisions, meeting notes, troubleshooting logs, research, daily notes, commands, and technical context that normally gets scattered across chat, docs, tickets, and memory.

```bash
note init "Client Portal" --path my_path
cd client-portal
note n "Architecture decisions" --tag decision
note n "Meeting with Tony" --tag meeting
note ls
note s @architecture-decisions
note doctor
```

## Quick start

```bash
go test ./...
go build -o note ./cmd/note

./note init "My Notes" --versioning local
cd my-notes
../note n "My first note" --body "Hello from NoteCLI." --no-edit
../note ls
../note s @my-first-note
../note doctor
```

## Commands

| Command | Alias | Purpose |
|---|---|---|
| `note init "Project"` |  | Create a note project |
| `note new "Title"` | `note n` | Create a note |
| `note list` | `note ls` | List notes |
| `note show @handle` | `note s` | Show note content |
| `note edit @handle` | `note e` | Edit a note |
| `note search "text"` | `note find` | Search notes |
| `note tag @handle tag` |  | Add tags |
| `note untag @handle tag` |  | Remove tags |
| `note archive @handle` |  | Archive a note |
| `note restore @handle` |  | Restore archived note |
| `note rename @handle` | `note mv` | Rename title or handle |
| `note history @handle` | `note h` | Show note versions |
| `note diff @handle v1` |  | Compare versions |
| `note restore-version @handle v1` |  | Restore older version |
| `note status` | `note st` | Show project status |
| `note doctor` | `note dr` | Check project health |
| `note open @handle` |  | Print content file path |
| `note save "message"` |  | Save project changes, Git-aware |
| `note sync status` |  | Show sync configuration |
| `note sync init folder PATH` |  | Configure Stage 1 folder sync |
| `note delete @handle --force` | `note rm` | Delete a note |
| `note where` |  | Print project root |

## Versioning

```bash
note init "My Notes" --versioning auto
```

- `auto`: Git if installed, otherwise local history
- `git`: requires Git
- `local`: built-in local note versions

## Sync model

The free version supports Stage 1 sync awareness: NoteCLI stores local files and your cloud/network provider performs sync.

```bash
note sync init folder ~/Library/CloudStorage/OneDrive-Team/project-notes
note sync status
```
