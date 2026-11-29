cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1552"
  sha256 arm:   "d3d6502647e8949e7ff213ae26cc9e100d727a25154488123b18741ec07d27f0",
         intel: "b70bf0cdbe495d79997141799b3e74b99fc80a6faf9625146b1a86be7fda6e97"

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
