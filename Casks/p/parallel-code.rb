cask "parallel-code" do
  url_end = on_system_conditional macos: "-universal.dmg", linux: ".AppImage"

  version "7.3.0"
  sha256 arm:          "24bcf3e35eb15974d4782173dc90fd68c88489db57136589d6530e2177c1e313",
         intel:        "24bcf3e35eb15974d4782173dc90fd68c88489db57136589d6530e2177c1e313",
         x86_64_linux: "8f705b5fd26e4201b70faa63877e0d583b6e3888ec819370585f382742dbd212"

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
