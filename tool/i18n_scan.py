#!/usr/bin/env python3
"""List string literals in Dart code that look like text a person reads and are not translated yet.

    python3 tool/i18n_scan.py lib/features/banks lib/features/home
    python3 tool/i18n_scan.py --count lib/features        # only totals per file

It is a heuristic: it flags quoted text with a space in it, or a capitalised word, in widget code.
Text that is deliberately not translated (a brand name, data, a key) gets `// i18n-ignore` at the
end of its line, and the scan then skips that line. Exits 1 when anything is flagged.
"""
import re, sys, os

STRING = re.compile(r"""'((?:[^'\\\n]|\\.)*)'|"((?:[^"\\\n]|\\.)*)\"""")
SKIP_LINE = re.compile(
    r"^\s*(import|export|part|library)\b|^\s*//|i18n-ignore|DateFormat\(|NumberFormat|RegExp\(|Uri\.|Uri\(|ValueKey|GlobalKey|debugLabel|fontFamily|package:|"
    r"\bthrow\b|\bassert\(|debugPrint|\bprint\(|_logger|\blog\.|@Deprecated|ignore:|expect\(|Key\(|\.svg|\.png|\.json|go\('/|push\('/|path:|jsonKey|\['")
IDENT = re.compile(r"^[a-z][a-zA-Z0-9_.\-]*$")
CONST = re.compile(r"^[A-Z0-9_]+$")

def candidates(line):
    for m in STRING.finditer(line):
        raw = m.group(1) if m.group(1) is not None else m.group(2)
        text = re.sub(r"\$\{[^}]*\}|\$[A-Za-z_][A-Za-z0-9_]*", " ", raw)
        if not re.search(r"[A-Za-z]{2,}", text): continue
        if text.startswith(("/", "http", "assets/", "package:")) or "://" in text: continue
        if IDENT.match(text) or CONST.match(text): continue
        if ("\\u" in raw and not re.search(r"[A-Za-z]{3,}", text)): continue
        if " " in text.strip() or re.match(r"^[A-Z][a-z]{2,}", text.strip()):
            yield raw

def scan(path):
    hits = []
    for root, _, files in os.walk(path):
        for f in sorted(files):
            if not f.endswith(".dart") or f.endswith(".g.dart"): continue
            p = os.path.join(root, f)
            for n, line in enumerate(open(p, encoding="utf-8"), 1):
                if SKIP_LINE.search(line): continue
                for raw in candidates(line):
                    hits.append((p, n, raw))
    return hits

if __name__ == "__main__":
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    count_only = "--count" in sys.argv
    if not args: sys.exit(__doc__)
    all_hits = []
    for a in args: all_hits += scan(a)
    if count_only:
        per = {}
        for p, _, _ in all_hits: per[p] = per.get(p, 0) + 1
        for p, c in sorted(per.items(), key=lambda x: -x[1]): print(f"{c:4d} {p}")
        print(f"{len(all_hits)} flagged")
    else:
        for p, n, raw in all_hits: print(f"{p}:{n}: {raw[:100]}")
        print(f"{len(all_hits)} flagged")
    sys.exit(1 if all_hits else 0)
