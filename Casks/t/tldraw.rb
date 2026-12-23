cask "tldraw" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "mac", linux: "linux"
  arch_end = on_system_conditional macos: "universal", linux: arch
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "1.28.0"
  sha256 arm:          "3d1a0d34ae5b2e8b94d08377284ccaa73820df14109e67fd4d989c5bcd392fca",
         intel:        "3d1a0d34ae5b2e8b94d08377284ccaa73820df14109e67fd4d989c5bcd392fca",
         arm64_linux:  "b593f8f330833ff2a81c1b3650cb20b516c5cef6839c1f8528a267ac8650e981",
         x86_64_linux: "fffca0bb0364aee5a60ce0b46e560d463e1ff8178bd55fe1879bd84cefd65ec5"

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
