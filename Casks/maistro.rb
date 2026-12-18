cask "maistro" do
  version "1.5.0"
  sha256 "a3cdcd639edd79f0fc2f12d53f9b8d2e3615cf5012c9a80dcc553fa81685509f"

  url "https://github.com/aviflombaum/maistro/releases/download/v#{version}/mAIstro-#{version}-arm64.dmg"
  name "mAIstro"
  desc "Local inbox for coding agents"
  homepage "https://maistro.avi.nyc/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "mAIstro.app"
  binary "#{appdir}/mAIstro.app/Contents/MacOS/maistro-cli", target: "maistro"

  uninstall quit:   "dev.maistro.app",
            script: {
              executable: "#{appdir}/mAIstro.app/Contents/MacOS/maistro-cli",
              args:       ["unregister"],
              sudo:       false,
            }
end
