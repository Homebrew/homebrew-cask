cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1571"
  sha256 arm:   "9e18d2d6a0322f9027a20532ed7551819d5744e64c526ea45ad7bf78f70ea0fd",
         intel: "00561dbbca76d69177df2375eb4a12ef240f20c1364914081bfe080ef2cc124a"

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
