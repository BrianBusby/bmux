export type ChatFileLink = { path: string; line?: number; column?: number; endLine?: number };

const location = /(?::(\d+)(?::(\d+)|[-–](\d+))?|#L(\d+)(?:C(\d+)|-L(\d+))?)$/;

// Display only. Native code independently checks ownership and canonical paths at click time.
export function chatFileLink(target: string, directory?: string): ChatFileLink | undefined {
  if (!directory?.startsWith("/") || target.startsWith("//")) return;
  const root = directory.replace(/\/+$/, "");
  const suffix = location.exec(target);
  const encoded = suffix ? target.slice(0, suffix.index) : target;
  if (/[?#]/.test(encoded)) return;
  const decoded = decodePath(encoded);
  if (!decoded || /[:\\\p{Cc}]/u.test(decoded) || decoded.startsWith("~")) return;
  const relative = decoded.startsWith(`${root}/`) ? decoded.slice(root.length + 1) : decoded;
  if (!relative || relative.startsWith("/") || relative.split("/").includes("..")) return;
  const path = relative.replace(/^\.\//, "");
  if (!path) return;
  if (!suffix) return { path };
  const line = Number(suffix[1] ?? suffix[4]);
  const column = Number(suffix[2] ?? suffix[5]) || undefined;
  const endLine = Number(suffix[3] ?? suffix[6]) || undefined;
  if (suffix.slice(1).some(n => n !== undefined && (!Number.isSafeInteger(+n) || +n < 1)) ||
    (endLine && endLine < line)) return;
  return { path, line, column, endLine };
}

function decodePath(value: string) {
  try { return decodeURIComponent(value); } catch { return undefined; }
}

export function displayLocation(file: ChatFileLink) {
  if (!file.line) return file.path;
  const tail = file.column ? `:${file.column}` : file.endLine ? `-${file.endLine}` : "";
  return `${file.path}:${file.line}${tail}`;
}
