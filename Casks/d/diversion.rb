cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2014"
  sha256 arm:   "6e05744e171388d92b2ec52415beba61a79c5bea0cc75dc4f11e359cbdee0000",
         intel: "ee4883b05d0c0abf86829b9cfea49ca9dcd437c26120e4456cf30c45efeb13b4"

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
