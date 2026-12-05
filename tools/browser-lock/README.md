# browser-lock

A tiny shell script that makes sure only one agent drives a platform's browser session at a time.

## Why

Several agents share one computer and one set of signed-in browsers. Two bots posting from the same account, or fighting over the same login, cause duplicate posts, logged-out sessions and platform warnings. A lock file per platform fixes that with no extra infrastructure.

## Use

```bash
export LOCK_DIR=./locks          # optional, default ~/.browser-locks

./lock.sh check   linkedin  echo-bot             # prints FREE or BUSY: ...
./lock.sh take    linkedin  echo-bot "daily posts"
# ... do the browser work ...
./lock.sh release linkedin  echo-bot
```

## Rules

- Check before you open or sign in to a platform. If it is BUSY, stay out and do something else.
- Take the lock, do the work, then release it.
- Locks go stale after 45 minutes (`LOCK_TTL`, in seconds), so a crashed bot cannot block everyone.
- The same agent can re-take its own lock to refresh the timer.
- Never log another bot out or switch its account.

## Lock file format

One line per platform, `agent|timestamp|task`, for example `echo-bot|2026-01-01 09:00 EST|daily posts`.

## Limits

This is a cooperative lock. It works because every agent is told to call it. It is not an operating system mutex.
