cask "pixivbiu-app" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin-#{arch}.dmg", linux: "linux-x86_64.AppImage"

  version "3.3.0"
  sha256 arm:          "b399d847839d07459fe9640f29e9556a18798f77922065cc1ea65bc24dead7d5",
         intel:        "02e49e8d666bcd2c81d1a75ed6f8a9c29add7150bdd2ba6bcd66caa5482c45c4",
         x86_64_linux: "239a13b1e7a68463060a64791a0c5a06c48a005f8ee8dddd43d8430065fc3d2b"

  on_macos do
    depends_on macos: :ventura

    app "PixivBiu.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/moe.tls.pixivbiu.sfl*",
      "~/Library/Application Support/PixivBiu",
      "~/Library/Caches/PixivBiu",
      "~/Library/Logs/PixivBiu",
      "~/Library/Preferences/moe.tls.pixivbiu.plist",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "PixivBiu-Desktop-#{version}-linux-x86_64.AppImage", target: "PixivBiu.AppImage"

    zap trash: [
      "~/.cache/PixivBiu",
      "~/.config/PixivBiu",
    ]
  end

  url "https://github.com/txperl/PixivBiu/releases/download/v#{version}/PixivBiu-Desktop-#{version}-#{os}"
  name "PixivBiu"
  desc "Pixiv artwork browser and downloader"
  homepage "https://biu.tls.moe/"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
end
