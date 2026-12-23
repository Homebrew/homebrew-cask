cask "motrix" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "2.7.1"
  sha256 arm:          "3801876be4a4c30a2a5d55a50c23f13c5e20abdacbfb3dd37a813d9c30d64b59",
         intel:        "58ce4b186e3c404bedacd9f752692e3fede83ab5c915d709b5fccbe2d97e0ed0",
         arm64_linux:  "6e35f73c7e26f4465991bbcee48957191ccfcc791b9060550930c939d342ac9a",
         x86_64_linux: "25d03d20a4502cdf06864e3d6e598bab592662541fb489d31b70e7cbe343548f"

  on_macos do
    depends_on macos: :ventura

    app "Motrix.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.motrix.native.sfl*",
      "~/Library/Application Support/Motrix",
      "~/Library/Caches/app.motrix.native",
      "~/Library/Logs/Motrix",
      "~/Library/Preferences/app.motrix.native.plist",
      "~/Library/Saved Application State/app.motrix.native.savedState",
    ]
  end
  on_linux do
    app_image "Motrix-#{version}-#{arch}.AppImage", target: "Motrix.AppImage"

    zap trash: "~/.config/Motrix"
  end

  url "https://github.com/agalwood/Motrix/releases/download/v#{version}/Motrix-#{version}-#{arch}.#{os}"
  name "Motrix"
  desc "Open-source download manager"
  homepage "https://motrix.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "motrix@beta"
end
