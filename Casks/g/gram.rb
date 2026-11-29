cask "gram" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "Gram", linux: "gram-linux"
  url_end = on_system_conditional macos: "dmg", linux: "tar.gz"

  version "3.6.1"
  sha256 arm:          "8e50ddae5445952ae82665a5c30de4244291c911436be8ce4585b35970d26954",
         intel:        "7e05e0bb1c36873896e30f334dcbb4f2ec24dbcbbb0e5cf0e08cd4b7ce7d1977",
         arm64_linux:  "ebb8e4a4857b9e33cbe9fbd9ece79515f754616d8c72bd6c9c7a343afede7fd7",
         x86_64_linux: "ded1a9e5abfe16c9f46fddcb916f0d05c569c46079c53493f6a122f3271987c3"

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
