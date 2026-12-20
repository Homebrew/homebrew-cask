cask "parallel-code" do
  url_end = on_system_conditional macos: "-universal.dmg", linux: ".AppImage"

  version "6.0.1"
  sha256 arm:          "9bf57b4bd8c9dc39ed27806c204e70271186f409c897c15c90a73edde65f0abb",
         intel:        "9bf57b4bd8c9dc39ed27806c204e70271186f409c897c15c90a73edde65f0abb",
         x86_64_linux: "61fecbf8df8ed864008322a1880e06f7f84f3c17b342ffd4dd85db3ad5ece5cb"

  on_macos do
    depends_on macos: :ventura

    app "Parallel Code.app"

    uninstall quit: "com.parallel-code.app"

    zap trash: [
          "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.parallel-code.app.sfl*",
          "~/Library/Application Support/parallel-code",
          "~/Library/Caches/com.parallel-code.app",
          "~/Library/Caches/com.parallel-code.app.ShipIt",
          "~/Library/Caches/parallel-code-updater",
          "~/Library/HTTPStorages/com.parallel-code.app",
          "~/Library/Preferences/ByHost/com.parallel-code.app.ShipIt.*.plist",
          "~/Library/Preferences/com.parallel-code.app.plist",
          "~/Library/Saved Application State/com.parallel-code.app.savedState",
        ],
        rmdir: "~/.parallel-code"
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Parallel-Code-#{version}.AppImage", target: "Parallel-Code.AppImage"

    zap trash: [
          "~/.cache/parallel-code-updater",
          "~/.config/parallel-code",
        ],
        rmdir: "~/.parallel-code"
  end

  url "https://github.com/johannesjo/parallel-code/releases/download/v#{version}/Parallel-Code-#{version}#{url_end}"
  name "Parallel Code"
  desc "Workspace for running coding agents in parallel git worktrees"
  homepage "https://parallelcode.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
