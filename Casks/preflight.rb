cask "preflight" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "e298a016081511af1d6da4b22ce831ef1c1ffa97497a4f68540efa226ad515db",
         intel: "1f7fd20ea4eebec00fcce3a48d3e993b6b5f736350258d4b4e62d5341307ad4e"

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
