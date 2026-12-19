cask "preflight" do
  arch arm: "arm64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "f6150907ffec75e500672ac2d5d096170bd44f37255a5286727ed217e47693b2",
         intel: "f9438848385da3b9e53938b94c48fa6cde62d416941e2409f143fd82c0a303e0"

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
