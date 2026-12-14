cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1858"
  sha256 arm:   "c0c6b9464f87fa2a8c01a58aff3eed86c823b69a8bd8ac0202760464cb6d1f99",
         intel: "aed22722df4a4d99994cc6d30808749812674b65d62cb6935e188747641010b5"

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
