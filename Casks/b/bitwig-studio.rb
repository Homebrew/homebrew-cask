cask "bitwig-studio" do
  version "6.1.10"
  sha256 "e7d3a971cac3446774bcde8bba8074f92861ac6f14eb0189b55ecd8ff3624a8e"

  url "https://www.bitwig.com/dl/Bitwig%20Studio/#{version}/installer_mac"
  name "Bitwig Studio"
  desc "Digital audio workstation"
  homepage "https://www.bitwig.com/"

  livecheck do
    url "https://www.bitwig.com/download/"
    regex(%r{href=.*?Bitwig%20Studio/v?(\d+(?:\.\d+)+)/installer[._-]mac/}i)
  end

  depends_on :macos

  app "Bitwig Studio.app"

  zap trash: [
    "~/Library/Application Support/Bitwig",
    "~/Library/Caches/Bitwig",
    "~/Library/Logs/Bitwig",
    "~/Library/Preferences/com.bitwig.studio.plist",
  ]
end
