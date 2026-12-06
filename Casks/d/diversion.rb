cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1686"
  sha256 arm:   "729e05f354eb6b384430a1059ad0b3691ed84ade7145c4bdd3f7cd5d1dc0c79a",
         intel: "c9b73489f934e2c44fe98c562b69f8e8dc455957e6938f0481ac79bdeb082b02"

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
