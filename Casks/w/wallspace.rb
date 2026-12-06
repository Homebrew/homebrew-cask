cask "wallspace" do
  version "1.7.2"
  sha256 "a5fa37c63c3e7cc21c2b751ee10750cb92981d8b699ba8db5e8ac2c58d6e32e0"

  url "https://dvivcibhncrefmnjtjeq.supabase.co/functions/v1/download-version?v=#{version}"
  name "Wallspace"
  desc "Live wallpaper app"
  homepage "https://wallspace.app/"

  livecheck do
    url "https://dvivcibhncrefmnjtjeq.supabase.co/storage/v1/object/public/public-files/appcast2.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia
  container type: :zip

  app "Wallspace.app"

  uninstall quit: "wallspace.app"

  zap trash: [
    "~/Library/Caches/Wallspace",
    "~/Library/HTTPStorages/wallspace.app",
    "~/Library/Preferences/wallspace.app.plist",
  ]
end
