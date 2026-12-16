# Homebrew tap of gyan-sharma

## Sprucio

[Sprucio](https://gyan-sharma.github.io/sprucio/) is a free Mac app that shows and controls everything that runs and takes space on a developer's Mac: ports, processes, Docker, databases, memory, disk, AI tools, git repos and more.

```bash
brew install --cask gyan-sharma/tap/sprucio
```

Sprucio is not notarised by Apple. If macOS blocks the first launch, open System Settings, Privacy and Security, and choose Open Anyway.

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
