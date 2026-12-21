cask "cloud-cost-map" do
  version "1.2.2"
  sha256 "8b25e66d976cac138878ae946da71e6027622bcca0a297162f6e54f98fb1561c"

  url "https://github.com/arhunsaday/cloud-cost-map/releases/download/v#{version}/Cloud-Cost-Map-#{version}.dmg"
  name "Cloud Cost Map"
  desc "See where your cloud money goes"
  homepage "https://github.com/arhunsaday/cloud-cost-map"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Cloud Cost Map.app"

  zap trash: [
    "~/Library/Application Support/Cloud Cost Map",
    "~/Library/Preferences/app.cloudcostmap.CloudCostMap.plist",
  ]
end
