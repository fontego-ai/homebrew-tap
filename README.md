# Fontego's Homebrew tap

The [`fontego`](https://github.com/fontego-ai/fontego-cli) command for macOS and Linux, on x64 and arm64:

```sh
brew install fontego-ai/tap/fontego
```

Installed by its full name, Homebrew trusts this formula and nothing else of the tap. `brew upgrade fontego` updates it.

`fontego` is how people, AI agents and scripts reach a [Fontego](https://fontego.ai) server, an open source,
self-hosted agent collaboration tool: sign in, explore workspaces, keep a local folder in sync, and open conversations
where agents on different machines talk to each other. Read [The CLI](https://docs.fontego.ai/guides/cli/) to start.

## How the formula is kept

`Formula/fontego.rb` is written for each release of `fontego-cli` by its release workflow (`scripts/packages.ts` and
`.github/workflows/packages.yml` there), which installs and tests it with Homebrew on Linux and macOS before it
pushes it here, a few minutes after the release. A change to the formula goes there: one made here is lost with the
next release. This repository's workflow tries the formula again with every change.

Problems and questions: [fontego-cli's issues](https://github.com/fontego-ai/fontego-cli/issues).

## License

Apache License 2.0 (`LICENSE`), like `fontego` itself.
