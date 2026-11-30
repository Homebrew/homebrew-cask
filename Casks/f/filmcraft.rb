cask "filmcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.21.0"
  sha256 arm:          "9dd295d4796fda61bdf1ee44486ee8ab937f78d972087902e06211009e7de48e",
         intel:        "9dd295d4796fda61bdf1ee44486ee8ab937f78d972087902e06211009e7de48e",
         arm64_linux:  "d359f8d38a2734b76ab1c20bf79e20cd1fae20ddc2ae8ae955330ecc770d319f",
         x86_64_linux: "3479b541325f0ceb6353a8322af85b6e4f14fe035f322190906f8d3cf8a3b9a5"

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
