cask "bome-network" do
  version "1.8.0"
  sha256 "96698d2a461309f7f78fb7f975918c815a8da16f5f2eab575df8d72cdd6422d6"

  url "https://download.bome.com/BomeNet#{version}_macOS.dmg"
  name "Bome Network"
  desc "Create MIDI connections between computers"
  homepage "https://www.bome.com/products/bomenet"

  livecheck do
    url :homepage
    regex(%r{href=.*?/BomeNet(\d+(?:\.\d+)+)[._-]macOS\.dmg}i)
  end

  depends_on :macos

  app "Bome Network.app"

  zap trash: "~/Library/Preferences/com.bome.mt.player.plist"
end
