cask "dictator" do
  version "5055"
  sha256 "d0a73de165d094b76c1953dac739069439da5e2f6b55d5a6a02aad24757d1ce7"

  url "https://mac-updates.telegram.org/updates/Dictator-#{version}.dmg"
  name "Dictator"
  desc "Telegram AI agent and dictation tool"
  homepage "https://macos.telegram.org/dictator/"

  livecheck do
    url "https://t.me/s/dictator_release"
    regex(/Dictator[._-]v?(\d+)\.app\.zip/i)
    strategy :page_match
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Dictator.app"
  binary "#{appdir}/Dictator.app/Contents/Helpers/dictator"

  uninstall quit: "org.telegram.agent-harness"

  zap trash: [
    "~/Library/Application Support/AgentHarness",
    "~/Library/HTTPStorages/org.telegram.agent-harness",
    "~/Library/Preferences/org.telegram.agent-harness.plist",
  ]
end
