cask "gitcomet" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.4.0"
  sha256 arm:          "26eb670fd4018dc99e2f155326c4e1c9e9ad93b1387f8ca95dbbc570fa18b524",
         intel:        "f01797d5be8301b8f1ef441749a69aadd8a8132f85573b7bf0bea7aff529c74c",
         arm64_linux:  "9b8941796f9f6277fc6aa07cbe3476fccfe5fd7ce0f61f0e11bc5177f0b19a4a",
         x86_64_linux: "96eb8c59422f3b6648a8bb15139208661515df3aea2ea2148013714098b42b8d"

  on_macos do
    depends_on macos: :ventura

    app "GitComet.app"
    binary "#{appdir}/GitComet.app/Contents/MacOS/gitcomet", target: "gitcomet"

    uninstall quit: "ai.autoexplore.gitcomet"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ai.autoexplore.gitcomet.sfl*",
      "~/Library/Application Support/gitcomet",
      "~/Library/Logs/gitcomet",
      "~/Library/Preferences/ai.autoexplore.gitcomet.plist",
    ]
  end
  on_linux do
    app_image "gitcomet-v#{version}-linux-#{arch}.AppImage", target: "GitComet.AppImage"

    zap trash: [
      "~/.local/share/gitcomet",
      "~/.local/share/icons/hicolor/*/apps/gitcomet.png",
      "~/.local/state/gitcomet",
    ]
  end

  url "https://github.com/Auto-Explore/GitComet/releases/download/v#{version}/gitcomet-v#{version}-#{os}-#{arch}.#{url_end}"
  name "GitComet"
  desc "Git GUI"
  homepage "https://gitcomet.dev/"
end
