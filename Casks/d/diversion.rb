cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1635"
  sha256 arm:   "7099a95413b4638cc4e22c4e6549994d7653ae2a4fe4ed6686e74243e4ed1d47",
         intel: "4b6b2cd62a21d63141a0bff846efe25e18690970cf7b7a87c23d29bfd7e78311"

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
