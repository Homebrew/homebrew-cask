cask "anarlog" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.0.19"
  sha256 arm:          "f1521861471ec91519af4b3009a58277105e12f1ca278f9e1d27eeab87f208ec",
         intel:        "fb7b08962e5aa65fcad225f4bb205a35e88168e2eb82d69eb3695baa1f07006a",
         arm64_linux:  "b6111173ee9f869ecbc93d640c402c7ac5463991c7d27b680cd624f55d7a4dbc",
         x86_64_linux: "e8cbb8c00ea98d461a0f076d45f519ea0a2b5c0e5158541c44fffbb435da097a"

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
