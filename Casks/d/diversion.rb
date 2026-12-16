cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1912"
  sha256 arm:   "b5c0a23997406f0ee2dc1308a1eefa2984af9036ae9a67e98473e01449b7afb9",
         intel: "88127d71e754dc26c43fdddfd722ece4e3ccf1553cfacab27cd3de3208bd817f"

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
