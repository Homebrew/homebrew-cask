cask "fluxdown" do
  arch arm: "arm64", intel: "x64"

  version "0.6.11"
  sha256 arm:   "a4188d4ecfa975933668cdb5ae4103f7e2b585715bbce2b890ce3bd72e0016af",
         intel: "88793b80a461a6dfbab189e55225232cf6730d43de7b49a6e80bae7d70e8fa99"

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
