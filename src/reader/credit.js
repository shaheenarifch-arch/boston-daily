// Photo captions are written by the newsroom assistant, and some carry a note meant
// only for the editor ("Editor: confirm author and licence on the file page.").
// Readers must never see those notes, so every public caption goes through
// publicCredit(), which drops any parenthetical or sentence that is a note to staff.

const NOTE = /\beditor\b(?!,\s*boston daily)|\bto be confirmed\b|could not be (?:opened|viewed|reached|read)|\bnot yet confirmed\b|\bon this run\b|\bnot (?:viewed|verified)\b|newsroom sandbox|\bcommons (?:was )?unreachable\b/i;

export function publicCredit(credit) {
  if (!credit) return '';
  let s = String(credit);
  // Parenthetical notes: "(editor: confirm the photographer ...)".
  s = s.replace(/\s*\(([^()]*)\)/g, (m, inner) => (NOTE.test(inner) ? '' : m));
  // Sentences and semicolon clauses that are notes. Split after ". " or "; "
  // but not inside abbreviations like "Dec. 24" or "St." (next char lower-case or digit).
  const parts = s.split(/(?<=[.;])\s+(?=[A-Z"'])/);
  const kept = [];
  for (const part of parts) {
    const clauses = part.split(/;\s+/);
    const good = clauses.filter((c) => !NOTE.test(c));
    if (!good.length) continue;
    let text = good.join('; ');
    if (good.length < clauses.length && !/[.!?]$/.test(text)) text += '.';
    kept.push(text);
  }
  return kept.join(' ').replace(/\s{2,}/g, ' ').replace(/\s+([.,;])/g, '$1').trim();
}
