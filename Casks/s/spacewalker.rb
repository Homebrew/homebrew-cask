cask "spacewalker" do
  version "1.8.9"
  sha256 "c1c6a0648d1f0f9776e3c8b8bdc4aa4029b15e7754b2ca82bba67227477b32ea"

  url "https://static.viture.dev/external-file/macOS/SpaceWalker-Installer_v#{version}.dmg"
  name "SpaceWalker"
  desc "Use virtual monitors with Viture XR glasses"
  homepage "https://www.viture.com/academy/spacewalker/desktop"

  livecheck do
    url "https://static.viture.dev/external-file/macos/appstart_macos.txt"
    strategy :json do |json|
      json["macNewVersion"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "SpaceWalker.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.viture.spacewalker.sfl*",
    "~/Library/Application Support/com.viture.spacewalker",
    "~/Library/Caches/com.viture.spacewalker",
    "~/Library/HTTPStorages/com.viture.spacewalker",
    "~/Library/Preferences/com.viture.spacewalker.plist",
  ]
end
