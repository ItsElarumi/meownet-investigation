from html.parser import HTMLParser
from pathlib import Path
import re

source = Path(
    "evidence/cookedasset/raw/legal_site_followup_20261216"
)
output = Path(
    "evidence/cookedasset/analysis/legal_site_comparison"
)
output.mkdir(parents=True, exist_ok=True)

files = [
    "legal_meowii_root_body.html",
    "legal_meowii_privacy_body.html",
    "legal_meowii_privacy_html_body.html",
    "legal_meowii_terms_body.html",
    "legal_meowii_terms_html_body.html",
    "meowii_privacy_body.html",
]

class Extractor(HTMLParser):
    def __init__(self):
        super().__init__()
        self.parts = []
        self.metadata = []
        self.skip = 0

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)

        if tag in ("script", "style", "noscript", "svg"):
            self.skip += 1

        if tag == "meta":
            self.metadata.append(
                f"META {attrs.get('name') or attrs.get('property')}: "
                f"{attrs.get('content', '')}"
            )

        if tag == "link":
            self.metadata.append(
                f"LINK {attrs.get('rel')}: {attrs.get('href')}"
            )

        if tag == "title":
            self.metadata.append("TITLE:")

        if tag in ("h1", "h2", "h3"):
            self.parts.append(f"\n\n[{tag.upper()}] ")

        if tag in ("p", "li", "div", "section", "br"):
            self.parts.append("\n")

    def handle_endtag(self, tag):
        if tag in ("script", "style", "noscript", "svg"):
            self.skip = max(0, self.skip - 1)

        if tag in ("p", "li", "h1", "h2", "h3", "section"):
            self.parts.append("\n")

    def handle_data(self, data):
        if not self.skip:
            value = " ".join(data.split())
            if value:
                self.parts.append(value)

for filename in files:
    path = source / filename

    if not path.exists():
        continue

    parser = Extractor()
    raw = path.read_text(encoding="utf-8", errors="replace")
    parser.feed(raw)

    text = "\n".join(parser.parts)
    text = re.sub(r"\n{3,}", "\n\n", text).strip()

    destination = output / (filename.replace("_body.html", "") + ".txt")

    with destination.open("w", encoding="utf-8") as f:
        f.write("SOURCE FILE: " + filename + "\n\n")
        f.write("METADATA\n")
        f.write("\n".join(parser.metadata))
        f.write("\n\nPAGE TEXT\n")
        f.write(text)
        f.write("\n")

    print(f"{filename} -> {destination}")
    print(f"Extracted characters: {len(text)}")

print("\nExtraction complete.")
