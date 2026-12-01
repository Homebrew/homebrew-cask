cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1600"
  sha256 arm:   "8810494d6672e1292691fdfaca50b4aa66eac719717e25904c615c0f74ccc548",
         intel: "9aef8c2e5483cff9492428db9d2c24caf9dceeeae0a637c8e415e482d46ac193"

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
