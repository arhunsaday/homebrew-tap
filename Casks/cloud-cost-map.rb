cask "cloud-cost-map" do
  version "1.2.3"
  sha256 "f6b2912755e4c86e8eca618454b7d900d48cb0191ffc4e7fadef869ed365f09c"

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
