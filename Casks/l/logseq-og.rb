cask "logseq-og" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "1.0.0"
  sha256 arm:          "82af43917c0aa0ce2e12949f741c527b8eaf71522223981317751c51487d7797",
         intel:        "f1480c81a0ef12efc5de1b46d59ed2adb5b17b4c32061bab29779b1e84b9c1e5",
         x86_64_linux: "a6bf51a79c523a4572d5c21cbfa133bb764ec99081cb56db82616daa30ff94d1"

  on_macos do
    auto_updates true
    depends_on macos: :monterey

    app "Logseq-OG.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.logseq.logseq-og.sfl*",
      "~/Library/Caches/com.logseq.logseq-og*",
      "~/Library/HTTPStorages/com.logseq.logseq-og",
      "~/Library/Preferences/com.logseq.logseq-og.plist",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Logseq-OG-linux-#{arch}-#{version}.AppImage", target: "Logseq OG.AppImage"

    zap trash: [
      "~/.config/Logseq OG",
      "~/.logseq",
    ]
  end

  url "https://github.com/logseq/og/releases/download/#{version}/Logseq-OG-#{os}-#{arch}-#{version}.#{url_end}"
  name "Logseq OG"
  desc "Privacy-first, open-source platform for knowledge sharing and management"
  homepage "https://github.com/logseq/og"
end
