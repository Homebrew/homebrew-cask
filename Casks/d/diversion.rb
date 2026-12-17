cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1945"
  sha256 arm:   "103c366c9ede8e379c13b41da9c7cecf13c39cc94b6baa9d01776a7645c5b7b1",
         intel: "ff8ae41a784094d8b788b37046ca8009ab43b840cb63e98218e51542240ec6c6"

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
