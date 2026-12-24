cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2130"
  sha256 arm:   "f11016cb6b301c3ed2d2e7aecebaa9ffc5fc7285d929f009eb38880910367576",
         intel: "777d93ed72c9e4828e6dd38a8233ddd96c4536640fbdd3ff8f14aceedd8fc5c6"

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
