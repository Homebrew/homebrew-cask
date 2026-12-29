cask "keymapp" do
  version "2.2.4"
  sha256 "9ecd5335a6adc5d48b0e2ec8a3db969c7429d94cff084077420ebf0b01c1820f"

  url "https://downloads.zsa.io/files/keymapp/#{version}/Keymapp_#{version}_universal.dmg"
  name "Keymapp"
  desc "ZSA keyboard firmware flasher"
  homepage "https://www.zsa.io/flash"

  livecheck do
    url "https://cdn.crabnebula.app/update/zsa-technology-labs-inc/io-zsa-keymapp/darwin-aarch64/0.0.0"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Keymapp.app"

  zap trash: [
    "~/Library/Application Support/.keymapp",
    "~/Library/Application Support/keymapp",
    "~/Library/Caches/com.zsa.io.Keymapp",
    "~/Library/Caches/io.zsa.keymapp",
    "~/Library/Preferences/com.zsa.io.Keymapp.plist",
    "~/Library/Preferences/io.zsa.keymapp.plist",
    "~/Library/WebKit/com.zsa.io.Keymapp",
    "~/Library/WebKit/io.zsa.keymapp",
  ]
end
