#!/bin/sh
# privacy.md and terms.md are made from the app's own copies (../ValleyBall/Legal), so the site and the app never
# differ: edit those, run this, commit. Bold lines become headings here; line 1 (the date) stays bold.
cd "$(dirname "$0")"
page() {
    printf -- '---\ntitle: %s\n---\n\n' "$2" > "$3"
    sed -E '1!s/^\*\*(.+)\*\*$/## \1/' "../ValleyBall/Legal/$1.md" >> "$3"
}
page Privacy "Privacy Policy" privacy.md
page Terms "Terms of Use" terms.md
