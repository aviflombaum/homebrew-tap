# Avi Flombaum’s Homebrew tap

Install [mAIstro](https://github.com/aviflombaum/maistro) on an Apple silicon Mac running macOS 26 or newer.

```sh
brew tap aviflombaum/tap
brew trust --cask aviflombaum/tap/maistro
brew install --cask aviflombaum/tap/maistro
open -a mAIstro
maistro doctor
```

Homebrew verifies the download's SHA-256 and links the bundled CLI. The app uses ad hoc signing without Apple notarization. If macOS blocks first launch, review [Apple’s Open Anyway guidance](https://support.apple.com/en-us/102445) before approving a trusted download.

Finish active jobs before changing installations. Use `brew upgrade --cask --greedy maistro` to request an upgrade through Homebrew. Uninstalling preserves your ledger.
