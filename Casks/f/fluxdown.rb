cask "fluxdown" do
  arch arm: "arm64", intel: "x64"

  version "0.6.10"
  sha256 arm:   "b52479a5ec44d5baf0065bbf88e776bcabeef352197c314e5d831be8592fbd9b",
         intel: "cbeba53da9065be651cb326b3ffd9d9827107e151c012efe93db02bc2aabf1b3"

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
