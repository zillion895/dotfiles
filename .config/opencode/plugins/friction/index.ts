import { Plugin } from "@opencode/plugin"
import { spawn } from "node:child_process"
import { randomBytes } from "node:crypto"
import { chmodSync, existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs"
import { homedir } from "node:os"
import { join } from "node:path"

/**
 * Friction gate.
 *
 * Every prompt in a root session must start with the current code (48
 * characters by default; override with OPENCODE_FRICTION_LENGTH, 32-64). The
 * code is single use: after each accepted prompt a fresh one is generated,
 * written to the code file and pushed as a desktop notification.
 * That makes it impossible to leave a session open and keep firing messages
 * without fetching and typing the next code.
 *
 * Subagent sessions (which have a parentID) are never gated, otherwise the
 * task tool would break.
 *
 * State lives in ${XDG_STATE_HOME:-~/.local/state}/opencode/friction/
 *   code   the current code (0600)
 *   off    if this file exists the gate is disabled
 *   quiet  if this file exists no desktop notifications are sent
 *
 * Fail open: any unexpected error inside the gate allows the prompt, so a
 * bug here can never lock you out of opencode.
 */

const ALPHABET = "abcdefghjkmnpqrstuvwxyz23456789" // no i, l, o, 0, 1
const NOTIFY_MS = 600_000 // 10 minutes; long enough to read without hovering
const DEFAULT_LENGTH =5 
const LENGTH = (() => {
  const value = Number(process.env.OPENCODE_FRICTION_LENGTH ?? DEFAULT_LENGTH)
  return Number.isInteger(value) && value >= 32 && value <= 64 ? value : DEFAULT_LENGTH
})()
const CODE_RE = new RegExp(`^[a-z0-9]{${LENGTH}}$`)
const PREFIX_RE = new RegExp(`^\\s*([A-Za-z0-9]{${LENGTH}})(?:\\s+|$)`)

const stateDir = join(process.env.XDG_STATE_HOME ?? join(homedir(), ".local", "state"), "opencode", "friction")
const codeFile = join(stateDir, "code")
const offFile = join(stateDir, "off")
const quietFile = join(stateDir, "quiet")

class Locked extends Error {}

function generate(): string {
  let out = ""
  while (out.length < LENGTH) {
    for (const byte of randomBytes(32)) {
      if (byte >= 248) continue // 31 * 8, drop the tail so every char is equally likely
      out += ALPHABET[byte % ALPHABET.length]
      if (out.length === LENGTH) break
    }
  }
  return out
}

function readCode(): string | undefined {
  try {
    const value = readFileSync(codeFile, "utf8").trim()
    return CODE_RE.test(value) ? value : undefined
  } catch {
    return undefined
  }
}

function writeCode(code: string) {
  mkdirSync(stateDir, { recursive: true, mode: 0o700 })
  writeFileSync(codeFile, code + "\n", { mode: 0o600 })
  try {
    chmodSync(codeFile, 0o600)
  } catch {}
}

function notify(title: string, body: string) {
  if (existsSync(quietFile)) return
  try {
    const child = spawn("notify-send", ["-a", "opencode", "-t", String(NOTIFY_MS), title, body], {
      detached: true,
      stdio: "ignore",
    })
    child.unref()
  } catch {}
}

function rotate(reason: string): string {
  const code = generate()
  writeCode(code)
  notify("opencode · new code", `${code}    (${reason})`)
  return code
}

function reject(expected: string, reason: string): never {
  notify("opencode · locked", `${reason}\ncode: ${expected}`)
  throw new Locked(
    `LOCKED (${reason}). Start your message with the ${LENGTH}-character code, then a space. Current code: ${expected}`,
  )
}

export default Plugin.define({
  id: "friction",
  async setup(ctx) {
    if (process.env.OPENCODE_FRICTION === "off") return
    if (!readCode()) rotate("startup")

    await ctx.session.hook("prompt", async (event) => {
      try {
        if (process.env.OPENCODE_FRICTION === "off") return
        if (existsSync(offFile)) return

        // Child sessions are agent-to-agent, not user input.
        const sessionID = (event as any).sessionID as string
        const session = await ctx.session.get({ sessionID })
        if ((session as any).parentID) return

        const expected = readCode() ?? rotate("recovered")

        // `opencode run "two words"` wraps the argument in literal quotes.
        let text = event.prompt.text
        if (text.length > 1 && text.startsWith('"') && text.endsWith('"')) text = text.slice(1, -1)

        const match = text.match(PREFIX_RE)
        if (!match) reject(expected, "code missing")
        if (match[1].toLowerCase() !== expected) reject(expected, "wrong code")

        const files = ((event.prompt as any).files ?? []) as any[]
        const rest = text.slice(match[0].length)
        if (!rest.trim() && files.length === 0) reject(expected, "message is empty")

        // Rewriting the text shifts @mentions, so move their offsets too.
        for (const file of files) {
          if (file?.mention) {
            file.mention.start = Math.max(0, file.mention.start - match[0].length)
            file.mention.end = Math.max(0, file.mention.end - match[0].length)
          }
        }

        event.prompt.text = rest
        rotate("unlocked")
      } catch (error) {
        if (error instanceof Locked) throw error
        console.error("friction: gate error, allowing prompt", error)
      }
    })
  },
})
