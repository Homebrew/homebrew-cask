cask "logseq" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.0.3"
  sha256 arm:          "8c60691da32234584d503d99aebcbc1bd2e606244f2cefc1bcf43c1c4e26dc79",
         intel:        "54c8ebe48967b56fa9fe4faef258c089a3952e1aec87f23b55458b6d72f179bf",
         arm64_linux:  "8092101de574fbcd4e4a631f12f845e472dd32a920940eb0688045450e3aa36a",
         x86_64_linux: "d01f5dfc0c0eda998e4b9ce3affc12495735c52f26611dee5b530ca8c5b8d4ac"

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
