cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2272"
  sha256 arm:   "60372c85057542702929a20431b44466f9e8566bea4c1d41e7c9bddd1d425953",
         intel: "45959cb279c6d4786b8a1afac95115b5933a9e958d97f12c6d046ef1974a387c"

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
