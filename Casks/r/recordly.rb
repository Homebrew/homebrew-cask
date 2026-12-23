cask "recordly" do
  arch arm: "arm64", intel: "x64"
  os linux: "linux-"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.0.0"
  sha256 arm:          "f677651004c7bf30830f9cd57aedf6d26cfb2ea46f46a661d7ed62fac4e58ea6",
         intel:        "9221d0811865893190ee8ccb5adfd4abb4e1ac96a16fdfc965dd48a68aa28a26",
         x86_64_linux: "9a172153078ebdabbf2beaa2cb7058978faf014d800dc17b108cb7e3e47b4d7f"

  on_macos do
    depends_on macos: :monterey

    app "Recordly.app"

    uninstall quit: "dev.recordly.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.recordly.app.sfl*",
      "~/Library/Application Support/Recordly",
      "~/Library/Logs/Recordly",
      "~/Library/Preferences/dev.recordly.app.plist",
      "~/Library/Saved Application State/dev.recordly.app.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Recordly-linux-x64.AppImage", target: "Recordly.AppImage"

    zap trash: "~/.config/Recordly"
  end

  url "https://github.com/webadderallorg/Recordly/releases/download/v#{version}/Recordly-#{os}#{arch}.#{url_end}"
  name "Recordly"
  desc "Creator-focused screen recorder with auto-zoom, cursor effects, and more"
  homepage "https://github.com/webadderallorg/Recordly"

  livecheck do
    url :url
    strategy :github_latest
  end
end
