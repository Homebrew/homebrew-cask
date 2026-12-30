cask "openmausbot" do
  arch arm: "arm64", intel: "x64"

  version "0.1.227"
  sha256 arm:   "5748aa4f0da84f7007ae1ccff3c5875c26705972575debd58f62f929daba585b",
         intel: "35f7b67341fcb22af5c626a5ca815144b78e69eaf8e496428b755b9bb2a4e94a"

  url "https://github.com/milind-soni/OpenMausBot/releases/download/v#{version}/OpenMausBot-#{version}-#{arch}.dmg"
  name "MausBot"
  name "OpenMausBot"
  desc "Local-first chat app for running a team of AI agents"
  homepage "https://mausbot.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :monterey

  app "OpenMausBot.app"

  uninstall quit: "com.openmausbot.app"

  zap trash: [
        "~/.openmausbot-companion",
        "~/Library/Application Scripts/993D98NH4J.com.openmausbot.app.widgets",
        "~/Library/Application Scripts/com.openmausbot.app.widgets",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.openmausbot.app.sfl*",
        "~/Library/Application Support/openmausbot",
        "~/Library/Caches/com.openmausbot.app",
        "~/Library/Caches/openmausbot-updater",
        "~/Library/Containers/com.openmausbot.app.widgets",
        "~/Library/Group Containers/993D98NH4J.com.openmausbot.app.widgets",
        "~/Library/HTTPStorages/com.openmausbot.app",
        "~/Library/Logs/openmausbot",
        "~/Library/Preferences/com.openmausbot.app.plist",
        "~/Library/Saved Application State/com.openmausbot.app.savedState",
        "~/Library/WebKit/com.openmausbot.app",
      ],
      rmdir: "~/.openmausbot"
end
