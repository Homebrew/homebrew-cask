cask "wianu" do
  version "1.10.2"
  sha256 "9e16b5224e9ef2ec74cdf16ab9181543880b683aa9e191f5588e1525b7162124"

  url "https://github.com/timwehrle/wianu/releases/download/v#{version}/Wianu-#{version}.dmg"
  name "Wianu"
  desc "Browser for video streaming services"
  homepage "https://wianu.com/"

  auto_updates true
  depends_on macos: :tahoe

  app "Wianu.app"

  zap trash: [
    "~/Library/Application Scripts/timwehrle.Wianu",
    "~/Library/Caches/timwehrle.Wianu",
    "~/Library/Containers/timwehrle.wianu",
    "~/Library/HTTPStorages/timwehrle.Wianu",
    "~/Library/HTTPStorages/timwehrle.Wianu.binarycookies",
    "~/Library/Preferences/timwehrle.Wianu.plist",
    "~/Library/WebKit/timwehrle.Wianu",
  ]
end
