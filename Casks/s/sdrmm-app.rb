cask "sdrmm-app" do
  arch arm: "aarch64", intel: "x64"

  version "2.5.7"
  sha256 arm:   "a05686e4b6e61dde42363eaeae5dedb376eb727259552e2fcc401be60a728f03",
         intel: "c9041f12f0797c97e4a73b2e3c43450db61f6f2f337b8ae6d510084735a41491"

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
