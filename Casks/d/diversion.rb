cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1653"
  sha256 arm:   "8b7bfc90847f9194ff8a7f452795b411c42b0aef80faa0448219690216c3c87c",
         intel: "4aff5c20047a950d7b7f80c1f22dad9f7a7b14b780978b4f28daf31547912781"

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
