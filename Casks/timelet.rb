cask "timelet" do
  version "1.1.0"
  sha256 "37ac5d363f79eca29d4b9e6d03879b6e7705e2c9d531095210303e5921b3b979"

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
