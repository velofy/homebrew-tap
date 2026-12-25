# velofy/homebrew-tap

Homebrew tap for the Mac apps of [Velofy](https://velofy.co/). Start with [Fastdive](#fastdive).

```sh
brew tap velofy/tap
brew trust velofy/tap
```

Homebrew 7.0 will not load a cask from a third-party tap until the tap is
trusted, so the second line is required once. Skipping it gives
`Refusing to load cask velofy/tap/fastdive from untrusted tap velofy/tap`.

## Trusting the tap

Homebrew asks you to trust a third-party tap before it will load a cask from
it. That gate is deliberate and it applies to everything here:

```sh
brew trust --cask velofy/tap/fastdive   # just this one cask
brew trust velofy/tap               # or the whole tap
```

These casks install apps that are not notarised by Apple, and
they clear the quarantine flag after installing so the first launch works
without the Control-click dance. That is the trade worth being explicit about:
you are trusting the source directly rather than trusting Apple's review of it.

## Fastdive

A voice companion that sees your screen and does what you say.
[Source](https://github.com/velofy/fastdive) · [Site](https://fastdive.velofy.co/).

```sh
brew install --cask velofy/tap/fastdive
```

Apple silicon. Needs macOS 26 (Tahoe) or later.

## Troy

A browser an agent can actually read and drive. Real Chromium under its own
chrome, with refusals enforced in code and a debugging port an agent can attach
to. [Source](https://github.com/velofy/troy) · [Docs](https://velofy.co/troy/).

> The cask still points at Troy 0.1.5, whose files are gone, so it does not install today. Until it is
> updated, take [Troy 1.1 from its releases](https://github.com/velofy/troy/releases/latest).

Apple silicon and Intel, picked automatically. Needs macOS 12 (Monterey) or later.

## Pawse

The pomeranian that makes you take breaks.
[Source](https://github.com/velofy/pawse) · [Docs](https://velofy.co/pawse/).

```sh
brew install --cask pawse
```

Apple silicon and Intel, from one universal DMG. Needs macOS 11 (Big Sur) or later.

## Updating

```sh
brew update && brew upgrade --cask fastdive
```

## License

The casks here are MIT. Each app carries its own licence in its own repository.

Made by [Velofy](https://velofy.co/). Co-founder: [Anish Kr Singh](https://anishfyi.com/).
