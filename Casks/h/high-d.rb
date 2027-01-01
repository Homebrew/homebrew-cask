cask "high-d" do
  arch arm: "arm64", intel: "x64"

  version "2027.1.0"
  sha256 arm:   "9ff76fd46bdc258180fa6f43d47104de7bca1e5c4b7421633a67bffafb6bccd3",
         intel: "19cb7b14bea758128b64d97baead2e6cbccb57410441d09fd02dcc9e4d3c80c7"

  url "https://www.high-d.com/installers/high-d-#{version.dots_to_underscores}-mac-#{arch}.dmg"
  name "High-D"
  desc "Interactive analysis of multivariate data with parallel coordinates"
  homepage "https://www.high-d.com/"

  livecheck do
    url "https://www.high-d.com/installers/releases.json"
    strategy :json do |json|
      json["releases"]&.filter_map do |release|
        release["version"] if release["channel"] == "stable"
      end
    end
  end

  auto_updates true
  depends_on :macos

  app "High-D.app"

  zap trash: [
    "~/Library/Logs/High-D",
    "~/Library/Preferences/com.high-d.app.plist",
    "~/Library/Preferences/com.high-d.compose.plist",
  ]
end
