cask "gram" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "Gram", linux: "gram-linux"
  url_end = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "3.8.2"
  sha256 arm:          "d2eeb357204eabe1529c9c9a69fce1dd127d7eb6da80e934ebc623a73f5f4d02",
         intel:        "417e5072f322421580b833eac989c8c0e471df1d0243cae32931cdb63144312d",
         arm64_linux:  "ebe4a08cd5971fded74164cef1859a3ead014963d7cf781f507bccd3f7abb5e6",
         x86_64_linux: "7d581b0a9bb52dd74997a73c756a45146c608d73c9d49fc0f7bdbf52b3fc3565"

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
