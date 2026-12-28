cask "bb" do
  os macos: "arm64.dmg", linux: "x86_64.AppImage"

  version "0.52.1"
  sha256 arm:          "bb212979429515646d05a5aade7a7868abd933d2e10c9bf51266b6a9d629ed8b",
         x86_64_linux: "d2acab1d2ab13febb633d592b68c87c63ae7e08a164d1e2df8cac67ba854db80"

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
