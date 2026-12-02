cask "gitcomet" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.3.6"
  sha256 arm:          "6247078c2c39904f69d80e3e20a9481865145ad74890bde7145455734541464e",
         intel:        "0696fe5aab14088725f7a358572e133c38d25046b240d5199e309d8929f50c47",
         arm64_linux:  "be0b44d7cae18e8778fdaa7d42b3d5a809b3ea9e8dfd14714b7cae915f19594f",
         x86_64_linux: "e8c16707b02ab92b8b5c2a806b389c6021b0b36aaf4c46fb9d2d7412c3abf6bb"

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
