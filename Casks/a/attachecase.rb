cask "attachecase" do
  arch arm: "arm64", intel: "x64"

  version "5.5.6"
  sha256 arm:   "ddbe5de6d41f51805e55be0940ce5318db73e9ca9980984e5ce2aaee942fbb02",
         intel: "c92b66ebca62a25a95421efeca87be7c35b76e99463076adb048affdc489dcec"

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
