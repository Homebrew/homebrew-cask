cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1560"
  sha256 arm:   "128ae9fdacfee4e0ac82c98307fb3eed2b83a32a91e1a11638245ee56037094f",
         intel: "350fcfc92158ee6bba1b96e1443fc5d13f3ea1797cff37d1714ffecde191c460"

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
