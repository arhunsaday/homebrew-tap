cask "seiri" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "8d272fbee7003ef8b6b66b5c1c6a1f0bda8d1dbaf8a371869031ba0d10c07654",
         intel: "8f40a9793dc7122a47aa078610695f3fe871cd3e3b87117259f772a1321fbabd"

  url "https://github.com/arhunsaday/seiri-releases/releases/download/v#{version}/Seiri-#{version}-#{arch}.dmg"
  name "Seiri"
  desc "Capture anything in seconds, find it without filing"
  homepage "https://seiri.cc/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Seiri.app"

  zap trash: [
    "~/Library/Application Support/Seiri",
    "~/Library/Caches/@seiridesktop-updater",
    "~/Library/Caches/cc.seiri.desktop",
    "~/Library/Caches/cc.seiri.desktop.ShipIt",
    "~/Library/Logs/Seiri",
    "~/Library/Preferences/cc.seiri.desktop.plist",
    "~/Library/Saved Application State/cc.seiri.desktop.savedState",
  ]
end
