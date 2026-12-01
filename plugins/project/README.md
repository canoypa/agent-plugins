# project

Runs a session as a project coordinator. The coordinator takes your requests, hands each piece of work to a thread (a subagent or another session), and tells you only what it has confirmed.

## What it does

`/project:coordinate-mode` turns the mode on for the current session. From then on, the session works as the coordinator described in the skill:

- A quick question gets an answer in place. Code changes, pull requests, new files, and longer research go to a thread, one thread per piece of work.
- A follow-up on work a thread already did goes back to that thread.
- It reports results, blockers only you can clear, and decisions only you can make. It does not narrate progress.
- It asks you only about what changes the goal, cannot be undone, or goes out under your name.

The mode belongs to the session. It stays on after you resume the session and after the conversation is compacted. Other sessions are not affected, and neither is the new conversation that `/clear` starts.

Claude does not turn the mode on or off by itself. It changes only when you run the command.

## Usage

```text
/project:coordinate-mode [on|off]
```

- With no argument or `on`, the session becomes the coordinator.
- `off` returns it to an ordinary session.

## How the mode stays on

The skill text enters the conversation when you run the command. A hook then records the session ID in the plugin's data directory. While the record exists, hooks do two things:

- On every later message from you, they add one line to the context that says the mode is on.
- After a compaction, which drops the skill text from the conversation, they add the text again.

`off` removes the record.

Nothing is blocked. The coordinator can still edit files and run commands, so it can keep notes, read the current state, and do a small fix when you ask for it in place. Whether it hands work to a thread depends on the skill text and the model, and a smaller model may do a small change itself.

## Limitations

- The plugin gives the coordinator no way to start threads. It uses what the session already has, such as the `Agent` tool or a tool that starts another session.
- A thread sees only what the coordinator passes to it. A session forked from the coordinator is the exception: it carries the skill text in its copy of the conversation, but the mode is off there, so it gets no reminder and no text after a compaction.
- Records of sessions that ended, or ran `/clear`, with the mode on stay in the plugin's data directory.
