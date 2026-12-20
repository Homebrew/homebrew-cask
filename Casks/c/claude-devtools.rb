cask "claude-devtools" do
  arch arm: "-arm64", intel: "-x64"
  url_end = on_system_conditional macos: "#{arch}.dmg", linux: "-x86_64.AppImage"

  version "0.6.0"
  sha256 arm:          "87e070183a7bee4adbcef2385f78a5e4656046675b5d982df6f9972b7888b4aa",
         intel:        "49fe9c8e9351efc44f674030ef9cdf65b7efc344d61a0447935820d602cd9a3a",
         x86_64_linux: "75f60dac3f638e27e02a68b2c08fc2bb2279bcf7cbe0987005ac8534deec9baa"

  on_macos do
    depends_on macos: :monterey

    app "claude-devtools.app"

    zap trash: [
      "~/Library/Application Support/claude-devtools",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.claudecode.context.sfl*",
      "~/Library/Caches/com.claudecode.context",
      "~/Library/Preferences/com.claudecode.context.plist",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "claude-devtools-#{version}-x86_64.AppImage", target: "Claude DevTools.AppImage"

    zap trash: [
      "~/.cache/claude-devtools-updater",
      "~/.config/claude-devtools",
    ]
  end

  url "https://github.com/matt1398/claude-devtools/releases/download/v#{version}/claude-devtools-#{version}#{url_end}"
  name "Claude DevTools"
  desc "Visualise and analyse Claude Code session executions"
  homepage "https://github.com/matt1398/claude-devtools"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
