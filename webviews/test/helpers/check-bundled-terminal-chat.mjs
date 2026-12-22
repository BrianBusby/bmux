import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import { JSDOM, VirtualConsole } from "jsdom";

async function checkBundledChat(copy) {
  const html = await readFile(new URL("../../../Resources/agent-session-react/index.html", import.meta.url), "utf8");
  const sample = await readFile(new URL("../fixtures/chat-markdown.md", import.meta.url), "utf8");
  const isDark = copy.locale === "English";
  const calls = [];
  const openedFiles = [];
  const virtualConsole = new VirtualConsole();
  let observer;
  let didMount;
  let didFail;
  const mounted = new Promise((resolve, reject) => {
    didMount = resolve;
    didFail = reject;
  });
  virtualConsole.on("jsdomError", (error) => didFail(error));
  // A deadline bounds a broken mount; DOM mutations signal successful rendering.
  const deadline = setTimeout(() => didFail(new Error("Bundled Chat did not mount")), 3000);
  const dom = new JSDOM(html, {
    url: "file:///bmux.app/Contents/Resources/agent-session-react/index.html",
    runScripts: "dangerously",
    virtualConsole,
    beforeParse(window) {
      observer = new window.MutationObserver(() => {
        if (window.document.querySelector(".terminal-chat-agent .terminal-chat-prose")) {
          didMount();
        }
      });
      observer.observe(window.document, { childList: true, subtree: true, characterData: true });
      Object.assign(window, {
        webkit: { messageHandlers: { agentSession: { postMessage: async (request) => {
          calls.push(request.method);
          switch (request.method) {
            case "app.context":
              return { ok: true, value: {
                readOnlyTerminalChat: true, renderer: "react", initialProviderId: "codex",
                workspaceId: "workspace", panelId: "surface",
                theme: { isDark, pageBackground: "#111", surfaceBackground: "#222",
                  surfaceElevatedBackground: "#333", inputBackground: "#222", border: "#444",
                  borderStrong: "#555", text: "#eee", mutedText: "#ccc", softText: "#aaa",
                  accent: "#0af", accentSoft: "#08b", danger: "#f44", shadow: "#000",
                  terminalFontFamily: "Menlo", terminalFontSize: 16, terminalLineHeight: 20 },
                copy: { chatConversation: copy.conversation, chatInteract: copy.interact,
                  chatReadOnly: copy.readOnly, chatUser: copy.user, chatObserved: "Transcript updates" },
              } };
            case "provider.list":
              return { ok: true, value: [] };
            case "terminalChat.snapshot":
              return { ok: true, value: { status: "observed", directory: "/work", sessionId: "thread",
                workspaceId: "workspace", surfaceId: "surface",
                history: { has_more: false, source_revision: "original", messages: [
                  { id: "prompt", seq: 1, role: "user", kind: { type: "prose", text: "Review the roof inspection" } },
                  { id: "answer", seq: 2, role: "agent", kind: { type: "prose", text: sample + "\n\n9. Review the summary\n10. Save the report" } },
                ] },
              } };
            case "terminalChat.openFile":
              openedFiles.push(request.params);
              return { ok: true, value: { opened: true } };
            case "terminalChat.openTerminal":
              return { ok: true, value: {} };
            default:
              throw new Error(`Unexpected native request: ${request.method}`);
          }
        } } } },
      });
    },
  });
  try {
    await mounted;
    assert.equal(dom.window.document.querySelector(".terminal-chat-history")?.getAttribute("aria-label"), copy.conversation);
    assert.equal(dom.window.document.querySelector(".terminal-chat-role")?.textContent, copy.user);
    assert.equal(dom.window.document.querySelector(".terminal-chat-footer")?.textContent, copy.readOnly);
    const prose = dom.window.document.querySelector(".terminal-chat-agent .terminal-chat-prose");
    assert.equal(dom.window.document.documentElement.style.getPropertyValue("--agent-terminal-font-family"), '"Menlo", monospace');
    assert.equal(dom.window.document.documentElement.style.getPropertyValue("--agent-terminal-font-size"), "16px");
    assert.equal(dom.window.document.documentElement.dataset.theme, isDark ? "dark" : "light");
    assert.equal(dom.window.document.documentElement.style.getPropertyValue("--agent-terminal-line-height"), "20px");
    const headings = Array.from(prose.querySelectorAll("h1,h2,h3,h4,h5,h6"), el => el.textContent);
    assert.deepEqual(headings, ["# Project review", "## Findings", "### Save behavior", "#### Options", "##### Labels", "###### Follow-up"]);
    assert.equal(prose.querySelector("strong")?.textContent, "Bold");
    assert.equal(prose.querySelector("em strong")?.textContent, "important");
    assert.equal(prose.querySelectorAll("ol ul li").length, 2);
    const ordered = prose.querySelector('ol[start="9"]');
    assert.equal(ordered.children.length, 2);
    // A marker crossing from 9 to 10 needs two digits plus the period and space.
    assert.equal(dom.window.getComputedStyle(ordered).paddingInlineStart, "4ch");
    assert.equal(prose.querySelectorAll(".md-task").length, 2);
    assert.equal(prose.querySelectorAll("br").length, 1);
    assert.equal(prose.querySelectorAll("td").length, 3);
    assert.equal(prose.querySelector("pre span")?.textContent, "function");
    assert.deepEqual(Array.from(prose.querySelectorAll("a"), el => el.href), ["https://example.org/review", "https://example.org/checks"]);
    assert.equal(dom.window.document.querySelector("textarea,input,[contenteditable=true]"), null);
    assert.equal(dom.window.document.querySelector(".terminal-chat-header button"), null);
    assert.deepEqual(calls, ["app.context", "provider.list", "terminalChat.snapshot"]);
    for (const file of prose.querySelectorAll(".md-file")) file.click();
    assert.deepEqual(openedFiles.map(({sessionId, path, line}) => [sessionId, path, line]), [
      ["thread", "src/Menu.tsx", 12], ["thread", "src/Menu.tsx", 20],
    ]);
  } finally {
    clearTimeout(deadline);
    observer?.disconnect();
    dom.window.close();
  }
}

try {
  await checkBundledChat(JSON.parse(process.argv[2]));
} catch (error) {
  console.error(error.message);
  process.exitCode = 1;
}
