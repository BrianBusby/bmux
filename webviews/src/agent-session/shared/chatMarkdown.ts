import type { Element, ElementContent, Root, Text } from "hast";

const text = (value: string): Text => ({ type: "text", value });
// Keep path-shaped runs intact. Only explicit destinations and unambiguous
// source locations become actions. Leave punctuation outside the hit target.
const pathPattern = /(?<![\w/])(?:\.{0,2}\/)?(?:(?:[\w.@+-]+\/)+[\w@+-]+(?:\.[\w+-]+)*|[\w@+-]+(?:\.[\w+-]+)+)(?::\d+(?::\d+|[-–]\d+)?|#L\d+(?:C\d+|-L\d+)?)?(?![\w/])/gu;

function prose(value: string): ElementContent[] {
  const pieces: ElementContent[] = [];
  const source = value.replaceAll("\n", " ");
  const cursor = { index: 0 };
  for (const match of source.matchAll(pathPattern)) {
    const path = match[0];
    const linked = /[:#]/.test(path);
    if (!linked && !path.includes("/")) continue;
    pieces.push(text(source.slice(cursor.index, match.index)), {
      type: "element", tagName: linked ? "a" : "span",
      properties: linked ? { href: path } : { className: ["md-path"] }, children: [text(path)],
    });
    cursor.index = match.index + path.length;
  }
  return [...pieces, text(source.slice(cursor.index))];
}

function format(node: Element) {
  if (node.tagName === "pre" || node.tagName === "a" || node.tagName === "code") return;
  if (/^h[1-6]$/.test(node.tagName)) node.children.unshift(text(`${"#".repeat(Number(node.tagName[1]))} `));
  node.children = node.children.flatMap((child, index): ElementContent[] => {
    if (child.type === "element") format(child);
    const previous = node.children[index - 1];
    if (child.type !== "text") return [child];
    const hardBreak = previous?.type === "element" && previous.tagName === "br";
    return prose(hardBreak ? child.value.replace(/^\n/, "") : child.value);
  });
}

export function chatMarkdown() {
  return (tree: Root) => {
    for (const child of tree.children) if (child.type === "element") format(child);
  };
}
