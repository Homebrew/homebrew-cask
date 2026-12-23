cask "bitwarden" do
  url_end = on_system_conditional macos: "universal.dmg", linux: "x86_64.AppImage"

  version "2026.11.2"
  sha256 arm:          "80cef91d20762d4454a90f576b3b176b92429d6b580b6f8816899689f6dea1c5",
         intel:        "80cef91d20762d4454a90f576b3b176b92429d6b580b6f8816899689f6dea1c5",
         x86_64_linux: "55cca1ae2de34e50037fecb7baf94de43e7aaf7409fb715cc944b7850fb43e78"

  on_macos do
    depends_on macos: :ventura

    app "Bitwarden.app"

    uninstall quit: [
      "com.bitwarden.desktop",
      "com.bitwarden.desktop.helper",
    ]

    zap trash: [
      "~/Library/Application Scripts/com.bitwarden.desktop.autofill-extension",
      "~/Library/Application Scripts/LTZ2PFU5D6.com.bitwarden.desktop",
      "~/Library/Application Support/Bitwarden",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.bitwarden.desktop.sfl*",
      "~/Library/Caches/com.bitwarden.desktop",
      "~/Library/Caches/com.bitwarden.desktop.ShipIt",
      "~/Library/Containers/com.bitwarden.desktop.autofill-extension",
      "~/Library/Group Containers/LTZ2PFU5D6.com.bitwarden.desktop",
      "~/Library/Logs/Bitwarden",
      "~/Library/Preferences/ByHost/com.bitwarden.desktop.ShipIt.*.plist",
      "~/Library/Preferences/com.bitwarden.desktop.helper.plist",
      "~/Library/Preferences/com.bitwarden.desktop.plist",
      "~/Library/Saved Application State/com.bitwarden.desktop.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "bit-Bitwarden-#{version}-x86_64.AppImage", target: "Bitwarden.AppImage"

    zap trash: [
      "~/.cache/bitwarden-updater",
      "~/.cache/com.bitwarden.desktop",
      "~/.config/autostart/bitwarden.desktop",
      "~/.config/Bitwarden",
    ]
  end

  url "https://github.com/bitwarden/clients/releases/download/desktop-v#{version}/bit-Bitwarden-#{version}-#{url_end}"
  name "Bitwarden"
  desc "Open source desktop password manager with encrypted vault and autofilling"
  homepage "https://bitwarden.com/"

  livecheck do
    url "https://vault.bitwarden.com/download/?app=desktop&platform=macos&variant=dmg"
    strategy :header_match
  end

  auto_updates true
end
