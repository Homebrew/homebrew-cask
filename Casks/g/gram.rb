cask "gram" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "Gram", linux: "gram-linux"
  url_end = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "3.7.0"
  sha256 arm:          "250c55089858481d1b9330747c3ffb84f300c8ba8e6fc4b560ecffd6f2c7677a",
         intel:        "a8377bb75a2187cc4fed180d2028ee1ab7d62b9b2f12927edecde2def8e2c645",
         arm64_linux:  "150fc58c3653a8479e1d5173b209525e67d02f7f9ffe51853e5c3890505879db",
         x86_64_linux: "573a34aa02e78b9c71a665085137babb9159faa3da6482afd4fa8d354555932e"

  on_macos do
    app "Gram.app"
    binary "#{appdir}/Gram.app/Contents/MacOS/cli", target: "gram"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.liten.gram.sfl*brew generate-zap",
      "~/Library/Application Support/CrashReporter/gram_*.plist",
      "~/Library/Application Support/Gram",
      "~/Library/Caches/Gram",
      "~/Library/Logs/Gram",
      "~/Library/Preferences/app.liten.Gram.plist",
      "~/Library/Preferences/gram.plist",
      "~/Library/Preferences/se.ziran.Gram.plist",
    ]
  end
  on_linux do
    binary "#{staged_path}/gram.app/bin/gram"
    artifact "gram.app/share/applications/app.liten.Gram.desktop",
             target: "~/.local/share/applications/app.liten.Gram.desktop"

    preflight_steps do
      inreplace "gram.app/share/applications/app.liten.Gram.desktop", "Exec=gram",
                "Exec={{HOMEBREW_PREFIX}}/bin/gram"
      inreplace "gram.app/share/applications/app.liten.Gram.desktop", "Icon=app.liten.Gram",
                "Icon={{staged_path}}/gram.app/share/icons/hicolor/scalable/apps/app.liten.Gram.svg"
    end

    zap trash: [
      "~/.cache/gram",
      "~/.config/gram",
      "~/.local/share/gram",
    ]
  end

  url "https://codeberg.org/GramEditor/gram/releases/download/#{version}/#{os}-#{arch}-#{version}.#{url_end}"
  name "Gram"
  desc "Code editor focused on stability, without AI, subscriptions, or telemetry"
  homepage "https://gram-editor.com/"

  livecheck do
    url "https://codeberg.org/GramEditor/gram.git"
    strategy :git
  end
end
