# OpenCode research notes

Reserved for experiments and things to look up. Add dated Markdown files next to
this README.

## Questions to investigate

- How do LazyVim-style plugin hooks behave across OpenCode restarts? The friction
  gate uses `ctx.session.hook("prompt", ...)`.
- Can the gate rotate per session instead of global state? Currently every root
  session shares `~/.local/state/opencode/friction/code`.
- Is there an official notification API/event instead of shelling out to
  `notify-send`?
- What is the cleanest way to make stale notifications dismiss when a new code
  is generated (notification IDs / `notify-send -r`)?
- Which OpenCode config fields would replace the helper script (agents, commands,
  MCP, permissions)?
- How does `OPENCODE_FRICTION_LENGTH` interact with plugin hot-reload? A length
  change only takes effect after the plugin reloads.

## Useful references

- OpenCode docs: <https://opencode.ai/v2/docs/>
- Plugin guide: <https://opencode.ai/v2/docs/build/plugins>
- RPC guide: <https://opencode.ai/v2/docs/build/plugins/rpc>
- Local plugin: `~/.config/opencode/plugins/friction/index.ts`
- Helper: `~/.local/bin/opencode-friction`
- Logs: `~/.local/share/opencode/log/opencode.log`
- State: `~/.local/state/opencode/`

## Scratch

```sh
opencode service status
opencode api get /api/info
OPENCODE_LOG_LEVEL=DEBUG opencode
```
