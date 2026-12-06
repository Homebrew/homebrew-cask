cask "p2p-kiwi" do
  arch arm: "arm64", intel: "x86_64"
  url_end = on_system_conditional macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "3.10.1"
  sha256 arm:          "9717970194667f3dfe37f98ab148c4f3558118fa3d12511341a5b39a494bdb62",
         intel:        "9717970194667f3dfe37f98ab148c4f3558118fa3d12511341a5b39a494bdb62",
         arm64_linux:  "ef2a959291ebb08cf4f61be83abf3a8e42216761f80afbce3f335e873ca3beb1",
         x86_64_linux: "742bfa24e284e719cde70c20a3723bc151178777f8f3a54615a073ba619b7f2a"

  on_macos do
    depends_on macos: :ventura

    app "p2p.kiwi.app"

    zap trash: [
      "~/Library/Application Support/bananas",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/kiwi.p2p.desktop.sfl*",
      "~/Library/Application Support/p2p.kiwi",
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
