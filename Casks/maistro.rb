cask "maistro" do
  version "1.4.0"
  sha256 "30631a38c3d84afe446262905d456a8e1311fd7479076c0c7226f01e39e650d2"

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
