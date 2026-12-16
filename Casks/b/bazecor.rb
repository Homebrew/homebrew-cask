cask "bazecor" do
  arch arm: "arm64", intel: "x64"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "1.14.0"
  sha256 arm:          "a249be5c93b0c05050717f7bede5af91c709d0b1bd6840e409a36fbdf976e21e",
         intel:        "b5b09e72aa201839ac04d146c0d011f3d02685fe053dc6980c84189c66bd0f80",
         x86_64_linux: "87f7b1c19165fefdacc51945fe09af4002a897e122a14830b272961fd90fec37"

  on_macos do
    app "Bazecor.app"

    uninstall quit: "com.dygmalab.bazecor"

    zap trash: [
      "~/Library/Application Support/BAZECOR",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.dygmalab.bazecor.sfl*",
      "~/Library/Logs/Bazecor",
      "~/Library/Preferences/com.dygmalab.bazecor.plist",
      "~/Library/Saved Application State/com.dygmalab.bazecor.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Bazecor-#{version}-#{arch}.AppImage", target: "Bazecor.AppImage"

    zap trash: "~/.config/Bazecor"
  end

  url "https://github.com/Dygmalab/Bazecor/releases/download/v#{version}/Bazecor-#{version}-#{arch}.#{url_end}"
  name "Bazecor"
  desc "Graphical configurator for Dygma Raise keyboards"
  homepage "https://github.com/Dygmalab/Bazecor"

  livecheck do
    url :url
    strategy :github_latest
  end
end
