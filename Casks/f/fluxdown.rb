cask "fluxdown" do
  arch arm: "arm64", intel: "x64"

  version "0.6.14"
  sha256 arm:   "8e53aa8a9aa58d21c14cf1bdc033702251784a604e3bc14168af4ffc4b35d8b4",
         intel: "580b5b3ca8e1b2fcd77bfa482ed023e89fb084b8345e4808d7ea4a9f59e5aa4c"

  url "https://github.com/zerx-lab/FluxDown/releases/download/v#{version}/FluxDown-#{version}-macos-#{arch}.dmg"
  name "FluxDown"
  desc "Multi-protocol download manager"
  homepage "https://fluxdown.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "FluxDown.app"

  uninstall quit: [
    "com.fluxdown.app",
    "com.fluxdown.app.agent",
  ]

  zap trash: [
    "~/Library/Application Support/dev.zerx.FluxDown",
    "~/Library/Application Support/dev.zerx.fluxdown",
    "~/Library/Application Support/fluxdown",
    "~/Library/LaunchAgents/dev.zerx.fluxdown.desktop.plist",
    "~/Library/Preferences/com.fluxdown.app.agent.plist",
    "~/Library/Preferences/com.fluxdown.app.plist",
    "~/Library/Saved Application State/com.fluxdown.app.savedState",
  ]
end
