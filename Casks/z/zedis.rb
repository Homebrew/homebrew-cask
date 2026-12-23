cask "zedis" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.20.1"
  sha256 arm:          "68051653f1f6a4ebb04ea598890b0cbe9badb7457824c3f9f6b8fec4aa6c6812",
         intel:        "5d1d5f77169983c85552fbefb019368031d8f4650ca2e76115693a37edd0f1a0",
         arm64_linux:  "3d55077e4086cb0bed722c9e7fdd0164229c337f5d2835e979b46f48071ef15e",
         x86_64_linux: "a749bcc1175822d7e7cba319f15cca90b6653896d450904c1bc2ba6e348e4d75"

  on_macos do
    url "https://github.com/vicanso/zedis/releases/download/v#{version}/Zedis-#{arch}-fast.dmg"

    depends_on macos: :monterey

    app "Zedis.app"

    zap trash: [
      "~/Library/Application Support/com.bigtree.zedis",
      "~/Library/Preferences/com.bigtree.zedis.plist",
    ]
  end
  on_linux do
    url "https://github.com/vicanso/zedis/releases/download/v#{version}/zedis-#{arch}.AppImage.tar.gz"

    app_image "zedis.AppImage"

    # Couldn't test it on Linux, need help
    zap :not_required
  end

  name "Zedis"
  desc "Redis GUI built with Rust and GPUI"
  homepage "https://github.com/vicanso/zedis"
end
