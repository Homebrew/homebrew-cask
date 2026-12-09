cask "anarlog" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.0.11"
  sha256 arm:          "2f463334a9572ba4593b649ac34eee1bac4306e30e6f4107bd25c06b55d030a4",
         intel:        "455925df2151b4bc56ee2accf60af3830497c597cf9d69f5a5b5a20fe3532d47",
         arm64_linux:  "6e8990e9aaa3b700b62b38670b25b89efcc04efd4819b1653519d96a8c49b5f0",
         x86_64_linux: "58c1ef8c8711900a403de1a4567b89df291a0558ed4014005fcc87fb4cd39ee8"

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
