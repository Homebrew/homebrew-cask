cask "kition" do
  arch arm: "arm64", intel: "x64"

  version "0.2.2027010117"
  sha256 arm:   "bf0c4af0db407de635cf791e21b329c501c2380defba393d2e32a87874de32d4",
         intel: "f5c48805681a0968cd51c479f8f8861406b3c25e8c9d8137fffc5579568fe34c"

  url "https://github.com/KitionAI/kition/releases/download/v#{version}/Kition-#{version}-macos-#{arch}.dmg"
  name "Kition"
  desc "Office and design suite with built-in AI agents"
  homepage "https://kition.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Kition.app"

  uninstall quit: "com.kition.desktop"

  zap trash: [
        "~/.kition/desktop",
        "~/.kition/kits/host.json",
        "~/Library/Application Support/Kition/data",
        "~/Library/Application Support/Kition/installation.json",
        "~/Library/Application Support/Kition/kition.desktop.state.v1.json",
        "~/Library/Application Support/Kition/kition.desktop.state.v1.lock",
        "~/Library/Application Support/Kition/open-windows",
        "~/Library/Application Support/Kition/secrets",
        "~/Library/Application Support/Kition/view-state",
        "~/Library/Application Support/Kition/workspace-window-profiles",
        "~/Library/Application Support/Kition/workspaces.json",
        "~/Library/Caches/com.kition.desktop",
        "~/Library/Caches/Kition",
        "~/Library/Logs/Kition",
        "~/Library/Preferences/com.kition.desktop.plist",
        "~/Library/WebKit/com.kition.desktop",
      ],
      rmdir: [
        "~/.kition",
        "~/Library/Application Support/Kition",
      ]
end
