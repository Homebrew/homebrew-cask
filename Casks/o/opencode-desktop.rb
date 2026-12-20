cask "opencode-desktop" do
  os macos: "mac", linux: "linux"
  url_arch = on_system_conditional macos: on_arch_conditional(arm: "arm64", intel: "x64"),
                                   linux: on_arch_conditional(arm: "arm64", intel: "x86_64")
  url_ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.6.6"
  sha256 arm:          "88aec3f129d94581ee702eef80a1a8587b14b761280d607eb32827175affca17",
         intel:        "6a7742a3815435487baa1b887aeb101f7fdd219eaa1d141152d6306f28806dd0",
         arm64_linux:  "43da02fedd0d78f187ccd75c190f68d1f69ff118758f210236946202296a3122",
         x86_64_linux: "8728e03bef567b5059a75d419e6b6bb255c49b5ed818fbfe8ea836616e046586"

  on_macos do
    depends_on macos: :ventura

    app "OpenCode.app"

    uninstall quit: "ai.opencode.desktop"

    zap trash: [
      "~/Library/Application Support/ai.opencode.desktop",
      "~/Library/Application Support/co.anomaly.opencode",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ai.opencode.desktop.sfl*",
      "~/Library/Application Support/rune-opencode.stable",
      "~/Library/Caches/ai.opencode.desktop",
      "~/Library/Caches/co.anomaly.opencode",
      "~/Library/Caches/rune-opencode.stable",
      "~/Library/HTTPStorages/ai.opencode.desktop",
      "~/Library/Logs/ai.opencode.desktop",
      "~/Library/Logs/opencode-rune.stable",
      "~/Library/Preferences/ai.opencode.desktop.plist",
      "~/Library/Saved Application State/ai.opencode.desktop.savedState",
      "~/Library/WebKit/ai.opencode.desktop",
    ]
  end
  on_linux do
    app_image "opencode-desktop-linux-#{url_arch}.AppImage", target: "OpenCode.AppImage"

    zap trash: [
      "~/.cache/OpenCode",
      "~/.config/OpenCode",
      "~/.local/share/ai.opencode.desktop",
    ]
  end

  url "https://opencode.ai/files/bin/#{version}/opencode-desktop-#{os}-#{url_arch}.#{url_ext}"
  name "OpenCode"
  desc "AI coding agent desktop client"
  homepage "https://opencode.ai/"

  livecheck do
    url "https://opencode.ai/update/api/latest/desktop/opencode/latest-mac.yml",
        user_agent: :browser
    strategy :electron_builder
  end

  auto_updates true
end
