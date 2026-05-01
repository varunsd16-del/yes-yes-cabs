import os

path = r'd:\CHOLA ECO ENTERPRISES\yesyescabs\src\pages\packages.astro'
with open(path, 'r', encoding='utf-8') as f:
    content = f.read()

# Replace NBSP (U+00A0) with regular space
new_content = content.replace('\u00a0', ' ')

with open(path, 'w', encoding='utf-8') as f:
    f.write(new_content)

print("Done replacing NBSPs")
