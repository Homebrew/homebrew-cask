cask "opencode-desktop" do
  os macos: "mac", linux: "linux"
  url_arch = on_system_conditional macos: on_arch_conditional(arm: "arm64", intel: "x64"),
                                   linux: on_arch_conditional(arm: "arm64", intel: "x86_64")
  url_ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.6.5"
  sha256 arm:          "1a790eb7b5a2cbb5814edeb472296e6a45e827c03077b6d828db607d24fa46ca",
         intel:        "8b6d93302def030d0ea03722955dddd8991dd8561ace4a9293e2264ea5d1dc7c",
         arm64_linux:  "430b69e7d6125eb5d14fcb0b2dbae6ca35bf1f42318137d6cdcde6adad08a117",
         x86_64_linux: "28544d0d18b3bc18c150c3e2d1e7bc145789f92769548f46f46ebcd8960f5c06"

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
