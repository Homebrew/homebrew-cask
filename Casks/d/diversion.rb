cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1977"
  sha256 arm:   "0e0743f76d2896bf146dae3c6c3e10588b7bf04c689df8268b9eb64d10c9b8d9",
         intel: "9dcb41e689aedd470d65797e3ca10b163d1978f4cfc98851ceb2b34a2c2fa33e"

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
