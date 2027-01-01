cask "treemap" do
  arch arm: "arm64", intel: "x64"

  version "2027.1.0"
  sha256 arm:   "acfe4c3e362bcf2f3700021a19bb055d2549cca8979865e0e6ce68d25d8d044d",
         intel: "03ca89041ece81e716d857fab90433ce6076be8d176a92bfaa76e7dd7b0d8350"

  url "https://www.treemap.com/installers/treemap-#{version.dots_to_underscores}-mac-#{arch}.dmg"
  name "TreeMap"
  desc "Interactive visualisation of hierarchical data as treemaps"
  homepage "https://www.treemap.com/"

  livecheck do
    url "https://www.treemap.com/installers/releases.json"
    strategy :json do |json|
      json["releases"]&.filter_map do |release|
        release["version"] if release["channel"] == "stable"
      end
    end
  end

  auto_updates true
  depends_on :macos

  app "TreeMap.app"

  zap trash: [
    "~/Library/Logs/TreeMap",
    "~/Library/Preferences/com.treemap.app.plist",
    "~/Library/Preferences/com.treemap.compose.plist",
  ]
end
