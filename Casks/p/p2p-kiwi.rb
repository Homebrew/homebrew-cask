cask "p2p-kiwi" do
  arch arm: "arm64", intel: "x86_64"
  url_end = on_system_conditional macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "4.2.0"
  sha256 arm:          "6045af05108f8eab8317da68c06d873fb3ad541cd179a1cf68eb73dad22eed3c",
         intel:        "6045af05108f8eab8317da68c06d873fb3ad541cd179a1cf68eb73dad22eed3c",
         arm64_linux:  "abb1d6bcee1a3b6ad22d669b05820f0d392a2be033b52c4ec46da52f7eeec386",
         x86_64_linux: "f472de8c1a7c22e47b316303f43c95231874f2bf38dff63b388eb43e9276136c"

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
