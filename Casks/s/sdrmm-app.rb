cask "sdrmm-app" do
  arch arm: "aarch64", intel: "x64"

  version "2.5.2"
  sha256 arm:   "9115f78e92e1b75d22f3400588bc3960fad59e3c2fcb3c6b3895bbcc511cce38",
         intel: "183a6755254f2712f5ee3630b992d64392ae40aee62b0e56bbb16caea4f8cdcc"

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
