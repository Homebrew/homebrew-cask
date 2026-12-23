cask "filmcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.21.1"
  sha256 arm:          "9863884af2e4cb3ef357d5ddd373f62c624d62f8fec9f31d09a136b243d533c3",
         intel:        "9863884af2e4cb3ef357d5ddd373f62c624d62f8fec9f31d09a136b243d533c3",
         arm64_linux:  "3d96acd64d25f8d61690eb72398c55a79d947ef41a67c35d121d1bec9eea71f0",
         x86_64_linux: "02e4ac0b63d67caaa941bdebac69408639dcd248995f1a19d525b6bbc90c91c8"

  on_macos do
    app "FilmCraft.app"

    zap trash: "~/Library/Application Support/FilmCraft"
  end
  on_linux do
    app_image "filmcraft-#{version}-linux-#{arch}.AppImage", target: "FilmCraft.AppImage"

    zap trash: "~/.local/share/filmcraft"
  end

  url "https://github.com/storytold/filmcraft/releases/download/v#{version}/filmcraft-#{version}-#{url_end}"
  name "FilmCraft"
  desc "Video editor"
  homepage "https://getartcraft.com/apps/filmcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
