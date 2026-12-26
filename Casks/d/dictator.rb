cask "dictator" do
  version "1.0,5055"
  sha256 :no_check

  url "https://mac-updates.telegram.org/updates/Dictator.dmg"
  name "Dictator"
  desc "AI agent and dictation tool for Telegram"
  homepage "https://macos.telegram.org/dictator/"

  livecheck do
    url :url
    strategy :extract_plist
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Dictator.app"

  uninstall quit: "org.telegram.agent-harness"

  zap trash: [
    "~/Library/Application Support/AgentHarness",
    "~/Library/HTTPStorages/org.telegram.agent-harness",
    "~/Library/Preferences/org.telegram.agent-harness.plist",
  ]
end
