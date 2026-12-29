cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2225"
  sha256 arm:   "7c9b946bdbc872a653afadc896378faffcbe54157f32b391c140e1af89c4fa63",
         intel: "cb8fb7fb4e4a5e9eec0b80e0c562b86b34e64f88b1720ab169d2988b83ced49e"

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
