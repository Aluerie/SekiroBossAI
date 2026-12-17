# 📝 TODO

## 🔗 Links to SekiroNotes

The AI pages link to their SekiroNotes guides by URL, so `mkdocs build` no longer catches one that breaks when a guide is renamed or moved.

- [ ] Write a small check that collects the `https://aluerie.github.io/SekiroNotes/...` links in `docs/` and tests that each page exists, against a local SekiroNotes build or the live site.
- [ ] Armored Warrior has no guide in SekiroNotes to link to.

## ✏️ Move names

- [ ] Go through every boss and rename moves to what players call them (Gyoubu's A12 is "Kayak"): `"n"` in the act, in `docs/assets/bossai/cXXXX.json`.
