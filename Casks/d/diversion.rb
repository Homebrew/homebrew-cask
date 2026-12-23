cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2090"
  sha256 arm:   "18e4651122d43272432a975ca4da853931bc95a21d1bc01d484d3e7aafdf9a86",
         intel: "b7cf4468b9b95a2b4cc972ec2dca97b77d33c8907db54b565afbb73b1b6b9e5e"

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
