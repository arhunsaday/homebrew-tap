cask "seiri" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "10f0f51416086da286a700985ce175fb5880b1a54cc4458552442140c78e5806",
         intel: "0e89871f1dd591084f971ed86519d6360a4ef473edf4d4929b7654df82a3a0f0"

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
