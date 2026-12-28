cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2203"
  sha256 arm:   "8b83e9a81e9f1f28660b986ab133eed9e0a8ddb49ea62b9982018e5390d1b85c",
         intel: "1d446a59d00ccbf3a8fadbcddfe1b54c5d179b1bb7127ff6944dd906074d2cc0"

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
