cask "skills-manager" do
  arch arm: "aarch64", intel: "x64"

  version "1.50.0"
  sha256 arm:   "bc45bac30fed9e63293c50407c5320fcb290a2dbd5b7bc2cbd37b2228c377275",
         intel: "5dd9e34f9034b548a9c26cd603805c437b6b2621c5d796eb6099a6b09cfc4a36"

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
