cask "zedis" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.21.0"
  sha256 arm:          "ba6e864924ebeec7d74e07ccd494f58cc5750edb5ef127be2e0cae9783333c2d",
         intel:        "52f88a5e6f8b5b2e5cf119992dbe4c452666e60890e8b85523c2dbff10f82437",
         arm64_linux:  "dbca47a2c757b10e6a585f3837200ff0c27c82fa2e2e803fdb0f8e5aebaf85fe",
         x86_64_linux: "d2c1d662596c0418284f2b669bc3725893fc7c052a82cd4af61bbb6d61cfadbe"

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
