cask "oleafly" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.5.0"
  sha256 arm:          "c5f927fc4b83b52064bb89053f814f941b57534115425de9e2603e9bdf2d427e",
         intel:        "7c9d0129486243673eabacf0e795c2481fe73e6481ca76c4ab84e6e3faf4908a",
         arm64_linux:  "fe83aa8d60a67085b7cbf431341e02d7da099999bcfd1d853994fe3a4a44bc2f",
         x86_64_linux: "ef6a5c7f15cf20bcbc735e71528970401217ede3763e2b08f6b72802ee3ae150"

  on_macos do
    app "Oleafly.app"
    binary "#{appdir}/Oleafly.app/Contents/MacOS/oleafly-cli", target: "oleafly"

    zap trash: [
          "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.oleafly.app.sfl*",
          "~/Library/Application Support/com.oleafly.app",
          "~/Library/Caches/com.oleafly.app",
          "~/Library/HTTPStorages/com.oleafly.app",
          "~/Library/Preferences/com.oleafly.app.plist",
          "~/Library/Saved Application State/com.oleafly.app.savedState",
          "~/Library/WebKit/com.oleafly.app",
        ],
        rmdir: "~/.oleafly"
  end
  on_linux do
    app_image "Oleafly_#{version}_#{arch}.AppImage", target: "Oleafly.AppImage"

    zap trash: [
      "~/.local/share/applications/oleafly-desktop-handler.desktop",
      "~/.local/share/com.oleafly.app",
    ]
  end

  url "https://github.com/Oleafly/Oleafly/releases/download/v#{version}/Oleafly_#{version}_#{arch}.#{url_end}"
  name "Oleafly"
  desc "LaTeX, Typst and Markdown editor for research writing"
  homepage "https://oleafly.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
end
