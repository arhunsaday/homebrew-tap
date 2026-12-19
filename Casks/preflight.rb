cask "preflight" do
  arch arm: "arm64", intel: "x64"

  version "0.3.1"
  sha256 arm:   "beb6b780f4c8becc9bc476d814ec21fe63eeec01cec9b272f037a369156f6268",
         intel: "c7908365a1a623821c96d2c841bf42f72ec8aa42e2df9a71d2157399058494d7"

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
