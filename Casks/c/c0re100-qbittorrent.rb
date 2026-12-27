cask "c0re100-qbittorrent" do
  arch arm: "aarch64", intel: "x86_64"

  version "5.3.2.10"
  sha256 arm:          "beab8f0ded19c84d5ba3c70db1f9d07832761d19d0325b6b991b152cd018aeb7",
         intel:        "beab8f0ded19c84d5ba3c70db1f9d07832761d19d0325b6b991b152cd018aeb7",
         arm64_linux:  "e80a826cfd9cbc02e58215023402fa7147681f49e204f8d63453224be550e669",
         x86_64_linux: "1ca47c7ed9a8deebdae29a844e4800ee134d77742e5826109c3af0ddee861f8e"

  on_macos do
    url "https://github.com/c0re100/qBittorrent-Enhanced-Edition/releases/download/release-#{version}/qBittorrent-Enhanced-Edition-release-#{version}-macOS-universal.dmg"

    disable! date: "2026-09-01", because: :fails_gatekeeper_check

    depends_on macos: :ventura

    app "qBittorrent.app"

    zap trash: [
      "~/.config/qBittorrent",
      "~/Library/Application Support/qBittorrent",
      "~/Library/Caches/qBittorrent",
      "~/Library/Preferences/org.qbittorrent.qBittorrent.plist",
      "~/Library/Preferences/qBittorrent",
      "~/Library/Saved Application State/org.qbittorrent.qBittorrent.savedState",
    ]
  end
  on_linux do
    url "https://github.com/c0re100/qBittorrent-Enhanced-Edition/releases/download/release-#{version}/qBittorrent-Enhanced-Edition-#{arch}.AppImage"

    app_image "qBittorrent-Enhanced-Edition-#{arch}.AppImage", target: "qBittorrent.AppImage"

    zap trash: [
      "~/.cache/qBittorrent",
      "~/.config/qBittorrent",
      "~/.local/share/qBittorrent",
    ]
  end

  name "qBittorrent Enhanced Edition"
  desc "Bittorrent client"
  homepage "https://github.com/c0re100/qBittorrent-Enhanced-Edition"

  livecheck do
    url :url
    regex(/^release[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  conflicts_with cask: [
    "qbittorrent",
    "qbittorrent@lt20",
  ]
end
