cask "timelet" do
  version "1.1.1"
  sha256 "be7b9c3dd1aa6642c78c9760fe2d01b2adaa294a556264a9f73bbdefb0e4f55e"

  url "https://github.com/arhunsaday/timelet/releases/download/v#{version}/Timelet-#{version}.dmg"
  name "Timelet"
  desc "Time tracker that asks instead of making you remember"
  homepage "https://github.com/arhunsaday/timelet"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Timelet.app"

  zap trash: [
    "~/Library/Application Support/Timelet",
    "~/Library/Preferences/com.timelet.app.plist",
  ]
end
