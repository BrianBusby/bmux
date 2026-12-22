import type { CSSProperties } from "react";
import { createHighlighterCoreSync } from "shiki/core";
import { createJavaScriptRegexEngine } from "shiki/engine/javascript";
import latte from "shiki/themes/catppuccin-latte.mjs";
import mocha from "shiki/themes/catppuccin-mocha.mjs";
import bash from "shiki/langs/bash.mjs";
import css from "shiki/langs/css.mjs";
import diff from "shiki/langs/diff.mjs";
import go from "shiki/langs/go.mjs";
import html from "shiki/langs/html.mjs";
import javascript from "shiki/langs/javascript.mjs";
import json from "shiki/langs/json.mjs";
import jsx from "shiki/langs/jsx.mjs";
import python from "shiki/langs/python.mjs";
import ruby from "shiki/langs/ruby.mjs";
import rust from "shiki/langs/rust.mjs";
import sql from "shiki/langs/sql.mjs";
import swift from "shiki/langs/swift.mjs";
import tsx from "shiki/langs/tsx.mjs";
import typescript from "shiki/langs/typescript.mjs";
import yaml from "shiki/langs/yaml.mjs";

// The standalone Chat resource is a single offline script. Register grammars on demand.
const grammars = [bash, css, diff, go, html, javascript, json, jsx, python, ruby, rust, sql, swift, tsx, typescript, yaml];
const highlighter = createHighlighterCoreSync({
  engine: createJavaScriptRegexEngine({ forgiving: true }), themes: [latte, mocha], langs: [],
});

function highlight(source: string, lang: string) {
  const grammar = grammars.find(group => group.some(g => g.name === lang || g.aliases?.includes(lang)));
  if (!grammar) return source;
  try {
    if (!highlighter.getLoadedLanguages().includes(lang)) highlighter.loadLanguageSync(...grammar);
    const lines = highlighter.codeToTokensWithThemes(source, {
      lang, themes: { light: latte.name, dark: mocha.name },
    });
    return lines.flatMap((line, i) => [i > 0 && "\n", ...line.map(token => {
      const { light, dark } = token.variants;
      const style: CSSProperties & Record<"--light" | "--dark", string | undefined> = {
        "--light": light.color, "--dark": dark.color,
      };
      return <span key={token.offset} style={style}>{token.content}</span>;
    })]);
  } catch {
    // A grammar unsupported by the installed WebKit must never hide code.
    return source;
  }
}

export function ChatCodeBlock({ source, lang }: { source: string; lang: string }) {
  return <pre><code>{highlight(source, lang)}</code></pre>;
}
