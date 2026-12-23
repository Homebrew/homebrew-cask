cask "c0re100-qbittorrent" do
  arch arm: "aarch64", intel: "x86_64"

  version "5.3.1.10"
  sha256 arm:          "edd2bef5f5e8a73b8c1bf9d2284d1bf363341cb3154a27de4d903a56ee6d0e72",
         intel:        "edd2bef5f5e8a73b8c1bf9d2284d1bf363341cb3154a27de4d903a56ee6d0e72",
         arm64_linux:  "3db041cf9917754539226ace6e0c44ffb7b98c600f0795f6faa98990f58327d6",
         x86_64_linux: "569b12853ed3bdebb0fe379d79d5c444c43c61a656cf17a5f2d13504c4b2c579"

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
