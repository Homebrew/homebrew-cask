cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2059"
  sha256 arm:   "d285f252d4ac9bcf3a39ed59939eb7e2b05520cea4ea55f582ba61872f999acb",
         intel: "1382e29f3b6b8d8a5460bcb636cc5a24a94f47893577ad19872726d29e2fc13f"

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
