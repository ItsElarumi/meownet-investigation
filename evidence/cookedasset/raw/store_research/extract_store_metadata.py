from pathlib import Path
from html.parser import HTMLParser
import re
import json

BASE = Path(__file__).parent

class Extractor(HTMLParser):
    def __init__(self):
        super().__init__()
        self.links = []
        self.meta = []
        self.title = False
        self.title_text = []
        self.scripts = []
        self.in_script = False
        self.script_text = []

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)

        if tag == "a" and attrs.get("href"):
            self.links.append((attrs["href"], attrs.get("aria-label", "")))

        if tag == "meta":
            self.meta.append(attrs)

        if tag == "title":
            self.title = True

        if tag == "script" and attrs.get("type") == "application/ld+json":
            self.in_script = True
            self.script_text = []

    def handle_endtag(self, tag):
        if tag == "title":
            self.title = False

        if tag == "script" and self.in_script:
            self.scripts.append("".join(self.script_text))
            self.in_script = False

    def handle_data(self, data):
        if self.title:
            self.title_text.append(data)

        if self.in_script:
            self.script_text.append(data)

targets = [
    "meta_meownet",
    "altlabvr_meownet",
    "queststoredb_meownet",
    "fifthscape_meownet",
]

terms = re.compile(
    r"privacy|policy|legal|cookedasset|meowii|developer|publisher|"
    r"support|contact|terms|1196298696890609",
    re.I
)

for name in targets:
    path = BASE / f"{name}_body.html"

    print("\n" + "=" * 70)
    print(name)
    print("=" * 70)

    if not path.exists():
        print("MISSING:", path)
        continue

    html = path.read_text(encoding="utf-8", errors="replace")
    parser = Extractor()
    parser.feed(html)

    print("\nTITLE:")
    print("".join(parser.title_text).strip() or "(not found)")

    print("\nRELEVANT META TAGS:")
    for item in parser.meta:
        combined = " ".join(str(v) for v in item.values())
        if terms.search(combined):
            print(item)

    print("\nRELEVANT LINKS:")
    seen = set()
    for href, label in parser.links:
        combined = href + " " + label
        if terms.search(combined) and (href, label) not in seen:
            print(f"{href} | {label}")
            seen.add((href, label))

    print("\nJSON-LD:")
    for script in parser.scripts:
        try:
            obj = json.loads(script)
            print(json.dumps(obj, indent=2, ensure_ascii=False)[:12000])
        except Exception:
            print(script[:3000])

    print("\nRELEVANT TEXT MATCHES:")
    plain = re.sub(r"<[^>]+>", " ", html)
    plain = re.sub(r"\s+", " ", plain)
    for match in re.finditer(
        r".{0,180}(?:privacy policy|developer|publisher|cookedasset|meowii).{0,220}",
        plain,
        re.I
    ):
        print(match.group(0)[:500])
