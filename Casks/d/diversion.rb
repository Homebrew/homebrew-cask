cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1831"
  sha256 arm:   "ff76dd827cacdccd5640418d4615dc02712864cdcdd7fa95b63242b570f912d8",
         intel: "2db19ee8e8d4bbac3f259eb59e91537030531ce9340679c1363b29cf3862bad4"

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
