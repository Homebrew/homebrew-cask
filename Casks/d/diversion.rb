cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1782"
  sha256 arm:   "510412b094f3fea9f7748cb823de690f85ca38516ce8eb6a14466edc431b3bb8",
         intel: "373e045e96f6bdfcf26ba320977c815df1f28b0961c5572768dea55915a3412d"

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
