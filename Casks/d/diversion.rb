cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2315"
  sha256 arm:   "d1121268dff08464eb913f963b2b3fb67302a7821c9485494cf97e1ef277d83b",
         intel: "26ae1c806ef4a3fbc849685da2d1b53be98652474e5a4ed3908c6ff07215f972"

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
