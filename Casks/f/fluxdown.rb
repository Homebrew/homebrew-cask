cask "fluxdown" do
  arch arm: "arm64", intel: "x64"

  version "0.6.13"
  sha256 arm:   "dc04116c5604f38cde9152f922b74cb85f1403f7e4e1957d264f342761d44f25",
         intel: "d69db937d0d86fc309f1f59413a5555f713cbf149b041ea015bbb6a2611d4e10"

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
