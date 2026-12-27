cask "diversion" do
  arch arm: "arm64", intel: "amd64"

  version "1.6.2195"
  sha256 arm:   "f3e3ffed3846eb4f33c742c025926a8094dde538fb6afa898d81ba09e0b7ce4c",
         intel: "03e60e3bd6559e2e6b1979d97482130d4b78688ae7b788a11d32e03fb290b471"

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
