cask "seiri" do
  arch arm: "arm64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "f0e555b0fb57460e99ada47569aaea0a4088a6f92d81983a42e2089e000b5ff8",
         intel: "56d1a8bde4b5dced006863bedea69f7f9e1ee2715c97d493602b4859a6906b51"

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
