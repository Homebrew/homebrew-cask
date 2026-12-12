cask "zedis" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.19.0"
  sha256 arm:   "cdf62997d220e91ca8fca86ca1d31188617c564fe75a6b47847c6789c54d579a",
         intel: "0a824a8c20775e248286bc5b0d0b0fd801ede191f76c2cf97cfab3b961f8fc13"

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
