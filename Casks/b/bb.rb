cask "bb" do
  os macos: "arm64.dmg", linux: "x86_64.AppImage"

  version "0.51.0"
  sha256 arm:          "732dbd4c01628f7c82f42fb74ec6249b12c9d7a99ea51fff2074bcc3cffb092c",
         x86_64_linux: "bd5147c5eafcd36ae40e6a27f3502a3e9ed9e339bf0aed2c2c996332fa378bad"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura

    app "bb.app"

    zap trash: [
          "~/Library/Application Support/bb",
          "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.bb.desktop.sfl*",
          "~/Library/Preferences/dev.bb.desktop.plist",
        ],
        rmdir: "~/.bb"
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "bb-#{version}-x86_64.AppImage", target: "bb.AppImage"

    zap trash: "~/.config/bb",
        rmdir: "~/.bb"
  end

  url "https://github.com/get-bb/bb/releases/download/desktop-v#{version}/bb-#{version}-#{os}"
  name "bb"
  desc "IDE for running and orchestrating coding agents"
  homepage "https://getbb.app/"

  livecheck do
    url :url
    regex(/^desktop[._-]v?(\d+(?:\.\d+)+)$/i)
  end
end
