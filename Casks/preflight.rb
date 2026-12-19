cask "preflight" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "082be4362ed4946b90fc29f86e37a15d8cdc761435fe15e847af8ec739f6f8e5",
         intel: "0d7db01b976e46a72221bb17127969d7534eb293afbc1c7d1bf26e9003064b27"

  url "https://github.com/arhunsaday/preflight/releases/download/v#{version}/Preflight-#{version}-mac-#{arch}.dmg"
  name "Preflight"
  desc "Visibility and control for AI coding setups, desktop app and CLI"
  homepage "https://preflight.arhun.fr/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "preflight-app"
  depends_on formula: "arhunsaday/tap/preflight-cli"
  depends_on macos: :ventura

  app "Preflight.app"

  zap trash: [
    "~/Library/Application Support/Preflight",
    "~/Library/Caches/dev.preflight.desktop",
    "~/Library/Caches/dev.preflight.desktop.ShipIt",
    "~/Library/Preferences/dev.preflight.desktop.plist",
    "~/Library/Saved Application State/dev.preflight.desktop.savedState",
  ]
end
