cask "sdrmm-app" do
  arch arm: "aarch64", intel: "x64"

  version "2.5.8"
  sha256 arm:   "2219c35a5e707edaa6a91858dd7b043307c58608e23949832e719a2d5ae9f5c3",
         intel: "63e035ac108d39bc703e3687da71ca53a41cd2bae64962e38a97a185e4d59757"

  url "https://github.com/Newspicel/sdrmm/releases/download/v#{version}/SDRmm_#{version}_#{arch}.dmg"
  name "SDR--"
  name "sdrmm"
  desc "Modular, client-server software-defined radio"
  homepage "https://github.com/Newspicel/sdrmm"

  auto_updates true
  depends_on macos: :monterey

  app "SDRmm.app"

  zap trash: [
    "~/Library/Application Support/dev.newspicel.sdrmm",
    "~/Library/Caches/dev.newspicel.sdrmm",
    "~/Library/WebKit/dev.newspicel.sdrmm",
  ]
end
