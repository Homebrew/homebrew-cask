cask "wallspace" do
  version "2.0"
  sha256 "8f7918c45717eaa0b509193e4fd33abbf4ff39dd7d28d46dedbff397923fdd50"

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
