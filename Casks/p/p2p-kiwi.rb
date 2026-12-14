cask "p2p-kiwi" do
  arch arm: "arm64", intel: "x86_64"
  url_end = on_system_conditional macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "4.1.2"
  sha256 arm:          "42db24f6e9291a6e425d46bddb209f7b4418ad824bd98d4dbd86274d0d47f243",
         intel:        "42db24f6e9291a6e425d46bddb209f7b4418ad824bd98d4dbd86274d0d47f243",
         arm64_linux:  "9ce17f3dfc5c7e7662b61e2db11387305c95c90757b7223d574d906337a0869f",
         x86_64_linux: "dfd4ee034c0005d922d2b6a1185189730165c5d84df69e7a4480c16d71243867"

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
