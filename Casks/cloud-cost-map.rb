cask "cloud-cost-map" do
  version "1.1.1"
  sha256 "3d83431b8eebe6a650c8eec6ddaf4c25b5bfe17dd87d99dbfb8ebaba51b5f6df"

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
