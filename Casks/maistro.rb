cask "maistro" do
  version "1.3.2"
  sha256 "6f85f5245dfe8d4becfcbb25825b60083e115ed47a2d26cff018e61169f85121"

  url "https://github.com/aviflombaum/maistro/releases/download/v#{version}/mAIstro-#{version}-arm64.dmg"
  name "mAIstro"
  desc "Local inbox for coding agents"
  homepage "https://maistro.avi.nyc/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "mAIstro.app"
  binary "#{appdir}/mAIstro.app/Contents/MacOS/maistro-cli", target: "maistro"

  uninstall quit:   "dev.maistro.app",
            script: {
              executable: "#{appdir}/mAIstro.app/Contents/MacOS/maistro-cli",
              args:       ["unregister"],
              sudo:       false,
            }
end
