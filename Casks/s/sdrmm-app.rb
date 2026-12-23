cask "sdrmm-app" do
  arch arm: "aarch64", intel: "x64"

  version "2.5.3"
  sha256 arm:   "91abfc66159c3a9398800b878d8b9d3e18a590acd4832c1411be90dd99f79a0c",
         intel: "fcd57d877da12a70f80ab130a15a94170c94f9e7c98945596120c27f2ed38f8a"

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
