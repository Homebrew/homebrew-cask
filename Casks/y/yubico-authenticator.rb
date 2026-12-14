cask "yubico-authenticator" do
  version "7.5.2"
  sha256 "004f3109c618be8ed667f7006354b3cdaec3772e7970d27abf7bfd7453a8a24e"

  url "https://developers.yubico.com/yubioath-flutter/Releases/yubico-authenticator-#{version}-macos.dmg"
  name "Yubico Authenticator"
  desc "Full-featured companion app to the YubiKey"
  homepage "https://developers.yubico.com/yubioath-flutter/"

  livecheck do
    url "https://developers.yubico.com/yubioath-flutter/Releases/"
    regex(/href=.*?yubico[._-]authenticator[._-]v?(\d+(?:\.\d+)+)[._-]mac(?:os)?\.dmg/i)
  end

  depends_on macos: :monterey

  app "Yubico Authenticator.app"

  zap trash: [
    "~/Library/Application Scripts/com.yubico.yubioath",
    "~/Library/Containers/com.yubico.yubioath",
  ]
end
