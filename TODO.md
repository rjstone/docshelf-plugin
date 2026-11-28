# TODO

Open work for the docshelf plugin and the template parts it came with. The layout is documented in
[`AGENTS.md`](AGENTS.md). Done items are removed (the history is in
git).

## Follow-ups from the first build

- [ ] Validate `plugin.json` and `mcp.json` against vendored Agent Plugins 1.0 JSON schemas in
  CI (the generator only checks the config today).
- [ ] Add `agy plugin validate --strict .` (Antigravity) and `hermes plugins validate` to
  `check.yml` once they install on a CI runner.
- [ ] Antigravity's key for an HTTP MCP server (`serverUrl` is a guess) and Gemini's
  (`httpUrl`): confirm before shipping an HTTP server.
- [ ] Example optional parts as a second fixture or a docs page: an agent, a Claude hook with
  `run-hook.cmd`, `hooks/hooks-cursor.json`, an MCP server, `.opencode/plugins/<name>.js`, a
  Pi extension.

## Test before relying on it

Each item names the conflict number in `AGENTS.md` where there is one. Use a throwaway repo made
from the template, one real install per harness.

- [ ] **Cursor**: which wins when both a root `plugin.json` and `.cursor-plugin/plugin.json`
  exist (conflict 9)? superpowers ships only `.cursor-plugin/`, so this is not shown there.
- [ ] **Gemini CLI**: superpowers ships a Claude-schema `hooks/hooks.json` next to
  `gemini-extension.json`, so Gemini tolerates the file. Does Gemini run it, and with what
  variables (conflict 3)?
- [ ] **Codex**: root Agent Plugins `plugin.json` with `extensions.com.openai` vs
  `.codex-plugin/plugin.json` (superpowers' choice). Install both forms (conflict 13), and
  confirm `hooks: {}` stops Codex loading `hooks/hooks.json` (conflict 12).
- [ ] **Copilot CLI and VS Code**: with a root Agent Plugins `plugin.json`, do they still load
  `agents/` and hooks from the Claude layout, or only `skills/`, `mcp.json` and
  `com.github.copilot/` (conflict 1)? superpowers has no root `plugin.json`.
- [ ] **Claude Code**: does `.mcp.json` load with Agent Plugins extras (`$schema`, `type` per
  server)? If yes, `mcp.json` and `.mcp.json` could become one file (conflict 2).
- [ ] **Antigravity**: agents with Claude model names (`model: sonnet`) (conflict 6), and whether
  `agy plugin validate --strict` installs and runs on a CI runner.
- [ ] **Kiro**: does `${PLUGIN_ROOT}` expand in `mcp.json`?
- [ ] **Hermes**: is `.hermes-plugin/` a documented location, or only superpowers' convention?
  Does `hermes plugins install <owner>/<repo>` pick it up ahead of the Agent Plugins form?
- [ ] **opencode**: `opencode plugin add github:<owner>/<repo>` with root `package.json` `main`
  and the `index.js` directory form, on the pinned v2 version (superpowers' pattern).

Settled by superpowers (no test needed):

- Pi installs from the repo root through `package.json` (`keywords: ["pi-package"]`,
  `pi.extensions`, `pi.skills: ["./skills"]`); opencode and Pi share that `package.json`.
- Cursor hooks go in a separate file named by `.cursor-plugin/plugin.json`
  (`hooks/hooks-cursor.json`, `version: 1`, camelCase events, relative command).

## Research

- [ ] **Kimi Code** (`.kimi-plugin/plugin.json`): read its docs for the full field list and
  install command; superpowers uses `skills`, `sessionStart`, `skillInstructions`, `interface`.
- [ ] **Muse** (`.muse-plugin/plugin.json`, `marketplace.json`): find its docs; superpowers uses
  `schemaVersion: 1` and `capabilities` (skills listed by path, hooks as `{id, event, command[],
  timeoutMs}`).
- [ ] **Agent Plugins 1.1** (draft): read the rest of the spec (root `hooks.json`,
  `displayName`, icon) and re-check conflict 4 once it is final.
- [ ] **Cursor**: read `cursor/plugin-template` for anything the reference page left out.
- [ ] Re-check every harness's docs before the first release of the template: several formats
  changed in 2026.

## docshelf (moved from rjstone/agent-skills TODO.md, 2026-11-28)

Numbered so items can be referred to (e.g. "6.2.3"); renumber freely when
items are done.

#### 0. Next: docshelf-build 0.5.0 deferred minors (PR #38 review)

Do these first (the user, 2026-11-23). Script fixes, so a patch bump
(0.5.1).

- [ ] 0.1 `detect` gives no hint when its Doxygen probes get an HTML page
      (a bot check): add a `tried` entry such as "HTML page (site may be
      blocking automated requests)" when `looks_html(body)`
      (`build_detect.py`).
- [ ] 0.2 `build_doxygen.js_value` checks `text.lstrip().startswith("<")`,
      which misses a page starting with a byte-order mark; reuse
      `build_fetch.looks_html` or strip the BOM first.
- [ ] 0.3 A SOURCE with no `objects.inv` and no Doxygen index still says
      only "cannot fetch .../objects.inv: HTTP 404"; add "(no Doxygen index
      either)" to that error (`docshelf_build.py`, `do_plan`).

