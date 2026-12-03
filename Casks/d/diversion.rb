cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1656"
  sha256 arm:   "f65064d8cceb3f6280dd1490c5d599bb7c1fc361df49b76939b05b0d9ccbd08c",
         intel: "3bf051bcff3142bc67e06876103bf39d273d1e515749b8b9152f3777ada37ac5"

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
