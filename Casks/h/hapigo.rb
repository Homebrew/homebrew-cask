cask "hapigo" do
  version "2.24.0"
  sha256 "c8bc884d1c4e3b89e53ef36d9f086626d4fb3fa3bf28d5e68766d116dcefc1bf"

  url "https://dl.hapigo.com/HapiGo_#{version}.dmg"
  name "HapiGo"
  desc "Application launcher and productivity software"
  homepage "https://www.hapigo.com/"

  livecheck do
    url "https://hapigo.com/update/cast.plist"
    strategy :xml do |xml|
      xml.get_elements("//key[text()='version']").map { |item| item.next_element&.text&.strip }
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "HapiGo.app"

  uninstall quit: "com.xunyong.hapigo"

  zap trash: [
    "~/Library/Application Scripts/com.xunyong.hapigo.FinderMenu",
    "~/Library/Application Scripts/group.com.xunyong.hapigoSharing",
    "~/Library/Application Support/Hapigo",
    "~/Library/Caches/com.xunyong.hapigo",
    "~/Library/Caches/Hapigo",
    "~/Library/Containers/com.xunyong.hapigo.FinderMenu",
    "~/Library/Group Containers/group.com.xunyong.hapigoSharing",
    "~/Library/HTTPStorages/com.xunyong.hapigo",
    "~/Library/HTTPStorages/com.xunyong.hapigo.binarycookies",
    "~/Library/Preferences/com.xunyong.hapigo.plist",
    "~/Library/Preferences/com.xunyong.hapigofind.plist",
    "~/Library/WebKit/com.xunyong.hapigo",
  ]
end
