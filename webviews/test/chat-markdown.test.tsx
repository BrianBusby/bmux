import { expect, test } from "bun:test";
import { JSDOM } from "jsdom";
import { renderToStaticMarkup } from "react-dom/server";
import { ChatMarkdown } from "../src/agent-session/react/ChatMarkdown";
import { chatFileLink } from "../src/agent-session/shared/chatFileLink";

function render(source: string) {
  return JSDOM.fragment(renderToStaticMarkup(
    <ChatMarkdown source={source} directory="/work" sessionId="review" streaming={false} />
  ));
}

test.each([
  [":12", "#L12", { line: 12 }],
  [":12:5", "#L12C5", { line: 12, column: 5 }],
  [":10-20", "#L10-L20", { line: 10, endLine: 20 }],
] as const)("local links normalize %s and %s", (colon, hash, point) => {
  for (const suffix of [colon, hash]) {
    const expected = { path: "src/Menu.tsx", ...point };
    expect(chatFileLink(`/work/src/Menu.tsx${suffix}`, "/work")).toEqual(expected);
    expect(chatFileLink(`src/Menu.tsx${suffix}`, "/work")).toEqual(expected);
    const dom = render(`[source](/work/src/Menu.tsx${suffix}), src/Menu.tsx${suffix}.`);
    expect(dom.querySelectorAll('.md-file')).toHaveLength(2);
    expect(dom.querySelector("button")?.title).toBe(`src/Menu.tsx${colon}`);
  }
});

test("file links require a directory and reject foreign paths and schemes", () => {
  expect(chatFileLink("src/App.tsx")).toBeUndefined();
  for (const target of ["../secret", "%2E%2E/secret", "//host/file", "/work-old/a", "file:///etc/passwd",
    "javascript:alert(1)", "file:0", "file#L10-L2", "file:12:0"]) {
    expect(chatFileLink(target, "/work")).toBeUndefined();
  }
  const dom = render("[bad](javascript:alert(1)) [no](../escape) ![remote](https://example.org/pic)");
  expect(dom.querySelector("a,img,script,button")).toBeNull();
});

test("literal punctuation, emphasis, hard breaks and uninterrupted links", () => {
  const dom = render("A *very **bold** word* and **`code` [link](https://example.org)**.\n" +
    "~~deleted~~ \\*escaped\\* -- 'ok'  \nnext\\\nlast. Stray * and _ remain.");
  expect(dom.querySelector("em strong")?.textContent).toBe("bold");
  expect(dom.querySelector("strong code")?.textContent).toBe("code");
  expect(dom.querySelector("strong a")?.textContent).toBe("link");
  expect(dom.querySelector("del")?.textContent).toBe("deleted");
  expect(dom.querySelectorAll("br")).toHaveLength(2);
  expect(dom.textContent).toContain("link. deleted *escaped* -- 'ok'");
  expect(dom.textContent).toContain("Stray * and _ remain.");
});

test("headings, tasks, tables and syntax colors survive the full parser", () => {
  const dom = render("### Verification\n\n- [ ] pending\n- [x] done\n\n> Quote\n\n" +
    "```ts\nconst x = 1;\n  // retained\n```\n\n|A|B|\n|-|-|\n|1|2|\n\nhttps://example.org/test.");
  expect(dom.querySelector("h3")?.textContent).toBe("### Verification");
  expect(Array.from(dom.querySelectorAll(".md-task"), n => n.textContent)).toEqual(["[ ]", "[x]"]);
  expect(dom.querySelector("blockquote")?.textContent).toContain("Quote");
  expect(dom.querySelector("pre")?.textContent).toBe("const x = 1;\n  // retained");
  expect(dom.querySelector("pre span")?.getAttribute("style")).toContain("--dark:");
  expect(dom.querySelector("pre span")?.getAttribute("style")).toContain("--light:");
  expect(dom.querySelectorAll("td")).toHaveLength(2);
  expect(dom.querySelector("a")?.href).toBe("https://example.org/test");
});
