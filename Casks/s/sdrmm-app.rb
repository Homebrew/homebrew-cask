cask "sdrmm-app" do
  arch arm: "aarch64", intel: "x64"

  version "2.5.4"
  sha256 arm:   "3ad3db4d7bd4474839596bc2f0a391a7279c47f2b99bdb9392e4788ae8b3293c",
         intel: "548adb271b761441f4b5faaecc5611737f27f52a6303e4c4ff59501fefbb8aa0"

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
