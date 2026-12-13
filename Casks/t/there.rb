cask "there" do
  version "2.1.0"
  sha256 "eb44872d554ac89e45b9dc37aba425f9008298471ff2d5bef32e99495b80ee2c"

  url "https://github.com/dena-sohrabi/There/releases/download/v#{version}/There.zip"
  name "There"
  desc "Tool to display the local times of friends, teammates, cities or any time zone"
  homepage "https://there.pm/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "There.app"

  uninstall signal: ["TERM", "pm.there.There"]

  zap trash: [
    "~/Library/Application Support/There",
    "~/Library/Caches/pm.there.There",
    "~/Library/Logs/There",
    "~/Library/Preferences/pm.there.There.plist",
  ]
end
