cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1533"
  sha256 arm:   "7cf20425709723ed6ec89a855817d3d58e91714105ecefcf39b1c33266a6c469",
         intel: "75a244cdfe6c766e5b560810a2c9a51301a645d475704844a99700577a123ea1"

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
