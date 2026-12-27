cask "sdrmm-app" do
  arch arm: "aarch64", intel: "x64"

  version "2.5.5"
  sha256 arm:   "5f8a08a6386e7b655444aedd4d32f5e6924335d6cabbac42e6e3e9b52e4ff2dc",
         intel: "4d74f594928e1c5690be5cde307110a7523fd3098ab28ed0f0146638edfadd19"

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
