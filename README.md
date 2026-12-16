# Homebrew tap of gyan-sharma

## PPTForge

[PPTForge](https://gyan-sharma.github.io/pptforge/) is PowerPoint as code: a script becomes a real, editable `.pptx` file.

```bash
brew install gyan-sharma/tap/pptforge
```

This installs the `pptforge` command, with Node.js:

```bash
pptforge build deck.mjs        # runs a deck script, which can import 'pptforge' without npm install
pptforge preview deck.pptx     # one PNG for each slide, made with LibreOffice and Poppler
pptforge init                  # copies the dummy brand folder into your project
pptforge brand-check           # checks brand.json: colors, logos and the contrast of text pairs
pptforge skill                 # copies the skill for AI agents to .claude/skills/pptforge
```

To use PPTForge as a library in a project, install it with npm instead: `npm install pptforge`.

Update with `brew upgrade pptforge`.
