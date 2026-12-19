cask "opencode-desktop" do
  os macos: "mac", linux: "linux"
  url_arch = on_system_conditional macos: on_arch_conditional(arm: "arm64", intel: "x64"),
                                   linux: on_arch_conditional(arm: "arm64", intel: "x86_64")
  url_ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.6.4"
  sha256 arm:          "c78ddc0d21a18069bd50035165b42deb6e7e720f1671c1f8b90b49dce80d8caf",
         intel:        "e7939b6e8ce21b4414a0f164d6696d07f1fbe231b9c5e301ce5e6b1a39752856",
         arm64_linux:  "aed3d28e49ebb41a929487f981f7a2c09f11bb3ba7db2bd9e5d3c618a791f45c",
         x86_64_linux: "d6b4f818d97206387fb30793ceb13790d2a53bb246ffa5afcfdd3f17636ef53a"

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
