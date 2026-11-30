cask "4k-tokkit" do
  arch arm: "arm64", intel: "x64"

  version "26.0.1"
  sha256 arm:   "ca38cc56f20b15e5c0234b43d848f4fb40f04b8fc72501d8fe6c84319ff595c0",
         intel: "57b5348cc01b6624bec6d7c73ff9a01a821cd440cf48886d068134a0b7a9df0a"

  url "https://dl.4kdownload.com/app/4ktokkit_#{version}_#{arch}.dmg"
  name "4K Tokkit"
  desc "Download TikTok videos and accounts"
  homepage "https://www.4kdownload.com/products/tokkit/17"

  livecheck do
    url "https://www.4kdownload.com/downloads"
    regex(/href=.*?4ktokkit[._-]v?(\d+(?:\.\d+)+)[._-]x64\.dmg/i)
  end

  depends_on macos: :monterey

  app "4K Tokkit.app"

  uninstall quit: "com.openmedia.4ktokkit"

  zap trash: [
    "~/Library/Application Support/4kdownload.com/4K Tokkit",
    "~/Library/Preferences/com.4kdownload.4K Tokkit.plist",
  ]
end
