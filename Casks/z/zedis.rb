cask "zedis" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.22.0"
  sha256 arm:          "5901bdcd9c309f6658b0ea469c3d92414e83c72fc99dcfc4c76fde787afcecf0",
         intel:        "ac3b3a9d31adc4a812453220d26ff78edb831fe1220bf3a5293e8d60974fe8c8",
         arm64_linux:  "ecd5e48a259bf4f37034b15adf0417ef09e56af71e1b1a037a1ca58e0223a3e2",
         x86_64_linux: "90cf5043987cd6d8eb28340743ebbe9b271f9a9bd1d021ab37c2b1b7dabe39e6"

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
