cask "flux-app" do
  version "42.5"
  sha256 "1398470a1940f84a79b243f7caed18c3049464eb044c982f012d4ab2ee007f66"

  url "https://justgetflux.com/mac/Flux#{version}.zip"
  name "f.lux"
  desc "Screen colour temperature controller"
  homepage "https://justgetflux.com/"

  livecheck do
    url "https://justgetflux.com/mac/macflux.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on :macos

  app "Flux.app"

  uninstall quit: "org.herf.Flux"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.herf.flux.sfl*",
    "~/Library/Application Support/Flux",
    "~/Library/Caches/org.herf.Flux",
    "~/Library/Containers/com.justgetflux.flux",
    "~/Library/Cookies/org.herf.Flux.binarycookies",
    "~/Library/HTTPStorages/org.herf.Flux*",
    "~/Library/Preferences/org.herf.Flux.plist",
  ]
end
