cask "tldraw" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "mac", linux: "linux"
  arch_end = on_system_conditional macos: "universal", linux: arch
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "1.27.0"
  sha256 arm:          "813e0a5c0de710552b8d4a18c20537f21257e22ef09db96fe6f3dcbfd8f210d1",
         intel:        "813e0a5c0de710552b8d4a18c20537f21257e22ef09db96fe6f3dcbfd8f210d1",
         arm64_linux:  "74ae27c12156349c94ee4f470a6c08770dd2c8e6ae41991f3bef9138506f6877",
         x86_64_linux: "bfa18a1b2a5f4a343bb6592b02cedec39957abd7c2c4437d5eef191e690a9f76"

  on_macos do
    auto_updates true
    depends_on macos: :monterey

    app "tldraw office.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.tldraw.desktop.sfl*",
      "~/Library/Application Support/tldraw",
      "~/Library/Caches/@tldesktop-updater",
      "~/Library/Caches/@tloffline-updater",
      "~/Library/Caches/com.tldraw.desktop",
      "~/Library/Caches/com.tldraw.desktop.ShipIt",
      "~/Library/HTTPStorages/com.tldraw.desktop",
      "~/Library/Preferences/com.tldraw.desktop.plist",
    ]
  end
  on_linux do
    app_image "tldraw-office-linux-#{arch}.AppImage", target: "tldraw office.AppImage"

    zap trash: [
      "~/.cache/@tldesktop-updater",
      "~/.cache/@tloffline-updater",
      "~/.config/tldraw",
    ]
  end

  url "https://github.com/tldraw/tldraw-office/releases/download/v#{version}/tldraw-office-#{os}-#{arch_end}.#{url_end}"
  name "tldraw office"
  desc "Editor for .tldr files"
  homepage "https://github.com/tldraw/tldraw-office"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
