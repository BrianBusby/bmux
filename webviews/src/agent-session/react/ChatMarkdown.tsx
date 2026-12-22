import { PureComponent } from "react";
import Markdown, { type Components } from "react-markdown";
import remarkGfm from "remark-gfm";
import { callNative } from "../shared/bridge";
import { chatFileLink, displayLocation } from "../shared/chatFileLink";
import { chatMarkdown } from "../shared/chatMarkdown";
import { ChatCodeBlock } from "./ChatCodeBlock";

type Props = {
  source: string;
  sessionId: string;
  directory?: string;
  streaming: boolean;
  unavailable?: string;
};

const components: Components = {
  ol: ({ node, start = 1, children }) => {
    // Outside markers share the gutter. Size it for the widest number in this list.
    const count = node?.children.filter(child => child.type === "element" && child.tagName === "li").length ?? 1;
    const digits = String(start + count - 1).length;
    return <ol start={start} style={{ paddingInlineStart: `${digits + 2}ch` }}>{children}</ol>;
  },
  img: ({ alt }) => <>{alt}</>,
  input: ({ checked }) => <span className="md-task">{checked ? "[x]" : "[ ]"}</span>,
  table: ({ children }) => <div className="md-table"><table>{children}</table></div>,
  pre: ({ node, children }) => {
    const code = node?.children[0];
    if (code?.type !== "element" || code.children[0]?.type !== "text") return <pre>{children}</pre>;
    const lang = /language-([\w+-]+)/.exec(String(code.properties.className))?.[1] ?? "";
    return <ChatCodeBlock lang={lang.toLowerCase()} source={code.children[0].value.replace(/\n$/, "")} />;
  },
};

function safeDestination(value: string, key: string) {
  if (key !== "href") return "";
  if (/^https?:\/\//i.test(value)) {
    try { return new URL(value).href; } catch { return ""; }
  }
  // File destinations are opaque until the link component validates them.
  return value;
}

// The offline terminal shell is built without React Compiler. Skip parsing
// unchanged messages when the terminal sends its next full history snapshot.
export class ChatMarkdown extends PureComponent<Props, { failed: boolean }> {
  state = { failed: false };

  private observeLists(root: HTMLDivElement | null) {
    if (!root || typeof ResizeObserver === "undefined") return;
    const lists = Array.from(root.querySelectorAll("ol,ul"));
    if (!lists.length) return;
    if (this.props.streaming) {
      for (const list of lists) list.classList.remove("md-spaced");
      return;
    }
    const measure = () => {
      const height = parseFloat(getComputedStyle(root).lineHeight);
      const multiline = lists.map(list => Array.from(list.children).some(item => item.clientHeight > height + 1));
      lists.forEach((list, i) => { list.classList.toggle("md-spaced", multiline[i]); });
    };
    measure();
    const observer = new ResizeObserver(measure);
    observer.observe(root);
    return () => observer.disconnect();
  }

  render() {
    const { source, sessionId, directory, unavailable } = this.props;
    return <div ref={root => this.observeLists(root)} className="terminal-chat-prose chat-markdown">
      <Markdown remarkPlugins={[remarkGfm]} rehypePlugins={[chatMarkdown]} urlTransform={safeDestination}
        components={{ ...components, a: ({ href, children, node }) => {
          if (!href) return <>{children}</>;
          if (/^https?:\/\//i.test(href)) return <a href={href} rel="noreferrer">{children}</a>;
          const file = chatFileLink(href, directory);
          if (!file) return <>{children}</>;
          const display = displayLocation(file);
          const text = node?.children.length === 1 ? node.children[0] : undefined;
          const label = text?.type === "text" && text.value.startsWith("/") ? display : children;
          return <button type="button" className="md-file" title={display} onClick={() => {
            this.setState({ failed: false });
            void callNative("terminalChat.openFile", { sessionId, ...file }).catch(() => this.setState({ failed: true }));
          }}>{label}</button>;
        } }}>{source}</Markdown>
      {this.state.failed && <output>{unavailable}</output>}
    </div>;
  }
}
