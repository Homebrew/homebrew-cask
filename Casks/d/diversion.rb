cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1627"
  sha256 arm:   "3061293b53146eea1a8f3069b350feeda353376f1efc870cb75b59babd1e84ab",
         intel: "9133bfa5c542498082669f3ed20aa4b6f7adb93d41c8033a7773f5d6af97d933"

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
