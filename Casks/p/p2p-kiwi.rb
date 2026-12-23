cask "p2p-kiwi" do
  arch arm: "arm64", intel: "x86_64"
  url_end = on_system_conditional macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "4.4.2"
  sha256 arm:          "8ddc21c85f1bbaf179c49e1ea5b75b88818d5027506f981be9eef9b893745e7a",
         intel:        "8ddc21c85f1bbaf179c49e1ea5b75b88818d5027506f981be9eef9b893745e7a",
         arm64_linux:  "1db065024b5d971814e6a97e9508435669a1c483c72cc222b972d33fdbaf98d6",
         x86_64_linux: "3f7be8a5f9e7ca46fdc590156385e1460de2f98abbdb7f22f4e7d9218ad044de"

  on_macos do
    depends_on macos: :ventura

    app "p2p.kiwi.app"

    zap trash: [
      "~/Library/Application Support/bananas",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/kiwi.p2p.desktop.sfl*",
      "~/Library/Application Support/p2p.kiwi",
      "~/Library/Logs/p2p.kiwi",
      "~/Library/Preferences/kiwi.p2p.desktop.plist",
      "~/Library/Preferences/net.getbananas.app.plist",
      "~/Library/Saved Application State/net.getbananas.app.savedState",
    ]
  end
  on_linux do
    app_image "p2p-kiwi_#{arch}.AppImage", target: "p2p.kiwi.AppImage"

    zap trash: "~/.config/p2p.kiwi"
  end

  url "https://github.com/dont-be-evil-company/p2p.kiwi/releases/download/v#{version}/p2p-kiwi_#{url_end}"
  name "p2p.kiwi"
  desc "Cross-platform screen sharing tool"
  homepage "https://p2p.kiwi/"
end
