cask "maistro" do
  arch arm: "arm64", intel: "x64"

  version "1.2.1"
  sha256 arm:   "20a70e294be4ffcb63ac879521118cde6b6b9f1a6d8799d986ef5c2f5b47730f",
         intel: "8fab612d1bfabafd03f7ff475953673a53ad6f4685a899e692fda9560018f2f5"

  url "https://github.com/aviflombaum/maistro/releases/download/v#{version}/mAIstro-#{version}-#{arch}.dmg"
  name "mAIstro"
  desc "Local inbox for coding agents"
  homepage "https://maistro.avi.nyc/"

  auto_updates true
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
