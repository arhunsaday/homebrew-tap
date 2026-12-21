cask "cloud-cost-map" do
  version "1.1.0"
  sha256 "6c13fe9b56e0727bb1062c89c6fc8faac8b8b2bef18834ab093cd7a62699d9a0"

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
