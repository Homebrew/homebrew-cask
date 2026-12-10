cask "fluxdown" do
  arch arm: "arm64", intel: "x64"

  version "0.6.12"
  sha256 arm:   "1826341d7866da16e20638fc543bbee5f28ec9657c0f2e5db215ffb1544e3add",
         intel: "fb09745bc6c1ffb4c8a0efda44f95266dba5c662cccd2b08a39457cd7af7d285"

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
