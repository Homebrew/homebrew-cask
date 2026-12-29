cask "opencode-desktop" do
  os macos: "mac", linux: "linux"
  url_arch = on_system_conditional macos: on_arch_conditional(arm: "arm64", intel: "x64"),
                                   linux: on_arch_conditional(arm: "arm64", intel: "x86_64")
  url_ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.7.0"
  sha256 arm:          "13206f01848cc72b965d19f7ff93077053b34da128ca3336637c99cdcbf37ab1",
         intel:        "9918b1e59f8ecbe65948eeff0ae137476213b443b716a531baa19f88e6008126",
         arm64_linux:  "8aeec39061d7457595aff2811f65bc537109748bf6b3c2e570646430a5f8e278",
         x86_64_linux: "bf80fa62dc8aef90b86a9a189191d04966c336b876e3bb938e2b1df5b335f96f"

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
