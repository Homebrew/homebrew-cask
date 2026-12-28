cask "sdrmm-app" do
  arch arm: "aarch64", intel: "x64"

  version "2.5.6"
  sha256 arm:   "ed26c8717779047c3845f161a60d4dfc0bb30fd8d34eeaf1ae35545b20a03b44",
         intel: "9d61918f05433cca825259e14194fb6dbad05a79c8f29d1f132fb5f0501b6f15"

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
