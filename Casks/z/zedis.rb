cask "zedis" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.20.0"
  sha256 arm:   "7a1e9d6b427ba21bf2bef010cdfac1aafc33d74baedad2ce6278e1f79ced1ff9",
         intel: "9b705d40927649b59cb18b8a834076c98e81cbe4b8bdc5304f35a2f3c4fd3f55"

  url "https://github.com/vicanso/zedis/releases/download/v#{version}/Zedis-#{arch}.dmg"
  name "Zedis"
  desc "Redis GUI built with Rust and GPUI"
  homepage "https://github.com/vicanso/zedis"

  depends_on macos: :monterey

  app "Zedis.app"

  zap trash: [
    "~/Library/Application Support/com.bigtree.zedis",
    "~/Library/Preferences/com.bigtree.zedis.plist",
  ]
end
