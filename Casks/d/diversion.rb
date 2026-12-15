cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1880"
  sha256 arm:   "1f7c32b563c4b3df96b9e482b5b83325c46d66c1ddf28d9a165046893b31c72f",
         intel: "74ac83e5439864d3ee06a6d305cfff451f27d6870c6af0e28b87277979892152"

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
