cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1745"
  sha256 arm:   "39f10009df0aa5a90d89a5f745e094ba2102af990173a77ce1f334850cd1d082",
         intel: "b2e1d0086ee39cdda218d59e8290db49daec9a6bf7ee5bbf6f06c585c300a271"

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
