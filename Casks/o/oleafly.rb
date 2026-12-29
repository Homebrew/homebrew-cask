cask "oleafly" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.6.0"
  sha256 arm:          "95fc3019f5c0f18ae16743fee8ebb990a35bc31e528362f971f867227586f166",
         intel:        "ff71f0c46a271005e048ea0840e7e88fe4d8811c81f76b62750ea5f9e1c36bb0",
         arm64_linux:  "bf70dc37984e80811b76eb2887ba85f0d202e38d106e55f392b8df174bfd2cef",
         x86_64_linux: "4fbb14c79a32c5aa5ff9ba75ceb64e908b766f856821a9575a965282ae519c0e"

  on_macos do
    app "Oleafly.app"
    binary "#{appdir}/Oleafly.app/Contents/MacOS/oleafly-cli", target: "oleafly"

    zap trash: [
          "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.oleafly.app.sfl*",
          "~/Library/Application Support/com.oleafly.app",
          "~/Library/Caches/com.oleafly.app",
          "~/Library/HTTPStorages/com.oleafly.app",
          "~/Library/Preferences/com.oleafly.app.plist",
          "~/Library/Saved Application State/com.oleafly.app.savedState",
          "~/Library/WebKit/com.oleafly.app",
        ],
        rmdir: "~/.oleafly"
  end
  on_linux do
    app_image "Oleafly_#{version}_#{arch}.AppImage", target: "Oleafly.AppImage"

    zap trash: [
      "~/.local/share/applications/oleafly-desktop-handler.desktop",
      "~/.local/share/com.oleafly.app",
    ]
  end

  url "https://github.com/Oleafly/Oleafly/releases/download/v#{version}/Oleafly_#{version}_#{arch}.#{url_end}"
  name "Oleafly"
  desc "LaTeX, Typst and Markdown editor for research writing"
  homepage "https://oleafly.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
end
