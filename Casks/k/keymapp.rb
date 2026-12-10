cask "keymapp" do
  version "2.2.1"
  sha256 "8ce851299025a330f255222ee8b70ecbebb2282a1378a7add389878c01ae9a0d"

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
