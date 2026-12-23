cask "attachecase" do
  arch arm: "arm64", intel: "x64"

  version "5.5.5"
  sha256 arm:   "4f0fc78c465075c3c55ce21e44d333a6e1f5562505764da4676ad01ce1eae383",
         intel: "1ced89f487bba8230763cf59591548bfb40bfb9886a108350e966bf6988de5ac"

  url "https://hibara.jp/d/attachecase/mac/#{version.no_dots}/AtcMac#{version.no_dots}-#{arch}.dmg"
  name "AttacheCase"
  desc "Utility for encrypting/decrypting files and directories"
  homepage "https://hibara.jp/software/attachecase/"

  livecheck do
    url "https://hibara.jp/software/attachecase/history/"
    regex(/href=.*?attachecase[._-]mac[^>]*>[^<]*ver\.?\s*(\d+(?:\.\d+)+)）/i)
  end

  depends_on macos: :sonoma

  app "AttacheCase.app"

  zap trash: [
    "~/Library/Application Scripts/dev.hibara.attachecase",
    "~/Library/Application Support/AttacheCase",
    "~/Library/Containers/dev.hibara.attachecase",
  ]
end
