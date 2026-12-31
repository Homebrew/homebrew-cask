cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2289"
  sha256 arm:   "ff123c73c31d9e630b0e88e169816028c724396edf12f99f7bca05816e782bc5",
         intel: "c965c19ca9ed2589775c9e733397b30fd8c038a99b506b046831b3e64711d1e6"

  url "https://get.diversion.dev/update/dv/v#{version}/darwin-#{arch}.gz"
  name "Diversion CLI"
  desc "Cloud-native version control CLI and agent"
  homepage "https://www.diversion.dev/"

  livecheck do
    url "https://get.diversion.dev/update/dv/darwin-arm64.json"
    strategy :json do |json|
      json["Version"]&.sub(/^v/, "")
    end
  end

  depends_on :macos

  binary "darwin-#{arch}", target: "dv"

  uninstall launchctl: "diversion.dv.agent"

  zap trash: [
    "~/.diversion",
    "~/Library/Caches/diversion",
    "~/Library/LaunchAgents/diversion.dv.agent.plist",
  ]
end
