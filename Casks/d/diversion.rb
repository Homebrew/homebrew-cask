cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1843"
  sha256 arm:   "1303369e37cee7959ba7c91624ee5ccda8fc2dc464676b475b89c735919a3e37",
         intel: "27d6855a3fd8a76a3df0aa4f2f1f6e2f7396a0c344fac483e237d919b63dae0d"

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
