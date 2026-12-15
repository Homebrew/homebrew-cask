cask "p2p-kiwi" do
  arch arm: "arm64", intel: "x86_64"
  url_end = on_system_conditional macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "4.2.1"
  sha256 arm:          "17664e582419179a3f1629d0fd42b485aa44a848ab9461b376fc584aa1f45615",
         intel:        "17664e582419179a3f1629d0fd42b485aa44a848ab9461b376fc584aa1f45615",
         arm64_linux:  "0728928e7dc49ca38114cf787f41fdbc94365b6e6bdaa83524d1db1c29fcb06b",
         x86_64_linux: "814b3f468745fd1e665e1f5769b0f10facc2f99196e5eef9ace37a1563100e69"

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
