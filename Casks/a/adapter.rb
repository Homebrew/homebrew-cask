cask "adapter" do
  version "3.2.1"
  sha256 "d77495f34aabf0cc4b738f1ab2558e798abfe216d7963ef1d30406e6f84eba14"

  url "https://macroplant.com/adapter/download/mac/#{version}"
  name "Adapter"
  desc "Converts video, audio and images"
  homepage "https://macroplant.com/adapter"

  livecheck do
    url "https://macroplant.com/downloads"
    regex(%r{href=.*?/adapter/download/mac(?:/complete)?/v?(\d+(?:\.\d+)+)}i)
  end

  auto_updates true
  depends_on :macos

  app "Adapter.app"

  zap trash: [
    "~/Library/Application Support/Adapter",
    "~/Library/Application Support/com.macroplant.adapter",
    "~/Library/Caches/com.macroplant.adapter",
    "~/Library/com.macroplant.adapter.plist",
    "~/Library/HTTPStorages/com.macroplant.adapter",
    "~/Library/Preferences/com.macroplant.adapter.plist",
    "~/Library/WebKit/com.macroplant.adapter",
  ]
end
