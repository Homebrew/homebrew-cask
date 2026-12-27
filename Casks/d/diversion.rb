cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2180"
  sha256 arm:   "9f609cd89a8378139fd3a0181720b3f7cfe9441389060d11f13116b98701aaaf",
         intel: "1c36ccd1024dd64161f43b562337591b07eb90bc4f97adec44bdbc9898835412"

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
