cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2124"
  sha256 arm:   "88d0cf785553423007294881f21cca822663414102ee2a39321052abbad16f84",
         intel: "3a5fb0a5ebffc2e16143ba27cf180ce3a5ae716207ba79b78f6bc056a20c1dd0"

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
