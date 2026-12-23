cask "opencode-desktop" do
  os macos: "mac", linux: "linux"
  url_arch = on_system_conditional macos: on_arch_conditional(arm: "arm64", intel: "x64"),
                                   linux: on_arch_conditional(arm: "arm64", intel: "x86_64")
  url_ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.6.7"
  sha256 arm:          "b2a4ae8edd7df5692b5a5550aed2f7fd7307be54ec7cff7daf91d3514c3afdb6",
         intel:        "e0cbd668d3f36ae31fb0d74107ea8edbb35def100cf58041bb19ae0a55ac0541",
         arm64_linux:  "a58ad58ba092e8d37c2bced52ab8c5656b278c80474bef8451e3c95a258fced9",
         x86_64_linux: "fb4107af00a74399028f8f3c12e747001c5897c6a40dba08a877c0fd96a276c2"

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
