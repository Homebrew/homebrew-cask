cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1893"
  sha256 arm:   "2a13aaae1daa61a7cfc2b5a8474a010615df1464e18641a4ea50f094155dca69",
         intel: "e14cd2680efd55deb167806518c439e6b81e41f62fb73ac9e5a4e412df1c25c2"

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
