cask "skills-manager" do
  arch arm: "aarch64", intel: "x64"

  version "1.49.0"
  sha256 arm:   "eebdc6d16a6d2367c37b9d89234b3fc72fe7b856382f0fc70cc3c4a9f3a910c7",
         intel: "404e1ed581a954d26d378b82f652b45e6ae11b3a0b525386ce37d16824ae53f1"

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
