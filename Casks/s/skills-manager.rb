cask "skills-manager" do
  arch arm: "aarch64", intel: "x64"

  version "1.47.0"
  sha256 arm:   "9b307e4b6aec8270a88235eb3051f533bdf1db23fb0ce8f6a6baf1c353d19360",
         intel: "999b6beb4ac4c8bbb7bad649cdbf99ae2ad9edd2fd0bd2db0c91733f23407615"

  url "https://github.com/xingkongliang/skills-manager/releases/download/v#{version}/skills-manager_#{version}_#{arch}.dmg"
  name "Skills Manager"
  desc "Manage, sync, and organise AI agent skills across coding tools"
  homepage "https://github.com/xingkongliang/skills-manager"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "skills-manager.app"

  zap trash: [
    "~/.skills-manager",
    "~/Library/Application Support/com.agentskills.desktop",
    "~/Library/Application Support/skills-manager",
    "~/Library/Caches/com.agentskills.desktop",
    "~/Library/Logs/com.agentskills.desktop",
    "~/Library/Preferences/com.agentskills.desktop.plist",
    "~/Library/WebKit/com.agentskills.desktop",
  ]
end
