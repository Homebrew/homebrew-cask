cask "logseq" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.0.4"
  sha256 arm:          "6e91d3d1d6a4700319453cf9e91c641fbda841ed556e111a1d8c7f6a37540693",
         intel:        "14b31edcf0bb2fdc098c0f7f9a6941a2fc7f4ec99fae9300ba835ecc3f232aec",
         arm64_linux:  "b3e367704ba315bba0c14f44ba3a9b6f6e10138408ff2c0a7930d5e15266d62e",
         x86_64_linux: "3d470c2b8b765bcbc3632b0b8801f3f7b2a41511283aaa434cd92a9a95748c7b"

  on_macos do
    depends_on macos: :monterey

    app "Logseq.app"

    zap trash: [
      "~/.logseq",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.logseq.logseq.sfl*",
      "~/Library/Application Support/Logseq",
      "~/Library/Logs/Logseq",
      "~/Library/Preferences/com.*.logseq.plist",
      "~/Library/Saved Application State/com.electron.logseq.savedState",
      "~/logseq",
    ]
  end
  on_linux do
    app_image "Logseq-linux-#{arch}-#{version}.AppImage", target: "Logseq.AppImage"

    zap trash: [
      "~/.config/Logseq",
      "~/.logseq",
    ]
  end

  url "https://github.com/logseq/logseq/releases/download/#{version}/Logseq-#{os}-#{arch}-#{version}.#{url_end}"
  name "Logseq"
  desc "Privacy-first, open-source platform for knowledge sharing and management"
  homepage "https://github.com/logseq/logseq"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
