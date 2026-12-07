cask "rustdesk" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "dmg", linux: "AppImage"

  version "1.5.4"
  sha256 arm:          "efac60042299af7e924c2fb0f1139cfee94bce05bd5e073a2e7cbc423af598ab",
         intel:        "cfeeefec7576a4a2c2ab1d438edbb83060121c5c35db462de021a938873a0a00",
         arm64_linux:  "b0d3247f31367258f729702a3ab097abc09d1646fd91fb32fcef94bd4acef646",
         x86_64_linux: "447d3f32cd62a0af1c06cc221dea578e44475ae18915cb1a1899ea3cc956e984"

  on_macos do
    depends_on macos: :monterey

    app "RustDesk.app"

    uninstall quit: "com.carriez.rustdesk"

    zap trash: [
      "/Library/LaunchAgents/com.carriez.RustDesk_server.plist",
      "/Library/LaunchDaemons/com.carriez.RustDesk_service.plist",
      "~/Library/Logs/RustDesk",
      "~/Library/Preferences/com.carriez.RustDesk",
      "~/Library/Saved Application State/com.carriez.rustdesk.savedState",
    ]
  end
  on_linux do
    app_image "rustdesk-#{version}-#{arch}.AppImage", target: "RustDesk.AppImage"

    zap trash: [
      "~/.config/rustdesk",
      "~/.local/share/logs/RustDesk",
    ]
  end

  url "https://github.com/rustdesk/rustdesk/releases/download/#{version}/rustdesk-#{version}-#{arch}.#{os}"
  name "RustDesk"
  desc "Open source virtual/remote desktop application"
  homepage "https://rustdesk.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:[.-]\d+)+)$/i)
    strategy :github_latest
  end
end
