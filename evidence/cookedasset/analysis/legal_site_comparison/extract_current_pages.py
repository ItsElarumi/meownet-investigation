from html.parser import HTMLParser
from pathlib import Path

BASE = Path(
    "evidence/cookedasset/raw/legal_site_followup_20261216/current_pages"
)

class TextExtractor(HTMLParser):
    def __init__(self):
        super().__init__()
        self.parts = []
        self.skip = 0

    def handle_starttag(self, tag, attrs):
        if tag.lower() in ("script", "style", "noscript", "svg"):
            self.skip += 1
        elif not self.skip and tag.lower() in ("p", "div", "li", "h1", "h2", "h3", "h4", "br"):
            self.parts.append("\n")

    def handle_endtag(self, tag):
        if tag.lower() in ("script", "style", "noscript", "svg"):
            self.skip = max(0, self.skip - 1)
        elif not self.skip and tag.lower() in ("p", "div", "li", "h1", "h2", "h3", "h4"):
            self.parts.append("\n")

    def handle_data(self, data):
        if not self.skip:
            value = " ".join(data.split())
            if value:
                self.parts.append(value)

for name in ("current_terms", "current_data_deletion"):
    source = BASE / f"{name}_body.html"
    output = BASE / f"{name}_extracted.txt"

    parser = TextExtractor()
    parser.feed(source.read_text(errors="replace"))

    text = "\n".join(
        part for part in parser.parts if part.strip()
    )

    output.write_text(text + "\n")

    print(f"\n===== {name.upper()} =====")
    print(text)
    print(f"\nSaved: {output}")
