cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2252"
  sha256 arm:   "bcf7688825e0087ee2c5d0f0ad9af384cd143900d4ba5a9c34071eff211896fd",
         intel: "2780547867c11233beb33706c83f00f308fe1544c6c688d78f8f95c4e7c1e9be"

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