#### 1. Features

(none open)

#### 2. Dash/Zeal docsets

- [ ] 2.1 Verify where Dash for Windows (Microsoft Store app) keeps docsets
      on a real install, and pin the exact path in `shelf_dash.py` and
      `references/dash-zeal.md` (marked unverified there; discovery searches
      `%LOCALAPPDATA%\Packages\<Kapeli Dash package>\` up to 4 levels deep).
- [ ] 2.3 (low priority) Some docsets' `Info.plist` has a full-text-search
      flag (keys to verify; possibly `DashDocSetDefaultFTSEnabled` /
      `DashDocSetFTSNotSupported`): do such docsets ship a text index `fts`
      could use, and should "not supported" skip indexing? (the user,
      2026-11-16)

#### 3. Rendering

(none open)

#### 4. Full-text search

- [ ] 4.2 Cap index builds on huge docvols and mark the index partial
      (bbsvip/docset-mcp).

#### 5. Agents and docs

- [ ] 5.2 Agent trials as dash-docset ran them (no-skill baseline, Haiku,
      the opencode model set, CLI vs `--mcp`), DevDocs and docsets
      (the user, 2026-11-16).
  - Done 2026-11-17 (0.6.0, one Jinja task, DevDocs, CLI, default effort):
    Haiku x3, Sonnet x1. All found `select_autoescape` and cited the REF.
    After the "First lookup" steps moved near the top of SKILL.md, all ran
    `suggest` and asked the lookup-defaults question; Sonnet also offered
    the `"docvols"` list, Haiku sometimes skips that offer. Accepted: weaker
    models may skip it (the user, 2026-11-17).
  - Done 2026-11-18 (0.7.3, DevDocs node/zig/pony, CLI, Haiku, default
    effort): no-skill 5.5/9, web 7/9, web via MCP 7.5/9, skill 9/9; see
    `docs/trials/2026-11-18-haiku-node-zig-pony/`.
  - Done 2026-11-18 (0.7.3, same trial, `--mcp` only, Haiku, default effort):
    9/9; docshelf calls about 1.6-2.4k tokens per 3 questions against
    3.4-5.6k for the skill; see its "docshelf MCP arm".
  - Done 2026-11-18 (0.8.0, Zig questions, opencode 2.3.0, eight models
    from nemotron-3-super-120b up, prompt not naming the skill): 8/8 answered
    3/3; 7 loaded docshelf, nemotron-3.5-super-vl grepped the cache files;
    see `docs/trials/2026-11-18-opencode-docshelf-zig/`.
  - Done 2026-11-18 (0.8.0, zig/node/pony/HTTP docset, same eight models,
    bubblewrap sandbox): seven answered all four sets; see
    `docs/trials/2026-11-18-opencode-docshelf-sandboxed/`.
  - Still open: a docsets-only trial with more docsets.

#### 6. Deferred review items

- [ ] 6.14 Better recovery for broken docvols (the user, 2026-11-17). 0.7.3
      only skips them with a warning and repair advice (DevDocs: `remove`
      then `install`; docsets: reinstall in Dash/Zeal). Examine: `install`
      re-downloading when index.json/db.json is damaged (today it says "up
      to date"), a `check`/`repair` command, verifying files after download.
      `list` does not warn for a DevDocs docvol whose meta.json entry_count
      masks a corrupt index.json (detecting it needs reading the index).
      When every docvol of a family is unusable, a notes write prints
      "wrote" and then exits 5 (or 2); warn after the write instead. A
      meta.json missing a key gives a cryptic "'slug'; repair with: ..."
      (prefix "unreadable meta.json"). `list` shows an unusable WAL docset
      as "0 entries" (with a warning); say "unusable" in the row instead.

#### 7. Output size

(none open; 7.1-7.7 done in 0.7.4-0.8.2, results in
`docs/trials/2026-11-18-haiku-node-zig-pony/` and
`docs/trials/2026-11-18-opencode-docshelf-sandboxed/`)

#### 8. Import formats (the user, 2026-11-21)

Goal: import more documentation formats into docshelf's own docvol format
(no need to write Dash docsets). Source: Kapeli's docset generation guide,
https://kapeli.com/docsets (read 2026-11-21). Most of its entries are doc
*generators* whose HTML a converter (doc2dash, javadocset, ...) scrapes
into a docset; most generators also write a machine-readable search index
beside the HTML, which is the better import source. The "Index to read"
column is from memory: verify each against real output before building.

| # | Generator | Dash's converter | Index to read instead | Value |
|---|---|---|---|---|
| 1 | Swift DocC | built into Dash | `.doccarchive`: `index/index.json` + RenderNode JSON (needs brotli, see Reference below) | low (no stdlib brotli) |
| 2 | Sphinx / PyDoctor | doc2dash | `objects.inv` (Intersphinx inventory, zlib, stdlib-readable) | high |
| 3 | Javadoc | javadocset | `*-search-index.js` (members, types, packages; JDK 9+) | high |
| 4 | RDoc / YARD | built into Dash | RDoc `search_index.js`; YARD `class_list.html` / `method_list.html` | low-medium |
| 5 | Scaladoc | sbt-dash, mkscaladocset | `searchData.js` (Scala 3) | low-medium |
| 6 | GoDoc | godocdash | none static; scrape HTML or `go doc` | low |
| 7 | ExDoc (Hex) | built into Dash | `search_data-*.js`, `sidebar_items-*.js` | medium |
| 8 | dartdoc | built into Dash | `index.json` | medium |
| 9 | Haddock | built into Dash | Hoogle text database (`--hoogle`) | medium |
| 10 | rustdoc / Cargo | cargo-docset, rsdocs-dashing | `search-index.js` (format changes often; JSON output nightly-only) | medium, fragile |
| 11 | JSDoc | jsdoc-dash-template | `jsdoc -X` JSON (TypeDoc: `--json`) | medium-high |
| 12 | Doxygen | doxygen2docset | tagfile (XML, `GENERATE_TAGFILE`) or XML output | high |
| 13 | any HTML | Dashing, dash-docset-builder | CSS selector -> entry type config (Dashing's `dashing.json`) | high (fallback) |

- [x] 8.1 `objects.inv` importer: done 2026-11-21 as the `docshelf-build`
      skill 0.1.0 (#29) plus docshelf 0.9.0 (#30). Deferred minors from
      its final review: robots.txt 5xx/network counts as allow-all and
      the first `objects.inv` request is not checked against robots.txt
      (0.4.1 checks only its redirect targets); the final file
      swap is not Ctrl-C-safe; `build docs` in a folder with `docs/` is
      taken as a SOURCE; docshelf `remove` cannot remove a damaged built
      docvol; `install` of a built name from the project list prints the
      "installed" note.
- [ ] 8.2 Generic HTML importer driven by CSS selectors, Dashing-style;
      maybe read existing `dashing.json` files.
- [ ] 8.3 Javadoc search indexes.
- [x] 8.4 Doxygen HTML sites: docshelf-build 0.5.0 (`doxygen` type, search
      index or `menudata.js`; spec
      `docs/superpowers/specs/2026-11-23-docshelf-build-doxygen-design.md`).
      GLFW and wxWidgets trials pass
      (`docs/trials/2026-11-23-docshelf-build-doxygen/`).
- [ ] 8.15 Doxygen tagfiles and XML output (local builds), richer than the
      HTML indexes (argument lists, member-of); not in 0.5.0.
- [ ] 8.5 MkDocs `search/search_index.json` (not on Kapeli's list; common
      on current project sites; full text and headings, no API types).
- [ ] 8.6 The rest of the table, by value.
- [ ] 8.7 Map every importer onto Dash's entry types (guide section
      13.5.1) so `types` means the same thing across sources.
- [ ] 8.8 Look at Crawl4AI (https://github.com/unclecode/crawl4ai,
      v0.9.6, 2026-11-20) for fetching docs that have no downloadable
      archive: `pip install -U crawl4ai`, `crawl4ai-setup` (browser),
      `crwl <url> -o markdown`, `crwl <url> --deep-crawl bfs --max-pages N`.
      A heavy, optional dependency (Playwright + Chromium) against the
      stdlib-only policy: keep it outside docshelf's core (a separate
      fetch step whose output docshelf imports) (the user, 2026-11-21).
- [x] 8.9 llms.txt sites: docshelf-build 0.2.0 (every listed page kept in
      full, page cache, per-page `signals`). Live trial 2026-11-21:
      opencode.ai 90 pages (88 built, 2 social links on other hosts
      failed), docs.langchain.com 1,407 pages in a 4-level tree, its
      `build/python.txt` sub-index 240/240 built.
- [x] 8.11 Done in docshelf-build 0.3.0 (`classify`; spec
      `docs/superpowers/specs/2026-11-22-docshelf-build-classify-design.md`).
      Reference-vs-guide classifier for built docvols (both kinds): a
      separate step that reads `pages.<key>.signals` (and the cached raw
      pages) and writes `keep` and `why: "model:<id>"` into the plan, which
      re-planning keeps. Options: cheap thresholds, an embedding classifier
      trained on Sphinx-built role labels, or a decision model. Signal
      spread from the 0.2.0 trial (min / median / max): opencode `words`
      138 / 676 / 22480, `code_ratio` 0 / 0.26 / 0.72, `you_per_1k`
      0 / 7.1 / 57.5; LangChain Python `words` 157 / 1274 / 16478,
      `code_ratio` 0 / 0.33 / 0.90, `you_per_1k` 0.5 / 8.5 / 45.2,
      `signature_lines` 0 / 9 / 236 (the user, 2026-11-21).
- [x] 8.12 docshelf-build llms.txt follow-ups (0.2.0 reviews and trial):
      links to other hosts (discord.gg, x.com) are planned as pages and
      fail; `humans.txt` is followed as a sub-index (0 pages); `.md` retry
      URL ignores a query string; blockquote lazy continuation and a few
      MDX tag heuristics (prefix match on `</Name`, list-continuation
      indented code); duplicated meta/types code in `build_docvol.py`.
      Quadratic emphasis parsing on hostile paragraphs (`build_markdown`).
      Deep nesting recursion is capped only by the per-page convert guard.
      `on*=` attributes and `javascript:` hrefs pass through `_serialize`
      (inert in docshelf's text renderer). A local root listing only
      sub-indexes gives an empty `main_host`.
      Done across 0.3.1 and 0.4.0: index/fetch (other-host pages become
      stubs, `humans.txt` skipped, `.md` retry keeps the query, local-root
      and main-host detection), Markdown (linear emphasis, lazy quotes,
      depth cap, MDX heuristics), HTML/docvol (`on*` attributes and
      `javascript:`/`vbscript:`/`data:` href/src dropped, `_meta`/`_types`
      shared). The slow link regex, a bare line after a fence inside a
      quote, and a table row inside a quote taken as lazy text were fixed
      in 0.4.1 (#37). Still deferred: `xlink:href` and `<object data>` are
      not scheme-checked.
- [ ] 8.10 Finding Sphinx docs for a library: the best way to search for
      a project's `objects.inv` site. Ideas: hosting domains with a search
      API (Read the Docs), or a list of docs-hosting domains to restrict a
      general web search to (`readthedocs.io`, `github.io`, ...); maybe
      PyPI `project_urls` "Documentation" (the user, 2026-11-21, PR #29
      review).
- [x] 8.13 docshelf-build bulk downloads: when a site offers its docs as
      one archive, fetch that once instead of page by page, and have
      `detect` report it (the user, 2026-11-22). Done for the Read the Docs
      "Downloads" HTML zip (discovery is Read the Docs only; unpacking
      handles zip and tar.gz, but other tarballs are not discovered).
- [x] 8.14 Done in docshelf-build 0.4.0: rules-2 (`model:rules-2`) tuned on
      calibration + holdout: agreement 26/26 langchain, 30/30 opencode, no
      reference page stubbed (thresholds: full needs you <= 3 and tables >= 2;
      stub needs you >= 14 and tables <= 1; fewer decided, more review).
      Frozen check on the fresh langchain-ts split (never tuned on): 14 of 62
      decided, 13 agree (0.93), 1 reference page stubbed, 48 left to review
      (2026-11-22).
- Ignore Dash-only extras: `dashtoc`, playground URLs, docset feeds
  (`dash-feed://`), per-docset JavaScript and full-text-search switches.

#### Reference: other docset and DevDocs readers (skimmed 2026-11-17)

Read Zeal's folder, no network:
https://github.com/andreas-mausch/docset-mcp (Rust),
https://github.com/keturn/ZDocsetMCP (Python, MIT),
https://github.com/erno-szabados/zealmcp (Python, MIT, tiny).
Downloads docsets via Zeal's catalog: https://github.com/bbsvip/docset-mcp.
macOS / Dash only: https://github.com/Kapeli/dash-mcp-server,
https://github.com/codybrom/DocsetMCP,
https://github.com/joshuadanpeterson/enhanced-dash-mcp,
https://github.com/Robdel12/doc-fetcher-mcp,
https://github.com/nzrsky/appleref-mcp.
DevDocs-based: https://github.com/maxwhipw/devdocs-mcp,
`@madhan-g-p/devdocs-mcp-server` (npm). Non-MCP: dasht,
`zeal python:pprint` (opens the GUI). Not worth taking from them: HTTP or
Docker transports, talking to the running Dash app, Readability/Turndown
conversion, Apple's DocC format (needs brotli), downloading from Kapeli's
servers.

