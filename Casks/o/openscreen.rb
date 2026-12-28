cask "openscreen" do
  arch arm: "arm64", intel: "x64"
  os macos: "Mac-#{arch}", linux: "Linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "2.5.0"
  sha256 arm:          "88babdfa844f8b2f6b7928ee6e972f0be76f3a2e4ab1429256411685a7795597",
         intel:        "2cb793efa01ecf18b2fc09fdf23952475954c8beff37d5eee7167b87a990f969",
         x86_64_linux: "4d1a082061efb52fefccb6e5d875001557bbd41be76e6f95d49b77ecf35810bf"

  on_macos do
    depends_on macos: :ventura

    app "Openscreen.app"
    command_wrapper "openscreen",
                    executable: "#{appdir}/Openscreen.app/Contents/MacOS/Openscreen"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.etiennelescot.openscreen.sfl*",
      "~/Library/Application Support/openscreen",
      "~/Library/Caches/com.etiennelescot.openscreen",
      "~/Library/Logs/Openscreen",
      "~/Library/Preferences/com.etiennelescot.openscreen.plist",
      "~/Library/Saved Application State/com.etiennelescot.openscreen.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Openscreen-Linux-#{version}.AppImage", target: "Openscreen.AppImage"

    zap trash: "~/.config/openscreen"
  end

  url "https://github.com/getopenscreen/openscreen/releases/download/v#{version}/Openscreen-#{os}-#{version}.#{url_end}"
  name "OpenScreen"
  desc "Screen recorder and demo video editor"
  homepage "https://getopenscreen.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
