cask "anarlog" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.0.10"
  sha256 arm:          "cb62673ceb7081b4c295694630d958497459027fedb8a119c8ccc1ffbb54a614",
         intel:        "9770a201c88b171e124ebbb46caf638075cf32977bf5d9fba6d767dd38de3572",
         arm64_linux:  "60d0255c9e10b3d5bd4ed4326ba3419bc39d4b4b094072c53bb2db1521db7e2b",
         x86_64_linux: "b6e105924339aebbf2b44d7bc523e93a45721538365b00e94170b9d6d0d5d084"

  on_macos do
    auto_updates true
    depends_on macos: :sequoia

    app "Anarlog.app"

    uninstall quit: "com.hyprnote.stable"

    zap trash: [
      "~/.local/bin/.anarlog-cli",
      "~/.local/bin/anarlog",
      "~/Library/Application Support/anarlog",
      "~/Library/Application Support/com.hyprnote.stable",
      "~/Library/Caches/com.hyprnote.stable",
      "~/Library/HTTPStorages/com.hyprnote.stable",
      "~/Library/Logs/com.hyprnote.stable",
      "~/Library/Preferences/com.hyprnote.stable.plist",
      "~/Library/Saved Application State/com.hyprnote.stable.savedState",
      "~/Library/WebKit/com.hyprnote.stable",
    ]
  end
  on_linux do
    app_image "anarlog-linux-#{arch}.AppImage", target: "Anarlog.AppImage"

    zap trash: [
      "~/.cache/char",
      "~/.cache/com.hyprnote.stable",
      "~/.local/bin/.anarlog-cli",
      "~/.local/bin/anarlog",
      "~/.local/share/anarlog",
      "~/.local/share/applications/anarlog-handler.desktop",
      "~/.local/share/com.hyprnote.stable",
    ]
  end

  url "https://github.com/fastrepl/anarlog/releases/download/desktop_v#{version}/anarlog-#{os}-#{arch}.#{url_end}"
  name "Anarlog"
  desc "AI notepad for meetings"
  homepage "https://anarlog.so/"

  livecheck do
    url :url
    regex(/^desktop[._-]v?(\d+(?:\.\d+)+)$/i)
  end
end
