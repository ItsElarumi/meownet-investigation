from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urljoin

BASE = "https://meowii.app/privacy"

SOURCE = Path(
    "evidence/cookedasset/raw/legal_site_followup_20261216/"
    "meowii_privacy_body.html"
)

class LinkParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.links = []

    def handle_starttag(self, tag, attrs):
        if tag.lower() != "a":
            return

        attrs = dict(attrs)
        href = attrs.get("href")

        if href:
            self.links.append((
                attrs.get("aria-label", ""),
                attrs.get("title", ""),
                href
            ))

parser = LinkParser()
parser.feed(SOURCE.read_text(errors="replace"))

print("CURRENT MEOW.NET PRIVACY PAGE LINKS")
print("=" * 50)

for label, title, href in parser.links:
    print("Label:", label or title or "(not specified)")
    print("URL:", urljoin(BASE, href))
    print()
