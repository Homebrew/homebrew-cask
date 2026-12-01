cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.1605"
  sha256 arm:   "61ec6fe84853a00a7a6aac3464019f948133fcc7151babee6175b86cb8a216f1",
         intel: "debfd4f99dc2159894e4fdc8200981198e630ac02e6d72647743f09978c04cf3"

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
