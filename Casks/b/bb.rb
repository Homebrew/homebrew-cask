cask "bb" do
  os macos: "arm64.dmg", linux: "x86_64.AppImage"

  version "0.52.0"
  sha256 arm:          "f6e10bc5dd0ef9fbf8c2282435ecadf83e8e6c0c41ae86e8e1f9bd53554b5a5c",
         x86_64_linux: "0af5d80067a4ff667a585893dde7cf04a02b620edd732e186ec497d79a06cc87"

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
